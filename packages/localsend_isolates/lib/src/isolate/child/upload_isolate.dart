import 'package:flutter/services.dart';
import 'package:localsend_isolates/rust/api/cancel.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/src/isolate/child/http_provider.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
import 'package:localsend_isolates/src/isolate/dto/http_upload_contract.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:localsend_isolates/src/task/upload/http_upload.dart';
import 'package:localsend_isolates/util/android_channel.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:logging/logging.dart';
import 'package:pool/pool.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:typed_isolates/typed_isolates.dart';

export 'package:localsend_isolates/src/isolate/dto/http_upload_contract.dart';

/// How many files of a [HttpUploadFilesTask] are uploaded in parallel.
const _concurrency = 2;
final _logger = Logger('HttpUploadWorker');

/// How often a single file is uploaded at most when the receiver keeps
/// rejecting it with a checksum mismatch (HTTP 422).
/// Must not exceed MAX_UPLOAD_ATTEMPTS of the Rust server which stops
/// accepting retries at some point.
const _maxUploadAttempts = 3;

/// A source rejected before the request or a v2 capacity rejection leaves
/// the file pending. A later 503 or a broken stream can follow a claim.
bool canRetryUploadFailure(Object error, {required bool openingSource}) =>
    openingSource ||
    error is RsHttpClientError_Io && error.field0 == 'Clipboard source unavailable or changed' ||
    error is RsHttpClientError_StatusCode && error.status == 503 && error.message == 'Status code: 503 Service Unavailable';

final _uploads = Provider((ref) => <int, ({RsCancellationToken token, AndroidReadRequests reads})>{});

Future<void> setupHttpUploadIsolate(
  Stream<SendToIsolateData<IsolateTask<BaseHttpUploadTask>>> receiveFromMain,
  void Function(IsolateTaskStreamResult<HttpUploadEvent>) sendToMain,
  InitialData initialData,
) async {
  await setupChildIsolateHelper(
    debugLabel: 'HttpUploadIsolate',
    receiveFromMain: receiveFromMain,
    sendToMain: sendToMain,
    initialData: initialData,
    init: (ref) async {
      // Initialize the platform method channel so getFileDescriptorAndroid
      // (used to resolve "content://" files) works inside this isolate.
      BackgroundIsolateBinaryMessenger.ensureInitialized(
        ref.read(syncProvider).rootIsolateToken as RootIsolateToken,
      );
    },
    handler: (ref, task) async {
      final uploads = ref.read(_uploads);
      void cancel(int id) {
        final operation = uploads.remove(id);
        operation?.reads.cancel();
        operation?.token.cancel();
      }

      final HttpUploadFilesTask uploadTask;
      switch (task.data) {
        case HttpUploadFilesTask task:
          uploadTask = task;
          break;
        case HttpUploadCancelTask task:
          cancel(task.taskId);
          return;
      }

      _logger.info('Received upload task ${task.id} (${uploadTask.files.length} files)');
      final reads = AndroidReadRequests();
      bool active() => identical(uploads[task.id]?.reads, reads);
      try {
        // Client acquisition and token creation can themselves fail. Always
        // return a terminal response to the parent, rather than leave it queued.
        final client = ref.read(httpProvider).pinnedTo(uploadTask.device.fingerprint);
        final cancelToken = createCancellationToken();
        uploads.putIfAbsent(task.id, () => (token: cancelToken, reads: reads));
        await Pool(_concurrency).forEach<HttpUploadFile, void>(uploadTask.files, (file) async {
          var openingSource = false;
          try {
            final filePath = file.filePath;
            final isContentUri = filePath?.startsWith('content://') ?? false;

            for (var attempt = 1; ; attempt++) {
              if (!active()) return;
              // Each checksum retry starts a fresh body phase, not an extension
              // of the preceding publication deadline.
              sendToMain(
                IsolateTaskStreamResult.event(
                  id: task.id,
                  data: HttpUploadFileStartedEvent(fileId: file.fileId),
                ),
              );
              // The file descriptor is consumed by the upload, so a fresh one
              // is needed for every attempt.
              openingSource = isContentUri;
              final fileDescriptor = isContentUri
                  ? await getFileDescriptorAndroid(
                      uri: filePath!,
                      expectedSize: file.clipboardSource != null ? file.fileSize : null,
                      expectedModified: file.clipboardSource?.modified,
                      requests: reads,
                    )
                  : null;
              openingSource = false;

              // If native delivery won a cancellation race, Rust must still
              // adopt the detached descriptor with the cancelled token.
              try {
                await ref
                    .read(httpUploadProvider)
                    .upload(
                      client: client,
                      stream: filePath == null && file.fileBytes != null ? Stream.value(file.fileBytes!) : null,
                      path: !isContentUri ? filePath : null,
                      fileDescriptor: fileDescriptor,
                      clipboardSource: file.clipboardSource,
                      contentLength: file.fileSize,
                      target: uploadTask.device,
                      remoteSessionId: uploadTask.remoteSessionId,
                      fileId: file.fileId,
                      token: file.remoteFileToken,
                      onSendProgress: (progress) {
                        if (!active()) return;
                        sendToMain(
                          IsolateTaskStreamResult.event(
                            id: task.id,
                            data: HttpUploadFileProgressEvent(
                              fileId: file.fileId,
                              progress: progress,
                            ),
                          ),
                        );
                      },
                      cancelToken: cancelToken,
                    );
                break;
              } on RsHttpClientError_StatusCode catch (e) {
                if (!active()) return;
                if (e.status == 410 && e.message == 'Upload cancelled by receiver') {
                  cancel(task.id);
                  sendToMain(
                    IsolateTaskStreamResult.event(
                      id: task.id,
                      data: HttpUploadReceiverCanceledEvent(fileId: file.fileId),
                    ),
                  );
                  return;
                }
                if (e.status != 422 || attempt >= _maxUploadAttempts) {
                  rethrow;
                }
                // The receiver discarded the file because its checksum did not
                // match (e.g. the file changed while being read). Send it again.
              }
            }

            if (!active()) return;
            sendToMain(
              IsolateTaskStreamResult.event(
                id: task.id,
                data: HttpUploadFileFinishedEvent(fileId: file.fileId),
              ),
            );
          } catch (e) {
            if (!active()) return;
            sendToMain(
              IsolateTaskStreamResult.event(
                id: task.id,
                data: HttpUploadFileFailedEvent(
                  fileId: file.fileId,
                  error: e.humanErrorMessage,
                  canRetry: canRetryUploadFailure(e, openingSource: openingSource),
                ),
              ),
            );
          }
        }).drain<void>();

        sendToMain(
          IsolateTaskStreamResult.done(
            id: task.id,
          ),
        );
      } catch (e) {
        sendToMain(IsolateTaskStreamResult.error(id: task.id, error: e.humanErrorMessage));
      } finally {
        if (active()) uploads.remove(task.id);
      }
    },
  );
}
