import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/transfer/send_batch_workflow.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/share/share_handoff_port.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';

enum ShareReturnRequest { promoted, afterForeground }

enum ShareReturnEffect { none, promoted, dismiss }

enum ShareSendResult { ignored, failed, sent }

/// One app/engine owner, with an attempt keyed by the original immutable
/// external draft identity. A widget may attach/detach; it never owns the
/// host reservation, session set, or delivery accounting.
class ShareTransferCoordinator {
  ShareTransferCoordinator({
    required this._handoff,
    required this._batch,
    required this._currentShare,
    required this._sessions,
    required this._archiveCompleted,
    required this._clearShare,
  });

  final ShareHandoffPort Function() _handoff;
  final SendBatchWorkflow Function() _batch;
  final List<CrossFile>? Function() _currentShare;
  final Map<String, SendSessionState> Function() _sessions;
  final void Function() _archiveCompleted;
  final void Function() _clearShare;
  final _attempts = Expando<ShareTransferAttempt>();

  bool owns(List<CrossFile> draft) => identical(_currentShare(), draft);

  ShareTransferAttempt forDraft(List<CrossFile> draft) => _attempts[draft] ??= ShareTransferAttempt._(this, draft);

  /// The existing Android C behavior: non-committed dismissals return to the
  /// source only when no other root route is on top. A committed send already
  /// promoted the host. Application ownership is rechecked after any await.
  FutureOr<bool> dismissSheet({
    required List<CrossFile> draft,
    required bool android,
    required bool? startedTransfer,
    required bool rootCanPop,
    required bool Function() presentationActive,
  }) {
    if (!presentationActive() || !owns(draft)) return false;
    if (android && startedTransfer != true && !rootCanPop) {
      return _returnFromSheet(draft, presentationActive);
    }
    return true;
  }

  Future<bool> _returnFromSheet(List<CrossFile> draft, bool Function() presentationActive) async {
    await _handoff().returnToSource();
    return presentationActive() && owns(draft);
  }

  void completePresentation(List<CrossFile> draft) {
    if (owns(draft)) {
      _clearShare();
      _attempts[draft] = null;
    }
  }

  void archiveTerminalSends() => _archiveCompleted();
  Future<void> backgroundActiveTransfer() => _handoff().backgroundTransfer();
}

class ShareTransferAttempt extends ChangeNotifier {
  ShareTransferAttempt._(this._owner, this._draft);

  final ShareTransferCoordinator _owner;
  final List<CrossFile> _draft;
  final _sessions = <String>{};
  final _delivered = <String>{};
  int _targetCount = 0;
  bool _sending = false;
  bool _returning = false;
  bool _canceled = false;

  bool get sending => _sending;
  bool get returning => _returning;
  Set<String> get sessionIds => Set.unmodifiable(_sessions);
  bool get isCurrentDraft => _owner.owns(_draft);

  bool _current(bool Function() presentationActive) => presentationActive() && isCurrentDraft;

  Future<ShareSendResult> send(
    List<CrossFile> files,
    List<Device> targets, {
    required bool android,
    required bool Function() presentationActive,
  }) async {
    if (_sending || files.isEmpty || targets.isEmpty) return ShareSendResult.ignored;
    final selected = List<CrossFile>.unmodifiable(files);
    final recipients = List<Device>.unmodifiable(targets);
    _sending = true;
    _canceled = false;
    _sessions.clear();
    _delivered.clear();
    _targetCount = recipients.length;
    notifyListeners();

    final host = _owner._handoff();
    if (android && !await host.reserve()) {
      _sending = false;
      notifyListeners();
      return ShareSendResult.failed;
    }
    if (!_current(presentationActive)) {
      if (android) await host.release();
      _sending = false;
      notifyListeners();
      return ShareSendResult.ignored;
    }

    // The native Activity/URI grants must finish moving to the workspace
    // before starting upload. Preserve selected file and recipient identity.
    if (android && !await host.promote()) {
      await host.release();
      _sending = false;
      notifyListeners();
      return ShareSendResult.failed;
    }
    if (!_current(presentationActive)) {
      if (android) await host.release();
      _sending = false;
      notifyListeners();
      return ShareSendResult.ignored;
    }
    try {
      _owner._archiveCompleted();
      final result = await _owner._batch().send(
        selected,
        recipients,
        background: !android,
        presentationActive: presentationActive,
        onCreated: (id) {
          _sessions.add(id);
          notifyListeners();
        },
        onDelivered: (id) {
          _delivered.add(id);
          notifyListeners();
        },
      );
      return result ? ShareSendResult.sent : ShareSendResult.failed;
    } finally {
      if (android && _sessions.isEmpty) await host.release();
      _sending = false;
      notifyListeners();
    }
  }

  void markCanceled() {
    _canceled = true;
  }

  bool _accepted(Map<String, SendSessionState> sessions) =>
      !_canceled &&
      _sessions.isNotEmpty &&
      _sessions.length == _targetCount &&
      _sessions.every((id) => _delivered.contains(id) || sessions[id]?.status == SessionStatus.sending);

  /// Called during a presentation frame. Claim at most one navigation effect
  /// without notifying/rebuilding from inside that frame.
  ShareReturnRequest? claimReturn({required bool android, required bool routeCurrent}) {
    if (_returning) return null;
    if (android && _sessions.isNotEmpty && routeCurrent) {
      _returning = true;
      return ShareReturnRequest.promoted;
    }
    if (!android && _accepted(_owner._sessions())) {
      _returning = true;
      return ShareReturnRequest.afterForeground;
    }
    return null;
  }

  /// Actual Navigator and route state remain presentation inputs. Android's
  /// promoted navigation is synchronous; only iOS waits for foreground.
  FutureOr<ShareReturnEffect> resolveReturn(
    ShareReturnRequest request, {
    required bool Function() presentationActive,
    required bool Function() routeCurrent,
    required bool Function() rootCanPop,
  }) {
    if (request == ShareReturnRequest.promoted) {
      if (!_current(presentationActive)) return ShareReturnEffect.none;
      if (routeCurrent()) return ShareReturnEffect.promoted;
      _returning = false;
      return ShareReturnEffect.none;
    }
    return _afterForeground(presentationActive, routeCurrent, rootCanPop);
  }

  Future<ShareReturnEffect> _afterForeground(bool Function() presentationActive, bool Function() routeCurrent, bool Function() rootCanPop) async {
    final serviceRunning = await _owner._handoff().settleForeground();
    if (!_current(presentationActive) || !routeCurrent()) return ShareReturnEffect.none;
    final sessions = _owner._sessions();
    if (!_accepted(sessions) || (!serviceRunning && _sessions.any(sessions.containsKey)) || rootCanPop()) {
      _returning = false;
      return ShareReturnEffect.none;
    }
    return ShareReturnEffect.dismiss;
  }
}

enum MobileBackIntent { none, dismissDraft, archiveTerminalSends, backgroundTransfer }

/// Back policy for the existing compact workspace. Presentation supplies
/// route/draft visibility, the workflow evaluates transfer status.
MobileBackIntent mobileBackIntent({
  required bool idle,
  required bool hasDraft,
  required bool busy,
  required bool hasIncoming,
  required bool sendTab,
  required bool android,
  required Iterable<SendSessionState> sending,
  required SessionStatus? receiving,
}) {
  if (!sendTab || hasIncoming) return MobileBackIntent.none;
  if (idle && hasDraft && !busy) return MobileBackIntent.dismissDraft;
  if (receiving == null &&
      sending.isNotEmpty &&
      sending.every((session) => session.status != SessionStatus.waiting && session.status != SessionStatus.sending)) {
    return MobileBackIntent.archiveTerminalSends;
  }
  if (android &&
      (sending.any((session) => session.status == SessionStatus.waiting || session.status == SessionStatus.sending) ||
          receiving == SessionStatus.sending)) {
    return MobileBackIntent.backgroundTransfer;
  }
  return MobileBackIntent.none;
}
