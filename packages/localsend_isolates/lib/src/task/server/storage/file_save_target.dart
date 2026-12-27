// Modified by Cedarflake for Kaze: own receive staging and pending media targets.
import 'dart:io';

import 'package:flutter/services.dart' show PlatformException;
import 'package:localsend_isolates/rust/api/receive_journal.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_name_policy.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_path_policy.dart';
import 'package:localsend_isolates/util/android_channel.dart' as android_channel;
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;

final _logger = Logger('FileSaver');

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

  /// The accepted relative prefix and the leaf actually created by SAF.
  final String? documentName;

  /// Null for plain paths and SAF. Pending MediaStore rows are published after verification.
  final bool? mediaStoreGallery;

  // Only newly created, app-owned work paths or pending MediaStore entries
  // are eligible for cleanup. A remote filename is never a deletion target.
  final JournalStage? journal;
  final String? _stagingDirectory;
  final bool _ownsPendingMedia;

  FileSaveTarget({
    required this.path,
    required this.fileDescriptor,
    required this.displayPath,
    this.documentName,
    this.mediaStoreGallery,
  }) : journal = null,
       _stagingDirectory = null,
       _ownsPendingMedia = false;

  FileSaveTarget._staged(
    this._stagingDirectory, {
    this.journal,
    required String stagedPath,
    required String destinationPath,
  }) : path = stagedPath,
       displayPath = destinationPath,
       documentName = null,
       fileDescriptor = null,
       mediaStoreGallery = null,
       _ownsPendingMedia = false;

  FileSaveTarget._pendingMedia({
    required String uri,
    required int fd,
    required bool gallery,
  }) : path = null,
       journal = null,
       displayPath = uri,
       documentName = null,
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
  String? journalRoot,
  int? fileSize,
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

  Future<FileSaveTarget> prepareSaf(String parentUri, String finalName) async {
    _logger.info('Using a document provider for this receive');
    final createdFile = await android_channel.createFileAndroid(
      parentUri: parentUri,
      fileName: finalName,
    );
    return FileSaveTarget(
      path: null,
      fileDescriptor: createdFile.fileDescriptor,
      displayPath: createdFile.uri,
      documentName: fileName.substring(0, fileName.lastIndexOf('/') + 1) + createdFile.displayName,
    );
  }

  // A legacy absolute path on an SD card must use a real granted document
  // tree before attempting to create directories through the filesystem.
  if (!saveToGallery && androidSdkInt != null) {
    final root = getSdCardPath(destinationDirectory);
    if (root != null) {
      final components = sanitizeRelativeName(fileName);
      final parentUri = await android_channel.resolveExternalStorageDirectoryAndroid(
        volumeId: root.sdCardId,
        directoryPath: root.path,
        subdirectories: components.take(components.length - 1).toList(),
      );
      return prepareSaf(parentUri, components.last);
    }
  }

  final parentDirectory = saveToGallery ? cacheDirectory : destinationDirectory;

  final (destinationPath, documentUri, finalName) = await digestFilePathAndPrepareDirectory(
    parentDirectory: parentDirectory,
    fileName: fileName,
    createdDirectories: createdDirectories,
  );

  // When saveToGallery is enabled, the cache directory is used so SAF is not needed.
  if (!saveToGallery && androidSdkInt != null && documentUri != null) {
    return prepareSaf(documentUri, finalName);
  }

  // Put the incomplete bytes under a receiver-generated random work
  // directory on the destination volume. No peer can ask us to write to
  // (or delete from) that directory by supplying its name. In particular,
  // the eventual, peer-named destination is never touched by cancellation.
  final directory = p.dirname(destinationPath);
  requirePhysicalReceiveDirectory(directory);
  if (journalRoot != null && !saveToGallery) {
    if (fileSize == null || fileSize < 0) throw ArgumentError.value(fileSize, 'fileSize');
    final stage = await journalReserve(
      root: journalRoot,
      destinationParent: directory,
      filename: finalName,
      expectedSize: BigInt.from(fileSize),
    );
    if (stage != null) {
      return FileSaveTarget._staged(p.dirname(stage.path), journal: stage, stagedPath: stage.path, destinationPath: destinationPath);
    }
  }
  final staging = Directory(directory).createTempSync(receiveStagingPrefix);
  final target = FileSaveTarget._staged(
    staging.path,
    stagedPath: p.join(staging.path, finalName),
    destinationPath: destinationPath,
  );
  try {
    requirePhysicalReceiveDirectory(staging.path);
    File(target.path!).createSync(exclusive: true);
    return target;
  } catch (_) {
    _removeEmptyStagingDirectory(target);
    rethrow;
  }
}

void _requireStagedFile(FileSaveTarget target) {
  final directory = target._stagingDirectory;
  final path = target.path;
  if (directory == null || path == null || !p.equals(p.dirname(path), directory) || !p.basename(directory).startsWith(receiveStagingPrefix)) {
    throw StateError('Unowned receive path');
  }
  requirePhysicalReceiveDirectory(directory);
  if (FileSystemEntity.typeSync(path, followLinks: false) != FileSystemEntityType.file || !p.equals(File(path).resolveSymbolicLinksSync(), path)) {
    throw FileSystemException('Unsafe receive work file', path);
  }
}

/// Never remove children recursively, even inside a work directory.
void _removeEmptyStagingDirectory(FileSaveTarget target) {
  final directory = target._stagingDirectory;
  if (directory == null) return;
  try {
    requirePhysicalReceiveDirectory(directory);
    Directory(directory).deleteSync();
  } on FileSystemException catch (e) {
    _logger.warning('Could not remove receive work directory', e);
  }
}

void _discardStagedFile(FileSaveTarget target) {
  if (target.journal != null) throw StateError('Journal cleanup requires file identity');
  _requireStagedFile(target);
  File(target.path!).deleteSync();
  _removeEmptyStagingDirectory(target);
}

/// Publishes a verified local file to its intended directory. The reservation
/// and rename are synchronous, so no other receive action can interleave them.
/// The existing name is never opened, truncated, or renamed over. A failed
/// move keeps the verified work file for recovery.
String publishFileSaveTarget(FileSaveTarget target, {String? destinationPath}) {
  if (target.journal != null) throw StateError('Journal publication requires file identity');
  if (target._stagingDirectory == null) {
    return target.displayPath;
  }
  _requireStagedFile(target);
  final requestedPath = destinationPath ?? target.displayPath;
  final directory = p.dirname(requestedPath);
  final name = p.basename(requestedPath);
  requirePhysicalReceiveDirectory(directory);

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
  _logger.info('Reopening the reserved receive target');
  final fd = await android_channel.openFileForWritingAndroid(uri: target.displayPath);
  if (target._ownsPendingMedia) {
    return FileSaveTarget._pendingMedia(uri: target.displayPath, fd: fd, gallery: target.mediaStoreGallery!);
  }
  return FileSaveTarget(path: null, fileDescriptor: fd, displayPath: target.displayPath, documentName: target.documentName);
}

/// Gives the gallery publisher the validated local work file, never a final
/// peer-selected path or an arbitrary unowned target.
String requireStagedFilePath(FileSaveTarget target) {
  _requireStagedFile(target);
  return target.path!;
}

/// Removes the verified work copy only after the gallery operation succeeds.
void discardLocalCopyAfterGallery(FileSaveTarget target) {
  _discardStagedFile(target);
}

/// Discards only a receiver-owned incomplete target after its writer releases
/// it. External SAF documents and public destination names are not disposable.
Future<void> discardIncompleteFileSaveTarget(FileSaveTarget target) async {
  if (target.journal case final stage?) {
    if (!await journalDiscardFailed(root: stage.root, recordId: stage.recordId)) {
      _logger.warning('Retained an ambiguous receive stage');
    }
  } else if (target._ownsPendingMedia) {
    await android_channel.discardIncompleteMediaFile(target.displayPath);
  } else if (target._stagingDirectory != null) {
    _discardStagedFile(target);
  }
  // SAF providers are allowed to return an existing document from createFile.
  // Without proof of new-document ownership we must not delete its URI.
}
