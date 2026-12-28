import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';

bool canDismissSend(SendSessionState? send) => send != null && send.status != SessionStatus.waiting && send.status != SessionStatus.sending;

/// A pending/running send or its inspectable error result has an exact
/// progress entry independently of discovery and the selected send mode.
bool canInspectSend(SendSessionState? session) =>
    session != null &&
    (session.status == SessionStatus.waiting || session.status == SessionStatus.sending || session.status == SessionStatus.finishedWithErrors);

bool matchesSendPeer(Device original, Device discovered) {
  if (original.fingerprint.isNotEmpty && discovered.fingerprint.isNotEmpty) return original.fingerprint == discovered.fingerprint;
  return original.ip != null && original.ip == discovered.ip;
}

enum ProgressDirection { incoming, outgoing }

typedef ProgressSessionRef = ({ProgressDirection direction, String sessionId});
typedef ProgressExitPlan = ({ProgressSessionRef session, SessionState? displayed, bool keepSession});

/// Select only the immutable route identity, never the current receive slot
/// merely because it exists. The two directions can be live simultaneously.
class ProgressSessionSnapshot {
  const ProgressSessionSnapshot({this.receive, this.send});
  final ReceiveSessionState? receive;
  final SendSessionState? send;
  SessionState? get state => receive ?? send;
  List<FileDto> get files => receive?.files.values.map((f) => f.file).toList() ?? send?.files.values.map((f) => f.file).toList() ?? const [];
}

ProgressSessionSnapshot selectProgressSession(ProgressSessionRef session, ServerState? server, Map<String, SendSessionState> sends) {
  if (session.direction == ProgressDirection.incoming) {
    final receive = server?.session;
    return ProgressSessionSnapshot(receive: receive?.sessionId == session.sessionId ? receive : null);
  }
  final send = sends[session.sessionId];
  return ProgressSessionSnapshot(send: send?.sessionId == session.sessionId ? send : null);
}

bool _active(SessionStatus? status) => status == SessionStatus.waiting || status == SessionStatus.sending;

/// A stop prompt belongs to one live attempt. File progress may replace its
/// snapshot, but a completed, retried or replaced session needs a new decision.
bool canConfirmStop(SessionState? current, SessionState displayed) {
  if (current == null || !_active(displayed.status) || current.status != displayed.status || current.attemptId != displayed.attemptId) {
    return false;
  }
  return switch ((current, displayed)) {
    (ReceiveSessionState a, ReceiveSessionState b) => a.sessionId == b.sessionId,
    (SendSessionState a, SendSessionState b) => a.sessionId == b.sessionId,
    _ => false,
  };
}

/// Named application commands and read-only presentation decisions. Native
/// transfer/state owners remain authoritative, and an exact session/status
/// is checked for workspace summary and auto-finish actions.
class TransferSessionCommands {
  TransferSessionCommands({
    required this._serverState,
    required this._sendStates,
    required this._cancelIncoming,
    required this._closeIncoming,
    required this._cancelOutgoing,
    required this._closeOutgoing,
    required this._setBackground,
    required this._changeSendMode,
    required this._archiveModeResults,
  });

  final ServerState? Function() _serverState;
  final Map<String, SendSessionState> Function() _sendStates;
  final void Function(String sessionId) _cancelIncoming;
  final void Function(String sessionId) _closeIncoming;
  final void Function(String sessionId) _cancelOutgoing;
  final void Function(String sessionId) _closeOutgoing;
  final void Function(String sessionId, bool background) _setBackground;
  final Future<void> Function(SendMode mode) _changeSendMode;
  final void Function(List<SendSessionState> sessions) _archiveModeResults;

  ProgressSessionSnapshot progressSession(ProgressSessionRef session) => selectProgressSession(session, _serverState(), _sendStates());

  ProgressExitPlan progressExitPlan(ProgressSessionRef session, {required bool closeSession}) {
    final displayed = progressSession(session).state;
    final status = displayed?.status;
    return (
      session: session,
      displayed: displayed,
      keepSession: !closeSession && (status == SessionStatus.sending || status == SessionStatus.finishedWithErrors),
    );
  }

  // A vanished route can close. A retry or a newly arrived result stays visible
  // until the user acts on that exact attempt.
  bool applyProgressExit(ProgressExitPlan plan) {
    if (plan.keepSession || progressSession(plan.session).state == null) return true;
    final displayed = plan.displayed;
    return displayed != null && stopFromSummary(displayed);
  }

  /// An empty or incomplete progress map is not a success indication. The
  /// matching semantic session must also have reached successful terminal.
  bool canAutoFinishProgress(ProgressSessionRef session, FileStatus Function(String fileId) statusForFile) {
    final snapshot = progressSession(session);
    if (snapshot.state?.status != SessionStatus.finished) return false;
    final files = snapshot.files;
    return files.isNotEmpty &&
        files.every((file) {
          final status = statusForFile(file.id);
          return status == FileStatus.finished || status == FileStatus.skipped;
        });
  }

  void cancelOutgoing(String id) => _cancelOutgoing(id);
  bool retireOutgoing(SendSessionState snapshot) {
    final current = _sendStates()[snapshot.sessionId];
    if (current == null) return true;
    // A retry can finish with the same ID and status as the previous attempt.
    if (!identical(current, snapshot) || !canDismissSend(current)) return false;
    _closeOutgoing(snapshot.sessionId);
    return true;
  }

  void setProgressRouteBackground(String id, bool background) => _setBackground(id, background);

  SendSessionState? inspectableSendForPeer(Device peer) {
    SendSessionState? result;
    for (final session in _sendStates().values) {
      if (!canInspectSend(session) || !matchesSendPeer(session.target, peer)) continue;
      if (_active(session.status)) return session;
      result ??= session;
    }
    return result;
  }

  Future<void> selectSendMode(SendMode mode) async {
    // A settings change never abandons active transfers. Capture only the
    // already-terminal results before persistence, and the owner rechecks
    // exact identities/status afterwards (a retry or new batch may intervene).
    final previousResults = mode == SendMode.multiple ? const <SendSessionState>[] : _sendStates().values.where(canDismissSend).toList();
    await _changeSendMode(mode);
    if (previousResults.isNotEmpty) _archiveModeResults(previousResults);
  }

  bool stopFromSummary(SessionState snapshot, {void Function()? onCancelOutgoing}) {
    if (snapshot is ReceiveSessionState) {
      final current = _serverState()?.session;
      if (!identical(current, snapshot) && !canConfirmStop(current, snapshot)) return false;
      if (_active(snapshot.status)) {
        _cancelIncoming(snapshot.sessionId);
      } else {
        _closeIncoming(snapshot.sessionId);
      }
      return true;
    }
    if (snapshot is SendSessionState) {
      if (canDismissSend(snapshot)) return retireOutgoing(snapshot);
      final current = _sendStates()[snapshot.sessionId];
      if (!canConfirmStop(current, snapshot)) return false;
      onCancelOutgoing?.call();
      _cancelOutgoing(snapshot.sessionId);
      return true;
    }
    return false;
  }
}
