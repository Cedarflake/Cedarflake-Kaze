// Modified by Cedarflake for Kaze: exercise scoped Downloads and retry handling.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:localsend_isolates/src/task/server/file_saver.dart';
import 'package:localsend_isolates/util/android_channel.dart';
import 'package:path/path.dart' as p;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDir;

  setUpAll(() {
    RustLib.initMock(api: _MockRustLibApi());
  });

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('file_saver_test');
  });

  tearDown(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  Future<String> digest(String parentDirectory, String fileName) async {
    final (path, _, _) = await digestFilePathAndPrepareDirectory(
      parentDirectory: parentDirectory,
      fileName: fileName,
      createdDirectories: {},
    );
    return path;
  }

  group('Android public storage', () {
    const media = MethodChannel('org.localsend.localsend_app/localsend/media');
    const platform = MethodChannel('org.localsend.localsend_app/localsend');
    const downloads = 'content://media/external_primary/downloads';
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final calls = <MethodCall>[];

    setUp(() {
      calls.clear();
      messenger.setMockMethodCallHandler(media, (call) async {
        calls.add(call);
        if (call.method == 'publish') return null;
        if (call.arguments['gallery'] == true) throw PlatformException(code: 'STORAGE_ERROR');
        return {'uri': '$downloads/31', 'fd': 4, 'gallery': false};
      });
      messenger.setMockMethodCallHandler(platform, (call) async {
        calls.add(call);
        return 5;
      });
    });

    tearDown(() {
      messenger.setMockMethodCallHandler(media, null);
      messenger.setMockMethodCallHandler(platform, null);
    });

    Future<FileSaveTarget> prepare(String name, {bool gallery = false}) => prepareFileSaveTarget(
      destinationDirectory: downloads,
      cacheDirectory: tempDir.path,
      fileName: name,
      saveToGallery: gallery,
      createdDirectories: {},
      androidSdkInt: 35,
    );

    test('retries use the same pending item and keep its nested destination', () async {
      final first = await prepare('project/notes.txt');
      expect(first.path, isNull);
      expect(first.fileDescriptor, 4);
      expect(first.mediaStoreGallery, isFalse);
      expect(calls.single.arguments['parts'], ['project', 'notes.txt']);
      final retry = await reopenFileSaveTarget(first);
      expect(retry.fileDescriptor, 5);
      expect(retry.displayPath, first.displayPath);
      expect(retry.mediaStoreGallery, isFalse);
      await publishMediaFile(retry.displayPath);
      expect(calls.map((c) => c.method), ['create', 'openFileForWriting', 'publish']);
      expect(calls.last.arguments['uri'], '$downloads/31');
    });

    test('falls back to Downloads if the gallery cannot create the image', () async {
      final target = await prepare('screen.png', gallery: true);
      expect(target.displayPath, '$downloads/31');
      expect(target.mediaStoreGallery, isFalse);
      expect(calls.map((c) => c.arguments['gallery']), [true, false]);
    });

    test('rejects traversal before asking Android to create a file', () async {
      await expectLater(prepare('../outside.txt'), throwsA('Path traversal detected'));
      expect(calls, isEmpty);
    });
  });

  test('creates the destination directory when it does not exist', () async {
    final destination = p.join(tempDir.path, 'gone');
    final path = await digest(destination, 'file.txt');

    expect(Directory(destination).existsSync(), isTrue);
    expect(path, p.join(destination, 'file.txt'));
  });

  test('creates the sub-directories of a folder transfer', () async {
    final path = await digest(tempDir.path, p.join('outer', 'inner', 'file.txt'));

    expect(Directory(p.join(tempDir.path, 'outer', 'inner')).existsSync(), isTrue);
    expect(path, p.join(tempDir.path, 'outer', 'inner', 'file.txt'));
  });

  test('keeps an existing directory and its content', () async {
    File(p.join(tempDir.path, 'file.txt')).writeAsStringSync('hello');

    final path = await digest(tempDir.path, 'file.txt');

    expect(path, p.join(tempDir.path, 'file (2).txt'));
    expect(File(p.join(tempDir.path, 'file.txt')).readAsStringSync(), 'hello');
  });

  test('still rejects path traversal', () async {
    await expectLater(
      digest(tempDir.path, p.join('..', 'escaped', 'file.txt')),
      throwsA('Path traversal detected'),
    );
  });

  test('saves under an alternative name when a directory occupies the incoming name', () async {
    final existingDirectory = Directory(p.join(tempDir.path, 'file.txt'))..createSync();
    final existingContent = File(p.join(existingDirectory.path, 'keep.txt'))..writeAsStringSync('keep');
    final existingFile = File(p.join(tempDir.path, 'file (2).txt'))..writeAsStringSync('existing');

    final path = await digest(tempDir.path, 'file.txt');
    await File(path).writeAsString('received');

    expect(path, p.join(tempDir.path, 'file (3).txt'));
    expect(File(path).readAsStringSync(), 'received');
    expect(existingContent.readAsStringSync(), 'keep');
    expect(existingFile.readAsStringSync(), 'existing');
  });
}

/// The sanitizer lives in the Rust library, which is not loaded in unit tests.
class _MockRustLibApi implements RustLibApi {
  @override
  String crateApiFilenameSanitizeFileName({required String name}) => name;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnsupportedError('Not mocked: ${invocation.memberName}');
}
