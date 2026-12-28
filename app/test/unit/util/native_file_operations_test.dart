import 'dart:io';

import 'package:flutter/foundation.dart' show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/file_picker.dart';
import 'package:localsend_app/util/native/open_file.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:localsend_app/util/native/storage_permission.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:refena_flutter/refena_flutter.dart';

class _Metadata extends Fake implements RustLibApi {
  @override
  Future<rust.FileMetadata?> crateApiMetadataReadFileMetadata({required String path}) async => null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const documents = MethodChannel('org.localsend.localsend_app/localsend');
  const pasteboard = MethodChannel('pasteboard');
  const clipboard = MethodChannel('kaze/clipboard');
  const camera = MethodChannel('plugins.flutter.io/image_picker');
  const opener = MethodChannel('open_file');
  const permissions = MethodChannel('flutter.baseflow.com/permissions/methods');

  setUpAll(() => RustLib.initMock(api: _Metadata()));
  tearDown(() {
    for (final channel in [documents, clipboard, pasteboard, camera, opener, permissions, SystemChannels.platform]) {
      messenger.setMockMethodCallHandler(channel, null);
    }
  });

  test('picker cancellation and failure are typed without choosing presentation text', () async {
    for (final (code, expected) in [
      ('CANCELED', NativePickerFailure.cancelled),
      ('BUSY', NativePickerFailure.busy),
      ('already_active', NativePickerFailure.busy),
      ('multiple_request', NativePickerFailure.busy),
      ('PICKER_FAILED', NativePickerFailure.pickerFailed),
      ('ACCESS_FAILED', NativePickerFailure.readFailed),
      ('permission_denied', NativePickerFailure.permission),
      ('camera_access_denied', NativePickerFailure.permission),
      ('photo_access_restricted', NativePickerFailure.permission),
      ('provider_unavailable', NativePickerFailure.other),
    ]) {
      messenger.setMockMethodCallHandler(documents, (call) async {
        expect(call.method, 'pickFiles');
        expect(call.arguments, {'mimeType': 'audio/*'});
        throw PlatformException(code: code);
      });
      await expectLater(
        pickAndroidDocumentUris(mimeType: 'audio/*'),
        throwsA(isA<PlatformException>().having(classifyPickerFailure, 'failure', expected)),
      );
    }
    expect(classifyPickerFailure(StateError('unavailable')), NativePickerFailure.other);
    messenger.setMockMethodCallHandler(documents, (call) async => null);
    expect(await pickAndroidDocumentUris(mimeType: '*/*'), isNull);
  });

  test('selection host recognizes storage and access failures without interpreting arbitrary errors as permission denial', () {
    const host = NativeSelectionPickerHost();
    for (final (error, expected) in [
      (PlatformException(code: 'System error', details: 0x80070005.toSigned(32)), PickerFailure.permission),
      (PlatformException(code: 'System error', details: 0x80070070.toSigned(32)), PickerFailure.storageFull),
      (PlatformException(code: 'System error', details: 0x800704C7.toSigned(32)), PickerFailure.cancelled),
      (PlatformException(code: 'ACCESS_FAILED', message: 'ENOSPC: No space left on device'), PickerFailure.storageFull),
      (PlatformException(code: 'ACCESS_FAILED', message: 'Permission denied'), PickerFailure.permission),
      (PlatformException(code: 'ACCESS_FAILED', message: 'Provider unavailable'), PickerFailure.readFailed),
      (const FileSystemException('Cannot read', 'gone.txt', OSError('No such file or directory', 2)), PickerFailure.readFailed),
      (StateError('Permission state error with PermissionState.denied.'), PickerFailure.permission),
      (StateError('Permission state error with PermissionState.restricted.'), PickerFailure.permission),
      (StateError('Permission state error with PermissionState.notDetermined.'), PickerFailure.other),
    ]) {
      expect(host.classifyFailure(error), expected, reason: error.toString());
    }
  });

  test('image and video selection preserve host channel and source', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(documents, (call) async {
      calls.add(call);
      return ['content://fixture/photos/1'];
    });
    for (final source in VisualMedia.values) {
      expect(await pickAndroidDocumentUris(mimeType: '*/*', visualMedia: source), ['content://fixture/photos/1']);
    }
    expect(calls.map((call) => call.method), List.filled(3, 'pickVisualMedia'));
    expect(calls.map((call) => call.arguments), VisualMedia.values.map((source) => source.name));
  });

  test('native file lists take priority without treating clipboard text or web links as files', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final path = File('${'子目录/' * 70}fixture.txt').absolute.path;
    String? text = path;
    final attempted = <String>[];
    List<String> files = [path];
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      expect(call.method, 'Clipboard.getData');
      return text == null ? null : {'text': text};
    });
    messenger.setMockMethodCallHandler(clipboard, (call) async {
      attempted.add(call.method);
      expect(call.method, 'readFiles');
      return files;
    });
    messenger.setMockMethodCallHandler(pasteboard, (call) async {
      expect(call.method, 'image');
      return null;
    });
    final first = await readClipboardSelection();
    expect(first, isA<ClipboardFileSelection>().having((value) => value.files.single.path, 'file', path));
    expect(attempted, ['readFiles']);
    files = ['https://example.org/file', 'relative.txt'];
    final second = await readClipboardSelection();
    expect(second, isA<ClipboardTextSelection>().having((value) => value.text, 'text', path));
    expect(attempted, ['readFiles', 'readFiles']);
    text = null;
    files = [];
    expect(await readClipboardSelection(), isA<EmptyClipboardSelection>());
    text = path;
    messenger.setMockMethodCallHandler(clipboard, (_) async => throw PlatformException(code: 'unavailable'));
    await expectLater(readClipboardSelection(), throwsA(isA<PlatformException>()));
  });

  test('an empty Android clipboard completes immediately and provider files stay typed', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    var payload = <String, Object>{};
    messenger.setMockMethodCallHandler(clipboard, (call) async {
      expect(call.method, 'readSelection');
      return payload;
    });
    expect(await readClipboardSelection(), isA<EmptyClipboardSelection>());
    payload = {'text': '/storage/emulated/0/Download/note.txt'};
    expect(await readClipboardSelection(), isA<ClipboardTextSelection>());
    const uri = 'content://com.cedarflake.kaze.clipboard/batch/5eed/name.txt';
    payload = {
      'files': [uri],
      'text': 'file name',
    };
    final files = await readClipboardSelection() as ClipboardFileSelection;
    expect(files.files.single.path, uri);
  });

  test('clipboard bitmap without a file item uses typed bytes from a synthetic fixture', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final dir = await Directory.systemTemp.createTemp('kaze-clipboard-fixture-');
    final file = File('${dir.path}${Platform.pathSeparator}fixture.png');
    final image = Uint8List.fromList([137, 80, 78, 71, 13, 10, 26, 10, 1]);
    await file.writeAsBytes(image);
    addTearDown(() async {
      if (await file.exists()) await file.delete();
      await dir.delete();
    });
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async => null);
    messenger.setMockMethodCallHandler(clipboard, (call) async => <String>[]);
    messenger.setMockMethodCallHandler(pasteboard, (call) async {
      expect(call.method, 'image');
      return Platform.isWindows ? file.path : image;
    });
    final result = await readClipboardSelection();
    expect(
      result,
      isA<ClipboardImageSelection>().having((value) => value.bytes, 'bytes', image).having((value) => value.fileName, 'name', endsWith('.png')),
    );
  });

  test('lost camera data restores a file into the selection without a page', () async {
    final dir = await Directory.systemTemp.createTemp('kaze-camera-fixture-');
    final file = await File('${dir.path}${Platform.pathSeparator}photo.png').writeAsBytes([1, 2, 3]);
    addTearDown(() async {
      await file.delete();
      await dir.delete();
    });
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final original = ref.read(selectedSendingFilesProvider);
    messenger.setMockMethodCallHandler(camera, (call) async {
      expect(call.method, 'retrieve');
      return {
        'type': 'image',
        'path': file.path,
        'pathList': [file.path],
      };
    });
    expect(await ref.read(selectionPickerWorkflowProvider).restoreCameraSelection(), true);
    expect(ref.read(selectedSendingFilesProvider).single.path, file.path);
    expect(ref.read(selectedSendingFilesProvider).single.size, 3);
    expect(original, isEmpty);
    messenger.setMockMethodCallHandler(camera, (call) async => null);
    expect(await ref.read(selectionPickerWorkflowProvider).restoreCameraSelection(), false);
    expect(ref.read(selectedSendingFilesProvider).length, 1);
    messenger.setMockMethodCallHandler(camera, (call) async => throw PlatformException(code: 'unavailable'));
    expect(await ref.read(selectionPickerWorkflowProvider).restoreCameraSelection(), false);
    expect(ref.read(selectedSendingFilesProvider).length, 1);
  });

  test('file open results are typed for local files, revoked content URI and successful content URI', () async {
    messenger.setMockMethodCallHandler(opener, (call) async {
      expect(call.arguments['file_path'], 'fixture.pdf');
      return '{"type":0,"message":"done"}';
    });
    expect(await openStoredFile(FileType.other, 'fixture.pdf', receivedName: 'fixture.pdf'), FileOpenOutcome.opened);
    for (final path in ['report.jpg.exe', 'document.lnk', 'installer.apk', 'foo\u202e.jpg', 'workspace/notes.cmd']) {
      expect(await openStoredFile(FileType.image, path, receivedName: 'photo.jpg'), FileOpenOutcome.manual);
    }
    expect(await openStoredFile(FileType.image, 'content://example/item/1', receivedName: 'report.pdf.exe'), FileOpenOutcome.manual);
    messenger.setMockMethodCallHandler(opener, (call) async => '{"type":-2,"message":"missing"}');
    expect(await openStoredFile(FileType.other, 'fixture.pdf'), FileOpenOutcome.unavailable);
    const uri = 'content://fixture/documents/1';
    messenger.setMockMethodCallHandler(documents, (call) async {
      expect(call.method, 'openContentUri');
      expect(call.arguments, {'uri': uri});
      return null;
    });
    expect(await openStoredFile(FileType.other, uri), FileOpenOutcome.opened);
    messenger.setMockMethodCallHandler(documents, (call) async => throw PlatformException(code: 'missing'));
    expect(await openStoredFile(FileType.other, uri), FileOpenOutcome.unavailable);
  });

  test('file reveal gives one lexical target for local paths and Downloads but rejects opaque providers', () async {
    final local = StoredFileRevealTarget.fromPath('fixture/file.txt')!;
    expect(local.parent, 'fixture');
    expect(local.fileName, 'file.txt');
    expect(StoredFileRevealTarget.fromPath(null), isNull);
    expect(StoredFileRevealTarget.fromPath('content://other.provider/tree/primary/document/opaque'), isNull);
    final downloads = StoredFileRevealTarget.fromPath('content://media/external_primary/downloads/123')!;
    expect(downloads.parent, 'content://media/external_primary/downloads');
    expect(downloads.fileName, '123');
    int opens = 0;
    messenger.setMockMethodCallHandler(documents, (call) async {
      expect(call.method, 'openDownloads');
      opens++;
      return null;
    });
    await downloads.open();
    expect(opens, 1);
  });

  test('legacy permission adapter reports the host result without presentation', () async {
    messenger.setMockMethodCallHandler(permissions, (call) async {
      expect(call.method, 'requestPermissions');
      final id = (call.arguments as List).single as int;
      return {id: 0};
    });
    expect((await requestLegacyStoragePermission()).name, 'denied');
    expect(await const NativeSelectionPickerHost().requestLegacyStorage(), isFalse);
  });
}
