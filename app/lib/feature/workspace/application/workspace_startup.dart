import 'package:logging/logging.dart';

final _logger = Logger('WorkspaceStartup');

/// Presentation effects are tied to the mounted workspace. Services belong
/// to the engine and can survive the page that requested them.
abstract interface class WorkspaceLifecycleEffects {
  Future<void> updateSystemOverlay();
  Future<void> showLocalNetworkPermissionDenied();
  void showServerStartError(Object error);
  void showShareFailed();
}

Future<void> startWorkspace({
  required WorkspaceLifecycleEffects effects,
  required bool Function() active,
  required Future<bool> Function()? prepareNetwork,
  required void Function() startRetention,
  required Future<void> Function() startReceiver,
  required void Function() startDiscovery,
  required Future<void> Function() attachShares,
  required Future<void> Function() checkRelease,
}) async {
  await effects.updateSystemOverlay();
  if (!active()) return;
  if (prepareNetwork != null) {
    final granted = await prepareNetwork();
    if (!active()) return;
    if (!granted) {
      _logger.warning('Local network permission denied. Discovery and transfers may not work.');
      await effects.showLocalNetworkPermissionDenied();
      if (!active()) return;
    }
  }
  startRetention();
  try {
    await startReceiver();
  } catch (error) {
    if (active()) effects.showServerStartError(error);
  }
  if (!active()) return;
  startDiscovery();
  await attachShares();
  if (active()) await checkRelease();
}
