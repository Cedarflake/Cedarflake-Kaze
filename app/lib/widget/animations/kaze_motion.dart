import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

abstract final class KazeMotion {
  static const fastSpatial = Springs.expressiveFastSpatial;
  static const defaultSpatial = Springs.expressiveDefaultSpatial;
  static const defaultEffects = Springs.expressiveDefaultEffects;
  static const fastEffects = Springs.expressiveFastEffects;

  static final effects = _SpringCurve(defaultEffects, Durations.medium1);
  static final quickEffects = _SpringCurve(fastEffects, Durations.short4);

  static bool reduced(BuildContext context) => MediaQuery.disableAnimationsOf(context) || MediaQuery.reduceMotionOf(context);

  static AnimationStyle? modal(BuildContext context) => reduced(context) ? AnimationStyle.noAnimation : null;

  static AnimationStyle reveal(BuildContext context) => KazeMotion.reduced(context)
      ? AnimationStyle.noAnimation
      : AnimationStyle(duration: Durations.medium1, reverseDuration: Durations.short4, curve: effects, reverseCurve: quickEffects.flipped);
}

class _SpringCurve extends Curve {
  _SpringCurve(SpringDescription spring, Duration duration)
    : _simulation = SpringSimulation(spring, 0, 1, 0),
      _seconds = duration.inMicroseconds / Duration.microsecondsPerSecond;

  final SpringSimulation _simulation;
  final double _seconds;

  @override
  double transformInternal(double t) => _simulation.x(t * _seconds).clamp(0.0, 1.0);
}

/// A new target keeps the velocity of a gesture or animation already in flight.
class SpringProgress extends StatefulWidget {
  const SpringProgress({required this.active, required this.builder, required this.child, super.key});

  final bool active;
  final Widget child;
  final Widget Function(BuildContext, double, Widget) builder;

  @override
  State<SpringProgress> createState() => _SpringProgressState();
}

class _SpringProgressState extends State<SpringProgress> with SingleTickerProviderStateMixin {
  double get _target => widget.active ? 1 : 0;
  late final _controller = AnimationController.unbounded(vsync: this, value: _target);
  bool _reduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = KazeMotion.reduced(context);
    if (_reduced) _controller.value = _target;
  }

  @override
  void didUpdateWidget(SpringProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active == oldWidget.active) return;
    if (_reduced) {
      _controller.value = _target;
    } else {
      _controller.animateWith(SpringSimulation(KazeMotion.fastSpatial, _controller.value, _target, _controller.velocity, snapToEnd: true));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, child) => widget.builder(context, _controller.value, child!),
    child: widget.child,
  );
}

/// Skip the size animation entirely under reduced motion. A zero-duration
/// AnimatedSize can try to invalidate its own layout on a size change.
class KazeAnimatedSize extends StatefulWidget {
  const KazeAnimatedSize({required this.child, this.alignment = Alignment.center, super.key});

  final Widget child;
  final AlignmentGeometry alignment;

  @override
  State<KazeAnimatedSize> createState() => _KazeAnimatedSizeState();
}

class _KazeAnimatedSizeState extends State<KazeAnimatedSize> {
  final _content = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final child = KeyedSubtree(key: _content, child: widget.child);
    if (KazeMotion.reduced(context)) return child;
    return AnimatedSize(alignment: widget.alignment, curve: KazeMotion.quickEffects, duration: Durations.short4, child: child);
  }
}

class DisclosureArrow extends StatelessWidget {
  const DisclosureArrow({required this.expanded, this.size = 24, super.key});

  final bool expanded;
  final double size;

  @override
  Widget build(BuildContext context) => SpringProgress(
    active: expanded,
    builder: (context, value, child) => Transform.rotate(angle: value * math.pi, child: child),
    child: Icon(Icons.expand_more_rounded, size: size),
  );
}

/// Keep platform accessibility settings when the app animation setting changes.
class KazeMotionScope extends StatelessWidget {
  const KazeMotionScope({required this.enabled, required this.child, super.key});

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final reduced = !enabled || media.disableAnimations || media.reduceMotion;
    final theme = Theme.of(context);
    return MediaQuery(
      data: media.copyWith(disableAnimations: reduced, reduceMotion: reduced),
      child: Theme(
        data: reduced
            ? theme.copyWith(pageTransitionsTheme: PageTransitionsTheme(builders: {theme.platform: const _InstantPageTransition()}))
            : theme,
        child: child,
      ),
    );
  }
}

class _InstantPageTransition extends PageTransitionsBuilder {
  const _InstantPageTransition();

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

/// Keep a single mounted destination so shortcuts and nested navigation
/// always belong to the visible page, including during rapid changes.
class DestinationTransition extends StatefulWidget {
  const DestinationTransition({required this.destination, required this.child, super.key});

  final Object destination;
  final Widget child;

  /// Keep the workspace surfaces opaque while the controls fade through.
  static Widget content(BuildContext context, Widget child) {
    final fade = context.dependOnInheritedWidgetOfExactType<_DestinationFade>();
    return fade == null ? child : FadeTransition(opacity: fade.opacity, child: child);
  }

  @override
  State<DestinationTransition> createState() => _DestinationTransitionState();
}

class _DestinationFade extends InheritedWidget {
  const _DestinationFade({required this.opacity, required super.child});

  final Animation<double> opacity;

  @override
  bool updateShouldNotify(_DestinationFade oldWidget) => opacity != oldWidget.opacity;
}

class _DestinationTransitionState extends State<DestinationTransition> with SingleTickerProviderStateMixin {
  late Object _visible = widget.destination;
  late Widget _page = widget.child;
  late final _controller = AnimationController(
    vsync: this,
    value: 1,
    duration: Durations.short4,
    reverseDuration: Durations.short2,
  )..addStatusListener(_swap);
  late final _curve = CurvedAnimation(parent: _controller, curve: Easing.standardDecelerate, reverseCurve: Easing.standardAccelerate.flipped);
  // The first frame of the incoming page can take an extra tick. Never blank the content.
  late final _opacity = Tween<double>(begin: .80, end: 1).animate(_curve);
  bool _reduced = false;

  void _swap(AnimationStatus status) {
    if (status != AnimationStatus.dismissed) return;
    setState(() {
      _visible = widget.destination;
      _page = widget.child;
    });
    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = KazeMotion.reduced(context);
    if (_reduced) {
      _visible = widget.destination;
      _page = widget.child;
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(DestinationTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_reduced || _visible == widget.destination) {
      _visible = widget.destination;
      _page = widget.child;
      if (_controller.status == AnimationStatus.reverse) _controller.forward();
    } else if (_controller.status != AnimationStatus.reverse) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leaving = _visible != widget.destination;
    return IgnorePointer(
      ignoring: leaving,
      child: ExcludeFocus(
        excluding: leaving,
        child: _DestinationFade(opacity: _opacity, child: _page),
      ),
    );
  }
}
