import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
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
      onPressed: () => showDialog<void>(
        context: context,
        animationStyle: KazeMotion.modal(context),
        builder: (_) => ErrorDialog(title: feedback.title, message: feedback.hint),
      ),
    );
  }
}

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({this.title, required this.message, super.key});

  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: title == null ? null : Text(title!),
    content: Text(message),
    actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.general.close))],
  );
}

class ConnectionFailureHint extends StatelessWidget {
  const ConnectionFailureHint({required this.issue, super.key});

  final TransferIssue issue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final feedback = issue.feedback;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(feedback.title, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.error)),
            const SizedBox(height: 4),
            Text(feedback.hint, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
