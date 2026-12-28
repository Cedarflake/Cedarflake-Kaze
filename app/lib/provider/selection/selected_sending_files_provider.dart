// Modified by Cedarflake for Kaze: deduplicate media across selection sources.

import 'dart:typed_data';

import 'package:localsend_app/feature/selection/application/selection_import.dart';
import 'package:localsend_app/feature/selection/application/workspace_selection_coordinator.dart';
import 'package:localsend_app/feature/selection/domain/draft_order.dart';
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

  final _order = DraftOrder();
  final SelectionSource _source;
  final WorkspaceSelectionCoordinator _workspace;

  @override
  List<CrossFile> init() => [];

  SelectionImport beginImport({required bool replace, bool Function()? whileActive}) => SelectionImport(
    edit: _order.begin(replace: replace),
    source: _source,
    active: () => !disposed && (whileActive?.call() ?? true),
    apply: (files, {required replace}) => redux.dispatch(_CommitImport(files, replace)),
  );

  List<CrossFile> _commit(List<CrossFile> files, {required bool replace}) {
    final result = combineSelection(state, files, replace: replace);
    _workspace.commit(result, replace: replace);
    return result;
  }
}

class _CommitImport extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  _CommitImport(this.files, this.replace);

  final List<CrossFile> files;
  final bool replace;

  @override
  List<CrossFile> reduce() => notifier._commit(files, replace: replace);
}

/// Adds a message.
class AddMessageAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String message;
  final bool replace;

  final bool fromClipboard;

  AddMessageAction({
    this.fromClipboard = false,
    this.replace = false,
    required this.message,
  });

  @override
  List<CrossFile> reduce() {
    final file = messageFile(message, fromClipboard: fromClipboard);
    notifier._order.begin(replace: replace).accept();
    if (replace) return notifier._commit([file], replace: true);
    final result = List<CrossFile>.unmodifiable([...state, file]);
    notifier._workspace.updateDraft(result);
    return result;
  }
}

/// An editor can outlive a replacement draft, even at the same list index.
class UpdateMessageAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String message;
  final CrossFile original;

  UpdateMessageAction({required this.message, required this.original});

  @override
  List<CrossFile> reduce() {
    final index = state.indexWhere((file) => identical(original, file));
    if (index < 0 || original.fileType != FileType.text || original.bytes == null) return state;
    final edited = [...state]..[index] = messageFile(message);
    notifier._order.discard();
    final result = List<CrossFile>.unmodifiable(edited);
    notifier._workspace.updateDraft(result);
    return result;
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
    final file = binarySelection(bytes, fileName, fileType, fromClipboard: fromClipboard);
    notifier._order.begin(replace: replace).accept();
    return notifier._commit([file], replace: replace);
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
    notifier._order.discard();
    final result = List<CrossFile>.unmodifiable(kept);
    notifier._workspace.updateDraft(result);
    return result;
  }
}

class RemoveSelectedFileAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final CrossFile file;

  RemoveSelectedFileAction(this.file);

  @override
  List<CrossFile> reduce() {
    final index = state.indexWhere((item) => identical(item, file));
    if (index < 0) return state;
    final kept = [...state]..removeAt(index);
    notifier._order.discard();
    return List<CrossFile>.unmodifiable(kept);
  }

  @override
  void after() {
    notifier._workspace.updateDraft(state);
  }
}

/// Removes all files from the list.
class ClearSelectionAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  ClearSelectionAction({this.allowUndo = false}) : _cancelReads = true;

  /// The completed send owns its visible draft, never the next pending pick.
  ClearSelectionAction.afterTransfer({this.allowUndo = false}) : _cancelReads = false;

  final bool allowUndo;
  final bool _cancelReads;

  @override
  List<CrossFile> reduce() {
    if (_cancelReads) notifier._order.discard();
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
    if (state.isEmpty) notifier._order.discard();
    final result = state.isEmpty ? files : state;
    notifier._workspace.updateDraft(result);
    return result;
  }
}
