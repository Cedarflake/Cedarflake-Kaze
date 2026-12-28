/// One local batch. The sender advances the end time on each retry, even
/// if the wall clock moves backwards. Clear and deletion use that order.
class OutgoingHistoryGeneration {
  DateTime? _latestObserved;
  DateTime? _settled;
  final _observedFiles = <String>{};
  final _hiddenUntilRetry = <String>{};
  final _explicitlyDeleted = <String>{};

  bool isSettled(DateTime generation) =>
      (_settled != null && !generation.isAfter(_settled!)) || (_latestObserved != null && generation.isBefore(_latestObserved!));

  bool admit(DateTime generation, Iterable<String> fileIds, Set<String> retryFileIds) {
    if (isSettled(generation)) {
      return false;
    }
    if (_latestObserved == null || generation.isAfter(_latestObserved!)) {
      _latestObserved = generation;
      _observedFiles
        ..clear()
        ..addAll(fileIds);
      // A clear or disabled recording hides old results. Only files actually
      // retried in a later terminal can be recorded again. An explicit
      // per-file deletion remains a tombstone for this batch's lifetime.
      _hiddenUntilRetry.removeAll(retryFileIds);
    }
    return true;
  }

  void observeCommitted(DateTime generation, Iterable<String> fileIds) {
    if (_latestObserved == null || generation.isAfter(_latestObserved!)) {
      _latestObserved = generation;
      _observedFiles
        ..clear()
        ..addAll(fileIds);
    }
    settle(generation);
  }

  void settle(DateTime generation) {
    if (_settled == null || generation.isAfter(_settled!)) _settled = generation;
  }

  void suppressCurrent() {
    _hiddenUntilRetry.addAll(_observedFiles);
    final generation = _latestObserved;
    if (generation != null) settle(generation);
  }

  void clearVisible(Iterable<String> fileIds) => _hiddenUntilRetry.addAll(fileIds);

  void deleteFile(String fileId) => _explicitlyDeleted.add(fileId);

  bool includes(String fileId) => !_hiddenUntilRetry.contains(fileId) && !_explicitlyDeleted.contains(fileId);
}
