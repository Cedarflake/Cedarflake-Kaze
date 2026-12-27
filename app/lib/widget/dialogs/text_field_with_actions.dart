// Modified by Cedarflake for Kaze: keep unconfirmed edits local to the panel.
import 'dart:async';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

typedef SettingSuggestion = ({String label, IconData icon, FutureOr<String?> Function() read});

class TextFieldWithActions extends StatelessWidget {
  const TextFieldWithActions({
    required this.icon,
    required this.name,
    required this.controller,
    required this.onSubmitted,
    this.hint,
    this.validate,
    this.validationMessage,
    this.allowEmpty = true,
    this.keyboardType,
    this.suggestions = const [],
    super.key,
  });

  final IconData icon;
  final String name;
  final String? hint;
  final bool Function(String)? validate;
  final String? validationMessage;
  final TextEditingController controller;
  final bool allowEmpty;
  final TextInputType? keyboardType;
  final Future<void> Function(String value) onSubmitted;
  final List<SettingSuggestion> suggestions;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<TextEditingValue>(
    valueListenable: controller,
    builder: (context, value, _) {
      final description = [value.text, ?hint].where((text) => text.isNotEmpty).join('\n');
      return SettingsRow(
        icon: icon,
        label: name,
        description: description.isEmpty ? null : description,
        trailing: const Icon(Symbols.edit_rounded, size: 22),
        onTap: () => openTransferPanel<void>(
          context,
          _SettingEditor(
            field: this,
            initialValue: value.text,
            save: (text) async {
              await onSubmitted(text);
              if (context.mounted) controller.text = text;
            },
          ),
        ),
      );
    },
  );
}

class _SettingEditor extends StatefulWidget {
  const _SettingEditor({required this.field, required this.initialValue, required this.save});

  final TextFieldWithActions field;
  final String initialValue;
  final Future<void> Function(String text) save;

  @override
  State<_SettingEditor> createState() => _SettingEditorState();
}

class _SettingEditorState extends State<_SettingEditor> {
  late final _draft = TextEditingController(text: widget.initialValue);
  bool _saving = false;
  bool _saved = false;
  String? _error;
  int _revision = 0;

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  bool _valid(String text) => (widget.field.allowEmpty || text.trim().isNotEmpty) && (widget.field.validate?.call(text.trim()) ?? true);

  Future<void> _suggest(SettingSuggestion suggestion) async {
    final request = ++_revision;
    String? result;
    try {
      result = await suggestion.read();
    } catch (_) {
      result = null;
    }
    if (!mounted || request != _revision || !TransferSteps.isCurrent(context)) return;
    if (result == null || result.trim().isEmpty) {
      setState(() => _error = t.failures.deviceName);
      return;
    }
    _draft.value = TextEditingValue(
      text: result,
      selection: TextSelection.collapsed(offset: result.length),
    );
    if (_error != null) setState(() => _error = null);
  }

  Future<void> _submit() async {
    if (_saving || _saved || !mounted || !TransferSteps.isCurrent(context) || !_valid(_draft.text)) return;
    _revision++;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.save(_draft.text.trim());
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = t.failures.setting;
        });
      }
      return;
    }
    if (!mounted) return;
    if (TransferSteps.isCurrent(context)) {
      TransferSteps.finish(context);
    } else {
      setState(() => _saved = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final field = widget.field;
    return PopScope(
      canPop: !_saving || _saved,
      child: TransferForm(
        closeWhenCurrent: _saved,
        constraints: TransferForm.deviceConstraints(context),
        title: Text(field.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Semantics(
              label: field.name,
              child: TextFormField(
                autofocus: true,
                controller: _draft,
                keyboardType: field.keyboardType,
                textInputAction: TextInputAction.done,
                readOnly: _saving,
                decoration: const InputDecoration(errorMaxLines: 5),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (text) => _valid(text ?? '') ? null : field.validationMessage,
                onChanged: (_) {
                  _revision++;
                  if (_error != null) setState(() => _error = null);
                },
                onEditingComplete: _submit,
              ),
            ),
            if (field.suggestions.isNotEmpty)
              Wrap(
                spacing: 8,
                children: [
                  for (final suggestion in field.suggestions)
                    TextButton.icon(
                      onPressed: _saving ? null : () => _suggest(suggestion),
                      icon: Icon(suggestion.icon),
                      label: Text(suggestion.label),
                    ),
                ],
              ),
            if (_error case final message?) TransferNotice(message: message),
          ],
        ),
        actions: [
          TextButton(onPressed: _saving ? null : () => TransferSteps.finish(context), child: Text(t.general.cancel)),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _draft,
            builder: (context, value, child) => FilledButton(
              onPressed: !_saving && _valid(value.text) ? _submit : null,
              child: LoadingContent.action(busy: _saving && !_saved, semanticsLabel: t.general.save, content: Text(t.general.save)),
            ),
          ),
        ],
      ),
    );
  }
}
