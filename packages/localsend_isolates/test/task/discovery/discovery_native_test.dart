// Real FRB discovery adapter, with an empty interface whitelist. No LAN
// interfaces, no multicast advertisements and no discovered peer connections.
@Timeout(Duration(minutes: 1))
library;

import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' show ExternalLibrary;
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/crypto.dart' as crypto;
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:localsend_isolates/src/isolate/dto/discovery_config.dart';
import 'package:localsend_isolates/src/task/discovery/discovery.dart';

void main() {
  test('real native discovery reads injected config and stops after a valid empty log query', () async {
    final directory = Platform.environment['FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR'];
    final name = Platform.isWindows
        ? 'rust_lib_localsend_app.dll'
        : Platform.isLinux
        ? 'librust_lib_localsend_app.so'
        : 'librust_lib_localsend_app.dylib';
    final library = directory == null ? null : File('$directory/$name');
    if (library == null || !library.existsSync()) {
      markTestSkipped('Set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR to a built host library.');
      return;
    }
    await RustLib.init(externalLibrary: ExternalLibrary.open(library.path));
    final identity = await crypto.generateSecurityContext();
    final config = DiscoveryConfig(
      securityContext: StoredSecurityContext(
        privateKey: identity.privateKey,
        publicKey: identity.publicKey,
        certificate: identity.certificate,
        certificateHash: identity.certificateHash,
      ),
      deviceInfo: DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'synthetic', androidSdkInt: null),
      alias: 'discovery-fixture',
      port: 53317,
      networkWhitelist: const [], // InterfaceFilter excludes every interface.
      networkBlacklist: null,
      protocol: ProtocolType.http,
      multicastGroup: '239.1.2.3',
      discoveryTimeout: 1000,
      serverRunning: false,
      download: false,
    );
    final service = DiscoveryService(configuration: () => config, runningChanges: () => const Stream.empty());
    addTearDown(service.stopListener);
    final listener = service.startListener().drain<void>();
    expect(await service.deviceLogs('fixture-unknown'), isEmpty);
    await service.stopListener();
    await listener.timeout(const Duration(seconds: 10));
    await expectLater(service.deviceLogs('fixture-unknown'), throwsStateError);
  });
}
