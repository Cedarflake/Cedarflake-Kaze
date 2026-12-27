import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';

/// Cancel a prepared transport operation without exposing its native token.
abstract interface class TransferCancellation {
  void cancel();
}

class PrepareOffer {
  final Device sender;
  final Map<String, FileDto> files;

  PrepareOffer({required this.sender, required Map<String, FileDto> files}) : files = Map.unmodifiable(files);
}

class AcceptedUpload {
  final String sessionId;
  final Map<String, String> files;

  AcceptedUpload({required this.sessionId, required Map<String, String> files}) : files = Map.unmodifiable(files);
}

class PrepareResult {
  final int statusCode;
  final AcceptedUpload? response;

  const PrepareResult({required this.statusCode, required this.response});
}

class LocalPeerException implements Exception {
  const LocalPeerException();
}

/// Preserve both the existing human-facing error and diagnostic description
/// without exposing generated native exceptions to the application.
class PeerTransportFailure implements Exception {
  final String message;
  final String description;

  const PeerTransportFailure(this.message, this.description);

  @override
  String toString() => description;
}

/// A parsed invalid prepare offer response. The adapter preserves the exact
/// known remote ID and cancellation outcome; a caller never guesses an ID.
class PeerInvalidPrepareFailure extends PeerTransportFailure {
  final int statusCode;
  final String remoteSessionId;
  final bool cancellationAcknowledged;

  const PeerInvalidPrepareFailure(
    super.message,
    super.description, {
    required this.statusCode,
    required this.remoteSessionId,
    required this.cancellationAcknowledged,
  });
}

class PeerStatusFailure extends PeerTransportFailure {
  final int statusCode;

  const PeerStatusFailure(super.message, super.description, this.statusCode);
}

class PeerUnreachableFailure extends PeerTransportFailure {
  final String reason;

  const PeerUnreachableFailure(super.message, super.description, this.reason);
}

/// An HTTP peer answered, but its response could not be read.
class PeerResponseFailure extends PeerTransportFailure {
  const PeerResponseFailure(super.message, super.description);
}

String peerErrorMessage(Object error) => error is PeerTransportFailure ? error.message : error.toString();

/// A client tied to the selected peer's identity for the whole prepare loop.
/// Known-peer operations cannot use the first-use discovery client.
abstract interface class PinnedPeerTransport {
  Future<PrepareResult> prepareUpload({required PrepareOffer offer, required String? pin, required TransferCancellation cancellation});
  Future<void> cancel(String remoteSessionId);
}

/// Application-facing peer transport contract. The adapter alone decides
/// native certificate pinning, protocol DTOs and cancellation handles.
abstract interface class PeerTransport {
  /// Confirm an already discovered address without publishing a new registration.
  Future<bool> isReachable(String fingerprint, HttpChannel address);

  Future<Device> register({
    required Device sender,
    required String ip,
    required int port,
    required bool https,
    required String? expectedFingerprint,
    required String mismatchMessage,
  });

  PinnedPeerTransport pinnedTo(Device target);
  TransferCancellation createCancellation();
  Future<String> hashFile({
    required String? path,
    required List<int>? bytes,
    required TransferCancellation cancellation,
    void Function(int bytes)? onProgress,
  });
}
