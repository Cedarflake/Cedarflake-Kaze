import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/widget/dialogs/local_network_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final labels = t.dialogs.localNetworkUnauthorized;
  final settings = find.widgetWithText(FilledButton, labels.gotoSettings);
  final close = find.widgetWithText(TextButton, t.general.close);

  Future<BuildContext> pumpHome(WidgetTester tester, TargetPlatform platform, {double scale = 1}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final brightness = platform == TargetPlatform.android ? Brightness.light : Brightness.dark;
    await tester.pumpWidget(
      MaterialApp(
        theme: getTheme(ColorMode.localsend, Colors.blue, brightness, null, isTv: false).copyWith(platform: platform),
        home: const Scaffold(),
      ),
    );
    return tester.element(find.byType(Scaffold));
  }

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform shows one sheet and keeps settings failure visible across rotation and retry', (tester) async {
      final home = await pumpHome(tester, platform, scale: 2);
      var attempts = 0;
      final result = openTransferPanel<void>(home, LocalNetworkDialog(openSettings: () async => ++attempts > 1));
      await tester.pumpAndSettle();
      expect(attempts, 0);
      expect(find.byType(BottomSheet), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text(labels.description), findsOneWidget);
      expect(settings.hitTestable(), findsOneWidget);
      await tester.tap(settings);
      await tester.pumpAndSettle();
      expect(find.text(labels.openFailed), findsOneWidget);
      expect(find.text(labels.description), findsNothing);
      expect(find.byType(TransferNotice), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      tester.view.physicalSize = const Size(568, 320);
      await tester.pumpAndSettle();
      expect(find.text(labels.openFailed), findsOneWidget);
      expect(settings.hitTestable(), findsOneWidget);
      expect(close.hitTestable(), findsOneWidget);
      await tester.tap(settings);
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(find.byType(TransferNotice), findsNothing);
      // Opening the system page says nothing about whether permission was granted.
      expect(find.text(labels.description), findsOneWidget);
      expect(find.byType(LocalNetworkDialog), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      await result;
      expect(find.byType(BottomSheet), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a pending settings request blocks repeat taps but Close stays available', (tester) async {
    final home = await pumpHome(tester, TargetPlatform.android);
    final gate = Completer<bool>();
    var attempts = 0;
    final result = openTransferPanel<void>(
      home,
      LocalNetworkDialog(
        openSettings: () {
          attempts++;
          return gate.future;
        },
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(settings);
    await tester.tap(settings);
    await tester.pump();
    expect(attempts, 1);
    expect(tester.widget<FilledButton>(settings).onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.pump(loadingDelay);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(close);
    await tester.pumpAndSettle();
    await result;
    gate.completeError(StateError('late platform error'));
    await tester.pumpAndSettle();
    expect(find.byType(TransferNotice), findsNothing);
    expect(find.byType(LocalNetworkDialog), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a settings exception under another task stays in its own step and Back restores the sheet', (tester) async {
    final home = await pumpHome(tester, TargetPlatform.iOS);
    final sheet = openTransferPanel<void>(home, const Text('Device list'));
    await tester.pumpAndSettle();
    final list = tester.element(find.text('Device list'));
    final route = ModalRoute.of(list);
    final gate = Completer<bool>();
    final help = openTransferPanel<void>(list, LocalNetworkDialog(openSettings: () => gate.future));
    await tester.pumpAndSettle();
    expect(ModalRoute.of(tester.element(settings)), same(route));
    expect(find.byType(BottomSheet), findsOneWidget);
    await tester.tap(settings);
    await tester.pump();
    final incoming = openTransferPanel<void>(tester.element(close), const Text('Incoming request'));
    await tester.pumpAndSettle();
    gate.completeError(StateError('platform code 12345'));
    await tester.pumpAndSettle();
    expect(find.text('Incoming request'), findsOneWidget);
    expect(find.byType(TransferNotice), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await incoming;
    expect(find.text(labels.openFailed), findsOneWidget);
    expect(find.textContaining('12345'), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await help;
    expect(find.text('Device list'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await sheet;
  });
}
