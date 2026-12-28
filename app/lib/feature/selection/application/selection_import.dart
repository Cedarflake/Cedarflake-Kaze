import 'dart:typed_data';

import 'package:localsend_app/feature/selection/domain/draft_order.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/file_access_issue.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_isolates/model/file_type.dart';

abstract interface class PickerDraft {
  bool get isCurrent;
  List<CrossFile>? get committed;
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
  final List<CrossFile> Function(List<CrossFile> files, {required bool replace}) _apply;

  // The caller needs this pick's exact draft, including any earlier appends.
  List<CrossFile>? _committed;
  @override
  List<CrossFile>? get committed => _committed;

  @override
  bool get isCurrent => _active() && _edit.current;

  bool ownsResult(List<CrossFile> live) => committed == null ? isCurrent : identical(committed, live);

  bool commit(List<CrossFile> items) {
    if (items.isEmpty || !_active() || !_edit.accept()) return false;
    _committed = _apply(items, replace: _edit.replace);
    return true;
  }

  @override
  Future<bool> files(Iterable<PickedFile> readers) async {
    final items = <CrossFile>[];
    // Native media readers must run serially (photo_manager issue 589).
    for (final read in readers) {
      if (!isCurrent) return false;
      items.add(await read());
    }
    if (!isCurrent) return false;
    if (!_edit.replace) {
      items.removeWhere((file) => file.fromClipboard && file.path != null && !_edit.claimClipboardPath(file.path!));
    }
    return commit(items);
  }

  @override
  Future<bool> directory(String path) async => isCurrent && commit(await _source.readDirectory(path));

  @override
  void text(String message, {required bool fromClipboard}) {
    commit([messageFile(message, fromClipboard: fromClipboard)]);
  }

  @override
  void clipboardImage(Uint8List bytes, String name) {
    commit([binarySelection(bytes, name, FileType.image, fromClipboard: true)]);
  }

  // Hand-off reads can finish after another selection. Only their own
  // committed draft can open Send, and obsolete failures stay silent.
  Future<PickerFeedback?> arguments(List<String> args) async {
    if (!isCurrent) return null;
    final LaunchSelection result;
    try {
      result = await _source.readArguments(args);
    } catch (error) {
      return _readFailure(error);
    }
    if (!isCurrent) return null;
    if (result.files.isEmpty) {
      if (result.missing) return PickerFeedback.readFailed;
      return result.emptyFolder ? PickerFeedback.emptyFolder : null;
    }
    if (!commit(result.files)) return null;
    return result.missing ? PickerFeedback.unreadableSelection : null;
  }

  Future<PickerFeedback?> drop(List<DroppedSource> items) async {
    if (_edit.replace) return arguments(items.map((file) => file.path).toList());
    if (!isCurrent) return null;
    try {
      final sources = await _source.classifyDropped(items);
      for (final path in sources.directories) {
        if (!isCurrent) return null;
        await directory(path);
      }
      if (sources.files.isNotEmpty) await files(sources.files.map((file) => file.readFile));
      return isCurrent && committed == null && sources.directories.isNotEmpty ? PickerFeedback.emptyFolder : null;
    } catch (error) {
      return _readFailure(error);
    }
  }

  PickerFeedback? _readFailure(Object error) {
    if (!isCurrent) return null;
    if (committed != null) return PickerFeedback.unreadableSelection;
    return switch (FileAccessIssue.identify(error)) {
      FileAccessIssue.permission => PickerFeedback.permission,
      FileAccessIssue.storage => PickerFeedback.storageFull,
      _ => PickerFeedback.readFailed,
    };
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
  final byPath = <String, int>{
    for (final (index, item) in result.indexed) ?item.path: index,
  };
  for (final file in incoming) {
    final path = file.path;
    if (file.asset != null) {
      if (result.any((other) => other.isSameFile(otherFile: file))) continue;
    } else if (byPath[path] case final index?) {
      // A fresh paste can refer to a replacement file at the same path.
      // Never turn a regular pick into a clipboard delivery.
      if (file.fromClipboard && result[index].fromClipboard) result[index] = file;
      continue;
    }
    if (path != null) byPath[path] = result.length;
    result.add(file);
  }

  return List.unmodifiable(result);
}
