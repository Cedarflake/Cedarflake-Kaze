import 'dart:typed_data';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

part 'cross_file.mapper.dart';

/// Common file model to avoid any third party libraries in the core logic.
/// This model is used during the file selection phase.
@MappableClass()
class CrossFile with CrossFileMappable {
  final String name;
  final FileType fileType;
  final int size;
  final Uint8List? thumbnail;
  final AssetEntity? asset; // for thumbnails
  final String? path;
  final List<int>? bytes; // if type message, then UTF-8 encoded
  /// Set only by the clipboard picker, never inferred from the path or name.
  final bool fromClipboard;

  /// Local filesystem identity, kept out of transfer offers and history.
  final String? clipboardIdentity;

  /// Local timestamp of a materialized stream. The peer still gets the document timestamp.
  final int? cachedModifiedMs;
  final String? lastModified; // RFC 3339; a string because DateTime would truncate to microseconds
  final String? lastAccessed; // RFC 3339

  const CrossFile({
    required this.name,
    required this.fileType,
    required this.size,
    required this.thumbnail,
    required this.asset,
    required this.path,
    required this.bytes,
    this.fromClipboard = false,
    this.clipboardIdentity,
    this.cachedModifiedMs,
    required this.lastModified,
    required this.lastAccessed,
  });

  /// Custom toString() to avoid printing the bytes.
  @override
  String toString() {
    return 'CrossFile(name: $name, fileType: $fileType, size: $size, thumbnail: ${thumbnail != null ? thumbnail!.length : 'null'}, asset: $asset, path: $path, bytes: ${bytes != null ? bytes!.length : 'null'})';
  }
}

extension CompareFile on CrossFile {
  bool isSameFile({required CrossFile otherFile}) {
    if (asset != null && otherFile.asset != null) return asset!.id == otherFile.asset!.id;
    return path != null && path == otherFile.path;
  }
}
