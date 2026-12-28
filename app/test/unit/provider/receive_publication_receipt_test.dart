import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/application/server_session_owner.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

HttpServerFileUploadResultEvent receipt(String session, String batch, String name, {String fileId = 'overlapping-id'}) =>
    HttpServerFileUploadResultEvent(
      sessionId: session,
      fileId: fileId,
      path: '/published/$name',
      savedToGallery: false,
      error: null,
      receipt: HttpServerPublicationReceipt(
        localBatchId: batch,
        senderAlias: session,
        fileName: name,
        fileType: FileType.image,
        fileSize: 7,
        timestamp: DateTime.utc(2026),
      ),
    );

void main() {
  test('items received with history disabled stay private when an older write finishes after re-enabling', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    var saveHistory = true;
    when(persistence.isSaveToHistory()).thenAnswer((_) => saveHistory);
    final writing = Completer<void>();
    final release = Completer<void>();
    when(persistence.setReceiveHistory(any)).thenAnswer((_) async {
      if (!writing.isCompleted) writing.complete();
      await release.future;
    });
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final recorder = ref.read(incomingHistoryProvider);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => null, writeState: (_) => fail('history must not mutate UI')),
    );
    final previous = recorder.recordInlineMessage(sessionId: 'previous', message: 'before', senderAlias: 'A');
    await writing.future;
    saveHistory = false;
    final message = recorder.recordInlineMessage(sessionId: 'hidden', message: 'private text', senderAlias: 'A');
    final file = receiver.onFileUploadResult(receipt('hidden-file', 'batch-hidden', 'private.png'));
    saveHistory = true;
    release.complete();
    await Future.wait([previous, message, file]);

    expect(ref.read(receiveHistoryProvider).map((entry) => entry.fileName), ['before']);
    expect(ref.read(currentReceiveBatchProvider), isEmpty);
    await recorder.recordInlineMessage(sessionId: 'next', message: 'after', senderAlias: 'A');
    expect(ref.read(receiveHistoryProvider).map((entry) => entry.fileName), ['after', 'before']);
    expect(ref.read(currentReceiveBatchProvider).single.fileName, 'after');
    verify(persistence.setReceiveHistory(any)).called(2);
  });

  test('new accepted local batch with a reused session ID replaces the entire old preview', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => null, writeState: (_) => fail('history must not mutate UI')),
    );
    final preview = ref.notifier(currentReceiveBatchProvider);
    preview.beginSession(sessionId: 'reused', localBatchId: 'batch-a');
    await receiver.onFileUploadResult(receipt('reused', 'batch-a', 'a1.png', fileId: 'one'));
    await receiver.onFileUploadResult(receipt('reused', 'batch-a', 'a2.png', fileId: 'two'));
    expect(ref.read(currentReceiveBatchProvider), hasLength(2));
    preview.beginSession(sessionId: 'reused', localBatchId: 'batch-b');
    await receiver.onFileUploadResult(receipt('reused', 'batch-b', 'b.png', fileId: 'one'));
    await receiver.onFileUploadResult(receipt('reused', 'batch-a', 'late-a.png', fileId: 'three'));
    expect(ref.read(currentReceiveBatchProvider).map((entry) => entry.batchId).toList(), ['batch-b']);
    expect(ref.read(currentReceiveBatchProvider).single.fileName, 'b.png');
    expect(ref.read(receiveHistoryProvider).map((entry) => entry.batchId).toSet(), {'batch-a', 'batch-b'});
  });
  test('publication arriving after UI replacement persists its own batch and leaves replacement state untouched', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final initial = ServerState(
      alias: 'receiver',
      port: 1,
      https: false,
      web: null,
      session: ReceiveSessionState(
        sessionId: 'session-b',
        status: SessionStatus.sending,
        sender: Device.empty,
        senderAlias: 'B',
        files: {},
        startTime: null,
        endTime: null,
        destinationDirectory: '/b',
        cacheDirectory: '/cache',
        saveToGallery: false,
        createdDirectories: {},
      ),
    );
    ServerState? state = initial;
    int stateChanges = 0;
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(
        readState: () => state,
        writeState: (next) {
          stateChanges++;
          state = next;
        },
      ),
    );
    ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: 'session-b', localBatchId: 'batch-b');
    await receiver.onFileUploadResult(receipt('session-b', 'batch-b', 'b.png'));
    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'late-a.png'));
    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'late-a.png'));
    expect(state, same(initial));
    expect(stateChanges, 0);
    final entries = ref.read(receiveHistoryProvider);
    expect(entries.map((entry) => entry.batchId).toSet(), {'batch-a', 'batch-b'});
    expect(entries.singleWhere((entry) => entry.batchId == 'batch-a').path, '/published/late-a.png');
    expect(ref.read(currentReceiveBatchProvider).single.path, '/published/b.png');
    verify(persistence.setReceiveHistory(any)).called(2);
  });

  test('persistence exhaustion is logged without invalidating a real late publication or mutating UI', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    when(persistence.setReceiveHistory(any)).thenThrow(StateError('storage unavailable'));
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(
        readState: () => null,
        writeState: (_) => fail('a stale receipt must not change UI'),
      ),
    );

    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'published.png'));
    verify(persistence.setReceiveHistory(any)).called(3);
    expect(ref.read(receiveHistoryProvider), isEmpty);
  });
  test('a newer inline message has its own exact batch and a late file receipt cannot replace its preview', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(
        readState: () => null,
        writeState: (_) => fail('stale receipt must not change UI'),
      ),
    );
    ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: 'session-a', localBatchId: 'batch-a');
    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'original-a.png'));
    await ref.read(incomingHistoryProvider).recordInlineMessage(sessionId: 'message-b', message: 'hello', senderAlias: 'B');
    final message = ref.read(currentReceiveBatchProvider).single;
    expect(message.isMessage, true);
    expect(message.fileName, 'hello');
    expect(message.batchId, isNotNull);
    expect(message.batchId, isNot('message-b'));
    expect(message.batchId, isNot('batch-a'));
    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'late-a.png'));
    expect(ref.read(currentReceiveBatchProvider).single, message);
    expect(ref.read(receiveHistoryProvider).singleWhere((entry) => entry.batchId == 'batch-a').path, '/published/late-a.png');
  });

  test('inline message history failure does not throw or allow an earlier receipt to take over preview', () async {
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(persistence)]);
    addTearDown(ref.disposeContainer);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(
        readState: () => null,
        writeState: (_) => fail('stale receipt must not change UI'),
      ),
    );
    ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: 'session-a', localBatchId: 'batch-a');
    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'original-a.png'));
    final previous = ref.read(currentReceiveBatchProvider).single;
    when(persistence.setReceiveHistory(any)).thenThrow(StateError('storage unavailable'));
    await ref.read(incomingHistoryProvider).recordInlineMessage(sessionId: 'message-b', message: 'received', senderAlias: 'B');
    verify(persistence.setReceiveHistory(any)).called(4);
    when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
    await receiver.onFileUploadResult(receipt('session-a', 'batch-a', 'late-a.png'));
    expect(ref.read(currentReceiveBatchProvider).single, previous);
    expect(ref.read(receiveHistoryProvider).single.path, '/published/late-a.png');
  });
}
