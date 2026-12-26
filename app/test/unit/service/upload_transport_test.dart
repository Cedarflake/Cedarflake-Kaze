import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/service/transport/isolate_upload_transport.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:refena_flutter/refena_flutter.dart';

class _SyncState extends Fake implements SyncState {}

class _Observer extends RefenaObserver {
  final actions = <Object>[];

  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(:final action)) actions.add(action);
  }
}

/// Refena reducer overrides are synchronous; inject the actual adapter's
/// worker-dispatch seam to control asynchronous restart completion.
class _RestartDispatcher extends Fake implements Dispatcher<IsolateController, ParentIsolateState> {
  _RestartDispatcher(this.snapshot, this.restart, {this.failCancel = false});
  final ParentIsolateState snapshot;
  final Future<ParentIsolateState> Function() restart;
  final bool failCancel;
  int restarts = 0;

  @override
  Future<ParentIsolateState> dispatchAsync(
    dynamic action, {
    String? debugOrigin,
  }) {
    expect(action, isA<IsolateRestartUploadAction>());
    restarts++;
    return restart();
  }

  @override
  ParentIsolateState dispatch(
    dynamic action, {
    String? debugOrigin,
  }) {
    expect(action, isA<IsolateHttpUploadCancelAction>().having((a) => a.taskId, 'taskId', 21));
    if (failCancel) throw StateError('cancel failed');
    return snapshot;
  }
}

void main() {
  test('worker queue keeps remote session, source bytes, file token, progress and exact cancellation task id', () async {
    final observer = _Observer();
    final events = StreamController<HttpUploadEvent>();
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateHttpUploadFilesAction: (state) => (state, IsolateHttpUploadActionResult(taskId: 42, events: events.stream)),
            IsolateHttpUploadCancelAction: null,
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final port = ref.read(uploadTransportProvider);
    final bytes = [1, 2, 3];
    const stamp = (modified: '2026-02-03T12:34:56Z', cachedModifiedMs: 1765000000000, identity: 'volume:source');
    final device = Device.empty.copyWith(fingerprint: 'synthetic peer', ip: '192.0.2.2');
    final run = port.queue(
      remoteSessionId: 'remote',
      files: [
        UploadFile(remoteFileToken: 'token', fileId: 'file-a', filePath: null, fileBytes: bytes, fileSize: 3),
        const UploadFile(
          remoteFileToken: 'second-token',
          fileId: 'file-b',
          filePath: 'fixture-file',
          fileBytes: null,
          fileSize: 123,
          clipboardSource: stamp,
        ),
      ],
      device: device,
    );
    final queued = observer.actions.whereType<IsolateHttpUploadFilesAction>().single;
    expect(queued.remoteSessionId, 'remote');
    expect(queued.device, same(device));
    expect(queued.files[0].fileBytes, same(bytes));
    expect(queued.files[0].clipboardSource, isNull);
    expect(queued.files[1].clipboardSource, stamp);
    expect((queued.files[0].fileId, queued.files[0].remoteFileToken, queued.files[0].fileSize), ('file-a', 'token', 3));
    expect((queued.files[1].filePath, queued.files[1].remoteFileToken, queued.files[1].fileSize), ('fixture-file', 'second-token', 123));
    expect(run.taskId, 42);
    final progress = HttpUploadFileProgressEvent(fileId: 'file-a', progress: .75);
    final received = expectLater(
      run.events,
      emitsInOrder([same(progress), emitsError(isA<PeerTransportFailure>().having((e) => e.message, 'message', '[410] canceled')), emitsDone]),
    );
    events.add(progress);
    events.addError(const RsHttpClientError_StatusCode(status: 410, message: 'canceled'));
    port.cancel(run.taskId);
    expect(observer.actions.whereType<IsolateHttpUploadCancelAction>().single.taskId, 42);
    await events.close();
    await received;
  });

  test('unhealthy worker is recovered only between active jobs and shares exactly one pending restart', () async {
    final gate = Completer<void>();
    final snapshot = ParentIsolateState.initial(_SyncState());
    final dispatcher = _RestartDispatcher(snapshot, () async {
      await gate.future;
      return snapshot;
    });
    final port = IsolateUploadTransport(dispatcher: () => dispatcher, workerState: () => snapshot);
    expect(port.recoverIfNeeded(() => true), isNull);
    expect(port.markUnhealthyIfNeeded(error: StateError('ordinary body failure'), taskQueued: true), isFalse);
    expect(port.markUnhealthyIfNeeded(error: TimeoutException('body deadline'), taskQueued: true), isTrue);
    expect(port.recoverIfNeeded(() => false), isNull, reason: 'active jobs must not be killed');
    expect(dispatcher.restarts, 0);
    final first = port.recoverIfNeeded(() => true);
    final second = port.recoverIfNeeded(() => true);
    expect(first, isNotNull);
    expect(second, isNotNull);
    expect(dispatcher.restarts, 1);
    gate.complete();
    await Future.wait([first!, second!]);
    expect(port.recoverIfNeeded(() => true), isNull);
    expect(dispatcher.restarts, 1);
  });

  test('a failed cancel or failed recovery keeps the next idle recovery available', () async {
    var restarts = 0;
    final snapshot = ParentIsolateState.initial(_SyncState());
    final dispatcher = _RestartDispatcher(snapshot, () async {
      if (++restarts == 1) throw StateError('restart failed');
      return snapshot;
    }, failCancel: true);
    final port = IsolateUploadTransport(dispatcher: () => dispatcher, workerState: () => snapshot);
    expect(() => port.cancel(21), throwsStateError);
    await expectLater(port.recoverIfNeeded(() => true), throwsStateError);
    await port.recoverIfNeeded(() => true);
    expect(restarts, 2);
    expect(port.recoverIfNeeded(() => true), isNull);
    expect(port.markUnhealthyIfNeeded(error: StateError('queue failed'), taskQueued: false), isTrue);
  });
}
