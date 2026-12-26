// Modified by Cedarflake for Kaze: retain complete receive batches.
import 'dart:async';

import 'package:collection/collection.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uuid/uuid.dart';

const _maxHistoryBatches = 30;
const _maxUnbatchedEntries = 30;
const _maxPreviewEntries = 30;
final _logger = Logger('ReceiveHistory');

/// Only recorded session boundaries count as transfers. Older entries have
/// neither a batch identifier nor enough information to reconstruct one.
Iterable<List<ReceiveHistoryEntry>> historyBatches(Iterable<ReceiveHistoryEntry> entries) =>
    entries.where((entry) => entry.batchId != null).groupListsBy((entry) => entry.batchId).values;

/// The transfer page only shows the latest batch received during this run.
/// Keep the session key out of the persisted, cross-session history.
final currentReceiveBatchProvider = NotifierProvider<CurrentReceiveBatch, List<ReceiveHistoryEntry>>((ref) => CurrentReceiveBatch());

class CurrentReceiveBatch extends Notifier<List<ReceiveHistoryEntry>> {
  String? _session;
  String? _recordedBatch;
  String? _acceptedSession;
  String? _acceptedBatch;

  @override
  List<ReceiveHistoryEntry> init() => const [];

  /// Binds the preview to the latest accepted file batch. A durable receipt
  /// from an older session still belongs in history, not in this preview.
  void beginSession({required String sessionId, required String localBatchId}) {
    _acceptedSession = sessionId;
    _acceptedBatch = localBatchId;
  }

  void record(String session, ReceiveHistoryEntry entry, {bool boundReceipt = false}) {
    if (boundReceipt && (_acceptedSession != session || _acceptedBatch != entry.batchId)) return;
    final previous = _session == session && _recordedBatch == entry.batchId ? state : const <ReceiveHistoryEntry>[];
    _session = session;
    _recordedBatch = entry.batchId;
    state = [entry, ...previous.where((item) => item.id != entry.id).take(_maxPreviewEntries - 1)];
  }

  void _expireClipboard(bool Function(ReceiveHistoryEntry) retired) {
    if (state.any(retired)) state = _clearClipboardPaths(state, retired);
  }

  void remove(ReceiveHistoryEntry entry) => state = state.where((e) => e.batchId != entry.batchId || e.id != entry.id).toList();

  void clear() {
    _session = null;
    _recordedBatch = null;
    _acceptedSession = null;
    _acceptedBatch = null;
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
  Future<bool> Function(String batchId, String path)? _isClipboardRetired;
  DateTime? _lastClipboardSweep;

  Future<bool> _checkClipboard(ReceiveHistoryEntry entry) async {
    final check = _isClipboardRetired;
    if (check == null) return false;
    try {
      return await check(entry.batchId!, entry.path!);
    } catch (e, st) {
      _logger.warning('Could not verify clipboard file availability', e, st);
      return false;
    }
  }

  // Only generation stamps and file IDs are retained, not receipt contents.
  // The IDs are local UUIDs; keeping the fence for this process prevents
  // eviction or user deletion of a history row from making it replayable.
  final _outgoing = <String, _OutgoingHistoryGeneration>{};

  _OutgoingHistoryGeneration _outgoingFor(String batchId, List<ReceiveHistoryEntry> visible) {
    final generation = _outgoing.putIfAbsent(batchId, _OutgoingHistoryGeneration.new);
    if (visible.isNotEmpty) generation.observeCommitted(visible);
    return generation;
  }

  /// Used by the receipt owner to discard superseded/cleared pending snapshots.
  bool isOutgoingSettled(String batchId, DateTime generation) => _outgoing[batchId]?.isSettled(generation) ?? false;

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

DateTime _latestTimestamp(List<ReceiveHistoryEntry> batch) => batch.map((entry) => entry.timestamp).reduce((a, b) => a.isAfter(b) ? a : b);

/// The terminal timestamp is also the SendNotifier's per-batch generation
/// stamp: _nextEndTime advances it monotonically for actual retry terminals.
/// No wall-clock cutoff is used for clear/delete. All observations and
/// deletion intents occur in the same serialized history mutation queue.
class _OutgoingHistoryGeneration {
  DateTime? _latestObserved;
  DateTime? _settled;
  final _observedFiles = <String>{};
  final _hiddenUntilRetry = <String>{};
  final _explicitlyDeleted = <String>{};

  bool isSettled(DateTime generation) =>
      (_settled != null && !generation.isAfter(_settled!)) || (_latestObserved != null && generation.isBefore(_latestObserved!));

  bool admit(DateTime generation, Iterable<String> fileIds, Set<String> retryFileIds) {
    if (isSettled(generation)) {
      return false;
    }
    if (_latestObserved == null || generation.isAfter(_latestObserved!)) {
      _latestObserved = generation;
      _observedFiles
        ..clear()
        ..addAll(fileIds);
      // A clear or disabled recording hides old results. Only files actually
      // retried in a later terminal can be recorded again. An explicit
      // per-file deletion remains a tombstone for this batch's lifetime.
      _hiddenUntilRetry.removeAll(retryFileIds);
    }
    return true;
  }

  void observeCommitted(List<ReceiveHistoryEntry> entries) {
    final generation = _latestTimestamp(entries);
    if (_latestObserved == null || generation.isAfter(_latestObserved!)) {
      _latestObserved = generation;
      _observedFiles
        ..clear()
        ..addAll(entries.map((entry) => entry.id));
    }
    settle(generation);
  }

  void settle(DateTime generation) {
    if (_settled == null || generation.isAfter(_settled!)) _settled = generation;
  }

  void suppressCurrent() {
    _hiddenUntilRetry.addAll(_observedFiles);
    final generation = _latestObserved;
    if (generation != null) settle(generation);
  }

  void clearVisible(Iterable<String> fileIds) => _hiddenUntilRetry.addAll(fileIds);

  void deleteFile(String fileId) => _explicitlyDeleted.add(fileId);

  bool includes(String fileId) => !_hiddenUntilRetry.contains(fileId) && !_explicitlyDeleted.contains(fileId);
}

/// Concurrent file completions must read the previous committed state. Refena
/// runs after() once the state is committed, including on write failure.
sealed class HistoryUpdate extends AsyncReduxAction<ReceiveHistoryService, List<ReceiveHistoryEntry>> {
  final _done = Completer<void>();

  @override
  Future<void> before() {
    final previous = notifier._pending;
    notifier._pending = _done.future;
    return previous;
  }

  @override
  void after() => _done.complete();

  Future<bool> persistReceived(List<ReceiveHistoryEntry> updated, {int attempts = 3, bool availabilityOnly = false}) async {
    // Keep the immutable receipt and its exact pair through a bounded retry.
    // This action is serialized with all other history mutations, so a retry
    // cannot write an older snapshot over a newer batch.
    for (var attempt = 1; attempt <= attempts; attempt++) {
      if (!availabilityOnly && !notifier._persistence.isSaveToHistory()) return false;
      try {
        await notifier._persistence.setReceiveHistory(updated);
        return true;
      } catch (e, st) {
        _logger.warning('Could not persist received file history (attempt $attempt/$attempts)', e, st);
        if (attempt == attempts) {
          // The file is already gone. Keep the correction visible even when
          // storage is down; the next write or startup will repair it on disk.
          if (availabilityOnly) return false;
          rethrow;
        }
        await Future<void>.delayed(Duration(milliseconds: 50 * attempt));
      }
    }
    return false;
  }

  Future<List<ReceiveHistoryEntry>> _expireClipboard(bool Function(ReceiveHistoryEntry) retired) async {
    notifier._batch?._expireClipboard(retired);
    if (!state.any(retired)) return state;
    final updated = _clearClipboardPaths(state, retired);
    await persistReceived(updated, availabilityOnly: true);
    return updated;
  }
}

/// Adds a history entry.
class AddHistoryEntryAction extends HistoryUpdate {
  final String? sessionId;

  /// For a published receipt, the local batch UUID allocated when this
  /// session was accepted. It is carried by the receipt, not inferred from
  /// whichever session happens to be visible when the receipt is persisted.
  /// Legacy message/entry callers can omit it.
  final String? localBatchId;
  final String entryId;
  final String fileName;
  final FileType fileType;
  final String? path;
  final bool clipboardFile;
  final bool savedToGallery;
  final bool isMessage;
  final int fileSize;
  final String senderAlias;
  final DateTime timestamp;

  AddHistoryEntryAction({
    this.clipboardFile = false,
    this.sessionId,
    this.localBatchId,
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

    final batchId = localBatchId ?? notifier._batchFor(sessionId);
    var entry = ReceiveHistoryEntry(
      id: entryId,
      batchId: batchId,
      fileName: fileName,
      fileType: fileType,
      path: path,
      savedToGallery: savedToGallery,
      clipboardFile: clipboardFile,
      isMessage: isMessage,
      fileSize: fileSize,
      senderAlias: senderAlias,
      timestamp: timestamp,
    );
    final batchIndex = batchId == null ? -1 : state.indexWhere((existing) => existing.batchId == batchId);

    if (localBatchId != null && batchIndex >= 0) {
      final previous = state.firstWhereOrNull((existing) => existing.batchId == batchId && existing.id == entryId);
      // A retired private copy is terminal for this local batch and file ID.
      if (previous == entry) return state;
      if (previous != null && previous.received) {
        if (previous.timestamp.isAfter(timestamp) || previous.clipboardFile && previous.path == null) return state;
      }
    }

    // A first receipt can arrive after cleanup, even when no history row
    // existed at the time. Fresh publications need no additional file I/O.
    final sweep = notifier._lastClipboardSweep;
    if (_hasClipboardPath(entry) && sweep != null && !timestamp.isAfter(sweep)) {
      final retired = await notifier._checkClipboard(entry).timeout(_clipboardProbeTimeout, onTimeout: () => false);
      if (retired) entry = entry.copyWith(path: null);
    }

    final updated = batchIndex >= 0
        ? [
            // A late file from an older batch must not move the entire batch
            // ahead of the newer transfer that is already in history.
            ...state.take(batchIndex),
            entry,
            ...state.where((e) => e.batchId == batchId && e.id != entryId),
            ...state.skip(batchIndex).where((e) => e.batchId != batchId),
          ]
        : [
            entry,
            ...historyBatches(state).take(batchId == null ? _maxHistoryBatches : _maxHistoryBatches - 1).expand((batch) => batch),
            ...state.where((existing) => existing.batchId == null).take(batchId == null ? _maxUnbatchedEntries - 1 : _maxUnbatchedEntries),
          ];

    if (!await persistReceived(updated, attempts: localBatchId == null ? 1 : 3)) return state;

    if (sessionId != null) {
      notifier._batch?.record(sessionId!, entry, boundReceipt: localBatchId != null);
    }
    return updated;
  }
}

/// A late publication may replace a failed attempt. A failed attempt may
/// never replace a real file or bring an older batch back to the front.
class AddUnreceivedItemsAction extends HistoryUpdate {
  AddUnreceivedItemsAction(Iterable<ReceiveHistoryEntry> entries) : entries = List.unmodifiable(entries);

  final List<ReceiveHistoryEntry> entries;

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (entries.isEmpty || !notifier._persistence.isSaveToHistory()) return state;
    final batch = entries.first.batchId;
    if (batch == null ||
        entries.any(
          (e) => e.batchId != batch || e.isOutgoing || e.incomingOutcome == null || e.path != null || e.isMessage && e.fileName.isNotEmpty,
        )) {
      throw StateError('Invalid unreceived history entries');
    }
    final existing = state.where((e) => e.batchId == batch);
    if (existing.any((e) => e.isOutgoing)) throw StateError('History batch already belongs to a send');
    final ids = existing.map((e) => e.id).toSet();
    final missing = entries.where((e) => ids.add(e.id)).toList();
    if (missing.isEmpty) return state;
    final index = state.lastIndexWhere((e) => e.batchId == batch);
    final updated = index < 0
        ? [
            ...missing,
            ...historyBatches(state).take(_maxHistoryBatches - 1).expand((batch) => batch),
            ...state.where((entry) => entry.batchId == null),
          ]
        : [...state.take(index + 1), ...missing, ...state.skip(index + 1)];
    return await persistReceived(updated) ? updated : state;
  }
}

/// Saves one complete outgoing batch without changing the current received batch.
/// Batch IDs are local session IDs; repeated saves replace the same batch.
class AddOutgoingHistoryBatchAction extends HistoryUpdate {
  final List<ReceiveHistoryEntry> entries;
  final Set<String> retryFileIds;
  final bool recordingAllowedAtCapture;

  AddOutgoingHistoryBatchAction(
    List<ReceiveHistoryEntry> entries, {
    Set<String> retryFileIds = const {},
    this.recordingAllowedAtCapture = true,
  }) : entries = List.unmodifiable(entries),
       retryFileIds = Set.unmodifiable(retryFileIds);

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (entries.isEmpty) return state;
    final batchId = entries.first.batchId;
    final fileIds = entries.map((entry) => entry.id).toSet();
    if (batchId == null ||
        entries.any((entry) => entry.batchId != batchId || !entry.isOutgoing) ||
        fileIds.length != entries.length ||
        !fileIds.containsAll(retryFileIds)) {
      throw StateError('Invalid outgoing history batch identity');
    }
    final previous = state.where((entry) => entry.batchId == batchId).toList();
    if (previous.any((entry) => !entry.isOutgoing)) throw StateError('History batch identity already belongs to a receive');
    final timestamp = _latestTimestamp(entries);
    final generation = notifier._outgoingFor(batchId, previous);
    if (!generation.admit(timestamp, fileIds, retryFileIds)) return state;
    if (!recordingAllowedAtCapture || !notifier._persistence.isSaveToHistory()) {
      generation.suppressCurrent();
      return state;
    }

    final included = entries.where((entry) => generation.includes(entry.id)).toList();
    if (included.isEmpty) {
      generation.settle(timestamp);
      return state;
    }
    // Recording being disabled is not itself a clear/delete of older visible
    // entries; keep an already-visible result whose newer update was hidden.
    final visible = [
      ...included,
      ...previous.where((entry) => !generation.includes(entry.id)),
    ];
    final List<ReceiveHistoryEntry> updated;
    if (previous.isNotEmpty) {
      final index = state.indexWhere((entry) => entry.batchId == batchId);
      // Retried file statuses replace this batch at its previous position.
      // Late/replayed snapshots cannot promote or regress history.
      updated = [
        ...state.take(index),
        ...visible,
        ...state.skip(index).where((entry) => entry.batchId != batchId),
      ];
    } else {
      final batches = historyBatches(state).toList();
      final index = batches.indexWhere((batch) => !timestamp.isBefore(_latestTimestamp(batch)));
      batches.insert(index < 0 ? batches.length : index, visible);
      updated = [
        ...batches.take(_maxHistoryBatches).expand((batch) => batch),
        ...state.where((entry) => entry.batchId == null).take(_maxUnbatchedEntries),
      ];
    }

    // Serialized bounded attempts retain the exact captured snapshot.
    const attempts = 3;
    for (var attempt = 1; attempt <= attempts; attempt++) {
      if (!notifier._persistence.isSaveToHistory()) {
        generation.suppressCurrent();
        return state;
      }
      try {
        await notifier._persistence.setReceiveHistory(updated);
        generation.settle(timestamp);
        return updated;
      } catch (e, st) {
        _logger.warning('Could not persist outgoing transfer history (attempt $attempt/$attempts)', e, st);
        if (attempt == attempts) rethrow;
        await Future<void>.delayed(Duration(milliseconds: 50 * attempt));
      }
    }
    return state;
  }
}

const _clipboardProbeTimeout = Duration(seconds: 2);

bool _hasClipboardPath(ReceiveHistoryEntry entry) =>
    entry.clipboardFile && entry.received && !entry.isMessage && !entry.savedToGallery && entry.batchId != null && entry.path != null;

List<ReceiveHistoryEntry> _clearClipboardPaths(List<ReceiveHistoryEntry> history, bool Function(ReceiveHistoryEntry) retired) => [
  for (final entry in history) retired(entry) ? entry.copyWith(path: null) : entry,
];

/// A crash can leave the history path behind after native retirement removed
/// both the copy and its receipt. Probe outside the serialized write queue and
/// apply the result only to unchanged entries still present when we commit.
class ReconcileClipboardHistoryAction extends HistoryUpdate {
  ReconcileClipboardHistoryAction(this.isRetired);

  final Future<bool> Function(String batchId, String path) isRetired;
  final _retired = Set<ReceiveHistoryEntry>.identity();

  @override
  Future<void> before() async {
    notifier._isClipboardRetired = isRetired;
    notifier._lastClipboardSweep = DateTime.now();
    await notifier._pending;
    try {
      for (final entry in state) {
        if (notifier.disposed) break;
        if (!_hasClipboardPath(entry)) continue;
        if (await notifier._checkClipboard(entry).timeout(_clipboardProbeTimeout)) _retired.add(entry);
      }
    } on TimeoutException catch (e, st) {
      // A timeout does not cancel the native request. Stop before issuing more.
      _logger.warning('Clipboard history verification timed out', e, st);
    }
    await super.before();
  }

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (notifier.disposed || _retired.isEmpty) return state;
    return _expireClipboard(_retired.contains);
  }
}

/// Expiry changes availability only. Keep the original batch and outcome.
class ExpireClipboardFilesAction extends HistoryUpdate {
  final Set<String> paths;
  ExpireClipboardFilesAction(this.paths);

  @override
  Future<List<ReceiveHistoryEntry>> reduce() {
    notifier._lastClipboardSweep = DateTime.now();
    return _expireClipboard((entry) => _hasClipboardPath(entry) && paths.contains(entry.path));
  }
}

/// Removes a history entry.
class RemoveHistoryEntryAction extends HistoryUpdate {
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
    final removed = state[index];
    if (removed.isOutgoing && removed.batchId != null) {
      notifier
          ._outgoingFor(removed.batchId!, state.where((entry) => entry.batchId == removed.batchId && entry.isOutgoing).toList())
          .deleteFile(removed.id);
    }
    notifier._batch?.remove(removed);
    return updated;
  }
}

/// Removes all history entries.
class RemoveAllHistoryEntriesAction extends HistoryUpdate {
  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    await notifier._persistence.setReceiveHistory([]);
    // Include exhausted writes that never reached the visible list, as well
    // as committed batches loaded from an earlier process. Only a successful
    // clear settles those exact generations.
    for (final batch in historyBatches(state).where((batch) => batch.first.isOutgoing)) {
      notifier._outgoingFor(batch.first.batchId!, batch).clearVisible(batch.map((entry) => entry.id));
    }
    for (final generation in notifier._outgoing.values) {
      generation.suppressCurrent();
    }
    notifier._batch?.clear();
    return [];
  }
}
