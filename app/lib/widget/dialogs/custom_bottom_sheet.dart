import 'package:material_ui/material_ui.dart';

/// Content for the shared native Material 3 transfer sheet. The route owns
/// the drag handle, shape, safe area and motion rather than drawing a second
/// bottom-sheet surface with a centered heading.
class CustomBottomSheet extends StatelessWidget {
  final String title;
  final String? description;
  final Widget child;
  const CustomBottomSheet({required this.title, required this.description, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: theme.textTheme.titleLarge, textAlign: TextAlign.start),
          if (description != null) ...[
            const SizedBox(height: 12),
            Text(description!, style: theme.textTheme.bodyMedium, textAlign: TextAlign.start),
          ],
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
