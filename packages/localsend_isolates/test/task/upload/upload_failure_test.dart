import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/src/isolate/child/upload_isolate.dart';

void main() {
  test('only a pending upload can reuse its file token', () {
    expect(canRetryUploadFailure(StateError('cannot open document'), openingSource: true), isTrue);
    expect(canRetryUploadFailure(StateError('cannot read response'), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Reqwest('connection reset'), openingSource: false), isFalse);
    const changed = 'Clipboard source unavailable or changed';
    expect(canRetryUploadFailure(const RsHttpClientError_Io(changed), openingSource: false), isTrue);
    expect(canRetryUploadFailure(const RsHttpClientError_Io('file read interrupted'), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Io('$changed later'), openingSource: false), isFalse);
    expect(canRetryUploadFailure(const RsHttpClientError_Reqwest(changed), openingSource: false), isFalse);
    for (final (status, message, retry) in [
      (503, 'Status code: 503 Service Unavailable', true),
      (503, 'Upload target event delivery timed out', false),
      (503, null, false),
      (500, 'Status code: 500 Internal Server Error', false),
      (403, 'Invalid token or IP address', false),
      (408, 'Upload stalled', false),
      (422, 'Checksum mismatch', false),
      (410, 'Upload session expired', false),
    ]) {
      final error = RsHttpClientError_StatusCode(status: status, message: message);
      expect(canRetryUploadFailure(error, openingSource: false), retry, reason: '$status $message');
    }
  });
}
