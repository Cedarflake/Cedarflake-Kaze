// Modified by Cedarflake for Kaze: retain the latest discovery events in memory only.
import 'package:localsend_app/model/log_entry.dart';
import 'package:localsend_app/provider/logging/bounded_log.dart';
import 'package:refena_flutter/refena_flutter.dart';

final discoveryLoggerProvider = NotifierProvider<DiscoveryLogger, List<LogEntry>>((ref) => DiscoveryLogger());

typedef DiscoveryLogger = BoundedLog;
