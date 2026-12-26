/// Real native DLL tests of stop/event-stream/old grant handle ownership.
/// The only network endpoint is loopback with a freshly generated TLS pin.
@Timeout(Duration(minutes: 2))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/api/cancel.dart';
import 'package:localsend_isolates/rust/api/crypto.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/metadata.dart';
import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/task/server/file_saver.dart';
import 'package:localsend_isolates/src/task/server/http_server.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_journal.dart';
import 'package:localsend_isolates/util/rust_init.dart';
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

Future<int> _unusedPort() async {
  final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final port = socket.port;
  await socket.close();
  return port;
}

Future<T> _next<T extends RsServerEvent>(StreamIterator<RsServerEvent> iterator) async {
  while (await iterator.moveNext().timeout(const Duration(seconds: 5))) {
    if (iterator.current case final T value) return value;
  }
  throw StateError('Expected $T before event stream ended');
}

void main() {
  final libraryDirectory = Platform.environment['FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR'];
  final libraryName = Platform.isWindows
      ? 'rust_lib_localsend_app.dll'
      : Platform.isLinux
      ? 'librust_lib_localsend_app.so'
      : 'librust_lib_localsend_app.dylib';
  final library = libraryDirectory == null ? null : File(p.join(libraryDirectory, libraryName));
  final hasLibrary = library?.existsSync() == true;
  setUpAll(() async {
    if (hasLibrary) await initRustLib(nativeLibraryPath: library!.path);
  });

  test('same-address browsers keep separate prompts and grants for a memory-only download', () async {
    final port = await _unusedPort();
    final service = HttpServerService(loopbackOnly: true);
    final bytes = utf8.encode('Kaze · memory-only message');
    final events = await service.start(
      port: port,
      tls: null,
      alias: 'web fixture',
      version: '2.2',
      deviceModel: null,
      deviceType: null,
      fingerprint: 'web fixture',
      pin: null,
      verifyChecksums: false,
      web: WebParams(
        mode: WebMode.download(
          files: {
            'file': FileDto(id: 'file', fileName: 'message.txt', size: BigInt.from(bytes.length), fileType: 'text/plain'),
          },
        ),
        inlineDownloads: {'file': bytes},
        i18N: _web.i18N,
        pages: _web.pages,
      ),
      showToken: null,
    );
    final prompts = StreamIterator(events);
    addTearDown(prompts.cancel);
    addTearDown(service.stop);
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    final api = Uri.parse('http://127.0.0.1:$port/api/localsend/v2/');
    final prepare = api.resolve('prepare-download');
    final first = (await client.postUrl(prepare)).close();
    final accepted = await _next<RsServerEvent_WebPrepareDownload>(prompts);
    final second = (await client.postUrl(prepare)).close();
    final declined = await _next<RsServerEvent_WebPrepareDownload>(prompts);
    expect(accepted.sessionId, isNot(declined.sessionId));
    await service.respondPrepareDownload(sessionId: declined.sessionId, accept: false);
    final denied = await second.timeout(const Duration(seconds: 5));
    expect(denied.statusCode, HttpStatus.forbidden);
    await denied.drain<void>();

    final tab = HttpClient();
    addTearDown(() => tab.close(force: true));
    final closed = expectLater((await tab.postUrl(prepare)).close(), throwsA(isA<Exception>()));
    final abandoned = await _next<RsServerEvent_WebPrepareDownload>(prompts);
    tab.close(force: true);
    await closed;
    final aborted = await _next<RsServerEvent_WebPrepareDownloadAborted>(prompts);
    expect(aborted.sessionId, abandoned.sessionId);
    await service.respondPrepareDownload(sessionId: abandoned.sessionId, accept: true);
    await service.respondPrepareDownload(sessionId: accepted.sessionId, accept: true);
    final offer = await first.timeout(const Duration(seconds: 5));
    expect(offer.statusCode, HttpStatus.ok);
    final body = jsonDecode(await utf8.decodeStream(offer)) as Map<String, dynamic>;
    expect(body['sessionId'], accepted.sessionId);
    final url = api.resolve('download').replace(queryParameters: {'sessionId': body['sessionId'] as String, 'fileId': 'file'});
    for (var i = 0; i < 2; i++) {
      final request = await client.getUrl(url);
      final response = await request.close().timeout(
        const Duration(seconds: 5),
        onTimeout: () => fail('Memory-only downloads must not wait for a disk callback'),
      );
      expect(response.statusCode, HttpStatus.ok);
      expect(await response.expand((chunk) => chunk).toList(), bytes);
    }
  }, skip: !hasLibrary);

  test('idle native TLS stop closes its own event stream, not only its port', () async {
    final identity = await generateSecurityContext();
    final port = await _unusedPort();
    final service = HttpServerService(loopbackOnly: true);
    final events = await service.start(
      port: port,
      tls: TlsConfig(cert: identity.certificate, privateKey: identity.privateKey),
      alias: 'idle-fixture',
      version: '2.2',
      deviceModel: null,
      deviceType: null,
      fingerprint: identity.certificateHash,
      pin: null,
      verifyChecksums: false,
      web: _web,
      showToken: null,
    );
    final finished = Completer<void>();
    final subscription = events.listen((_) {}, onDone: finished.complete);
    addTearDown(() => subscription.cancel().timeout(const Duration(seconds: 1), onTimeout: () {}));
    addTearDown(service.stop);
    await service.stop();
    expect(service.running, isFalse);
    await finished.future.timeout(const Duration(seconds: 2));
  }, skip: !hasLibrary);

  test('TLS verified grant from A can be acknowledged on A after stop and B starts on the same port', () async {
    final receiver = await generateSecurityContext();
    final sender = await generateSecurityContext();
    final port = await _unusedPort();
    final directory = await Directory.systemTemp.createTemp('native-generation-fixture-');
    final source = File(p.join(directory.path, 'source.bin'));
    final destinationA = File(p.join(directory.path, 'target-a.bin'));
    final destinationB = File(p.join(directory.path, 'target-b.bin'));
    await source.writeAsBytes([42]);
    // The native epoch holds an OS lease until the test process exits.
    // Keep its private metadata in the package's disposable build state.
    final journal = Platform.isWindows ? p.join(Directory.current.path, '.dart_tool', 'native-receive-fixture', 'receive-journal-v1') : null;
    await recoverReceiveJournal(journal);
    if (journal == null) await destinationA.create();
    await destinationB.create();
    addTearDown(() async {
      for (final file in [source, destinationA, destinationB]) {
        if (await file.exists()) await file.delete();
      }
      await directory.delete();
    });

    final client = createClient(
      privateKey: sender.privateKey,
      cert: sender.certificate,
      version: LsHttpClientVersion.v2,
      expectedFingerprint: receiver.certificateHash,
    );
    final a = HttpServerService(loopbackOnly: true);
    final b = HttpServerService(loopbackOnly: true);

    Future<StreamIterator<RsServerEvent>> start(HttpServerService service, String alias) async {
      final events = StreamIterator(
        await service.start(
          port: port,
          tls: TlsConfig(cert: receiver.certificate, privateKey: receiver.privateKey),
          alias: alias,
          version: '2.2',
          deviceModel: null,
          deviceType: null,
          fingerprint: receiver.certificateHash,
          pin: null,
          verifyChecksums: false,
          web: _web,
          showToken: null,
        ),
      );
      addTearDown(() => events.cancel().timeout(const Duration(seconds: 1), onTimeout: () {}));
      addTearDown(service.stop);
      return events;
    }

    Future<(RsServerEvent_FileUpload, Future<List<RsUploadEvent>>)> grant(
      HttpServerService service,
      StreamIterator<RsServerEvent> events,
      File destination,
    ) async {
      final prepared = client.prepareUpload(
        protocol: ProtocolType.https,
        ip: '127.0.0.1',
        port: port,
        payload: PrepareUploadRequestDto(
          info: RegisterDto(
            alias: 'sender',
            version: '2.2',
            token: sender.certificateHash,
            port: 53317,
            protocol: ProtocolType.https,
            hasWebInterface: false,
          ),
          files: {'file': FileDto(id: 'file', fileName: 'fixture.bin', size: BigInt.one, fileType: 'application/octet-stream')},
        ),
        cancelToken: createCancellationToken(),
      );
      final request = await _next<RsServerEvent_PrepareUpload>(events);
      await service.respondPrepareUpload(sessionId: request.sessionId, acceptedFileIds: ['file']);
      final response = await prepared.timeout(const Duration(seconds: 5));
      expect(response.statusCode, 200);
      Future<List<RsUploadEvent>> attemptUpload(RsClipboardSource? stamp) => client
          .upload(
            protocol: ProtocolType.https,
            ip: '127.0.0.1',
            port: port,
            sessionId: response.response!.sessionId,
            fileId: 'file',
            token: response.response!.files['file']!,
            path: source.path,
            clipboardSource: stamp,
            contentLength: BigInt.one,
            cancelToken: createCancellationToken(),
          )
          .toList();
      RsClipboardSource? stamp;
      if (destination == destinationA) {
        // A queued path changed after acceptance. Reject it before claiming
        // the remote token, then use that same token with the restored file.
        final metadata = await readFileMetadata(path: source.path);
        expect(metadata?.modified, isNotNull);
        stamp = RsClipboardSource(modified: metadata!.modified);
        final parked = await source.rename(p.join(directory.path, 'original.bin'));
        try {
          await source.writeAsBytes([43]);
          await source.setLastModified(DateTime.utc(2003, 1, 2));
          final rejected = await attemptUpload(stamp).timeout(const Duration(seconds: 5));
          expect(rejected.single, isA<RsUploadEvent_Failed>().having((event) => event.error, 'source', isA<RsHttpClientError_Io>()));
        } finally {
          if (await source.exists()) await source.delete();
          await parked.rename(source.path);
        }
      }
      final result = attemptUpload(stamp);
      final upload = await _next<RsServerEvent_FileUpload>(events);
      final useJournal = journal != null && destination == destinationA;
      final stage = useJournal
          ? await prepareFileSaveTarget(
              destinationDirectory: directory.path,
              cacheDirectory: directory.path,
              fileName: p.basename(destination.path),
              saveToGallery: false,
              createdDirectories: {},
              fileSize: 1,
              journalRoot: journal,
            )
          : null;
      if (useJournal) expect(stage?.journal, isNotNull);
      await service
          .respondFileUpload(
            sessionId: upload.sessionId,
            fileId: upload.fileId,
            attemptId: upload.attemptId,
            path: useJournal ? null : destination.path,
            journal: stage?.journal,
            fileDescriptor: null,
            fileSize: 1,
          )
          .drain<void>()
          .timeout(const Duration(seconds: 5)); // irrevocable publication grant
      if (stage != null) {
        expect(await destination.exists(), isFalse);
        expect(await File(stage.path!).readAsBytes(), [42]);
        final published = await publishVerifiedFile(
          target: stage,
          destinationDirectory: directory.path,
          fileName: p.basename(destination.path),
          shouldSaveToGallery: false,
          isImage: false,
          createdDirectories: {},
        );
        expect(published.error, isNull);
        expect(p.equals(published.path!, destination.resolveSymbolicLinksSync()), isTrue);
        expect(await File(stage.path!).exists(), isFalse);
      }
      expect(await destination.readAsBytes(), [42]);
      return (upload, result);
    }

    final aEvents = await start(a, 'A');
    final (aGrant, aSenderResult) = await grant(a, aEvents, destinationA);
    await a.stop().timeout(const Duration(seconds: 5));
    final bEvents = await start(b, 'B');
    await a.stop(); // old idempotent stop cannot release B's port
    // Stop dropped the old network socket, not the detached, validated
    // native publication attempt or its exact acknowledgement capability.
    await a.ackFilePublication(sessionId: aGrant.sessionId, fileId: aGrant.fileId, attemptId: aGrant.attemptId, error: null);
    await expectLater(
      a.ackFilePublication(sessionId: aGrant.sessionId, fileId: aGrant.fileId, attemptId: aGrant.attemptId, error: null),
      throwsA(anything),
    );
    await aSenderResult.timeout(const Duration(seconds: 5));
    final (bGrant, bSenderResult) = await grant(b, bEvents, destinationB);
    expect(bGrant.sessionId, isNot(aGrant.sessionId));
    await b.ackFilePublication(sessionId: bGrant.sessionId, fileId: bGrant.fileId, attemptId: bGrant.attemptId, error: null);
    expect((await bSenderResult.timeout(const Duration(seconds: 5))).whereType<RsUploadEvent_Failed>(), isEmpty);
    expect(await destinationA.readAsBytes(), [42]);
    expect(await destinationB.readAsBytes(), [42]);
  }, skip: !hasLibrary);
}
