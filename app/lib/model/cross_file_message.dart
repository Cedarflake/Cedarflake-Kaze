import 'dart:convert';

import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

CrossFile messageFile(String message) {
  final List<int> bytes = utf8.encode(message);
  return CrossFile(
    name: '${_uuid.v4()}.txt',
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
