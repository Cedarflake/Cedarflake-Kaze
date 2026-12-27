// Modified by Cedarflake for Kaze: sanitize every peer-supplied name component.
import 'dart:io';

import 'package:localsend_isolates/rust/api/filename.dart' as rust_filename;
import 'package:path/path.dart' as p;

/// A peer must never be able to name a private receive work directory.
const receiveStagingPrefix = '.kaze-receive-';

/// Turns the peer-supplied [fileName] into a relative name that stays inside
/// the destination directory.
///
/// Protocol v2 lets a name carry directory components, for folder transfers.
/// The peer chooses them, so they get the same treatment as the base name:
/// `..` and absolute names are refused outright rather than rewritten, since a
/// name that tries to leave the destination is not a name to guess at, and
/// every remaining component is sanitized. Without that, only the base name
/// was checked and a directory could still be named `con`, end in a dot or
/// carry control characters.
///
/// Throws `'Path traversal detected'` when the name tries to leave the
/// destination.
List<String> sanitizeRelativeName(String fileName) {
  final parts = p.split(fileName);

  final components = <String>[];
  for (final part in parts) {
    // `p.split` keeps the root of an absolute name ('/', 'C:\\', ...) as the
    // first component, so this catches absolute names as well.
    if (part == '..' || p.rootPrefix(part).isNotEmpty) {
      throw 'Path traversal detected';
    }
    // A '.' component (and the empty ones `p.split` can produce) addresses the
    // directory it is in, so it simply drops out.
    if (part == '.' || part.isEmpty) {
      continue;
    }
    // Dot/space aliases are interpreted specially by Windows/FAT and some
    // document providers. Reject ambiguous parent segments on every platform.
    if (RegExp(r'^[. ]+$').hasMatch(part)) throw 'Path traversal detected';
    final component = rust_filename.sanitizeFileName(name: part);
    if (component.isEmpty ||
        component == '.' ||
        component == '..' ||
        p.rootPrefix(component).isNotEmpty ||
        component.contains('/') ||
        component.contains(r'\') ||
        component.toLowerCase().startsWith(receiveStagingPrefix)) {
      throw 'Path traversal detected';
    }
    if (Platform.isWindows) {
      final stem = component.split('.').first.trimRight().toUpperCase();
      if (component.contains(':') ||
          component.endsWith('.') ||
          component.endsWith(' ') ||
          RegExp(r'^(CON|PRN|AUX|NUL|CONIN\$|CONOUT\$|COM[1-9¹²³]|LPT[1-9¹²³])$').hasMatch(stem)) {
        throw 'Path traversal detected';
      }
    }
    components.add(component);
  }

  // Everything collapsed, e.g. the name was empty or just '.'.
  if (components.isEmpty) {
    components.add(rust_filename.sanitizeFileName(name: ''));
  }

  return components;
}
