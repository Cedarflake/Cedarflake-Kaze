// Modified by Cedarflake for Kaze: retain complete receive batches.
import 'dart:async';

import 'package:localsend_app/feature/history/application/outgoing_history_recorder.dart';
import 'package:localsend_app/feature/history/domain/history_batches.dart';
import 'package:localsend_app/feature/history/domain/incoming_history_ledger.dart';
import 'package:localsend_app/feature/history/domain/outgoing_history_generation.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uuid/uuid.dart';

const _maxPreviewEntries = 30;
final _logger = Logger('ReceiveHistory');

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

final Provider<OutgoingHistoryRecorder> outgoingHistoryProvider = Provider(
  (ref) => OutgoingHistoryRecorder(
    ledger: OutgoingHistoryLedger(),
    recordingEnabled: () => ref.read(persistenceProvider).isSaveToHistory(),
    persist: (write) async {
      await ref.redux(receiveHistoryProvider).dispatchAsync(AddOutgoingHistoryBatchAction(write));
    },
    progress: () => ref.read(fileTransferProvider),
  ),
);

final incomingHistoryLedgerProvider = Provider((_) => IncomingHistoryLedger());

final receiveHistoryProvider = ReduxProvider<ReceiveHistoryService, List<ReceiveHistoryEntry>>((ref) {
  final outgoing = ref.read(outgoingHistoryProvider);
  return ReceiveHistoryService(
    ref.read(persistenceProvider),
    batch: ref.notifier(currentReceiveBatchProvider),
    outgoing: outgoing.ledger,
    discardSettled: outgoing.discardSettled,
    incoming: ref.read(incomingHistoryLedgerProvider),
  );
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

  final IncomingHistoryLedger _incoming;
  final OutgoingHistoryLedger _outgoing;
  final void Function()? _discardSettled;

  String? _batchFor(String? sessionId) {
    if (sessionId != _sessionId) {
      _sessionId = sessionId;
      _batchId = sessionId == null ? null : const Uuid().v4();
    }
    return _batchId;
  }

  ReceiveHistoryService(
    this._persistence, {
    this._batch,
    IncomingHistoryLedger? incoming,
    OutgoingHistoryLedger? outgoing,
    this._discardSettled,
  }) : _outgoing = outgoing ?? OutgoingHistoryLedger(),
       _incoming = incoming ?? IncomingHistoryLedger();

  @override
  List<ReceiveHistoryEntry> init() => _persistence.getReceiveHistory();
}

/// Concurrent file completions must read the previous committed state. Refena
/// runs after() once the state is committed, including on write failure.
sealed class HistoryUpdate extends AsyncReduxAction<ReceiveHistoryService, List<ReceiveHistoryEntry>> {
  final _done = Completer<void>();
  void Function()? _releaseIncoming;

  String? get incomingBatchId => null;

  @override
  Future<void> before() {
    final previous = notifier._pending;
    notifier._pending = _done.future;
    _releaseIncoming = notifier._incoming.holdWrite(incomingBatchId);
    return previous;
  }

  @override
  void after() {
    _releaseIncoming?.call();
    _done.complete();
  }

  Future<bool> persistHistory(List<ReceiveHistoryEntry> updated, {int attempts = 3, bool availabilityOnly = false}) async {
    // Keep the immutable receipt and its exact pair through a bounded retry.
    // This action is serialized with all other history mutations, so a retry
    // cannot write an older snapshot over a newer batch.
    for (var attempt = 1; attempt <= attempts; attempt++) {
      if (!availabilityOnly && !notifier._persistence.isSaveToHistory()) return false;
      try {
        await notifier._persistence.setReceiveHistory(updated);
        if (!availabilityOnly && state.length >= maxHistoryBatches) notifier._incoming.retireEvicted(state, updated);
        return true;
      } catch (e, st) {
        _logger.warning('Could not persist transfer history (attempt $attempt/$attempts)', e, st);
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
    await persistHistory(updated, availabilityOnly: true);
    return updated;
  }
}

class AddHistoryEntryAction extends HistoryUpdate {
  AddHistoryEntryAction(this.receipt, {this.sessionId});

  final String? sessionId;
  final ReceiveHistoryEntry receipt;

  @override
  String? get incomingBatchId => receipt.batchId;

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (!notifier._persistence.isSaveToHistory()) return state;

    if (!notifier._incoming.allows(receipt) || !canPublishReceipt(state, receipt)) return state;
    final bound = receipt.batchId != null;
    var entry = bound ? receipt : receipt.copyWith(batchId: notifier._batchFor(sessionId));
    // Older private copies may have expired before the first publication was recorded.
    final sweep = notifier._lastClipboardSweep;
    if (_hasClipboardPath(entry) && sweep != null && !entry.timestamp.isAfter(sweep)) {
      final retired = await notifier._checkClipboard(entry).timeout(_clipboardProbeTimeout, onTimeout: () => false);
      if (retired) entry = entry.copyWith(path: null);
    }

    final updated = mergeReceivedHistory(state, entry);
    if (!await persistHistory(updated, attempts: bound ? 3 : 1)) return state;

    if (sessionId != null) notifier._batch?.record(sessionId!, entry, boundReceipt: bound);
    return updated;
  }
}

/// A late publication may replace a failed attempt. A failed attempt may
/// never replace a real file or bring an older batch back to the front.
class AddUnreceivedItemsAction extends HistoryUpdate {
  AddUnreceivedItemsAction(Iterable<ReceiveHistoryEntry> entries, {Set<String> interruptedFileIds = const {}})
    : entries = List.unmodifiable(entries),
      interruptedFileIds = Set.unmodifiable(interruptedFileIds);

  final Set<String> interruptedFileIds;

  final List<ReceiveHistoryEntry> entries;

  @override
  String? get incomingBatchId => entries.firstOrNull?.batchId;

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    if (entries.isEmpty || !notifier._persistence.isSaveToHistory()) return state;
    final updated = mergeUnreceivedHistory(
      state,
      entries.where(notifier._incoming.allows).toList(growable: false),
      interruptedFileIds: interruptedFileIds,
    );
    if (updated == null) return state;
    return await persistHistory(updated) ? updated : state;
  }
}

/// Saves one complete outgoing batch without changing the current received batch.
/// Batch IDs are local session IDs; repeated saves replace the same batch.
class AddOutgoingHistoryBatchAction extends HistoryUpdate {
  AddOutgoingHistoryBatchAction(this.write);
  final OutgoingHistoryWrite write;

  @override
  Future<List<ReceiveHistoryEntry>> reduce() async {
    final batch = write.batch;
    if (!identical(notifier._outgoing[batch.id], batch) || write.entries.isEmpty) return state;
    if (write.entries.first.batchId != batch.id) throw StateError('Mismatched outgoing batch');
    final updated = mergeOutgoingHistory(
      state,
      write.entries,
      batch.generation,
      write.retryFileIds,
      record: write.recordingEnabled && notifier._persistence.isSaveToHistory(),
    );
    if (updated == null) return state;
    if (!await persistHistory(updated)) {
      batch.generation.suppressCurrent();
      return state;
    }
    batch.generation.settle(latestTimestamp(write.entries));
    return updated;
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
    notifier._incoming.remove(removed);
    if (removed.isOutgoing && removed.batchId != null) {
      notifier._outgoing[removed.batchId!]?.generation.deleteFile(removed.id);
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
    // Pending receipts may have no visible entry. Only a successful clear
    // suppresses writes already admitted by the serialized history owner.
    for (final batch in historyBatches(state).where((batch) => batch.first.isOutgoing)) {
      notifier._outgoing[batch.first.batchId!]?.generation.clearVisible(batch.map((entry) => entry.id));
    }
    for (final entry in state) {
      notifier._incoming.remove(entry);
    }
    notifier._outgoing.clear();
    notifier._discardSettled?.call();
    notifier._batch?.clear();
    return [];
  }
}
