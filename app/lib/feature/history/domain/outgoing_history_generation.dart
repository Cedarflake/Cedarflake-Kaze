/// One entry per live sender or unsettled receipt. A batch is identified
/// by its local object as well as its persisted ID, even after ID reuse.
class OutgoingHistoryLedger {
  final _batches = <String, OutgoingHistoryBatch>{};

  OutgoingHistoryBatch open(String id) {
    if (id.isEmpty || _batches.containsKey(id)) throw StateError('Invalid or duplicate outgoing batch');
    return _batches[id] = OutgoingHistoryBatch._(id, this);
  }

  OutgoingHistoryBatch? operator [](String id) => _batches[id];
  int get length => _batches.length;

  void clear() {
    for (final batch in _batches.values) {
      batch.generation.suppressCurrent();
    }
  }
}

class OutgoingHistoryBatch {
  OutgoingHistoryBatch._(this.id, this._ledger);

  final String id;
  final OutgoingHistoryLedger _ledger;
  final generation = OutgoingHistoryGeneration();
  DateTime? _lastCaptured;
  int? _legacyEnd;
  bool _retired = false;
  int _holds = 0;

  bool get retired => _retired;
  DateTime? get lastCaptured => _lastCaptured;

  DateTime timestamp(int? endTime) =>
      DateTime.fromMillisecondsSinceEpoch(endTime ?? (_legacyEnd ??= DateTime.now().millisecondsSinceEpoch), isUtc: true);

  /// The latest retry can supersede a snapshot while its write is still
  /// queued. Each distinct snapshot holds its own reference until settled.
  void capture(DateTime timestamp) {
    if (_retired || _lastCaptured != null && !timestamp.isAfter(_lastCaptured!)) throw StateError('Stale outgoing capture');
    _lastCaptured = timestamp;
    _holds++;
  }

  void release() {
    if (_holds == 0) throw StateError('Unbalanced outgoing receipt release');
    _holds--;
    _collect();
  }

  void retire() {
    _retired = true;
    _collect();
  }

  void _collect() {
    if (_retired && _holds == 0 && identical(_ledger[id], this)) _ledger._batches.remove(id);
  }
}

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
