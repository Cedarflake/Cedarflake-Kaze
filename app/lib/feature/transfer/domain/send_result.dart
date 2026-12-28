import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';

/// Only a published file proves delivery. A peer may have skipped the rest.
SessionStatus uploadResult(Iterable<FileStatus> files) {
  var delivered = false;
  for (final file in files) {
    if (file == FileStatus.finished) {
      delivered = true;
    } else if (file != FileStatus.skipped) {
      return SessionStatus.finishedWithErrors;
    }
  }
  return delivered ? SessionStatus.finished : SessionStatus.finishedWithErrors;
}

SessionStatus prepareRejection(int statusCode) => switch (statusCode) {
  403 => SessionStatus.declined,
  409 => SessionStatus.recipientBusy,
  429 => SessionStatus.tooManyAttempts,
  _ => SessionStatus.finishedWithErrors,
};

/// Terminal decisions apply only to unfinished files. Published and skipped
/// files keep their own outcomes when another file fails or is canceled.
FileStatus? unfinishedFileResult(SessionStatus result) => switch (result) {
  SessionStatus.finished => null,
  SessionStatus.canceledBySender || SessionStatus.canceledByReceiver => FileStatus.canceled,
  SessionStatus.finishedWithErrors => FileStatus.failed,
  SessionStatus.recipientBusy || SessionStatus.declined || SessionStatus.tooManyAttempts => FileStatus.skipped,
  SessionStatus.waiting || SessionStatus.sending => throw ArgumentError.value(result, 'result', 'Expected a terminal send result'),
};
