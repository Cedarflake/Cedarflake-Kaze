// Modified by Cedarflake for Kaze: exercise file handoff from a non-transfer tab.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/transfer/router_transfer_presentation.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';

class _SlowDirectory extends Fake implements Directory {
  final entries = StreamController<FileSystemEntity>();

  @override
  bool existsSync() => true;

  @override
  Stream<FileSystemEntity> list({bool recursive = false, bool followLinks = true}) => entries.stream;
}

void main() {
  late RefenaContainer ref;

  Future<void> mount(WidgetTester tester) async {
    ref = RefenaContainer(overrides: [transferPresentationProvider.overrideWithBuilder((ref) => RouterTransferPresentation(ref))]);
    addTearDown(ref.disposeContainer);
    ref.read(homePageControllerProvider).changeTab(HomeTab.receive);
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: ref.read(navigationProvider).key,
        home: const Scaffold(),
      ),
    );
  }

  Future<void> importDirectory(_SlowDirectory directory, {bool withText = false}) {
    return IOOverrides.runZoned(
      () => ref.global.dispatchAsync(
        HandleAppStartArgumentsAction(
          args: [
            'slow-directory',
            if (withText) ...['--text', 'ready'],
          ],
        ),
      ),
      createDirectory: (_) => directory,
    );
  }

  testWidgets('shows progress for a slow file handoff, then selects the Send tab', (tester) async {
    await mount(tester);
    final directory = _SlowDirectory();
    final loading = importDirectory(directory, withText: true);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(find.byType(LoadingDialog), findsOneWidget);
    await directory.entries.close();
    await loading;
    await tester.pumpAndSettle();
    expect(find.byType(LoadingDialog), findsNothing);
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.send);
  });

  testWidgets('empty and missing Explorer sources keep the old draft off screen and explain partial selection', (tester) async {
    await mount(tester);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'previous'));
    final previous = ref.read(selectedSendingFilesProvider);
    final directory = _SlowDirectory();
    final empty = importDirectory(directory);
    await directory.entries.close();
    await empty;
    await tester.pumpAndSettle();
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.receive);
    expect(ref.read(selectedSendingFilesProvider), same(previous));
    expect(find.text(t.sendTab.mobile.emptyFolder), findsOneWidget);
    const missing = 'missing-handoff-fixture.bin';
    await ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [missing]));
    await tester.pumpAndSettle();
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.receive);
    expect(ref.read(selectedSendingFilesProvider), same(previous));
    expect(find.text(t.sendTab.readFailed), findsOneWidget);
    await ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [missing, '--text', 'new']));
    await tester.pumpAndSettle();
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.send);
    expect(ref.read(selectedSendingFilesProvider).last.bytes, 'new'.codeUnits);
    expect(find.text(t.sendTab.unreadableSelection), findsOneWidget);
    expect(find.textContaining(missing), findsNothing);
  });

  testWidgets('a failed handoff removes its progress without dismissing another dialog', (tester) async {
    await mount(tester);
    final directory = _SlowDirectory();
    final result = importDirectory(directory);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(LoadingDialog), findsOneWidget);

    final navigator = ref.read(navigationProvider).key.currentState!;
    unawaited(
      showDialog<void>(
        context: navigator.context,
        builder: (_) => const AlertDialog(title: Text('Another dialog')),
      ),
    );
    await tester.pump();
    directory.entries.addError(const FileSystemException('Directory unavailable'));
    await directory.entries.close();
    await result;
    await tester.pumpAndSettle();

    expect(find.text('Another dialog'), findsOneWidget);
    expect(find.text(t.sendTab.readFailed, skipOffstage: false), findsOneWidget);
    expect(find.textContaining('Directory unavailable', skipOffstage: false), findsNothing);
    expect(find.byType(LoadingDialog, skipOffstage: false), findsNothing);
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.receive);
  });

  testWidgets('a launch without a selection leaves the current tab visible', (tester) async {
    await mount(tester);
    await ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: ['--hidden']));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(LoadingDialog), findsNothing);
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.receive);
  });
}
