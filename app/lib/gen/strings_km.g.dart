///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';

import 'strings.g.dart';

// Path: <root>
class TranslationsKm extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsKm({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.km,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <km>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsKm _root = this; // ignore: unused_field

  @override
  TranslationsKm $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKm(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$km safety = _Translations$safety$km._(_root);
  @override
  late final _Translations$failures$km failures = _Translations$failures$km._(_root);
  @override
  late final _Translations$general$km general = _Translations$general$km._(_root);
  @override
  late final _Translations$receiveTab$km receiveTab = _Translations$receiveTab$km._(_root);
  @override
  late final _Translations$favoriteDevices$km favoriteDevices = _Translations$favoriteDevices$km._(_root);
  @override
  late final _Translations$sendTab$km sendTab = _Translations$sendTab$km._(_root);
  @override
  late final _Translations$settingsTab$km settingsTab = _Translations$settingsTab$km._(_root);
  @override
  late final _Translations$troubleshootPage$km troubleshootPage = _Translations$troubleshootPage$km._(_root);
  @override
  late final _Translations$networkInterfacesPage$km networkInterfacesPage = _Translations$networkInterfacesPage$km._(_root);
  @override
  late final _Translations$receiveHistoryPage$km receiveHistoryPage = _Translations$receiveHistoryPage$km._(_root);
  @override
  late final _Translations$apkPickerPage$km apkPickerPage = _Translations$apkPickerPage$km._(_root);
  @override
  late final _Translations$deviceDetailsPage$km deviceDetailsPage = _Translations$deviceDetailsPage$km._(_root);
  @override
  late final _Translations$verifyPage$km verifyPage = _Translations$verifyPage$km._(_root);
  @override
  late final _Translations$receivePage$km receivePage = _Translations$receivePage$km._(_root);
  @override
  late final _Translations$receiveOptionsPage$km receiveOptionsPage = _Translations$receiveOptionsPage$km._(_root);
  @override
  late final _Translations$sendPage$km sendPage = _Translations$sendPage$km._(_root);
  @override
  late final _Translations$progressPage$km progressPage = _Translations$progressPage$km._(_root);
  @override
  late final _Translations$webSharePage$km webSharePage = _Translations$webSharePage$km._(_root);
  @override
  late final _Translations$webReceivePage$km webReceivePage = _Translations$webReceivePage$km._(_root);
  @override
  late final _Translations$aboutPage$km aboutPage = _Translations$aboutPage$km._(_root);
  @override
  late final _Translations$donationPage$km donationPage = _Translations$donationPage$km._(_root);
  @override
  late final _Translations$diagnostics$km diagnostics = _Translations$diagnostics$km._(_root);
  @override
  late final _Translations$changelogPage$km changelogPage = _Translations$changelogPage$km._(_root);
  @override
  late final _Translations$whatsNewPage$km whatsNewPage = _Translations$whatsNewPage$km._(_root);
  @override
  late final _Translations$aliasGenerator$km aliasGenerator = _Translations$aliasGenerator$km._(_root);
  @override
  late final _Translations$dialogs$km dialogs = _Translations$dialogs$km._(_root);
  @override
  late final _Translations$sanitization$km sanitization = _Translations$sanitization$km._(_root);
  @override
  late final _Translations$tray$km tray = _Translations$tray$km._(_root);
  @override
  late final _Translations$web$km web = _Translations$web$km._(_root);
  @override
  late final _Translations$assetPicker$km assetPicker = _Translations$assetPicker$km._(_root);
}

// Path: safety
class _Translations$safety$km extends Translations$safety$en {
  _Translations$safety$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'ឧបករណ៍មិនទាន់បានផ្ទៀងផ្ទាត់';
  @override
  String get review => 'ពិនិត្យប្រភពមុនពេលទទួល';
  @override
  String get manual => 'បើកពីកម្មវិធីគ្រប់គ្រងឯកសារ';
  @override
  String get manualHint => 'Kaze បានរក្សាទុកឯកសារនេះហើយ តែនឹងមិនបើកវាដោយស្វ័យប្រវត្តិទេ។ ពិនិត្យឈ្មោះ និងប្រភពឯកសារមុនពេលបើក។';
}

// Path: failures
class _Translations$failures$km extends Translations$failures$en {
  _Translations$failures$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'មិនអាចធ្វើបច្ចុប្បន្នភាពប្រវត្តិបានទេ។ សូមព្យាយាមម្តងទៀត។';
  @override
  String get deviceName => 'មិនអាចទាញយកឈ្មោះឧបករណ៍បានទេ។ បញ្ចូលឈ្មោះ ឬបង្កើតឈ្មោះចៃដន្យ។';
  @override
  String get setting => 'មិនអាចរក្សាទុកការកំណត់នេះបានទេ។ សូមព្យាយាមម្តងទៀត។';
  @override
  String get pinLimit => 'សូមឱ្យអ្នកទទួលពិនិត្យលេខកូដ PIN ហើយចាប់ផ្តើមសេវាទទួលឯកសារឡើងវិញ មុនពេលអ្នកផ្ញើម្តងទៀត។';
  @override
  String get clipboardRead => 'មិនអាចអានក្ដារតម្បៀតខ្ទាស់បានទេ។ ចម្លងធាតុនោះឡើងវិញ រួចសាកល្បងម្តងទៀត។';
  @override
  String get clipboardWrite => 'មិនអាចធ្វើបច្ចុប្បន្នភាពក្ដារតម្បៀតខ្ទាស់បានទេ';
  @override
  String get clipboardWriteHint => 'Kaze បានទទួលខ្លឹមសារហើយ។ អ្នកអាចចម្លងវាពីទំព័រផ្ទេរ។';
  @override
  String get clipboardRevoked => 'បានបិទការធ្វើសមកាលកម្មក្ដារតម្បៀតខ្ទាស់ជាមួយឧបករណ៍នេះ។ ចាប់ផ្តើមការផ្ទេរថ្មីដើម្បីផ្ញើដូចធម្មតា។';
  @override
  String get clipboardMissing => 'ឯកសារដែលបានចម្លងលែងមានទៀតហើយ។ សូមចម្លងម្តងទៀត។';
  @override
  String get unreachable => 'មិនអាចភ្ជាប់ទៅឧបករណ៍ទទួលបានទេ';
  @override
  String get unreachableHint => 'ភ្ជាប់ឧបករណ៍ទាំងពីរទៅបណ្តាញតែមួយ។ បើក Kaze ហើយបើកការទទួលឯកសារនៅលើឧបករណ៍មួយទៀត។';
  @override
  String get address => 'មិនអាចភ្ជាប់ទៅឧបករណ៍នេះបានទេ';
  @override
  String get addressHint => 'ពិនិត្យអាសយដ្ឋាន និងច្រក ហើយប្រាកដថាឧបករណ៍មួយទៀតរួចរាល់សម្រាប់ទទួល។';
  @override
  String get localAddress => 'អាសយដ្ឋាននេះជារបស់ឧបករណ៍នេះ';
  @override
  String get localAddressHint => 'បញ្ចូលអាសយដ្ឋានរបស់ឧបករណ៍ដែលអ្នកចង់ភ្ជាប់។';
  @override
  String get identity => 'មិនអាចផ្ទៀងផ្ទាត់ឧបករណ៍នេះបានទេ';
  @override
  String get identityHint => 'ផ្ទៀងផ្ទាត់ព័ត៌មានឧបករណ៍ជាមួយភាគីម្ខាងទៀត រួចជ្រើសរើសឧបករណ៍ម្តងទៀត។';
  @override
  String get timeout => 'អស់ពេលរង់ចាំការតភ្ជាប់';
  @override
  String get timeoutHint => 'ពិនិត្យការតភ្ជាប់របស់ឧបករណ៍ទាំងពីរ រួចសាកល្បងម្តងទៀត។';
  @override
  String get interrupted => 'ការផ្ទេរត្រូវបានរំខាន';
  @override
  String get interruptedHint => 'ពិនិត្យមើលថាតើអ្នកបានទទួលឯកសារណាខ្លះ។ ក្រោយពីភ្ជាប់ឡើងវិញ អ្នកផ្ញើអាចផ្ញើឯកសារដែលខ្វះម្តងទៀត។';
  @override
  String get busy => 'ការផ្ទេរមុនមិនទាន់បញ្ចប់ទេ';
  @override
  String get busyHint => 'សូមរង់ចាំបន្តិច រួចសាកល្បងម្តងទៀត។';
  @override
  String get expired => 'សំណើបានផុតកំណត់';
  @override
  String get expiredHint => 'សូមឱ្យអ្នកផ្ញើផ្ញើឯកសារម្តងទៀត។';
  @override
  String get checksum => 'ការផ្ទៀងផ្ទាត់ឯកសារបានបរាជ័យ';
  @override
  String get checksumHint => 'ទិន្នន័យដែលបានទទួលមិនត្រូវគ្នានឹងឯកសារដើមទេ។ សូមផ្ទេរម្តងទៀត។';
  @override
  String get storage => 'ទំហំផ្ទុកមិនគ្រប់គ្រាន់';
  @override
  String get storageHint => 'បង្កើនទំហំទំនេរ ឬជ្រើសរើសថតផ្សេង រួចសុំឱ្យអ្នកផ្ញើផ្ញើឯកសារដែលខ្វះម្តងទៀត។';
  @override
  String get save => 'មិនអាចរក្សាទុកឯកសារបានទេ';
  @override
  String get saveHint => 'ពិនិត្យថតគោលដៅ និងសិទ្ធិសរសេរ រួចសុំឱ្យអ្នកផ្ញើសាកល្បងម្តងទៀត។';
  @override
  String get unreadable => 'មិនអាចអានឯកសារបានទេ';
  @override
  String get unreadableHint => 'ពិនិត្យថាឯកសារនៅទីតាំងដើមនៅឡើយ រួចជ្រើសរើសម្តងទៀត។';
  @override
  String get send => 'ការផ្ញើមិនបានបញ្ចប់';
  @override
  String get sendHint => 'ពិនិត្យឯកសារដែលបានជ្រើសរើស និងឧបករណ៍ទទួល រួចសាកល្បងម្តងទៀត។';
  @override
  String get receive => 'ការទទួលមិនបានបញ្ចប់';
  @override
  String get receiveHint => 'ពិនិត្យថតគោលដៅ និងបណ្តាញ រួចសុំឱ្យអ្នកផ្ញើសាកល្បងម្តងទៀត។';
  @override
  String get notSent => 'មិនបានផ្ញើ';
  @override
  String get notReceived => 'មិនបានទទួល';
  @override
  String get unconfirmed => 'មិនអាចបញ្ជាក់ថាបានទទួលឯកសារទេ';
  @override
  String get unconfirmedHint => 'ពិនិត្យឯកសារនៅលើឧបករណ៍ទទួល មុនពេលផ្ញើម្តងទៀត។';
  @override
  String get startup => 'មិនអាចបើក Kaze បានទេ';
  @override
  String get startupHint => 'បិទ Kaze រួចបើកឡើងវិញ។';
  @override
  String get receiver => 'មិនអាចចាប់ផ្តើមទទួលឯកសារបានទេ។ ពិនិត្យការកំណត់បណ្តាញ និងច្រក រួចសាកល្បងម្តងទៀត។';
  @override
  String get folder => 'មិនអាចបើកថតបានទេ។ ពិនិត្យថាថតនៅទីតាំងដើមនៅឡើយឬទេ។';
  @override
  String get gallery => 'មិនអាចបើកបណ្ណាល័យរូបថតបានទេ។ បើកកម្មវិធីរូបថតរបស់ឧបករណ៍ដើម្បីមើលធាតុដែលបានរក្សាទុក។';
  @override
  String get destination => 'មិនអាចរក្សាទុកក្នុងថតនេះបានទេ។ សូមជ្រើសរើសថតផ្សេង។';
  @override
  String get copy => 'មិនអាចចម្លងទៅក្ដារតម្បៀតខ្ទាស់បានទេ។ សូមព្យាយាមម្តងទៀត។';
  @override
  String get openLink => 'មិនអាចបើកតំណបានទេ។ ពិនិត្យអាសយដ្ឋាន ឬចម្លងទៅបើកក្នុងកម្មវិធីរុករក។';
  @override
  String get logs => 'មិនអាចផ្ទុកប្រវត្តិការតភ្ជាប់បានទេ';
  @override
  String get refreshLogs => 'មិនអាចផ្ទុកឡើងវិញបានទេ។ កំពុងបង្ហាញកំណត់ត្រាមុន។';
  @override
  String get shareLink => 'ពិនិត្យបណ្តាញ និងប្រាកដថាបានបើកការទទួល រួចសាកល្បងម្តងទៀត។';
  @override
  String get share => 'មិនអាចចែករំលែកធាតុទាំងនេះបានទេ។ ជ្រើសរើសឯកសារ ឬឧបករណ៍ម្តងទៀត។';
  @override
  String get favorite => 'មិនអាចធ្វើបច្ចុប្បន្នភាពបញ្ជីសំណព្វបានទេ។ សូមព្យាយាមម្តងទៀត។';
  @override
  String get nickname => 'មិនអាចរក្សាទុកឈ្មោះហៅក្រៅបានទេ។ សូមព្យាយាមម្តងទៀត។';
  @override
  String get summary => 'ការផ្ទេរមិនបានបញ្ចប់';
}

// Path: general
class _Translations$general$km extends Translations$general$en {
  _Translations$general$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'ទទួល';
  @override
  String get accepted => 'បានទទួល';
  @override
  String get add => 'បន្ថែម';
  @override
  String get advanced => 'កម្រិតខ្ពស់';
  @override
  String get cancel => 'បោះបង់';
  @override
  String get close => 'បិទ';
  @override
  String get confirm => 'បញ្ជាក់';
  @override
  String get continueStr => 'បន្ត';
  @override
  String get copy => 'ចម្លង';
  @override
  String get copiedToClipboard => 'បានចម្លងទៅក្ដារតម្បៀតខ្ទាស់';
  @override
  String get decline => 'បដិសេធ';
  @override
  String get done => 'រួចរាល់';
  @override
  String get delete => 'លុប';
  @override
  String get edit => 'កែប្រែ';
  @override
  String get error => 'កំហុស';
  @override
  String get example => 'ឧទាហរណ៍';
  @override
  String get files => 'ឯកសារ';
  @override
  String get finished => 'រួចរាល់ហើយ';
  @override
  String get hide => 'លាក់';
  @override
  String get off => 'បិទ';
  @override
  String get offline => 'អហ្វឡាញ';
  @override
  String get on => 'បើក';
  @override
  String get online => 'អនឡាញ';
  @override
  String get open => 'បើក';
  @override
  String get queue => 'ជួររង់ចាំ';
  @override
  String get quickSave => 'រក្សាទុកដោយស្វ័យប្រវត្តិ';
  @override
  String get quickSaveFromFavorites => 'រក្សាទុកដោយស្វ័យប្រវត្តិពីឧបករណ៍សំណព្វ';
  @override
  String get renamed => 'បានកែឈ្មោះ';
  @override
  String get reset => 'ត្រឡប់ទៅសភាពមុនកែប្រែ';
  @override
  String get restart => 'ចាប់ផ្តើមឡើងវិញ';
  @override
  String get settings => 'ការកំណត់';
  @override
  String get skipped => 'បានរំលង';
  @override
  String get start => 'ចាប់ផ្តើម';
  @override
  String get stop => 'បញ្ឈប់';
  @override
  String get save => 'រក្សាទុក';
  @override
  String get unchanged => 'មិនបានផ្លាស់ប្តូរ';
  @override
  String get unknown => 'មិនស្គាល់';
  @override
  String get noItemInClipboard => 'ក្ដារតម្បៀតខ្ទាស់ទទេ។';
}

// Path: receiveTab
class _Translations$receiveTab$km extends Translations$receiveTab$en {
  _Translations$receiveTab$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ទទួល';
  @override
  late final _Translations$receiveTab$infoBox$km infoBox = _Translations$receiveTab$infoBox$km._(_root);
  @override
  late final _Translations$receiveTab$quickSave$km quickSave = _Translations$receiveTab$quickSave$km._(_root);
  @override
  String get link => 'ទទួលតាមតំណ';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$km extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'ឧបករណ៍សំណព្វ';
  @override
  String get other => 'ឧបករណ៍ផ្សេងទៀត';
  @override
  String get missing => 'រកមិនឃើញ';
  @override
  String offlineGroup({required Object n}) => 'ឧបករណ៍សំណព្វដែលរកមិនឃើញ (${n})';
  @override
  String reconnectFailed({required Object n}) => 'មិនអាចភ្ជាប់ទៅឧបករណ៍ចំនួន ${n} បានទេ';
  @override
  String get reconnect => 'ភ្ជាប់ឡើងវិញ';
  @override
  String get refresh => 'ស្វែងរកឧបករណ៍សំណព្វដែលរកមិនឃើញម្ដងទៀត';
  @override
  String get remembered => 'ពេលភ្ជាប់ឡើងវិញ ឧបករណ៍នេះនឹងត្រូវបានជ្រើសរើសម្ដងទៀតដោយស្វ័យប្រវត្តិ។';
  @override
  String get connect => 'ភ្ជាប់';
  @override
  String get save => 'បន្ថែមទៅបញ្ជីសំណព្វផងដែរ';
  @override
  String get update => 'ប្ដូរអាសយដ្ឋាន ហើយជ្រើសរើស';
  @override
  String get removeFavorite => 'ដកចេញពីបញ្ជីសំណព្វ';
  @override
  String get ipRequired => 'សូមបញ្ចូលអាសយដ្ឋាន IP។';
  @override
  String get sticky => 'ពេលភ្ជាប់ឡើងវិញ Kaze នឹងផ្ទៀងផ្ទាត់ថាជាឧបករណ៍ដើម។ ការប្ដូរអាសយដ្ឋានមិនប្ដូរឧបករណ៍ក្នុងបញ្ជីសំណព្វទេ។';
  @override
  String get fullAddress => 'បញ្ចូលអាសយដ្ឋាន IP ពេញលេញ';
  @override
  String get shortAddress => 'បញ្ចូលតែក្រុមលេខចុងក្រោយនៃ IP';
  @override
  String get editAddress => 'កែអាសយដ្ឋាន';
  @override
  String get saveAndSelect => 'បន្ថែមទៅបញ្ជីសំណព្វ ហើយជ្រើសរើស';
  @override
  String get check => 'ពិនិត្យឧបករណ៍';
  @override
  String get checkHint => 'ពិនិត្យឈ្មោះ និងអាសយដ្ឋានឧបករណ៍ មុននឹងបន្ថែមទៅបញ្ជីសំណព្វ។';
  @override
  String get updateHint => 'ឧបករណ៍នេះមានក្នុងបញ្ជីសំណព្វរួចហើយ។ ការធ្វើបច្ចុប្បន្នភាពអាសយដ្ឋាននឹងរក្សាឈ្មោះហៅក្រៅដដែល។';
}

// Path: sendTab
class _Translations$sendTab$km extends Translations$sendTab$en {
  _Translations$sendTab$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'មិនមានទំហំគ្រប់គ្រាន់សម្រាប់បន្ថែមធាតុទាំងនេះទេ។ បង្កើនទំហំទំនេរនៅលើឧបករណ៍នេះ រួចសាកល្បងម្តងទៀត។';
  @override
  String get readFailed => 'មិនអាចអានធាតុដែលបានជ្រើសរើសបានទេ។ ពិនិត្យថាធាតុទាំងនោះនៅមាន រួចជ្រើសរើសម្តងទៀត។';
  @override
  String get mediaFailed => 'មិនអាចបើកបណ្ណាល័យរូបថតបានទេ។ សាកល្បងម្តងទៀត ឬជ្រើសរើសឯកសារ។';
  @override
  late final _Translations$sendTab$mobile$km mobile = _Translations$sendTab$mobile$km._(_root);
  @override
  String get ready => 'រួចរាល់ដើម្បីទទួល';
  @override
  String get startingReceiver => 'កំពុងរៀបចំទទួលឯកសារ';
  @override
  String get replaceContent => 'ជំនួសធាតុដែលបានជ្រើសរើស';
  @override
  String get dropToReplace => 'ទម្លាក់ដើម្បីជំនួសធាតុដែលបានជ្រើសរើស';
  @override
  String get noDevices => 'មិនឃើញឧបករណ៍នៅជិត';
  @override
  String get chooseDevice => 'ជ្រើសរើសឧបករណ៍';
  @override
  String get connectByIp => 'ភ្ជាប់តាម IP';
  @override
  String get preparingShare => 'កំពុងរៀបចំធាតុដែលបានចែករំលែក';
  @override
  String get connecting => 'កំពុងភ្ជាប់ទៅឧបករណ៍';
  @override
  String get scanning => 'កំពុងស្វែងរកឧបករណ៍នៅជិត…';
  @override
  String get discoveryHint => 'បើក Kaze នៅលើឧបករណ៍ទាំងពីរ ហើយភ្ជាប់ទៅបណ្តាញតែមួយ។';
  @override
  String sendTo({required Object device}) => 'ផ្ញើទៅ ${device}';
  @override
  String get ipSuffix => 'ក្រុមលេខចុងក្រោយនៃ IP';
  @override
  String get dropHere => 'ទម្លាក់ឯកសារ ឬថតនៅទីនេះ';
  @override
  String get selectFiles => 'ជ្រើសរើសឯកសារ';
  @override
  String get receiveHere => 'ទទួលឯកសារបាច់បន្ទាប់នៅទីនេះ';
  @override
  String get currentBatch => 'ទទួលចុងក្រោយ';
  @override
  String get nextBatch => 'ឯកសារបាច់បន្ទាប់នឹងត្រូវរក្សាទុកនៅ';
  @override
  String get restoreFolder => 'ប្រើថតលំនាំដើម';
  @override
  String get invalidFolder => 'ជ្រើសរើសថតមួយដែលមានស្រាប់សម្រាប់ការផ្ទេរបន្ទាប់។';
  @override
  String get shareFailed => 'មិនអាចបើកឯកសារខ្លះដែលបានចែករំលែកបានទេ។ ជ្រើសរើសម្តងទៀតក្នុង Kaze។';
  @override
  String get pickerFailed => 'មិនអាចបើកកម្មវិធីជ្រើសឯកសាររបស់ប្រព័ន្ធបានទេ។ សាកល្បងចែករំលែកឯកសារទៅ Kaze ពីកម្មវិធីគ្រប់គ្រងឯកសារ។';
  @override
  String get unreadableSelection => 'មិនអាចអានឯកសារខ្លះដែលបានជ្រើសរើសបានទេ។ សូមជ្រើសរើសម្តងទៀត។';
  @override
  String get cameraFailed => 'មិនអាចថតរូបបានទេ។ សាកល្បងម្តងទៀត ឬជ្រើសរើសរូបពីអាល់ប៊ុម។';
  @override
  String get transfers => 'បញ្ជីផ្ទេរ';
  @override
  String get chooseContent => 'ជ្រើសរើសអ្វីដែលត្រូវផ្ញើ';
  @override
  String get transfer => 'ផ្ទេរ';
  @override
  String get attribution => 'Cedarflake ថែទាំ Kaze ដោយឯករាជ្យ។ Kaze ត្រូវបានបង្កើតឡើងដោយផ្អែកលើ LocalSend។';
  @override
  String get title => 'ផ្ញើ';
  @override
  late final _Translations$sendTab$selection$km selection = _Translations$sendTab$selection$km._(_root);
  @override
  late final _Translations$sendTab$picker$km picker = _Translations$sendTab$picker$km._(_root);
  @override
  String get shareIntentInfo => 'អ្នកក៏អាចប្រើមុខងារ «ចែករំលែក» នៅលើទូរសព្ទដើម្បីជ្រើសរើសឯកសារកាន់តែងាយស្រួល។';
  @override
  String get nearbyDevices => 'ឧបករណ៍នៅជិត';
  @override
  String get thisDevice => 'ឧបករណ៍នេះ';
  @override
  String get scan => 'ស្វែងរកឧបករណ៍';
  @override
  String get manualSending => 'ផ្ញើដោយខ្លួនឯង';
  @override
  String get sendMode => 'របៀបផ្ញើ';
  @override
  late final _Translations$sendTab$sendModes$km sendModes = _Translations$sendTab$sendModes$km._(_root);
  @override
  String get sendModeHelp => 'ការពន្យល់';
  @override
  String get help => 'ពិនិត្យថាឧបករណ៍ទាំងពីរភ្ជាប់ទៅបណ្តាញតែមួយ។';
  @override
  String get placeItems => 'ទម្លាក់ធាតុដើម្បីចែករំលែក។';
}

// Path: settingsTab
class _Translations$settingsTab$km extends Translations$settingsTab$en {
  _Translations$settingsTab$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ការកំណត់';
  @override
  late final _Translations$settingsTab$general$km general = _Translations$settingsTab$general$km._(_root);
  @override
  late final _Translations$settingsTab$receive$km receive = _Translations$settingsTab$receive$km._(_root);
  @override
  late final _Translations$settingsTab$send$km send = _Translations$settingsTab$send$km._(_root);
  @override
  late final _Translations$settingsTab$network$km network = _Translations$settingsTab$network$km._(_root);
  @override
  late final _Translations$settingsTab$other$km other = _Translations$settingsTab$other$km._(_root);
  @override
  String get advancedSettings => 'ការកំណត់កម្រិតខ្ពស់';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$km extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ដោះស្រាយបញ្ហា';
  @override
  String get subTitle => 'ប្រៀបធៀបការកំណត់ទាំងនេះនៅលើឧបករណ៍ទាំងពីរ។';
  @override
  String get solution => 'ដំណោះស្រាយ៖';
  @override
  String get fixButton => 'អនុញ្ញាតការតភ្ជាប់ចូល';
  @override
  late final _Translations$troubleshootPage$firewall$km firewall = _Translations$troubleshootPage$firewall$km._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$km noDiscovery = _Translations$troubleshootPage$noDiscovery$km._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$km noConnection = _Translations$troubleshootPage$noConnection$km._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$km extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ចំណុចប្រទាក់បណ្តាញ';
  @override
  String get info =>
      'តាមលំនាំដើម Kaze ប្រើបណ្តាញទាំងអស់ដែលមាន។ ជ្រើសរើសបណ្តាញដែលត្រូវដកចេញ រួចចាប់ផ្តើមសេវាទទួលឯកសារឡើងវិញដើម្បីអនុវត្តការផ្លាស់ប្តូរ។';
  @override
  String get preview => 'មើលជាមុន';
  @override
  String get whitelist => 'បញ្ជីអនុញ្ញាត';
  @override
  String get blacklist => 'បញ្ជីហាមឃាត់';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$km extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'បានបញ្ចប់មួយផ្នែក';
  @override
  String get timedOut => 'អស់ពេលរង់ចាំ';
  @override
  String get declined => 'បានបដិសេធ';
  @override
  String get withdrawn => 'បានដកសំណើវិញ';
  @override
  String get canceled => 'បានបោះបង់';
  @override
  String get failed => 'បរាជ័យ';
  @override
  String get clipboardFile => 'ឯកសារពីក្ដារតម្បៀតខ្ទាស់';
  @override
  String get clipboardExpired => 'ឯកសារពីក្ដារតម្បៀតខ្ទាស់បានផុតកំណត់';
  @override
  String get earlier => 'កំណត់ត្រាចាស់';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    n,
    one: '1 ធាតុ',
    other: '${n} ធាតុ',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    n,
    one: 'ផ្ទេរ 1 ដង',
    other: 'ផ្ទេរ ${n} ដង',
  );
  @override
  String get title => 'ប្រវត្តិ';
  @override
  String get openFolder => 'បើកថតឯកសារ';
  @override
  String get deleteHistory => 'លុបប្រវត្តិ';
  @override
  String get empty => 'មិនទាន់មានការផ្ទេរ';
  @override
  String get hint => 'ឯកសារ និងសារដែលបានផ្ញើ ឬទទួលនឹងបង្ហាញនៅទីនេះ។';
  @override
  String get disabledHint => 'បើក «រក្សាទុកក្នុងប្រវត្តិ» ក្នុងការកំណត់ ដើម្បីកត់ត្រាការផ្ទេរថ្មីៗ។';
  @override
  late final _Translations$receiveHistoryPage$entryActions$km entryActions = _Translations$receiveHistoryPage$entryActions$km._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$km extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'កម្មវិធី (APK)';
  @override
  String get excludeSystemApps => 'មិនបង្ហាញកម្មវិធីប្រព័ន្ធ';
  @override
  String get excludeAppsWithoutLaunchIntent => 'មិនបង្ហាញកម្មវិធីដែលបើកមិនបាន';
  @override
  String get filters => 'ច្រោះកម្មវិធី';
  @override
  String get noResults => 'រកមិនឃើញកម្មវិធីដែលត្រូវគ្នា';
  @override
  String get loadFailed => 'មិនអាចផ្ទុកបញ្ជីកម្មវិធីបានទេ';
  @override
  String apps({required Object n}) => '${n} កម្មវិធី';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$km extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'ធ្វើសមកាលកម្មក្ដារតម្បៀតខ្ទាស់';
  @override
  String get clipboardSyncHint =>
      'ពេលបើកការធ្វើសមកាលកម្មលើឧបករណ៍ទាំងពីរ ការផ្ញើពី «ក្ដារតម្បៀតខ្ទាស់» នឹងជំនួសខ្លឹមសារក្នុងក្ដារតម្បៀតខ្ទាស់របស់ឧបករណ៍មួយទៀត។ Kaze រក្សាទុកឯកសាររយៈពេល 24 ម៉ោង។';
  @override
  String get clipboardNotSaved => 'មិនអាចរក្សាទុកការកំណត់នេះបានទេ។ ការធ្វើសមកាលកម្មនៅតែបិទ។';
  @override
  String get clipboardRevokePending => 'បានបិទការធ្វើសមកាលកម្មបណ្តោះអាសន្ន។ សូមសាកល្បងរក្សាទុកម្តងទៀត មុនពេលចាប់ផ្តើម Kaze ឡើងវិញ។';
  @override
  String get clipboardUnavailable => 'ត្រូវការការតភ្ជាប់ដែលបានអ៊ិនគ្រីប និងផ្ទៀងផ្ទាត់អត្តសញ្ញាណ។';
  @override
  String get title => 'ព័ត៌មានលម្អិតអំពីឧបករណ៍';
  @override
  String get nickname => 'ឈ្មោះហៅក្រៅ';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'បង្ហាញតែលើឧបករណ៍នេះ។ ទុកឱ្យទទេដើម្បីប្រើឈ្មោះឧបករណ៍។';
  @override
  String get favorite => 'សំណព្វ';
  @override
  String get verify => 'ផ្ទៀងផ្ទាត់អត្តសញ្ញាណឧបករណ៍';
  @override
  String get verifyHint => 'ពិនិត្យថារូបតំណាង ឬស្នាមម្រាមដៃឌីជីថលនៅលើឧបករណ៍ទាំងពីរត្រូវគ្នាឬទេ។';
  @override
  late final _Translations$deviceDetailsPage$info$km info = _Translations$deviceDetailsPage$info$km._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$km channels = _Translations$deviceDetailsPage$channels$km._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$km logs = _Translations$deviceDetailsPage$logs$km._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$km extends Translations$verifyPage$en {
  _Translations$verifyPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ផ្ទៀងផ្ទាត់';
  @override
  String get icons => 'រូបតំណាង';
  @override
  String get text => 'អត្ថបទ';
  @override
  String get question => 'តើវាមើលទៅដូចគ្នានៅលើឧបករណ៍មួយទៀតដែរឬទេ?';
}

// Path: receivePage
class _Translations$receivePage$km extends Translations$receivePage$en {
  _Translations$receivePage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'មិនអាចបញ្ជាក់ការទទួលបានទេ។ ចាប់ផ្តើមសេវាទទួលឯកសារឡើងវិញ រួចសុំឱ្យអ្នកផ្ញើសាកល្បងម្តងទៀត។';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    n,
    one: 'ចង់ផ្ញើឯកសារមួយមកអ្នក',
    other: 'ចង់ផ្ញើឯកសារ ${n} មកអ្នក',
  );
  @override
  String get subTitleMessage => 'បានផ្ញើសារមួយមកអ្នក៖';
  @override
  String get subTitleLink => 'បានផ្ញើតំណមួយមកអ្នក៖';
  @override
  String get canceled => 'អ្នកផ្ញើបានបោះបង់សំណើ។';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$km extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'មិនទទួល';
  @override
  String selected({required Object selected, required Object total}) => 'បានជ្រើសរើស ${selected} ក្នុងចំណោម ${total}';
  @override
  String get title => 'ជម្រើសទទួល';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'ថតកម្មវិធី';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'បានបិទដោយស្វ័យប្រវត្តិ ព្រោះមានថតនៅក្នុងចំណោមធាតុដែលត្រូវទទួល។';
}

// Path: sendPage
class _Translations$sendPage$km extends Translations$sendPage$en {
  _Translations$sendPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'កំពុងគណនា checksum (${curr} / ${n})';
  @override
  String get waiting => 'កំពុងរង់ចាំអ្នកទទួល';
  @override
  String get rejected => 'អ្នកទទួលបានបដិសេធសំណើនេះ។';
  @override
  String get tooManyAttempts => 'បានសាកល្បងបញ្ចូល PIN ច្រើនដងពេក';
  @override
  String get busy => 'អ្នកទទួលកំពុងជាប់រវល់ជាមួយសំណើផ្សេងទៀត។';
}

// Path: progressPage
class _Translations$progressPage$km extends Translations$progressPage$en {
  _Translations$progressPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ឯកសារដែលបានទទួល';
  @override
  String get sent => 'ឯកសារដែលបានផ្ញើ';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    n,
    one: '1 ឯកសារ',
    other: '${n} ឯកសារ',
  );
  @override
  String get retry => 'ព្យាយាមម្តងទៀត';
  @override
  String get titleSending => 'កំពុងផ្ញើឯកសារ';
  @override
  String get titleReceiving => 'កំពុងទទួលឯកសារ';
  @override
  String get savedToGallery => 'បានរក្សាទុកក្នុងបណ្ណាល័យរូបថត';
  @override
  late final _Translations$progressPage$total$km total = _Translations$progressPage$total$km._(_root);
  @override
  late final _Translations$progressPage$remainingTime$km remainingTime = _Translations$progressPage$remainingTime$km._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$km extends Translations$webSharePage$en {
  _Translations$webSharePage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ចែករំលែកតាមតំណ';
  @override
  String get loading => 'កំពុងរៀបចំតំណទាញយក';
  @override
  String get stopping => 'កំពុងបញ្ឈប់ការចែករំលែកតាមតំណ';
  @override
  String get error => 'មិនអាចរៀបចំតំណទាញយកបានទេ';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    n,
    one: 'បើកតំណនេះក្នុងកម្មវិធីរុករក',
    other: 'បើកតំណណាមួយក្នុងចំណោមតំណទាំងនេះក្នុងកម្មវិធីរុករក',
  );
  @override
  String get requests => 'សំណើ';
  @override
  String get noRequests => 'មិនទាន់មានសំណើនៅឡើយ។';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'ទទួលសំណើដោយស្វ័យប្រវត្តិ';
  @override
  String get requirePin => 'តម្រូវឱ្យប្រើលេខកូដ PIN';
  @override
  String pinHint({required Object pin}) => 'លេខកូដ PIN គឺ «${pin}»';
  @override
  String get encryptionHint => 'Kaze ប្រើវិញ្ញាបនបត្រដែលចុះហត្ថលេខាដោយខ្លួនឯង។ កម្មវិធីរុករកអាចស្នើឱ្យអ្នកបញ្ជាក់។';
  @override
  String pendingRequests({required Object n}) => 'សំណើដែលកំពុងរង់ចាំ៖ ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$km extends Translations$webReceivePage$en {
  _Translations$webReceivePage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ទទួលតាមតំណ';
}

// Path: aboutPage
class _Translations$aboutPage$km extends Translations$aboutPage$en {
  _Translations$aboutPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'អំពី Kaze';
  @override
  List<String> get description => [
    'Kaze ផ្ញើឯកសារ ថត និងអត្ថបទរវាងឧបករណ៍ក្នុងបណ្តាញមូលដ្ឋានតែមួយ ដោយមិនត្រូវការគណនី ឬការតភ្ជាប់អ៊ីនធឺណិត។',
  ];
  @override
  String get author => 'អ្នកនិពន្ធ';
  @override
  String get contributors => 'អ្នកចូលរួមចំណែក';
  @override
  String get packagers => 'អ្នករៀបចំកញ្ចប់កម្មវិធី';
  @override
  String get translators => 'អ្នកបកប្រែ';
  @override
  String get licenses => 'អាជ្ញាបណ្ណប្រភពបើកចំហ';
  @override
  String get diagnostics => 'ការវិនិច្ឆ័យបញ្ហា';
  @override
  String get project => 'Kaze នៅលើ GitHub';
  @override
  String get credits => 'ការថ្លែងអំណរគុណដល់ LocalSend';
}

// Path: donationPage
class _Translations$donationPage$km extends Translations$donationPage$en {
  _Translations$donationPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ការឧបត្ថម្ភ';
  @override
  String get info =>
      'LocalSend ជាកម្មវិធីឥតគិតថ្លៃ មានប្រភពកូដបើកចំហ និងគ្មានពាណិជ្ជកម្ម។ បើអ្នកចូលចិត្តកម្មវិធីនេះ អ្នកអាចឧបត្ថម្ភថវិកាដើម្បីគាំទ្រការអភិវឌ្ឍ។';
  @override
  String donate({required Object amount}) => 'ឧបត្ថម្ភចំនួន ${amount}';
  @override
  String get thanks => 'សូមអរគុណយ៉ាងខ្លាំង!';
  @override
  String get restore => 'ស្ដារការទិញឡើងវិញ';
}

// Path: diagnostics
class _Translations$diagnostics$km extends Translations$diagnostics$en {
  _Translations$diagnostics$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'មុខងារកែកំហុស';
  @override
  String get portableMode => 'មុខងារចល័ត';
  @override
  String get executable => 'ផ្លូវឯកសារកម្មវិធី';
  @override
  String get workingDirectory => 'ថតការងារ';
  @override
  String get settingsPath => 'ឯកសារការកំណត់';
  @override
  String get arguments => 'ប៉ារ៉ាម៉ែត្រពេលចាប់ផ្ដើម';
  @override
  String get discovery => 'ការស្វែងរកឧបករណ៍';
  @override
  String get httpLogs => 'កំណត់ហេតុ HTTP';
  @override
  String get copyLogs => 'ចម្លងកំណត់ហេតុទាំងអស់';
  @override
  String get clearLogs => 'សម្អាតកំណត់ហេតុ';
  @override
  String get clearSettings => 'សម្អាតការកំណត់';
  @override
  String get clearWarning => 'ការកំណត់ ឧបករណ៍សំណព្វ ប្រវត្តិ និងអត្តសញ្ញាណឧបករណ៍របស់អ្នកនឹងត្រូវលុប។ បន្ទាប់មក សូមចាប់ផ្ដើម Kaze ឡើងវិញ។';
  @override
  String get resetIdentity => 'កំណត់អត្តសញ្ញាណឧបករណ៍ឡើងវិញ';
  @override
  String get resetWarning => 'Kaze នឹងបង្កើតអត្តសញ្ញាណថ្មីសម្រាប់ឧបករណ៍នេះ។ ឧបករណ៍ផ្សេងទៀតនឹងត្រូវផ្ទៀងផ្ទាត់វាឡើងវិញ។';
  @override
  String get fingerprint => 'ស្នាមម្រាមដៃវិញ្ញាបនបត្រ (SHA-256)';
  @override
  String get certificate => 'វិញ្ញាបនបត្រ';
  @override
  String get publicKey => 'សោសាធារណៈ';
}

// Path: changelogPage
class _Translations$changelogPage$km extends Translations$changelogPage$en {
  _Translations$changelogPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'មិនអាចផ្ទុកកំណត់ត្រាការផ្លាស់ប្តូរបានទេ។';
  @override
  String get translation => 'ការបកប្រែ';
  @override
  String get mobile => 'ឧបករណ៍ចល័ត';
  @override
  String get desktop => 'កុំព្យូទ័រ';
  @override
  String get breaking => 'ការផ្លាស់ប្តូរដែលមិនត្រូវគ្នានឹងកំណែចាស់';
  @override
  String get other => 'ការផ្លាស់ប្តូរផ្សេងទៀត';
  @override
  String get fixes => 'ការកែកំហុស';
  @override
  String get performance => 'ប្រសិទ្ធភាព';
  @override
  String get security => 'សុវត្ថិភាព';
  @override
  String get features => 'មុខងារថ្មី';
  @override
  String get title => 'កំណត់ត្រាការផ្លាស់ប្តូរ';
  @override
  String get preview => 'កំណែសាកល្បង Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'ជ្រើសរើសថតក្នុង File Explorer ដើម្បីទទួលឯកសារបាច់បន្ទាប់។',
      'ចែករំលែកពីកម្មវិធី Android ឬជ្រើសរើសឯកសារក្នុង Kaze រួចផ្ញើទៅឧបករណ៍ច្រើន។',
      'Kaze រក្សាពេលវេលាកែប្រែដើមរបស់ឯកសារ បើទាំងប្រភព និងគោលដៅគាំទ្រមុខងារនេះ។',
    ],
    '0.1.0-beta.1': [
      'ឧបករណ៍សំណព្វនៅតែបង្ហាញ ទោះបីជាមិនបានភ្ជាប់បណ្ដាញក៏ដោយ។ Kaze ផ្ញើឯកសារទៅតែឧបករណ៍ដែលអ្នកបានជ្រើសរើស ហើយកំពុងភ្ជាប់បណ្ដាញប៉ុណ្ណោះ។',
      'ពេលភ្ជាប់តាមអាសយដ្ឋាន IP សូមចុចរូបផ្កាយ ដើម្បីពិនិត្យព័ត៌មានឧបករណ៍ រួចបន្ថែមវាទៅក្នុងបញ្ជីសំណព្វ។',
      'នៅលើទូរសព្ទ ឬថេប្លេត ចុចព្រួញក្បែរឈ្មោះអ្នកទទួល ដើម្បីប្ដូរឧបករណ៍។ ឯកសារដែលបានជ្រើសរើសនឹងនៅដដែល។',
      'បើឯកសារខ្លះដែលបានចែករំលែកមិនអាចបើកបាន Kaze នឹងជូនដំណឹងដល់អ្នក។ អ្នកនៅតែអាចផ្ញើឯកសារដែលនៅសល់បាន។',
    ],
    '0.1.0-alpha.8': [
      'នៅលើទូរសព្ទ ចុចរូបតំណាងឧបករណ៍នៅខាងលើ ដើម្បីមើលព័ត៌មានបណ្តាញ ឬបើក និងបិទការទទួលឯកសារ។',
      'នៅលើឧបករណ៍នីមួយៗ បើកព័ត៌មានលម្អិតរបស់ឧបករណ៍មួយទៀត ហើយបើក «ធ្វើសមកាលកម្មក្ដារតម្បៀតខ្ទាស់»។ ផ្ញើអត្ថបទ ឬឯកសារដែលគាំទ្រពី «ក្ដារតម្បៀតខ្ទាស់» រួចបិទភ្ជាប់នៅលើឧបករណ៍មួយទៀត។ ការចម្លងតែមួយមុខមិនផ្ញើអ្វីទេ។',
      'នៅលើ Windows ប្រើម៉ឺនុយទទួលដើម្បីពិនិត្យ ឬបោះបង់ការជ្រើសរើសថតសម្រាប់ឯកសារបាច់បន្ទាប់។ ថតលំនាំដើមរបស់អ្នកនៅដដែល។',
      'បើកការផ្ទេរក្នុងប្រវត្តិដើម្បីមើលថាតើអ្នកបានទទួលឯកសារណាខ្លះ ទោះបីជាការផ្ទេរត្រូវបានបោះបង់ ឬទទួលបានតែមួយផ្នែកក៏ដោយ។',
      'ពេលការផ្ទេរបរាជ័យ Kaze នឹងពន្យល់ពីអ្វីដែលបានកើតឡើង និងអ្វីដែលអ្នកអាចធ្វើបន្ទាប់។',
      'ទាញយក Kaze CLI ដាច់ដោយឡែកសម្រាប់ Windows, macOS ឬ Linux ដើម្បីផ្ញើឯកសារ ថត និងអត្ថបទតាមបន្ទាត់បញ្ជា។',
    ],
    '0.1.0-alpha.7': [
      'លើថេប្លេតដែលបង្ហាញមួយជួរឈរ អ្នកអាចជ្រើសរើសឯកសារ និងមេឌៀនៅពីលើបញ្ជីឧបករណ៍។ ឧបករណ៍នៅជិតនឹងបង្ហាញខាងក្រោមប៊ូតុងទាំងនេះពេលភ្ជាប់បណ្តាញ។',
      'ក្នុងទិដ្ឋភាពពីរជួរឈរ ចុចលើជួរដេករបស់ឧបករណ៍ដើម្បីជ្រើសរើសវា។ ប្រើរូបផ្កាយដើម្បីគ្រប់គ្រងបញ្ជីសំណព្វ និងប៊ូតុងព័ត៌មានដើម្បីមើលព័ត៌មានលម្អិត។',
      'លើថេប្លេតដែលបង្ហាញពីរជួរឈរ ចុច «ផ្ញើ» មុនពេលជ្រើសរើសឧបករណ៍ដើម្បីបើកផ្ទាំងអ្នកទទួល។ ជ្រើសរើសឧបករណ៍មួយ ឬច្រើន ឬបិទផ្ទាំងដើម្បីរក្សាសេចក្តីព្រាង។',
      'ពេលបង្វិលថេប្លេត ឯកសារ និងអ្នកទទួលដែលបានជ្រើសរើសនៅដដែល ទោះបីជាបញ្ជីសំណព្វបើកក៏ដោយ។',
    ],
    '0.1.0-alpha.6': [
      'លើកុំព្យូទ័រ ចុច «ផ្ញើ» ដើម្បីជ្រើសរើសឧបករណ៍មួយ ឬច្រើន។ បើបានជ្រើសរើសរួចហើយ ការផ្ទេរនឹងចាប់ផ្តើមភ្លាម។ Kaze នឹងចងចាំជម្រើសរបស់អ្នកសម្រាប់បាច់បន្ទាប់។',
      'ចុចលើជួរដេករបស់ឧបករណ៍លើកុំព្យូទ័រដើម្បីជ្រើសរើសវា។ ប្រើប៊ូតុងផ្កាយ និងព័ត៌មានដើម្បីគ្រប់គ្រងបញ្ជីសំណព្វ ឬមើលព័ត៌មានលម្អិតដោយមិនប្តូរជម្រើស។',
      'ទំព័រព័ត៌មានលម្អិតឧបករណ៍ ប្រវត្តិ និងការកំណត់ ប្រើចលនាប្តូរទំព័រដូចគ្នា និងអនុវត្តតាមការកំណត់កាត់បន្ថយចលនា។',
      'តាមដានវឌ្ឍនភាពនៃឯកសារនីមួយៗពេលកំពុងផ្ទេរ។ ពេលបិទលទ្ធផល ធាតុដែលមិនទាន់ផ្ញើនៅតែត្រូវបានជ្រើសរើស។',
      'បើកការផ្ទេរក្នុងប្រវត្តិដើម្បីមើលឯកសារក្នុងបាច់នោះ។ កំណត់ត្រាចាស់ដែលគ្មានលេខបាច់នឹងបង្ហាញដាច់ដោយឡែក។',
      'នៅលើ Android អ្នកអាចរក្សាទុកឯកសារដែលទទួលបានក្នុងថតឯកសារទាញយករបស់ប្រព័ន្ធ។ រូបថតដែលចែករំលែកពីបណ្ណាល័យនឹងរក្សាពេលវេលាកែប្រែដើម បើមានព័ត៌មាននេះ។',
      'ប្រើតំណដែលបានចែករំលែកដើម្បីទាញយកឯកសារដែលបានជ្រើសរើស ឬទាញយកទាំងបាច់ជាឯកសារ ZIP។',
      'ជ្រើសរើស APK របស់ Android ដែលត្រូវនឹងឧបករណ៍របស់អ្នក ដើម្បីកាត់បន្ថយទំហំទាញយកពេលធ្វើបច្ចុប្បន្នភាព។',
    ],
    '0.1.0-alpha.5': [
      'រកមើលរូបតំណាងកំប្រុកឆ្នូតនៅលើកុំព្យូទ័រ និងទូរសព្ទ។',
      'សាកល្បងកម្រងពណ៌ត្នោតគ្រាប់កៅឡាក់ថ្មីក្នុងរបៀបភ្លឺ ឬងងឹត។ ជ្រើសរើស Kaze នៅក្នុង ការកំណត់ → ពណ៌ ដើម្បីប្តូរពីពណ៌ប្រព័ន្ធ ឬពណ៌ផ្ទាល់ខ្លួន។',
      'នៅលើ Android អ្នកក៏អាចឃើញកំប្រុកឆ្នូតនៅលើរូបតំណាងតាមស្បែកកម្មវិធី ការកំណត់រហ័ស និងការជូនដំណឹងអំពីការផ្ទេរផងដែរ។',
      'នៅលើ macOS រូបតំណាងក្នុង Dock នឹងលុបស្ថានភាពចាស់ នៅពេលអ្នកបិទលទ្ធផលផ្ទេរ ឬចាប់ផ្តើមការផ្ទេរថ្មី។',
    ],
    '0.1.0-alpha.4': [
      'ពេលកាន់ទូរសព្ទផ្ដេក អ្នកអាចឃើញឯកសារ និងឧបករណ៍នៅជិតបង្ហាញទន្ទឹមគ្នា។ ប៊ូតុងផ្ញើនៅតែមើលឃើញពេលអ្នកអូសមើលបញ្ជីឯកសារ។',
      'បង្វិលថេប្លេត ឬកែទំហំផ្ទាំងអេក្រង់បំបែកដោយមិនបាត់បង់ជម្រើសឯកសារ និងឧបករណ៍។ បង្អួចធំទូលាយបង្ហាញពីរជួរឈរ។',
      'អូសមើលរូបថតដែលបានចែករំលែកពី Android ខណៈរូបភាពតូចកំពុងផ្ទុកនៅផ្ទៃខាងក្រោយ។',
      'ពេលបិទផ្ទាំងចែករំលែក ឧបករណ៍ផ្សេង ឬអេក្រង់ទទេរបស់ Kaze លែងលេចឡើងមួយភ្លែតទៀតហើយ។',
      'ឈ្មោះឯកសារវែងនៅលើបន្ទាត់តែមួយពេលអ្នកពិនិត្យឯកសារដែលផ្ញើមក។',
    ],
    '0.1.0-alpha.3': [
      'តាមដានវឌ្ឍនភាពលើទំព័រផ្ទេរ ហើយបើកថតគោលដៅពីជួរដេករបស់ឧបករណ៍។',
      'ពិនិត្យឯកសារ សារ និងតំណដែលផ្ញើមកដោយមិនចាំបាច់ចាកចេញពីទំព័រផ្ទេរ។ ពេលរួចរាល់ អ្នកនឹងត្រឡប់ទៅជម្រើសមុន។',
      'ពេលចែករំលែកពីកម្មវិធី Android ផ្សេង អ្នកនៅតែឃើញកម្មវិធីដើមនៅពីក្រោយផ្ទាំង Kaze។',
      'រកមើល Kaze ក្នុងម៉ឺនុយ «ផ្ញើទៅ» របស់ File Explorer។',
    ],
    '0.1.0-alpha.2': [
      'ឧបករណ៍នៅជិត និងឯកសារដែលបានជ្រើសរើសនៅតែបង្ហាញទន្ទឹមគ្នាពេលអ្នកប្តូរទំហំ ពង្រីកពេញអេក្រង់ ឬស្ដារទំហំបង្អួចលើកុំព្យូទ័រ។',
      'បើក «ចងចាំទំហំ និងទីតាំងបង្អួច» ក្នុងការកំណត់ ដើម្បីបើក Kaze ឡើងវិញតាមទំហំបង្អួចធម្មតាដែលបានប្រើចុងក្រោយ។',
    ],
    '0.1.0-alpha.1': [
      'ផ្ញើឯកសារពីកុំព្យូទ័រ ឬជ្រើសរើសថតសម្រាប់ទទួលឯកសារបាច់បន្ទាប់។',
      'ចែករំលែកពីកម្មវិធីនៅលើទូរសព្ទ ពិនិត្យធាតុដែលបានជ្រើសរើស រួចជ្រើសរើសឧបករណ៍មួយ ឬច្រើន។',
      'Kaze រក្សាពេលវេលាកែប្រែដើមរបស់ឯកសារ បើទាំងប្រភព និងគោលដៅគាំទ្រមុខងារនេះ។',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$km extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'អ្វីថ្មីនៅក្នុង ${version}';
  @override
  late final _Translations$whatsNewPage$changes$km changes = _Translations$whatsNewPage$changes$km._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$km extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'គួរអោយស្រលាញ់',
    'ស្រស់ស្អាត',
    'ធំ',
    'ភ្លឺចែកចាំង',
    'ស្អាត',
    'ពូកែ',
    'ឡូយ',
    'គួរអោយស្រលាញ់',
    'គួរអោយទាក់ទាញ',
    'ហ្មត់ចត់',
    'មានថាមពល',
    'សន្សំសំចៃ',
    'អស្ចារ្យ',
    'លឿន',
    'ល្អ',
    'ស្រស់ស្រាយ',
    'ល្អ',
    'ស្រស់ស្អាត',
    'ល្អណាស់',
    'សង្ហា',
    'ទាក់ទាញ',
    'រួសរាយ',
    'គួរអោយស្រលាញ់',
    'អាថ៌កំបាំង',
    'គួរអោយសរសើរ',
    'ល្អ',
    'អត់ធ្មត់',
    'ស្រស់ស្អាត',
    'មានអំណាច',
    'អ្នកមាន',
    'សម្ងាត់',
    'ឆ្លាតវៃ',
    'រឹងមាំ',
    'ពិសេស',
    'យុទ្ធសាស្ត្រ',
    'រឹងប៉ឹង',
    'ផ្ជិតផ្ចង់',
    'ប្រាជ្ញា',
  ];
  @override
  List<String> get fruits => [
    'ផ្លែប៉ោម',
    'ផ្លែបឺរ',
    'ផ្លែចេក',
    'ផ្លែ Blackberry',
    'ផ្លែ Blueberry',
    'ផ្កាខាត់ណាខៀវ',
    'ផ្លែការ៉ុត',
    'ផ្លែឆឺរី',
    'ផ្លែដូង',
    'ផ្លែទំពាំងបាយជូ',
    'ផ្លែក្រូចឆ្មា',
    'បន្លែ',
    'ផ្លែស្វាយ',
    'ផ្លែឪឡឹក',
    'ផ្សិត',
    'ខ្ទឹមបារាំង',
    'ផ្លែក្រូច',
    'ផ្លែល្ហុង',
    'ផ្លែប៉េស',
    'ផ្លែសឺរី',
    'ផ្លែម្នាស់',
    'ដំឡូង',
    'ផ្លែល្ពៅ',
    'ផ្លែ Raspberry',
    'ផ្លែស្ត្របឺរី',
    'ផ្លែប៉េងប៉ោះ',
  ];

  /// នៅក្នុងភាសាខ្លះ គុណនាមអាចនឹងនៅខាងក្រោយនាមវិញ។
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$km extends Translations$dialogs$en {
  _Translations$dialogs$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$km addFile = _Translations$dialogs$addFile$km._(_root);
  @override
  late final _Translations$dialogs$openFile$km openFile = _Translations$dialogs$openFile$km._(_root);
  @override
  late final _Translations$dialogs$addressInput$km addressInput = _Translations$dialogs$addressInput$km._(_root);
  @override
  late final _Translations$dialogs$cancelSession$km cancelSession = _Translations$dialogs$cancelSession$km._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$km cannotOpenFile = _Translations$dialogs$cannotOpenFile$km._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$km encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$km._(_root);
  @override
  late final _Translations$dialogs$errorDialog$km errorDialog = _Translations$dialogs$errorDialog$km._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$km favoriteDialog = _Translations$dialogs$favoriteDialog$km._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$km favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$km._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$km favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$km._(_root);
  @override
  late final _Translations$dialogs$fileInfo$km fileInfo = _Translations$dialogs$fileInfo$km._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$km fileNameInput = _Translations$dialogs$fileNameInput$km._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$km historyClearDialog = _Translations$dialogs$historyClearDialog$km._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$km localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$km._(_root);
  @override
  late final _Translations$dialogs$messageInput$km messageInput = _Translations$dialogs$messageInput$km._(_root);
  @override
  late final _Translations$dialogs$noFiles$km noFiles = _Translations$dialogs$noFiles$km._(_root);
  @override
  late final _Translations$dialogs$noPermission$km noPermission = _Translations$dialogs$noPermission$km._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$km notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$km._(_root);
  @override
  late final _Translations$dialogs$qr$km qr = _Translations$dialogs$qr$km._(_root);
  @override
  late final _Translations$dialogs$quickActions$km quickActions = _Translations$dialogs$quickActions$km._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$km quickSaveNotice = _Translations$dialogs$quickSaveNotice$km._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$km quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$km._(_root);
  @override
  late final _Translations$dialogs$pin$km pin = _Translations$dialogs$pin$km._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$km sendModeHelp = _Translations$dialogs$sendModeHelp$km._(_root);
  @override
  late final _Translations$dialogs$zoom$km zoom = _Translations$dialogs$zoom$km._(_root);
}

// Path: sanitization
class _Translations$sanitization$km extends Translations$sanitization$en {
  _Translations$sanitization$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ឈ្មោះឯកសារមិនអាចទទេបានទេ';
  @override
  String get invalid => 'ឈ្មោះឯកសារមានផ្ទុកនូវតួអក្សរដែលមិនត្រឹមត្រូវ';
}

// Path: tray
class _Translations$tray$km extends Translations$tray$en {
  _Translations$tray$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'ចាកចេញពី Kaze';
  @override
  String get closeWindows => 'ចាកចេញ';
}

// Path: web
class _Translations$web$km extends Translations$web$en {
  _Translations$web$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'បញ្ចូលលេខកូដ PIN';
  @override
  String get invalidPin => 'លេខកូដ PIN មិនត្រឹមត្រូវ';
  @override
  String get tooManyAttempts => 'បានសាកល្បងច្រើនដងពេក';
  @override
  String get rejected => 'បានបដិសេធ';
  @override
  String get files => 'ឯកសារ';
  @override
  String get fileName => 'ឈ្មោះឯកសារ';
  @override
  String get size => 'ទំហំ';
}

// Path: assetPicker
class _Translations$assetPicker$km extends Translations$assetPicker$en {
  _Translations$assetPicker$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'បញ្ជាក់';
  @override
  String get cancel => 'បោះបង់';
  @override
  String get edit => 'កែសម្រួល';
  @override
  String get gifIndicator => 'រូបចលនា GIF';
  @override
  String get loadFailed => 'ការផ្ទុកបរាជ័យ';
  @override
  String get original => 'ប្រភពដើម';
  @override
  String get preview => 'មើលលទ្ធផលទុកមុន';
  @override
  String get select => 'ជ្រើសរើស';
  @override
  String get emptyList => 'បញ្ជីទទេ';
  @override
  String get unSupportedAssetType => 'ប្រភេទឯកសារដែលមិនគាំទ្រ។';
  @override
  String get unableToAccessAll => 'មិនអាចចូលប្រើឯកសារទាំងអស់នៅលើឧបករណ៍បានទេ';
  @override
  String get viewingLimitedAssetsTip => 'អ្នកអាចមើលបានតែឯកសារ និងអាល់ប៊ុមដែលកម្មវិធីអាចចូលប្រើបានប៉ុណ្ណោះ។';
  @override
  String get changeAccessibleLimitedAssets => 'ចុចដើម្បីធ្វើបច្ចុប្បន្នភាពឯកសារដែលអាចចូលប្រើបាន។';
  @override
  String get accessAllTip =>
      'កម្មវិធីអាចចូលប្រើបានតែឯកសារមួយចំនួននៅលើឧបករណ៍ប៉ុណ្ណោះ។ ចូលទៅកាន់ការកំណត់ប្រព័ន្ធ ហើយអនុញ្ញាតឱ្យកម្មវិធីចូលប្រើមាតិកាទាំងអស់នៅលើឧបករណ៍។';
  @override
  String get goToSystemSettings => 'ចូលទៅកាន់ការកំណត់របស់ប្រព័ន្ធ';
  @override
  String get accessLimitedAssets => 'បន្តជាមួយនឹងការចូលប្រើមានកំណត់';
  @override
  String get accessiblePathName => 'ឯកសារដែលអាចចូលប្រើបាន';
  @override
  String get sTypeAudioLabel => 'សំឡេង';
  @override
  String get sTypeImageLabel => 'រូបភាព';
  @override
  String get sTypeVideoLabel => 'វីដេអូ';
  @override
  String get sTypeOtherLabel => 'មាតិកាផ្សេងទៀត';
  @override
  String get sActionPlayHint => 'ចាក់';
  @override
  String get sActionPreviewHint => 'មើលលទ្ធផលទុកមុន';
  @override
  String get sActionSelectHint => 'ជ្រើសរើស';
  @override
  String get sActionSwitchPathLabel => 'ប្តូរទីតាំង';
  @override
  String get sActionUseCameraHint => 'ប្រើកាមេរ៉ា';
  @override
  String get sNameDurationLabel => 'រយៈពេល';
  @override
  String get sUnitAssetCountLabel => 'ចំនួន';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$km extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP៖';
  @override
  String get port => 'ច្រក៖';
  @override
  String get alias => 'ឈ្មោះឧបករណ៍៖';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$km extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'សួររាល់ពេល';
  @override
  String get favorites => 'តែឧបករណ៍សំណព្វ';
  @override
  String get on => 'ឧបករណ៍ទាំងអស់';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$km extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'ជ្រើសរើសខ្លឹមសារ';
  @override
  String get contentHint => 'ឯកសារ ថត រូបថត ឬអត្ថបទ';
  @override
  String get receiverOff => 'បានបិទការទទួលឯកសារ';
  @override
  String get stoppingReceiver => 'កំពុងបិទការទទួលឯកសារ';
  @override
  String get receiverInUse => 'អ្នកអាចប្តូរការកំណត់នេះបានពេលផ្ទេរ និងចែករំលែករួច។';
  @override
  String get receiverChanged => 'ស្ថានភាពនៃការទទួលឯកសារបានផ្លាស់ប្តូរ។ ពិនិត្យ រួចសាកល្បងម្តងទៀត។';
  @override
  String get receiverStopFailed => 'មិនអាចបញ្ជាក់ថាបានបិទការទទួលហើយឬនៅទេ។';
  @override
  String selected({required Object n}) => 'បានជ្រើសរើស ${n} ធាតុ';
  @override
  String get clear => 'សម្អាត';
  @override
  String get cleared => 'បានសម្អាតបញ្ជីដែលបានជ្រើសរើស';
  @override
  String get undo => 'មិនធ្វើវិញ';
  @override
  String get newDevice => 'បន្ថែមឧបករណ៍';
  @override
  String get to => 'ផ្ញើទៅ';
  @override
  String several({required Object n}) => 'ផ្ញើទៅឧបករណ៍ ${n} គ្រឿង';
  @override
  String get link => 'តំណ';
  @override
  String get browse => 'រកមើលឯកសារ';
  @override
  String get browseHint => 'ជ្រើសរើសឯកសារច្រើនដោយប្រើកម្មវិធីជ្រើសឯកសាររបស់ប្រព័ន្ធ';
  @override
  String get folder => 'ជ្រើសរើសថត';
  @override
  String get folderHint => 'រួមបញ្ចូលឯកសារក្នុងថតរង';
  @override
  String get emptyFolder => 'ថតនេះមិនមានឯកសារដែលអាចផ្ញើបានទេ។';
  @override
  String get receive => 'ទទួលឯកសារឬទេ?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$km extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'រួចរាល់ដើម្បីផ្ញើ';
  @override
  String get empty => 'មិនទាន់ជ្រើសរើសអ្វីទេ';
  @override
  String pasteHint({required Object shortcut}) => 'ចុច ${shortcut} ដើម្បីបិទភ្ជាប់ឯកសារ រូបភាព ឬអត្ថបទ';
  @override
  String get remove => 'ដកចេញពីបញ្ជីដែលបានជ្រើសរើស';
  @override
  String get clear => 'សម្អាតបញ្ជីដែលបានជ្រើសរើស';
  @override
  String get title => 'ធាតុដែលបានជ្រើសរើស';
  @override
  String files({required Object files}) => 'បានជ្រើសរើសឯកសារ ${files}';
  @override
  String size({required Object size}) => 'ទំហំ៖ ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$km extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'កាមេរ៉ា';
  @override
  String get albums => 'អាល់ប៊ុម';
  @override
  String get images => 'រូបភាព';
  @override
  String get audio => 'សំឡេង';
  @override
  String get videos => 'វីដេអូ';
  @override
  String get otherFiles => 'ឯកសារផ្សេងទៀត';
  @override
  String get file => 'ឯកសារ';
  @override
  String get folder => 'ថតឯកសារ';
  @override
  String get media => 'មេឌៀ';
  @override
  String get text => 'អត្ថបទ';
  @override
  String get app => 'កម្មវិធី';
  @override
  String get clipboard => 'ក្ដារតម្បៀតខ្ទាស់';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$km extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'អ្នកទទួលតែម្នាក់';
  @override
  String get multiple => 'អ្នកទទួលច្រើននាក់';
  @override
  String get link => 'ចែករំលែកតាមតំណ';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$km extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ទូទៅ';
  @override
  String get brightness => 'ស្បែកកម្មវិធី';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$km brightnessOptions = _Translations$settingsTab$general$brightnessOptions$km._(
    _root,
  );
  @override
  String get color => 'ពណ៌';
  @override
  late final _Translations$settingsTab$general$colorOptions$km colorOptions = _Translations$settingsTab$general$colorOptions$km._(_root);
  @override
  String get language => 'ភាសា';
  @override
  late final _Translations$settingsTab$general$languageOptions$km languageOptions = _Translations$settingsTab$general$languageOptions$km._(_root);
  @override
  String get saveWindowPlacement => 'រក្សាទុកទីតាំងបង្អួចពេលចាកចេញ';
  @override
  String get saveWindowPlacementWindows => 'ចងចាំទំហំ និងទីតាំងបង្អួច';
  @override
  String get alwaysOnTop => 'នៅខាងលើជានិច្ច';
  @override
  String get alwaysOnTopUnavailable => 'មិនគាំទ្រលើ Wayland';
  @override
  String get minimizeToTray => 'បង្រួមទៅថាសប្រព័ន្ធ ឬរបារម៉ឺនុយពេលបិទ';
  @override
  String get launchAtStartup => 'ចាប់ផ្តើមដោយស្វ័យប្រវត្តិបន្ទាប់ពីចូលគណនី';
  @override
  String get launchMinimized => 'លាក់បង្អួចពេលចាប់ផ្តើមដោយស្វ័យប្រវត្តិ';
  @override
  String get showInContextMenu => 'បង្ហាញ Kaze ក្នុងម៉ឺនុយ File Explorer';
  @override
  String get contextMenuHint => 'ចុចកណ្ដុរស្ដាំលើឯកសារ ហើយជ្រើសរើស ផ្ញើទៅ → Kaze។ ចុចកណ្ដុរស្ដាំលើកន្លែងទំនេរក្នុងថត ដើម្បីទទួលឯកសារនៅទីនោះ។';
  @override
  String get softwareRendering => 'ការបង្ហាញតាមសូហ្វវែរ';
  @override
  String get softwareRenderingDescription =>
      'ប្រើជម្រើសនេះ ប្រសិនបើបង្អួចនៅទទេ បង្ហាញមិនត្រឹមត្រូវ ឬបិទខ្លួនឯងពេលចាប់ផ្តើម។ មានប្រសិទ្ធភាពក្រោយចាប់ផ្តើមឡើងវិញ។';
  @override
  String get animations => 'ចលនា';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$km extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ទទួល';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'បញ្ចប់ដោយស្វ័យប្រវត្តិ';
  @override
  String get destination => 'រក្សាទុកក្នុងថត';
  @override
  String get downloads => 'ឯកសារទាញយក';
  @override
  String get saveToGallery => 'រក្សាទុកមេឌៀក្នុងបណ្ណាល័យរូបថត';
  @override
  String get saveToHistory => 'រក្សាទុកក្នុងប្រវត្តិ';
  @override
  String get verifyChecksums => 'ផ្ទៀងផ្ទាត់ checksum នៅពេលទទួលឯកសារ';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$km extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ផ្ញើ';
  @override
  String get shareViaLinkAutoAccept => 'ទទួលសំណើដោយស្វ័យប្រវត្តិពេលចែករំលែកតាមតំណ';
  @override
  String get createChecksums => 'បង្កើត checksum នៅពេលផ្ញើឯកសារ';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$km extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'បណ្តាញ';
  @override
  String get needRestart => 'ចាប់ផ្តើមសេវាទទួលឯកសារឡើងវិញដើម្បីអនុវត្តការផ្លាស់ប្តូរ';
  @override
  String get server => 'សេវាទទួលឯកសារ';
  @override
  String get alias => 'ឈ្មោះឧបករណ៍';
  @override
  String get deviceType => 'ប្រភេទឧបករណ៍';
  @override
  late final _Translations$settingsTab$network$deviceTypes$km deviceTypes = _Translations$settingsTab$network$deviceTypes$km._(_root);
  @override
  String get deviceModel => 'ម៉ូដែលឧបករណ៍';
  @override
  String get port => 'ច្រក';
  @override
  String get network => 'បណ្តាញ';
  @override
  late final _Translations$settingsTab$network$networkOptions$km networkOptions = _Translations$settingsTab$network$networkOptions$km._(_root);
  @override
  String get discoveryTimeout => 'រយៈពេលរង់ចាំការស្វែងរក (មិល្លីវិនាទី)';
  @override
  String get invalidTimeout => 'បញ្ចូលចំនួនមិល្លីវិនាទីជាចំនួនគត់ធំជាង 0។';
  @override
  String get useSystemName => 'ប្រើប្រាស់ឈ្មោះរបស់ប្រព័ន្ធ';
  @override
  String get generateRandomAlias => 'បង្កើតឈ្មោះឧបករណ៍';
  @override
  String portWarning({required Object defaultPort}) => 'បើអ្នកកំណត់ច្រកដោយខ្លួនឯង ឧបករណ៍ផ្សេងអាចរកអ្នកមិនឃើញ។ ច្រកលំនាំដើម៖ ${defaultPort}';
  @override
  String get encryption => 'ការអ៊ិនគ្រីប';
  @override
  String get multicastGroup => 'អាសយដ្ឋានពហុផ្សាយ';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'បើអ្នកកំណត់អាសយដ្ឋានពហុផ្សាយដោយខ្លួនឯង ឧបករណ៍ផ្សេងអាចរកអ្នកមិនឃើញ។ អាសយដ្ឋានលំនាំដើម៖ ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$km extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ផ្សេងៗ';
  @override
  String get support => 'ជួយគាំទ្រ LocalSend';
  @override
  String get donate => 'ការឧបត្ថម្ភ';
  @override
  String get privacyPolicy => 'គោលការណ៍ឯកជនភាព';
  @override
  String get termsOfUse => 'លក្ខខណ្ឌនៃការប្រើប្រាស់';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$km extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'មិនអាចបញ្ចប់សកម្មភាពនេះបានទេ។ ពិនិត្យសិទ្ធិ ឬពិនិត្យការកំណត់ជញ្ជាំងភ្លើងដោយខ្លួនឯង។';
  @override
  String confirm({required Object port}) =>
      'ច្បាប់ទាំងនេះអនុញ្ញាតការតភ្ជាប់ TCP និង UDP ចូលតាមច្រក ${port} សម្រាប់គ្រប់ប្រវត្តិរូបបណ្តាញ។ Windows នឹងស្នើសុំសិទ្ធិអ្នកគ្រប់គ្រង។';
  @override
  String get preview => 'ពិនិត្យពាក្យបញ្ជាជញ្ជាំងភ្លើង';
  @override
  String get symptom => 'អាចផ្ញើ តែមិនអាចទទួល';
  @override
  String solution({required Object port}) => 'ពិនិត្យមើលថាតើជញ្ជាំងភ្លើងអនុញ្ញាតឱ្យ Kaze ទទួលការតភ្ជាប់ TCP និង UDP តាមច្រក ${port} ឬទេ។';
  @override
  String get openFirewall => 'បើកការកំណត់ជញ្ជាំងភ្លើង';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$km extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'រកមិនឃើញឧបករណ៍';
  @override
  String get solution =>
      'ភ្ជាប់ឧបករណ៍ទាំងពីរទៅបណ្តាញមូលដ្ឋានតែមួយ។ ប្រៀបធៀបច្រក អាសយដ្ឋានពហុផ្សាយ និងការកំណត់អ៊ិនគ្រីប។ អ្នកក៏អាចភ្ជាប់តាមអាសយដ្ឋាន IP ពីបញ្ជីឧបករណ៍បានដែរ។';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$km extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ឧបករណ៍ទាំងពីរមិនអាចភ្ជាប់គ្នាបាន';
  @override
  String get solution =>
      'ប្រាកដថាបានបើកការទទួលនៅលើឧបករណ៍ទាំងពីរ។ បណ្តាញសម្រាប់ភ្ញៀវខ្លះញែកឧបករណ៍ចេញពីគ្នា។ សាកល្បងបណ្តាញដែលអនុញ្ញាតឱ្យឧបករណ៍ទាក់ទងគ្នា។';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$km extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'បើកឯកសារ';
  @override
  String get showInFolder => 'បង្ហាញក្នុងថត';
  @override
  String get info => 'ព័ត៌មាន';
  @override
  String get deleteFromHistory => 'លុបចេញពីប្រវត្តិ';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$km extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'ឈ្មោះ';
  @override
  String get version => 'កំណែ';
  @override
  String protocol({required Object version}) => 'ពិធីការ v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$km extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ព័ត៌មានលម្អិតអំពីការតភ្ជាប់';
  @override
  String get copy => 'ចម្លងអាសយដ្ឋាន និងច្រក';
  @override
  String get encrypted => 'ការតភ្ជាប់ដែលបានអ៊ិនគ្រីប';
  @override
  String get unencrypted => 'ការតភ្ជាប់ដែលមិនបានអ៊ិនគ្រីប';
  @override
  String get mixed => 'អាសយដ្ឋានខ្លះមិនបានអ៊ិនគ្រីប';
  @override
  String get unavailable => 'មិនមានអាសយដ្ឋានបណ្តាញមូលដ្ឋាន';
  @override
  String get you => 'អ្នក';
  @override
  String get outgoing => 'ពីឧបករណ៍នេះ';
  @override
  String get incoming => 'ពីឧបករណ៍មួយទៀត';
  @override
  String get unreachable => 'មិនអាចភ្ជាប់ទៅអាសយដ្ឋានណាមួយបានទេ';
  @override
  String get works => 'ដំណើរការ';
  @override
  String get notTested => 'មិនទាន់សាកល្បង';
  @override
  String get failed => 'បរាជ័យ';
  @override
  String get notSeen => 'មិនទាន់ឃើញ';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$km extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ប្រវត្តិការតភ្ជាប់';
  @override
  String get empty => 'មិនទាន់មានកំណត់ត្រាការតភ្ជាប់ទេ។';
  @override
  String get refresh => 'ផ្ទុកប្រវត្តិឡើងវិញ';
  @override
  String get copy => 'ចម្លងប្រវត្តិការតភ្ជាប់';
  @override
  String outbound({required Object protocol, required Object host}) => 'បានភ្ជាប់តាម ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => 'មិនអាចភ្ជាប់តាម ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'ឧបករណ៍មួយទៀតបានភ្ជាប់មកតាម ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'បានទទួលសេចក្តីប្រកាសពហុផ្សាយ (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$km extends Translations$progressPage$total$en {
  _Translations$progressPage$total$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$km title = _Translations$progressPage$total$title$km._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ឯកសារ: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'ទំហំ: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'ល្បឿន: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$km extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    m,
    other: '${m} នាទី',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('km'))(
    h,
    other: '${h} ម៉ោង',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$km extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$km v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$km._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$km extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'បន្ថែមទៅការជ្រើសរើស';
  @override
  String get content => 'តើអ្នកចង់បន្ថែមអ្វី?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$km extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'បើកឯកសារ';
  @override
  String get content => 'តើអ្នកចង់បើកឯកសារដែលបានទទួលឬទេ?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$km extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ភ្ជាប់ទៅឧបករណ៍';
  @override
  String get hashtag => 'ហាសថេក';
  @override
  String get ip => 'អាសយដ្ឋាន IP';
  @override
  String get recentlyUsed => 'បានប្រើថ្មីៗនេះ៖';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$km extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'បញ្ឈប់ការផ្ទេរនេះឬទេ?';
  @override
  String get content => 'ឯកសារដែលផ្ទេរមិនទាន់រួចត្រូវផ្ញើម្តងទៀត។';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$km extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'មិនអាចបើកឯកសារបានទេ';
  @override
  String content({required Object file}) => 'ពិនិត្យមើលថាតើ «${file}» ត្រូវបានផ្លាស់ទី ប្តូរឈ្មោះ ឬលុបឬទេ។';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$km extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'បានបិទការអ៊ិនគ្រីប';
  @override
  String get content => 'នៅពេលបិទការអ៊ិនគ្រីប ការផ្ទេរប្រើ HTTP ដែលមិនបានអ៊ិនគ្រីប។';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$km extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$km extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'បញ្ជីសំណព្វ';
  @override
  String get noFavorites => 'មិនទាន់មានឧបករណ៍ក្នុងបញ្ជីសំណព្វទេ។';
  @override
  String get addFavorite => 'បន្ថែម';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$km extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ដកចេញពីបញ្ជីសំណព្វ';
  @override
  String content({required Object name}) => 'ដក «${name}» ចេញពីបញ្ជីសំណព្វឬទេ?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$km extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'ឧបករណ៍នេះមានក្នុងបញ្ជីសំណព្វរួចហើយ។ ចុចរក្សាទុកដើម្បីធ្វើបច្ចុប្បន្នភាពព័ត៌មាន។';
  @override
  String get titleAdd => 'បន្ថែមទៅបញ្ជីសំណព្វ';
  @override
  String get titleEdit => 'កែប្រែឧបករណ៍សំណព្វ';
  @override
  String get name => 'ឈ្មោះឧបករណ៍';
  @override
  String get auto => '(ស្វ័យប្រវត្តិ)';
  @override
  String get ip => 'អាសយដ្ឋាន IP';
  @override
  String get port => 'ច្រក';
  @override
  String get invalidPort => 'សូមបញ្ចូលចំនួនគត់ចន្លោះពី 1 ដល់ 65535។';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$km extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ព័ត៌មានឯកសារ';
  @override
  String get fileName => 'ឈ្មោះឯកសារ៖';
  @override
  String get path => 'ទីតាំង៖';
  @override
  String get size => 'ទំហំ៖';
  @override
  String get sender => 'អ្នកផ្ញើ៖';
  @override
  String get time => 'ពេលវេលា៖';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$km extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ប្តូរឈ្មោះឯកសារ';
  @override
  String original({required Object original}) => 'ឈ្មោះដើម៖ ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$km extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'លុបជម្រះប្រវត្តិ';
  @override
  String get content => 'លុបប្រវត្តិទាំងអស់ឬទេ?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$km extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'មិនអាចបើកការកំណត់បានទេ។ ពិនិត្យសិទ្ធិរបស់ Kaze ដោយខ្លួនឯង។';
  @override
  String get title => 'អនុញ្ញាតឱ្យចូលប្រើបណ្តាញមូលដ្ឋាន';
  @override
  String get description => 'ចូលទៅការកំណត់ប្រព័ន្ធ ហើយអនុញ្ញាតឱ្យ Kaze ចូលប្រើបណ្តាញមូលដ្ឋាន ដើម្បីស្វែងរកឧបករណ៍នៅជិត និងផ្ទេរឯកសារ។';
  @override
  String get gotoSettings => 'បើកការកំណត់';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$km extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'សរសេរសារ';
  @override
  String get multiline => 'ពហុជួរ';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$km extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'គ្មានឯកសារត្រូវបានជ្រើសរើសទេ។';
  @override
  String get content => 'សូមជ្រើសរើសយ៉ាងហោចណាស់មួយឯកសារ។';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$km extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'គ្មានការអនុញ្ញាត';
  @override
  String get content => 'ការចូលប្រើត្រូវបានបដិសេធ។ ពិនិត្យសិទ្ធិរបស់ Kaze ក្នុងការកំណត់។';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$km extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'មិនអាចប្រើបាន';
  @override
  String get content => 'មុខងារនេះអាចប្រើបានតែនៅលើ:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$km extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'កូដ QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$km extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ប្តូរឈ្មោះច្រើនក្នុងពេលតែមួយ';
  @override
  String get counter => 'លេខរៀង';
  @override
  String get prefix => 'បុព្វបទឈ្មោះឯកសារ';
  @override
  String get padZero => 'បន្ថែមលេខសូន្យនៅខាងមុខ';
  @override
  String get sortBeforeCount => 'តម្រៀបតាមឈ្មោះជាមុន';
  @override
  String get random => 'ចៃដន្យ';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$km extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'អ្នកណាក៏អាចផ្ញើឯកសារមកអ្នកតាមបណ្តាញនេះបានដែរ ដោយមិនចាំបាច់សុំការអនុញ្ញាតជាមុន។';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$km extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze នឹងទទួលឯកសារពីឧបករណ៍ក្នុងបញ្ជីសំណព្វរបស់អ្នកដោយស្វ័យប្រវត្តិ។',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$km extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'អ្នកដែលបើកតំណទាញយកត្រូវប្រើលេខកូដ PIN នេះ។';
  @override
  String get receiveHint => 'អ្នកផ្ញើត្រូវប្រើលេខកូដ PIN នេះដើម្បីផ្ញើឯកសារមកឧបករណ៍នេះ។';
  @override
  String get field => 'លេខកូដ PIN';
  @override
  String get retry => 'លេខកូដ PIN មិនត្រឹមត្រូវ។ សូមព្យាយាមម្តងទៀត។';
  @override
  String get setTitle => 'កំណត់លេខកូដ PIN';
  @override
  String get title => 'បញ្ចូលលេខកូដ PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$km extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'របៀបផ្ញើ';
  @override
  String get single => 'ផ្ញើទៅឧបករណ៍មួយ ហើយសម្អាតបញ្ជីដែលបានជ្រើសរើសពេលផ្ទេរចប់។';
  @override
  String get multiple => 'រក្សាទុកធាតុដែលបានជ្រើសរើស ដើម្បីអាចផ្ញើទៅឧបករណ៍ផ្សេងទៀត។';
  @override
  String get link => 'ចែករំលែកតំណដើម្បីឱ្យអ្នកនៅលើបណ្តាញតែមួយទាញយកឯកសារដែលបានជ្រើសរើសតាមកម្មវិធីរុករក។';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$km extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ពង្រីកតំណ';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$km extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'តាមប្រព័ន្ធ';
  @override
  String get dark => 'ងងឹត';
  @override
  String get light => 'ភ្លឺ';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$km extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'តាមប្រព័ន្ធ';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'ផ្ទាល់ខ្លួន';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$km extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'តាមប្រព័ន្ធ';
  @override
  String get search => 'ស្វែងរកភាសា';
  @override
  String get noResults => 'រកមិនឃើញភាសាដែលត្រូវគ្នា';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$km extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'ឧបករណ៍ចល័ត';
  @override
  String get desktop => 'កុំព្យូទ័រ';
  @override
  String get web => 'កម្មវិធីរុករក';
  @override
  String get headless => 'បន្ទាត់បញ្ជា';
  @override
  String get server => 'ម៉ាស៊ីនមេ';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$km extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'ទាំងអស់';
  @override
  String get filtered => 'បានច្រោះ';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$km extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'វឌ្ឍនភាពសរុប (${time})';
  @override
  String get finishedError => 'បានបញ្ចប់ដោយមានកំហុស';
  @override
  String get canceledSender => 'អ្នកផ្ញើបានបោះបង់';
  @override
  String get canceledReceiver => 'អ្នកទទួលបានបោះបង់';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$km extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$km._(TranslationsKm root) : this._root = root, super.internal(root);

  final TranslationsKm _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'ការអ៊ិនគ្រីបលែងធ្វើឱ្យការផ្ទេរយឺតទៀតហើយ។ វាត្រូវបានបើកឡើងវិញនៅលើឧបករណ៍នេះ ប្រសិនបើអ្នកបានបិទវាពីមុន។',
    'សំណើពីសំណព្វឥឡូវត្រូវបានទទួលយកដោយស្វ័យប្រវត្តិ។ វាត្រូវបានបើកតាមលំនាំដើម ហើយអាចបិទបាននៅក្នុងការកំណត់។',
    'នៅលើ Android ការផ្ទេរបន្តដំណើរការ ខណៈកម្មវិធីនៅផ្ទៃខាងក្រោយ ឬអេក្រង់បិទ។ នៅលើ iOS កម្មវិធីនៅតែត្រូវស្ថិតនៅផ្ទៃខាងមុខ។',
  ];
}
