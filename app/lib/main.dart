// Modified by Cedarflake for the Kaze home screen and bundled LocalSend license.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show RendererBinding;
import 'package:flutter/services.dart';
import 'package:localsend_app/config/init.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/dynamic_colors.dart';
import 'package:localsend_app/util/ui/init_error.dart';
import 'package:localsend_app/util/ui/plugin_material.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/kaze_scroll_behavior.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/tv_text_field_shortcuts.dart';
import 'package:localsend_app/widget/watcher/life_cycle_watcher.dart';
import 'package:localsend_app/widget/watcher/shortcut_watcher.dart';
import 'package:localsend_app/widget/watcher/tray_watcher.dart';
import 'package:localsend_app/widget/watcher/window_brightness_watcher.dart';
import 'package:localsend_app/widget/watcher/window_watcher.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:system_date_time_format/system_date_time_format.dart';

const _androidEngineLifecycleChannel = MethodChannel('org.localsend.localsend_app/engine_lifecycle');

Future<void> main(List<String> args) async {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(['LocalSend'], await rootBundle.loadString('assets/LocalSend-LICENSE.txt'));
    yield LicenseEntryWithLineBreaks(['zip', 'typed-path'], await rootBundle.loadString('assets/Archive-LICENSE.txt'));
  });
  final RefenaContainer container;
  Future<void>? shutdown;
  try {
    final initialization = preInit(args);
    if (checkPlatform([TargetPlatform.android])) {
      _androidEngineLifecycleChannel.setMethodCallHandler((call) async {
        if (call.method != 'disposeNetwork') throw MissingPluginException();
        await (shutdown ??= initialization.then(disposeAppNetwork));
      });
    }
    container = await initialization;
    if (shutdown != null) return;
    if (checkPlatform([TargetPlatform.android])) {
      // The cached engine may have been retired as we were initializing.
      // Do not let its last server start race this application's postInit.
      try {
        await _androidEngineLifecycleChannel.invokeMethod<void>('awaitPreviousRetirements');
      } on PlatformException catch (e) {
        if (e.code == 'ENGINE_RETIRED') return;
        rethrow;
      }
    }
  } catch (e, stackTrace) {
    showInitErrorApp(
      error: e,
      stackTrace: stackTrace,
    );
    return;
  }

  if (shutdown != null) return;
  if (defaultTargetPlatform.isKazeMobile) unawaited(prepareMobileFirstFrame(container, WidgetsBinding.instance));
  runApp(
    RefenaScope.withContainer(
      container: container,
      child: SDTFScope(
        child: TranslationProvider(
          child: const LocalSendApp(),
        ),
      ),
    ),
  );
}

/// The receiver starts in a post-frame callback. Build the home page now, but
/// don't present a half-populated banner during a normal cold start. A permission
/// prompt or slow bind should not block the rest of the app.
Future<void> prepareMobileFirstFrame(Ref ref, RendererBinding binding) async {
  if (ref.read(transferStartupProvider) != TransferStartup.starting || ref.read(openingShareProvider)) return;
  binding.deferFirstFrame();
  try {
    await ref.stream(transferStartupProvider).timeout(loadingDelay, onTimeout: (sink) => sink.close()).take(1).drain<void>();
  } finally {
    binding.allowFirstFrame();
  }
}

/// The native host invokes this only when it retires an Android engine, not
/// when a different Activity temporarily owns it. Stop the Rust listener
/// before terminating the Dart workers; both stops share one bounded budget.
/// Slow/unresponsive storage may leave a partial staging file, but the original
/// destination is not overwritten by an incomplete staged transfer.
@visibleForTesting
Future<void> disposeAppNetwork(Ref ref) async {
  if (ref.container.exists(nearbyDevicesProvider)) ref.redux(nearbyDevicesProvider).notifier.setVisible(false);
  try {
    await Future.wait([
      ref.notifier(serverProvider).stopServer(),
      ref.read(discoveryTransportProvider).stop(),
    ]).timeout(const Duration(seconds: 4));
  } finally {
    ref.read(workerConfigurationProvider).disposeWorkers();
  }
}

/// Drive network lifecycle from the application, not its temporary Android
/// Activity host. Both MainActivity and ShareActivity share one FlutterEngine.
@visibleForTesting
void handleAppLifecycleState(Ref ref, AppLifecycleState state) {
  if (ref.container.exists(nearbyDevicesProvider)) {
    // Inactive desktop windows remain visible next to other applications.
    ref.redux(nearbyDevicesProvider).notifier.setVisible(state == AppLifecycleState.resumed || state == AppLifecycleState.inactive);
  }
  switch (state) {
    case AppLifecycleState.resumed:
      if (ref.container.exists(clipboardPeersProvider)) ref.notifier(clipboardPeersProvider).retryReleased();
      if (ref.container.exists(transferHistoryRecorderProvider)) unawaited(ref.read(transferHistoryRecorderProvider).retryPendingOutgoing());
      ref.redux(localIpProvider).dispatch(InitLocalIpAction());
      if (checkPlatform([TargetPlatform.iOS, TargetPlatform.android])) {
        // The OS may silently invalidate sockets when an app is suspended.
        // ignore: discarded_futures
        ref.notifier(serverProvider).ensureRunning();
      }
      if (checkPlatform([TargetPlatform.iOS])) {
        ref.read(discoveryTransportProvider).restart();
      }
    case AppLifecycleState.detached:
      // Android's cached engine remains alive while the host view is detached
      // during share promotion, return from share, or a host recreation.
      // Native KazeEngineHost.release explicitly disposes the network on exit.
      if (!checkPlatform([TargetPlatform.android])) {
        ref.read(workerConfigurationProvider).disposeWorkers();
      }
    default:
      break;
  }
}

class LocalSendApp extends StatelessWidget {
  const LocalSendApp();

  @override
  Widget build(BuildContext context) {
    final ref = context.ref;
    final (themeMode, colorMode, customColor) = ref.watch(
      settingsProvider.select((settings) => (settings.theme, settings.colorMode, settings.customColor)),
    );
    final dynamicColors = ref.watch(dynamicColorsProvider);
    final isTv = ref.watch(tvProvider);
    final animations = ref.watch(animationProvider);
    return TrayWatcher(
      child: WindowWatcher(
        child: LifeCycleWatcher(
          onChangedState: (state) => handleAppLifecycleState(ref, state),
          child: ShortcutWatcher(
            child: MaterialApp(
              title: 'Cedarflake Kaze',
              locale: TranslationProvider.of(context).flutterLocale,
              supportedLocales: AppLocaleUtils.supportedLocales,
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              debugShowCheckedModeBanner: false,
              theme: getTheme(colorMode, customColor, Brightness.light, dynamicColors, isTv: isTv),
              darkTheme: getTheme(colorMode, customColor, Brightness.dark, dynamicColors, isTv: isTv),
              themeMode: colorMode == ColorMode.oled ? ThemeMode.dark : themeMode,
              scrollBehavior: const KazeScrollBehavior(),
              builder: (context, child) => KazeMotionScope(
                enabled: animations,
                child: withKazeSnackBars(context, withPluginMaterial(WindowBrightnessWatcher(child: TvTextFieldShortcuts(child: child!)))),
              ),
              navigatorKey: context.read(navigationProvider).key,
              home: RouterinoHome(
                builder: () => HomePage(
                  initialTab: isTv ? HomeTab.receive : HomeTab.send,
                  appStart: true,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
