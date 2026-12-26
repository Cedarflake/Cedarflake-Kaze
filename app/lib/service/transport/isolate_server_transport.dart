import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/rust/api/server.dart' show WebI18n, WebMode, WebPages, WebParams;
import 'package:localsend_isolates/util/android_channel.dart' as android;
import 'package:localsend_isolates/util/rust.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _logger = Logger('WebDownloadController');

class IsolateServerTransport implements ServerTransport {
  IsolateServerTransport({required this._dispatcher, required this._openAndroidFileDescriptor});

  final Dispatcher<IsolateController, ParentIsolateState> Function() _dispatcher;
  final Future<int> Function(String uri) _openAndroidFileDescriptor;

  factory IsolateServerTransport.native({required Dispatcher<IsolateController, ParentIsolateState> Function() dispatcher}) => IsolateServerTransport(
    dispatcher: dispatcher,
    openAndroidFileDescriptor: (uri) => android.getFileDescriptorAndroid(uri: uri),
  );

  @override
  Stream<HttpServerEvent> start(ServerStartOptions options) {
    final labels = options.labels;
    final pages = options.pages;
    return _dispatcher().dispatchTakeResult(
      IsolateHttpServerStartAction(
        pin: options.pin,
        verifyChecksums: options.verifyChecksums,
        web: WebParams(
          mode: switch (options.mode) {
            BrowserDisabled() => const WebMode.disabled(),
            BrowserUpload() => const WebMode.upload(),
            BrowserDownload(:final files, :final pin) => WebMode.download(
              files: {for (final entry in files.entries) entry.key: entry.value.toRust()},
              pin: pin,
            ),
          },
          inlineDownloads: switch (options.mode) {
            BrowserDownload(:final inlineFiles) when inlineFiles.isNotEmpty => inlineFiles,
            _ => null,
          },
          i18N: WebI18n(
            waiting: labels.waiting,
            enterPin: labels.enterPin,
            invalidPin: labels.invalidPin,
            tooManyAttempts: labels.tooManyAttempts,
            rejected: labels.rejected,
            uploadRejected: labels.uploadRejected,
            busy: labels.busy,
            files: labels.files,
            fileName: labels.fileName,
            size: labels.size,
            dropHint: labels.dropHint,
          ),
          pages: WebPages(downloadHtml: pages.downloadHtml, uploadHtml: pages.uploadHtml, error403Html: pages.error403Html),
        ),
        showToken: options.showToken,
      ),
    );
  }

  @override
  Future<void> stop() async {
    await _dispatcher().dispatchAsync(IsolateHttpServerStopAction());
  }

  @override
  void decideUpload(String sessionId, HttpServerReceiveConfig? config) =>
      _dispatcher().dispatch(IsolateHttpServerPrepareUploadDecisionAction(sessionId: sessionId, config: config));

  @override
  void cancelReceive(String sessionId) => _dispatcher().dispatch(IsolateHttpServerCancelSessionAction(sessionId: sessionId));

  @override
  void decideDownload(String sessionId, {required bool accept}) =>
      _dispatcher().dispatch(IsolateHttpServerPrepareDownloadDecisionAction(sessionId: sessionId, accept: accept));

  @override
  Future<void> provideDownloadFile({required String sessionId, required String fileId, required String? path}) async {
    final String? filePath;
    final int? fileDescriptor;
    try {
      if (path == null) throw StateError('No path for web download file $fileId');
      if (path.startsWith('content://')) {
        filePath = null;
        fileDescriptor = await _openAndroidFileDescriptor(path);
      } else {
        filePath = path;
        fileDescriptor = null;
      }
    } catch (e, st) {
      _logger.severe('Failed to resolve source for web download file $fileId', e, st);
      // Unblock the request only for this exact session and file.
      _dispatcher().dispatch(IsolateHttpServerFailFileDownloadAction(sessionId: sessionId, fileId: fileId));
      return;
    }
    _dispatcher().dispatch(
      IsolateHttpServerFileDownloadTargetAction(sessionId: sessionId, fileId: fileId, path: filePath, fileDescriptor: fileDescriptor),
    );
  }
}
