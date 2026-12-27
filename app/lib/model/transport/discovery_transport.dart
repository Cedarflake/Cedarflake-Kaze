import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/discovery_event.dart';

/// Discovery owns the network listener and stored reachability observations.
/// The application chooses when to scan and which results to display.
abstract interface class DiscoveryTransport {
  Stream<DiscoveryEvent> listen();
  void announce();
  Future<void> scanSubnet({required String networkInterface, required int port, required bool https});
  Future<void> scanStaged({
    required List<(String, int)> favorites,
    required List<String> networkInterfaces,
    required int port,
    required bool https,
    required Duration grace,
  });
  void observeInbound(Device device);
  void reportOutbound({required String fingerprint, required HttpChannel channel, String? error});
  Future<List<DeviceLog>> deviceLogs(String fingerprint);
  void restart();
  Future<void> stop();
}
