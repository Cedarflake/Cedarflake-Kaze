import 'package:flutter/services.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:material_ui/material_ui.dart';

class CopyableText extends StatelessWidget {
  final TextSpan? prefix;
  final String name;
  final String? value;

  const CopyableText({
    this.prefix,
    required this.name,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: value == null
          ? null
          : () async {
              await Clipboard.setData(ClipboardData(text: value!));
              if (context.mounted) {
                context.showSnackBar('Copied $name to clipboard!');
              }
            },
      child: Text.rich(
        TextSpan(
          children: [
            ?prefix,
            TextSpan(text: value ?? '-'),
          ],
        ),
      ),
    );
  }
}
