import 'dart:ui' show PointerDeviceKind, SemanticsAction, Tristate;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// A painted menu can be missing from the screen reader's traversal order.
Future<void> checkTransferMenu(
  WidgetTester tester, {
  required Finder trigger,
  required String item,
  Finder? adjacentHint,
}) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  const outside = Offset(2, 2);
  String triggerName() {
    final data = tester.getSemantics(trigger).getSemanticsData();
    expect(data.hasAction(SemanticsAction.tap), isTrue);
    return data.tooltip.isEmpty ? data.label : data.tooltip;
  }

  await mouse.addPointer(location: outside);
  try {
    if (adjacentHint != null) {
      await mouse.moveTo(tester.getCenter(adjacentHint));
      await tester.pumpAndSettle();
    }
    final name = triggerName();
    expect(name, isNotEmpty);
    final center = tester.getCenter(trigger);
    await mouse.moveTo(center);
    await tester.pumpAndSettle();
    await mouse.down(center);
    await mouse.up();
    await tester.pumpAndSettle();
    expect(find.text(item), findsOneWidget);
    final actions = tester.semantics
        .simulatedAccessibilityTraversal()
        .map((node) => node.getSemanticsData())
        .where((data) => data.hasAction(SemanticsAction.tap));
    expect(actions.map((data) => data.label), contains(item));

    // Re-entering the trigger must not let a second tooltip consume Escape.
    await mouse.moveTo(outside);
    await tester.pumpAndSettle();
    await mouse.moveTo(center);
    await tester.pumpAndSettle();
    expect(triggerName(), name);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(item), findsNothing);
    expect(triggerName(), name);
    expect(tester.getSemantics(trigger).getSemanticsData().flagsCollection.isFocused, Tristate.isTrue);
  } finally {
    await mouse.removePointer();
    await tester.pumpAndSettle();
  }
}
