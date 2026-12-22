import 'dart:io';

import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';

const receiveHereFlag = '--receive-here';

final nextReceiveFolderProvider = NotifierProvider<NextReceiveFolder, String?>((ref) => NextReceiveFolder());

/// Holds a one-shot destination only in this process. A request is not a transfer
/// until accepted, and changing the destination must not retarget an active batch.
class NextReceiveFolder extends Notifier<String?> {
  String? _pendingSession;

  @override
  String? init() => null;

  Future<bool> choose(String path) async {
    if (!p.isAbsolute(path) || !await Directory(path).exists()) return false;
    _pendingSession = null;
    state = p.normalize(path).replaceAll('\\', '/');
    return true;
  }

  void clear() {
    _pendingSession = null;
    state = null;
  }

  String? forRequest({required String sessionId, required Iterable<FileDto> files, required String? senderFingerprint}) {
    if (state == null || senderFingerprint == null || senderFingerprint.isEmpty || files.isEmpty || isMessageRequestOf(files)) return null;
    _pendingSession = sessionId;
    return state;
  }

  void accepted({required String sessionId, required String directory}) {
    if (_pendingSession == sessionId && directory == state) clear();
  }
}
