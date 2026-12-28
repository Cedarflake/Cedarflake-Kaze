/// The last successful edit fences older replacements. Independent appends
/// share a draft until an edit discards all or part of it.
final class DraftOrder {
  int _issued = 0;
  int _edited = 0;
  int _discarded = 0;

  DraftEdit begin({required bool replace}) => DraftEdit._(this, ++_issued, replace);

  void discard() => _discarded = _edited = ++_issued;
}

final class DraftEdit {
  DraftEdit._(this._order, this._number, this.replace);

  final DraftOrder _order;
  final int _number;
  final bool replace;

  bool get current => _number > (replace ? _order._edited : _order._discarded);

  bool accept() {
    if (!current) return false;
    if (_number > _order._edited) _order._edited = _number;
    if (replace) _order._discarded = _number;
    return true;
  }
}
