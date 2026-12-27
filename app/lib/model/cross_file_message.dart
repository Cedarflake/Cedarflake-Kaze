import 'dart:convert';

import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_isolates/model/file_type.dart';

const _textName = 'Kaze.txt';

CrossFile messageFile(String message, {bool fromClipboard = false}) {
  final List<int> bytes = utf8.encode(message);
  return CrossFile(
    name: _textName,
    fromClipboard: fromClipboard,
    fileType: FileType.text,
    size: bytes.length,
    thumbnail: null,
    asset: null,
    path: null,
    bytes: bytes,
    lastModified: null,
    lastAccessed: null,
  );
}

/// Only generated messages need a filename. Reserve real attachment names
/// first, including case variants that would collide on Windows.
Iterable<CrossFile> nameMessagesForTransfer(List<CrossFile> files) sync* {
  bool generated(CrossFile file) => file.name == _textName && file.fileType == FileType.text && file.path == null && file.bytes != null;
  if (files.length < 2 || !files.any(generated)) {
    yield* files;
    return;
  }
  final taken = {
    for (final file in files)
      if (!generated(file)) file.name.toLowerCase(),
  };
  var index = 1;
  for (final file in files) {
    if (!generated(file)) {
      yield file;
      continue;
    }
    var name = _textName;
    while (!taken.add(name.toLowerCase())) {
      name = 'Kaze (${++index}).txt';
    }
    yield name == file.name ? file : file.copyWith(name: name);
  }
}
