import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/crypto.dart' show generateSecurityContext;
import 'package:localsend_isolates/rust/api/metadata.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/upload_isolate.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:path/path.dart' as p;
import 'package:typed_isolates/typed_isolates.dart';

import '../http_isolate_fixture.dart';

void main() {
  test('the upload isolate rechecks queued files and checksum retries before sending any replacement bytes', () async {
    if (!await initHttpIsolateTest()) return;
    final directory = await Directory.systemTemp.createTemp('clipboard_upload');
    addTearDown(() => directory.delete(recursive: true));
    final files = <HttpUploadFile>[];
    final originalTime = DateTime.utc(2003, 1, 2);
    for (final id in ['retry', 'unchanged', 'queued']) {
      final source = await File(p.join(directory.path, id)).writeAsBytes([files.length + 1]);
      await source.setLastModified(originalTime);
      final metadata = await readClipboardMetadata(path: source.path);
      expect(metadata?.modified, isNotNull);
      expect(metadata?.identity, isNotNull);
      files.add(
        HttpUploadFile(
          remoteFileToken: 'token-$id',
          fileId: id,
          filePath: source.path,
          fileBytes: null,
          fileSize: 1,
          clipboardSource: (modified: metadata!.modified, cachedModifiedMs: null, identity: metadata.identity),
        ),
      );
    }

    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final received = <(String, int)>[];
    final pending = <String, HttpResponse>{};
    server.listen((request) async {
      final id = request.uri.queryParameters['fileId']!;
      final body = await request.expand((chunk) => chunk).toList();
      received.add((id, body.single));
      if (received.length > 2) {
        await request.response.close();
        return;
      }
      // Keep both slots busy until the files have changed. A retry opens
      // its source again, and the last file has not yet started.
      pending[id] = request.response;
      if (pending.length < 2) return;
      for (final id in ['queued', 'retry']) {
        final file = File(p.join(directory.path, id));
        if (id == 'queued') await file.rename('${file.path}.original');
        await file.writeAsBytes([99]);
        await file.setLastModified(id == 'queued' ? originalTime : DateTime.utc(2004, 1, 2));
      }
      pending['retry']!.statusCode = 422;
      await Future.wait(pending.values.map((response) => response.close()));
    });

    final identity = await generateSecurityContext();
    final worker =
        await TypedIsolates.startIsolate<IsolateTaskStreamResult<HttpUploadEvent>, SendToIsolateData<IsolateTask<BaseHttpUploadTask>>, InitialData>(
          task: setupHttpUploadIsolate,
          param: httpIsolateData(
            port: server.port,
            alias: 'Sender',
            identity: StoredSecurityContext(
              privateKey: identity.privateKey,
              publicKey: identity.publicKey,
              certificate: identity.certificate,
              certificateHash: identity.certificateHash,
            ),
          ),
        );
    addTearDown(() => worker.isolate.kill());
    final task = IsolateTask<BaseHttpUploadTask>(
      data: HttpUploadFilesTask(
        remoteSessionId: 'session',
        files: files,
        device: Device.empty.copyWith(ip: server.address.address, port: server.port, version: '2.0'),
      ),
    );
    final events = <HttpUploadEvent>[];
    final finished = worker.receiveFromIsolate.firstWhere((message) {
      expect(message.id, task.id);
      if (message.data case final event?) events.add(event);
      return message.done || message.error != null;
    });
    worker.sendToIsolate(SendToIsolateData(syncState: null, data: task));
    final result = await finished.timeout(const Duration(seconds: 15));
    expect(result.error, isNull);
    expect(received, unorderedEquals([('retry', 1), ('unchanged', 2)]));
    expect(events.whereType<HttpUploadFileStartedEvent>().map((e) => e.fileId), unorderedEquals(['retry', 'retry', 'unchanged', 'queued']));
    expect(events.whereType<HttpUploadFileFailedEvent>().map((e) => e.fileId), unorderedEquals(['queued', 'retry']));
    expect(events.whereType<HttpUploadFileFinishedEvent>().single.fileId, 'unchanged');
  });
}
