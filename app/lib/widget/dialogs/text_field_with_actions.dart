// Modified by Cedarflake for Kaze: edit named settings in a dialog from the full row.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:routerino/routerino.dart';

class TextFieldWithActions extends StatefulWidget {
  final IconData icon;
  final String name;
  final String? hint;
  final bool Function(String)? validate;
  final String? validationMessage;
  final TextEditingController controller;
  final bool allowEmpty;

  /// Called while typing. Cancellation does not undo this callback's effects.
  final ValueChanged<String>? onChanged;

  /// Called on confirmation. Cancellation always restores the original text in the controller.
  final ValueChanged<String>? onSubmitted;
  final List<Widget> actions;

  const TextFieldWithActions({
    required this.icon,
    required this.name,
    this.hint,
    this.validate,
    this.validationMessage,
    required this.controller,
    this.allowEmpty = true,
    this.onChanged,
    this.onSubmitted,
    this.actions = const [],
  });

  @override
  State<TextFieldWithActions> createState() => _TextFieldWithActionsState();
}

class _TextFieldWithActionsState extends State<TextFieldWithActions> {
  bool canSubmit(String text) => (widget.allowEmpty || text.trim().isNotEmpty) && (widget.validate?.call(text.trim()) ?? true);

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
      icon: widget.icon,
      label: widget.name,
      description: [widget.controller.text, ?widget.hint].where((text) => text.isNotEmpty).join('\n'),
      trailing: const Icon(Icons.edit_outlined, size: 22),
      onTap: () async {
        final originalText = widget.controller.text;
        final confirmedText = await showDialog<String>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title: Text(widget.name),
              scrollable: true,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: widget.controller,
                    textAlign: TextAlign.start,
                    onChanged: widget.onChanged,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (text) => canSubmit(text ?? '') ? null : widget.validationMessage,
                    autofocus: true,
                    onFieldSubmitted: (text) {
                      if (canSubmit(text)) {
                        dialogContext.pop(text);
                      }
                    },
                  ),
                  if (widget.actions.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(children: widget.actions),
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => dialogContext.pop(),
                  child: Text(t.general.cancel),
                ),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: widget.controller,
                  builder: (context, value, child) => FilledButton(
                    onPressed: canSubmit(value.text) ? () => dialogContext.pop(widget.controller.text) : null,
                    child: Text(t.general.confirm),
                  ),
                ),
              ],
            );
          },
        );
        if (!mounted) {
          return;
        }
        setState(() {
          if (confirmedText != null) {
            widget.controller.text = confirmedText;
          } else {
            widget.controller.text = originalText;
          }
        });
        if (confirmedText != null) {
          widget.onSubmitted?.call(confirmedText);
        }
      },
    );
  }
}
