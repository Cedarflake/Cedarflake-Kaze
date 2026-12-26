// Modified by Cedarflake for Kaze: deduplicate media across selection sources.

import 'dart:typed_data';

import 'package:localsend_app/feature/selection/workspace_selection_coordinator.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_app/model/cross_file_message.dart';

/// Manages files selected for sending.
/// Will stay alive even after a session has been completed to send the same files to another device.
final selectedSendingFilesProvider = ReduxProvider<SelectedSendingFilesNotifier, List<CrossFile>>((ref) {
  return SelectedSendingFilesNotifier(source: ref.read(selectionSourceProvider), workspace: ref.read(workspaceSelectionCoordinatorProvider));
});

class SelectedSendingFilesNotifier extends ReduxNotifier<List<CrossFile>> {
  SelectedSendingFilesNotifier({required this._source, required this._workspace});

  final SelectionSource _source;
  final WorkspaceSelectionCoordinator _workspace;

  @override
  List<CrossFile> init() => [];

  /// Commit each pick once, only after its contents have been read successfully.
  List<CrossFile> combine(Iterable<CrossFile> incoming, {required bool replace}) {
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

  /// Commit pure selection first; workspace policy receives explicit success.
  List<CrossFile> commit(Iterable<CrossFile> incoming, {required bool replace}) {
    final result = combine(incoming, replace: replace);
    _workspace.commit(result, replace: replace, hasIncoming: incoming.isNotEmpty);
    return result;
  }
}

/// Adds a message.
class AddMessageAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String message;
  final int? index;
  final bool replace;

  final bool fromClipboard;

  AddMessageAction({
    this.fromClipboard = false,
    this.replace = false,
    required this.message,
    this.index,
  });

  @override
  List<CrossFile> reduce() {
    final file = messageFile(message, fromClipboard: fromClipboard);
    if (replace) return notifier.commit([file], replace: true);
    final result = List<CrossFile>.unmodifiable([...state]..insert(index ?? state.length, file));
    notifier._workspace.updateDraft(result);
    return result;
  }
}

/// Updates a message.
class UpdateMessageAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String message;
  final int index;

  UpdateMessageAction({
    required this.message,
    required this.index,
  });

  @override
  List<CrossFile> reduce() {
    dispatch(RemoveSelectedFileAction(index));
    dispatch(AddMessageAction(message: message, index: index));
    return state;
  }
}

/// Adds a binary file to the list.
/// During the sending process, the file will be read from the memory.
class AddBinaryAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final Uint8List bytes;
  final FileType fileType;
  final String fileName;

  final bool replace;

  final bool fromClipboard;

  AddBinaryAction({
    this.fromClipboard = false,
    this.replace = false,
    required this.bytes,
    required this.fileType,
    required this.fileName,
  });

  @override
  List<CrossFile> reduce() {
    final file = CrossFile(
      name: fileName,
      fromClipboard: fromClipboard,
      fileType: fileType,
      size: bytes.length,
      thumbnail: fileType == FileType.image ? bytes : null,
      asset: null,
      path: null,
      bytes: bytes,
      lastModified: null,
      lastAccessed: null,
    );

    return notifier.commit([file], replace: replace);
  }
}

/// Adds one or more files to the list.
class AddFilesAction<T> extends AsyncReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final Iterable<T> files;
  final Future<CrossFile> Function(T) converter;

  final bool replace;

  AddFilesAction({
    this.replace = false,
    required this.files,
    required this.converter,
  });

  @override
  Future<List<CrossFile>> reduce() async {
    final newFiles = <CrossFile>[];
    for (final file in files) {
      // we do it sequential because there are bugs
      //  https://github.com/fluttercandies/flutter_photo_manager/issues/589

      newFiles.add(await converter(file));
    }
    return notifier.commit(newFiles, replace: replace);
  }
}

class AddDirectoryAction extends AsyncReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String directoryPath;
  final bool replace;

  AddDirectoryAction(this.directoryPath, {this.replace = false});

  @override
  Future<List<CrossFile>> reduce() async {
    final files = await notifier._source.readDirectory(directoryPath);
    return notifier.commit(files, replace: replace);
  }
}

/// A newer selection can contain a replacement with the same name and size.
class RemoveStaleClipboardFiles extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final Set<CrossFile> missing;
  RemoveStaleClipboardFiles(this.missing);

  @override
  List<CrossFile> reduce() {
    final kept = state.where((file) => !file.fromClipboard || !missing.contains(file)).toList();
    if (kept.length == state.length) return state;
    final result = List<CrossFile>.unmodifiable(kept);
    notifier._workspace.updateDraft(result);
    return result;
  }
}

/// Removes a file at the given [index].
class RemoveSelectedFileAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final int index;

  RemoveSelectedFileAction(this.index);

  @override
  List<CrossFile> reduce() {
    return List<CrossFile>.unmodifiable([...state]..removeAt(index));
  }

  @override
  void after() {
    notifier._workspace.updateDraft(state);
  }
}

/// Loads the selection from the arguments of the app start.
/// Returns `true` if files were added.
class LoadSelectionFromArgsAction extends AsyncReduxActionWithResult<SelectedSendingFilesNotifier, List<CrossFile>, bool> {
  final List<String> args;

  final bool replace;

  LoadSelectionFromArgsAction(this.args, {this.replace = false});

  @override
  Future<(List<CrossFile>, bool)> reduce() async {
    final result = await notifier._source.readArguments(args);
    return (notifier.commit(result.files, replace: replace), result.filesAdded);
  }
}

/// Removes all files from the list.
class ClearSelectionAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  ClearSelectionAction({this.allowUndo = false});

  final bool allowUndo;

  @override
  List<CrossFile> reduce() {
    return allowUndo ? List<CrossFile>.unmodifiable([]) : const [];
  }

  @override
  void after() {
    notifier._workspace.updateDraft(state);
  }
}

class RestoreSelectionAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  RestoreSelectionAction(this.files);
  final List<CrossFile> files;

  @override
  List<CrossFile> reduce() {
    final result = state.isEmpty ? files : state;
    notifier._workspace.updateDraft(result);
    return result;
  }
}
