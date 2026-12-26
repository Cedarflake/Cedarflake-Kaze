// Modified by Cedarflake for Kaze: auto-dismiss brief feedback even with an action.
import 'dart:math' as math;

import 'package:localsend_app/util/native/platform_check.dart';
import 'package:material_ui/material_ui.dart';

extension SnackbarExt on BuildContext {
  void showSnackBar(String text, {SnackBarAction? action, EdgeInsets? margin}) {
    final scaffold = ScaffoldMessenger.maybeOf(this);
    if (scaffold == null) return;
    final size = MediaQuery.sizeOf(this);
    final wide = Theme.of(this).platform.isKazeDesktop || size.width > size.height || size.width >= 600;
    final width = math.min(480.0, math.max(0.0, size.width - 32));
    // The undo action reserves space above the mobile navigation bar. Material
    // accepts either a width or a margin, so keep that clearance in its insets.
    if (wide && margin != null) {
      final inset = math.max((size.width - width) / 2, math.max(margin.left, margin.right));
      margin = margin.copyWith(left: inset, right: inset);
    }
    scaffold.clearSnackBars();
    scaffold.removeCurrentSnackBar();
    scaffold.showSnackBar(
      SnackBar(
        content: Text(text),
        action: action,
        persist: false,
        behavior: wide || margin != null ? SnackBarBehavior.floating : null,
        width: wide && margin == null ? width : null,
        margin: margin,
      ),
    );
  }
}
