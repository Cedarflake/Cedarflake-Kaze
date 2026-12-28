import 'dart:async';

import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;
import 'package:logging/logging.dart';

final _log = Logger('ClipboardRetention');

/// The native index verifies ownership and the exact deadline again on removal.
/// Pending entries have a single timer. Busy entries get one delayed retry
/// and then wait for a release notification, resume or the next app start.
class ClipboardRetentionQueue {
  ClipboardRetentionQueue({
    required this.restore,
    required this.expire,
    required this.onRemoved,
    required this.changes,
    this.now = DateTime.now,
  });

  final Future<List<ClipboardRetention>> Function() restore;
  final Future<Set<String>> Function(List<ClipboardRetention>) expire;
  final Future<void> Function(Set<String> paths) onRemoved;
  final Stream<void> Function() changes;
  final DateTime Function() now;

  final _scheduled = <String, ({ClipboardRetention item, DateTime when, bool retry})>{};
  final _parked = <String, ClipboardRetention>{};
  StreamSubscription<void>? _listener;
  Timer? _timer;
  bool _started = false;
  bool _running = false;
  bool _releasedDuringSweep = false;
  bool _disposed = false;

  Future<void> start() async {
    if (_started || _disposed) return;
    _started = true;
    try {
      final items = await restore();
      if (_disposed) return;
      for (final item in items) {
        _add(item);
      }
      _schedule();
    } catch (e, st) {
      _started = false;
      _log.warning('Could not load the clipboard receipt index', e, st);
    }
  }

  void track(ClipboardRetention item) {
    if (_disposed) return;
    _add(item);
    _schedule();
  }

  void _add(ClipboardRetention item) {
    if (!_parked.containsKey(item.id)) {
      _scheduled.putIfAbsent(item.id, () => (item: item, when: item.expiresAt, retry: false));
    }
  }

  void _schedule() {
    if (_disposed || _running) return;
    _timer?.cancel();
    _timer = null;
    if (_scheduled.isEmpty) return;
    final next = _scheduled.values.map((v) => v.when).reduce((a, b) => a.isBefore(b) ? a : b);
    _timer = Timer(next.difference(now()), _sweep);
  }

  void retryReleased() {
    if (_disposed) return;
    if (!_started) unawaited(start());
    if (_running) {
      _releasedDuringSweep = true;
      return;
    }
    if (_parked.isEmpty) return;
    _requeueParked();
    _schedule();
  }

  void _requeueParked() {
    final when = now().add(const Duration(seconds: 1));
    for (final item in _parked.values) {
      _scheduled[item.id] = (item: item, when: when, retry: true);
    }
    _parked.clear();
  }

  void _watchReleases() {
    try {
      _listener ??= changes().listen((_) => retryReleased(), onError: (Object e) => _log.fine('Clipboard notifications unavailable', e));
    } catch (e, st) {
      _log.fine('Clipboard notifications unavailable', e, st);
    }
  }

  Future<void> _sweep() async {
    if (_disposed || _running) return;
    _running = true;
    try {
      final time = now();
      final due = _scheduled.values.where((v) => !v.when.isAfter(time)).toList();
      if (due.isEmpty) return;
      // A file can be released after the native snapshot but before its
      // busy result returns. Subscribe before the check that can park it.
      if (due.any((v) => v.retry)) _watchReleases();
      final removed = <String>{};
      try {
        removed.addAll(await expire([for (final v in due) v.item]));
      } catch (e, st) {
        _log.warning('Could not release clipboard files', e, st);
      }
      if (_disposed) return;
      final retryAt = now().add(const Duration(minutes: 30));
      final paths = <String>{};
      for (final v in due) {
        _scheduled.remove(v.item.id);
        if (removed.contains(v.item.id)) {
          paths.add(v.item.path);
        } else if (v.retry) {
          _parked[v.item.id] = v.item;
        } else {
          _scheduled[v.item.id] = (item: v.item, when: retryAt, retry: true);
        }
      }
      if (paths.isNotEmpty) await onRemoved(paths);
    } catch (e, st) {
      _log.warning('Could not update clipboard retention state', e, st);
    } finally {
      if (_parked.isEmpty) {
        unawaited(_listener?.cancel());
        _listener = null;
      } else if (_releasedDuringSweep) {
        _requeueParked();
      }
      _releasedDuringSweep = false;
      _running = false;
      _schedule();
    }
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    unawaited(_listener?.cancel());
    _listener = null;
    _parked.clear();
    _scheduled.clear();
  }
}
