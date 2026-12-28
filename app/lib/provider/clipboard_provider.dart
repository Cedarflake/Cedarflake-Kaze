import 'package:localsend_app/feature/clipboard/application/clipboard_retention.dart';
import 'package:localsend_app/feature/clipboard/application/clipboard_sync.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/util/native/clipboard_host.dart';
import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

typedef ClipboardPeerState = ({Set<String> enabled, bool saving, Map<String, bool> unsaved});

final clipboardHostProvider = Provider<ClipboardHost>((_) => NativeClipboardHost());
final clipboardPeersProvider = NotifierProvider<ClipboardPeers, ClipboardPeerState>((_) => ClipboardPeers());

/// Shared by the workspace and the share host. A favorite or a nickname
/// never implicitly grants permission to replace the system clipboard.
class ClipboardPeers extends Notifier<ClipboardPeerState> {
  late final _host = ref.read(clipboardHostProvider);
  ClipboardSync? _sync;
  ClipboardSync get sync => _sync ??= ClipboardSync(host: _host, enabled: (peer) => !disposed && state.enabled.contains(peer));
  ClipboardRetentionQueue? _retention;

  @override
  ClipboardPeerState init() =>
      (enabled: Set<String>.unmodifiable(ref.read(persistenceProvider).getClipboardPeers()), saving: false, unsaved: const <String, bool>{});

  Future<void> setEnabled(String fingerprint, bool enabled) async {
    if (state.saving || fingerprint.trim().isEmpty) return;
    final updated = {...state.enabled};
    if (enabled) {
      updated.add(fingerprint);
    } else {
      updated.remove(fingerprint);
      _sync?.revoke(fingerprint);
    }
    // Disable immediately, even when the persistent store is unavailable.
    // New permission takes effect only after a successful save.
    state = (enabled: enabled ? state.enabled : Set<String>.unmodifiable(updated), saving: true, unsaved: state.unsaved);
    try {
      await ref.read(persistenceProvider).setClipboardPeers(updated);
      if (disposed) return;
      final pending = {...state.unsaved}..removeWhere((key, value) => updated.contains(key) == value);
      state = (enabled: Set<String>.unmodifiable(updated), saving: false, unsaved: Map<String, bool>.unmodifiable(pending));
    } catch (e, st) {
      if (!disposed) {
        state = (enabled: state.enabled, saving: false, unsaved: Map<String, bool>.unmodifiable({...state.unsaved, fingerprint: enabled}));
      }
      Logger('ClipboardPreferences').warning('Could not save clipboard permissions', e, st);
    }
  }

  final _validating = Map<List<CrossFile>, ({List<bool Function()> owners, Future<bool> result})>.identity();

  // A multi-recipient send shares one check and one warning. Cancelling the
  // first recipient must not silence a failure for the remaining recipients.
  Future<bool> validate(List<CrossFile> snapshot, {required bool Function() active}) {
    final check = _validating[snapshot];
    if (check != null && check.owners.any((owner) => owner())) {
      check.owners.add(active);
      return check.result;
    }
    final owners = [active];
    final result = _validate(snapshot, owners);
    _validating[snapshot] = (owners: owners, result: result);
    return result;
  }

  Future<bool> _validate(List<CrossFile> snapshot, List<bool Function()> owners) async {
    try {
      bool active() => !disposed && owners.any((owner) => owner());
      final missing = await sync.missingFiles(snapshot, active: active);
      if (!active()) return false;
      if (missing.isEmpty) return true;
      ref.redux(selectedSendingFilesProvider).dispatch(RemoveStaleClipboardFiles(missing));
      ref.read(transferPresentationProvider).showMissingClipboardFile();
      return false;
    } finally {
      if (identical(_validating[snapshot]?.owners, owners)) _validating.remove(snapshot);
    }
  }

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
    if (disposed) return;
    try {
      await ref.redux(receiveHistoryProvider).dispatchAsync(ReconcileClipboardHistoryAction(host.isRetired));
    } catch (e, st) {
      Logger('ClipboardRetention').warning('Could not reconcile clipboard history', e, st);
    }
  }

  void retryReleased() => _retention?.retryReleased();

  void track(ClipboardRetention retention) => _retention?.track(retention);

  @override
  void dispose() {
    _retention?.dispose();
    _sync?.dispose();
    super.dispose();
  }
}
