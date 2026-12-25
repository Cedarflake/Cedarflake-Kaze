import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/api/discovery.dart';
import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
import 'package:localsend_isolates/src/task/discovery/discovery.dart';
import 'package:refena_flutter/refena_flutter.dart';

class _Sync extends Fake implements SyncState {
  @override
  bool get serverRunning => true;
  @override
  int get port => 53317;
  @override
  String get multicastGroup => '224.0.0.167';
}

class _Discovery extends Fake implements RsDiscovery {
  final bound = Completer<String?>();
  final scanned = Completer<void>();
  final events = StreamController<RsDiscoveryEvent>();
  int announcements = 0;
  int scans = 0;
  int stops = 0;
  int logQueries = 0;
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
  late RefenaContainer ref;
  setUp(() {
    ref = RefenaContainer(overrides: [syncProvider.overrideWithNotifier((_) => SyncService(initial: _Sync()))]);
    addTearDown(ref.disposeContainer);
  });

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
      final service = DiscoveryService(
        ref,
        open: (_) async {
          opens++;
          return handle;
        },
      );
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
    final service = DiscoveryService(ref, open: (_) async => handle);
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
    final service = DiscoveryService(ref, open: (_) async => handle);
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
    final service = DiscoveryService(ref, open: (_) async => handle);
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
    final service = DiscoveryService(ref, open: (_) async => handle);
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
    final service = DiscoveryService(ref, open: (_) => attempts++ == 0 ? first.future : Future.value(handle));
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
}
