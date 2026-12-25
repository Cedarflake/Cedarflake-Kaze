/// Bounds outstanding platform publications, including those whose native
/// call never returned after the network coordinator timed out. We cannot
/// safely cancel an arbitrary platform write, so keep its permit until the
/// actual result arrives. Local filesystem publication does not use a permit.
class PlatformPublicationLimiter {
  final int maxInFlight;
  int _active = 0;

  PlatformPublicationLimiter({this.maxInFlight = 4}) : assert(maxInFlight > 0);

  /// Reserve before preparing or receiving a platform file. This prevents
  /// repeatedly creating new pending rows or staging copies when every
  /// available publication permit is already occupied by a stalled operation.
  PlatformPublicationLease? tryAcquire() {
    if (_active >= maxInFlight) return null;
    _active++;
    return PlatformPublicationLease._(this);
  }

  Future<T> run<T>(Future<T> Function() publish) async {
    final lease = tryAcquire();
    if (lease == null) throw StateError('Too many unresolved platform publications');
    try {
      return await publish();
    } finally {
      lease.release();
    }
  }
}

class PlatformPublicationLease {
  final PlatformPublicationLimiter _owner;
  bool _released = false;

  PlatformPublicationLease._(this._owner);

  void release() {
    if (_released) return;
    _released = true;
    _owner._active--;
  }
}
