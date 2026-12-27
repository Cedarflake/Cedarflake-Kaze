import 'package:localsend_app/feature/transfer/receive_prompt.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Application-visible effects, not transfer rules. The composition root
/// binds a presentation implementation; test containers can bind a fake.
/// Session owners retain all decisions and identity checks.
abstract interface class TransferPresentation {
  void showClipboardUnavailable();
  void showMissingClipboardFile();
  void showClipboardRevoked();
  void showReceiveDestinationError();
  void showReceiveConfirmationFailure();
  void showInvalidReceiveSelection();
  void showQuickReceiveProgress(String sessionId);

  /// Returns false if the receive decision could not be presented.
  bool showReceivePrompt(ViewProvider<ReceivePageVm> prompt, {required bool inWorkspace});

  /// WebRTC currently uses the standalone receive surface.
  void showStandaloneReceivePrompt(ViewProvider<ReceivePageVm> prompt);
  void showAcceptedReceiveProgress(String sessionId, {required bool inWorkspace});
  void closeReceiveOptions(String sessionId);
  void showReceiveCompletion(ReceiveCompletion completion);

  void showSendWaiting(String sessionId);
  Future<String?> promptSendPin({required String sessionId, required bool showInvalidPin});
  void returnToSendHome(String sessionId);
  void showSendProgress(String sessionId, {required bool background, required void Function() onClosed});

  void selectSendWorkspace();
  void showNextReceiveFolder(String selected, {required void Function() onCancel});
  void showInvalidReceiveFolder();
  Future<bool> withSelectionLoading(Future<bool> Function() work);
}

final transferPresentationProvider = Provider<TransferPresentation>(
  (_) => throw StateError('TransferPresentation must be bound at the composition root'),
);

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
