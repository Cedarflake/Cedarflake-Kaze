import 'dart:async';

import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:refena_flutter/refena_flutter.dart';

final peerRegistrationProvider = Provider((ref) => PeerRegistrationService(ref));

/// Resolves user-entered and known peers, with a single owner of the
/// discovery-versus-pinned registration policy. Dialogs only receive Devices.
class PeerRegistrationService {
  final Ref _ref;

  PeerRegistrationService(this._ref);

  /// Returns the first device found, or the final observed failure if all
  /// candidates complete without one. Preserve the parallel suffix search.
  Future<({Device? device, String? error})> findCandidates(List<String> candidates, int port) async {
    final https = _ref.read(settingsProvider).https;
    final completion = Completer<void>();
    Device? foundDevice;
    String? error;
    final payload = _ref.read(deviceFullInfoProvider).toRegisterDto();

    final futures = [
      for (final ip in candidates)
        () async {
          try {
            final response = await _ref
                .read(httpProvider)
                .discovery
                .register(
                  protocol: https ? ProtocolType.https : ProtocolType.http,
                  ip: ip,
                  port: port,
                  payload: payload,
                );
            if (!completion.isCompleted) {
              foundDevice = response.toDevice(ip, port, https);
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
    final https = _ref.read(settingsProvider).https;
    final payload = _ref.read(deviceFullInfoProvider).toRegisterDto();
    final http = _ref.read(httpProvider);
    // A known peer must not be replaced by somebody else answering at its
    // saved address. An address typed by hand is trusted on first use.
    final client = expectedFingerprint == null ? http.discovery : http.pinnedTo(expectedFingerprint);
    final response = await client.register(
      protocol: https ? ProtocolType.https : ProtocolType.http,
      ip: ip,
      port: port,
      payload: payload,
    );
    // The Rust adapter uses the actual certificate fingerprint over HTTPS;
    // plaintext supplies only the claimed identity, which must also match.
    if (expectedFingerprint != null && response.fingerprint != expectedFingerprint) {
      throw StateError(mismatchMessage);
    }
    return response.toDevice(ip, port, https);
  }
}
