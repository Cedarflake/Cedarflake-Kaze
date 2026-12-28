/// Clearing local settings requires explicit confirmation.
class SettingsReset {
  SettingsReset({required this._clearSettings});
  final Future<void> Function() _clearSettings;

  Future<bool> request({required Future<bool> Function() confirm}) async {
    if (!await confirm()) return false;
    await _clearSettings();
    return true;
  }
}
