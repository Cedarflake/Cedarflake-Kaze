import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_isolates/model/session_status.dart';

/// Application-only measurement and report orchestration. The native
/// notification owns throttling and aggregate service lifetime.
class TransferProgressReporter {
  TransferProgressReporter({required this._progress, required this._notifications});

  final TransferProgressReader Function() _progress;
  final TransferNotifications Function() _notifications;

  void reportSend(SendSessionState? session) {
    if (session != null) _report(session.sessionId, session);
  }

  void reportReceive(ReceiveSessionState session) {
    _report(session.sessionId, session);
  }

  void _report(String sessionId, SessionState session) {
    final notifications = _notifications();
    if (!notifications.shouldUpdate) return;
    final progress = _progress();
    notifications.update(
      sessionId: sessionId,
      read: () {
        final bytes = measureTransferProgress(session, progress);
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
