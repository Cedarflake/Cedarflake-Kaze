/// A local diagnostic reset is an explicit confirmed intent. The actual
/// persistence implementation is injected; the independent running-state
/// reconciliation and durability audit remain follow-up work.
class SettingsReset {
  SettingsReset({required this._clearSettings});
  final Future<void> Function() _clearSettings;

  Future<bool> request({required Future<bool> Function() confirm}) async {
    if (!await confirm()) return false;
    await _clearSettings();
    return true;
  }
}
