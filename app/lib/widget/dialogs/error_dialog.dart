import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:routerino/routerino.dart';

class ErrorInfoButton extends StatelessWidget {
  const ErrorInfoButton({required this.error, super.key});

  final String error;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: t.dialogs.errorDialog.title,
    icon: Icon(Symbols.info_rounded, color: Theme.of(context).colorScheme.warning, size: 20),
    onPressed: () => showDialog<void>(
      context: context,
      builder: (_) => ErrorDialog(error: error),
    ),
  );
}

class ErrorDialog extends StatelessWidget {
  final String error;

  const ErrorDialog({required this.error, super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(t.dialogs.errorDialog.title),
      content: SelectableText(error),
      actions: [
        TextButton(
          onPressed: () => context.pop(),
          child: Text(t.general.close),
        ),
      ],
    );
  }
}
