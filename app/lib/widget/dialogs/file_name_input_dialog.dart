import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/filename_policy.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:material_ui/material_ui.dart';

class FileNameInputDialog extends StatefulWidget {
  final String originalName;
  final String initialName;

  const FileNameInputDialog({
    required this.originalName,
    required this.initialName,
  });

  @override
  State<FileNameInputDialog> createState() => _FileNameInputDialogState();
}

class _FileNameInputDialogState extends State<FileNameInputDialog> {
  final _textController = TextEditingController();
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _textController.text = widget.initialName;
  }

  bool _validate(String input) {
    if (input.isEmpty) {
      setState(() {
        _errorMessage = t.sanitization.empty;
      });
      return false;
    }

    if (!isAllowedFilename(input)) {
      setState(() {
        _errorMessage = t.sanitization.invalid;
      });
      return false;
    }

    if (_errorMessage.isNotEmpty) {
      setState(() {
        _errorMessage = '';
      });
    }

    return true;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    if (mounted && TransferSteps.isCurrent(context)) {
      String input = _textController.text.trim();

      if (!_validate(input)) {
        return;
      }

      if (!input.contains('.') && widget.originalName.contains('.')) {
        // user forgot extension, we fix it
        input = input.withExtension(widget.originalName.extension);
      }
      TransferSteps.finish(context, input);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TransferForm(
      constraints: transferEditorConstraints,
      insetPadding: transferEditorInsets,
      title: Text(t.dialogs.fileNameInput.title),
      description: Text(t.dialogs.fileNameInput.original(original: widget.originalName)),
      content: SizedBox(
        width: 400,
        child: TextFormField(
          controller: _textController,
          autofocus: true,
          decoration: InputDecoration(errorText: _errorMessage.isEmpty ? null : _errorMessage, errorMaxLines: 3),
          onChanged: (value) => _validate(value.trim()),
          onEditingComplete: _submit,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: _errorMessage.isEmpty ? _submit : null,
          child: Text(t.general.confirm),
        ),
      ],
    );
  }
}
