import 'dart:async';

import 'package:flutter/services.dart';
import 'package:localsend_app/feature/workspace/application/workspace_startup.dart';
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/network/webrtc/signaling_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/provider/share_intake_provider.dart';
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

Future<void> initializeWorkspace(Ref ref, {required bool appStart, required WorkspaceLifecycleEffects effects}) {
  bool active() => !ref.container.disposed;
  return startWorkspace(
    effects: effects,
    active: active,
    prepareNetwork: checkPlatform([TargetPlatform.android]) ? () => prepareAndroidNetwork(tv: ref.read(tvProvider), active: active) : null,
    startRetention: () => unawaited(
      ref
          .notifier(clipboardPeersProvider)
          .startRetention(
            () => {
              ...ref.read(sourceReferencesProvider).retainedPaths,
              if (ref.read(serverProvider)?.webDownloadState case final web?)
                for (final file in web.files.values) ?file.path,
            },
          ),
    ),
    startReceiver: () => ref.notifier(serverProvider).startServerFromSettings(),
    startDiscovery: () => _startDiscovery(ref),
    attachShares: () => ref.read(workspaceShareIntakeProvider).start(appStart: appStart, onShareFailed: effects.showShareFailed),
    checkRelease: () => checkInstalledRelease(ref, rootBundle),
  );
}

void _startDiscovery(Ref ref) {
  try {
    final discovery = ref.redux(nearbyDevicesProvider);
    discovery.notifier.monitorPeers((fingerprint, channel) => ref.read(httpProvider).isReachable(fingerprint, channel));
    unawaited(
      discovery
          .dispatchAsync(StartDiscoveryListener())
          .then<void>(
            (_) {},
            onError: (Object error, StackTrace stack) {
              _logger.warning('Discovery listener stopped', error, stack);
            },
          ),
    );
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
    if (!ref.container.disposed) ref.notifier(transferStartupProvider).setState((_) => TransferStartup.ready);
  }
}
