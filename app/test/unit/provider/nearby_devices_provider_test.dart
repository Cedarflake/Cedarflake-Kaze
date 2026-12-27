import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/service/network/peer_presence.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/discovery_event.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _SyncState extends Fake implements SyncState {}

class _TestScan extends AsyncGlobalAction {
  _TestScan(this.result);
  final Future<void> Function() result;

  @override
  Future<void> reduce() => result();
}

void main() {
  /// A container whose discovery emits the given [events] and then ends.
  RefenaContainer createContainer(List<DiscoveryEvent> events) {
    return RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(MockPersistenceService()),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateDiscoveryListenAction: (state) => (state, Stream<DiscoveryEvent>.fromIterable(events)),
          },
        ),
      ],
    );
  }

  test('refresh keeps peers until completion, prunes only absent peers and preserves new arrivals', () async {
    final first = _createDevice(fingerprint: '111');
    final missing = _createDevice(fingerprint: '222');
    final added = _createDevice(fingerprint: '333');
    final ref = createContainer([]);
    final devices = ref.redux(nearbyDevicesProvider);
    await devices.dispatchAsync(RegisterDeviceAction(first));
    await devices.dispatchAsync(RegisterDeviceAction(missing));
    final gate = Completer<void>();
    final scan = devices.dispatchAsync(RefreshDevicesAction(_TestScan(() => gate.future)));
    await Future<void>.delayed(Duration.zero);
    expect(ref.read(nearbyDevicesProvider).devices.values, [first, missing]);
    await devices.dispatchAsync(RegisterDeviceAction(first));
    await devices.dispatchAsync(RegisterDeviceAction(added));
    await devices.dispatchAsync(RefreshDevicesAction(_TestScan(() => Future.value())));
    expect(ref.read(nearbyDevicesProvider).devices.values, [first, missing, added]);
    gate.complete();
    await scan;
    expect(ref.read(nearbyDevicesProvider).devices.values, [first, added]);
    final late = devices.dispatchAsync(RegisterDeviceAction(missing));
    await Future.microtask(() => devices.dispatch(InvalidateNetworkDevices()));
    await late;
    expect(ref.read(nearbyDevicesProvider).devices, isEmpty);
  });

  testWidgets('background replies and single misses cannot evict a live device, repeated misses can', (tester) async {
    final ref = createContainer([]);
    addTearDown(ref.disposeContainer);
    final devices = ref.redux(nearbyDevicesProvider);
    final peer = _createDevice(fingerprint: 'same');
    final old = Completer<bool>();
    var checks = 0;
    devices.notifier.monitorPeers((_, address) async {
      checks++;
      if (checks == 1) return old.future;
      return checks == 3;
    });
    await devices.dispatchAsync(RegisterDeviceAction(peer));
    await tester.pump(PeerPresence.interval);
    expect(checks, 1);
    devices.notifier.setVisible(false);
    old.complete(false);
    await tester.pump(PeerPresence.interval * 3);
    expect(checks, 1);
    expect(ref.read(nearbyDevicesProvider).devices['same'], same(peer));
    devices.notifier.setVisible(true);
    await tester.pump();
    await tester.pump(PeerPresence.retryDelay);
    expect(checks, 3);
    expect(ref.read(nearbyDevicesProvider).devices['same'], same(peer));

    await tester.pump(PeerPresence.interval - PeerPresence.retryDelay);
    expect(checks, 4);
    await devices.dispatchAsync(RegisterDeviceAction(peer));
    await tester.pump(PeerPresence.retryDelay);
    expect(checks, 4);
    expect(ref.read(nearbyDevicesProvider).devices['same'], same(peer));
    await tester.pump(PeerPresence.interval);
    await tester.pump(PeerPresence.retryDelay);
    expect(ref.read(nearbyDevicesProvider).devices, isEmpty);
    devices.notifier.setVisible(false);
  });

  testWidgets('a verified alternate address survives and late replies cannot cross network changes', (tester) async {
    final ref = createContainer([]);
    addTearDown(ref.disposeContainer);
    final devices = ref.redux(nearbyDevicesProvider);
    final peer = _createDevice(fingerprint: 'same');
    final alternative = HttpChannel(host: '192.168.1.3', port: peer.port, https: true);
    final stale = Completer<bool>();
    final visited = <String>[];
    devices.notifier.monitorPeers((id, address) async {
      visited.add(address.host);
      if (visited.length > 3) return stale.future;
      return id == peer.fingerprint && address.host == alternative.host;
    });
    final announced = peer.copyWith(channels: [...peer.channels, alternative.copyWith(https: false), alternative]);
    await devices.dispatchAsync(RegisterDeviceAction(announced));
    await tester.pump(PeerPresence.interval);
    await tester.pump(PeerPresence.retryDelay);
    expect(visited, [peer.ip, peer.ip, alternative.host]);
    expect(ref.read(nearbyDevicesProvider).devices['same']?.ip, alternative.host);
    expect(ref.read(nearbyDevicesProvider).devices['same']?.https, isTrue);
    await tester.pump(PeerPresence.interval);
    devices.dispatch(InvalidateNetworkDevices());
    await devices.dispatchAsync(RegisterDeviceAction(peer));
    stale.complete(false);
    await tester.pump(PeerPresence.retryDelay);
    expect(visited.length, 4);
    expect(ref.read(nearbyDevicesProvider).devices['same'], same(peer));
    devices.notifier.setVisible(false);
  });

  test('failed refresh leaves the previous result intact and permits retry', () async {
    final ref = createContainer([]);
    final devices = ref.redux(nearbyDevicesProvider);
    final first = _createDevice(fingerprint: '111');
    await devices.dispatchAsync(RegisterDeviceAction(first));
    await expectLater(devices.dispatchAsync(RefreshDevicesAction(_TestScan(() => Future.error(StateError('offline'))))), throwsStateError);
    expect(ref.read(nearbyDevicesProvider).devices.values, [first]);
    await devices.dispatchAsync(RefreshDevicesAction(_TestScan(() => Future.value())));
    expect(ref.read(nearbyDevicesProvider).devices, isEmpty);
  });

  test('Should register a confirmed device', () async {
    final device = _createDevice(fingerprint: '111', alias: 'Nice Banana');
    final ref = createContainer([DiscoveryDeviceEvent(device: device)]);

    await ref.redux(nearbyDevicesProvider).dispatchAsync(StartDiscoveryListener());

    expect(ref.read(nearbyDevicesProvider).devices, {'111': device});
    expect(ref.read(discoveryLoggerProvider).map((e) => e.log), ['[DISCOVER] Nice Banana (192.168.1.2, model: Pixel)']);
  });

  test('discovery diagnostics rotate and keep each peer observation on one line', () {
    final ref = createContainer([]);
    addTearDown(ref.disposeContainer);
    final logs = ref.notifier(discoveryLoggerProvider);
    for (var i = 0; i < 201; i++) {
      logs.addLog('device\r\n$i');
    }
    expect(ref.read(discoveryLoggerProvider), hasLength(200));
    expect(ref.read(discoveryLoggerProvider).first.log, 'device 1');
    expect(ref.read(discoveryLoggerProvider).last.log, 'device 200');
  });

  test('Should replace a device by its updated state', () async {
    final untested = _createDevice(fingerprint: '111', outbound: ChannelOutbound.untested);
    final failed = _createDevice(fingerprint: '111', outbound: ChannelOutbound.failed);
    final ref = createContainer([DiscoveryDeviceEvent(device: untested), DiscoveryDeviceEvent(device: failed)]);

    await ref.redux(nearbyDevicesProvider).dispatchAsync(StartDiscoveryListener());

    expect(ref.read(nearbyDevicesProvider).devices, {'111': failed});
  });

  test('Should only log an unreachable device', () async {
    final device = _createDevice(fingerprint: '222', alias: 'Shy Apple');
    final ref = createContainer([DiscoveryUnreachableEvent(device: device, error: 'connection refused')]);

    await ref.redux(nearbyDevicesProvider).dispatchAsync(StartDiscoveryListener());

    expect(ref.read(nearbyDevicesProvider).devices, isEmpty);
    expect(ref.read(nearbyDevicesProvider).allDevices, isEmpty);
    expect(ref.read(discoveryLoggerProvider).map((e) => e.log), ['[UNREACHABLE] Shy Apple (192.168.1.2:53317): connection refused']);
  });

  test('Should keep a confirmed device when it is reported unreachable afterwards', () async {
    final device = _createDevice(fingerprint: '111');
    final ref = createContainer([
      DiscoveryDeviceEvent(device: device),
      DiscoveryUnreachableEvent(
        device: _createDevice(fingerprint: '111', alias: 'Impostor'),
        error: 'timed out',
      ),
    ]);

    await ref.redux(nearbyDevicesProvider).dispatchAsync(StartDiscoveryListener());

    expect(ref.read(nearbyDevicesProvider).devices, {'111': device});
  });
}

Device _createDevice({
  required String fingerprint,
  String alias = 'Nice Banana',
  ChannelOutbound outbound = ChannelOutbound.reachable,
}) {
  return Device(
    signalingId: null,
    ip: '192.168.1.2',
    version: '2.1',
    port: 53317,
    https: true,
    fingerprint: fingerprint,
    alias: alias,
    deviceModel: 'Pixel',
    deviceType: DeviceType.mobile,
    download: false,
    channels: [HttpChannel(host: '192.168.1.2', port: 53317, https: true, outbound: outbound)],
  );
}
