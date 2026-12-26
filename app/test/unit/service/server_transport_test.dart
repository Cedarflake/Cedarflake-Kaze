import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/service/transport/isolate_server_transport.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:refena_flutter/refena_flutter.dart';

class _SyncState extends Fake implements SyncState {}

class _Observer extends RefenaObserver {
  final actions = <Object>[];
  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(:final action)) actions.add(action);
  }
}

const _labels = WebLabels(
  waiting: 'waiting',
  enterPin: 'enterPin',
  invalidPin: 'invalidPin',
  tooManyAttempts: 'tooManyAttempts',
  rejected: 'rejected',
  uploadRejected: 'uploadRejected',
  busy: 'busy',
  files: 'files',
  fileName: 'fileName',
  size: 'size',
  dropHint: 'dropHint',
);
const _pages = WebPageOverrides(downloadHtml: 'download html', uploadHtml: 'upload html', error403Html: '403 html');
const _file = FileDto(
  id: 'file',
  fileName: 'fixture.txt',
  size: 12,
  fileType: FileType.text,
  hash: 'hash',
  preview: 'preview',
  metadata: FileMetadata(lastModified: '2020-01-01T01:02:03.123456789Z', lastAccessed: null),
);

void main() {
  test('server transport preserves every web mode, receive/web PIN, checksum flag, show token, labels and HTML', () async {
    final observer = _Observer();
    final started = HttpServerStartedEvent();
    final streamError = StateError('fixture start failed');
    var fail = false;
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateHttpServerStartAction: (state) =>
                (state, fail ? Stream<HttpServerEvent>.error(streamError) : Stream<HttpServerEvent>.value(started)),
            IsolateHttpServerStopAction: null,
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final port = ref.read(serverTransportProvider);
    for (final mode in [
      const BrowserDisabled(),
      const BrowserUpload(),
      BrowserDownload(files: {'file': _file}, pin: 'web-pin', inlineFiles: {'file': 'file content'.codeUnits}),
    ]) {
      final options = ServerStartOptions(
        pin: 'receive-pin',
        verifyChecksums: true,
        mode: mode,
        labels: _labels,
        pages: _pages,
        showToken: 'fixture-show-token',
      );
      expect(await port.start(options).single, same(started));
    }
    fail = true;
    await expectLater(
      port.start(
        const ServerStartOptions(pin: null, verifyChecksums: false, mode: BrowserDisabled(), labels: _labels, pages: _pages, showToken: null),
      ),
      emitsError(same(streamError)),
    );
    await port.stop();
    final actions = observer.actions.whereType<IsolateHttpServerStartAction>().toList();
    expect(actions, hasLength(4));
    expect(actions[0].web.mode, const WebMode.disabled());
    expect(actions[1].web.mode, const WebMode.upload());
    final download = actions[2].web.mode as WebMode_Download;
    expect(download.pin, 'web-pin');
    expect(actions[0].web.inlineDownloads, isNull);
    expect(actions[2].web.inlineDownloads?['file'], 'file content'.codeUnits);
    final file = download.files['file']!;
    expect((file.id, file.fileName, file.size, file.sha256, file.preview), ('file', 'fixture.txt', BigInt.from(12), 'hash', 'preview'));
    expect(file.metadata?.modified, '2020-01-01T01:02:03.123456789Z');
    for (final action in actions.take(3)) {
      expect((action.pin, action.verifyChecksums, action.showToken), ('receive-pin', true, 'fixture-show-token'));
      expect(
        action.web.i18N,
        const WebI18n(
          waiting: 'waiting',
          enterPin: 'enterPin',
          invalidPin: 'invalidPin',
          tooManyAttempts: 'tooManyAttempts',
          rejected: 'rejected',
          uploadRejected: 'uploadRejected',
          busy: 'busy',
          files: 'files',
          fileName: 'fileName',
          size: 'size',
          dropHint: 'dropHint',
        ),
      );
      expect(action.web.pages, const WebPages(downloadHtml: 'download html', uploadHtml: 'upload html', error403Html: '403 html'));
    }
    expect((actions.last.pin, actions.last.verifyChecksums, actions.last.showToken), (null, false, null));
    expect(observer.actions.whereType<IsolateHttpServerStopAction>(), hasLength(1));
  });

  test('decisions and source grants preserve exact session and file; missing source is failed, not granted', () async {
    final observer = _Observer();
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateHttpServerPrepareUploadDecisionAction: null,
            IsolateHttpServerCancelSessionAction: null,
            IsolateHttpServerPrepareDownloadDecisionAction: null,
            IsolateHttpServerFileDownloadTargetAction: null,
            IsolateHttpServerFailFileDownloadAction: null,
          },
        ),
        serverTransportProvider.overrideWithBuilder(
          (ref) => IsolateServerTransport(
            dispatcher: () => ref.redux(parentIsolateProvider),
            openAndroidFileDescriptor: (uri) async {
              if (uri == 'content://fixture/missing') throw StateError('fixture permission error');
              expect(uri, 'content://fixture/document');
              return 42;
            },
          ),
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final port = ref.read(serverTransportProvider);
    final config = HttpServerReceiveConfig(
      sessionId: 'accepted',
      localBatchId: 'local-batch',
      senderAlias: 'fixture',
      fileNameMap: {'file': 'sub/fixture.txt'},
      destinationDirectory: 'destination',
      cacheDirectory: 'cache',
      saveToGallery: true,
      androidSdkInt: 31,
    );
    port.decideUpload('accepted', config);
    port.decideUpload('declined', null);
    port.cancelReceive('accepted');
    port.decideDownload('web-accept', accept: true);
    port.decideDownload('web-decline', accept: false);
    await port.provideDownloadFile(sessionId: 'web-normal', fileId: 'file-a', path: 'fixture.txt');
    await port.provideDownloadFile(sessionId: 'web-content', fileId: 'file-b', path: 'content://fixture/document');
    await port.provideDownloadFile(sessionId: 'web-absent', fileId: 'file-c', path: null);
    await port.provideDownloadFile(sessionId: 'web-denied', fileId: 'file-d', path: 'content://fixture/missing');

    final uploads = observer.actions.whereType<IsolateHttpServerPrepareUploadDecisionAction>().toList();
    expect(uploads.map((e) => e.sessionId), ['accepted', 'declined']);
    expect(uploads[0].config, same(config));
    expect(uploads[1].config, isNull);
    expect(observer.actions.whereType<IsolateHttpServerCancelSessionAction>().single.sessionId, 'accepted');
    expect(observer.actions.whereType<IsolateHttpServerPrepareDownloadDecisionAction>().map((e) => (e.sessionId, e.accept)), [
      ('web-accept', true),
      ('web-decline', false),
    ]);
    expect(observer.actions.whereType<IsolateHttpServerFileDownloadTargetAction>().map((e) => (e.sessionId, e.fileId, e.path, e.fileDescriptor)), [
      ('web-normal', 'file-a', 'fixture.txt', null),
      ('web-content', 'file-b', null, 42),
    ]);
    expect(observer.actions.whereType<IsolateHttpServerFailFileDownloadAction>().map((e) => (e.sessionId, e.fileId)), [
      ('web-absent', 'file-c'),
      ('web-denied', 'file-d'),
    ]);
  });
}
