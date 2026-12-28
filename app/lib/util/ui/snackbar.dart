// Modified by Cedarflake for Kaze: auto-dismiss brief feedback even with an action.
import 'dart:async';

import 'package:material_ui/material_ui.dart';

final _activeActions = Expando<SnackBarAction>();

extension SnackbarExt on BuildContext {
  void showSnackBar(String text, {SnackBarAction? action, int? maxLines}) {
    showSnackBarContent(
      Text(text, maxLines: maxLines, overflow: maxLines == null ? null : TextOverflow.ellipsis),
      action: action,
    );
  }

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showSnackBarContent(
    Widget content, {
    SnackBarAction? action,
    bool preserveAction = false,
    EdgeInsetsGeometry? margin,
  }) {
    final scaffold = ScaffoldMessenger.maybeOf(this);
    if (scaffold == null || (preserveAction && _activeActions[scaffold] != null)) return null;
    scaffold.clearSnackBars();
    scaffold.removeCurrentSnackBar();
    final notice = scaffold.showSnackBar(
      SnackBar(
        content: content,
        action: action,
        margin: margin,
        persist: false,
      ),
    );
    _activeActions[scaffold] = action;
    if (action != null) {
      unawaited(
        notice.closed.then((_) {
          if (_activeActions[scaffold] == action) _activeActions[scaffold] = null;
        }),
      );
    }
    return notice;
  }
}
