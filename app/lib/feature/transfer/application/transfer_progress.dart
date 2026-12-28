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
