// Modified by Cedarflake for Kaze: auto-dismiss brief feedback even with an action.
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:material_ui/material_ui.dart';

extension SnackbarExt on BuildContext {
  void showSnackBar(String text, {SnackBarAction? action, EdgeInsets? margin}) {
    final scaffold = ScaffoldMessenger.maybeOf(this);
    if (scaffold == null) return;
    final floatingMargin = margin ?? (Theme.of(this).platform.isKazeDesktop ? const EdgeInsets.fromLTRB(16, 0, 16, 16) : null);
    scaffold.clearSnackBars();
    scaffold.removeCurrentSnackBar();
    scaffold.showSnackBar(
      SnackBar(
        content: Text(text),
        action: action,
        persist: false,
        behavior: floatingMargin == null ? null : SnackBarBehavior.floating,
        margin: floatingMargin,
      ),
    );
  }
}
