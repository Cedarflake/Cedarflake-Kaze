// Modified by Cedarflake for Kaze: track the sessions started by an Android share.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/history/domain/outgoing_history_generation.dart';
import 'package:localsend_app/feature/transfer/application/outgoing_sessions.dart';
import 'package:localsend_app/feature/transfer/application/remote_send_retirement.dart';
import 'package:localsend_app/feature/transfer/application/send_negotiation.dart';
import 'package:localsend_app/feature/transfer/application/send_offer.dart';
import 'package:localsend_app/feature/transfer/application/upload_attempt.dart';
import 'package:localsend_app/feature/transfer/domain/prepare_upload_outcome.dart';
import 'package:localsend_app/feature/transfer/domain/send_result.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/upload_watchdog.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/upload_events.dart';
import 'package:localsend_isolates/util/sleep.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();
final _logger = Logger('Send');

final sendProvider = NotifierProvider<SendNotifier, Map<String, SendSessionState>>((ref) {
  return SendNotifier();
});

final outgoingSessionsProvider = Provider<OutgoingSessions>((ref) {
  final sender = ref.notifier(sendProvider);
  return sender;
});

class SendNotifier extends Notifier<Map<String, SendSessionState>> implements OutgoingSessions {
  SendNotifier({
    this.uploadIdleTimeout = const Duration(seconds: 90),
    this.uploadPublicationTimeout = const Duration(minutes: 12),
    this.remoteRetirementTimeout = const Duration(seconds: 8),
  });

  // Explorer and paste can replace the draft while its previous batch is still in flight.
  final _drafts = <String, List<CrossFile>>{};
  final _historyBatches = <String, OutgoingHistoryBatch>{};
  final _retriedHistoryFiles = <String, Set<String>>{};
  final _cancelWaits = <String, void Function()>{};
  final Duration uploadIdleTimeout;
  final Duration uploadPublicationTimeout;
  final Duration remoteRetirementTimeout;
  late final _remoteRetirement = RemoteSendRetirement(
    cancelRemote: (peer, remoteId) => ref.read(httpProvider).pinnedTo(peer).cancel(remoteId),
    timeout: remoteRetirementTimeout,
  );

  /// Cancel tokens of the running checksum calculations.
  /// Session ID -> Cancel token
  final _hashCancelTokens = <String, TransferCancellation>{};

  late final _negotiation = SendNegotiation(
    retirement: _remoteRetirement,
    status: (id) => disposed ? null : state[id]?.status,
    reportOutbound: _reportOutbound,
    promptPin: (id, invalid) async {
      // Let the preceding route transition finish before presenting a PIN.
      await sleepAsync(500);
      if (disposed || state[id]?.status != SessionStatus.waiting) return null;
      return _presentation.promptSendPin(sessionId: id, showInvalidPin: invalid);
    },
    finish: _commitTerminal,
  );

  // A receiver can cancel just after accepting, before prepare-upload's
  // response has supplied its remote session ID to the sender.
  final _earlyReceiverCancels = <(String, String), DateTime>{};

  @override
  Map<String, SendSessionState> init() {
    return {};
  }

  /// The debug observer stringifies the state on every change,
  /// so large file maps must be summarized to keep transfers responsive in debug mode.
  @override
  String describeState(Map<String, SendSessionState> state) {
    if (state.values.every((session) => session.files.length <= 10)) {
      return state.toString();
    }
    return state.map((sessionId, session) {
      if (session.files.length <= 10) {
        return MapEntry(sessionId, session.toString());
      }
      return MapEntry(
        sessionId,
        session.copyWith(files: {}).toString().replaceFirst('files: {}', 'files: <${session.files.length} files>'),
      );
    }).toString();
  }

  TransferPresentation get _presentation => ref.read(transferPresentationProvider);

  bool get _inWorkspace => checkPlatformIsDesktop() || (checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !ref.read(tvProvider));

  @override
  bool syncsClipboard(Device target, List<CrossFile> files) =>
      files.isNotEmpty && files.first.fromClipboard && ref.notifier(clipboardPeersProvider).sync.shouldMark(target, files);

  // Platform reads can outlive a transfer. Let each recipient stop waiting
  // independently even when another recipient still needs the same check.
  Future<T?> _waitForLocal<T extends Object>(String sessionId, Future<T> Function() check) async {
    final canceled = Completer<T?>();
    void cancel() => canceled.complete(null);
    _cancelWaits[sessionId] = cancel;
    try {
      return await Future.any<T?>([check(), canceled.future]);
    } finally {
      if (identical(_cancelWaits[sessionId], cancel)) _cancelWaits.remove(sessionId);
    }
  }

  @override
  void dispose() {
    for (final cancel in _cancelWaits.values) {
      cancel();
    }
    _cancelWaits.clear();
    for (final batch in _historyBatches.values) {
      batch.retire();
    }
    _historyBatches.clear();
    super.dispose();
  }

  /// If [background] is true, then the session closes itself on success and no pages will be open
  /// If [background] is false, the workspace or a standalone page keeps the result visible until dismissed.
  @override
  Future<void> startSession({
    required Device target,
    required List<CrossFile> files,
    required bool background,
    ValueChanged<String>? onSessionCreated,
    ValueChanged<String>? onDelivered,
  }) async {
    if (disposed) return;
    final hasClipboardPaths = files.any((item) => item.fromClipboard && item.path != null);
    if (hasClipboardPaths && state.values.any((s) => s.status == SessionStatus.waiting && sameTransferPeer(s.target, target))) return;
    // Capture the user's choice and publish the waiting session before any source I/O.
    final clipboard = syncsClipboard(target, files);
    // Pinned to the device the user picked, so the request is not sent at all
    // if someone else answers on that address.
    final transport = ref.read(httpProvider);
    final client = transport.pinnedTo(target);
    final sessionId = _uuid.v4();
    final createChecksums = ref.read(settingsProvider).createChecksums;
    if (!background) _drafts[sessionId] = files;

    final staged = stageSendFiles(files, clipboard: clipboard);
    state = state.updateSession(
      sessionId: sessionId,
      state: (_) => SendSessionState(
        sessionId: sessionId,
        remoteSessionId: null,
        background: background,
        status: SessionStatus.waiting,
        target: target,
        files: staged,
        hashedFileCount: createChecksums ? 0 : staged.length,
        startTime: null,
        endTime: null,
        sendingTasks: [],
      ),
    );

    ref
        .notifier(fileTransferProvider)
        .setStatuses(
          sessionId: sessionId,
          statuses: {for (final id in staged.keys) id: FileStatus.queue},
        );

    ref.read(sourceReferencesProvider).retainSession(sessionId, files);
    onSessionCreated?.call(sessionId);
    if (!background && !_inWorkspace) {
      _presentation.showSendWaiting(sessionId);
    }

    bool waiting() => !disposed && state[sessionId]?.status == SessionStatus.waiting;
    if (!waiting()) return;
    if (hasClipboardPaths) {
      final valid = await _waitForLocal(sessionId, () => ref.notifier(clipboardPeersProvider).validate(files, active: waiting));
      if (valid == null || !waiting()) return;
      if (!valid) {
        _failMissingSource(sessionId);
        return;
      }
      if (clipboard && !_clipboardAllowed(target, files)) {
        cancelSession(sessionId);
        return;
      }
    }

    Map<String, String> hashes = const {};
    if (createChecksums) {
      final cancellation = _hashCancelTokens[sessionId] = transport.createCancellation();
      try {
        final result = await _waitForLocal(
          sessionId,
          () => hashSendFiles(
            files: staged.values,
            transport: transport,
            cancellation: cancellation,
            active: waiting,
            onProgress: (id, progress) => ref.notifier(fileTransferProvider).setProgress(sessionId: sessionId, fileId: id, progress: progress),
            onProcessed: (id) {
              ref.notifier(fileTransferProvider).setProgress(sessionId: sessionId, fileId: id, progress: 1);
              state = state.updateSession(
                sessionId: sessionId,
                state: (s) => s?.copyWith(hashedFileCount: s.hashedFileCount + 1),
              );
            },
          ),
        );
        if (result == null || !waiting()) return;
        hashes = result;
      } finally {
        _hashCancelTokens.remove(sessionId);
      }
    }

    final hashedState = state[sessionId]!;
    final requestState = hashedState.copyWith(
      files: hashedState.files.map(
        (id, sendingFile) => MapEntry(id, sendingFile.copyWith(file: sendingFile.file.withHash(hashes[id]))),
      ),
    );
    state = state.updateSession(
      sessionId: sessionId,
      state: (_) => requestState,
    );

    final originDevice = ref.read(deviceFullInfoProvider);
    final requestDto = PrepareOffer(
      sender: originDevice,
      files: {
        for (final entry in requestState.files.entries) entry.key: entry.value.file,
      },
    );

    // Starting another batch is an explicit abandonment of old failed
    // results to this exact peer, not of any active or other-peer batch.
    for (final old in state.values.toList()) {
      if (old.sessionId != sessionId && sameTransferPeer(old.target, target) && old.status == SessionStatus.finishedWithErrors) {
        _abandonTerminalRemote(old);
      }
    }
    return _negotiation.prepare(
      sessionId: sessionId,
      target: target,
      client: client,
      offer: requestDto,
      createCancellation: transport.createCancellation,
      authorize: () {
        if (!clipboard || _clipboardAllowed(target, files)) return true;
        cancelSession(sessionId);
        return false;
      },
      onResponse: (outcome) => _applyPrepareResponse(requestState, outcome, background: background, onDelivered: onDelivered),
    );
  }

  Future<void> _applyPrepareResponse(
    SendSessionState requestState,
    PrepareUploadOutcome outcome, {
    required bool background,
    required ValueChanged<String>? onDelivered,
  }) async {
    final sessionId = requestState.sessionId;
    final target = requestState.target;
    final Map<String, String> fileMap;
    final remoteSessionId = switch (outcome) {
      PreparedUpload(:final upload) => upload.sessionId,
      InvalidPrepareResponse(:final remoteSessionId) => remoteSessionId,
      _ => null,
    };
    if (remoteSessionId != null) {
      _pruneEarlyReceiverCancels();
      if (_earlyReceiverCancels.remove((target.ip!, remoteSessionId)) != null) {
        cancelSessionByReceiver(sessionId);
        return;
      }
      state = state.updateSession(
        sessionId: sessionId,
        state: (s) => s?.copyWith(remoteSessionId: remoteSessionId),
      );
    }

    switch (outcome) {
      case DeliveredInlineMessage(:final fileId):
        // The complete inline bytes arrived in the validated prepare offer.
        // 204 confirms only that message, not an ordinary file transfer.
        final progress = ref.notifier(fileTransferProvider);
        progress.setStatus(sessionId: sessionId, fileId: fileId, status: FileStatus.finished);
        progress.setProgress(sessionId: sessionId, fileId: fileId, progress: 1);
        final terminal = _commitTerminal(sessionId, SessionStatus.finished);
        if (terminal == null) return;
        if (checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !ref.read(tvProvider)) {
          unawaited(_rememberMobileDelivery(terminal.target));
        }
        if (!terminal.background && !_inWorkspace) _presentation.returnToSendHome(sessionId);
        onDelivered?.call(sessionId);
        closeSession(sessionId);
        return;
      case NoAcceptedUpload():
        _commitTerminal(sessionId, SessionStatus.declined);
        return;
      case InvalidPrepareResponse(:final reason, :final remoteSessionId):
        _logger.warning('Receiver returned an invalid prepare response: $reason');
        _commitTerminal(sessionId, SessionStatus.finishedWithErrors, issue: TransferIssue.unconfirmed);
        if (remoteSessionId != null) unawaited(_remoteRetirement.retire(localId: sessionId, peer: target, remoteId: remoteSessionId));
        return;
      case PreparedUpload(:final upload):
        fileMap = upload.files;
    }
    final sendingFiles = {
      for (final file in requestState.files.values)
        file.file.id: fileMap.containsKey(file.file.id) ? file.copyWith(token: fileMap[file.file.id]) : file,
    };

    // Recreate the transfer state: the hash progress is no longer needed and must not be
    // mistaken for upload progress, which starts at zero for every file.
    final transferNotifier = ref.notifier(fileTransferProvider);
    transferNotifier.removeSession(sessionId);
    transferNotifier.setStatuses(
      sessionId: sessionId,
      statuses: {for (final file in sendingFiles.values) file.file.id: file.token != null ? FileStatus.queue : FileStatus.skipped},
    );

    if (state[sessionId]?.background == false && !_inWorkspace) {
      // Keep the original start policy even if mode changed while a background
      // wait was opened for inspection.
      _presentation.showSendProgress(
        sessionId,
        background: background,
        onClosed: () {
          if (background) {
            // Backing out mid-transfer keeps the session running in background.
            setBackground(sessionId, true);
          }
        },
      );
    }

    state = state.updateSession(
      sessionId: sessionId,
      state: (s) => s?.copyWith(
        status: SessionStatus.sending,
        files: sendingFiles,
      ),
    );

    _startNotification(sessionId);
    if (await _sendLoop(sessionId, sendingFiles)) onDelivered?.call(sessionId);
  }

  // Start while the app is still in the foreground, including explicit retries.
  void _startNotification(String sessionId) {
    try {
      ref.read(transferNotificationsProvider).start(sessionId: sessionId, receiving: false);
    } catch (e, st) {
      _logger.warning('Could not start transfer notification', e, st);
    }
  }

  /// Tells the discovery whether [target] could be reached at the address it
  /// was dialed at: without an [error] the address is marked as working in
  /// the outgoing direction, with one — the reason — as failed.
  /// Does nothing for a device without an address (WebRTC only).
  void _reportOutbound(Device target, {String? error}) {
    final ip = target.ip;
    if (ip == null) {
      return;
    }

    try {
      ref
          .read(discoveryTransportProvider)
          .reportOutbound(
            fingerprint: target.fingerprint,
            channel: HttpChannel(host: ip, port: target.port, https: target.https),
            error: error,
          );
    } catch (e) {
      // Only diagnostics: must never fail the transfer.
      _logger.warning('Could not report the dialed address to the discovery', e);
    }
  }

  Future<bool> _sendLoop(String sessionId, Map<String, SendingFile> files) async {
    state = state.updateSession(
      sessionId: sessionId,
      state: (s) => s?.copyWith(startTime: DateTime.now().millisecondsSinceEpoch),
    );

    await _sendFiles(
      sessionId: sessionId,
      files: files.values.toList(),
    );

    return !disposed && _finish(sessionId: sessionId);
  }

  /// Commit the semantic result first, including a stable end timestamp.
  /// Capture history from the exact terminal session before any view can
  /// retire its live progress map. Receipt writing never drives transfer state.
  SendSessionState? _commitTerminal(String sessionId, SessionStatus status, {TransferIssue? issue}) {
    final current = state[sessionId];
    if (current == null || (current.status != SessionStatus.waiting && current.status != SessionStatus.sending)) return null;
    final progress = ref.notifier(fileTransferProvider);
    final unfinished = unfinishedFileResult(status);
    final changes = {
      if (unfinished != null)
        for (final id in current.files.keys)
          if (const {FileStatus.queue, FileStatus.sending}.contains(progress.getStatus(sessionId: sessionId, fileId: id))) id: unfinished,
    };
    final terminal = current.copyWith(
      status: status,
      endTime: _nextEndTime(current),
      issue: issue,
      files: unfinished == FileStatus.canceled
          ? current.files.map((id, file) => MapEntry(id, changes.containsKey(id) ? file.copyWith(errorMessage: null) : file))
          : current.files,
    );
    state = state.updateSession(sessionId: sessionId, state: (_) => terminal);
    if (changes.isNotEmpty) progress.setStatuses(sessionId: sessionId, statuses: changes);
    _recordTerminal(terminal);
    return terminal;
  }

  int _nextEndTime(SendSessionState current) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final previous = current.endTime;
    return previous != null && previous >= now ? previous + 1 : now;
  }

  void _recordTerminal(SendSessionState session) {
    final id = session.sessionId;
    if (disposed || state[id]?.attemptId != session.attemptId) return;
    final recorder = ref.read(outgoingHistoryProvider);
    final batch = _historyBatches.putIfAbsent(id, () => recorder.open(id));
    unawaited(recorder.record(batch, session, retryFileIds: _retriedHistoryFiles.remove(id) ?? const {}));
  }

  bool _finish({required String sessionId}) {
    final sessionState = state[sessionId];
    if (sessionState == null) return false;

    // The transfer is over, the process no longer needs to be kept alive for it.
    ref.read(transferNotificationsProvider).stop(sessionId);
    if (sessionState.status != SessionStatus.sending) {
      _logger.info('Transfer was canceled.');
      return false;
    }
    final progress = ref.read(fileTransferProvider);
    final result = uploadResult(sessionState.files.values.map((file) => progress.getStatus(sessionId: sessionId, fileId: file.file.id)));
    final hasError = result == SessionStatus.finishedWithErrors;
    final terminal = _commitTerminal(sessionId, result);
    if (terminal == null) return false;
    if (!hasError && checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !ref.read(tvProvider)) {
      unawaited(_rememberMobileDelivery(terminal.target));
    }
    if (!hasError && terminal.background) {
      // The terminal state and receipt already exist; the UI can now retire.
      closeSession(sessionId);
      _logger.info('Transfer finished and session removed.');
    } else {
      _logger.info(hasError ? 'Transfer finished with errors.' : 'Transfer finished successfully.');
    }
    return !hasError;
  }

  Future<void> _rememberMobileDelivery(Device target) async {
    try {
      await ref.notifier(desktopRecipientProvider).rememberDelivered(target);
    } catch (e, st) {
      // Remembering a peer must not invalidate a completed transfer.
      _logger.warning('Could not remember the last mobile recipient', e, st);
    }
  }

  /// The original worker owns all file statuses until the whole batch settles.
  @override
  Future<void> retryFile({required String sessionId, required SendingFile file}) async {
    final current = state[sessionId];
    if (current == null) return;
    final id = file.file.id;
    final progress = ref.notifier(fileTransferProvider);
    final status = progress.getStatus(sessionId: sessionId, fileId: id);
    if (!identical(current.retryableFile(id, status), file)) return;

    if (file.file.metadata?.kazeClipboard == true && !_clipboardAllowed(current.target, [?file.clipboardSource])) return;

    final attempt = current.copyWith(
      attemptId: _uuid.v4(),
      status: SessionStatus.sending,
      issue: null,
      files: {...current.files, id: file.copyWith(errorMessage: null)},
    );
    _retriedHistoryFiles.putIfAbsent(sessionId, () => {}).add(id);
    state = state.updateSession(sessionId: sessionId, state: (_) => attempt);
    progress
      ..setStatus(sessionId: sessionId, fileId: id, status: FileStatus.queue)
      ..setProgress(sessionId: sessionId, fileId: id, progress: 0);
    _startNotification(sessionId);
    await _sendFiles(sessionId: sessionId, files: [file], retry: true);
    final result = disposed ? null : state[sessionId];
    if (result == null || !attempt.ownsUpload(result) || (result.sendingTasks?.isNotEmpty ?? false)) return;
    if (progress.getStatus(sessionId: sessionId, fileId: id) == FileStatus.queue && !identical(result.files, attempt.files)) return;
    _finish(sessionId: sessionId);
  }

  bool _clipboardAllowed(Device target, List<CrossFile> sources) {
    if (syncsClipboard(target, sources)) return true;
    _presentation.showClipboardRevoked();
    return false;
  }

  void _failMissingSource(String sessionId) {
    _commitTerminal(sessionId, SessionStatus.finishedWithErrors, issue: TransferIssue.unreadable);
    _retireSession(sessionId, preserveSelection: true);
  }

  /// Sends the given [files] as one isolate task.
  /// The isolate iterates through the list and reports the state of each file
  /// via [HttpUploadEvent]s.
  /// Files without a token (i.e. not selected by the receiver) are skipped.
  Future<void> _sendFiles({
    required String sessionId,
    required List<SendingFile> files,
    bool retry = false,
  }) async {
    final sessionState = state[sessionId];
    if (sessionState == null) {
      return;
    }

    final attempt = UploadAttempt(sessionState, files);
    if (attempt.files.isEmpty) return;

    final worker = ref.read(uploadTransportProvider);
    UploadRun? taskResult;
    bool ownsAttempt() => attempt.owns(disposed ? null : state[sessionId], taskResult?.taskId);

    final stop = Completer<void>();
    void stopListening() => stop.complete();

    // If a previous task lost its worker, recover only between transfers.
    // Keep genuinely active jobs intact, and share one restart across callers.
    try {
      final recovery = worker.recoverIfNeeded(() => state.values.every((s) => s.sendingTasks?.isEmpty ?? true));
      if (recovery != null && await _waitForLocal(sessionId, () => recovery.then((_) => true)) == null) return;
      if (!ownsAttempt()) return;
      // A PIN, recipient decision or worker recovery can outlive both the
      // permission and the original file. Check only sources with a token.
      final sources = attempt.clipboardSources;
      bool authorized() {
        if (!attempt.requiresClipboardConsent || _clipboardAllowed(sessionState.target, sources)) return true;
        if (!retry) cancelSession(sessionId);
        return false;
      }

      if (!authorized()) return;
      if (sources.any((source) => source.path != null)) {
        final missing = await _waitForLocal(sessionId, () => ref.notifier(clipboardPeersProvider).sync.missingFiles(sources, active: ownsAttempt));
        if (missing == null || !ownsAttempt() || !authorized()) return;
        if (missing.isNotEmpty) {
          _presentation.showMissingClipboardFile();
          if (!retry) {
            ref.redux(selectedSendingFilesProvider).dispatch(RemoveStaleClipboardFiles(missing));
            _failMissingSource(sessionId);
          }
          return;
        }
      }
      final result = worker.queue(remoteSessionId: sessionState.remoteSessionId, files: attempt.files, device: sessionState.target);

      taskResult = result;
      _cancelWaits[sessionId] = stopListening;
      _logger.info('Upload worker queued task ${result.taskId} (${attempt.files.length} files)');
      state = state.updateSession(
        sessionId: sessionId,
        state: (s) => s?.copyWith(
          sendingTasks: [
            ...?s.sendingTasks,
            SendingTask(
              taskId: result.taskId,
            ),
          ],
        ),
      );

      await for (final event in watchUploadEvents(
        result.events,
        bodyIdleTimeout: uploadIdleTimeout,
        publicationTimeout: uploadPublicationTimeout,
        stopWaiting: stop.future,
      )) {
        // A late event from a canceled or dismissed session must not recreate
        // its progress map or change its terminal status back to failure.
        if (!ownsAttempt()) break;
        switch (event) {
          case HttpUploadFileStartedEvent():
            _logger.info('File upload started');
            final file = sessionState.files[event.fileId];
            if (file == null) continue;
            ref.notifier(fileTransferProvider).beginFile(sessionId: sessionId, fileId: event.fileId, size: file.file.size);
            ref.read(transferProgressReporterProvider).reportSend(state[sessionId]);
          case HttpUploadFileProgressEvent():
            ref
                .notifier(fileTransferProvider)
                .setProgress(
                  sessionId: sessionId,
                  fileId: event.fileId,
                  progress: event.progress,
                );
            ref.read(transferProgressReporterProvider).reportSend(state[sessionId]);
          case HttpUploadFileFinishedEvent():
            // set progress to 100% when successfully finished
            ref
                .notifier(fileTransferProvider)
                .setProgress(
                  sessionId: sessionId,
                  fileId: event.fileId,
                  progress: 1,
                );
            ref.read(transferProgressReporterProvider).reportSend(state[sessionId]);
            ref.notifier(fileTransferProvider).setStatus(sessionId: sessionId, fileId: event.fileId, status: FileStatus.finished);
          case HttpUploadReceiverCanceledEvent():
            _logger.info('Receiver cancelled the active upload through its HTTP response.');
            cancelSessionByReceiver(sessionId);
          case HttpUploadFileFailedEvent():
            _logger.warning('File upload failed');
            ref.notifier(fileTransferProvider).setStatus(sessionId: sessionId, fileId: event.fileId, status: FileStatus.failed);
            state = state.updateSession(
              sessionId: sessionId,
              state: (s) => s?.withFileError(event.fileId, event.error, canRetry: event.canRetry),
            );
        }
      }
      if (ownsAttempt() &&
          attempt.files.any(
            (file) => const {FileStatus.queue, FileStatus.sending}.contains(
              ref.read(fileTransferProvider).getStatus(sessionId: sessionId, fileId: file.fileId),
            ),
          )) {
        throw StateError('Upload worker ended before all files completed');
      }
    } catch (e, st) {
      if (!ownsAttempt()) return;
      final current = state[sessionId]!;
      worker.markUnhealthyIfNeeded(error: e, taskQueued: taskResult != null);
      // A broken worker/stream does not establish which accepted writes were
      // published. Stop this exact session and retire its remote slot. Never
      // replay an unresolved token; later callbacks cannot mutate terminal UI.
      _cancelRunningRequests(current);
      final remoteId = current.remoteSessionId;
      if (remoteId != null) {
        unawaited(_remoteRetirement.retire(localId: sessionId, peer: current.target, remoteId: remoteId));
      }
      _logger.warning('Error while sending files', e, st);
      final error = peerErrorMessage(e);
      _invalidateUnfinishedTokens(sessionId, errorMessage: error);
      _commitTerminal(
        sessionId,
        SessionStatus.finishedWithErrors,
        issue: TransferIssue.identify(e, fallback: TransferIssue.unconfirmed),
      );
    } finally {
      if (identical(_cancelWaits[sessionId], stopListening)) _cancelWaits.remove(sessionId);
      final task = taskResult;
      final current = disposed ? null : state[sessionId];
      if (task != null && current != null && sessionState.ownsUpload(current)) {
        state = state.updateSession(
          sessionId: sessionId,
          state: (s) => s?.copyWith(
            sendingTasks: s.sendingTasks?.where((entry) => entry.taskId != task.taskId).toList(),
          ),
        );
      }
    }
  }

  /// Closes the send-session and sends a cancel event to the receiver.
  void cancelSession(String sessionId) {
    final sessionState = state[sessionId];
    if (sessionState == null) {
      return;
    }
    if (sessionState.status != SessionStatus.waiting && sessionState.status != SessionStatus.sending) {
      // A stale cancel intent must not cancel a completed publication.
      closeSession(sessionId);
      return;
    }
    final remoteSessionId = sessionState.remoteSessionId;
    _remoteRetirement.abandonPrepare(sessionId);
    _commitTerminal(sessionId, SessionStatus.canceledBySender);
    _cancelRunningRequests(sessionState);

    if (remoteSessionId == null) {
      closeSession(sessionId);
      return;
    }

    // notify the receiver
    unawaited(_remoteRetirement.retire(localId: sessionId, peer: sessionState.target, remoteId: remoteSessionId));

    // finally, close session locally
    closeSession(sessionId);
  }

  void _invalidateUnfinishedTokens(String sessionId, {String? errorMessage}) {
    final progress = ref.read(fileTransferProvider);
    state = state.updateSession(
      sessionId: sessionId,
      state: (s) => s?.invalidateUnfinishedTokens(
        (id) => progress.getStatus(sessionId: sessionId, fileId: id),
        errorMessage: errorMessage,
      ),
    );
  }

  /// Keep a failed result retryable until the user abandons it (Done or a
  /// new batch to its peer). It then remains history, not an active token.
  void _abandonTerminalRemote(SendSessionState session) {
    final remoteId = session.remoteSessionId;
    if (session.status != SessionStatus.finishedWithErrors || remoteId == null) return;
    _invalidateUnfinishedTokens(session.sessionId);
    unawaited(_remoteRetirement.retire(localId: session.sessionId, peer: session.target, remoteId: remoteId));
  }

  void _pruneEarlyReceiverCancels() {
    final cutoff = DateTime.now().subtract(const Duration(seconds: 30));
    _earlyReceiverCancels.removeWhere((_, receivedAt) => receivedAt.isBefore(cutoff));
  }

  void onRemoteCancel({required String remoteSessionId, required String ip}) {
    _pruneEarlyReceiverCancels();
    for (final session in state.values) {
      if (session.remoteSessionId == remoteSessionId && session.target.ip == ip) {
        cancelSessionByReceiver(session.sessionId);
        return;
      }
    }
    // Only retain a bounded, short-lived event from a peer with a pending
    // prepare request. It is applied only if its exact session ID matches.
    if (state.values.any((s) => s.target.ip == ip && s.status == SessionStatus.waiting && s.remoteSessionId == null)) {
      if (_earlyReceiverCancels.length >= 64) _earlyReceiverCancels.remove(_earlyReceiverCancels.keys.first);
      _earlyReceiverCancels[(ip, remoteSessionId)] = DateTime.now();
    }
  }

  void cancelSessionByReceiver(String sessionId) {
    final sessionState = state[sessionId];
    if (sessionState == null || (sessionState.status != SessionStatus.waiting && sessionState.status != SessionStatus.sending)) {
      return;
    }
    _commitTerminal(sessionId, SessionStatus.canceledByReceiver);
    ref.read(transferNotificationsProvider).stop(sessionId);
    _cancelRunningRequests(sessionState);
  }

  /// Retire previous terminal results without canceling genuinely active sends.
  void archiveCompletedSessions() {
    for (final session in state.values.toList()) {
      if (session.status != SessionStatus.waiting && session.status != SessionStatus.sending) closeSession(session.sessionId);
    }
  }

  void _cancelRunningRequests(SendSessionState state) {
    _cancelWaits.remove(state.sessionId)?.call();
    _hashCancelTokens.remove(state.sessionId)?.cancel();
    _negotiation.cancel(state.sessionId);

    for (final task in state.sendingTasks ?? <SendingTask>[]) {
      try {
        ref.read(uploadTransportProvider).cancel(task.taskId);
      } catch (e, st) {
        _logger.warning('Could not cancel upload worker task', e, st);
      }
    }
  }

  /// Closes the session.
  void closeSession(String sessionId) => _retireSession(sessionId, preserveSelection: false);

  void _retireSession(String sessionId, {required bool preserveSelection}) {
    final sessionState = state[sessionId];
    if (sessionState == null || sessionState.status == SessionStatus.waiting || sessionState.status == SessionStatus.sending) return;
    ref.read(transferNotificationsProvider).stop(sessionId);
    _hashCancelTokens.remove(sessionId)?.cancel();
    _negotiation.cancel(sessionId);
    _recordTerminal(sessionState);
    _abandonTerminalRemote(sessionState);
    state = state.removeSession(ref, sessionId);
    _historyBatches.remove(sessionId)?.retire();
    ref.read(sourceReferencesProvider).releaseSession(sessionId);
    final draft = _drafts.remove(sessionId);
    if (!preserveSelection &&
        !sessionState.background &&
        const {SessionStatus.finished, SessionStatus.canceledByReceiver, SessionStatus.canceledBySender}.contains(sessionState.status) &&
        (ref.read(settingsProvider).sendMode == SendMode.single || (_inWorkspace && checkPlatform([TargetPlatform.android, TargetPlatform.iOS]))) &&
        identical(ref.read(selectedSendingFilesProvider), draft)) {
      ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction(allowUndo: true));
    }
  }

  /// Changing mode is not a cancel command. Retire only the selected earlier
  /// terminal results; keep every active worker/token/notice/source and the
  /// current draft intact, including a result that has become active on retry.
  void archiveModeResults(List<SendSessionState> snapshots) {
    for (final snapshot in snapshots) {
      final current = state[snapshot.sessionId];
      // A retry may have reached a new terminal result with the same ID while
      // preferences were being saved. Do not retire that new outcome.
      if (!identical(current, snapshot) || snapshot.status == SessionStatus.waiting || snapshot.status == SessionStatus.sending) continue;
      _retireSession(snapshot.sessionId, preserveSelection: true);
    }
  }

  void setBackground(String sessionId, bool background) {
    state = state.updateSession(
      sessionId: sessionId,
      state: (s) => s?.copyWith(background: background),
    );
  }
}

extension on Map<String, SendSessionState> {
  Map<String, SendSessionState> updateSession({
    required String sessionId,
    required SendSessionState? Function(SendSessionState? old) state,
  }) {
    final newState = state(this[sessionId]);
    if (newState == null) {
      // no change
      return this;
    }
    return {
      ...this,
      sessionId: newState,
    };
  }

  Map<String, SendSessionState> removeSession(Ref ref, String sessionId) {
    ref.notifier(fileTransferProvider).removeSession(sessionId);
    return {...this}..remove(sessionId);
  }
}
