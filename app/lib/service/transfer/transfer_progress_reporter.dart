import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:refena_flutter/refena_flutter.dart';

typedef TransferProgress = ({int currentBytes, int totalBytes});

/// Compute each session's accepted bytes from the existing live progress
/// owner. TransferNotification retains ownership of cross-session aggregation,
/// throttling and service lifetime.
TransferProgress measureSendProgress(SendSessionState session, FileTransferNotifier progress) {
  return _measureProgress(
    session.files.values
        .where((file) => progress.getStatus(sessionId: session.sessionId, fileId: file.file.id) != FileStatus.skipped)
        .map((file) => file.file),
    session.sessionId,
    progress,
  );
}

TransferProgress measureReceiveProgress(ReceiveSessionState session, FileTransferNotifier progress) {
  return _measureProgress(
    session.files.values.where((file) => file.desiredName != null).map((file) => file.file),
    session.sessionId,
    progress,
  );
}

TransferProgress _measureProgress(Iterable<FileDto> acceptedFiles, String sessionId, FileTransferNotifier progress) {
  int currentBytes = 0;
  int totalBytes = 0;
  for (final file in acceptedFiles) {
    totalBytes += file.size;
    currentBytes += (progress.getProgress(sessionId: sessionId, fileId: file.id) * file.size).round();
  }
  return (currentBytes: currentBytes, totalBytes: totalBytes);
}

void reportSendProgress(Ref ref, SendSessionState? session) {
  // Progress events arrive several times per second per file. Avoid walking
  // every file for updates the native notification would throttle away.
  if (!TransferNotification.shouldUpdate || session == null) return;
  _report(session.sessionId, session, measureSendProgress(session, ref.read(fileTransferProvider)));
}

void reportReceiveProgress(Ref ref, ReceiveSessionState session) {
  if (!TransferNotification.shouldUpdate) return;
  _report(session.sessionId, session, measureReceiveProgress(session, ref.read(fileTransferProvider)));
}

void _report(String sessionId, SessionState session, TransferProgress progress) {
  TransferNotification.update(
    sessionId: sessionId,
    currentBytes: progress.currentBytes,
    totalBytes: progress.totalBytes,
    startTime: session.startTime,
    endTime: session.endTime,
  );
}
