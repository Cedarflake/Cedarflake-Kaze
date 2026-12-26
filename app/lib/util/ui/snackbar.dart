// Modified by Cedarflake for Kaze: auto-dismiss brief feedback even with an action.
import 'package:material_ui/material_ui.dart';

extension SnackbarExt on BuildContext {
  void showSnackBar(String text, {SnackBarAction? action, EdgeInsets? margin, int? maxLines}) {
    final scaffold = ScaffoldMessenger.maybeOf(this);
    if (scaffold == null) return;
    scaffold.clearSnackBars();
    scaffold.removeCurrentSnackBar();
    scaffold.showSnackBar(
      SnackBar(
        content: Text(text, maxLines: maxLines, overflow: maxLines == null ? null : TextOverflow.ellipsis),
        action: action,
        persist: false,
        behavior: margin == null ? null : SnackBarBehavior.floating,
        margin: margin,
      ),
    );
  }
}
