import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:localsend_app/feature/workspace/share_intake.dart';
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/network/webrtc/signaling_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/version_provider.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/changelog.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_isolates/model/session_status.dart';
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
            for (final file in ref.read(selectedSendingFilesProvider)) ?file.path,
            for (final session in ref.read(sendProvider).values)
              if (session.status == SessionStatus.waiting || session.status == SessionStatus.sending)
                for (final file in session.files.values) ?file.path,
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
