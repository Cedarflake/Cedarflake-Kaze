import 'dart:async';

import 'package:localsend_app/feature/transfer/application/incoming_receive_workflow.dart';
import 'package:localsend_app/feature/transfer/application/web_download_workflow.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:logging/logging.dart';

final _logger = Logger('ReceiveController');

/// Application-level routing over pure server observations. Incoming and
/// browser workflows own their own semantic actions. Registration, remote
/// outgoing cancellation, app handoff and listener recovery are not incoming
/// receive state.
class AppServerEventRouter {
  AppServerEventRouter({
    required this._incoming,
    required this._web,
    required this._localFingerprint,
    required this._discovery,
    required this._logDiscovery,
    required this._onRemoteCancel,
    required this._isDesktop,
    required this._showWindow,
    required this._launchArguments,
    required this._restartListener,
  });

  final IncomingReceiveWorkflow _incoming;
  final WebDownloadWorkflow _web;
  final String Function() _localFingerprint;
  final DiscoveryTransport Function() _discovery;
  final void Function(String) _logDiscovery;
  final void Function(String sessionId, String ip) _onRemoteCancel;
  final bool Function() _isDesktop;
  final Future<void> Function() _showWindow;
  final Future<void> Function(List<String>) _launchArguments;
  final Future<void> Function(String error) _restartListener;

  void route(HttpServerEvent event) {
    switch (event) {
      case HttpServerStartedEvent():
        break;
      case HttpServerRegisterEvent():
        unawaited(_onRegister(event));
      case HttpServerPrepareUploadEvent():
        unawaited(_incoming.onPrepareUpload(event));
      case HttpServerFileUploadEvent():
        _incoming.onFileUpload(event);
      case HttpServerFileUploadProgressEvent():
        _incoming.onFileUploadProgress(event);
      case HttpServerFileUploadResultEvent():
        unawaited(_incoming.onFileUploadResult(event));
      case HttpServerSessionEndEvent():
        _incoming.onSessionEnd(event);
      case HttpServerPrepareUploadAbortedEvent():
        _incoming.onPrepareUploadAborted(event);
      case HttpServerCancelReceivedEvent():
        _onRemoteCancel(event.sessionId, event.ip);
      case HttpServerShowEvent():
        _onShow(event);
      case HttpServerWebPrepareDownloadEvent():
        _web.onPrepareDownload(event);
      case HttpServerWebPrepareDownloadAbortedEvent():
        _web.onPrepareDownloadAborted(event);
      case HttpServerWebFileDownloadEvent():
        unawaited(_web.onFileDownload(event));
      case HttpServerListenerFailedEvent():
        unawaited(_restartListener(event.error));
    }
  }

  Future<void> _onRegister(HttpServerRegisterEvent event) async {
    if (event.info.fingerprint == _localFingerprint()) return;
    _discovery().observeInbound(event.info);
    final alias = event.info.alias;
    final ip = event.ip;
    _logDiscovery('[DISCOVER/TCP] Received "/register" HTTP request: $alias ($ip)');
  }

  void _onShow(HttpServerShowEvent event) {
    if (!_isDesktop()) return;
    unawaited(
      _showWindow().catchError((e) {
        _logger.severe('Failed to show from tray', e);
      }),
    );
    if (event.args.isNotEmpty) unawaited(_launchArguments(event.args));
  }
}
