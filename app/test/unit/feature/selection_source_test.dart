import 'dart:async';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/selection/application/selection_import.dart';
import 'package:localsend_app/feature/selection/application/source_references.dart';
import 'package:localsend_app/feature/selection/application/workspace_selection_coordinator.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/util/native/clipboard_host.dart';
import 'package:localsend_app/util/native/file_picker.dart' show convertClipboardFile;
import 'package:localsend_app/util/native/selection_source.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';

import '../native_library.dart';

CrossFile _file(String path) => CrossFile(
  name: 'fixture.bin',
  fileType: FileType.other,
  size: 1,
  thumbnail: null,
  asset: null,
  path: path,
  bytes: null,
  lastModified: null,
  lastAccessed: null,
);

class _Source extends Fake implements SelectionSource {
  final pending = Completer<List<CrossFile>>();
  @override
  Future<LaunchSelection> readArguments(List<String> args) async => (files: await pending.future, missing: false, emptyFolder: false);

  List<CrossFile> files = [];
  @override
  Future<List<CrossFile>> readDirectory(String path) async => files;
}

void main() {
  test('a late launch import cannot replace a newer pick, release its source or select another tab', () async {
    final source = _Source();
    var clears = 0;
    final references = SourceReferences();
    final ref = RefenaContainer(
      overrides: [
        selectionSourceProvider.overrideWithValue(source),
        workspaceSelectionCoordinatorProvider.overrideWithValue(
          WorkspaceSelectionCoordinator(references: references, clearReceivePreview: () => clears++),
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final selection = ref.notifier(selectedSendingFilesProvider);
    final launch = selection.beginImport(replace: true);
    final pending = launch.arguments(['old']);
    source.files = [_file('new')];
    await selection.beginImport(replace: true).directory('new');
    source.pending.complete([_file('old')]);
    expect(await pending, isNull);
    expect(launch.committed, isNull);
    expect(ref.read(selectedSendingFilesProvider), source.files);
    expect(references.retainedPaths, {'new'});
    expect(clears, 1);
  });

  test('concurrent appends merge, but a clear invalidates pending reads even on an empty draft', () async {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final selection = ref.redux(selectedSendingFilesProvider);
    Future<void> pick(Completer<CrossFile> item) async {
      await ref.notifier(selectedSendingFilesProvider).beginImport(replace: false).files([() => item.future]);
    }

    final first = Completer<CrossFile>();
    final second = Completer<CrossFile>();
    final both = Future.wait([pick(first), pick(second)]);
    first.complete(_file('first'));
    second.complete(_file('second'));
    await both;
    expect(ref.read(selectedSendingFilesProvider).map((f) => f.path), ['first', 'second']);
    selection.dispatch(ClearSelectionAction());
    final late = Completer<CrossFile>();
    final pending = pick(late);
    selection.dispatch(ClearSelectionAction());
    late.complete(_file('late'));
    await pending;
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
  });

  test('a late multi-file paste keeps distinct files without reverting a more recent paste at the same path', () async {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final selection = ref.notifier(selectedSendingFilesProvider);
    final old = _file('content://fixture/item').copyWith(fromClipboard: true);
    final fresh = old.copyWith(size: 42);
    final extra = _file('content://fixture/extra').copyWith(fromClipboard: true);
    final pending = Completer<CrossFile>();
    final first = selection.beginImport(replace: false).files([() async => old, () => pending.future]);
    await selection.beginImport(replace: false).files([() async => fresh]);
    pending.complete(extra);
    await first;
    expect(ref.read(selectedSendingFilesProvider), [same(fresh), same(extra)]);
  });

  test('an empty or failed replacement does not invalidate a pending pick, and disposal drops its remaining reads', () async {
    final ref = RefenaContainer();
    final selection = ref.notifier(selectedSendingFilesProvider);
    final pending = selection.beginImport(replace: true);
    expect(await selection.beginImport(replace: true).files([]), isFalse);
    await expectLater(selection.beginImport(replace: true).files([() async => throw StateError('unavailable')]), throwsStateError);
    final picked = _file('picked');
    expect(await pending.files([() async => picked]), isTrue);
    expect(ref.read(selectedSendingFilesProvider), [picked]);

    final gate = Completer<CrossFile>();
    final read = selection.beginImport(replace: true).files([() => gate.future, () => fail('stale read')]);
    ref.disposeContainer();
    gate.complete(_file('late'));
    expect(await read, isFalse);
  });

  test('pure selection combine does not mutate receive preview; successful replacement explicitly coordinates workspace', () async {
    final source = _Source();
    final references = SourceReferences();
    var previewClears = 0;
    final ref = RefenaContainer(
      overrides: [
        selectionSourceProvider.overrideWithValue(source),
        workspaceSelectionCoordinatorProvider.overrideWithBuilder(
          (_) => WorkspaceSelectionCoordinator(
            references: references,
            clearReceivePreview: () => previewClears++,
          ),
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final file = _file('fixture-source');
    final notifier = ref.notifier(selectedSendingFilesProvider);
    expect(combineSelection(ref.read(selectedSendingFilesProvider), [file, file], replace: true), [file]);
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
    expect(previewClears, 0);
    expect(references.retainedPaths, isEmpty);

    source.files = [file, file];
    await notifier.beginImport(replace: true).directory('synthetic');
    expect(ref.read(selectedSendingFilesProvider), [file]);
    expect(previewClears, 1);
    expect(references.retainedPaths, {'fixture-source'});
    source.files = [];
    await notifier.beginImport(replace: true).directory('empty');
    expect(ref.read(selectedSendingFilesProvider), [file]);
    expect(previewClears, 1);
    references.retainSession('first', [file]);
    references.retainSession('second', [file, _file('second-source')]);
    ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction(allowUndo: true));
    expect(references.retainedPaths, {'fixture-source', 'second-source'});
    references.replaceSharedDraft([_file('shared-source')]);
    references.releaseSession('first');
    expect(references.retainedPaths, {'fixture-source', 'second-source', 'shared-source'});
    references.releaseSession('second');
    expect(references.retainedPaths, {'shared-source'});
    references.replaceSharedDraft([]);
    expect(references.retainedPaths, isEmpty);
    ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction([file]));
    expect(references.retainedPaths, {'fixture-source'});
    ref.redux(selectedSendingFilesProvider).dispatch(RemoveSelectedFileAction(file));
    expect(references.retainedPaths, isEmpty);
  });

  final library = nativeTestLibrary();
  final skipNative = library.existsSync() ? false : 'Rust dylib not built';
  setUpAll(() async {
    if (library.existsSync()) await initRustLib(nativeLibraryPath: library.path);
  });
  test('clipboard selection notices a different file at the same path despite equal length and timestamp', () async {
    final root = await Directory.systemTemp.createTemp('kaze-clipboard-source-');
    addTearDown(() => root.delete(recursive: true));
    final file = await File(p.join(root.path, 'source.txt')).writeAsString('one');
    final time = DateTime.utc(2025, 2, 1);
    await file.setLastModified(time);
    final selection = await convertClipboardFile(XFile(file.path));
    final host = NativeClipboardHost();
    expect(selection.fromClipboard, isTrue);
    expect(selection.clipboardIdentity, isNotNull);
    expect(await host.stillReadable(selection), isTrue);
    await file.rename(p.join(root.path, 'original.txt'));
    await file.writeAsString('two');
    await file.setLastModified(time);
    expect(await host.stillReadable(selection), isFalse);
    final refreshed = await convertClipboardFile(XFile(file.path));
    final before = _file('before');
    final after = _file('after');
    final appended = combineSelection([before, selection, after], [refreshed], replace: false);
    expect(appended, [same(before), same(refreshed), same(after)]);
    expect(await host.stillReadable(appended[1]), isTrue);
    final ordinary = _file(file.path);
    expect(combineSelection([ordinary], [refreshed], replace: false).single, same(ordinary));
  }, skip: skipNative);

  test('an Explorer batch with a moved path keeps nested and empty files and their distinct modification times', () async {
    final root = await Directory.systemTemp.createTemp('kaze-handoff-');
    addTearDown(() => root.delete(recursive: true));
    final folder = await Directory(p.join(root.path, '相册 1')).create();
    final nested = await Directory(p.join(folder.path, '现场')).create();
    final empty = await File(p.join(nested.path, '说明.txt')).create();
    final photo = await File(p.join(folder.path, '照片.jpg')).writeAsBytes([4, 5, 6]);
    final missing = await File(p.join(root.path, '已移动.txt')).writeAsString('moved');
    final oldPath = missing.path;
    await missing.rename(p.join(root.path, 'renamed.txt'));
    final times = [DateTime.utc(2022, 1, 8, 7, 6, 5), DateTime.utc(2023, 2, 9, 8, 7, 6)];
    await empty.setLastModified(times.first);
    await photo.setLastModified(times.last);

    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final selection = ref.notifier(selectedSendingFilesProvider);
    final handoff = selection.beginImport(replace: true);
    expect(await handoff.arguments([oldPath, folder.path]), PickerFeedback.unreadableSelection);
    final files = ref.read(selectedSendingFilesProvider);
    expect(files, same(handoff.committed));
    final byName = {for (final file in files) file.name: file};
    expect(byName.keys, unorderedEquals(['相册 1/现场/说明.txt', '相册 1/照片.jpg']));
    expect(byName['相册 1/现场/说明.txt']!.size, 0);
    expect(byName['相册 1/照片.jpg']!.size, 3);
    expect(DateTime.parse(byName['相册 1/现场/说明.txt']!.lastModified!), times.first);
    expect(DateTime.parse(byName['相册 1/照片.jpg']!.lastModified!), times.last);
    expect(await selection.beginImport(replace: true).arguments([oldPath]), PickerFeedback.readFailed);
    expect(ref.read(selectedSendingFilesProvider), same(files));
  }, skip: skipNative);

  test('directory and launch selections skip linked sources and preserve file metadata', () async {
    final root = await Directory.systemTemp.createTemp('kaze-native-source-fixture-');
    addTearDown(() => root.delete(recursive: true));
    final album = await Directory(p.join(root.path, 'album')).create();
    final file = await File(p.join(album.path, 'fixture.txt')).writeAsBytes([1, 2, 3]);
    final outside = await Directory(p.join(root.path, 'outside')).create();
    final privateFile = await File(p.join(outside.path, 'private.txt')).writeAsString('excluded fixture');
    await Link(p.join(album.path, 'linked')).create(outside.path);
    const source = NativeSelectionSource();
    final files = await source.readDirectory(album.path);
    expect(files.map((entry) => entry.name), ['album/fixture.txt']);
    expect(await privateFile.readAsString(), 'excluded fixture');
    expect(files.single.name, 'album/fixture.txt');
    expect(files.single.size, 3);
    expect(files.single.path, file.path);
    expect(files.single.lastModified, isNotNull);
    final result = await source.readArguments(['--text', ' message ', '--invalid', file.path, album.path]);
    expect(result.missing, isFalse);
    expect(result.files.map((entry) => entry.size), [7, 3, 3]);
    expect(result.files.skip(1).map((entry) => entry.name), ['fixture.txt', 'album/fixture.txt']);
    final missing = await source.readArguments([p.join(root.path, 'not-present')]);
    expect(missing.missing, isTrue);
    expect(missing.files, isEmpty);
  }, skip: skipNative);
}
