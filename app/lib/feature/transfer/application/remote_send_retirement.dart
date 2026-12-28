import 'dart:async';

import 'package:localsend_isolates/model/device.dart';
import 'package:logging/logging.dart';
import 'package:meta/meta.dart';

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
  _Retirement(this.peer, this.remoteId, this.keepAcknowledgement);
  bool keepAcknowledgement;
  final Device peer;
  final String remoteId;
  Future<bool>? writing;
  Device? requestEndpoint;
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

  @visibleForTesting
  int get acknowledgedCount => _acknowledged.length;

  /// A live error can be dismissed after a replacement has already canceled
  /// its remote slot. Once the local owner leaves, no duplicate can follow.
  /// An unanswered cancellation still blocks a new prepare to that peer.
  void release(String localId, String? remoteId) {
    if (remoteId == null) return;
    final key = (localId, remoteId);
    _acknowledged.remove(key);
    _retiring[key]?.keepAcknowledgement = false;
  }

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

  Future<bool> retire({required String localId, required Device peer, required String remoteId, bool detached = false}) {
    if (remoteId.trim().isEmpty) return Future.value(false);
    final key = (localId, remoteId);
    if (_acknowledged.contains(key)) return Future.value(true);
    final existing = _retiring[key];
    // The pending remote ID remains bound to its original peer. An explicit
    // new prepare, rather than a duplicate abandonment notification, decides
    // when to retry an unsuccessful acknowledgement.
    if (existing != null) return existing.writing ?? Future.value(false);
    final request = _Retirement(peer, remoteId, !detached);
    _retiring[key] = request;
    return _request(key, request, peer);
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
          final responses = await Future.wait(
            pending.map((entry) => _retryForSelectedPeer(entry.key, entry.value, peer, () => clock.elapsed < timeout)),
          ).timeout(timeout - clock.elapsed);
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

  bool _sameEndpoint(Device a, Device b) => a.ip == b.ip && a.port == b.port && a.https == b.https;

  /// The pinned transport must actually verify the original certificate hash
  /// at the new TLS endpoint before transmitting the exact remote ID.
  /// An unauthenticated HTTP fingerprint claim, a downgrade or a different
  /// pin can never authorize cancellation at a different address.
  bool _mayRebind(Device original, Device selected) =>
      original.https && selected.https && original.fingerprint.isNotEmpty && original.fingerprint == selected.fingerprint && selected.ip != null;

  Future<bool> _retryForSelectedPeer(_RemoteKey key, _Retirement request, Device selected, bool Function() withinDeadline) async {
    final destination = _mayRebind(request.peer, selected) ? selected : request.peer;
    final underway = request.writing;
    final underwayEndpoint = request.requestEndpoint;
    if (underway != null) {
      if (await underway) return true;
      // Share an in-flight request first. If it was to an unreachable old
      // address, the authenticated new endpoint gets one bounded opportunity.
      if (underwayEndpoint == null || _sameEndpoint(underwayEndpoint, destination) || !withinDeadline()) return false;
    }
    return _request(key, request, destination);
  }

  Future<bool> _request(_RemoteKey key, _Retirement request, Device endpoint) {
    if (_acknowledged.contains(key)) return Future.value(true);
    final current = request.writing;
    if (current != null) return current;
    request.requestEndpoint = endpoint;
    final operation = _send(key, request, endpoint);
    request.writing = operation;
    return operation;
  }

  Future<bool> _send(_RemoteKey key, _Retirement request, Device endpoint) async {
    try {
      await Future<void>.sync(() => cancelRemote(endpoint, request.remoteId)).timeout(timeout);
      if (request.keepAcknowledgement) _acknowledged.add(key);
      if (identical(_retiring[key], request)) _retiring.remove(key);
      return true;
    } catch (e, st) {
      _logger.warning('Exact outgoing session cancellation was not acknowledged', e, st);
      return false;
    } finally {
      request.writing = null;
      request.requestEndpoint = null;
    }
  }
}
