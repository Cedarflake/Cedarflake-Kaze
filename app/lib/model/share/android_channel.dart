import 'package:dart_mappable/dart_mappable.dart';

// Keep the existing mapper and basename; the mapper itself is unmodified.
part 'android_channel.mapper.dart';

List<FileInfo> decodeAndroidFileInfos(List<Object?> data) => data.map((e) => FileInfoMapper.fromJson((e as Map).cast<String, dynamic>())).toList();

sealed class AndroidShareEvent {}

enum AndroidShareSignal implements AndroidShareEvent { reading, home }

/// Platform-channel contents as pure Dart values. The native adapter retains
/// the original SAF URIs and metadata; these values do not grant permissions.
class AndroidSharePayload implements AndroidShareEvent {
  final String? text;
  final List<FileInfo> files;
  final int skipped;

  AndroidSharePayload.fromMap(Map<Object?, Object?> data)
    : text = data['text'] as String?,
      files = decodeAndroidFileInfos(data['files'] as List<Object?>),
      skipped = data['skipped'] as int;
}

@MappableClass()
class FileInfo with FileInfoMappable {
  final String name;
  final int size;
  final String uri;

  /// RFC 3339 in UTC. Null when the document provider does not know it.
  final String? lastModified;

  FileInfo({
    required this.name,
    required this.size,
    required this.uri,
    required this.lastModified,
  });
}
