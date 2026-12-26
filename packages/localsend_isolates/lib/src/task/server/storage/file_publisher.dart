// Modified by Cedarflake for Kaze: publish only after a validated writer grant.
import 'dart:io';

import 'package:gal/gal.dart';
import 'package:localsend_isolates/rust/api/receive_journal.dart';
import 'package:localsend_isolates/rust/api/receive_journal/clipboard_cache.dart';
import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;
import 'package:localsend_isolates/src/task/server/storage/file_save_target.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_path_policy.dart';
import 'package:localsend_isolates/util/android_channel.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;

final _logger = Logger('FileSaver');

/// Moves a file that has been written to the cache directory into the
/// OS gallery (Photos/Videos).
///
/// If the gallery rejects the file (unsupported format, missing permission,
/// not enough space, ...), the cached file is moved to [destinationDirectory]
/// as fallback. The file is fully received and granted publication, but the
/// sender must not receive success until publication actually succeeds.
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
  final cachedPath = requireStagedFilePath(target);
  // Only Android and iOS expose the Gallery option. Fail deterministically
  // instead of waiting on a nonexistent plugin if a stale config requests
  // gallery publication on a desktop host.
  if (!Platform.isAndroid && !Platform.isIOS) {
    throw UnsupportedError('Gallery publication is unavailable on this platform');
  }
  try {
    isImage ? await Gal.putImage(cachedPath) : await Gal.putVideo(cachedPath);
  } on GalException catch (e) {
    _logger.warning('Could not save to gallery (${e.type.name}), moving to destination directory', e);

    // A content URI/legacy SD-card path is not a filesystem rename target.
    // Never fabricate a file path or overwrite an opaque provider document.
    // Preserve the fully received local staging file for recovery instead.
    if (destinationDirectory.startsWith('content://') || (Platform.isAndroid && getSdCardPath(destinationDirectory) != null)) {
      throw FileSystemException('Gallery unavailable and destination requires SAF; receive work retained', cachedPath);
    }
    final (fallbackPath, documentUri, _) = await digestFilePathAndPrepareDirectory(
      parentDirectory: destinationDirectory,
      fileName: fileName,
      createdDirectories: createdDirectories,
    );

    if (documentUri != null) {
      throw FileSystemException('Gallery fallback is not a filesystem destination', cachedPath);
    }
    _logger.info('Using the fallback receive directory');
    return (false, publishFileSaveTarget(target, destinationPath: fallbackPath));
  }

  try {
    discardLocalCopyAfterGallery(target);
  } catch (e) {
    _logger.warning('Could not delete cached file after saving to gallery', e);
  }
  return (true, null);
}

/// Reports the actual platform operation separately from transport acknowledgement.
/// If indexing fails after a local rename, retain the actual published path for
/// recovery; the caller must not turn an uncertain publication into success.
typedef FilePublicationResult = ({String? path, bool savedToGallery, Object? error, StackTrace? stackTrace});

/// Publishes an already granted file through the selected platform capability.
/// Does not own the receive session, acknowledgement, or history.
Future<FilePublicationResult> publishVerifiedFile({
  required FileSaveTarget target,
  required String destinationDirectory,
  required String fileName,
  required bool shouldSaveToGallery,
  required bool isImage,
  required Set<String> createdDirectories,
}) async {
  String? filePath;
  bool savedToGallery = false;
  try {
    if (target.journal case final stage?) {
      filePath = await journalPublish(stage: stage);
    } else if (target.mediaStoreGallery case final gallery?) {
      await publishMediaFile(target.displayPath);
      savedToGallery = gallery;
      filePath = target.displayPath;
    } else if (shouldSaveToGallery) {
      (savedToGallery, filePath) = await saveCachedFileToGallery(
        target: target,
        destinationDirectory: destinationDirectory,
        fileName: fileName,
        isImage: isImage,
        createdDirectories: createdDirectories,
      );
    } else {
      filePath = publishFileSaveTarget(target);
      if (Platform.isAndroid && target.path != null) {
        // Scan before reporting success, including when another file with the
        // same name was previously moved to Trash.
        // https://github.com/localsend/localsend/issues/2007
        await scanFileAndroid(path: filePath);
      }
    }
    return (path: filePath, savedToGallery: savedToGallery, error: null, stackTrace: null);
  } catch (error, stackTrace) {
    return (path: filePath, savedToGallery: savedToGallery, error: error, stackTrace: stackTrace);
  }
}

/// Clipboard objects never enter gallery scanning or the one-shot download
/// folder. A publication is usable only after the private receipt is durable.
Future<({FilePublicationResult result, ClipboardRetention? clipboard})> publishClipboardFile({
  required FileSaveTarget target,
  required String batchId,
  required String destinationDirectory,
}) async {
  String? published;
  try {
    final staged = target.path;
    if (staged == null ||
        p.basename(destinationDirectory) != batchId ||
        p.dirname(target.displayPath) != destinationDirectory ||
        !p.equals(p.dirname(p.dirname(staged)), destinationDirectory) ||
        p.basename(staged) != p.basename(target.displayPath)) {
      throw StateError('Unexpected clipboard destination');
    }
    // The durable intent must precede either publication path.
    final proof = await clipboardStageProof(path: staged);
    final stage = target.journal;
    published = stage == null ? publishFileSaveTarget(target) : await journalPublish(stage: stage);
    final receipt = await clipboardRecord(
      root: p.dirname(p.dirname(destinationDirectory)),
      batchId: batchId,
      path: published,
      stageProof: proof,
    );
    return (
      result: (path: published, savedToGallery: false, error: null, stackTrace: null),
      clipboard: (id: receipt.id, path: receipt.path, expiresAt: DateTime.fromMillisecondsSinceEpoch(receipt.expiresAtMs.toInt(), isUtc: true)),
    );
  } catch (e, st) {
    return (result: (path: published, savedToGallery: false, error: e, stackTrace: st), clipboard: null);
  }
}
