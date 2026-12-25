import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/discovery_event.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Native discovery's worker dispatcher is injected at composition. Neither
/// this adapter nor the application is given a global Ref/state locator.
class IsolateDiscoveryTransport implements DiscoveryTransport {
  IsolateDiscoveryTransport({required this._dispatcher, required this._workerState});

  final Dispatcher<IsolateController, ParentIsolateState> Function() _dispatcher;
  final ParentIsolateState Function() _workerState;

  @override
  Stream<DiscoveryEvent> listen() => _dispatcher().dispatchTakeResult(IsolateDiscoveryListenAction());

  @override
  void announce() => _dispatcher().dispatch(IsolateDiscoveryAnnouncementAction());

  @override
  Future<void> scanSubnet({required String networkInterface, required int port, required bool https}) =>
      _dispatcher().dispatchTakeResult(IsolateDiscoverySubnetScanAction(networkInterface: networkInterface, port: port, https: https)).drain<void>();

  @override
  Future<void> scanStaged({
    required List<(String, int)> favorites,
    required List<String> networkInterfaces,
    required int port,
    required bool https,
    required Duration grace,
  }) => _dispatcher()
      .dispatchTakeResult(
        IsolateDiscoveryStagedScanAction(favorites: favorites, networkInterfaces: networkInterfaces, port: port, https: https, grace: grace),
      )
      .drain<void>();

  @override
  void observeInbound(Device device) => _dispatcher().dispatch(IsolateDiscoveryObserveInboundAction(device: device));

  @override
  void reportOutbound({required String fingerprint, required HttpChannel channel, String? error}) =>
      _dispatcher().dispatch(IsolateDiscoveryReportOutboundAction(fingerprint: fingerprint, channel: channel, error: error));

  @override
  Future<List<DeviceLog>> deviceLogs(String fingerprint) {
    final discovery = _workerState().discovery;
    if (discovery == null || discovery.isClosed) throw StateError('Discovery is unavailable');
    return _dispatcher().dispatchAsyncTakeResult(IsolateDiscoveryDeviceLogsAction(fingerprint: fingerprint)).timeout(const Duration(seconds: 5));
  }

  @override
  void restart() => _dispatcher().dispatch(IsolateDiscoveryRestartAction());

  @override
  Future<void> stop() async {
    await _dispatcher().dispatchAsync(IsolateDiscoveryStopAction());
  }
}
