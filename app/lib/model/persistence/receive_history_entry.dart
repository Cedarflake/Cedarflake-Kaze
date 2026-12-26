// Modified by Cedarflake for Kaze: retain the local batch identity for history.
import 'package:dart_mappable/dart_mappable.dart';
import 'package:localsend_isolates/model/file_type.dart';

part 'receive_history_entry.mapper.dart';

/// Missing on previously published files and messages. Non-deliveries never
/// carry a local path or an inline message body.
@MappableEnum()
enum ReceiveOutcome { failed, expired, declined, canceledBySender, canceledByReceiver, interrupted }

@MappableClass()
class ReceiveHistoryEntry with ReceiveHistoryEntryMappable {
  final String id;
  final String? batchId;

  /// Present only for outgoing transfers (old received entries remain compatible).
  final String? outgoingStatus;
  final String? outgoingFileStatus;
  bool get isOutgoing => outgoingStatus != null;

  final ReceiveOutcome? incomingOutcome;
  final bool clipboardFile;
  bool get received => !isOutgoing && incomingOutcome == null;

  /// The name of the file.
  /// If [isMessage] is true, this is the message content.
  final String fileName;

  final FileType fileType;
  final String? path;
  final bool savedToGallery;

  @MappableField(hook: IsMessageHook())
  final bool isMessage;

  final int fileSize;
  final String senderAlias;
  final DateTime timestamp;

  const ReceiveHistoryEntry({
    required this.id,
    this.batchId,
    this.outgoingStatus,
    this.outgoingFileStatus,
    this.incomingOutcome,
    this.clipboardFile = false,
    required this.fileName,
    required this.fileType,
    required this.path,
    required this.savedToGallery,
    required this.isMessage,
    required this.fileSize,
    required this.senderAlias,
    required this.timestamp,
  });

  static const fromJson = ReceiveHistoryEntryMapper.fromJson;
}

class IsMessageHook extends MappingHook {
  const IsMessageHook();

  @override
  Object? beforeDecode(Object? value) {
    return value == true;
  }
}
