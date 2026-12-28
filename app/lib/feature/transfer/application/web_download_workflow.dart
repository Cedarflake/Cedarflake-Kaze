import 'package:localsend_app/feature/transfer/application/server_session_owner.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/state/send/web/web_download_file.dart';
import 'package:localsend_app/model/state/send/web/web_download_session.dart';
import 'package:localsend_app/model/state/send/web/web_download_state.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/user_agent_analyzer.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Handles all server events for web download (sending files to web browsers).
/// The web page and the downloads themselves are served by the Rust server
/// which emits the events handled here.
class WebDownloadWorkflow {
  final WebDownloadOwner _owner;
  final ServerTransport Function() _transport;
  final bool Function() _autoAccept;

  WebDownloadWorkflow({required this._owner, required this._transport, required this._autoAccept});

  WebDownloadState buildWebDownloadState({required List<CrossFile> files}) {
    final currentWebDownloadState = _owner.webDownload;
    return WebDownloadState(
      sessions: {},
      files: Map.fromEntries(
        nameMessagesForTransfer(files).map((file) {
          final id = _uuid.v4();
          return MapEntry(
            id,
            WebDownloadFile(
              file: FileDto(
                id: id,
                fileName: file.name,
                size: file.size,
                fileType: file.fileType,
                hash: null,
                preview: files.length == 1 && file.fileType == FileType.text ? createMessagePreview(file.bytes) : null,
                metadata: file.lastModified != null || file.lastAccessed != null
                    ? FileMetadata(
                        lastModified: file.lastModified,
                        lastAccessed: file.lastAccessed,
                      )
                    : null,
              ),
              asset: file.asset,
              path: file.path,
              bytes: file.bytes,
            ),
          );
        }),
      ),
      autoAccept: currentWebDownloadState?.autoAccept ?? _autoAccept(),
    );
  }

  /// A web client requests to download the shared files.
  /// The Rust server already checked the PIN and handles repeated visits of
  /// accepted sessions itself.
  void onPrepareDownload(HttpServerWebPrepareDownloadEvent event) {
    final webDownloadState = _owner.webDownload;
    if (webDownloadState == null) {
      // should not happen: web download events are only emitted when web download was configured
      _transport().decideDownload(event.sessionId, accept: false);
      return;
    }

    _owner.addWebRequest(
      WebDownloadSession(
        sessionId: event.sessionId,
        pending: true,
        ip: event.ip,
        deviceInfo: parseDeviceInfoFromUserAgent(event.userAgent),
      ),
    );

    if (webDownloadState.autoAccept) {
      acceptRequest(event.sessionId);
    }
  }

  void onPrepareDownloadAborted(HttpServerWebPrepareDownloadAbortedEvent event) {
    // The native responder is already gone. A late tap may have marked
    // this row accepted before the disconnect reached the app.
    if (_owner.webDownload?.sessions.containsKey(event.sessionId) == true) {
      _owner.declineWebRequest(event.sessionId);
    }
  }

  /// A web client downloads an offered file.
  /// The Rust server already validated the session; it streams the content
  /// from the source resolved here.
  Future<void> onFileDownload(HttpServerWebFileDownloadEvent event) async {
    final path = _owner.webDownload?.files[event.fileId]?.path;
    await _transport().provideDownloadFile(
      sessionId: event.sessionId,
      fileId: event.fileId,
      path: path,
    );
  }

  void acceptRequest(String sessionId) {
    final session = _owner.webDownload?.sessions[sessionId];
    if (session == null || !session.pending) {
      return;
    }

    _owner.acceptWebRequest(sessionId);

    _transport().decideDownload(sessionId, accept: true);
  }

  void declineRequest(String sessionId) {
    final session = _owner.webDownload?.sessions[sessionId];
    if (session == null || !session.pending) {
      return;
    }

    _owner.declineWebRequest(sessionId);

    _transport().decideDownload(sessionId, accept: false);
  }
}

/// Parses a human-readable device description from a user agent.
String parseDeviceInfoFromUserAgent(String? userAgent) {
  if (userAgent == null) {
    return 'Unknown';
  }

  final userAgentAnalyzer = UserAgentAnalyzer();
  final browser = userAgentAnalyzer.getBrowser(userAgent);
  final os = userAgentAnalyzer.getOS(userAgent);
  if (browser != null && os != null) {
    return '$browser ($os)';
  } else if (browser != null) {
    return browser;
  } else if (os != null) {
    return os;
  } else {
    return 'Unknown';
  }
}
