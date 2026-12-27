import 'package:localsend_app/model/changelog.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Local device details announce an installed release until it is read or dismissed.
final whatsNewBannerProvider = StateProvider<ChangelogRelease?>((ref) => null, debugLabel: 'whatsNewBannerProvider');
