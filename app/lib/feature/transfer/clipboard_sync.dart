import 'dart:async';
import 'dart:convert';

import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:logging/logging.dart';

final _log = Logger('ClipboardSync');

enum ClipboardDelivery { copied, skipped, unavailable }

/// Local opt-in is keyed by certificate identity. Neither a discovery alias
/// nor an ordinary text/file request conveys clipboard authority.
class ClipboardSync {
  ClipboardSync({required this.host, required this.enabled});

  final ClipboardHost host;
  final bool Function(String fingerprint) enabled;
  bool _disposed = false;
  bool _writing = false;
  ({String peer, Future<ClipboardDelivery> Function() write, Completer<ClipboardDelivery> result})? _next;

  bool _allows(String? peer) => !_disposed && peer != null && peer.trim().isNotEmpty && enabled(peer);

  bool shouldMark(Device device, List<CrossFile> items) =>
      device.https && items.isNotEmpty && items.every((file) => file.fromClipboard) && _allows(device.fingerprint);

  // A private copy must be eligible for its retention receipt on every
  // platform, even when the local filesystem allows additional characters.
  static final _invalidLeaf = RegExp(r'[\x00-\x1f\x7f-\x9f/\\:<>"|?*]');
  static final _deviceStem = RegExp(r'^(CON|PRN|AUX|NUL|CONIN\$|CONOUT\$|(?:COM|LPT)[1-9¹²³])$');

  static bool canReserveFile(String name) =>
      name.isNotEmpty &&
      !name.startsWith(' ') &&
      !name.startsWith('.') &&
      !name.endsWith(' ') &&
      !name.endsWith('.') &&
      !_invalidLeaf.hasMatch(name) &&
      !_deviceStem.hasMatch(name.split('.').first.trimRight().toUpperCase()) &&
      utf8.encode(name).length <= 255;

  bool accepts(String? verifiedPeer, Iterable<FileDto> files) {
    if (files.isEmpty || files.length > 64 || !files.every((f) => f.metadata?.kazeClipboard == true) || !_allows(verifiedPeer)) return false;
    if (isMessageRequestOf(files)) return extractMessagePreview(files) != null;
    if (!host.supportsFiles) return false;

    var bytes = 0;
    for (final file in files) {
      final name = file.fileName;
      if (file.preview != null ||
          file.size < 0 ||
          name.contains('/') ||
          name.contains(r'\') ||
          name.contains(':') ||
          ReceivedContent.needsReview(name, file.fileType)) {
        return false;
      }
      bytes += file.size;
      if (bytes > 128 * 1024 * 1024) return false;
    }
    return true;
  }

  Future<Set<CrossFile>> missingFiles(Iterable<CrossFile> files, {bool Function()? active}) async {
    final missing = Set<CrossFile>.identity();
    for (final file in files) {
      if (_disposed || active?.call() == false) break;
      if (!file.fromClipboard || file.path == null) continue;
      try {
        if (!await host.stillReadable(file)) missing.add(file);
      } catch (_) {
        missing.add(file);
      }
    }
    return missing;
  }

  Future<ClipboardDelivery> text(String peer, String value) => _submit(peer, () async {
    await host.writeText(value);
    return ClipboardDelivery.copied;
  });

  Future<ClipboardDelivery> files(String peer, Map<String, String> receipts) {
    final batch = Map<String, String>.unmodifiable(receipts);
    return _submit(peer, () async {
      final release = await host.holdFiles(batch);
      try {
        if (!_allows(peer) || _next != null) return ClipboardDelivery.skipped;
        await host.writeFiles(List.unmodifiable(batch.values));
        return ClipboardDelivery.copied;
      } finally {
        release();
      }
    });
  }

  // The native clipboard is a single slot. Keep at most one pending write,
  // and recheck permission after the previous write finishes.
  Future<ClipboardDelivery> _submit(String peer, Future<ClipboardDelivery> Function() write) {
    if (!_allows(peer)) return Future.value(ClipboardDelivery.skipped);
    final result = Completer<ClipboardDelivery>();
    _next?.result.complete(ClipboardDelivery.skipped);
    _next = (peer: peer, write: write, result: result);
    if (!_writing) unawaited(_drain());
    return result.future;
  }

  Future<void> _drain() async {
    _writing = true;
    try {
      while (_next != null) {
        final action = _next!;
        _next = null;
        try {
          if (!_allows(action.peer)) {
            action.result.complete(ClipboardDelivery.skipped);
            continue;
          }
          action.result.complete(await action.write());
        } catch (e, st) {
          _log.warning('Could not publish to the system clipboard', e, st);
          action.result.complete(ClipboardDelivery.unavailable);
        }
      }
    } finally {
      _writing = false;
    }
  }

  void dispose() {
    _disposed = true;
    _next?.result.complete(ClipboardDelivery.skipped);
    _next = null;
  }
}
