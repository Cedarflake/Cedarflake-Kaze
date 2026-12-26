import 'dart:io';
import 'dart:ui' show RootIsolateToken;

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/dto/sync_provider.dart';
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;

Future<bool> initHttpIsolateTest() async {
  final directory = Platform.environment['FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR'];
  if (directory == null) {
    markTestSkipped('Set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR to the built native library directory.');
    return false;
  }
  final name = Platform.isWindows
      ? 'rust_lib_localsend_app.dll'
      : Platform.isLinux
      ? 'librust_lib_localsend_app.so'
      : 'librust_lib_localsend_app.dylib';
  await initRustLib(nativeLibraryPath: p.join(directory, name));
  return true;
}

InitialData httpIsolateData({
  required int port,
  required String alias,
  required StoredSecurityContext identity,
}) => InitialData(
  logLevel: Level.WARNING,
  syncState: SyncState(
    rootIsolateToken: RootIsolateToken.instance!,
    securityContext: identity,
    deviceInfo: DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'test', androidSdkInt: null),
    alias: alias,
    port: port,
    networkWhitelist: null,
    networkBlacklist: null,
    protocol: ProtocolType.http,
    multicastGroup: '224.0.0.167',
    discoveryTimeout: 1000,
    serverRunning: false,
    download: false,
  ),
);
