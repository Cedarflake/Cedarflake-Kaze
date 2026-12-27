import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/util/upload_watchdog.dart';
import 'package:localsend_isolates/isolate.dart';

void main() {
  test('publication may outlast body idle limit and still finish', () async {
    final source = StreamController<HttpUploadEvent>();
    final result = watchUploadEvents(
      source.stream,
      bodyIdleTimeout: const Duration(milliseconds: 50),
      publicationTimeout: const Duration(milliseconds: 500),
    ).toList();
    source.add(HttpUploadFileStartedEvent(fileId: 'file'));
    source.add(HttpUploadFileProgressEvent(fileId: 'file', progress: 1));
    await Future<void>.delayed(const Duration(milliseconds: 150));
    source.add(HttpUploadFileFinishedEvent(fileId: 'file'));
    await source.close();
    expect((await result).last, isA<HttpUploadFileFinishedEvent>());
  });

  test('repeated or regressing progress and a busy sibling cannot mask a stalled body', () async {
    final source = StreamController<HttpUploadEvent>();
    final result = watchUploadEvents(
      source.stream,
      bodyIdleTimeout: const Duration(milliseconds: 60),
      publicationTimeout: const Duration(milliseconds: 700),
    ).toList();
    final expectation = expectLater(result, throwsA(isA<TimeoutException>()));
    source.add(HttpUploadFileStartedEvent(fileId: 'stalled'));
    source.add(HttpUploadFileProgressEvent(fileId: 'stalled', progress: .25));
    source.add(HttpUploadFileStartedEvent(fileId: 'busy'));
    source.add(HttpUploadFileProgressEvent(fileId: 'busy', progress: 1));
    final timer = Timer.periodic(const Duration(milliseconds: 10), (_) {
      source.add(HttpUploadFileProgressEvent(fileId: 'stalled', progress: .25));
      source.add(HttpUploadFileProgressEvent(fileId: 'stalled', progress: 0));
      source.add(HttpUploadFileProgressEvent(fileId: 'busy', progress: 1));
    });
    try {
      await expectation.timeout(const Duration(milliseconds: 400));
    } finally {
      timer.cancel();
      await source.close();
    }
  });

  test('repeated 100 percent progress cannot extend absolute publication timeout', () async {
    final source = StreamController<HttpUploadEvent>();
    final result = watchUploadEvents(
      source.stream,
      bodyIdleTimeout: const Duration(milliseconds: 50),
      publicationTimeout: const Duration(milliseconds: 100),
    ).toList();
    final expectation = expectLater(result, throwsA(isA<TimeoutException>()));
    source.add(HttpUploadFileStartedEvent(fileId: 'file'));
    source.add(HttpUploadFileProgressEvent(fileId: 'file', progress: 1));
    final timer = Timer.periodic(const Duration(milliseconds: 10), (_) {
      source.add(HttpUploadFileProgressEvent(fileId: 'file', progress: 1));
    });
    try {
      await expectation.timeout(const Duration(milliseconds: 400));
    } finally {
      timer.cancel();
      await source.close();
    }
  });

  test('a checksum retry begins a fresh bounded body phase', () async {
    final source = StreamController<HttpUploadEvent>();
    final result = watchUploadEvents(
      source.stream,
      bodyIdleTimeout: const Duration(milliseconds: 60),
      publicationTimeout: const Duration(milliseconds: 800),
    ).toList();
    final expectation = expectLater(result, throwsA(isA<TimeoutException>()));
    source.add(HttpUploadFileStartedEvent(fileId: 'file'));
    source.add(HttpUploadFileProgressEvent(fileId: 'file', progress: 1));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    source.add(HttpUploadFileStartedEvent(fileId: 'file'));
    try {
      await expectation.timeout(const Duration(milliseconds: 350));
    } finally {
      await source.close();
    }
  });

  test('a totally silent worker remains bounded', () async {
    final source = StreamController<HttpUploadEvent>();
    final result = watchUploadEvents(
      source.stream,
      bodyIdleTimeout: const Duration(milliseconds: 20),
      publicationTimeout: const Duration(milliseconds: 500),
    ).toList();
    await expectLater(result, throwsA(isA<TimeoutException>()));
    await source.close();
  });
}
