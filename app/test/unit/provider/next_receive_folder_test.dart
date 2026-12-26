import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:refena_flutter/refena_flutter.dart';

void main() {
  const file = FileDto(id: '1', fileName: 'image.png', size: 10, fileType: FileType.image, hash: null, preview: null, metadata: null);
  const message = FileDto(id: '2', fileName: 'link.txt', size: 4, fileType: FileType.text, hash: null, preview: 'link', metadata: null);
  late RefenaContainer ref;
  late NextReceiveFolder folder;
  late String path;

  setUp(() async {
    ref = RefenaContainer();
    folder = ref.notifier(nextReceiveFolderProvider);
    addTearDown(ref.disposeContainer);
    path = (await folder.choose(Directory.current.path)).path!;
  });

  String? request(String id, {FileDto item = file, String? sender = 'device'}) {
    return folder.forRequest(sessionId: id, files: [item], senderFingerprint: sender);
  }

  test('messages, anonymous uploads and declined offers leave the next file destination intact', () {
    expect(request('text', item: message), isNull);
    expect(request('anonymous', sender: null), isNull);
    expect(request('declined'), path);
    expect(request('accepted'), path);
    folder.consumeForRequest(sessionId: 'declined', directory: path);
    expect(ref.read(nextReceiveFolderProvider)?.path, path);
    folder.consumeForRequest(sessionId: 'accepted', directory: path);
    expect(ref.read(nextReceiveFolderProvider), isNull);
    expect(request('second'), isNull);
  });

  test('a pending offer cannot consume a later choice, even if the path is the same', () async {
    expect(request('old'), path);
    final first = await folder.choose(Directory.current.path);
    final second = await folder.choose(Directory.current.path);
    expect(folder.isCurrent(first), isFalse);
    expect(folder.isCurrent(second), isTrue);
    folder.consumeForRequest(sessionId: 'old', directory: path);
    expect(request('new'), path);
    folder.consumeForRequest(sessionId: 'new', directory: 'different');
    expect(ref.read(nextReceiveFolderProvider)?.path, path);
    folder.undo(first);
    expect(ref.read(nextReceiveFolderProvider), second);
    folder.undo(second);
    expect(request('canceled'), isNull);
  });

  test('undo applies to the displayed choice without discarding a newer lookup', () async {
    final older = folder.choose(Directory.current.parent.path);
    final newest = folder.choose(Directory.current.path);
    expect(folder.isCurrent(await older), isFalse);
    expect(folder.isCurrent(await newest), isTrue);
    expect(request('current'), path);
    final pending = folder.choose(Directory.current.parent.path);
    folder.undo(ref.read(nextReceiveFolderProvider)!);
    expect(request('after-cancel'), isNull);
    expect(folder.isCurrent(await pending), isTrue);
    expect(request('after-pending'), isNotNull);
  });

  test('rejects a relative path and a file without overwriting the previous choice', () async {
    expect((await folder.choose('relative')).path, isNull);
    expect((await folder.choose(File('pubspec.yaml').absolute.path)).path, isNull);
    expect(request('valid'), path);
  });
}
