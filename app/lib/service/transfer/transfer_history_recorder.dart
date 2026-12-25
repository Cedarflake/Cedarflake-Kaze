import 'dart:convert';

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
import 'package:refena_flutter/refena_flutter.dart';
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

  Future<void> record(Ref ref) async {
    try {
      await ref
          .redux(receiveHistoryProvider)
          .dispatchAsync(
            AddHistoryEntryAction(
              sessionId: _sessionId,
              localBatchId: _entry.batchId,
              entryId: _entry.id,
              fileName: _entry.fileName,
              fileType: _entry.fileType,
              path: _entry.path,
              savedToGallery: _entry.savedToGallery,
              isMessage: _entry.isMessage,
              fileSize: _entry.fileSize,
              senderAlias: _entry.senderAlias,
              timestamp: _entry.timestamp,
            ),
          );
    } catch (e, st) {
      _receiveLogger.warning('Published file could not be saved to history', e, st);
    }
  }
}

/// Snapshot terminal file statuses synchronously, before the caller removes the live session.
Future<void> recordOutgoingHistory(Ref ref, SendSessionState session) async {
  if (session.status == SessionStatus.waiting || session.status == SessionStatus.sending) return;
  try {
    final progress = ref.read(fileTransferProvider);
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
    await ref.redux(receiveHistoryProvider).dispatchAsync(AddOutgoingHistoryBatchAction(entries));
  } catch (e, st) {
    _sendLogger.warning('Could not save outgoing transfer history', e, st);
  }
}

/// An inline message has already arrived in the prepare payload: bind its
/// immutable receipt to a local batch before any slow persistence, so a
/// previous file's late publication cannot take over the current preview.
/// History failure is separate from actually receiving/displaying the text.
Future<void> recordInlineReceivedMessage(
  Ref ref, {
  required String sessionId,
  required String message,
  required String senderAlias,
}) async {
  final localBatchId = const Uuid().v4();
  ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: sessionId, localBatchId: localBatchId);
  try {
    await ref
        .redux(receiveHistoryProvider)
        .dispatchAsync(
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
