import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';

typedef TransferProgress = ({int currentBytes, int totalBytes});

/// Compute each session's accepted bytes from the existing live progress
/// owner. TransferNotification retains ownership of cross-session aggregation,
/// throttling and service lifetime.
TransferProgress measureSendProgress(SendSessionState session, TransferProgressReader progress) {
  return _measureProgress(
    session.files.values
        .where((file) => progress.getStatus(sessionId: session.sessionId, fileId: file.file.id) != FileStatus.skipped)
        .map((file) => file.file),
    session.sessionId,
    progress,
  );
}

TransferProgress measureReceiveProgress(ReceiveSessionState session, TransferProgressReader progress) {
  return _measureProgress(
    session.files.values.where((file) => file.desiredName != null).map((file) => file.file),
    session.sessionId,
    progress,
  );
}

TransferProgress _measureProgress(Iterable<FileDto> acceptedFiles, String sessionId, TransferProgressReader progress) {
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

  final TransferProgressReader Function() _progress;
  final TransferNotifications Function() _notifications;

  void reportSend(SendSessionState? session) {
    if (session != null) _report(session.sessionId, session, (progress) => measureSendProgress(session, progress));
  }

  void reportReceive(ReceiveSessionState session) {
    _report(session.sessionId, session, (progress) => measureReceiveProgress(session, progress));
  }

  void _report(String sessionId, SessionState session, TransferProgress Function(TransferProgressReader) measure) {
    final notifications = _notifications();
    if (!notifications.shouldUpdate) return;
    final progress = _progress();
    notifications.update(
      sessionId: sessionId,
      read: () {
        final bytes = measure(progress);
        return (
          currentBytes: bytes.currentBytes,
          totalBytes: bytes.totalBytes,
          startTime: session.startTime,
          // A retry keeps the previous terminal timestamp for history ordering.
          endTime: session.status == SessionStatus.sending ? null : session.endTime,
          idle: progress.timeSinceProgress(sessionId),
        );
      },
    );
  }
}
