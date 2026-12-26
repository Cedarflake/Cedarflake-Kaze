import 'package:flutter/foundation.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/util/native/pick_directory_path.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Presentation supplies the device capability to the native picker. Do not
/// initialize the Android device provider on other platforms.
Future<String?> pickDirectoryForApp(Ref ref) => pickDirectoryPath(
  androidSdkInt: defaultTargetPlatform == TargetPlatform.android ? ref.read(deviceRawInfoProvider).androidSdkInt : null,
);
