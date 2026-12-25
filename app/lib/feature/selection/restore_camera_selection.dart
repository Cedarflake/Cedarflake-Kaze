import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/file_picker.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _logger = Logger('FilePickerHelper');

/// Android can reclaim the activity while the camera is in the foreground.
/// Restore the selected files without a page or picker dialog.
Future<bool> restoreCameraSelection(Ref ref) async {
  try {
    final photos = await readLostCameraPhotos();
    if (photos == null || photos.isEmpty) return false;
    await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: photos, converter: CrossFileConverters.convertXFile));
    return true;
  } catch (e) {
    _logger.warning('Could not restore camera result', e);
    return false;
  }
}
