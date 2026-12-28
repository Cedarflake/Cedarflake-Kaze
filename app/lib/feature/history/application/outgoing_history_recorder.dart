import 'dart:async';

import 'package:localsend_app/feature/history/domain/history_batches.dart';
import 'package:localsend_app/feature/history/domain/outgoing_history_generation.dart';
import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:logging/logging.dart';

final _sendLogger = Logger('Send');

class OutgoingHistoryWrite {
  OutgoingHistoryWrite(this.batch, List<ReceiveHistoryEntry> entries, Set<String> retryFileIds, this.recordingEnabled)
    : entries = List.unmodifiable(entries),
      retryFileIds = Set.unmodifiable(retryFileIds);
  final OutgoingHistoryBatch batch;
  final List<ReceiveHistoryEntry> entries;
  final Set<String> retryFileIds;
  final bool recordingEnabled;
  Future<void>? _writing;
  DateTime get timestamp => entries.first.timestamp;
}

class OutgoingHistoryRecorder {
  OutgoingHistoryRecorder({
    required this.ledger,
    required this._persist,
    required this._recordingEnabled,
    required this._progress,
  });
  final OutgoingHistoryLedger ledger;
  final Future<void> Function(OutgoingHistoryWrite) _persist;
  final bool Function() _recordingEnabled;
  final TransferProgressReader Function() _progress;
  final _pending = <OutgoingHistoryBatch, OutgoingHistoryWrite>{};
  bool _retrying = false;

  OutgoingHistoryBatch open(String sessionId) => ledger.open(sessionId);

  /// Immutable terminal status and per-file state are captured synchronously
  /// before any UI close or new transfer can remove the live progress.
  Future<void> record(OutgoingHistoryBatch batch, SendSessionState session, {Set<String> retryFileIds = const {}}) async {
    if (batch.retired || session.status == SessionStatus.waiting || session.status == SessionStatus.sending) return;
    if (batch.id != session.sessionId || !identical(ledger[batch.id], batch)) throw StateError('Wrong outgoing history owner');
    final timestamp = batch.timestamp(session.endTime);
    final lastCaptured = batch.lastCaptured;
    if (lastCaptured != null && !timestamp.isAfter(lastCaptured)) {
      final pending = _pending[batch];
      if (pending != null && pending.timestamp == timestamp) await _writeAndRecover(pending);
      return;
    }
    final progress = _progress();
    final entries = session.files.values
        .map((sending) {
          final status = progress.getStatus(sessionId: session.sessionId, fileId: sending.file.id);
          final message = sending.file.fileType == FileType.text && sending.file.preview != null;
          return ReceiveHistoryEntry(
            id: sending.file.id,
            batchId: session.sessionId,
            outgoingStatus:
                session.status == SessionStatus.finishedWithErrors &&
                    (session.issue == TransferIssue.timeout || session.issue == TransferIssue.expired)
                ? 'expired'
                : session.status.name,
            outgoingFileStatus: status.name,
            fileName: message ? (status == FileStatus.finished ? sending.file.preview! : '') : sending.file.fileName,
            fileType: sending.file.fileType,
            path: null,
            savedToGallery: false,
            isMessage: message,
            fileSize: sending.file.size,
            senderAlias: session.target.alias,
            timestamp: timestamp,
          );
        })
        .toList(growable: false);
    if (entries.isEmpty) return;

    // Same-generation Done/retirement cannot recapture changed live progress
    // or a now-enabled history preference. Retry only the exact old receipt.
    bool recordingEnabled;
    try {
      recordingEnabled = _recordingEnabled();
    } catch (e, st) {
      _sendLogger.warning('Could not read history recording preference; terminal receipt suppressed', e, st);
      recordingEnabled = false;
    }
    batch.capture(timestamp);
    final receipt = OutgoingHistoryWrite(batch, entries, retryFileIds, recordingEnabled);
    final old = _pending[batch];
    _pending[batch] = receipt;
    if (old != null && old._writing == null) batch.release();
    await _writeAndRecover(receipt);
  }

  // The first successful write after an outage may be a repeat of the
  // latest terminal event. Resume the backlog from either entry point.
  Future<void> _writeAndRecover(OutgoingHistoryWrite receipt) async {
    await _write(receipt);
    if (_pending.isNotEmpty && !_pending.containsKey(receipt.batch)) await retryPending();
  }

  Set<String> get pendingBatches {
    discardSettled();
    return Set.unmodifiable(_pending.keys.map((batch) => batch.id));
  }

  void _drop(OutgoingHistoryWrite receipt) {
    if (!identical(_pending[receipt.batch], receipt)) return;
    _pending.remove(receipt.batch);
    receipt.batch.release();
  }

  void discardSettled() {
    for (final receipt in _pending.values.toList()) {
      if (receipt._writing == null && receipt.batch.generation.isSettled(receipt.timestamp)) _drop(receipt);
    }
  }

  // In-flight writes and the live sender hold independent references.
  void _limitFailedReceipts() {
    if (_pending.length <= maxHistoryBatches) return;
    discardSettled();
    final failed = _pending.values.where((receipt) => receipt._writing == null).toList();
    if (failed.length <= maxHistoryBatches) return;
    failed.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    for (final receipt in failed.skip(maxHistoryBatches)) {
      _drop(receipt);
    }
  }

  Future<void> retryPending() async {
    if (_retrying || _pending.isEmpty) return;
    _retrying = true;
    try {
      discardSettled();
      for (final receipt in _pending.values.toList()) {
        if (receipt._writing != null || !identical(_pending[receipt.batch], receipt)) continue;
        await _write(receipt);
        if (identical(_pending[receipt.batch], receipt)) break;
      }
    } finally {
      _retrying = false;
    }
  }

  Future<void> _write(OutgoingHistoryWrite receipt) {
    final writing = receipt._writing;
    if (writing != null) return writing;
    if (receipt.batch.generation.isSettled(receipt.timestamp)) {
      _drop(receipt);
      return Future.value();
    }
    // Install the in-flight marker before dispatch. A synchronous observer
    // can close the session and request this same receipt again.
    final done = Completer<void>();
    receipt._writing = done.future;
    done.complete(_persistReceipt(receipt));
    return done.future;
  }

  Future<void> _persistReceipt(OutgoingHistoryWrite receipt) async {
    var saved = false;
    try {
      await Future<void>.sync(() => _persist(receipt));
      saved = true;
    } catch (e, st) {
      _sendLogger.warning('Could not save outgoing transfer history; terminal receipt retained for retry', e, st);
    } finally {
      receipt._writing = null;
      if (!identical(_pending[receipt.batch], receipt)) {
        // A newer capture superseded this snapshot while it was writing.
        receipt.batch.release();
      } else if (saved || receipt.batch.generation.isSettled(receipt.timestamp)) {
        _drop(receipt);
      }
      _limitFailedReceipts();
    }
  }
}
