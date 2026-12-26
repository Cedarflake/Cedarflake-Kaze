import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/session_status.dart';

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

typedef ReceiveFolderOverride = ({String path, Future<void> Function() restore});

/// The receive decision and the exact request it applies to, independent of
/// the page or modal which presents it.
class ReceivePageVm {
  final String? sessionId;
  final SessionStatus? status;
  final Device sender;

  /// Show verify button and device model.
  final bool showSenderInfo;
  final List<FileDto> files;
  final String? message;
  final String? terminalError;
  final String? destinationDirectory;
  final Future<void> Function()? restoreDefaultFolder;
  final Uri? link;
  bool get isLink => link != null;
  final bool Function() _isCurrentRequest;
  final SessionStatus? Function() _readCurrentStatus;
  final bool Function(Map<String, String>, void Function()) _acceptLiveSelection;
  final void Function() onAccept;
  final void Function() onDecline;
  final void Function() onClose;

  ReceivePageVm({
    this.sessionId,
    required this.status,
    required this.sender,
    required this.showSenderInfo,
    required this.files,
    required this.message,
    this.terminalError,
    this.destinationDirectory,
    this.restoreDefaultFolder,
    bool Function()? isCurrentRequest,
    SessionStatus? Function()? readCurrentStatus,
    bool Function(Map<String, String>, void Function())? acceptLiveSelection,
    required this.onAccept,
    required this.onDecline,
    required this.onClose,
  }) : _isCurrentRequest = isCurrentRequest ?? (() => true),
       _readCurrentStatus = readCurrentStatus ?? (() => status),
       _acceptLiveSelection =
           acceptLiveSelection ??
           ((candidate, begin) {
             // History and the legacy standalone presenter have no live server
             // owner. They still enforce the immutable offered selection.
             if (!isValidReceiveSelection(offeredIds: files.map((file) => file.id), selection: candidate, inline: message != null)) return false;
             begin();
             onAccept();
             return true;
           }),
       link = _messageLink(message);

  static Uri? _messageLink(String? message) {
    final text = message?.trim();
    if (text == null || text.contains(RegExp(r'\s'))) return null;
    final uri = Uri.tryParse(text);
    return uri != null && uri.isAbsolute ? uri : null;
  }

  bool get isCurrentRequest => _isCurrentRequest();

  /// The exact request's live decision state, even before its view rebuilds.
  /// A retired request has no current state. Fixed history views retain the
  /// status supplied by their immutable model.
  SessionStatus? get currentStatus => isCurrentRequest ? _readCurrentStatus() : null;

  /// Validate and capture the exact user's selection before dismissal or
  /// progress. A live owner may reconcile stale IDs but must reject that
  /// attempt so the user can review and choose again.
  bool tryAccept(Map<String, String> selected, {void Function()? beforeAccept}) {
    if (status != SessionStatus.waiting || currentStatus != SessionStatus.waiting) return false;
    final candidate = message != null ? const <String, String>{} : Map<String, String>.unmodifiable(selected);
    return _acceptLiveSelection(candidate, beforeAccept ?? () {});
  }
}
