import 'package:localsend_app/feature/clipboard/application/clipboard_sync.dart';
import 'package:localsend_app/feature/selection/domain/recipient_selection.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_isolates/model/device.dart';

/// Commands for one recipient. Creation assigns a local ID. Only delivery
/// confirms receipt, even when the session has already left the workspace.
abstract interface class OutgoingSessions {
  ClipboardGrant? clipboardGrant(Device target, List<CrossFile> files);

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

/// Capture consent at the tap, then resolve the live endpoint immediately
/// before dispatch. Clipboard synchronization must not change while queued.
final class PendingRecipient {
  PendingRecipient(this._selected, OutgoingSessions sender, List<CrossFile> files) : _grant = sender.clipboardGrant(_selected, files);

  final Device _selected;
  final ClipboardGrant? _grant;

  Device? resolve(Iterable<Device> live, OutgoingSessions sender, List<CrossFile> files) {
    final target = RecipientSelection.resolveOne(_selected, live);
    return target != null && identical(sender.clipboardGrant(target, files), _grant) ? target : null;
  }
}
