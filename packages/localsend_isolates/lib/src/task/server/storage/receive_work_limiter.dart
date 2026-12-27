/// Budgets unfinished receive work, including operations that outlive their
/// listener. A gallery or document publication uses both kinds of capacity.
class ReceiveWorkLimiter {
  static final shared = ReceiveWorkLimiter();

  ReceiveWorkLimiter({this.maxInFlight = 16, this.maxPlatform = 4}) : assert(maxInFlight > 0), assert(maxPlatform > 0);

  final int maxInFlight;
  final int maxPlatform;
  int _active = 0;
  int _platform = 0;

  ReceiveWorkLease acquire({required bool platform}) {
    if (_active >= maxInFlight) throw StateError('Too many unresolved receive operations');
    if (platform && _platform >= maxPlatform) throw StateError('Too many unresolved platform publications');
    _active++;
    if (platform) _platform++;
    return ReceiveWorkLease._(this, platform);
  }
}

class ReceiveWorkLease {
  final ReceiveWorkLimiter _owner;
  final bool _platform;
  bool _released = false;

  ReceiveWorkLease._(this._owner, this._platform);

  void release() {
    if (_released) return;
    _released = true;
    _owner._active--;
    if (_platform) _owner._platform--;
  }
}
