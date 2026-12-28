import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_app/util/upload_watchdog.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/upload_events.dart';

/// A retry reuses its original session, but only the files submitted to this
/// worker can change progress or extend its deadlines. Ignore late callbacks
/// after a file has settled, including while its siblings are still running.
Future<void> trackUpload({
  required String sessionId,
  required List<UploadFile> files,
  required UploadRun run,
  required Duration idleTimeout,
  required Duration publicationTimeout,
  required Future<void> stop,
  required bool Function() active,
  required TransferProgressStore progress,
  required void Function() report,
  required void Function(HttpUploadFileFailedEvent) fail,
  required void Function() canceled,
}) async {
  final remaining = {for (final file in files) file.fileId: file.fileSize};
  final observations = run.events.where((event) => remaining.containsKey(event.fileId));
  await for (final event in watchUploadEvents(
    observations,
    bodyIdleTimeout: idleTimeout,
    publicationTimeout: publicationTimeout,
    stopWaiting: stop,
  )) {
    if (!active()) return;
    final id = event.fileId;
    switch (event) {
      case HttpUploadFileStartedEvent():
        progress.beginFile(sessionId: sessionId, fileId: id, size: remaining[id]!);
        report();
      case HttpUploadFileProgressEvent():
        progress.setProgress(sessionId: sessionId, fileId: id, progress: event.progress);
        report();
      case HttpUploadFileFinishedEvent():
        remaining.remove(id);
        progress.setProgress(sessionId: sessionId, fileId: id, progress: 1);
        report();
        if (active()) progress.setStatus(sessionId: sessionId, fileId: id, status: FileStatus.finished);
      case HttpUploadReceiverCanceledEvent():
        canceled();
        return;
      case HttpUploadFileFailedEvent():
        remaining.remove(id);
        progress.setStatus(sessionId: sessionId, fileId: id, status: FileStatus.failed);
        if (active()) fail(event);
    }
  }
  if (active() && remaining.isNotEmpty) throw StateError('Upload worker ended before all files completed');
}
