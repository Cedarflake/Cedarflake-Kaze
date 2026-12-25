// Modified by Cedarflake for Kaze: retain complete receive batches.
import 'dart:async';

import 'package:collection/collection.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uuid/uuid.dart';

const _maxHistoryBatches = 30;
const _maxUnbatchedEntries = 30;
const _maxPreviewEntries = 30;

/// Only recorded session boundaries count as transfers. Older entries have
/// neither a batch identifier nor enough information to reconstruct one.
Iterable<List<ReceiveHistoryEntry>> historyBatches(Iterable<ReceiveHistoryEntry> entries) =>
    entries.where((entry) => entry.batchId != null).groupListsBy((entry) => entry.batchId).values;

/// The transfer page only shows the latest batch received during this run.
/// Keep the session key out of the persisted, cross-session history.
final currentReceiveBatchProvider = NotifierProvider<CurrentReceiveBatch, List<ReceiveHistoryEntry>>((ref) => CurrentReceiveBatch());

class CurrentReceiveBatch extends Notifier<List<ReceiveHistoryEntry>> {
  String? _session;

  @override
  List<ReceiveHistoryEntry> init() => const [];

  void record(String session, ReceiveHistoryEntry entry) {
    final previous = _session == session ? state : const <ReceiveHistoryEntry>[];
    _session = session;
    state = [entry, ...previous.where((item) => item.id != entry.id).take(_maxPreviewEntries - 1)];
  }

  void remove(ReceiveHistoryEntry entry) => state = state.where((e) => e.batchId != entry.batchId || e.id != entry.id).toList();

  void clear() {
    _session = null;
    state = const [];
  }
}

/// This provider stores the history of received files.
/// It automatically saves the history to the device's storage.
final receiveHistoryProvider = ReduxProvider<ReceiveHistoryService, List<ReceiveHistoryEntry>>((ref) {
  return ReceiveHistoryService(ref.read(persistenceProvider), ref.notifier(currentReceiveBatchProvider));
});

class ReceiveHistoryService extends ReduxNotifier<List<ReceiveHistoryEntry>> {
  final PersistenceService _persistence;

  final CurrentReceiveBatch? _batch;
  String? _sessionId;
  String? _batchId;
  Future<void> _pending = Future.value();

  String? _batchFor(String? sessionId) {
    if (sessionId != _sessionId) {
      _sessionId = sessionId;
      _batchId = sessionId == null ? null : const Uuid().v4();
    }
    return _batchId;
  }

  ReceiveHistoryService(this._persistence, [this._batch]);

  @override
  List<ReceiveHistoryEntry> init() => _persistence.getReceiveHistory();
}

/// Concurrent file completions must read the previous committed state. Refena
/// runs after() once the state is committed, including on write failure.
abstract class _HistoryUpdate extends AsyncReduxAction<ReceiveHistoryService, List<ReceiveHistoryEntry>> {
  final _done = Completer<void>();

  @override
  Future<void> before() {
    final previous = notifier._pending;
    notifier._pending = _done.future;
    return previous;
  }

  @override
  void after() => _done.complete();
}

/// Adds a history entry.
class AddHistoryEntryAction extends _HistoryUpdate {
  final String? sessionId;
  final String entryId;
  final String fileName;
  final FileType fileType;
  final String? path;
  final bool savedToGallery;
  final bool isMessage;
  final int fileSize;
  final String senderAlias;
  final DateTime timestamp;

  AddHistoryEntryAction({
    this.sessionId,
    required this.entryId,
    required this.fileName,
    required this.fileType,
    required this.path,
    required this.savedToGallery,
    required this.isMessage,
    required this.fileSize,
    required this.senderAlias,
    required this.timestamp,
  });

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (!notifier._persistence.isSaveToHistory()) {
      return state;
    }

    final batchId = notifier._batchFor(sessionId);
    final sameBatch = batchId != null && state.any((entry) => entry.batchId == batchId);
    final updated = [
      ReceiveHistoryEntry(
        id: entryId,
        batchId: batchId,
        fileName: fileName,
        fileType: fileType,
        path: path,
        savedToGallery: savedToGallery,
        isMessage: isMessage,
        fileSize: fileSize,
        senderAlias: senderAlias,
        timestamp: timestamp,
      ),
      if (sameBatch) ...state.where((e) => e.batchId == batchId && e.id != entryId),
      if (sameBatch)
        ...state.where((e) => e.batchId != batchId)
      else ...[
        ...historyBatches(state).take(batchId == null ? _maxHistoryBatches : _maxHistoryBatches - 1).expand((batch) => batch),
        ...state.where((entry) => entry.batchId == null).take(batchId == null ? _maxUnbatchedEntries - 1 : _maxUnbatchedEntries),
      ],
    ];
    await notifier._persistence.setReceiveHistory(updated);
    if (sessionId != null) notifier._batch?.record(sessionId!, updated.first);
    return updated;
  }
}

/// Saves one complete outgoing batch without changing the current received batch.
/// Batch IDs are local session IDs; repeated saves replace the same batch.
class AddOutgoingHistoryBatchAction extends _HistoryUpdate {
  final List<ReceiveHistoryEntry> entries;
  AddOutgoingHistoryBatchAction(this.entries);

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (entries.isEmpty || !notifier._persistence.isSaveToHistory()) return state;
    final batchId = entries.first.batchId;
    final updated = [
      ...entries,
      ...historyBatches(state).where((batch) => batch.first.batchId != batchId).take(_maxHistoryBatches - 1).expand((batch) => batch),
      ...state.where((entry) => entry.batchId == null).take(_maxUnbatchedEntries),
    ];
    await notifier._persistence.setReceiveHistory(updated);
    return updated;
  }
}

/// Removes a history entry.
class RemoveHistoryEntryAction extends _HistoryUpdate {
  final String entryId;
  final String? batchId;

  RemoveHistoryEntryAction(this.entryId, {this.batchId});

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    final index = state.indexWhere((e) => e.id == entryId && e.batchId == batchId);
    if (index == -1) {
      return state;
    }
    final updated = [...state]..removeAt(index);
    await notifier._persistence.setReceiveHistory(updated);
    notifier._batch?.remove(state[index]);
    return updated;
  }
}

/// Removes all history entries.
class RemoveAllHistoryEntriesAction extends _HistoryUpdate {
  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    await notifier._persistence.setReceiveHistory([]);
    notifier._batch?.clear();
    return [];
  }
}
