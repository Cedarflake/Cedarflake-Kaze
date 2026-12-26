import 'dart:io';

import 'package:localsend_isolates/rust/api/receive_journal.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;

final _logger = Logger('ReceiveJournal');

/// Never derive the journal location from a remote file or a receive folder.
String? receiveJournalRoot() {
  if (!Platform.isWindows) return null;
  final local = Platform.environment['LOCALAPPDATA'];
  if (local == null || !p.isAbsolute(local)) return null;
  return p.join(local, 'Cedarflake', 'Kaze', 'receive-journal-v1');
}

Future<void> recoverReceiveJournal(String? root) async {
  if (root == null) return;
  try {
    await Directory(root).parent.create(recursive: true);
    if (!await Directory(root).exists()) return;
    final report = await journalRecover(root: root);
    _logger.info(
      'Receive recovery removed=${report.removed} retained=${report.retained} '
      'invalid=${report.invalid} active=${report.skippedLive} limited=${report.scanLimit}',
    );
  } catch (error) {
    // Never replace a damaged journal or start a directory scan.
    _logger.warning('Receive journal unavailable (${error.runtimeType})');
  }
}
