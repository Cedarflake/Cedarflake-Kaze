import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class ErrorInfoButton extends StatelessWidget {
  const ErrorInfoButton({required this.issue, super.key});

  final TransferIssue issue;

  @override
  Widget build(BuildContext context) {
    final feedback = issue.feedback;
    return IconButton(
      tooltip: feedback.title,
      icon: Icon(Symbols.info_rounded, color: Theme.of(context).colorScheme.error, size: 20),
      onPressed: () => openTransferPanel<void>(context, ErrorDialog(title: feedback.title, message: feedback.hint)),
    );
  }
}

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({required this.title, required this.message, super.key});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => TransferForm(
    title: Text(title),
    content: Text(message),
    actions: [TextButton(onPressed: () => TransferSteps.finish(context), child: Text(t.general.close))],
  );
}

class ConnectionFailureHint extends StatelessWidget {
  const ConnectionFailureHint({required this.issue, super.key});

  final TransferIssue issue;

  @override
  Widget build(BuildContext context) {
    final feedback = issue.feedback;
    return TransferNotice(title: feedback.title, message: feedback.hint);
  }
}
