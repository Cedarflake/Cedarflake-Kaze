import 'package:localsend_app/model/cross_file.dart';

/// One dropped item. Its host reader remains a callback; path classification
/// and conversion do not expose an XFile or platform plugin to application state.
class DroppedSource {
  const DroppedSource({required this.path, required this.readFile});
  final String path;
  final Future<CrossFile> Function() readFile;
}

typedef LaunchSelection = ({List<CrossFile> files, bool missing, bool emptyFolder});

abstract interface class SelectionSource {
  Future<List<CrossFile>> readDirectory(String path);
  Future<LaunchSelection> readArguments(List<String> args);
  Future<({List<String> directories, List<DroppedSource> files})> classifyDropped(List<DroppedSource> items);
}
