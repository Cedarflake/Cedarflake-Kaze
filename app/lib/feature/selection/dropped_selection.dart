import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// A desktop drop replaces the draft after successful import; the legacy
/// non-desktop drop adds directories before files. Classify the paths once
/// using asynchronous I/O, not during a widget event callback.
Future<bool> importDroppedSelection(Ref ref, List<DroppedSource> files, {required bool replace}) async {
  final selection = ref.redux(selectedSendingFilesProvider);
  if (replace) {
    return selection.dispatchAsyncTakeResult(LoadSelectionFromArgsAction(files.map((file) => file.path).toList(), replace: true));
  }

  final sources = await ref.read(selectionSourceProvider).classifyDropped(files);
  for (final directory in sources.directories) {
    await selection.dispatchAsync(AddDirectoryAction(directory));
  }
  if (sources.files.isNotEmpty) {
    await selection.dispatchAsync(AddFilesAction(files: sources.files, converter: (file) => file.readFile()));
  }
  // The legacy drop selects Send whenever it completes, even if no files
  // were added. Desktop keeps the view unchanged after an empty import.
  return true;
}
