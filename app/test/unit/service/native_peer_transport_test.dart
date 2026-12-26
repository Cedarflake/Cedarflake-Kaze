@Timeout(Duration(minutes: 1))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/remote_send_retirement.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/service/transport/native_peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/crypto.dart' hide SecurityContext;
import 'package:localsend_isolates/util/rust_init.dart';

File _nativeLibrary() {
  final base = Directory.current.uri.resolve('../target/debug').toFilePath();
  return [
    File('$base/librust_lib_localsend_app.dylib'),
    File('$base/librust_lib_localsend_app.so'),
    File('$base/rust_lib_localsend_app.dll'),
  ].firstWhere((f) => f.existsSync(), orElse: () => File('$base/librust_lib_localsend_app.dylib'));
}

void main() {
  final library = _nativeLibrary();
  late StoredSecurityContext identity;
  late PeerTransport transport;
  final sender = Device.empty.copyWith(alias: 'synthetic sender', fingerprint: 'local-claim', port: 53317, https: true);
  final offer = PrepareOffer(
    sender: sender,
    files: {
      'file-1': const FileDto(
        id: 'file-1',
        fileName: 'fixture.txt',
        size: 3,
        fileType: FileType.text,
        hash: 'example-hash',
        preview: null,
        metadata: FileMetadata(lastModified: '2020-01-01T00:00:00Z', lastAccessed: null),
      ),
    },
  );

  setUpAll(() async {
    if (!library.existsSync()) return;
    await initRustLib(nativeLibraryPath: library.path);
    final generated = await generateSecurityContext();
    identity = StoredSecurityContext(
      privateKey: generated.privateKey,
      publicKey: generated.publicKey,
      certificate: generated.certificate,
      certificateHash: generated.certificateHash,
    );
    transport = NativePeerTransport.forIdentity(identity);
  });

  Future<HttpServer> startStub(Future<void> Function(HttpRequest) handler, {bool https = true, StoredSecurityContext? serverIdentity}) async {
    final presentedIdentity = serverIdentity ?? identity;
    final server = https
        ? await HttpServer.bindSecure(
            InternetAddress.loopbackIPv4,
            0,
            SecurityContext(withTrustedRoots: false)
              ..useCertificateChainBytes(utf8.encode(presentedIdentity.certificate))
              ..usePrivateKeyBytes(utf8.encode(presentedIdentity.privateKey))
              ..setTrustedCertificatesBytes(utf8.encode(identity.certificate)),
            requestClientCertificate: true,
          )
        : await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen(handler);
    addTearDown(() => server.close(force: true));
    return server;
  }

  Future<void> reply(HttpRequest request, int status, [Object? body]) async {
    request.response.statusCode = status;
    if (body != null) {
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode(body));
    }
    await request.response.close();
  }

  const missingLibrary = 'Rust dylib not built (cargo build -p rust_lib_localsend_app)';

  test('first-use and pinned TLS registrations use the certificate, not the body claim', () async {
    var calls = 0;
    X509Certificate? presented;
    Map<String, dynamic>? requestBody;
    final server = await startStub((request) async {
      calls++;
      presented = request.certificate;
      if (request.uri.path == '/api/localsend/v2/info') {
        expect(request.method, 'GET');
        expect(await request.isEmpty, isTrue);
      } else {
        requestBody = jsonDecode(await utf8.decodeStream(request)) as Map<String, dynamic>;
      }
      await reply(request, 200, {'alias': 'synthetic peer', 'version': '2.2', 'fingerprint': 'untrusted-claim'});
    });
    Future<Device> register(String? expected) => transport.register(
      sender: sender,
      ip: '127.0.0.1',
      port: server.port,
      https: true,
      expectedFingerprint: expected,
      mismatchMessage: 'not selected peer',
    );

    final first = await register(null);
    expect(first.fingerprint, identity.certificateHash);
    expect(first.https, isTrue);
    expect((await register(identity.certificateHash)).fingerprint, identity.certificateHash);
    expect(presented, isNotNull);
    expect(requestBody, containsPair('fingerprint', 'local-claim'));
    expect(requestBody, containsPair('protocol', 'https'));

    // A wrongly pinned certificate must fail before any request reaches this peer.
    await expectLater(register('0000' * 16), throwsA(isA<PeerTransportFailure>()));
    final address = HttpChannel(host: '127.0.0.1', port: server.port, https: true);
    expect(await transport.isReachable(first.fingerprint, address), isTrue);
    expect(await transport.isReachable('0000' * 16, address), isFalse);
    expect(calls, 3);

    final plain = await startStub((request) async {
      await reply(request, 200, {'alias': 'plain', 'version': '2.2', 'fingerprint': 'plain-claim'});
    }, https: false);
    final unencrypted = HttpChannel(host: address.host, port: plain.port, https: false);
    expect(await transport.isReachable('plain-claim', unencrypted), isTrue);
    expect(await transport.isReachable('different', unencrypted), isFalse);
    await plain.close(force: true);
    expect(await transport.isReachable('plain-claim', unencrypted), isFalse);
  }, skip: library.existsSync() ? false : missingLibrary);

  test('TLS upload preserves offer fields, token response, PIN, cancellation endpoint and 204', () async {
    final seen = <(String, Map<String, String>, String)>[];
    var prepareCount = 0;
    final server = await startStub((request) async {
      seen.add((request.uri.path, request.uri.queryParameters, await utf8.decodeStream(request)));
      if (request.uri.path.endsWith('/prepare-upload')) {
        prepareCount++;
        if (prepareCount == 1) {
          await reply(request, 200, {
            'sessionId': 'remote-session',
            'files': {'file-1': 'file-token'},
          });
        } else {
          await reply(request, 204);
        }
      } else {
        await reply(request, 200);
      }
    });
    final peer = transport.pinnedTo(Device.empty.copyWith(fingerprint: identity.certificateHash, ip: '127.0.0.1', port: server.port, https: true));
    final accepted = await peer.prepareUpload(offer: offer, pin: '123456', cancellation: transport.createCancellation());
    expect(accepted.statusCode, 200);
    expect(accepted.response?.sessionId, 'remote-session');
    expect(accepted.response?.files, {'file-1': 'file-token'});
    expect(seen.first.$1, '/api/localsend/v2/prepare-upload');
    expect(seen.first.$2, {'pin': '123456'});
    final body = jsonDecode(seen.first.$3) as Map<String, dynamic>;
    expect(body['info']['fingerprint'], 'local-claim');
    expect(body['files']['file-1'], containsPair('fileName', 'fixture.txt'));
    expect(body['files']['file-1'], containsPair('size', 3));
    expect(body['files']['file-1'], containsPair('sha256', 'example-hash'));
    expect(body['files']['file-1']['metadata'], containsPair('modified', '2020-01-01T00:00:00Z'));
    await peer.cancel('remote-session');
    expect(seen[1].$1, '/api/localsend/v2/cancel');
    expect(seen[1].$2, {'sessionId': 'remote-session'});
    final noContent = await peer.prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
    expect(noContent.statusCode, 204);
    expect(noContent.response, isNull);
  }, skip: library.existsSync() ? false : missingLibrary);

  test('real pinned TLS cancellation acknowledgement gates the next exact prepare after abandoned remote acceptance', () async {
    var prepares = 0;
    String? remoteSlot;
    final receivedCancel = Completer<void>();
    final release = Completer<void>();
    final canceled = <String>[];
    addTearDown(() {
      if (!release.isCompleted) release.complete();
    });
    final server = await startStub((request) async {
      await request.drain<void>();
      if (request.uri.path.endsWith('/prepare-upload')) {
        prepares++;
        if (remoteSlot != null) {
          await reply(request, 409);
          return;
        }
        remoteSlot = 'remote-$prepares';
        await reply(request, 200, {
          'sessionId': remoteSlot,
          'files': {'file-1': 'token'},
        });
        return;
      }
      expect(request.uri.path, '/api/localsend/v2/cancel');
      final id = request.uri.queryParameters['sessionId']!;
      canceled.add(id);
      expect(id, remoteSlot);
      receivedCancel.complete();
      await release.future;
      remoteSlot = null;
      await reply(request, 200);
    });
    final target = Device.empty.copyWith(fingerprint: identity.certificateHash, ip: '127.0.0.1', port: server.port, https: true);
    final pinned = transport.pinnedTo(target);
    final retirement = RemoteSendRetirement(
      cancelRemote: (peer, id) => transport.pinnedTo(peer).cancel(id),
      timeout: const Duration(seconds: 8),
    );
    expect(retirement.beginPrepareWhenReady('local-a', target), isNull);
    final old = await pinned.prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
    retirement.finishPrepare('local-a');
    expect(old.response?.sessionId, 'remote-1');
    final retiring = retirement.retire(localId: 'local-a', peer: target, remoteId: old.response!.sessionId);
    final newLease = retirement.beginPrepareWhenReady('local-b', target);
    expect(newLease, isNotNull);
    await receivedCancel.future.timeout(const Duration(seconds: 5));
    expect(prepares, 1);
    expect(canceled, ['remote-1']);
    release.complete();
    expect(await retiring, isTrue);
    expect(await newLease, isTrue);
    final next = await pinned.prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
    retirement.finishPrepare('local-b');
    expect(next.response?.sessionId, 'remote-2');
    expect(prepares, 2);
    expect(canceled, ['remote-1']);
  }, skip: library.existsSync() ? false : missingLibrary);
  test('failed exact retirement can migrate only to the same verified TLS certificate, not a claimed identity', () async {
    String? remoteSlot;
    final old = await startStub((request) async {
      await request.drain<void>();
      expect(request.uri.path, '/api/localsend/v2/prepare-upload');
      remoteSlot = 'remote-proof';
      await reply(request, 200, {
        'sessionId': remoteSlot,
        'files': {'file-1': 'token-a'},
      });
    });
    final original = Device.empty.copyWith(fingerprint: identity.certificateHash, ip: '127.0.0.1', port: old.port, https: true);
    final attemptedPorts = <int>[];
    final retirement = RemoteSendRetirement(
      cancelRemote: (peer, id) {
        attemptedPorts.add(peer.port);
        return transport.pinnedTo(peer).cancel(id);
      },
      timeout: const Duration(seconds: 8),
    );
    expect(retirement.beginPrepareWhenReady('local-a', original), isNull);
    final accepted = await transport.pinnedTo(original).prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
    final exactId = accepted.response!.sessionId;
    expect(exactId, 'remote-proof');
    retirement.finishPrepare('local-a');
    await old.close(force: true); // original address no longer reachable
    expect(await retirement.retire(localId: 'local-a', peer: original, remoteId: exactId), isFalse);

    final wrong = await generateSecurityContext();
    final attackerIdentity = StoredSecurityContext(
      privateKey: wrong.privateKey,
      publicKey: wrong.publicKey,
      certificate: wrong.certificate,
      certificateHash: wrong.certificateHash,
    );
    var unauthorizedRequests = 0;
    final imposter = await startStub((request) async {
      unauthorizedRequests++;
      await request.drain<void>();
      await reply(request, 200);
    }, serverIdentity: attackerIdentity);
    // The discovery claim is deliberately the original pin. Actual mTLS
    // must reject this server before an HTTP cancellation or its ID is sent.
    expect(imposter.port, isNot(original.port));
    final forgedClaim = original.copyWith(port: imposter.port);
    expect(await retirement.beginPrepareWhenReady('forged', forgedClaim), isFalse);
    expect(unauthorizedRequests, 0);
    expect(remoteSlot, exactId);

    final seen = <(String, String?)>[];
    final moved = await startStub((request) async {
      await request.drain<void>();
      seen.add((request.uri.path, request.uri.queryParameters['sessionId']));
      if (request.uri.path.endsWith('/cancel')) {
        expect(request.uri.queryParameters['sessionId'], exactId);
        remoteSlot = null;
        await reply(request, 200);
      } else if (remoteSlot != null) {
        await reply(request, 409);
      } else {
        remoteSlot = 'remote-b';
        await reply(request, 200, {
          'sessionId': remoteSlot,
          'files': {'file-1': 'token-b'},
        });
      }
    });
    expect(moved.port, isNot(original.port));
    final verifiedMoved = original.copyWith(port: moved.port);
    final newLease = retirement.beginPrepareWhenReady('local-b', verifiedMoved);
    expect(newLease, isNotNull);
    expect(await newLease, isTrue);
    final next = await transport.pinnedTo(verifiedMoved).prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
    retirement.finishPrepare('local-b');
    expect(next.response?.sessionId, 'remote-b');
    expect(seen, [('/api/localsend/v2/cancel', exactId), ('/api/localsend/v2/prepare-upload', null)]);
    expect(attemptedPorts, [original.port, imposter.port, moved.port]);
    expect(unauthorizedRequests, 0);
  }, skip: library.existsSync() ? false : missingLibrary);
  test('native invalid prepare failure preserves the exact known ID and its unconfirmed cancellation', () async {
    var cancelCount = 0;
    var prepares = 0;
    String? slot;
    final server = await startStub((request) async {
      await request.drain<void>();
      if (request.uri.path.endsWith('/cancel')) {
        expect(request.uri.queryParameters['sessionId'], 'remote-invalid');
        cancelCount++;
        if (cancelCount == 1) {
          await reply(request, 403);
        } else {
          slot = null;
          await reply(request, 200);
        }
      } else {
        prepares++;
        if (slot != null) {
          await reply(request, 409);
        } else if (prepares == 1) {
          slot = 'remote-invalid';
          await reply(request, 200, {
            'sessionId': slot,
            'files': {'not-offered': 'token'},
          });
        } else {
          await reply(request, 200, {
            'sessionId': 'remote-new',
            'files': {'file-1': 'token'},
          });
        }
      }
    });
    final target = Device.empty.copyWith(fingerprint: identity.certificateHash, ip: '127.0.0.1', port: server.port, https: true);
    final pinned = transport.pinnedTo(target);
    late final PeerInvalidPrepareFailure invalid;
    try {
      await pinned.prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
      fail('invalid accepted map must not succeed');
    } on PeerInvalidPrepareFailure catch (error) {
      invalid = error;
    }
    expect(invalid.statusCode, 200);
    expect(invalid.remoteSessionId, 'remote-invalid');
    expect(invalid.cancellationAcknowledged, isFalse);
    expect(cancelCount, 1);
    expect(slot, 'remote-invalid');
    final retirement = RemoteSendRetirement(
      timeout: const Duration(seconds: 8),
      cancelRemote: (peer, id) => transport.pinnedTo(peer).cancel(id),
    );
    expect(await retirement.retire(localId: 'local-a', peer: target, remoteId: invalid.remoteSessionId), isTrue);
    expect(retirement.beginPrepareWhenReady('local-b', target), isNull);
    final next = await pinned.prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation());
    retirement.finishPrepare('local-b');
    expect(next.response?.sessionId, 'remote-new');
    expect(prepares, 2);
    expect(cancelCount, 2);
  }, skip: library.existsSync() ? false : missingLibrary);
  test('native status and cancellation preserve typed failure and do not invent a completed response', () async {
    var calls = 0;
    final received = Completer<void>();
    final release = Completer<void>();
    addTearDown(() {
      if (!release.isCompleted) release.complete();
    });
    final server = await startStub((request) async {
      await request.drain<void>();
      calls++;
      if (calls == 1) {
        await reply(request, 401, {'message': 'bad PIN'});
      } else {
        received.complete();
        await release.future;
        try {
          await reply(request, 200, {'sessionId': 'late', 'files': <String, String>{}});
        } on IOException {
          // The synthetic client cancelled the connection.
        }
      }
    }, https: false);
    final peer = transport.pinnedTo(Device.empty.copyWith(fingerprint: 'plaintext-peer', ip: '127.0.0.1', port: server.port, https: false));
    await expectLater(
      peer.prepareUpload(offer: offer, pin: null, cancellation: transport.createCancellation()),
      throwsA(isA<PeerStatusFailure>().having((e) => e.statusCode, 'statusCode', 401).having((e) => e.message, 'message', '[401] bad PIN')),
    );
    final token = transport.createCancellation();
    final preparing = peer.prepareUpload(offer: offer, pin: null, cancellation: token);
    final checked = expectLater(preparing, throwsA(isA<PeerTransportFailure>()));
    await received.future.timeout(const Duration(seconds: 10));
    token.cancel();
    await checked.timeout(const Duration(seconds: 5));
    release.complete();
  }, skip: library.existsSync() ? false : missingLibrary);
}
