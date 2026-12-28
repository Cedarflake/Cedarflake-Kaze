import 'dart:typed_data';

import 'package:localsend_app/feature/selection/domain/draft_order.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_isolates/model/file_type.dart';

abstract interface class PickerDraft {
  Future<bool> files(Iterable<PickedFile> readers);
  Future<bool> directory(String path);
  void text(String message, {required bool fromClipboard});
  void clipboardImage(Uint8List bytes, String name);
}

/// Reserve the edit before the first native await. The reducer combines
/// with the live draft only when every item in this pick is ready.
final class SelectionImport implements PickerDraft {
  SelectionImport({required this._edit, required this._source, required this._active, required this._apply});

  final DraftEdit _edit;
  final SelectionSource _source;
  final bool Function() _active;
  final void Function(List<CrossFile> files, {required bool replace}) _apply;

  bool get _current => _active() && _edit.current;

  bool _commit(List<CrossFile> items) {
    if (items.isEmpty || !_active() || !_edit.accept()) return false;
    _apply(items, replace: _edit.replace);
    return true;
  }

  @override
  Future<bool> files(Iterable<PickedFile> readers) async {
    final items = <CrossFile>[];
    // Native media readers must run serially (photo_manager issue 589).
    for (final read in readers) {
      if (!_current) return false;
      items.add(await read());
    }
    return _commit(items);
  }

  @override
  Future<bool> directory(String path) async => _current && _commit(await _source.readDirectory(path));

  @override
  void text(String message, {required bool fromClipboard}) {
    _commit([messageFile(message, fromClipboard: fromClipboard)]);
  }

  @override
  void clipboardImage(Uint8List bytes, String name) {
    _commit([binarySelection(bytes, name, FileType.image, fromClipboard: true)]);
  }

  Future<bool> arguments(List<String> args) async {
    if (!_current) return false;
    final result = await _source.readArguments(args);
    if (!_current) return false;
    if (result.files.isNotEmpty) _commit(result.files);
    return result.filesAdded;
  }

  Future<bool> drop(List<DroppedSource> items) async {
    if (!_current) return false;
    if (_edit.replace) {
      // A launch may request Send for an existing directory. A desktop drop
      // only changes the active tab when there is a new draft to display.
      final result = await _source.readArguments(items.map((file) => file.path).toList());
      return _commit(result.files);
    }
    final sources = await _source.classifyDropped(items);
    for (final path in sources.directories) {
      if (!_current) return false;
      await directory(path);
    }
    if (sources.files.isNotEmpty) await files(sources.files.map((file) => file.readFile));
    // A non-desktop drop opens Send even for an empty directory.
    return _current;
  }
}

CrossFile binarySelection(Uint8List bytes, String name, FileType type, {required bool fromClipboard}) => CrossFile(
  name: name,
  fromClipboard: fromClipboard,
  fileType: type,
  size: bytes.length,
  thumbnail: type == FileType.image ? bytes : null,
  asset: null,
  path: null,
  bytes: bytes,
  lastModified: null,
  lastAccessed: null,
);

/// Commit each pick once, only after its contents have been read successfully.
List<CrossFile> combineSelection(List<CrossFile> state, Iterable<CrossFile> incoming, {required bool replace}) {
  if (incoming.isEmpty) return state;
  final result = <CrossFile>[if (!replace) ...state];
  final paths = result.map((item) => item.path).whereType<String>().toSet();
  for (final file in incoming) {
    if (file.asset != null) {
      if (result.any((other) => other.isSameFile(otherFile: file))) continue;
      if (file.path != null) paths.add(file.path!);
    } else if (file.path != null && !paths.add(file.path!)) {
      continue;
    }
    result.add(file);
  }

  return List.unmodifiable(result);
}
