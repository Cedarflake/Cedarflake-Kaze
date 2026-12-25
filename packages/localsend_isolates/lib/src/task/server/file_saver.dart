// Compatibility entry point for file-saving callers and tests. Implementations
// are separated by storage responsibility; no ownership or I/O lives here.
export 'storage/file_publisher.dart' show FilePublicationResult, publishVerifiedFile, saveCachedFileToGallery;
export 'storage/file_save_queue.dart';
export 'storage/file_save_target.dart' show FileSaveTarget, prepareFileSaveTarget, publishFileSaveTarget, reopenFileSaveTarget;
export 'storage/platform_publication_limiter.dart';
export 'storage/receive_name_policy.dart' show sanitizeRelativeName;
export 'storage/receive_path_policy.dart' show SdCardPath, digestFilePathAndPrepareDirectory, getSdCardPath;
