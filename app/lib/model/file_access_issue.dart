import 'dart:io' show FileSystemException, OSError, Platform;

/// Native pickers and receive workers can report the same failure as an OS
/// error, a Dart exception or a localized Rust diagnostic.
enum FileAccessIssue {
  storage,
  permission,
  missing;

  static final _nativeCode = RegExp(r'(?:\(os error |\berrno\s*=\s*)(\d+)\)?\s*$', caseSensitive: false);

  static FileAccessIssue? identify(Object? error, {bool? windows}) {
    final osError = switch (error) {
      FileSystemException() => error.osError,
      OSError() => error,
      _ => null,
    };
    final message = osError?.message ?? (error is FileSystemException ? error.message : error?.toString() ?? '');
    final text = message.split('\nReceive work retained at:').first.toLowerCase();
    final code = osError?.errorCode ?? int.tryParse(_nativeCode.firstMatch(text)?.group(1) ?? '');
    if (code != null) {
      // Unix errno values overlap with unrelated Win32 error codes.
      final issue = switch ((windows ?? Platform.isWindows, code)) {
        (true, 39 || 112) || (false, 28) => storage,
        (true, 5 || 19) || (false, 1 || 13 || 30) => permission,
        (true, 3) || (_, 2) => missing,
        _ => null,
      };
      if (issue != null) return issue;
    }
    if (text.contains('no space left') || text.contains('disk full') || text.contains('enospc')) return storage;
    if (text.contains('permission denied') ||
        text.contains('access is denied') ||
        text.contains('read-only file system') ||
        text.contains('permission denial:') ||
        text.contains('receive directory is no longer granted') ||
        text.startsWith('platformexception(permission_denied,')) {
      return permission;
    }
    if (text.contains('no such file') ||
        text.contains('file not found') ||
        text.contains('path not found') ||
        text.contains('clipboard source unavailable or changed')) {
      return missing;
    }
    return null;
  }
}
