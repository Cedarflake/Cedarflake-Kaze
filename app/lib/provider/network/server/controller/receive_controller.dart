// Modified by Cedarflake for Kaze: allow a single accepted batch to use a different folder.
import 'dart:async';

import 'package:collection/collection.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/progress_page.dart';
import 'package:localsend_app/pages/receive_page.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/network/server/server_utils.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/security_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android;
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_file.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/dialogs/open_file_dialog.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/rust/api/server.dart' show SessionEndReasonV2;
import 'package:localsend_isolates/util/rust.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:uuid/uuid.dart';
import 'package:window_manager/window_manager.dart';

final _logger = Logger('ReceiveController');

/// Handles all server events for receiving files.
/// The HTTP requests themselves are served by the Rust server which emits
/// the events handled here.
class ReceiveController {
  final ServerUtils server;

  final Future<String> Function() resolveCacheDirectory;
  final Future<String> Function() resolveDestinationDirectory;
  String? _pendingPrepareId;

  ReceiveController(
    this.server, {
    this.resolveCacheDirectory = getCacheDirectory,
    this.resolveDestinationDirectory = getDefaultDestinationDirectory,
  });

  bool _isPending(String sessionId) => _pendingPrepareId == sessionId && server.getStateOrNull() != null;

  bool _isWaiting(String sessionId) {
    final session = server.getStateOrNull()?.session;
    return _isPending(sessionId) && session?.sessionId == sessionId && session?.status == SessionStatus.waiting;
  }

  void invalidatePendingPrepare() => _pendingPrepareId = null;

  bool get _inWorkspace =>
      !server.getState().webUpload &&
      (checkPlatformIsDesktop() || (checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !server.ref.read(tvProvider)));

  /// A device registered itself on this server.
  Future<void> onRegister(HttpServerRegisterEvent event) async {
    if (event.info.fingerprint == server.ref.read(securityProvider).certificateHash) {
      // "I talked to myself lol"
      return;
    }

    // Feed the device into the discovery store; it comes back (and is
    // registered) via the [StartDiscoveryListener] stream.
    server.ref.redux(parentIsolateProvider).dispatch(IsolateDiscoveryObserveInboundAction(device: event.info.toDevice(event.ip, withChannel: true)));
    server.ref.notifier(discoveryLoggerProvider).addLog('[DISCOVER/TCP] Received "/register" HTTP request: ${event.info.alias} (${event.ip})');
  }

  /// A sender requests to upload files.
  /// The Rust server already checked the PIN and enforces that only one
  /// session can be active at a time.
  Future<void> onPrepareUpload(HttpServerPrepareUploadEvent event) async {
    if (server.getStateOrNull()?.session != null) {
      // The Rust server is the authority on the single-session invariant:
      // a new request means the old session is over (e.g. finished but still
      // displayed, or aborted while waiting).
      closeSession();
    }

    final sessionId = event.sessionId;
    _pendingPrepareId = sessionId;
    final settings = server.ref.read(settingsProvider);
    final files = {
      for (final entry in event.files.entries) entry.key: entry.value.toDart(),
    };

    // Never use the self-reported fingerprint in the JSON payload: the server provides
    // the one proven by the sender's mTLS certificate (or, with encryption disabled, the
    // self-reported one). It is null for an anonymous sender (e.g. a browser on the
    // receive-via-link page), which must never be treated as a favorite.
    final senderFingerprint = event.senderFingerprint;
    final String destinationDir;
    final String cacheDir;
    try {
      cacheDir = await resolveCacheDirectory();
      if (!_isPending(sessionId)) return;
      final nextFolder = server.ref
          .notifier(nextReceiveFolderProvider)
          .forRequest(
            sessionId: sessionId,
            files: files.values,
            senderFingerprint: senderFingerprint,
          );
      destinationDir = nextFolder ?? settings.destination ?? await resolveDestinationDirectory();
    } catch (error, stackTrace) {
      if (!_isPending(sessionId)) return;
      _pendingPrepareId = null;
      _logger.warning('Cannot resolve the receive folder', error, stackTrace);
      server.ref.redux(parentIsolateProvider).dispatch(IsolateHttpServerPrepareUploadDecisionAction(sessionId: sessionId, config: null));
      Routerino.navigatorKey.currentContext?.showSnackBar('${t.settingsTab.receive.destination} · ${t.general.error}');
      return;
    }
    if (!_isPending(sessionId)) return;
    final senderFavorite = senderFingerprint == null
        ? null
        : server.ref.read(favoritesProvider).firstWhereOrNull((e) => e.fingerprint == senderFingerprint);

    _logger.info('Session Id: $sessionId');
    _logger.info('Destination Directory: $destinationDir');

    server.setState(
      (oldState) => oldState?.copyWith(
        session: ReceiveSessionState(
          sessionId: sessionId,
          status: SessionStatus.waiting,
          sender: event.info.toDevice(event.ip, withChannel: false).copyWith(fingerprint: senderFingerprint ?? ''),
          senderAlias: server.ref.read(deviceNicknamesProvider)[senderFingerprint] ?? event.info.alias,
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
          saveToGallery: checkPlatformWithGallery() && settings.saveToGallery && files.values.every((f) => !f.fileName.contains('/')),
          createdDirectories: {},
        ),
      ),
    );

    server.ref
        .notifier(fileTransferProvider)
        .setStatuses(
          sessionId: sessionId,
          statuses: {for (final file in files.values) file.id: FileStatus.queue},
        );

    bool quickSave = settings.quickSave && server.getState().session?.isMessageRequest != true;
    final quickSaveFromFavorites = settings.quickSaveFromFavorites && server.getState().session?.isMessageRequest != true;
    if (quickSaveFromFavorites && senderFavorite != null) {
      quickSave = true;
    }
    if (server.getState().webUpload && settings.receiveViaLinkAutoAccept && server.getState().session?.isMessageRequest != true) {
      // The upload page (receive via link) is being served and requests should be accepted automatically.
      quickSave = true;
    }

    if (quickSave) {
      if (!_inWorkspace) {
        // ignore: use_build_context_synchronously, unawaited_futures
        Routerino.context.pushImmediately(() => ProgressPage(showAppBar: false, closeSessionOnClose: true, sessionId: sessionId));
      }

      // accept all files
      await acceptFileRequest(sessionId, {for (final f in files.values) f.id: f.fileName});
      return;
    }

    if (checkPlatformHasTray() && (await windowManager.isMinimized() || !(await windowManager.isVisible()) || !(await windowManager.isFocused()))) {
      await showFromTray();
    }

    if (!_isWaiting(sessionId)) return;
    final message = server.getState().session?.message;
    if (message != null) {
      // The inline message already arrived in prepare-upload. History must
      // not block the confirmation/display UI, even if storage is unavailable.
      unawaited(
        recordInlineReceivedMessage(
          server.ref,
          sessionId: sessionId,
          message: message,
          senderAlias: server.getState().session!.senderAlias,
        ),
      );
    }

    if (!_isWaiting(sessionId)) return;
    final receiveProvider = ViewProvider((ref) {
      // No select: comparing the selected session runs the dart_mappable deep equality
      // over the whole files map on every state change.
      final current = ref.watch(serverProvider)?.session;
      final session = current?.sessionId == sessionId ? current : null;
      return ReceivePageVm(
        sessionId: sessionId,
        status: session?.status,
        sender: session?.sender ?? Device.empty,
        // An anonymous sender (empty fingerprint) has nothing to verify.
        showSenderInfo: session == null || session.sender.fingerprint.isNotEmpty,
        files: session?.files.values.map((f) => f.file).toList() ?? [],
        message: message,
        onAccept: () async {
          if (ref.read(serverProvider)?.session?.sessionId != sessionId) return;
          if (message != null) {
            // accept nothing
            await ref.notifier(serverProvider).acceptFileRequest(sessionId, {});
            return;
          }

          final selectedFiles = ref.read(selectedReceivingFilesProvider);

          if (_inWorkspace) {
            ref.read(homePageControllerProvider).changeTab(HomeTab.send);
          } else {
            unawaited(
              Routerino.context.pushAndRemoveUntilImmediately(
                removeUntil: ReceivePage,
                builder: () => ProgressPage(showAppBar: false, closeSessionOnClose: true, sessionId: sessionId),
              ),
            );
          }

          await ref.notifier(serverProvider).acceptFileRequest(sessionId, selectedFiles);
        },
        onDecline: () {
          if (ref.read(serverProvider)?.session?.sessionId == sessionId) ref.notifier(serverProvider).declineFileRequest(sessionId);
        },
        onClose: () {
          if (ref.read(serverProvider)?.session?.sessionId == sessionId) ref.notifier(serverProvider).closeSession();
        },
      );
    });

    server.ref.notifier(selectedReceivingFilesProvider).setFiles(files.values.toList());

    final context = Routerino.context;
    if (!context.mounted) {
      declineFileRequest(sessionId);
      return;
    }
    if (_inWorkspace) {
      unawaited(showReceiveRequest(context, receiveProvider, desktop: Theme.of(context).platform.isKazeDesktop));
    } else {
      unawaited(context.push(() => ReceivePage(receiveProvider)));
    }
  }

  /// An accepted file started being uploaded.
  /// The server isolate receives and saves the file on its own
  /// ([HttpServerReceiveConfig] was sent with the accept decision);
  /// only the session state is updated here.
  void onFileUpload(HttpServerFileUploadEvent event) {
    final receiveState = server.getStateOrNull()?.session;
    const allowedStates = {SessionStatus.sending, SessionStatus.finishedWithErrors};
    if (receiveState == null || receiveState.sessionId != event.sessionId || !allowedStates.contains(receiveState.status)) {
      _logger.warning('Failing upload of file ${event.fileId}: no matching active session');
      // Fail the upload (and any further ones) by cancelling the session on the Rust side.
      server.ref.redux(parentIsolateProvider).dispatch(IsolateHttpServerCancelSessionAction(sessionId: event.sessionId));
      return;
    }

    final fileId = event.fileId;
    final receivingFile = receiveState.files[fileId];
    if (receivingFile == null || receivingFile.desiredName == null) {
      _logger.warning('Unexpected fileId: $fileId');
      server.ref.redux(parentIsolateProvider).dispatch(IsolateHttpServerCancelSessionAction(sessionId: event.sessionId));
      return;
    }

    // The first authenticated upload proves that Rust committed the prepare
    // and the sender received its tokens. Do not consume the one-shot folder
    // earlier: an aborted/stale acceptance or lost response has no transfer.
    // Choosing another folder since prepare resets that provider's pending ID.
    if (event.localBatchId case final localBatchId?) {
      server.ref.notifier(nextReceiveFolderProvider).accepted(sessionId: receiveState.sessionId, directory: receiveState.destinationDirectory);
      server.ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: event.sessionId, localBatchId: localBatchId);
    }

    // begin of actual file transfer
    server.ref.notifier(fileTransferProvider).setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.sending);
    if (receiveState.startTime == null || receiveState.status != SessionStatus.sending) {
      server.setState(
        (oldState) => oldState?.copyWith(
          session: receiveState.copyWith(
            startTime: receiveState.startTime ?? DateTime.now().millisecondsSinceEpoch,
            status: SessionStatus.sending, // in case it was finishedWithErrors and user retries a failed file
          ),
        ),
      );
    }
  }

  /// The receive progress of a file reported by the server isolate.
  void onFileUploadProgress(HttpServerFileUploadProgressEvent event) {
    final receiveState = server.getStateOrNull()?.session;
    if (receiveState == null || receiveState.sessionId != event.sessionId) {
      return;
    }

    server.ref
        .notifier(fileTransferProvider)
        .setProgress(
          sessionId: event.sessionId,
          fileId: event.fileId,
          progress: event.progress,
        );

    _updateForegroundServiceProgress(receiveState);
  }

  /// Reports the total session progress to the foreground service notification,
  /// so that it stays up to date while the app is minimized.
  void _updateForegroundServiceProgress(ReceiveSessionState session) {
    if (!TransferNotification.shouldUpdate) {
      // Checked before the sum below because progress events arrive several times per second per file.
      return;
    }

    final transferNotifier = server.ref.read(fileTransferProvider);
    int currentBytes = 0;
    int totalBytes = 0;
    for (final receivingFile in session.files.values) {
      if (receivingFile.desiredName == null) {
        // not accepted by the user
        continue;
      }
      final size = receivingFile.file.size;
      totalBytes += size;
      currentBytes += (transferNotifier.getProgress(sessionId: session.sessionId, fileId: receivingFile.file.id) * size).round();
    }

    TransferNotification.update(
      sessionId: session.sessionId,
      currentBytes: currentBytes,
      totalBytes: totalBytes,
      startTime: session.startTime,
      endTime: session.endTime,
    );
  }

  /// A file has been received completely (or failed) by the server isolate.
  Future<void> onFileUploadResult(HttpServerFileUploadResultEvent event) async {
    // Build history from the immutable actual-publication receipt, not from
    // the currently visible session. A newer batch can replace this one
    // before the event is processed, without losing the received file.
    AddHistoryEntryAction? history;
    final receipt = event.receipt;
    if (receipt != null && event.error == null && !event.cancelled) {
      history = AddHistoryEntryAction(
        sessionId: event.sessionId,
        localBatchId: receipt.localBatchId,
        entryId: event.fileId,
        fileName: receipt.fileName,
        fileType: receipt.fileType,
        path: event.path,
        savedToGallery: event.savedToGallery,
        isMessage: false,
        fileSize: receipt.fileSize,
        senderAlias: receipt.senderAlias,
        timestamp: receipt.timestamp,
      );
    }

    try {
      final receiveState = server.getStateOrNull()?.session;
      const allowedStates = {SessionStatus.sending, SessionStatus.finishedWithErrors};
      if (receiveState == null || receiveState.sessionId != event.sessionId || !allowedStates.contains(receiveState.status)) {
        return;
      }

      final fileId = event.fileId;
      final receivingFile = receiveState.files[fileId];
      if (receivingFile == null || receivingFile.desiredName == null) {
        _logger.warning('Unexpected fileId: $fileId');
        return;
      }

      final fileType = receivingFile.file.fileType;
      final fileName = receivingFile.desiredName!;
      final filePath = event.path;
      final error = event.error;

      if (event.cancelled) {
        server.ref.notifier(fileTransferProvider).setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.canceled);
        // An explicit cancellation is not a failed file or a completed transfer.
        // The matching terminal cancellation event closes the active session.
        return;
      }
      if (error == null) {
        server.ref.notifier(fileTransferProvider).setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.finished);
        server.setState(
          (oldState) => oldState?.copyWith(
            session: oldState.session?.fileFinished(
              fileId: fileId,
              path: filePath,
              savedToGallery: event.savedToGallery,
              errorMessage: null,
            ),
          ),
        );

        // Compatibility for synthetic/legacy events without the new receipt.
        history ??= AddHistoryEntryAction(
          sessionId: event.sessionId,
          entryId: fileId,
          fileName: fileName,
          fileType: fileType,
          path: filePath,
          savedToGallery: event.savedToGallery,
          isMessage: false,
          fileSize: receivingFile.file.size,
          senderAlias: receiveState.senderAlias,
          timestamp: DateTime.now().toUtc(),
        );
      } else {
        server.ref.notifier(fileTransferProvider).setStatus(sessionId: event.sessionId, fileId: fileId, status: FileStatus.failed);
        server.setState(
          (oldState) => oldState?.copyWith(
            session: oldState.session?.fileFinished(
              fileId: fileId,
              path: null,
              savedToGallery: false,
              errorMessage: error,
            ),
          ),
        );
      }

      server.ref
          .notifier(fileTransferProvider)
          .setProgress(
            sessionId: receiveState.sessionId,
            fileId: fileId,
            progress: 1,
          );

      final session = server.getStateOrNull()?.session;
      if (session == null || session.sessionId != event.sessionId) {
        return;
      }

      _updateForegroundServiceProgress(session);

      final statuses = server.ref.read(fileTransferProvider).getStatuses(session.sessionId);
      if (allowedStates.contains(session.status) && statuses.isFinishedOrError && !statuses.contains(FileStatus.canceled)) {
        // The transfer is over, the process no longer needs to be kept alive for it.
        TransferNotification.stop(session.sessionId);

        final hasError = statuses.any((status) => status == FileStatus.failed);
        server.setState(
          (oldState) => oldState?.copyWith(
            session: oldState.session!.copyWith(
              status: hasError ? SessionStatus.finishedWithErrors : SessionStatus.finished,
              endTime: DateTime.now().millisecondsSinceEpoch,
            ),
          ),
        );
        final settings = server.ref.read(settingsProvider);
        // Only auto-close fully successful sessions: a failed file may still be
        // retried by the sender (e.g. after a checksum mismatch), which requires
        // the session to stay open.
        bool quickSave = settings.quickSave && !hasError && server.getState().session?.isMessageRequest != true;
        final quickSaveFromFavorites = settings.quickSaveFromFavorites && !hasError && server.getState().session?.isMessageRequest != true;
        if (quickSaveFromFavorites && session.sender.fingerprint.isNotEmpty) {
          final bool isFavorite = server.ref.read(favoritesProvider).any((e) => e.fingerprint == session.sender.fingerprint);
          if (isFavorite) {
            quickSave = true;
          }
        }
        if (quickSave) {
          // close the session **after** the response has been sent
          Future.delayed(Duration.zero, () {
            if (server.getStateOrNull()?.session?.sessionId != session.sessionId) return;
            final inline = _inWorkspace;
            closeSession();
            if (inline) {
              final context = Routerino.context;
              if (!context.mounted) return;
              final openGallery = event.savedToGallery && filePath == null && checkPlatform([TargetPlatform.android]);
              final folder = session.files.length > 1 && !event.savedToGallery && checkPlatformIsDesktop();
              context.showSnackBar(
                '${t.progressPage.received} · ${session.senderAlias}',
                action: !openGallery && (filePath == null || filePath.isEmpty)
                    ? null
                    : SnackBarAction(
                        label: folder ? t.receiveHistoryPage.openFolder : t.general.open,
                        onPressed: () async {
                          if (openGallery) {
                            await android.openGallery();
                          } else if (folder) {
                            await openFolder(folderPath: session.destinationDirectory);
                          } else if (context.mounted && filePath != null) {
                            await openFile(context, fileType, filePath, fileName: fileName);
                          }
                        },
                      ),
              );
              return;
            }
            _logger.info('Closing session');

            // ignore: use_build_context_synchronously, discarded_futures
            Routerino.context.pushRootImmediately(() => const HomePage(initialTab: HomeTab.send, appStart: false));

            // open the dialog to open file instantly
            if (filePath != null && filePath.isNotEmpty) {
              // ignore: discarded_futures
              OpenFileDialog.open(
                Routerino.context, // ignore: use_build_context_synchronously
                filePath: filePath,
                fileName: fileName,
                fileType: fileType,
                openGallery: event.savedToGallery,
              );
            }
          });
        }
        _logger.info('Received all files.');
      }
    } finally {
      // No UI mutation after awaiting persistence: another session may start
      // during a DB write. Failure to persist cannot undo a real publication
      // or cause a false failed transfer.
      if (history != null) {
        try {
          await server.ref.redux(receiveHistoryProvider).dispatchAsync(history);
        } catch (e, st) {
          _logger.warning('Published file could not be saved to history', e, st);
        }
      }
    }
  }

  /// An upload session ended on the Rust server.
  void onSessionEnd(HttpServerSessionEndEvent event) {
    final receiveSession = server.getStateOrNull()?.session;
    if (receiveSession == null || receiveSession.sessionId != event.sessionId) {
      return;
    }

    switch (event.reason) {
      case SessionEndReasonV2.finished:
        // Normal file results are delivered before publication ack. Guard
        // against a lost/late result after a bounded publication timeout:
        // end any outstanding UI state instead of leaving a frozen transfer.
        _finishUnreportedFiles(receiveSession, 'Upload ended without a publication result');
      case SessionEndReasonV2.expired:
        _finishUnreportedFiles(receiveSession, 'Upload session expired while waiting for a file');
      case SessionEndReasonV2.cancelled:
        _cancelBySender(server);
    }
  }

  void _finishUnreportedFiles(ReceiveSessionState session, String error) {
    if (session.status != SessionStatus.sending && session.status != SessionStatus.finishedWithErrors) return;
    final transfer = server.ref.notifier(fileTransferProvider);
    final unfinished = {
      for (final file in session.files.values)
        if (file.desiredName != null &&
            const {FileStatus.queue, FileStatus.sending}.contains(transfer.getStatus(sessionId: session.sessionId, fileId: file.file.id)))
          file.file.id,
    };
    if (unfinished.isEmpty) return;
    transfer.setStatuses(sessionId: session.sessionId, statuses: {for (final id in unfinished) id: FileStatus.failed});
    var ended = session;
    for (final fileId in unfinished) {
      ended = ended.fileFinished(fileId: fileId, path: null, savedToGallery: false, errorMessage: error);
    }
    TransferNotification.stop(session.sessionId);
    server.setState(
      (oldState) => oldState?.session?.sessionId != session.sessionId
          ? oldState
          : oldState?.copyWith(
              session: ended.copyWith(status: SessionStatus.finishedWithErrors, endTime: DateTime.now().millisecondsSinceEpoch),
            ),
    );
  }

  /// The sender aborted the request while the user was still deciding.
  void onPrepareUploadAborted(HttpServerPrepareUploadAbortedEvent event) {
    if (_pendingPrepareId == event.sessionId) _pendingPrepareId = null;
    final receiveSession = server.getStateOrNull()?.session;
    if (receiveSession == null ||
        receiveSession.sessionId != event.sessionId ||
        !const {SessionStatus.waiting, SessionStatus.sending}.contains(receiveSession.status)) {
      return;
    }

    _cancelBySender(server);
  }

  /// A remote device cancels a transfer this application is currently
  /// *sending* to it.
  void onCancelReceived(HttpServerCancelReceivedEvent event) {
    server.ref.notifier(sendProvider).onRemoteCancel(remoteSessionId: event.sessionId, ip: event.ip);
  }

  /// Another application instance requested the running application to show itself.
  /// The show token has already been checked by the Rust server.
  void onShow(HttpServerShowEvent event) {
    if (!checkPlatformIsDesktop()) {
      return;
    }

    // ignore: discarded_futures
    showFromTray().catchError((e) {
      // don't wait for it
      _logger.severe('Failed to show from tray', e);
    });

    final args = event.args;
    if (args.isEmpty) {
      return;
    }

    unawaited(server.ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: args)));
  }

  /// Accepts the file request with the given [fileNameMap] (file id -> desired file name).
  Future<void> acceptFileRequest(String sessionId, Map<String, String> fileNameMap) async {
    final session = server.getStateOrNull()?.session;
    if (session == null || !_isWaiting(sessionId)) {
      return;
    }

    if (fileNameMap.keys.any((id) => !session.files.containsKey(id))) return;
    if (fileNameMap.isEmpty) {
      // nothing selected, the Rust server responds with 204 and creates no session
      // This usually happens for message transfers
      server.ref
          .redux(parentIsolateProvider)
          .dispatch(IsolateHttpServerPrepareUploadDecisionAction(sessionId: sessionId, config: _buildReceiveConfig(session, {})));
      closeSession();
      return;
    }

    server.setState(
      (oldState) {
        final receiveState = oldState!.session!;
        return oldState.copyWith(
          session: receiveState.copyWith(
            status: SessionStatus.sending,
            files: Map.fromEntries(
              receiveState.files.values.map((entry) {
                final desiredName = fileNameMap[entry.file.id];
                return MapEntry(
                  entry.file.id,
                  ReceivingFile(
                    file: entry.file,
                    token: null,
                    desiredName: desiredName,
                    path: null,
                    savedToGallery: false,
                    errorMessage: null,
                  ),
                );
              }),
            ),
          ),
        );
      },
    );

    server.ref
        .notifier(fileTransferProvider)
        .setStatuses(
          sessionId: session.sessionId,
          statuses: {
            for (final file in session.files.values) file.file.id: fileNameMap.containsKey(file.file.id) ? FileStatus.queue : FileStatus.skipped,
          },
        );

    // Only legacy shared paths require the storage permission. MediaStore owns
    // new rows and document trees already carry the user's write grant.
    final androidSdkInt = server.ref.read(deviceInfoProvider).androidSdkInt;
    if (checkPlatform([TargetPlatform.android]) && androidSdkInt != null && androidSdkInt < 29) {
      try {
        final result = await Permission.storage.request();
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
    final updatedSession = server.getStateOrNull()?.session;
    if (updatedSession == null || !_isPending(sessionId) || updatedSession.sessionId != sessionId || updatedSession.status != SessionStatus.sending) {
      return;
    }
    TransferNotification.start(sessionId: sessionId, receiving: true);
    _pendingPrepareId = null;
    final localBatchId = const Uuid().v4();
    server.ref
        .redux(parentIsolateProvider)
        .dispatch(
          IsolateHttpServerPrepareUploadDecisionAction(
            sessionId: sessionId,
            config: _buildReceiveConfig(updatedSession, fileNameMap, localBatchId: localBatchId),
          ),
        );
  }

  HttpServerReceiveConfig _buildReceiveConfig(ReceiveSessionState session, Map<String, String> fileNameMap, {String? localBatchId}) {
    return HttpServerReceiveConfig(
      sessionId: session.sessionId,
      localBatchId: localBatchId ?? const Uuid().v4(),
      senderAlias: session.senderAlias,
      fileNameMap: fileNameMap,
      destinationDirectory: session.destinationDirectory,
      cacheDirectory: session.cacheDirectory,
      saveToGallery: session.saveToGallery,
      androidSdkInt: server.ref.read(deviceInfoProvider).androidSdkInt,
    );
  }

  void declineFileRequest(String sessionId) {
    final session = server.getStateOrNull()?.session;
    if (session == null || !_isWaiting(sessionId)) {
      return;
    }

    server.ref.redux(parentIsolateProvider).dispatch(IsolateHttpServerPrepareUploadDecisionAction(sessionId: sessionId, config: null));
    closeSession();
  }

  /// Updates the destination directory for the current session.
  void setSessionDestinationDir(String sessionId, String destinationDirectory) {
    if (!_isWaiting(sessionId)) return;
    server.setState(
      (oldState) => oldState?.copyWith(
        session: oldState.session?.copyWith(
          destinationDirectory: destinationDirectory.replaceAll('\\', '/'),
        ),
      ),
    );
  }

  /// Updates the "saveToGallery" setting for the current session.
  void setSessionSaveToGallery(String sessionId, bool saveToGallery) {
    if (!_isWaiting(sessionId)) return;
    server.setState(
      (oldState) => oldState?.copyWith(
        session: oldState.session?.copyWith(
          saveToGallery: saveToGallery,
        ),
      ),
    );
  }

  /// In addition to [closeSession], this method also
  /// - cancels the session on the Rust server so that further uploads fail
  /// - notifies the sender that the session has been canceled
  void cancelSession() async {
    final session = server.getStateOrNull()?.session;
    if (session == null) {
      // the server is not running
      return;
    }

    // fail further uploads
    server.ref.redux(parentIsolateProvider).dispatch(IsolateHttpServerCancelSessionAction(sessionId: session.sessionId));

    // Close locally immediately, but await the outgoing notification so a
    // transport failure is reported instead of becoming an unhandled Future.
    final target = session.sender;
    closeSession();
    try {
      await server.ref
          .read(httpProvider)
          .pinnedTo(target.fingerprint)
          .cancel(
            protocol: target.getProtocolType(),
            ip: target.ip!,
            port: target.port,
            sessionId: session.sessionId,
          );
    } catch (e) {
      _logger.warning('Failed to notify sender', e);
    }
  }

  void closeSession() {
    final sessionId = server.getStateOrNull()?.session?.sessionId;
    if (sessionId == null) {
      return;
    }

    if (_pendingPrepareId == sessionId) _pendingPrepareId = null;
    TransferNotification.stop(sessionId);

    server.setState(
      (oldState) => oldState?.copyWith(
        session: null,
      ),
    );
    server.ref.notifier(fileTransferProvider).removeSession(sessionId);
  }
}

void _cancelBySender(ServerUtils server) {
  final receiveSession = server.getStateOrNull()?.session;
  if (receiveSession == null) {
    return;
  }

  TransferNotification.stop(receiveSession.sessionId);
  final transfer = server.ref.notifier(fileTransferProvider);
  transfer.setStatuses(
    sessionId: receiveSession.sessionId,
    statuses: {
      for (final file in receiveSession.files.values)
        if (file.desiredName != null &&
            const {FileStatus.queue, FileStatus.sending}.contains(transfer.getStatus(sessionId: receiveSession.sessionId, fileId: file.file.id)))
          file.file.id: FileStatus.canceled,
    },
  );

  if (receiveSession.status == SessionStatus.waiting) {
    // received cancel during accept/decline
    // pop just in case if user is in [ReceiveOptionsPage]
    Routerino.context.popUntil(ReceivePage);
  }

  server.setState(
    (oldState) => oldState?.copyWith(
      session: oldState.session?.copyWith(
        status: SessionStatus.canceledBySender,
        endTime: DateTime.now().millisecondsSinceEpoch,
      ),
    ),
  );
}

extension on ReceiveSessionState {
  ReceiveSessionState fileFinished({
    required String fileId,
    required String? path,
    required bool savedToGallery,
    required String? errorMessage,
  }) {
    return copyWith(
      files: {...files}
        ..update(
          fileId,
          (file) => file.copyWith(
            path: path,
            savedToGallery: savedToGallery,
            errorMessage: errorMessage,
          ),
        ),
    );
  }
}
