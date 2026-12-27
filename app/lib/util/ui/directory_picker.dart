import 'package:flutter/foundation.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/util/native/file_picker.dart' show NativePickerFailure, classifyPickerFailure;
import 'package:localsend_app/util/native/pick_directory_path.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Presentation supplies the device capability to the native picker. Do not
/// initialize the Android device provider on other platforms.
Future<String?> pickDirectoryForApp(Ref ref) async {
  try {
    return await pickDirectoryPath(
      androidSdkInt: defaultTargetPlatform == TargetPlatform.android ? ref.read(deviceRawInfoProvider).androidSdkInt : null,
    );
  } catch (error) {
    if (classifyPickerFailure(error) case NativePickerFailure.cancelled || NativePickerFailure.busy) return null;
    rethrow;
  }
}
