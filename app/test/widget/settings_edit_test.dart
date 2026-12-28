import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/pages/debug/security_debug_page.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/widget/copyable_text.dart';
import 'package:localsend_app/widget/dialogs/text_field_with_actions.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';

void main() {
  final name = t.settingsTab.network.alias;
  final suggestion = t.settingsTab.network.useSystemName;
  final input = find.byType(TextFormField);
  final save = find.text(t.general.save);

  testWidgets('identity diagnostics only offer public data and cancelling a reset preserves the identity', (tester) async {
    const identity = StoredSecurityContext(privateKey: 'private-test-only', publicKey: 'public', certificate: 'cert', certificateHash: 'fingerprint');
    final persistence = MockPersistenceService();
    when(persistence.getSecurityContext()).thenReturn(identity);
    await tester.pumpWidget(
      RefenaScope(
        overrides: [persistenceProvider.overrideWithValue(persistence), tvProvider.overrideWithValue(false)],
        child: const MaterialApp(home: SecurityDebugPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.widgetList<CopyableText>(find.byType(CopyableText)).map((widget) => widget.value), [
      identity.certificateHash,
      identity.certificate,
      identity.publicKey,
    ]);
    expect(find.textContaining(identity.privateKey, findRichText: true), findsNothing);
    await tester.tap(find.text(t.diagnostics.resetIdentity));
    await tester.pumpAndSettle();
    expect(find.text(t.diagnostics.resetWarning), findsOneWidget);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(find.text(t.diagnostics.resetWarning), findsNothing);
    expect(find.text(identity.certificateHash, findRichText: true), findsOneWidget);
    verifyNever(persistence.setSecurityContext(any));
  });

  Future<void> mount(
    WidgetTester tester,
    Widget row, {
    bool desktop = false,
    double scale = 1,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = desktop ? const Size(1000, 680) : const Size(360, 740);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      RefenaScope(
        overrides: [tvProvider.overrideWithValue(false)],
        child: MaterialApp(
          theme: getTheme(ColorMode.localsend, Colors.blue, desktop ? Brightness.dark : Brightness.light, null, isTv: false).copyWith(
            platform: desktop ? TargetPlatform.windows : TargetPlatform.android,
          ),
          home: Scaffold(body: row),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a late system name cannot overwrite a newer draft and cancel preserves the original', (tester) async {
    final result = Completer<String?>();
    final controller = TextEditingController(text: 'Before');
    addTearDown(controller.dispose);
    await mount(
      tester,
      TextFieldWithActions(
        controller: controller,
        icon: Symbols.devices_rounded,
        name: name,
        allowEmpty: false,
        suggestions: [(label: suggestion, icon: Symbols.computer_rounded, read: () => result.future)],
        onSubmitted: (_) async => fail('A canceled edit cannot save'),
      ),
      scale: 2,
    );
    await tester.tap(find.text(name));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    await tester.tap(find.text(suggestion));
    await tester.enterText(input, 'New name');
    result.complete('Late system result');
    await tester.pumpAndSettle();
    expect(tester.widget<TextFormField>(input).controller!.text, 'New name');
    expect(controller.text, 'Before');
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(controller.text, 'Before');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a setting can be corrected and saved once after a failed write', (tester) async {
    var attempts = 0;
    final first = Completer<void>();
    final controller = TextEditingController(text: 'Before');
    addTearDown(controller.dispose);
    await mount(
      tester,
      TextFieldWithActions(
        controller: controller,
        icon: Symbols.devices_rounded,
        name: name,
        allowEmpty: false,
        suggestions: [(label: suggestion, icon: Symbols.computer_rounded, read: () async => null)],
        onSubmitted: (value) async {
          expect(value, 'Study');
          if (++attempts == 1) await first.future;
        },
      ),
      desktop: true,
    );
    await tester.tap(find.text(name));
    await tester.pumpAndSettle();
    await tester.tap(find.text(suggestion));
    await tester.pumpAndSettle();
    expect(find.text(t.failures.deviceName), findsOneWidget);
    await tester.enterText(input, '   ');
    await tester.pump();
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    await tester.enterText(input, ' Study ');
    await tester.pumpAndSettle();
    final submit = tester.widget<FilledButton>(find.byType(FilledButton)).onPressed!;
    submit();
    submit();
    await tester.pump();
    await tester.pump(loadingDelay - const Duration(milliseconds: 1));
    expect(attempts, 1);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    first.completeError(StateError('raw diagnostic'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text(t.failures.setting), findsOneWidget);
    expect(find.textContaining('raw diagnostic'), findsNothing);
    expect(find.text(t.failures.deviceName), findsNothing);
    expect(controller.text, 'Before');
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.byType(AlertDialog), findsNothing);
    expect(controller.text, 'Study');
  });

  testWidgets('failed switches and choices keep the actual value and show one inline explanation', (tester) async {
    var writes = 0;
    Future<void> write(bool value) async {
      writes++;
      if (writes.isOdd) throw StateError('raw setting');
    }

    await mount(tester, SettingsSwitch(icon: Symbols.lock_rounded, label: 'Lock', value: false, onChanged: write));
    await tester.tap(find.text('Lock'));
    await tester.pumpAndSettle();
    expect(find.text(t.failures.setting), findsOneWidget);
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
    await tester.tap(find.text('Lock'));
    await tester.pumpAndSettle();
    expect(find.byType(TransferNotice), findsNothing);
    await mount(
      tester,
      SettingsChoice<bool>(
        icon: Symbols.lock_rounded,
        label: 'Lock',
        value: false,
        options: const {false: 'Disabled', true: 'Enabled'},
        onChanged: write,
      ),
    );
    await tester.tap(find.text('Disabled'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enabled'));
    await tester.pumpAndSettle();
    expect(find.text(t.failures.setting), findsOneWidget);
    expect(find.text('Disabled'), findsOneWidget);
    expect(find.textContaining('raw setting'), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(writes, 3);
  });
}
