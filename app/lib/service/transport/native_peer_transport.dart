import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/cancel.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:localsend_isolates/util/android_channel.dart' show AndroidReadRequests;
import 'package:localsend_isolates/util/file_hash.dart';
import 'package:localsend_isolates/util/rust.dart';

/// Native-client seam used within the adapter and by FFI-boundary tests.
/// It is not exported by the application provider.
class HttpClientCollection {
  final String _privateKey;
  final String _certificate;

  /// A client that accepts any valid peer certificate.
  ///
  /// Only for discovery, where the certificate of the peer is not known yet
  /// and is learned from the response. Never use this to transfer files:
  /// it cannot tell the discovered device apart from anyone else answering
  /// on that address.
  final RsHttpClient discovery;

  HttpClientCollection({
    required this._privateKey,
    required this._certificate,
    required this.discovery,
  });

  /// A client that only talks to the peer holding the certificate with the
  /// given [fingerprint].
  ///
  /// The check happens during the TLS handshake, so a different peer never
  /// receives the request. Use this for everything that carries file data or
  /// belongs to a session with a device the user has picked.
  ///
  /// Connection setup (TCP connect and TLS handshake) is limited to 5 seconds;
  /// the request itself, e.g. waiting for the receiver to accept, is not.
  RsHttpClient pinnedTo(String fingerprint) {
    return createClient(
      privateKey: _privateKey,
      cert: _certificate,
      version: LsHttpClientVersion.v2,
      expectedFingerprint: fingerprint,
    );
  }
}

class NativePeerTransport implements PeerTransport {
  NativePeerTransport(this._clients);

  factory NativePeerTransport.forIdentity(StoredSecurityContext securityContext) {
    return NativePeerTransport(
      HttpClientCollection(
        privateKey: securityContext.privateKey,
        certificate: securityContext.certificate,
        discovery: createClient(
          privateKey: securityContext.privateKey,
          cert: securityContext.certificate,
          version: LsHttpClientVersion.v2,
          expectedFingerprint: null,
        ),
      ),
    );
  }

  final HttpClientCollection _clients;

  @override
  Future<bool> isReachable(String fingerprint, HttpChannel address) async {
    if (fingerprint.trim().isEmpty) return false;
    final client = _clients.pinnedTo(fingerprint);
    try {
      final claim = await client.probeInfo(
        protocol: address.https ? rust.ProtocolType.https : rust.ProtocolType.http,
        ip: address.host,
        port: address.port,
      );
      // With TLS the verified certificate is authoritative, even for peers
      // advertising a different token. Plain HTTP has only the body claim.
      return claim != null && (address.https || claim == fingerprint);
    } finally {
      client.dispose();
    }
  }

  @override
  Future<Device> register({
    required Device sender,
    required String ip,
    required int port,
    required bool https,
    required String? expectedFingerprint,
    required String mismatchMessage,
  }) async {
    final ResultWithPublicKeyRegisterResponseDto response;
    try {
      final client = expectedFingerprint == null ? _clients.discovery : _clients.pinnedTo(expectedFingerprint);
      response = await client.register(
        protocol: https ? rust.ProtocolType.https : rust.ProtocolType.http,
        ip: ip,
        port: port,
        payload: sender.toRegisterDto(),
      );
    } catch (error, stack) {
      Error.throwWithStackTrace(_nativeFailure(error), stack);
    }
    // HTTPS uses the certificate fingerprint. Plaintext carries only a
    // claimed identity, which must also match a known peer.
    if (expectedFingerprint != null && response.fingerprint != expectedFingerprint) {
      throw StateError(mismatchMessage);
    }
    return response.toDevice(ip, port, https);
  }

  @override
  PinnedPeerTransport pinnedTo(Device target) {
    try {
      return _NativePinnedPeer(target, _clients.pinnedTo(target.fingerprint));
    } catch (error, stack) {
      Error.throwWithStackTrace(_nativeFailure(error), stack);
    }
  }

  @override
  TransferCancellation createCancellation() => _NativeCancellation(createCancellationToken());

  @override
  Future<String> hashFile({
    required String? path,
    required List<int>? bytes,
    required TransferCancellation cancellation,
    void Function(int bytes)? onProgress,
  }) async {
    try {
      final operation = _nativeCancellation(cancellation);
      return await calculateFileHash(
        path: path,
        bytes: bytes,
        cancelToken: operation.token,
        requests: operation.reads,
        onProgress: onProgress,
      );
    } catch (error, stack) {
      Error.throwWithStackTrace(_nativeFailure(error), stack);
    }
  }
}

class _NativeCancellation implements TransferCancellation {
  _NativeCancellation(this.token);
  final RsCancellationToken token;
  final reads = AndroidReadRequests();

  @override
  void cancel() {
    reads.cancel();
    token.cancel();
  }
}

_NativeCancellation _nativeCancellation(TransferCancellation cancellation) {
  if (cancellation is! _NativeCancellation) throw ArgumentError('Cancellation must belong to the native transport');
  return cancellation;
}

class _NativePinnedPeer implements PinnedPeerTransport {
  const _NativePinnedPeer(this._target, this._client);
  final Device _target;
  final RsHttpClient _client;

  @override
  Future<PrepareResult> prepareUpload({required PrepareOffer offer, required String? pin, required TransferCancellation cancellation}) async {
    try {
      final result = await _client.prepareUpload(
        protocol: _target.getProtocolType(),
        ip: _target.ip!,
        port: _target.port,
        payload: rust.PrepareUploadRequestDto(
          info: offer.sender.toRegisterDto(),
          files: {for (final entry in offer.files.entries) entry.key: entry.value.toRust()},
        ),
        // The peer is already verified by the fingerprint the client is pinned to.
        publicKey: null,
        pin: pin,
        cancelToken: _nativeCancellation(cancellation).token,
      );
      final response = result.response;
      return PrepareResult(
        statusCode: result.statusCode,
        response: response == null ? null : AcceptedUpload(sessionId: response.sessionId, files: response.files),
      );
    } catch (error, stack) {
      Error.throwWithStackTrace(_nativeFailure(error), stack);
    }
  }

  @override
  Future<void> cancel(String remoteSessionId) async {
    try {
      await _client.cancel(
        protocol: _target.getProtocolType(),
        ip: _target.ip!,
        port: _target.port,
        sessionId: remoteSessionId,
      );
    } catch (error, stack) {
      Error.throwWithStackTrace(_nativeFailure(error), stack);
    }
  }
}

PeerTransportFailure _nativeFailure(Object error) {
  final message = error.humanErrorMessage;
  final description = error.toString();
  return switch (error) {
    RsHttpClientError_InvalidPrepareResponse() => PeerInvalidPrepareFailure(
      message,
      message, // the exact remote ID is typed capability data, not a log string
      statusCode: error.status,
      remoteSessionId: error.remoteSessionId,
      cancellationAcknowledged: error.cancellationAcknowledged,
    ),
    RsHttpClientError_StatusCode() => PeerStatusFailure(message, description, error.status),
    RsHttpClientError_Unreachable() => PeerUnreachableFailure(message, description, error.field0),
    RsHttpClientError_Reqwest() => PeerResponseFailure(message, description),
    _ => PeerTransportFailure(message, description),
  };
}
