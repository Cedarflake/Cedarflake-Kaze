import 'package:flutter/services.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/dto/multicast_dto.dart';
import 'package:localsend_isolates/rust/api/server.dart';
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/server/server_event_projection.dart';
import 'package:localsend_isolates/src/isolate/child/server/server_generation_owner.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
import 'package:localsend_isolates/src/isolate/dto/http_server_contract.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:localsend_isolates/src/task/server/storage/receive_journal.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:typed_isolates/typed_isolates.dart';

final _serverGenerationOwnerProvider = Provider((_) => ServerGenerationOwner(journalRoot: receiveJournalRoot()));

Future<void> setupHttpServerIsolate(
  Stream<SendToIsolateData<IsolateTask<BaseHttpServerTask>>> receiveFromMain,
  void Function(IsolateTaskStreamResult<HttpServerEvent>) sendToMain,
  InitialData initialData,
) async {
  await setupChildIsolateHelper(
    debugLabel: 'HttpServerIsolate',
    receiveFromMain: receiveFromMain,
    sendToMain: sendToMain,
    initialData: initialData,
    init: (ref) async {
      // Initialize the platform method channel so SAF (file creation) and the
      // gallery plugin work inside this isolate.
      BackgroundIsolateBinaryMessenger.ensureInitialized(
        ref.read(syncProvider).rootIsolateToken as RootIsolateToken,
      );
      await recoverReceiveJournal(ref.read(_serverGenerationOwnerProvider).journalRoot);
    },
    handler: (ref, task) async {
      switch (task.data) {
        case HttpServerStartTask startTask:
          final syncState = ref.read(syncProvider);
          final owner = ref.read(_serverGenerationOwnerProvider);
          final ServerWorkerGeneration generation;
          try {
            generation = await owner.start(
              (server) => server.start(
                port: syncState.port,
                tls: syncState.protocol == ProtocolType.https
                    ? TlsConfig(
                        cert: syncState.securityContext.certificate,
                        privateKey: syncState.securityContext.privateKey,
                      )
                    : null,
                alias: syncState.alias,
                version: protocolVersion,
                deviceModel: syncState.deviceInfo.deviceModel,
                deviceType: syncState.deviceInfo.deviceType.toRust(),
                fingerprint: syncState.securityContext.certificateHash,
                pin: startTask.pin,
                verifyChecksums: startTask.verifyChecksums,
                web: startTask.web,
                showToken: startTask.showToken,
              ),
            );
          } catch (e) {
            // Starting failed (e.g. the port is already in use).
            // The error must be sendable across the isolate boundary.
            sendToMain(
              IsolateTaskStreamResult.error(
                id: task.id,
                error: e.humanErrorMessage,
              ),
            );
            return;
          }

          sendToMain(
            IsolateTaskStreamResult.event(
              id: task.id,
              data: HttpServerStartedEvent(),
            ),
          );

          void emit(HttpServerEvent data) {
            sendToMain(
              IsolateTaskStreamResult.event(
                id: task.id,
                data: data,
              ),
            );
          }

          try {
            await for (final event in generation.events) {
              final receive = generation.receive;
              switch (event) {
                case RsServerEvent_Register():
                  emit(projectServerEvent(event));
                case RsServerEvent_PrepareUpload():
                  await receive.onPrepareUpload(event, emit);
                case RsServerEvent_FileUpload():
                  receive.onFileUpload(event, emit);
                case RsServerEvent_SessionEnd():
                  receive.onSessionEnd(event, emit);
                case RsServerEvent_PrepareUploadAborted():
                  receive.onPrepareUploadAborted(event, emit);
                case RsServerEvent_CancelReceived():
                case RsServerEvent_WebPrepareDownload():
                case RsServerEvent_WebPrepareDownloadAborted():
                case RsServerEvent_WebFileDownload():
                case RsServerEvent_Show():
                  emit(projectServerEvent(event));
                case RsServerEvent_ListenerFailed():
                  receive.onListenerFailed();
                  emit(projectServerEvent(event));
              }
            }
          } finally {
            if (identical(owner.active, generation) && !generation.stopping) {
              emit(HttpServerListenerFailedEvent(error: 'Native server event stream ended'));
            }
            // This finally belongs only to its captured generation. Keep
            // its receipt emission route while its irrevocable jobs finish.
            await generation.receive.endEventStream();
            sendToMain(
              IsolateTaskStreamResult.done(
                id: task.id,
              ),
            );
          }
          return;
        case HttpServerStopTask _:
          try {
            await ref.read(_serverGenerationOwnerProvider).stop();
            sendToMain(IsolateTaskStreamResult.done(id: task.id));
          } catch (e) {
            sendToMain(IsolateTaskStreamResult.error(id: task.id, error: e.humanErrorMessage));
          }
          return;
        case HttpServerPrepareUploadDecisionTask decisionTask:
          await ref.read(_serverGenerationOwnerProvider).active?.receive.respondPrepareUpload(decisionTask);
          sendToMain(IsolateTaskStreamResult.done(id: task.id));
          return;
        case HttpServerCancelSessionTask cancelTask:
          await ref.read(_serverGenerationOwnerProvider).active?.receive.cancelSession(cancelTask.sessionId);
          return;
        case HttpServerPrepareDownloadDecisionTask decisionTask:
          await ref
              .read(_serverGenerationOwnerProvider)
              .active
              ?.server
              .respondPrepareDownload(
                sessionId: decisionTask.sessionId,
                accept: decisionTask.accept,
              );
          return;
        case HttpServerFileDownloadTargetTask targetTask:
          await ref
              .read(_serverGenerationOwnerProvider)
              .active
              ?.server
              .respondFileDownload(
                sessionId: targetTask.sessionId,
                fileId: targetTask.fileId,
                path: targetTask.path,
                fileDescriptor: targetTask.fileDescriptor,
              );
          return;
        case HttpServerFailFileDownloadTask failTask:
          await ref
              .read(_serverGenerationOwnerProvider)
              .active
              ?.server
              .failFileDownload(
                sessionId: failTask.sessionId,
                fileId: failTask.fileId,
              );
          return;
      }
    },
  );
}
