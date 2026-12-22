// Modified by Cedarflake for Kaze: exercise desktop editing and accessible confirmation.
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the desktop message editor uses a bounded Material field and keeps long text intact', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: getTheme(ColorMode.localsend, Colors.blue, Brightness.dark, null, isTv: false).copyWith(platform: TargetPlatform.windows),
        home: const Scaffold(),
      ),
    );
    final result = showDialog<String>(context: tester.element(find.byType(Scaffold)), builder: (_) => const MessageInputDialog());
    await tester.pumpAndSettle();
    final field = find.byType(TextFormField);
    final confirm = find.widgetWithText(FilledButton, t.general.confirm);
    final decoration = Theme.of(tester.element(field)).inputDecorationTheme;
    expect(decoration.filled, isFalse);
    expect(decoration.border, isA<OutlineInputBorder>());
    expect(decoration.focusedBorder, isNull);
    final inputWidth = tester.getSize(field).width;
    expect(inputWidth, inInclusiveRange(400, 560));
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    final message = List.generate(40, (i) => 'Line $i with enough text to fill the available width.').join('\n');
    await tester.enterText(field, message);
    await tester.pumpAndSettle();
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.minLines, 4);
    expect(editable.maxLines, 8);
    expect(tester.getSize(field).width, inputWidth);
    expect(confirm.hitTestable(), findsOneWidget);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(await result, message);
  });

  testWidgets('can submit a message with large text and the keyboard open', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 667);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(3)),
          child: child!,
        ),
        home: const Scaffold(),
      ),
    );
    final result = showDialog<String>(
      context: tester.element(find.byType(Scaffold)),
      builder: (_) => const MessageInputDialog(),
    );
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final field = find.byType(TextFormField);
    await tester.ensureVisible(field);
    await tester.tap(field);
    await tester.enterText(field, 'Hello from LocalSend');
    await tester.pumpAndSettle();
    final confirm = find.widgetWithText(FilledButton, t.general.confirm);
    expect(confirm.hitTestable(), findsOneWidget);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(await result, 'Hello from LocalSend');
  });
}
