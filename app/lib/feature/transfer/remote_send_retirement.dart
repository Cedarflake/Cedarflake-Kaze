import 'dart:async';

import 'package:localsend_isolates/model/device.dart';
import 'package:logging/logging.dart';

final _logger = Logger('RemoteSendRetirement');

/// Identity of a selected peer, independent of a later discovery address.
/// Unknown fingerprints are scoped to the exact original endpoint.
bool sameTransferPeer(Device a, Device b) {
  if (a.fingerprint.isNotEmpty && b.fingerprint.isNotEmpty) return a.fingerprint == b.fingerprint;
  return a.fingerprint == b.fingerprint && a.ip != null && a.ip == b.ip && a.port == b.port && a.https == b.https;
}

class _Preparing {
  _Preparing(this.peer);
  final Device peer;
  final done = Completer<void>();
  bool abandoned = false;
}

typedef _RemoteKey = (String, String);

class _Retirement {
  _Retirement(this.peer, this.remoteId);
  final Device peer;
  final String remoteId;
  Future<bool>? writing;
}

/// Owns the control-plane retirement of abandoned outgoing prepare/upload
/// requests. It has no app state or file deletion access. A peer response
/// acknowledges the exact cancel request; it does not prove publication or
/// that a non-compliant peer actually released its slot.
class RemoteSendRetirement {
  RemoteSendRetirement({required this.cancelRemote, required this.timeout});

  final Future<void> Function(Device peer, String remoteId) cancelRemote;
  final Duration timeout;
  final _preparing = <String, _Preparing>{};
  final _retiring = <_RemoteKey, _Retirement>{};
  final _acknowledged = <_RemoteKey>{};

  void _claimPrepare(String localId, Device peer) {
    if (_preparing.containsKey(localId)) throw StateError('Outgoing prepare already running');
    _preparing[localId] = _Preparing(peer);
  }

  void abandonPrepare(String localId) {
    final old = _preparing[localId];
    if (old != null) old.abandoned = true;
  }

  /// Called only after response classification and any exact late-ACK
  /// cancellation has been registered. New work cannot overtake that gap.
  void finishPrepare(String localId) {
    _preparing.remove(localId)?.done.complete();
  }

  Future<bool> retire({required String localId, required Device peer, required String remoteId}) {
    if (remoteId.trim().isEmpty) return Future.value(false);
    final key = (localId, remoteId);
    if (_acknowledged.contains(key)) return Future.value(true);
    final request = _retiring.putIfAbsent(key, () => _Retirement(peer, remoteId));
    return _request(key, request);
  }

  /// Only previously abandoned prepares and exact remote retirements gate
  /// this peer. Genuinely active sends and unrelated peers stay independent.
  /// A failed or timed-out acknowledgement is retained for a later explicit
  /// new attempt, not silently treated as a canceled remote slot.
  /// A synchronous null means the lease was claimed immediately; a future
  /// claims it only on success, in the same turn as the last barrier check.
  Future<bool>? beginPrepareWhenReady(String localId, Device peer) {
    if (_abandoned(peer).isEmpty && _pending(peer).isEmpty) {
      _claimPrepare(localId, peer);
      return null;
    }
    return _waitAndClaim(localId, peer);
  }

  List<_Preparing> _abandoned(Device peer) => _preparing.values.where((entry) => entry.abandoned && sameTransferPeer(entry.peer, peer)).toList();
  List<MapEntry<_RemoteKey, _Retirement>> _pending(Device peer) =>
      _retiring.entries.where((entry) => sameTransferPeer(entry.value.peer, peer)).toList();

  Future<bool> _waitAndClaim(String localId, Device peer) async {
    final clock = Stopwatch()..start();
    try {
      while (true) {
        final abandoned = _abandoned(peer);
        if (abandoned.isNotEmpty) {
          await Future.wait(abandoned.map((entry) => entry.done.future)).timeout(timeout - clock.elapsed);
        }
        final pending = _pending(peer);
        if (pending.isNotEmpty) {
          final responses = await Future.wait(pending.map((entry) => _request(entry.key, entry.value))).timeout(timeout - clock.elapsed);
          if (!responses.every((acknowledged) => acknowledged)) return false;
        }
        // Another local cancel may have been registered while the first
        // retired. Recheck before claiming the new exact prepare lease.
        if (_abandoned(peer).isEmpty && _pending(peer).isEmpty) {
          _claimPrepare(localId, peer);
          return true;
        }
        if (clock.elapsed >= timeout) return false;
      }
    } on TimeoutException {
      _logger.warning('Previous outgoing prepare/cancellation did not settle before the deadline');
      return false;
    }
  }

  Future<bool> _request(_RemoteKey key, _Retirement request) {
    final current = request.writing;
    if (current != null) return current;
    final operation = _send(key, request);
    request.writing = operation;
    return operation;
  }

  Future<bool> _send(_RemoteKey key, _Retirement request) async {
    try {
      await Future<void>.sync(() => cancelRemote(request.peer, request.remoteId)).timeout(timeout);
      _acknowledged.add(key);
      if (identical(_retiring[key], request)) _retiring.remove(key);
      return true;
    } catch (e, st) {
      _logger.warning('Exact outgoing session cancellation was not acknowledged', e, st);
      return false;
    } finally {
      request.writing = null;
    }
  }
}
