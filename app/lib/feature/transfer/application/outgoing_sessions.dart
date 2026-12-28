import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_isolates/model/device.dart';

/// Commands for one recipient. Creation assigns a local ID. Only delivery
/// confirms receipt, even when the session has already left the workspace.
abstract interface class OutgoingSessions {
  bool syncsClipboard(Device target, List<CrossFile> files);

  Future<void> startSession({
    required Device target,
    required List<CrossFile> files,
    required bool background,
    void Function(String sessionId)? onSessionCreated,
    void Function(String sessionId)? onDelivered,
  });

  /// Pass the file that displayed the action, including its attempt identity.
  Future<void> retryFile({required String sessionId, required SendingFile file});
}
