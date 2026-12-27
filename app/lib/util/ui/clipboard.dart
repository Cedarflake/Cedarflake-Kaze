import 'package:flutter/services.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:material_ui/material_ui.dart';

Future<bool> tryCopyText(String text) async {
  try {
    await Clipboard.setData(ClipboardData(text: text));
    return true;
  } catch (_) {
    return false;
  }
}

extension ClipboardFeedback on BuildContext {
  Future<void> copyWithFeedback(String text, {bool showSuccess = true}) async {
    final copied = await tryCopyText(text);
    if (!mounted) return;
    if (!copied) {
      showSnackBar(t.failures.copy);
    } else if (showSuccess) {
      showSnackBar(t.general.copiedToClipboard);
    }
  }
}
