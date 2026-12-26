import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

const transferTileShape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16)));

const transferDetailPadding = EdgeInsets.all(16);
const transferWideDetailPadding = EdgeInsets.all(24);
const transferEditorConstraints = BoxConstraints(maxWidth: 448);
const transferEditorInsets = EdgeInsets.all(24);

/// Keep icons and tap targets in the same columns even with desktop tap sizing.
class TransferTileSlot extends SizedBox {
  const TransferTileSlot({required super.child, super.key}) : super.square(dimension: kMinInteractiveDimension);
}

class TransferPlaceholder extends StatelessWidget {
  const TransferPlaceholder({required this.icon, required this.title, required this.hint});

  final IconData icon;
  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: colors.surfaceContainerHigh,
          foregroundColor: colors.onSurfaceVariant,
          child: Icon(icon, size: 30),
        ),
        const SizedBox(height: 16),
        Text(title, textAlign: TextAlign.center, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          hint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

// The protocol uses forward slashes even on Windows. Keep the distinguishing
// filename on the first line and its directory beside the size.
String transferFileDetails(String name, String details, {bool isMessage = false}) {
  if (isMessage) return details;
  final separator = name.lastIndexOf('/');
  return separator <= 0 ? details : '$details · ${ReceivedContent.displayName(name.substring(0, separator))}';
}

Widget transferItemTitle(String name, {required TextStyle? style, bool isMessage = false, bool tooltip = false}) {
  if (!isMessage && name.contains('/')) return TransferFileName(name, style: style);
  final label = isMessage ? name : ReceivedContent.displayName(name);
  final title = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: style);
  return tooltip ? Tooltip(message: label, child: title) : title;
}

class TransferFileName extends StatelessWidget {
  const TransferFileName(this.name, {this.style, super.key});

  final String name;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final label = ReceivedContent.displayName(name);
    final filename = p.posix.basename(label);
    final extension = p.posix.extension(filename);
    final stem = filename.substring(0, filename.length - extension.length);
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        label: label,
        excludeSemantics: true,
        child: extension.isEmpty || stem.isEmpty
            ? Text(filename, style: style, maxLines: 1, overflow: TextOverflow.ellipsis)
            : LayoutBuilder(
                builder: (context, constraints) => Row(
                  children: [
                    Flexible(
                      child: Text(stem, style: style, maxLines: 1, overflow: TextOverflow.ellipsis, textWidthBasis: TextWidthBasis.longestLine),
                    ),
                    // A long suffix must leave room for the name, even at large text scales.
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: constraints.maxWidth * .5),
                      child: Text(extension, style: style, textDirection: TextDirection.ltr, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

/// Match the trailing slot of the adjacent section's IconButton.
class TransferRowArrow extends StatelessWidget {
  const TransferRowArrow({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: kMinInteractiveDimension,
    child: Icon(Symbols.chevron_right_rounded),
  );
}

class TransferSectionHeader extends StatelessWidget {
  final String title;
  final String? detail;
  final List<Widget> actions;
  final int? titleMaxLines;

  const TransferSectionHeader({required this.title, required this.actions, this.detail, this.titleMaxLines, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heading = Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      maxLines: titleMaxLines,
      overflow: titleMaxLines == null ? null : TextOverflow.ellipsis,
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Expanded(
            child: detail == null
                ? heading
                : Wrap(
                    spacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      heading,
                      Text(detail!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    ],
                  ),
          ),
          ...actions,
        ],
      ),
    );
  }
}

class TransferBanner extends StatelessWidget {
  const TransferBanner({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.offline = false,
    this.compact = false,
    this.tonal = false,
    super.key,
  });

  final bool compact;
  final bool offline;
  final bool tonal;
  final String title;
  final Widget? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: tonal ? colors.secondaryContainer : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: CustomPaint(
          painter: _Breeze(colors.primary),
          child: Padding(
            padding: compact ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8) : const EdgeInsets.fromLTRB(16, 28, 16, 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (offline)
                  Icon(Symbols.wifi_off_rounded, color: colors.error, size: 48)
                else
                  Transform.rotate(angle: -0.55, child: Icon(Symbols.send_rounded, fill: 1, color: colors.primary, size: 48)),
                SizedBox(
                  height: compact
                      ? 6
                      : subtitle == null
                      ? 16
                      : 12,
                ),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: tonal ? colors.onSecondaryContainer : colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (subtitle != null) ...[const SizedBox(height: 4), subtitle!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Breeze extends CustomPainter {
  final Color color;

  const _Breeze(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final d = i * 9.0;
      paint.color = color.withValues(alpha: .17 - i * .04);
      final path = Path()
        ..moveTo(-2, h * .30 + 2 * d)
        ..cubicTo(w * .16, h * .24 + d, w * .24, h * .77 + d, w * .42 - d, h * .43 + d)
        ..moveTo(w * .60 + d, h * .30 - d)
        ..cubicTo(w * .76, h * .05 - d, w * .85, h * .57 + d, w + 2, h * .42 + d);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_Breeze oldDelegate) => oldDelegate.color != color;
}

class TransferSourceButton extends StatelessWidget {
  const TransferSourceButton({
    required this.option,
    required this.onPick,
    this.primary = false,
    this.label,
    this.icon,
    this.compact = false,
    super.key,
  });

  final FilePickerOption option;
  final ValueChanged<FilePickerOption> onPick;
  final bool primary;
  final bool compact;
  final String? label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final padding = compact ? const EdgeInsets.symmetric(horizontal: 2) : null;
    final glyph = Icon(icon ?? option.icon, size: primary && !compact ? null : 18);
    final text = Text(label ?? option.label, textAlign: TextAlign.center);
    if (primary) {
      return FilledButton.icon(
        onPressed: () => onPick(option),
        style: compact ? FilledButton.styleFrom(padding: padding) : null,
        icon: glyph,
        label: text,
      );
    }
    return FilledButton.tonalIcon(
      onPressed: () => onPick(option),
      style: FilledButton.styleFrom(
        backgroundColor: colors.surfaceContainerHigh,
        foregroundColor: colors.onSurface,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 14),
      ),
      icon: glyph,
      label: text,
    );
  }
}
