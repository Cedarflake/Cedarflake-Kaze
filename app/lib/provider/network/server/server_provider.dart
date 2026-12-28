import 'dart:async';

import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:localsend_app/feature/history/application/incoming_history_recorder.dart';
import 'package:localsend_app/feature/history/domain/incoming_history_ledger.dart';
import 'package:localsend_app/feature/transfer/application/app_server_event_router.dart';
import 'package:localsend_app/feature/transfer/application/incoming_receive_workflow.dart';
import 'package:localsend_app/feature/transfer/application/receive_host.dart';
import 'package:localsend_app/feature/transfer/application/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/application/server_session_owner.dart';
import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/feature/transfer/application/web_download_workflow.dart';
import 'package:localsend_app/feature/transfer/domain/receive_decision.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/server/web_share_state.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/logging/http_logs_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/security_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tray_window_controller.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/alias_generator.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/loopback_probe.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/storage_permission.dart';
import 'package:localsend_app/util/native/web_pages_loader.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _logger = Logger('Server');

enum ReceiverChange {
  starting,
  stopping,
  stopped,
  startFailed,
  stopFailed,
  interrupted;

  bool get pending => this == starting || this == stopping;

  bool get awaitingStopConfirmation => this == stopping || this == stopFailed;
}

// A listener change can outlive the sheet that requested it.
final receiverChangeProvider = StateProvider<ReceiverChange?>((_) => null);

final receiverInUseProvider = ViewProvider<bool>((ref) {
  final receiving = ref.watch(serverProvider.select((server) => server?.session != null || server?.web != null));
  return receiving || ref.watch(sendProvider.select((sends) => sends.values.any((send) => !canDismissSend(send))));
});

/// This provider runs the server and provides the current server state.
/// It is a singleton provider, so only one server can be running at a time.
/// The server state is null if the server is not running.
/// The server can receive files (since v1) and send files (since v2).
///
/// The HTTP server itself runs in Rust (inside the server isolate); this
/// provider starts it, listens to its events and holds the resulting state.
final serverProvider = NotifierProvider<ServerService, ServerState?>(
  (ref) {
    return ServerService();
  },
  onChanged: (previous, next, ref) {
    if (previous == null && next != null && ref.read(receiverChangeProvider)?.pending == false) {
      ref.notifier(receiverChangeProvider).setState((_) => null);
    }
    final settings = ref.read(settingsProvider);
    ref
        .read(workerConfigurationProvider)
        .updateServer(
          alias: next?.alias ?? settings.alias,
          port: next?.port ?? settings.port,
          https: next?.https ?? settings.https,
          serverRunning: next != null,
          download: next?.webDownloadState != null,
          ifChanged: true,
        );
  },
);

/// Identity of one native listener and its event stream. The stream may
/// deliver verified publication receipts while retiring, but no retired
/// generation may write the live server/receive state or restart its successor.
class _ServerGeneration {
  _ServerGeneration(this.config, this.history);
  final IncomingHistoryListener history;
  final ServerState config;
  final started = Completer<void>();
  StreamSubscription<HttpServerEvent>? subscription;
  Future<void>? stopOperation;
  bool dispatched = false;
  bool ready = false;
  bool stopping = false;
  bool recoveryQueued = false;
  bool probing = false;
}

class ServerService extends Notifier<ServerState?> {
  late final _sessions = ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next);
  late final _receiveController = bindIncomingReceiveWorkflow(
    ref,
    owner: _sessions,
    resolveCacheDirectory: _resolveCacheDirectory,
    trackPublication: (id) => _generation?.history.accept(id),
  );
  late final _sendController = WebDownloadWorkflow(
    owner: _sessions,
    transport: () => ref.read(serverTransportProvider),
    autoAccept: () => ref.read(settingsProvider).shareViaLinkAutoAccept,
  );

  late final _eventRouter = AppServerEventRouter(
    incoming: _receiveController,
    web: _sendController,
    localFingerprint: () => ref.read(securityProvider).certificateHash,
    discovery: () => ref.read(discoveryTransportProvider),
    logDiscovery: (message) => ref.notifier(discoveryLoggerProvider).addLog(message),
    onRemoteCancel: (sessionId, ip) => ref.notifier(sendProvider).onRemoteCancel(remoteSessionId: sessionId, ip: ip),
    isDesktop: checkPlatformIsDesktop,
    showWindow: () => showDesktopWindow(ref),
    launchArguments: (args) => ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: args)),
    restartListener: _restartAfterListenerFailure,
  );

  _ServerGeneration? _generation;

  bool ownsListener(ServerState bound) {
    final generation = _generation;
    return !disposed && generation != null && generation.ready && !generation.stopping && identical(generation.config, bound);
  }

  Future<void> _lifecycleTail = Future.value();
  final Duration startupTimeout;
  final Duration stopTimeout;
  final Future<void> Function(int port) listenerProbe;
  final Future<String> Function() _resolveCacheDirectory;

  ServerService({
    this.startupTimeout = const Duration(seconds: 15),
    this.stopTimeout = const Duration(seconds: 15),
    this.listenerProbe = probeLocalListener,
    this._resolveCacheDirectory = getCacheDirectory,
  });

  Future<T> _serializeLifecycle<T>(Future<T> Function() operation) {
    final result = _lifecycleTail.then((_) => operation());
    // A failed operation must not poison future explicit stop/recovery calls.
    // Its own returned Future still reports the actual error to its caller.
    _lifecycleTail = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return result;
  }

  @override
  ServerState? init() {
    return null;
  }

  /// The default (equality) strategy runs the dart_mappable deep equality which
  /// walks the whole files map on every change, making state updates O(n) per received file.
  @override
  bool updateShouldNotify(ServerState? prev, ServerState? next) => !identical(prev, next);

  /// The debug observer stringifies the state on every change,
  /// so large file maps must be summarized to keep transfers responsive in debug mode.
  @override
  String describeState(ServerState? state) {
    final session = state?.session;
    if (session == null || session.files.length <= 10) {
      return state.toString();
    }
    return state!.copyWith(session: session.copyWith(files: {})).toString().replaceFirst('files: {}', 'files: <${session.files.length} files>');
  }

  /// Starts the server from user settings.
  Future<ServerState?> startServerFromSettings() async {
    final settings = ref.read(settingsProvider);
    return startServer(
      alias: settings.alias,
      port: settings.port,
      https: settings.https,
    );
  }

  /// Starts the server.
  /// Passing a [web] share additionally serves the download page
  /// ([WebShareDownload], so web browsers can download the offered files)
  /// or the upload page ([WebShareUpload], so web browsers can upload files).
  Future<ServerState?> startServer({
    required String alias,
    required int port,
    required bool https,
    WebShareState? web,
  }) => _serializeLifecycle(() => _startServer(alias: alias, port: port, https: https, web: web));

  Future<ServerState?> _startServer({
    required String alias,
    required int port,
    required bool https,
    WebShareState? web,
  }) async {
    if (state != null) {
      _logger.info('Server already running.');
      return null;
    }
    final previous = _generation;
    if (previous != null) {
      if (!previous.stopping) throw StateError('Previous server generation still owns the listener');
      // Settings exposes Start when offline. Its explicit intent must rejoin
      // the original retirement, not require an unavailable second Stop UI.
      // The same bounded stop operation must acknowledge before binding B.
      await _stopServer();
    }
    alias = alias.trim();
    if (alias.isEmpty) {
      alias = generateRandomAlias();
    }

    if (port < 0 || port > 65535) {
      port = defaultPort;
    }

    _logger.info('Starting server...');
    final generation = _ServerGeneration(
      ServerState(alias: alias, port: port, https: https, session: null, web: web),
      ref.read(incomingHistoryLedgerProvider).openListener(),
    );
    _generation = generation;

    try {
      // The server isolate derives its configuration from the sync state,
      // so it must be published before the start task.
      _syncServerState(alias: alias, port: port, https: https, serverRunning: true, download: web is WebShareDownload);
      final settings = ref.read(settingsProvider);
      // Custom pages provided by the user next to the executable, if any.
      // A custom error-403.html replaces the built-in 403 page even while no web
      // share is active; client certificates stay mandatory in that mode.
      final clock = Stopwatch()..start();
      final customWebPages = await loadCustomWebPages().timeout(startupTimeout);
      generation.dispatched = true;
      final events = ref
          .read(serverTransportProvider)
          .start(
            ServerStartOptions(
              pin: switch (web) {
                WebShareUpload(:final pin) => pin,
                _ => settings.receivePin,
              },
              verifyChecksums: settings.verifyChecksums,
              mode: switch (web) {
                WebShareDownload(:final state, :final pin) => BrowserDownload(
                  files: {for (final entry in state.files.entries) entry.key: entry.value.file},
                  inlineFiles: {
                    for (final entry in state.files.entries)
                      if (entry.value.path == null && entry.value.bytes != null) entry.key: entry.value.bytes!,
                  },
                  pin: pin,
                ),
                WebShareUpload() => const BrowserUpload(),
                null => const BrowserDisabled(),
              },
              labels: WebLabels(
                waiting: t.web.waiting,
                enterPin: t.web.enterPin,
                invalidPin: t.web.invalidPin,
                tooManyAttempts: t.web.tooManyAttempts,
                rejected: t.web.rejected,
                uploadRejected: t.sendPage.rejected,
                busy: t.sendPage.busy,
                files: t.web.files,
                fileName: t.web.fileName,
                size: t.web.size,
                dropHint: t.sendTab.placeItems,
              ),
              pages: customWebPages,
              showToken: settings.showToken,
            ),
          );

      generation.subscription = events.listen(
        (event) => _onGenerationEvent(generation, event),
        onError: (Object error, StackTrace stack) => _onGenerationFailure(generation, error, stack),
        onDone: () {
          generation.history.close();
          generation.subscription = null;
          _onGenerationFailure(generation, StateError('Server event stream closed'));
        },
      );
      await generation.started.future.timeout(startupTimeout - clock.elapsed);
      final protocol = https ? 'HTTPS' : 'HTTP';
      _logger.info('Server started. (Port: $port, $protocol only)');
      return generation.config;
    } catch (error, stack) {
      ref.notifier(httpLogsProvider).addLog('Listener start failed');
      _logger.warning('Failed to start server', error, stack);
      // A timed-out dispatch may still own a listener. Keep this generation
      // fenced until the worker explicitly acknowledges stop.
      try {
        await _stopServer();
      } catch (stopError, stopStack) {
        _logger.warning('Could not retire failed server start', stopError, stopStack);
      }
      Error.throwWithStackTrace(error, stack);
    }
  }

  void _onGenerationEvent(_ServerGeneration generation, HttpServerEvent event) {
    // Retiring a listener releases its port before all granted file writes
    // finish. Match starts and results on the original stream, including
    // events delivered after stop. Queue the receipt before releasing it.
    final history = generation.history;
    if (event is HttpServerPrepareUploadEvent) history.endCurrent();
    if (event is HttpServerFileUploadEvent) history.started(event.localBatchId, event.fileId);
    try {
      _dispatchGenerationEvent(generation, event);
    } finally {
      if (event is HttpServerFileUploadResultEvent) history.finished(event.localBatchId, event.fileId);
      if (event is HttpServerSessionEndEvent) history.ended(event.localBatchId);
    }
  }

  void _dispatchGenerationEvent(_ServerGeneration generation, HttpServerEvent event) {
    if (!identical(_generation, generation) || generation.stopping) {
      if (event is HttpServerFileUploadResultEvent) {
        final receipt = ReceivedFileHistory.fromReceipt(event);
        if (receipt != null) {
          final retained = event.receipt?.clipboard;
          if (retained != null) ref.notifier(clipboardPeersProvider).track(retained);
          unawaited(ref.read(incomingHistoryProvider).recordRetiredPublication(receipt));
        }
      } else if (event is HttpServerSessionEndEvent && event.inlineReceipt != null) {
        unawaited(ref.read(incomingHistoryProvider).recordDeliveredMessage(event, includePreview: false));
      }
      return;
    }
    if (event is HttpServerStartedEvent) {
      if (!generation.started.isCompleted) {
        // Commit live server state in the same event turn as Started, before
        // a following prepare/upload event may be processed.
        ref.notifier(httpLogsProvider).observe(event);
        generation.ready = true;
        state = generation.config;
        generation.started.complete();
      }
      return;
    }
    if (!generation.ready) {
      _logger.warning('Server event before listener startup was confirmed');
      return;
    }
    if (event is! HttpServerFileUploadProgressEvent) ref.notifier(httpLogsProvider).observe(event);
    _handleEvent(event);
  }

  void _onGenerationFailure(_ServerGeneration generation, Object error, [StackTrace? stack]) {
    if (!identical(_generation, generation) || generation.stopping) return;
    if (!generation.started.isCompleted) {
      generation.started.completeError(error, stack);
    } else {
      _logger.warning('Server event stream failed', error, stack);
      unawaited(_restartDeadServer(generation));
    }
  }

  Future<void> stopServer() => _serializeLifecycle(_stopServer);

  /// Change only the listener the user saw. Both its owner and pending work
  /// can change while an earlier listener operation is settling.
  Future<void> setReceiving({required bool enabled, required ServerState? expected}) async {
    final change = ref.notifier(receiverChangeProvider);
    final current = ref.read(receiverChangeProvider);
    if (current?.pending == true || ref.read(transferStartupProvider) == TransferStartup.starting || !identical(state, expected)) return;
    final retryStop = !enabled && current == ReceiverChange.stopFailed;
    if (!retryStop && enabled == (expected != null)) return;
    if (ref.read(receiverInUseProvider)) return;

    change.setState((_) => enabled ? ReceiverChange.starting : ReceiverChange.stopping);
    ReceiverChange? result;
    try {
      if (enabled) {
        await startServerFromSettings();
      } else {
        final stopped = await stopIdleReceiver(expected);
        result = stopped ? ReceiverChange.stopped : ReceiverChange.interrupted;
      }
    } catch (error, stack) {
      _logger.warning('Could not change receiver availability', error, stack);
      result = enabled ? ReceiverChange.startFailed : ReceiverChange.stopFailed;
    } finally {
      if (!ref.container.disposed) change.setState((_) => result);
    }
  }

  Future<bool> stopIdleReceiver(ServerState? expected) {
    final generation = _generation;
    return _serializeLifecycle(() async {
      if (ref.container.disposed ||
          !identical(_generation, generation) ||
          !identical(state, expected) ||
          _receiveController.hasPendingPrepare ||
          ref.read(receiverInUseProvider)) {
        return false;
      }
      await _stopServer();
      return true;
    });
  }

  Future<void> _stopServer() async {
    final generation = _generation;
    if (generation == null) return;
    _logger.info('Stopping server...');
    generation.stopping = true;
    _receiveController.invalidatePendingPrepare();
    final sessionId = state?.session?.sessionId;
    if (sessionId != null) {
      try {
        _receiveController.closeSession(sessionId);
      } catch (e, st) {
        _logger.warning('Could not fully retire the old receive presentation', e, st);
      }
    }
    final wasRunning = state != null;
    try {
      if (generation.dispatched) {
        // Keep the original event stream attached during retirement and until
        // the worker closes it. Durable receipts are independent of live UI
        // generation, and may arrive after native port release.
        await _joinNativeStop(generation).timeout(stopTimeout);
      } else {
        await generation.subscription?.cancel();
      }
      if (identical(_generation, generation)) _generation = null;
      ref.notifier(httpLogsProvider).addLog('Listener stopped');
      _logger.info('Server stopped.');
    } finally {
      // An unconfirmed stop cannot be advertised as online and cannot permit
      // a new generation. A later explicit stop can rejoin native retirement.
      state = null;
      if (!wasRunning) {
        final config = generation.config;
        _syncServerState(alias: config.alias, port: config.port, https: config.https, serverRunning: false, download: false);
      }
    }
  }

  Future<void> _joinNativeStop(_ServerGeneration generation) {
    final pending = generation.stopOperation;
    if (pending != null) return pending;
    final operation = Future<void>.sync(() => ref.read(serverTransportProvider).stop());
    generation.stopOperation = operation;
    unawaited(
      operation.then<void>(
        (_) {},
        onError: (Object _, StackTrace _) {
          if (identical(generation.stopOperation, operation)) generation.stopOperation = null;
        },
      ),
    );
    return operation;
  }

  Future<ServerState?> restartServerFromSettings() => _serializeLifecycle(() async {
    await _stopServer();
    final settings = ref.read(settingsProvider);
    return _startServer(alias: settings.alias, port: settings.port, https: settings.https);
  });

  Future<ServerState?> restartServer({
    required String alias,
    required int port,
    required bool https,
    WebShareState? web,
  }) => _serializeLifecycle(() async {
    await _stopServer();
    return _startServer(alias: alias, port: port, https: https, web: web);
  });
  Future<void> acceptFileRequest(String sessionId, Map<String, String> fileNameMap) async {
    await _receiveController.acceptFileRequest(sessionId, fileNameMap);
  }

  void declineFileRequest(String sessionId) {
    _receiveController.declineFileRequest(sessionId);
  }

  /// Updates the destination directory for the current session.
  void setSessionDestinationDir(String sessionId, String destinationDirectory) {
    _receiveController.setSessionDestinationDir(sessionId, destinationDirectory);
  }

  /// Updates the save to gallery setting for the current session.
  void setSessionSaveToGallery(String sessionId, bool saveToGallery) {
    _receiveController.setSessionSaveToGallery(sessionId, saveToGallery);
  }

  /// In addition to [closeSession], this method also cancels incoming requests.
  void cancelSession(String sessionId) {
    unawaited(_receiveController.cancelSession(sessionId));
  }

  /// Clears the session.
  void closeSession(String sessionId) {
    _receiveController.closeSession(sessionId);
  }

  /// Restarts the server with web download (the download API) enabled for [files].
  /// The auto accept setting of a previous web download state is kept.
  Future<void> restartServerWithWebDownload({
    required String alias,
    required int port,
    required bool https,
    required List<CrossFile> files,
    String? pin,
  }) async {
    final webDownloadState = _sendController.buildWebDownloadState(files: files);
    await restartServer(
      alias: alias,
      port: port,
      https: https,
      web: WebShareDownload(state: webDownloadState, pin: pin),
    );
  }

  /// Updates the pin of the active web share mode (download or upload page).
  /// The pin is enforced by the Rust server, so the server is restarted.
  Future<void> setWebPin(String? pin) async {
    final current = state;
    final web = current?.web;
    if (current == null || web == null || web.pin == pin) {
      return;
    }

    await restartServer(
      alias: current.alias,
      port: current.port,
      https: current.https,
      web: switch (web) {
        // Sessions do not survive a server restart.
        WebShareDownload(:final state) => WebShareDownload(
          state: state.copyWith(sessions: {}),
          pin: pin,
        ),
        WebShareUpload() => WebShareUpload(pin: pin),
      },
    );
  }

  /// Updates the auto accept setting for web download.
  void setWebDownloadAutoAccept(bool autoAccept) {
    state = state?.updateWebDownloadState((webDownload) => webDownload.copyWith(autoAccept: autoAccept));
  }

  /// Accepts the web download request.
  void acceptWebDownloadRequest(String sessionId) {
    _sendController.acceptRequest(sessionId);
  }

  /// Declines the web download request.
  void declineWebDownloadRequest(String sessionId) {
    _sendController.declineRequest(sessionId);
  }

  void _handleEvent(HttpServerEvent event) => _eventRouter.route(event);

  /// Restarts the server after its listening socket failed permanently,
  /// e.g. because iOS reclaimed it while the app was suspended.
  /// The Rust server has already stopped itself at this point.
  Future<void> _restartAfterListenerFailure(String error) async {
    _logger.warning('Listener failed. Restarting server.');
    final generation = _generation;
    if (generation != null) await _restartDeadServer(generation);
  }

  /// Restarts the server when it no longer accepts a loopback probe connection, e.g. because iOS invalidated the socket while the app was suspended.
  Future<void> ensureRunning() async {
    final current = state;
    final generation = _generation;
    if (current == null || generation == null || generation.stopping || generation.probing) {
      return;
    }

    generation.probing = true;
    try {
      await listenerProbe(current.port).timeout(startupTimeout);
    } catch (e) {
      _logger.warning('Listener probe failed (${e.runtimeType}). Restarting server.');
      await _restartDeadServer(generation);
    } finally {
      generation.probing = false;
    }
  }

  /// Restarts the server with its current configuration after its listening socket died.
  Future<void> _restartDeadServer(_ServerGeneration generation) async {
    if (!identical(_generation, generation) || generation.stopping || generation.recoveryQueued) return;
    generation.recoveryQueued = true;
    try {
      await _serializeLifecycle(() async {
        // A user stop/restart or another failure may already have replaced
        // this listener while the recovery intent was queued.
        if (!identical(_generation, generation) || generation.stopping) return;
        final current = state;
        if (current == null) return;
        await _stopServer();
        await _startServer(
          alias: current.alias,
          port: current.port,
          https: current.https,
          web: switch (current.web) {
            WebShareDownload(:final state, :final pin) => WebShareDownload(
              state: state.copyWith(sessions: {}),
              pin: pin,
            ),
            final other => other,
          },
        );
      });
    } catch (e) {
      _logger.severe('Failed to restart the server after its listener failed', e);
    } finally {
      generation.recoveryQueued = false;
    }
  }

  void _syncServerState({
    required String alias,
    required int port,
    required bool https,
    required bool serverRunning,
    required bool download,
  }) {
    ref
        .read(workerConfigurationProvider)
        .updateServer(
          alias: alias,
          port: port,
          https: https,
          serverRunning: serverRunning,
          download: download,
          ifChanged: false,
        );
  }
}

/// Compose incoming workflow with exact application owners and effects. The
/// bindings are lazy so a late publication can persist history even when no
/// live receiver or UI provider exists.
IncomingReceiveWorkflow bindIncomingReceiveWorkflow(
  Ref ref, {
  required ReceiveSessionOwner owner,
  void Function(String localBatchId)? trackPublication,
  Future<String> Function() resolveCacheDirectory = getCacheDirectory,
  Future<String> Function() resolveDestinationDirectory = getDefaultDestinationDirectory,
}) => IncomingReceiveWorkflow(
  owner: owner,
  deps: IncomingReceiveDependencies(
    settings: () => ref.read(settingsProvider),
    host: ReceiveHost(
      usesWorkspace: () => checkPlatformIsDesktop() || checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !ref.read(tvProvider),
      galleryAvailable: checkPlatformWithGallery,
      androidSdkInt: () => ref.read(deviceInfoProvider).androidSdkInt,
      cacheDirectory: resolveCacheDirectory,
      defaultDirectory: resolveDestinationDirectory,
      revealWindow: checkPlatformHasTray() ? () => revealDesktopWindowForIncomingRequest(ref) : null,
      requestLegacyStorage: checkPlatform([TargetPlatform.android])
          ? () async {
              await requestLegacyStoragePermission();
            }
          : null,
    ),
    isFavorite: (fingerprint) => ref.read(favoritesProvider).any((e) => e.fingerprint == fingerprint),
    nickname: (fingerprint) => ref.read(deviceNicknamesProvider)[fingerprint],
    clipboard: () => ref.notifier(clipboardPeersProvider).sync,
    trackClipboard: (receipt) => ref.notifier(clipboardPeersProvider).track(receipt),
    nextFolder: () {
      final next = ref.notifier(nextReceiveFolderProvider);
      return next;
    },
    beginBatch: (sessionId, localBatchId) => ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: sessionId, localBatchId: localBatchId),
    trackPublication: trackPublication,
    seedSelection: (files) => ref.notifier(selectedReceivingFilesProvider).setFiles(files),
    fileTransfer: () => ref.read(fileTransferProvider),
    history: () => ref.read(incomingHistoryProvider),
    progress: () => ref.read(transferProgressReporterProvider),
    notifications: () => ref.read(transferNotificationsProvider),
    serverTransport: () => ref.read(serverTransportProvider),
    peerTransport: () => ref.read(httpProvider),
    presentation: () => ref.read(transferPresentationProvider),
    showPrompt: (id, message, inWorkspace, current, folder) => ref
        .read(transferPresentationProvider)
        .showReceivePrompt(
          _receivePrompt(id, message, inWorkspace, current, folder),
          inWorkspace: inWorkspace(),
        ),
  ),
);

/// One session-bound presentation model; selection and all actions retain
/// the exact request identity even after another request arrives.
ViewProvider<ReceivePageVm> _receivePrompt(
  String sessionId,
  String? message,
  bool Function() inWorkspace,
  bool Function() isCurrentGeneration,
  ReceiveFolderOverride? folder,
) => ViewProvider((ref) {
  // No select: comparing the session deeply walks the full files map.
  final current = ref.watch(serverProvider)?.session;
  final session = isCurrentGeneration() && current?.sessionId == sessionId ? current : null;
  bool isCurrentRequest() => isCurrentGeneration() && ref.read(serverProvider)?.session?.sessionId == sessionId;
  SessionStatus? readCurrentStatus() {
    final live = ref.read(serverProvider)?.session;
    return isCurrentGeneration() && live?.sessionId == sessionId ? live?.status : null;
  }

  if (message != null) {
    // The peer already has its response. As in history, this prompt is only
    // waiting for a local action. Dismissal cannot decide another transfer.
    void closeReceipt() {
      if (isCurrentRequest() && readCurrentStatus() == SessionStatus.finished) ref.notifier(serverProvider).closeSession(sessionId);
    }

    return ReceivePageVm(
      sessionId: sessionId,
      status: session?.status == SessionStatus.finished ? SessionStatus.waiting : null,
      sender: session?.sender ?? Device.empty,
      showSenderInfo: session?.sender.fingerprint.isNotEmpty ?? false,
      files: session?.files.values.map((f) => f.file).toList() ?? [],
      message: message,
      isCurrentRequest: () => isCurrentRequest() && readCurrentStatus() == SessionStatus.finished,
      onAccept: closeReceipt,
      onDecline: closeReceipt,
      onClose: closeReceipt,
    );
  }

  bool validateLiveSelection(Map<String, String> selected) {
    final live = ref.read(serverProvider)?.session;
    if (!isCurrentGeneration() || live == null || live.sessionId != sessionId || live.status != SessionStatus.waiting) return false;
    if (isValidReceiveSelection(offeredIds: live.files.keys, selection: selected, inline: live.message != null)) return true;
    // Keep the request interactive. Never discard a valid rename and
    // never edit another generation's selection.
    ref.notifier(selectedReceivingFilesProvider).retainOffered(live.files.keys);
    return false;
  }

  bool acceptLiveSelection(Map<String, String> selected, void Function() beforeAccept) {
    if (!validateLiveSelection(selected)) return false;
    beforeAccept();
    // Dismissing a route can invoke a synchronous observer. A replacement
    // generation must not receive an old decision, and this exact captured
    // selection must not be rebuilt from a newly changed UI map.
    if (!isCurrentRequest() || ref.read(serverProvider)?.session?.status != SessionStatus.waiting) return true;
    ref.read(transferPresentationProvider).showAcceptedReceiveProgress(sessionId, inWorkspace: inWorkspace());
    if (!isCurrentRequest() || ref.read(serverProvider)?.session?.status != SessionStatus.waiting) return true;
    unawaited(ref.notifier(serverProvider).acceptFileRequest(sessionId, selected));
    return true;
  }

  return ReceivePageVm(
    sessionId: sessionId,
    status: session?.status,
    sender: session?.sender ?? Device.empty,
    showSenderInfo: session == null || session.sender.fingerprint.isNotEmpty,
    files: session?.files.values.map((f) => f.file).toList() ?? [],
    message: null,
    destinationDirectory: session?.destinationDirectory,
    restoreDefaultFolder:
        folder != null &&
            session?.status == SessionStatus.waiting &&
            session?.destinationDirectory == folder.path &&
            ref.watch(nextReceiveFolderProvider) != null
        ? folder.restore
        : null,
    terminalError: session?.status == SessionStatus.finishedWithErrors
        ? session?.files.values.map((file) => file.errorMessage).whereType<String>().firstOrNull
        : null,
    isCurrentRequest: isCurrentRequest,
    readCurrentStatus: readCurrentStatus,
    acceptLiveSelection: acceptLiveSelection,
    onAccept: () {
      final selectedFiles = Map<String, String>.unmodifiable(ref.read(selectedReceivingFilesProvider));
      acceptLiveSelection(selectedFiles, () {});
    },
    onDecline: () {
      final live = ref.read(serverProvider)?.session;
      if (isCurrentGeneration() && live?.sessionId == sessionId && live?.status == SessionStatus.waiting) {
        ref.notifier(serverProvider).declineFileRequest(sessionId);
      }
    },
    onClose: () {
      if (isCurrentGeneration() && ref.read(serverProvider)?.session?.sessionId == sessionId) {
        ref.notifier(serverProvider).closeSession(sessionId);
      }
    },
  );
});
