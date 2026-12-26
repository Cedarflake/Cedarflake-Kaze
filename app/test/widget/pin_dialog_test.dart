import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nanoid2/nanoid2.dart';

void main() {
  final field = find.byType(TextFormField);
  final confirm = find.widgetWithText(FilledButton, t.general.confirm);
  final cancel = find.widgetWithText(TextButton, t.general.cancel);
  EditableText input(WidgetTester tester) => tester.widget<EditableText>(find.byType(EditableText));

  Future<BuildContext> pumpHome(WidgetTester tester, {bool mobile = false}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = mobile ? const Size(320, 568) : const Size(1000, 680);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: getTheme(ColorMode.localsend, Colors.blue, mobile ? Brightness.light : Brightness.dark, null, isTv: false).copyWith(
          platform: mobile ? TargetPlatform.android : TargetPlatform.windows,
        ),
        home: const Scaffold(),
      ),
    );
    return tester.element(find.byType(Scaffold));
  }

  testWidgets('a rejected PIN stays focused on empty Done and clears its inline error on edit', (tester) async {
    final context = await pumpHome(tester);
    final result = openTransferPanel<String>(context, const PinDialog(obscureText: true, showInvalidPin: true));
    await tester.pumpAndSettle();
    expect(find.text(t.dialogs.pin.title), findsOneWidget);
    expect(find.descendant(of: field, matching: find.text(t.dialogs.pin.retry)), findsOneWidget);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    expect(input(tester).obscureText, isTrue);
    expect(input(tester).autocorrect, isFalse);
    expect(input(tester).enableIMEPersonalizedLearning, isFalse);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(input(tester).focusNode.hasFocus, isTrue);
    expect(find.text(t.dialogs.pin.retry), findsOneWidget);

    const pin = " Q9--'甲 ";
    await tester.enterText(field, pin);
    await tester.pumpAndSettle();
    expect(find.text(t.dialogs.pin.retry), findsNothing);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNotNull);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.byType(PinDialog), findsNothing);
    expect(await result, pin);
  });

  testWidgets('a large type PIN sheet keeps the edited value and reachable actions above the keyboard on rotation', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final context = await pumpHome(tester, mobile: true);
    final result = openTransferPanel<String>(context, const PinDialog(obscureText: false));
    await tester.pumpAndSettle();
    final editable = tester.state<EditableTextState>(find.byType(EditableText));
    final focus = input(tester).focusNode;
    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    await tester.pumpAndSettle();
    expect(tester.state<EditableTextState>(find.byType(EditableText)), same(editable));
    expect(focus.hasFocus, isTrue);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text(t.dialogs.pin.setTitle), findsOneWidget);
    expect(find.text(t.dialogs.pin.receiveHint), findsOneWidget);
    expect(input(tester).obscureText, isFalse);
    await tester.ensureVisible(field);
    await tester.enterText(field, 'draft');
    await tester.pumpAndSettle();
    await tester.enterText(field, '');
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    await tester.enterText(field, 'h6ptJ3');
    await tester.pumpAndSettle();
    const selection = TextSelection.collapsed(offset: 2);
    input(tester).controller.selection = selection;
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(568, 320);
    tester.view.viewInsets = const FakeViewPadding(bottom: 144);
    await tester.pumpAndSettle();
    expect(tester.state<EditableTextState>(find.byType(EditableText)), same(editable));
    expect(focus.hasFocus, isTrue);
    expect(input(tester).controller.text, 'h6ptJ3');
    expect(input(tester).controller.selection, selection);
    await tester.ensureVisible(confirm);
    await tester.pumpAndSettle();
    expect(confirm.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(confirm).dy, lessThanOrEqualTo(320 - 144));
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.byType(PinDialog), findsNothing);
    expect(await result, 'h6ptJ3');
  });

  testWidgets('large type keeps the receiving device and rejected PIN visible on a short phone', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final context = await pumpHome(tester, mobile: true);
    final peer = Device.empty.copyWith(alias: 'Office', ip: '192.168.1.2', fingerprint: 'office');
    final result = openTransferPanel<String>(context, PinDialog(recipient: peer, obscureText: true, showInvalidPin: true));
    await tester.pumpAndSettle();
    final editor = tester.state<EditableTextState>(find.byType(EditableText));
    for (final size in [const Size(320, 480), const Size(568, 320)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      final who = find.textContaining(peer.alias);
      final error = find.text(t.dialogs.pin.retry);
      expect(tester.getTopLeft(who).dy, greaterThanOrEqualTo(tester.getTopLeft(find.byType(BottomSheet)).dy));
      expect(tester.getBottomLeft(error).dy, lessThanOrEqualTo(tester.getTopLeft(confirm).dy));
      expect(field.hitTestable(), findsOneWidget);
      expect(tester.state<EditableTextState>(find.byType(EditableText)), same(editor));
      if (size.width > size.height) expect(tester.getTopRight(who).dx, lessThan(tester.getTopLeft(field).dx));
      expect(tester.takeException(), isNull);
    }
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  testWidgets('web sharing generates a stable editable PIN and Back cancels just that step', (tester) async {
    final context = await pumpHome(tester);
    final share = TransferSteps.open<void>(context, const AlertDialog(title: Text('Web share')));
    await tester.pumpAndSettle();
    final parent = tester.element(find.byType(AlertDialog));
    final route = ModalRoute.of(parent);
    final result = TransferSteps.open<String>(parent, const PinDialog(obscureText: false, generateRandom: true));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(ModalRoute.of(tester.element(field)), same(route));
    final generated = input(tester).controller.text;
    expect(generated, hasLength(6));
    expect(generated.split('').every(Alphabet.noDoppelganger.contains), isTrue);
    tester.view.physicalSize = const Size(880, 620);
    await tester.pumpAndSettle();
    expect(input(tester).controller.text, generated);
    await tester.enterText(field, 'replacement');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Web share'), findsOneWidget);
    expect(await result, isNull);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await share;
  });

  testWidgets('late PIN actions leave a covering request open and Cancel discards the draft', (tester) async {
    final context = await pumpHome(tester);
    final result = openTransferPanel<String>(context, const PinDialog(obscureText: false, pin: 'preset', generateRandom: true));
    await tester.pumpAndSettle();
    expect(input(tester).controller.text, 'preset');
    final submitPin = tester.widget<FilledButton>(confirm).onPressed!;
    final cancelPin = tester.widget<TextButton>(cancel).onPressed!;
    final incoming = showDialog<void>(
      context: tester.element(field),
      builder: (_) => const AlertDialog(title: Text('Incoming')),
    );
    await tester.pumpAndSettle();
    submitPin();
    cancelPin();
    await tester.pumpAndSettle();
    expect(find.text('Incoming'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await incoming;
    expect(input(tester).controller.text, 'preset');
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect(find.byType(PinDialog), findsNothing);
    expect(await result, isNull);
  });
}
