import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// A provider holding the live per-file transfer state (status and progress).
/// It is implemented as [ChangeNotifier] for performance reasons:
/// a status or progress update does not need to copy the whole session state.
final fileTransferProvider = ChangeNotifierProvider((ref) => FileTransferNotifier());

class FileTransfer {
  FileStatus status;
  double progress; // 0..1
  int _size = 0;
  int _maxBytes = 0;
  int? _advancedAt;

  FileTransfer(this.status) : progress = 0;

  @override
  String toString() => '($status, $progress)';
}

class FileTransferNotifier extends ChangeNotifier implements TransferProgressStore {
  FileTransferNotifier({this._elapsedMilliseconds});

  static final _clock = Stopwatch()..start();
  final int Function()? _elapsedMilliseconds;
  int get _now => _elapsedMilliseconds?.call() ?? _clock.elapsedMilliseconds;
  final _lastAdvance = <String, FileTransfer>{};
  final _sessionMap = <String, Map<String, FileTransfer>>{}; // session id -> (file id -> live transfer state)

  @override
  Duration? timeSinceProgress(String sessionId) {
    final last = _lastAdvance[sessionId]?._advancedAt;
    return last == null ? null : Duration(milliseconds: _now - last);
  }

  // A checksum retry can start directly from 100% without a failed event.
  // Hashing and empty files never contribute to transfer speed.
  @override
  void beginFile({required String sessionId, required String fileId, required int size}) {
    final files = _sessionMap.putIfAbsent(sessionId, () => {});
    final previous = files[fileId];
    files[fileId] = FileTransfer(FileStatus.sending).._size = size;
    if (previous != null && identical(_lastAdvance[sessionId], previous)) {
      _lastAdvance.remove(sessionId);
      for (final other in files.values) {
        if (other.status == FileStatus.sending && (other._advancedAt ?? -1) > (_lastAdvance[sessionId]?._advancedAt ?? -1)) {
          _lastAdvance[sessionId] = other;
        }
      }
    }
    notifyListeners();
  }

  @override
  void setStatus({required String sessionId, required String fileId, required FileStatus status}) {
    final file = _sessionMap.putIfAbsent(sessionId, () => {}).putIfAbsent(fileId, () => FileTransfer(status));
    if (file.status == FileStatus.failed && status == FileStatus.queue) _lastAdvance.remove(sessionId);
    file.status = status;
    notifyListeners();
  }

  /// Replace any progress from a retired session, even if the wire ID recurs.
  @override
  void beginReceive({required String sessionId, required Iterable<String> fileIds}) {
    _lastAdvance.remove(sessionId);
    _sessionMap[sessionId] = {for (final id in fileIds) id: FileTransfer(FileStatus.queue)};
    notifyListeners();
  }

  /// Sets the status of multiple files at once, notifying listeners only once.
  @override
  void setStatuses({required String sessionId, required Map<String, FileStatus> statuses}) {
    final files = _sessionMap.putIfAbsent(sessionId, () => {});
    for (final entry in statuses.entries) {
      files.putIfAbsent(entry.key, () => FileTransfer(entry.value)).status = entry.value;
    }
    notifyListeners();
  }

  @override
  void setProgress({required String sessionId, required String fileId, required double progress}) {
    final file = _sessionMap.putIfAbsent(sessionId, () => {}).putIfAbsent(fileId, () => FileTransfer(FileStatus.queue));
    if (file._size > 0 && progress > 0 && progress <= 1) {
      final bytes = (progress * file._size).round();
      if (bytes > file._maxBytes) {
        file._maxBytes = bytes;
        file._advancedAt = _now;
        _lastAdvance[sessionId] = file;
      }
    }
    file.progress = progress;
    notifyListeners();
  }

  @override
  FileStatus getStatus({required String sessionId, required String fileId}) {
    return _sessionMap[sessionId]?[fileId]?.status ?? FileStatus.queue;
  }

  @override
  Iterable<FileStatus> getStatuses(String sessionId) {
    return _sessionMap[sessionId]?.values.map((file) => file.status) ?? const [];
  }

  @override
  double getProgress({required String sessionId, required String fileId}) {
    return _sessionMap[sessionId]?[fileId]?.progress ?? 0.0;
  }

  @override
  void removeSession(String sessionId) {
    _lastAdvance.remove(sessionId);
    _sessionMap.remove(sessionId);
    notifyListeners();
  }

  void removeAllSessions() {
    _lastAdvance.clear();
    _sessionMap.clear();
    notifyListeners();
  }

  /// Only for debug purposes
  Map<String, Map<String, FileTransfer>> getData() {
    return _sessionMap;
  }
}
