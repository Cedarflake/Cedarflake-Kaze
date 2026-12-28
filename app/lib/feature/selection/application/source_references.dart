import 'package:localsend_app/model/cross_file.dart';

/// References retained by the application draft and send-session owners.
/// Dropping a reference does not grant permission to delete the underlying file.
class SourceReferences {
  SourceReferences({this.onRelease});
  final void Function()? onRelease;

  final Map<String, Set<String>> _sessions = {};
  Set<String> _draft = const {};
  Set<String> _sharedDraft = const {};

  void replaceDraft(Iterable<CrossFile> files) {
    final previous = _draft;
    _draft = _paths(files);
    if (!_draft.containsAll(previous)) onRelease?.call();
  }

  void replaceSharedDraft(Iterable<CrossFile> files) {
    final previous = _sharedDraft;
    _sharedDraft = _paths(files);
    if (!_sharedDraft.containsAll(previous)) onRelease?.call();
  }

  void retainSession(String sessionId, Iterable<CrossFile> files) => _sessions[sessionId] = _paths(files);
  void releaseSession(String sessionId) {
    if (_sessions.remove(sessionId)?.isNotEmpty == true) onRelease?.call();
  }

  Set<String> get retainedPaths => Set.unmodifiable({..._draft, ..._sharedDraft, ..._sessions.values.expand((paths) => paths)});

  Set<String> _paths(Iterable<CrossFile> files) => Set.unmodifiable(files.map((file) => file.path).whereType<String>());
}
