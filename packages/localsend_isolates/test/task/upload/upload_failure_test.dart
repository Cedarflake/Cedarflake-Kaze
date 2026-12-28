import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/stream.dart';
import 'package:localsend_isolates/src/isolate/child/upload_isolate.dart';
import 'package:localsend_isolates/src/task/upload/http_upload.dart';

class _BodySink extends Fake implements Dart2RustStreamSink {
  _BodySink({this.rejection});

  final Object? rejection;
  final bytes = <int>[];
  bool closed = false;

  @override
  Future<void> add({required List<int> data}) async {
    if (rejection case final error?) throw error;
    bytes.addAll(data);
  }

  @override
  void close() => closed = true;
}

void main() {
  test('only an explicit upload acknowledgement completes a send', () async {
    const last = RsUploadEvent.progress(progress: 1);
    const rejected = RsHttpClientError_StatusCode(status: 403, message: null);
    final ticks = <double>[];
    for (final events in [
      <RsUploadEvent>[],
      [last],
    ]) {
      await expectLater(awaitUploadResult(Stream.fromIterable(events), ticks.add), throwsStateError);
    }
    await expectLater(
      awaitUploadResult(Stream.fromIterable([last, const RsUploadEvent.failed(error: rejected)]), ticks.add),
      throwsA(same(rejected)),
    );
    await awaitUploadResult(Stream.fromIterable([last, const RsUploadEvent.succeeded()]), ticks.add);
    expect(ticks, [1, 1, 1]);
  });

  test('an early peer rejection preserves its reason without aborting sibling files', () async {
    const capacity = RsHttpClientError_StatusCode(status: 503, message: 'busy', uploadRejection: UploadRejection.capacity);
    final closed = StateError('receiver closed');
    var aborted = false;
    Future<void> send(_BodySink sink, Future<void> result, {Stream<List<int>>? source}) => feedUploadBody(
      source: source ?? Stream.value([42]),
      sink: sink,
      result: result,
      abort: () => aborted = true,
    );

    final rejected = _BodySink(rejection: closed);
    await expectLater(send(rejected, Future.error(capacity)), throwsA(same(capacity)));
    expect(rejected.closed, isTrue);
    expect(aborted, isFalse);
    final sibling = _BodySink();
    await send(sibling, Future.value());
    expect(sibling.bytes, [42]);
    expect(sibling.closed, isTrue);
    await expectLater(send(_BodySink(rejection: closed), Future.value()), throwsA(same(closed)));
    expect(aborted, isFalse);
    final unreadable = StateError('source unreadable');
    await expectLater(send(_BodySink(), Future.error(capacity), source: Stream.error(unreadable)), throwsA(same(unreadable)));
    expect(aborted, isTrue);
  });

  test('only a pending upload can reuse its file token', () {
    expect(canRetryUploadFailure(StateError('cannot open document'), openingSource: true), isTrue);
    expect(canRetryUploadFailure(StateError('cannot read response'), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Reqwest('connection reset'), openingSource: false), isFalse);
    const changed = 'Clipboard source unavailable or changed';
    expect(canRetryUploadFailure(const RsHttpClientError_ClipboardSourceChanged(), openingSource: false), isTrue);
    expect(canRetryUploadFailure(const RsHttpClientError_Io(changed), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Io('file read interrupted'), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Io('$changed later'), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Reqwest(changed), openingSource: false), isFalse);
    const capacity = RsHttpClientError_StatusCode(status: 503, message: 'busy', uploadRejection: UploadRejection.capacity);
    expect(canRetryUploadFailure(capacity, openingSource: false), isTrue);
    for (final (status, message) in [
      (503, 'Status code: 503 Service Unavailable'),
      (503, 'Upload target event delivery timed out'),
      (503, null),
      (500, 'Status code: 500 Internal Server Error'),
      (403, 'Invalid token or IP address'),
      (408, 'Upload stalled'),
      (422, 'Checksum mismatch'),
      (410, 'Upload session expired'),
    ]) {
      final error = RsHttpClientError_StatusCode(status: status, message: message);
      expect(canRetryUploadFailure(error, openingSource: false), isFalse, reason: '$status $message');
    }
  });
}
