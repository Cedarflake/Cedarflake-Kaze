// Modified by Cedarflake for Kaze: capture HTTP operations without request payloads.
import 'package:localsend_app/model/log_entry.dart';
import 'package:localsend_app/provider/logging/bounded_log.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:refena_flutter/refena_flutter.dart';

final httpLogsProvider = NotifierProvider<HttpLogsService, List<LogEntry>>((ref) => HttpLogsService());

class HttpLogsService extends BoundedLog {
  void observe(HttpServerEvent event) {
    final message = switch (event) {
      HttpServerStartedEvent() => 'Listener started',
      HttpServerRegisterEvent() => 'Peer registration',
      HttpServerPrepareUploadEvent(:final files) => 'Upload requested (${files.length} items)',
      HttpServerPrepareUploadAbortedEvent() => 'Upload request withdrawn',
      HttpServerFileUploadEvent() => 'Upload started',
      HttpServerFileUploadProgressEvent() => null,
      HttpServerFileUploadResultEvent(cancelled: true) => 'Upload canceled',
      HttpServerFileUploadResultEvent(error: != null) => 'Upload failed',
      HttpServerFileUploadResultEvent() => 'Upload published',
      HttpServerSessionEndEvent(:final reason) => 'Receive session ended (${reason.name})',
      HttpServerCancelReceivedEvent() => 'Cancellation requested',
      HttpServerWebPrepareDownloadEvent() => 'Browser access requested',
      HttpServerWebPrepareDownloadAbortedEvent() => 'Browser request withdrawn',
      HttpServerWebFileDownloadEvent() => 'Browser requested a file',
      HttpServerShowEvent() => null,
      HttpServerListenerFailedEvent() => 'Listener failed',
    };
    if (message != null) addLog(message);
  }
}
