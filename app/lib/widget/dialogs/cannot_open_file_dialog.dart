// Modified by Cedarflake for Kaze: dismissal belongs to the overlay, not the history page.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:material_ui/material_ui.dart';

class CannotOpenFileDialog extends StatelessWidget {
  final String path;
  final bool canRemove;

  const CannotOpenFileDialog({required this.path, required this.canRemove, super.key});

  static Future<void> open(BuildContext context, String path, Future<void> Function()? onDeleteTap) async {
    final notice = CannotOpenFileDialog(path: path, canRemove: onDeleteTap != null);
    final remove = checkPlatformIsDesktop()
        ? await showDialog<bool>(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => notice)
        : await showTransferSheet<bool>(context, notice, minimumBottom: 12);
    if (remove == true && context.mounted) await onDeleteTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final title = t.dialogs.cannotOpenFile.title;
    final message = t.dialogs.cannotOpenFile.content(file: path);
    final actions = [
      if (canRemove)
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(t.receiveHistoryPage.entryActions.deleteFromHistory),
        ),
      TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.general.close)),
    ];
    if (checkPlatformIsDesktop()) {
      return AlertDialog(title: Text(title), content: Text(message), scrollable: true, actions: actions);
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(message),
          const SizedBox(height: 16),
          Wrap(alignment: WrapAlignment.end, spacing: 8, children: actions),
        ],
      ),
    );
  }
}
