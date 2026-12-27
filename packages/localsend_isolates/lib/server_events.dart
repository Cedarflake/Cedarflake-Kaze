/// Semantic server events and receive configuration shared with the app.
/// Native request DTOs and opaque attempt handles stay in the child adapter.
library;

import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';

enum ServerSessionEndReason { finished, expired, cancelled }

/// Everything the server isolate needs to receive the accepted files on its
/// own, without further involvement of the main isolate.
class HttpServerReceiveConfig {
  /// The session ID of the [HttpServerPrepareUploadEvent] being answered.
  final String sessionId;

  /// Local, receiver-generated batch identity and display alias, captured
  /// when accepting the request. They travel with a late publication receipt.
  final String localBatchId;
  final String senderAlias;

  /// The accepted file IDs mapped to the desired file name
  /// (may contain a relative directory prefix).
  final Map<String, String> fileNameMap;

  /// Complete text offered for inline delivery. No file target is allocated.
  final String? inlineMessage;

  /// Locally authorized clipboard batch. This never comes from the wire.
  final bool clipboardFiles;

  final String destinationDirectory;

  /// Used as intermediate storage when [saveToGallery] is enabled.
  final String cacheDirectory;

  /// Save received images/videos to the OS gallery instead of
  /// [destinationDirectory].
  final bool saveToGallery;

  /// The Android SDK version, `null` on other platforms. Enables SAF handling
  /// for destinations that cannot be written directly.
  final int? androidSdkInt;

  HttpServerReceiveConfig({
    required this.sessionId,
    required this.localBatchId,
    required this.senderAlias,
    required this.fileNameMap,
    this.inlineMessage,
    this.clipboardFiles = false,
    required this.destinationDirectory,
    required this.cacheDirectory,
    required this.saveToGallery,
    required this.androidSdkInt,
  });
}

/// A message sent from the server isolate to the main isolate.
sealed class HttpServerEvent {}

/// The server has been started and is listening.
/// Always the first event emitted by a the start command.
class HttpServerStartedEvent extends HttpServerEvent {}

/// A device registered itself on this server.
///
/// On TLS, this event is only emitted when [Device.fingerprint] matches
/// the fingerprint of the client certificate verified during the mTLS
/// handshake, so the fingerprint cannot be spoofed.
class HttpServerRegisterEvent extends HttpServerEvent {
  final String ip;
  final Device info;

  HttpServerRegisterEvent({
    required this.ip,
    required this.info,
  });
}

/// A sender requests to upload files.
/// Must be answered with a the upload-decision command.
class HttpServerPrepareUploadEvent extends HttpServerEvent {
  /// The session ID the upload session will have when the request is accepted.
  final String sessionId;
  final String ip;
  final Device info;

  /// Verified client certificate identity. Absent on plain HTTP or anonymous TLS.
  final String? senderFingerprint;

  final Map<String, FileDto> files;

  HttpServerPrepareUploadEvent({
    required this.sessionId,
    required this.ip,
    required this.info,
    required this.senderFingerprint,
    required this.files,
  });
}

/// An accepted file started being uploaded.
/// The server isolate receives and saves the file on its own; the main
/// isolate only needs to update its view of the session.
class HttpServerFileUploadEvent extends HttpServerEvent {
  final String sessionId;
  final String fileId;
  final FileDto file;
  final String? localBatchId;

  HttpServerFileUploadEvent({
    required this.sessionId,
    required this.fileId,
    required this.file,
    this.localBatchId,
  });
}

/// The receive progress of a file as a fraction (0.0 to 1.0).
class HttpServerFileUploadProgressEvent extends HttpServerEvent {
  final String sessionId;
  final String fileId;
  final double progress;
  final String? localBatchId;

  HttpServerFileUploadProgressEvent({
    this.localBatchId,
    required this.sessionId,
    required this.fileId,
    required this.progress,
  });
}

/// Local ownership record for a file published in the private clipboard cache.
typedef ClipboardRetention = ({String id, String path, DateTime expiresAt});

/// Immutable receipt of an actual publication, independent of the active UI.
class HttpServerPublicationReceipt {
  final ClipboardRetention? clipboard;
  final String localBatchId;
  final String senderAlias;
  final String fileName;
  final FileType fileType;
  final int fileSize;
  final DateTime timestamp;

  HttpServerPublicationReceipt({
    this.clipboard,
    required this.localBatchId,
    required this.senderAlias,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    required this.timestamp,
  });
}

/// A file of the upload session has been received completely (or failed).
class HttpServerFileUploadResultEvent extends HttpServerEvent {
  final String? localBatchId;
  final String sessionId;
  final String fileId;

  /// The path or content URI the file has been saved to.
  /// `null` when the file was saved to the gallery or was not received.
  /// A verified but unpublished copy can have a recovery path on error.
  final String? path;

  /// Whether the file ended up in the OS gallery.
  final bool savedToGallery;

  /// `null` if the file has been saved successfully.
  final String? error;

  /// Set for an actually published file, even if its original session was
  /// closed locally while the publication was in progress.
  final HttpServerPublicationReceipt? receipt;

  /// An explicit cancellation is not a file error.
  final bool cancelled;

  HttpServerFileUploadResultEvent({
    String? localBatchId,
    required this.sessionId,
    required this.fileId,
    required this.path,
    required this.savedToGallery,
    required this.error,
    this.receipt,
    this.cancelled = false,
  }) : localBatchId = receipt?.localBatchId ?? localBatchId;
}

/// An upload session ended.
class HttpServerSessionEndEvent extends HttpServerEvent {
  final String sessionId;
  final ServerSessionEndReason reason;
  final String? localBatchId;

  /// Present only after the native receiver committed the complete text.
  final ({String message, String senderAlias})? inlineReceipt;

  /// Uploads whose input closed early before the sender's cancel arrived.
  final Set<String> interruptedFileIds;

  HttpServerSessionEndEvent({
    required this.sessionId,
    required this.reason,
    this.localBatchId,
    this.inlineReceipt,
    this.interruptedFileIds = const {},
  });
}

/// A prepare-upload request was aborted before a session was created,
/// e.g. the sender disconnected while the application was still deciding.
/// The [HttpServerPrepareUploadEvent] with the same [sessionId]
/// no longer needs to be answered.
class HttpServerPrepareUploadAbortedEvent extends HttpServerEvent {
  final String sessionId;

  HttpServerPrepareUploadAbortedEvent({required this.sessionId});
}

/// The remote device cancels a transfer this application is currently
/// *sending* to it. [sessionId] is the session ID issued by the remote device
/// during prepare-upload. The application must verify that [ip] matches the
/// target of the send session before cancelling it.
class HttpServerCancelReceivedEvent extends HttpServerEvent {
  final String ip;
  final String sessionId;

  HttpServerCancelReceivedEvent({
    required this.ip,
    required this.sessionId,
  });
}

/// A web client requests to download the shared files.
/// Must be answered with a the download-decision command.
class HttpServerWebPrepareDownloadEvent extends HttpServerEvent {
  final String ip;
  final String sessionId;
  final String? userAgent;

  HttpServerWebPrepareDownloadEvent({
    required this.ip,
    required this.sessionId,
    required this.userAgent,
  });
}

/// A browser stopped waiting for permission before the download was granted.
class HttpServerWebPrepareDownloadAbortedEvent extends HttpServerEvent {
  final String sessionId;

  HttpServerWebPrepareDownloadAbortedEvent({required this.sessionId});
}

/// A web client downloads an offered file.
/// Must be answered with a the download-source command.
class HttpServerWebFileDownloadEvent extends HttpServerEvent {
  final String sessionId;
  final String fileId;
  final FileDto file;

  HttpServerWebFileDownloadEvent({
    required this.sessionId,
    required this.fileId,
    required this.file,
  });
}

/// Another application instance requested the running application to show itself.
class HttpServerShowEvent extends HttpServerEvent {
  /// Command-line arguments forwarded by the other application instance.
  final List<String> args;

  HttpServerShowEvent({
    required this.args,
  });
}

/// The listening socket failed permanently, e.g. because the OS invalidated it
/// while the application was suspended (iOS reclaims the sockets of suspended
/// apps). The server has stopped itself; the application must restart it to
/// become reachable again.
class HttpServerListenerFailedEvent extends HttpServerEvent {
  /// Description of the failure.
  final String error;

  HttpServerListenerFailedEvent({
    required this.error,
  });
}
