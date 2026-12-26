import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/src/isolate/dto/sync_provider.dart';

/// A task's immutable view of the configuration it needs to open discovery.
/// The child dispatch boundary supplies the current value, but the native task
/// does not know about its sync provider, root isolate token or Ref.
class DiscoveryConfig {
  final StoredSecurityContext securityContext;
  final DeviceInfoResult deviceInfo;
  final String alias;
  final int port;
  final List<String>? networkWhitelist;
  final List<String>? networkBlacklist;
  final ProtocolType protocol;
  final String multicastGroup;
  final int discoveryTimeout;
  final bool serverRunning;
  final bool download;

  DiscoveryConfig({
    required this.securityContext,
    required this.deviceInfo,
    required this.alias,
    required this.port,
    required List<String>? networkWhitelist,
    required List<String>? networkBlacklist,
    required this.protocol,
    required this.multicastGroup,
    required this.discoveryTimeout,
    required this.serverRunning,
    required this.download,
  }) : networkWhitelist = networkWhitelist == null ? null : List.unmodifiable(networkWhitelist),
       networkBlacklist = networkBlacklist == null ? null : List.unmodifiable(networkBlacklist);

  factory DiscoveryConfig.fromSyncState(SyncState state) => DiscoveryConfig(
    securityContext: state.securityContext,
    deviceInfo: state.deviceInfo,
    alias: state.alias,
    port: state.port,
    networkWhitelist: state.networkWhitelist,
    networkBlacklist: state.networkBlacklist,
    protocol: state.protocol,
    multicastGroup: state.multicastGroup,
    discoveryTimeout: state.discoveryTimeout,
    serverRunning: state.serverRunning,
    download: state.download,
  );
}
