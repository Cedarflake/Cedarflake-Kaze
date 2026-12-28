import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';

/// A retry may contain one file from a much larger session. Only accepted
/// files contribute sources, permission checks or worker completion duties.
class UploadAttempt {
  UploadAttempt(this._session, Iterable<SendingFile> selected) {
    var sync = false;
    for (final file in selected) {
      final token = file.token;
      if (token == null) continue;
      if (file.file.metadata?.kazeClipboard == true) sync = true;
      final source = file.clipboardSource;
      if (source != null) clipboardSources.add(source);
      files.add(
        UploadFile(
          remoteFileToken: token,
          fileId: file.file.id,
          filePath: file.path,
          fileBytes: file.bytes,
          fileSize: file.file.size,
          clipboardSource: switch (source) {
            CrossFile(:final path?, :final lastModified, :final cachedModifiedMs, :final clipboardIdentity) when path.isNotEmpty => (
              modified: lastModified,
              cachedModifiedMs: cachedModifiedMs,
              identity: clipboardIdentity,
            ),
            _ => null,
          },
        ),
      );
    }
    requiresClipboardConsent = sync;
  }

  final SendSessionState _session;
  final files = <UploadFile>[];
  final clipboardSources = <CrossFile>[];

  late final bool requiresClipboardConsent;

  /// Until dispatch, the original file map owns the read. Once dispatched,
  /// progress may replace a file, so the exact worker ID takes over.
  bool owns(SendSessionState? current, int? taskId) {
    if (current == null || current.status != SessionStatus.sending || !_session.ownsUpload(current)) return false;
    if (taskId != null) return current.sendingTasks?.any((entry) => entry.taskId == taskId) ?? false;
    return identical(current.files, _session.files) && (current.sendingTasks?.isEmpty ?? true);
  }
}

extension SendAttemptIdentity on SendSessionState {
  bool ownsUpload(SendSessionState other) =>
      sessionId == other.sessionId && attemptId == other.attemptId && remoteSessionId == other.remoteSessionId && identical(target, other.target);

  SendingFile? retryableFile(String fileId, FileStatus fileStatus) {
    if (status != SessionStatus.finishedWithErrors || fileStatus != FileStatus.failed || sendingTasks?.isNotEmpty == true) return null;
    final file = files[fileId];
    return file?.token == null ? null : file;
  }

  SendSessionState withFileError(String fileId, String errorMessage, {required bool canRetry}) {
    return copyWith(
      files: {...files}
        ..update(
          fileId,
          (file) => file.copyWith(
            errorMessage: errorMessage,
            token: canRetry ? file.token : null,
          ),
        ),
    );
  }

  /// Loss of the worker or remote slot makes outstanding tokens unsafe to
  /// replay. A finished or explicitly skipped file keeps its original result.
  SendSessionState invalidateUnfinishedTokens(FileStatus Function(String id) statusOf, {String? errorMessage}) {
    var changed = false;
    final updated = files.map((id, file) {
      final status = statusOf(id);
      if (status == FileStatus.finished ||
          status == FileStatus.skipped ||
          (file.token == null && (errorMessage == null || errorMessage == file.errorMessage))) {
        return MapEntry(id, file);
      }
      changed = true;
      return MapEntry(id, file.copyWith(token: null, errorMessage: errorMessage ?? file.errorMessage));
    });
    return changed ? copyWith(files: updated) : this;
  }
}
