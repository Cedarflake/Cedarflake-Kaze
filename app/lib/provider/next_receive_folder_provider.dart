import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_app/model/receive_here_intent.dart';

final nextReceiveFolderProvider = NotifierProvider<NextReceiveFolder, String?>((ref) => NextReceiveFolder());

typedef ReceiveFolderChoice = ({int revision, String? path});

/// Holds a one-shot destination only in this process. A request is not a transfer
/// until accepted, and changing the destination must not retarget an active batch.
class NextReceiveFolder extends Notifier<String?> {
  int _revision = 0;
  String? _pendingSession;

  @override
  String? init() => null;

  Future<ReceiveFolderChoice> choose(String? path) async {
    final revision = ++_revision;
    final directory = path == null ? null : await existingAbsoluteDirectory(path);
    if (revision == _revision && directory != null) {
      _pendingSession = null;
      state = directory;
    }
    return (revision: revision, path: directory);
  }

  bool isCurrent(ReceiveFolderChoice choice) => choice.revision == _revision && (choice.path == null || choice.path == state);

  void clear() {
    _revision++;
    _consume();
  }

  void _consume() {
    _pendingSession = null;
    state = null;
  }

  String? forRequest({required String sessionId, required Iterable<FileDto> files, required String? senderFingerprint}) {
    if (state == null || senderFingerprint == null || senderFingerprint.isEmpty || files.isEmpty || isMessageRequestOf(files)) return null;
    _pendingSession = sessionId;
    return state;
  }

  void accepted({required String sessionId, required String directory}) {
    // Accepting an earlier offer leaves a later Explorer lookup in flight.
    if (_pendingSession == sessionId && directory == state) _consume();
  }
}
