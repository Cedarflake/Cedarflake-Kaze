import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/pages/apk_picker_page.dart';
import 'package:localsend_app/pages/tabs/transfer_workspace.dart';
import 'package:localsend_app/provider/apk_provider.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:localsend_app/widget/dialogs/add_file_dialog.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_app/widget/watcher/shortcut_watcher.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

import 'native_transfer_test.dart' show workspaceFixture;

enum _Result { canceled, busy, denied, full, partial, success }

class _Documents extends NativeSelectionPickerHost {
  _Result next = _Result.canceled;
  int requests = 0;
  var apk = Completer<CrossFile>();
  @override
  List<PickedFile> captureApplications(List<ApkSource> apps) => [() => apk.future];

  Future<PickedClipboard> Function() read = () async => const PickedClipboardEmpty();

  @override
  Future<PickedClipboard> readClipboard() {
    requests++;
    return read();
  }

  @override
  Future<List<PickedFile>> pickPlatformFiles({required String mimeType}) async {
    requests++;
    switch (next) {
      case _Result.canceled:
        return [];
      case _Result.busy:
        throw PlatformException(code: 'already_active');
      case _Result.denied:
      case _Result.full:
        final code = next == _Result.denied ? 0x80070005 : 0x80070070;
        throw PlatformException(code: 'System error', details: code.toSigned(32), message: 'private diagnostic');
      case _Result.partial:
      case _Result.success:
        return [
          () async => const CrossFile(
            name: 'ready.bin',
            fileType: FileType.other,
            size: 1,
            thumbnail: null,
            asset: null,
            path: null,
            bytes: [1],
            lastModified: null,
            lastAccessed: null,
          ),
          if (next == _Result.partial) () async => throw PlatformException(code: 'OPEN_FAILED', message: 'private diagnostic'),
        ];
    }
  }

  void mockAndroid(WidgetTester tester) {
    const picker = MethodChannel('org.localsend.localsend_app/localsend');
    const reader = MethodChannel('org.localsend.localsend_app/localsend/documents');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(picker, (call) async {
      if (call.method != 'pickFiles') return null;
      requests++;
      return switch (next) {
        _Result.canceled => throw PlatformException(code: 'CANCELED'),
        _Result.busy => throw PlatformException(code: 'BUSY'),
        _Result.denied => throw PlatformException(code: 'PERMISSION_DENIED', message: 'private diagnostic'),
        _Result.partial => ['content://fixture/readable', 'content://fixture/missing'],
        _ => ['content://fixture/ready'],
      };
    });
    messenger.setMockMethodCallHandler(reader, (call) async {
      expect(call.method, 'readFiles');
      if (next == _Result.full) throw PlatformException(code: 'ACCESS_FAILED', message: 'ENOSPC: private diagnostic');
      final uri = (call.arguments as List).first as String;
      return [
        {'name': '${Uri.parse(uri).pathSegments.last}.bin', 'uri': uri, 'size': 1, 'lastModified': null},
      ];
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(picker, null);
      messenger.setMockMethodCallHandler(reader, null);
    });
  }
}

Future<RefenaScope> _mount(WidgetTester tester, _Documents documents, {double? scale}) async {
  final android = defaultTargetPlatform == TargetPlatform.android;
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = android ? const Size(390, 844) : const Size(1060, 720);
  addTearDown(tester.view.reset);
  if (android) documents.mockAndroid(tester);
  final scope = workspaceFixture(defaultTargetPlatform, [], liveSelection: true, scale: scale) as RefenaScope;
  await scope.set(selectionPickerHostProvider.overrideWithValue(documents));
  await tester.pumpWidget(scope);
  await tester.pumpAndSettle();
  expect(scope.read(selectionPickerWorkflowProvider).host, same(documents));
  return scope;
}

Future<void> _pick(WidgetTester tester, _Documents documents, Finder button, _Result result) async {
  final before = documents.requests;
  documents.next = result;
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
  expect(documents.requests, before + 1);
  expect(find.textContaining('private diagnostic'), findsNothing);
  expect(find.byType(SnackBar), findsNothing);
  expect(tester.takeException(), isNull);
}

void main() {
  testWidgets('paste shortcut keeps the current tab on empty or superseded reads and shows feedback', (tester) async {
    final savedNavigator = Routerino.navigatorKey;
    addTearDown(() => Routerino.navigatorKey = savedNavigator);
    final navigator = Routerino.navigatorKey = GlobalKey<NavigatorState>();
    final documents = _Documents();
    final scope = RefenaScope(
      overrides: [selectionPickerHostProvider.overrideWithValue(documents)],
      child: ShortcutWatcher(
        child: MaterialApp(
          navigatorKey: navigator,
          home: Scaffold(
            body: TextButton(autofocus: true, onPressed: () {}, child: const Text('Keyboard focus')),
          ),
        ),
      ),
    );
    await tester.pumpWidget(scope);
    await tester.pumpAndSettle();
    final home = scope.redux(homePageControllerProvider);
    home.dispatch(ChangeTabAction(HomeTab.settings));
    final selection = scope.redux(selectedSendingFilesProvider);
    selection.dispatch(AddMessageAction(message: 'previous'));
    final original = scope.read(selectedSendingFilesProvider);
    final modifier = defaultTargetPlatform == TargetPlatform.macOS ? LogicalKeyboardKey.metaLeft : LogicalKeyboardKey.controlLeft;
    Future<void> paste() async {
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyV);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();
    }

    await paste();
    expect(documents.requests, 1);
    expect(scope.read(selectedSendingFilesProvider), same(original));
    expect(scope.read(homePageControllerProvider).currentTab, HomeTab.settings);
    expect(find.text(t.general.noItemInClipboard), findsOneWidget);
    final delayed = Completer<PickedClipboard>();
    documents.read = () => delayed.future;
    await paste();
    selection.dispatch(AddMessageAction(message: 'newer pick', replace: true));
    final newer = scope.read(selectedSendingFilesProvider);
    delayed.complete(const PickedClipboardText('old clipboard'));
    await tester.pumpAndSettle();
    expect(scope.read(selectedSendingFilesProvider), same(newer));
    expect(scope.read(homePageControllerProvider).currentTab, HomeTab.settings);
    final leftPage = Completer<PickedClipboard>();
    documents.read = () => leftPage.future;
    await paste();
    home.dispatch(ChangeTabAction(HomeTab.history));
    leftPage.complete(const PickedClipboardText('no longer on this page'));
    await tester.pumpAndSettle();
    expect(scope.read(selectedSendingFilesProvider), same(newer));
    expect(scope.read(homePageControllerProvider).currentTab, HomeTab.history);
    final beforeShare = documents.requests;
    home.dispatch(ChangeTabAction(HomeTab.send, sharedFiles: newer));
    await paste();
    expect(documents.requests, beforeShare);
    expect(scope.read(homePageControllerProvider).sharedFiles, same(newer));
    home.dispatch(ChangeTabAction(HomeTab.settings));
    documents.read = () async => const PickedClipboardText('paste this');
    await paste();
    expect(scope.read(homePageControllerProvider).currentTab, HomeTab.send);
    expect(scope.read(selectedSendingFilesProvider).single.fromClipboard, isTrue);
    expect(tester.takeException(), isNull);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.macOS}));

  testWidgets('a covered app picker stays usable and closes only its own route on retry', (tester) async {
    final documents = _Documents();
    final scope = await _mount(tester, documents);
    const app = ApkSource(appName: 'Sample', packageName: 'org.example.fixture', versionName: '1', apkFilePath: 'sample.apk', icon: null);
    await scope.set(apkProvider.overrideWithFutureBuilder((_, _) async => [app]));
    await scope.set(apkSizeProvider.overrideWithFutureBuilder((_, _) async => 1));
    final context = tester.element(find.byType(TransferWorkspace));
    final pending = scope.global.dispatchAsync(PickFileAction(context: context, option: FilePickerOption.app));
    await tester.pumpAndSettle();
    final tile = find.widgetWithText(ListTile, app.appName);
    const sample = CrossFile(
      name: 'sample.apk',
      fileType: FileType.apk,
      size: 1,
      thumbnail: null,
      asset: null,
      path: 'sample.apk',
      bytes: null,
      lastModified: null,
      lastAccessed: null,
    );
    for (final root in [false, true]) {
      documents.apk = Completer<CrossFile>();
      await tester.tap(tile);
      await tester.pump();
      expect(tester.widget<ListTile>(tile).enabled, isFalse);
      final navigator = Navigator.of(tester.element(tile), rootNavigator: root);
      unawaited(
        showDialog<void>(
          context: tester.element(tile),
          useRootNavigator: root,
          builder: (_) => const AlertDialog(title: Text('Incoming')),
        ),
      );
      await tester.pumpAndSettle();
      documents.apk.complete(sample);
      await tester.pumpAndSettle();
      expect(find.text('Incoming'), findsOneWidget);
      navigator.pop();
      await tester.pumpAndSettle();
      expect(tester.widget<ListTile>(tile).enabled, isTrue);
      expect(scope.read(selectedSendingFilesProvider), isEmpty);
    }
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.byType(ApkPickerPage), findsNothing);
    expect(await pending, same(scope.read(selectedSendingFilesProvider)));
    expect(scope.read(selectedSendingFilesProvider).single.name, 'sample.apk');
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  testWidgets('a superseded or closing add-file dialog cannot confirm a replacement from elsewhere', (tester) async {
    final documents = _Documents();
    final scope = await _mount(tester, documents);
    final selection = scope.redux(selectedSendingFilesProvider);
    final context = tester.element(find.byType(TransferWorkspace));
    final completed = <bool>[];
    final pending = Completer<PickedClipboard>();
    documents.read = () => pending.future;
    unawaited(AddFileDialog.open(context: context, options: const [FilePickerOption.clipboard]).then((files) => completed.add(files != null)));
    await tester.pumpAndSettle();
    final form = find.byType(AddFileDialog);
    final select = find.descendant(of: form, matching: find.byType(TransferSourceButton));
    await tester.tap(select);
    await tester.pump();
    expect(documents.requests, 1);
    selection.dispatch(AddMessageAction(message: 'other source', replace: true));
    pending.complete(const PickedClipboardText('stale'));
    await tester.pumpAndSettle();
    expect(form, findsOneWidget);
    expect(completed, isEmpty);

    documents.read = () async => const PickedClipboardText('confirmed');
    await tester.tap(select);
    await tester.pump();
    expect(documents.requests, 2);
    expect(completed, isEmpty);
    selection.dispatch(AddMessageAction(message: 'during dismissal', replace: true));
    final last = scope.read(selectedSendingFilesProvider);
    await tester.pumpAndSettle();
    expect(form, findsNothing);
    expect(completed, [false]);
    expect(scope.read(selectedSendingFilesProvider), same(last));

    final closed = Completer<PickedClipboard>();
    documents.read = () => closed.future;
    unawaited(AddFileDialog.open(context: context, options: const [FilePickerOption.clipboard]).then((files) => completed.add(files != null)));
    await tester.pumpAndSettle();
    await tester.tap(select);
    await tester.pump();
    expect(documents.requests, 3);
    await tester.tap(find.descendant(of: form, matching: find.text(t.general.close)));
    closed.complete(const PickedClipboardText('after close'));
    await tester.pumpAndSettle();
    expect(completed, [false, false]);
    expect(scope.read(selectedSendingFilesProvider), same(last));
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('add file keeps the same form over a draft until a successful selection or explicit close', (tester) async {
    final documents = _Documents();
    final scope = await _mount(tester, documents);
    final android = defaultTargetPlatform == TargetPlatform.android;
    scope
        .redux(selectedSendingFilesProvider)
        .dispatch(
          AddBinaryAction(bytes: Uint8List.fromList([1]), fileType: FileType.other, fileName: 'draft.bin'),
        );
    await tester.pumpAndSettle();
    final original = scope.read(selectedSendingFilesProvider);
    final completed = <bool>[];
    final form = find.byType(AddFileDialog);
    final select = find.descendant(of: form, matching: find.byType(TransferSourceButton));
    final close = find.descendant(of: form, matching: find.text(t.general.close));
    Future<void> open() async {
      final context = tester.element(find.byType(TransferWorkspace));
      unawaited(AddFileDialog.open(context: context, options: const [FilePickerOption.file]).then((files) => completed.add(files != null)));
      await tester.pumpAndSettle();
    }

    await open();
    final route = ModalRoute.of(tester.element(form));
    for (final (result, feedback) in [
      (_Result.canceled, null),
      (_Result.busy, null),
      (_Result.denied, t.dialogs.noPermission.content),
      (_Result.full, t.sendTab.storageFull),
      (_Result.partial, android ? t.sendTab.unreadableSelection : t.sendTab.readFailed),
    ]) {
      await _pick(tester, documents, select, result);
      expect(completed, isEmpty);
      expect(ModalRoute.of(tester.element(form)), same(route));
      expect(find.byType(BottomSheet), android ? findsOneWidget : findsNothing);
      expect(find.byType(AlertDialog), android ? findsNothing : findsOneWidget);
      expect(close, findsOneWidget);
      expect(find.byType(TransferNotice), feedback == null ? findsNothing : findsOneWidget);
      if (feedback != null) expect(find.descendant(of: form, matching: find.text(feedback)), findsOneWidget);
      final files = scope.read(selectedSendingFilesProvider);
      if (android && result == _Result.partial) {
        expect(files.first, same(original.single));
        expect(files.map((file) => file.name), ['draft.bin', 'readable.bin']);
      } else {
        expect(files, same(original));
      }
    }

    await _pick(tester, documents, select, _Result.success);
    expect(form, findsNothing);
    expect(completed, [true]);
    final committed = scope.read(selectedSendingFilesProvider);
    expect(committed.map((file) => file.name), [
      if (android) ...['draft.bin', 'readable.bin'],
      'ready.bin',
    ]);
    await open();
    await _pick(tester, documents, select, _Result.denied);
    expect(close, findsOneWidget);
    await tester.tap(close);
    await tester.pumpAndSettle();
    expect(form, findsNothing);
    expect(completed, [true, false]);
    expect(scope.read(selectedSendingFilesProvider), same(committed));
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('permission feedback has a reachable dismiss action at large type in either orientation', (tester) async {
    final documents = _Documents();
    await _mount(tester, documents, scale: 2);
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final browse = find.descendant(of: sheet, matching: find.text(t.sendTab.mobile.browse));
    await _pick(tester, documents, browse, _Result.denied);
    final dismiss = find.descendant(of: sheet, matching: find.byWidgetPredicate((w) => w is IconButton && w.tooltip == t.general.close));
    for (final size in [const Size(320, 480), const Size(568, 320)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      expect(find.text(t.dialogs.noPermission.content), findsOneWidget);
      expect(MediaQuery.textScalerOf(tester.element(sheet)).scale(14), 28);
      expect(dismiss, findsOneWidget);
      expect(dismiss.hitTestable(), findsOneWidget, reason: '$size, ${tester.getRect(dismiss)}');
      expect(tester.takeException(), isNull);
    }
    await tester.tap(dismiss);
    await tester.pumpAndSettle();
    expect(sheet, findsOneWidget);
    expect(find.byType(TransferNotice), findsNothing);
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  testWidgets('phone browse failures stay in the content sheet and dismiss independently of the draft', (tester) async {
    final documents = _Documents();
    final scope = await _mount(tester, documents);
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final original = tester.element(sheet);
    final browse = find.descendant(of: sheet, matching: find.text(t.sendTab.mobile.browse));
    await _pick(tester, documents, browse, _Result.success);
    final draft = scope.read(selectedSendingFilesProvider);
    expect(draft.single.name, 'ready.bin');
    for (final (result, feedback) in [(_Result.denied, t.dialogs.noPermission.content), (_Result.full, t.sendTab.storageFull)]) {
      await _pick(tester, documents, browse, result);
      expect(tester.element(sheet), same(original));
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.byType(TransferNotice), findsOneWidget);
      expect(find.descendant(of: sheet, matching: find.text(feedback)), findsOneWidget);
      final clipboard = find.descendant(of: sheet, matching: find.text(FilePickerOption.clipboard.label));
      expect(clipboard.hitTestable(), findsOneWidget);
      expect(tester.getBottomLeft(clipboard).dy, lessThan(tester.getTopLeft(find.byType(TransferNotice)).dy));
      expect(scope.read(selectedSendingFilesProvider), same(draft));
    }
    await tester.tap(find.descendant(of: sheet, matching: find.text(t.general.close)));
    await tester.pumpAndSettle();
    expect(tester.element(sheet), same(original));
    expect(find.byType(TransferNotice), findsNothing);
    await tester.tap(find.descendant(of: sheet, matching: find.text(t.general.done)));
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    expect(scope.read(selectedSendingFilesProvider), same(draft));
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));
}
