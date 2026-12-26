import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/transfer_history_recorder.dart';
import 'package:localsend_app/feature/transfer/transfer_progress_reporter.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/foreground_service.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../mocks.mocks.dart';

class _NotificationSink extends Fake implements TransferNotifications {
  @override
  bool shouldUpdate = false;
  final reports = <(String, int, int, int?, int?)>[];
  @override
  void update({required String sessionId, required int currentBytes, required int totalBytes, required int? startTime, required int? endTime}) {
    reports.add((sessionId, currentBytes, totalBytes, startTime, endTime));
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
    final session = sendSession({'file': sending(file('file', 20))}, status: SessionStatus.sending);
    progress.setProgress(sessionId: session.sessionId, fileId: 'file', progress: .25);
    reporter.reportSend(session);
    expect(reads, 0);
    expect(notifications.reports, isEmpty);
    notifications.shouldUpdate = true;
    reporter.reportSend(null);
    expect(reads, 0);
    reporter.reportSend(session);
    expect(reads, 1);
    expect(notifications.reports, [(session.sessionId, 5, 20, session.startTime, session.endTime)]);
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
    expect(measureSendProgress(session, progress), (currentBytes: 5, totalBytes: 20));
    expect(measureSendProgress(sendSession({}), progress), (currentBytes: 0, totalBytes: 0));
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
    expect(measureReceiveProgress(session, progress), (currentBytes: 5, totalBytes: 13));
    expect(measureReceiveProgress(receiveSession({'skip': receiving(file('skip', 1000))}), progress), (currentBytes: 0, totalBytes: 0));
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
    final recording = ref.read(transferHistoryRecorderProvider).recordOutgoing(session);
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
    expect(message.fileName, 'hello');
    expect(message.path, null);
    expect(message.timestamp, DateTime.fromMillisecondsSinceEpoch(session.endTime!, isUtc: true));
    expect(ref.read(currentReceiveBatchProvider), isEmpty);
    await ref.read(transferHistoryRecorderProvider).recordOutgoing(sendSession({'a': sending(file('a', 3))}, status: SessionStatus.sending));
    verify(persistence.setReceiveHistory(any)).called(1);
  });

  test('exhausted terminal history retains immutable statuses after retirement and replays the exact batch on recovery', () async {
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
    final recorder = ref.read(transferHistoryRecorderProvider);
    final session = sendSession({'a': sending(file('a', 3)), 'b': sending(file('b', 10))}, status: SessionStatus.canceledByReceiver);
    final progress = ref.read(fileTransferProvider);
    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.finished);
    progress.setStatus(sessionId: session.sessionId, fileId: 'b', status: FileStatus.canceled);
    final writing = recorder.recordOutgoing(session);
    progress.removeSession(session.sessionId);
    await writing;
    expect(attempts, 3);
    expect(ref.read(receiveHistoryProvider), isEmpty);
    expect(recorder.pendingOutgoingBatches, {session.sessionId});
    when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
    await recorder.retryPendingOutgoing();
    final entries = ref.read(receiveHistoryProvider);
    expect(entries.map((entry) => entry.batchId).toSet(), {session.sessionId});
    expect(entries.singleWhere((entry) => entry.id == 'a').outgoingFileStatus, 'finished');
    expect(entries.singleWhere((entry) => entry.id == 'b').outgoingFileStatus, 'canceled');
    expect(recorder.pendingOutgoingBatches, isEmpty);
    expect(ref.read(currentReceiveBatchProvider), isEmpty);
  });
  test('explicit history clear discards exhausted old receipts even if Done and retry are requested later', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    when(persistence.setReceiveHistory(any)).thenThrow(StateError('synthetic unavailable'));
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final recorder = ref.read(transferHistoryRecorderProvider);
    final session = sendSession({'a': sending(file('a', 3))}, status: SessionStatus.finishedWithErrors);
    final progress = ref.read(fileTransferProvider);
    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.failed);
    await recorder.recordOutgoing(session);
    expect(recorder.pendingOutgoingBatches, {session.sessionId});
    when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
    await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveAllHistoryEntriesAction());
    expect(recorder.pendingOutgoingBatches, isEmpty);
    clearInteractions(persistence);
    await recorder.retryPendingOutgoing();
    await recorder.recordOutgoing(session);
    expect(recorder.pendingOutgoingBatches, isEmpty);
    expect(ref.read(receiveHistoryProvider), isEmpty);
    verifyNever(persistence.setReceiveHistory(any));

    progress.setStatus(sessionId: session.sessionId, fileId: 'a', status: FileStatus.finished);
    await recorder.recordOutgoing(
      session.copyWith(status: SessionStatus.finished, endTime: session.endTime! + 1),
      retryFileIds: {'a'},
    );
    expect(ref.read(receiveHistoryProvider).single.outgoingFileStatus, FileStatus.finished.name);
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
    await ref.read(transferHistoryRecorderProvider).recordReceived(captured);
    await ref.read(transferHistoryRecorderProvider).recordReceived(captured);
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
