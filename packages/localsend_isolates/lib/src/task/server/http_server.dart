import 'dart:async';

import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/rust/api/receive_journal.dart';
import 'package:localsend_isolates/rust/api/server.dart';

/// A closed bridge without a terminal event cannot prove either a publication
/// grant or that removing the work copy is safe.
Stream<double> receiveProgress(Stream<RsReceiveEvent> events) async* {
  try {
    await for (final event in events) {
      switch (event) {
        case RsReceiveEvent_Progress(:final progress):
          yield progress;
        case RsReceiveEvent_Granted():
          return;
        case RsReceiveEvent_Failed():
          throw event;
      }
    }
  } on RsReceiveEvent_Failed {
    rethrow;
  } catch (error, stackTrace) {
    Error.throwWithStackTrace(
      RsReceiveEvent_Failed(kind: RsReceiveFailureKind.durabilityUncertain, message: error.toString()),
      stackTrace,
    );
  }
  throw const RsReceiveEvent_Failed(kind: RsReceiveFailureKind.durabilityUncertain, message: 'Receive stream closed without a result');
}

/// Owns one exact native server generation. Keep its handle through the
/// retirement of any old granted publication or owned target preparation.
/// A new listener always uses a fresh service, never this handle.
class HttpServerService {
  HttpServerService({this.loopbackOnly = false});
  final bool loopbackOnly;

  RsHttpServer? _server;
  bool _starting = false;
  bool _running = false;
  Future<void>? _stopOperation;

  bool get running => _running;

  /// Starts the server and returns the stream of server events.
  /// The stream ends when the server is stopped.
  Future<Stream<RsServerEvent>> start({
    required int port,
    required TlsConfig? tls,
    required String alias,
    required String version,
    required String? deviceModel,
    required DeviceType? deviceType,
    required String fingerprint,
    required String? pin,
    required bool verifyChecksums,
    required WebParams web,
    required String? showToken,
  }) async {
    if (_server != null || _starting) {
      throw StateError('Native server generation cannot be started twice');
    }
    _starting = true;
    try {
      final server = await startServer(
        loopbackOnly: loopbackOnly,
        port: port,
        tls: tls,
        alias: alias,
        version: version,
        deviceModel: deviceModel,
        deviceType: deviceType,
        fingerprint: fingerprint,
        pin: pin,
        verifyChecksums: verifyChecksums,
        web: web,
        showToken: showToken,
      );
      _server = server;
      _running = true;
      return server.listen();
    } finally {
      _starting = false;
    }
  }

  /// Answers a pending prepare-upload request.
  /// [acceptedFileIds] is the subset of the offered files to accept; `null` declines the request.
  Future<void> respondPrepareUpload({required String sessionId, required List<String>? acceptedFileIds}) async {
    await _requireServer().respondPrepareUpload(sessionId: sessionId, acceptedFileIds: acceptedFileIds);
  }

  /// Answers a pending file upload with the target the file should be saved to
  /// (either a [path] or a [fileDescriptor]).
  ///
  /// The returned stream emits the progress (fraction of [fileSize]) while the
  /// file is being received and closes after the validated write has been
  /// granted publication (or errors). Call [ackFilePublication] after the
  /// actual destination has been published.
  ///
  /// Timestamps provided in the sender's file metadata are applied to the
  /// written file by the Rust server.
  Stream<double> respondFileUpload({
    required String sessionId,
    required String fileId,
    required String attemptId,
    required String? path,
    required int? fileDescriptor,
    required int fileSize,
    JournalStage? journal,
  }) {
    return receiveProgress(
      _requireServer().respondFileUploadWithResult(
        sessionId: sessionId,
        fileId: fileId,
        attemptId: attemptId,
        path: path,
        fileDescriptor: fileDescriptor,
        fileSize: BigInt.from(fileSize),
        journal: journal,
      ),
    );
  }

  /// Fails a pending file upload, e.g. because no save target could be
  /// prepared. The upload request fails with an error response and the file is
  /// marked as failed; the session itself continues.
  /// Does nothing if the upload was already answered via [respondFileUpload].
  Future<void> failFileUpload({required String sessionId, required String fileId, required String attemptId}) async {
    await _requireServer().failFileUpload(sessionId: sessionId, fileId: fileId, attemptId: attemptId);
  }

  /// Acknowledge actual publication for this exact previously granted attempt.
  Future<void> ackFilePublication({
    required String sessionId,
    required String fileId,
    required String attemptId,
    required String? error,
  }) async {
    await _requireServer().ackFilePublication(sessionId: sessionId, fileId: fileId, attemptId: attemptId, error: error);
  }

  /// Cancels the matching pending or active upload session. In-flight uploads
  /// are signalled to stop and further uploads fail.
  Future<void> cancelSession({required String sessionId}) async {
    await _requireServer().cancelSession(sessionId: sessionId);
  }

  /// Answers a pending web prepare-download request.
  /// [accept] grants the download; `false` declines it.
  Future<void> respondPrepareDownload({required String sessionId, required bool accept}) async {
    await _requireServer().respondPrepareDownload(sessionId: sessionId, accept: accept);
  }

  /// Answers a pending web file download with the source the file content should be
  /// read from (either a [path] or a [fileDescriptor]). The server streams the content.
  Future<void> respondFileDownload({
    required String sessionId,
    required String fileId,
    required String? path,
    required int? fileDescriptor,
  }) async {
    await _requireServer().respondFileDownload(
      sessionId: sessionId,
      fileId: fileId,
      path: path,
      fileDescriptor: fileDescriptor,
    );
  }

  /// Fails a pending web file download, e.g. because no content source could
  /// be resolved. The download request fails with an error response.
  /// Does nothing if the download was already answered via [respondFileDownload].
  Future<void> failFileDownload({required String sessionId, required String fileId}) async {
    await _requireServer().failFileDownload(sessionId: sessionId, fileId: fileId);
  }

  /// Stops the server. The event stream returned by [start] will end.
  /// Completes once the port is released and can be bound again.
  Future<void> stop() {
    final existing = _stopOperation;
    if (existing != null) return existing;
    final server = _server;
    if (server == null) return Future.value();
    _running = false;
    // Keep the exact stopped handle: Rust still owns any irrevocable grant
    // and will reject stale IDs or close late owned upload descriptors.
    final stopping = server.stop();
    _stopOperation = stopping;
    unawaited(
      stopping.then<void>(
        (_) {},
        onError: (Object _, StackTrace _) {
          if (identical(_stopOperation, stopping)) _stopOperation = null;
        },
      ),
    );
    return stopping;
  }

  RsHttpServer _requireServer() {
    final server = _server;
    if (server == null) {
      throw StateError('Server is not running');
    }
    return server;
  }
}
