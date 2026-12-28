import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/selection/application/selection_import.dart';
import 'package:localsend_app/feature/selection/application/selection_picker_workflow.dart';
import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_isolates/model/file_type.dart';

CrossFile _file(String name) => CrossFile(
  name: name,
  fileType: FileType.other,
  size: 1,
  thumbnail: null,
  asset: null,
  path: null,
  bytes: [1],
  lastModified: null,
  lastAccessed: null,
);
PickedFile _source(String name, List<Object?> calls) => () async {
  calls.add('read:$name');
  return _file(name);
};

class _Host extends Fake implements SelectionPickerHost {
  _Host(this.calls);
  final List<Object?> calls;
  List<String>? uris = ['content://fixture/1', 'content://fixture/2'];
  List<PickedFile> files = [];
  List<PickedFile>? recovered;
  PickedFile? photo;
  String? directory = 'fixture';
  String? tree = 'content://fixture/tree';
  PickerFailure failure = PickerFailure.other;
  bool fail = false;
  bool permissionThrows = false;
  bool permissionGranted = true;
  PickedClipboard clipboard = const PickedClipboardEmpty();
  void Function()? afterRead;

  @override
  int get androidTreeMinSdk => 27;
  @override
  Future<PickedFile?> capturePhoto() async {
    calls.add('camera');
    if (fail) throw StateError('camera unavailable');
    return photo;
  }

  @override
  Future<List<PickedFile>?> recoverCameraPhotos() async {
    calls.add('recover-camera');
    return recovered;
  }

  @override
  List<PickedFile> captureApplications(List<ApkSource> apps) {
    calls.add(apps.map((a) => a.packageName).toList());
    return files;
  }

  @override
  Future<List<String>?> pickAndroidDocuments({required String mimeType, PickerMediaKind? media}) async {
    calls.add(('documents', mimeType, media));
    if (fail) throw StateError('synthetic failure');
    return uris;
  }

  @override
  Future<List<PickedFile>> readAndroidDocuments(List<String> uris) async {
    calls.add(('read-documents', uris));
    afterRead?.call();
    return files;
  }

  @override
  Future<List<PickedFile>> pickPlatformFiles({required String mimeType}) async {
    calls.add(('platform-files', mimeType));
    if (fail) throw StateError('synthetic failure');
    return files;
  }

  @override
  Future<bool> requestLegacyStorage() async {
    calls.add('legacy-permission');
    if (permissionThrows) throw StateError('synthetic permission failure');
    return permissionGranted;
  }

  @override
  Future<String?> pickAndroidTree() async {
    calls.add('tree');
    if (fail) throw StateError('tree unavailable');
    return tree;
  }

  @override
  Future<List<PickedFile>> readAndroidTree(String tree) async {
    calls.add(('read-tree', tree));
    afterRead?.call();
    return files;
  }

  @override
  Future<String?> pickDirectory({required int? androidSdkInt}) async {
    calls.add(('directory', androidSdkInt));
    if (fail) throw StateError('synthetic failure');
    return directory;
  }

  @override
  PickerFailure classifyFailure(Object error) => failure;
  @override
  Future<PickedClipboard> readClipboard() async {
    calls.add('clipboard');
    if (fail) throw StateError('clipboard unavailable');
    return clipboard;
  }
}

class _Presentation implements PickerPresentation, PickerLoading {
  _Presentation(this.calls);
  final List<Object?> calls;
  @override
  bool active = true;
  List<PickedFile>? media;
  bool mediaThrows = false;
  String? message;
  @override
  PickerLoading captureLoading() {
    calls.add('capture-loading');
    return this;
  }

  @override
  Future<T> during<T>(Future<T> work) async {
    calls.add('loading-start');
    try {
      return await work;
    } finally {
      calls.add('loading-end');
    }
  }

  @override
  Future<void> feedback(PickerFeedback feedback) async {
    calls.add(feedback);
  }

  @override
  Future<List<PickedFile>?> promptMedia(PickerMediaKind kind) async {
    calls.add(('media', kind));
    if (mediaThrows) throw StateError('media unavailable');
    return media;
  }

  @override
  Future<String?> promptText() async {
    calls.add('text');
    return message;
  }

  @override
  Future<List<CrossFile>?> promptApk() async {
    calls.add('apk');
    return null;
  }
}

class _Draft implements PickerDraft {
  _Draft(this.calls, this.selection, this.replace);

  final List<Object?> calls;
  final List<String> selection;
  final bool replace;
  @override
  bool get isCurrent => true;
  @override
  List<CrossFile>? committed;

  @override
  Future<bool> files(Iterable<PickedFile> readers) async {
    calls.add(('commit-files', replace));
    final incoming = [for (final file in readers) (await file()).name];
    if (incoming.isEmpty) return false;
    if (replace) selection.clear();
    selection.addAll(incoming);
    committed = selection.map(_file).toList();
    return true;
  }

  @override
  Future<bool> directory(String path) async {
    calls.add(('commit-directory', path, replace));
    return path != 'empty';
  }

  @override
  void text(String message, {required bool fromClipboard}) => calls.add(('commit-text', message, replace, fromClipboard));

  @override
  void clipboardImage(Uint8List bytes, String name) => calls.add(('commit-image', bytes, name, replace));
}

class _Fixture {
  _Fixture() {
    host = _Host(calls);
    ui = _Presentation(calls);
    workflow = SelectionPickerWorkflow(
      host: host,
      isAndroid: () => android,
      replaceDesktop: () => desktop,
      derivedAndroidSdk: () {
        calls.add('derived-sdk');
        return derivedSdk;
      },
      rawAndroidSdk: () {
        calls.add('raw-sdk');
        return rawSdk;
      },
      beginImport: ({required replace, whileActive}) => _Draft(calls, selection, replace),
    );
  }
  final calls = <Object?>[];
  final selection = <String>['prior'];
  late final _Host host;
  late final _Presentation ui;
  late final SelectionPickerWorkflow workflow;
  bool android = true;
  bool desktop = false;
  int? derivedSdk = 27;
  int? rawSdk = 22;
  Future<void> pick(PickerSourceKind kind) => workflow.pick(kind, ui);
}

void main() {
  test('Android document/media uses per-item URIs, append, and warning only after partial readable selection', () async {
    final f = _Fixture();
    f.host.files = [_source('one', f.calls)];
    await f.pick(PickerSourceKind.images);
    expect(f.calls, [
      'capture-loading',
      ('documents', '*/*', PickerMediaKind.image),
      ('read-documents', f.host.uris),
      'loading-start',
      'loading-end',
      ('commit-files', false),
      'read:one',
      PickerFeedback.unreadableSelection,
    ]);
    expect(f.selection, ['prior', 'one']);
    f.calls.clear();
    f.host.uris = null;
    await f.pick(PickerSourceKind.audio);
    expect(f.calls, ['capture-loading', ('documents', 'audio/*', null)]);
    expect(f.selection, ['prior', 'one']);
  });

  test('Android read result on retired presentation never commits or emits stale feedback', () async {
    final f = _Fixture();
    f.host.files = [_source('unused', f.calls)];
    f.host.afterRead = () => f.ui.active = false;
    await f.pick(PickerSourceKind.file);
    expect(f.calls, ['capture-loading', ('documents', '*/*', null), ('read-documents', f.host.uris), 'loading-start', 'loading-end']);
    expect(f.selection, ['prior']);
  });

  test('unreadable Android documents never report partial success when nothing was added', () async {
    final f = _Fixture();
    await f.pick(PickerSourceKind.file);
    expect(f.calls.whereType<PickerFeedback>(), [PickerFeedback.readFailed]);
    expect(f.selection, ['prior']);
    f.calls.clear();
    f.host.files = [() async => throw StateError('selected document disappeared')];
    await f.pick(PickerSourceKind.images);
    expect(f.calls.whereType<PickerFeedback>(), [PickerFeedback.readFailed]);
    expect(f.selection, ['prior']);
  });

  test('Android tree branch never requests legacy permission; empty tree is reported only while active', () async {
    final f = _Fixture();
    f.host.files = [_source('folder-item', f.calls)];
    await f.pick(PickerSourceKind.folder);
    expect(f.calls, [
      'derived-sdk',
      'capture-loading',
      'tree',
      ('read-tree', f.host.tree),
      'loading-start',
      ('commit-files', false),
      'read:folder-item',
      'loading-end',
    ]);
    expect(f.selection, ['prior', 'folder-item']);
    f.calls.clear();
    f.host.files = [];
    await f.pick(PickerSourceKind.folder);
    expect(f.calls.last, PickerFeedback.emptyFolder);
    f.calls.clear();
    f.host.afterRead = () => f.ui.active = false;
    await f.pick(PickerSourceKind.folder);
    expect(f.calls.last, 'loading-end');
    expect(f.selection, ['prior', 'folder-item']);
  });

  test('legacy Android directory uses raw SDK only after permission, retaining the previous permission error fallback', () async {
    final f = _Fixture()..derivedSdk = 26;
    f.host.permissionThrows = true;
    await f.pick(PickerSourceKind.folder);
    expect(f.calls, [
      'derived-sdk',
      'legacy-permission',
      'capture-loading',
      'raw-sdk',
      ('directory', 22),
      ('commit-directory', 'fixture', false),
      'loading-start',
      'loading-end',
    ]);
    f.calls.clear();
    f.ui.active = false;
    await f.pick(PickerSourceKind.folder);
    expect(f.calls, ['derived-sdk', 'legacy-permission']);
  });

  test('explicit legacy storage denial stops before the directory picker', () async {
    final f = _Fixture()..derivedSdk = 26;
    f.host.permissionGranted = false;
    await f.pick(PickerSourceKind.folder);
    expect(f.calls, ['derived-sdk', 'legacy-permission', PickerFeedback.permission]);
    expect(f.selection, ['prior']);
  });

  test('desktop selected files replace only after successful conversion; empty pick keeps draft', () async {
    final f = _Fixture()
      ..android = false
      ..desktop = true;
    await f.pick(PickerSourceKind.file);
    expect(f.calls, ['capture-loading', ('platform-files', '*/*'), ('commit-files', true), 'loading-start', 'loading-end']);
    expect(f.selection, ['prior']);
    f.calls.clear();
    f.host.files = [_source('a', f.calls), _source('b', f.calls)];
    await f.pick(PickerSourceKind.audio);
    expect(f.calls, ['capture-loading', ('platform-files', 'audio/*'), ('commit-files', true), 'read:a', 'loading-start', 'read:b', 'loading-end']);
    expect(f.selection, ['a', 'b']);
    f.calls.clear();
    await f.pick(PickerSourceKind.folder);
    expect(f.calls, ['capture-loading', ('directory', null), ('commit-directory', 'fixture', true), 'loading-start', 'loading-end']);
    f.calls.clear();
    f.host.directory = 'empty';
    await f.pick(PickerSourceKind.folder);
    expect(f.calls.last, PickerFeedback.emptyFolder);
    expect(f.selection, ['a', 'b']);
  });

  test('file and folder pickers distinguish unavailable prompts, denied access and unreadable selections', () async {
    for (final android in [true, false]) {
      final f = _Fixture()..android = android;
      f.host.fail = true;
      for (final source in [PickerSourceKind.file, PickerSourceKind.folder]) {
        for (final (failure, feedback) in [
          (PickerFailure.cancelled, null),
          (PickerFailure.busy, null),
          (PickerFailure.pickerFailed, PickerFeedback.pickerFailed),
          (PickerFailure.other, PickerFeedback.pickerFailed),
          (PickerFailure.permission, PickerFeedback.permission),
          (PickerFailure.storageFull, PickerFeedback.storageFull),
          (PickerFailure.readFailed, PickerFeedback.readFailed),
        ]) {
          f.calls.clear();
          f.host.failure = failure;
          await f.pick(source);
          expect(f.calls.whereType<PickerFeedback>(), [?feedback], reason: 'android=$android, $source, $failure');
          expect(f.selection, ['prior']);
        }
      }
    }
  });

  test('the camera and photo library use source-specific feedback unless access was denied', () async {
    final f = _Fixture()..android = false;
    f.host.fail = true;
    f.ui.mediaThrows = true;
    for (final (source, fallback) in [
      (PickerSourceKind.camera, PickerFeedback.cameraFailed),
      (PickerSourceKind.albums, PickerFeedback.mediaFailed),
    ]) {
      for (final (failure, expected) in [(PickerFailure.other, fallback), (PickerFailure.permission, PickerFeedback.permission)]) {
        f.calls.clear();
        f.host.failure = failure;
        await f.pick(source);
        expect(f.calls.whereType<PickerFeedback>(), [expected]);
      }
    }
  });

  test('late source failures keep the previous draft and report just the read error', () async {
    final f = _Fixture()
      ..desktop = true
      ..android = false;
    Future<CrossFile> inaccessible() async => throw StateError('source lost');
    f.host.files = [_source('converted', f.calls), inaccessible];
    f.host.clipboard = PickedClipboardFiles(f.host.files);
    f.ui.media = f.host.files;
    f.host.photo = inaccessible;
    for (final source in [PickerSourceKind.clipboard, PickerSourceKind.file, PickerSourceKind.media, PickerSourceKind.camera]) {
      f.calls.clear();
      await f.pick(source);
      expect(f.calls.whereType<PickerFeedback>(), [PickerFeedback.readFailed]);
      expect(f.selection, ['prior']);
    }
    f.calls.clear();
    f.host.failure = PickerFailure.storageFull;
    await f.pick(PickerSourceKind.clipboard);
    expect(f.calls.whereType<PickerFeedback>(), [PickerFeedback.storageFull]);
    f.calls.clear();
    f.ui.active = false;
    await f.pick(PickerSourceKind.clipboard);
    expect(f.calls.whereType<PickerFeedback>(), isEmpty);
    expect(f.selection, ['prior']);
  });

  test('iOS visual media, text, clipboard, and APK prompts use typed application commands', () async {
    final f = _Fixture()..android = false;
    f.ui.media = [_source('video', f.calls)];
    await f.pick(PickerSourceKind.videos);
    expect(f.calls, [('media', PickerMediaKind.video), ('commit-files', false), 'read:video']);
    f.ui.message = 'message';
    await f.pick(PickerSourceKind.text);
    expect(f.calls.last, ('commit-text', 'message', false, false));
    f.desktop = true;
    f.host.clipboard = const PickedClipboardText('clip');
    await f.pick(PickerSourceKind.clipboard);
    expect(f.calls.last, ('commit-text', 'clip', true, true));
    final bytes = Uint8List.fromList([1, 2]);
    f.host.clipboard = PickedClipboardImage(bytes, 'image.png');
    await f.pick(PickerSourceKind.clipboard);
    expect(f.calls.last, ('commit-image', bytes, 'image.png', true));
    f.host.clipboard = PickedClipboardFiles([_source('clip-file', f.calls)]);
    await f.pick(PickerSourceKind.clipboard);
    expect(f.selection, ['clip-file']);
    f.host.clipboard = const PickedClipboardEmpty();
    await f.pick(PickerSourceKind.clipboard);
    expect(f.calls.last, PickerFeedback.emptyClipboard);
    f.host.fail = true;
    await f.pick(PickerSourceKind.clipboard);
    expect(f.calls.last, PickerFeedback.clipboardUnavailable);
    expect(f.selection, ['clip-file']);
    await f.pick(PickerSourceKind.app);
    expect(f.calls.last, 'apk');
  });

  test('camera append/recovery and APK commit share the same sequential command without a live page', () async {
    final f = _Fixture();
    f.ui.active = false;
    f.host.photo = _source('photo', f.calls);
    await f.pick(PickerSourceKind.camera);
    expect(f.selection, ['prior', 'photo']);
    f.host.recovered = [_source('recovered', f.calls)];
    expect(await f.workflow.restoreCameraSelection(), isTrue);
    f.host.recovered = [];
    expect(await f.workflow.restoreCameraSelection(), isFalse);
    f.host.files = [_source('sample.apk', f.calls)];
    final committed = await f.workflow.addApplications(const [
      ApkSource(appName: 'Fixture', packageName: 'example.fixture', versionName: '1', apkFilePath: 'fixture.apk', icon: null),
    ]);
    expect(f.selection, ['prior', 'photo', 'recovered', 'sample.apk']);
    expect(committed?.map((file) => file.name), f.selection);
    expect(f.calls, [
      'camera',
      ('commit-files', false),
      'read:photo',
      'recover-camera',
      ('commit-files', false),
      'read:recovered',
      'recover-camera',
      ['example.fixture'],
      ('commit-files', false),
      'read:sample.apk',
    ]);
  });
}
