import 'package:localsend_isolates/model/file_type.dart';

abstract interface class ReceiveFeedback {
  void showClipboardUnavailable();
  void showReceiveDestinationError();
  void showReceiveConfirmationFailure();
  void showInvalidReceiveSelection();
  void showQuickReceiveProgress(String sessionId);
  void showAcceptedReceiveProgress(String sessionId, {required bool inWorkspace});
  void closeReceiveOptions(String sessionId);
  void showReceiveCompletion(ReceiveCompletion completion);
}

abstract interface class SendFeedback {
  void showMissingClipboardFile();
  void showClipboardRevoked({required bool reenabled});
  void showSendWaiting(String sessionId);
  Future<String?> promptSendPin({required String sessionId, required bool showInvalidPin});
  void returnToSendHome(String sessionId);
  void showSendProgress(String sessionId, {required bool background, required void Function() onClosed});
}

/// A snapshot for a completed receive; no live session or filesystem access is
/// needed to present the result.
class ReceiveCompletion {
  final String sessionId;
  final bool inline;
  final String senderAlias;
  final int fileCount;
  final String destinationDirectory;
  final String? filePath;
  final String fileName;
  final FileType fileType;
  final bool savedToGallery;

  const ReceiveCompletion({
    required this.sessionId,
    required this.inline,
    required this.senderAlias,
    required this.fileCount,
    required this.destinationDirectory,
    required this.filePath,
    required this.fileName,
    required this.fileType,
    required this.savedToGallery,
  });
}
