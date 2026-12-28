import 'package:localsend_isolates/model/dto/file_dto.dart';

/// A request may claim only the folder intent it observed during preparation.
abstract interface class NextReceiveDestination {
  String? forRequest({required String sessionId, required Iterable<FileDto> files, required String? senderFingerprint});
  void consumeForRequest({required String sessionId, required String directory});
}

/// Host capabilities are bound at the listener edge. Web uploads never
/// present an inline workspace, regardless of the host.
class ReceiveHost {
  const ReceiveHost({
    required this.usesWorkspace,
    required this.galleryAvailable,
    required this.androidSdkInt,
    required this.cacheDirectory,
    required this.defaultDirectory,
    this.revealWindow,
    this.requestLegacyStorage,
  });

  final bool Function() usesWorkspace;
  final bool Function() galleryAvailable;
  final int? Function() androidSdkInt;
  final Future<String> Function() cacheDirectory;
  final Future<String> Function() defaultDirectory;
  final Future<void> Function()? revealWindow;
  final Future<void> Function()? requestLegacyStorage;
}
