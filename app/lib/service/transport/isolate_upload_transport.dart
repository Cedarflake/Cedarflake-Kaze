import 'dart:async';

import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:refena_flutter/refena_flutter.dart';

class IsolateUploadTransport implements UploadTransport {
  IsolateUploadTransport({required this._dispatcher, required this._workerState});

  final Dispatcher<IsolateController, ParentIsolateState> Function() _dispatcher;
  final ParentIsolateState Function() _workerState;
  bool _unhealthy = false;
  Future<void>? _recovery;

  @override
  Future<void>? recoverIfNeeded(bool Function() hasNoActiveJobs) {
    final pending = _recovery;
    if (pending != null) return _joinRecovery(pending, hasNoActiveJobs);
    final worker = _workerState().httpUpload;
    if ((_unhealthy || (worker?.isClosed ?? false)) && hasNoActiveJobs()) {
      try {
        final recovery = _dispatcher().dispatchAsync(IsolateRestartUploadAction());
        _recovery = recovery;
        return _finishRecovery(recovery);
      } catch (error, stack) {
        Error.throwWithStackTrace(_applicationError(error), stack);
      }
    }
    return null;
  }

  Future<void> _joinRecovery(Future<void> pending, bool Function() hasNoActiveJobs) async {
    try {
      await pending;
    } catch (error, stack) {
      Error.throwWithStackTrace(_applicationError(error), stack);
    }
    final recovery = recoverIfNeeded(hasNoActiveJobs);
    if (recovery != null) await recovery;
  }

  Future<void> _finishRecovery(Future<void> pending) async {
    try {
      await pending;
      _unhealthy = false;
    } catch (error, stack) {
      Error.throwWithStackTrace(_applicationError(error), stack);
    } finally {
      _recovery = null;
    }
  }

  @override
  UploadRun queue({required String? remoteSessionId, required List<UploadFile> files, required Device device}) {
    try {
      final result = _dispatcher().dispatchTakeResult(
        IsolateHttpUploadFilesAction(
          remoteSessionId: remoteSessionId,
          files: [
            for (final file in files)
              HttpUploadFile(
                remoteFileToken: file.remoteFileToken,
                fileId: file.fileId,
                filePath: file.filePath,
                fileBytes: file.fileBytes,
                fileSize: file.fileSize,
                clipboardSource: file.clipboardSource,
              ),
          ],
          device: device,
        ),
      );
      return UploadRun(
        taskId: result.taskId,
        events: result.events.handleError((Object error, StackTrace stack) => Error.throwWithStackTrace(_applicationError(error), stack)),
      );
    } catch (error, stack) {
      Error.throwWithStackTrace(_applicationError(error), stack);
    }
  }

  @override
  bool markUnhealthyIfNeeded({required Object error, required bool taskQueued}) {
    final unhealthy = error is TimeoutException || !taskQueued || (_workerState().httpUpload?.isClosed ?? false);
    if (unhealthy) _unhealthy = true;
    return unhealthy;
  }

  @override
  void cancel(int taskId) {
    try {
      _dispatcher().dispatch(IsolateHttpUploadCancelAction(taskId: taskId));
    } catch (error, stack) {
      _unhealthy = true;
      Error.throwWithStackTrace(_applicationError(error), stack);
    }
  }
}

/// Preserve the original message mapping at the native boundary. Keep
/// ordinary errors (especially TimeoutException) intact for workflow policy.
Object _applicationError(Object error) {
  final description = error.toString();
  final message = error.humanErrorMessage;
  return message == description ? error : PeerTransportFailure(message, description);
}
