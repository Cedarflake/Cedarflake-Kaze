import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_isolates/rust/api/metadata.dart';
import 'package:localsend_isolates/rust/api/receive_journal/clipboard_cache.dart';
import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;
import 'package:pasteboard/pasteboard.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const _clipboard = MethodChannel('kaze/clipboard');
const _changes = EventChannel('kaze/clipboard/changes');

class NativeClipboardHost implements ClipboardHost {
  @override
  bool get supportsFiles => Platform.isAndroid || Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  Future<String> _root() async {
    final Directory base;
    if (Platform.isWindows) {
      final local = Platform.environment['LOCALAPPDATA'];
      if (local == null || !p.isAbsolute(local)) throw StateError('Local app data unavailable');
      base = Directory(p.join(local, 'Cedarflake', 'Kaze'));
      await base.create(recursive: true);
    } else {
      base = await getApplicationSupportDirectory();
    }
    final path = Platform.isAndroid ? await base.resolveSymbolicLinks() : base.path;
    return p.join(path, 'kaze-clipboard-v1');
  }

  @override
  Future<bool> stillReadable(CrossFile file) async {
    final path = file.path;
    if (path == null) return file.bytes != null;
    if (Platform.isAndroid && path.startsWith('content://')) {
      final info = (await readFilesAndroid([path])).singleOrNull;
      return info != null && info.size == file.size && (file.lastModified == null || file.lastModified == info.lastModified);
    }
    if (file.clipboardIdentity != null) {
      final info = await readClipboardMetadata(path: path);
      return info != null && info.identity == file.clipboardIdentity && info.size.toInt() == file.size && info.modified == file.lastModified;
    }
    final info = await FileStat.stat(path);
    if (info.type != FileSystemEntityType.file || info.size != file.size) return false;
    final expected = file.cachedModifiedMs ?? DateTime.tryParse(file.lastModified ?? '')?.millisecondsSinceEpoch;
    return expected == null || expected == info.modified.millisecondsSinceEpoch;
  }

  static final _batch = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$');

  @override
  Future<bool> isRetired(String batchId, String path) async {
    if (!_batch.hasMatch(batchId) || !supportsFiles || !p.isAbsolute(path)) return false;
    final root = await _root();
    final inbox = p.join(root, 'inbox');
    final batch = p.join(inbox, batchId);
    if (p.dirname(path) != batch || p.normalize(path) != path || p.basename(path).contains(':')) return false;
    // FileSystemEntity.type also reports notFound on permission failures.
    // A history link is retired only on a confirmed missing path.
    try {
      for (final directory in [root, inbox, batch]) {
        final type = await FileSystemEntity.type(directory, followLinks: false);
        if (type == FileSystemEntityType.link || type == FileSystemEntityType.file) return false;
        if (!p.equals(await Directory(directory).resolveSymbolicLinks(), directory)) return false;
      }
      if (await FileSystemEntity.type(path, followLinks: false) != FileSystemEntityType.notFound) return false;
      await File(path).length();
    } on PathNotFoundException {
      return true;
    } on FileSystemException {
      return false;
    }
    return false;
  }

  @override
  Future<String> reserve(String localBatchId) async => clipboardReserve(root: await _root(), batchId: localBatchId);

  @override
  Future<List<ClipboardRetention>> deadlines() async {
    if (!supportsFiles) return const [];
    final root = await _root();
    if (!await Directory(root).exists()) return const [];
    return [
      for (final item in await clipboardDeadlines(root: root))
        (id: item.id, path: item.path, expiresAt: DateTime.fromMillisecondsSinceEpoch(item.expiresAtMs.toInt(), isUtc: true)),
    ];
  }

  @override
  Stream<void> changes() => Platform.isWindows || Platform.isAndroid ? _changes.receiveBroadcastStream().map<void>((_) {}) : const Stream.empty();

  @override
  Future<Set<String>> expire(List<ClipboardRetention> items, Set<String> activePaths) async {
    final root = await _root();
    final protected = <String>{...activePaths};
    if (Platform.isAndroid) {
      final uris = activePaths.where((path) => path.startsWith('content://') && path.contains('.clipboard/batch/')).toList();
      final open = await _clipboard.invokeListMethod<String>('protectedPaths', uris);
      if (open == null) return const {};
      protected.addAll(open);
    } else if (!Platform.isWindows) {
      // Windows checks CF_HDROP while holding the clipboard across removal.
      protected.addAll(await Pasteboard.files());
    }
    return (await clipboardExpire(root: root, ids: [for (final item in items) item.id], protectedPaths: protected.toList())).toSet();
  }

  @override
  Future<void> writeText(String text) => Clipboard.setData(ClipboardData(text: text));

  @override
  Future<void Function()> holdFiles(Map<String, String> receipts) async {
    final lease = await clipboardHold(root: await _root(), receipts: receipts);
    return lease.dispose;
  }

  @override
  Future<void> writeFiles(List<String> paths) async {
    if (Platform.isAndroid || Platform.isWindows) {
      if (await _clipboard.invokeMethod<bool>('writeFiles', paths) == true) return;
    } else if (supportsFiles && await Pasteboard.writeFiles(paths)) {
      if (const ListEquality<String>().equals(paths, await Pasteboard.files())) return;
    }
    throw StateError('Clipboard file list unavailable');
  }
}
