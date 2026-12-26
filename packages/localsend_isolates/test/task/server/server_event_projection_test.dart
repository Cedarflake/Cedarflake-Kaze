import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/model/device.dart' as domain;
import 'package:localsend_isolates/model/dto/file_dto.dart' as domain;
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:localsend_isolates/src/isolate/child/server/server_event_projection.dart';

const _info = RegisterDtoV2(
  alias: 'fixture',
  version: '2.2',
  deviceModel: 'model',
  deviceType: rust.DeviceType.mobile,
  fingerprint: 'claimed',
  port: 53317,
  protocol: rust.ProtocolType.https,
  download: true,
);
const _ip = 'fe80::abcd%3';
final _file = rust.FileDto(
  id: 'file',
  fileName: 'fixture.png',
  size: BigInt.from(123),
  fileType: 'image/png',
  sha256: 'hash',
  preview: 'preview',
  metadata: const rust.FileMetadata(modified: '2020-01-01T01:02:03.123456789Z', accessed: '2021-01-01T01:02:03.987654321Z'),
);

void _checkFile(domain.FileDto file) {
  expect(
    (file.id, file.fileName, file.size, file.fileType, file.hash, file.preview),
    ('file', 'fixture.png', 123, FileType.image, 'hash', 'preview'),
  );
  expect(file.metadata?.lastModified, '2020-01-01T01:02:03.123456789Z');
  expect(file.metadata?.lastAccessed, '2021-01-01T01:02:03.987654321Z');
}

void main() {
  test('registration and prepare preserve channel, identity provenance and nanosecond metadata', () {
    final register = projectServerEvent(const RsServerEvent.register(ip: _ip, info: _info)) as HttpServerRegisterEvent;
    expect(register.ip, _ip);
    expect((register.info.ip, register.info.port, register.info.https, register.info.fingerprint), (_ip, 53317, true, 'claimed'));
    expect(
      (register.info.alias, register.info.version, register.info.deviceModel, register.info.deviceType, register.info.download),
      ('fixture', '2.2', 'model', domain.DeviceType.mobile, true),
    );
    final channel = register.info.channels.single as domain.HttpChannel;
    expect((channel.host, channel.port, channel.https), (_ip, 53317, true));
    for (final identity in <String?>['proven-certificate', null, 'claimed']) {
      final request = projectServerEvent(
        RsServerEvent.prepareUpload(sessionId: 'session', ip: _ip, info: _info, senderFingerprint: identity, files: {'file': _file}),
      ) as HttpServerPrepareUploadEvent;
      expect((request.sessionId, request.ip, request.info.fingerprint, request.senderFingerprint), ('session', _ip, 'claimed', identity));
      expect(request.info.channels, isEmpty);
      expect(request.files.keys, ['file']);
      _checkFile(request.files['file']!);
    }
  });

  test('file upload/web download preserve semantic source and exact session, file and local batch identity', () {
    final upload = projectServerEvent(
      RsServerEvent.fileUpload(sessionId: 'session', fileId: 'file', attemptId: 'exact-native-attempt', file: _file),
      localBatchId: 'local-batch',
    ) as HttpServerFileUploadEvent;
    expect((upload.sessionId, upload.fileId, upload.localBatchId), ('session', 'file', 'local-batch'));
    _checkFile(upload.file);
    final web =
        projectServerEvent(RsServerEvent.webFileDownload(sessionId: 'web-session', fileId: 'file', file: _file)) as HttpServerWebFileDownloadEvent;
    expect((web.sessionId, web.fileId), ('web-session', 'file'));
    _checkFile(web.file);
  });

  test('all session reasons, prepare abort, remote cancellation, web request, show and listener error project exactly', () {
    for (final (native, semantic) in [
      (SessionEndReasonV2.finished, ServerSessionEndReason.finished),
      (SessionEndReasonV2.expired, ServerSessionEndReason.expired),
      (SessionEndReasonV2.cancelled, ServerSessionEndReason.cancelled),
    ]) {
      final event = projectServerEvent(RsServerEvent.sessionEnd(sessionId: 'session', reason: native)) as HttpServerSessionEndEvent;
      expect((event.sessionId, event.reason), ('session', semantic));
    }
    final abort = projectServerEvent(const RsServerEvent.prepareUploadAborted(sessionId: 'aborted')) as HttpServerPrepareUploadAbortedEvent;
    expect(abort.sessionId, 'aborted');
    final closed = projectServerEvent(const RsServerEvent.webPrepareDownloadAborted(sessionId: 'closed')) as HttpServerWebPrepareDownloadAbortedEvent;
    expect(closed.sessionId, 'closed');
    final remote = projectServerEvent(const RsServerEvent.cancelReceived(ip: _ip, sessionId: 'remote')) as HttpServerCancelReceivedEvent;
    expect((remote.ip, remote.sessionId), (_ip, 'remote'));
    for (final agent in <String?>['synthetic browser', null]) {
      final web =
          projectServerEvent(RsServerEvent.webPrepareDownload(ip: _ip, sessionId: 'web', userAgent: agent)) as HttpServerWebPrepareDownloadEvent;
      expect((web.ip, web.sessionId, web.userAgent), (_ip, 'web', agent));
    }
    final show = projectServerEvent(const RsServerEvent.show_(args: ['fixture', 'test'])) as HttpServerShowEvent;
    expect(show.args, ['fixture', 'test']);
    final failed = projectServerEvent(const RsServerEvent.listenerFailed(error: 'listener failure')) as HttpServerListenerFailedEvent;
    expect(failed.error, 'listener failure');
  });
}
