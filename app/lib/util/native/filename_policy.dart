import 'package:localsend_isolates/rust/api/filename.dart' as rust;

/// Use the protocol's actual filename validator; dialogs must not reimplement
/// the platform rules or depend on generated native bindings.
bool isAllowedFilename(String name) => rust.isValidFileName(name: name);
