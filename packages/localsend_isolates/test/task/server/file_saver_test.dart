// Modified by Cedarflake for Kaze: exercise scoped Downloads and retry handling.
import 'dart:async';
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
    tempDir = Directory(Directory.systemTemp.createTempSync('file_saver_test').resolveSymbolicLinksSync());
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

  group('Owned local save paths', () {
    FileSaveQueue queue() => FileSaveQueue(onError: (error, stack) => fail('$error\n$stack'));

    Future<FileSaveTarget> prepare(String name, {bool gallery = false}) => prepareFileSaveTarget(
      destinationDirectory: tempDir.path,
      cacheDirectory: p.join(tempDir.path, 'cache'),
      fileName: name,
      saveToGallery: gallery,
      createdDirectories: {},
    );

    test('cancellation waits for the open writer and preserves an existing same-name file', () async {
      final existing = File(p.join(tempDir.path, 'notes.txt'))..writeAsStringSync('previous');
      final finalFile = File(p.join(tempDir.path, 'notes (2).txt'));
      late File partial;
      final transfer = queue();
      final ready = Completer<void>();
      final release = Completer<void>();

      transfer.add(() async {
        final target = await transfer.prepare(() => prepare('notes.txt'));
        expect(target.displayPath, finalFile.path);
        partial = File(target.path!);
        expect(p.basename(p.dirname(partial.path)), startsWith('.kaze-receive-'));
        expect(finalFile.existsSync(), isFalse);
        final writer = await partial.open(mode: FileMode.write);
        try {
          await writer.writeString('unfinished');
          await writer.flush();
          ready.complete();
          await release.future;
        } finally {
          await writer.close();
        }
      });
      // Even cancellation during preparation may not delete the active target.
      final retired = transfer.retire();
      expect(transfer.retire(), same(retired));
      await ready.future.timeout(const Duration(seconds: 2));
      expect(partial.readAsStringSync(), 'unfinished');
      release.complete();
      await retired.timeout(const Duration(seconds: 2));
      expect(partial.existsSync(), isFalse);
      expect(finalFile.existsSync(), isFalse);
      expect(Directory(p.dirname(partial.path)).existsSync(), isFalse);
      expect(existing.readAsStringSync(), 'previous');
    });

    for (final retireBeforeGrant in [false, true]) {
      test('granted stalled publication does not block a healthy new local write (retire first: $retireBeforeGrant)', () async {
        final old = queue();
        final ready = Completer<void>();
        final grant = Completer<void>();
        final release = Completer<void>();
        final finished = Completer<String>();
        late FileSaveTarget oldTarget;
        old.add(() async {
          oldTarget = await old.prepare(() => prepare('same.txt'));
          File(oldTarget.path!).writeAsStringSync('old verified');
          ready.complete();
          await grant.future;
          old.markWritten();
          await release.future;
          finished.complete(publishFileSaveTarget(oldTarget));
        });
        await ready.future;
        late Future<void> retired;
        if (retireBeforeGrant) {
          retired = old.retire();
          var completed = false;
          unawaited(retired.then((_) => completed = true));
          await Future<void>.delayed(Duration.zero);
          expect(completed, false, reason: 'ungranted writer may still own its target');
          grant.complete();
        } else {
          grant.complete();
          await Future<void>.delayed(Duration.zero);
          retired = old.retire();
        }
        await retired.timeout(const Duration(seconds: 2));
        expect(finished.isCompleted, false);
        expect(File(oldTarget.path!).readAsStringSync(), 'old verified');

        final next = queue();
        final target = await next.prepare(() => prepare('same.txt'));
        File(target.path!).writeAsStringSync('new verified');
        next.markWritten();
        final path = publishFileSaveTarget(target);
        await next.retire();
        expect(File(path).readAsStringSync(), 'new verified');

        release.complete();
        final oldPath = await finished.future.timeout(const Duration(seconds: 2));
        expect(oldPath, isNot(path));
        expect(File(oldPath).readAsStringSync(), 'old verified');
        expect(File(path).readAsStringSync(), 'new verified');
      });
    }

    test('stalled platform publications retain bounded permits across sessions', () async {
      final limiter = PlatformPublicationLimiter(maxInFlight: 1);
      final release = Completer<String>();
      final pending = limiter.run(() => release.future);
      var called = false;
      await expectLater(
        limiter.run(() async {
          called = true;
          return 'new';
        }),
        throwsA(isA<StateError>()),
      );
      expect(called, false);
      release.complete('actually published late');
      expect(await pending, 'actually published late');
      expect(await limiter.run(() async => 'new'), 'new');
    });

    test('concurrent reservations cannot share or delete separate files', () async {
      final previous = File(p.join(tempDir.path, 'same.txt'))..writeAsStringSync('previous');
      final transfers = List.generate(4, (_) => queue());
      final targets = await Future.wait([
        for (final transfer in transfers) transfer.prepare(() => prepare('same.txt')),
      ]);
      expect(targets.map((target) => target.path).toSet().length, transfers.length);
      final retirements = <Future<void>>[];
      final published = <String>[];
      for (var i = 0; i < transfers.length; i++) {
        File(targets[i].path!).writeAsStringSync('copy $i');
        if (i.isEven) {
          transfers[i].markWritten();
          published.add(publishFileSaveTarget(targets[i]));
        }
        retirements.add(transfers[i].retire());
      }
      await Future.wait(retirements).timeout(const Duration(seconds: 2));
      expect(previous.readAsStringSync(), 'previous');
      expect(published.toSet(), {p.join(tempDir.path, 'same (2).txt'), p.join(tempDir.path, 'same (3).txt')});
      expect(File(published[0]).readAsStringSync(), 'copy 0');
      expect(File(published[1]).readAsStringSync(), 'copy 2');
      for (final target in targets) {
        expect(File(target.path!).existsSync(), isFalse);
        expect(Directory(p.dirname(target.path!)).existsSync(), isFalse);
      }
    });

    test('retry retains its own path and a verified copy survives retirement', () async {
      final transfer = queue();
      final first = await transfer.prepare(() => prepare('retry.txt'));
      final savedFile = File(first.path!)..writeAsStringSync('invalid');
      final retry = await transfer.prepare(() => fail('Retry must reuse its original path'));
      expect(retry.path, first.path);
      savedFile.writeAsStringSync('valid');
      transfer.markWritten();
      await transfer.retire().timeout(const Duration(seconds: 2));
      expect(savedFile.readAsStringSync(), 'valid');
      expect(first.recoverablePath, first.path);
      final published = publishFileSaveTarget(first);
      expect(published, p.join(tempDir.path, 'retry.txt'));
      expect(File(published).readAsStringSync(), 'valid');
      expect(tempDir.listSync(), hasLength(1));
    });

    test('an incomplete gallery cache file is discarded', () async {
      final transfer = queue();
      final target = await transfer.prepare(() => prepare('photo.png', gallery: true));
      final file = File(target.path!)..writeAsStringSync('invalid');
      expect(p.dirname(p.dirname(file.path)), p.join(tempDir.path, 'cache'));
      await transfer.discardIncomplete();
      expect(file.existsSync(), isFalse);
    });

    test('failed publication leaves the verified file at its recovery path', () async {
      final transfer = queue();
      final target = await transfer.prepare(() => prepare('verified.txt'));
      File(target.path!).writeAsStringSync('verified');
      transfer.markWritten();
      expect(
        () => publishFileSaveTarget(target, destinationPath: p.join(tempDir.path, 'not-created', 'verified.txt')),
        throwsA(isA<FileSystemException>()),
      );
      await transfer.retire();
      expect(target.recoverablePath, target.path);
      expect(File(target.path!).readAsStringSync(), 'verified');
      expect(File(target.displayPath).existsSync(), isFalse);
    });

    test('a peer cannot address a private receive work directory', () async {
      final transfer = queue();
      final target = await transfer.prepare(() => prepare('keep.txt'));
      final activeDir = p.basename(p.dirname(target.path!));
      File(target.path!).writeAsStringSync('ours');
      await expectLater(prepare('$activeDir/keep.txt'), throwsA('Path traversal detected'));
      await expectLater(prepare('${activeDir.toUpperCase()}/keep.txt'), throwsA('Path traversal detected'));
      expect(File(target.path!).readAsStringSync(), 'ours');
      await transfer.retire();
    });

    test('a target that was not exclusively reserved is not deleted', () async {
      final existing = File(p.join(tempDir.path, 'previous.txt'))..writeAsStringSync('previous');
      final transfer = queue();
      await transfer.prepare(() async => FileSaveTarget(path: existing.path, fileDescriptor: null, displayPath: existing.path));
      await transfer.retire().timeout(const Duration(seconds: 2));
      expect(existing.readAsStringSync(), 'previous');
    });
  });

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
        if (call.method == 'publish' || call.method == 'discardIncomplete') return null;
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

    FileSaveQueue queue() => FileSaveQueue(onError: (error, stack) => fail('$error\n$stack'));

    test('cancelling during preparation waits for the writer and discards just its incomplete item', () async {
      final file = queue();
      final release = Completer<void>();
      final started = Completer<void>();
      file.add(() async {
        await file.prepare(() => prepare('partial.txt'));
        started.complete();
        await release.future;
      });
      final retired = file.retire();
      await started.future;
      expect(calls.map((c) => c.method), ['create']);
      release.complete();
      await retired.timeout(const Duration(seconds: 2));
      expect(calls.map((c) => c.method), ['create', 'discardIncomplete']);
      expect(calls.last.arguments['uri'], '$downloads/31');
    });

    test('session end cannot discard a completed retry or a user-selected document', () async {
      final transfer = queue();
      await transfer.prepare(() => prepare('retry.txt'));
      final published = Completer<void>();
      transfer.add(() async {
        final target = await transfer.prepare(() => fail('Retry must reuse its pending item'));
        transfer.markWritten();
        await publishMediaFile(target.displayPath);
        published.complete();
      });
      await transfer.retire().timeout(const Duration(seconds: 2));
      await published.future.timeout(const Duration(seconds: 2));
      final document = queue();
      await document.prepare(() async => FileSaveTarget(path: null, fileDescriptor: 4, displayPath: 'content://documents/test'));
      await document.retire().timeout(const Duration(seconds: 2));
      expect(calls.map((c) => c.method), ['create', 'openFileForWriting', 'publish']);
    });

    test('a verified file survives session end even when publishing did not complete', () async {
      final file = queue();
      await file.prepare(() => prepare('complete.txt'));
      file.markWritten();
      await file.retire().timeout(const Duration(seconds: 2));
      expect(calls.map((c) => c.method), ['create']);
    });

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
