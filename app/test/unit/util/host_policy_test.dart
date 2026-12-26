import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/filename_policy.dart';
import 'package:localsend_app/util/native/loopback_probe.dart';
import 'package:localsend_app/util/native/pick_directory_path.dart';
import 'package:localsend_app/util/native/security_helper.dart';
import 'package:localsend_isolates/rust/api/filename.dart' as rust;
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:path/path.dart' as p;

File _nativeLibrary() {
  final base = Directory.current.uri.resolve('../target/debug').toFilePath();
  return [
    File('$base/librust_lib_localsend_app.dylib'),
    File('$base/librust_lib_localsend_app.so'),
    File('$base/rust_lib_localsend_app.dll'),
  ].firstWhere((f) => f.existsSync(), orElse: () => File('$base/librust_lib_localsend_app.dylib'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final library = _nativeLibrary();

  setUpAll(() async {
    if (library.existsSync()) await initRustLib(nativeLibraryPath: library.path);
  });

  test('filename policy delegates to the real Rust validator and identity generation remains native', () async {
    for (final name in ['fixture.txt', 'bad/name', 'bad:name', 'a..b', '测试.txt', 'e\u0301.png', 'NUL', '']) {
      expect(isAllowedFilename(name), rust.isValidFileName(name: name), reason: name);
    }
    expect(isAllowedFilename('fixture.txt'), isTrue);
    expect(isAllowedFilename('bad/name'), isFalse);
    final identity = await generateSecurityContext();
    expect(identity.certificateHash, isNotEmpty);
    await verifyCertificate(cert: identity.certificate, publicKey: identity.publicKey);
  }, skip: library.existsSync() ? false : 'Rust dylib not built');

  test('explicit Android SDK selects the existing SAF destination channel, including cancellation', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    String? destination = 'content://fixture/tree';
    var calls = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'pickDirectoryPath');
      calls++;
      return destination;
    });
    expect(await pickDirectoryPath(androidSdkInt: 27), destination);
    destination = null;
    expect(await pickDirectoryPath(androidSdkInt: 31), isNull);
    expect(calls, 2);
  });

  test('directory checks reject missing paths and files and Windows labels use native separators', () async {
    final dir = await Directory.systemTemp.createTemp('kaze-host-policy-test-');
    addTearDown(() => dir.delete(recursive: true));
    final normalized = p.normalize(dir.path).replaceAll('\\', '/');
    expect(await existingAbsoluteDirectory(dir.path), normalized);
    expect(await existingAbsoluteDirectory('relative-no-fixture'), isNull);
    expect(await existingAbsoluteDirectory(p.join(dir.path, 'missing')), isNull);
    final file = await File(p.join(dir.path, 'fixture')).create();
    expect(await existingAbsoluteDirectory(file.path), isNull);
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    expect(destinationLabel('D:/Next/Inbox'), r'D:\Next\Inbox');
    expect(destinationLabel('//share/Folders/Inbox'), r'\\share\Folders\Inbox');
  });

  test('loopback probe closes the connection and reports a missing listener as a failure', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final port = server.port;
    final received = server.first;
    await probeLocalListener(port);
    final accepted = await received.timeout(const Duration(seconds: 2));
    accepted.destroy();
    await server.close();
    await expectLater(probeLocalListener(port), throwsA(isA<SocketException>()));
  });
}
