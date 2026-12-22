import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/kaze_scroll_behavior.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<ScrollController> mount(WidgetTester tester, {bool animations = true, bool reduceMotion = false}) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.windows),
        scrollBehavior: const KazeScrollBehavior(),
        home: MediaQuery(
          data: MediaQueryData(reduceMotion: reduceMotion),
          child: KazeMotionScope(
            enabled: animations,
            child: ListView(controller: controller, children: const [SizedBox(height: 2400)]),
          ),
        ),
      ),
    );
    return controller;
  }

  Future<void> wheel(WidgetTester tester, double delta, {PointerDeviceKind kind = PointerDeviceKind.mouse}) async {
    await tester.sendEventToBinding(
      PointerScrollEvent(kind: kind, position: const Offset(200, 200), scrollDelta: Offset(0, delta)),
    );
    await tester.pump();
  }

  testWidgets('wheel packets continue in flight, reverse promptly and stop at the end of a list', (tester) async {
    final controller = await mount(tester);
    await wheel(tester, 160);
    await tester.pump(const Duration(milliseconds: 34));
    final partial = controller.offset;
    expect(partial, inExclusiveRange(0, 160));
    await wheel(tester, 100);
    expect(controller.offset, partial);
    await tester.pumpAndSettle();
    expect(controller.offset, closeTo(260, .01));
    await wheel(tester, 100);
    await tester.pump(const Duration(milliseconds: 34));
    final reversal = controller.offset;
    await wheel(tester, -75);
    await tester.pump(const Duration(milliseconds: 24));
    expect(controller.offset, lessThan(reversal));
    await tester.pumpAndSettle();
    expect(controller.offset, closeTo(reversal - 75, .01));
    await wheel(tester, 5000);
    await tester.pumpAndSettle();
    expect(controller.offset, controller.position.maxScrollExtent);
  });

  testWidgets('pressing the mouse stops inertia and trackpad signals keep their native delta', (tester) async {
    final controller = await mount(tester);
    await wheel(tester, 160);
    await tester.pump(const Duration(milliseconds: 40));
    final offset = controller.offset;
    expect(offset, inExclusiveRange(0, 160));
    final mouse = await tester.startGesture(const Offset(100, 100), kind: PointerDeviceKind.mouse);
    await mouse.up();
    await tester.pumpAndSettle();
    expect(controller.offset, offset);
    await wheel(tester, 35, kind: PointerDeviceKind.trackpad);
    expect(controller.offset, closeTo(offset + 35, .01));
  });

  for (final reduceMotion in [false, true]) {
    testWidgets('wheel motion respects the ${reduceMotion ? 'system' : 'app'} motion preference', (tester) async {
      final controller = await mount(tester, animations: reduceMotion, reduceMotion: reduceMotion);
      await wheel(tester, 130);
      expect(controller.offset, 130);
      expect(controller.position.isScrollingNotifier.value, isFalse);
    });
  }
}
