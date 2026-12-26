import 'package:localsend_app/feature/transfer/clipboard_retention.dart';
import 'package:localsend_app/feature/transfer/clipboard_sync.dart';
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/clipboard_host.dart';
import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

final clipboardHostProvider = Provider<ClipboardHost>((_) => NativeClipboardHost());
final clipboardPeersProvider = NotifierProvider<ClipboardPeers, Set<String>>((_) => ClipboardPeers());

/// Shared by the workspace and the share host. A favorite or a nickname
/// never implicitly grants permission to replace the system clipboard.
class ClipboardPeers extends Notifier<Set<String>> {
  late final _host = ref.read(clipboardHostProvider);
  ClipboardSync? _sync;
  ClipboardSync get sync => _sync ??= ClipboardSync(host: _host, enabled: (peer) => !disposed && state.contains(peer));
  ClipboardRetentionQueue? _retention;
  bool _saving = false;

  @override
  Set<String> init() => Set.unmodifiable(ref.read(persistenceProvider).getClipboardPeers());

  Future<bool> setEnabled(String fingerprint, bool enabled) async {
    if (_saving || fingerprint.trim().isEmpty) return false;
    _saving = true;
    final updated = {...state};
    if (enabled) {
      updated.add(fingerprint);
    } else {
      updated.remove(fingerprint);
      state = Set.unmodifiable(updated);
    }
    try {
      await ref.read(persistenceProvider).setClipboardPeers(updated);
      if (enabled && !disposed) state = Set.unmodifiable(updated);
      return true;
    } catch (e, st) {
      Logger('ClipboardPreferences').warning('Could not save clipboard permissions', e, st);
      return false;
    } finally {
      _saving = false;
    }
  }

  final _validating = Map<List<CrossFile>, Future<bool>>.identity();

  Future<bool> validate(List<CrossFile> snapshot) => _validating.putIfAbsent(snapshot, () async {
    try {
      final missing = await sync.missingFiles(snapshot);
      if (disposed) return false;
      if (missing.isEmpty) return true;
      ref.redux(selectedSendingFilesProvider).dispatch(RemoveStaleClipboardFiles(missing));
      ref.read(transferPresentationProvider).showMissingClipboardFile();
      return false;
    } finally {
      _validating.remove(snapshot)?.ignore();
    }
  });

  Future<void> startRetention(Set<String> Function() activePaths) async {
    final host = _host;
    if (!host.supportsFiles || disposed || _retention != null) return;
    final queue = _retention = ClipboardRetentionQueue(
      restore: host.deadlines,
      changes: host.changes,
      expire: (items) => host.expire(items, activePaths()),
      onRemoved: (paths) async {
        if (!disposed) await ref.redux(receiveHistoryProvider).dispatchAsync(ExpireClipboardFilesAction(paths));
      },
    );
    await queue.start();
  }

  void track(ClipboardRetention retention) => _retention?.track(retention);

  @override
  void dispose() {
    _retention?.dispose();
    _sync?.dispose();
    super.dispose();
  }
}
