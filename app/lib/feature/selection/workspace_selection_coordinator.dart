import 'package:localsend_app/feature/selection/application/source_references.dart';
import 'package:localsend_app/model/cross_file.dart';

/// Application workspace decisions about commits and the other pane's
/// current receipt preview; the selection reducer itself only combines files.
class WorkspaceSelectionCoordinator {
  WorkspaceSelectionCoordinator({required this._references, required this._clearReceivePreview});

  final SourceReferences _references;
  final void Function() _clearReceivePreview;

  void commit(List<CrossFile> files, {required bool replace, required bool hasIncoming}) {
    _references.replaceDraft(files);
    if (replace && hasIncoming) _clearReceivePreview();
  }

  void updateDraft(List<CrossFile> files) => _references.replaceDraft(files);
}
