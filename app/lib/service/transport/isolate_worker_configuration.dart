import 'package:collection/collection.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:refena_flutter/refena_flutter.dart';

class IsolateWorkerConfiguration implements WorkerConfiguration {
  IsolateWorkerConfiguration({required this._dispatcher, required this._workerState});
  final Dispatcher<IsolateController, ParentIsolateState> Function() _dispatcher;
  final ParentIsolateState Function() _workerState;

  @override
  void updateDiscoverySettings({
    required List<String>? networkWhitelist,
    required List<String>? networkBlacklist,
    required String multicastGroup,
    required int discoveryTimeout,
  }) {
    final current = _workerState().syncState;
    const equality = ListEquality<String>();
    if (equality.equals(current.networkWhitelist, networkWhitelist) &&
        equality.equals(current.networkBlacklist, networkBlacklist) &&
        current.multicastGroup == multicastGroup &&
        current.discoveryTimeout == discoveryTimeout) {
      return;
    }
    _dispatcher().dispatch(
      IsolateSyncSettingsAction(
        networkWhitelist: networkWhitelist,
        networkBlacklist: networkBlacklist,
        multicastGroup: multicastGroup,
        discoveryTimeout: discoveryTimeout,
      ),
    );
  }

  @override
  void updateDeviceInfo(DeviceInfoResult deviceInfo) => _dispatcher().dispatch(IsolateSyncDeviceInfoAction(deviceInfo: deviceInfo));

  @override
  void updateIdentity(StoredSecurityContext identity) => _dispatcher().dispatch(IsolateSyncSecurityContextAction(securityContext: identity));

  @override
  void updateServer({
    required String alias,
    required int port,
    required bool https,
    required bool serverRunning,
    required bool download,
    required bool ifChanged,
  }) {
    final protocol = https ? ProtocolType.https : ProtocolType.http;
    if (ifChanged) {
      final current = _workerState().syncState;
      if ((current.alias, current.port, current.protocol, current.serverRunning, current.download) ==
          (alias, port, protocol, serverRunning, download)) {
        return;
      }
    }
    _dispatcher().dispatch(
      IsolateSyncServerStateAction(alias: alias, port: port, protocol: protocol, serverRunning: serverRunning, download: download),
    );
  }

  @override
  void disposeWorkers() => _dispatcher().dispatch(IsolateDisposeAction());
}
