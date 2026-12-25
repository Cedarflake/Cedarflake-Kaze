// Modified by Cedarflake for Kaze: finalize pending Android media after a successful write.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/model.dart' show FileDto;
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:localsend_isolates/src/task/server/file_saver.dart';
import 'package:localsend_isolates/src/task/server/http_server.dart';
import 'package:localsend_isolates/util/android_channel.dart';
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:typed_isolates/typed_isolates.dart';

final _logger = Logger('HttpServerIsolate');

sealed class BaseHttpServerTask {}

/// Starts the HTTP server.
/// The device information is derived from the sync state.
///
/// The server emits [HttpServerEvent]s on the stream of this task
/// until the server is stopped via [HttpServerStopTask].
class HttpServerStartTask implements BaseHttpServerTask {
  /// Optional PIN that senders must provide to start an upload session.
  final String? pin;

  /// Whether the SHA-256 checksums that senders provide for their files are
  /// verified after receiving.
  final bool verifyChecksums;

  /// Configures the pages served to browsers: the download page (web download),
  /// the upload page, or the 403 page when web share is disabled.
  final WebParams web;

  /// Enables the internal `show` endpoint, guarded by this token, that lets another
  /// application instance request this one to show itself. `null` disables it.
  final String? showToken;

  HttpServerStartTask({
    required this.pin,
    required this.verifyChecksums,
    required this.web,
    required this.showToken,
  });
}

/// Stops the HTTP server.
/// The stream of this task completes once the server has released the port.
class HttpServerStopTask implements BaseHttpServerTask {}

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
    required this.destinationDirectory,
    required this.cacheDirectory,
    required this.saveToGallery,
    required this.androidSdkInt,
  });
}

/// Answers a pending [HttpServerPrepareUploadEvent].
///
/// When accepted, the server isolate receives all files on its own:
/// it resolves the save target for every upload, lets the Rust server write
/// the file and applies post-processing (timestamps, gallery). The main
/// isolate only observes [HttpServerFileUploadEvent],
/// [HttpServerFileUploadProgressEvent] and [HttpServerFileUploadResultEvent]
/// on the server event stream and may cancel the session via
/// [HttpServerCancelSessionTask].
class HttpServerPrepareUploadDecisionTask implements BaseHttpServerTask {
  final String sessionId;

  /// The receive configuration including the accepted file IDs.
  /// `null` declines the request.
  final HttpServerReceiveConfig? config;

  HttpServerPrepareUploadDecisionTask({
    required this.sessionId,
    required this.config,
  });
}

/// Cancels the active upload session, e.g. because the user aborted the
/// transfer on the receiving side. In-flight uploads are stopped and their
/// incomplete targets retired; new upload requests are rejected and a new
/// session can be created. No [HttpServerSessionEndEvent] is emitted.
class HttpServerCancelSessionTask implements BaseHttpServerTask {
  final String sessionId;

  HttpServerCancelSessionTask({
    required this.sessionId,
  });
}

/// Answers a pending [HttpServerWebPrepareDownloadEvent].
class HttpServerPrepareDownloadDecisionTask implements BaseHttpServerTask {
  final String sessionId;

  /// `true` accepts the download request, `false` declines it.
  final bool accept;

  HttpServerPrepareDownloadDecisionTask({
    required this.sessionId,
    required this.accept,
  });
}

/// Answers a pending [HttpServerWebFileDownloadEvent] with the source the file
/// content should be read from: either a file [path] or a readable [fileDescriptor] (Android).
///
/// The file is read and streamed by the Rust server itself.
class HttpServerFileDownloadTargetTask implements BaseHttpServerTask {
  final String sessionId;
  final String fileId;
  final String? path;
  final int? fileDescriptor;

  HttpServerFileDownloadTargetTask({
    required this.sessionId,
    required this.fileId,
    required this.path,
    required this.fileDescriptor,
  });
}

/// Fails a pending [HttpServerWebFileDownloadEvent], e.g. because no source
/// for the file content could be resolved. The download request fails with an
/// error response. Does nothing if the download was already answered with a
/// [HttpServerFileDownloadTargetTask].
class HttpServerFailFileDownloadTask implements BaseHttpServerTask {
  final String sessionId;
  final String fileId;

  HttpServerFailFileDownloadTask({
    required this.sessionId,
    required this.fileId,
  });
}

/// A message sent from the server isolate to the main isolate.
sealed class HttpServerEvent {}

/// The server has been started and is listening.
/// Always the first event emitted by a [HttpServerStartTask].
class HttpServerStartedEvent extends HttpServerEvent {}

/// A device registered itself on this server.
///
/// On TLS, this event is only emitted when [RegisterDtoV2.fingerprint] matches
/// the fingerprint of the client certificate verified during the mTLS
/// handshake, so the fingerprint cannot be spoofed.
class HttpServerRegisterEvent extends HttpServerEvent {
  final String ip;
  final RegisterDtoV2 info;

  HttpServerRegisterEvent({
    required this.ip,
    required this.info,
  });
}

/// A sender requests to upload files.
/// Must be answered with a [HttpServerPrepareUploadDecisionTask].
class HttpServerPrepareUploadEvent extends HttpServerEvent {
  /// The session ID the upload session will have when the request is accepted.
  final String sessionId;
  final String ip;
  final RegisterDtoV2 info;

  /// The fingerprint identifying the sender. Use this instead of
  /// [RegisterDtoV2.fingerprint], which is self-reported.
  ///
  /// On TLS, the fingerprint of the sender's client certificate verified during
  /// the mTLS handshake, so it cannot be spoofed. Without TLS (encryption off),
  /// the self-reported [RegisterDtoV2.fingerprint].
  ///
  /// `null` when the sender presented no client certificate on TLS (e.g. a
  /// browser on the receive-via-link page): the sender is anonymous and must
  /// not be treated as a known device.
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

  HttpServerFileUploadProgressEvent({
    required this.sessionId,
    required this.fileId,
    required this.progress,
  });
}

/// Immutable receipt of an actual publication, independent of the active UI.
class HttpServerPublicationReceipt {
  final String localBatchId;
  final String senderAlias;
  final String fileName;
  final FileType fileType;
  final int fileSize;
  final DateTime timestamp;

  HttpServerPublicationReceipt({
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
    required this.sessionId,
    required this.fileId,
    required this.path,
    required this.savedToGallery,
    required this.error,
    this.receipt,
    this.cancelled = false,
  });
}

/// An upload session ended.
class HttpServerSessionEndEvent extends HttpServerEvent {
  final String sessionId;
  final SessionEndReasonV2 reason;

  HttpServerSessionEndEvent({
    required this.sessionId,
    required this.reason,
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
/// Must be answered with a [HttpServerPrepareDownloadDecisionTask].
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

/// A web client downloads an offered file.
/// Must be answered with a [HttpServerFileDownloadTargetTask].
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

class _ReceiveSession {
  final HttpServerReceiveConfig config;

  /// Directories already created inside the destination, shared across all
  /// files of the session.
  final Set<String> createdDirectories = {};

  /// Each file has its own queue and reuses its destination for retries.
  final Map<String, FileSaveQueue> uploads = {};

  _ReceiveSession(this.config);
}

/// Holds the active receive session, set when a prepare-upload request is accepted.
final _receiveSessionProvider = Provider((ref) => _ReceiveSessionHolder());

// Keep permits on this isolate, not per session; abandoned platform calls
// cannot accumulate across repeated publication timeouts/replacements.
final _platformPublicationLimiterProvider = Provider((ref) => PlatformPublicationLimiter());

class _ReceiveSessionHolder {
  _ReceiveSession? _session;
  String? pendingSessionId;
  final Set<Future<void>> _retirements = {};
  bool stopping = false;

  _ReceiveSession? get session => _session;

  Future<void> waitForRetirements() async {
    await Future.wait(_retirements.toList());
  }

  set session(_ReceiveSession? next) {
    final previous = _session;
    _session = next;
    if (previous != null) {
      for (final queue in previous.uploads.values) {
        final retired = queue.retire();
        _retirements.add(retired);
        unawaited(retired.then<void>((_) => _retirements.remove(retired)));
      }
    }
  }
}

Future<void> setupHttpServerIsolate(
  Stream<SendToIsolateData<IsolateTask<BaseHttpServerTask>>> receiveFromMain,
  void Function(IsolateTaskStreamResult<HttpServerEvent>) sendToMain,
  InitialData initialData,
) async {
  await setupChildIsolateHelper(
    debugLabel: 'HttpServerIsolate',
    receiveFromMain: receiveFromMain,
    sendToMain: sendToMain,
    initialData: initialData,
    init: (ref) async {
      // Initialize the platform method channel so SAF (file creation) and the
      // gallery plugin work inside this isolate.
      BackgroundIsolateBinaryMessenger.ensureInitialized(
        ref.read(syncProvider).rootIsolateToken as RootIsolateToken,
      );
    },
    handler: (ref, task) async {
      switch (task.data) {
        case HttpServerStartTask startTask:
          final syncState = ref.read(syncProvider);
          final Stream<RsServerEvent> events;
          try {
            events = await ref
                .read(httpServerProvider)
                .start(
                  port: syncState.port,
                  tls: syncState.protocol == ProtocolType.https
                      ? TlsConfig(
                          cert: syncState.securityContext.certificate,
                          privateKey: syncState.securityContext.privateKey,
                        )
                      : null,
                  alias: syncState.alias,
                  version: protocolVersion,
                  deviceModel: syncState.deviceInfo.deviceModel,
                  deviceType: syncState.deviceInfo.deviceType.toRust(),
                  fingerprint: syncState.securityContext.certificateHash,
                  pin: startTask.pin,
                  verifyChecksums: startTask.verifyChecksums,
                  web: startTask.web,
                  showToken: startTask.showToken,
                );
          } catch (e) {
            // Starting failed (e.g. the port is already in use).
            // The error must be sendable across the isolate boundary.
            sendToMain(
              IsolateTaskStreamResult.error(
                id: task.id,
                error: e.humanErrorMessage,
              ),
            );
            return;
          }

          sendToMain(
            IsolateTaskStreamResult.event(
              id: task.id,
              data: HttpServerStartedEvent(),
            ),
          );

          void emit(HttpServerEvent data) {
            sendToMain(
              IsolateTaskStreamResult.event(
                id: task.id,
                data: data,
              ),
            );
          }

          try {
            await for (final event in events) {
              final holder = ref.read(_receiveSessionProvider);
              switch (event) {
                case RsServerEvent_Register(:final ip, :final info):
                  emit(HttpServerRegisterEvent(ip: ip, info: info));
                case RsServerEvent_PrepareUpload(:final sessionId, :final ip, :final info, :final senderFingerprint, :final files):
                  // The Rust server is the authority on the single-session
                  // invariant: a new request means the old session is over.
                  holder.session = null;
                  holder.pendingSessionId = holder.stopping ? null : sessionId;
                  if (holder.stopping) {
                    try {
                      await ref.read(httpServerProvider).respondPrepareUpload(sessionId: sessionId, acceptedFileIds: null);
                    } catch (e) {
                      _logger.warning('Could not decline a prepare-upload while stopping', e);
                    }
                    break;
                  }
                  emit(
                    HttpServerPrepareUploadEvent(
                      sessionId: sessionId,
                      ip: ip,
                      info: info,
                      senderFingerprint: senderFingerprint,
                      files: files,
                    ),
                  );
                case RsServerEvent_FileUpload(:final sessionId, :final fileId, :final attemptId, :final file):
                  final session = holder.session;
                  if (session == null || session.config.sessionId != sessionId || !session.config.fileNameMap.containsKey(fileId)) {
                    _logger.warning('Rejecting upload of file $fileId: no matching active session');
                    // Reject the upload (and any further ones) by cancelling the session.
                    unawaited(ref.read(httpServerProvider).cancelSession(sessionId: sessionId));
                    break;
                  }

                  // Files may be uploaded concurrently, so the event loop must
                  // not block. Attempts of the same file are queued instead,
                  // see [_ReceiveSession.uploads].
                  final queue = session.uploads.putIfAbsent(
                    fileId,
                    () => FileSaveQueue(onError: (e, st) => _logger.severe('Unexpected error while receiving file $fileId', e, st)),
                  );
                  // Previous sessions may still be removing their partials.
                  // Snapshot those retirements before adding this action, so
                  // cancellation of this very session cannot make it wait for
                  // its own queue. A fresh transfer can reuse the freed name.
                  final previousRetirements = holder.waitForRetirements();
                  queue.add(() async {
                    await previousRetirements;
                    if (holder.session != session) return;
                    emit(
                      HttpServerFileUploadEvent(
                        sessionId: sessionId,
                        fileId: fileId,
                        file: file,
                        localBatchId: session.config.localBatchId,
                      ),
                    );

                    await _handleFileUpload(
                      ref: ref,
                      session: session,
                      sessionId: sessionId,
                      fileId: fileId,
                      attemptId: attemptId,
                      file: file,
                      emit: emit,
                    );
                  });
                case RsServerEvent_SessionEnd(:final sessionId, :final reason):
                  if (holder.session?.config.sessionId == sessionId) {
                    holder.session = null;
                  }
                  emit(
                    HttpServerSessionEndEvent(
                      sessionId: sessionId,
                      reason: reason,
                    ),
                  );
                case RsServerEvent_PrepareUploadAborted(:final sessionId):
                  if (holder.pendingSessionId == sessionId) holder.pendingSessionId = null;
                  if (holder.session?.config.sessionId == sessionId) holder.session = null;
                  emit(
                    HttpServerPrepareUploadAbortedEvent(
                      sessionId: sessionId,
                    ),
                  );
                case RsServerEvent_CancelReceived(:final ip, :final sessionId):
                  emit(
                    HttpServerCancelReceivedEvent(
                      ip: ip,
                      sessionId: sessionId,
                    ),
                  );
                case RsServerEvent_WebPrepareDownload(:final ip, :final sessionId, :final userAgent):
                  emit(
                    HttpServerWebPrepareDownloadEvent(
                      ip: ip,
                      sessionId: sessionId,
                      userAgent: userAgent,
                    ),
                  );
                case RsServerEvent_WebFileDownload(:final sessionId, :final fileId, :final file):
                  emit(
                    HttpServerWebFileDownloadEvent(
                      sessionId: sessionId,
                      fileId: fileId,
                      file: file,
                    ),
                  );
                case RsServerEvent_Show(:final args):
                  emit(HttpServerShowEvent(args: args));
                case RsServerEvent_ListenerFailed(:final error):
                  ref.read(_receiveSessionProvider).session = null;
                  emit(HttpServerListenerFailedEvent(error: error));
              }
            }
          } finally {
            final holder = ref.read(_receiveSessionProvider);
            holder.pendingSessionId = null;
            holder.session = null;
            sendToMain(
              IsolateTaskStreamResult.done(
                id: task.id,
              ),
            );
          }
          return;
        case HttpServerStopTask _:
          final holder = ref.read(_receiveSessionProvider);
          final server = ref.read(httpServerProvider);
          final active = holder.session;
          holder.stopping = true;
          holder.pendingSessionId = null;
          holder.session = null;
          try {
            if (active != null) {
              // Cancel before stopping so an in-flight SAF preparation can
              // still pass its owned descriptor to Rust, which will close it.
              await server.cancelSession(sessionId: active.config.sessionId);
            }
            await holder.waitForRetirements();
          } finally {
            await server.stop();
            holder.stopping = false;
          }
          sendToMain(
            IsolateTaskStreamResult.done(
              id: task.id,
            ),
          );
          return;
        case HttpServerPrepareUploadDecisionTask decisionTask:
          final holder = ref.read(_receiveSessionProvider);
          final config = decisionTask.config;
          if (holder.stopping ||
              holder.pendingSessionId != decisionTask.sessionId ||
              (config != null && config.sessionId != decisionTask.sessionId)) {
            sendToMain(IsolateTaskStreamResult.done(id: task.id));
            return;
          }
          // Claim this request once. Install the transfer configuration before
          // sending the Rust decision because an upload may arrive immediately.
          holder.pendingSessionId = null;
          final accepted = config == null || config.fileNameMap.isEmpty ? null : _ReceiveSession(config);
          holder.session = accepted;
          try {
            await ref
                .read(httpServerProvider)
                .respondPrepareUpload(sessionId: decisionTask.sessionId, acceptedFileIds: config?.fileNameMap.keys.toList());
          } catch (error, stackTrace) {
            // The sender may have disconnected between the event and FFI call.
            // Never retire a replacement session that arrived while awaiting.
            if (accepted != null && identical(holder.session, accepted)) holder.session = null;
            _logger.warning('Prepare-upload decision no longer applies: ${decisionTask.sessionId}', error, stackTrace);
          }
          sendToMain(IsolateTaskStreamResult.done(id: task.id));
          return;
        case HttpServerCancelSessionTask cancelTask:
          final holder = ref.read(_receiveSessionProvider);
          if (holder.pendingSessionId == cancelTask.sessionId) holder.pendingSessionId = null;
          if (holder.session?.config.sessionId == cancelTask.sessionId) {
            holder.session = null;
          }
          await ref.read(httpServerProvider).cancelSession(sessionId: cancelTask.sessionId);
          return;
        case HttpServerPrepareDownloadDecisionTask decisionTask:
          await ref
              .read(httpServerProvider)
              .respondPrepareDownload(
                sessionId: decisionTask.sessionId,
                accept: decisionTask.accept,
              );
          return;
        case HttpServerFileDownloadTargetTask targetTask:
          await ref
              .read(httpServerProvider)
              .respondFileDownload(
                sessionId: targetTask.sessionId,
                fileId: targetTask.fileId,
                path: targetTask.path,
                fileDescriptor: targetTask.fileDescriptor,
              );
          return;
        case HttpServerFailFileDownloadTask failTask:
          await ref
              .read(httpServerProvider)
              .failFileDownload(
                sessionId: failTask.sessionId,
                fileId: failTask.fileId,
              );
          return;
      }
    },
  );
}

/// Receives a single file without involving the main isolate:
/// resolves the save target, lets the Rust server write the file and applies
/// the post-processing (timestamps, gallery).
///
/// [emit]s [HttpServerFileUploadProgressEvent]s while the file is being
/// received, followed by a final [HttpServerFileUploadResultEvent].
Future<void> _handleFileUpload({
  required Ref ref,
  required _ReceiveSession session,
  required String sessionId,
  required String fileId,
  required String attemptId,
  required FileDto file,
  required void Function(HttpServerEvent event) emit,
}) async {
  final config = session.config;
  final desiredName = config.fileNameMap[fileId]!;
  final dartFile = file.toDart();
  final isImage = dartFile.fileType == FileType.image;
  final shouldSaveToGallery = config.saveToGallery && (isImage || dartFile.fileType == FileType.video);

  void emitFailed(Object e, {String? recoveredPath}) {
    emit(
      HttpServerFileUploadResultEvent(
        sessionId: sessionId,
        fileId: fileId,
        path: recoveredPath,
        savedToGallery: false,
        cancelled: e.humanErrorMessage == 'Upload cancelled by receiver',
        error: recoveredPath == null ? e.humanErrorMessage : '${e.humanErrorMessage}\nReceive work retained at: $recoveredPath',
      ),
    );
  }

  _logger.info('Saving ${dartFile.fileName}');

  final queue = session.uploads[fileId]!;
  final requiresPlatformPublication = shouldSaveToGallery || ContentUriHelper.isDownloadsCollection(config.destinationDirectory);
  final platformLease = requiresPlatformPublication ? ref.read(_platformPublicationLimiterProvider).tryAcquire() : null;
  if (requiresPlatformPublication && platformLease == null) {
    // All permits are bound by in-flight or unresolved platform operations.
    // Reject before creating or writing another target. A failed checksum
    // retry may own an incomplete target from its preceding attempt.
    final error = StateError('Too many unresolved platform publications; no new file received');
    try {
      await ref.read(httpServerProvider).failFileUpload(sessionId: sessionId, fileId: fileId, attemptId: attemptId);
    } catch (e) {
      _logger.warning('Could not fail the pending file upload', e);
    }
    emitFailed(error);
    await queue.discardIncomplete();
    return;
  }

  try {
    final FileSaveTarget target;
    try {
      target = await queue.prepare(
        () => prepareFileSaveTarget(
          destinationDirectory: config.destinationDirectory,
          cacheDirectory: config.cacheDirectory,
          fileName: desiredName,
          saveToGallery: shouldSaveToGallery,
          createdDirectories: session.createdDirectories,
          androidSdkInt: config.androidSdkInt,
        ),
      );
    } catch (e, st) {
      _logger.severe('Failed to prepare save target', e, st);

      // The Rust server is still waiting for the target; failing it ends the
      // sender's request which would otherwise hang forever.
      try {
        await ref.read(httpServerProvider).failFileUpload(sessionId: sessionId, fileId: fileId, attemptId: attemptId);
      } catch (e) {
        _logger.warning('Could not fail the pending file upload', e);
      }

      emitFailed(e);
      await queue.discardIncomplete();
      return;
    }

    try {
      // The Rust server writes the file and reports the progress.
      final progressStream = ref
          .read(httpServerProvider)
          .respondFileUpload(
            sessionId: sessionId,
            fileId: fileId,
            attemptId: attemptId,
            path: target.path,
            fileDescriptor: target.fileDescriptor,
            fileSize: dartFile.size,
          );
      await for (final progress in progressStream) {
        emit(
          HttpServerFileUploadProgressEvent(
            sessionId: sessionId,
            fileId: fileId,
            progress: progress,
          ),
        );
      }
    } catch (e, st) {
      _logger.severe('Failed to save file', e, st);
      if (e.humanErrorMessage.startsWith('Receive work durability uncertain:')) {
        // A full close/sync could not be established. Preserve the ambiguous
        // work for inspection rather than deleting or publishing it.
        queue.markWritten();
        emitFailed(e, recoveredPath: target.recoverablePath);
      } else {
        emitFailed(e);
        // Rust permits another attempt only after a checksum mismatch. Keep
        // that target for a retry; other ungranted writes can be discarded.
        if (e.humanErrorMessage != 'Checksum mismatch') {
          await queue.discardIncomplete();
        }
      }
      return;
    }

    // Stream success means the exact attempt has the Rust publication grant.
    // This copy is irrevocably committed to publication even if the user
    // cancels, the sender disconnects, or the active UI is replaced.
    queue.markWritten();
    String? filePath;
    bool savedToGallery = false;
    Object? publicationFailure;
    try {
      if (target.mediaStoreGallery case final gallery?) {
        await publishMediaFile(target.displayPath);
        savedToGallery = gallery;
        filePath = target.displayPath;
      } else if (shouldSaveToGallery) {
        (savedToGallery, filePath) = await saveCachedFileToGallery(
          target: target,
          destinationDirectory: config.destinationDirectory,
          fileName: desiredName,
          isImage: isImage,
          createdDirectories: session.createdDirectories,
        );
      } else {
        filePath = publishFileSaveTarget(target);
        if (Platform.isAndroid && target.path != null) {
          // Scan before reporting success so Android can handle the saved file correctly
          // when it is moved to Trash, allowing another file with the same name.
          // https://github.com/localsend/localsend/issues/2007
          await scanFileAndroid(path: filePath);
        }
      }

      _logger.info('Saved ${dartFile.fileName}.');
    } catch (e, st) {
      publicationFailure = e;
      _logger.severe('Failed to post-process file', e, st);
    }

    try {
      if (publicationFailure != null) {
        emitFailed(publicationFailure, recoveredPath: filePath ?? target.recoverablePath);
      } else {
        // Capture and emit actual publication independently of the network ack
        // and current session. A late success still belongs to its own history.
        emit(
          HttpServerFileUploadResultEvent(
            sessionId: sessionId,
            fileId: fileId,
            path: filePath,
            savedToGallery: savedToGallery,
            error: null,
            receipt: HttpServerPublicationReceipt(
              localBatchId: config.localBatchId,
              senderAlias: config.senderAlias,
              fileName: desiredName,
              fileType: dartFile.fileType,
              fileSize: dartFile.size,
              timestamp: DateTime.now().toUtc(),
            ),
          ),
        );
      }
    } finally {
      try {
        // A DB write or UI replacement cannot change the actual publication.
        // If the bounded coordinator expired, a late ack is rejected; retain
        // and report the real published file without affecting another attempt.
        await ref
            .read(httpServerProvider)
            .ackFilePublication(
              sessionId: sessionId,
              fileId: fileId,
              attemptId: attemptId,
              error: publicationFailure?.humanErrorMessage,
            );
      } catch (e, st) {
        _logger.warning('Publication ack no longer applies to $sessionId/$fileId/$attemptId', e, st);
      }
    }
  } finally {
    platformLease?.release();
  }
}
