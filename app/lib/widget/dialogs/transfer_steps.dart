import 'dart:async';

import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_ui/material_ui.dart';

/// One route and one scrim. Back removes the current step, retaining the picker
/// underneath with its scroll position, draft and unconfirmed recipients.
class TransferSteps extends StatefulWidget {
  const TransferSteps({required this.child, this.inSheet = false, super.key});

  final Widget child;
  final bool inSheet;

  static _TransferStepsState? _host(BuildContext context) => context.findAncestorStateOfType<_TransferStepsState>();

  static bool inSheetOf(BuildContext context) => _host(context)?.widget.inSheet == true;

  static bool isCurrent(BuildContext context) =>
      context.mounted &&
      ModalRoute.isCurrentOf(context) == true &&
      context.findAncestorWidgetOfExactType<_StepPage>()?.step == _host(context)?._steps.lastOrNull;

  static Future<T?>? push<T>(BuildContext context, Widget child) {
    final host = _host(context);
    if (host == null) return null;
    // Ignore double taps and late callbacks from a step kept alive underneath.
    if (!isCurrent(context)) return Future<T?>.value();
    return host._push<T>(child);
  }

  static bool backIfCovered(BuildContext context) {
    final top = _host(context)?._steps.lastOrNull;
    if (top == null || top == context.findAncestorWidgetOfExactType<_StepPage>()?.step) return false;
    top.history.remove();
    return true;
  }

  static void discardSteps(BuildContext context) {
    final host = _host(context);
    if (host == null) return;
    for (final step in host._steps.reversed.toList()) {
      step.history.remove();
    }
  }

  static Future<T?> open<T>(BuildContext context, Widget child) async {
    final embedded = push<T>(context, child);
    if (embedded != null) return embedded;
    Future<T?>? dismissed;
    final result = await showDialog<T>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (dialogContext) {
        dismissed ??= ModalRoute.of<T>(dialogContext)?.completed;
        return TransferSteps(child: child);
      },
    );
    // A subsequent action must not open a second modal during the exit animation.
    await dismissed;
    return result;
  }

  static void finish<T>(BuildContext context, [T? result]) {
    if (!isCurrent(context)) return;
    final page = context.findAncestorWidgetOfExactType<_StepPage>()?.step;
    if (page == null) {
      Navigator.of(context).pop(result);
    } else if (!page.result.isCompleted) {
      page.result.complete(result);
      page.history.remove();
    }
  }

  @override
  State<TransferSteps> createState() => _TransferStepsState();
}

class _Step {
  _Step(this.child);
  final Widget child;
  final result = Completer<Object?>();
  late final LocalHistoryEntry history;
}

class _TransferStepsState extends State<TransferSteps> {
  final _steps = <_Step>[];

  Future<T?> _push<T>(Widget child) async {
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return null;
    final step = _Step(child);
    step.history = LocalHistoryEntry(
      impliesAppBarDismissal: false,
      onRemove: () {
        if (!step.result.isCompleted) step.result.complete();
        if (mounted) setState(() => _steps.remove(step));
      },
    );
    route.addLocalHistoryEntry(step.history);
    setState(() => _steps.add(step));
    return await step.result.future as T?;
  }

  @override
  void dispose() {
    // A replacement Android share can remove its predecessor without popping it.
    for (final step in _steps) {
      if (!step.result.isCompleted) step.result.complete();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stack = Stack(
      alignment: widget.inSheet ? Alignment.bottomCenter : Alignment.center,
      children: [
        Visibility(visible: _steps.isEmpty, maintainState: true, child: widget.child),
        for (final step in _steps)
          Visibility(
            key: ObjectKey(step),
            visible: step == _steps.last,
            maintainState: true,
            child: _StepPage(step),
          ),
      ],
    );
    if (!widget.inSheet) return stack;
    // The IME supplies its own animation. Only animate changes between steps.
    final panel = KazeAnimatedSize(alignment: Alignment.bottomCenter, child: stack);
    return Builder(
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: panel,
      ),
    );
  }
}

/// A shared heading stays above this switch. Only the visible controls may
/// accept input, even when Back reverses the transition on its first frame.
class TransferSheetSwitch extends StatefulWidget {
  const TransferSheetSwitch({required this.expanded, required this.content, required this.choices, super.key});

  final bool expanded;
  final Widget content;
  final Widget choices;

  @override
  State<TransferSheetSwitch> createState() => _TransferSheetSwitchState();
}

class _TransferSheetSwitchState extends State<TransferSheetSwitch> {
  bool _moving = false;
  bool _reduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = KazeMotion.reduced(context);
    if (_reduced) _moving = false;
  }

  @override
  void didUpdateWidget(TransferSheetSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.expanded != oldWidget.expanded) _moving = !_reduced;
  }

  void _settle() {
    // Reversing at zero can complete synchronously while the parent builds.
    final expanded = widget.expanded;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _moving && widget.expanded == expanded) setState(() => _moving = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_reduced) return widget.expanded ? widget.choices : widget.content;
    return AbsorbPointer(
      absorbing: _moving,
      child: ExcludeFocus(
        excluding: _moving,
        child: AnimatedCrossFade(
          crossFadeState: widget.expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: Durations.medium2,
          sizeCurve: Easing.standard,
          firstCurve: const Interval(0, .32, curve: Easing.standardAccelerate),
          secondCurve: const Interval(.40, 1, curve: Easing.standardDecelerate),
          onEnd: _settle,
          firstChild: !widget.expanded || _moving ? widget.content : const SizedBox.shrink(),
          secondChild: widget.expanded || _moving ? widget.choices : const SizedBox.shrink(),
        ),
      ),
    );
  }
}

class _StepPage extends StatelessWidget {
  const _StepPage(this.step);
  final _Step step;

  @override
  Widget build(BuildContext context) => FocusScope(
    autofocus: true,
    child: TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: KazeMotion.reduced(context) ? Duration.zero : Durations.short4,
      curve: KazeMotion.effects,
      builder: (_, value, child) => Transform.translate(offset: Offset(0, 8 * (1 - value)), child: child),
      child: step.child,
    ),
  );
}

/// Reuse the same form in a standalone dialog or inside a transfer sheet.
class TransferForm extends StatelessWidget {
  const TransferForm({
    required this.title,
    this.description,
    required this.content,
    required this.actions,
    this.constraints,
    this.insetPadding,
    this.closeWhenCurrent = false,
    super.key,
  });

  // Four recipient slots at the default scale. Extra width keeps large dialog
  // actions on one line when the available height is limited.
  static BoxConstraints deviceConstraints(BuildContext context) {
    final labelScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return BoxConstraints.tightFor(width: (432 * labelScale).clamp(432.0, 560.0));
  }

  final Widget title;
  final Widget? description;
  final Widget content;
  final List<Widget> actions;
  final BoxConstraints? constraints;
  final EdgeInsets? insetPadding;
  final bool closeWhenCurrent;

  @override
  Widget build(BuildContext context) {
    // A receive request may cover the form while its last write commits.
    if (closeWhenCurrent && TransferSteps.isCurrent(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) TransferSteps.finish(context);
      });
    }
    if (!TransferSteps.inSheetOf(context)) {
      return AlertDialog(
        scrollable: true,
        constraints: constraints,
        insetPadding: insetPadding,
        title: title,
        content: description == null
            ? content
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [description!, content],
              ),
        actions: actions,
      );
    }
    final short =
        WorkspaceSurface.hasCompactHeight(context) || MediaQuery.sizeOf(context).height < 600 && MediaQuery.textScalerOf(context).scale(16) > 22;
    final text = Theme.of(context).textTheme;
    final titleStyle = short ? text.titleMediumEmphasized : text.titleLargeEmphasized;
    final header = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: short ? 8 : 16,
      children: [
        Semantics(
          header: true,
          child: DefaultTextStyle(style: titleStyle ?? text.titleLarge!, child: title),
        ),
        ?description,
      ],
    );
    final footer = OverflowBar(
      alignment: MainAxisAlignment.end,
      overflowAlignment: OverflowBarAlignment.end,
      spacing: 8,
      children: actions,
    );
    // Inside the vertical viewport only width changes can rearrange the fields.
    final fields = LayoutBuilder(
      builder: (context, space) {
        final paired = description != null && CompactTransferColumns.fits(context, space.maxWidth);
        return Flex(
          direction: paired ? Axis.horizontal : Axis.vertical,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: paired ? CrossAxisAlignment.start : CrossAxisAlignment.stretch,
          spacing: paired
              ? CompactTransferColumns.gap
              : short
              ? 8
              : 16,
          children: [
            for (final part in [header, content]) Expanded(flex: paired ? 1 : 0, child: part),
          ],
        );
      },
    );
    final form = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: short ? 8 : 12,
      children: [
        Flexible(child: SingleChildScrollView(primary: false, child: fields)),
        footer,
      ],
    );
    final minPinnedHeight = 64 + MediaQuery.textScalerOf(context).scale(64);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: LayoutBuilder(
        builder: (context, space) => SingleChildScrollView(
          primary: false,
          // Scroll the whole form only if the keyboard leaves too little room
          // for a field and the actions. Keep the editor mounted in both cases.
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: space.maxHeight >= minPinnedHeight ? space.maxHeight : double.infinity),
            child: form,
          ),
        ),
      ),
    );
  }
}
