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
    expect(await folder.choose(Directory.current.path), isTrue);
    path = ref.read(nextReceiveFolderProvider)!;
  });

  String? request(String id, {FileDto item = file, String? sender = 'device'}) {
    return folder.forRequest(sessionId: id, files: [item], senderFingerprint: sender);
  }

  test('messages, anonymous uploads and declined offers leave the next file destination intact', () {
    expect(request('text', item: message), isNull);
    expect(request('anonymous', sender: null), isNull);
    expect(request('declined'), path);
    expect(request('accepted'), path);
    folder.accepted(sessionId: 'declined', directory: path);
    expect(ref.read(nextReceiveFolderProvider), path);
    folder.accepted(sessionId: 'accepted', directory: path);
    expect(ref.read(nextReceiveFolderProvider), isNull);
    expect(request('second'), isNull);
  });

  test('a pending offer cannot consume a later choice, even if the path is the same', () async {
    expect(request('old'), path);
    expect(await folder.choose(Directory.current.path), isTrue);
    folder.accepted(sessionId: 'old', directory: path);
    expect(request('new'), path);
    folder.accepted(sessionId: 'new', directory: 'different');
    expect(ref.read(nextReceiveFolderProvider), path);
    folder.clear();
    expect(request('canceled'), isNull);
  });

  test('rejects a relative path and a file without overwriting the previous choice', () async {
    expect(await folder.choose('relative'), isFalse);
    expect(await folder.choose(File('pubspec.yaml').absolute.path), isFalse);
    expect(request('valid'), path);
  });
}
