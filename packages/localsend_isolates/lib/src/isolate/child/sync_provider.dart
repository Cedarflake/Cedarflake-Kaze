import 'package:localsend_isolates/src/isolate/dto/sync_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_isolates/src/isolate/dto/sync_provider.dart';

final syncProvider = ReduxProvider<SyncService, SyncState>((ref) {
  throw 'Not initialized';
});

class SyncService extends ReduxNotifier<SyncState> {
  final SyncState initial;

  SyncService({
    required this.initial,
  });

  @override
  SyncState init() => initial;
}

class UpdateSyncStateAction extends ReduxAction<SyncService, SyncState> {
  final SyncState newState;

  UpdateSyncStateAction(this.newState);

  @override
  SyncState reduce() {
    return newState;
  }
}
