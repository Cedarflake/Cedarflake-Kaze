import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart' as app_device;
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/discovery_event.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart' as config_dto;
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/discovery.dart';
import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/src/isolate/dto/discovery_config.dart';
import 'package:localsend_isolates/src/isolate/dto/discovery_contract.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:localsend_isolates/src/isolate/dto/sync_provider.dart';
import 'package:localsend_isolates/src/isolate/parent/actions.dart';
import 'package:localsend_isolates/src/isolate/parent/parent_isolate_provider.dart';
import 'package:localsend_isolates/src/task/discovery/discovery.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:typed_isolates/typed_isolates.dart';

class _SyncState extends Fake implements SyncState {}

class _DiscoveryChannel extends Fake
    implements IsolateConnector<IsolateTaskStreamResult<DiscoveryResult>, SendToIsolateData<IsolateTask<DiscoveryTask>>> {
  final events = StreamController<IsolateTaskStreamResult<DiscoveryResult>>.broadcast(sync: true);
  late int listener;
  int? restartId;

  @override
  Stream<IsolateTaskStreamResult<DiscoveryResult>> get receiveFromIsolate => events.stream;

  @override
  void sendToIsolate(SendToIsolateData<IsolateTask<DiscoveryTask>> message) {
    final task = message.data!;
    if (task.data is DiscoveryListenTask) listener = task.id;
    if (task.data is DiscoveryRestartTask) restartId = task.id;
  }

  void emit(String ip) {
    final event = DiscoveryDeviceEvent(device: app_device.Device.empty.copyWith(ip: ip));
    events.add(
      IsolateTaskStreamResult.event(
        id: listener,
        data: DiscoveryEventResult(event: event, restartId: restartId),
      ),
    );
  }
}

DiscoveryConfig configuration({bool serverRunning = true, int port = 53317, String alias = 'fixture'}) => DiscoveryConfig(
  securityContext: const StoredSecurityContext(privateKey: '', publicKey: '', certificate: '', certificateHash: 'fixture'),
  deviceInfo: DeviceInfoResult(deviceType: app_device.DeviceType.desktop, deviceModel: 'fixture', androidSdkInt: null),
  alias: alias,
  port: port,
  networkWhitelist: null,
  networkBlacklist: null,
  protocol: config_dto.ProtocolType.http,
  multicastGroup: '224.0.0.167',
  discoveryTimeout: 1000,
  serverRunning: serverRunning,
  download: false,
);

class _Discovery extends Fake implements RsDiscovery {
  final bound = Completer<String?>();
  final scanned = Completer<void>();
  final events = StreamController<RsDiscoveryEvent>();
  int announcements = 0;
  int scans = 0;
  int stops = 0;
  int logQueries = 0;
  final answerAnnouncements = <bool>[];
  final logResult = Completer<List<RsDeviceLog>>();

  @override
  Future<List<RsDeviceLog>> deviceLogs({required String fingerprint}) {
    expect(fingerprint, 'peer');
    logQueries++;
    return logResult.future;
  }

  @override
  Future<void> stop() async {
    stops++;
    if (events.hasListener) await events.close();
  }

  @override
  Future<String?> multicastError() => bound.future;

  @override
  Stream<RsDiscoveryEvent> listen() => events.stream;

  @override
  Future<void> setAnswerAnnouncements({required bool answer}) async => answerAnnouncements.add(answer);

  @override
  Future<void> announce() async => announcements++;

  @override
  Future<void> discoverStaged({
    required List<RsDeviceChannel> channels,
    required List<String> interfaceIps,
    required int port,
    required ProtocolType protocol,
    required BigInt graceMs,
  }) {
    expect(events.hasListener, isTrue);
    expect(interfaceIps, ['192.168.1.44']);
    expect(channels.single.host, '192.168.1.2');
    scans++;
    return scanned.future;
  }
}

void main() {
  test('queued observations from previous networks cannot repopulate an invalidated device list', () async {
    final channel = _DiscoveryChannel();
    final state = ParentIsolateState(syncState: _SyncState(), discovery: channel, httpUpload: null, httpServer: null);
    final ref = RefenaContainer(overrides: [parentIsolateProvider.overrideWithNotifier((_) => IsolateController(initialState: state))]);
    addTearDown(ref.disposeContainer);
    addTearDown(channel.events.close);
    final worker = ref.redux(parentIsolateProvider);
    final results = worker.dispatchTakeResult(IsolateDiscoveryListenAction()).toList();
    channel.emit('192.168.1.2');
    worker.dispatch(IsolateDiscoveryRestartAction());
    channel.emit('192.168.2.2');
    worker.dispatch(IsolateDiscoveryRestartAction());
    channel.emit('192.168.3.2');
    channel.events.add(IsolateTaskStreamResult.done(id: channel.listener));
    expect((await results).whereType<DiscoveryDeviceEvent>().map((e) => e.device.ip), ['192.168.3.2']);
  });

  late DiscoveryConfig current;
  late StreamController<bool> runningChanges;
  setUp(() {
    current = configuration();
    runningChanges = StreamController<bool>.broadcast();
    addTearDown(runningChanges.close);
  });

  DiscoveryService create(Future<RsDiscovery> Function(DiscoveryConfig) open) => DiscoveryService(
    configuration: () => current,
    runningChanges: () => runningChanges.stream,
    open: open,
  );

  Future<void> scan(DiscoveryService service) => service.discoverStaged(
    favorites: [('192.168.1.2', 53317)],
    networkInterfaces: ['192.168.1.44'],
    port: 53317,
    https: true,
    grace: const Duration(seconds: 1),
  );

  for (final alreadyBound in [false, true]) {
    test('engine retirement stops native discovery without restarting (already bound: $alreadyBound)', () async {
      final handle = _Discovery();
      var opens = 0;
      final service = create((_) async {
        opens++;
        return handle;
      });
      final listener = service.startListener().drain<void>();
      if (alreadyBound) {
        handle.bound.complete(null);
        await Future<void>.delayed(Duration.zero);
      }
      final stopping = service.stopListener();
      if (!alreadyBound) {
        expect(handle.stops, 0);
        handle.bound.complete(null);
      }
      await stopping.timeout(const Duration(seconds: 1));
      await listener.timeout(const Duration(seconds: 1));
      service.restartListener();
      await service.startListener().drain<void>();
      expect(opens, 1);
      expect(handle.stops, 1);
      expect(handle.announcements, alreadyBound ? 1 : 0);
    });
  }

  test('device logs wait for the listener to bind and only return an actual empty result', () async {
    final handle = _Discovery();
    final service = create((_) async => handle);
    final listener = service.startListener().drain<void>();
    final pending = service.deviceLogs('peer');
    await Future<void>.delayed(Duration.zero);
    expect(handle.logQueries, 0);
    handle.bound.complete(null);
    await Future<void>.delayed(Duration.zero);
    expect(handle.logQueries, 1);
    handle.logResult.complete([]);
    expect(await pending, isEmpty);
    await service.stopListener();
    await listener;
    await expectLater(service.deviceLogs('peer'), throwsStateError);
  });

  test('device logs fail if the engine stops during binding', () async {
    final handle = _Discovery();
    final service = create((_) async => handle);
    final listener = service.startListener().drain<void>();
    final pending = expectLater(service.deviceLogs('peer'), throwsStateError);
    final stopping = service.stopListener();
    handle.bound.complete(null);
    await pending;
    await stopping;
    await listener;
    expect(handle.logQueries, 0);
  });

  test('an in-flight log request cannot report an empty result for a stopped listener', () async {
    final handle = _Discovery();
    final service = create((_) async => handle);
    final listener = service.startListener().drain<void>();
    handle.bound.complete(null);
    await Future<void>.delayed(Duration.zero);
    final pending = expectLater(service.deviceLogs('peer'), throwsStateError);
    expect(handle.logQueries, 1);
    await service.stopListener();
    handle.logResult.complete([]);
    await pending;
    await listener;
  });

  test('the first scan cannot report no devices while the discovery listener is still binding', () async {
    final handle = _Discovery();
    final service = create((_) async => handle);
    final subscription = service.startListener().listen((_) {});
    addTearDown(subscription.cancel);
    var finished = false;
    final pending = scan(service).whenComplete(() => finished = true);
    await Future<void>.delayed(Duration.zero);
    expect(finished, isFalse);
    expect(handle.scans, 0);
    handle.bound.complete(null);
    await Future<void>.delayed(Duration.zero);
    expect(handle.scans, 1);
    expect(handle.announcements, 0);
    expect(finished, isFalse);
    handle.scanned.complete();
    await pending.timeout(const Duration(seconds: 1));
    expect(finished, isTrue);
  });

  test('a failed bind releases a waiting scan and a restart can discover devices', () async {
    final handle = _Discovery();
    final first = Completer<RsDiscovery>();
    var attempts = 0;
    final service = create((_) => attempts++ == 0 ? first.future : Future.value(handle));
    final subscription = service.startListener().listen((_) {});
    addTearDown(subscription.cancel);
    final failed = expectLater(scan(service), throwsStateError);
    first.completeError(StateError('offline'));
    await failed.timeout(const Duration(seconds: 1));
    service.restartListener();
    handle.bound.complete(null);
    await Future<void>.delayed(Duration.zero);
    expect(handle.announcements, 1);
    handle.scanned.complete();
    await scan(service);
    expect(handle.scans, 1);
  });

  test('configuration snapshot owns its lists and carries all values without the sync provider', () {
    final allowed = ['fixture-interface'];
    final blocked = ['blocked'];
    final state = SyncState(
      rootIsolateToken: Object(),
      securityContext: const StoredSecurityContext(privateKey: 'fixture-private', publicKey: 'public', certificate: 'cert', certificateHash: 'hash'),
      deviceInfo: DeviceInfoResult(deviceType: app_device.DeviceType.mobile, deviceModel: 'fixture', androidSdkInt: 30),
      alias: 'receiver',
      port: 1234,
      networkWhitelist: allowed,
      networkBlacklist: blocked,
      protocol: config_dto.ProtocolType.https,
      multicastGroup: '239.1.2.3',
      discoveryTimeout: 42,
      serverRunning: true,
      download: true,
    );
    final config = DiscoveryConfig.fromSyncState(state);
    allowed.add('late');
    blocked.clear();
    expect(config.networkWhitelist, ['fixture-interface']);
    expect(config.networkBlacklist, ['blocked']);
    expect(() => config.networkWhitelist!.add('invalid'), throwsUnsupportedError);
    expect(config.alias, state.alias);
    expect(config.port, state.port);
    expect(config.protocol, state.protocol);
    expect(config.multicastGroup, state.multicastGroup);
    expect(config.deviceInfo, same(state.deviceInfo));
    expect(config.securityContext, same(state.securityContext));
    expect(config.discoveryTimeout, state.discoveryTimeout);
    expect(config.serverRunning, state.serverRunning);
    expect(config.download, state.download);
  });

  test('binding reads latest server running state and active handle observes running transitions', () async {
    final handle = _Discovery();
    final service = create((_) async => handle);
    final listener = service.startListener().drain<void>();
    current = configuration(serverRunning: false);
    runningChanges.add(false);
    handle.bound.complete(null);
    await Future<void>.delayed(Duration.zero);
    expect(handle.answerAnnouncements, [false]);
    current = configuration(serverRunning: true);
    runningChanges.add(true);
    await Future<void>.delayed(Duration.zero);
    expect(handle.answerAnnouncements, [false, true]);
    await service.stopListener();
    await listener;
  });

  for (final oldBindFails in [false, true]) {
    test('a restart during bind moves the pending scan to the latest network (old bind fails: $oldBindFails)', () async {
      final old = _Discovery();
      final currentHandle = _Discovery()..bound.complete(null);
      final opened = <int>[];
      final service = create((config) async {
        opened.add(config.port);
        return opened.length == 1 ? old : currentHandle;
      });
      final listener = service.startListener().drain<void>();
      addTearDown(() async {
        await service.stopListener();
        await listener;
      });
      currentHandle.scanned.complete();
      old.scanned.complete();
      final pending = scan(service);
      for (final port in [53318, 53319]) {
        current = configuration(port: port);
        service.restartListener();
      }
      if (oldBindFails) {
        old.bound.completeError(StateError('old network disappeared'));
      } else {
        old.bound.complete(null);
      }
      await pending.timeout(const Duration(seconds: 2));
      expect(opened, [53317, 53319]);
      expect((old.stops, old.scans, old.announcements), (1, 0, 0));
      expect((currentHandle.scans, currentHandle.announcements), (1, 0));
    });
  }

  test('coalesced restarts use the newest config and mark observations before queuing them', () async {
    final old = _Discovery();
    final next = _Discovery();
    final opened = <DiscoveryConfig>[];
    final service = create((config) async {
      opened.add(config);
      return opened.length == 1 ? old : next;
    });
    const observed = RsDiscoveryEvent.device(
      RsStoredDevice(
        alias: 'peer',
        version: '2.1',
        fingerprint: 'peer',
        download: false,
        channels: [RsStoredChannel(host: '192.168.1.2', port: 53317, protocol: ProtocolType.https, outbound: RsOutbound.reachable)],
      ),
    );
    final ready = Completer<void>();
    next.events.onListen = ready.complete;
    final listener = service.startListener().map((observation) => observation.restartId).toList();
    old.bound.complete(null);
    await Future<void>.delayed(Duration.zero);
    old.events.add(observed);
    await Future<void>.delayed(Duration.zero);
    current = configuration(port: 53318, alias: 'new');
    service.restartListener(restartId: 21);
    service.restartListener(restartId: 22);
    next.bound.complete(null);
    await ready.future;
    next.events.add(observed);
    await Future<void>.delayed(Duration.zero);
    expect(opened.map((config) => config.port), [53317, 53318]);
    expect(opened.map((config) => config.alias), ['fixture', 'new']);
    await service.stopListener();
    expect(await listener, [null, 22]);
    expect(old.stops, 1);
    expect(next.stops, 1);
  });
}
