import 'package:localsend_isolates/model/file_type.dart';
import 'package:path/path.dart' as p;

/// These checks control automatic actions. They do not change the file bytes
/// or take the place of the storage layer's destination and ownership checks.
abstract final class ReceivedContent {
  static final _formatting = RegExp(r'[\x00-\x1f\x7f-\x9f\u061c\u200e\u200f\u2028-\u202e\u2066-\u2069]');
  static final _separator = RegExp(r'[/\\]');

  static String displayName(String name) => name.replaceAll(_formatting, '\uFFFD');

  /// Show the published leaf after a collision, keeping the sender's relative
  /// folder. Provider handles do not describe a filename.
  static String publishedName(String requested, String? path) {
    if (path == null) return requested;
    final String leaf;
    if (p.posix.isAbsolute(path)) {
      leaf = p.posix.basename(path);
    } else if (p.windows.isAbsolute(path)) {
      leaf = p.windows.basename(path);
    } else {
      return requested;
    }
    return requested.substring(0, requested.lastIndexOf('/') + 1) + leaf;
  }

  static Uri? webLink(String? message) {
    final text = message?.trim();
    if (text == null || _formatting.hasMatch(text) || text.contains(RegExp(r'[\s\\]'))) return null;
    final uri = Uri.tryParse(text);
    if (uri == null || !{'http', 'https'}.contains(uri.scheme) || uri.host.isEmpty || uri.userInfo.isNotEmpty) return null;
    return uri;
  }

  // Only these data formats are offered to the system viewer directly. Unknown
  // formats remain transferable and can be located in the file manager.
  static const _documents = {
    '.txt',
    '.md',
    '.csv',
    '.json',
    '.pdf',
    '.rtf',
    '.doc',
    '.docx',
    '.odt',
    '.xls',
    '.xlsx',
    '.ods',
    '.ppt',
    '.pptx',
    '.odp',
    '.jpg',
    '.jpeg',
    '.jpe',
    '.png',
    '.webp',
    '.gif',
    '.bmp',
    '.avif',
    '.heic',
    '.heif',
    '.dng',
    '.tif',
    '.tiff',
    '.mp4',
    '.m4v',
    '.mov',
    '.avi',
    '.mkv',
    '.webm',
    '.mpg',
    '.mpeg',
    '.3gp',
    '.wmv',
    '.mp3',
    '.flac',
    '.wav',
    '.aac',
    '.m4a',
    '.opus',
    '.ogg',
    '.aiff',
    '.wma',
    '.amr',
  };

  static const _bundles = {'.app', '.bundle', '.plugin', '.workflow', '.action', '.prefpane'};
  static const _storageOnly = {'.zip', '.7z', '.rar', '.tar', '.gz', '.xz', '.bz2', '.bin'};

  static bool needsReview(String name, FileType type) {
    if (type == FileType.apk || _formatting.hasMatch(name)) return true;
    final parts = name.split(_separator);
    if (parts.any((part) => part.startsWith('.') || _bundles.contains(p.posix.extension(part).toLowerCase()))) return true;
    final suffix = p.posix.extension(parts.last).toLowerCase();
    return !_documents.contains(suffix) && !_storageOnly.contains(suffix);
  }

  static bool canOpen(String name, String path, FileType type) {
    if (needsReview(name, type)) return false;
    final suffix = p.posix.extension(name).toLowerCase();
    if (!_documents.contains(suffix)) return false;
    // Content URIs are opaque handles returned by the local document provider.
    if (path.startsWith('content://')) return true;
    return !_formatting.hasMatch(path) && p.posix.extension(path).toLowerCase() == suffix;
  }
}
