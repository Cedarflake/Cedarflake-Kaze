// Modified by Cedarflake for Kaze: propagate failed scans to the initiating action.
import 'package:localsend_isolates/src/isolate/child/main.dart';
import 'package:localsend_isolates/src/isolate/child/sync_provider.dart';
import 'package:localsend_isolates/src/isolate/dto/discovery_config.dart';
import 'package:localsend_isolates/src/isolate/dto/discovery_contract.dart';
import 'package:localsend_isolates/src/isolate/dto/send_to_isolate_data.dart';
import 'package:localsend_isolates/src/task/discovery/discovery.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:typed_isolates/typed_isolates.dart';

export 'package:localsend_isolates/src/isolate/dto/discovery_contract.dart';

/// Adapt authoritative synchronized state at the child dispatch boundary.
final _discoveryProvider = Provider((ref) {
  return DiscoveryService(
    configuration: () => DiscoveryConfig.fromSyncState(ref.read(syncProvider)),
    runningChanges: () =>
        ref.stream(syncProvider).where((event) => event.prev.serverRunning != event.next.serverRunning).map((event) => event.next.serverRunning),
  );
});

Future<void> setupDiscoveryIsolate(
  Stream<SendToIsolateData<IsolateTask<DiscoveryTask>>> receiveFromMain,
  void Function(IsolateTaskStreamResult<DiscoveryResult>) sendToMain,
  InitialData initialData,
) async {
  await setupChildIsolateHelper(
    debugLabel: 'DiscoveryIsolate',
    receiveFromMain: receiveFromMain,
    sendToMain: sendToMain,
    initialData: initialData,
    handler: (ref, task) async {
      switch (task.data) {
        case DiscoveryListenTask():
          await for (final observation in ref.read(_discoveryProvider).startListener()) {
            sendToMain(
              IsolateTaskStreamResult.event(
                id: task.id,
                data: DiscoveryEventResult(event: observation.event, restartId: observation.restartId),
              ),
            );
          }
          return;
        case DiscoveryAnnouncementTask():
          await ref.read(_discoveryProvider).sendAnnouncement();
          break;
        case DiscoveryStopTask():
          try {
            await ref.read(_discoveryProvider).stopListener();
          } catch (e) {
            sendToMain(IsolateTaskStreamResult.error(id: task.id, error: e.toString()));
            return;
          }
          break;
        case DiscoveryRestartTask():
          ref.read(_discoveryProvider).restartListener(restartId: task.id);
          break;
        case DiscoverySubnetScanTask data:
          await ref
              .read(_discoveryProvider)
              .scanSubnet(
                networkInterface: data.networkInterface,
                port: data.port,
                https: data.https,
              );
          break;
        case DiscoveryStagedScanTask data:
          try {
            await ref
                .read(_discoveryProvider)
                .discoverStaged(
                  favorites: data.favorites,
                  networkInterfaces: data.networkInterfaces,
                  port: data.port,
                  https: data.https,
                  grace: data.grace,
                );
          } catch (e) {
            sendToMain(IsolateTaskStreamResult.error(id: task.id, error: e.toString()));
            return;
          }
          break;
        case DiscoveryObserveInboundTask data:
          await ref.read(_discoveryProvider).observeInbound(data.device);
          break;
        case DiscoveryReportOutboundTask data:
          await ref.read(_discoveryProvider).reportOutbound(data.fingerprint, data.channel, error: data.error);
          break;
        case DiscoveryDeviceLogsTask data:
          try {
            final logs = await ref.read(_discoveryProvider).deviceLogs(data.fingerprint);
            sendToMain(
              IsolateTaskStreamResult.event(
                id: task.id,
                data: DiscoveryDeviceLogsResult(logs: logs),
              ),
            );
          } catch (e) {
            sendToMain(IsolateTaskStreamResult.error(id: task.id, error: e.toString()));
            return;
          }
          break;
      }
      sendToMain(
        IsolateTaskStreamResult.done(
          id: task.id,
        ),
      );
    },
  );
}
