// Exercises the real Rust prepare responder over loopback, independent of the
// server isolate's matching guard. Build the host dylib before running.
@Timeout(Duration(minutes: 2))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' show ExternalLibrary;
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:path/path.dart' as p;

void main() {
  test('old prepare and attempt responders cannot seize the live request; HTTP waits for exact publication ack', () async {
    final libraryName = Platform.isWindows
        ? 'rust_lib_localsend_app.dll'
        : Platform.isLinux
        ? 'librust_lib_localsend_app.so'
        : 'librust_lib_localsend_app.dylib';
    final library = File(p.join(Directory.current.path, '../../target/debug', libraryName));
    if (!library.existsSync()) {
      markTestSkipped('Rust dylib not built (cargo build -p rust_lib_localsend_app)');
      return;
    }
    await RustLib.init(externalLibrary: ExternalLibrary.open(library.path));
    final listener = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final port = listener.port;
    await listener.close();
    final server = await startServer(
      loopbackOnly: true,
      port: port,
      tls: null,
      alias: 'receiver',
      version: '2.2',
      deviceModel: null,
      deviceType: null,
      fingerprint: 'receiver',
      pin: null,
      verifyChecksums: false,
      web: const WebParams(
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
      ),
      showToken: null,
    );
    final events = StreamIterator(server.listen());
    addTearDown(() async {
      try {
        await server.stop();
        while (await events.moveNext().timeout(const Duration(seconds: 5))) {
          // Drain terminal observations before releasing the native sink.
        }
      } finally {
        await events.cancel();
      }
    });
    final client = HttpClient();
    addTearDown(() => client.close(force: true));

    Future<T> next<T extends RsServerEvent>() async {
      while (await events.moveNext().timeout(const Duration(seconds: 10))) {
        if (events.current case final T event) return event;
      }
      throw StateError('Expected $T');
    }

    Uri url(String endpoint) => Uri.parse('http://127.0.0.1:$port/api/localsend/v2/$endpoint');

    Future<(int, String)> prepare(String name, {String kind = 'application/octet-stream', int size = 1, String? preview}) async {
      final request = await client.postUrl(url('prepare-upload'));
      request.headers.contentType = ContentType.json;
      request.write(
        jsonEncode({
          'info': {'alias': name, 'version': '2.2', 'fingerprint': name, 'port': 1, 'protocol': 'http', 'download': false},
          'files': {
            'same': {'id': 'same', 'fileName': '$name.bin', 'size': size, 'fileType': kind, 'preview': ?preview},
          },
        }),
      );
      final response = await request.close().timeout(const Duration(seconds: 10));
      return (response.statusCode, await utf8.decodeStream(response));
    }

    final a = prepare('a');
    final aEvent = await next<RsServerEvent_PrepareUpload>();
    expect(aEvent.info.fingerprint, 'a');
    expect(aEvent.senderFingerprint, isNull, reason: 'An HTTP claim must not confer favorite or next-folder privileges.');
    final cancelRequest = await client.postUrl(url('cancel'));
    final cancelResponse = await cancelRequest.close();
    expect(cancelResponse.statusCode, 200);
    await cancelResponse.drain<void>();
    expect((await a).$1, 403);
    expect((await next<RsServerEvent_PrepareUploadAborted>()).sessionId, aEvent.sessionId);

    final b = prepare('b');
    final bEvent = await next<RsServerEvent_PrepareUpload>();
    expect(bEvent.sessionId, isNot(aEvent.sessionId));
    expect(bEvent.files.keys, aEvent.files.keys);
    for (final staleDecision in <List<String>?>[
      ['same'],
      null,
    ]) {
      await expectLater(server.respondPrepareUpload(sessionId: aEvent.sessionId, acceptedFileIds: staleDecision), throwsA(anything));
    }
    await server.respondPrepareUpload(sessionId: bEvent.sessionId, acceptedFileIds: ['same']);
    final (status, body) = await b;
    expect(status, 200, reason: body);
    final response = jsonDecode(body) as Map<String, dynamic>;
    expect(response['sessionId'], bEvent.sessionId);
    expect((response['files'] as Map).keys, ['same']);

    // Exact attempt identity across the real Flutter/Rust bridge. The
    // validated write stream grants publication; HTTP must still be pending.
    final folder = await Directory.systemTemp.createTemp('kaze-native-publication-');
    addTearDown(() => folder.delete(recursive: true));
    final staged = File(p.join(folder.path, 'private-partial'));
    final published = File(p.join(folder.path, 'published.bin'));
    final token = (response['files'] as Map)['same'] as String;
    final uploadRequest = await client.postUrl(url('upload?sessionId=${bEvent.sessionId}&fileId=same&token=$token'));
    uploadRequest.headers.contentLength = 1;
    uploadRequest.add([42]);
    var returned = false;
    final uploadResponse = uploadRequest.close().then((response) {
      returned = true;
      return response;
    });
    final upload = await next<RsServerEvent_FileUpload>();
    expect(upload.sessionId, bEvent.sessionId);
    expect(upload.fileId, 'same');
    expect(upload.attemptId, isNotEmpty);
    final wrong = '${upload.attemptId}-stale';
    await expectLater(
      server.respondFileUpload(sessionId: upload.sessionId, fileId: upload.fileId, attemptId: wrong, path: staged.path, fileSize: BigInt.one),
      emitsError(anything),
    );
    await server.failFileUpload(sessionId: upload.sessionId, fileId: upload.fileId, attemptId: wrong);
    await server
        .respondFileUpload(sessionId: upload.sessionId, fileId: upload.fileId, attemptId: upload.attemptId, path: staged.path, fileSize: BigInt.one)
        .drain<void>()
        .timeout(const Duration(seconds: 10));
    expect(await staged.readAsBytes(), [42]);
    await expectLater(
      server.ackFilePublication(sessionId: upload.sessionId, fileId: upload.fileId, attemptId: wrong),
      throwsA(anything),
    );
    await expectLater(
      server.ackFilePublication(sessionId: aEvent.sessionId, fileId: upload.fileId, attemptId: upload.attemptId),
      throwsA(anything),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(returned, false, reason: 'HTTP success preceded actual publication');
    await staged.rename(published.path);
    await server.ackFilePublication(sessionId: upload.sessionId, fileId: upload.fileId, attemptId: upload.attemptId);
    final uploaded = await uploadResponse.timeout(const Duration(seconds: 10));
    expect(uploaded.statusCode, 200);
    await uploaded.drain<void>();
    expect(await published.readAsBytes(), [42]);
    final end = await next<RsServerEvent_SessionEnd>();
    expect(end.sessionId, bEvent.sessionId);
    expect(end.reason, SessionEndReasonV2.finished);
    await expectLater(
      server.ackFilePublication(sessionId: upload.sessionId, fileId: upload.fileId, attemptId: upload.attemptId),
      throwsA(anything),
    );

    // The real FFI responder cannot acknowledge a truncated text preview as
    // delivered. Its authoritative abort releases precisely this pending slot.
    final incomplete = prepare('incomplete', kind: 'text/plain', size: 4, preview: 'abc');
    final incompleteEvent = await next<RsServerEvent_PrepareUpload>();
    await server.respondPrepareUpload(sessionId: incompleteEvent.sessionId, acceptedFileIds: []);
    expect((await incomplete).$1, 500);
    expect((await next<RsServerEvent_PrepareUploadAborted>()).sessionId, incompleteEvent.sessionId);

    final inline = prepare('complete', kind: 'text/plain', size: 6, preview: '你好');
    final inlineEvent = await next<RsServerEvent_PrepareUpload>();
    expect(inlineEvent.sessionId, isNot(incompleteEvent.sessionId));
    await server.respondPrepareUpload(sessionId: inlineEvent.sessionId, acceptedFileIds: []);
    expect((await inline).$1, 204);
    final delivered = await next<RsServerEvent_SessionEnd>();
    expect(delivered.sessionId, inlineEvent.sessionId);
    expect(delivered.reason, SessionEndReasonV2.finished);

    // Real events must pass through the same RustFileDtoExt adapter used by
    // the receive isolate. Only exact legacy "text" joins modern text MIME;
    // an unrelated type with a preview is not a message.
    final cases = <(String, String, int, String, FileType, bool)>[
      ('legacy complete', 'text', 6, '你好', FileType.text, true),
      ('legacy truncated', 'text', 4, 'abc', FileType.text, false),
      ('legacy wrong UTF8 size', 'text', 2, '你好', FileType.text, false),
      ('modern complete', 'text/plain', 6, '你好', FileType.text, true),
      ('unknown complete', 'textual', 3, 'abc', FileType.other, false),
      ('binary preview', 'application/octet-stream', 3, 'abc', FileType.other, false),
    ];
    final actual = <(String, FileType)>[];
    final expected = <(String, FileType)>[];
    for (final (name, mime, size, preview, type, complete) in cases) {
      final pending = prepare(name, kind: mime, size: size, preview: preview);
      final event = await next<RsServerEvent_PrepareUpload>();
      final wire = event.files['same']!;
      expect(wire.fileType, mime);
      final decoded = wire.toDart();
      expect(decoded.preview, preview);
      expect(decoded.size, size);
      actual.add((name, decoded.fileType));
      expected.add((name, type));
      await server.respondPrepareUpload(sessionId: event.sessionId, acceptedFileIds: complete ? [] : ['same']);
      final (status, body) = await pending;
      expect(status, complete ? 204 : 200, reason: name);
      if (!complete) {
        final accepted = jsonDecode(body) as Map<String, dynamic>;
        expect(accepted['sessionId'], event.sessionId);
        expect((accepted['files'] as Map).keys, ['same']);
        await server.cancelSession(sessionId: event.sessionId);
      }
    }
    expect(actual, expected);

    // Accepted ordinary sessions retain their own exact terminal authority.
    // The public FRB stream still projects the same session/reason, followed
    // by a truly independent next request and no local-cancel phantom.
    final activeA = prepare('active-a');
    final activeEvent = await next<RsServerEvent_PrepareUpload>();
    await server.respondPrepareUpload(sessionId: activeEvent.sessionId, acceptedFileIds: ['same']);
    expect((await activeA).$1, 200);
    final remoteCancel = await client.postUrl(url('cancel?sessionId=${activeEvent.sessionId}'));
    final cancelResult = await remoteCancel.close();
    expect(cancelResult.statusCode, 200);
    await cancelResult.drain<void>();
    final canceled = await next<RsServerEvent_SessionEnd>();
    expect(canceled.sessionId, activeEvent.sessionId);
    expect(canceled.reason, SessionEndReasonV2.cancelled);

    final activeB = prepare('active-b');
    expect(await events.moveNext().timeout(const Duration(seconds: 10)), isTrue);
    final nextActive = events.current as RsServerEvent_PrepareUpload;
    expect(nextActive.sessionId, isNot(activeEvent.sessionId));
    await server.respondPrepareUpload(sessionId: nextActive.sessionId, acceptedFileIds: ['same']);
    expect((await activeB).$1, 200);
    await server.cancelSession(sessionId: nextActive.sessionId);

    final afterLocal = prepare('after local retirement', kind: 'text/plain', size: 3, preview: 'abc');
    expect(await events.moveNext().timeout(const Duration(seconds: 10)), isTrue);
    final independent = events.current as RsServerEvent_PrepareUpload;
    expect(independent.sessionId, isNot(nextActive.sessionId));
    await server.respondPrepareUpload(sessionId: independent.sessionId, acceptedFileIds: []);
    expect((await afterLocal).$1, 204);
  });
}
