import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/pages/tabs/transfer_workspace.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:localsend_app/widget/dialogs/add_file_dialog.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

import 'native_transfer_test.dart' show workspaceFixture;

enum _Result { canceled, busy, denied, full, partial, success }

class _Documents extends NativeSelectionPickerHost {
  _Result next = _Result.canceled;
  int requests = 0;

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
      unawaited(AddFileDialog.open(context: context, options: const [FilePickerOption.file]).then(completed.add));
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
