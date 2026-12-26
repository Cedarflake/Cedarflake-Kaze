import 'package:localsend_app/util/ui/clipboard.dart';
import 'package:material_ui/material_ui.dart';

class CopyableText extends StatelessWidget {
  final TextSpan? prefix;
  final String? value;

  const CopyableText({
    this.prefix,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: value == null ? null : () => context.copyWithFeedback(value!),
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
