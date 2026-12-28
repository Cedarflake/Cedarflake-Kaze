import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/selection_source.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';

class _Metadata extends Fake implements RustLibApi {
  @override
  Future<rust.FileMetadata?> crateApiMetadataReadFileMetadata({required String path}) async => null;
}

void main() {
  setUpAll(() => RustLib.initMock(api: _Metadata()));

  test('non-desktop drops append directories before individual files, desktop replaces and empty imports leave the draft', () async {
    final dir = await Directory.systemTemp.createTemp('kaze-drop-fixture-');
    final empty = await Directory(p.join(dir.path, 'empty')).create();
    final nested = await Directory(p.join(dir.path, 'album')).create();
    final track = await File(p.join(nested.path, 'track.bin')).writeAsBytes([1]);
    final item = await File(p.join(dir.path, 'other.bin')).writeAsBytes([2]);
    addTearDown(() async {
      await track.delete();
      await item.delete();
      await empty.delete();
      await nested.delete();
      await dir.delete();
    });

    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'existing'));
    final original = ref.read(selectedSendingFilesProvider).single;

    final selection = ref.notifier(selectedSendingFilesProvider);
    final append = selection.beginImport(replace: false);
    expect(await append.drop(captureDroppedSources([XFile(item.path), XFile(nested.path)])), isNull);
    final combined = ref.read(selectedSendingFilesProvider);
    expect(append.committed, same(combined));
    expect(combined.first, original);
    expect(combined.skip(1).map((file) => file.name), ['album/track.bin', 'other.bin']);
    expect(combined.skip(1).map((file) => file.size), [1, 1]);

    final nothing = selection.beginImport(replace: true);
    expect(await nothing.drop([]), isNull);
    expect(nothing.committed, isNull);
    final folder = selection.beginImport(replace: true);
    expect(await folder.drop(captureDroppedSources([XFile(empty.path)])), PickerFeedback.emptyFolder);
    expect(folder.committed, isNull);
    expect(ref.read(selectedSendingFilesProvider), same(combined));
    final missing = XFile(p.join(dir.path, 'missing.bin'));
    final partial = selection.beginImport(replace: true);
    expect(await partial.drop(captureDroppedSources([XFile(item.path), missing])), PickerFeedback.unreadableSelection);
    expect(partial.committed, same(ref.read(selectedSendingFilesProvider)));
    expect(ref.read(selectedSendingFilesProvider).single.name, 'other.bin');
    final complete = selection.beginImport(replace: true);
    expect(await complete.drop(captureDroppedSources([XFile(item.path)])), isNull);
    expect(complete.committed, same(ref.read(selectedSendingFilesProvider)));
    expect(complete.committed!.single.name, 'other.bin');
  });
}
