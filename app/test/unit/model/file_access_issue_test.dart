import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/file_access_issue.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/util/rust.dart';

void main() {
  test('localized diagnostics use the recorded host OS code without confusing Unix and Windows', () {
    for (final code in [39, 112]) {
      final error = 'Failed to write file: 磁盘已满。 (os error $code)';
      expect(FileAccessIssue.identify(error, windows: true), FileAccessIssue.storage);
      expect(FileAccessIssue.identify(error, windows: false), isNull);
    }
    const denied = "FileSystemException: Cannot create file, path = 'D:/Inbox/secret', OS Error: 拒绝访问。, errno = 5";
    expect(FileAccessIssue.identify(denied, windows: true), FileAccessIssue.permission);
    expect(FileAccessIssue.identify(denied, windows: false), isNull);
    expect(FileAccessIssue.identify(const OSError('Aucun espace', 28), windows: false), FileAccessIssue.storage);
    expect(FileAccessIssue.identify(const OSError('No paper', 28), windows: true), isNull);
    expect(FileAccessIssue.identify('File name error 112.pdf', windows: true), isNull);
  });

  test('recovery paths and filenames do not override the file failure', () {
    const full =
        'Receive work durability uncertain: failed to flush file: No space left on device (os error 28)\nReceive work retained at: /tmp/certificate.pdf';
    expect(TransferIssue.identify(full, fallback: TransferIssue.receive), TransferIssue.storage);
    expect(
      TransferIssue.identify('Unexpected I/O\nReceive work retained at: /tmp/fingerprint', fallback: TransferIssue.receive),
      TransferIssue.receive,
    );
    const missing = FileSystemException('Read failed', 'D:/archive/certificate.txt', OSError('File missing', 2));
    expect(TransferIssue.identify(missing, fallback: TransferIssue.send), TransferIssue.unreadable);
    expect(TransferIssue.identify(missing, fallback: TransferIssue.receive), TransferIssue.save);
  });

  test('a clipboard source changed before upload is reported as an unreadable selection', () {
    const changed = RsHttpClientError_Io('Clipboard source unavailable or changed');
    expect(FileAccessIssue.identify(changed.humanErrorMessage), FileAccessIssue.missing);
    expect(TransferIssue.identify(changed.humanErrorMessage, fallback: TransferIssue.send), TransferIssue.unreadable);
  });

  test('Android storage access revocation has specific receive guidance', () {
    for (final error in [
      'PlatformException(STORAGE_ERROR, Receive directory is no longer granted, null, null)',
      'PlatformException(PERMISSION_DENIED, Permission Denial: opening provider, null, null)',
      'Read-only file system',
    ]) {
      expect(TransferIssue.identify(error, fallback: TransferIssue.receive), TransferIssue.save);
    }
  });

  test('a remote status never claims the sender ran out of local storage', () {
    for (final entry in {
      '[500] Status code: 500 Internal Server Error': TransferIssue.unconfirmed,
      '[500] No space left on device (os error 28)': TransferIssue.unconfirmed,
      '[403] Invalid token or IP address': TransferIssue.send,
      '[408] Upload stalled': TransferIssue.timeout,
      '[422] Checksum mismatch': TransferIssue.checksum,
      '[503] Upload target event delivery timed out': TransferIssue.unconfirmed,
      '[503] Status code: 503 Service Unavailable': TransferIssue.send,
    }.entries) {
      expect(TransferIssue.identify(entry.key, fallback: TransferIssue.send), entry.value);
    }
  });
}
