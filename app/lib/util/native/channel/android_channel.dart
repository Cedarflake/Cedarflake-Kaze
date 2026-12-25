// Modified by Cedarflake for Kaze: source-aware Android sharing and audio selection.
import 'package:dart_mappable/dart_mappable.dart';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';

part 'android_channel.mapper.dart';

const _methodChannel = MethodChannel('org.localsend.localsend_app/localsend');
const _documentsChannel = MethodChannel('org.localsend.localsend_app/localsend/documents');
const _thumbnailChannel = MethodChannel('org.localsend.localsend_app/localsend/thumbnails');
final _logger = Logger('AndroidSaf');

/// From Android 10 and above, we need to use the Storage Access Framework (SAF) to access files due to the scoped storage.
/// SAF itself is available from Android 4.4 (API level 19).
/// We implemented our own algorithm to build encode and decode content URIs.
/// Older versions might also work but the encoded content URI is not guaranteed to work with our algorithm.
const contentUriMinSdk = 27;

Future<Uint8List?> loadContentThumbnail(Uri uri) => _thumbnailChannel.invokeMethod<Uint8List>('loadThumbnail', uri.toString());

Future<String?> pickDirectoryAndroid() => _methodChannel.invokeMethod<String>('pickDirectory');

Future<List<FileInfo>> readDirectoryAndroid(String tree) async =>
    _readFiles((await _documentsChannel.invokeListMethod<Object?>('readDirectory', tree))!);

Future<String?> pickDirectoryPathAndroid() async {
  final result = await _methodChannel.invokeMethod<String>('pickDirectoryPath');
  return result;
}

Future<List<String>?> pickFilesAndroid({String mimeType = '*/*'}) => _methodChannel.invokeListMethod<String>('pickFiles', {'mimeType': mimeType});

enum VisualMedia { albums, images, videos }

Future<List<String>?> pickVisualMediaAndroid(VisualMedia source) => _methodChannel.invokeListMethod<String>('pickVisualMedia', source.name);

Future<List<FileInfo>> readFilesAndroid(List<String> uris) async =>
    _readFiles((await _documentsChannel.invokeListMethod<Object?>('readFiles', uris))!);

List<FileInfo> _readFiles(List<Object?> data) => data.map((e) => FileInfoMapper.fromJson((e as Map).cast<String, dynamic>())).toList();

/// System Downloads collection on Android 10+, shared directory on older Android.
Future<String?> getDownloadsDirectoryAndroid() async {
  try {
    return await _methodChannel.invokeMethod<String>('getDownloadsDirectory');
  } catch (e) {
    _logger.warning('Could not get downloads directory', e);
    return null;
  }
}

Future<void> openDownloadsAndroid() => _methodChannel.invokeMethod<void>('openDownloads');

Future<bool> getSystemAnimationsStatusAndroid() async {
  return await _methodChannel.invokeMethod('isAnimationsEnabled') ?? true;
}

/// Requests the "Nearby devices" permission gating local network access on Android 17+.
/// Returns true when granted or when running on an older Android version.
Future<bool> requestLocalNetworkPermissionAndroid() async {
  try {
    return await _methodChannel.invokeMethod<bool>('requestLocalNetworkPermission') ?? false;
  } catch (e) {
    _logger.warning('Could not request local network permission', e);
    return false;
  }
}

Future<void> openContentUri({
  required String uri,
}) async {
  _logger.info('Opening content URI: $uri');
  await _methodChannel.invokeMethod('openContentUri', {
    'uri': uri,
  });
}

sealed class AndroidShareEvent {}

enum AndroidShareSignal implements AndroidShareEvent { reading, home }

class AndroidShare implements AndroidShareEvent {
  static Future<bool> hasPending() async => await _methodChannel.invokeMethod<bool>('hasPendingShare') ?? false;

  final String? text;
  final List<FileInfo> files;
  final int skipped;

  AndroidShare.fromMap(Map<Object?, Object?> data)
    : text = data['text'] as String?,
      files = _readFiles(data['files'] as List<Object?>),
      skipped = data['skipped'] as int;

  /// A read starts before Android resolves the URIs. Keep start and completion
  /// on the same stream so asyncMap processes successive shares in order.
  static Stream<AndroidShareEvent> listen() {
    return const EventChannel('org.localsend.localsend_app/localsend/shares').receiveBroadcastStream().map(
      (data) => switch (data) {
        'reading' => AndroidShareSignal.reading,
        'home' => AndroidShareSignal.home,
        _ => AndroidShare.fromMap(data as Map<Object?, Object?>),
      },
    );
  }

  /// Prevent a user-leave event from discarding URIs once a send is committed.
  static Future<bool> beginSend() async {
    try {
      return await _methodChannel.invokeMethod<bool>('beginShareSend') ?? true;
    } on Exception catch (e) {
      _logger.warning('Could not reserve the share host for sending', e);
      return false;
    }
  }

  static Future<void> endSend() async {
    try {
      await _methodChannel.invokeMethod<void>('endShareSend');
    } on Exception catch (e) {
      _logger.warning('Could not release the share host', e);
    }
  }

  /// Move the current share host into the ordinary Kaze workspace.
  static Future<bool> promoteToHome() async {
    try {
      await _methodChannel.invokeMethod<void>('promoteFromShare');
      return true;
    } on Exception catch (e) {
      _logger.warning('Could not promote the share task', e);
      return false;
    }
  }

  /// Background an ongoing transfer without destroying its Activity or URI grants.
  static Future<void> backgroundTransfer() async {
    try {
      await _methodChannel.invokeMethod<void>('backgroundTransfer');
    } on Exception catch (e) {
      _logger.warning('Could not background the transfer', e);
    }
  }

  /// Keep the outgoing window transparent until Android has hidden the task.
  static Future<void> returnToSource() async {
    try {
      await _methodChannel.invokeMethod<void>('returnFromShare');
    } on PlatformException catch (e) {
      _logger.warning('Could not return to the sharing app', e);
    }
  }
}

Future<void> openGallery() async {
  _logger.info('Opening gallery');
  await _methodChannel.invokeMethod('openGallery');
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
