import 'dart:async';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/kaze_list_item.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
            child: Text(title, style: theme.textTheme.titleMediumEmphasized),
          ),
          KazeListGroup(children: children),
        ],
      ),
    );
  }
}

abstract final class SettingsRowLayout {
  static bool compact(BuildContext context) => MediaQuery.sizeOf(context).width < 600;

  static bool hideLeading(BuildContext context) => MediaQuery.sizeOf(context).width < 360 || MediaQuery.textScalerOf(context).scale(16) > 22;

  static EdgeInsets padding(BuildContext context) =>
      compact(context) ? const EdgeInsets.symmetric(horizontal: 16, vertical: 6) : const EdgeInsets.symmetric(horizontal: 20, vertical: 8);

  static double gap(BuildContext context) => compact(context) ? 12 : 20;
}

class SettingsDisclosure extends StatelessWidget {
  const SettingsDisclosure({
    required this.title,
    this.summary,
    this.icon = Symbols.tune_rounded,
    this.summaryMaxLines = 1,
    this.childrenPadding,
    this.expandedActions = const [],
    required this.expanded,
    required this.onChanged,
    required this.children,
    super.key,
  });

  final String title;
  final String? summary;
  final IconData icon;
  final int? summaryMaxLines;
  final EdgeInsetsGeometry? childrenPadding;
  final List<Widget> expandedActions;
  final bool expanded;
  final ValueChanged<bool> onChanged;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tight = MediaQuery.sizeOf(context).width < 360 && MediaQuery.textScalerOf(context).scale(16) > 24;
    final padding = SettingsRowLayout.padding(context);
    final titleStyle = tight ? theme.textTheme.titleSmallEmphasized : theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400);
    final hideLeading = SettingsRowLayout.hideLeading(context);
    final reflow = hideLeading && expandedActions.isNotEmpty && summary == null;
    final heading = Text(
      title,
      style: titleStyle?.copyWith(color: expanded ? colors.primary : colors.onSurface),
      textWidthBasis: reflow && !expanded ? TextWidthBasis.longestLine : null,
    );
    final actions = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (expanded && expandedActions.isNotEmpty) ...[
          ...expandedActions,
          // Together with the arrow and end inset, leave at least 48 dp to collapse.
          SizedBox(width: tight ? 16 : 8),
        ],
        DisclosureArrow(expanded: expanded),
      ],
    );
    return ListTileTheme.merge(
      minLeadingWidth: 24,
      horizontalTitleGap: tight ? 4 : SettingsRowLayout.gap(context),
      titleAlignment: ListTileTitleAlignment.center,
      child: ExpansionTile(
        initiallyExpanded: expanded,
        onExpansionChanged: onChanged,
        expansionAnimationStyle: KazeMotion.reveal(context),
        tilePadding: tight ? EdgeInsetsDirectional.fromSTEB(16, padding.top, 8, padding.bottom) : padding,
        shape: const Border(),
        collapsedShape: const Border(),
        collapsedTextColor: colors.onSurface,
        textColor: colors.primary,
        leading: hideLeading ? null : Icon(icon),
        title: reflow
            ? OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: 8,
                children: [heading, actions],
              )
            : heading,
        subtitle: summary == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  summary!,
                  maxLines: summaryMaxLines,
                  overflow: summaryMaxLines == null ? null : TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
        showTrailingIcon: !reflow,
        trailing: reflow ? null : actions,
        childrenPadding:
            childrenPadding ??
            EdgeInsetsDirectional.only(
              start: hideLeading
                  ? 0
                  : SettingsRowLayout.compact(context)
                  ? 16
                  : 44,
              bottom: 12,
            ),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTileTheme(
            data: theme.listTileTheme.copyWith(contentPadding: SettingsRowLayout.padding(context).copyWith(top: 0, bottom: 0)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
          ),
        ],
      ),
    );
  }
}

class SettingsSubsection extends StatelessWidget {
  const SettingsSubsection({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: SettingsRowLayout.padding(context).copyWith(top: 16, bottom: 4),
          child: Semantics(
            header: true,
            child: Text(title, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
          ),
        ),
        ...children,
      ],
    );
  }
}

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.icon,
    required this.label,
    this.description,
    this.trailing,
    this.onTap,
    this.enabled = true,
    super.key,
  });

  final IconData icon;
  final String label;
  final String? description;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tile = ListTile(
      enabled: enabled,
      contentPadding: ListTileTheme.of(context).contentPadding ?? SettingsRowLayout.padding(context),
      minLeadingWidth: 24,
      horizontalTitleGap: SettingsRowLayout.gap(context),
      titleAlignment: ListTileTitleAlignment.center,
      leading: SettingsRowLayout.hideLeading(context) ? null : Icon(icon),
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400, color: enabled ? null : theme.disabledColor),
      ),
      subtitle: description == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(description!, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ),
      trailing: trailing,
      onTap: enabled ? onTap : null,
    );
    if (onTap == null || !enabled) return tile;
    return TvFocusRing.around(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      child: tile,
    );
  }
}

/// A pending change belongs to one setting. Keep failures by that control
/// and wait for the actual saved value before showing the new selection.
class _SettingChange<T> extends StatefulWidget {
  const _SettingChange({required this.onChanged, required this.builder, this.failureMessage});

  final FutureOr<void> Function(T)? onChanged;
  final Widget Function(ValueChanged<T>? change) builder;
  final String? failureMessage;

  @override
  State<_SettingChange<T>> createState() => _SettingChangeState<T>();
}

class _SettingChangeState<T> extends State<_SettingChange<T>> {
  bool _pending = false;
  bool _failed = false;

  Future<void> _apply(T value) async {
    if (!mounted || _pending) return;
    final change = widget.onChanged;
    if (change == null) return;
    setState(() {
      _pending = true;
      _failed = false;
    });
    try {
      await change(value);
    } catch (_) {
      _failed = true;
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      widget.builder(widget.onChanged == null || _pending ? null : _apply),
      if (_failed)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TransferNotice(message: widget.failureMessage ?? t.failures.setting),
        ),
    ],
  );
}

class DestinationFolderSetting extends StatelessWidget {
  const DestinationFolderSetting({required this.label, required this.description, this.onChoose, this.onReset, super.key});

  final String label;
  final String description;
  final Future<void> Function()? onChoose;
  final Future<void> Function()? onReset;

  @override
  Widget build(BuildContext context) {
    final choose = onChoose;
    final reset = onReset;
    return _SettingChange<bool>(
      failureMessage: t.failures.destination,
      onChanged: choose == null
          ? null
          : (restore) async {
              if (restore) {
                await reset?.call();
              } else {
                await choose();
              }
            },
      builder: (change) => SettingsRow(
        icon: Symbols.folder_rounded,
        label: label,
        description: description,
        onTap: change == null ? null : () => change(false),
        trailing: choose == null
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (reset != null)
                    IconButton(
                      tooltip: t.general.reset,
                      icon: const Icon(Symbols.restore_rounded),
                      onPressed: change == null ? null : () => change(true),
                    ),
                  const Icon(Symbols.chevron_right_rounded),
                ],
              ),
      ),
    );
  }
}

class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({required this.icon, required this.label, required this.value, required this.onChanged, this.description, super.key});

  final IconData icon;
  final String label;
  final bool value;
  final FutureOr<void> Function(bool)? onChanged;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return _SettingChange<bool>(
      onChanged: onChanged,
      builder: (change) => MergeSemantics(
        child: SettingsRow(
          icon: icon,
          label: label,
          description: description,
          enabled: change != null,
          onTap: change == null ? null : () => change(!value),
          trailing: ExcludeFocus(
            child: Switch(value: value, onChanged: change),
          ),
        ),
      ),
    );
  }
}

class SettingsSelectionDot extends StatelessWidget {
  const SettingsSelectionDot({required this.selected, super.key});

  static const width = 8.0;
  final bool selected;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: selected ? Icon(Icons.circle, size: 6, color: Theme.of(context).colorScheme.primary) : null,
  );
}

class SettingsChoice<T> extends StatefulWidget {
  const SettingsChoice({
    required this.icon,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.description,
    super.key,
  });

  final IconData icon;
  final String label;
  final T value;
  final Map<T, String> options;
  final FutureOr<void> Function(T) onChanged;
  final String? description;

  @override
  State<SettingsChoice<T>> createState() => _SettingsChoiceState<T>();
}

class _SettingsChoiceState<T> extends State<SettingsChoice<T>> {
  static const _padding = EdgeInsetsDirectional.fromSTEB(12, 0, 16, 0);
  static const _minWidth = 112.0;
  final _buttonFocus = FocusNode();
  bool _open = false;

  double _menuWidth(BuildContext context) {
    if (!_open) return _minWidth;
    final label = Theme.of(context).textTheme.labelLarge!;
    final textWidth = TextPainter.computeWidth(
      text: TextSpan(
        text: widget.options.values.join('\n'),
        style: MediaQuery.boldTextOf(context) ? label.copyWith(fontWeight: FontWeight.bold) : label,
      ),
      textDirection: Directionality.of(context),
      locale: Localizations.maybeLocaleOf(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    const iconGap = 12.0;
    return (textWidth.ceilToDouble() + _padding.horizontal + SettingsSelectionDot.width + iconGap).clamp(_minWidth, 280.0);
  }

  @override
  void dispose() {
    _buttonFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = _menuWidth(context);
    final height = (MediaQuery.sizeOf(context).height * .45).clamp(0.0, 336.0);
    return _SettingChange<T>(
      onChanged: widget.onChanged,
      builder: (change) => SettingsRow(
        label: widget.label,
        icon: widget.icon,
        description: widget.description,
        trailing: MenuAnchor(
          consumeOutsideTap: true,
          animated: !KazeMotion.reduced(context),
          semanticLabel: widget.label,
          childFocusNode: _buttonFocus,
          crossAxisUnconstrained: false,
          onOpen: () => setState(() => _open = true),
          onClose: () => setState(() => _open = false),
          alignmentOffset: Offset(-width, 4),
          style: MenuStyle(
            alignment: AlignmentDirectional.bottomEnd,
            minimumSize: WidgetStatePropertyAll(Size(width, 0)),
            maximumSize: WidgetStatePropertyAll(Size(width, height)),
            visualDensity: VisualDensity.standard,
            padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 8)),
            shape: const WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12)))),
            backgroundColor: WidgetStatePropertyAll(theme.colorScheme.surfaceContainerHigh),
            elevation: const WidgetStatePropertyAll(2),
          ),
          reservedPadding: const EdgeInsets.all(16),
          menuChildren: [
            for (final option in widget.options.entries)
              Semantics(
                checked: option.key == widget.value,
                inMutuallyExclusiveGroup: true,
                child: MenuItemButton(
                  style: const ButtonStyle(
                    padding: WidgetStatePropertyAll(_padding),
                    minimumSize: WidgetStatePropertyAll(Size(_minWidth, 40)),
                  ),
                  leadingIcon: SettingsSelectionDot(selected: option.key == widget.value),
                  onPressed: change == null ? null : () => change(option.key),
                  child: Text(option.value),
                ),
              ),
          ],
          builder: (context, controller, _) => SettingsValueButton(
            label: widget.label,
            focusNode: _buttonFocus,
            value: Text(widget.options[widget.value] ?? ''),
            icon: DisclosureArrow(expanded: _open, size: 20),
            onPressed: change == null ? null : () => controller.isOpen ? controller.close() : controller.open(),
          ),
        ),
      ),
    );
  }
}

class SettingsValueButton extends StatelessWidget {
  const SettingsValueButton({required this.label, required this.value, required this.icon, required this.onPressed, this.focusNode, super.key});

  final String label;
  final Widget value;
  final Widget icon;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final largeType = MediaQuery.textScalerOf(context).scale(14) > 20;
    final maxWidth = (MediaQuery.sizeOf(context).width * (largeType ? .5 : .4)).clamp(112.0, 280.0);
    return Semantics(
      label: label,
      child: TextButton.icon(
        focusNode: focusNode,
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 2, 8),
          maximumSize: Size(maxWidth, double.infinity),
        ),
        iconAlignment: IconAlignment.end,
        icon: icon,
        label: DefaultTextStyle.merge(
          maxLines: largeType ? 2 : 1,
          overflow: TextOverflow.ellipsis,
          child: value,
        ),
      ),
    );
  }
}
