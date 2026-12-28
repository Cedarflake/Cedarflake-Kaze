import 'dart:convert';

import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:logging/logging.dart';
import 'package:uuid/uuid.dart';

final _receiveLogger = Logger('ReceiveController');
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

/// Map incoming outcomes to immutable receipts before awaiting storage.
/// A retired listener can publish history without owning the live preview.
class IncomingHistoryRecorder {
  IncomingHistoryRecorder({
    required this._publish,
    required this._reportIncomplete,
    required this._recordingEnabled,
    required this._progress,
    required this._beginBatch,
  });

  final Future<void> Function(String? previewSessionId, ReceiveHistoryEntry entry) _publish;
  final Future<void> Function(List<ReceiveHistoryEntry> entries, Set<String> interruptedFileIds) _reportIncomplete;
  final TransferProgressReader Function() _progress;
  final bool Function() _recordingEnabled;
  final void Function(String sessionId, String localBatchId) _beginBatch;

  Future<void> recordReceived(ReceivedFileHistory history) => _recordReceived(history, includePreview: true);

  /// A verified file from a retired server generation is durable history,
  /// never a new event for the current receive preview.
  Future<void> recordRetiredPublication(ReceivedFileHistory history) => _recordReceived(history, includePreview: false);

  Future<void> _recordReceived(ReceivedFileHistory history, {required bool includePreview}) async {
    try {
      // Capture consent before joining the write queue. The storage owner
      // checks again before committing in case recording was disabled.
      if (!_recordingEnabled()) return;
      await _publish(includePreview ? history._sessionId : null, history._entry);
    } catch (e, st) {
      _receiveLogger.warning('Published file could not be saved to history', e, st);
    }
  }

  Future<void> recordUnreceived(ReceiveSessionState session, ReceiveOutcome outcome, {Set<String> interruptedFileIds = const {}}) async {
    if (session.status == SessionStatus.finished) return;
    try {
      if (!_recordingEnabled()) return;
      final message = session.message != null;
      final offered = session.status == SessionStatus.waiting;
      final time = DateTime.now().toUtc();
      final progress = offered ? null : _progress();
      final entries = <ReceiveHistoryEntry>[];
      for (final file in session.files.values) {
        if ((!offered && file.desiredName == null) || file.path != null || file.savedToGallery) continue;
        final status = progress?.getStatus(sessionId: session.sessionId, fileId: file.file.id);
        if (status == FileStatus.finished || status == FileStatus.skipped) continue;
        final withdrawn = outcome == ReceiveOutcome.canceledBySender && interruptedFileIds.contains(file.file.id);
        entries.add(
          ReceiveHistoryEntry(
            // An inline success may arrive after the listener has retired.
            // It must supersede this provisional row under the same key.
            id: message ? session.batchId : file.file.id,
            batchId: session.batchId,
            incomingOutcome: status == FileStatus.failed && !withdrawn ? ReceiveOutcome.failed : outcome,
            fileName: message ? '' : file.desiredName ?? file.file.fileName,
            fileType: file.file.fileType,
            path: null,
            savedToGallery: false,
            isMessage: message,
            fileSize: file.file.size,
            senderAlias: session.senderAlias,
            timestamp: time,
          ),
        );
      }
      if (entries.isNotEmpty) await _reportIncomplete(entries, interruptedFileIds);
    } catch (e, st) {
      _historyLogger.warning('Could not record a receive outcome', e, st);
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
      if (!_recordingEnabled()) return;
      await _publish(
        includePreview ? sessionId : null,
        ReceiveHistoryEntry(
          batchId: localBatchId,
          id: localBatchId,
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
