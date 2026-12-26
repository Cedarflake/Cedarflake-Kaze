import 'dart:async';

import 'package:localsend_isolates/src/task/server/storage/file_save_target.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_work_limiter.dart';
import 'package:localsend_isolates/util/future_queue.dart';

/// Serializes attempts at one file, and retires their destination only after
/// the last writer has released it. A session can end during any of these steps.
class FileSaveQueue extends FutureQueue {
  FileSaveQueue({required super.onError});

  FileSaveTarget? _target;
  ReceiveWorkLease? _work;

  // A checksum retry reuses both its target and its reservation. A retired
  // queue can release a reservation only after cleanup or publication ends.
  void reserveWork(ReceiveWorkLimiter limiter, {required bool platform}) {
    _work ??= limiter.acquire(platform: platform);
  }

  void releaseCompletedWork() {
    if (_target != null) return;
    _work?.release();
    _work = null;
  }

  Completer<void>? _retirement;
  bool _retirementReady = false;

  Future<FileSaveTarget> prepare(Future<FileSaveTarget> Function() create) async {
    _retirementReady = false;
    final previous = _target;
    final target = previous == null ? await create() : await reopenFileSaveTarget(previous);
    _target = target;
    return target;
  }

  void _releaseRetirement() {
    _retirementReady = true;
    final retirement = _retirement;
    if (retirement != null && !retirement.isCompleted) retirement.complete();
  }

  /// The writer has closed and its verified (or uncertain) copy is retained.
  /// A later asynchronous platform publication can no longer expose this
  /// target to cleanup. Do not make an unrelated new session wait for it.
  void markWritten() {
    _target = null;
    _releaseRetirement();
  }

  /// Discards a failed attempt that will not be retried. Called only from its
  /// queued action after the Rust writer has finished (including on error).
  Future<void> discardIncomplete() async {
    final target = _target;
    _target = null;
    try {
      if (target == null) return;
      await discardIncompleteFileSaveTarget(target);
    } finally {
      releaseCompletedWork();
      _releaseRetirement();
    }
  }

  /// Completes when the writer releases its incomplete target and cleanup
  /// finishes, or the target is irrevocably retained for publication/recovery.
  /// Publication itself may complete later and must report its real result.
  Future<void> retire() {
    final previous = _retirement;
    if (previous != null) return previous.future;
    final retired = Completer<void>();
    _retirement = retired;
    // The session is over, so unstarted retry attempts no longer need targets.
    clear();
    if (_retirementReady) {
      retired.complete();
    } else {
      add(discardIncomplete);
    }
    return retired.future;
  }
}
