/// Actual Rust/Dart handshake: invalid complete preview bytes must not enter
/// the application's receive event stream when checksum verification is on.
@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' show ExternalLibrary;
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:path/path.dart' as p;

const _web = WebParams(
  mode: WebMode.disabled(),
  i18N: WebI18n(
    waiting: '',
    enterPin: '',
    invalidPin: '',
    tooManyAttempts: '',
    rejected: '',
    uploadRejected: '',
    busy: '',
    files: '',
    fileName: '',
    size: '',
    dropHint: '',
  ),
  pages: WebPages(),
);

void main() {
  test('inline checksum verification precedes every receive event, but remains optional', () async {
    final libraryName = Platform.isWindows
        ? 'rust_lib_localsend_app.dll'
        : Platform.isLinux
        ? 'librust_lib_localsend_app.so'
        : 'librust_lib_localsend_app.dylib';
    final dll = File(p.join(Directory.current.path, '../../target/debug', libraryName));
    if (!dll.existsSync()) {
      markTestSkipped('Rust library not built (cargo build -p rust_lib_localsend_app)');
      return;
    }
    await RustLib.init(externalLibrary: ExternalLibrary.open(dll.path));

    const correct = 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad';
    final cases = <(String, String?, bool)>[
      ('wrong', List.filled(64, '0').join(), false),
      ('match', correct, true),
      ('malformed', 'not-hex', false),
      ('uppercase', correct.toUpperCase(), true),
      ('missing', null, true),
      ('empty', '', false),
      ('next independent', correct, true),
    ];
    final actual = <(bool, String, int, bool)>[];
    final expected = <(bool, String, int, bool)>[];

    for (final verify in [true, false]) {
      final listener = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      final port = listener.port;
      await listener.close();
      final server = await startServer(
        loopbackOnly: true,
        port: port,
        tls: null,
        alias: 'inline checksum receiver',
        version: '2.2',
        deviceModel: null,
        deviceType: null,
        fingerprint: 'fixture',
        pin: null,
        verifyChecksums: verify,
        web: _web,
        showToken: null,
      );
      final presented = <String>[];
      final ids = <String>{};
      final subscription = server.listen().listen((event) async {
        if (event case final RsServerEvent_PrepareUpload prepare) {
          expect(prepare.files['file']?.preview, 'abc');
          expect(ids.add(prepare.sessionId), isTrue);
          presented.add(prepare.info.alias);
          await server.respondPrepareUpload(sessionId: prepare.sessionId, acceptedFileIds: []);
        }
      });
      final client = HttpClient();
      try {
        for (final (name, hash, validWhenChecked) in cases) {
          final request = await client.postUrl(Uri.parse('http://127.0.0.1:$port/api/localsend/v2/prepare-upload'));
          request.headers.contentType = ContentType.json;
          request.write(
            jsonEncode({
              'info': {'alias': name, 'version': '2.2', 'fingerprint': name, 'port': 1, 'protocol': 'http', 'download': false},
              'files': {
                'file': {'id': 'file', 'fileName': 'fixture.txt', 'size': 3, 'fileType': 'text/plain', 'preview': 'abc', 'sha256': ?hash},
              },
            }),
          );
          final response = await request.close().timeout(const Duration(seconds: 5));
          await response.drain<void>();
          final allowed = !verify || validWhenChecked;
          actual.add((verify, name, response.statusCode, presented.contains(name)));
          expected.add((verify, name, allowed ? 204 : 422, allowed));
        }
      } finally {
        client.close(force: true);
        await server.stop();
        await subscription.cancel();
      }
    }
    expect(actual, expected);
  });
}
