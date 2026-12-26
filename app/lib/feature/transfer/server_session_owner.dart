import 'package:localsend_app/model/state/send/web/web_download_session.dart';
import 'package:localsend_app/model/state/send/web/web_download_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:uuid/uuid.dart';

/// Incoming workflows can observe the live receive session and request
/// semantic transitions only. They cannot read/write browser-share or server
/// configuration, resolve a Ref, or replace arbitrary application state.
abstract interface class ReceiveSessionOwner {
  bool get running;
  bool get webUpload;
  ReceiveSessionState? get receiveSession;

  void beginReceive(ReceiveSessionState waiting);
  void acceptReceive(String sessionId, Map<String, String> desiredNames);
  void markFileStarted(ReceiveSessionState session, int now);
  void recordFileResult(
    String sessionId, {
    required String fileId,
    required String? path,
    String? publishedName,
    String? clipboardReceiptId,
    required bool savedToGallery,
    required String? errorMessage,
  });
  void finishReceive(String sessionId, {required SessionStatus status, required int endTime, Set<String> clearErrorsFor = const {}});
  void finishUnreportedFiles(ReceiveSessionState session, Set<String> unfinished, String error, int endTime);
  void selectDestination(String sessionId, String directory);
  void selectGallery(String sessionId, bool saveToGallery);
  void clearReceive(String sessionId);
}

/// Browser download owns only pending/accepted download sessions, not
/// receiving or the physical server lifetime.
abstract interface class WebDownloadOwner {
  WebDownloadState? get webDownload;
  void addWebRequest(WebDownloadSession session);
  void acceptWebRequest(String sessionId);
  void declineWebRequest(String sessionId);
}

/// Semantic state writer composed once with ServerService's state storage.
/// Storage access is private to this application owner; callers get one of
/// the narrow interfaces above. Other server properties are never exposed.
class ServerSessionStateOwner implements ReceiveSessionOwner, WebDownloadOwner {
  ServerSessionStateOwner({required this._readState, required this._writeState});

  final ServerState? Function() _readState;
  final void Function(ServerState?) _writeState;

  @override
  bool get running => _readState() != null;

  @override
  bool get webUpload => _readState()!.webUpload;

  @override
  ReceiveSessionState? get receiveSession => _readState()?.session;

  @override
  WebDownloadState? get webDownload => _readState()?.webDownloadState;

  @override
  void beginReceive(ReceiveSessionState waiting) => _writeState(_readState()?.copyWith(session: waiting));

  void _updateReceive(String sessionId, ReceiveSessionState Function(ReceiveSessionState) update) {
    final state = _readState();
    final current = state?.session;
    if (current == null || current.sessionId != sessionId) return;
    _writeState(state!.copyWith(session: update(current)));
  }

  @override
  void acceptReceive(String sessionId, Map<String, String> desiredNames) => _updateReceive(
    sessionId,
    (session) => session.copyWith(
      status: SessionStatus.sending,
      files: {
        for (final entry in session.files.values)
          entry.file.id: ReceivingFile(
            file: entry.file,
            token: null,
            desiredName: desiredNames[entry.file.id],
            path: null,
            savedToGallery: false,
            errorMessage: null,
          ),
      },
    ),
  );

  @override
  void markFileStarted(ReceiveSessionState session, int now) => _updateReceive(
    session.sessionId,
    (current) {
      if (current.attemptId != session.attemptId || current.status != session.status) return current;
      return current.copyWith(
        attemptId: current.status == SessionStatus.finishedWithErrors ? const Uuid().v4() : current.attemptId,
        startTime: current.startTime ?? now,
        endTime: null,
        status: SessionStatus.sending,
      );
    },
  );

  @override
  void recordFileResult(
    String sessionId, {
    required String fileId,
    required String? path,
    String? publishedName,
    String? clipboardReceiptId,
    required bool savedToGallery,
    required String? errorMessage,
  }) => _updateReceive(
    sessionId,
    (session) => _fileFinished(
      session,
      fileId: fileId,
      path: path,
      publishedName: publishedName,
      clipboardReceiptId: clipboardReceiptId,
      savedToGallery: savedToGallery,
      errorMessage: errorMessage,
    ),
  );

  @override
  void finishReceive(String sessionId, {required SessionStatus status, required int endTime, Set<String> clearErrorsFor = const {}}) =>
      _updateReceive(
        sessionId,
        (session) => session.copyWith(
          status: status,
          endTime: endTime,
          files: clearErrorsFor.isEmpty
              ? session.files
              : session.files.map((id, file) => MapEntry(id, clearErrorsFor.contains(id) ? file.copyWith(errorMessage: null) : file)),
        ),
      );

  @override
  void finishUnreportedFiles(ReceiveSessionState session, Set<String> unfinished, String error, int endTime) {
    _updateReceive(session.sessionId, (current) {
      if (current.attemptId != session.attemptId) return current;
      return current.copyWith(
        files: current.files.map(
          (id, file) => MapEntry(
            id,
            unfinished.contains(id) && file.path == null && !file.savedToGallery ? file.copyWith(errorMessage: error) : file,
          ),
        ),
        status: SessionStatus.finishedWithErrors,
        endTime: endTime,
      );
    });
  }

  @override
  void selectDestination(String sessionId, String directory) =>
      _updateReceive(sessionId, (session) => session.copyWith(destinationDirectory: directory.replaceAll('\\', '/')));

  @override
  void selectGallery(String sessionId, bool saveToGallery) => _updateReceive(sessionId, (session) => session.copyWith(saveToGallery: saveToGallery));

  @override
  void clearReceive(String sessionId) {
    final state = _readState();
    if (state?.session?.sessionId == sessionId) _writeState(state!.copyWith(session: null));
  }

  @override
  void addWebRequest(WebDownloadSession session) {
    final state = _readState()!;
    _writeState(state.updateWebDownloadState((web) => web.copyWith(sessions: {...web.sessions, session.sessionId: session})));
  }

  @override
  void acceptWebRequest(String sessionId) {
    final state = _readState()!;
    _writeState(
      state.updateWebDownloadState((web) => web.updateSession(sessionId: sessionId, update: (session) => session.copyWith(pending: false))),
    );
  }

  @override
  void declineWebRequest(String sessionId) {
    final state = _readState()!;
    _writeState(state.updateWebDownloadState((web) => web.copyWith(sessions: {...web.sessions}..remove(sessionId))));
  }
}

ReceiveSessionState _fileFinished(
  ReceiveSessionState session, {
  required String fileId,
  required String? path,
  String? publishedName,
  String? clipboardReceiptId,
  required bool savedToGallery,
  required String? errorMessage,
}) => session.copyWith(
  files: {...session.files}
    ..update(
      fileId,
      (file) => file.copyWith(
        desiredName: publishedName ?? file.desiredName,
        path: path,
        clipboardReceiptId: clipboardReceiptId,
        savedToGallery: savedToGallery,
        errorMessage: errorMessage,
      ),
    ),
);

extension on WebDownloadState {
  WebDownloadState updateSession({
    required String sessionId,
    required WebDownloadSession Function(WebDownloadSession oldSession) update,
  }) {
    return copyWith(
      sessions: {...sessions}
        ..update(
          sessionId,
          (session) => update(session),
        ),
    );
  }
}
