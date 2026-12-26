import 'dart:async';

import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';

/// Resolves user-entered and known peers, with a single owner of the
/// discovery-versus-pinned registration policy.
class PeerRegistrationService {
  PeerRegistrationService({required this._https, required this._sender, required this._transport});

  final bool Function() _https;
  final Device Function() _sender;
  final PeerTransport Function() _transport;

  /// A suffix may match several local interfaces. Only a remote peer can win.
  Future<({Device? device, TransferIssue? error})> findCandidates(List<String> candidates, int port) async {
    if (candidates.isEmpty) return (device: null, error: TransferIssue.address);
    final completion = Completer<({Device? device, TransferIssue? error})>();
    var remaining = candidates.length;
    TransferIssue? failure;
    Future<void> tryAddress(String ip) async {
      try {
        final peer = await _register(ip: ip, port: port, expectedFingerprint: null, mismatchMessage: '');
        if (!completion.isCompleted) completion.complete((device: peer, error: null));
      } catch (e) {
        if (completion.isCompleted) return;
        if (failure != TransferIssue.localAddress) {
          failure = TransferIssue.identify(e, fallback: TransferIssue.address);
        }
        if (--remaining == 0) completion.complete((device: null, error: failure));
      }
    }

    for (final ip in candidates) {
      unawaited(tryAddress(ip));
    }
    return completion.future;
  }

  Future<Device> connectFavorite(FavoriteDevice favorite) {
    return _register(
      ip: favorite.ip,
      port: favorite.port,
      expectedFingerprint: favorite.fingerprint,
      mismatchMessage: 'The device at ${favorite.ip}:${favorite.port} is not the saved favorite.',
    );
  }

  Future<Device> identifyForFavorite({required String ip, required int port, String? expectedFingerprint}) {
    return _register(
      ip: ip,
      port: port,
      expectedFingerprint: expectedFingerprint,
      mismatchMessage: 'The device at $ip:$port is not the selected device.',
    );
  }

  Future<Device> _register({
    required String ip,
    required int port,
    required String? expectedFingerprint,
    required String mismatchMessage,
  }) async {
    final https = _https();
    final payload = _sender();
    final peer = await _transport().register(
      sender: payload,
      ip: ip,
      port: port,
      https: https,
      expectedFingerprint: expectedFingerprint,
      mismatchMessage: mismatchMessage,
    );
    // A forwarded address can lead back to this instance even on a different IP.
    if (payload.fingerprint.isNotEmpty && peer.fingerprint == payload.fingerprint) throw const LocalPeerException();
    return peer;
  }
}
