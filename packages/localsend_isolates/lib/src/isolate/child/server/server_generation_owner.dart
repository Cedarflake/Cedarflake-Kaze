import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/child/server/receive_session_coordinator.dart';
import 'package:localsend_isolates/src/task/server/http_server.dart';
import 'package:localsend_isolates/src/task/server/storage/file_publisher.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_work_limiter.dart';
import 'package:logging/logging.dart';

final _logger = Logger('ServerGenerationOwner');

/// An actual listener and the receive owner whose jobs may outlive that
/// listener. No later server replaces its native handle or receive queues.
class ServerWorkerGeneration {
  ServerWorkerGeneration(this.server, this.receive);
  final HttpServerService server;
  final ReceiveSessionCoordinator receive;
  late final Stream<RsServerEvent> events;
  bool stopping = false;
}

/// Serializes child lifecycle commands while allowing each generation's event
/// loop and receipt jobs to execute independently. One limiter is shared by
/// all generations of this isolate, including unsettled retired operations.
class ServerGenerationOwner {
  ServerGenerationOwner({
    HttpServerService Function()? createServer,
    ReceiveWorkLimiter? workLimiter,
    this.journalRoot,
    this.retirementTimeout = const Duration(seconds: 5),
    this.publish = publishVerifiedFile,
  }) : _createServer = createServer ?? HttpServerService.new,
       _workLimiter = workLimiter ?? ReceiveWorkLimiter.shared;

  final HttpServerService Function() _createServer;
  final ReceiveWorkLimiter _workLimiter;
  final String? journalRoot;
  final Duration retirementTimeout;
  final VerifiedFilePublisher publish;
  Future<void> _tail = Future.value();
  ServerWorkerGeneration? _active;
  ServerWorkerGeneration? get active => _active;

  Future<T> _serialize<T>(Future<T> Function() work) {
    final result = _tail.then((_) => work());
    _tail = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return result;
  }

  Future<ServerWorkerGeneration> start(Future<Stream<RsServerEvent>> Function(HttpServerService) open) => _serialize(() async {
    if (_active != null) throw StateError('Previous native listener has not stopped');
    final server = _createServer();
    final generation = ServerWorkerGeneration(
      server,
      ReceiveSessionCoordinator(server, journalRoot: journalRoot, workLimiter: _workLimiter, retirementTimeout: retirementTimeout, publish: publish),
    );
    _active = generation;
    try {
      generation.events = await open(server);
      return generation;
    } catch (error, stack) {
      generation.stopping = true;
      try {
        await generation.receive.stop();
        if (identical(_active, generation)) _active = null;
      } catch (stopError, stopStack) {
        // Do not allow another listener while partial native startup is
        // unconfirmed. An explicit stop can retry this exact generation.
        _logger.warning('Could not retire failed native listener start', stopError, stopStack);
      }
      Error.throwWithStackTrace(error, stack);
    }
  });

  Future<void> stop() => _serialize(() async {
    final generation = _active;
    if (generation == null) return;
    generation.stopping = true;
    await generation.receive.stop();
    if (identical(_active, generation)) _active = null;
  });
}
