import 'package:flutter/services.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:material_ui/material_ui.dart';

extension ClipboardFeedback on BuildContext {
  Future<void> copyWithFeedback(String text, {bool showSuccess = true}) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } catch (_) {
      if (mounted) showSnackBar(t.failures.copy);
      return;
    }
    if (mounted && showSuccess) showSnackBar(t.general.copiedToClipboard);
  }
}
