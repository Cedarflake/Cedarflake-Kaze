import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:logging/logging.dart';
import 'package:uuid/uuid.dart';

final _logger = Logger('Send');

/// Assign IDs before any source I/O so progress and the eventual offer share
/// the same identity. Paths and clipboard proofs stay on the local side.
Map<String, SendingFile> stageSendFiles(List<CrossFile> files, {required bool clipboard}) {
  final staged = <String, SendingFile>{};
  for (final file in nameMessagesForTransfer(files)) {
    final id = const Uuid().v4();
    staged[id] = SendingFile(
      file: FileDto(
        id: id,
        fileName: file.name,
        size: file.size,
        fileType: file.fileType,
        hash: null,
        preview: files.length == 1 && file.fileType == FileType.text ? createMessagePreview(file.bytes) : null,
        metadata: clipboard || file.lastModified != null || file.lastAccessed != null
            ? FileMetadata(
                kazeClipboard: clipboard ? true : null,
                lastModified: file.lastModified,
                lastAccessed: file.lastAccessed,
              )
            : null,
      ),
      token: null,
      clipboardSource: file.fromClipboard ? file : null,
      thumbnail: file.thumbnail,
      asset: file.asset,
      path: file.path,
      bytes: file.bytes,
      errorMessage: null,
    );
  }
  return staged;
}

/// Hash sequentially. A missing optional checksum still advances progress,
/// but a canceled source read must never advance to the next file.
Future<Map<String, String>> hashSendFiles({
  required Iterable<SendingFile> files,
  required PeerTransport transport,
  required TransferCancellation cancellation,
  required bool Function() active,
  required void Function(String fileId, double fraction) onProgress,
  required void Function(String fileId) onProcessed,
}) async {
  final hashes = <String, String>{};
  for (final source in files) {
    if (!active()) break;
    final file = source.file;
    try {
      hashes[file.id] = await transport.hashFile(
        path: source.path,
        bytes: source.bytes,
        cancellation: cancellation,
        onProgress: (bytes) {
          if (active()) onProgress(file.id, file.size == 0 ? 1 : (bytes / file.size).clamp(0, 1));
        },
      );
    } catch (error) {
      if (active()) _logger.warning('Could not calculate a file checksum', error);
    }
    if (active()) onProcessed(file.id);
  }
  return hashes;
}
