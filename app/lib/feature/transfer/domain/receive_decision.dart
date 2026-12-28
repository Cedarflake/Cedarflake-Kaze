import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';

/// Automatic receipt still requires a content check after the caller has
/// established the sender's permissions. Inline messages have a separate path.
bool canReceiveWithoutReview(Iterable<FileDto> files) =>
    files.isNotEmpty && !isMessageRequestOf(files) && !files.any((file) => ReceivedContent.needsReview(file.fileName, file.fileType));

/// Empty acceptance is valid only for a complete inline message. Ordinary
/// uploads require a non-empty subset of the exact offered IDs.
bool isValidReceiveSelection({
  required Iterable<String> offeredIds,
  required Map<String, String> selection,
  required bool inline,
}) {
  if (selection.isEmpty) return inline;
  final ids = offeredIds.toSet();
  return selection.keys.every(ids.contains);
}

/// Skipped offers do not contribute to the completion action. Cancellation
/// has its own terminal event and cannot produce a successful receipt.
({int published, bool hasError})? receiveResult(Iterable<FileStatus> files) {
  var published = 0;
  var hasError = false;
  for (final status in files) {
    switch (status) {
      case FileStatus.finished:
        published++;
      case FileStatus.failed:
        hasError = true;
      case FileStatus.skipped:
        continue;
      case FileStatus.queue || FileStatus.sending || FileStatus.canceled:
        return null;
    }
  }
  if (published == 0 && !hasError) return null;
  return (published: published, hasError: hasError);
}
