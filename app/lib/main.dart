// Modified by Cedarflake for the Kaze home screen and bundled LocalSend license.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show RendererBinding;
import 'package:flutter/services.dart';
import 'package:localsend_app/config/init.dart';
import 'package:localsend_app/config/init_error.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/dynamic_colors.dart';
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
import 'package:localsend_isolates/isolate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:system_date_time_format/system_date_time_format.dart';

Future<void> main(List<String> args) async {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(['LocalSend'], await rootBundle.loadString('assets/LocalSend-LICENSE.txt'));
    yield LicenseEntryWithLineBreaks(['zip', 'typed-path'], await rootBundle.loadString('assets/Archive-LICENSE.txt'));
  });
  final RefenaContainer container;
  try {
    container = await preInit(args);
  } catch (e, stackTrace) {
    showInitErrorApp(
      error: e,
      stackTrace: stackTrace,
    );
    return;
  }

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
          onChangedState: (AppLifecycleState state) {
            switch (state) {
              case AppLifecycleState.resumed:
                ref.redux(localIpProvider).dispatch(InitLocalIpAction());
                if (checkPlatform([TargetPlatform.iOS, TargetPlatform.android])) {
                  // The OS may have invalidated the sockets of the suspended app without any error ever reaching the accept loop.
                  // ignore: discarded_futures
                  ref.notifier(serverProvider).ensureRunning();
                }
                if (checkPlatform([TargetPlatform.iOS])) {
                  // The multicast sockets die the same silent way but cannot be probed, so always rebind them.
                  ref.redux(parentIsolateProvider).dispatch(IsolateDiscoveryRestartAction());
                }
                break;
              case AppLifecycleState.detached:
                // The main isolate is only exited when all child isolates are exited.
                // https://github.com/localsend/localsend/issues/1568
                ref.redux(parentIsolateProvider).dispatch(IsolateDisposeAction());
                break;
              default:
                break;
            }
          },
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
                child: withPluginMaterial(WindowBrightnessWatcher(child: TvTextFieldShortcuts(child: child!))),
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
