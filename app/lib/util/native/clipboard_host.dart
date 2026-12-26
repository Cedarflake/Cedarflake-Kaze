import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_isolates/rust/api/receive_journal/clipboard_cache.dart';
import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;
import 'package:pasteboard/pasteboard.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const _android = MethodChannel('kaze/clipboard');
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
    final info = await FileStat.stat(path);
    if (info.type != FileSystemEntityType.file || info.size != file.size) return false;
    final modified = DateTime.tryParse(file.lastModified ?? '');
    return modified == null || modified.millisecondsSinceEpoch == info.modified.millisecondsSinceEpoch;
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
      final open = await _android.invokeListMethod<String>('protectedPaths');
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
  Future<void> writeFiles(List<String> paths) async {
    if (Platform.isAndroid) {
      if (await _android.invokeMethod<bool>('writeFiles', paths) == true) return;
    } else if (supportsFiles && await Pasteboard.writeFiles(paths)) {
      if (const ListEquality<String>().equals(paths, await Pasteboard.files())) return;
    }
    throw StateError('Clipboard file list unavailable');
  }
}
