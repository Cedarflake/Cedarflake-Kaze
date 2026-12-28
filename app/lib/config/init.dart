// Modified by Cedarflake for Kaze: keep incoming shares separate from the phone draft.
import 'dart:async';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:localsend_app/config/refena.dart';
import 'package:localsend_app/feature/window/tray_window_controller.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/pages/transfer/router_transfer_presentation.dart';
import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/window_dimensions_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/i18n.dart';
import 'package:localsend_app/util/native/autostart_helper.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/device_info_helper.dart';
import 'package:localsend_app/util/native/exit_helper.dart';
import 'package:localsend_app/util/native/macos_channel.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_app/util/ui/dynamic_colors.dart';
import 'package:localsend_app/widget/animations/kaze_page_transition.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/rust/api/logging.dart' as rust_logging;
import 'package:localsend_isolates/util/logger.dart';
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:localsend_isolates/util/show_instance.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:logging/logging.dart';
import 'package:marionette_flutter/marionette_flutter.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:window_manager/window_manager.dart';

export 'package:localsend_app/provider/share_intake_provider.dart' show HandleAndroidShareAction, HandleIosShareAction, handleAndroidShareEvent;
export 'package:localsend_app/util/ui/workspace_mount.dart' show postInit;

final _logger = Logger('Init');

/// Will be called before the MaterialApp started
Future<RefenaContainer> preInit(List<String> args) async {
  if (kDebugMode) {
    // Lets the Marionette MCP server drive the app (tap, scroll, screenshot).
    MarionetteBinding.ensureInitialized();
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }

  initLogger(args.contains('-v') || args.contains('--verbose') ? Level.ALL : Level.INFO);

  if (checkPlatform([TargetPlatform.linux])) {
    try {
      cacheWaylandStatus(await isWaylandDisplay());
    } catch (e) {
      _logger.warning('Reading display backend failed; using session type: $e');
    }
  }

  MapperContainer.globals.use(const FileDtoMapper());

  await initRustLib();

  if (kDebugMode) {
    try {
      await rust_logging.enableDebugLogging();
    } catch (e) {
      _logger.warning('Enabling debug logging failed', e);
    }
  }

  final dynamicColors = await getDynamicColors();

  final persistenceService = await PersistenceService.initialize(
    supportsDynamicColors: dynamicColors != null,
  );

  await initI18n();

  TransferNotification.init(notificationStrings);

  bool startHidden = false;
  final startupSleep = StartupWindowSleep();
  if (checkPlatformIsDesktop()) {
    // Check if this app is already open and let it "show up".
    // If this is the case, then exit the current instance.

    final handedOver = await notifyRunningInstance(
      securityContext: persistenceService.getSecurityContext(),
      port: persistenceService.getPort(),
      https: persistenceService.isHttps(),
      showToken: persistenceService.getShowToken(),
      args: args,
    );
    if (handedOver) {
      await exitApp(); // Another instance does exist
    }

    // initialize tray AFTER i18n has been initialized
    try {
      await initTray();
    } catch (e) {
      _logger.warning('Initializing tray failed: $e');
    }

    // initialize size and position
    await WindowManager.instance.ensureInitialized();
    if (checkPlatformIsNotWaylandDesktop()) {
      await windowManager.setAlwaysOnTop(persistenceService.getAlwaysOnTop());
    }
    await WindowDimensionsController(persistenceService).initDimensionsConfiguration();
    if (args.contains(startHiddenFlag)) {
      // keep this app hidden
      startHidden = true;
    } else if (defaultTargetPlatform == TargetPlatform.macOS) {
      startHidden = await isLaunchedAsLoginItem() && await getLaunchAtLoginMinimized();
    }

    startupSleep.update(startHidden);
    if (startHidden) {
      unawaited(hideToTray(onSleepChanged: startupSleep.update));
    } else {
      unawaited(showFromTray(onSleepChanged: startupSleep.update));
    }

    if (defaultTargetPlatform == TargetPlatform.macOS) {
      await setupStatusBar();
    }
  }

  setDefaultRouteTransition();

  final isTv = await checkIfTv();
  final mobile = !isTv && defaultTargetPlatform.isKazeMobile;
  final openingShare = mobile && defaultTargetPlatform == TargetPlatform.android && await AndroidShare.hasPending();
  final container = RefenaContainer(
    observers: kDebugMode ? [CustomRefenaObserver()] : [],
    overrides: [
      persistenceProvider.overrideWithValue(persistenceService),
      transferPresentationProvider.overrideWithBuilder((ref) => RouterTransferPresentation(ref)),
      deviceRawInfoProvider.overrideWithValue(await getDeviceInfo()),
      appArgumentsProvider.overrideWithValue(args),
      tvProvider.overrideWithValue(isTv),
      if (mobile || defaultTargetPlatform.isKazeDesktop) transferStartupProvider.overrideWithInitialState((_) => TransferStartup.starting),
      if (openingShare) openingShareProvider.overrideWithInitialState((_) => true),
      if (isTv)
        homePageControllerProvider.overrideWithNotifier(
          (ref) => HomePageController(references: ref.read(sourceReferencesProvider), initialTab: HomeTab.receive),
        ),
      dynamicColorsProvider.overrideWithValue(dynamicColors),
      sleepProvider.overrideWithInitialState((ref) => startupSleep.sleeping),
    ],
    platformHint: RefenaScope.getPlatformHint(), // help Refena know the correct platform
  );

  startupSleep.bind((sleeping) => container.notifier(sleepProvider).setState((_) => sleeping));

  // compatibility for Routerino. TODO: Remove Routerino
  Routerino.navigatorKey = container.read(navigationProvider).key;

  // initialize multi-threading
  await container.set(
    parentIsolateProvider.overrideWithNotifier((ref) {
      final settings = ref.read(settingsProvider);
      return IsolateController(
        initialState: ParentIsolateState.initial(
          SyncState(
            rootIsolateToken: RootIsolateToken.instance!,
            securityContext: persistenceService.getSecurityContext(),
            deviceInfo: ref.read(deviceInfoProvider),
            alias: settings.alias,
            port: settings.port,
            networkWhitelist: settings.networkWhitelist,
            networkBlacklist: settings.networkBlacklist,
            protocol: settings.https ? ProtocolType.https : ProtocolType.http,
            multicastGroup: settings.multicastGroup,
            discoveryTimeout: settings.discoveryTimeout,
            serverRunning: true,
            download: false,
          ),
        ),
      );
    }),
  );

  await container.redux(parentIsolateProvider).dispatchAsync(IsolateSetupAction());

  return container;
}
