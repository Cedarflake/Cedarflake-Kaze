import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/widget/dialogs/cancel_session_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shared Material sheet uses a drag handle and left aligned title without changing cancel decisions', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 760);
    addTearDown(tester.view.reset);
    bool? result;
    await tester.pumpWidget(
      MaterialApp(
        theme: getTheme(ColorMode.localsend, Colors.blue, Brightness.dark, null, isTv: false).copyWith(platform: TargetPlatform.android),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () async {
                  result = await showTransferSheet<bool>(context, const CancelSessionDialog());
                },
                child: const Text('open sheet'),
              ),
            ),
          ),
        ),
      ),
    );
    Future<void> openAndCheck() async {
      await tester.tap(find.text('open sheet'));
      await tester.pumpAndSettle();
      final sheet = find.byType(BottomSheet);
      expect(sheet, findsOneWidget);
      expect(tester.widget<BottomSheet>(sheet).showDragHandle, isTrue);
      final heading = find.text(t.dialogs.cancelSession.title);
      expect(tester.widget<Text>(heading).textAlign, TextAlign.start);
      expect(tester.getTopLeft(heading).dx, lessThan(tester.getCenter(sheet).dx));
    }

    await openAndCheck();
    await tester.tap(find.text(t.general.continueStr));
    await tester.pumpAndSettle();
    expect(result, isFalse);
    await openAndCheck();
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(result, isTrue);
    expect(find.byType(BottomSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
