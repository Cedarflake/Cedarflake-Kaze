import 'dart:async';

import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';

/// Resolves user-entered and known peers, with a single owner of the
/// discovery-versus-pinned registration policy. Dialogs only receive Devices.
class PeerRegistrationService {
  PeerRegistrationService({required this._https, required this._sender, required this._transport});

  final bool Function() _https;
  final Device Function() _sender;
  final PeerTransport Function() _transport;

  /// Returns the first device found, or the final observed failure if all
  /// candidates complete without one. Preserve the parallel suffix search.
  Future<({Device? device, String? error})> findCandidates(List<String> candidates, int port) async {
    final https = _https();
    final completion = Completer<void>();
    Device? foundDevice;
    String? error;
    final payload = _sender();

    final futures = [
      for (final ip in candidates)
        () async {
          try {
            final response = await _transport().register(
              sender: payload,
              ip: ip,
              port: port,
              https: https,
              expectedFingerprint: null,
              mismatchMessage: '',
            );
            if (!completion.isCompleted) {
              foundDevice = response;
              completion.complete();
            }
          } catch (e) {
            error = e.toString();
            rethrow;
          }
        }(),
    ];

    // A failed candidate cannot win before the remaining candidates finish.
    try {
      await Future.any([completion.future, Future.wait(futures)]);
    } catch (_) {}
    return (device: foundDevice, error: error);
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
    return _transport().register(
      sender: payload,
      ip: ip,
      port: port,
      https: https,
      expectedFingerprint: expectedFingerprint,
      mismatchMessage: mismatchMessage,
    );
  }
}
