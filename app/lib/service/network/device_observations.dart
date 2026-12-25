import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Bounded observation query. The page owns loading/error display; it does not
/// inspect worker lifetime or issue isolate commands itself.
Future<List<DeviceLog>> loadDeviceObservations(Ref ref, String fingerprint) {
  final discovery = ref.read(parentIsolateProvider).discovery;
  if (discovery == null || discovery.isClosed) {
    throw StateError('Discovery is unavailable');
  }
  return ref
      .redux(parentIsolateProvider)
      .dispatchAsyncTakeResult(IsolateDiscoveryDeviceLogsAction(fingerprint: fingerprint))
      .timeout(const Duration(seconds: 5));
}
