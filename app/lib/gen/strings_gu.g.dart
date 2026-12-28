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
class TranslationsGu extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsGu({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.gu,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <gu>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsGu _root = this; // ignore: unused_field

  @override
  TranslationsGu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsGu(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$gu safety = _Translations$safety$gu._(_root);
  @override
  late final _Translations$failures$gu failures = _Translations$failures$gu._(_root);
  @override
  late final _Translations$general$gu general = _Translations$general$gu._(_root);
  @override
  late final _Translations$receiveTab$gu receiveTab = _Translations$receiveTab$gu._(_root);
  @override
  late final _Translations$favoriteDevices$gu favoriteDevices = _Translations$favoriteDevices$gu._(_root);
  @override
  late final _Translations$sendTab$gu sendTab = _Translations$sendTab$gu._(_root);
  @override
  late final _Translations$settingsTab$gu settingsTab = _Translations$settingsTab$gu._(_root);
  @override
  late final _Translations$troubleshootPage$gu troubleshootPage = _Translations$troubleshootPage$gu._(_root);
  @override
  late final _Translations$networkInterfacesPage$gu networkInterfacesPage = _Translations$networkInterfacesPage$gu._(_root);
  @override
  late final _Translations$receiveHistoryPage$gu receiveHistoryPage = _Translations$receiveHistoryPage$gu._(_root);
  @override
  late final _Translations$apkPickerPage$gu apkPickerPage = _Translations$apkPickerPage$gu._(_root);
  @override
  late final _Translations$deviceDetailsPage$gu deviceDetailsPage = _Translations$deviceDetailsPage$gu._(_root);
  @override
  late final _Translations$verifyPage$gu verifyPage = _Translations$verifyPage$gu._(_root);
  @override
  late final _Translations$receivePage$gu receivePage = _Translations$receivePage$gu._(_root);
  @override
  late final _Translations$receiveOptionsPage$gu receiveOptionsPage = _Translations$receiveOptionsPage$gu._(_root);
  @override
  late final _Translations$sendPage$gu sendPage = _Translations$sendPage$gu._(_root);
  @override
  late final _Translations$progressPage$gu progressPage = _Translations$progressPage$gu._(_root);
  @override
  late final _Translations$webSharePage$gu webSharePage = _Translations$webSharePage$gu._(_root);
  @override
  late final _Translations$webReceivePage$gu webReceivePage = _Translations$webReceivePage$gu._(_root);
  @override
  late final _Translations$aboutPage$gu aboutPage = _Translations$aboutPage$gu._(_root);
  @override
  late final _Translations$donationPage$gu donationPage = _Translations$donationPage$gu._(_root);
  @override
  late final _Translations$diagnostics$gu diagnostics = _Translations$diagnostics$gu._(_root);
  @override
  late final _Translations$changelogPage$gu changelogPage = _Translations$changelogPage$gu._(_root);
  @override
  late final _Translations$whatsNewPage$gu whatsNewPage = _Translations$whatsNewPage$gu._(_root);
  @override
  late final _Translations$aliasGenerator$gu aliasGenerator = _Translations$aliasGenerator$gu._(_root);
  @override
  late final _Translations$dialogs$gu dialogs = _Translations$dialogs$gu._(_root);
  @override
  late final _Translations$sanitization$gu sanitization = _Translations$sanitization$gu._(_root);
  @override
  late final _Translations$tray$gu tray = _Translations$tray$gu._(_root);
  @override
  late final _Translations$web$gu web = _Translations$web$gu._(_root);
  @override
  late final _Translations$assetPicker$gu assetPicker = _Translations$assetPicker$gu._(_root);
}

// Path: safety
class _Translations$safety$gu extends Translations$safety$en {
  _Translations$safety$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'ઉપકરણની ઓળખ ચકાસેલી નથી';
  @override
  String get review => 'સ્વીકારતાં પહેલાં સ્રોત ચકાસો';
  @override
  String get manual => 'ફાઇલ મૅનેજરમાંથી ખોલો';
  @override
  String get manualHint => 'Kaze એ આ ફાઇલ સાચવી છે પણ તે ફાઇલ ખોલશે નહીં. ખોલતાં પહેલાં ફાઇલનું નામ અને સ્રોત ચકાસો.';
}

// Path: failures
class _Translations$failures$gu extends Translations$failures$en {
  _Translations$failures$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'ઇતિહાસ અપડેટ કરી શકાયો નહીં. ફરી પ્રયાસ કરો.';
  @override
  String get deviceName => 'ઉપકરણનું નામ મળ્યું નહીં. નામ લખો અથવા નવું નામ બનાવો.';
  @override
  String get setting => 'આ સેટિંગ સાચવી શકાયું નહીં. ફરી પ્રયાસ કરો.';
  @override
  String get pinLimit => 'ફરી મોકલતાં પહેલાં પ્રાપ્તકર્તાને PIN ચકાસીને ફાઇલો મેળવવાની સેવા ફરી શરૂ કરવા કહો.';
  @override
  String get clipboardRead => 'ક્લિપબોર્ડ વાંચી શકાયું નહીં. આઇટમ ફરી કૉપિ કરીને પ્રયાસ કરો.';
  @override
  String get clipboardWrite => 'ક્લિપબોર્ડ અપડેટ કરી શકાયું નહીં';
  @override
  String get clipboardWriteHint => 'સામગ્રી Kaze માં મળી છે. ટ્રાન્સફરમાંથી કૉપિ કરો.';
  @override
  String get clipboardRevoked => 'આ ઉપકરણ સાથે ક્લિપબોર્ડ સિંક બંધ છે. સામાન્ય રીતે મોકલવા માટે નવું ટ્રાન્સફર શરૂ કરો.';
  @override
  String get clipboardMissing => 'કૉપિ કરેલી એક ફાઇલ હવે ઉપલબ્ધ નથી. તેને ફરી કૉપિ કરો.';
  @override
  String get unreachable => 'પ્રાપ્તકર્તાના ઉપકરણ સાથે જોડાઈ શકાતું નથી';
  @override
  String get unreachableHint => 'બંને ઉપકરણો એક જ નેટવર્ક સાથે જોડો. બીજા ઉપકરણ પર Kaze ખોલીને ફાઇલો મેળવવાની સેવા ચાલુ કરો.';
  @override
  String get address => 'આ ઉપકરણ સાથે જોડાઈ શકાતું નથી';
  @override
  String get addressHint => 'સરનામું અને પોર્ટ ચકાસો. બીજું ઉપકરણ ફાઇલો મેળવવા તૈયાર છે તેની ખાતરી કરો.';
  @override
  String get localAddress => 'આ સરનામું આ જ ઉપકરણનું છે';
  @override
  String get localAddressHint => 'જે ઉપકરણ સાથે જોડાવું હોય તેનું સરનામું લખો.';
  @override
  String get identity => 'આ ઉપકરણની ઓળખ ચકાસી શકાઈ નહીં';
  @override
  String get identityHint => 'સામેની વ્યક્તિ સાથે ઉપકરણની વિગતો સરખાવીને ઉપકરણ ફરી પસંદ કરો.';
  @override
  String get timeout => 'કનેક્શનનો સમય પૂરો થયો';
  @override
  String get timeoutHint => 'બંને ઉપકરણોનું કનેક્શન તપાસીને ફરી પ્રયાસ કરો.';
  @override
  String get interrupted => 'ટ્રાન્સફર અધવચ્ચે અટક્યું';
  @override
  String get interruptedHint => 'કઈ ફાઇલો મળી છે તે જુઓ. ફરી જોડાયા પછી મોકલનાર બાકીની ફાઇલો ફરી મોકલી શકે છે.';
  @override
  String get busy => 'અગાઉનું ટ્રાન્સફર હજી પૂરું થયું નથી';
  @override
  String get busyHint => 'થોડી વાર પછી ફરી પ્રયાસ કરો.';
  @override
  String get expired => 'વિનંતીની મુદત પૂરી થઈ';
  @override
  String get expiredHint => 'મોકલનારને ફરી ફાઇલો મોકલવા કહો.';
  @override
  String get checksum => 'ફાઇલની ચકાસણી નિષ્ફળ ગઈ';
  @override
  String get checksumHint => 'મળેલો ડેટા મૂળ ફાઇલ સાથે મેળ ખાતો નથી. ફરી ટ્રાન્સફર કરો.';
  @override
  String get storage => 'પૂરતી જગ્યા નથી';
  @override
  String get storageHint => 'જગ્યા ખાલી કરો અથવા બીજું ફોલ્ડર પસંદ કરો. પછી મોકલનારને બાકીની ફાઇલો ફરી મોકલવા કહો.';
  @override
  String get save => 'ફાઇલ સાચવી શકાઈ નહીં';
  @override
  String get saveHint => 'ફાઇલ સાચવવાનું ફોલ્ડર અને તેમાં લખવાની પરવાનગી ચકાસીને મોકલનારને ફરી પ્રયાસ કરવા કહો.';
  @override
  String get unreadable => 'ફાઇલ વાંચી શકાતી નથી';
  @override
  String get unreadableHint => 'ફાઇલ હજી ત્યાં જ છે કે નહીં તે ચકાસીને ફરી પસંદ કરો.';
  @override
  String get send => 'મોકલવાનું પૂરું થયું નહીં';
  @override
  String get sendHint => 'પસંદ કરેલી ફાઇલો અને પ્રાપ્તકર્તાનું ઉપકરણ ચકાસીને ફરી પ્રયાસ કરો.';
  @override
  String get receive => 'બધી સામગ્રી મળી નહીં';
  @override
  String get receiveHint => 'ફાઇલ સાચવવાનું ફોલ્ડર અને નેટવર્ક ચકાસીને મોકલનારને ફરી પ્રયાસ કરવા કહો.';
  @override
  String get notSent => 'મોકલાયું નથી';
  @override
  String get notReceived => 'મળ્યું નથી';
  @override
  String get unconfirmed => 'ફાઇલો પહોંચ્યાની ખાતરી થઈ શકી નહીં';
  @override
  String get unconfirmedHint => 'ફરી મોકલતાં પહેલાં બીજા ઉપકરણ પર ફાઇલો મળી છે કે નહીં તે જુઓ.';
  @override
  String get startup => 'Kaze શરૂ થઈ શક્યું નહીં';
  @override
  String get startupHint => 'Kaze બંધ કરીને ફરી ખોલો.';
  @override
  String get receiver => 'ફાઇલો મેળવવાની સેવા શરૂ કરી શકાઈ નહીં. નેટવર્ક અને પોર્ટનાં સેટિંગ્સ ચકાસીને ફરી પ્રયાસ કરો.';
  @override
  String get folder => 'ફોલ્ડર ખોલી શકાયું નહીં. તે હજી ત્યાં જ છે કે નહીં તે જુઓ.';
  @override
  String get gallery => 'ફોટા ખોલી શકાયા નહીં. સાચવેલી સામગ્રી જોવા ગૅલેરી ઍપ ખોલો.';
  @override
  String get destination => 'આ ફોલ્ડરમાં સાચવી શકાતું નથી. બીજું ફોલ્ડર પસંદ કરો.';
  @override
  String get copy => 'ક્લિપબોર્ડ પર કૉપિ કરી શકાયું નહીં. ફરી પ્રયાસ કરો.';
  @override
  String get openLink => 'લિંક ખોલી શકાઈ નહીં. સરનામું ચકાસો અથવા લિંક કૉપિ કરીને બ્રાઉઝરમાં ખોલો.';
  @override
  String get logs => 'કનેક્શનનો ઇતિહાસ લોડ કરી શકાયો નહીં';
  @override
  String get refreshLogs => 'રિફ્રેશ કરી શકાયું નહીં. અગાઉની નોંધો દેખાય છે.';
  @override
  String get shareLink => 'નેટવર્ક ચકાસો અને ફાઇલો મેળવવાની સેવા ચાલુ છે તેની ખાતરી કરીને ફરી પ્રયાસ કરો.';
  @override
  String get share => 'આ આઇટમ શેર કરી શકાઈ નહીં. ફાઇલો અથવા ઉપકરણ ફરી પસંદ કરો.';
  @override
  String get favorite => 'મનપસંદની સૂચિ અપડેટ કરી શકાઈ નહીં. ફરી પ્રયાસ કરો.';
  @override
  String get nickname => 'ઉપનામ સાચવી શકાયું નહીં. ફરી પ્રયાસ કરો.';
  @override
  String get summary => 'ટ્રાન્સફર અધૂરું છે';
}

// Path: general
class _Translations$general$gu extends Translations$general$en {
  _Translations$general$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'સ્વીકારો';
  @override
  String get accepted => 'સ્વીકાર્યો';
  @override
  String get add => 'ઉમેરો';
  @override
  String get advanced => 'અદ્યતન';
  @override
  String get cancel => 'રદ કરો';
  @override
  String get close => 'બંધ કરો';
  @override
  String get confirm => 'પુષ્ટિ કરો';
  @override
  String get continueStr => 'આગળ વધો';
  @override
  String get copy => 'કૉપિ કરો';
  @override
  String get copiedToClipboard => 'ક્લિપબોર્ડ પર કૉપિ થયું';
  @override
  String get decline => 'નકારો';
  @override
  String get done => 'પૂર્ણ';
  @override
  String get delete => 'કાઢી નાખો';
  @override
  String get edit => 'ફેરફાર કરો';
  @override
  String get error => 'ભૂલ';
  @override
  String get example => 'ઉદાહરણ';
  @override
  String get files => 'ફાઇલો';
  @override
  String get finished => 'સમાપ્ત';
  @override
  String get hide => 'છુપાવો';
  @override
  String get off => 'બંધ';
  @override
  String get offline => 'ઓફલાઇન';
  @override
  String get on => 'ચાલુ';
  @override
  String get online => 'ઓનલાઇન';
  @override
  String get open => 'ખોલો';
  @override
  String get queue => 'કતાર';
  @override
  String get quickSave => 'આપમેળે સાચવો';
  @override
  String get quickSaveFromFavorites => 'મનપસંદ ઉપકરણોની ફાઇલો આપમેળે સાચવો';
  @override
  String get renamed => 'નામ બદલ્યું';
  @override
  String get reset => 'ફેરફારો પૂર્વવત્ કરો';
  @override
  String get restart => 'ફરીથી શરૂ કરો';
  @override
  String get settings => 'સેટિંગ્સ';
  @override
  String get skipped => 'છોડી દીધું';
  @override
  String get start => 'શરૂ કરો';
  @override
  String get stop => 'રોકો';
  @override
  String get save => 'સાચવો';
  @override
  String get unchanged => 'બદલાયું નથી';
  @override
  String get unknown => 'અજ્ઞાત';
  @override
  String get noItemInClipboard => 'ક્લિપબોર્ડ ખાલી છે.';
}

// Path: receiveTab
class _Translations$receiveTab$gu extends Translations$receiveTab$en {
  _Translations$receiveTab$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'મેળવો';
  @override
  late final _Translations$receiveTab$infoBox$gu infoBox = _Translations$receiveTab$infoBox$gu._(_root);
  @override
  late final _Translations$receiveTab$quickSave$gu quickSave = _Translations$receiveTab$quickSave$gu._(_root);
  @override
  String get link => 'લિંક દ્વારા મેળવો';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$gu extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'મનપસંદ ઉપકરણો';
  @override
  String get other => 'અન્ય ઉપકરણો';
  @override
  String get missing => 'મળ્યું નથી';
  @override
  String offlineGroup({required Object n}) => 'ન મળેલાં મનપસંદ ઉપકરણો (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} ઉપકરણો સાથે જોડાણ ન થઈ શક્યું';
  @override
  String get reconnect => 'ફરી જોડાઓ';
  @override
  String get refresh => 'ન મળેલાં મનપસંદ ઉપકરણો ફરી શોધો';
  @override
  String get remembered => 'ફરી જોડાશો ત્યારે આ ઉપકરણ આપમેળે પસંદ થશે.';
  @override
  String get connect => 'જોડાઓ';
  @override
  String get save => 'મનપસંદમાં પણ ઉમેરો';
  @override
  String get update => 'સરનામું અપડેટ કરીને પસંદ કરો';
  @override
  String get removeFavorite => 'મનપસંદમાંથી દૂર કરો';
  @override
  String get ipRequired => 'IP સરનામું દાખલ કરો.';
  @override
  String get sticky => 'ફરી જોડાતી વખતે ઉપકરણની ઓળખ ચકાસવામાં આવે છે. સરનામું બદલવાથી મનપસંદમાંનું ઉપકરણ બદલાશે નહીં.';
  @override
  String get fullAddress => 'આખું IP સરનામું દાખલ કરો';
  @override
  String get shortAddress => 'IP સરનામાનો ફક્ત છેલ્લો ભાગ દાખલ કરો';
  @override
  String get editAddress => 'સરનામું બદલો';
  @override
  String get saveAndSelect => 'મનપસંદમાં ઉમેરીને પસંદ કરો';
  @override
  String get check => 'ઉપકરણ ચકાસો';
  @override
  String get checkHint => 'મનપસંદમાં ઉમેરતાં પહેલાં ઉપકરણનું નામ અને સરનામું ચકાસો.';
  @override
  String get updateHint => 'આ ઉપકરણ પહેલેથી મનપસંદમાં છે. સરનામું અપડેટ કરવાથી તેનું ઉપનામ બદલાશે નહીં.';
}

// Path: sendTab
class _Translations$sendTab$gu extends Translations$sendTab$en {
  _Translations$sendTab$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'આ આઇટમ ઉમેરવા પૂરતી જગ્યા નથી. ઉપકરણ પર જગ્યા ખાલી કરીને ફરી પ્રયાસ કરો.';
  @override
  String get readFailed => 'પસંદ કરેલી આઇટમ વાંચી શકાઈ નહીં. તે હજી ઉપલબ્ધ છે કે નહીં તે તપાસીને ફરી પસંદ કરો.';
  @override
  String get mediaFailed => 'ફોટા લાઇબ્રેરી ખોલી શકાઈ નહીં. ફરી પ્રયાસ કરો અથવા ફાઇલ પસંદ કરો.';
  @override
  late final _Translations$sendTab$mobile$gu mobile = _Translations$sendTab$mobile$gu._(_root);
  @override
  String get ready => 'ફાઇલો મેળવવા તૈયાર';
  @override
  String get startingReceiver => 'ફાઇલો મેળવવાની સેવા શરૂ થઈ રહી છે';
  @override
  String get replaceContent => 'પસંદગી બદલો';
  @override
  String get dropToReplace => 'હાલની પસંદગી બદલવા અહીં છોડો';
  @override
  String get noDevices => 'નજીકમાં કોઈ ઉપકરણ નથી';
  @override
  String get chooseDevice => 'ઉપકરણ પસંદ કરો';
  @override
  String get connectByIp => 'IP દ્વારા જોડાઓ';
  @override
  String get preparingShare => 'શેર કરેલી આઇટમ તૈયાર થઈ રહી છે';
  @override
  String get connecting => 'ઉપકરણ સાથે જોડાઈ રહ્યું છે';
  @override
  String get scanning => 'નજીકનાં ઉપકરણો શોધી રહ્યાં છીએ…';
  @override
  String get discoveryHint => 'બંને ઉપકરણો પર Kaze ખોલો અને તેમને એક જ નેટવર્ક સાથે જોડો.';
  @override
  String sendTo({required Object device}) => '${device} પર મોકલો';
  @override
  String get ipSuffix => 'IP નો છેલ્લો ભાગ';
  @override
  String get dropHere => 'ફાઇલો અથવા ફોલ્ડર અહીં છોડો';
  @override
  String get selectFiles => 'ફાઇલો પસંદ કરો';
  @override
  String get receiveHere => 'હવે પછીની ફાઇલો અહીં મેળવો';
  @override
  String get currentBatch => 'છેલ્લે મળેલી ફાઇલો';
  @override
  String get nextBatch => 'હવે પછીની ફાઇલો અહીં સચવાશે';
  @override
  String get restoreFolder => 'ડિફૉલ્ટ ફોલ્ડર વાપરો';
  @override
  String get invalidFolder => 'આગલા ટ્રાન્સફર માટે પહેલેથી હાજર એક ફોલ્ડર પસંદ કરો.';
  @override
  String get shareFailed => 'શેર કરેલી કેટલીક ફાઇલો ખોલી શકાઈ નહીં. Kaze માં ફરી પસંદ કરો.';
  @override
  String get pickerFailed => 'સિસ્ટમનું ફાઇલ પિકર ખોલી શકાયું નહીં. ફાઇલ મૅનેજરમાંથી Kaze માં ફાઇલો શેર કરી જુઓ.';
  @override
  String get unreadableSelection => 'પસંદ કરેલી કેટલીક ફાઇલો વાંચી શકાઈ નહીં. ફરી પસંદ કરો.';
  @override
  String get cameraFailed => 'ફોટો લઈ શકાયો નહીં. ફરી પ્રયાસ કરો અથવા આલ્બમમાંથી ફોટો પસંદ કરો.';
  @override
  String get transfers => 'ટ્રાન્સફર';
  @override
  String get chooseContent => 'શું મોકલવું તે પસંદ કરો';
  @override
  String get transfer => 'ટ્રાન્સફર';
  @override
  String get attribution => 'Kaze એ LocalSend પર આધારિત છે. Cedarflake સ્વતંત્ર રીતે તેની જાળવણી કરે છે.';
  @override
  String get title => 'મોકલો';
  @override
  late final _Translations$sendTab$selection$gu selection = _Translations$sendTab$selection$gu._(_root);
  @override
  late final _Translations$sendTab$picker$gu picker = _Translations$sendTab$picker$gu._(_root);
  @override
  String get shareIntentInfo => 'સરળતાથી ફાઇલો પસંદ કરવા તમે ફોન પર “શેર કરો” વિકલ્પ પણ વાપરી શકો છો.';
  @override
  String get nearbyDevices => 'નજીકનાં ઉપકરણો';
  @override
  String get thisDevice => 'આ ઉપકરણ';
  @override
  String get scan => 'ઉપકરણો શોધો';
  @override
  String get manualSending => 'જાતે મોકલો';
  @override
  String get sendMode => 'મોકલવાની રીત';
  @override
  late final _Translations$sendTab$sendModes$gu sendModes = _Translations$sendTab$sendModes$gu._(_root);
  @override
  String get sendModeHelp => 'સમજણ';
  @override
  String get help => 'બંને ઉપકરણો એક જ નેટવર્ક પર છે કે નહીં તે તપાસો.';
  @override
  String get placeItems => 'શેર કરવા માટે આઇટમ અહીં છોડો.';
}

// Path: settingsTab
class _Translations$settingsTab$gu extends Translations$settingsTab$en {
  _Translations$settingsTab$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'સેટિંગ્સ';
  @override
  late final _Translations$settingsTab$general$gu general = _Translations$settingsTab$general$gu._(_root);
  @override
  late final _Translations$settingsTab$receive$gu receive = _Translations$settingsTab$receive$gu._(_root);
  @override
  late final _Translations$settingsTab$send$gu send = _Translations$settingsTab$send$gu._(_root);
  @override
  late final _Translations$settingsTab$network$gu network = _Translations$settingsTab$network$gu._(_root);
  @override
  late final _Translations$settingsTab$other$gu other = _Translations$settingsTab$other$gu._(_root);
  @override
  String get advancedSettings => 'અદ્યતન સેટિંગ્સ';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$gu extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'સમસ્યા ઉકેલો';
  @override
  String get subTitle => 'બંને ઉપકરણો પર આ સેટિંગ્સ સરખાવો.';
  @override
  String get solution => 'ઉકેલ:';
  @override
  String get fixButton => 'આવતા કનેક્શનને મંજૂરી આપો';
  @override
  late final _Translations$troubleshootPage$firewall$gu firewall = _Translations$troubleshootPage$firewall$gu._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$gu noDiscovery = _Translations$troubleshootPage$noDiscovery$gu._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$gu noConnection = _Translations$troubleshootPage$noConnection$gu._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$gu extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'નેટવર્ક ઇન્ટરફેસ';
  @override
  String get info =>
      'Kaze ડિફૉલ્ટ રૂપે બધાં ઉપલબ્ધ નેટવર્ક વાપરે છે. જે નેટવર્ક બાકાત રાખવાં હોય તે પસંદ કરો અને ફેરફાર લાગુ કરવા ફાઇલો મેળવવાની સેવા ફરી શરૂ કરો.';
  @override
  String get preview => 'પ્રીવ્યૂ';
  @override
  String get whitelist => 'મંજૂર સૂચિ';
  @override
  String get blacklist => 'અવરોધિત સૂચિ';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$gu extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'આંશિક રીતે પૂરું થયું';
  @override
  String get timedOut => 'સમય પૂરો થયો';
  @override
  String get declined => 'નકાર્યું';
  @override
  String get withdrawn => 'પાછું ખેંચ્યું';
  @override
  String get canceled => 'રદ કર્યું';
  @override
  String get failed => 'નિષ્ફળ';
  @override
  String get clipboardFile => 'ક્લિપબોર્ડની ફાઇલ';
  @override
  String get clipboardExpired => 'ક્લિપબોર્ડની ફાઇલની મુદત પૂરી થઈ';
  @override
  String get earlier => 'જૂની નોંધો';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    n,
    one: '${n} આઇટમ',
    other: '${n} આઇટમ',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    n,
    one: '${n} ટ્રાન્સફર',
    other: '${n} ટ્રાન્સફર',
  );
  @override
  String get title => 'ઇતિહાસ';
  @override
  String get openFolder => 'ફોલ્ડર ખોલો';
  @override
  String get deleteHistory => 'ઇતિહાસ કાઢી નાખો';
  @override
  String get empty => 'હજી કોઈ ટ્રાન્સફર થયું નથી';
  @override
  String get hint => 'મોકલેલી અને મળેલી ફાઇલો તથા સંદેશા અહીં દેખાશે.';
  @override
  String get disabledHint => 'નવાં ટ્રાન્સફરની નોંધ રાખવા સેટિંગ્સમાં “ઇતિહાસમાં સાચવો” ચાલુ કરો.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$gu entryActions = _Translations$receiveHistoryPage$entryActions$gu._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$gu extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ઍપ (APK)';
  @override
  String get excludeSystemApps => 'સિસ્ટમ ઍપ બાકાત રાખો';
  @override
  String get excludeAppsWithoutLaunchIntent => 'ખોલી ન શકાય તેવી ઍપ બાકાત રાખો';
  @override
  String get filters => 'ઍપ ફિલ્ટર કરો';
  @override
  String get noResults => 'કોઈ મેળ ખાતી ઍપ મળી નહીં';
  @override
  String get loadFailed => 'ઍપ લોડ કરી શકાઈ નહીં';
  @override
  String apps({required Object n}) => '${n} ઍપ';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$gu extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'ક્લિપબોર્ડ સિંક કરો';
  @override
  String get clipboardSyncHint =>
      'બંને ઉપકરણો પર સિંક ચાલુ હોય ત્યારે ક્લિપબોર્ડમાંથી મોકલેલી સામગ્રી બીજા ઉપકરણના ક્લિપબોર્ડની સામગ્રી બદલે છે. ફાઇલો Kaze માં ૨૪ કલાક રહે છે.';
  @override
  String get clipboardNotSaved => 'આ સેટિંગ સાચવી શકાયું નહીં. સિંક બંધ છે.';
  @override
  String get clipboardRevokePending => 'હાલ પૂરતું સિંક બંધ છે. Kaze ફરી શરૂ કરતાં પહેલાં સેટિંગ ફરી સાચવવાનો પ્રયાસ કરો.';
  @override
  String get clipboardUnavailable => 'ચકાસેલું અને એન્ક્રિપ્ટ કરેલું કનેક્શન જરૂરી છે.';
  @override
  String get title => 'ઉપકરણની વિગતો';
  @override
  String get nickname => 'ઉપનામ';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'ફક્ત આ ઉપકરણ પર દેખાશે. ઉપકરણનું નામ વાપરવા ખાલી રાખો.';
  @override
  String get favorite => 'મનપસંદ';
  @override
  String get verify => 'ઉપકરણની ઓળખ ચકાસો';
  @override
  String get verifyHint => 'બંને ઉપકરણો પરનાં આઇકન અથવા ફિંગરપ્રિન્ટ સરખાં છે કે નહીં તે જુઓ.';
  @override
  late final _Translations$deviceDetailsPage$info$gu info = _Translations$deviceDetailsPage$info$gu._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$gu channels = _Translations$deviceDetailsPage$channels$gu._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$gu logs = _Translations$deviceDetailsPage$logs$gu._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$gu extends Translations$verifyPage$en {
  _Translations$verifyPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ચકાસો';
  @override
  String get icons => 'આઇકન';
  @override
  String get text => 'ટેક્સ્ટ';
  @override
  String get question => 'શું તે બીજા ઉપકરણ પર સરખું દેખાય છે?';
}

// Path: receivePage
class _Translations$receivePage$gu extends Translations$receivePage$en {
  _Translations$receivePage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'ફાઇલો મળ્યાની પુષ્ટિ કરી શકાઈ નહીં. ફાઇલો મેળવવાની સેવા ફરી શરૂ કરીને મોકલનારને ફરી પ્રયાસ કરવા કહો.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    n,
    one: 'તમને ${n} ફાઇલ મોકલવા માંગે છે',
    other: 'તમને ${n} ફાઇલો મોકલવા માંગે છે',
  );
  @override
  String get subTitleMessage => 'તમને સંદેશ મોકલ્યો છે:';
  @override
  String get subTitleLink => 'તમને લિંક મોકલી છે:';
  @override
  String get canceled => 'મોકલનારે વિનંતી રદ કરી છે.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$gu extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'મેળવવાની નથી';
  @override
  String selected({required Object total, required Object selected}) => '${total}માંથી ${selected} પસંદ કર્યાં';
  @override
  String get title => 'ફાઇલો મેળવવાના વિકલ્પો';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'ઍપનું ફોલ્ડર';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'ફોલ્ડર સામેલ હોવાથી આપમેળે બંધ થયું.';
}

// Path: sendPage
class _Translations$sendPage$gu extends Translations$sendPage$en {
  _Translations$sendPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'ચેકસમની ગણતરી થઈ રહી છે (${curr} / ${n})';
  @override
  String get waiting => 'પ્રાપ્તકર્તાના જવાબની રાહ જોવાઈ રહી છે';
  @override
  String get rejected => 'પ્રાપ્તકર્તાએ વિનંતી નકારી છે.';
  @override
  String get tooManyAttempts => 'ઘણી વાર PIN નાખવાનો પ્રયાસ થયો';
  @override
  String get busy => 'પ્રાપ્તકર્તા બીજી વિનંતી સાથે વ્યસ્ત છે.';
}

// Path: progressPage
class _Translations$progressPage$gu extends Translations$progressPage$en {
  _Translations$progressPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ફાઇલો મળી';
  @override
  String get sent => 'ફાઇલો મોકલી';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    n,
    one: '${n} ફાઇલ',
    other: '${n} ફાઇલો',
  );
  @override
  String get retry => 'ફરી પ્રયાસ કરો';
  @override
  String get titleSending => 'ફાઇલો મોકલાઈ રહી છે';
  @override
  String get titleReceiving => 'ફાઇલો મળી રહી છે';
  @override
  String get savedToGallery => 'ફોટામાં સાચવ્યું';
  @override
  late final _Translations$progressPage$total$gu total = _Translations$progressPage$total$gu._(_root);
  @override
  late final _Translations$progressPage$remainingTime$gu remainingTime = _Translations$progressPage$remainingTime$gu._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$gu extends Translations$webSharePage$en {
  _Translations$webSharePage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'લિંક દ્વારા શેર કરો';
  @override
  String get loading => 'ડાઉનલોડ લિંક તૈયાર થઈ રહી છે';
  @override
  String get stopping => 'લિંક શેર કરવાનું બંધ થઈ રહ્યું છે';
  @override
  String get error => 'ડાઉનલોડ લિંક તૈયાર કરી શકાઈ નહીં';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    n,
    one: 'તમારા બ્રાઉઝરમાં આ લિંક ખોલો:',
    other: 'તમારા બ્રાઉઝરમાં આમાંથી કોઈ એક લિંક ખોલો:',
  );
  @override
  String get requests => 'વિનંતીઓ';
  @override
  String get noRequests => 'હજી કોઈ વિનંતી નથી.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'વિનંતીઓ આપમેળે સ્વીકારો';
  @override
  String get requirePin => 'PIN જરૂરી છે';
  @override
  String pinHint({required Object pin}) => 'PIN “${pin}” છે';
  @override
  String get encryptionHint => 'Kaze પોતે સહી કરેલું પ્રમાણપત્ર વાપરે છે. બ્રાઉઝર તમને તેની પુષ્ટિ કરવા કહી શકે છે.';
  @override
  String pendingRequests({required Object n}) => 'બાકી વિનંતીઓ: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$gu extends Translations$webReceivePage$en {
  _Translations$webReceivePage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'લિંક દ્વારા મેળવો';
}

// Path: aboutPage
class _Translations$aboutPage$gu extends Translations$aboutPage$en {
  _Translations$aboutPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze વિશે';
  @override
  List<String> get description => [
    'Kaze એક જ સ્થાનિક નેટવર્ક પરનાં ઉપકરણો વચ્ચે ફાઇલો, ફોલ્ડર અને ટેક્સ્ટ મોકલે છે. ખાતા કે ઇન્ટરનેટ કનેક્શનની જરૂર નથી.',
  ];
  @override
  String get author => 'લેખક';
  @override
  String get contributors => 'યોગદાનકર્તાઓ';
  @override
  String get packagers => 'પૅકેજ બનાવનાર';
  @override
  String get translators => 'અનુવાદકો';
  @override
  String get licenses => 'ઓપન સોર્સ લાઇસન્સ';
  @override
  String get diagnostics => 'સમસ્યાનું નિદાન';
  @override
  String get project => 'GitHub પર Kaze';
  @override
  String get credits => 'LocalSend નો આભાર';
}

// Path: donationPage
class _Translations$donationPage$gu extends Translations$donationPage$en {
  _Translations$donationPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'દાન આપો';
  @override
  String get info => 'LocalSend મફત અને ઓપન સોર્સ છે. તેમાં કોઈ જાહેરાતો નથી. ઍપ ગમે તો દાન આપીને તેના વિકાસમાં મદદ કરી શકો છો.';
  @override
  String donate({required Object amount}) => '${amount} દાન આપો';
  @override
  String get thanks => 'ખૂબ ખૂબ આભાર!';
  @override
  String get restore => 'ખરીદી પુનઃસ્થાપિત કરો';
}

// Path: diagnostics
class _Translations$diagnostics$gu extends Translations$diagnostics$en {
  _Translations$diagnostics$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'ડિબગ મોડ';
  @override
  String get portableMode => 'પોર્ટેબલ મોડ';
  @override
  String get executable => 'પ્રોગ્રામ ફાઇલનો પાથ';
  @override
  String get workingDirectory => 'કાર્યકારી ફોલ્ડર';
  @override
  String get settingsPath => 'સેટિંગની ફાઇલ';
  @override
  String get arguments => 'શરૂઆતની દલીલો';
  @override
  String get discovery => 'ડિવાઇસની શોધ';
  @override
  String get httpLogs => 'HTTP લૉગ';
  @override
  String get copyLogs => 'બધા લૉગ કૉપિ કરો';
  @override
  String get clearLogs => 'લૉગ સાફ કરો';
  @override
  String get clearSettings => 'સેટિંગ સાફ કરો';
  @override
  String get clearWarning => 'તમારા સેટિંગ, મનપસંદ ડિવાઇસ, ઇતિહાસ અને ડિવાઇસની ઓળખ દૂર થશે. પછી Kaze ફરી શરૂ કરો.';
  @override
  String get resetIdentity => 'ડિવાઇસની ઓળખ રીસેટ કરો';
  @override
  String get resetWarning => 'Kaze આ ડિવાઇસ માટે નવી ઓળખ બનાવશે. અન્ય ડિવાઇસ પર તેની ફરી ચકાસણી કરવી પડશે.';
  @override
  String get fingerprint => 'પ્રમાણપત્રની ફિંગરપ્રિન્ટ (SHA-256)';
  @override
  String get certificate => 'પ્રમાણપત્ર';
  @override
  String get publicKey => 'સાર્વજનિક કી';
}

// Path: changelogPage
class _Translations$changelogPage$gu extends Translations$changelogPage$en {
  _Translations$changelogPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'ફેરફારોની સૂચિ લોડ કરી શકાઈ નહીં.';
  @override
  String get translation => 'અનુવાદ';
  @override
  String get mobile => 'મોબાઇલ';
  @override
  String get desktop => 'ડેસ્કટૉપ';
  @override
  String get breaking => 'જૂનાં સંસ્કરણ સાથે અસંગત ફેરફાર';
  @override
  String get other => 'અન્ય ફેરફારો';
  @override
  String get fixes => 'ભૂલ સુધારા';
  @override
  String get performance => 'કાર્યક્ષમતા';
  @override
  String get security => 'સુરક્ષા';
  @override
  String get features => 'નવી સુવિધાઓ';
  @override
  String get title => 'ફેરફારોની સૂચિ';
  @override
  String get preview => 'Kaze પૂર્વાવલોકન';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'હવે પછીની ફાઇલો મેળવવા માટે ફાઇલ એક્સપ્લોરરમાં ફોલ્ડર પસંદ કરો.',
      'Android ઍપમાંથી શેર કરો અથવા Kaze માં ફાઇલો પસંદ કરીને એકથી વધુ ઉપકરણો પર મોકલો.',
      'સ્રોત અને ગંતવ્ય બંને પર સુવિધા ઉપલબ્ધ હોય ત્યારે Kaze ફાઇલમાં થયેલા છેલ્લા ફેરફારનો મૂળ સમય જાળવે છે.',
    ],
    '0.1.0-beta.1': [
      'મનપસંદ ડિવાઇસ ઑફલાઇન હોય ત્યારે પણ દેખાય છે. Kaze પસંદ કરેલાં ડિવાઇસમાંથી ફક્ત ઑનલાઇન હોય તેને જ ફાઇલો મોકલે છે.',
      'IP ઍડ્રેસથી કનેક્ટ કરતી વખતે તારાના ચિહ્ન પર ટૅપ કરીને ડિવાઇસની વિગતો તપાસો અને તેને મનપસંદમાં ઉમેરો.',
      'ફોન કે ટૅબ્લેટ પર પ્રાપ્તકર્તાના નામની બાજુમાં આપેલા તીર પર ટૅપ કરીને ડિવાઇસ બદલો. તમારી ફાઇલોની પસંદગી જળવાઈ રહેશે.',
      'શેર કરેલી અમુક ફાઇલો ન ખૂલે તો Kaze તમને જાણ કરશે. તમે બાકીની ફાઇલો મોકલી શકશો.',
    ],
    '0.1.0-alpha.8': [
      'ફોન પર નેટવર્કની વિગતો જોવા કે ફાઇલો મેળવવાની સેવા ચાલુ અથવા બંધ કરવા ઉપરના ઉપકરણના આઇકન પર ટૅપ કરો.',
      'બંને ઉપકરણો પર એકબીજાની વિગતો ખોલીને “ક્લિપબોર્ડ સિંક કરો” ચાલુ કરો. ક્લિપબોર્ડમાંથી ટેક્સ્ટ અથવા સમર્થિત ફાઇલો મોકલીને બીજા ઉપકરણ પર પેસ્ટ કરો. ફક્ત કૉપિ કરવાથી કંઈ મોકલાતું નથી.',
      'Windows માં ફાઇલો મેળવવાની સેવાના મેનુમાંથી હવે પછીની ફાઇલો માટે પસંદ કરેલું ફોલ્ડર જુઓ અથવા તેની પસંદગી રદ કરો. ડિફૉલ્ટ ફોલ્ડર બદલાશે નહીં.',
      'કઈ ફાઇલો પહોંચી તે જોવા ઇતિહાસમાં ટ્રાન્સફર ખોલો. ટ્રાન્સફર રદ થયું હોય કે અમુક જ ફાઇલો પહોંચી હોય તો પણ વિગતો જોઈ શકશો.',
      'ટ્રાન્સફર નિષ્ફળ જાય ત્યારે હવે Kaze જણાવે છે કે શું થયું અને તમે આગળ શું કરી શકો.',
      'ટર્મિનલમાંથી ફાઇલો, ફોલ્ડર અને ટેક્સ્ટ મોકલવા Windows, macOS કે Linux માટે અલગ Kaze CLI ડાઉનલોડ કરો.',
    ],
    '0.1.0-alpha.7': [
      'એક પૅનલવાળા ટૅબ્લેટમાં ઉપકરણોની સૂચિની ઉપરથી ફાઇલો અને મીડિયા પસંદ કરો. નજીકનાં ઉપકરણો ઑનલાઇન થતાં નીચે દેખાશે.',
      'બે પૅનલવાળી ગોઠવણીમાં ઉપકરણ પસંદ કરવા તેની પંક્તિ પર ટૅપ કરો. મનપસંદની સૂચિમાં ફેરફાર કરવા તારા પર અને વિગતો જોવા માહિતી બટન પર ટૅપ કરો.',
      'બે પૅનલવાળા ટૅબ્લેટમાં ઉપકરણ પસંદ કરતાં પહેલાં “મોકલો” પર ટૅપ કરતાં પ્રાપ્તકર્તાની સૂચિ ખૂલે છે. એક કે વધુ ઉપકરણો પસંદ કરો અથવા સૂચિ બંધ કરો. તમારો ડ્રાફ્ટ જળવાશે.',
      'મનપસંદની સૂચિ ખુલ્લી હોય ત્યારે પણ ટૅબ્લેટ ફેરવવાથી પસંદ કરેલી ફાઇલો અને પ્રાપ્તકર્તા જળવાય છે.',
    ],
    '0.1.0-alpha.6': [
      'કમ્પ્યુટર પર એક કે વધુ ઉપકરણો પસંદ કરવા “મોકલો” પર ક્લિક કરો. ઉપકરણો પહેલેથી પસંદ કરેલાં હોય તો તરત ટ્રાન્સફર શરૂ થશે. Kaze હવે પછીની ફાઇલો માટે પસંદગી યાદ રાખશે.',
      'કમ્પ્યુટર પર ઉપકરણ પસંદ કરવા તેની પંક્તિ પર ક્લિક કરો. તારા અને માહિતી બટનથી પસંદગી બદલ્યા વિના મનપસંદની સૂચિમાં ફેરફાર કરી શકો છો અથવા વિગતો જોઈ શકો છો.',
      'ઉપકરણની વિગતો, ઇતિહાસ અને સેટિંગ્સનાં પાનાં બદલતી વખતે હવે સમાન એનિમેશન દેખાય છે અને ગતિ ઘટાડવાનું સેટિંગ લાગુ પડે છે.',
      'ટ્રાન્સફર દરમિયાન દરેક ફાઇલની પ્રગતિ જુઓ. પરિણામ બંધ કરશો ત્યારે ન મોકલેલી સામગ્રી પસંદ કરેલી રહેશે.',
      'ફાઇલો જોવા ઇતિહાસમાં ટ્રાન્સફર ખોલો. બૅચ નંબર વગરની જૂની નોંધો અલગ દેખાશે.',
      'Android પર મળેલી ફાઇલો સિસ્ટમના ડાઉનલોડ્સ ફોલ્ડરમાં સાચવો. ગૅલેરીમાંથી શેર કરેલા ફોટામાં થયેલા છેલ્લા ફેરફારનો સમય ઉપલબ્ધ હોય તો જળવાશે.',
      'શેર કરેલી લિંક પરથી પસંદ કરેલી ફાઇલો અથવા આખી બૅચ ZIP તરીકે ડાઉનલોડ કરો.',
      'નાના કદનું અપડેટ મેળવવા તમારા ઉપકરણને અનુરૂપ Android APK પસંદ કરો.',
    ],
    '0.1.0-alpha.5': [
      'કમ્પ્યુટર અને ફોન પર ચિપમન્કનું આઇકન જુઓ.',
      'લાઇટ અથવા ડાર્ક મોડમાં નવા ચેસ્ટનટ રંગો અજમાવો. સિસ્ટમ અથવા કસ્ટમ રંગો બદલવા સેટિંગ્સ → રંગમાં Kaze પસંદ કરો.',
      'Android માં થીમ મુજબનાં આઇકન, ઝડપી સેટિંગ્સ અને ટ્રાન્સફરની સૂચનાઓમાં પણ ચિપમન્ક દેખાશે.',
      'macOS માં ટ્રાન્સફર બંધ કરો કે નવું શરૂ કરો ત્યારે Dock ના આઇકન પરથી અગાઉનું પરિણામ દૂર થાય છે.',
    ],
    '0.1.0-alpha.4': [
      'ફોન આડો રાખવાથી ફાઇલો અને નજીકનાં ઉપકરણો બાજુબાજુમાં દેખાય છે. ફાઇલોની સૂચિ સ્ક્રોલ કરતી વખતે પણ મોકલવાનું બટન દેખાય છે.',
      'ટૅબ્લેટ ફેરવતાં અથવા વિભાજિત દૃશ્યનું કદ બદલતાં ફાઇલો અને ઉપકરણોની પસંદગી જળવાય છે. પહોળી વિન્ડોમાં બે પૅનલ દેખાય છે.',
      'Android પરથી શેર કરેલા ફોટા સ્ક્રોલ કરો. નાનાં પૂર્વાવલોકન પાછળ લોડ થતાં રહેશે.',
      'શેર પૅનલ બંધ કરતાં હવે થોડી ક્ષણ માટે બીજું ઉપકરણ કે Kaze ની ખાલી સ્ક્રીન દેખાતી નથી.',
      'આવતી ફાઇલો જોતી વખતે લાંબાં નામ પણ એક જ લીટીમાં રહે છે.',
    ],
    '0.1.0-alpha.3': [
      'ટ્રાન્સફર પાનાં પર પ્રગતિ જુઓ અને ઉપકરણની પંક્તિમાંથી ફાઇલ સાચવેલું ફોલ્ડર ખોલો.',
      'એ જ પાનાં પર આવતી ફાઇલો, સંદેશા અને લિંક જુઓ. પૂરું થયા પછી અગાઉની પસંદગી પર પાછા ફરો.',
      'બીજી Android ઍપમાંથી શેર કરતી વખતે તે ઍપ Kaze ની પૅનલ પાછળ દેખાય છે.',
      'ફાઇલ એક્સપ્લોરરના **મોકલો** મેનુમાં Kaze શોધો.',
    ],
    '0.1.0-alpha.2': [
      'કમ્પ્યુટરની વિન્ડોનું કદ બદલતાં, મહત્તમ કરતાં કે મૂળ કદમાં પાછા ફરતાં નજીકનાં ઉપકરણો અને પસંદ કરેલી ફાઇલો બાજુબાજુમાં રહે છે.',
      'સેટિંગ્સમાં **વિન્ડોનું કદ અને સ્થાન યાદ રાખો** ચાલુ કરો. Kaze ફરી ખોલશો ત્યારે વિન્ડો છેલ્લાં સામાન્ય કદમાં ખૂલશે.',
    ],
    '0.1.0-alpha.1': [
      'કમ્પ્યુટરથી ફાઇલો મોકલો અથવા હવે પછીની ફાઇલો મેળવવા માટે ફોલ્ડર પસંદ કરો.',
      'ફોનની ઍપમાંથી શેર કરો, પસંદગી તપાસો અને એક કે વધુ ઉપકરણો પસંદ કરો.',
      'સ્રોત અને ગંતવ્ય બંને પર સુવિધા હોય ત્યારે ફાઇલમાં થયેલા છેલ્લા ફેરફારનો મૂળ સમય જળવાય છે.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$gu extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} માં નવું શું છે';
  @override
  late final _Translations$whatsNewPage$changes$gu changes = _Translations$whatsNewPage$changes$gu._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$gu extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Adorable',
    'Beautiful',
    'Big',
    'Bright',
    'Clean',
    'Clever',
    'Cool',
    'Cute',
    'Cunning',
    'Determined',
    'Energetic',
    'Efficient',
    'Fantastic',
    'Fast',
    'Fine',
    'Fresh',
    'Good',
    'Gorgeous',
    'Great',
    'Handsome',
    'Hot',
    'Kind',
    'Lovely',
    'Mystic',
    'Neat',
    'Nice',
    'Patient',
    'Pretty',
    'Powerful',
    'Rich',
    'Secret',
    'Smart',
    'Solid',
    'Special',
    'Strategic',
    'Strong',
    'Tidy',
    'Wise',
  ];
  @override
  List<String> get fruits => [
    'Apple',
    'Avocado',
    'Banana',
    'Blackberry',
    'Blueberry',
    'Broccoli',
    'Carrot',
    'Cherry',
    'Coconut',
    'Grape',
    'Lemon',
    'Lettuce',
    'Mango',
    'Melon',
    'Mushroom',
    'Onion',
    'Orange',
    'Papaya',
    'Peach',
    'Pear',
    'Pineapple',
    'Potato',
    'Pumpkin',
    'Raspberry',
    'Strawberry',
    'Tomato',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$gu extends Translations$dialogs$en {
  _Translations$dialogs$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$gu addFile = _Translations$dialogs$addFile$gu._(_root);
  @override
  late final _Translations$dialogs$openFile$gu openFile = _Translations$dialogs$openFile$gu._(_root);
  @override
  late final _Translations$dialogs$addressInput$gu addressInput = _Translations$dialogs$addressInput$gu._(_root);
  @override
  late final _Translations$dialogs$cancelSession$gu cancelSession = _Translations$dialogs$cancelSession$gu._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$gu cannotOpenFile = _Translations$dialogs$cannotOpenFile$gu._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$gu encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$gu._(_root);
  @override
  late final _Translations$dialogs$errorDialog$gu errorDialog = _Translations$dialogs$errorDialog$gu._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$gu favoriteDialog = _Translations$dialogs$favoriteDialog$gu._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$gu favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$gu._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$gu favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$gu._(_root);
  @override
  late final _Translations$dialogs$fileInfo$gu fileInfo = _Translations$dialogs$fileInfo$gu._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$gu fileNameInput = _Translations$dialogs$fileNameInput$gu._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$gu historyClearDialog = _Translations$dialogs$historyClearDialog$gu._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$gu localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$gu._(_root);
  @override
  late final _Translations$dialogs$messageInput$gu messageInput = _Translations$dialogs$messageInput$gu._(_root);
  @override
  late final _Translations$dialogs$noFiles$gu noFiles = _Translations$dialogs$noFiles$gu._(_root);
  @override
  late final _Translations$dialogs$noPermission$gu noPermission = _Translations$dialogs$noPermission$gu._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$gu notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$gu._(_root);
  @override
  late final _Translations$dialogs$qr$gu qr = _Translations$dialogs$qr$gu._(_root);
  @override
  late final _Translations$dialogs$quickActions$gu quickActions = _Translations$dialogs$quickActions$gu._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$gu quickSaveNotice = _Translations$dialogs$quickSaveNotice$gu._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$gu quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$gu._(_root);
  @override
  late final _Translations$dialogs$pin$gu pin = _Translations$dialogs$pin$gu._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$gu sendModeHelp = _Translations$dialogs$sendModeHelp$gu._(_root);
  @override
  late final _Translations$dialogs$zoom$gu zoom = _Translations$dialogs$zoom$gu._(_root);
}

// Path: sanitization
class _Translations$sanitization$gu extends Translations$sanitization$en {
  _Translations$sanitization$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ફાઇલનું નામ ખાલી ન હોઈ શકે';
  @override
  String get invalid => 'ફાઇલના નામમાં અમાન્ય અક્ષરો છે';
}

// Path: tray
class _Translations$tray$gu extends Translations$tray$en {
  _Translations$tray$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze બંધ કરો';
  @override
  String get closeWindows => 'બહાર નીકળો';
}

// Path: web
class _Translations$web$gu extends Translations$web$en {
  _Translations$web$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN લખો';
  @override
  String get invalidPin => 'અમાન્ય PIN';
  @override
  String get tooManyAttempts => 'ઘણા બધા પ્રયાસ થયા';
  @override
  String get rejected => 'નકાર્યું';
  @override
  String get files => 'ફાઇલો';
  @override
  String get fileName => 'ફાઇલનું નામ';
  @override
  String get size => 'કદ';
}

// Path: assetPicker
class _Translations$assetPicker$gu extends Translations$assetPicker$en {
  _Translations$assetPicker$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'પુષ્ટિ કરો';
  @override
  String get cancel => 'રદ કરો';
  @override
  String get edit => 'સંપાદિત કરો';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'લોડ નિષ્ફળ';
  @override
  String get original => 'મૂળ';
  @override
  String get preview => 'પૂર્વદર્શન';
  @override
  String get select => 'પસંદ કરો';
  @override
  String get emptyList => 'ખાલી યાદી';
  @override
  String get unSupportedAssetType => 'આ પ્રકારની ફાઇલ સમર્થિત નથી.';
  @override
  String get unableToAccessAll => 'ઉપકરણ પરની બધી ફાઇલોની ઍક્સેસ મળી નથી';
  @override
  String get viewingLimitedAssetsTip => 'ઍપને ઍક્સેસ હોય તેવી જ ફાઇલો અને આલ્બમ જુઓ.';
  @override
  String get changeAccessibleLimitedAssets => 'ઉપલબ્ધ ફાઇલો બદલવા ટૅપ કરો';
  @override
  String get accessAllTip => 'ઍપને અમુક ફાઇલોની જ ઍક્સેસ છે. સિસ્ટમ સેટિંગ્સમાં જઈને ઍપને ઉપકરણ પરના બધા મીડિયાની ઍક્સેસ આપો.';
  @override
  String get goToSystemSettings => 'સિસ્ટમ સેટિંગ્સ પર જાઓ';
  @override
  String get accessLimitedAssets => 'મર્યાદિત ઍક્સેસ સાથે ચાલુ રાખો';
  @override
  String get accessiblePathName => 'ઉપલબ્ધ ફાઇલો';
  @override
  String get sTypeAudioLabel => 'ઑડિઓ';
  @override
  String get sTypeImageLabel => 'છબી';
  @override
  String get sTypeVideoLabel => 'વિડિયો';
  @override
  String get sTypeOtherLabel => 'અન્ય મીડિયા';
  @override
  String get sActionPlayHint => 'વગાડો';
  @override
  String get sActionPreviewHint => 'પૂર્વદર્શન';
  @override
  String get sActionSelectHint => 'પસંદ કરો';
  @override
  String get sActionSwitchPathLabel => 'માર્ગ બદલો';
  @override
  String get sActionUseCameraHint => 'કૅમેરા વાપરો';
  @override
  String get sNameDurationLabel => 'અવધિ';
  @override
  String get sUnitAssetCountLabel => 'ગણતરી';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$gu extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'પોર્ટ:';
  @override
  String get alias => 'ઉપકરણનું નામ:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$gu extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'દર વખતે પૂછો';
  @override
  String get favorites => 'ફક્ત મનપસંદ ઉપકરણો';
  @override
  String get on => 'બધાં ઉપકરણો';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$gu extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'સામગ્રી પસંદ કરો';
  @override
  String get contentHint => 'ફાઇલો, ફોલ્ડર, ફોટા અથવા ટેક્સ્ટ';
  @override
  String get receiverOff => 'ફાઇલો મેળવવાની સેવા બંધ છે';
  @override
  String get stoppingReceiver => 'ફાઇલો મેળવવાની સેવા બંધ થઈ રહી છે';
  @override
  String get receiverInUse => 'ટ્રાન્સફર અને શેર કરવાનું પૂરું થાય પછી આ બદલી શકશો.';
  @override
  String get receiverChanged => 'ફાઇલો મેળવવાની સેવાની સ્થિતિ બદલાઈ છે. ચકાસીને ફરી પ્રયાસ કરો.';
  @override
  String get receiverStopFailed => 'ફાઇલો મેળવવાની સેવા બંધ થઈ હોવાની ખાતરી થઈ શકી નહીં.';
  @override
  String selected({required Object n}) => '${n} પસંદ કર્યાં';
  @override
  String get clear => 'સાફ કરો';
  @override
  String get cleared => 'પસંદગી દૂર કરી';
  @override
  String get undo => 'પૂર્વવત્ કરો';
  @override
  String get newDevice => 'ઉપકરણ ઉમેરો';
  @override
  String get to => 'આને મોકલો';
  @override
  String several({required Object n}) => '${n} ઉપકરણો પર મોકલો';
  @override
  String get link => 'લિંક';
  @override
  String get browse => 'ફાઇલો જુઓ';
  @override
  String get browseHint => 'સિસ્ટમના ફાઇલ પિકરમાં એકથી વધુ ફાઇલો પસંદ કરો';
  @override
  String get folder => 'ફોલ્ડર પસંદ કરો';
  @override
  String get folderHint => 'અંદરનાં ફોલ્ડરની ફાઇલો પણ સામેલ કરો';
  @override
  String get emptyFolder => 'આ ફોલ્ડરમાં મોકલવા માટે કોઈ ફાઇલ નથી.';
  @override
  String get receive => 'ફાઇલો મેળવવી છે?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$gu extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'મોકલવા તૈયાર';
  @override
  String get empty => 'હજી કંઈ પસંદ કર્યું નથી';
  @override
  String pasteHint({required Object shortcut}) => 'ફાઇલો, છબીઓ કે ટેક્સ્ટ પેસ્ટ કરવા ${shortcut} દબાવો';
  @override
  String get remove => 'પસંદગીમાંથી દૂર કરો';
  @override
  String get clear => 'પસંદગી સાફ કરો';
  @override
  String get title => 'પસંદગી';
  @override
  String files({required Object files}) => '${files} ફાઇલો પસંદ કરી';
  @override
  String size({required Object size}) => 'કદ: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$gu extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'કૅમેરા';
  @override
  String get albums => 'આલ્બમ';
  @override
  String get images => 'છબીઓ';
  @override
  String get audio => 'ઑડિયો';
  @override
  String get videos => 'વિડિયો';
  @override
  String get otherFiles => 'અન્ય ફાઇલો';
  @override
  String get file => 'ફાઇલ';
  @override
  String get folder => 'ફોલ્ડર';
  @override
  String get media => 'મીડિયા';
  @override
  String get text => 'ટેક્સ્ટ';
  @override
  String get app => 'ઍપ';
  @override
  String get clipboard => 'ક્લિપબોર્ડ';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$gu extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'એક પ્રાપ્તકર્તા';
  @override
  String get multiple => 'એકથી વધુ પ્રાપ્તકર્તા';
  @override
  String get link => 'લિંક દ્વારા શેર કરો';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$gu extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'સામાન્ય';
  @override
  String get brightness => 'થીમ';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$gu brightnessOptions = _Translations$settingsTab$general$brightnessOptions$gu._(
    _root,
  );
  @override
  String get color => 'રંગ';
  @override
  late final _Translations$settingsTab$general$colorOptions$gu colorOptions = _Translations$settingsTab$general$colorOptions$gu._(_root);
  @override
  String get language => 'ભાષા';
  @override
  late final _Translations$settingsTab$general$languageOptions$gu languageOptions = _Translations$settingsTab$general$languageOptions$gu._(_root);
  @override
  String get saveWindowPlacement => 'બહાર નીકળતી વખતે વિન્ડોનું સ્થાન સાચવો';
  @override
  String get saveWindowPlacementWindows => 'વિન્ડોનું કદ અને સ્થાન યાદ રાખો';
  @override
  String get alwaysOnTop => 'હંમેશા ટોચ પર';
  @override
  String get alwaysOnTopUnavailable => 'Wayland પર સપોર્ટેડ નથી';
  @override
  String get minimizeToTray => 'બંધ કરતી વખતે સિસ્ટમ ટ્રે અથવા મેનુ બારમાં નાની કરો';
  @override
  String get launchAtStartup => 'લૉગિન પછી આપમેળે શરૂ કરો';
  @override
  String get launchMinimized => 'આપમેળે શરૂ થાય ત્યારે વિન્ડો છુપાવો';
  @override
  String get showInContextMenu => 'ફાઇલ એક્સપ્લોરરના મેનુમાં Kaze બતાવો';
  @override
  String get contextMenuHint => 'ફાઇલો પર જમણું ક્લિક કરીને મોકલો → Kaze પસંદ કરો. કોઈ ફોલ્ડરમાં ફાઇલો મેળવવા તેની ખાલી જગ્યા પર જમણું ક્લિક કરો.';
  @override
  String get softwareRendering => 'સોફ્ટવેર રેન્ડરિંગ';
  @override
  String get softwareRenderingDescription => 'વિન્ડો ખાલી રહે, બરાબર ન દેખાય અથવા શરૂ થતાં જ બંધ થઈ જાય તો આ વાપરો. ફરી શરૂ કર્યા પછી લાગુ થશે.';
  @override
  String get animations => 'એનિમેશન';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$gu extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'મેળવો';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'આપમેળે પૂરું કરો';
  @override
  String get destination => 'સાચવવાનું ફોલ્ડર';
  @override
  String get downloads => 'ડાઉનલોડ્સ';
  @override
  String get saveToGallery => 'મીડિયા ગૅલેરીમાં સાચવો';
  @override
  String get saveToHistory => 'ઇતિહાસમાં સાચવો';
  @override
  String get verifyChecksums => 'ફાઇલો મેળવતી વખતે ચેકસમ ચકાસો';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$gu extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'મોકલો';
  @override
  String get shareViaLinkAutoAccept => '“લિંક દ્વારા શેર કરો” મોડમાં વિનંતીઓ આપમેળે સ્વીકારો';
  @override
  String get createChecksums => 'ફાઇલો મોકલતી વખતે ચેકસમ બનાવો';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$gu extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'નેટવર્ક';
  @override
  String get needRestart => 'ફેરફાર લાગુ કરવા ફાઇલો મેળવવાની સેવા ફરી શરૂ કરો';
  @override
  String get server => 'ફાઇલો મેળવવાની સેવા';
  @override
  String get alias => 'ઉપકરણનું નામ';
  @override
  String get deviceType => 'ઉપકરણનો પ્રકાર';
  @override
  late final _Translations$settingsTab$network$deviceTypes$gu deviceTypes = _Translations$settingsTab$network$deviceTypes$gu._(_root);
  @override
  String get deviceModel => 'ઉપકરણનું મૉડલ';
  @override
  String get port => 'પોર્ટ';
  @override
  String get network => 'નેટવર્ક';
  @override
  late final _Translations$settingsTab$network$networkOptions$gu networkOptions = _Translations$settingsTab$network$networkOptions$gu._(_root);
  @override
  String get discoveryTimeout => 'શોધની સમયમર્યાદા (મિલિસેકન્ડ)';
  @override
  String get invalidTimeout => 'મિલિસેકન્ડમાં શૂન્યથી મોટી પૂર્ણ સંખ્યા લખો.';
  @override
  String get useSystemName => 'સિસ્ટમ નામ વાપરો';
  @override
  String get generateRandomAlias => 'ઉપકરણનું નામ બનાવો';
  @override
  String portWarning({required Object defaultPort}) => 'કસ્ટમ પોર્ટ વાપરવાથી અન્ય ઉપકરણોને આ ઉપકરણ ન પણ મળે. ડિફૉલ્ટ પોર્ટ ${defaultPort} છે.';
  @override
  String get encryption => 'એન્ક્રિપ્શન';
  @override
  String get multicastGroup => 'મલ્ટિકાસ્ટ સરનામું';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'કસ્ટમ મલ્ટિકાસ્ટ સરનામું વાપરવાથી અન્ય ઉપકરણોને આ ઉપકરણ ન પણ મળે. ડિફૉલ્ટ સરનામું ${defaultMulticast} છે.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$gu extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'અન્ય';
  @override
  String get support => 'LocalSend ને સહાય કરો';
  @override
  String get donate => 'દાન આપો';
  @override
  String get privacyPolicy => 'ગોપનીયતા નીતિ';
  @override
  String get termsOfUse => 'વાપરવા માટેની શરતો';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$gu extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'આ કામ પૂરું કરી શકાયું નહીં. તમારી પરવાનગીઓ અથવા ફાયરવૉલનાં સેટિંગ્સ જાતે તપાસો.';
  @override
  String confirm({required Object port}) =>
      'આ નિયમો બધી નેટવર્ક પ્રોફાઇલમાં પોર્ટ ${port} પર આવતા TCP અને UDP કનેક્શનને મંજૂરી આપશે. Windows ઍડમિનિસ્ટ્રેટરની પરવાનગી માંગશે.';
  @override
  String get preview => 'ફાયરવૉલના આદેશો તપાસો';
  @override
  String get symptom => 'મોકલી શકાય છે પણ મેળવી શકાતું નથી';
  @override
  String solution({required Object port}) => 'ફાયરવૉલ Kaze ને પોર્ટ ${port} પર આવતા TCP અને UDP કનેક્શન સ્વીકારવા દે છે કે નહીં તે તપાસો.';
  @override
  String get openFirewall => 'ફાયરવૉલનાં સેટિંગ્સ ખોલો';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$gu extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ઉપકરણ મળતું નથી';
  @override
  String get solution =>
      'બંને ઉપકરણો એક જ સ્થાનિક નેટવર્ક સાથે જોડો. પોર્ટ, મલ્ટિકાસ્ટ સરનામું અને એન્ક્રિપ્શનનાં સેટિંગ્સ સરખાવો. ઉપકરણોની સૂચિમાંથી IP સરનામા વડે પણ જોડાઈ શકો છો.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$gu extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'એકેય ઉપકરણ જોડાઈ શકતું નથી';
  @override
  String get solution =>
      'બંને ઉપકરણો પર ફાઇલો મેળવવાની સેવા ચાલુ છે તેની ખાતરી કરો. કેટલાક ગેસ્ટ નેટવર્ક ઉપકરણોને અલગ રાખે છે. તેમને એકબીજા સાથે જોડાવા દેતું નેટવર્ક અજમાવો.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$gu extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'ફાઇલ ખોલો';
  @override
  String get showInFolder => 'ફોલ્ડરમાં બતાવો';
  @override
  String get info => 'માહિતી';
  @override
  String get deleteFromHistory => 'ઇતિહાસમાંથી દૂર કરો';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$gu extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'નામ';
  @override
  String get version => 'સંસ્કરણ';
  @override
  String protocol({required Object version}) => 'પ્રોટોકોલ v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$gu extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'કનેક્શનની વિગતો';
  @override
  String get copy => 'સરનામું અને પોર્ટ કૉપિ કરો';
  @override
  String get encrypted => 'એન્ક્રિપ્ટ કરેલું કનેક્શન';
  @override
  String get unencrypted => 'એન્ક્રિપ્શન વિનાનું કનેક્શન';
  @override
  String get mixed => 'કેટલાંક સરનામાં પર એન્ક્રિપ્શન નથી';
  @override
  String get unavailable => 'કોઈ સ્થાનિક સરનામું ઉપલબ્ધ નથી';
  @override
  String get you => 'તમે';
  @override
  String get outgoing => 'આ ઉપકરણથી';
  @override
  String get incoming => 'બીજા ઉપકરણથી';
  @override
  String get unreachable => 'કોઈ સરનામા પર જોડાઈ શકાયું નહીં';
  @override
  String get works => 'કામ કરે છે';
  @override
  String get notTested => 'ચકાસાયેલ નથી';
  @override
  String get failed => 'નિષ્ફળ';
  @override
  String get notSeen => 'જોવા મળ્યું નથી';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$gu extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'કનેક્શનનો ઇતિહાસ';
  @override
  String get empty => 'હજી કોઈ કનેક્શન નોંધાયું નથી.';
  @override
  String get refresh => 'ઇતિહાસ રિફ્રેશ કરો';
  @override
  String get copy => 'કનેક્શનનો ઇતિહાસ કૉપિ કરો';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) વડે જોડાયું';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) વડે જોડાઈ શકાયું નહીં. ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'બીજું ઉપકરણ ${protocol} (${host}) વડે જોડાયું';
  @override
  String multicastInbound({required Object host}) => 'મલ્ટિકાસ્ટ સૂચના મળી (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$gu extends Translations$progressPage$total$en {
  _Translations$progressPage$total$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$gu title = _Translations$progressPage$total$title$gu._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ફાઇલો: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'કદ: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'ગતિ: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$gu extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    m,
    other: '${m} મિનિટ',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gu'))(
    h,
    other: '${h} કલાક',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$gu extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$gu v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$gu._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$gu extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'પસંદગીમાં ઉમેરો';
  @override
  String get content => 'તમે શું ઉમેરવા માંગો છો?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$gu extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ફાઇલ ખોલો';
  @override
  String get content => 'મળેલી ફાઇલ ખોલવી છે?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$gu extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ઉપકરણ સાથે જોડાઓ';
  @override
  String get hashtag => 'હૅશટૅગ';
  @override
  String get ip => 'IP સરનામું';
  @override
  String get recentlyUsed => 'હાલમાં ઉપયોગમાં લીધેલું: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$gu extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'આ ટ્રાન્સફર રોકવું છે?';
  @override
  String get content => 'જે ફાઇલોનું ટ્રાન્સફર પૂરું નથી થયું તે ફરી મોકલવી પડશે.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$gu extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ફાઇલ ખોલી શકાતી નથી';
  @override
  String content({required Object file}) => '“${file}” ખસેડી છે, તેનું નામ બદલ્યું છે કે તેને કાઢી નાખી છે તે તપાસો.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$gu extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'એન્ક્રિપ્શન બંધ છે';
  @override
  String get content => 'એન્ક્રિપ્શન બંધ હોય ત્યારે ટ્રાન્સફર માટે એન્ક્રિપ્શન વિનાના HTTP નો ઉપયોગ થાય છે.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$gu extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$gu extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'મનપસંદ';
  @override
  String get noFavorites => 'હજી સુધી કોઈ મનપસંદ ઉપકરણ નથી.';
  @override
  String get addFavorite => 'ઉમેરો';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$gu extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'મનપસંદમાંથી દૂર કરો';
  @override
  String content({required Object name}) => '“${name}”ને મનપસંદમાંથી દૂર કરવું છે?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$gu extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'આ ઉપકરણ પહેલેથી મનપસંદમાં છે. તેની વિગતો અપડેટ કરવા સાચવો.';
  @override
  String get titleAdd => 'મનપસંદમાં ઉમેરો';
  @override
  String get titleEdit => 'મનપસંદ ઉપકરણમાં ફેરફાર કરો';
  @override
  String get name => 'ઉપકરણનું નામ';
  @override
  String get auto => '(આપમેળે)';
  @override
  String get ip => 'IP સરનામું';
  @override
  String get port => 'પોર્ટ';
  @override
  String get invalidPort => '1 અને 65535 વચ્ચે પૂર્ણ સંખ્યા દાખલ કરો.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$gu extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ફાઇલ માહિતી';
  @override
  String get fileName => 'ફાઇલનું નામ:';
  @override
  String get path => 'માર્ગ:';
  @override
  String get size => 'કદ:';
  @override
  String get sender => 'મોકલનાર:';
  @override
  String get time => 'સમય:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$gu extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ફાઇલનું નામ બદલો';
  @override
  String original({required Object original}) => 'મૂળ: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$gu extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ઇતિહાસ સાફ કરો';
  @override
  String get content => 'આખો ઇતિહાસ કાઢી નાખવો છે?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$gu extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'સેટિંગ્સ ખોલી શકાયાં નહીં. Kaze ની પરવાનગીઓ જાતે તપાસો.';
  @override
  String get title => 'સ્થાનિક નેટવર્ક વાપરવાની મંજૂરી આપો';
  @override
  String get description => 'નજીકનાં ઉપકરણો શોધવા અને ફાઇલો ટ્રાન્સફર કરવા સિસ્ટમ સેટિંગ્સમાં Kaze ને સ્થાનિક નેટવર્ક વાપરવાની પરવાનગી આપો.';
  @override
  String get gotoSettings => 'સેટિંગ્સ ખોલો';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$gu extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'સંદેશ લખો';
  @override
  String get multiline => 'મલ્ટિલાઇન';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$gu extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'કોઈ ફાઇલ પસંદ કરેલી નથી';
  @override
  String get content => 'કૃપા કરીને ઓછામાં ઓછી એક ફાઇલ પસંદ કરો.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$gu extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'પરવાનગી નથી';
  @override
  String get content => 'ઍક્સેસ મળી નથી. સેટિંગ્સમાં Kaze ની પરવાનગીઓ તપાસો.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$gu extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ઉપલબ્ધ નથી';
  @override
  String get content => 'આ સુવિધા ફક્ત આ પર ઉપલબ્ધ છે:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$gu extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR કોડ';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$gu extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'એકસાથે ઘણાં નામ બદલો';
  @override
  String get counter => 'ક્રમ સંખ્યા';
  @override
  String get prefix => 'નામની શરૂઆતમાં ઉમેરો';
  @override
  String get padZero => 'શરૂઆતમાં શૂન્ય ઉમેરો';
  @override
  String get sortBeforeCount => 'પહેલાં નામ પ્રમાણે ગોઠવો';
  @override
  String get random => 'રેન્ડમ';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$gu extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'આ નેટવર્ક પર કોઈ પણ વ્યક્તિ તમને પૂછ્યા વિના ફાઇલો મોકલી શકે છે.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$gu extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze મનપસંદ ઉપકરણો પરથી આવતી ફાઇલો આપમેળે સ્વીકારશે.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$gu extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ડાઉનલોડ લિંક ખોલવા માટે આ PIN જરૂરી છે.';
  @override
  String get receiveHint => 'આ ઉપકરણ પર ફાઇલો મોકલવા માટે મોકલનારને આ PIN ની જરૂર પડશે.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'ખોટો PIN. ફરી પ્રયાસ કરો.';
  @override
  String get setTitle => 'PIN સેટ કરો';
  @override
  String get title => 'PIN લખો';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$gu extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'મોકલવાની રીતો';
  @override
  String get single => 'એક ઉપકરણ પર મોકલો. ટ્રાન્સફર પૂરું થાય ત્યારે પસંદગી સાફ થઈ જશે.';
  @override
  String get multiple => 'બીજાં ઉપકરણો પર પણ મોકલી શકો તે માટે પસંદગી જાળવો.';
  @override
  String get link => 'લિંક શેર કરો જેથી એ જ નેટવર્ક પરની વ્યક્તિ બ્રાઉઝરમાં પસંદ કરેલી ફાઇલો ડાઉનલોડ કરી શકે.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$gu extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'લિંક મોટી કરો';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$gu extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'સિસ્ટમ';
  @override
  String get dark => 'ડાર્ક';
  @override
  String get light => 'લાઇટ';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$gu extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'સિસ્ટમ';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'કસ્ટમ';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$gu extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'સિસ્ટમ';
  @override
  String get search => 'ભાષા શોધો';
  @override
  String get noResults => 'કોઈ મેળ ખાતી ભાષા મળી નહીં';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$gu extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'મોબાઇલ';
  @override
  String get desktop => 'કમ્પ્યુટર';
  @override
  String get web => 'બ્રાઉઝર';
  @override
  String get headless => 'કમાન્ડ લાઇન';
  @override
  String get server => 'સર્વર';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$gu extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'બધા';
  @override
  String get filtered => 'ફિલ્ટર કરેલાં';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$gu extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'કુલ પ્રગતિ (${time})';
  @override
  String get finishedError => 'ભૂલ સાથે પૂર્ણ થયું';
  @override
  String get canceledSender => 'મોકલનાર દ્વારા રદ કરવામાં આવ્યું';
  @override
  String get canceledReceiver => 'પ્રાપ્તકર્તા દ્વારા રદ કરવામાં આવ્યું';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$gu extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$gu._(TranslationsGu root) : this._root = root, super.internal(root);

  final TranslationsGu _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'એન્ક્રિપ્શન હવે ટ્રાન્સફરને ધીમું કરતું નથી. જો તમે તેને પહેલાં બંધ કર્યું હતું, તો આ ઉપકરણ પર તે ફરીથી સક્ષમ કરવામાં આવ્યું છે.',
    'મનપસંદમાંથી આવતી વિનંતીઓ હવે આપોઆપ સ્વીકારવામાં આવે છે. આ મૂળભૂત રીતે ચાલુ છે અને સેટિંગ્સમાં બંધ કરી શકાય છે.',
    'Android પર, એપ બેકગ્રાઉન્ડમાં હોય કે સ્ક્રીન બંધ હોય ત્યારે પણ ટ્રાન્સફર ચાલુ રહે છે. iOS પર, એપ હજુ પણ ફોરગ્રાઉન્ડમાં રહેવું જરૂરી છે.',
  ];
}
