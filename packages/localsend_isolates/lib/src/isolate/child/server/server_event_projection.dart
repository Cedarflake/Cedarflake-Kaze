import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:localsend_isolates/util/rust.dart';

/// Converts the FRB observation into an app-facing value. Native
/// RsServerEvent_FileUpload.attemptId remains with the receive coordinator,
/// which owns the exact writer grant and publication acknowledgement.
HttpServerEvent projectServerEvent(RsServerEvent event, {String? localBatchId, Set<String> interruptedFileIds = const {}}) => switch (event) {
  RsServerEvent_Register(:final ip, :final info) => HttpServerRegisterEvent(ip: ip, info: info.toDevice(ip, withChannel: true)),
  RsServerEvent_PrepareUpload(:final sessionId, :final ip, :final info, :final senderFingerprint, :final files) => HttpServerPrepareUploadEvent(
    sessionId: sessionId,
    ip: ip,
    info: info.toDevice(ip, withChannel: false),
    senderFingerprint: senderFingerprint,
    files: {for (final entry in files.entries) entry.key: entry.value.toDart()},
  ),
  RsServerEvent_FileUpload(:final sessionId, :final fileId, :final file) => HttpServerFileUploadEvent(
    sessionId: sessionId,
    fileId: fileId,
    file: file.toDart(),
    localBatchId: localBatchId,
  ),
  RsServerEvent_SessionEnd(:final sessionId, :final reason) => HttpServerSessionEndEvent(
    sessionId: sessionId,
    localBatchId: localBatchId,
    interruptedFileIds: interruptedFileIds,
    reason: switch (reason) {
      SessionEndReasonV2.finished => ServerSessionEndReason.finished,
      SessionEndReasonV2.expired => ServerSessionEndReason.expired,
      SessionEndReasonV2.cancelled => ServerSessionEndReason.cancelled,
    },
  ),
  RsServerEvent_PrepareUploadAborted(:final sessionId) => HttpServerPrepareUploadAbortedEvent(sessionId: sessionId),
  RsServerEvent_CancelReceived(:final ip, :final sessionId) => HttpServerCancelReceivedEvent(ip: ip, sessionId: sessionId),
  RsServerEvent_WebPrepareDownload(:final ip, :final sessionId, :final userAgent) => HttpServerWebPrepareDownloadEvent(
    ip: ip,
    sessionId: sessionId,
    userAgent: userAgent,
  ),
  RsServerEvent_WebPrepareDownloadAborted(:final sessionId) => HttpServerWebPrepareDownloadAbortedEvent(sessionId: sessionId),
  RsServerEvent_WebFileDownload(:final sessionId, :final fileId, :final file) => HttpServerWebFileDownloadEvent(
    sessionId: sessionId,
    fileId: fileId,
    file: file.toDart(),
  ),
  RsServerEvent_Show(:final args) => HttpServerShowEvent(args: args),
  RsServerEvent_ListenerFailed(:final error) => HttpServerListenerFailedEvent(error: error),
};
