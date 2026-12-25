// Modified by Cedarflake for Kaze: stream to Android's public media collections.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart' show PlatformException;
import 'package:gal/gal.dart';
import 'package:localsend_isolates/rust/api/filename.dart' as rust_filename;
import 'package:localsend_isolates/util/android_channel.dart' as android_channel;
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:localsend_isolates/util/future_queue.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;

final _logger = Logger('FileSaver');

// A peer must never be able to name a private receive work directory.
const _stagingPrefix = '.kaze-receive-';

/// Where an incoming file should be written to.
/// The actual writing is done by the Rust server which receives either a
/// plain file [path] or a writable [fileDescriptor] (Android SAF).
class FileSaveTarget {
  /// The path to write the file to. `null` when [fileDescriptor] is used.
  final String? path;

  /// A writable file descriptor (Android SAF). `null` when [path] is used.
  final int? fileDescriptor;

  /// The path or content URI of the destination, used for the history
  /// and to locate the file after it has been written.
  final String displayPath;

  /// Null for plain paths and SAF. Pending MediaStore rows are published after verification.
  final bool? mediaStoreGallery;

  // Only newly created, app-owned work paths or pending MediaStore entries
  // are eligible for cleanup. A remote filename is never a deletion target.
  final String? _stagingDirectory;
  final bool _ownsPendingMedia;

  FileSaveTarget({
    required this.path,
    required this.fileDescriptor,
    required this.displayPath,
    this.mediaStoreGallery,
  }) : _stagingDirectory = null,
       _ownsPendingMedia = false;

  FileSaveTarget._staged(
    this._stagingDirectory, {
    required String stagedPath,
    required String destinationPath,
  }) : path = stagedPath,
       displayPath = destinationPath,
       fileDescriptor = null,
       mediaStoreGallery = null,
       _ownsPendingMedia = false;

  FileSaveTarget._pendingMedia({
    required String uri,
    required int fd,
    required bool gallery,
  }) : path = null,
       displayPath = uri,
       fileDescriptor = fd,
       mediaStoreGallery = gallery,
       _stagingDirectory = null,
       _ownsPendingMedia = true;

  /// Where a verified but unpublished copy can be recovered from.
  String? get recoverablePath {
    if (_stagingDirectory != null) {
      try {
        _requireStagedFile(this);
        return path;
      } on Object {
        return null;
      }
    }
    return _ownsPendingMedia ? displayPath : null;
  }
}

/// Serializes attempts at one file, and retires their destination only after
/// the last writer has released it. A session can end during any of these steps.
class FileSaveQueue extends FutureQueue {
  FileSaveQueue({required super.onError});

  FileSaveTarget? _target;
  Future<void>? _retirement;

  Future<FileSaveTarget> prepare(Future<FileSaveTarget> Function() create) async {
    final previous = _target;
    final target = previous == null ? await create() : await reopenFileSaveTarget(previous);
    _target = target;
    return target;
  }

  // The verified copy must survive even if publishing it subsequently fails.
  void markWritten() => _target = null;

  /// Discards a failed attempt that will not be retried. Called only from its
  /// queued action after the Rust writer has finished (including on error).
  Future<void> discardIncomplete() async {
    final target = _target;
    _target = null;
    if (target == null) return;

    if (target._ownsPendingMedia) {
      await android_channel.discardIncompleteMediaFile(target.displayPath);
    } else if (target._stagingDirectory != null) {
      _discardStagedFile(target);
    }
    // SAF providers are allowed to return an existing document from createFile.
    // Without proof of new-document ownership we must not delete its URI.
  }

  /// Completes after the current attempt and its cleanup have finished.
  /// Cleanup errors go through the queue's onError callback.
  Future<void> retire() {
    final previous = _retirement;
    if (previous != null) return previous;
    final retired = Completer<void>();
    _retirement = retired.future;
    // The session is over, so unstarted retry attempts no longer need targets.
    clear();
    add(() async {
      try {
        await discardIncomplete();
      } finally {
        retired.complete();
      }
    });
    return retired.future;
  }
}

/// Prepares the destination for an incoming file with [fileName].
///
/// When [saveToGallery] is true, the file is first written to the
/// [cacheDirectory]; call [saveCachedFileToGallery] after the file has been
/// written.
///
/// On Android, destinations that cannot be written directly (SAF content URIs
/// and SD cards) are created via the Storage Access Framework and a writable
/// file descriptor is returned instead of a path.
Future<FileSaveTarget> prepareFileSaveTarget({
  required String destinationDirectory,
  required String cacheDirectory,
  required String fileName,
  required bool saveToGallery,
  required Set<String> createdDirectories,
  int? androidSdkInt,
}) async {
  if (ContentUriHelper.isDownloadsCollection(destinationDirectory)) {
    final parts = sanitizeRelativeName(fileName);
    Future<FileSaveTarget> create(bool gallery) async {
      final entry = await android_channel.createPendingMediaFile(parts, gallery: gallery);
      return FileSaveTarget._pendingMedia(uri: entry.uri, fd: entry.fd, gallery: entry.gallery);
    }

    if (saveToGallery) {
      try {
        return await create(true);
      } on PlatformException {
        _logger.warning('Gallery unavailable, saving to Downloads');
      }
    }
    return create(false);
  }

  final parentDirectory = saveToGallery ? cacheDirectory : destinationDirectory;

  final (destinationPath, documentUri, finalName) = await digestFilePathAndPrepareDirectory(
    parentDirectory: parentDirectory,
    fileName: fileName,
    createdDirectories: createdDirectories,
  );

  // When saveToGallery is enabled, the cache directory is used so SAF is not needed
  if (!saveToGallery && androidSdkInt != null) {
    String? parentUri;
    if (documentUri != null || destinationPath.startsWith('content://')) {
      parentUri = documentUri ?? destinationPath;
    } else {
      final sdCardPath = getSdCardPath(destinationPath);
      if (sdCardPath != null) {
        final uriString = ContentUriHelper.encodeTreeUri(sdCardPath.path.parentPath());
        parentUri = 'content://com.android.externalstorage.documents/tree/${sdCardPath.sdCardId}:$uriString';
      }
    }

    if (parentUri != null) {
      _logger.info('Using SAF to save file to $parentUri as $finalName');
      final createdFile = await android_channel.createFileAndroid(
        parentUri: parentUri,
        fileName: finalName,
      );
      return FileSaveTarget(
        path: null,
        fileDescriptor: createdFile.fileDescriptor,
        displayPath: createdFile.uri,
      );
    }
  }

  // Put the incomplete bytes under a receiver-generated random work
  // directory on the destination volume. No peer can ask us to write to
  // (or delete from) that directory by supplying its name. In particular,
  // the eventual, peer-named destination is never touched by cancellation.
  final directory = p.dirname(destinationPath);
  _requirePhysicalDirectory(directory);
  final staging = Directory(directory).createTempSync(_stagingPrefix);
  final target = FileSaveTarget._staged(
    staging.path,
    stagedPath: p.join(staging.path, finalName),
    destinationPath: destinationPath,
  );
  try {
    _requirePhysicalDirectory(staging.path);
    File(target.path!).createSync(exclusive: true);
    return target;
  } catch (_) {
    _removeEmptyStagingDirectory(target);
    rethrow;
  }
}

/// Refuses a directory whose path has become an alias, including a junction.
void _requirePhysicalDirectory(String path) {
  if (!p.isAbsolute(path) ||
      FileSystemEntity.typeSync(path, followLinks: false) != FileSystemEntityType.directory ||
      !p.equals(Directory(path).resolveSymbolicLinksSync(), p.absolute(path))) {
    throw FileSystemException('Unsafe destination directory', path);
  }
}

void _requireStagedFile(FileSaveTarget target) {
  final directory = target._stagingDirectory;
  final path = target.path;
  if (directory == null || path == null || !p.equals(p.dirname(path), directory) || !p.basename(directory).startsWith(_stagingPrefix)) {
    throw StateError('Unowned receive path');
  }
  _requirePhysicalDirectory(directory);
  if (FileSystemEntity.typeSync(path, followLinks: false) != FileSystemEntityType.file || !p.equals(File(path).resolveSymbolicLinksSync(), path)) {
    throw FileSystemException('Unsafe receive work file', path);
  }
}

/// Never remove children recursively, even inside a work directory.
void _removeEmptyStagingDirectory(FileSaveTarget target) {
  final directory = target._stagingDirectory;
  if (directory == null) return;
  try {
    _requirePhysicalDirectory(directory);
    Directory(directory).deleteSync();
  } on FileSystemException catch (e) {
    _logger.warning('Could not remove receive work directory', e);
  }
}

void _discardStagedFile(FileSaveTarget target) {
  _requireStagedFile(target);
  File(target.path!).deleteSync();
  _removeEmptyStagingDirectory(target);
}

/// Publishes a verified local file to its intended directory. The reservation
/// and rename are synchronous, so no other receive action can interleave them.
/// The existing name is never opened, truncated, or renamed over. A failed
/// move keeps the verified work file for recovery.
String publishFileSaveTarget(FileSaveTarget target, {String? destinationPath}) {
  if (target._stagingDirectory == null) {
    return target.displayPath;
  }
  _requireStagedFile(target);
  final requestedPath = destinationPath ?? target.displayPath;
  final directory = p.dirname(requestedPath);
  final name = p.basename(requestedPath);
  _requirePhysicalDirectory(directory);

  var count = 1;
  while (true) {
    final candidate = p.join(directory, count == 1 ? name : name.withCount(count));
    count++;
    if (FileSystemEntity.typeSync(candidate, followLinks: false) != FileSystemEntityType.notFound) continue;
    try {
      // Only this freshly made placeholder can be replaced by the rename.
      File(candidate).createSync(exclusive: true);
    } on FileSystemException {
      if (FileSystemEntity.typeSync(candidate, followLinks: false) == FileSystemEntityType.notFound) rethrow;
      continue;
    }
    // The work directory is on the target volume in the normal path.
    // A gallery fallback may cross volumes; do not discard the source if
    // that rename fails. Even the empty placeholder is left alone on error.
    File(target.path!).renameSync(candidate);
    _removeEmptyStagingDirectory(target);
    return candidate;
  }
}

/// Prepares [target] for another attempt at the same file, e.g. after the
/// previous attempt was rejected because of a checksum mismatch.
///
/// The destination is kept, so the file is overwritten instead of being
/// created a second time under a numbered name.
Future<FileSaveTarget> reopenFileSaveTarget(FileSaveTarget target) async {
  final path = target.path;
  if (path != null) {
    // The server opens (and truncates) only the private work file. Refuse a
    // replaced symlink/junction instead of letting a retry follow it.
    _requireStagedFile(target);
    return target;
  }

  // The descriptor of the previous attempt was consumed by it, so the SAF
  // document has to be opened again.
  _logger.info('Reopening ${target.displayPath}');
  final fd = await android_channel.openFileForWritingAndroid(uri: target.displayPath);
  if (target._ownsPendingMedia) {
    return FileSaveTarget._pendingMedia(uri: target.displayPath, fd: fd, gallery: target.mediaStoreGallery!);
  }
  return FileSaveTarget(path: null, fileDescriptor: fd, displayPath: target.displayPath);
}

/// Moves a file that has been written to the cache directory into the
/// OS gallery (Photos/Videos).
///
/// If the gallery rejects the file (unsupported format, missing permission,
/// not enough space, ...), the cached file is moved to [destinationDirectory]
/// as fallback. At this point the file is already fully received and the
/// sender was already told success, so failing the transfer would lose it.
///
/// Returns (savedToGallery, filePath):
/// - savedToGallery: true if saved to gallery, false if saved to directory
/// - filePath: absolute path to file (null when saved to gallery)
Future<(bool, String?)> saveCachedFileToGallery({
  required FileSaveTarget target,
  required String destinationDirectory,
  required String fileName,
  required bool isImage,
  required Set<String> createdDirectories,
}) async {
  _requireStagedFile(target);
  final cachedPath = target.path!;
  try {
    isImage ? await Gal.putImage(cachedPath) : await Gal.putVideo(cachedPath);
  } on GalException catch (e) {
    _logger.warning('Could not save to gallery (${e.type.name}), moving to destination directory', e);

    final (fallbackPath, _, _) = await digestFilePathAndPrepareDirectory(
      parentDirectory: destinationDirectory,
      fileName: fileName,
      createdDirectories: createdDirectories,
    );

    _logger.info('Moving file from $cachedPath to $fallbackPath');
    return (false, publishFileSaveTarget(target, destinationPath: fallbackPath));
  }

  try {
    _discardStagedFile(target);
  } catch (e) {
    _logger.warning('Could not delete cached file after saving to gallery', e);
  }
  return (true, null);
}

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
        component.toLowerCase().startsWith(_stagingPrefix)) {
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

/// If the name is already occupied, appends a number to the file name.
Future<(String, String?, String)> digestFilePathAndPrepareDirectory({
  required String parentDirectory,
  required String fileName,
  required Set<String> createdDirectories,
}) async {
  final components = sanitizeRelativeName(fileName);
  fileName = components.join('/');

  if (parentDirectory.startsWith('content://')) {
    final String documentUri;
    if (fileName.contains('/')) {
      try {
        await android_channel.createMissingDirectoriesAndroid(parentUri: parentDirectory, fileName: fileName, createdDirectories: createdDirectories);
      } catch (e) {
        _logger.warning('Could not create missing directories', e);
      }
      documentUri = ContentUriHelper.convertTreeUriToDocumentUri(treeUri: parentDirectory, suffix: fileName.parentPath());
    } else {
      // root directory
      documentUri = ContentUriHelper.convertTreeUriToDocumentUri(treeUri: parentDirectory, suffix: null);
    }

    // destinationUri is for the history
    // documentUri is for SAF to save the file, it should point to the parent directory
    final destinationUri = ContentUriHelper.convertTreeUriToDocumentUri(treeUri: parentDirectory, suffix: fileName);
    return (destinationUri, documentUri, p.basename(fileName));
  }

  final actualFileName = components.last;

  // Only the user-selected directory is trusted. It may itself be a link the
  // user intentionally chose; pin its resolved location. Walk each peer-named
  // child one at a time, never creating through an existing alias/junction.
  final root = Directory(parentDirectory)..createSync(recursive: true);
  final physicalRoot = root.resolveSymbolicLinksSync();
  var dir = physicalRoot;
  _requirePhysicalDirectory(dir);
  for (final component in components.take(components.length - 1)) {
    final child = p.join(dir, component);
    if (!p.isWithin(physicalRoot, child)) throw 'Path traversal detected';
    _requirePhysicalDirectory(dir);
    if (FileSystemEntity.typeSync(child, followLinks: false) == FileSystemEntityType.notFound) {
      Directory(child).createSync();
    }
    _requirePhysicalDirectory(child);
    dir = child;
  }

  String destinationPath;
  int counter = 1;
  do {
    destinationPath = counter == 1 ? p.join(dir, actualFileName) : p.join(dir, actualFileName.withCount(counter));
    counter++;
  } while (await FileSystemEntity.type(destinationPath, followLinks: false) != FileSystemEntityType.notFound);
  return (destinationPath, null, p.basename(destinationPath));
}

final _sdCardPathRegex = RegExp(r'^/storage/([A-Fa-f0-9]{4}-[A-Fa-f0-9]{4})/(.*)$');

class SdCardPath {
  final String sdCardId;
  final String path;

  SdCardPath(this.sdCardId, this.path);
}

/// Checks if the [path] is on the SD card and returns the SD card path.
/// Returns `null` if the [path] is not on the SD card.
/// Only works on Android.
SdCardPath? getSdCardPath(String path) {
  final match = _sdCardPathRegex.firstMatch(path);
  if (match == null) {
    return null;
  }
  return SdCardPath(match.group(1)!, match.group(2)!);
}
