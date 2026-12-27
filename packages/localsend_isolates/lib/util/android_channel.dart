// Modified by Cedarflake for Kaze: publish Android downloads after the upload succeeds.
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:uuid/uuid.dart';

const _methodChannel = MethodChannel('org.localsend.localsend_app/localsend');
const _documentsChannel = MethodChannel('org.localsend.localsend_app/localsend/documents');
const _mediaChannel = MethodChannel('org.localsend.localsend_app/localsend/media');
final _logger = Logger('AndroidSaf');

Future<({String uri, int fd, bool gallery})> createPendingMediaFile(List<String> parts, {required bool gallery}) async {
  final result = await _mediaChannel.invokeMapMethod<String, Object>('create', {'parts': parts, 'gallery': gallery});
  if (result == null) throw StateError('Android could not create the received file');
  return (uri: result['uri']! as String, fd: result['fd']! as int, gallery: result['gallery']! as bool);
}

Future<void> publishMediaFile(String uri) => _mediaChannel.invokeMethod<void>('publish', {'uri': uri});

Future<void> discardIncompleteMediaFile(String uri) => _mediaChannel.invokeMethod<void>('discardIncomplete', {'uri': uri});

/// Scans a saved file at an absolute filesystem [path]
Future<void> scanFileAndroid({required String path}) async {
  try {
    final scanned = await _methodChannel
        .invokeMethod<bool>('scanFile', {
          'path': path,
        })
        .timeout(const Duration(seconds: 30));
    if (scanned != true) {
      _logger.warning('Android media scan returned no URI for the saved file');
    }
  } on TimeoutException {
    _logger.warning('Android media scan timed out after 30 seconds for the saved file');
  } catch (e, st) {
    _logger.warning('Android media scan failed for the saved file', e, st);
  }
}

/// The in-flight descriptor opens of one upload. Each attempt has its own
/// identity, including concurrent reads of the same URI and checksum retries.
class AndroidReadRequests {
  final _pending = <String>{};
  bool _cancelled = false;

  String _begin() {
    if (_cancelled) throw StateError('Document open cancelled');
    final id = const Uuid().v4();
    _pending.add(id);
    return id;
  }

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    for (final id in _pending) {
      unawaited(_cancelOpen(id));
    }
  }

  Future<void> _cancelOpen(String id) async {
    try {
      await _methodChannel.invokeMethod<void>('cancelFileDescriptor', {'requestId': id});
    } catch (e) {
      _logger.warning('Could not cancel a pending document open', e);
    }
  }
}

/// Opens [uri] for reading and returns an owned Linux file descriptor.
///
/// The descriptor stays open after this call and must be closed by the native
/// consumer it is passed to.
Future<int> getFileDescriptorAndroid({required String uri, int? expectedSize, String? expectedModified, AndroidReadRequests? requests}) async {
  // Dispatch cancellable opens and cancels through the same FIFO. Neither
  // operation waits on the background document picker queue.
  final requestId = requests?._begin();
  final channel = requestId == null && expectedSize != null ? _documentsChannel : _methodChannel;
  try {
    final fileDescriptor = await channel.invokeMethod<int>('getFileDescriptor', {
      'uri': uri,
      'expectedSize': ?expectedSize,
      'expectedModified': ?expectedModified,
      'requestId': ?requestId,
    });
    if (fileDescriptor == null) {
      throw StateError('Android returned no file descriptor for $uri');
    }
    return fileDescriptor;
  } finally {
    requests?._pending.remove(requestId);
  }
}

/// Resolves or creates an exact direct child and returns the provider's
/// document URI. DocumentsProvider IDs need not resemble file paths.
Future<String> createDirectory({
  required String documentUri,
  required String directoryName,
}) async {
  _logger.info('Resolving a document tree directory');
  final result = await _methodChannel.invokeMethod<String>('createDirectory', {
    'documentUri': documentUri,
    'directoryName': directoryName,
  });
  if (result == null || result.isEmpty) {
    throw StateError('Android could not identify the receive directory');
  }
  return result;
}

Future<String> createMissingDirectoriesAndroid({
  required String parentUri,
  required String fileName,
  required Set<String> createdDirectories,
}) async {
  final parts = fileName.split('/');
  var directoryUri = parentUri;
  for (int i = 0; i < parts.length - 1; i++) {
    // Resolve each direct child from its real parent. A path-name cache is
    // not proof that an opaque provider ID remains the same after a change.
    directoryUri = await createDirectory(
      documentUri: directoryUri,
      directoryName: parts[i],
    );
    createdDirectories.add(parts.sublist(0, i + 1).join('/'));
  }
  return directoryUri;
}

/// Legacy absolute SD paths must be resolved from an actual persisted grant,
/// not converted into a fabricated tree URI.
Future<String> resolveExternalStorageDirectoryAndroid({
  required String volumeId,
  required String directoryPath,
  required List<String> subdirectories,
}) async {
  final result = await _methodChannel.invokeMethod<String>('resolveExternalStorageDirectory', {
    'volumeId': volumeId,
    'directoryPath': directoryPath,
    'subdirectories': subdirectories,
  });
  if (result == null || result.isEmpty) {
    throw StateError('Android could not identify the external receive directory');
  }
  return result;
}

class CreatedFileAndroid {
  /// The opaque URI of the created document.
  final String uri;

  /// Actual leaf name from the provider's verified child listing.
  final String displayName;

  /// An owned writable Linux file descriptor. It stays open after this call and
  /// must be closed by the native consumer it is passed to.
  final int fileDescriptor;

  CreatedFileAndroid({required this.uri, required this.displayName, required this.fileDescriptor});
}

/// Creates a new file inside a SAF directory (a tree or document URI)
/// and opens it for writing.
Future<CreatedFileAndroid> createFileAndroid({
  required String parentUri,
  required String fileName,
}) async {
  final result = await _methodChannel.invokeMethod<Map>('createFile', {
    'parentUri': parentUri,
    'fileName': fileName,
  });
  if (result == null) {
    throw StateError('Android could not create $fileName in $parentUri');
  }
  return CreatedFileAndroid(
    uri: result['uri'] as String,
    displayName: result['displayName'] as String? ?? fileName,
    fileDescriptor: result['fd'] as int,
  );
}

/// Opens an existing document created by [createFileAndroid] for writing and
/// discards its current content.
///
/// The descriptor stays open after this call and must be closed by the native
/// consumer it is passed to.
Future<int> openFileForWritingAndroid({required String uri}) async {
  final fileDescriptor = await _methodChannel.invokeMethod<int>('openFileForWriting', {
    'uri': uri,
  });
  if (fileDescriptor == null) {
    throw StateError('Android returned no file descriptor for $uri');
  }
  return fileDescriptor;
}
