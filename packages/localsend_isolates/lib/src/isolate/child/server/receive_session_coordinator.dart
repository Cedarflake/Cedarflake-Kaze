// Modified by Cedarflake for Kaze: coordinate exact receive session lifetimes.
import 'dart:async';

import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/model.dart' show FileDto;
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/child/server/server_event_projection.dart';
import 'package:localsend_isolates/src/isolate/dto/http_server_contract.dart';
import 'package:localsend_isolates/src/task/server/http_server.dart';
import 'package:localsend_isolates/src/task/server/storage/file_publisher.dart';
import 'package:localsend_isolates/src/task/server/storage/file_save_queue.dart';
import 'package:localsend_isolates/src/task/server/storage/file_save_target.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_work_limiter.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:logging/logging.dart';

final _logger = Logger('HttpServerIsolate');

typedef VerifiedFilePublisher = Future<FilePublicationResult> Function({
  required FileSaveTarget target,
  required String destinationDirectory,
  required String fileName,
  required bool shouldSaveToGallery,
  required bool isImage,
  required Set<String> createdDirectories,
});

class _ReceiveSession {
  final HttpServerReceiveConfig config;

  /// Directories already created inside the destination, shared across all
  /// files of the session.
  final Set<String> createdDirectories = {};

  /// Each file has its own queue and reuses its destination for retries.
  final Map<String, FileSaveQueue> uploads = {};

  // EOF can race ahead of the sender's separate cancellation request.
  final Set<String> interruptedFileIds = {};

  _ReceiveSession(this.config);
}

/// Owns the child isolate's receive-side configuration, per-file queues and
/// pending retirements. Neither DTOs nor the isolate entry point own a second
/// receive session. Rust is the authority for protocol identity and grants.
class ReceiveSessionCoordinator {
  ReceiveSessionCoordinator(
    this._server, {
    ReceiveWorkLimiter? workLimiter,
    this.journalRoot,
    this.retirementTimeout = const Duration(seconds: 5),
    this.publish = publishVerifiedFile,
  }) : _workLimiter = workLimiter ?? ReceiveWorkLimiter.shared;

  final HttpServerService _server;
  final String? journalRoot;
  final Duration retirementTimeout;
  final VerifiedFilePublisher publish;
  _ReceiveSession? _session;
  String? _pendingSessionId;
  final Set<Future<void>> _retirements = {};
  bool _stopping = false;

  final ReceiveWorkLimiter _workLimiter;
  final _runningJobs = <Future<void>>{};

  Future<bool> _waitForRetirements([Duration? timeout]) async {
    try {
      await Future.wait(_retirements.toList()).timeout(timeout ?? retirementTimeout);
      return true;
    } on TimeoutException {
      // A writer or platform target whose release cannot be proved remains
      // owned by its old queue. Never force deletion to meet a deadline.
      _logger.warning('Receive target retirement did not settle before the deadline');
      return false;
    }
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
    emit(projectServerEvent(event));
  }

  void onFileUpload(RsServerEvent_FileUpload event, void Function(HttpServerEvent) emit) {
    final session = _session;
    final sessionId = event.sessionId;
    final fileId = event.fileId;
    final attemptId = event.attemptId;
    final file = event.file;
    if (session == null || session.config.sessionId != sessionId || !session.config.fileNameMap.containsKey(fileId)) {
      _logger.warning('Rejecting an upload without an active session');
      // Reject the upload (and any further ones) by cancelling the session.
      unawaited(_server.cancelSession(sessionId: sessionId));
      return;
    }

    // Files may be uploaded concurrently, so the event loop must not block.
    // Attempts of the same file are queued instead.
    final queue = session.uploads.putIfAbsent(
      fileId,
      () => FileSaveQueue(onError: (e, st) => _logger.severe('Unexpected receive failure', e, st)),
    );
    // Snapshot previous retirements before adding this action, so cancellation
    // of this session cannot make it wait for its own queue.
    final previousRetirements = _waitForRetirements();
    queue.add(() async {
      final finished = Completer<void>();
      _runningJobs.add(finished.future);
      try {
        final retired = await previousRetirements;
        if (_session != session) return;
        if (!retired) {
          // Do not start another writer while prior target ownership remains
          // unresolved. Fail only this exact attempt, without touching files.
          await _server.failFileUpload(sessionId: sessionId, fileId: fileId, attemptId: attemptId);
          emit(
            HttpServerFileUploadResultEvent(
              localBatchId: session.config.localBatchId,
              sessionId: sessionId,
              fileId: fileId,
              path: null,
              savedToGallery: false,
              cancelled: false,
              error: 'Previous receive target has not retired',
            ),
          );
          return;
        }
        emit(projectServerEvent(event, localBatchId: session.config.localBatchId));
        await _handleFileUpload(
          session: session,
          sessionId: sessionId,
          fileId: fileId,
          attemptId: attemptId,
          file: file,
          emit: emit,
        );
      } finally {
        _runningJobs.remove(finished.future);
        finished.complete();
      }
    });
  }

  void onSessionEnd(RsServerEvent_SessionEnd event, void Function(HttpServerEvent) emit) {
    if (_pendingSessionId == event.sessionId) _pendingSessionId = null;
    final session = _session?.config.sessionId == event.sessionId ? _session : null;
    if (session != null) _replaceSession(null);
    final config = session?.config;
    if (config != null && config.inlineMessage != null && config.fileNameMap.isEmpty && event.reason == SessionEndReasonV2.finished) {
      emit(
        HttpServerSessionEndEvent(
          sessionId: event.sessionId,
          reason: ServerSessionEndReason.finished,
          localBatchId: config.localBatchId,
          inlineReceipt: (message: config.inlineMessage!, senderAlias: config.senderAlias),
        ),
      );
      return;
    }
    emit(
      projectServerEvent(
        event,
        localBatchId: session?.config.localBatchId,
        interruptedFileIds: session != null && event.reason == SessionEndReasonV2.cancelled ? Set.unmodifiable(session.interruptedFileIds) : const {},
      ),
    );
  }

  void onPrepareUploadAborted(RsServerEvent_PrepareUploadAborted event, void Function(HttpServerEvent) emit) {
    if (_pendingSessionId == event.sessionId) _pendingSessionId = null;
    if (_session?.config.sessionId == event.sessionId) _replaceSession(null);
    emit(projectServerEvent(event));
  }

  void onListenerFailed() {
    _replaceSession(null);
  }

  /// Port release and publication receipt delivery are separate. Keep this
  /// generation's app observation stream alive until its actual running jobs
  /// finish; verified publication may finish after native stop. Dropped
  /// queued actions never acquire a job or a target.
  Future<void> endEventStream() async {
    _stopping = true;
    _pendingSessionId = null;
    _replaceSession(null);
    await Future.wait(_runningJobs.toList());
  }

  Future<void> stop() async {
    final activeId = _session?.config.sessionId ?? _pendingSessionId;
    final clock = Stopwatch()..start();
    _stopping = true;
    _pendingSessionId = null;
    // An already committed inline receipt may still be queued on the old
    // generation. It has no writers and can survive until its terminal event.
    if (_session?.config.inlineMessage == null) _replaceSession(null);
    if (activeId != null) {
      // Cancel before port release so an in-flight preparation can still
      // hand its owned descriptor to the exact stopped native handle.
      try {
        await _server.cancelSession(sessionId: activeId).timeout(retirementTimeout);
      } catch (e, st) {
        _logger.warning('Could not acknowledge exact receive cancellation before stop', e, st);
      }
    }
    await _waitForRetirements(retirementTimeout - clock.elapsed);
    // A grant already issued by this generation is irrevocable. Port release
    // does not await an unrelated late platform publication or delete files.
    await _server.stop();
  }

  Future<void> respondPrepareUpload(HttpServerPrepareUploadDecisionTask decision) async {
    final config = decision.config;
    if (_stopping || _pendingSessionId != decision.sessionId || (config != null && config.sessionId != decision.sessionId)) {
      return;
    }
    // Claim this request once. Install the transfer configuration before
    // sending the Rust decision because an upload may arrive immediately.
    _pendingSessionId = null;
    final accepted = config == null ? null : _ReceiveSession(config);
    _replaceSession(accepted);
    try {
      await _server.respondPrepareUpload(sessionId: decision.sessionId, acceptedFileIds: config?.fileNameMap.keys.toList());
    } catch (error, stackTrace) {
      // Never retire a replacement session that arrived while awaiting.
      if (accepted != null && identical(_session, accepted)) _replaceSession(null);
      _logger.warning('Prepare-upload decision no longer applies', error, stackTrace);
    }
  }

  Future<void> cancelSession(String sessionId) async {
    if (_pendingSessionId != sessionId && _session?.config.sessionId != sessionId) return;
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
          localBatchId: session.config.localBatchId,
          sessionId: sessionId,
          fileId: fileId,
          path: recoveredPath,
          savedToGallery: false,
          cancelled: e.humanErrorMessage == 'Upload cancelled by receiver',
          error: recoveredPath == null ? e.humanErrorMessage : '${e.humanErrorMessage}\nReceive work retained at: $recoveredPath',
        ),
      );
    }

    _logger.info('Saving a received file');

    session.interruptedFileIds.remove(fileId);
    final queue = session.uploads[fileId]!;
    final requiresPlatformPublication = shouldSaveToGallery || config.destinationDirectory.startsWith('content://');
    try {
      queue.reserveWork(_workLimiter, platform: requiresPlatformPublication);
    } on StateError catch (error) {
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
            journalRoot: journalRoot,
            fileSize: dartFile.size,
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
          path: target.journal == null ? target.path : null,
          journal: target.journal,
          fileDescriptor: target.fileDescriptor,
          fileSize: dartFile.size,
        );
        await for (final progress in progressStream) {
          emit(
            HttpServerFileUploadProgressEvent(
              localBatchId: session.config.localBatchId,
              sessionId: sessionId,
              fileId: fileId,
              progress: progress,
            ),
          );
        }
      } catch (e, st) {
        final error = e.humanErrorMessage;
        if (_interruptedBody(error, dartFile.size)) {
          session.interruptedFileIds.add(fileId);
          _logger.fine('Upload stream interrupted', e, st);
        } else if (error != 'Upload cancelled by receiver') {
          _logger.severe('Failed to save file', e, st);
        }
        if (error.startsWith('Receive work durability uncertain:')) {
          // A full close/sync could not be established. Preserve the ambiguous
          // work for inspection rather than deleting or publishing it.
          queue.markWritten();
          emitFailed(e, recoveredPath: target.recoverablePath);
        } else {
          emitFailed(e);
          // Only this exact recoverable mismatch leaves a pending token.
          // Exhausted attempts must release their storage and work lease.
          if (error != 'Checksum mismatch') {
            await queue.discardIncomplete();
          }
        }
        return;
      }

      // Stream success means the exact attempt has the Rust publication grant.
      // This copy is irrevocably committed to publication even if the user
      // cancels, the sender disconnects, or the active UI is replaced.
      queue.markWritten();
      final FilePublicationResult publication;
      ClipboardRetention? clipboard;
      if (config.clipboardFiles) {
        final committed = await publishClipboardFile(
          target: target,
          batchId: config.localBatchId,
          destinationDirectory: config.destinationDirectory,
        );
        publication = committed.result;
        clipboard = committed.clipboard;
      } else {
        publication = await publish(
          target: target,
          destinationDirectory: config.destinationDirectory,
          fileName: desiredName,
          shouldSaveToGallery: shouldSaveToGallery,
          isImage: isImage,
          createdDirectories: session.createdDirectories,
        );
      }
      final filePath = publication.path;
      final savedToGallery = publication.savedToGallery;
      final publicationFailure = publication.error;
      if (publicationFailure == null) {
        _logger.info('Published a received file');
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
              localBatchId: session.config.localBatchId,
              sessionId: sessionId,
              fileId: fileId,
              path: filePath,
              savedToGallery: savedToGallery,
              error: null,
              receipt: HttpServerPublicationReceipt(
                clipboard: clipboard,
                localBatchId: config.localBatchId,
                senderAlias: config.senderAlias,
                fileName: target.documentName ?? desiredName,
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
          _logger.warning('Publication acknowledgement no longer applies', e, st);
        }
      }
    } finally {
      queue.releaseCompletedWork();
    }
  }
}

// Only the native stream's short-read diagnostics qualify. Preserve oversized
// bodies and writer, checksum or publication errors even on a later cancel.
bool _interruptedBody(String message, int expected) {
  if (message == 'Upload aborted') return true;
  final prefix = 'Expected $expected bytes, received ';
  if (!message.startsWith(prefix)) return false;
  final received = int.tryParse(message.substring(prefix.length));
  return received != null && received >= 0 && received < expected;
}
