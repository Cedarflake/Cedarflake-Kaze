import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_ui/material_ui.dart';

class KazeScrollBehavior extends MaterialScrollBehavior {
  const KazeScrollBehavior({this.horizontalWheel = false});

  final bool horizontalWheel;

  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) {
    final controller = details.controller;
    if (horizontalWheel && controller != null && axisDirectionToAxis(details.direction) == Axis.horizontal) {
      return _WheelScroll(
        controller: controller,
        child: Scrollbar(controller: controller, thumbVisibility: false, child: child),
      );
    }
    final decorated = super.buildScrollbar(context, child, details);
    if (!getPlatform(context).isKazeDesktop || controller == null || details.direction != AxisDirection.down) {
      return decorated;
    }
    return _WheelScroll(controller: controller, child: decorated);
  }

  @override
  bool shouldNotify(KazeScrollBehavior oldDelegate) => horizontalWheel != oldDelegate.horizontalWheel || super.shouldNotify(oldDelegate);
}

class _WheelScroll extends StatefulWidget {
  const _WheelScroll({required this.controller, required this.child});

  final ScrollController controller;
  final Widget child;

  @override
  State<_WheelScroll> createState() => _WheelScrollState();
}

class _WheelScrollState extends State<_WheelScroll> {
  _WheelActivity? _activity;
  bool _enabled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _enabled = TickerMode.valuesOf(context).enabled && !KazeMotion.reduced(context);
    if (!_enabled) _stop();
  }

  @override
  void didUpdateWidget(_WheelScroll oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) _stop();
  }

  void _stop() => _activity?.delegate.goIdle();

  void _onSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || event.kind != PointerDeviceKind.mouse || event.scrollDelta.dy == 0) return;
    final modifiers = ScrollConfiguration.of(context).pointerAxisModifiers;
    if (HardwareKeyboard.instance.logicalKeysPressed.any(modifiers.contains)) return;
    final controller = widget.controller;
    if (controller.positions.length != 1) return;
    final position = controller.position;
    if (position is! ScrollPositionWithSingleContext || !position.hasContentDimensions || !position.physics.shouldAcceptUserOffset(position)) return;
    final horizontal = axisDirectionToAxis(position.axisDirection) == Axis.horizontal;
    if ((!_enabled && !horizontal) || (horizontal && event.scrollDelta.dx != 0)) return;

    final activity = identical(position, _activity?.delegate) ? _activity : null;
    final delta = event.scrollDelta.dy;
    final continuing = activity != null && (activity.motion.target - position.pixels).sign == delta.sign;
    final origin = continuing ? activity.motion.target : position.pixels;
    final target = (origin + delta).clamp(position.minScrollExtent, position.maxScrollExtent);
    if (target == position.pixels) {
      _stop();
      return;
    }

    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      if (!mounted || !controller.positions.contains(position)) return;
      if (!_enabled) {
        position.pointerScroll(delta);
      } else if (activity != null) {
        if (target != activity.motion.target) {
          activity.motion.redirect(position.pixels, target, continuing ? activity.velocity : 0);
        }
      } else {
        final motion = _WheelMotion(position.pixels, target);
        final next = _WheelActivity(position, motion, onEnd: () => _activity = null);
        position.beginActivity(next);
        _activity = next;
      }
      event.respond(allowPlatformDefault: false);
    });
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.passthrough,
    children: [
      widget.child,
      // Claim only vertical mouse-wheel signals before Scrollable jumps to the
      // destination. The actual controls keep their normal pointer gestures.
      Positioned.fill(
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerSignal: _onSignal,
          onPointerDown: (_) => _stop(),
          onPointerPanZoomStart: (_) => _stop(),
        ),
      ),
    ],
  );
}

class _WheelActivity extends DrivenScrollActivity {
  _WheelActivity(ScrollPositionWithSingleContext position, this.motion, {required this.onEnd})
    : super.simulation(position, motion, vsync: position.context.vsync);

  final _WheelMotion motion;
  final VoidCallback onEnd;

  @override
  bool get shouldIgnorePointer => false;

  @override
  void applyNewDimensions() {
    final position = delegate as ScrollPosition;
    if (position.outOfRange || motion.target < position.minScrollExtent || motion.target > position.maxScrollExtent) delegate.goIdle();
  }

  @override
  void resetActivity() => delegate.goIdle();

  @override
  void dispose() {
    onEnd();
    super.dispose();
  }
}

/// Retarget a single running clock so a stream of wheel packets cannot keep
/// restarting the animation at frame zero. Reversals discard the previous tail.
class _WheelMotion extends Simulation {
  _WheelMotion(double from, this.target) {
    redirect(from, target, 0);
  }

  double target;
  late ScrollSpringSimulation _segment;
  double _start = 0;
  double _time = 0;

  void redirect(double from, double to, double velocity) {
    _start = _time;
    target = to;
    _segment = ScrollSpringSimulation(KazeMotion.defaultEffects, from, to, velocity, tolerance: const Tolerance(distance: .25, velocity: 10));
  }

  @override
  double x(double time) {
    _time = time;
    return _segment.x(time - _start);
  }

  @override
  double dx(double time) => _segment.dx(time - _start);

  @override
  bool isDone(double time) => _segment.isDone(time - _start);
}
