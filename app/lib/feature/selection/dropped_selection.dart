import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// A desktop drop replaces the draft after successful import; the legacy
/// non-desktop drop adds directories before files. Classify the paths once
/// using asynchronous I/O, not during a widget event callback.
Future<bool> importDroppedSelection(Ref ref, List<XFile> files, {required bool replace}) async {
  final selection = ref.redux(selectedSendingFilesProvider);
  if (replace) {
    return selection.dispatchAsyncTakeResult(LoadSelectionFromArgsAction(files.map((file) => file.path).toList(), replace: true));
  }

  final directories = <XFile>[];
  final ordinaryFiles = <XFile>[];
  for (final file in files) {
    (await Directory(file.path).exists() ? directories : ordinaryFiles).add(file);
  }
  for (final directory in directories) {
    await selection.dispatchAsync(AddDirectoryAction(directory.path));
  }
  if (ordinaryFiles.isNotEmpty) {
    await selection.dispatchAsync(AddFilesAction(files: ordinaryFiles, converter: CrossFileConverters.convertXFile));
  }
  // The legacy drop selects Send whenever it completes, even if no files
  // were added. Desktop keeps the view unchanged after an empty import.
  return true;
}
