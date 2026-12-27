import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:localsend_isolates/src/task/server/file_saver.dart';
import 'package:localsend_isolates/util/android_channel.dart' show getFileDescriptorAndroid;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const platform = MethodChannel('org.localsend.localsend_app/localsend');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <MethodCall>[];
  const root = 'content://opaque.documents/tree/root%3Aselected';
  const outer = '$root/document/opaque-out%2F47';
  const inner = '$root/document/other-opaque-id%3A918';
  const fileUri = '$root/document/fresh%2Ffile-123';

  setUpAll(() => RustLib.initMock(api: _MockRustLibApi()));
  setUp(() => calls.clear());
  tearDown(() => messenger.setMockMethodCallHandler(platform, null));

  test('clipboard descriptor checks use the document worker on each attempt and never fall back on failure', () async {
    const documents = MethodChannel('org.localsend.localsend_app/localsend/documents');
    const time = '2026-01-15T01:02:03.456Z';
    addTearDown(() => messenger.setMockMethodCallHandler(documents, null));
    messenger.setMockMethodCallHandler(platform, (call) async => fail('unchecked source open'));
    messenger.setMockMethodCallHandler(documents, (call) async {
      calls.add(call);
      expect(call.method, 'getFileDescriptor');
      expect(call.arguments, {'uri': fileUri, 'expectedSize': 5, 'expectedModified': time});
      if (calls.length > 1) throw PlatformException(code: 'OPEN_FAILED');
      return 17;
    });
    Future<int> open() => getFileDescriptorAndroid(uri: fileUri, expectedSize: 5, expectedModified: time);
    expect(await open(), 17);
    await expectLater(open(), throwsA(isA<PlatformException>()));
    expect(calls, hasLength(2));
  });

  Future<FileSaveTarget> prepare(String fileName, {String destination = root, Set<String>? names}) => prepareFileSaveTarget(
    destinationDirectory: destination,
    cacheDirectory: '.',
    fileName: fileName,
    saveToGallery: false,
    createdDirectories: names ?? {},
    androidSdkInt: 35,
  );

  test('nested SAF folders keep the provider name and opaque URI across a retry', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      if (call.method == 'createDirectory') {
        final parent = call.arguments['documentUri'];
        final name = call.arguments['directoryName'];
        if (parent == root && name == 'outer') return outer;
        if (parent == outer && name == 'inner') return inner;
        fail('Unexpected folder ID or name: $parent $name');
      }
      if (call.method == 'openFileForWriting') {
        expect(call.arguments, {'uri': fileUri});
        return 19;
      }
      expect(call.method, 'createFile');
      expect(call.arguments, {'parentUri': inner, 'fileName': 'notes.txt'});
      return {'uri': fileUri, 'fd': 17, 'displayName': 'notes (2).txt'};
    });

    // Folder cache contains these display paths from a prior file. Resolve
    // IDs anyway; a display name cannot act as an opaque document ID.
    final names = {'outer', 'outer/inner'};
    final target = await prepare('outer/inner/notes.txt', names: names);
    expect(calls.map((call) => call.method), ['createDirectory', 'createDirectory', 'createFile']);
    expect(target.path, isNull);
    expect(target.fileDescriptor, 17);
    expect(target.displayPath, fileUri);
    expect(target.documentName, 'outer/inner/notes (2).txt');
    expect(names, {'outer', 'outer/inner'});

    final retry = await reopenFileSaveTarget(target);
    expect(retry.fileDescriptor, 19);
    expect(retry.documentName, target.documentName);
    expect(publishFileSaveTarget(retry), fileUri);
    expect(calls.map((call) => call.method), ['createDirectory', 'createDirectory', 'createFile', 'openFileForWriting']);
  });

  test('failed intermediate SAF resolution cannot fall back to a guessed URI', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      expect(call.method, 'createDirectory');
      if (call.arguments['documentUri'] == root) return outer;
      throw PlatformException(code: 'STORAGE_ERROR');
    });

    await expectLater(prepare('outer/inner/notes.txt'), throwsA(isA<PlatformException>()));
    expect(calls.map((call) => call.method), ['createDirectory', 'createDirectory']);
  });

  test('missing directory identity fails before opening a document', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      return null;
    });
    await expectLater(prepare('outer/notes.txt'), throwsStateError);
    expect(calls.map((call) => call.method), ['createDirectory']);
  });

  test('a file directly under the selected tree uses the actual root grant', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      expect(call.method, 'createFile');
      expect(call.arguments, {'parentUri': root, 'fileName': 'notes.txt'});
      return {'uri': fileUri, 'fd': 17, 'displayName': 'notes (3).txt'};
    });
    final target = await prepare('notes.txt');
    expect(target.displayPath, fileUri);
    expect(target.documentName, 'notes (3).txt');
    expect(calls.length, 1);
  });

  test('a legacy SD path is resolved under an actual persisted grant before any file creation', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      if (call.method == 'resolveExternalStorageDirectory') {
        expect(call.arguments, {
          'volumeId': 'ABCD-EF12',
          'directoryPath': 'Documents/chosen folder',
          'subdirectories': ['outer', 'inner'],
        });
        return inner;
      }
      expect(call.method, 'createFile');
      expect(call.arguments, {'parentUri': inner, 'fileName': 'notes.txt'});
      return {'uri': fileUri, 'fd': 18};
    });

    final target = await prepare('outer/inner/notes.txt', destination: '/storage/ABCD-EF12/Documents/chosen folder');
    expect(target.displayPath, fileUri);
    expect(target.fileDescriptor, 18);
    expect(target.documentName, 'outer/inner/notes.txt');
    expect(calls.map((call) => call.method), ['resolveExternalStorageDirectory', 'createFile']);
  });

  test('missing SD grant is not ignored and no untrusted file is created', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      throw PlatformException(code: 'STORAGE_ERROR');
    });
    await expectLater(
      prepare('outer/notes.txt', destination: '/storage/ABCD-EF12'),
      throwsA(isA<PlatformException>()),
    );
    expect(calls.map((call) => call.method), ['resolveExternalStorageDirectory']);
  });

  test('traversal is rejected before invoking the provider', () async {
    messenger.setMockMethodCallHandler(platform, (call) async {
      calls.add(call);
      fail('A rejected peer name reached the provider');
    });
    await expectLater(prepare('../other.txt'), throwsA('Path traversal detected'));
    await expectLater(prepare('../other.txt', destination: '/storage/ABCD-EF12/Documents'), throwsA('Path traversal detected'));
    expect(calls, isEmpty);
  });
}

class _MockRustLibApi implements RustLibApi {
  @override
  String crateApiFilenameSanitizeFileName({required String name}) => name;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnsupportedError('Not mocked: ${invocation.memberName}');
}
