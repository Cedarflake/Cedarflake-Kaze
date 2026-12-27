import 'dart:math' as math;

import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_ui/material_ui.dart';

class WorkspaceSurface extends StatelessWidget {
  const WorkspaceSurface({required this.name, required this.child, super.key});

  final String name;
  final Widget child;

  static Color background(ColorScheme colors) => colors.brightness == Brightness.dark ? colors.surface : colors.surfaceContainer;

  static Color panel(ColorScheme colors) => colors.brightness == Brightness.dark ? colors.surfaceContainerLow : colors.surfaceContainerLowest;

  static bool isCompact(BuildContext context) {
    if (Theme.of(context).platform.isKazeDesktop) return false;
    return MediaQuery.sizeOf(context).width < 600 || hasCompactHeight(context);
  }

  static bool hasCompactHeight(BuildContext context) => MediaQuery.sizeOf(context).height < 480;

  static bool hasLargeText(BuildContext context) => MediaQuery.textScalerOf(context).scale(14) > 21;

  static bool usesTwoPanes(BuildContext context) =>
      Theme.of(context).platform.isKazeDesktop || (!isCompact(context) && MediaQuery.sizeOf(context).width >= 840);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final compact = isCompact(context);
    final canvas = compact ? theme.colorScheme.surface : panel(theme.colorScheme);
    return Material(
      key: ValueKey('$name-surface'),
      color: canvas,
      borderRadius: compact ? BorderRadius.zero : BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: theme.copyWith(
          scaffoldBackgroundColor: canvas,
          appBarTheme: theme.appBarTheme.copyWith(
            backgroundColor: canvas,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: false,
          ),
        ),
        child: DestinationTransition.content(context, child),
      ),
    );
  }
}

/// Pair related controls on short windows without adding a navigation rail.
class CompactTransferColumns extends StatelessWidget {
  const CompactTransferColumns({required this.start, required this.end, super.key});

  final Widget start;
  final Widget end;

  static const gap = 24.0;

  // The caller supplies the usable width after safe areas and content padding.
  static bool fits(BuildContext context, double width) => WorkspaceSurface.hasCompactHeight(context) && width >= 2 * 232 + gap;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: gap,
    children: [
      Expanded(child: start),
      Expanded(child: end),
    ],
  );
}

class TransferPanes extends StatelessWidget {
  const TransferPanes({required this.devices, required this.content, super.key});

  final Widget devices;
  final Widget content;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) => Padding(
      padding: const EdgeInsetsDirectional.only(end: 16, bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: (bounds.maxWidth * .36).clamp(Theme.of(context).platform.isKazeMobile ? 352.0 : 312.0, 400.0),
            child: WorkspaceSurface(name: 'devices', child: devices),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: WorkspaceSurface(
              name: 'transfer',
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1000), child: content),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Keep secondary routes inside the desktop panel so the rail stays accessible.
class WorkspaceNavigator extends StatefulWidget {
  const WorkspaceNavigator({required this.name, required this.child, this.onExit, super.key});

  final String name;
  final Widget child;
  final VoidCallback? onExit;

  @override
  State<WorkspaceNavigator> createState() => _WorkspaceNavigatorState();
}

class _WorkspaceNavigatorState extends State<WorkspaceNavigator> {
  final _navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: widget.onExit == null,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final handled = await _navigator.currentState?.maybePop() ?? false;
        if (!handled && mounted) widget.onExit?.call();
      },
      child: WorkspaceSurface(
        name: widget.name,
        child: Navigator(
          key: _navigator,
          onGenerateRoute: (settings) => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => widget.child,
          ),
        ),
      ),
    );
  }
}

class WorkspaceBody extends StatelessWidget {
  const WorkspaceBody({
    required this.icon,
    required this.title,
    required this.child,
    this.summary,
    this.actions = const [],
    this.fill = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? summary;
  final List<Widget> actions;
  final Widget child;
  final bool fill;

  Widget _heading(ThemeData theme, [TextStyle? style]) {
    final heading = Text(title, style: style, maxLines: 1, overflow: TextOverflow.ellipsis);
    if (summary == null) return heading;
    return Row(
      spacing: 12,
      children: [
        Flexible(child: heading),
        Text(summary!, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (theme.platform.isKazeMobile && WorkspaceSurface.isCompact(context)) {
      return CustomScrollView(
        slivers: [
          SliverAppBar(
            centerTitle: false,
            title: _heading(theme),
            actions: actions,
            pinned: true,
          ),
          SliverSafeArea(
            top: false,
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) => SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: math.max(16, (constraints.crossAxisExtent - 568) / 2), vertical: 12),
                sliver: fill ? SliverFillRemaining(hasScrollBody: false, child: child) : SliverToBoxAdapter(child: child),
              ),
            ),
          ),
        ],
      );
    }
    final compact = WorkspaceSurface.isCompact(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = WorkspaceSurface.usesTwoPanes(context) ? 980.0 : 568.0;
        final inset = math.max(compact ? 16.0 : 32.0, (constraints.maxWidth - maxWidth) / 2);
        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(inset, compact ? 8 : 24, inset, compact ? 16 : 36),
              sliver: SliverToBoxAdapter(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Row(
                    children: [
                      Icon(icon, size: compact ? 24 : 30, color: theme.colorScheme.onSurface),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _heading(
                          theme,
                          (compact ? theme.textTheme.titleLarge : theme.textTheme.headlineMedium)?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      ...actions,
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(inset, 0, inset, fill ? 0 : 64),
              sliver: fill ? SliverFillRemaining(hasScrollBody: false, child: child) : SliverToBoxAdapter(child: child),
            ),
          ],
        );
      },
    );
  }
}
