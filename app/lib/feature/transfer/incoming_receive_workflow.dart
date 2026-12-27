import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/transfer/clipboard_sync.dart';
import 'package:localsend_app/feature/transfer/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/server_session_owner.dart';
import 'package:localsend_app/feature/transfer/transfer_history_recorder.dart';
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/feature/transfer/transfer_progress_reporter.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/storage_permission.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uuid/uuid.dart';

final _logger = Logger('ReceiveController');

/// Explicit application inputs and effects; never a global Ref or a generic
/// application state locator. Each operation has one semantic owner.
class IncomingReceiveDependencies {
  const IncomingReceiveDependencies({
    required this.settings,
    required this.androidSdkInt,
    required this.isTv,
    required this.isFavorite,
    required this.nickname,
    required this.clipboard,
    required this.trackClipboard,
    required this.nextFolder,
    required this.beginBatch,
    required this.seedSelection,
    required this.fileTransfer,
    required this.history,
    required this.progress,
    required this.notifications,
    required this.serverTransport,
    required this.peerTransport,
    required this.presentation,
    required this.revealWindow,
    required this.buildPrompt,
  });

  final SettingsState Function() settings;
  final int? Function() androidSdkInt;
  final bool Function() isTv;
  final bool Function(String fingerprint) isFavorite;
  final String? Function(String? fingerprint) nickname;
  final ClipboardSync Function() clipboard;
  final void Function(ClipboardRetention receipt) trackClipboard;
  final NextReceiveFolder Function() nextFolder;
  final void Function(String sessionId, String localBatchId) beginBatch;
  final void Function(List<FileDto> files) seedSelection;
  final FileTransferNotifier Function() fileTransfer;
  final TransferHistoryRecorder Function() history;
  final TransferProgressReporter Function() progress;
  final TransferNotifications Function() notifications;
  final ServerTransport Function() serverTransport;
  final PeerTransport Function() peerTransport;
  final TransferPresentation Function() presentation;
  final Future<void> Function() revealWindow;
  final ViewProvider<ReceivePageVm> Function(
    String sessionId,
    String? message,
    bool Function() inWorkspace,
    bool Function() isCurrentGeneration,
    ReceiveFolderOverride? folder,
  )
  buildPrompt;
}

/// Handles incoming transfer workflow and exact pending prepare identity.
/// The session owner alone applies semantic state transitions; native
/// publication/storage remains in the server isolate.
class IncomingReceiveWorkflow {
  final ReceiveSessionOwner _owner;
  final IncomingReceiveDependencies _deps;

  final Future<String> Function() resolveCacheDirectory;
  final Future<String> Function() resolveDestinationDirectory;
  String? _pendingPrepareId;
  int _prepareEpoch = 0;
  int _viewEpoch = 0;
  bool _hasReceiveGeneration = false;
  String? _activeLocalBatchId;

  IncomingReceiveWorkflow({
    required this._owner,
    required this._deps,
    this.resolveCacheDirectory = getCacheDirectory,
    this.resolveDestinationDirectory = getDefaultDestinationDirectory,
  });

  bool get hasPendingPrepare => _pendingPrepareId != null;

  bool _isPending(String sessionId, [int? epoch]) => _pendingPrepareId == sessionId && _owner.running && (epoch == null || epoch == _prepareEpoch);

  bool _isWaiting(String sessionId, [int? epoch]) {
    final session = _owner.receiveSession;
    return _isPending(sessionId, epoch) && session?.sessionId == sessionId && session?.status == SessionStatus.waiting;
  }

  void _invalidatePendingDecision() {
    _pendingPrepareId = null;
    _prepareEpoch++;
  }

  void invalidatePendingPrepare() {
    _invalidatePendingDecision();
    _viewEpoch++;
    _activeLocalBatchId = null;
  }

  TransferPresentation get _presentation => _deps.presentation();

  bool get _inWorkspace =>
      !_owner.webUpload && (checkPlatformIsDesktop() || (checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !_deps.isTv()));

  void _rejectPrepare(String sessionId) {
    try {
      _deps.serverTransport().decideUpload(sessionId, null);
    } catch (error, stack) {
      _logger.warning('Could not reject the receive request', error, stack);
    }
  }

  /// A sender requests to upload files.
  /// The Rust server already checked the PIN and enforces that only one
  /// session can be active at a time.
  Future<void> onPrepareUpload(HttpServerPrepareUploadEvent event) async {
    // Native ingress must preserve the same canonical file identity. Defend
    // the application boundary too: malformed events cannot replace a valid
    // existing UI session or consume its one-shot destination.
    if (event.files.isEmpty || event.files.entries.any((entry) => entry.key.trim().isEmpty || entry.key != entry.value.id)) {
      _logger.warning('Rejecting prepare event with inconsistent file identity');
      _rejectPrepare(event.sessionId);
      return;
    }
    final previous = _owner.receiveSession;
    if (previous != null) {
      // The Rust server is the authority on the single-session invariant:
      // a new request means the old session is over (e.g. finished but still
      // displayed, or aborted while waiting).
      closeSession(previous.sessionId);
    }

    final sessionId = event.sessionId;
    _pendingPrepareId = sessionId;
    final epoch = ++_prepareEpoch;
    final viewEpoch = ++_viewEpoch;
    _hasReceiveGeneration = true;
    _activeLocalBatchId = null;
    final settings = _deps.settings();
    final files = event.files;
    final message = extractMessagePreview(files.values);

    // Anonymous requests can be accepted manually, but never inherit a
    // nickname, one-shot folder or automatic acceptance from a body claim.
    final senderFingerprint = event.senderFingerprint;
    final localId = const Uuid().v4();
    final syncClipboard =
        !_owner.webUpload &&
        files.isNotEmpty &&
        files.values.first.metadata?.kazeClipboard == true &&
        _deps.clipboard().accepts(senderFingerprint, files.values);
    final String? nextFolder;
    final String destinationDir;
    final String cacheDir;
    if (message != null) {
      // A complete preview needs no writable folder, grant or file picker.
      // The sender is waiting only for the native acknowledgement.
      cacheDir = '';
      nextFolder = null;
      destinationDir = '';
    } else {
      try {
        if (syncClipboard && files.values.any((file) => !ClipboardSync.canReserveFile(file.fileName))) {
          _invalidatePendingDecision();
          _rejectPrepare(sessionId);
          _presentation.showInvalidReceiveSelection();
          return;
        }
        cacheDir = await resolveCacheDirectory();
        if (!_isPending(sessionId, epoch)) return;
        if (syncClipboard) {
          nextFolder = null;
          destinationDir = await _deps.clipboard().host.reserve(localId);
          if (!_isPending(sessionId, epoch)) return;
          if (!_deps.clipboard().accepts(senderFingerprint, files.values)) {
            _pendingPrepareId = null;
            _rejectPrepare(sessionId);
            return;
          }
        } else {
          nextFolder = _deps.nextFolder().forRequest(
            sessionId: sessionId,
            files: files.values,
            senderFingerprint: senderFingerprint,
          );
          destinationDir = nextFolder ?? settings.destination ?? await resolveDestinationDirectory();
        }
      } catch (error, stackTrace) {
        if (!_isPending(sessionId, epoch)) return;
        _pendingPrepareId = null;
        _logger.warning('Cannot resolve the receive folder', error, stackTrace);
        _rejectPrepare(sessionId);
        if (epoch == _prepareEpoch) _presentation.showReceiveDestinationError();
        return;
      }
    }
    if (!_isPending(sessionId, epoch)) return;
    final senderFavorite = senderFingerprint != null && _deps.isFavorite(senderFingerprint);

    _logger.info('Received an offer for ${files.length} items');

    _owner.beginReceive(
      ReceiveSessionState(
        sessionId: sessionId,
        attemptId: localId,
        syncClipboard: syncClipboard,
        status: SessionStatus.waiting,
        sender: event.info.copyWith(fingerprint: senderFingerprint ?? ''),
        senderAlias: _deps.nickname(senderFingerprint) ?? event.info.alias,
        files: {
          for (final file in files.values)
            file.id: ReceivingFile(
              file: file,
              token: null,
              desiredName: null,
              path: null,
              savedToGallery: false,
              errorMessage: null,
            ),
        },
        startTime: null,
        endTime: null,
        destinationDirectory: destinationDir,
        cacheDirectory: cacheDir,
        saveToGallery: !syncClipboard && checkPlatformWithGallery() && settings.saveToGallery && files.values.every((f) => !f.fileName.contains('/')),
        createdDirectories: {},
      ),
    );

    if (!_isWaiting(sessionId, epoch)) return;
    if (message != null) {
      final config = _buildReceiveConfig(_owner.receiveSession!, const {});
      _activeLocalBatchId = config.localBatchId;
      _confirmReceive(config, epoch);
      return;
    }
    _deps.fileTransfer().beginReceive(sessionId: sessionId, fileIds: files.keys);

    final canAutoAccept =
        _owner.receiveSession?.isMessageRequest == false &&
        (syncClipboard ||
            settings.quickSave ||
            (settings.quickSaveFromFavorites && senderFavorite) ||
            (_owner.webUpload && settings.receiveViaLinkAutoAccept)) &&
        !files.values.any((file) => ReceivedContent.needsReview(file.fileName, file.fileType));

    if (canAutoAccept) {
      if (!_inWorkspace) {
        _presentation.showQuickReceiveProgress(sessionId);
      }

      // accept all files
      await acceptFileRequest(sessionId, {for (final f in files.values) f.id: f.fileName});
      return;
    }

    if (checkPlatformHasTray()) await _deps.revealWindow();

    if (!_isWaiting(sessionId, epoch)) return;
    final receiveProvider = _deps.buildPrompt(
      sessionId,
      null,
      () => _inWorkspace,
      () => _viewEpoch == viewEpoch,
      nextFolder == null ? null : (path: nextFolder, restore: () => _restoreDefaultFolder(sessionId, epoch, destinationDir)),
    );
    _deps.seedSelection(files.values.toList());

    if (!_presentation.showReceivePrompt(receiveProvider, inWorkspace: _inWorkspace)) {
      declineFileRequest(sessionId);
    }
  }

  bool _retiredBatch(String? batchId) => _hasReceiveGeneration && batchId != null && batchId != _activeLocalBatchId;

  void _cancelOrphanUpload(String sessionId) {
    try {
      _deps.serverTransport().cancelReceive(sessionId);
    } catch (error, stack) {
      _logger.warning('Could not stop an orphaned upload', error, stack);
    }
  }

  /// An accepted file started being uploaded.
  /// The server isolate receives and saves the file on its own
  /// ([HttpServerReceiveConfig] was sent with the accept decision);
  /// only the session state is updated here.
  void onFileUpload(HttpServerFileUploadEvent event) {
    if (_retiredBatch(event.localBatchId)) {
      // A stale file event with a reused session ID must not cancel or
      // mutate the new accepted batch.
      _logger.warning('Ignoring upload event for a retired local batch');
      return;
    }
    final receiveState = _owner.receiveSession;
    const allowedStates = {SessionStatus.sending, SessionStatus.finishedWithErrors};
    if (receiveState == null || receiveState.sessionId != event.sessionId || !allowedStates.contains(receiveState.status)) {
      _logger.warning('Rejecting an upload without an active session');
      // Fail the upload (and any further ones) by cancelling the session on the Rust side.
      _cancelOrphanUpload(event.sessionId);
      return;
    }

    final fileId = event.fileId;
    final receivingFile = receiveState.files[fileId];
    if (receivingFile == null || receivingFile.desiredName == null) {
      _logger.warning('Unknown file in receive session');
      _cancelOrphanUpload(event.sessionId);
      return;
    }

    // The first authenticated upload proves that Rust committed the prepare
    // and the sender received its tokens. Do not consume the one-shot folder
    // earlier: an aborted/stale acceptance or lost response has no transfer.
    // Choosing another folder since prepare resets that provider's pending ID.
    if (event.localBatchId case final localBatchId?) {
      if (!receiveState.syncClipboard) {
        _deps.nextFolder().consumeForRequest(sessionId: receiveState.sessionId, directory: receiveState.destinationDirectory);
      }
      _deps.beginBatch(event.sessionId, localBatchId);
    }

    _deps.fileTransfer().beginFile(sessionId: event.sessionId, fileId: fileId, size: receivingFile.file.size);
    // A failed final file stops the service. Reacquire it only when the
    // authenticated sender actually starts another attempt for this batch.
    if (receiveState.status == SessionStatus.finishedWithErrors) {
      _deps.notifications().start(sessionId: event.sessionId, receiving: true);
    }
    if (receiveState.startTime == null || receiveState.status != SessionStatus.sending) {
      _owner.markFileStarted(receiveState, DateTime.now().millisecondsSinceEpoch);
    }
  }

  /// The receive progress of a file reported by the server isolate.
  void onFileUploadProgress(HttpServerFileUploadProgressEvent event) {
    if (_retiredBatch(event.localBatchId)) return;
    final receiveState = _owner.receiveSession;
    if (receiveState == null ||
        receiveState.sessionId != event.sessionId ||
        receiveState.status != SessionStatus.sending ||
        receiveState.files[event.fileId]?.desiredName == null ||
        !event.progress.isFinite ||
        event.progress < 0 ||
        event.progress > 1) {
      return;
    }

    _deps.fileTransfer().setProgress(
      sessionId: event.sessionId,
      fileId: event.fileId,
      progress: event.progress,
    );

    _deps.progress().reportReceive(receiveState);
  }

  /// A file has been received completely (or failed) by the server isolate.
  Future<void> onFileUploadResult(HttpServerFileUploadResultEvent event) async {
    var history = ReceivedFileHistory.fromReceipt(event);
    final retained = event.receipt?.clipboard;
    if (history != null && retained != null) _deps.trackClipboard(retained);
    if (_retiredBatch(event.localBatchId)) {
      if (history != null) await _deps.history().recordRetiredPublication(history);
      return;
    }

    try {
      final receiveState = _owner.receiveSession;
      const allowedStates = {SessionStatus.sending, SessionStatus.finishedWithErrors};
      if (receiveState == null || receiveState.sessionId != event.sessionId || !allowedStates.contains(receiveState.status)) {
        return;
      }

      final fileId = event.fileId;
      final receivingFile = receiveState.files[fileId];
      if (receivingFile == null || receivingFile.desiredName == null) {
        _logger.warning('Unknown file in receive session');
        return;
      }

      final fileType = receivingFile.file.fileType;
      final receipt = event.receipt;
      final fileName = receipt != null && receipt.localBatchId == receiveState.batchId ? receipt.fileName : receivingFile.desiredName!;
      final filePath = event.path;
      final error = event.error;

      if (event.cancelled) {
        _deps.fileTransfer().setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.canceled);
        // An explicit cancellation is not a failed file or a completed transfer.
        // The matching terminal cancellation event closes the active session.
        return;
      }
      if (error == null) {
        _deps.fileTransfer()
          ..setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.finished)
          ..setProgress(sessionId: event.sessionId, fileId: fileId, progress: 1);
        _owner.recordFileResult(
          event.sessionId,
          fileId: fileId,
          path: filePath,
          publishedName: fileName,
          clipboardReceiptId: event.receipt?.localBatchId == receiveState.batchId && retained?.path == filePath ? retained?.id : null,
          savedToGallery: event.savedToGallery,
          errorMessage: null,
        );

        // Compatibility for synthetic/legacy events without the new receipt.
        history ??= ReceivedFileHistory.fromAcceptedLegacyEvent(event, receiveState, receivingFile);
      } else {
        _deps.fileTransfer().setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.failed);
        _owner.recordFileResult(event.sessionId, fileId: fileId, path: null, savedToGallery: false, errorMessage: error);
      }

      final session = _owner.receiveSession;
      if (session == null || session.sessionId != event.sessionId) {
        return;
      }

      _deps.progress().reportReceive(session);

      final statuses = _deps.fileTransfer().getStatuses(session.sessionId);
      if (allowedStates.contains(session.status) && statuses.isFinishedOrError && !statuses.contains(FileStatus.canceled)) {
        // The transfer is over, the process no longer needs to be kept alive for it.
        _deps.notifications().stop(session.sessionId);

        final hasError = statuses.any((status) => status == FileStatus.failed);
        _owner.finishReceive(
          session.sessionId,
          status: hasError ? SessionStatus.finishedWithErrors : SessionStatus.finished,
          endTime: DateTime.now().millisecondsSinceEpoch,
        );
        if (hasError) unawaited(_deps.history().recordUnreceived(session, ReceiveOutcome.failed));
        final settings = _deps.settings();
        // Only auto-close fully successful sessions: a failed file may still be
        // retried by the sender (e.g. after a checksum mismatch), which requires
        // the session to stay open.
        bool quickSave = settings.quickSave && !hasError && _owner.receiveSession?.isMessageRequest != true;
        final quickSaveFromFavorites = settings.quickSaveFromFavorites && !hasError && _owner.receiveSession?.isMessageRequest != true;
        if (quickSaveFromFavorites && session.sender.fingerprint.isNotEmpty) {
          final bool isFavorite = _deps.isFavorite(session.sender.fingerprint);
          if (isFavorite) {
            quickSave = true;
          }
        }
        final terminal = _owner.receiveSession;
        final completionEpoch = _viewEpoch;
        if (!hasError && terminal != null && terminal.syncClipboard) {
          unawaited(_deliverClipboardFiles(terminal));
        } else if (quickSave && terminal != null) {
          // Only the same terminal generation can close its own route after
          // the response. Another receive may reuse the session ID meanwhile.
          Future.delayed(Duration.zero, () {
            if (_viewEpoch != completionEpoch || !identical(_owner.receiveSession, terminal)) return;
            final inline = _inWorkspace;
            closeSession(session.sessionId);
            if (!inline) _logger.info('Closing session');
            _presentation.showReceiveCompletion(
              ReceiveCompletion(
                sessionId: session.sessionId,
                inline: inline,
                senderAlias: session.senderAlias,
                fileCount: session.files.length,
                destinationDirectory: session.destinationDirectory,
                filePath: filePath,
                fileName: fileName,
                fileType: fileType,
                savedToGallery: event.savedToGallery,
              ),
            );
          });
        }
        _logger.info('Received all files.');
      }
    } finally {
      // No UI mutation after awaiting persistence: another session may start
      // during a DB write. Failure to persist cannot undo a real publication
      // or cause a false failed transfer.
      if (history != null) await _deps.history().recordReceived(history);
    }
  }

  Future<void> _deliverClipboardFiles(ReceiveSessionState session) async {
    final receipts = <String, String>{
      for (final file in session.files.values)
        if (file case ReceivingFile(:final clipboardReceiptId?, :final path?)) clipboardReceiptId: path,
    };
    if (receipts.isEmpty || receipts.length != session.files.length) {
      _presentation.showClipboardUnavailable();
      return;
    }
    final result = await _deps.clipboard().files(session.sender.fingerprint, receipts);
    if (!identical(_owner.receiveSession, session)) return;
    if (result == ClipboardDelivery.unavailable) _presentation.showClipboardUnavailable();
    if (result == ClipboardDelivery.copied) closeSession(session.sessionId);
  }

  Future<void> _showDeliveredMessage(ReceiveSessionState session) async {
    final epoch = _viewEpoch;
    if (session.syncClipboard) {
      final result = await _deps.clipboard().text(session.sender.fingerprint, session.message!);
      if (_viewEpoch != epoch || !identical(_owner.receiveSession, session)) return;
      if (result == ClipboardDelivery.copied) {
        closeSession(session.sessionId);
        return;
      }
      if (result == ClipboardDelivery.unavailable) _presentation.showClipboardUnavailable();
    }
    if (checkPlatformHasTray()) await _deps.revealWindow();
    if (_viewEpoch != epoch || !identical(_owner.receiveSession, session)) return;
    final prompt = _deps.buildPrompt(session.sessionId, session.message, () => _inWorkspace, () => _viewEpoch == epoch, null);
    if (!_presentation.showReceivePrompt(prompt, inWorkspace: _inWorkspace) && _viewEpoch == epoch) closeSession(session.sessionId);
  }

  /// An upload session ended on the Rust server.
  void onSessionEnd(HttpServerSessionEndEvent event) {
    final receiveSession = _owner.receiveSession;
    if (event.inlineReceipt case final receipt?) {
      if (event.reason != ServerSessionEndReason.finished || event.localBatchId == null) return;
      if (receiveSession == null || !_isWaiting(event.sessionId) || event.localBatchId != _activeLocalBatchId) {
        unawaited(_deps.history().recordDeliveredMessage(event, includePreview: false));
        return;
      }
      if (receiveSession.message != receipt.message) return;
      _invalidatePendingDecision();
      _owner.finishReceive(event.sessionId, status: SessionStatus.finished, endTime: DateTime.now().millisecondsSinceEpoch);
      final delivered = _owner.receiveSession;
      final current = delivered != null && delivered.attemptId == receiveSession.attemptId;
      unawaited(_deps.history().recordDeliveredMessage(event, includePreview: current));
      if (current) unawaited(_showDeliveredMessage(delivered));
      return;
    }
    if (_retiredBatch(event.localBatchId)) return;
    if (event.reason == ServerSessionEndReason.expired && _pendingPrepareId == event.sessionId) {
      // Expiry can occur before destination lookup even finishes, or while
      // an Android permission request still owns the pending decision.
      _invalidatePendingDecision();
      if (receiveSession == null || receiveSession.sessionId != event.sessionId) return;
      if (receiveSession.message != null) {
        closeSession(event.sessionId, outcome: ReceiveOutcome.expired);
        return;
      }
      const error = 'Receive request expired while waiting for a decision';
      if (receiveSession.status == SessionStatus.waiting) {
        unawaited(_deps.history().recordUnreceived(receiveSession, ReceiveOutcome.expired));
        _presentation.closeReceiveOptions(event.sessionId);
        final ids = receiveSession.files.keys.toSet();
        _deps.fileTransfer().setStatuses(
          sessionId: event.sessionId,
          statuses: {for (final id in ids) id: FileStatus.failed},
        );
        _owner.finishUnreportedFiles(receiveSession, ids, error, DateTime.now().millisecondsSinceEpoch);
      } else {
        _finishUnreportedFiles(receiveSession, error, ReceiveOutcome.expired);
      }
      return;
    }
    if (receiveSession == null || receiveSession.sessionId != event.sessionId) {
      return;
    }

    switch (event.reason) {
      case ServerSessionEndReason.finished:
        // Normal file results are delivered before publication ack. Guard
        // against a lost/late result after a bounded publication timeout:
        // end any outstanding UI state instead of leaving a frozen transfer.
        _finishUnreportedFiles(receiveSession, 'Upload ended without a publication result', ReceiveOutcome.failed);
      case ServerSessionEndReason.expired:
        _finishUnreportedFiles(receiveSession, 'Upload session expired while waiting for a file', ReceiveOutcome.expired);
      case ServerSessionEndReason.cancelled:
        _cancelBySender(event.interruptedFileIds);
    }
  }

  void _finishUnreportedFiles(ReceiveSessionState session, String error, ReceiveOutcome outcome) {
    if (session.status != SessionStatus.sending && session.status != SessionStatus.finishedWithErrors) return;
    final transfer = _deps.fileTransfer();
    final unfinished = {
      for (final file in session.files.values)
        if (file.desiredName != null &&
            const {FileStatus.queue, FileStatus.sending}.contains(transfer.getStatus(sessionId: session.sessionId, fileId: file.file.id)))
          file.file.id,
    };
    if (unfinished.isEmpty) return;
    unawaited(_deps.history().recordUnreceived(session, outcome));
    transfer.setStatuses(sessionId: session.sessionId, statuses: {for (final id in unfinished) id: FileStatus.failed});
    _deps.notifications().stop(session.sessionId);
    _owner.finishUnreportedFiles(session, unfinished, error, DateTime.now().millisecondsSinceEpoch);
  }

  /// The sender aborted the request while the user was still deciding.
  void onPrepareUploadAborted(HttpServerPrepareUploadAbortedEvent event) {
    if (_pendingPrepareId == event.sessionId) _invalidatePendingDecision();
    final receiveSession = _owner.receiveSession;
    if (receiveSession == null ||
        receiveSession.sessionId != event.sessionId ||
        !const {SessionStatus.waiting, SessionStatus.sending}.contains(receiveSession.status)) {
      return;
    }

    if (receiveSession.message != null) {
      closeSession(event.sessionId, outcome: ReceiveOutcome.canceledBySender);
      return;
    }
    _cancelBySender();
  }

  /// Accepts the file request with the given [fileNameMap] (file id -> desired file name).
  Future<void> acceptFileRequest(String sessionId, Map<String, String> fileNameMap) async {
    final epoch = _prepareEpoch;
    final session = _owner.receiveSession;
    if (session == null || !_isWaiting(sessionId) || session.message != null) {
      return;
    }

    if (!isValidReceiveSelection(offeredIds: session.files.keys, selection: fileNameMap, inline: false)) {
      // Interactive prompts preflight and permit reselection. A malformed
      // decision reaching this boundary has no reliable pending UI: reject
      // exactly this request rather than leave its slot waiting or report
      // ordinary empty acceptance as a completed inline transfer.
      _logger.warning('Rejecting invalid receive selection');
      _rejectPrepare(sessionId);
      if (!_isWaiting(sessionId, epoch)) return;
      closeSession(sessionId, outcome: ReceiveOutcome.failed);
      _presentation.showInvalidReceiveSelection();
      return;
    }
    _owner.acceptReceive(sessionId, fileNameMap);

    _deps.fileTransfer().setStatuses(
      sessionId: session.sessionId,
      statuses: {
        for (final file in session.files.values) file.file.id: fileNameMap.containsKey(file.file.id) ? FileStatus.queue : FileStatus.skipped,
      },
    );

    // Only legacy shared paths require the storage permission. MediaStore owns
    // new rows and document trees already carry the user's write grant.
    final androidSdkInt = _deps.androidSdkInt();
    if (!session.syncClipboard && checkPlatform([TargetPlatform.android]) && androidSdkInt != null && androidSdkInt < 29) {
      try {
        final result = await requestLegacyStoragePermission();
        _logger.info('storage permission: $result');
      } catch (e) {
        _logger.warning('Could not request storage permission', e);
      }
    }

    // Keep the process alive for the whole transfer. Started here because:
    // - the app is still in the foreground, and Android 12+ rejects starting a foreground service
    //   from the background,
    // - the service may ask for the notification permission, which Android cancels when it overlaps
    //   with the storage permission requests above.
    // From here on, the server isolate receives all accepted files on its own
    // and reports back via upload progress/result events.
    final updatedSession = _owner.receiveSession;
    if (updatedSession == null ||
        !_isPending(sessionId, epoch) ||
        updatedSession.sessionId != sessionId ||
        updatedSession.status != SessionStatus.sending) {
      return;
    }
    _deps.notifications().start(sessionId: sessionId, receiving: true);
    if (!_isPending(sessionId, epoch)) return;
    final config = _buildReceiveConfig(updatedSession, fileNameMap);
    _activeLocalBatchId = config.localBatchId;
    _confirmReceive(config, epoch);
    if (_isPending(sessionId, epoch)) _pendingPrepareId = null;
  }

  void _confirmReceive(HttpServerReceiveConfig config, int epoch) {
    final id = config.sessionId;
    try {
      _deps.serverTransport().decideUpload(id, config);
    } catch (error, stack) {
      _logger.warning('Could not confirm receipt with the server', error, stack);
      if (!_isPending(id, epoch)) return;
      _rejectPrepare(id);
      if (!_isPending(id, epoch)) return;
      closeSession(id, outcome: ReceiveOutcome.failed);
      _presentation.showReceiveConfirmationFailure();
    }
  }

  HttpServerReceiveConfig _buildReceiveConfig(ReceiveSessionState session, Map<String, String> fileNameMap) {
    return HttpServerReceiveConfig(
      sessionId: session.sessionId,
      localBatchId: session.batchId,
      senderAlias: session.senderAlias,
      inlineMessage: session.message,
      clipboardFiles: session.syncClipboard && session.message == null,
      fileNameMap: fileNameMap,
      destinationDirectory: session.destinationDirectory,
      cacheDirectory: session.cacheDirectory,
      saveToGallery: session.saveToGallery,
      androidSdkInt: _deps.androidSdkInt(),
    );
  }

  void declineFileRequest(String sessionId) {
    final session = _owner.receiveSession;
    if (session == null || !_isWaiting(sessionId)) {
      return;
    }

    final epoch = _prepareEpoch;
    _rejectPrepare(sessionId);
    if (_isWaiting(sessionId, epoch)) closeSession(sessionId, outcome: ReceiveOutcome.declined);
  }

  Future<void> _restoreDefaultFolder(String sessionId, int epoch, String expected) async {
    bool ownsOffer() => _isWaiting(sessionId, epoch) && _owner.receiveSession?.destinationDirectory == expected;
    if (!ownsOffer()) return;
    final String directory;
    try {
      directory = _deps.settings().destination ?? await resolveDestinationDirectory();
    } catch (error, stackTrace) {
      if (!ownsOffer()) return;
      _logger.warning('Cannot restore the receive folder', error, stackTrace);
      _presentation.showReceiveDestinationError();
      return;
    }
    if (!ownsOffer()) return;
    _owner.selectDestination(sessionId, directory);
    if (_isWaiting(sessionId, epoch)) {
      _deps.nextFolder().consumeForRequest(sessionId: sessionId, directory: expected);
    }
  }

  /// Updates the destination directory for the current session.
  void setSessionDestinationDir(String sessionId, String destinationDirectory) {
    if (!_isWaiting(sessionId)) return;
    _owner.selectDestination(sessionId, destinationDirectory);
  }

  /// Updates the "saveToGallery" setting for the current session.
  void setSessionSaveToGallery(String sessionId, bool saveToGallery) {
    if (!_isWaiting(sessionId)) return;
    _owner.selectGallery(sessionId, saveToGallery);
  }

  /// In addition to [closeSession], this method also
  /// - cancels the session on the Rust server so that further uploads fail
  /// - notifies the sender that the session has been canceled
  Future<void> cancelSession(String sessionId) async {
    final session = _owner.receiveSession;
    if (session == null || session.sessionId != sessionId) return;

    // Reject further uploads for this exact receive, but local state/notice
    // retirement and reverse cancel are independent of a closed connector.
    try {
      _deps.serverTransport().cancelReceive(sessionId);
    } catch (e) {
      _logger.warning('Failed to cancel receive transport', e);
    } finally {
      closeSession(sessionId, outcome: ReceiveOutcome.canceledByReceiver);
    }
    try {
      await _deps.peerTransport().pinnedTo(session.sender).cancel(sessionId);
    } catch (e) {
      _logger.warning('Failed to notify sender', e);
    }
  }

  void closeSession(String sessionId, {ReceiveOutcome outcome = ReceiveOutcome.interrupted}) {
    final session = _owner.receiveSession;
    if (session == null || session.sessionId != sessionId) return;
    if (session.status == SessionStatus.waiting || session.status == SessionStatus.sending) {
      unawaited(_deps.history().recordUnreceived(session, outcome));
    }
    invalidatePendingPrepare();
    _deps.notifications().stop(sessionId);

    _owner.clearReceive(sessionId);
    _deps.fileTransfer().removeSession(sessionId);
  }

  void _cancelBySender([Set<String> interrupted = const {}]) {
    final receiveSession = _owner.receiveSession;
    if (receiveSession == null || receiveSession.status == SessionStatus.finished) return;

    final id = receiveSession.sessionId;
    final transfer = _deps.fileTransfer();
    final canceled = <String, FileStatus>{};
    final clearErrorsFor = <String>{};
    for (final file in receiveSession.files.values) {
      if (file.desiredName == null) continue;
      final fileId = file.file.id;
      final status = transfer.getStatus(sessionId: id, fileId: fileId);
      if (status == FileStatus.queue || status == FileStatus.sending || (status == FileStatus.failed && interrupted.contains(fileId))) {
        canceled[fileId] = FileStatus.canceled;
        if (file.errorMessage != null) clearErrorsFor.add(fileId);
      }
    }
    if (canceled.isEmpty && receiveSession.status == SessionStatus.finishedWithErrors) return;
    unawaited(_deps.history().recordUnreceived(receiveSession, ReceiveOutcome.canceledBySender));
    _deps.notifications().stop(id);
    if (canceled.isNotEmpty) transfer.setStatuses(sessionId: id, statuses: canceled);

    if (receiveSession.status == SessionStatus.waiting) {
      // received cancel during accept/decline
      // pop just in case if user is in [ReceiveOptionsPage]
      _deps.presentation().closeReceiveOptions(receiveSession.sessionId);
    }

    _owner.finishReceive(
      id,
      status: SessionStatus.canceledBySender,
      endTime: DateTime.now().millisecondsSinceEpoch,
      clearErrorsFor: clearErrorsFor,
    );
  }
}
