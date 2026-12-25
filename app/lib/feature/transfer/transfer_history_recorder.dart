import 'dart:convert';

import 'package:collection/collection.dart';

import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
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
  _PendingOutgoingReceipt(this.sessionId, List<ReceiveHistoryEntry> entries) : entries = List.unmodifiable(entries);
  final String sessionId;
  final List<ReceiveHistoryEntry> entries;
  Future<void>? writing;
  DateTime get timestamp => entries.first.timestamp;
}

/// Application history use case. Its injected persistence decisions remain
/// separate from the live transfer owner and native publication result.
/// Captures file status synchronously before retirement, then awaits history.
class TransferHistoryRecorder {
  TransferHistoryRecorder({
    required this._persistIncoming,
    required this._persistOutgoing,
    required this._beginBatch,
    required this._progress,
  });

  final Future<void> Function(AddHistoryEntryAction) _persistIncoming;
  final Future<void> Function(List<ReceiveHistoryEntry>) _persistOutgoing;
  final void Function(String sessionId, String localBatchId) _beginBatch;
  final FileTransferNotifier Function() _progress;
  final _pendingOutgoing = <String, _PendingOutgoingReceipt>{};

  Future<void> recordReceived(ReceivedFileHistory history) async {
    final entry = history._entry;
    try {
      await _persistIncoming(
        AddHistoryEntryAction(
          sessionId: history._sessionId,
          localBatchId: entry.batchId,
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
    } catch (e, st) {
      _receiveLogger.warning('Published file could not be saved to history', e, st);
    }
  }

  /// Immutable terminal status and per-file state are captured synchronously
  /// before any UI close or new transfer can remove the live progress.
  Future<void> recordOutgoing(SendSessionState session) async {
    if (session.status == SessionStatus.waiting || session.status == SessionStatus.sending) return;
    final progress = _progress();
    final timestamp = DateTime.fromMillisecondsSinceEpoch(session.endTime ?? DateTime.now().millisecondsSinceEpoch, isUtc: true);
    final entries = [
      for (final sending in session.files.values)
        ReceiveHistoryEntry(
          id: sending.file.id,
          batchId: session.sessionId,
          outgoingStatus: session.status.name,
          outgoingFileStatus: progress.getStatus(sessionId: session.sessionId, fileId: sending.file.id).name,
          fileName: sending.file.preview ?? sending.file.fileName,
          fileType: sending.file.fileType,
          path: null,
          savedToGallery: false,
          isMessage: sending.file.fileType == FileType.text && sending.file.preview != null,
          fileSize: sending.file.size,
          senderAlias: session.target.alias,
          timestamp: timestamp,
        ),
    ];
    if (entries.isEmpty) return;

    final existing = _pendingOutgoing[session.sessionId];
    if (existing != null) {
      if (existing.timestamp.isAfter(timestamp)) return;
      if (const ListEquality<ReceiveHistoryEntry>().equals(existing.entries, entries)) {
        // A concurrent close and terminal notification share one bounded
        // write. A later explicit Done can retry an exhausted receipt.
        await _writeOutgoing(existing);
        return;
      }
    }
    final receipt = _PendingOutgoingReceipt(session.sessionId, entries);
    _pendingOutgoing[session.sessionId] = receipt;
    await _writeOutgoing(receipt);
  }

  /// Exhausted writes retain their exact snapshot independently of the
  /// removed live/UI session. This is in-process recovery, not a durable
  /// crash journal.
  Set<String> get pendingOutgoingBatches => Set.unmodifiable(_pendingOutgoing.keys);

  Future<void> retryPendingOutgoing() async {
    for (final receipt in _pendingOutgoing.values.toList()) {
      if (identical(_pendingOutgoing[receipt.sessionId], receipt)) await _writeOutgoing(receipt);
    }
  }

  Future<void> _writeOutgoing(_PendingOutgoingReceipt receipt) {
    final writing = receipt.writing;
    if (writing != null) return writing;
    final operation = _persistOutgoingReceipt(receipt);
    receipt.writing = operation;
    return operation;
  }

  Future<void> _persistOutgoingReceipt(_PendingOutgoingReceipt receipt) async {
    try {
      await Future<void>.sync(() => _persistOutgoing(receipt.entries));
      if (identical(_pendingOutgoing[receipt.sessionId], receipt)) _pendingOutgoing.remove(receipt.sessionId);
    } catch (e, st) {
      _sendLogger.warning('Could not save outgoing transfer history; terminal receipt retained for retry', e, st);
    } finally {
      receipt.writing = null;
    }
  }

  /// Bind an inline message's immutable receipt before slow persistence.
  Future<void> recordInlineMessage({required String sessionId, required String message, required String senderAlias}) async {
    final localBatchId = const Uuid().v4();
    _beginBatch(sessionId, localBatchId);
    try {
      await _persistIncoming(
        AddHistoryEntryAction(
          sessionId: sessionId,
          localBatchId: localBatchId,
          entryId: const Uuid().v4(),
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
