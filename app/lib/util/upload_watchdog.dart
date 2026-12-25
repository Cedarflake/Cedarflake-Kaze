import 'dart:async';

import 'package:localsend_isolates/upload_events.dart';

/// A stalled body and a validated receiver publication have different
/// deadlines. The receiver bounds publication at ten minutes; the sender
/// allows a small additional margin for the final write/hash and response.
/// Neither a busy parallel file nor repeated 100% progress may indefinitely
/// postpone another attempt's deadline.
Stream<HttpUploadEvent> watchUploadEvents(
  Stream<HttpUploadEvent> events, {
  required Duration bodyIdleTimeout,
  required Duration publicationTimeout,
}) async* {
  final iterator = StreamIterator(events);
  final clock = Stopwatch()..start();
  final deadlines = <String, ({Duration at, bool publication})>{};
  var gapDeadline = clock.elapsed + bodyIdleTimeout;

  try {
    while (true) {
      final earliest = deadlines.values.fold<Duration?>(
        null,
        (deadline, entry) => deadline == null || entry.at < deadline ? entry.at : deadline,
      );
      final remaining = (earliest ?? gapDeadline) - clock.elapsed;
      if (remaining <= Duration.zero) {
        throw TimeoutException('Upload worker stopped responding');
      }
      final hasNext = await iterator.moveNext().timeout(
        remaining,
        onTimeout: () => throw TimeoutException('Upload worker stopped responding'),
      );
      if (!hasNext) break;
      final event = iterator.current;
      final now = clock.elapsed;
      switch (event) {
        case HttpUploadFileStartedEvent():
          deadlines[event.fileId] = (at: now + bodyIdleTimeout, publication: false);
        case HttpUploadFileProgressEvent():
          final previous = deadlines[event.fileId];
          if (previous?.publication != true) {
            final publication = event.progress >= 1;
            deadlines[event.fileId] = (
              at: now + (publication ? publicationTimeout : bodyIdleTimeout),
              publication: publication,
            );
          }
        case HttpUploadFileFinishedEvent() || HttpUploadFileFailedEvent() || HttpUploadReceiverCanceledEvent():
          deadlines.remove(event.fileId);
          if (deadlines.isEmpty) gapDeadline = now + bodyIdleTimeout;
      }
      yield event;
    }
  } finally {
    await iterator.cancel();
  }
}
