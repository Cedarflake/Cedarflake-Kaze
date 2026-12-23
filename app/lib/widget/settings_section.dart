import 'package:localsend_app/widget/animations/kaze_motion.dart';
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
    const outer = Radius.circular(16);
    const inner = Radius.circular(4);
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
            child: Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          ),
          for (var index = 0; index < children.length; index++) ...[
            if (index > 0) const SizedBox(height: 2),
            Card.filled(
              margin: EdgeInsets.zero,
              elevation: 0,
              color: theme.colorScheme.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: index == 0 ? outer : inner,
                  bottom: index == children.length - 1 ? outer : inner,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: children[index],
            ),
          ],
        ],
      ),
    );
  }
}

abstract final class _RowLayout {
  static bool compact(BuildContext context) => MediaQuery.sizeOf(context).width < 600;

  static bool hideLeading(BuildContext context) => MediaQuery.sizeOf(context).width < 360 || MediaQuery.textScalerOf(context).scale(16) > 22;

  static EdgeInsets padding(BuildContext context) =>
      compact(context) ? const EdgeInsets.symmetric(horizontal: 16, vertical: 6) : const EdgeInsets.symmetric(horizontal: 20, vertical: 8);

  static double gap(BuildContext context) => compact(context) ? 12 : 20;
}

class SettingsDisclosure extends StatelessWidget {
  const SettingsDisclosure({
    required this.title,
    required this.summary,
    required this.expanded,
    required this.onChanged,
    required this.children,
    super.key,
  });

  final String title;
  final String summary;
  final bool expanded;
  final ValueChanged<bool> onChanged;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ListTileTheme.merge(
      minLeadingWidth: 24,
      horizontalTitleGap: _RowLayout.gap(context),
      titleAlignment: ListTileTitleAlignment.center,
      child: ExpansionTile(
        initiallyExpanded: expanded,
        onExpansionChanged: onChanged,
        expansionAnimationStyle: KazeMotion.reveal(context),
        tilePadding: _RowLayout.padding(context),
        shape: const Border(),
        collapsedShape: const Border(),
        collapsedTextColor: colors.onSurface,
        textColor: colors.primary,
        leading: _RowLayout.hideLeading(context) ? null : const Icon(Symbols.tune_rounded),
        title: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400, color: expanded ? colors.primary : colors.onSurface),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            summary,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        trailing: SizedBox(
          width: theme.materialTapTargetSize == MaterialTapTargetSize.padded ? 48 : 40,
          child: DisclosureArrow(expanded: expanded),
        ),
        childrenPadding: EdgeInsetsDirectional.only(
          start: _RowLayout.hideLeading(context)
              ? 0
              : _RowLayout.compact(context)
              ? 16
              : 44,
          bottom: 12,
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTileTheme(
            data: theme.listTileTheme.copyWith(contentPadding: _RowLayout.padding(context).copyWith(top: 0, bottom: 0)),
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
          padding: _RowLayout.padding(context).copyWith(top: 16, bottom: 4),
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
      contentPadding: ListTileTheme.of(context).contentPadding ?? _RowLayout.padding(context),
      minLeadingWidth: 24,
      horizontalTitleGap: _RowLayout.gap(context),
      titleAlignment: ListTileTitleAlignment.center,
      leading: _RowLayout.hideLeading(context) ? null : Icon(icon),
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

class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({required this.icon, required this.label, required this.value, required this.onChanged, this.description, super.key});

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: SettingsRow(
        icon: icon,
        label: label,
        description: description,
        enabled: onChanged != null,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        trailing: ExcludeFocus(
          child: Switch(value: value, onChanged: onChanged),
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
  const SettingsChoice({required this.icon, required this.label, required this.value, required this.options, required this.onChanged, super.key});

  final IconData icon;
  final String label;
  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;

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
    return SettingsRow(
      label: widget.label,
      icon: widget.icon,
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
                onPressed: () => widget.onChanged(option.key),
                child: Text(option.value),
              ),
            ),
        ],
        builder: (context, controller, _) => SettingsValueButton(
          label: widget.label,
          focusNode: _buttonFocus,
          value: Text(widget.options[widget.value] ?? ''),
          icon: DisclosureArrow(expanded: _open, size: 20),
          onPressed: () => controller.isOpen ? controller.close() : controller.open(),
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
  final VoidCallback onPressed;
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
