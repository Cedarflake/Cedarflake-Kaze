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
    _textController.text = widget.initialName.fileName;
  }

  String? _validatedName(String value) {
    var name = value.trim();
    if (name.isNotEmpty && !name.contains('.')) {
      name = widget.originalName.fileName.withFileNameKeepExtension(name);
    }

    var error = '';
    if (name.isEmpty) {
      error = t.sanitization.empty;
    } else if (name != name.fileName || !isAllowedFilename(name)) {
      error = t.sanitization.invalid;
    }
    if (_errorMessage != error) setState(() => _errorMessage = error);
    return error.isEmpty ? name : null;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!mounted || !TransferSteps.isCurrent(context)) return;
    final name = _validatedName(_textController.text);
    if (name != null) TransferSteps.finish(context, widget.originalName.withFileName(name));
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
          onChanged: _validatedName,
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
