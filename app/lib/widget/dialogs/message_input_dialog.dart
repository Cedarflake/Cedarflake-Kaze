// Modified by Cedarflake for Kaze: keep the message editor bounded while typing.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';

class MessageInputDialog extends StatefulWidget {
  final String? initialText;

  const MessageInputDialog({this.initialText});

  @override
  State<MessageInputDialog> createState() => _MessageInputDialogState();
}

class _MessageInputDialogState extends State<MessageInputDialog> {
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _textController.text = widget.initialText ?? '';
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final availableHeight = MediaQuery.sizeOf(context).height - MediaQuery.viewInsetsOf(context).bottom;
    final compact = availableHeight < MediaQuery.textScalerOf(context).scale(280) || (TransferSteps.inSheetOf(context) && availableHeight < 480);
    return TransferForm(
      constraints: const BoxConstraints.tightFor(width: 520),
      insetPadding: compact ? const EdgeInsets.all(16) : null,
      title: Text(t.dialogs.messageInput.title),
      content: TextFormField(
        controller: _textController,
        keyboardType: TextInputType.multiline,
        minLines: compact ? 1 : 4,
        maxLines: compact ? 2 : 8,
        textInputAction: TextInputAction.newline,
        autofocus: true,
      ),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _textController,
          builder: (context, value, child) => FilledButton(
            onPressed: value.text.isEmpty ? null : () => TransferSteps.finish(context, value.text),
            child: Text(t.general.confirm),
          ),
        ),
      ],
    );
  }
}
