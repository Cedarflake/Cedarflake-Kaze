// Runs the real receive isolate and native HTTP writer over loopback.
// Run after building the host dylib, with FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR
// pointing to the directory containing it (e.g. <workspace>/target/debug).
@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';
import 'dart:ui' show RootIsolateToken;

import 'package:flutter_rust_bridge/flutter_rust_bridge.dart' show AnyhowException;
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' show ExternalLibrary;
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/receive_journal/clipboard_cache.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/server_isolate.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
import 'package:localsend_isolates/src/isolate/dto/http_server_contract.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:typed_isolates/typed_isolates.dart';

Future<void> until(bool Function() predicate, String reason) async {
  final deadline = DateTime.now().add(const Duration(seconds: 10));
  while (!predicate()) {
    if (DateTime.now().isAfter(deadline)) fail(reason);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  test('real receive isolate cleans a cancelled file and retains completed and retried files', () async {
    final libraryDirectory = Platform.environment['FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR'];
    final libraryName = Platform.isWindows
        ? 'rust_lib_localsend_app.dll'
        : Platform.isLinux
        ? 'librust_lib_localsend_app.so'
        : 'librust_lib_localsend_app.dylib';
    if (libraryDirectory == null || !File(p.join(libraryDirectory, libraryName)).existsSync()) {
      markTestSkipped('Set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR to the built native library directory.');
      return;
    }

    await RustLib.init(externalLibrary: ExternalLibrary.open(p.join(libraryDirectory, libraryName)));
    final directory = Directory((await Directory.systemTemp.createTemp('receive_cleanup')).resolveSymbolicLinksSync());
    addTearDown(() => directory.delete(recursive: true));
    final listener = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final port = listener.port;
    await listener.close();

    final connector =
        await TypedIsolates.startIsolate<IsolateTaskStreamResult<HttpServerEvent>, SendToIsolateData<IsolateTask<BaseHttpServerTask>>, InitialData>(
          task: setupHttpServerIsolate,
          param: InitialData(
            logLevel: Level.WARNING,
            syncState: SyncState(
              rootIsolateToken: RootIsolateToken.instance!,
              securityContext: const StoredSecurityContext(privateKey: '', publicKey: '', certificate: '', certificateHash: 'receiver'),
              deviceInfo: DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'test', androidSdkInt: null),
              alias: 'Receiver',
              port: port,
              networkWhitelist: null,
              networkBlacklist: null,
              protocol: ProtocolType.http,
              multicastGroup: '224.0.0.167',
              discoveryTimeout: 1000,
              serverRunning: false,
              download: false,
            ),
          ),
        );
    addTearDown(() => connector.isolate.kill());

    int send(BaseHttpServerTask task) {
      final envelope = IsolateTask<BaseHttpServerTask>(data: task);
      connector.sendToIsolate(SendToIsolateData(syncState: null, data: envelope));
      return envelope.id;
    }

    var autoAccept = false;
    HttpServerPrepareUploadDecisionTask accept(
      HttpServerPrepareUploadEvent event, {
      String? name,
      bool saveToGallery = false,
      String? destination,
      String? message,
      String? clipboardBatch,
    }) => HttpServerPrepareUploadDecisionTask(
      sessionId: event.sessionId,
      config: HttpServerReceiveConfig(
        sessionId: event.sessionId,
        localBatchId: clipboardBatch ?? 'batch-${event.sessionId}',
        clipboardFiles: clipboardBatch != null,
        senderAlias: event.info.alias,
        inlineMessage: message,
        fileNameMap: {
          if (message == null)
            for (final entry in event.files.entries) entry.key: name ?? entry.value.fileName,
        },
        destinationDirectory: destination ?? directory.path,
        cacheDirectory: directory.path,
        saveToGallery: saveToGallery,
        androidSdkInt: null,
      ),
    );
    final messages = <HttpServerEvent>[];
    final results = <IsolateTaskStreamResult<HttpServerEvent>>[];
    final errors = <Object>[];
    final subscription = connector.receiveFromIsolate.listen((result) {
      results.add(result);
      final event = result.data;
      if (result.error != null) errors.add(result.error!);
      if (event == null) return;
      messages.add(event);
      if (autoAccept && event is HttpServerPrepareUploadEvent) send(accept(event));
    }, onError: errors.add);
    addTearDown(subscription.cancel);

    Future<T> received<T extends HttpServerEvent>(bool Function(T) predicate) async {
      await until(
        () => errors.isNotEmpty || messages.whereType<T>().any(predicate),
        'Did not receive $T from the real receive isolate',
      );
      expect(errors, isEmpty);
      return messages.whereType<T>().firstWhere(predicate);
    }

    HttpServerStartTask startTask() => HttpServerStartTask(
      pin: null,
      verifyChecksums: true,
      showToken: null,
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
    );
    final firstGeneration = send(startTask());
    await received<HttpServerStartedEvent>((_) => true);
    Future<void> stopWorker() async {
      final stopTask = IsolateTask<BaseHttpServerTask>(data: HttpServerStopTask());
      await connector
          .convertResponseToStream(
            taskId: stopTask.id,
            send: () => connector.sendToIsolate(SendToIsolateData(syncState: null, data: stopTask)),
          )
          .drain<void>()
          .timeout(const Duration(seconds: 10));
    }

    addTearDown(stopWorker);

    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    Uri url(String endpoint, [Map<String, String>? query]) =>
        Uri(scheme: 'http', host: '127.0.0.1', port: port, path: '/api/localsend/v2/$endpoint', queryParameters: query);

    Future<(int, String)> prepareRaw(Map<String, (String, int, String?)> offered, {String? message}) async {
      final request = await client.postUrl(url('prepare-upload'));
      request.headers.contentType = ContentType.json;
      request.write(
        jsonEncode({
          'info': {
            'alias': 'Sender',
            'version': '2.2',
            'fingerprint': 'sender',
            'port': 1,
            'protocol': 'http',
            'download': false,
          },
          'files': {
            for (final entry in offered.entries)
              entry.key: {
                'id': entry.key,
                'fileName': entry.value.$1,
                'size': entry.value.$2,
                'fileType': message != null
                    ? 'text/plain'
                    : entry.value.$1.endsWith('.png')
                    ? 'image/png'
                    : 'application/octet-stream',
                if (entry.key == 'clipboard') 'metadata': {'kazeClipboard': true, 'modified': '2001-02-03T00:00:00Z'},
                'preview': ?message,
                'sha256': ?entry.value.$3,
              },
          },
        }),
      );
      final response = await request.close().timeout(const Duration(seconds: 10));
      final body = await utf8.decodeStream(response);
      return (response.statusCode, body);
    }

    const text = '消息\nhttps://example.org';
    final delivery = prepareRaw({'inline': ('Kaze.txt', utf8.encode(text).length, null)}, message: text);
    final incoming = await received<HttpServerPrepareUploadEvent>((e) => e.files.containsKey('inline'));
    send(accept(incoming, message: incoming.files['inline']!.preview));
    expect((await delivery).$1, HttpStatus.noContent);
    final delivered = await received<HttpServerSessionEndEvent>((e) => e.sessionId == incoming.sessionId);
    expect(delivered.reason, ServerSessionEndReason.finished);
    expect(delivered.inlineReceipt, (message: text, senderAlias: 'Sender'));
    expect(delivered.localBatchId, 'batch-${incoming.sessionId}');
    expect(await directory.list().isEmpty, isTrue);

    Future<(String, Map<String, String>)> prepare(Map<String, (String, int, String?)> offered) async {
      final (status, body) = await prepareRaw(offered);
      expect(status, 200, reason: body);
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      return (decoded['sessionId'] as String, (decoded['files'] as Map<String, dynamic>).cast<String, String>());
    }

    Uri uploadUrl(String session, String id, Map<String, String> tokens) => url('upload', {'sessionId': session, 'fileId': id, 'token': tokens[id]!});

    Future<int> upload(String session, String id, Map<String, String> tokens, String contents) async {
      final bytes = utf8.encode(contents);
      final request = await client.postUrl(uploadUrl(session, id, tokens));
      request.headers.contentLength = bytes.length;
      request.add(bytes);
      final response = await request.close().timeout(const Duration(seconds: 10));
      await response.drain<void>();
      return response.statusCode;
    }

    // A is aborted while a delayed UI decision still holds its session ID.
    // B offers an overlapping file ID; stale decisions must not change B's
    // pending responder or retire B's eventual active receive configuration.
    Future<void> decide(HttpServerPrepareUploadDecisionTask decision) async {
      final task = IsolateTask<BaseHttpServerTask>(data: decision);
      await connector
          .convertResponseToStream(
            taskId: task.id,
            send: () => connector.sendToIsolate(SendToIsolateData(syncState: null, data: task)),
          )
          .drain<void>()
          .timeout(const Duration(seconds: 10));
    }

    final old = prepareRaw({'same': ('a.bin', 1, null)});
    final oldEvent = await received<HttpServerPrepareUploadEvent>((e) => e.files['same']?.fileName == 'a.bin');
    final abort = await client.postUrl(url('cancel'));
    final aborted = await abort.close();
    await aborted.drain<void>();
    expect(aborted.statusCode, 200);
    expect((await old).$1, 403);
    await received<HttpServerPrepareUploadAbortedEvent>((e) => e.sessionId == oldEvent.sessionId);
    final replacement = prepare({'same': ('b.bin', 1, null)});
    final newEvent = await received<HttpServerPrepareUploadEvent>((e) => e.files['same']?.fileName == 'b.bin');
    await decide(accept(oldEvent, name: 'old.bin'));
    await decide(HttpServerPrepareUploadDecisionTask(sessionId: oldEvent.sessionId, config: null));
    await decide(accept(newEvent));
    final (replacementId, replacementTokens) = await replacement;
    expect(replacementId, newEvent.sessionId);
    await decide(accept(oldEvent, name: 'old.bin'));
    await decide(HttpServerPrepareUploadDecisionTask(sessionId: oldEvent.sessionId, config: null));
    expect(await upload(replacementId, 'same', replacementTokens, 'B'), 200);
    final replacementResult = await received<HttpServerFileUploadResultEvent>((e) => e.sessionId == replacementId);
    expect(replacementResult.error, isNull);
    expect(File(p.join(directory.path, 'b.bin')).readAsStringSync(), 'B');
    expect(File(p.join(directory.path, 'old.bin')).existsSync(), isFalse);
    autoAccept = true;

    final existing = File(p.join(directory.path, 'notes.txt'))..writeAsStringSync('previous');
    final finished = File(p.join(directory.path, 'finished.txt'));
    final finalFile = File(p.join(directory.path, 'notes (2).txt'));
    List<File> stagedFiles() => directory
        .listSync()
        .whereType<Directory>()
        .where((value) => p.basename(value.path).startsWith('.kaze-receive-'))
        .expand((value) => value.listSync().whereType<File>())
        .toList();
    const size = 8 * 1024 * 1024;
    final (firstSession, firstTokens) = await prepare({
      'complete': ('finished.txt', 4, null),
      'partial': ('notes.txt', size, null),
    });
    expect(await upload(firstSession, 'complete', firstTokens, 'keep'), 200);
    final completed = await received<HttpServerFileUploadResultEvent>((event) => event.sessionId == firstSession && event.fileId == 'complete');
    expect(completed.error, isNull);
    expect(completed.receipt?.localBatchId, 'batch-$firstSession');
    expect(completed.receipt?.senderAlias, 'Sender');
    expect(completed.receipt?.fileName, 'finished.txt');

    // Keep the HTTP request open after one chunk. Cancellation must stop a
    // writer even when the sender has not yet disconnected on its own.
    final socket = await Socket.connect(InternetAddress.loopbackIPv4, port);
    addTearDown(socket.destroy);
    final responseText = StringBuffer();
    socket.listen((data) => responseText.write(ascii.decode(data, allowInvalid: true)));
    final requestUrl = uploadUrl(firstSession, 'partial', firstTokens);
    socket.write(
      'POST ${requestUrl.path}?${requestUrl.query} HTTP/1.1\r\nHost: 127.0.0.1:$port\r\nContent-Length: $size\r\nConnection: close\r\n\r\n',
    );
    socket.add(List.filled(1024 * 1024, 7));
    await socket.flush();
    await received<HttpServerFileUploadProgressEvent>((event) => event.sessionId == firstSession && event.fileId == 'partial' && event.progress > 0);
    expect(finalFile.existsSync(), isFalse);
    expect(stagedFiles(), hasLength(1));
    final partial = stagedFiles().single;
    send(HttpServerCancelSessionTask(sessionId: firstSession));
    final failed = await received<HttpServerFileUploadResultEvent>((event) => event.sessionId == firstSession && event.fileId == 'partial');
    expect(failed.error, isNotNull);
    expect(failed.cancelled, true);
    expect(failed.receipt, isNull);
    await until(() => !partial.existsSync(), 'Cancelled partial file was not removed');
    await until(() => responseText.toString().contains('410 Gone'), 'Sender did not receive cancellation status 410');
    socket.destroy();
    expect(existing.readAsStringSync(), 'previous');
    expect(finished.readAsStringSync(), 'keep');

    // A following session must start anew under the available name. A bad
    // hash must retain the same reservation for the in-session full retry.
    const abcSha256 = 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad';
    final (retrySession, retryTokens) = await prepare({
      'retry': ('notes.txt', 3, abcSha256),
    });
    expect(await upload(retrySession, 'retry', retryTokens, 'xyz'), 422);
    final mismatch = await received<HttpServerFileUploadResultEvent>((event) => event.sessionId == retrySession && event.error != null);
    expect(mismatch.error, 'Checksum mismatch');
    expect(finalFile.existsSync(), isFalse);
    expect(stagedFiles(), hasLength(1));
    final retryStaging = stagedFiles().single;
    expect(retryStaging.readAsStringSync(), 'xyz');
    expect(await upload(retrySession, 'retry', retryTokens, 'abc'), 200);
    final retried = await received<HttpServerFileUploadResultEvent>((event) => event.sessionId == retrySession && event.error == null);
    expect(retried.path, finalFile.path);
    expect(finalFile.readAsStringSync(), 'abc');
    expect(retryStaging.existsSync(), isFalse);
    expect(stagedFiles(), isEmpty);
    expect(existing.readAsStringSync(), 'previous');
    expect(finished.readAsStringSync(), 'keep');
    // A sender may disconnect before its session ends, with other files still
    // pending. That terminal file failure must not wait for another session.
    final (disconnectSession, disconnectTokens) = await prepare({
      'disconnect': ('notes.txt', size, null),
      'unstarted': ('unstarted.txt', size, null),
    });
    final droppedFinal = File(p.join(directory.path, 'notes (3).txt'));
    final droppedSocket = await Socket.connect(InternetAddress.loopbackIPv4, port);
    addTearDown(droppedSocket.destroy);
    // Ignore response bytes; this sender drops the connection before EOF.
    droppedSocket.listen((_) {});
    final droppedUrl = uploadUrl(disconnectSession, 'disconnect', disconnectTokens);
    droppedSocket.write(
      'POST ${droppedUrl.path}?${droppedUrl.query} HTTP/1.1\r\nHost: 127.0.0.1:$port\r\nContent-Length: $size\r\nConnection: close\r\n\r\n',
    );
    droppedSocket.add(List.filled(1024 * 1024, 9));
    await droppedSocket.flush();
    await received<HttpServerFileUploadProgressEvent>(
      (event) => event.sessionId == disconnectSession && event.fileId == 'disconnect' && event.progress > 0,
    );
    expect(droppedFinal.existsSync(), isFalse);
    expect(stagedFiles(), hasLength(1));
    final dropped = stagedFiles().single;
    droppedSocket.destroy();
    final disconnected = await received<HttpServerFileUploadResultEvent>(
      (event) => event.sessionId == disconnectSession && event.fileId == 'disconnect',
    );
    expect(disconnected.error, isNotNull);
    await until(() => !dropped.existsSync(), 'Disconnected partial file was not removed');
    final cancel = await client.postUrl(url('cancel', {'sessionId': disconnectSession}));
    final cancelled = await cancel.close().timeout(const Duration(seconds: 10));
    await cancelled.drain<void>();
    expect(cancelled.statusCode, 200);
    final end = await received<HttpServerSessionEndEvent>((event) => event.sessionId == disconnectSession);
    expect(end.reason, ServerSessionEndReason.cancelled);
    expect(end.localBatchId, 'batch-$disconnectSession');
    expect(end.interruptedFileIds, {'disconnect'});
    expect(directory.listSync(), hasLength(4));

    // An exhausted token releases its staging area before the rest of the
    // batch finishes. A healthy file must still be accepted on this session.
    final (exhausted, tokens) = await prepare({
      'bad': ('bad.txt', 3, abcSha256),
      'good': ('good.txt', 3, abcSha256),
    });
    for (var attempt = 0; attempt < 3; attempt++) {
      expect(await upload(exhausted, 'bad', tokens, 'xyz'), 422);
    }
    await received<HttpServerFileUploadResultEvent>(
      (event) => event.sessionId == exhausted && event.error == 'Checksum mismatch: retry limit reached',
    );
    await until(() => stagedFiles().isEmpty, 'Exhausted token held a reservation until the end of the batch');
    expect(await upload(exhausted, 'good', tokens, 'abc'), 200);
    expect(File(p.join(directory.path, 'good.txt')).readAsStringSync(), 'abc');
    expect(File(p.join(directory.path, 'bad.txt')).existsSync(), isFalse);

    // Force the real isolate down gallery publication on a host with no
    // gallery plugin; a SAF fallback is intentionally not a filesystem path.
    // The HTTP response must fail after the full verified write, not succeed
    // merely because bytes reached the private staging directory.
    autoAccept = false;
    final galleryPending = prepare({'gallery-failure': ('invalid.png', 3, abcSha256)});
    final galleryEvent = await received<HttpServerPrepareUploadEvent>((e) => e.files.containsKey('gallery-failure'));
    await decide(accept(galleryEvent, saveToGallery: true, destination: 'content://test.invalid/tree/fallback'));
    final (galleryId, galleryTokens) = await galleryPending;
    expect(await upload(galleryId, 'gallery-failure', galleryTokens, 'abc'), 500);
    final galleryResult = await received<HttpServerFileUploadResultEvent>((e) => e.sessionId == galleryId);
    expect(galleryResult.error, isNotNull);
    expect(galleryResult.receipt, isNull);
    expect(galleryResult.path, isNotNull);
    expect(stagedFiles(), hasLength(1));
    expect(stagedFiles().single.path, galleryResult.path);
    expect(stagedFiles().single.readAsStringSync(), 'abc');
    await received<HttpServerSessionEndEvent>((e) => e.sessionId == galleryId);

    // HTTP may carry a clipboard request, never the permission. Exercise
    // the child with an explicit local decision and a newly reserved folder.
    final cache = p.join(directory.path, 'kaze-clipboard-v1');
    const batch = '63b42f71-1b6c-4137-9cf6-f482c1bd97c9';
    final pending = prepare({'clipboard': ('notes.txt', 6, null)});
    final offer = await received<HttpServerPrepareUploadEvent>((e) => e.files.containsKey('clipboard'));
    expect(offer.senderFingerprint, isNull);
    expect(offer.files['clipboard']!.metadata?.kazeClipboard, isTrue);
    final private = await clipboardReserve(root: cache, batchId: batch);
    await decide(accept(offer, clipboardBatch: batch, destination: private));
    final (clipSession, clipTokens) = await pending;
    expect(await upload(clipSession, 'clipboard', clipTokens, 'cached'), 200);
    final placed = await received<HttpServerFileUploadResultEvent>((e) => e.sessionId == clipSession);
    expect(placed.error, isNull);
    final lease = placed.receipt!.clipboard!;
    expect(lease.path, p.join(private, 'notes.txt'));
    expect(File(lease.path).readAsStringSync(), 'cached');
    expect(File(lease.path).lastModifiedSync().toUtc().year, 2001);
    expect(lease.expiresAt.difference(DateTime.now()).inHours, 23);
    expect((await clipboardDeadlines(root: cache)).single.id, lease.id);
    expect(await clipboardExpire(root: cache, ids: [lease.id], protectedPaths: const []), isEmpty);
    final receipts = {lease.id: lease.path};
    final held = await clipboardHold(root: cache, receipts: receipts);
    final original = File(lease.path);
    final moved = p.join(private, 'moved.txt');
    try {
      if (Platform.isWindows) expect(() => original.renameSync(moved), throwsA(isA<FileSystemException>()));
    } finally {
      held.dispose();
    }
    final modified = original.lastModifiedSync();
    original.renameSync(moved);
    original.writeAsStringSync('cached');
    original.setLastModifiedSync(modified);
    await expectLater(
      clipboardHold(root: cache, receipts: receipts),
      throwsA(isA<AnyhowException>().having((error) => error.message, 'reason', contains('Clipboard file changed'))),
    );
    expect(original.readAsStringSync(), 'cached');
    expect(existing.readAsStringSync(), 'previous');
    await received<HttpServerSessionEndEvent>((e) => e.sessionId == clipSession);

    // A later session remains usable, without deleting retained verified work.
    autoAccept = true;
    final (afterFailureId, afterFailureTokens) = await prepare({'after-failure': ('after-failure.bin', 4, null)});
    expect(await upload(afterFailureId, 'after-failure', afterFailureTokens, 'safe'), 200);
    final afterFailure = await received<HttpServerFileUploadResultEvent>((e) => e.sessionId == afterFailureId);
    expect(afterFailure.error, isNull);
    expect(afterFailure.receipt?.localBatchId, 'batch-$afterFailureId');
    expect(File(afterFailure.path!).readAsStringSync(), 'safe');
    expect(stagedFiles().single.readAsStringSync(), 'abc');

    // Stop the actual child and restart on the same port. The previous
    // listener task must finish and never consume or emit a new generation's
    // request/receipt. Retained granted work is not part of stop cleanup.
    await stopWorker();
    await until(() => results.any((event) => event.id == firstGeneration && event.done), 'Old native listener task did not finish');
    final newGeneration = send(startTask());
    await until(
      () => results.any((event) => event.id == newGeneration && event.data is HttpServerStartedEvent),
      'Replacement server did not start on the same port',
    );
    final (newId, newTokens) = await prepare({'after-restart': ('after-restart.bin', 4, null)});
    expect(await upload(newId, 'after-restart', newTokens, 'new!'), 200);
    final newReceipt = await received<HttpServerFileUploadResultEvent>((e) => e.sessionId == newId);
    expect(newReceipt.receipt?.localBatchId, 'batch-$newId');
    expect(File(newReceipt.path!).readAsStringSync(), 'new!');
    expect(results.singleWhere((event) => identical(event.data, newReceipt)).id, newGeneration);
    expect(
      results
          .where((event) => event.id == firstGeneration && event.data is HttpServerFileUploadResultEvent)
          .map((event) => (event.data as HttpServerFileUploadResultEvent).sessionId),
      isNot(contains(newId)),
    );
    expect(stagedFiles().single.readAsStringSync(), 'abc');
    expect(existing.readAsStringSync(), 'previous');
    expect(finished.readAsStringSync(), 'keep');
  });
}
