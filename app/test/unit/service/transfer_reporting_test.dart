import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/history/application/incoming_history_recorder.dart';
import 'package:localsend_app/feature/history/application/outgoing_history_recorder.dart';
import 'package:localsend_app/feature/history/domain/history_batches.dart';
import 'package:localsend_app/feature/history/domain/outgoing_history_generation.dart';
import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/feature/transfer/application/transfer_progress_reporter.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/util/native/transfer_notifications.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/notification_progress.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_speed_helper.dart';
import 'package:localsend_isolates/util/foreground_service.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../mocks.mocks.dart';

class _NotificationSink extends Fake implements TransferNotifications {
  @override
  bool shouldUpdate = false;
  final reports = <(String, int, int, int?, int?)>[];
  @override
  void update({required String sessionId, required NotificationProgress Function() read}) {
    final sample = read();
    reports.add((sessionId, sample.currentBytes, sample.totalBytes, sample.startTime, sample.endTime));
  }
}

void main() {
  test('a dismissed notification request can retry but a refusal never blocks or interrupts later transfers', () async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    SharedPreferences.setMockInitialValues({});
    const channel = MethodChannel('flutter_foreground_task/methods');
    var prompts = 0;
    var starts = 0;
    var running = false;
    final messenger = binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'checkNotificationPermission':
          return 1; // The plugin reports denied even before the first prompt.
        case 'requestNotificationPermission':
          if (++prompts == 1) throw PlatformException(code: 'PermissionRequestCancelledException');
          return 1;
        case 'isRunningService':
          return running;
        case 'startService':
          starts++;
          running = true;
          return null;
        case 'stopService':
          running = false;
          return null;
        default:
          throw MissingPluginException(call.method);
      }
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });
    for (var batch = 0; batch < 3; batch++) {
      ForegroundService.start(channelName: 'Transfers', title: 'Sending', text: 'Sample');
      expect(await ForegroundService.settleStart(), isTrue);
      ForegroundService.stop();
      expect(await ForegroundService.settleStart(), isFalse);
    }
    expect(prompts, 2);
    expect(starts, 3);
  });

  testWidgets('shared notification retains both trailing reports, expires on byte progress and retires pending reads', (tester) async {
    const channel = MethodChannel('flutter_foreground_task/methods');
    final messenger = tester.binding.defaultBinaryMessenger;
    final updates = <String>[];
    var running = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'checkNotificationPermission':
          throw PlatformException(code: 'PermissionRequestCancelledException');
        case 'isRunningService':
          return running;
        case 'startService':
          running = true;
        case 'stopService':
          running = false;
        case 'updateService':
          updates.add(call.arguments['notificationContentText'] as String);
        default:
          throw MissingPluginException(call.method);
      }
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    TransferNotification.init(notificationStrings);
    final ref = RefenaContainer(
      overrides: [
        fileTransferProvider.overrideWithNotifier(
          (_) => FileTransferNotifier(elapsedMilliseconds: () => tester.binding.clock.now().millisecondsSinceEpoch),
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final progress = ref.notifier(fileTransferProvider);
    const notifications = NativeTransferNotifications();
    final reporter = TransferProgressReporter(progress: () => progress, notifications: () => notifications);
    const size = 4000000;
    final a = sendSession({'file': sending(file('file', size))}).copyWith(startTime: DateTime.now().millisecondsSinceEpoch - 5000);
    final b = a.copyWith(sessionId: 'second');
    void start(SendSessionState session) {
      notifications.start(sessionId: session.sessionId, receiving: false);
      progress.beginFile(sessionId: session.sessionId, fileId: 'file', size: size);
    }

    void report(SendSessionState session, double value) {
      progress.setProgress(sessionId: session.sessionId, fileId: 'file', progress: value);
      reporter.reportSend(session);
    }

    try {
      start(a);
      report(a, .25);
      expect(await ForegroundService.settleStart(), isTrue);
      await tester.pump(const Duration(milliseconds: 400));
      expect(updates.last, startsWith('25%'));
      start(b);
      report(a, .45);
      report(b, .25);
      await tester.pump(const Duration(milliseconds: 100));
      expect(updates.last, startsWith('35% (2.8 MB / 8.0 MB)'));
      expect(updates.last, contains('/s'));
      await tester.pump(const Duration(seconds: 2));
      report(a, .45);
      await tester.pump(const Duration(milliseconds: 899));
      expect(updates.last, contains('/s'));
      await tester.pump(const Duration(milliseconds: 1));
      expect(updates.last, isNot(contains('\n')));
      report(a, .5);
      await tester.pump(const Duration(milliseconds: 500));
      expect(updates.last, contains('3.0 MB / 8.0 MB'));
      expect(updates.last, contains('/s'));
      report(a, .9);
      notifications.stop(a.sessionId);
      notifications.stop(b.sessionId);
      start(a);
      expect(await ForegroundService.settleStart(), isTrue);
      report(a, .75);
      await tester.pump(const Duration(milliseconds: 500));
      expect(updates.last, startsWith('75%'));
      expect(updates.last, contains('/s'));
      notifications.stop(a.sessionId);
      expect(await ForegroundService.settleStart(), isFalse);
      final count = updates.length;
      await tester.pump(transferEstimateLifetime);
      expect(updates, hasLength(count));
    } finally {
      notifications.stop(a.sessionId);
      notifications.stop(b.sessionId);
    }
  });

  test('notification reporter honors native throttle before touching app progress and sends exactly one session snapshot', () {
    final progress = FileTransferNotifier();
    final notifications = _NotificationSink();
    var reads = 0;
    final reporter = TransferProgressReporter(
      progress: () {
        reads++;
        return progress;
      },
      notifications: () => notifications,
    );
    final session = sendSession({'file': sending(file('file', 20))}, status: SessionStatus.sending).copyWith(endTime: 100);
    progress.setProgress(sessionId: session.sessionId, fileId: 'file', progress: .25);
    reporter.reportSend(session);
    expect(reads, 0);
    expect(notifications.reports, isEmpty);
    notifications.shouldUpdate = true;
    reporter.reportSend(null);
    expect(reads, 0);
    reporter.reportSend(session);
    expect(reads, 1);
    expect(notifications.reports, [(session.sessionId, 5, 20, session.startTime, null)]);
  });
  test('send progress counts only accepted files, rounds per file and ignores another session', () {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final progress = ref.read(fileTransferProvider);
    final session = sendSession({
      'a': sending(file('a', 3)),
      'b': sending(file('b', 10)),
      'skip': sending(file('skip', 1000)),
      'queue': sending(file('queue', 7)),
      'zero': sending(file('zero', 0)),
    });
    progress.setStatus(sessionId: session.sessionId, fileId: 'skip', status: FileStatus.skipped);
    progress.setProgress(sessionId: session.sessionId, fileId: 'skip', progress: 1);
    progress.setProgress(sessionId: session.sessionId, fileId: 'a', progress: 0.5);
    progress.setProgress(sessionId: session.sessionId, fileId: 'b', progress: 0.26);
    progress.setProgress(sessionId: 'another-session', fileId: 'queue', progress: 1);
    expect(measureTransferProgress(session, progress), (currentBytes: 5, totalBytes: 20, finishedFiles: 0, fileCount: 4));
    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.finished);
    progress.setStatus(sessionId: session.sessionId, fileId: 'zero', status: FileStatus.finished);
    progress.setStatus(sessionId: session.sessionId, fileId: 'b', status: FileStatus.failed);
    progress.setStatus(sessionId: session.sessionId, fileId: 'stale', status: FileStatus.finished);
    expect(measureTransferProgress(session, progress), (currentBytes: 6, totalBytes: 20, finishedFiles: 2, fileCount: 4));
    progress.beginFile(sessionId: session.sessionId, fileId: 'b', size: 10);
    expect(measureTransferProgress(session, progress), (currentBytes: 3, totalBytes: 20, finishedFiles: 2, fileCount: 4));
    expect(measureTransferProgress(sendSession({}), progress), (currentBytes: 0, totalBytes: 0, finishedFiles: 0, fileCount: 0));
  });

  test('receive progress uses accepted desired names rather than send status and rounds per file', () {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final progress = ref.read(fileTransferProvider);
    final session = receiveSession({
      'a': receiving(file('a', 3), desiredName: 'renamed-a'),
      'b': receiving(file('b', 10), desiredName: 'b'),
      'skip': receiving(file('skip', 1000)),
      'zero': receiving(file('zero', 0), desiredName: 'empty'),
    });
    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.skipped);
    progress.setProgress(sessionId: session.sessionId, fileId: 'a', progress: 0.5);
    progress.setProgress(sessionId: session.sessionId, fileId: 'b', progress: 0.26);
    progress.setProgress(sessionId: session.sessionId, fileId: 'skip', progress: 1);
    expect(measureTransferProgress(session, progress), (currentBytes: 5, totalBytes: 13, finishedFiles: 0, fileCount: 3));
    progress.setStatus(sessionId: session.sessionId, fileId: 'b', status: FileStatus.finished);
    expect(measureTransferProgress(session, progress), (currentBytes: 12, totalBytes: 13, finishedFiles: 1, fileCount: 3));
    expect(
      measureTransferProgress(receiveSession({'skip': receiving(file('skip', 1000))}), progress),
      (currentBytes: 0, totalBytes: 0, finishedFiles: 0, fileCount: 0),
    );
  });

  test('outgoing history captures exact terminal file statuses before live session retirement', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final write = Completer<void>();
    when(persistence.setReceiveHistory(any)).thenAnswer((_) => write.future);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final session = sendSession({
      'a': sending(file('a', 3)),
      'b': sending(file('b', 10, preview: 'hello')),
    }, status: SessionStatus.canceledByReceiver);
    final progress = ref.read(fileTransferProvider);
    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.finished);
    progress.setStatus(sessionId: session.sessionId, fileId: 'b', status: FileStatus.canceled);
    final recorder = ref.read(outgoingHistoryProvider);
    final batch = recorder.open(session.sessionId);
    final recording = recorder.record(batch, session);
    progress.removeSession(session.sessionId);
    write.complete();
    await recording;
    final entries = ref.read(receiveHistoryProvider);
    expect(entries.map((entry) => entry.batchId).toSet(), {session.sessionId});
    expect(entries.map((entry) => entry.outgoingStatus).toSet(), {SessionStatus.canceledByReceiver.name});
    expect(entries.singleWhere((entry) => entry.id == 'a').outgoingFileStatus, FileStatus.finished.name);
    final message = entries.singleWhere((entry) => entry.id == 'b');
    expect(message.outgoingFileStatus, FileStatus.canceled.name);
    expect(message.isMessage, true);
    expect(message.fileName, isEmpty);
    expect(message.toJson().values, isNot(contains('hello')));
    expect(message.path, null);
    expect(message.timestamp, DateTime.fromMillisecondsSinceEpoch(session.endTime!, isUtc: true));
    expect(ref.read(currentReceiveBatchProvider), isEmpty);
    await recorder.record(batch, sendSession({'a': sending(file('a', 3))}, status: SessionStatus.sending));
    verify(persistence.setReceiveHistory(any)).called(1);
  });

  for (final repeat in [false, true]) {
    test(
      repeat
          ? 'retrying the latest terminal receipt also recovers older retired batches'
          : 'exhausted terminal history retains immutable statuses after retirement and replays the exact batch on recovery',
      () async {
        final persistence = MockPersistenceService();
        when(persistence.getReceiveHistory()).thenReturn([]);
        when(persistence.isSaveToHistory()).thenReturn(true);
        var attempts = 0;
        when(persistence.setReceiveHistory(any)).thenAnswer((_) async {
          attempts++;
          throw StateError('synthetic history unavailable');
        });
        final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
        addTearDown(ref.disposeContainer);
        final recorder = ref.read(outgoingHistoryProvider);
        final session = sendSession({'a': sending(file('a', 3)), 'b': sending(file('b', 10))}, status: SessionStatus.canceledByReceiver);
        final progress = ref.read(fileTransferProvider);
        progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.finished);
        progress.setStatus(sessionId: session.sessionId, fileId: 'b', status: FileStatus.canceled);
        final batch = recorder.open(session.sessionId);
        final writing = recorder.record(batch, session);
        batch.retire();
        expect(recorder.ledger.length, 1);
        progress.removeSession(session.sessionId);
        await writing;
        expect(attempts, 3);
        expect(ref.read(receiveHistoryProvider), isEmpty);
        expect(recorder.pendingBatches, {session.sessionId});
        final next = sendSession({'c': sending(file('c', 1))}, status: SessionStatus.finished).copyWith(sessionId: 'later', endTime: 300);
        progress.setStatus(sessionId: next.sessionId, fileId: 'c', status: FileStatus.finished);
        final later = recorder.open(next.sessionId);
        if (repeat) {
          await recorder.record(later, next);
          expect(recorder.pendingBatches, {session.sessionId, next.sessionId});
          progress.removeSession(next.sessionId);
        }
        when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
        await recorder.record(later, next);
        later.retire();
        expect(recorder.ledger.length, 0);
        final history = ref.read(receiveHistoryProvider);
        expect(history.first.batchId, 'later');
        expect(history.first.outgoingFileStatus, 'finished');
        expect(history, hasLength(3));
        final entries = history.skip(1);
        expect(entries.map((entry) => entry.batchId).toSet(), {session.sessionId});
        expect(entries.singleWhere((entry) => entry.id == 'a').outgoingFileStatus, 'finished');
        expect(entries.singleWhere((entry) => entry.id == 'b').outgoingFileStatus, 'canceled');
        expect(recorder.pendingBatches, isEmpty);
        expect(ref.read(currentReceiveBatchProvider), isEmpty);
      },
    );
  }
  test('a prolonged history outage retains only the newest recoverable batches and pauses after another failure', () async {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    var attempts = 0;
    var unavailable = true;
    final recorder = OutgoingHistoryRecorder(
      ledger: OutgoingHistoryLedger(),
      persist: (_) async {
        attempts++;
        if (unavailable) throw StateError('storage unavailable');
      },
      recordingEnabled: () => true,
      progress: () => ref.read(fileTransferProvider),
    );
    final session = sendSession({'a': sending(file('a', 5))}, status: SessionStatus.canceledBySender);
    for (var i = maxHistoryBatches; i >= 0; i--) {
      final batch = recorder.open('batch-$i');
      await recorder.record(batch, session.copyWith(sessionId: batch.id, endTime: i));
      batch.retire();
    }
    expect(recorder.pendingBatches, {for (var i = 1; i <= maxHistoryBatches; i++) 'batch-$i'});
    expect(recorder.ledger.length, maxHistoryBatches);
    attempts = 0;
    await Future.wait([recorder.retryPending(), recorder.retryPending()]);
    expect(attempts, 1);
    unavailable = false;
    await recorder.retryPending();
    expect(attempts, maxHistoryBatches + 1);
    expect(recorder.ledger.length, 0);
    expect(recorder.pendingBatches, isEmpty);
  });

  test('explicit history clear discards exhausted old receipts even if Done and retry are requested later', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    when(persistence.setReceiveHistory(any)).thenThrow(StateError('synthetic unavailable'));
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final recorder = ref.read(outgoingHistoryProvider);
    final session = sendSession({'a': sending(file('a', 3))}, status: SessionStatus.finishedWithErrors);
    final progress = ref.read(fileTransferProvider);
    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.failed);
    final batch = recorder.open(session.sessionId);
    await recorder.record(batch, session);
    expect(recorder.pendingBatches, {session.sessionId});
    when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
    await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveAllHistoryEntriesAction());
    expect(recorder.pendingBatches, isEmpty);
    clearInteractions(persistence);
    await recorder.retryPending();
    await recorder.record(batch, session);
    expect(recorder.pendingBatches, isEmpty);
    expect(ref.read(receiveHistoryProvider), isEmpty);
    verifyNever(persistence.setReceiveHistory(any));

    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.finished);
    await recorder.record(
      batch,
      session.copyWith(status: SessionStatus.finished, endTime: session.endTime! + 1),
      retryFileIds: {'a'},
    );
    expect(ref.read(receiveHistoryProvider).single.outgoingFileStatus, FileStatus.finished.name);
  });

  test('retired sends release their guards after delayed writes, without recapturing a stale terminal', () async {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final blocked = [Completer<void>(), Completer<void>()];
    var attempts = 0;
    final recorder = OutgoingHistoryRecorder(
      ledger: OutgoingHistoryLedger(),
      persist: (_) {
        final i = attempts++;
        return i < blocked.length ? blocked[i].future : Future.value();
      },
      recordingEnabled: () => true,
      progress: () => ref.read(fileTransferProvider),
    );
    final session = sendSession({'a': sending(file('a', 1))}, status: SessionStatus.finishedWithErrors);
    final batch = recorder.open(session.sessionId);
    final first = recorder.record(batch, session);
    final retry = session.copyWith(status: SessionStatus.finished, endTime: session.endTime! + 1);
    final second = recorder.record(batch, retry, retryFileIds: {'a'});
    batch.retire();
    await recorder.record(batch, retry.copyWith(endTime: session.endTime! + 2));
    expect(attempts, 2);
    blocked.last.complete();
    await second;
    expect(recorder.ledger.length, 1);
    blocked.first.complete();
    await first;
    expect(recorder.ledger.length, 0);
    for (var i = 0; i < 2000; i++) {
      final next = recorder.open('batch-$i');
      final legacy = session.copyWith(sessionId: next.id, endTime: null);
      await recorder.record(next, legacy);
      await recorder.record(next, legacy);
      next.retire();
    }
    expect(attempts, 2002);
    expect(recorder.ledger.length, 0);
    expect(recorder.pendingBatches, isEmpty);
  });

  test('a successful clear releases retired failures without waiting for resume', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    when(persistence.setReceiveHistory(any)).thenThrow(StateError('unavailable'));
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final recorder = ref.read(outgoingHistoryProvider);
    final session = sendSession({'a': sending(file('a', 5))}, status: SessionStatus.finished);
    final batch = recorder.open(session.sessionId);
    await recorder.record(batch, session);
    batch.retire();
    expect(recorder.ledger.length, 1);
    when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
    await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveAllHistoryEntriesAction());
    expect(recorder.ledger.length, 0);
    clearInteractions(persistence);
    await recorder.retryPending();
    await recorder.record(batch, session);
    verifyNever(persistence.setReceiveHistory(any));
  });

  test('a late inline receipt replaces the interruption recorded during shutdown even when the file ID differs', () async {
    final persistence = MockPersistenceService();
    when(persistence.isSaveToHistory()).thenReturn(true);
    when(persistence.getReceiveHistory()).thenReturn([]);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final recorder = ref.read(incomingHistoryProvider);
    final session = receiveSession({'wire-id': receiving(file('wire-id', 5, preview: 'hello'))})
        .copyWith(status: SessionStatus.waiting, batchId: 'local-id');
    await recorder.recordUnreceived(session, ReceiveOutcome.interrupted);
    expect(ref.read(receiveHistoryProvider).single.fileName, isEmpty);
    await recorder.recordDeliveredMessage(
      HttpServerSessionEndEvent(
        sessionId: session.sessionId,
        reason: ServerSessionEndReason.finished,
        localBatchId: session.batchId,
        inlineReceipt: (message: 'hello', senderAlias: 'sender'),
      ),
      includePreview: false,
    );
    final entry = ref.read(receiveHistoryProvider).single;
    expect(entry.received, isTrue);
    expect(entry.batchId, session.batchId);
    expect(entry.fileName, 'hello');
    expect(ref.read(currentReceiveBatchProvider), isEmpty);
  });

  test('receipt snapshot admits only successful publication and can replay exact batch idempotently', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final receipt = HttpServerPublicationReceipt(
      localBatchId: 'owned-batch',
      senderAlias: 'remote',
      fileName: 'published',
      fileType: FileType.other,
      fileSize: 3,
      timestamp: DateTime.utc(2026),
    );
    HttpServerFileUploadResultEvent event({String? error, bool canceled = false, bool includeReceipt = true}) => HttpServerFileUploadResultEvent(
      sessionId: 'old-session',
      fileId: 'same-file-id',
      path: '/published',
      savedToGallery: false,
      error: error,
      receipt: includeReceipt ? receipt : null,
      cancelled: canceled,
    );
    expect(ReceivedFileHistory.fromReceipt(event(error: 'failed')), isNull);
    expect(ReceivedFileHistory.fromReceipt(event(canceled: true)), isNull);
    expect(ReceivedFileHistory.fromReceipt(event(includeReceipt: false)), isNull);
    final captured = ReceivedFileHistory.fromReceipt(event())!;
    ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: 'new-session', localBatchId: 'new-batch');
    await ref.read(incomingHistoryProvider).recordReceived(captured);
    await ref.read(incomingHistoryProvider).recordReceived(captured);
    final entry = ref.read(receiveHistoryProvider).single;
    expect(entry.batchId, 'owned-batch');
    expect(entry.id, 'same-file-id');
    expect(entry.path, '/published');
    expect(entry.timestamp, receipt.timestamp);
    expect(ref.read(currentReceiveBatchProvider), isEmpty);
    verify(persistence.setReceiveHistory(any)).called(1);
  });
}

FileDto file(String id, int size, {String? preview}) => FileDto(
  id: id,
  fileName: id,
  size: size,
  fileType: preview == null ? FileType.other : FileType.text,
  hash: null,
  preview: preview,
  metadata: null,
);

SendingFile sending(FileDto file) => SendingFile(
  file: file,
  token: null,
  thumbnail: null,
  asset: null,
  path: null,
  bytes: null,
  errorMessage: null,
);

ReceivingFile receiving(FileDto file, {String? desiredName}) => ReceivingFile(
  file: file,
  token: null,
  desiredName: desiredName,
  path: null,
  savedToGallery: false,
  errorMessage: null,
);

SendSessionState sendSession(Map<String, SendingFile> files, {SessionStatus status = SessionStatus.sending}) => SendSessionState(
  sessionId: 'send-session',
  remoteSessionId: 'remote',
  background: false,
  status: status,
  target: Device.empty,
  files: files,
  hashedFileCount: 0,
  startTime: 100,
  endTime: 200,
  sendingTasks: null,
);

ReceiveSessionState receiveSession(Map<String, ReceivingFile> files) => ReceiveSessionState(
  sessionId: 'receive-session',
  status: SessionStatus.sending,
  sender: Device.empty,
  senderAlias: 'sender',
  files: files,
  startTime: 100,
  endTime: 200,
  destinationDirectory: '/fixture',
  cacheDirectory: '/cache',
  saveToGallery: false,
  createdDirectories: {},
);
