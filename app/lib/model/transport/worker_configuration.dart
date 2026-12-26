import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';

/// Publishes application-owned settings to the transport workers. The
/// implementation compares worker snapshots and owns worker lifetime.
abstract interface class WorkerConfiguration {
  void updateDiscoverySettings({
    required List<String>? networkWhitelist,
    required List<String>? networkBlacklist,
    required String multicastGroup,
    required int discoveryTimeout,
  });
  void updateDeviceInfo(DeviceInfoResult deviceInfo);
  void updateIdentity(StoredSecurityContext identity);
  void updateServer({
    required String alias,
    required int port,
    required bool https,
    required bool serverRunning,
    required bool download,
    required bool ifChanged,
  });
  void disposeWorkers();
}
