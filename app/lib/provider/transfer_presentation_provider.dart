import 'package:localsend_app/feature/transfer/application/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/application/transfer_feedback.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Application-visible effects, not transfer rules. The composition root
/// binds a presentation implementation; test containers can bind a fake.
/// Session owners retain all decisions and identity checks.
abstract interface class TransferPresentation implements SendFeedback, ReceiveFeedback {
  /// Returns false if the receive decision could not be presented.
  bool showReceivePrompt(ViewProvider<ReceivePageVm> prompt, {required bool inWorkspace});

  /// WebRTC currently uses the standalone receive surface.
  void showStandaloneReceivePrompt(ViewProvider<ReceivePageVm> prompt);

  void selectSendWorkspace();
  void showNextReceiveFolder(String selected, {required void Function() onCancel});
  void showInvalidReceiveFolder();
  void showSelectionFeedback(PickerFeedback feedback);
  Future<PickerFeedback?> withSelectionLoading(Future<PickerFeedback?> Function() work);
}

final transferPresentationProvider = Provider<TransferPresentation>(
  (_) => throw StateError('TransferPresentation must be bound at the composition root'),
);
