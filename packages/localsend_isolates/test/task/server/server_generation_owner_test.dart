import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/rust/api/cancel.dart';
import 'package:localsend_isolates/rust/api/model.dart';
import 'package:localsend_isolates/rust/api/receive_journal.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/child/server/server_generation_owner.dart';
import 'package:localsend_isolates/src/isolate/dto/http_server_contract.dart';
import 'package:localsend_isolates/src/task/server/http_server.dart';
import 'package:localsend_isolates/src/task/server/storage/file_publisher.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_work_limiter.dart';
import 'package:localsend_isolates/util/file_hash.dart';
import 'package:localsend_isolates/util/rust_init.dart';
import 'package:path/path.dart' as p;

import '../../native_library.dart';

class _Server extends HttpServerService {
  final decisions = <(String, List<String>?)>[];
  final canceled = <String>[];
  final failed = <(String, String, String)>[];
  final acknowledged = <(String, String, String, String?)>[];
  final stopStarted = Completer<void>();
  Completer<void>? stopGate;
  bool failStop = false;
  int stops = 0;
  int writes = 0;
  Completer<void>? syncGate;
  RsReceiveEvent_Failed? writeFailure;
  final syncEntered = Completer<void>();
  String? targetPath;

  @override
  Future<void> respondPrepareUpload({required String sessionId, required List<String>? acceptedFileIds}) async {
    decisions.add((sessionId, acceptedFileIds));
  }

  @override
  Future<void> cancelSession({required String sessionId}) async => canceled.add(sessionId);

  @override
  Future<void> failFileUpload({required String sessionId, required String fileId, required String attemptId}) async {
    failed.add((sessionId, fileId, attemptId));
  }

  @override
  Stream<double> respondFileUpload({
    required String sessionId,
    required String fileId,
    required String attemptId,
    required String? path,
    required int? fileDescriptor,
    required int fileSize,
    JournalStage? journal,
  }) async* {
    writes++;
    targetPath = path;
    await File(path!).writeAsBytes([42], flush: true);
    yield 1;
    if (syncGate != null) {
      syncEntered.complete();
      await syncGate!.future;
    }
    if (writeFailure case final failure?) throw failure;
  }

  @override
  Future<void> ackFilePublication({required String sessionId, required String fileId, required String attemptId, required String? error}) async {
    acknowledged.add((sessionId, fileId, attemptId, error));
  }

  @override
  Future<void> stop() async {
    stops++;
    if (!stopStarted.isCompleted) stopStarted.complete();
    if (stopGate != null) await stopGate!.future;
    if (failStop) throw StateError('synthetic unacknowledged stop');
  }
}

FileDto _file(String name, {bool image = false}) => FileDto(
  id: 'same-file',
  fileName: name,
  size: BigInt.one,
  fileType: image ? 'image/png' : 'application/octet-stream',
);

RsServerEvent_PrepareUpload _prepare(String id, FileDto file) => RsServerEvent_PrepareUpload(
  sessionId: id,
  ip: '127.0.0.1',
  senderFingerprint: 'fixture',
  info: const RegisterDtoV2(
    alias: 'synthetic',
    version: '2.2',
    fingerprint: 'fixture',
    port: 53317,
    protocol: ProtocolType.http,
    download: false,
  ),
  files: {file.id: file},
);

HttpServerPrepareUploadDecisionTask _accept(String id, FileDto file, String directory, {bool gallery = false}) => HttpServerPrepareUploadDecisionTask(
  sessionId: id,
  config: HttpServerReceiveConfig(
    sessionId: id,
    localBatchId: 'batch-$id',
    senderAlias: 'fixture',
    fileNameMap: {file.id: file.fileName},
    destinationDirectory: directory,
    cacheDirectory: directory,
    saveToGallery: gallery,
    androidSdkInt: null,
  ),
);

RsServerEvent_FileUpload _upload(String id, FileDto file, String attempt) => RsServerEvent_FileUpload(
  sessionId: id,
  fileId: file.id,
  attemptId: attempt,
  file: file,
);

Future<Stream<RsServerEvent>> _open(HttpServerService _) async => const Stream.empty();

void main() {
  final library = nativeTestLibraryPath(requireEnvironment: true);
  final hasLibrary = library != null;
  setUpAll(() async {
    if (hasLibrary) await initRustLib(nativeLibraryPath: library);
  });

  test('only a grant permits publication, even after all bytes arrived', () async {
    const last = RsReceiveEvent.progress(progress: 1);
    const failure = RsReceiveEvent.failed(kind: RsReceiveFailureKind.failed, message: 'Checksum mismatch');
    final uncertain = isA<RsReceiveEvent_Failed>().having((event) => event.kind, 'kind', RsReceiveFailureKind.durabilityUncertain);
    await expectLater(receiveProgress(Stream.value(last)), emitsInOrder([1.0, emitsError(uncertain), emitsDone]));
    await expectLater(receiveProgress(Stream.error(StateError('bridge disconnected'))), emitsError(uncertain));
    await expectLater(receiveProgress(Stream.fromIterable([last, failure])), emitsInOrder([1.0, emitsError(same(failure)), emitsDone]));
    await expectLater(receiveProgress(Stream.fromIterable([last, const RsReceiveEvent.granted()])), emitsInOrder([1.0, emitsDone]));
  });

  test('child serializes overlapping start/stop and retains the exact failed stop until recovery', () async {
    final servers = [_Server(), _Server()];
    var created = 0;
    final owner = ServerGenerationOwner(createServer: () => servers[created++]);
    final startup = Completer<Stream<RsServerEvent>>();
    final entered = Completer<void>();
    final a = owner.start((_) {
      entered.complete();
      return startup.future;
    });
    await entered.future;
    final stopGate = Completer<void>();
    servers[0].stopGate = stopGate;
    final stopped = owner.stop();
    final b = owner.start(_open);
    startup.complete(const Stream.empty());
    final old = await a;
    await servers[0].stopStarted.future;
    expect(created, 1);
    expect(owner.active, same(old));
    stopGate.complete();
    await stopped;
    final current = await b;
    expect(current.server, same(servers[1]));
    expect(owner.active, same(current));

    servers[1].failStop = true;
    await expectLater(owner.stop(), throwsStateError);
    await expectLater(owner.start(_open), throwsStateError);
    expect(owner.active, same(current));
    servers[1].failStop = false;
    await owner.stop();
    expect(owner.active, isNull);
  });

  test('old generation retirement cannot clear B pending decision even if session IDs coincide', () async {
    final servers = [_Server(), _Server()];
    var created = 0;
    final owner = ServerGenerationOwner(createServer: () => servers[created++]);
    final a = await owner.start(_open);
    await a.receive.onPrepareUpload(_prepare('same-id', _file('a.bin')), (_) {});
    await owner.stop();
    final b = await owner.start(_open);
    await b.receive.onPrepareUpload(_prepare('same-id', _file('b.bin')), (_) {});
    await a.receive.endEventStream();
    await b.receive.respondPrepareUpload(HttpServerPrepareUploadDecisionTask(sessionId: 'same-id', config: null));
    expect(servers[0].decisions, isEmpty);
    expect(servers[1].decisions, [('same-id', null)]);
    await owner.stop();
  });

  test('expired pending decision cannot respond or clear another exact request', () async {
    final server = _Server();
    final owner = ServerGenerationOwner(createServer: () => server);
    final a = await owner.start(_open);
    final events = <HttpServerEvent>[];
    await a.receive.onPrepareUpload(_prepare('expired-a', _file('a.bin')), events.add);
    a.receive.onSessionEnd(const RsServerEvent_SessionEnd(sessionId: 'expired-a', reason: SessionEndReasonV2.expired), events.add);
    await a.receive.respondPrepareUpload(HttpServerPrepareUploadDecisionTask(sessionId: 'expired-a', config: null));
    expect(server.decisions, isEmpty);
    expect(events.whereType<HttpServerSessionEndEvent>().single.reason, ServerSessionEndReason.expired);

    await a.receive.onPrepareUpload(_prepare('b', _file('b.bin')), events.add);
    a.receive.onSessionEnd(const RsServerEvent_SessionEnd(sessionId: 'expired-a', reason: SessionEndReasonV2.expired), events.add);
    await a.receive.respondPrepareUpload(HttpServerPrepareUploadDecisionTask(sessionId: 'b', config: null));
    expect(server.decisions, [('b', null)]);
    await owner.stop();
  });

  test('retired A publication has its own receipt and ACK route while B is usable', () async {
    final directory = Directory((await Directory.systemTemp.createTemp('generation-owner-fixture-')).resolveSymbolicLinksSync());
    addTearDown(() async {
      for (final file in ['a.bin', 'b.bin']) {
        final target = File(p.join(directory.path, file));
        if (await target.exists()) await target.delete();
      }
      await directory.delete();
    });
    final servers = [_Server(), _Server()];
    var created = 0;
    final limiter = ReceiveWorkLimiter(maxInFlight: 2);
    final grantedA = Completer<void>();
    final releaseA = Completer<void>();
    addTearDown(() {
      if (!releaseA.isCompleted) releaseA.complete();
    });
    final owner = ServerGenerationOwner(
      createServer: () => servers[created++],
      workLimiter: limiter,
      publish:
          ({
            required target,
            required destinationDirectory,
            required fileName,
            required shouldSaveToGallery,
            required isImage,
            required createdDirectories,
          }) async {
            if (fileName == 'a.bin') {
              grantedA.complete();
              await releaseA.future;
            }
            return publishVerifiedFile(
              target: target,
              destinationDirectory: destinationDirectory,
              fileName: fileName,
              shouldSaveToGallery: shouldSaveToGallery,
              isImage: isImage,
              createdDirectories: createdDirectories,
            );
          },
    );
    final aFile = _file('a.bin');
    final a = await owner.start(_open);
    final aResult = Completer<HttpServerFileUploadResultEvent>();
    void emitA(HttpServerEvent event) {
      if (event is HttpServerFileUploadResultEvent) aResult.complete(event);
    }

    await a.receive.onPrepareUpload(_prepare('a', aFile), emitA);
    await a.receive.respondPrepareUpload(_accept('a', aFile, directory.path));
    a.receive.onFileUpload(_upload('a', aFile, 'attempt-a'), emitA);
    await Future.any<void>([
      grantedA.future,
      aResult.future.then<void>((event) => throw StateError('A grant was not reached: ${event.error ?? 'unexpected result'}')),
    ]).timeout(const Duration(seconds: 2));
    // The granted verified target is retained, not deleted to release port.
    await owner.stop().timeout(const Duration(seconds: 2));
    var aEnded = false;
    final aDrain = a.receive.endEventStream().then((_) => aEnded = true);
    final b = await owner.start(_open);
    final bFile = _file('b.bin');
    final bResult = Completer<HttpServerFileUploadResultEvent>();
    void emitB(HttpServerEvent event) {
      if (event is HttpServerFileUploadResultEvent) bResult.complete(event);
    }

    await b.receive.onPrepareUpload(_prepare('b', bFile), emitB);
    await b.receive.respondPrepareUpload(_accept('b', bFile, directory.path));
    b.receive.onFileUpload(_upload('b', bFile, 'attempt-b'), emitB);
    expect((await bResult.future.timeout(const Duration(seconds: 2))).receipt?.localBatchId, 'batch-b');
    expect(aEnded, isFalse);
    expect(aResult.isCompleted, isFalse);
    await Future<void>.delayed(Duration.zero);
    final spare = limiter.acquire(platform: false);
    expect(() => limiter.acquire(platform: false), throwsStateError);
    releaseA.complete();
    expect((await aResult.future.timeout(const Duration(seconds: 2))).receipt?.localBatchId, 'batch-a');
    await aDrain.timeout(const Duration(seconds: 2));
    limiter.acquire(platform: false).release();
    spare.release();
    expect(servers[0].acknowledged, [('a', 'same-file', 'attempt-a', null)]);
    expect(servers[1].acknowledged, [('b', 'same-file', 'attempt-b', null)]);
    expect(File(p.join(directory.path, 'a.bin')).readAsBytesSync(), [42]);
    expect(File(p.join(directory.path, 'b.bin')).readAsBytesSync(), [42]);
    expect(owner.active, same(b));
    await owner.stop();
    await b.receive.endEventStream();
  }, skip: !hasLibrary);

  test('ordinary write failures cannot retain a target or report cancellation by diagnostic text', () async {
    final directory = Directory((await Directory.systemTemp.createTemp('receive-error-fixture-')).resolveSymbolicLinksSync());
    addTearDown(directory.delete);
    for (final message in ['Receive work durability uncertain: ordinary failure', 'Upload cancelled by receiver']) {
      final server = _Server()..writeFailure = RsReceiveEvent_Failed(kind: RsReceiveFailureKind.failed, message: message);
      final owner = ServerGenerationOwner(createServer: () => server);
      final handle = await owner.start(_open);
      final file = _file('failed.bin');
      final result = Completer<HttpServerFileUploadResultEvent>();
      void emit(HttpServerEvent event) {
        if (event is HttpServerFileUploadResultEvent) result.complete(event);
      }

      await handle.receive.onPrepareUpload(_prepare('a', file), emit);
      await handle.receive.respondPrepareUpload(_accept('a', file, directory.path));
      handle.receive.onFileUpload(_upload('a', file, 'attempt-a'), emit);
      final failure = await result.future.timeout(const Duration(seconds: 2));
      await owner.stop();
      await handle.receive.endEventStream();
      expect(failure.error, message);
      expect(failure.cancelled, isFalse);
      expect(failure.path, isNull);
      expect(failure.receipt, isNull);
      expect(server.acknowledged, isEmpty);
      expect(File(server.targetPath!).existsSync(), isFalse);
    }
  }, skip: !hasLibrary);

  test('stop deadline followed by native durability uncertainty retains complete owned staging while B succeeds', () async {
    final directory = Directory((await Directory.systemTemp.createTemp('uncertain-receive-fixture-')).resolveSymbolicLinksSync());
    final servers = [_Server(), _Server()];
    servers[0].syncGate = Completer<void>();
    servers[0].writeFailure = const RsReceiveEvent_Failed(kind: RsReceiveFailureKind.durabilityUncertain, message: 'sync failed after close');
    var created = 0;
    final owner = ServerGenerationOwner(
      createServer: () => servers[created++],
      retirementTimeout: const Duration(milliseconds: 30),
    );
    Future<void>? aDrain;
    addTearDown(() async {
      if (!servers[0].syncGate!.isCompleted) servers[0].syncGate!.complete();
      if (aDrain != null) await aDrain.timeout(const Duration(seconds: 2));
      for (final name in ['uncertain.bin', 'healthy.bin']) {
        final file = File(p.join(directory.path, name));
        if (await file.exists()) await file.delete();
      }
      final stage = servers[0].targetPath;
      if (stage != null && p.isWithin(directory.path, stage)) {
        final file = File(stage);
        if (await file.exists()) await file.delete();
        final stageDirectory = Directory(p.dirname(stage));
        if (await stageDirectory.exists()) await stageDirectory.delete();
      }
      await directory.delete();
    });

    final a = await owner.start(_open);
    final aFile = _file('uncertain.bin');
    final aResult = Completer<HttpServerFileUploadResultEvent>();
    void emitA(HttpServerEvent event) {
      if (event is HttpServerFileUploadResultEvent) aResult.complete(event);
    }

    await a.receive.onPrepareUpload(_prepare('a', aFile), emitA);
    await a.receive.respondPrepareUpload(_accept('a', aFile, directory.path));
    a.receive.onFileUpload(_upload('a', aFile, 'attempt-a'), emitA);
    await servers[0].syncEntered.future.timeout(const Duration(seconds: 2));
    final stage = servers[0].targetPath!;
    expect(p.isWithin(directory.path, stage), isTrue);
    expect(File(stage).readAsBytesSync(), [42]);
    final hashBeforeStop = await calculateFileHash(path: stage, bytes: null, cancelToken: createCancellationToken());
    expect(hashBeforeStop, await calculateFileHash(path: null, bytes: [42], cancelToken: createCancellationToken()));
    await owner.stop().timeout(const Duration(seconds: 2));
    expect(servers[0].stops, 1);
    expect(File(stage).existsSync(), isTrue);
    expect(aResult.isCompleted, isFalse);
    aDrain = a.receive.endEventStream();

    final b = await owner.start(_open);
    final bFile = _file('healthy.bin');
    final bResult = Completer<HttpServerFileUploadResultEvent>();
    void emitB(HttpServerEvent event) {
      if (event is HttpServerFileUploadResultEvent) bResult.complete(event);
    }

    await b.receive.onPrepareUpload(_prepare('b', bFile), emitB);
    await b.receive.respondPrepareUpload(_accept('b', bFile, directory.path));
    b.receive.onFileUpload(_upload('b', bFile, 'attempt-b'), emitB);
    expect((await bResult.future.timeout(const Duration(seconds: 2))).receipt?.localBatchId, 'batch-b');

    servers[0].syncGate!.complete();
    final uncertain = await aResult.future.timeout(const Duration(seconds: 2));
    await aDrain.timeout(const Duration(seconds: 2));
    expect(uncertain.error, contains('sync failed after close'));
    expect(uncertain.path, stage);
    expect(uncertain.receipt, isNull);
    expect(uncertain.cancelled, isFalse);
    expect(servers[0].acknowledged, isEmpty);
    expect(File(stage).readAsBytesSync(), [42]);
    expect(await calculateFileHash(path: stage, bytes: null, cancelToken: createCancellationToken()), hashBeforeStop);
    expect(File(p.join(directory.path, 'uncertain.bin')).existsSync(), isFalse);
    expect(File(p.join(directory.path, 'healthy.bin')).readAsBytesSync(), [42]);
    expect(owner.active, same(b));
    await owner.stop();
    await b.receive.endEventStream();
  }, skip: !hasLibrary);
  test('retired platform permit still limits next generation before another target is created', () async {
    final limiter = ReceiveWorkLimiter(maxPlatform: 1);
    final lease = limiter.acquire(platform: true);
    addTearDown(lease.release);
    final servers = [_Server(), _Server()];
    var created = 0;
    final owner = ServerGenerationOwner(createServer: () => servers[created++], workLimiter: limiter);
    final a = await owner.start(_open);
    await owner.stop();
    await a.receive.endEventStream();
    final b = await owner.start(_open);
    final file = _file('synthetic.png', image: true);
    final failed = Completer<HttpServerFileUploadResultEvent>();
    void emit(HttpServerEvent event) {
      if (event is HttpServerFileUploadResultEvent) failed.complete(event);
    }

    await b.receive.onPrepareUpload(_prepare('b', file), emit);
    await b.receive.respondPrepareUpload(_accept('b', file, 'content://fixture/never-open', gallery: true));
    b.receive.onFileUpload(_upload('b', file, 'attempt-b'), emit);
    final result = await failed.future.timeout(const Duration(seconds: 2));
    expect(result.receipt, isNull);
    expect(result.error, contains('Too many unresolved platform publications'));
    expect(servers[1].failed, [('b', 'same-file', 'attempt-b')]);
    expect(servers[1].writes, 0);
    await owner.stop();
    await b.receive.endEventStream();
  });
}
