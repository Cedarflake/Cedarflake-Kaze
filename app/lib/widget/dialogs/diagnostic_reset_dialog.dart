import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';

class DiagnosticResetDialog extends StatelessWidget {
  const DiagnosticResetDialog._(this.identity);

  final bool identity;

  static Future<bool> confirm(BuildContext context, {required bool identity}) async {
    if (ModalRoute.isCurrentOf(context) != true) return false;
    final confirmed = await openTransferPanel<bool>(context, DiagnosticResetDialog._(identity));
    return confirmed == true && context.mounted && ModalRoute.isCurrentOf(context) == true;
  }

  @override
  Widget build(BuildContext context) {
    final labels = t.diagnostics;
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: Text(identity ? labels.resetIdentity : labels.clearSettings),
      content: Text(identity ? labels.resetWarning : labels.clearWarning),
      actions: [
        TextButton(onPressed: () => TransferSteps.finish(context, false), child: Text(t.general.cancel)),
        FilledButton(onPressed: () => TransferSteps.finish(context, true), child: Text(t.general.confirm)),
      ],
    );
  }
}
