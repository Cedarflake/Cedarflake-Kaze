import 'package:localsend_app/model/cross_file.dart';

/// References retained by the application draft and send-session owners.
/// A path may be retained by several sessions. This is the ownership input
/// for cache-maintenance policy; it is not proof that a native writer has
/// retired. The existing legacy cleanup policy remains unchanged until its
/// separate durability/active-source audit.
class SourceReferences {
  final Map<String, Set<String>> _sessions = {};
  Set<String> _draft = const {};
  Set<String> _sharedDraft = const {};

  void replaceDraft(Iterable<CrossFile> files) => _draft = _paths(files);
  void replaceSharedDraft(Iterable<CrossFile> files) => _sharedDraft = _paths(files);
  void retainSession(String sessionId, Iterable<CrossFile> files) => _sessions[sessionId] = _paths(files);
  void releaseSession(String sessionId) => _sessions.remove(sessionId);

  Set<String> get retainedPaths => Set.unmodifiable({..._draft, ..._sharedDraft, ..._sessions.values.expand((paths) => paths)});

  Set<String> _paths(Iterable<CrossFile> files) => Set.unmodifiable(files.map((file) => file.path).whereType<String>());
}
