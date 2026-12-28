import 'package:localsend_app/model/persistence/receive_history_entry.dart';

/// A local batch can publish after its listener stops. Only retain deletion
/// decisions while the listener, an upload or a queued write can use them.
class IncomingHistoryLedger {
  final _batches = <String, _IncomingBatch>{};

  int get length => _batches.length;

  IncomingHistoryListener openListener() => IncomingHistoryListener._(this);

  void _retain(String id) => (_batches[id] ??= _IncomingBatch()).owners++;

  void _release(String id) {
    final batch = _batches[id]!;
    if (--batch.owners == 0) _batches.remove(id);
  }

  /// Acquire synchronously when a receipt enters the history queue. The
  /// listener may close while an earlier deletion is still writing.
  void Function()? holdWrite(String? id) {
    if (id == null || !_batches.containsKey(id)) return null;
    _retain(id);
    return () => _release(id);
  }

  bool allows(ReceiveHistoryEntry entry) {
    final batch = _batches[entry.batchId];
    return batch == null || !batch.evicted && !batch.removed.contains(entry.id);
  }

  void remove(ReceiveHistoryEntry entry) {
    if (!entry.isOutgoing) _batches[entry.batchId]?.removed.add(entry.id);
  }

  void retireEvicted(List<ReceiveHistoryEntry> before, List<ReceiveHistoryEntry> after) {
    if (_batches.isEmpty) return;
    final missing = {
      for (final entry in before)
        if (_batches.containsKey(entry.batchId)) entry.batchId,
    };
    if (missing.isEmpty) return;
    for (final entry in after) {
      missing.remove(entry.batchId);
      if (missing.isEmpty) return;
    }
    for (final id in missing) {
      _batches[id]!.evicted = true;
    }
  }
}

class _IncomingBatch {
  int owners = 0;
  bool evicted = false;
  final removed = <String>{};
}

/// Each listener grants one upload session at a time. Older jobs can still
/// finish publishing after the next offer or a native session-end event.
class IncomingHistoryListener {
  IncomingHistoryListener._(this._ledger);

  final IncomingHistoryLedger _ledger;
  String? _current;
  bool _closed = false;
  final _uploads = <(String, String)>{};

  void accept(String id) {
    if (_closed || _current == id) return;
    endCurrent();
    _current = id;
    _ledger._retain(id);
  }

  void started(String? id, String file) {
    if (id != null && id == _current && _uploads.add((id, file))) _ledger._retain(id);
  }

  void finished(String? id, String file) {
    if (id != null && _uploads.remove((id, file))) _ledger._release(id);
  }

  void endCurrent() {
    if (_current case final id?) _ledger._release(id);
    _current = null;
  }

  void ended(String? id) {
    if (_current == id) endCurrent();
  }

  void close() {
    _closed = true;
    endCurrent();
    for (final (id, _) in _uploads) {
      _ledger._release(id);
    }
    _uploads.clear();
  }
}
