import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/inline_copy.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const address = '192.0.2.12';
  const link = 'https://[2001:db8::1]:53317';

  Widget row(String value) => InlineCopy(
    value: value,
    builder: (copy) => Row(
      children: [
        Expanded(child: Text(value)),
        copy,
      ],
    ),
  );

  Widget host(String value) => MaterialApp(
    home: Scaffold(
      body: Center(child: SizedBox(width: 360, child: row(value))),
    ),
  );

  void clipboard(WidgetTester tester, Future<void> Function(String text) write) {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') await write((call.arguments as Map)['text'] as String);
      return null;
    });
  }

  testWidgets('copy confirms the exact value in place, announces success and restores the action', (tester) async {
    final writes = <String>[];
    clipboard(tester, (text) async => writes.add(text));
    await tester.pumpWidget(host(link));
    final button = find.byTooltip(t.general.copy);
    final size = tester.getSize(find.byType(IconButton));
    expect(size.shortestSide, greaterThanOrEqualTo(kMinInteractiveDimension));
    final before = tester.getRect(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(writes, [link]);
    expect(find.byIcon(Symbols.check_rounded), findsOneWidget);
    expect(tester.getRect(button), before);
    final confirmation = find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.liveRegion == true && widget.properties.label == t.general.copiedToClipboard,
    );
    expect(confirmation, findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(confirmation, findsNothing);
    expect(find.byIcon(Symbols.content_copy_rounded), findsOneWidget);
  });

  testWidgets('a failed sheet copy retries inline without stacking prompts or exposing platform errors', (tester) async {
    final writes = <String>[];
    clipboard(tester, (text) async {
      writes.add(text);
      if (writes.length == 1) throw PlatformException(code: 'clipboard_fixture_denied');
    });
    await tester.pumpWidget(
      MaterialApp(
        builder: (_, child) => KazeMotionScope(enabled: false, child: child!),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(onPressed: () => showTransferSheet<void>(context, row(address)), child: const Text('Open')),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final route = ModalRoute.of(tester.element(sheet));
    await tester.tap(find.byTooltip(t.general.copy));
    await tester.pumpAndSettle();
    final notice = find.descendant(of: sheet, matching: find.byType(TransferNotice));
    expect(notice, findsOneWidget);
    expect(find.text(t.failures.copy), findsOneWidget);
    expect(find.textContaining('clipboard_fixture_denied'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text(t.progressPage.retry), findsNothing);
    expect(find.byTooltip(t.general.copy), findsOneWidget);
    await tester.tap(find.byTooltip(t.general.copy));
    await tester.pumpAndSettle();
    expect(writes, [address, address]);
    expect(notice, findsNothing);
    expect(ModalRoute.of(tester.element(sheet)), same(route));
    expect(find.byIcon(Symbols.check_rounded), findsOneWidget);
    final switcher = find.descendant(of: find.byType(InlineCopy), matching: find.byType(AnimatedSwitcher));
    expect(tester.widget<AnimatedSwitcher>(switcher).duration, Duration.zero);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    expect(tester.takeException(), isNull);
  });

  testWidgets('duplicate taps and an old write cannot publish feedback for a changed or removed row', (tester) async {
    final writes = <Completer<void>>[];
    clipboard(tester, (_) {
      final pending = Completer<void>();
      writes.add(pending);
      return pending.future;
    });
    await tester.pumpWidget(host(address));
    final button = find.byTooltip(t.general.copy);
    await tester.tap(button);
    await tester.tap(button);
    await tester.pump();
    expect(writes, hasLength(1));
    await tester.pumpWidget(host(link));
    await tester.pumpWidget(host(address));
    writes.single.complete();
    await tester.pumpAndSettle();
    expect(find.byIcon(Symbols.check_rounded), findsNothing);
    await tester.tap(button);
    await tester.pump();
    expect(writes, hasLength(2));
    await tester.pumpWidget(const SizedBox.shrink());
    writes.last.complete();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
