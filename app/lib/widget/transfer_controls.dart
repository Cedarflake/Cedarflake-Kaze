import 'dart:math' as math;

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

const transferTileShape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16)));

const transferPaneHeaderPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 12);
const transferDetailPadding = EdgeInsets.all(16);
const transferWideDetailPadding = EdgeInsets.all(24);
const transferEditorConstraints = BoxConstraints(maxWidth: 448);
const transferEditorInsets = EdgeInsets.all(24);

/// Keep icons and tap targets in the same columns even with desktop tap sizing.
class TransferTileSlot extends SizedBox {
  const TransferTileSlot({required super.child, super.key}) : super.square(dimension: kMinInteractiveDimension);
}

class TransferPlaceholder extends StatelessWidget {
  const TransferPlaceholder({required this.title, required this.hint, this.icon});

  final IconData? icon;
  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          CircleAvatar(
            radius: 32,
            backgroundColor: colors.surfaceContainerHigh,
            foregroundColor: colors.onSurfaceVariant,
            child: Icon(icon, size: 30),
          ),
          const SizedBox(height: 16),
        ],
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
  if (!isMessage && (name.contains('/') || tooltip)) return TransferFileName(name, style: style, wholeIfFits: !name.contains('/'));
  final label = isMessage ? name : ReceivedContent.displayName(name);
  final title = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: style);
  return tooltip ? Tooltip(message: label, child: title) : title;
}

class TransferFileName extends StatelessWidget {
  const TransferFileName(this.name, {this.style, this.wholeIfFits = false, super.key});

  final bool wholeIfFits;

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
                builder: (context, constraints) {
                  if (wholeIfFits &&
                      TextPainter.computeWidth(
                            text: TextSpan(text: filename, style: DefaultTextStyle.of(context).style.merge(style)),
                            textDirection: Directionality.of(context),
                            textScaler: MediaQuery.textScalerOf(context),
                            locale: Localizations.maybeLocaleOf(context),
                          ) <=
                          constraints.maxWidth) {
                    return Text(filename, style: style, maxLines: 1, overflow: TextOverflow.ellipsis);
                  }
                  return Row(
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
                  );
                },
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
    final heading = Semantics(
      header: true,
      child: Text(
        title,
        style: WorkspaceSurface.hasCompactHeight(context) || MediaQuery.textScalerOf(context).scale(16) > 20
            ? theme.textTheme.titleMediumEmphasized
            : theme.textTheme.titleLargeEmphasized?.copyWith(fontWeight: FontWeight.w600),
        maxLines: titleMaxLines,
        overflow: titleMaxLines == null ? null : TextOverflow.ellipsis,
      ),
    );
    final summary = detail == null ? null : Text(detail!, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant));
    final stacked = summary != null && actions.isNotEmpty && WorkspaceSurface.hasLargeText(context);
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Expanded(
            child: summary == null || stacked
                ? heading
                : Wrap(
                    spacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [heading, summary],
                  ),
          ),
          ...actions,
        ],
      ),
    );
    if (!stacked) return row;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [row, summary]);
  }
}

/// Keep the device silhouette stable when a recipient is selected.
class TransferEmblem extends StatelessWidget {
  const TransferEmblem({required this.icon, this.active = false, this.size = 40, this.offline = false, this.muted = false, super.key});

  final bool muted;

  static final _shape = MaterialShapeBorder(shape: MaterialShapes.cookie12Sided);

  final IconData icon;
  final bool active;
  final double size;
  final bool offline;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox.square(
      dimension: size,
      child: Material(
        animationDuration: KazeMotion.reduced(context) ? Duration.zero : Durations.short4,
        shape: _shape,
        color: muted
            ? colors.surfaceContainerHighest
            : offline
            ? colors.errorContainer
            : active
            ? colors.primary
            : colors.secondaryContainer,
        child: Icon(
          icon,
          size: size * .52,
          color: muted
              ? colors.onSurfaceVariant
              : offline
              ? colors.onErrorContainer
              : active
              ? colors.onPrimary
              : colors.onSecondaryContainer,
        ),
      ),
    );
  }
}

class TransferBanner extends StatelessWidget {
  const TransferBanner({
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.compact = false,
    super.key,
  });

  final bool compact;
  final IconData icon;
  final String title;
  final Widget? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final largeText = compact && WorkspaceSurface.hasLargeText(context);
    return Material(
      color: colors.primaryContainer,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: CustomPaint(
          painter: largeText ? null : _Breeze(colors.onPrimaryContainer),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: compact ? 12 : 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TransferEmblem(icon: icon, active: true, size: compact ? 48 : 64),
                SizedBox(height: compact ? 8 : 16),
                Text(
                  title,
                  style: (largeText ? theme.textTheme.titleMediumEmphasized : theme.textTheme.titleLargeEmphasized)?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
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

String _sourceLabel(FilePickerOption option) => option == FilePickerOption.file ? t.sendTab.selectFiles : option.label;

class TransferSourceGroup extends StatelessWidget {
  const TransferSourceGroup.media({required this.options, required this.onPick, super.key}) : _media = true;
  const TransferSourceGroup.files({required this.options, required this.onPick, super.key}) : _media = false;

  final bool _media;
  final List<FilePickerOption> options;
  final ValueChanged<FilePickerOption> onPick;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final short = WorkspaceSurface.hasCompactHeight(context);
      final theme = Theme.of(context).textTheme;
      final labels = options.map(_sourceLabel).join('\n');
      // Measure the longest translated label once for the whole group.
      double labelWidth(TextStyle style) => TextPainter.computeWidth(
        text: TextSpan(
          text: labels,
          style: MediaQuery.boldTextOf(context) ? style.copyWith(fontWeight: FontWeight.bold) : style,
        ),
        textDirection: Directionality.of(context),
        locale: Localizations.maybeLocaleOf(context),
        textScaler: MediaQuery.textScalerOf(context),
      ).ceilToDouble();

      // Small and medium expressive buttons use different icons and padding.
      final minWidth = math.max(_media ? 94.0 : 120.0, labelWidth(theme.labelLarge!) + 20 + 8 + 2 * 4);
      const gap = 8.0;
      final available = ((constraints.maxWidth + gap) / (minWidth + gap)).floor();
      final columns = _media
          ? available.clamp(1, 3)
          : available >= 4
          ? 4
          : available.clamp(1, 2);
      final cellWidth = (constraints.maxWidth - gap * (columns - 1)) / columns;
      final compact = short || cellWidth < 122 || cellWidth < labelWidth(theme.titleMedium!) + 24 + 8 + 2 * 8;
      return Column(
        mainAxisSize: MainAxisSize.min,
        spacing: short ? 0 : 4,
        children: [
          for (var i = 0; i < options.length; i += columns)
            Row(
              spacing: gap,
              children: [
                for (final option in options.skip(i).take(columns))
                  Expanded(
                    child: TransferSourceButton(
                      option: option,
                      primary: option == FilePickerOption.file,
                      compact: compact,
                      onPick: onPick,
                    ),
                  ),
              ],
            ),
        ],
      );
    },
  );
}

class TransferSourceButton extends StatelessWidget {
  const TransferSourceButton({
    required this.option,
    required this.onPick,
    this.primary = false,
    this.compact = false,
    super.key,
  });

  final FilePickerOption option;
  final ValueChanged<FilePickerOption> onPick;
  final bool primary;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = FilledButton.styleFrom(
      shapeVariant: primary ? ButtonShapeVariant.round : ButtonShapeVariant.square,
      sizeVariant: compact ? ButtonSizeVariant.small : ButtonSizeVariant.medium,
      padding: EdgeInsets.symmetric(horizontal: compact ? 4 : 8),
    );
    final glyph = Icon(option.icon);
    final text = Text(_sourceLabel(option), textAlign: TextAlign.center);
    return primary
        ? FilledButton.icon(onPressed: () => onPick(option), style: style, icon: glyph, label: text)
        : FilledButton.tonalIcon(onPressed: () => onPick(option), style: style, icon: glyph, label: text);
  }
}
