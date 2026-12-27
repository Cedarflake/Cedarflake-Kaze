// Modified by Cedarflake for Kaze: dismissal belongs to the overlay, not the history page.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';

class CannotOpenFileDialog extends StatelessWidget {
  final String path;
  final bool canRemove;

  const CannotOpenFileDialog({required this.path, required this.canRemove, super.key});

  static Future<void> open(BuildContext context, String path, Future<void> Function()? onDeleteTap) async {
    final notice = CannotOpenFileDialog(path: path, canRemove: onDeleteTap != null);
    final remove = await openTransferPanel<bool>(context, notice);
    if (remove == true && context.mounted) await onDeleteTap?.call();
  }

  @override
  Widget build(BuildContext context) => TransferForm(
    constraints: TransferForm.deviceConstraints(context),
    title: Text(t.dialogs.cannotOpenFile.title),
    content: Text(t.dialogs.cannotOpenFile.content(file: path)),
    actions: [
      if (canRemove)
        TextButton(
          onPressed: () => TransferSteps.finish(context, true),
          child: Text(t.receiveHistoryPage.entryActions.deleteFromHistory),
        ),
      TextButton(onPressed: () => TransferSteps.finish(context), child: Text(t.general.close)),
    ],
  );
}
