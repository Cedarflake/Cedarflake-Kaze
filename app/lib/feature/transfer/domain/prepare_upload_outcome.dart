import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/util/message_preview.dart';

sealed class PrepareUploadOutcome {
  const PrepareUploadOutcome();
}

final class PreparedUpload extends PrepareUploadOutcome {
  const PreparedUpload(this.upload);
  final AcceptedUpload upload;
}

final class DeliveredInlineMessage extends PrepareUploadOutcome {
  const DeliveredInlineMessage(this.fileId);
  final String fileId;
}

final class NoAcceptedUpload extends PrepareUploadOutcome {
  const NoAcceptedUpload();
}

final class InvalidPrepareResponse extends PrepareUploadOutcome {
  const InvalidPrepareResponse(this.reason, this.remoteSessionId);
  final String reason;
  // Only a usable ID from this exact pinned peer may need retirement.
  final String? remoteSessionId;
}

/// The protocol's 204 has no file tokens. Only a complete locally offered
/// inline message makes it delivery evidence. Ordinary zero acceptance is
/// neutral; 200 must carry an exact non-empty subset of the offered IDs.
PrepareUploadOutcome classifyPrepareOutcome(PrepareOffer offer, PrepareResult result) {
  final body = result.response;
  final remoteId = body?.sessionId;
  final usableRemoteId = remoteId != null && remoteId.trim().isNotEmpty ? remoteId : null;
  if (result.statusCode == 204) {
    if (body != null) return InvalidPrepareResponse('Unexpected body for prepare-upload 204', usableRemoteId);
    if (extractMessagePreview(offer.files.values) != null) return DeliveredInlineMessage(offer.files.keys.single);
    return const NoAcceptedUpload();
  }
  if (result.statusCode != 200) return InvalidPrepareResponse('Unexpected prepare-upload response status', usableRemoteId);
  if (body == null || usableRemoteId == null || body.files.isEmpty) {
    return InvalidPrepareResponse('Missing prepare-upload session or accepted files', usableRemoteId);
  }
  if (body.files.entries.any((entry) => !offer.files.containsKey(entry.key) || entry.value.trim().isEmpty)) {
    return InvalidPrepareResponse('Invalid accepted file ID or token', usableRemoteId);
  }
  return PreparedUpload(body);
}
