import 'dart:ui' show RootIsolateToken;

import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/dto/sync_provider.dart';
import 'package:logging/logging.dart';

import '../native_library.dart';

// Child isolates also load the library and need the same explicit directory.
Future<bool> initHttpIsolateTest() => initNativeTestLibrary(requireEnvironment: true);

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
