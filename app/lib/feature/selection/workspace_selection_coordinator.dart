import 'package:localsend_app/feature/selection/source_references.dart';
import 'package:localsend_app/model/cross_file.dart';

/// Application workspace decisions about commits and the other pane's
/// current receipt preview; the selection reducer itself only combines files.
class WorkspaceSelectionCoordinator {
  WorkspaceSelectionCoordinator({required this._references, required this._clearReceivePreview, required this._scheduleCacheCleanup});

  final SourceReferences _references;
  final void Function() _clearReceivePreview;
  final void Function() _scheduleCacheCleanup;

  void commit(List<CrossFile> files, {required bool replace, required bool hasIncoming}) {
    _references.replaceDraft(files);
    if (replace && hasIncoming) _clearReceivePreview();
  }

  void removed(List<CrossFile> files) {
    _references.replaceDraft(files);
    if (files.isEmpty) _scheduleCacheCleanup();
  }

  void cleared(List<CrossFile> files, {required bool allowUndo}) {
    _references.replaceDraft(files);
    // Preserve legacy cleanup scheduling until the R3 active-source audit.
    if (!allowUndo) _scheduleCacheCleanup();
  }

  void restored(List<CrossFile> files) => _references.replaceDraft(files);
}
