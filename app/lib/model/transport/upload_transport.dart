import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/upload_events.dart';

/// Ready-to-send file source assigned the receiver's file token. The original
/// bytes are borrowed (not copied) for the duration of the worker request.
class UploadFile {
  const UploadFile({
    required this.remoteFileToken,
    required this.fileId,
    required this.filePath,
    required this.fileBytes,
    required this.fileSize,
    this.clipboardSource,
  });
  final String remoteFileToken;
  final String fileId;
  final String? filePath;
  final List<int>? fileBytes;
  final int fileSize;
  final ClipboardSourceStamp? clipboardSource;
}

class UploadRun {
  const UploadRun({required this.taskId, required this.events});
  final int taskId;
  final Stream<HttpUploadEvent> events;
}

/// Owns upload-worker health, restart coordination and task dispatch. Session
/// ownership, file status, receipt/history and notification remain application
/// concerns; the worker never writes them.
abstract interface class UploadTransport {
  /// Recovery is asynchronous only when needed. Recheck the application's
  /// active-job predicate after joining a pending recovery.
  Future<void>? recoverIfNeeded(bool Function() hasNoActiveJobs);

  UploadRun queue({required String? remoteSessionId, required List<UploadFile> files, required Device device});

  /// A failed queue, timeout or closed worker makes recovery necessary.
  /// Returns whether the application should cancel the session's running
  /// requests and notify its peer, as it did before extracting this port.
  bool markUnhealthyIfNeeded({required Object error, required bool taskQueued});

  void cancel(int taskId);
}
