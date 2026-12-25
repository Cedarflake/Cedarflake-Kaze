import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Compatibility entry for workspace initialization. The same picker use case
/// owns recovery and native conversion even when no visual prompt exists.
Future<bool> restoreCameraSelection(Ref ref) => ref.read(selectionPickerWorkflowProvider).restoreCameraSelection();
