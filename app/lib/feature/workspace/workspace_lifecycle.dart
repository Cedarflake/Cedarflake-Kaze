import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:localsend_app/feature/workspace/share_intake.dart';
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/network/webrtc/signaling_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/version_provider.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/changelog.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _logger = Logger('Init');

/// Effects belonging to the mounted workspace rather than startup business
/// work. The presentation decides whether its context is still mounted.
abstract interface class WorkspaceLifecycleEffects {
  Future<void> updateSystemOverlay();
  Future<void> showLocalNetworkPermissionDenied();
  void showServerStartError(Object error);
  void showShareFailed();
}

/// Runs when the workspace is initialized, preserving first-launch and
/// subsequent-mount distinctions. Listener and share owners remain app-scoped.
Future<void> initializeWorkspace(Ref ref, {required bool appStart, required WorkspaceLifecycleEffects effects}) async {
  await effects.updateSystemOverlay();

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
      await effects.showLocalNetworkPermissionDenied();
    }
  }

  unawaited(
    ref
        .notifier(clipboardPeersProvider)
        .startRetention(
          () => {
            ...ref.read(sourceReferencesProvider).retainedPaths,
            if (ref.read(serverProvider)?.webDownloadState case final web?)
              for (final file in web.files.values) ?file.path,
          },
        ),
  );

  try {
    await ref.notifier(serverProvider).startServerFromSettings();
  } catch (e) {
    effects.showServerStartError(e);
  }

  try {
    final discovery = ref.redux(nearbyDevicesProvider);
    discovery.notifier.monitorPeers((fingerprint, channel) => ref.read(httpProvider).isReachable(fingerprint, channel));
    unawaited(discovery.dispatchAsync(StartDiscoveryListener()));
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

  await ref.read(workspaceShareIntakeProvider).start(appStart: appStart, onShareFailed: effects.showShareFailed);
  await checkInstalledRelease(ref, rootBundle);
}

Future<void> checkInstalledRelease(Ref ref, AssetBundle bundle) async {
  try {
    final version = (await ref.future(versionProvider)).version;
    final release = installedRelease(version, await bundle.loadString(Assets.changelog));
    if (ref.container.disposed) return;
    final persistence = ref.read(persistenceProvider);
    final lastVersion = persistence.isFirstAppStart ? null : persistence.getWhatsNew();
    if (release != null && lastVersion != null && isNewerVersion(release.version, lastVersion)) {
      ref.notifier(whatsNewBannerProvider).setState((_) => release);
    }
    await persistence.setWhatsNew(release?.version ?? version);
  } catch (error, stack) {
    _logger.warning('Could not check the bundled release notes', error, stack);
  }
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
