import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/selection/source_references.dart';
import 'package:localsend_app/feature/selection/workspace_selection_coordinator.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/util/native/selection_source.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';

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

File _nativeLibrary() {
  final base = Directory.current.uri.resolve('../target/debug').toFilePath();
  return [
    File('$base/librust_lib_localsend_app.dylib'),
    File('$base/librust_lib_localsend_app.so'),
    File('$base/rust_lib_localsend_app.dll'),
  ].firstWhere((f) => f.existsSync(), orElse: () => File('$base/librust_lib_localsend_app.dylib'));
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

  final library = _nativeLibrary();
  test('directory and launch selections skip linked sources and preserve file metadata', () async {
    await initRustLib(nativeLibraryPath: library.path);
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
  }, skip: library.existsSync() ? false : 'Rust dylib not built');
}
