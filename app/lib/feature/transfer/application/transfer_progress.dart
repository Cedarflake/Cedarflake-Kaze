import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';

abstract interface class TransferProgressReader {
  Duration? timeSinceProgress(String sessionId);
  FileStatus getStatus({required String sessionId, required String fileId});
  double getProgress({required String sessionId, required String fileId});
}

abstract interface class TransferProgressStore implements TransferProgressReader {
  void beginFile({required String sessionId, required String fileId, required int size});
  void beginReceive({required String sessionId, required Iterable<String> fileIds});
  void setStatuses({required String sessionId, required Map<String, FileStatus> statuses});
  void setStatus({required String sessionId, required String fileId, required FileStatus status});
  void setProgress({required String sessionId, required String fileId, required double progress});
  Iterable<FileStatus> getStatuses(String sessionId);
  void removeSession(String sessionId);
}

typedef TransferProgress = ({int currentBytes, int totalBytes, int finishedFiles, int fileCount});

/// Measure a single session from the same accepted files for both byte counts.
/// Losing the final progress tick must not make a completed file look partial.
TransferProgress measureTransferProgress(SessionState session, TransferProgressReader progress) {
  var currentBytes = 0;
  var totalBytes = 0;
  var finishedFiles = 0;
  var fileCount = 0;

  void count(String id, FileDto file, FileStatus status) {
    fileCount++;
    totalBytes += file.size;
    if (status == FileStatus.finished) {
      finishedFiles++;
      currentBytes += file.size;
    } else {
      final value = progress.getProgress(sessionId: id, fileId: file.id);
      if (value.isFinite) currentBytes += (value.clamp(0.0, 1.0) * file.size).round();
    }
  }

  if (session is ReceiveSessionState) {
    for (final entry in session.files.values) {
      if (entry.desiredName == null) continue;
      count(session.sessionId, entry.file, progress.getStatus(sessionId: session.sessionId, fileId: entry.file.id));
    }
  } else if (session is SendSessionState) {
    for (final entry in session.files.values) {
      // An accepted upload can lose its retry token after failure.
      final status = progress.getStatus(sessionId: session.sessionId, fileId: entry.file.id);
      if (status != FileStatus.skipped) count(session.sessionId, entry.file, status);
    }
  } else {
    throw ArgumentError.value(session.runtimeType, 'session');
  }
  return (currentBytes: currentBytes, totalBytes: totalBytes, finishedFiles: finishedFiles, fileCount: fileCount);
}
