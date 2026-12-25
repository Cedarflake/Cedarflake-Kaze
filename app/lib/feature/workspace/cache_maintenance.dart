import 'package:localsend_app/util/native/cache_helper.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Application lifecycle schedules the existing host cache maintenance.
class ClearCacheAction extends AsyncGlobalAction {
  @override
  Future<void> reduce() => clearNativeCache();
}
