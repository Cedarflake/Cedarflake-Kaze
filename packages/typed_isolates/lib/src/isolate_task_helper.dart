import 'dart:async';

import 'package:typed_isolates/src/id_provider.dart';
import 'package:typed_isolates/src/isolate_helper.dart';
import 'package:typed_isolates/src/isolate_task.dart';
import 'package:typed_isolates/src/isolate_task_result.dart';

/// Helpers for connectors whose child isolate replies with
/// [IsolateTaskStreamResult]s (the request / streamed-response pattern).
extension IsolateTaskStreamConnector<R, S> on IsolateConnector<IsolateTaskStreamResult<R>, S> {
  /// Listens to the responses of an already-sent task with [taskId] and
  /// transforms the [IsolateTaskStreamResult]s into a plain [Stream].
  Stream<R> convertResponseToStream({
    required int taskId,
    void Function()? send,
  }) {
    late StreamSubscription subscription;
    final controller = StreamController<R>(onCancel: () => subscription.cancel());
    void finish([Object? error, StackTrace? stack]) {
      if (controller.isClosed) return;
      if (error != null) controller.addError(error, stack);
      unawaited(subscription.cancel());
      unawaited(controller.close());
    }

    subscription = receiveFromIsolate.listen(
      (result) {
        if (controller.isClosed || result.id != taskId) return;
        if (result.data != null) {
          controller.add(result.data as R);
        } else if (result.done) {
          finish(result.error);
        }
      },
      onError: (Object e, StackTrace st) => finish(e, st),
      onDone: () => finish(StateError('Isolate closed before task $taskId completed')),
    );
    // Subscribe first, then send synchronously. An exception sending the task
    // must reach its own stream instead of escaping a detached microtask.
    try {
      send?.call();
    } catch (e, st) {
      finish(e, st);
    }
    return controller.stream;
  }
}

/// Helpers for connectors that send bare [IsolateTask]s (no envelope).
extension IsolateTaskConnector<R, T> on IsolateConnector<IsolateTaskStreamResult<R>, IsolateTask<T>> {
  /// Sends a [task] to the isolate and transforms the responded
  /// [IsolateTaskStreamResult]s into a plain [Stream].
  ///
  /// The [task] is wrapped in an [IsolateTask] with a unique id (taken from
  /// [IdProvider.instance], or [taskId] if provided).
  ///
  /// If the connector sends a custom envelope instead of a bare [IsolateTask],
  /// wrap and send the task yourself and use [convertResponseToStream].
  Stream<R> sendTaskAndListenStream({
    required T task,
    int? taskId,
  }) {
    final isolateTask = IsolateTask(
      id: taskId ?? IdProvider.instance.getNextId(),
      data: task,
    );

    return convertResponseToStream(taskId: isolateTask.id, send: () => sendToIsolate(isolateTask));
  }
}
