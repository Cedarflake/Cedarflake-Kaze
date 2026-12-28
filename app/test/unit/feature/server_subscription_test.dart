import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/history/domain/history_batches.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/server/web_share_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/logging/http_logs_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

/// Refena 3.5 delivers onChanged only through an attached observer, as
/// production config does. Keep actual server-provider effects in this test.
class _Observer extends RefenaObserver {
  @override
  void handleEvent(RefenaEvent event) {}
}

class _Settings extends Fake implements SettingsState {
  @override
  String get alias => 'fixture';
  @override
  int get port => 53317;
  @override
  bool get https => true;
  @override
  String? get receivePin => 'pin';
  @override
  bool get verifyChecksums => true;
  @override
  String get showToken => 'fixture-show';
  @override
  String get destination => 'fixture';
  @override
  bool get quickSave => true;
  @override
  bool get quickSaveFromFavorites => false;
  @override
  bool get saveToGallery => false;
}

class _Notifications extends Fake implements TransferNotifications {
  @override
  bool get shouldUpdate => false;
  @override
  void start({required String sessionId, required bool receiving}) {}
  @override
  void stop(String sessionId) {}
}

class _SettingsService extends SettingsService {
  _SettingsService() : super(MockPersistenceService());
  @override
  SettingsState init() => _Settings();
}

class _Config extends Fake implements WorkerConfiguration {
  _Config(this.events);
  final List<String> events;
  @override
  void updateServer({
    required String alias,
    required int port,
    required bool https,
    required bool serverRunning,
    required bool download,
    required bool ifChanged,
  }) {
    events.add('sync:$serverRunning:$ifChanged');
  }
}

class _Transport extends Fake implements ServerTransport {
  _Transport(this.events) {
    stream = StreamController<HttpServerEvent>(
      onListen: () {
        events.add('listen');
        listening.complete();
      },
      onCancel: () {
        events.add('cancel-subscription');
      },
    );
  }
  final List<String> events;
  late final StreamController<HttpServerEvent> stream;
  final listening = Completer<void>();
  @override
  Stream<HttpServerEvent> start(ServerStartOptions options) {
    expect((options.pin, options.verifyChecksums, options.showToken), ('pin', true, 'fixture-show'));
    events.add('start-worker');
    return stream.stream;
  }

  @override
  Future<void> stop() async {
    events.add('stop-worker');
    await stream.close();
  }
}

class _LifecycleTransport extends Fake implements ServerTransport {
  final streams = <StreamController<HttpServerEvent>>[];
  final startSlots = List.generate(4, (_) => Completer<void>());
  final stopRequested = Completer<void>();
  final accepted = Completer<HttpServerReceiveConfig>();

  @override
  void decideUpload(String sessionId, HttpServerReceiveConfig? config) {
    if (config != null) accepted.complete(config);
  }

  Completer<void>? stopGate;
  int stops = 0;
  bool failStop = false;

  @override
  Stream<HttpServerEvent> start(ServerStartOptions options) {
    final slot = streams.length;
    final stream = StreamController<HttpServerEvent>(onListen: () => startSlots[slot].complete());
    streams.add(stream);
    return stream.stream;
  }

  @override
  Future<void> stop() async {
    stops++;
    if (!stopRequested.isCompleted) stopRequested.complete();
    if (stopGate != null) await stopGate!.future;
    if (failStop) throw StateError('synthetic stop failed');
  }

  void completeStarts() {
    for (final stream in streams) {
      if (!stream.isClosed) stream.add(HttpServerStartedEvent());
    }
  }

  Future<void> dispose() async {
    if (stopGate?.isCompleted == false) stopGate!.complete();
    for (final stream in streams) {
      if (!stream.isClosed) await stream.close();
    }
  }
}

({RefenaContainer ref, ServerService service, _LifecycleTransport transport}) _lifecycleFixture({
  Duration startupTimeout = const Duration(seconds: 15),
  Duration stopTimeout = const Duration(seconds: 15),
  Future<void> Function(int)? listenerProbe,
  Future<String> Function()? resolveCacheDirectory,
}) {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  final transport = _LifecycleTransport();
  final persistence = MockPersistenceService();
  when(persistence.getReceiveHistory()).thenReturn([]);
  when(persistence.getDeviceNicknames()).thenReturn({});
  when(persistence.isSaveToHistory()).thenReturn(true);
  final ref = RefenaContainer(
    observers: [_Observer()],
    overrides: [
      workerConfigurationProvider.overrideWithBuilder((_) => _Config([])),
      deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'test', androidSdkInt: 33)),
      tvProvider.overrideWithValue(false),
      transferNotificationsProvider.overrideWithValue(_Notifications()),
      serverTransportProvider.overrideWithBuilder((_) => transport),
      settingsProvider.overrideWithNotifier((_) => _SettingsService()),
      persistenceProvider.overrideWithValue(persistence),
      serverProvider.overrideWithNotifier(
        (_) => ServerService(
          startupTimeout: startupTimeout,
          stopTimeout: stopTimeout,
          listenerProbe: listenerProbe ?? (_) async {},
          resolveCacheDirectory: resolveCacheDirectory ?? () async => 'cache',
        ),
      ),
    ],
  );
  addTearDown(() async {
    transport.failStop = false;
    if (transport.stopGate?.isCompleted == false) transport.stopGate!.complete();
    await ref.notifier(serverProvider).stopServer();
    await transport.dispose();
    ref.disposeContainer();
  });
  return (ref: ref, service: ref.notifier(serverProvider), transport: transport);
}

HttpServerFileUploadResultEvent _lateReceipt(String id, {String? sessionId}) => HttpServerFileUploadResultEvent(
  sessionId: sessionId ?? id,
  fileId: 'fixture-file',
  path: 'synthetic-published-path',
  savedToGallery: false,
  error: null,
  cancelled: false,
  receipt: HttpServerPublicationReceipt(
    localBatchId: id,
    senderAlias: 'synthetic sender',
    fileName: 'fixture.bin',
    fileType: FileType.other,
    fileSize: 1,
    timestamp: DateTime.utc(2026),
  ),
);
void main() {
  test('HTTP diagnostics retain recent operations without file paths, tokens, or per-chunk events', () {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final logs = ref.notifier(httpLogsProvider);
    for (var i = 0; i < 200; i++) {
      logs.addLog('request $i');
    }
    logs.observe(HttpServerFileUploadProgressEvent(sessionId: 'private-id', fileId: 'private-file', progress: .5));
    logs.observe(_lateReceipt('private-id'));
    final entries = ref.read(httpLogsProvider);
    expect(entries, hasLength(200));
    expect(entries.first.log, 'request 1');
    expect(entries.last.log, 'Upload published');
    logs.clear();
    expect(ref.read(httpLogsProvider), isEmpty);
  });

  test('concurrent start calls serialize to one native generation', () async {
    final f = _lifecycleFixture();
    final a = f.service.startServer(alias: 'A', port: 53317, https: true);
    final b = f.service.startServer(alias: 'B', port: 53318, https: true);
    try {
      await f.transport.startSlots[0].future;
      f.transport.streams[0].add(HttpServerStartedEvent());
      expect((await a)?.alias, 'A');
      expect(await b.timeout(const Duration(milliseconds: 200)), isNull);
      expect(f.transport.streams.length, 1);
      expect(f.ref.read(serverProvider)?.alias, 'A');
    } finally {
      f.transport.completeStarts();
      await Future.wait([a, b]);
    }
  });

  test('a queued receiver switch cannot stop a replacement listener', () async {
    final f = _lifecycleFixture();
    final first = f.service.startServerFromSettings();
    await f.transport.startSlots.first.future;
    f.transport.streams.first.add(HttpServerStartedEvent());
    final visible = await first;
    final replacement = f.service.restartServer(alias: 'other', port: 53318, https: true);
    final toggle = f.service.setReceiving(enabled: false, expected: visible);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    final second = await replacement;
    await toggle;
    expect(f.ref.read(serverProvider), same(second));
    expect(f.ref.read(receiverChangeProvider), ReceiverChange.interrupted);
    expect(f.transport.stops, 1);
    await f.service.setReceiving(enabled: false, expected: visible);
    expect(f.transport.stops, 1);
    await f.service.setReceiving(enabled: false, expected: second);
    expect(f.transport.stops, 2);
    expect(f.ref.read(serverProvider), isNull);
  });

  test('the receiver switch cannot interrupt an incoming request still resolving its cache directory', () async {
    final resolving = Completer<void>();
    final directory = Completer<String>();
    final f = _lifecycleFixture(
      resolveCacheDirectory: () {
        resolving.complete();
        return directory.future;
      },
    );
    final starting = f.service.startServerFromSettings();
    await f.transport.startSlots.first.future;
    final stream = f.transport.streams.first;
    stream.add(HttpServerStartedEvent());
    final online = await starting;
    stream.add(
      HttpServerPrepareUploadEvent(
        sessionId: 'preparing',
        ip: '192.0.2.1',
        info: Device.empty,
        senderFingerprint: null,
        files: const {'a': FileDto(id: 'a', fileName: 'report', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null)},
      ),
    );
    await resolving.future.timeout(const Duration(seconds: 2));
    expect(f.ref.read(serverProvider)?.session, isNull);
    await f.service.setReceiving(enabled: false, expected: online);
    expect(f.ref.read(serverProvider), same(online));
    expect(f.transport.stops, 0);
    stream.add(HttpServerPrepareUploadAbortedEvent(sessionId: 'preparing'));
    await Future<void>.delayed(Duration.zero);
    directory.complete('cache');
    await f.service.setReceiving(enabled: false, expected: online);
    expect(f.transport.stops, 1);
    expect(f.ref.read(receiverChangeProvider), ReceiverChange.stopped);
  });

  test('the local device switch leaves browser sharing in control of its listener', () async {
    final f = _lifecycleFixture();
    final starting = f.service.startServer(alias: 'A', port: 53317, https: true, web: const WebShareUpload(pin: null));
    await f.transport.startSlots.first.future;
    f.transport.streams.first.add(HttpServerStartedEvent());
    final current = await starting;
    await f.service.setReceiving(enabled: false, expected: current);
    expect(f.ref.read(serverProvider), same(current));
    expect(f.transport.stops, 0);
    expect(f.ref.read(receiverInUseProvider), isTrue);
  });

  test('a failed stop can be confirmed again without starting a new listener', () async {
    final f = _lifecycleFixture();
    final starting = f.service.startServerFromSettings();
    await f.transport.startSlots.first.future;
    f.transport.streams.first.add(HttpServerStartedEvent());
    final online = await starting;
    f.transport.failStop = true;
    await f.service.setReceiving(enabled: false, expected: online);
    expect(f.ref.read(receiverChangeProvider), ReceiverChange.stopFailed);
    expect(f.ref.read(serverProvider), isNull);
    f.transport.failStop = false;
    await f.service.setReceiving(enabled: false, expected: null);
    expect(f.ref.read(receiverChangeProvider), ReceiverChange.stopped);
    expect(f.transport.stops, 2);
    expect(f.transport.streams, hasLength(1));
    final start = f.service.setReceiving(enabled: true, expected: null);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    await start;
    expect(f.ref.read(serverProvider)?.alias, 'fixture');
    expect(f.ref.read(receiverChangeProvider), isNull);
  });

  test('event stream closed before Started fails promptly rather than blocking the server lifecycle', () async {
    final f = _lifecycleFixture();
    final starting = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    final expected = expectLater(starting.timeout(const Duration(milliseconds: 200)), throwsStateError);
    await f.transport.streams[0].close();
    await expected;
    expect(f.ref.read(serverProvider), isNull);
  });

  for (final removal in ['delete', 'clear', 'evict']) {
    test('a late receipt cannot restore removed history ($removal)', () async {
      final f = _lifecycleFixture();
      final start = f.service.startServerFromSettings();
      await f.transport.startSlots.first.future;
      final stream = f.transport.streams.single;
      stream.add(HttpServerStartedEvent());
      await start;

      final inline = removal == 'clear';
      final file = FileDto(
        id: 'fixture-file',
        fileName: 'fixture.bin',
        size: 1,
        fileType: inline ? FileType.text : FileType.other,
        hash: null,
        preview: inline ? 'x' : null,
        metadata: null,
      );
      stream.add(
        HttpServerPrepareUploadEvent(sessionId: 'sender', ip: '192.0.2.1', info: Device.empty, senderFingerprint: null, files: {file.id: file}),
      );
      final batch = (await f.transport.accepted.future.timeout(const Duration(seconds: 1))).localBatchId;
      if (!inline) stream.add(HttpServerFileUploadEvent(sessionId: 'sender', localBatchId: batch, fileId: file.id, file: file));
      final recorded = f.ref.stream(receiveHistoryProvider).firstWhere((e) => e.next.firstOrNull?.batchId == batch);
      await f.service.stopServer();
      await recorded.timeout(const Duration(seconds: 1));
      final history = f.ref.redux(receiveHistoryProvider);
      final pending = f.ref.read(receiveHistoryProvider).single;
      expect(pending.incomingOutcome, ReceiveOutcome.interrupted);
      switch (removal) {
        case 'delete':
          await history.dispatchAsync(RemoveHistoryEntryAction(pending.id, batchId: pending.batchId));
        case 'clear':
          await history.dispatchAsync(RemoveAllHistoryEntriesAction());
        case 'evict':
          for (var i = 0; i < maxHistoryBatches; i++) {
            await history.dispatchAsync(AddUnreceivedItemsAction([pending.copyWith(batchId: 'new-$i')]));
          }
      }
      expect(f.ref.read(receiveHistoryProvider).any((entry) => entry.batchId == batch), isFalse);
      final ledger = f.ref.read(incomingHistoryLedgerProvider);
      expect(ledger.length, 1);
      if (!inline) {
        stream.add(HttpServerSessionEndEvent(sessionId: 'sender', localBatchId: batch, reason: ServerSessionEndReason.expired));
      }
      final barrier = f.ref.stream(receiveHistoryProvider).firstWhere((e) => e.next.firstOrNull?.batchId == 'other');
      stream.add(
        inline
            ? HttpServerSessionEndEvent(
                sessionId: 'sender',
                localBatchId: batch,
                reason: ServerSessionEndReason.finished,
                inlineReceipt: (message: 'x', senderAlias: 'synthetic sender'),
              )
            : _lateReceipt(batch, sessionId: 'sender'),
      );
      stream.add(_lateReceipt('other'));
      await barrier.timeout(const Duration(seconds: 1));
      expect(ledger.length, 0);
      final committed = f.ref.read(receiveHistoryProvider);
      expect(committed.any((entry) => entry.batchId == batch), isFalse);
      expect(committed.last.batchId, removal == 'evict' ? 'new-1' : 'other');
      expect(f.ref.read(currentReceiveBatchProvider), isEmpty);
    });
  }

  test('stop retains late granted receipt until native retirement acknowledges', () async {
    final f = _lifecycleFixture();
    final start = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await start;
    f.transport.stopGate = Completer<void>();
    final stop = f.service.stopServer();
    try {
      await f.transport.stopRequested.future;
      final historyCommitted = f.ref.stream(receiveHistoryProvider).firstWhere((e) => e.next.any((entry) => entry.batchId == 'A-receipt'));
      f.transport.streams[0].add(_lateReceipt('A-receipt'));
      await historyCommitted.timeout(const Duration(milliseconds: 200));
      expect(f.ref.read(receiveHistoryProvider).single.batchId, 'A-receipt');
    } finally {
      f.transport.stopGate!.complete();
      await stop;
    }
    expect(f.ref.read(serverProvider), isNull);
  });

  test('retired generation carries only its durable receipt, never restarts or mutates new server B', () async {
    final f = _lifecycleFixture();
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    final original = (await first)!;
    expect(f.service.ownsListener(original), isTrue);
    final replacement = f.service.restartServer(alias: 'B', port: 53318, https: true);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    final current = (await replacement)!;
    expect(f.service.ownsListener(original), isFalse);
    expect(f.service.ownsListener(current), isTrue);
    expect(f.service.ownsListener(current.copyWith(alias: current.alias)), isFalse);
    // Even if the last accepted preview still belongs to A, a retired-generation receipt is history-only.
    f.ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: 'late-A', localBatchId: 'late-A');
    final committed = f.ref.stream(receiveHistoryProvider).firstWhere((e) => e.next.any((entry) => entry.batchId == 'late-A'));
    f.transport.streams[0].add(HttpServerListenerFailedEvent(error: 'retired A socket'));
    f.transport.streams[0].add(_lateReceipt('late-A'));
    await committed.timeout(const Duration(milliseconds: 200));
    expect(f.ref.read(currentReceiveBatchProvider), isEmpty);
    final preview = f.ref.notifier(currentReceiveBatchProvider);
    final bEntry = f.ref.read(receiveHistoryProvider).single.copyWith(batchId: 'current-B', id: 'current-file');
    preview.beginSession(sessionId: 'B', localBatchId: 'current-B');
    preview.record('B', bEntry, boundReceipt: true);
    final secondReceipt = f.ref.stream(receiveHistoryProvider).firstWhere((e) => e.next.any((entry) => entry.batchId == 'another-late-A'));
    f.transport.streams[0].add(_lateReceipt('another-late-A'));
    await secondReceipt.timeout(const Duration(milliseconds: 200));
    expect(f.ref.read(currentReceiveBatchProvider), [bEntry]);
    expect(f.ref.read(serverProvider)?.alias, 'B');
    expect(f.ref.read(serverProvider)?.port, 53318);
    expect(f.ref.read(httpLogsProvider).map((entry) => entry.log), ['Listener started', 'Listener stopped', 'Listener started']);
    expect(f.transport.streams.length, 2);
    expect(f.transport.stops, 1);
  });

  test('unacknowledged stop does not advertise online or allow a replacement until actual stop', () async {
    final f = _lifecycleFixture();
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await first;
    f.transport.failStop = true;
    await expectLater(f.service.stopServer(), throwsStateError);
    expect(f.ref.read(serverProvider), isNull);
    await expectLater(f.service.startServer(alias: 'B', port: 53318, https: true), throwsStateError);
    expect(f.transport.streams.length, 1);

    f.transport.failStop = false;
    await f.service.stopServer();
    final next = f.service.startServer(alias: 'B', port: 53318, https: true);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    expect((await next)?.alias, 'B');
  });
  test('startup deadline retires dispatched worker rather than hanging the queue', () async {
    final f = _lifecycleFixture(startupTimeout: const Duration(milliseconds: 30));
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    await expectLater(first, throwsA(isA<TimeoutException>()));
    expect(f.transport.stops, 1);
    expect(f.ref.read(serverProvider), isNull);
    // A late Started from the timed-out generation cannot resurrect state.
    f.transport.streams[0].add(HttpServerStartedEvent());
    final next = f.service.startServer(alias: 'B', port: 53318, https: true);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    expect((await next)?.alias, 'B');
  });

  test('stop timeout retains one native retirement operation; later acknowledgement allows B', () async {
    final f = _lifecycleFixture(stopTimeout: const Duration(milliseconds: 30));
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await first;
    f.transport.stopGate = Completer<void>();
    await expectLater(f.service.stopServer(), throwsA(isA<TimeoutException>()));
    expect(f.transport.stops, 1);
    expect(f.ref.read(serverProvider), isNull);
    await expectLater(f.service.startServer(alias: 'B', port: 53318, https: true), throwsA(isA<TimeoutException>()));
    expect(f.transport.stops, 1);
    final rejoin = f.service.stopServer();
    f.transport.stopGate!.complete();
    await rejoin;
    expect(f.transport.stops, 1);
    final next = f.service.startServer(alias: 'B', port: 53318, https: true);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    expect((await next)?.alias, 'B');
  });

  test('stale listener probe failure from A cannot restart an already installed B', () async {
    final probeStarted = Completer<void>();
    final probe = Completer<void>();
    final f = _lifecycleFixture(
      listenerProbe: (_) {
        probeStarted.complete();
        return probe.future;
      },
    );
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await first;
    final checking = f.service.ensureRunning();
    await probeStarted.future;
    final replacement = f.service.restartServer(alias: 'B', port: 53318, https: true);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    await replacement;
    probe.completeError(StateError('old A listener failed'));
    await checking;
    expect(f.transport.streams.length, 2);
    expect(f.transport.stops, 1);
    expect(f.ref.read(serverProvider)?.alias, 'B');
  });
  test('Settings Start entry rejoins the original stop after a late acknowledgement, without a second stop command', () async {
    final f = _lifecycleFixture(stopTimeout: const Duration(milliseconds: 30));
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await first;
    f.transport.stopGate = Completer<void>();
    await expectLater(f.service.stopServer(), throwsA(isA<TimeoutException>()));
    expect(f.ref.read(serverProvider), isNull);
    expect(f.transport.stops, 1);
    // The offline Settings Start action calls startServerFromSettings, not
    // Stop again, so this entry itself must safely rejoin the old operation.
    f.transport.stopGate!.complete();
    final starting = f.service.startServerFromSettings();
    final check = expectLater(starting, completion(isNotNull));
    await f.transport.startSlots[1].future.timeout(const Duration(milliseconds: 200));
    f.transport.streams[1].add(HttpServerStartedEvent());
    await check;
    expect(f.ref.read(serverProvider)?.alias, 'fixture');
    expect(f.transport.stops, 1);
  });

  test('Settings Start cannot bypass a still-unacknowledged native stop and has a bounded rejoin', () async {
    final f = _lifecycleFixture(stopTimeout: const Duration(milliseconds: 30));
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await first;
    f.transport.stopGate = Completer<void>();
    await expectLater(f.service.stopServer(), throwsA(isA<TimeoutException>()));
    await expectLater(f.service.startServerFromSettings(), throwsA(isA<TimeoutException>()));
    expect(f.transport.streams.length, 1);
    expect(f.transport.stops, 1);
    expect(f.ref.read(serverProvider), isNull);
    f.transport.stopGate!.complete();
    await f.service.stopServer();
  });

  test('a hanging probe from retired A does not suppress B probe', () async {
    final aProbe = Completer<void>();
    final bProbe = Completer<void>();
    final bEntered = Completer<void>();
    final f = _lifecycleFixture(
      listenerProbe: (port) {
        if (port == 53317) return aProbe.future;
        bEntered.complete();
        return bProbe.future;
      },
    );
    final a = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    await a;
    final checkA = f.service.ensureRunning();
    final b = f.service.restartServer(alias: 'B', port: 53318, https: true);
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    await b;
    final checkB = f.service.ensureRunning();
    try {
      await bEntered.future.timeout(const Duration(milliseconds: 200));
      expect(f.ref.read(serverProvider)?.alias, 'B');
    } finally {
      aProbe.complete();
      bProbe.complete();
      await Future.wait([checkA, checkB]);
    }
  });
  test('duplicate listener failure and stream end coalesce into one exact restart', () async {
    final f = _lifecycleFixture();
    final first = f.service.startServer(alias: 'A', port: 53317, https: true);
    await f.transport.startSlots[0].future;
    f.transport.streams[0].add(HttpServerStartedEvent());
    final original = await first;
    final recovered = f.ref.stream(serverProvider).firstWhere((event) => event.next != null && !identical(event.next, original));
    f.transport.streams[0].add(HttpServerListenerFailedEvent(error: 'first failure'));
    f.transport.streams[0].add(HttpServerListenerFailedEvent(error: 'duplicate failure'));
    await f.transport.streams[0].close();
    await f.transport.startSlots[1].future;
    f.transport.streams[1].add(HttpServerStartedEvent());
    await recovered.timeout(const Duration(seconds: 1));
    expect(f.transport.streams.length, 2);
    expect(f.transport.stops, 1);
    expect(f.ref.read(serverProvider)?.alias, 'A');
  });
  for (final fail in [false, true]) {
    test('server sync precedes listen; native stop precedes subscription retirement (failed start: $fail)', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final events = <String>[];
      final transport = _Transport(events);
      addTearDown(transport.stream.close);
      final ref = RefenaContainer(
        observers: [_Observer()],
        overrides: [
          workerConfigurationProvider.overrideWithBuilder((_) => _Config(events)),
          serverTransportProvider.overrideWithBuilder((_) => transport),
          settingsProvider.overrideWithNotifier((_) => _SettingsService()),
        ],
      );
      addTearDown(ref.disposeContainer);
      final server = ref.notifier(serverProvider);
      final starting = server.startServer(alias: 'fixture', port: 53317, https: true);
      final check = fail ? expectLater(starting, throwsStateError) : starting;
      await transport.listening.future;
      expect(events, ['sync:true:false', 'start-worker', 'listen']);
      expect(ref.read(serverProvider), isNull);
      if (fail) {
        transport.stream.addError(StateError('fixture bind failed'));
        await check;
        expect(events, ['sync:true:false', 'start-worker', 'listen', 'stop-worker', 'cancel-subscription', 'sync:false:false']);
        expect(ref.read(serverProvider), isNull);
      } else {
        transport.stream.add(HttpServerStartedEvent());
        await check;
        expect(ref.read(serverProvider)?.port, 53317);
        await server.stopServer();
        expect(events, ['sync:true:false', 'start-worker', 'listen', 'sync:true:true', 'stop-worker', 'cancel-subscription', 'sync:false:true']);
        expect(ref.read(serverProvider), isNull);
      }
    });
  }
}
