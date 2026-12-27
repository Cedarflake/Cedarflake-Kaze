import 'dart:typed_data';

import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/server_events.dart';

sealed class BrowserMode {
  const BrowserMode();
}

class BrowserDisabled extends BrowserMode {
  const BrowserDisabled();
}

class BrowserUpload extends BrowserMode {
  const BrowserUpload();
}

class BrowserDownload extends BrowserMode {
  BrowserDownload({required Map<String, FileDto> files, required this.pin, Map<String, List<int>> inlineFiles = const {}})
    : files = Map.unmodifiable(files),
      inlineFiles = Map.unmodifiable({
        for (final entry in inlineFiles.entries) entry.key: Uint8List.fromList(entry.value).asUnmodifiableView(),
      });
  final Map<String, FileDto> files;
  final Map<String, Uint8List> inlineFiles;
  final String? pin;
}

/// The host may supply custom HTML without binding it to the native bridge.
class WebPageOverrides {
  const WebPageOverrides({this.downloadHtml, this.uploadHtml, this.error403Html});
  final String? downloadHtml;
  final String? uploadHtml;
  final String? error403Html;
}

class WebLabels {
  const WebLabels({
    required this.waiting,
    required this.enterPin,
    required this.invalidPin,
    required this.tooManyAttempts,
    required this.rejected,
    required this.uploadRejected,
    required this.busy,
    required this.files,
    required this.fileName,
    required this.size,
    required this.dropHint,
  });
  final String waiting;
  final String enterPin;
  final String invalidPin;
  final String tooManyAttempts;
  final String rejected;
  final String uploadRejected;
  final String busy;
  final String files;
  final String fileName;
  final String size;
  final String dropHint;
}

class ServerStartOptions {
  const ServerStartOptions({
    required this.pin,
    required this.verifyChecksums,
    required this.mode,
    required this.labels,
    required this.pages,
    required this.showToken,
  });
  final String? pin;
  final bool verifyChecksums;
  final BrowserMode mode;
  final WebLabels labels;
  final WebPageOverrides pages;
  final String? showToken;
}

/// Explicit server transport commands and observations. The app owns the
/// accepted session, settings and decisions. No raw responder, FFI DTO or
/// platform file descriptor crosses this port.
abstract interface class ServerTransport {
  Stream<HttpServerEvent> start(ServerStartOptions options);
  Future<void> stop();
  void decideUpload(String sessionId, HttpServerReceiveConfig? config);
  void cancelReceive(String sessionId);
  void decideDownload(String sessionId, {required bool accept});
  Future<void> provideDownloadFile({required String sessionId, required String fileId, required String? path});
}
