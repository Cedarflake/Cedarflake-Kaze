import 'package:localsend_app/feature/transfer/application/receive_host.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_app/model/receive_here_intent.dart';

final nextReceiveFolderProvider = NotifierProvider<NextReceiveFolder, ReceiveFolderChoice?>((ref) => NextReceiveFolder());

typedef ReceiveFolderChoice = ({int revision, String? path});

/// Holds a one-shot destination only in this process. A request is not a transfer
/// until accepted, and changing the destination must not retarget an active batch.
class NextReceiveFolder extends Notifier<ReceiveFolderChoice?> implements NextReceiveDestination {
  int _revision = 0;
  String? _pendingSession;

  @override
  ReceiveFolderChoice? init() => null;

  Future<ReceiveFolderChoice> choose(String? path) async {
    final revision = ++_revision;
    final directory = path == null ? null : await existingAbsoluteDirectory(path);
    final choice = (revision: revision, path: directory);
    if (revision == _revision && directory != null) {
      _pendingSession = null;
      state = choice;
    }
    return choice;
  }

  bool isCurrent(ReceiveFolderChoice choice) => choice.revision == _revision && (choice.path == null || choice == state);

  void undo(ReceiveFolderChoice choice) {
    if (state == choice) _consume();
  }

  void _consume() {
    _pendingSession = null;
    state = null;
  }

  @override
  String? forRequest({required String sessionId, required Iterable<FileDto> files, required String? senderFingerprint}) {
    if (state == null || senderFingerprint == null || senderFingerprint.isEmpty || files.isEmpty || isMessageRequestOf(files)) return null;
    _pendingSession = sessionId;
    return state?.path;
  }

  @override
  void consumeForRequest({required String sessionId, required String directory}) {
    // Accepting or resetting an earlier offer must not cancel a newer Explorer lookup.
    if (_pendingSession == sessionId && directory == state?.path) _consume();
  }
}
