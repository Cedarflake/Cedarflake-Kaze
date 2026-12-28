import 'dart:async';

import 'package:localsend_app/feature/transfer/application/send_batch_workflow.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/share/share_handoff_port.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:logging/logging.dart';

enum ShareReturnRequest { promoted, afterForeground }

enum ShareReturnEffect { none, promoted, dismiss }

/// A presentation generation lives only as long as the attached sheet.
/// Transfer/session identity remains owned by the longer-lived draft attempt.
class SharePresentation {
  SharePresentation._(this._onChanged);
  final void Function()? _onChanged;
}

/// An opaque navigation claim. Only its owner can resolve, consume or release
/// it; old callbacks cannot affect the next claim even for the exact draft.
class ShareReturnClaim {
  ShareReturnClaim._(this._presentation, this.request);

  final SharePresentation _presentation;
  final ShareReturnRequest request;
  bool _resolving = false;
  ShareReturnEffect? _effect;
  bool _consumed = false;
}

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

class ShareTransferAttempt {
  static final _logger = Logger('ShareTransferAttempt');
  ShareTransferAttempt._(this._owner, this._draft);

  final ShareTransferCoordinator _owner;
  final List<CrossFile> _draft;
  final _sessions = <String>{};
  final _delivered = <String>{};
  int _targetCount = 0;
  bool _sending = false;
  SharePresentation? _presentation;
  ShareReturnClaim? _returnClaim;
  bool _canceled = false;

  bool get sending => _sending;
  bool get returning => _returnClaim != null;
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
    _notify();

    ShareHandoffPort? reservation;
    try {
      if (android) {
        final host = _owner._handoff();
        if (!await host.reserve()) return ShareSendResult.failed;
        reservation = host;
        if (!_current(presentationActive)) return ShareSendResult.ignored;
        // The activity must take ownership of URI grants before upload.
        if (!await host.promote()) return ShareSendResult.failed;
      }
      if (!_current(presentationActive)) return ShareSendResult.ignored;
      _owner._archiveCompleted();
      final result = await _owner._batch().send(
        selected,
        recipients,
        background: !android,
        presentationActive: presentationActive,
        onCreated: (id) {
          _sessions.add(id);
          _notify();
        },
        onDelivered: (id) {
          _delivered.add(id);
          _notify();
        },
      );
      return result ? ShareSendResult.sent : ShareSendResult.failed;
    } on Exception catch (error, stack) {
      _logger.warning('Could not start the shared transfer', error, stack);
      return ShareSendResult.failed;
    } finally {
      try {
        if (reservation != null && _sessions.isEmpty) await reservation.release();
      } on Exception catch (error, stack) {
        _logger.warning('Could not release the share host', error, stack);
      } finally {
        _sending = false;
        _notify();
      }
    }
  }

  void _notify() => _presentation?._onChanged?.call();

  void markCanceled() {
    _canceled = true;
  }

  bool _accepted(Map<String, SendSessionState> sessions) =>
      !_canceled &&
      _sessions.isNotEmpty &&
      _sessions.length == _targetCount &&
      _sessions.every((id) => _delivered.contains(id) || sessions[id]?.status == SessionStatus.sending);

  /// Attaching a fresh sheet invalidates only the previous presentation's
  /// navigation claim, not its draft/session ownership or host reservation.
  SharePresentation attachPresentation({void Function()? onChanged}) {
    final presentation = SharePresentation._(onChanged);
    _presentation = presentation;
    _returnClaim = null;
    return presentation;
  }

  void detachPresentation(SharePresentation presentation) {
    if (!identical(_presentation, presentation)) return;
    _presentation = null;
    _returnClaim = null;
  }

  /// Called during a presentation frame. Claim at most one navigation effect
  /// without notifying/rebuilding from inside that frame.
  ShareReturnClaim? claimReturn({required SharePresentation presentation, required bool android, required bool routeCurrent}) {
    if (!identical(_presentation, presentation) || !isCurrentDraft || returning) return null;
    if (android && _sessions.isNotEmpty && routeCurrent) {
      return _returnClaim = ShareReturnClaim._(presentation, ShareReturnRequest.promoted);
    }
    if (!android && _accepted(_owner._sessions())) {
      return _returnClaim = ShareReturnClaim._(presentation, ShareReturnRequest.afterForeground);
    }
    return null;
  }

  bool _matchesReturn(ShareReturnClaim claim) => identical(_returnClaim, claim) && identical(_presentation, claim._presentation);

  /// The presentation could not apply a resolved effect (e.g. a route covered
  /// it after resolution). It reports the discarded claim, never a state value.
  void releaseReturn(ShareReturnClaim claim) {
    if (_matchesReturn(claim) && !claim._consumed) _returnClaim = null;
  }

  /// Acknowledge the exact resolved effect immediately before navigation.
  /// Keep a consumed claim latched until detachment so duplicate Back/frame
  /// callbacks cannot pop again; neither old nor discarded claims can pop.
  bool consumeReturn(ShareReturnClaim claim, ShareReturnEffect effect) {
    if (!_matchesReturn(claim) || claim._consumed || effect == ShareReturnEffect.none || claim._effect != effect) return false;
    if (!isCurrentDraft) {
      releaseReturn(claim);
      return false;
    }
    claim._consumed = true;
    return true;
  }

  /// Actual Navigator and route state remain presentation inputs. Android's
  /// promoted navigation is synchronous; only iOS waits for foreground.
  FutureOr<ShareReturnEffect> resolveReturn(
    ShareReturnClaim claim, {
    required bool Function() presentationActive,
    required bool Function() routeCurrent,
    required bool Function() rootCanPop,
  }) {
    if (!_matchesReturn(claim) || claim._resolving || claim._effect != null || claim._consumed) return ShareReturnEffect.none;
    if (!_current(presentationActive)) {
      releaseReturn(claim);
      return ShareReturnEffect.none;
    }
    claim._resolving = true;
    if (claim.request == ShareReturnRequest.promoted) {
      if (routeCurrent()) return _resolveEffect(claim, ShareReturnEffect.promoted);
      releaseReturn(claim);
      return ShareReturnEffect.none;
    }
    return _afterForeground(claim, presentationActive, routeCurrent, rootCanPop);
  }

  ShareReturnEffect _resolveEffect(ShareReturnClaim claim, ShareReturnEffect effect) {
    if (!_matchesReturn(claim)) return ShareReturnEffect.none;
    if (!isCurrentDraft) {
      releaseReturn(claim);
      return ShareReturnEffect.none;
    }
    claim._effect = effect;
    return effect;
  }

  Future<ShareReturnEffect> _afterForeground(
    ShareReturnClaim claim,
    bool Function() presentationActive,
    bool Function() routeCurrent,
    bool Function() rootCanPop,
  ) async {
    try {
      final serviceRunning = await _owner._handoff().settleForeground();
      if (!_matchesReturn(claim)) return ShareReturnEffect.none;
      if (!_current(presentationActive) || !routeCurrent()) {
        releaseReturn(claim);
        return ShareReturnEffect.none;
      }
      final sessions = _owner._sessions();
      if (!_accepted(sessions) || (!serviceRunning && _sessions.any(sessions.containsKey)) || rootCanPop()) {
        releaseReturn(claim);
        return ShareReturnEffect.none;
      }
      return _resolveEffect(claim, ShareReturnEffect.dismiss);
    } catch (_) {
      releaseReturn(claim);
      rethrow;
    }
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
