// Modified by Cedarflake for Kaze: coordinate exact receive session lifetimes.
import 'dart:async';

import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/model.dart' show FileDto;
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/dto/http_server_contract.dart';
import 'package:localsend_isolates/src/task/server/http_server.dart';
import 'package:localsend_isolates/src/task/server/storage/file_publisher.dart';
import 'package:localsend_isolates/src/task/server/storage/file_save_queue.dart';
import 'package:localsend_isolates/src/task/server/storage/file_save_target.dart';
import 'package:localsend_isolates/src/task/server/storage/platform_publication_limiter.dart';
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:logging/logging.dart';

final _logger = Logger('HttpServerIsolate');

class _ReceiveSession {
  final HttpServerReceiveConfig config;

  /// Directories already created inside the destination, shared across all
  /// files of the session.
  final Set<String> createdDirectories = {};

  /// Each file has its own queue and reuses its destination for retries.
  final Map<String, FileSaveQueue> uploads = {};

  _ReceiveSession(this.config);
}

/// Owns the child isolate's receive-side configuration, per-file queues and
/// pending retirements. Neither DTOs nor the isolate entry point own a second
/// receive session. Rust is the authority for protocol identity and grants.
class ReceiveSessionCoordinator {
  ReceiveSessionCoordinator(this._server);

  final HttpServerService _server;
  _ReceiveSession? _session;
  String? _pendingSessionId;
  final Set<Future<void>> _retirements = {};
  bool _stopping = false;

  // Keep permits on this isolate, not per session; abandoned platform calls
  // cannot accumulate across repeated publication timeouts/replacements.
  final _platformLimiter = PlatformPublicationLimiter();

  Future<void> _waitForRetirements() async {
    await Future.wait(_retirements.toList());
  }

  void _replaceSession(_ReceiveSession? next) {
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

  Future<void> onPrepareUpload(RsServerEvent_PrepareUpload event, void Function(HttpServerEvent) emit) async {
    // The Rust server is the authority on the single-session invariant:
    // a new request means the old session is over.
    _replaceSession(null);
    _pendingSessionId = _stopping ? null : event.sessionId;
    if (_stopping) {
      try {
        await _server.respondPrepareUpload(sessionId: event.sessionId, acceptedFileIds: null);
      } catch (e) {
        _logger.warning('Could not decline a prepare-upload while stopping', e);
      }
      return;
    }
    emit(
      HttpServerPrepareUploadEvent(
        sessionId: event.sessionId,
        ip: event.ip,
        info: event.info,
        senderFingerprint: event.senderFingerprint,
        files: event.files,
      ),
    );
  }

  void onFileUpload(RsServerEvent_FileUpload event, void Function(HttpServerEvent) emit) {
    final session = _session;
    final sessionId = event.sessionId;
    final fileId = event.fileId;
    final attemptId = event.attemptId;
    final file = event.file;
    if (session == null || session.config.sessionId != sessionId || !session.config.fileNameMap.containsKey(fileId)) {
      _logger.warning('Rejecting upload of file $fileId: no matching active session');
      // Reject the upload (and any further ones) by cancelling the session.
      unawaited(_server.cancelSession(sessionId: sessionId));
      return;
    }

    // Files may be uploaded concurrently, so the event loop must not block.
    // Attempts of the same file are queued instead.
    final queue = session.uploads.putIfAbsent(
      fileId,
      () => FileSaveQueue(onError: (e, st) => _logger.severe('Unexpected error while receiving file $fileId', e, st)),
    );
    // Snapshot previous retirements before adding this action, so cancellation
    // of this session cannot make it wait for its own queue.
    final previousRetirements = _waitForRetirements();
    queue.add(() async {
      await previousRetirements;
      if (_session != session) return;
      emit(
        HttpServerFileUploadEvent(
          sessionId: sessionId,
          fileId: fileId,
          file: file,
          localBatchId: session.config.localBatchId,
        ),
      );
      await _handleFileUpload(
        session: session,
        sessionId: sessionId,
        fileId: fileId,
        attemptId: attemptId,
        file: file,
        emit: emit,
      );
    });
  }

  void onSessionEnd(RsServerEvent_SessionEnd event, void Function(HttpServerEvent) emit) {
    if (_session?.config.sessionId == event.sessionId) {
      _replaceSession(null);
    }
    emit(HttpServerSessionEndEvent(sessionId: event.sessionId, reason: event.reason));
  }

  void onPrepareUploadAborted(RsServerEvent_PrepareUploadAborted event, void Function(HttpServerEvent) emit) {
    if (_pendingSessionId == event.sessionId) _pendingSessionId = null;
    if (_session?.config.sessionId == event.sessionId) _replaceSession(null);
    emit(HttpServerPrepareUploadAbortedEvent(sessionId: event.sessionId));
  }

  void onListenerFailed() {
    _replaceSession(null);
  }

  void endEventStream() {
    _pendingSessionId = null;
    _replaceSession(null);
  }

  Future<void> stop() async {
    final active = _session;
    _stopping = true;
    _pendingSessionId = null;
    _replaceSession(null);
    try {
      if (active != null) {
        // Cancel before stopping so an in-flight SAF preparation can still
        // pass its owned descriptor to Rust, which will close it.
        await _server.cancelSession(sessionId: active.config.sessionId);
      }
      await _waitForRetirements();
    } finally {
      await _server.stop();
      _stopping = false;
    }
  }

  Future<void> respondPrepareUpload(HttpServerPrepareUploadDecisionTask decision) async {
    final config = decision.config;
    if (_stopping || _pendingSessionId != decision.sessionId || (config != null && config.sessionId != decision.sessionId)) {
      return;
    }
    // Claim this request once. Install the transfer configuration before
    // sending the Rust decision because an upload may arrive immediately.
    _pendingSessionId = null;
    final accepted = config == null || config.fileNameMap.isEmpty ? null : _ReceiveSession(config);
    _replaceSession(accepted);
    try {
      await _server.respondPrepareUpload(sessionId: decision.sessionId, acceptedFileIds: config?.fileNameMap.keys.toList());
    } catch (error, stackTrace) {
      // Never retire a replacement session that arrived while awaiting.
      if (accepted != null && identical(_session, accepted)) _replaceSession(null);
      _logger.warning('Prepare-upload decision no longer applies: ${decision.sessionId}', error, stackTrace);
    }
  }

  Future<void> cancelSession(String sessionId) async {
    if (_pendingSessionId == sessionId) _pendingSessionId = null;
    if (_session?.config.sessionId == sessionId) {
      _replaceSession(null);
    }
    await _server.cancelSession(sessionId: sessionId);
  }

  /// Receives a single file without involving the main isolate:
  /// resolves the save target, lets the Rust server write the file and applies
  /// the post-processing (timestamps, gallery).
  ///
  /// [emit]s [HttpServerFileUploadProgressEvent]s while the file is being
  /// received, followed by a final [HttpServerFileUploadResultEvent].
  Future<void> _handleFileUpload({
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
    final platformLease = requiresPlatformPublication ? _platformLimiter.tryAcquire() : null;
    if (requiresPlatformPublication && platformLease == null) {
      // All permits are bound by in-flight or unresolved platform operations.
      // Reject before creating or writing another target. A failed checksum
      // retry may own an incomplete target from its preceding attempt.
      final error = StateError('Too many unresolved platform publications; no new file received');
      try {
        await _server.failFileUpload(sessionId: sessionId, fileId: fileId, attemptId: attemptId);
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
          await _server.failFileUpload(sessionId: sessionId, fileId: fileId, attemptId: attemptId);
        } catch (e) {
          _logger.warning('Could not fail the pending file upload', e);
        }

        emitFailed(e);
        await queue.discardIncomplete();
        return;
      }

      try {
        // The Rust server writes the file and reports the progress.
        final progressStream = _server.respondFileUpload(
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
      final publication = await publishVerifiedFile(
        target: target,
        destinationDirectory: config.destinationDirectory,
        fileName: desiredName,
        shouldSaveToGallery: shouldSaveToGallery,
        isImage: isImage,
        createdDirectories: session.createdDirectories,
      );
      final filePath = publication.path;
      final savedToGallery = publication.savedToGallery;
      final publicationFailure = publication.error;
      if (publicationFailure == null) {
        _logger.info('Saved ${dartFile.fileName}.');
      } else {
        _logger.severe('Failed to post-process file', publicationFailure, publication.stackTrace);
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
          await _server.ackFilePublication(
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
}
