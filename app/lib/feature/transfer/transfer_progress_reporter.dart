import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';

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

/// Application-only measurement and report orchestration. The native
/// notification owns throttling and aggregate service lifetime.
class TransferProgressReporter {
  TransferProgressReporter({required this._progress, required this._notifications});

  final FileTransferNotifier Function() _progress;
  final TransferNotifications Function() _notifications;

  void reportSend(SendSessionState? session) {
    // Avoid walking every file when the native notification will throttle it.
    final notifications = _notifications();
    if (!notifications.shouldUpdate || session == null) return;
    _report(notifications, session.sessionId, session, measureSendProgress(session, _progress()));
  }

  void reportReceive(ReceiveSessionState session) {
    final notifications = _notifications();
    if (!notifications.shouldUpdate) return;
    _report(notifications, session.sessionId, session, measureReceiveProgress(session, _progress()));
  }

  void _report(TransferNotifications notifications, String sessionId, SessionState session, TransferProgress progress) {
    notifications.update(
      sessionId: sessionId,
      currentBytes: progress.currentBytes,
      totalBytes: progress.totalBytes,
      startTime: session.startTime,
      endTime: session.endTime,
    );
  }
}
