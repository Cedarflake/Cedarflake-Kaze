// Runs the real receive isolate and native HTTP writer over loopback.
// Run after building the host dylib, with FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR
// pointing to the directory containing it (e.g. <workspace>/target/debug).
@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';
import 'dart:ui' show RootIsolateToken;

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/server_isolate.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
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

    void send(BaseHttpServerTask task) => connector.sendToIsolate(SendToIsolateData(syncState: null, data: IsolateTask(data: task)));

    final messages = <HttpServerEvent>[];
    final errors = <Object>[];
    final subscription = connector.receiveFromIsolate.listen((result) {
      final event = result.data;
      if (result.error != null) errors.add(result.error!);
      if (event == null) return;
      messages.add(event);
      if (event is HttpServerPrepareUploadEvent) {
        send(
          HttpServerPrepareUploadDecisionTask(
            config: HttpServerReceiveConfig(
              sessionId: event.sessionId,
              fileNameMap: {for (final entry in event.files.entries) entry.key: entry.value.fileName},
              destinationDirectory: directory.path,
              cacheDirectory: directory.path,
              saveToGallery: false,
              androidSdkInt: null,
            ),
          ),
        );
      }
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

    send(
      HttpServerStartTask(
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
      ),
    );
    await received<HttpServerStartedEvent>((_) => true);
    addTearDown(() async {
      final stopTask = IsolateTask<BaseHttpServerTask>(data: HttpServerStopTask());
      await connector
          .convertResponseToStream(
            taskId: stopTask.id,
            send: () => connector.sendToIsolate(SendToIsolateData(syncState: null, data: stopTask)),
          )
          .drain<void>()
          .timeout(const Duration(seconds: 10));
    });

    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    Uri url(String endpoint, [Map<String, String>? query]) =>
        Uri(scheme: 'http', host: '127.0.0.1', port: port, path: '/api/localsend/v2/$endpoint', queryParameters: query);

    Future<(String, Map<String, String>)> prepare(Map<String, (String, int, String?)> offered) async {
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
                'fileType': 'application/octet-stream',
                if (entry.value.$3 != null) 'sha256': entry.value.$3,
              },
          },
        }),
      );
      final response = await request.close().timeout(const Duration(seconds: 10));
      final body = await utf8.decodeStream(response);
      expect(response.statusCode, 200, reason: body);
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
    await received<HttpServerSessionEndEvent>((event) => event.sessionId == disconnectSession);
    expect(directory.listSync(), hasLength(3));
  });
}
