import 'package:localsend_app/feature/selection/application/source_references.dart';
import 'package:localsend_app/feature/selection/application/workspace_selection_coordinator.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/util/native/selection_source.dart';
import 'package:refena_flutter/refena_flutter.dart';

final selectionSourceProvider = Provider<SelectionSource>((_) => const NativeSelectionSource());
final sourceReferencesProvider = Provider(
  (ref) => SourceReferences(
    onRelease: () {
      if (ref.container.exists(clipboardPeersProvider)) ref.notifier(clipboardPeersProvider).retryReleased();
    },
  ),
);

final workspaceSelectionCoordinatorProvider = Provider(
  (ref) => WorkspaceSelectionCoordinator(
    references: ref.read(sourceReferencesProvider),
    clearReceivePreview: () => ref.notifier(currentReceiveBatchProvider).clear(),
  ),
);
