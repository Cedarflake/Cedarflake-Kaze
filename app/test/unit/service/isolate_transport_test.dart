import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/discovery_event.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:refena_flutter/refena_flutter.dart';

const _identity = StoredSecurityContext(privateKey: 'fixture', publicKey: 'fixture', certificate: 'fixture', certificateHash: 'fixture');
final _deviceInfo = DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'fixture', androidSdkInt: null);
SyncState _sync() => SyncState(
  rootIsolateToken: Object(),
  securityContext: _identity,
  deviceInfo: _deviceInfo,
  alias: 'fixture',
  port: 53317,
  networkWhitelist: ['192.0.2.1'],
  networkBlacklist: null,
  protocol: ProtocolType.https,
  multicastGroup: '224.0.0.167',
  discoveryTimeout: 500,
  serverRunning: false,
  download: false,
);

class _Observer extends RefenaObserver {
  final events = <Object>[];
  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(:final action)) events.add(action);
  }
}

void main() {
  test('discovery port preserves listener, scan completion, reachability fields and unavailable-log failure', () async {
    final observer = _Observer();
    final result = StreamController<DiscoveryEvent>();
    final scan = StreamController<void>();
    final peer = Device.empty.copyWith(fingerprint: 'peer', ip: '192.0.2.2');
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_sync())),
          reducer: {
            IsolateDiscoveryListenAction: (state) => (state, result.stream),
            IsolateDiscoveryAnnouncementAction: null,
            IsolateDiscoverySubnetScanAction: (state) => (state, Stream<void>.empty()),
            IsolateDiscoveryStagedScanAction: (state) => (state, scan.stream),
            IsolateDiscoveryObserveInboundAction: null,
            IsolateDiscoveryReportOutboundAction: null,
            IsolateDiscoveryRestartAction: null,
            IsolateDiscoveryStopAction: null,
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final port = ref.read(discoveryTransportProvider);
    final events = port.listen().toList();
    port.announce();
    await port.scanSubnet(networkInterface: '192.0.2.1', port: 53318, https: false);
    var completed = false;
    final staged = port
        .scanStaged(
          favorites: [('192.0.2.2', 53319)],
          networkInterfaces: ['192.0.2.1'],
          port: 53318,
          https: true,
          grace: const Duration(milliseconds: 25),
        )
        .then((_) => completed = true);
    expect(completed, isFalse);
    port.observeInbound(peer);
    const channel = HttpChannel(host: '192.0.2.2', port: 53319, https: true);
    port.reportOutbound(fingerprint: peer.fingerprint, channel: channel, error: 'fixture failure');
    expect(() => port.deviceLogs(peer.fingerprint), throwsStateError);
    port.restart();
    await port.stop();
    await scan.close();
    await staged;
    expect(completed, isTrue);
    result.add(DiscoveryDeviceEvent(device: peer));
    await result.close();
    expect((await events).single, isA<DiscoveryDeviceEvent>().having((e) => e.device, 'peer', same(peer)));

    final subnet = observer.events.whereType<IsolateDiscoverySubnetScanAction>().single;
    expect((subnet.networkInterface, subnet.port, subnet.https), ('192.0.2.1', 53318, false));
    final stagedAction = observer.events.whereType<IsolateDiscoveryStagedScanAction>().single;
    expect(stagedAction.favorites, [('192.0.2.2', 53319)]);
    expect(stagedAction.networkInterfaces, ['192.0.2.1']);
    expect((stagedAction.port, stagedAction.https, stagedAction.grace), (53318, true, const Duration(milliseconds: 25)));
    expect(observer.events.whereType<IsolateDiscoveryObserveInboundAction>().single.device, same(peer));
    final observation = observer.events.whereType<IsolateDiscoveryReportOutboundAction>().single;
    expect((observation.fingerprint, observation.channel, observation.error), ('peer', channel, 'fixture failure'));
    expect(observer.events.whereType<IsolateDiscoveryRestartAction>(), hasLength(1));
    expect(observer.events.whereType<IsolateDiscoveryStopAction>(), hasLength(1));
  });

  test('worker configuration compares real snapshots, preserves explicit start sync and updates each worker value', () {
    final observer = _Observer();
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        parentIsolateProvider.overrideWithNotifier((_) => IsolateController(initialState: ParentIsolateState.initial(_sync()))),
      ],
    );
    addTearDown(ref.disposeContainer);
    final port = ref.read(workerConfigurationProvider);
    port.updateDiscoverySettings(networkWhitelist: ['192.0.2.1'], networkBlacklist: null, multicastGroup: '224.0.0.167', discoveryTimeout: 500);
    expect(observer.events.whereType<IsolateSyncSettingsAction>(), isEmpty);
    port.updateDiscoverySettings(
      networkWhitelist: ['192.0.2.3'],
      networkBlacklist: ['ignored'],
      multicastGroup: '224.0.0.167',
      discoveryTimeout: 750,
    );
    expect(observer.events.whereType<IsolateSyncSettingsAction>(), hasLength(1));
    final device = DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'fixture phone', androidSdkInt: 31);
    port.updateDeviceInfo(device);
    final identity = _identity.copyWith(certificateHash: 'new fixture');
    port.updateIdentity(identity);
    port.updateServer(alias: 'fixture', port: 53317, https: true, serverRunning: false, download: false, ifChanged: true);
    expect(observer.events.whereType<IsolateSyncServerStateAction>(), isEmpty);
    port.updateServer(alias: 'fixture', port: 53317, https: true, serverRunning: false, download: false, ifChanged: false);
    port.updateServer(alias: 'actual', port: 53318, https: false, serverRunning: true, download: true, ifChanged: true);
    expect(observer.events.whereType<IsolateSyncServerStateAction>(), hasLength(2));
    final snapshot = ref.read(parentIsolateProvider).syncState;
    expect(snapshot.networkWhitelist, ['192.0.2.3']);
    expect(snapshot.networkBlacklist, ['ignored']);
    expect(snapshot.discoveryTimeout, 750);
    expect(snapshot.deviceInfo, same(device));
    expect(snapshot.securityContext, identity);
    expect(
      (snapshot.alias, snapshot.port, snapshot.protocol, snapshot.serverRunning, snapshot.download),
      ('actual', 53318, ProtocolType.http, true, true),
    );
    port.disposeWorkers();
    expect(observer.events.whereType<IsolateDisposeAction>(), hasLength(1));
  });
}
