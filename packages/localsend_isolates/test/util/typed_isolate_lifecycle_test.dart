import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:typed_isolates/typed_isolates.dart';

Future<void> _worker(Stream<IsolateTask<int>> requests, void Function(IsolateTaskStreamResult<int>) reply, int _) async {
  await for (final task in requests) {
    if (task.data < 0) Isolate.exit();
    reply(IsolateTaskStreamResult.event(id: task.id, data: task.data));
    reply(IsolateTaskStreamResult.done(id: task.id));
  }
}

void main() {
  test('synchronous send failure terminates only that task, then the next request succeeds', () async {
    final connector = await TypedIsolates.startIsolate<IsolateTaskStreamResult<int>, IsolateTask<int>, int>(task: _worker, param: 0);
    addTearDown(() => connector.isolate.kill());
    final failed = connector.convertResponseToStream(taskId: 99, send: () => throw StateError('cannot send'));
    await expectLater(failed, emitsInOrder([emitsError(isA<StateError>()), emitsDone]));
    expect(await connector.sendTaskAndListenStream(task: 7).toList().timeout(const Duration(seconds: 3)), [7]);
  });

  test('an isolate exit completes pending tasks with an error instead of waiting indefinitely', () async {
    final connector = await TypedIsolates.startIsolate<IsolateTaskStreamResult<int>, IsolateTask<int>, int>(task: _worker, param: 0);
    addTearDown(() => connector.isolate.kill());
    await expectLater(
      connector.sendTaskAndListenStream(task: -1).timeout(const Duration(seconds: 3)),
      emitsInOrder([emitsError(isA<StateError>()), emitsDone]),
    );
    expect(connector.isClosed, isTrue);
  });
}
