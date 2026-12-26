import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:path/path.dart' as p;

String? nativeTestLibraryPath({bool requireEnvironment = false}) {
  final configured = Platform.environment['FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR'];
  if (configured == null && requireEnvironment) return null;
  final directory = configured ?? Directory.current.uri.resolve('../../target/debug').toFilePath();
  final name = Platform.isWindows
      ? 'rust_lib_localsend_app.dll'
      : Platform.isLinux
      ? 'librust_lib_localsend_app.so'
      : 'librust_lib_localsend_app.dylib';
  final file = File(p.join(directory, name));
  if (file.existsSync()) return file.path;
  if (configured != null) throw StateError('Missing configured native library: ${file.path}');
  return null;
}

Future<bool> initNativeTestLibrary({bool requireEnvironment = false}) async {
  final path = nativeTestLibraryPath(requireEnvironment: requireEnvironment);
  if (path == null) {
    markTestSkipped('Set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR to the built native library directory.');
    return false;
  }
  await initRustLib(nativeLibraryPath: path);
  return true;
}
