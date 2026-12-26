// Modified by Cedarflake for Kaze: serialize desktop profile updates and preserve unreadable settings.
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class SharedPreferencesFile extends SharedPreferencesStorePlatform {
  final File _file;
  final bool beautify;
  Future<void> _pending = Future.value();

  SharedPreferencesFile({
    required String filePath,
    this.beautify = false,
  }) : _file = File(filePath);

  bool exists() => _file.existsSync();

  String getPath() => _file.path;

  Future<String?> _read() async {
    final type = await FileSystemEntity.type(_file.path, followLinks: false);
    if (type == FileSystemEntityType.notFound) return null;
    if (type != FileSystemEntityType.file) throw const FileSystemException('Expected a regular Kaze settings file');
    return _file.readAsString();
  }

  Map<String, Object> _decode(String? source) {
    // An empty settings.json next to the executable enables portable mode.
    if (source == null || source.isEmpty) return {};
    try {
      final data = jsonDecode(source);
      if (data is Map<String, dynamic> && !data.containsValue(null)) return Map<String, Object>.from(data);
    } on FormatException {
      // The decoder's diagnostic can include an excerpt of the device identity.
      throw const FormatException('Invalid Kaze settings JSON');
    }
    throw const FormatException('Invalid Kaze settings object');
  }

  @override
  Future<Map<String, Object>> getAll() async {
    await _pending;
    return _decode(await _read());
  }

  @override
  Future<bool> clear() => _update((values) => values.clear());

  @override
  Future<bool> remove(String key) => _update((values) => values.remove(key));

  @override
  Future<bool> setValue(String valueType, String key, Object value) {
    final snapshot = value is List<String> ? value.toList() : value;
    return _update((values) => values[key] = snapshot);
  }

  Future<bool> _update(void Function(Map<String, Object>) mutate) {
    final write = _pending.then((_) => _write(mutate));
    // The caller receives this write's error. The next edit reads the last committed file.
    _pending = write.then<void>((_) {}, onError: (Object _) {});
    return write;
  }

  Future<bool> _write(void Function(Map<String, Object>) mutate) async {
    final original = await _read();
    final data = _decode(original);
    mutate(data);
    final contents = (beautify ? const JsonEncoder.withIndent('  ') : const JsonEncoder()).convert(data);
    if (contents == original) return true;

    final parent = await _file.parent.create(recursive: true);
    final staging = await parent.createTemp('.kaze-settings-');
    final pending = File(path.join(staging.path, 'settings.json'));
    var created = false;
    try {
      await pending.create(exclusive: true);
      created = true;
      await pending.writeAsString(contents, flush: true);
      if (await _read() != original) throw const FileSystemException('Kaze settings changed during save');
      await pending.rename(_file.path);
      created = false;
      return true;
    } finally {
      try {
        if (created) await pending.delete();
        await staging.delete();
      } on FileSystemException {
        // A cleanup failure must not change the result of a completed rename.
      }
    }
  }
}
