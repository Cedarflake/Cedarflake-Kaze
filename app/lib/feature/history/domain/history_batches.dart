import 'package:collection/collection.dart';
import 'package:localsend_app/feature/history/domain/outgoing_history_generation.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';

const maxHistoryBatches = 30;
const maxUnbatchedEntries = 30;

/// Only recorded session boundaries count as transfers. Older entries have
/// neither a batch identifier nor enough information to reconstruct one.
Iterable<List<ReceiveHistoryEntry>> historyBatches(Iterable<ReceiveHistoryEntry> entries) =>
    entries.where((entry) => entry.batchId != null).groupListsBy((entry) => entry.batchId).values;

DateTime latestTimestamp(List<ReceiveHistoryEntry> batch) => batch.map((entry) => entry.timestamp).reduce((a, b) => a.isAfter(b) ? a : b);

/// A history row keeps the original session outcome, even after the user
/// removes another item. Summaries describe the files that are still visible.
enum OutgoingBatchResult { sent, partial, skipped, failed, session }

OutgoingBatchResult outgoingBatchResult(List<ReceiveHistoryEntry> batch) {
  final statuses = batch.map((entry) => entry.outgoingFileStatus).toSet();
  if (statuses.contains('finished')) {
    return statuses.length == 1 ? OutgoingBatchResult.sent : OutgoingBatchResult.partial;
  }
  if (statuses.length != 1) return OutgoingBatchResult.session;
  final session = batch.first.outgoingStatus;
  return switch (statuses.single) {
    // A rejected offer also marks every file as skipped. Keep the reason.
    'skipped' when session != 'declined' && session != 'recipientBusy' && session != 'tooManyAttempts' => OutgoingBatchResult.skipped,
    'failed' when session != 'expired' => OutgoingBatchResult.failed,
    _ => OutgoingBatchResult.session,
  };
}

/// A retry updates its original row. A late result for a batch no longer
/// visible competes for a slot by its own timestamp, never by arrival order.
List<ReceiveHistoryEntry>? mergeOutgoingHistory(
  List<ReceiveHistoryEntry> state,
  List<ReceiveHistoryEntry> entries,
  OutgoingHistoryGeneration generation,
  Set<String> retryFileIds, {
  required bool record,
}) {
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
  final timestamp = latestTimestamp(entries);
  if (previous.isNotEmpty) generation.observeCommitted(latestTimestamp(previous), previous.map((entry) => entry.id));
  if (!generation.admit(timestamp, fileIds, retryFileIds)) return null;
  if (!record) {
    generation.suppressCurrent();
    return null;
  }

  final included = entries.where((entry) => generation.includes(entry.id)).toList();
  if (included.isEmpty) {
    generation.settle(timestamp);
    return null;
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
    final index = batches.indexWhere((batch) => !timestamp.isBefore(latestTimestamp(batch)));
    batches.insert(index < 0 ? batches.length : index, visible);
    updated = [
      ...batches.take(maxHistoryBatches).expand((batch) => batch),
      ...state.where((entry) => entry.batchId == null).take(maxUnbatchedEntries),
    ];
  }

  return updated;
}

/// Keep one row per published file. An expiry is final for the exact
/// clipboard copy, including when an older receipt arrives out of order.
bool canPublishReceipt(List<ReceiveHistoryEntry> state, ReceiveHistoryEntry entry) {
  if (!entry.received) throw StateError('Invalid publication receipt');
  if (entry.batchId == null) return true;
  for (final previous in state) {
    if (previous.batchId != entry.batchId) continue;
    if (previous.isOutgoing) throw StateError('History batch already belongs to a send');
    if (previous.id != entry.id) continue;
    if (previous == entry) return false;
    return !previous.received || !previous.timestamp.isAfter(entry.timestamp) && !(previous.clipboardFile && previous.path == null);
  }
  return true;
}

List<ReceiveHistoryEntry> mergeReceivedHistory(List<ReceiveHistoryEntry> state, ReceiveHistoryEntry entry) {
  final batchId = entry.batchId;
  final batchIndex = batchId == null ? -1 : state.indexWhere((existing) => existing.batchId == batchId);
  return batchIndex >= 0
      ? [
          // A late file from an older batch must not move the entire batch
          // ahead of the newer transfer that is already in history.
          ...state.take(batchIndex),
          entry,
          ...state.where((e) => e.batchId == batchId && e.id != entry.id),
          ...state.skip(batchIndex).where((e) => e.batchId != batchId),
        ]
      : [
          entry,
          ...historyBatches(state).take(batchId == null ? maxHistoryBatches : maxHistoryBatches - 1).expand((batch) => batch),
          ...state.where((existing) => existing.batchId == null).take(batchId == null ? maxUnbatchedEntries - 1 : maxUnbatchedEntries),
        ];
}

List<ReceiveHistoryEntry>? mergeUnreceivedHistory(
  List<ReceiveHistoryEntry> state,
  List<ReceiveHistoryEntry> entries, {
  Set<String> interruptedFileIds = const {},
}) {
  if (entries.isEmpty) return null;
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
  // A short read can be reported before the sender's cancellation reaches
  // the server. Only the worker can identify those interrupted attempts.
  final withdrawn = {
    for (final entry in entries)
      if (entry.incomingOutcome == ReceiveOutcome.canceledBySender && interruptedFileIds.contains(entry.id)) entry.id,
  };
  bool wasInterrupted(ReceiveHistoryEntry item) =>
      item.batchId == batch && item.incomingOutcome == ReceiveOutcome.failed && withdrawn.contains(item.id);
  if (missing.isEmpty && (withdrawn.isEmpty || !existing.any(wasInterrupted))) return null;
  final index = state.lastIndexWhere((e) => e.batchId == batch);
  if (index < 0) {
    return [
      ...missing,
      ...historyBatches(state).take(maxHistoryBatches - 1).expand((batch) => batch),
      ...state.where((entry) => entry.batchId == null),
    ];
  }
  return [
    for (final previous in state.take(index + 1))
      if (wasInterrupted(previous)) previous.copyWith(incomingOutcome: ReceiveOutcome.canceledBySender) else previous,
    ...missing,
    ...state.skip(index + 1),
  ];
}
