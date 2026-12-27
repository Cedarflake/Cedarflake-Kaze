import 'dart:io';

import 'package:path/path.dart' as p;

File nativeTestLibrary() {
  final configured = Platform.environment['FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR'];
  final directory = configured ?? Directory.current.uri.resolve('../target/debug').toFilePath();
  final name = Platform.isWindows
      ? 'rust_lib_localsend_app.dll'
      : Platform.isLinux
      ? 'librust_lib_localsend_app.so'
      : 'librust_lib_localsend_app.dylib';
  final library = File(p.join(directory, name));
  if (configured != null && !library.existsSync()) throw StateError('Missing configured native library: ${library.path}');
  return library;
}
