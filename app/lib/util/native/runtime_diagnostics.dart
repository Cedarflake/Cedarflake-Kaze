import 'dart:io';

import 'package:localsend_app/util/shared_preferences/shared_preferences_file.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

/// Host snapshot for the debugging surface, without tying that surface to
/// a concrete settings backend or runtime introspection API.
({String executablePath, String workingDirectory, String? settingsPath, String dartSdk}) readRuntimeDiagnostics() {
  final store = SharedPreferencesStorePlatform.instance;
  return (
    executablePath: Platform.resolvedExecutable,
    workingDirectory: Directory.current.path,
    settingsPath: store is SharedPreferencesFile ? store.getPath() : null,
    dartSdk: Platform.version,
  );
}
