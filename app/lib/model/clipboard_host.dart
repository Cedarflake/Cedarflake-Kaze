import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_isolates/server_events.dart' show ClipboardRetention;

abstract interface class ClipboardHost {
  bool get supportsFiles;
  Future<bool> stillReadable(CrossFile file);
  Future<bool> isRetired(String batchId, String path);
  Future<String> reserve(String localBatchId);
  Future<List<ClipboardRetention>> deadlines();
  Future<Set<String>> expire(List<ClipboardRetention> items, Set<String> activePaths);
  Stream<void> changes();
  Future<void> writeText(String text);
  Future<void Function()> holdFiles(Map<String, String> receipts);
  Future<void> writeFiles(List<String> paths);
}
