import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:localsend_app/feature/history/application/outgoing_history_recorder.dart';
import 'package:localsend_app/feature/history/domain/history_batches.dart';
import 'package:localsend_app/feature/history/domain/incoming_history_ledger.dart';
import 'package:localsend_app/feature/history/domain/outgoing_history_generation.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

void main() {
  late MockPersistenceService persistenceService;
  late OutgoingHistoryLedger ledger;

  AddOutgoingHistoryBatchAction writeOutgoing(List<ReceiveHistoryEntry> entries, {Set<String> retryFileIds = const {}}) {
    final id = entries.first.batchId!;
    final batch = ledger[id] ?? ledger.open(id);
    return AddOutgoingHistoryBatchAction(OutgoingHistoryWrite(batch, entries, retryFileIds, true));
  }

  setUpAll(() async {
    await initializeDateFormatting();
  });

  setUp(() {
    ledger = OutgoingHistoryLedger();
    persistenceService = MockPersistenceService();
    when(persistenceService.isSaveToHistory()).thenReturn(true);
  });

  test('Should add an entry', () async {
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
    );

    final entry = _createEntry('1');

    await service.dispatchAsync(
      AddHistoryEntryAction(entry),
    );

    expect(service.state, [entry]);
    verify(persistenceService.setReceiveHistory([entry]));
  });

  test('Should not add an entry if disabled', () async {
    when(persistenceService.isSaveToHistory()).thenReturn(false);

    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
    );

    final entry = _createEntry('1');

    await service.dispatchAsync(
      AddHistoryEntryAction(entry),
    );

    expect(service.state, []);
    verifyNever(persistenceService.setReceiveHistory(any));
  });

  test('Should remove the 30th entry when adding another', () async {
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
      initialState: List.generate(30, (index) => _createEntry(index.toString())),
    );

    expect(service.state.length, 30);
    expect(service.state.first, _createEntry('0'));
    expect(service.state.last, _createEntry('29'));

    final entry = _createEntry('AAA');

    await service.dispatchAsync(
      AddHistoryEntryAction(entry),
    );

    expect(service.state.length, 30);
    expect(service.state.first, entry);
    expect(service.state.first, _createEntry('AAA'));
    expect(service.state[1], _createEntry('0'));
    expect(service.state.last, _createEntry('28'));
  });

  test('keeps all 39 simultaneous completions and evicts only the oldest batch', () async {
    final legacy = _createEntry('old').toJson()..remove('batchId');
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
      initialState: [
        ...List.generate(30, (i) => _createEntry('old-$i').copyWith(batchId: 'batch-$i')),
        ReceiveHistoryEntry.fromJson(legacy),
      ],
    );
    Future<void> receive(String session, String name) async {
      await service.dispatchAsync(
        AddHistoryEntryAction(
          ReceiveHistoryEntry(
            id: name,
            fileName: name,
            fileType: FileType.image,
            path: name,
            savedToGallery: false,
            isMessage: false,
            fileSize: 42,
            senderAlias: 'Phone',
            timestamp: DateTime.utc(2026),
          ),
          sessionId: session,
        ),
      );
    }

    await Future.wait([for (var i = 0; i < 39; i++) receive('session-a', '$i.png')]);
    await receive('session-b', '0.png');
    final restored = service.state.map((entry) => ReceiveHistoryEntry.fromJson(entry.toJson()));
    final batches = historyBatches(restored).toList();
    expect(batches, hasLength(30));
    expect(batches.first, hasLength(1));
    expect(batches[1], hasLength(39));
    expect(batches[1].first.batchId, isNot('session-a'));
    expect(batches.last.single.id, 'old-27');
    expect(restored.last.id, 'old');
    expect(restored.last.batchId, isNull);
    await service.dispatchAsync(RemoveHistoryEntryAction('0.png', batchId: batches[1].first.batchId));
    expect(historyBatches(service.state).first.single, batches.first.single);
    expect(historyBatches(service.state).elementAt(1), hasLength(38));
  });

  test('old individual receipts never inflate a known transfer count or disappear on the first new batch', () async {
    final old = List.generate(30, (index) => _createEntry('file-$index'));
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService), initialState: old);
    expect(historyBatches(old), isEmpty);
    for (final file in old.take(3)) {
      await service.dispatchAsync(
        AddHistoryEntryAction(
          ReceiveHistoryEntry(
            id: file.id,
            fileName: file.fileName,
            fileType: file.fileType,
            path: file.path,
            savedToGallery: false,
            isMessage: false,
            fileSize: file.fileSize,
            senderAlias: file.senderAlias,
            timestamp: file.timestamp,
          ),
          sessionId: 'new',
        ),
      );
    }
    final entries = service.state;
    expect(historyBatches(entries).single, hasLength(3));
    expect(entries.where((entry) => entry.batchId == null), old);
    await service.dispatchAsync(RemoveHistoryEntryAction(old.first.id));
    expect(historyBatches(service.state).single, hasLength(3));
    expect(service.state.where((entry) => entry.batchId == null), old.skip(1));
  });

  group('Published file receipts', () {
    AddHistoryEntryAction receipt(String session, String batch, String file, {String? path, DateTime? timestamp, bool clipboardFile = false}) {
      return AddHistoryEntryAction(
        ReceiveHistoryEntry(
          batchId: batch,
          clipboardFile: clipboardFile,
          id: file,
          fileName: file,
          fileType: FileType.image,
          path: path ?? file,
          savedToGallery: false,
          isMessage: false,
          fileSize: 42,
          senderAlias: 'Sender',
          timestamp: timestamp ?? DateTime.utc(2026),
        ),
        sessionId: session,
      );
    }

    test('late receipt from an earlier session stays in its exact batch without replacing the latest preview', () async {
      final preview = Notifier.test(notifier: CurrentReceiveBatch());
      final service = ReduxNotifier.test(
        redux: ReceiveHistoryService(persistenceService, batch: preview.notifier),
      );

      preview.notifier.beginSession(sessionId: 'session-a', localBatchId: 'batch-a');
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'shared.jpg'));
      preview.notifier.beginSession(sessionId: 'session-b', localBatchId: 'batch-b');
      await service.dispatchAsync(receipt('session-b', 'batch-b', 'shared.jpg'));
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'late.jpg'));

      final batches = historyBatches(service.state).toList();
      expect(batches, hasLength(2));
      expect(batches.first.map((entry) => entry.id), ['shared.jpg']);
      expect(batches.first.single.batchId, 'batch-b');
      expect(batches[1].map((entry) => entry.id), ['late.jpg', 'shared.jpg']);
      expect(batches[1].map((entry) => entry.batchId).toSet(), {'batch-a'});
      expect(preview.state, batches.first);
    });

    test('partial failures stay out of the preview and a real retry receipt wins in the same batch', () async {
      final preview = Notifier.test(notifier: CurrentReceiveBatch());
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, batch: preview.notifier));
      preview.notifier.beginSession(sessionId: 'a', localBatchId: 'batch');
      await service.dispatchAsync(receipt('a', 'batch', 'done.jpg'));
      ReceiveHistoryEntry failed(String id) => _createEntry(id).copyWith(
        path: null,
        savedToGallery: false,
        incomingOutcome: ReceiveOutcome.expired,
        batchId: 'batch',
        timestamp: DateTime.utc(2026, 2),
      );
      await service.dispatchAsync(AddUnreceivedItemsAction([failed('done.jpg'), failed('retry.jpg')]));
      expect(historyBatches(service.state).single, hasLength(2));
      expect(preview.state.single.id, 'done.jpg');
      final restored = ReceiveHistoryEntry.fromJson(service.state.last.toJson());
      expect(restored.incomingOutcome, ReceiveOutcome.expired);
      expect(restored.path, isNull);
      await service.dispatchAsync(receipt('a', 'batch', 'retry.jpg'));
      await service.dispatchAsync(AddUnreceivedItemsAction([failed('retry.jpg')]));
      expect(historyBatches(service.state).single.every((e) => e.received), isTrue);
      expect(preview.state.map((e) => e.id), ['retry.jpg', 'done.jpg']);
    });

    for (final succeeds in [true, false]) {
      test('queued publication respects a pending deletion after listener shutdown (committed=$succeeds)', () async {
        final incoming = IncomingHistoryLedger();
        final listener = incoming.openListener()
          ..accept('old')
          ..started('old', 'a');
        final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, incoming: incoming));
        final failed = _createEntry('a').copyWith(batchId: 'old', path: null, incomingOutcome: ReceiveOutcome.interrupted);
        await service.dispatchAsync(AddUnreceivedItemsAction([failed]));

        final started = Completer<void>();
        final write = Completer<void>();
        when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
          if (!started.isCompleted) {
            started.complete();
            await write.future;
            if (!succeeds) throw StateError('synthetic failure');
          }
        });
        final removal = service.dispatchAsync(RemoveHistoryEntryAction('a', batchId: 'old'));
        await started.future;
        listener.accept('new');
        final publication = service.dispatchAsync(receipt('session', 'old', 'a'));
        listener.finished('old', 'a');
        listener.close();
        listener.accept('late-decision');
        expect(incoming.length, 1);
        write.complete();
        if (succeeds) {
          await removal;
        } else {
          await expectLater(removal, throwsStateError);
        }
        await publication;
        expect(incoming.length, 0);
        expect(service.state.map((entry) => entry.id), succeeds ? isEmpty : ['a']);
        expect(service.state.every((entry) => entry.received), isTrue);
      });
    }

    test('retiring a receiver keeps only outstanding files and never hides a sibling in the same batch', () async {
      final incoming = IncomingHistoryLedger();
      final listener = incoming.openListener()
        ..accept('old')
        ..started('old', 'a')
        ..started('old', 'b');
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, incoming: incoming));
      final failed = _createEntry('a').copyWith(batchId: 'old', path: null, incomingOutcome: ReceiveOutcome.interrupted);
      await service.dispatchAsync(AddUnreceivedItemsAction([failed]));
      await service.dispatchAsync(RemoveHistoryEntryAction('a', batchId: 'old'));
      for (var i = 0; i < 2000; i++) {
        listener.accept('later-$i');
        listener.ended('later-$i');
      }
      expect(incoming.length, 1);
      await service.dispatchAsync(AddUnreceivedItemsAction([failed, failed.copyWith(id: 'b')]));
      expect(service.state.single.id, 'b');
      await service.dispatchAsync(receipt('session', 'old', 'a'));
      listener.finished('old', 'a');
      await service.dispatchAsync(receipt('session', 'old', 'b'));
      listener.finished('old', 'b');
      expect(service.state.single.id, 'b');
      expect(service.state.single.received, isTrue);
      expect(incoming.length, 0);
    });

    test('identical receipts are idempotent and stale locations cannot replace a newer receipt', () async {
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService));
      final time = DateTime.utc(2026, 1, 2);
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'file.jpg', path: 'recovery', timestamp: time));
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'file.jpg', path: 'recovery', timestamp: time));
      expect(service.state, hasLength(1));
      verify(persistenceService.setReceiveHistory(any)).called(1);

      final completed = time.add(const Duration(seconds: 1));
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'file.jpg', path: 'published', timestamp: completed));
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'file.jpg', path: 'recovery', timestamp: time));
      expect(service.state, hasLength(1));
      expect(service.state.single.path, 'published');
      verify(persistenceService.setReceiveHistory(any)).called(1);
    });

    test('restart repairs a failed clipboard expiry write with recording off and ignores replayed paths', () async {
      final preview = Notifier.test(notifier: CurrentReceiveBatch());
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, batch: preview.notifier));
      preview.notifier.beginSession(sessionId: 'session', localBatchId: 'batch');
      final published = DateTime.now().toUtc().subtract(const Duration(days: 2));
      AddHistoryEntryAction clipboard(String file) =>
          receipt('session', 'batch', file, path: '/batch/$file', timestamp: published, clipboardFile: true);
      await service.dispatchAsync(receipt('ordinary', 'other', 'file.jpg', path: '/batch/file.jpg'));
      await service.dispatchAsync(clipboard('busy.jpg'));
      await service.dispatchAsync(clipboard('file.jpg'));
      final saved = [for (final entry in service.state) ReceiveHistoryEntry.fromJson(entry.toJson())];
      final expected = [saved.first.copyWith(path: null), ...saved.skip(1)];

      when(persistenceService.isSaveToHistory()).thenReturn(false);
      when(persistenceService.setReceiveHistory(any)).thenThrow(StateError('storage unavailable'));
      await service.dispatchAsync(ExpireClipboardFilesAction({'/batch/file.jpg'}));
      expect(service.state, expected);
      expect(preview.state, expected.take(2));
      verify(persistenceService.setReceiveHistory(expected)).called(3);

      when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {});
      final restored = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService), initialState: saved);
      final probes = <(String, String)>[];
      Future<bool> isRetired(String batch, String path) async {
        probes.add((batch, path));
        if (path == '/batch/busy.jpg') throw StateError('cannot verify');
        return batch == 'batch';
      }

      await restored.dispatchAsync(ReconcileClipboardHistoryAction(isRetired));
      expect(probes, [('batch', '/batch/file.jpg'), ('batch', '/batch/busy.jpg')]);
      expect(restored.state, expected);
      verify(persistenceService.setReceiveHistory(expected)).called(1);
      clearInteractions(persistenceService);
      await restored.dispatchAsync(ReconcileClipboardHistoryAction(isRetired));
      when(persistenceService.isSaveToHistory()).thenReturn(true);
      await restored.dispatchAsync(clipboard('file.jpg'));
      expect(restored.state, expected);
      verifyNever(persistenceService.setReceiveHistory(any));

      await restored.dispatchAsync(clipboard('late.jpg'));
      expect(restored.state.first.id, 'late.jpg');
      expect(restored.state.first.received, isTrue);
      expect(restored.state.first.path, isNull);
      expect(restored.state.skip(1), expected);
    });

    test('a receipt finishing persistence after a new accept cannot take over its preview', () async {
      final preview = Notifier.test(notifier: CurrentReceiveBatch());
      final service = ReduxNotifier.test(
        redux: ReceiveHistoryService(persistenceService, batch: preview.notifier),
      );
      final started = Completer<void>();
      final release = Completer<void>();
      when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
        if (!started.isCompleted) started.complete();
        await release.future;
      });
      preview.notifier.beginSession(sessionId: 'session-a', localBatchId: 'batch-a');
      final pending = service.dispatchAsync(receipt('session-a', 'batch-a', 'a.jpg'));
      await started.future;
      preview.notifier.beginSession(sessionId: 'session-b', localBatchId: 'batch-b');
      release.complete();
      await pending;
      expect(service.state.single.id, 'a.jpg');
      expect(preview.state, isEmpty);

      await service.dispatchAsync(receipt('session-b', 'batch-b', 'b.jpg'));
      expect(preview.state.single.id, 'b.jpg');
    });

    test('a failed write retries the same receipt without losing or duplicating another batch', () async {
      final preview = Notifier.test(notifier: CurrentReceiveBatch());
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, batch: preview.notifier));
      preview.notifier.beginSession(sessionId: 'session-b', localBatchId: 'batch-b');
      await service.dispatchAsync(receipt('session-b', 'batch-b', 'b.jpg'));
      clearInteractions(persistenceService);
      var attempts = 0;
      when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
        attempts++;
        if (attempts == 1) throw StateError('storage unavailable');
      });
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'a.jpg'));
      expect(attempts, 2);
      expect(service.state.map((entry) => entry.id).toSet(), {'a.jpg', 'b.jpg'});
      expect(preview.state.single.id, 'b.jpg');
    });

    test('persistent storage failure leaves history and preview intact and the same receipt can be replayed', () async {
      final preview = Notifier.test(notifier: CurrentReceiveBatch());
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, batch: preview.notifier));
      preview.notifier.beginSession(sessionId: 'session-b', localBatchId: 'batch-b');
      await service.dispatchAsync(receipt('session-b', 'batch-b', 'b.jpg'));
      final savedBefore = service.state;
      var failures = 0;
      when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
        failures++;
        throw StateError('storage unavailable');
      });
      await expectLater(service.dispatchAsync(receipt('session-a', 'batch-a', 'a.jpg')), throwsStateError);
      expect(failures, 3);
      expect(service.state, savedBefore);
      expect(preview.state.single.id, 'b.jpg');

      when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {});
      await service.dispatchAsync(receipt('session-a', 'batch-a', 'a.jpg'));
      expect(service.state.map((entry) => entry.id).toSet(), {'a.jpg', 'b.jpg'});
      expect(preview.state.single.id, 'b.jpg');
    });
  });

  test('summary keeps the reason for a rejected, timed out or legacy send', () {
    final file = _createEntry('one').copyWith(batchId: 'send');
    for (final (session, status, expected) in [
      ('declined', 'skipped', OutgoingBatchResult.session),
      ('recipientBusy', 'skipped', OutgoingBatchResult.session),
      ('tooManyAttempts', 'skipped', OutgoingBatchResult.session),
      ('expired', 'failed', OutgoingBatchResult.session),
      ('finished', null, OutgoingBatchResult.session),
      ('canceledByReceiver', 'canceled', OutgoingBatchResult.session),
      ('finishedWithErrors', 'failed', OutgoingBatchResult.failed),
      ('finished', 'skipped', OutgoingBatchResult.skipped),
      ('finishedWithErrors', 'finished', OutgoingBatchResult.sent),
    ]) {
      final entry = file.copyWith(outgoingStatus: session, outgoingFileStatus: status);
      expect(outgoingBatchResult([entry]), expected, reason: '$session / $status');
    }
  });

  test('an interrupted stream corrects only the failing row in its own batch and never a successful retry', () {
    final failed = _createEntry('one').copyWith(batchId: 'old', path: null, savedToGallery: false, incomingOutcome: ReceiveOutcome.failed);
    final current = failed.copyWith(batchId: 'current');
    final withdrawn = current.copyWith(incomingOutcome: ReceiveOutcome.canceledBySender, timestamp: DateTime.utc(2026));
    final state = [current, failed];
    expect(mergeUnreceivedHistory(state, [withdrawn]), isNull);
    final corrected = mergeUnreceivedHistory(state, [withdrawn], interruptedFileIds: {'one'})!;
    expect(corrected, [current.copyWith(incomingOutcome: ReceiveOutcome.canceledBySender), failed]);
    final published = _createEntry('one').copyWith(batchId: 'current');
    final retried = mergeReceivedHistory(corrected, published);
    expect(mergeUnreceivedHistory(retried, [withdrawn], interruptedFileIds: {'one'}), isNull);
    expect(retried, [published, failed]);
  });

  test('outgoing terminal history uses bounded retry and preserves older batch position on exact retry replay', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final older = _createEntry('a')
        .copyWith(batchId: 'batch-a', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'failed', timestamp: DateTime.utc(2025, 1, 1));
    final newer = _createEntry('b')
        .copyWith(batchId: 'batch-b', outgoingStatus: 'finished', outgoingFileStatus: 'finished', timestamp: DateTime.utc(2025, 1, 2));
    await service.dispatchAsync(writeOutgoing([older]));
    await service.dispatchAsync(writeOutgoing([newer]));
    var attempts = 0;
    when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
      attempts++;
      if (attempts == 1) throw StateError('synthetic transient save error');
    });
    final retried = older.copyWith(outgoingStatus: 'finished', outgoingFileStatus: 'finished', timestamp: DateTime.utc(2025, 1, 3));
    await service.dispatchAsync(writeOutgoing([retried], retryFileIds: {retried.id}));
    expect(attempts, 2);
    expect(service.state, [newer, retried]);
    await service.dispatchAsync(writeOutgoing([older])); // obsolete pre-retry snapshot
    await service.dispatchAsync(writeOutgoing([retried], retryFileIds: {retried.id})); // exact replay
    expect(service.state, [newer, retried]);
    expect(attempts, 2);
  });

  test('eviction and clear reject late outgoing results but allow a later retry of the remaining file', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final start = DateTime.utc(2026);
    final sent = _createEntry('a').copyWith(batchId: 'first', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'finished', timestamp: start);
    final failed = sent.copyWith(id: 'b', outgoingFileStatus: 'failed');
    await service.dispatchAsync(writeOutgoing([sent, failed]));
    await service.dispatchAsync(RemoveHistoryEntryAction(sent.id, batchId: sent.batchId));
    for (var i = 1; i <= maxHistoryBatches; i++) {
      final newer = sent.copyWith(
        batchId: 'new-$i',
        timestamp: start.add(Duration(seconds: i)),
      );
      await service.dispatchAsync(writeOutgoing([newer]));
    }
    expect(service.state, hasLength(maxHistoryBatches));
    expect(service.state.any((item) => item.batchId == 'first'), isFalse);
    await service.dispatchAsync(RemoveAllHistoryEntriesAction());
    clearInteractions(persistenceService);
    await service.dispatchAsync(writeOutgoing([sent, failed]));
    expect(service.state, isEmpty);
    verifyNever(persistenceService.setReceiveHistory(any));

    final retryTime = start.add(const Duration(minutes: 1));
    final retried = failed.copyWith(timestamp: retryTime, outgoingStatus: 'finished', outgoingFileStatus: 'finished');
    await service.dispatchAsync(
      writeOutgoing(
        [sent.copyWith(timestamp: retryTime, outgoingStatus: 'finished'), retried],
        retryFileIds: {failed.id},
      ),
    );
    expect(service.state, [retried]);
  });

  test('exhausted outgoing persistence keeps last committed state and allows exact replay', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final original = _createEntry('old').copyWith(batchId: 'old-batch', outgoingStatus: 'finished', outgoingFileStatus: 'finished');
    await service.dispatchAsync(writeOutgoing([original]));
    final incoming = _createEntry('new').copyWith(batchId: 'new-batch', outgoingStatus: 'finished', outgoingFileStatus: 'finished');
    var attempts = 0;
    when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
      attempts++;
      throw StateError('synthetic store unavailable');
    });
    await expectLater(service.dispatchAsync(writeOutgoing([incoming])), throwsStateError);
    expect(attempts, 3);
    expect(service.state, [original]);
    when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {});
    await service.dispatchAsync(writeOutgoing([incoming]));
    expect(service.state.map((entry) => entry.id).toSet(), {'new', 'old'});
  });
  test('clear of exhausted outgoing history suppresses that exact generation, not a future genuine result', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final result = _createEntry('failed').copyWith(batchId: 'batch', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'failed');
    when(persistenceService.setReceiveHistory(any)).thenThrow(StateError('synthetic unavailable'));
    await expectLater(service.dispatchAsync(writeOutgoing([result])), throwsStateError);
    when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {});
    await service.dispatchAsync(RemoveAllHistoryEntriesAction());
    clearInteractions(persistenceService);
    await service.dispatchAsync(writeOutgoing([result]));
    expect(service.state, isEmpty);
    verifyNever(persistenceService.setReceiveHistory(any));

    final retried = result.copyWith(
      outgoingStatus: 'finished',
      outgoingFileStatus: 'finished',
      timestamp: result.timestamp.add(const Duration(milliseconds: 1)),
    );
    await service.dispatchAsync(writeOutgoing([retried], retryFileIds: {retried.id}));
    expect(service.state, [retried]);
    verify(persistenceService.setReceiveHistory([retried])).called(1);
  });

  test('a deleted completed file cannot reappear when a sibling genuinely retries', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final complete = _createEntry('complete').copyWith(batchId: 'batch', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'finished');
    final failed = _createEntry('failed').copyWith(batchId: 'batch', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'failed');
    await service.dispatchAsync(writeOutgoing([complete, failed]));
    await service.dispatchAsync(RemoveHistoryEntryAction('complete', batchId: 'batch'));
    await service.dispatchAsync(writeOutgoing([complete, failed]));
    expect(service.state, [failed]);

    final time = complete.timestamp.add(const Duration(milliseconds: 1));
    final newComplete = complete.copyWith(outgoingStatus: 'finished', timestamp: time);
    final retried = failed.copyWith(outgoingStatus: 'finished', outgoingFileStatus: 'finished', timestamp: time);
    await service.dispatchAsync(writeOutgoing([newComplete, retried], retryFileIds: {retried.id}));
    expect(service.state, [retried]);
  });

  test('cleared outgoing history retains no unchanged successful sibling in a later retry result', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final complete = _createEntry('complete').copyWith(batchId: 'batch', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'finished');
    final failed = _createEntry('failed').copyWith(batchId: 'batch', outgoingStatus: 'finishedWithErrors', outgoingFileStatus: 'failed');
    await service.dispatchAsync(writeOutgoing([complete, failed]));
    await service.dispatchAsync(RemoveAllHistoryEntriesAction());
    final time = complete.timestamp.add(const Duration(milliseconds: 1));
    final newComplete = complete.copyWith(outgoingStatus: 'finished', timestamp: time);
    final retried = failed.copyWith(outgoingStatus: 'finished', outgoingFileStatus: 'finished', timestamp: time);
    await service.dispatchAsync(writeOutgoing([newComplete, retried], retryFileIds: {retried.id}));
    expect(service.state, [retried]);
  });

  for (final removeAll in [true, false]) {
    test('serialized explicit removal cannot be overtaken by in-flight terminal and replay (all=$removeAll)', () async {
      final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
      final entry = _createEntry('old').copyWith(batchId: 'batch', outgoingStatus: 'finished', outgoingFileStatus: 'finished');
      final started = Completer<void>();
      final release = Completer<void>();
      var writes = 0;
      when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {
        writes++;
        if (writes == 1) {
          started.complete();
          await release.future;
        }
      });
      final first = service.dispatchAsync(writeOutgoing([entry]));
      await started.future;
      final removal = service.dispatchAsync(removeAll ? RemoveAllHistoryEntriesAction() : RemoveHistoryEntryAction(entry.id, batchId: entry.batchId));
      final replay = service.dispatchAsync(writeOutgoing([entry]));
      release.complete();
      await Future.wait([first, removal, replay]);
      expect(service.state, isEmpty);
      expect(writes, 2);
    });
  }
  test('failed clear does not falsely suppress an exhausted outgoing receipt', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final result = _createEntry('result').copyWith(batchId: 'batch', outgoingStatus: 'finished', outgoingFileStatus: 'finished');
    when(persistenceService.setReceiveHistory(any)).thenThrow(StateError('synthetic unavailable'));
    await expectLater(service.dispatchAsync(writeOutgoing([result])), throwsStateError);
    await expectLater(service.dispatchAsync(RemoveAllHistoryEntriesAction()), throwsStateError);
    when(persistenceService.setReceiveHistory(any)).thenAnswer((_) async {});
    await service.dispatchAsync(writeOutgoing([result]));
    expect(service.state, [result]);
  });
  test('a queued replay cannot borrow a later batch with the same ID', () async {
    final service = ReduxNotifier.test(redux: ReceiveHistoryService(persistenceService, outgoing: ledger));
    final old = _createEntry('old').copyWith(batchId: 'same', outgoingStatus: 'finished', outgoingFileStatus: 'finished');
    final delayed = writeOutgoing([old]);
    ledger['same']!.retire();
    final current = old.copyWith(id: 'current');
    await service.dispatchAsync(writeOutgoing([current]));
    await service.dispatchAsync(delayed);
    expect(service.state, [current]);
    verify(persistenceService.setReceiveHistory(any)).called(1);
  });

  test('Should remove an entry', () async {
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
      initialState: [
        _createEntry('1'),
        _createEntry('2'),
        _createEntry('3'),
      ],
    );

    expect(service.state.length, 3);

    await service.dispatchAsync(RemoveHistoryEntryAction('2'));

    expect(service.state.length, 2);
    expect(service.state, [
      _createEntry('1'),
      _createEntry('3'),
    ]);
    verify(
      persistenceService.setReceiveHistory([
        _createEntry('1'),
        _createEntry('3'),
      ]),
    );
  });

  test('Should not remove an entry if not found', () async {
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
      initialState: [
        _createEntry('1'),
        _createEntry('2'),
        _createEntry('3'),
      ],
    );

    expect(service.state.length, 3);

    await service.dispatchAsync(RemoveHistoryEntryAction('4'));

    expect(service.state.length, 3);
    expect(service.state, [
      _createEntry('1'),
      _createEntry('2'),
      _createEntry('3'),
    ]);
    verifyNever(persistenceService.setReceiveHistory(any));
  });

  test('Should remove all entries', () async {
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
      initialState: [
        _createEntry('1'),
        _createEntry('2'),
        _createEntry('3'),
      ],
    );

    expect(service.state.length, 3);

    await service.dispatchAsync(RemoveAllHistoryEntriesAction());

    expect(service.state.length, 0);
    verify(persistenceService.setReceiveHistory([]));
  });
}

ReceiveHistoryEntry _createEntry(String id) {
  return ReceiveHistoryEntry(
    id: id,
    fileName: 'fileName',
    fileType: FileType.image,
    path: 'path',
    savedToGallery: true,
    isMessage: false,
    fileSize: 123,
    senderAlias: 'senderAlias',
    timestamp: DateTime(2021, 1, 1),
  );
}
