import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/session_status.dart';

bool canDismissSend(SendSessionState? send) => send != null && send.status != SessionStatus.waiting && send.status != SessionStatus.sending;

typedef ProgressExitPlan = ({SessionStatus? status, bool keepSession});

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
    required this._clearAllOutgoing,
  });

  final ServerState? Function() _serverState;
  final Map<String, SendSessionState> Function() _sendStates;
  final void Function() _cancelIncoming;
  final void Function() _closeIncoming;
  final void Function(String sessionId) _cancelOutgoing;
  final void Function(String sessionId) _closeOutgoing;
  final void Function(String sessionId, bool background) _setBackground;
  final Future<void> Function(SendMode mode) _changeSendMode;
  final void Function() _clearAllOutgoing;

  bool get showingWebUpload => _serverState()?.webUpload == true;

  /// Legacy progress route precedence is intentionally captured here:
  /// any live receive session wins over the requested outgoing route.
  /// R1's stale-route identity correction remains a separate functional fix;
  /// this structural extraction does not silently change that policy.
  List<FileDto> legacyProgressFiles(String requestedSessionId) {
    final receive = _serverState()?.session;
    if (receive != null) return receive.files.values.map((f) => f.file).toList();
    return _sendStates()[requestedSessionId]?.files.values.map((f) => f.file).toList() ?? [];
  }

  ProgressExitPlan legacyProgressExitPlan(String requestedSessionId, {required bool closeSession}) {
    final status = _serverState()?.session?.status ?? _sendStates()[requestedSessionId]?.status;
    return (status: status, keepSession: !closeSession && (status == SessionStatus.sending || status == SessionStatus.finishedWithErrors));
  }

  /// Called after the presentation confirms the legacy progress-route plan.
  /// Keep its existing re-read of receive priority for the R1 follow-up.
  void applyLegacyProgressExit(String requestedSessionId) {
    final receive = _serverState()?.session;
    final send = _sendStates()[requestedSessionId];
    if (receive != null) {
      if (receive.status == SessionStatus.sending) {
        _cancelIncoming();
      } else {
        _closeIncoming();
      }
    } else if (send != null) {
      if (send.status == SessionStatus.sending) {
        _cancelOutgoing(requestedSessionId);
      } else {
        _closeOutgoing(requestedSessionId);
      }
    }
  }

  void cancelOutgoing(String id) => _cancelOutgoing(id);
  void retireOutgoing(String id) => _closeOutgoing(id);
  void setProgressRouteBackground(String id, bool background) => _setBackground(id, background);

  Future<void> selectSendMode(SendMode mode) async {
    await _changeSendMode(mode);
    if (mode != SendMode.multiple) _clearAllOutgoing();
  }

  void completeOutgoing(SendSessionState snapshot) {
    if (canDismissSend(snapshot) && _sendStates()[snapshot.sessionId]?.status == snapshot.status) _closeOutgoing(snapshot.sessionId);
  }

  void stopFromSummary({required String sessionId, required SessionStatus status, required bool incoming, void Function()? onCancelOutgoing}) {
    final active = status == SessionStatus.waiting || status == SessionStatus.sending;
    if (incoming) {
      final current = _serverState()?.session;
      if (current?.sessionId != sessionId || current?.status != status) return;
      if (active) {
        _cancelIncoming();
      } else {
        _closeIncoming();
      }
    } else {
      final current = _sendStates()[sessionId];
      if (current?.status != status) return;
      if (active) {
        onCancelOutgoing?.call();
        _cancelOutgoing(sessionId);
      } else if (canDismissSend(current)) {
        _closeOutgoing(sessionId);
      }
    }
  }

  void autoFinish(String sessionId, {required bool incoming}) {
    if (incoming) {
      final current = _serverState()?.session;
      if (current?.sessionId == sessionId && current?.status == SessionStatus.finished) _closeIncoming();
    } else if (_sendStates()[sessionId]?.status == SessionStatus.finished) {
      _closeOutgoing(sessionId);
    }
  }
}
