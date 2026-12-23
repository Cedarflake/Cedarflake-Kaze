import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

void main() {
  late MockPersistenceService persistenceService;

  setUpAll(() async {
    await initializeDateFormatting();
  });

  setUp(() {
    persistenceService = MockPersistenceService();
    when(persistenceService.isSaveToHistory()).thenReturn(true);
  });

  test('Should add an entry', () async {
    final service = ReduxNotifier.test(
      redux: ReceiveHistoryService(persistenceService),
    );

    final entry = _createEntry('1');

    await service.dispatchAsync(
      AddHistoryEntryAction(
        entryId: entry.id,
        fileName: entry.fileName,
        fileType: entry.fileType,
        path: entry.path,
        savedToGallery: entry.savedToGallery,
        isMessage: entry.isMessage,
        fileSize: entry.fileSize,
        senderAlias: entry.senderAlias,
        timestamp: entry.timestamp,
      ),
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
      AddHistoryEntryAction(
        entryId: entry.id,
        fileName: entry.fileName,
        fileType: entry.fileType,
        path: entry.path,
        savedToGallery: entry.savedToGallery,
        isMessage: entry.isMessage,
        fileSize: entry.fileSize,
        senderAlias: entry.senderAlias,
        timestamp: entry.timestamp,
      ),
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
      AddHistoryEntryAction(
        entryId: entry.id,
        fileName: entry.fileName,
        fileType: entry.fileType,
        path: entry.path,
        savedToGallery: entry.savedToGallery,
        isMessage: entry.isMessage,
        fileSize: entry.fileSize,
        senderAlias: entry.senderAlias,
        timestamp: entry.timestamp,
      ),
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
          sessionId: session,
          entryId: name,
          fileName: name,
          fileType: FileType.image,
          path: name,
          savedToGallery: false,
          isMessage: false,
          fileSize: 42,
          senderAlias: 'Phone',
          timestamp: DateTime.utc(2026),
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
          sessionId: 'new',
          entryId: file.id,
          fileName: file.fileName,
          fileType: file.fileType,
          path: file.path,
          savedToGallery: false,
          isMessage: false,
          fileSize: file.fileSize,
          senderAlias: file.senderAlias,
          timestamp: file.timestamp,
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
