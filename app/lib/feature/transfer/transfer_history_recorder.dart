import 'dart:convert';

import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:logging/logging.dart';
import 'package:uuid/uuid.dart';

final _receiveLogger = Logger('ReceiveController');
final _sendLogger = Logger('Send');
final _historyLogger = Logger('ReceiveHistory');

/// An immutable observation of a successful publication. Capture it before
/// looking at the active session, which may already belong to a newer batch.
/// Recording it cannot change the transfer result.
class ReceivedFileHistory {
  final String _sessionId;
  final ReceiveHistoryEntry _entry;

  ReceivedFileHistory._(this._sessionId, this._entry);

  static ReceivedFileHistory? fromReceipt(HttpServerFileUploadResultEvent event) {
    final receipt = event.receipt;
    if (receipt == null || event.error != null || event.cancelled) return null;
    return ReceivedFileHistory._(
      event.sessionId,
      ReceiveHistoryEntry(
        id: event.fileId,
        batchId: receipt.localBatchId,
        clipboardFile: receipt.clipboard != null,
        fileName: receipt.fileName,
        fileType: receipt.fileType,
        path: event.path,
        savedToGallery: event.savedToGallery,
        isMessage: false,
        fileSize: receipt.fileSize,
        senderAlias: receipt.senderAlias,
        timestamp: receipt.timestamp,
      ),
    );
  }

  /// For legacy/synthetic events the controller must first match an accepted
  /// file in the live session. New publications always carry a receipt.
  static ReceivedFileHistory fromAcceptedLegacyEvent(
    HttpServerFileUploadResultEvent event,
    ReceiveSessionState session,
    ReceivingFile file,
  ) => ReceivedFileHistory._(
    event.sessionId,
    ReceiveHistoryEntry(
      id: event.fileId,
      fileName: file.desiredName!,
      fileType: file.file.fileType,
      path: event.path,
      savedToGallery: event.savedToGallery,
      isMessage: false,
      fileSize: file.file.size,
      senderAlias: session.senderAlias,
      timestamp: DateTime.now().toUtc(),
    ),
  );
}

class _PendingOutgoingReceipt {
  _PendingOutgoingReceipt(this.sessionId, List<ReceiveHistoryEntry> entries, Set<String> retryFileIds, this.recordingEnabled)
    : entries = List.unmodifiable(entries),
      retryFileIds = Set.unmodifiable(retryFileIds);
  final String sessionId;
  final List<ReceiveHistoryEntry> entries;
  final Set<String> retryFileIds;
  final bool recordingEnabled;
  Future<void>? writing;
  DateTime get timestamp => entries.first.timestamp;
}

/// Application history use case. Its injected persistence decisions remain
/// separate from the live transfer owner and native publication result.
/// Captures file status synchronously before retirement, then awaits history.
class TransferHistoryRecorder {
  TransferHistoryRecorder({
    required this._persist,
    required this._recordingEnabled,
    required this._isOutgoingSettled,
    required this._beginBatch,
    required this._progress,
  });

  final Future<void> Function(HistoryUpdate) _persist;
  final bool Function() _recordingEnabled;
  final bool Function(String sessionId, DateTime generation) _isOutgoingSettled;
  final void Function(String sessionId, String localBatchId) _beginBatch;
  final FileTransferNotifier Function() _progress;
  final _pendingOutgoing = <String, _PendingOutgoingReceipt>{};
  bool _retrying = false;
  final _lastCapturedOutgoing = <String, DateTime>{};
  final _legacyEndTimes = <String, int>{};

  Future<void> recordReceived(ReceivedFileHistory history) => _recordReceived(history, includePreview: true);

  /// A verified file from a retired server generation is durable history,
  /// never a new event for the current receive preview.
  Future<void> recordRetiredPublication(ReceivedFileHistory history) => _recordReceived(history, includePreview: false);

  Future<void> _recordReceived(ReceivedFileHistory history, {required bool includePreview}) async {
    final entry = history._entry;
    try {
      await _persist(
        AddHistoryEntryAction(
          sessionId: includePreview ? history._sessionId : null,
          localBatchId: entry.batchId,
          entryId: entry.id,
          fileName: entry.fileName,
          fileType: entry.fileType,
          path: entry.path,
          clipboardFile: entry.clipboardFile,
          savedToGallery: entry.savedToGallery,
          isMessage: entry.isMessage,
          fileSize: entry.fileSize,
          senderAlias: entry.senderAlias,
          timestamp: entry.timestamp,
        ),
      );
    } catch (e, st) {
      _receiveLogger.warning('Published file could not be saved to history', e, st);
    }
  }

  Future<void> recordUnreceived(ReceiveSessionState session, ReceiveOutcome outcome) async {
    if (session.status == SessionStatus.finished) return;
    try {
      if (!_recordingEnabled()) return;
      final message = session.message != null;
      final offered = session.status == SessionStatus.waiting;
      final time = DateTime.now().toUtc();
      final entries = <ReceiveHistoryEntry>[
        for (final file in session.files.values)
          if ((offered || file.desiredName != null) && file.path == null && !file.savedToGallery)
            ReceiveHistoryEntry(
              // An inline success may arrive after the listener has retired.
              // It must supersede this provisional row under the same key.
              id: message ? session.batchId : file.file.id,
              batchId: session.batchId,
              incomingOutcome: outcome,
              fileName: message ? '' : file.desiredName ?? file.file.fileName,
              fileType: file.file.fileType,
              path: null,
              savedToGallery: false,
              isMessage: message,
              fileSize: file.file.size,
              senderAlias: session.senderAlias,
              timestamp: time,
            ),
      ];
      if (entries.isNotEmpty) await _persist(AddUnreceivedItemsAction(entries));
    } catch (e, st) {
      _historyLogger.warning('Could not record a receive outcome', e, st);
    }
  }

  /// Immutable terminal status and per-file state are captured synchronously
  /// before any UI close or new transfer can remove the live progress.
  Future<void> recordOutgoing(SendSessionState session, {Set<String> retryFileIds = const {}}) async {
    if (session.status == SessionStatus.waiting || session.status == SessionStatus.sending) return;
    final timestamp = DateTime.fromMillisecondsSinceEpoch(
      session.endTime ?? _legacyEndTimes.putIfAbsent(session.sessionId, () => DateTime.now().millisecondsSinceEpoch),
      isUtc: true,
    );
    final lastCaptured = _lastCapturedOutgoing[session.sessionId];
    if (lastCaptured != null && !timestamp.isAfter(lastCaptured)) {
      final pending = _pendingOutgoing[session.sessionId];
      if (pending != null && pending.timestamp == timestamp) await _writeOutgoing(pending);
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
    _lastCapturedOutgoing[session.sessionId] = timestamp;
    final receipt = _PendingOutgoingReceipt(
      session.sessionId,
      entries,
      retryFileIds,
      recordingEnabled,
    );
    _pendingOutgoing[session.sessionId] = receipt;
    await _writeOutgoing(receipt);
    if (_pendingOutgoing.isNotEmpty && !_pendingOutgoing.containsKey(session.sessionId)) await retryPendingOutgoing();
  }

  /// Exhausted writes retain their exact snapshot independently of the
  /// removed live/UI session. This is in-process recovery, not a durable
  /// crash journal.
  Set<String> get pendingOutgoingBatches {
    _discardSettledReceipts();
    return Set.unmodifiable(_pendingOutgoing.keys);
  }

  bool _settled(String sessionId, DateTime generation) {
    try {
      return _isOutgoingSettled(sessionId, generation);
    } catch (e, st) {
      _sendLogger.warning('Could not inspect outgoing history receipt settlement', e, st);
      return false;
    }
  }

  void _discardSettledReceipts() {
    _pendingOutgoing.removeWhere((sessionId, receipt) => receipt.writing == null && _settled(sessionId, receipt.timestamp));
  }

  // A long storage outage must not retain more file lists or message bodies
  // than can appear in history. An in-flight write keeps its own receipt.
  void _limitFailedReceipts() {
    if (_pendingOutgoing.length <= maxHistoryBatches) return;
    _discardSettledReceipts();
    final failed = _pendingOutgoing.values.where((receipt) => receipt.writing == null).toList();
    if (failed.length <= maxHistoryBatches) return;
    failed.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    for (final receipt in failed.skip(maxHistoryBatches)) {
      _pendingOutgoing.remove(receipt.sessionId);
    }
  }

  Future<void> retryPendingOutgoing() async {
    if (_retrying || _pendingOutgoing.isEmpty) return;
    _retrying = true;
    try {
      _discardSettledReceipts();
      for (final receipt in _pendingOutgoing.values.toList()) {
        if (receipt.writing != null || !identical(_pendingOutgoing[receipt.sessionId], receipt)) continue;
        await _writeOutgoing(receipt);
        // Storage is still unavailable. Do not block unrelated history edits.
        if (identical(_pendingOutgoing[receipt.sessionId], receipt)) break;
      }
    } finally {
      _retrying = false;
    }
  }

  Future<void> _writeOutgoing(_PendingOutgoingReceipt receipt) {
    final writing = receipt.writing;
    if (writing != null) return writing;
    if (_settled(receipt.sessionId, receipt.timestamp)) {
      if (identical(_pendingOutgoing[receipt.sessionId], receipt)) _pendingOutgoing.remove(receipt.sessionId);
      return Future.value();
    }
    final operation = _persistOutgoingReceipt(receipt);
    receipt.writing = operation;
    return operation;
  }

  Future<void> _persistOutgoingReceipt(_PendingOutgoingReceipt receipt) async {
    try {
      await Future<void>.sync(
        () => _persist(
          AddOutgoingHistoryBatchAction(
            receipt.entries,
            retryFileIds: receipt.retryFileIds,
            recordingAllowedAtCapture: receipt.recordingEnabled,
          ),
        ),
      );
      if (identical(_pendingOutgoing[receipt.sessionId], receipt)) _pendingOutgoing.remove(receipt.sessionId);
    } catch (e, st) {
      _sendLogger.warning('Could not save outgoing transfer history; terminal receipt retained for retry', e, st);
    } finally {
      receipt.writing = null;
      _limitFailedReceipts();
    }
  }

  /// A previous listener can finish while its replacement already has a new batch.
  Future<void> recordDeliveredMessage(HttpServerSessionEndEvent event, {required bool includePreview}) async {
    final receipt = event.inlineReceipt;
    final batch = event.localBatchId;
    if (event.reason != ServerSessionEndReason.finished || receipt == null || batch == null) return;
    await recordInlineMessage(
      sessionId: event.sessionId,
      localBatchId: batch,
      includePreview: includePreview,
      message: receipt.message,
      senderAlias: receipt.senderAlias,
    );
  }

  /// Bind an inline message's immutable receipt before slow persistence.
  Future<void> recordInlineMessage({
    required String sessionId,
    required String message,
    required String senderAlias,
    String? localBatchId,
    bool includePreview = true,
  }) async {
    localBatchId ??= const Uuid().v4();
    if (includePreview) _beginBatch(sessionId, localBatchId);
    try {
      await _persist(
        AddHistoryEntryAction(
          sessionId: includePreview ? sessionId : null,
          localBatchId: localBatchId,
          entryId: localBatchId,
          fileName: message,
          fileType: FileType.text,
          path: null,
          savedToGallery: false,
          isMessage: true,
          fileSize: utf8.encode(message).length,
          senderAlias: senderAlias,
          timestamp: DateTime.now().toUtc(),
        ),
      );
    } catch (e, st) {
      _historyLogger.warning('Received inline message could not be saved to history', e, st);
    }
  }
}
