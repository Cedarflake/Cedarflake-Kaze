import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// Keep the explanation next to the operation and announce it once.
class TransferNotice extends StatelessWidget {
  const TransferNotice({required this.message, this.title, this.action, this.error = true, this.centered = false, super.key});

  final String? title;
  final String message;
  final Widget? action;
  final bool error;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = error ? colors.error : colors.primary;
    final explanation = Row(
      mainAxisAlignment: centered ? MainAxisAlignment.center : MainAxisAlignment.start,
      crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Icon(error ? Symbols.error_rounded : Symbols.info_rounded, size: 20, color: accent),
        Flexible(
          fit: centered ? FlexFit.loose : FlexFit.tight,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.stretch,
            spacing: 4,
            children: [
              if (title != null) Text(title!, style: theme.textTheme.labelLargeEmphasized?.copyWith(color: accent)),
              Text(
                message,
                textAlign: centered ? TextAlign.center : null,
                textWidthBasis: centered ? TextWidthBasis.longestLine : null,
                style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              if (!centered && action != null) Align(alignment: AlignmentDirectional.centerEnd, child: action),
            ],
          ),
        ),
      ],
    );
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: centered && action != null ? Column(mainAxisSize: MainAxisSize.min, spacing: 8, children: [explanation, action!]) : explanation,
      ),
    );
  }
}
