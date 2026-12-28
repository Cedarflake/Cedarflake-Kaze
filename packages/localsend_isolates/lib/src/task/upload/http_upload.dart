import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/rust/api/cancel.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/stream.dart';
import 'package:localsend_isolates/upload_events.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:refena_flutter/refena_flutter.dart';

final httpUploadProvider = ViewProvider((ref) => HttpUploadService());

/// A complete body still needs the peer's HTTP acknowledgement.
Future<void> awaitUploadResult(Stream<RsUploadEvent> events, void Function(double) onProgress) async {
  await for (final event in events) {
    switch (event) {
      case RsUploadEvent_Progress(:final progress):
        onProgress(progress);
      case RsUploadEvent_Failed(:final error):
        throw error;
      case RsUploadEvent_Succeeded():
        return;
    }
  }
  throw StateError('Upload stream closed without a result');
}

/// The peer may reject this file before the source has finished streaming.
/// Only a source read failure needs to abort the still-open request.
Future<void> feedUploadBody({
  required Stream<List<int>> source,
  required Dart2RustStreamSink sink,
  required Future<void> result,
  required void Function() abort,
}) async {
  // Observe early failures until the source is drained or rejected.
  result.ignore();
  ({Object error, StackTrace trace})? writeFailure;
  try {
    await for (final chunk in source) {
      try {
        await sink.add(data: chunk);
      } catch (error, trace) {
        writeFailure = (error: error, trace: trace);
        break;
      }
    }
  } catch (_) {
    abort();
    try {
      await result;
    } catch (_) {}
    rethrow;
  } finally {
    sink.close();
  }

  // Use the native rejection in preference to a closed sink. Cancelling the
  // shared token here would stop unrelated files in the same batch.
  await result;
  if (writeFailure != null) Error.throwWithStackTrace(writeFailure.error, writeFailure.trace);
}

class HttpUploadService {
  const HttpUploadService();

  /// Uploads a single file.
  ///
  /// [client] must be pinned to [target] so the file content is not streamed
  /// to a peer other than the one the session was negotiated with. It is
  /// passed in rather than resolved here so that all files of one task share
  /// a connection.
  Future<void> upload({
    required RsHttpClient client,
    required Stream<List<int>>? stream,
    required String? path,
    required int? fileDescriptor,
    ClipboardSourceStamp? clipboardSource,
    required int contentLength,
    required Device target,
    required String? remoteSessionId,
    required String fileId,
    required String token,
    required void Function(double progress) onSendProgress,
    required RsCancellationToken cancelToken,
  }) async {
    final (sink, receiver) = stream != null ? await createStream() : (null, null);

    final events = client.upload(
      protocol: target.getProtocolType(),
      ip: target.ip!,
      port: target.port,
      // The peer is already verified during the TLS handshake by the
      // fingerprint [client] is pinned to.
      publicKey: null,
      sessionId: remoteSessionId ?? '',
      fileId: fileId,
      token: token,
      binary: receiver,
      path: path,
      fileDescriptor: fileDescriptor,
      clipboardSource: clipboardSource == null || path == null
          ? null
          : RsClipboardSource(
              modified: clipboardSource.modified,
              cachedModifiedMs: clipboardSource.cachedModifiedMs,
              identity: clipboardSource.identity,
            ),
      contentLength: BigInt.from(contentLength),
      cancelToken: cancelToken,
    );
    final uploadFuture = awaitUploadResult(events, onSendProgress);
    if (stream == null) return uploadFuture;
    return feedUploadBody(source: stream, sink: sink!, result: uploadFuture, abort: cancelToken.cancel);
  }
}
