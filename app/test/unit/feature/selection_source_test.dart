import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/selection/application/source_references.dart';
import 'package:localsend_app/feature/selection/workspace_selection_coordinator.dart';
import 'package:localsend_app/model/cross_file.dart';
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
  List<CrossFile> files = [];
  @override
  Future<List<CrossFile>> readDirectory(String path) async => files;
}

void main() {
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
    expect(notifier.combine([file, file], replace: true), [file]);
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
    expect(previewClears, 0);
    expect(references.retainedPaths, isEmpty);

    source.files = [file, file];
    await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddDirectoryAction('synthetic', replace: true));
    expect(ref.read(selectedSendingFilesProvider), [file]);
    expect(previewClears, 1);
    expect(references.retainedPaths, {'fixture-source'});
    source.files = [];
    await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddDirectoryAction('empty', replace: true));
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
    ref.redux(selectedSendingFilesProvider).dispatch(RemoveSelectedFileAction(0));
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
    expect(await host.stillReadable(await convertClipboardFile(XFile(file.path))), isTrue);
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
    expect(result.filesAdded, isTrue);
    expect(result.files.map((entry) => entry.size), [7, 3, 3]);
    expect(result.files.skip(1).map((entry) => entry.name), ['fixture.txt', 'album/fixture.txt']);
    final missing = await source.readArguments([p.join(root.path, 'not-present')]);
    expect(missing.filesAdded, isFalse);
    expect(missing.files, isEmpty);
  }, skip: skipNative);
}
