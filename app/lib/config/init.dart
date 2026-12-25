// Modified by Cedarflake for Kaze: keep incoming shares separate from the phone draft.
import 'dart:async';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:localsend_app/config/refena.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/selection/restore_camera_selection.dart';
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/transfer/router_transfer_presentation.dart';
import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/network/webrtc/signaling_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/version_provider.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/provider/window_dimensions_provider.dart';
import 'package:localsend_app/service/window/tray_window_controller.dart';
import 'package:localsend_app/util/changelog.dart';
import 'package:localsend_app/util/i18n.dart';
import 'package:localsend_app/util/native/autostart_helper.dart';
import 'package:localsend_app/util/native/cache_helper.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/device_info_helper.dart';
import 'package:localsend_app/util/native/exit_helper.dart';
import 'package:localsend_app/util/native/macos_channel.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_app/util/ui/dynamic_colors.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_page_transition.dart';
import 'package:localsend_app/widget/dialogs/local_network_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/session_status.dart';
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
import 'package:share_handler/share_handler.dart';
import 'package:window_manager/window_manager.dart';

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
      if (isTv) homePageControllerProvider.overrideWithNotifier((_) => HomePageController(initialTab: HomeTab.receive)),
      dynamicColorsProvider.overrideWithValue(dynamicColors),
      sleepProvider.overrideWithInitialState((ref) => startupSleep.sleeping),
    ],
    platformHint: RefenaScope.getPlatformHint(), // help Refena know the correct platform
  );

  startupSleep.bind(container);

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

StreamSubscription? _sharedMediaSubscription;

/// Will be called when home page has been initialized
Future<void> postInit(BuildContext context, Ref ref, bool appStart) async {
  await updateSystemOverlayStyle(context);

  if (checkPlatform([TargetPlatform.android])) {
    // On some TVs, requesting a high refresh rate can trigger HDMI resync and blank the display when entering or leaving the app.
    // https://github.com/localsend/localsend/issues/3452
    if (!ref.read(tvProvider)) {
      try {
        await FlutterDisplayMode.setHighRefreshRate();
      } catch (e) {
        _logger.warning('Setting high refresh rate failed', e);
      }
    }

    // Android 17+ blocks multicast discovery and LAN connections until this permission is granted,
    // so ask before the server and discovery start.
    final localNetworkGranted = await requestLocalNetworkPermissionAndroid();
    if (!localNetworkGranted) {
      _logger.warning('Local network permission denied. Discovery and transfers may not work.');
      if (context.mounted) {
        await showTransferSheet<void>(context, const LocalNetworkDialog());
      }
    }
  }

  try {
    await ref.notifier(serverProvider).startServerFromSettings();
  } catch (e) {
    if (context.mounted) {
      context.showSnackBar(e.toString());
    }
  }

  try {
    ref.redux(nearbyDevicesProvider).dispatchAsync(StartDiscoveryListener()); // ignore: unawaited_futures
  } catch (e) {
    _logger.warning('Starting discovery listener failed', e);
  }

  if (ref.read(transferStartupProvider) == TransferStartup.starting) {
    // Listen before announcing. A scan from the first widget build would race
    // both the local network permission dialog and the discovery subscription.
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.discovering);
    unawaited(_firstTransferScan(ref));
  }

  // ignore: dead_code
  if (webRTCEnabled) {
    ref.redux(signalingProvider).dispatch(SetupSignalingConnection());
  }

  if (appStart) {
    if (defaultTargetPlatform == TargetPlatform.macOS) {
      // handle dropped files
      pendingFilesStream.listen((files) async {
        await ref.global.dispatchAsync(
          HandleAppStartArgumentsAction(
            args: files,
          ),
        );
      });

      // handle dropped strings
      pendingStringsStream.listen((pendingStrings) {
        for (final string in pendingStrings) {
          ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: string));
        }
        ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
      });

      await setupMethodCallHandler(onShowWindow: () => showDesktopWindow(ref));
    } else {
      final args = ref.read(appArgumentsProvider);
      await ref.global.dispatchAsync(
        HandleAppStartArgumentsAction(
          args: args,
        ),
      );
    }
  }

  if (checkPlatform([TargetPlatform.android])) {
    if (appStart) {
      // A restored camera result or an unsized shared stream may live in the cache.
      // Finish cleaning old files before allowing the first incoming share through.
      if (!await restoreCameraSelection(ref)) {
        await ref.global.dispatchAsync(ClearCacheAction());
      }
    }
    await _sharedMediaSubscription?.cancel();
    _sharedMediaSubscription = AndroidShare.listen()
        .asyncMap((event) async {
          await handleAndroidShareEvent(ref, event);
          if (event is AndroidShare && event.skipped > 0 && context.mounted) {
            context.showSnackBar(t.sendTab.shareFailed);
          }
        })
        .listen(
          null,
          onError: (Object error, StackTrace stack) {
            ref.notifier(openingShareProvider).setState((_) => false);
            _logger.warning('Could not read shared items', error, stack);
            if (context.mounted) context.showSnackBar(t.sendTab.shareFailed);
          },
        );
  } else if (checkPlatformCanReceiveShareIntent()) {
    final shareHandler = ShareHandlerPlatform.instance;

    await _sharedMediaSubscription?.cancel();
    final initial = appStart ? await shareHandler.getInitialSharedMedia() : null;
    if (appStart && initial == null) await ref.global.dispatchAsync(ClearCacheAction());
    void reportFailure(Object error, StackTrace stack) {
      _logger.warning('Could not read shared items', error, stack);
      if (context.mounted) context.showSnackBar(t.sendTab.shareFailed);
    }

    Future<void> readAttachments(SharedMedia payload) async {
      ref.notifier(openingShareProvider).setState((_) => true);
      try {
        await ref.global.dispatchAsync(HandleIosShareAction(payload));
      } finally {
        ref.notifier(openingShareProvider).setState((_) => false);
      }
    }

    // Subscribe while the initial attachments are being read, but preserve delivery order.
    final first = initial == null ? null : readAttachments(initial).catchError(reportFailure);
    _sharedMediaSubscription = shareHandler.sharedMediaStream
        .asyncMap((payload) async {
          await first;
          await readAttachments(payload);
        })
        .listen(null, onError: reportFailure);
  }

  final version = (await ref.future(versionProvider)).version;
  if (!ref.read(persistenceProvider).isFirstAppStart) {
    final lastVersion = ref.read(persistenceProvider).getWhatsNew();
    if (lastVersion != null && isNewerVersion(version, lastVersion)) {
      final releases = parseChangelog(await rootBundle.loadString(Assets.changelog));
      final release = releases.where((release) => release.version == version).firstOrNull;
      if (release != null) {
        // Without a dedicated page, a banner in the receive tab is less intrusive than a popup.
        ref.notifier(whatsNewBannerProvider).setState((_) => release);
      }
    }
  }

  await ref.read(persistenceProvider).setWhatsNew(version);
}

Future<void> _firstTransferScan(Ref ref) async {
  try {
    await ref.global.dispatchAsync(StartSmartScan());
  } catch (error) {
    _logger.warning('Initial discovery failed', error);
  } finally {
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.ready);
  }
}

Future<void> handleAndroidShareEvent(Ref ref, AndroidShareEvent event) async {
  switch (event) {
    case AndroidShareSignal.reading:
      ref.notifier(openingShareProvider).setState((_) => true);
      return;
    case AndroidShareSignal.home:
      final home = ref.read(homePageControllerProvider);
      final sending = ref
          .read(sendProvider)
          .values
          .any((session) => session.status == SessionStatus.waiting || session.status == SessionStatus.sending);
      final receiving = ref.read(serverProvider)?.session?.status == SessionStatus.sending;
      if (home.sharedFiles != null || sending || receiving) home.changeTab(HomeTab.send);
    case AndroidShare():
      await ref.global.dispatchAsync(HandleAndroidShareAction(event, asSheet: !ref.read(tvProvider)));
  }
  ref.notifier(openingShareProvider).setState((_) => false);
}

class HandleAndroidShareAction extends AsyncGlobalAction {
  final AndroidShare share;

  final bool asSheet;

  HandleAndroidShareAction(this.share, {this.asSheet = true});

  @override
  Future<void> reduce() async {
    final text = share.text;
    if (asSheet) {
      // Android can deliver a new share while another draft is open.
      final seen = <String>{};
      final files = [
        if (text != null && text.trim().isNotEmpty) messageFile(text),
        for (final file in share.files)
          if (seen.add(file.uri)) await CrossFileConverters.convertFileInfo(file),
      ];
      if (files.isNotEmpty) {
        ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: List.unmodifiable(files)));
      }
      return;
    }
    if (text != null && text.trim().isNotEmpty) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: text));
    } else if (share.files.isEmpty) {
      return;
    }
    if (share.files.isNotEmpty) {
      await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: share.files, converter: CrossFileConverters.convertFileInfo));
    }
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
  }
}

class HandleIosShareAction extends AsyncGlobalAction {
  final SharedMedia payload;

  HandleIosShareAction(this.payload);

  @override
  Future<void> reduce() async {
    final message = payload.content;
    final seen = <String>{};
    final files = <CrossFile>[
      if (message != null && message.trim().isNotEmpty) messageFile(message),
      for (final attachment in payload.attachments?.whereType<SharedAttachment>() ?? const <SharedAttachment>[])
        if (seen.add(attachment.path)) await CrossFileConverters.convertSharedAttachment(attachment),
    ];
    if (files.isNotEmpty) {
      ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: List.unmodifiable(files)));
    }
  }
}
