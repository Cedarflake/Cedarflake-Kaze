import 'dart:io';

import 'package:localsend_app/util/native/directories.dart';
import 'package:path/path.dart' as p;

/// The Rust download server streams from disk. Materialize a selected in-memory
/// source in the existing cache directory, using the caller's unique file id.
Future<String> materializeWebDownloadSource(String id, List<int> bytes, {Future<String> Function() resolveCacheDirectory = getCacheDirectory}) async {
  final path = p.join(await resolveCacheDirectory(), 'web-download-$id');
  await File(path).writeAsBytes(bytes);
  return path;
}
