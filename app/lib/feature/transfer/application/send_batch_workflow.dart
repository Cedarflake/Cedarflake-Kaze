import 'dart:math' as math;

import 'package:localsend_app/feature/transfer/application/outgoing_sessions.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/recipient_selection.dart';
import 'package:localsend_isolates/model/device.dart';

/// Application owns the bounded fan-out, immutable source snapshot and
/// delivery accounting. A presentation may request a batch and render errors.
class SendBatchWorkflow {
  SendBatchWorkflow({required this._sender, required this._liveDevices, required this._currentDraft, required this._clearDraft});
  final Iterable<Device> Function() _liveDevices;
  final OutgoingSessions Function() _sender;
  final List<CrossFile> Function() _currentDraft;
  final void Function() _clearDraft;

  Future<bool> send(
    List<CrossFile> files,
    List<Device> targets, {
    required bool Function() presentationActive,
    void Function(String sessionId)? onCreated,
    void Function(String sessionId)? onDelivered,
    bool background = true,
  }) async {
    final sender = _sender();
    final snapshot = List<CrossFile>.unmodifiable(files);
    final delivered = <String>{};
    // Later recipients can wait behind the first four transfers. A setting
    // change must not silently turn a queued ordinary send into a sync.
    final pending = [for (final target in targets) (device: target, sync: sender.syncsClipboard(target, snapshot))].iterator;
    var unavailable = false;
    Future<void> sendNext() async {
      while (pending.moveNext()) {
        // Discovery may change during Android handoff or while waiting for a slot.
        final target = RecipientSelection.fromDevices([pending.current.device]).resolve(_liveDevices()).singleOrNull;
        if (target == null || pending.current.sync != sender.syncsClipboard(target, snapshot)) {
          unavailable = true;
          continue;
        }
        await sender.startSession(
          target: target,
          files: snapshot,
          background: background,
          onSessionCreated: onCreated,
          onDelivered: (id) {
            delivered.add(id);
            onDelivered?.call(id);
          },
        );
      }
    }

    try {
      await Future.wait(List.generate(math.min(targets.length, 4), (_) => sendNext()));
      if (unavailable) return false;
      if (presentationActive() && onCreated == null && delivered.length == targets.length && identical(_currentDraft(), files)) {
        _clearDraft();
      }
      return true;
    } on Exception {
      return false;
    }
  }
}
