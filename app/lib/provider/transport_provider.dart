import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/model/transport/signaling_transport.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/service/transport/isolate_discovery_transport.dart';
import 'package:localsend_app/service/transport/isolate_server_transport.dart';
import 'package:localsend_app/service/transport/isolate_upload_transport.dart';
import 'package:localsend_app/service/transport/isolate_worker_configuration.dart';
import 'package:localsend_app/service/transport/native_signaling_transport.dart';
import 'package:localsend_isolates/isolate.dart' show parentIsolateProvider;
import 'package:refena_flutter/refena_flutter.dart';

// Transport composition only: the production parent worker is initialized
// in config/init.dart; these bindings inject its narrow dispatcher/snapshot.
// Callers consume typed ports. Tests may supply the real worker or replace
// either port without making an application service resolve Refena state.
final discoveryTransportProvider = Provider<DiscoveryTransport>(
  (ref) => IsolateDiscoveryTransport(
    dispatcher: () => ref.redux(parentIsolateProvider),
    workerState: () => ref.read(parentIsolateProvider),
  ),
);

final workerConfigurationProvider = Provider<WorkerConfiguration>(
  (ref) => IsolateWorkerConfiguration(
    dispatcher: () => ref.redux(parentIsolateProvider),
    workerState: () => ref.read(parentIsolateProvider),
  ),
);

final uploadTransportProvider = Provider<UploadTransport>(
  (ref) => IsolateUploadTransport(
    dispatcher: () => ref.redux(parentIsolateProvider),
    workerState: () => ref.read(parentIsolateProvider),
  ),
);

final serverTransportProvider = Provider<ServerTransport>(
  (ref) => IsolateServerTransport.native(dispatcher: () => ref.redux(parentIsolateProvider)),
);

/// Construction is inert; the disabled feature never connects in startup.
final signalingTransportProvider = Provider<SignalingTransport>((_) => const NativeSignalingTransport());
