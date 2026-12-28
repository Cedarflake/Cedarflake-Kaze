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
class TranslationsSi extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsSi({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.si,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <si>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsSi _root = this; // ignore: unused_field

  @override
  TranslationsSi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSi(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$si safety = _Translations$safety$si._(_root);
  @override
  late final _Translations$failures$si failures = _Translations$failures$si._(_root);
  @override
  late final _Translations$general$si general = _Translations$general$si._(_root);
  @override
  late final _Translations$receiveTab$si receiveTab = _Translations$receiveTab$si._(_root);
  @override
  late final _Translations$favoriteDevices$si favoriteDevices = _Translations$favoriteDevices$si._(_root);
  @override
  late final _Translations$sendTab$si sendTab = _Translations$sendTab$si._(_root);
  @override
  late final _Translations$settingsTab$si settingsTab = _Translations$settingsTab$si._(_root);
  @override
  late final _Translations$troubleshootPage$si troubleshootPage = _Translations$troubleshootPage$si._(_root);
  @override
  late final _Translations$networkInterfacesPage$si networkInterfacesPage = _Translations$networkInterfacesPage$si._(_root);
  @override
  late final _Translations$receiveHistoryPage$si receiveHistoryPage = _Translations$receiveHistoryPage$si._(_root);
  @override
  late final _Translations$apkPickerPage$si apkPickerPage = _Translations$apkPickerPage$si._(_root);
  @override
  late final _Translations$deviceDetailsPage$si deviceDetailsPage = _Translations$deviceDetailsPage$si._(_root);
  @override
  late final _Translations$verifyPage$si verifyPage = _Translations$verifyPage$si._(_root);
  @override
  late final _Translations$receivePage$si receivePage = _Translations$receivePage$si._(_root);
  @override
  late final _Translations$receiveOptionsPage$si receiveOptionsPage = _Translations$receiveOptionsPage$si._(_root);
  @override
  late final _Translations$sendPage$si sendPage = _Translations$sendPage$si._(_root);
  @override
  late final _Translations$progressPage$si progressPage = _Translations$progressPage$si._(_root);
  @override
  late final _Translations$webSharePage$si webSharePage = _Translations$webSharePage$si._(_root);
  @override
  late final _Translations$webReceivePage$si webReceivePage = _Translations$webReceivePage$si._(_root);
  @override
  late final _Translations$aboutPage$si aboutPage = _Translations$aboutPage$si._(_root);
  @override
  late final _Translations$donationPage$si donationPage = _Translations$donationPage$si._(_root);
  @override
  late final _Translations$diagnostics$si diagnostics = _Translations$diagnostics$si._(_root);
  @override
  late final _Translations$changelogPage$si changelogPage = _Translations$changelogPage$si._(_root);
  @override
  late final _Translations$whatsNewPage$si whatsNewPage = _Translations$whatsNewPage$si._(_root);
  @override
  late final _Translations$dialogs$si dialogs = _Translations$dialogs$si._(_root);
  @override
  late final _Translations$sanitization$si sanitization = _Translations$sanitization$si._(_root);
  @override
  late final _Translations$tray$si tray = _Translations$tray$si._(_root);
  @override
  late final _Translations$web$si web = _Translations$web$si._(_root);
  @override
  late final _Translations$assetPicker$si assetPicker = _Translations$assetPicker$si._(_root);
}

// Path: safety
class _Translations$safety$si extends Translations$safety$en {
  _Translations$safety$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'අනන්‍යතාව තහවුරු නොකළ උපාංගයකි';
  @override
  String get review => 'පිළිගැනීමට පෙර මූලාශ්‍රය පරීක්ෂා කරන්න';
  @override
  String get manual => 'ගොනු කළමනාකරු වෙතින් විවෘත කරන්න';
  @override
  String get manualHint => 'Kaze මෙම ගොනුව සුරැකුවත් එය විවෘත නොකරයි. විවෘත කිරීමට පෙර ගොනුවේ නම සහ මූලාශ්‍රය පරීක්ෂා කරන්න.';
}

// Path: failures
class _Translations$failures$si extends Translations$failures$en {
  _Translations$failures$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'ඉතිහාසය යාවත්කාලීන කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';
  @override
  String get deviceName => 'උපාංගයේ නම ලබාගත නොහැකි විය. නමක් ඇතුළත් කරන්න හෝ අලුත් නමක් සාදන්න.';
  @override
  String get setting => 'මෙම සැකසුම සුරැකිය නොහැකි විය. නැවත උත්සාහ කරන්න.';
  @override
  String get pinLimit => 'නැවත යැවීමට පෙර PIN අංකය පරීක්ෂා කර ගොනු ලබාගැනීම නැවත අරඹන ලෙස ලබන්නාට කියන්න.';
  @override
  String get clipboardRead => 'පසුරු පුවරුව කියවිය නොහැකි විය. අයිතමය නැවත පිටපත් කර උත්සාහ කරන්න.';
  @override
  String get clipboardWrite => 'පසුරු පුවරුව යාවත්කාලීන කළ නොහැකි විය';
  @override
  String get clipboardWriteHint => 'අන්තර්ගතය Kaze වෙත ලැබී ඇත. හුවමාරු විස්තරවලින් එය පිටපත් කරන්න.';
  @override
  String get clipboardRevoked => 'මෙම උපාංගය සමඟ පසුරු පුවරුව සමමුහුර්ත කිරීම අක්‍රියයි. සාමාන්‍ය ලෙස යැවීමට නව හුවමාරුවක් අරඹන්න.';
  @override
  String get clipboardMissing => 'පිටපත් කළ ගොනුවක් දැන් ලබාගත නොහැක. එය නැවත පිටපත් කරන්න.';
  @override
  String get unreachable => 'ලබන්නාගේ උපාංගයට සම්බන්ධ විය නොහැක';
  @override
  String get unreachableHint => 'උපාංග දෙකම එකම ජාලයට සම්බන්ධ කරන්න. අනෙක් උපාංගයේ Kaze විවෘත කර ගොනු ලබාගැනීම සක්‍රිය කරන්න.';
  @override
  String get address => 'මෙම උපාංගයට සම්බන්ධ විය නොහැක';
  @override
  String get addressHint => 'ලිපිනය සහ පෝට් අංකය පරීක්ෂා කර අනෙක් උපාංගය ගොනු ලබාගැනීමට සූදානම් දැයි බලන්න.';
  @override
  String get localAddress => 'මෙය මෙම උපාංගයේම ලිපිනයයි';
  @override
  String get localAddressHint => 'ඔබට සම්බන්ධ වීමට අවශ්‍ය උපාංගයේ ලිපිනය ඇතුළත් කරන්න.';
  @override
  String get identity => 'උපාංගයේ අනන්‍යතාව තහවුරු කළ නොහැකි විය';
  @override
  String get identityHint => 'අනෙක් පුද්ගලයා සමඟ උපාංගයේ විස්තර සසඳා නැවත උපාංගය තෝරන්න.';
  @override
  String get timeout => 'සම්බන්ධ වීමට තිබූ කාලය අවසන්';
  @override
  String get timeoutHint => 'උපාංග දෙකේම සම්බන්ධතාව පරීක්ෂා කර නැවත උත්සාහ කරන්න.';
  @override
  String get interrupted => 'හුවමාරුව අතරමඟ නතර විය';
  @override
  String get interruptedHint => 'ලැබුණු ගොනු මොනවා දැයි බලන්න. නැවත සම්බන්ධ වූ පසු යවන්නාට ඉතිරි ගොනු නැවත යැවිය හැක.';
  @override
  String get busy => 'පෙර හුවමාරුව තවම අවසන් වෙමින් පවතී';
  @override
  String get busyHint => 'මඳ වේලාවකින් නැවත උත්සාහ කරන්න.';
  @override
  String get expired => 'ඉල්ලීම කල් ඉකුත් වී ඇත';
  @override
  String get expiredHint => 'ගොනු නැවත එවන ලෙස යවන්නාට කියන්න.';
  @override
  String get checksum => 'ගොනුව තහවුරු කිරීමට නොහැකි විය';
  @override
  String get checksumHint => 'ලැබුණු දත්ත මුල් ගොනුවට නොගැළපේ. නැවත හුවමාරු කරන්න.';
  @override
  String get storage => 'ප්‍රමාණවත් ඉඩක් නැත';
  @override
  String get storageHint => 'ඉඩ නිදහස් කරන්න හෝ වෙනත් ෆෝල්ඩරයක් තෝරන්න. ඉන්පසු නොලැබුණු ගොනු නැවත එවන ලෙස යවන්නාට කියන්න.';
  @override
  String get save => 'ගොනුව සුරැකිය නොහැකි විය';
  @override
  String get saveHint => 'ගොනු සුරකින ෆෝල්ඩරය සහ එහි ලිවීමට ඇති අවසර පරීක්ෂා කර නැවත උත්සාහ කරන ලෙස යවන්නාට කියන්න.';
  @override
  String get unreadable => 'ගොනුව කියවිය නොහැක';
  @override
  String get unreadableHint => 'ගොනුව තවමත් එතැන තිබේ දැයි බලා නැවත තෝරන්න.';
  @override
  String get send => 'යැවීම අවසන් කළ නොහැකි විය';
  @override
  String get sendHint => 'තෝරාගත් ගොනු සහ ලබන්නාගේ උපාංගය පරීක්ෂා කර නැවත උත්සාහ කරන්න.';
  @override
  String get receive => 'ලබාගැනීම අවසන් කළ නොහැකි විය';
  @override
  String get receiveHint => 'ගොනු සුරකින ෆෝල්ඩරය සහ ජාලය පරීක්ෂා කර නැවත උත්සාහ කරන ලෙස යවන්නාට කියන්න.';
  @override
  String get notSent => 'යවා නැත';
  @override
  String get notReceived => 'ලැබී නැත';
  @override
  String get unconfirmed => 'ලැබුණු බව තහවුරු කළ නොහැකි විය';
  @override
  String get unconfirmedHint => 'නැවත යැවීමට පෙර අනෙක් උපාංගයට ගොනු ලැබී තිබේ දැයි බලන්න.';
  @override
  String get startup => 'Kaze ආරම්භ කළ නොහැකි විය';
  @override
  String get startupHint => 'Kaze වසා නැවත විවෘත කරන්න.';
  @override
  String get receiver => 'ගොනු ලබාගැනීම ආරම්භ කළ නොහැකි විය. ජාල සහ පෝට් සැකසුම් පරීක්ෂා කර නැවත උත්සාහ කරන්න.';
  @override
  String get folder => 'ෆෝල්ඩරය විවෘත කළ නොහැකි විය. එය තවමත් එතැන තිබේ දැයි බලන්න.';
  @override
  String get gallery => 'ඡායාරූප විවෘත කළ නොහැකි විය. සුරැකි අයිතම බැලීමට ගැලරි යෙදුම විවෘත කරන්න.';
  @override
  String get destination => 'මෙම ෆෝල්ඩරයේ සුරැකිය නොහැක. වෙනත් එකක් තෝරන්න.';
  @override
  String get copy => 'පසුරු පුවරුවට පිටපත් කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';
  @override
  String get openLink => 'සබැඳිය විවෘත කළ නොහැකි විය. ලිපිනය පරීක්ෂා කරන්න හෝ එය පිටපත් කර බ්‍රවුසරයේ විවෘත කරන්න.';
  @override
  String get logs => 'සම්බන්ධතා ඉතිහාසය ලබාගත නොහැකි විය';
  @override
  String get refreshLogs => 'අලුත් තොරතුරු ලබාගත නොහැකි විය. පෙර වාර්තා පෙන්වයි.';
  @override
  String get shareLink => 'ජාලය පරීක්ෂා කර ගොනු ලබාගැනීම සක්‍රිය දැයි බලා නැවත උත්සාහ කරන්න.';
  @override
  String get share => 'මෙම අයිතම බෙදාගත නොහැකි විය. ගොනු හෝ උපාංගය නැවත තෝරන්න.';
  @override
  String get favorite => 'ප්‍රියතම ලැයිස්තුව යාවත්කාලීන කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';
  @override
  String get nickname => 'අන්වර්ථ නාමය සුරැකිය නොහැකි විය. නැවත උත්සාහ කරන්න.';
  @override
  String get summary => 'හුවමාරුව අසම්පූර්ණයි';
}

// Path: general
class _Translations$general$si extends Translations$general$en {
  _Translations$general$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'පිළිගන්න';
  @override
  String get accepted => 'පිළිගත්තා';
  @override
  String get add => 'එක් කරන්න';
  @override
  String get advanced => 'උසස්';
  @override
  String get cancel => 'අවලංගු කරන්න';
  @override
  String get close => 'වසා දමන්න';
  @override
  String get confirm => 'තහවුරු කරන්න';
  @override
  String get continueStr => 'ඉදිරියට';
  @override
  String get copy => 'පිටපත් කරන්න';
  @override
  String get copiedToClipboard => 'පසුරු පුවරුවට පිටපත් කළා';
  @override
  String get decline => 'ප්‍රතික්ෂේප කරන්න';
  @override
  String get done => 'සම්පූර්ණයි';
  @override
  String get delete => 'මකන්න';
  @override
  String get edit => 'සංස්කරණය කරන්න';
  @override
  String get error => 'දෝෂය';
  @override
  String get example => 'උදාහරණය';
  @override
  String get files => 'ගොනු';
  @override
  String get finished => 'අවසන්';
  @override
  String get hide => 'සඟවන්න';
  @override
  String get off => 'අක්‍රියයි';
  @override
  String get offline => 'නොබැඳි';
  @override
  String get on => 'සක්‍රියයි';
  @override
  String get online => 'සබැඳි';
  @override
  String get open => 'විවෘත කරන්න';
  @override
  String get queue => 'පෝලිම';
  @override
  String get quickSave => 'ස්වයංක්‍රීයව සුරකින්න';
  @override
  String get quickSaveFromFavorites => 'ප්‍රියතම උපාංගවල ගොනු ස්වයංක්‍රීයව සුරකින්න';
  @override
  String get renamed => 'නම වෙනස් කරන ලදි';
  @override
  String get reset => 'වෙනස්කම් අහෝසි කරන්න';
  @override
  String get restart => 'නැවත ආරම්භ කරන්න';
  @override
  String get settings => 'සැකසුම්';
  @override
  String get skipped => 'මග හරින ලදි';
  @override
  String get start => 'ආරම්භ කරන්න';
  @override
  String get stop => 'නවත්වන්න';
  @override
  String get save => 'සුරකින්න';
  @override
  String get unchanged => 'නොවෙනස්';
  @override
  String get unknown => 'නොදන්නා';
  @override
  String get noItemInClipboard => 'පසුරු පුවරුව හිස්ය.';
}

// Path: receiveTab
class _Translations$receiveTab$si extends Translations$receiveTab$en {
  _Translations$receiveTab$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ලබාගන්න';
  @override
  late final _Translations$receiveTab$infoBox$si infoBox = _Translations$receiveTab$infoBox$si._(_root);
  @override
  late final _Translations$receiveTab$quickSave$si quickSave = _Translations$receiveTab$quickSave$si._(_root);
  @override
  String get link => 'සබැඳිය හරහා ලබාගන්න';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$si extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'ප්‍රියතම උපාංග';
  @override
  String get other => 'වෙනත් උපාංග';
  @override
  String get missing => 'හමු නොවීය';
  @override
  String offlineGroup({required Object n}) => 'හමු නොවූ ප්‍රියතම උපාංග (${n})';
  @override
  String reconnectFailed({required Object n}) => 'උපාංග ${n}කට සම්බන්ධ විය නොහැකි විය';
  @override
  String get reconnect => 'යළි සම්බන්ධ වන්න';
  @override
  String get refresh => 'හමු නොවූ ප්‍රියතම උපාංග යළි සොයන්න';
  @override
  String get remembered => 'යළි සම්බන්ධ වූ විට මෙම උපාංගය ස්වයංක්‍රීයව තේරේ.';
  @override
  String get connect => 'සම්බන්ධ වන්න';
  @override
  String get save => 'ප්‍රියතම වෙතත් එක් කරන්න';
  @override
  String get update => 'ලිපිනය යාවත්කාලීන කර තෝරන්න';
  @override
  String get removeFavorite => 'ප්‍රියතම ලැයිස්තුවෙන් ඉවත් කරන්න';
  @override
  String get ipRequired => 'IP ලිපිනය ඇතුළත් කරන්න.';
  @override
  String get sticky => 'යළි සම්බන්ධ වන විට උපාංගයේ අනන්‍යතාව පරීක්ෂා කෙරේ. ලිපිනය වෙනස් කළත් ප්‍රියතම ලැයිස්තුවේ ඇති උපාංගය වෙනස් නොවේ.';
  @override
  String get fullAddress => 'සම්පූර්ණ IP ලිපිනය ඇතුළත් කරන්න';
  @override
  String get shortAddress => 'IP ලිපිනයේ අවසන් කොටස පමණක් ඇතුළත් කරන්න';
  @override
  String get editAddress => 'ලිපිනය වෙනස් කරන්න';
  @override
  String get saveAndSelect => 'ප්‍රියතම වෙත එක් කර තෝරන්න';
  @override
  String get check => 'උපාංගය පරීක්ෂා කරන්න';
  @override
  String get checkHint => 'ප්‍රියතම වෙත එක් කිරීමට පෙර උපාංගයේ නම සහ ලිපිනය පරීක්ෂා කරන්න.';
  @override
  String get updateHint => 'මෙම උපාංගය දැනටමත් ප්‍රියතම ලැයිස්තුවේ ඇත. ලිපිනය යාවත්කාලීන කළත් අන්වර්ථ නාමය වෙනස් නොවේ.';
}

// Path: sendTab
class _Translations$sendTab$si extends Translations$sendTab$en {
  _Translations$sendTab$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'මෙම අයිතම එක් කිරීමට ඉඩ මදි. උපාංගයේ ඉඩ නිදහස් කර නැවත උත්සාහ කරන්න.';
  @override
  String get readFailed => 'තෝරාගත් අයිතම කියවිය නොහැකි විය. ඒවා තවමත් තිබේ දැයි බලා නැවත තෝරන්න.';
  @override
  String get mediaFailed => 'ඡායාරූප එකතුව විවෘත කළ නොහැකි විය. නැවත උත්සාහ කරන්න හෝ ගොනුවක් තෝරන්න.';
  @override
  late final _Translations$sendTab$mobile$si mobile = _Translations$sendTab$mobile$si._(_root);
  @override
  String get ready => 'ලබාගැනීමට සූදානම්';
  @override
  String get startingReceiver => 'ලබාගැනීම අරඹමින්';
  @override
  String get replaceContent => 'තේරීම වෙනස් කරන්න';
  @override
  String get dropToReplace => 'දැනට තෝරා ඇති දේ වෙනුවට මෙතැනට අතහරින්න';
  @override
  String get noDevices => 'අවට උපාංග නැත';
  @override
  String get chooseDevice => 'උපාංගයක් තෝරන්න';
  @override
  String get connectByIp => 'IP ලිපිනයෙන් සම්බන්ධ වන්න';
  @override
  String get preparingShare => 'බෙදාගත් අයිතම සූදානම් කරමින්';
  @override
  String get connecting => 'උපාංගයට සම්බන්ධ වෙමින්';
  @override
  String get scanning => 'අවට උපාංග සොයමින්…';
  @override
  String get discoveryHint => 'උපාංග දෙකේම Kaze විවෘත කර ඒවා එකම ජාලයට සම්බන්ධ කරන්න.';
  @override
  String sendTo({required Object device}) => '${device} වෙත යවන්න';
  @override
  String get ipSuffix => 'IP ලිපිනයේ අවසන් කොටස';
  @override
  String get dropHere => 'ගොනු හෝ ෆෝල්ඩර මෙතැනට අතහරින්න';
  @override
  String get selectFiles => 'ගොනු තෝරන්න';
  @override
  String get receiveHere => 'ඊළඟ ගොනු කාණ්ඩය මෙතැනට ලබාගන්න';
  @override
  String get currentBatch => 'අවසන් වරට ලැබුණු දේ';
  @override
  String get nextBatch => 'ඊළඟ ගොනු කාණ්ඩය සුරකින තැන';
  @override
  String get restoreFolder => 'පෙරනිමි ෆෝල්ඩරය භාවිත කරන්න';
  @override
  String get invalidFolder => 'ඊළඟ හුවමාරුව සඳහා දැනට පවතින එක් ෆෝල්ඩරයක් තෝරන්න.';
  @override
  String get shareFailed => 'බෙදාගත් ගොනු කිහිපයක් විවෘත කළ නොහැකි විය. Kaze තුළ ඒවා නැවත තෝරන්න.';
  @override
  String get pickerFailed => 'පද්ධතියේ ගොනු තේරීම් කවුළුව විවෘත කළ නොහැකි විය. ගොනු කළමනාකරු වෙතින් Kaze වෙත ගොනු බෙදාගෙන බලන්න.';
  @override
  String get unreadableSelection => 'තෝරාගත් ගොනු කිහිපයක් කියවිය නොහැකි විය. ඒවා නැවත තෝරන්න.';
  @override
  String get cameraFailed => 'ඡායාරූපය ගත නොහැකි විය. නැවත උත්සාහ කරන්න හෝ ඇල්බමයකින් තෝරන්න.';
  @override
  String get transfers => 'හුවමාරු';
  @override
  String get chooseContent => 'යැවිය යුතු දේ තෝරන්න';
  @override
  String get transfer => 'හුවමාරුව';
  @override
  String get attribution => 'LocalSend මත පදනම් වූ Kaze ස්වාධීනව නඩත්තු කරන්නේ Cedarflake විසිනි.';
  @override
  String get title => 'යවන්න';
  @override
  late final _Translations$sendTab$selection$si selection = _Translations$sendTab$selection$si._(_root);
  @override
  late final _Translations$sendTab$picker$si picker = _Translations$sendTab$picker$si._(_root);
  @override
  String get shareIntentInfo => 'පහසුවෙන් ගොනු තේරීමට දුරකථනයේ “බෙදාගන්න” විකල්පය ද භාවිත කළ හැක.';
  @override
  String get nearbyDevices => 'අවට උපාංග';
  @override
  String get thisDevice => 'මෙම උපාංගය';
  @override
  String get scan => 'උපාංග සොයන්න';
  @override
  String get manualSending => 'ලිපිනය ඇතුළත් කර යවන්න';
  @override
  String get sendMode => 'යැවීමේ ක්‍රමය';
  @override
  late final _Translations$sendTab$sendModes$si sendModes = _Translations$sendTab$sendModes$si._(_root);
  @override
  String get sendModeHelp => 'පැහැදිලි කිරීම';
  @override
  String get help => 'උපාංග දෙකම එකම ජාලයේ දැයි බලන්න.';
  @override
  String get placeItems => 'බෙදාගැනීමට අයිතම මෙතැනට අතහරින්න.';
}

// Path: settingsTab
class _Translations$settingsTab$si extends Translations$settingsTab$en {
  _Translations$settingsTab$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සැකසුම්';
  @override
  late final _Translations$settingsTab$general$si general = _Translations$settingsTab$general$si._(_root);
  @override
  late final _Translations$settingsTab$receive$si receive = _Translations$settingsTab$receive$si._(_root);
  @override
  late final _Translations$settingsTab$send$si send = _Translations$settingsTab$send$si._(_root);
  @override
  late final _Translations$settingsTab$network$si network = _Translations$settingsTab$network$si._(_root);
  @override
  late final _Translations$settingsTab$other$si other = _Translations$settingsTab$other$si._(_root);
  @override
  String get advancedSettings => 'උසස් සැකසුම්';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$si extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ගැටලු විසඳන්න';
  @override
  String get subTitle => 'උපාංග දෙකේම මෙම සැකසුම් සසඳන්න.';
  @override
  String get solution => 'විසඳුම:';
  @override
  String get fixButton => 'එන සම්බන්ධතාවලට ඉඩ දෙන්න';
  @override
  late final _Translations$troubleshootPage$firewall$si firewall = _Translations$troubleshootPage$firewall$si._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$si noDiscovery = _Translations$troubleshootPage$noDiscovery$si._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$si noConnection = _Translations$troubleshootPage$noConnection$si._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$si extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ජාල අතුරුමුහුණත්';
  @override
  String get info => 'පෙරනිමියෙන් Kaze පවතින සියලු ජාල භාවිත කරයි. ඉවත් කළ යුතු ජාල තෝරා වෙනස්කම් යෙදීමට ගොනු ලබාගැනීමේ සේවාව නැවත අරඹන්න.';
  @override
  String get preview => 'පෙනෙන අයුරු';
  @override
  String get whitelist => 'අවසර ලත් ලැයිස්තුව';
  @override
  String get blacklist => 'අවහිර කළ ලැයිස්තුව';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$si extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'කොටසක් සම්පූර්ණයි';
  @override
  String get timedOut => 'කාලය අවසන්';
  @override
  String get declined => 'ප්‍රතික්ෂේප කළා';
  @override
  String get withdrawn => 'ඉල්ලා අස් කරගත්තා';
  @override
  String get canceled => 'අවලංගු කළා';
  @override
  String get failed => 'අසාර්ථකයි';
  @override
  String get clipboardFile => 'පසුරු පුවරුවේ ගොනුව';
  @override
  String get clipboardExpired => 'පසුරු පුවරුවේ ගොනුව කල් ඉකුත් වී ඇත';
  @override
  String get earlier => 'පෙර වාර්තා';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    n,
    one: 'අයිතම ${n}ක්',
    other: 'අයිතම ${n}ක්',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    n,
    one: 'හුවමාරු ${n}ක්',
    other: 'හුවමාරු ${n}ක්',
  );
  @override
  String get title => 'ඉතිහාසය';
  @override
  String get openFolder => 'ෆෝල්ඩරය විවෘත කරන්න';
  @override
  String get deleteHistory => 'ඉතිහාසය මකන්න';
  @override
  String get empty => 'තවම හුවමාරු නැත';
  @override
  String get hint => 'යැවූ සහ ලැබුණු ගොනු හා පණිවිඩ මෙහි පෙනෙනු ඇත.';
  @override
  String get disabledHint => 'නව හුවමාරු පිළිබඳ වාර්තා තබාගැනීමට සැකසුම් තුළ “ඉතිහාසයට සුරකින්න” සක්‍රිය කරන්න.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$si entryActions = _Translations$receiveHistoryPage$entryActions$si._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$si extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'යෙදුම් (APK)';
  @override
  String get excludeSystemApps => 'පද්ධති යෙදුම් බැහැර කරන්න';
  @override
  String get excludeAppsWithoutLaunchIntent => 'ආරම්භ කළ නොහැකි යෙදුම් බැහැර කරන්න';
  @override
  String get filters => 'යෙදුම් පෙරන්න';
  @override
  String get noResults => 'ගැළපෙන යෙදුම් නැත';
  @override
  String get loadFailed => 'යෙදුම් පූරණය කළ නොහැකි විය';
  @override
  String apps({required Object n}) => 'යෙදුම් ${n}ක්';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$si extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'පසුරු පුවරුව සමමුහුර්ත කරන්න';
  @override
  String get clipboardSyncHint =>
      'උපාංග දෙකේම සමමුහුර්ත කිරීම සක්‍රිය විට පසුරු පුවරුවෙන් යවන දේ අනෙක් උපාංගයේ පසුරු පුවරුවේ අන්තර්ගතය වෙනුවට යෙදේ. ගොනු පැය 24ක් Kaze තුළ පවතී.';
  @override
  String get clipboardNotSaved => 'මෙම සැකසුම සුරැකිය නොහැකි විය. සමමුහුර්ත කිරීම අක්‍රියයි.';
  @override
  String get clipboardRevokePending => 'දැනට සමමුහුර්ත කිරීම අක්‍රියයි. Kaze නැවත ඇරඹීමට පෙර සැකසුම නැවත සුරැකීමට උත්සාහ කරන්න.';
  @override
  String get clipboardUnavailable => 'සම්බන්ධතාව සංකේතනය කර අනන්‍යතාව තහවුරු කර තිබිය යුතුය.';
  @override
  String get title => 'උපාංග විස්තර';
  @override
  String get nickname => 'අන්වර්ථ නාමය';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'මෙම උපාංගයේ පමණක් පෙනේ. උපාංගයේ නම භාවිත කිරීමට හිස්ව තබන්න.';
  @override
  String get favorite => 'ප්‍රියතම';
  @override
  String get verify => 'උපාංගයේ අනන්‍යතාව තහවුරු කරන්න';
  @override
  String get verifyHint => 'උපාංග දෙකේ අයිකන හෝ ඇඟිලි සලකුණු එක සමාන දැයි බලන්න.';
  @override
  late final _Translations$deviceDetailsPage$info$si info = _Translations$deviceDetailsPage$info$si._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$si channels = _Translations$deviceDetailsPage$channels$si._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$si logs = _Translations$deviceDetailsPage$logs$si._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$si extends Translations$verifyPage$en {
  _Translations$verifyPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සත්‍යාපනය';
  @override
  String get icons => 'අයිකන';
  @override
  String get text => 'පෙළ';
  @override
  String get question => 'අනෙක් උපාංගයේද සමානව පෙනේද?';
}

// Path: receivePage
class _Translations$receivePage$si extends Translations$receivePage$en {
  _Translations$receivePage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'ලැබුණු බව තහවුරු කළ නොහැකි විය. ගොනු ලබාගැනීමේ සේවාව නැවත අරඹා යළි උත්සාහ කරන ලෙස යවන්නාට කියන්න.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    n,
    one: 'ඔබට ගොනු ${n}ක් එවීමට කැමතියි',
    other: 'ඔබට ගොනු ${n}ක් එවීමට කැමතියි',
  );
  @override
  String get subTitleMessage => 'ඔබට පණිවිඩයක් එවා ඇත:';
  @override
  String get subTitleLink => 'ඔබට සබැඳියක් එවා ඇත:';
  @override
  String get canceled => 'යවන්නා ඉල්ලීම අවලංගු කර ඇත.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$si extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'ලබා නොගනී';
  @override
  String selected({required Object total, required Object selected}) => '${total}කින් ${selected}ක් තෝරා ඇත';
  @override
  String get title => 'ලබාගැනීමේ විකල්ප';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'යෙදුමේ ෆෝල්ඩරය';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'ෆෝල්ඩර ඇතුළත් නිසා ස්වයංක්‍රීයව අක්‍රිය විය.';
}

// Path: sendPage
class _Translations$sendPage$si extends Translations$sendPage$en {
  _Translations$sendPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'පිරික්සුම් එකතුව ගණනය කරමින් (${curr} / ${n})';
  @override
  String get waiting => 'ලබන්නාගේ ප්‍රතිචාරය බලාපොරොත්තුවෙන්';
  @override
  String get rejected => 'ලැබුම්කරු ඉල්ලීම ප්‍රතික්ෂේප කර ඇත.';
  @override
  String get tooManyAttempts => 'PIN අංකය බොහෝ වාරයක් ඇතුළත් කර ඇත';
  @override
  String get busy => 'ලබන්නා වෙනත් ඉල්ලීමක් සමඟ කාර්යබහුලයි.';
}

// Path: progressPage
class _Translations$progressPage$si extends Translations$progressPage$en {
  _Translations$progressPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ගොනු ලැබුණි';
  @override
  String get sent => 'ගොනු යැවිණි';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    n,
    one: 'ගොනු ${n}ක්',
    other: 'ගොනු ${n}ක්',
  );
  @override
  String get retry => 'නැවත උත්සාහ කරන්න';
  @override
  String get titleSending => 'ගොනු යවමින්';
  @override
  String get titleReceiving => 'ගොනු ලබා ගනිමින්';
  @override
  String get savedToGallery => 'ඡායාරූප අතර සුරැකිණි';
  @override
  late final _Translations$progressPage$total$si total = _Translations$progressPage$total$si._(_root);
  @override
  late final _Translations$progressPage$remainingTime$si remainingTime = _Translations$progressPage$remainingTime$si._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$si extends Translations$webSharePage$en {
  _Translations$webSharePage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සබැඳියෙන් බෙදාගන්න';
  @override
  String get loading => 'බාගැනීමේ සබැඳිය සූදානම් කරමින්';
  @override
  String get stopping => 'සබැඳියෙන් බෙදාගැනීම නවත්වමින්';
  @override
  String get error => 'බාගැනීමේ සබැඳිය සූදානම් කළ නොහැකි විය';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    n,
    one: 'මෙම සබැඳිය බ්‍රවුසරයෙන් විවෘත කරන්න',
    other: 'මෙම සබැඳිවලින් එකක් බ්‍රවුසරයෙන් විවෘත කරන්න',
  );
  @override
  String get requests => 'ඉල්ලීම්';
  @override
  String get noRequests => 'තවමත් කිසිදු ඉල්ලීමක් නැත.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'ඉල්ලීම් ස්වයංක්‍රීයව පිළිගන්න';
  @override
  String get requirePin => 'PIN අවශ්‍යයි';
  @override
  String pinHint({required Object pin}) => 'PIN අංකය “${pin}” යි';
  @override
  String get encryptionHint => 'Kaze තමන්ම අත්සන් කළ සහතිකයක් භාවිත කරයි. බ්‍රවුසරය එය තහවුරු කරන ලෙස ඔබෙන් ඉල්ලා සිටිය හැක.';
  @override
  String pendingRequests({required Object n}) => 'පිළිතුරු අපේක්ෂිත ඉල්ලීම්: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$si extends Translations$webReceivePage$en {
  _Translations$webReceivePage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සබැඳිය හරහා ලබාගන්න';
}

// Path: aboutPage
class _Translations$aboutPage$si extends Translations$aboutPage$en {
  _Translations$aboutPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze පිළිබඳව';
  @override
  List<String> get description => [
    'Kaze මඟින් එකම ප්‍රාදේශීය ජාලයේ ඇති උපාංග අතර ගොනු, ෆෝල්ඩර සහ පෙළ යැවිය හැක. ගිණුමක් හෝ අන්තර්ජාල සම්බන්ධතාවක් අවශ්‍ය නැත.',
  ];
  @override
  String get author => 'කර්තෘ';
  @override
  String get contributors => 'සහය දැක්වූවන්';
  @override
  String get packagers => 'පැකේජ සකස් කළ අය';
  @override
  String get translators => 'පරිවර්තකයන්';
  @override
  String get licenses => 'විවෘත මූලාශ්‍ර බලපත්‍ර';
  @override
  String get diagnostics => 'දෝෂ හඳුනාගැනීම';
  @override
  String get project => 'GitHub හි Kaze';
  @override
  String get credits => 'LocalSend වෙත ස්තුතිය';
}

// Path: donationPage
class _Translations$donationPage$si extends Translations$donationPage$en {
  _Translations$donationPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ආධාර කරන්න';
  @override
  String get info => 'LocalSend නොමිලේ ලැබෙන, දැන්වීම් රහිත විවෘත මූලාශ්‍ර යෙදුමකි. ඔබ එයට කැමති නම් පරිත්‍යාගයක් කර එහි සංවර්ධනයට සහාය විය හැක.';
  @override
  String donate({required Object amount}) => '${amount}ක් පරිත්‍යාග කරන්න';
  @override
  String get thanks => 'ඔබට බොහොම ස්තූතියි!';
  @override
  String get restore => 'මිලදී ගැනීම නැවත පිහිටුවන්න';
}

// Path: diagnostics
class _Translations$diagnostics$si extends Translations$diagnostics$en {
  _Translations$diagnostics$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'නිදොස්කරණ ප්‍රකාරය';
  @override
  String get portableMode => 'අතේ ගෙන යා හැකි ප්‍රකාරය';
  @override
  String get executable => 'ක්‍රමලේඛ ගොනු මාර්ගය';
  @override
  String get workingDirectory => 'වැඩ කරන ෆෝල්ඩරය';
  @override
  String get settingsPath => 'සැකසුම් ගොනුව';
  @override
  String get arguments => 'ආරම්භක විස්තාරක';
  @override
  String get discovery => 'උපාංග සෙවීම';
  @override
  String get httpLogs => 'HTTP ලොග්';
  @override
  String get copyLogs => 'සියලු ලොග් පිටපත් කරන්න';
  @override
  String get clearLogs => 'ලොග් මකන්න';
  @override
  String get clearSettings => 'සැකසුම් මකන්න';
  @override
  String get clearWarning => 'ඔබේ සැකසුම්, ප්‍රියතම උපාංග, ඉතිහාසය සහ උපාංග අනන්‍යතාව මැකෙනු ඇත. ඉන්පසු Kaze යළි අරඹන්න.';
  @override
  String get resetIdentity => 'උපාංග අනන්‍යතාව යළි සකසන්න';
  @override
  String get resetWarning => 'Kaze මෙම උපාංගයට නව අනන්‍යතාවක් සාදනු ඇත. වෙනත් උපාංගවල එය නැවත තහවුරු කළ යුතුය.';
  @override
  String get fingerprint => 'සහතිකයේ ඇඟිලි සලකුණ (SHA-256)';
  @override
  String get certificate => 'සහතිකය';
  @override
  String get publicKey => 'පොදු යතුර';
}

// Path: changelogPage
class _Translations$changelogPage$si extends Translations$changelogPage$en {
  _Translations$changelogPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'වෙනස්කම් ලැයිස්තුව ලබාගත නොහැකි විය.';
  @override
  String get translation => 'පරිවර්තනය';
  @override
  String get mobile => 'ජංගම';
  @override
  String get desktop => 'ඩෙස්ක්ටොප්';
  @override
  String get breaking => 'පෙර අනුවාදයට නොගැළපෙන වෙනසක්';
  @override
  String get other => 'වෙනත් වෙනස්කම්';
  @override
  String get fixes => 'දෝෂ නිවැරදි කිරීම්';
  @override
  String get performance => 'කාර්ය සාධනය';
  @override
  String get security => 'ආරක්ෂාව';
  @override
  String get features => 'නව විශේෂාංග';
  @override
  String get title => 'වෙනස්කම් ලැයිස්තුව';
  @override
  String get preview => 'Kaze පෙරදසුන';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'ඊළඟ ගොනු කාණ්ඩය ලබාගැනීමට ගොනු ගවේෂකයෙන් ෆෝල්ඩරයක් තෝරන්න.',
      'Android යෙදුමකින් බෙදාගන්න හෝ Kaze තුළ ගොනු තෝරා උපාංග කිහිපයකට යවන්න.',
      'මූලාශ්‍රය සහ ගමනාන්තය දෙකම සහාය දක්වන්නේ නම් Kaze ගොනුව අවසන් වරට වෙනස් කළ මුල් වේලාව තබාගනී.',
    ],
    '0.1.0-beta.1': [
      'ප්‍රියතම උපාංග නොබැඳි විටත් ලැයිස්තුවේ පෙන්වයි. Kaze ගොනු යවන්නේ ඔබ තෝරාගත් උපාංග අතරින් සබැඳි උපාංගවලට පමණි.',
      'IP ලිපිනයෙන් සම්බන්ධ වන විට තරු ලකුණ තට්ටු කර උපාංගයේ විස්තර පරීක්ෂා කර එය ප්‍රියතමයන්ට එක් කරන්න.',
      'දුරකථනයේ හෝ ටැබ්ලටයේ ලබන්නාගේ නම අසල ඊතලය තට්ටු කර උපාංගය වෙනස් කළ හැකියි. ගොනු නැවත තේරීමට අවශ්‍ය නැත.',
      'බෙදාගත් ගොනු කිහිපයක් විවෘත කළ නොහැකි නම් Kaze ඔබට දැනුම් දෙයි. ඉතිරි ගොනු තවමත් යැවිය හැකියි.',
    ],
    '0.1.0-alpha.8': [
      'දුරකථනයේ ජාල විස්තර බැලීමට හෝ ලබාගැනීම සක්‍රිය හෝ අක්‍රිය කිරීමට ඉහළ ඇති උපාංග අයිකනයට තට්ටු කරන්න.',
      'සෑම උපාංගයකම අනෙක් උපාංගයේ විස්තර විවෘත කර “පසුරු පුවරුව සමමුහුර්ත කරන්න” සක්‍රිය කරන්න. පසුරු පුවරුවෙන් පෙළ හෝ සහාය දක්වන ගොනු යවා අනෙක් උපාංගයේ අලවන්න. පිටපත් කිරීමෙන් පමණක් කිසිවක් යැවෙන්නේ නැත.',
      'Windows හි ලබාගැනීමේ මෙනුවෙන් ඊළඟ ගොනු කාණ්ඩය සඳහා තෝරා ඇති ෆෝල්ඩරය බලන්න හෝ තේරීම අවලංගු කරන්න. පෙරනිමි ෆෝල්ඩරය වෙනස් නොවේ.',
      'ලැබුණු ගොනු බැලීමට ඉතිහාසයේ හුවමාරුවක් විවෘත කරන්න. හුවමාරුව අවලංගු වුවත් කොටසක් පමණක් ලැබුණත් විස්තර පෙනේ.',
      'හුවමාරුවක් අසාර්ථක වූ විට සිදු වූ දේ සහ ඊළඟට කළ හැකි දේ Kaze දැන් පැහැදිලි කරයි.',
      'ටර්මිනලයෙන් ගොනු, ෆෝල්ඩර සහ පෙළ යැවීමට Windows, macOS හෝ Linux සඳහා වෙනම ඇති Kaze CLI බාගන්න.',
    ],
    '0.1.0-alpha.7': [
      'එක් තීරුවක් පෙන්වන ටැබ්ලට්වල උපාංග ලැයිස්තුවට ඉහළින් ගොනු සහ මාධ්‍ය තෝරන්න. අවට උපාංග සම්බන්ධ වන විට පහළින් පෙනේ.',
      'තීරු දෙකක පිරිසැලසුමේ උපාංගයක් තේරීමට එහි පේළියට තට්ටු කරන්න. ප්‍රියතම ලැයිස්තුව වෙනස් කිරීමට තරුවත් විස්තර බැලීමට තොරතුරු බොත්තමත් භාවිත කරන්න.',
      'තීරු දෙකක් පෙන්වන ටැබ්ලටයක උපාංගයක් තේරීමට පෙර “යවන්න” තට්ටු කළ විට ලබන්නන්ගේ ලැයිස්තුව විවෘත වේ. උපාංග එකක් හෝ කිහිපයක් තෝරන්න. ලැයිස්තුව වැසුවත් කෙටුම්පත ඉතිරි වේ.',
      'ප්‍රියතම ලැයිස්තුව විවෘතව තිබුණත් ටැබ්ලටය කරකවන විට තෝරාගත් ගොනු සහ ලබන්නන් එලෙසම පවතී.',
    ],
    '0.1.0-alpha.6': [
      'පරිගණකයේ උපාංග එකක් හෝ කිහිපයක් තේරීමට “යවන්න” ක්ලික් කරන්න. දැනටමත් උපාංග තෝරා ඇත්නම් හුවමාරුව වහාම ඇරඹේ. Kaze ඊළඟ වතාවටත් තේරීම මතක තබාගනී.',
      'පරිගණකයේ උපාංගයක් තේරීමට එහි පේළිය ක්ලික් කරන්න. තරුව සහ තොරතුරු බොත්තම මඟින් තේරීම වෙනස් නොකර ප්‍රියතම ලැයිස්තුව සකස් කිරීමට හෝ විස්තර බැලීමට හැක.',
      'උපාංග විස්තර, ඉතිහාසය සහ සැකසුම් අතර මාරු වන විට දැන් එකම සජීවීකරණය යෙදෙන අතර චලනය අඩු කිරීමේ සැකසුමත් අනුගමනය කරයි.',
      'හුවමාරුවේදී එක් එක් ගොනුවේ ප්‍රගතිය බලන්න. ප්‍රතිඵල වැසූ විට නොයැවූ දේ තෝරාගත් ලෙසම පවතී.',
      'ගොනු බැලීමට ඉතිහාසයෙන් හුවමාරුවක් විවෘත කරන්න. කාණ්ඩ අංකයක් නැති පැරණි වාර්තා වෙනම පෙනේ.',
      'Android හි ලැබුණු ගොනු පද්ධතියේ බාගැනීම් ෆෝල්ඩරයට සුරකින්න. ගැලරියෙන් බෙදාගත් ඡායාරූප අවසන් වරට වෙනස් කළ වේලාව තිබේ නම් එය තබාගනී.',
      'බෙදාගත් සබැඳියෙන් තෝරාගත් ගොනු හෝ මුළු කාණ්ඩයම ZIP ගොනුවක් ලෙස බාගන්න.',
      'කුඩා යාවත්කාලීනයක් බාගැනීමට උපාංගයට ගැළපෙන Android APK තෝරන්න.',
    ],
    '0.1.0-alpha.5': [
      'පරිගණකයේත් දුරකථනයේත් ඉරි ලේනාගේ අයිකනය බලන්න.',
      'ආලෝකමත් හෝ අඳුරු තේමාවෙන් අලුත් චෙස්නට් වර්ණ අත්හදා බලන්න. පද්ධති හෝ අභිරුචි වර්ණ වෙනුවට සැකසුම් → වර්ණය යටතේ Kaze තෝරන්න.',
      'Android හි තේමාවට ගැළපෙන අයිකන, ඉක්මන් සැකසුම් සහ හුවමාරු දැනුම්දීම්වලත් ඉරි ලේනා පෙනේ.',
      'macOS හි හුවමාරුවක් වසන විට හෝ අලුත් එකක් අරඹන විට Dock අයිකනයෙන් පෙර ප්‍රතිඵලය ඉවත් වේ.',
    ],
    '0.1.0-alpha.4': [
      'දුරකථනය තිරස් අතට තැබූ විට ගොනු සහ අවට උපාංග දෙපස පෙනේ. ගොනු ලැයිස්තුව පහළට ගෙන ගියත් යැවීමේ බොත්තම පෙනේ.',
      'ටැබ්ලටය කරකැවූ විට හෝ බෙදූ තිරයේ ප්‍රමාණය වෙනස් කළ විට තෝරාගත් ගොනු සහ උපාංග එලෙසම පවතී. පළල් කවුළුවල තීරු දෙකක් පෙනේ.',
      'කුඩා පෙරදසුන් පසුබිමේ පූරණය වන අතරතුර Android වෙතින් බෙදාගත් ඡායාරූප බලන්න.',
      'බෙදාගැනීමේ පුවරුව වසන විට වෙනත් උපාංගයක් හෝ හිස් Kaze තිරයක් ක්ෂණිකව පෙන්වීම නතර කර ඇත.',
      'ලැබෙන ගොනු පරීක්ෂා කරන විට දිගු නම් ද එක පේළියක පෙනේ.',
    ],
    '0.1.0-alpha.3': [
      'හුවමාරු පිටුවේ ප්‍රගතිය බලන්න. උපාංග පේළියෙන් ගොනු සුරකින ෆෝල්ඩරය විවෘත කරන්න.',
      'එම පිටුවේදීම ලැබෙන ගොනු, පණිවිඩ සහ සබැඳි බලන්න. අවසන් වූ පසු පෙර තේරීමට ආපසු යන්න.',
      'වෙනත් Android යෙදුමකින් බෙදාගැනීමේදී එම යෙදුම Kaze පුවරුව පිටුපස පෙනේ.',
      'ගොනු ගවේෂකයේ **යවන්න** මෙනුවෙන් Kaze සොයන්න.',
    ],
    '0.1.0-alpha.2': [
      'පරිගණක කවුළුවේ ප්‍රමාණය වෙනස් කළත් විශාල කළත් යළි මුල් ප්‍රමාණයට ගෙන ආවත් අවට උපාංග සහ තෝරාගත් ගොනු දෙපස පෙනේ.',
      'සැකසුම් තුළ **කවුළුවේ ප්‍රමාණය සහ පිහිටීම මතක තබාගන්න** සක්‍රිය කරන්න. Kaze නැවත විවෘත වන විට කවුළුව අවසන් වරට තිබූ සාමාන්‍ය ප්‍රමාණයෙන් දිස් වේ.',
    ],
    '0.1.0-alpha.1': [
      'පරිගණකයෙන් ගොනු යවන්න හෝ ඊළඟට ලැබෙන ගොනු සඳහා ෆෝල්ඩරයක් තෝරන්න.',
      'දුරකථනයේ යෙදුමකින් බෙදාගෙන තේරීම පරීක්ෂා කර උපාංග එකක් හෝ කිහිපයක් තෝරන්න.',
      'මූලාශ්‍රය සහ ගමනාන්තය දෙකම සහාය දක්වන්නේ නම් ගොනුව අවසන් වරට වෙනස් කළ මුල් වේලාව තබාගනී.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$si extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} හි අලුත් දේ';
  @override
  late final _Translations$whatsNewPage$changes$si changes = _Translations$whatsNewPage$changes$si._(_root);
}

// Path: dialogs
class _Translations$dialogs$si extends Translations$dialogs$en {
  _Translations$dialogs$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$si addFile = _Translations$dialogs$addFile$si._(_root);
  @override
  late final _Translations$dialogs$openFile$si openFile = _Translations$dialogs$openFile$si._(_root);
  @override
  late final _Translations$dialogs$addressInput$si addressInput = _Translations$dialogs$addressInput$si._(_root);
  @override
  late final _Translations$dialogs$cancelSession$si cancelSession = _Translations$dialogs$cancelSession$si._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$si cannotOpenFile = _Translations$dialogs$cannotOpenFile$si._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$si encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$si._(_root);
  @override
  late final _Translations$dialogs$errorDialog$si errorDialog = _Translations$dialogs$errorDialog$si._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$si favoriteDialog = _Translations$dialogs$favoriteDialog$si._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$si favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$si._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$si favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$si._(_root);
  @override
  late final _Translations$dialogs$fileInfo$si fileInfo = _Translations$dialogs$fileInfo$si._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$si fileNameInput = _Translations$dialogs$fileNameInput$si._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$si historyClearDialog = _Translations$dialogs$historyClearDialog$si._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$si localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$si._(_root);
  @override
  late final _Translations$dialogs$messageInput$si messageInput = _Translations$dialogs$messageInput$si._(_root);
  @override
  late final _Translations$dialogs$noFiles$si noFiles = _Translations$dialogs$noFiles$si._(_root);
  @override
  late final _Translations$dialogs$noPermission$si noPermission = _Translations$dialogs$noPermission$si._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$si notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$si._(_root);
  @override
  late final _Translations$dialogs$qr$si qr = _Translations$dialogs$qr$si._(_root);
  @override
  late final _Translations$dialogs$quickActions$si quickActions = _Translations$dialogs$quickActions$si._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$si quickSaveNotice = _Translations$dialogs$quickSaveNotice$si._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$si quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$si._(_root);
  @override
  late final _Translations$dialogs$pin$si pin = _Translations$dialogs$pin$si._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$si sendModeHelp = _Translations$dialogs$sendModeHelp$si._(_root);
  @override
  late final _Translations$dialogs$zoom$si zoom = _Translations$dialogs$zoom$si._(_root);
}

// Path: sanitization
class _Translations$sanitization$si extends Translations$sanitization$en {
  _Translations$sanitization$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ගොනුවේ නම හිස් විය නොහැක';
  @override
  String get invalid => 'ගොනු නාමයේ වලංගු නොවන අක්ෂර අඩංගු වේ';
}

// Path: tray
class _Translations$tray$si extends Translations$tray$en {
  _Translations$tray$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze වෙතින් පිටවන්න';
  @override
  String get closeWindows => 'පිටවන්න';
}

// Path: web
class _Translations$web$si extends Translations$web$en {
  _Translations$web$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN අංකය ඇතුළත් කරන්න';
  @override
  String get invalidPin => 'වලංගු නොවන PIN අංකයකි';
  @override
  String get tooManyAttempts => 'බොහෝ වාරයක් උත්සාහ කර ඇත';
  @override
  String get rejected => 'ප්‍රතික්ෂේප කරන ලදී';
  @override
  String get files => 'ගොනු';
  @override
  String get fileName => 'ගොනුවේ නම';
  @override
  String get size => 'ප්‍රමාණය';
}

// Path: assetPicker
class _Translations$assetPicker$si extends Translations$assetPicker$en {
  _Translations$assetPicker$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'තහවුරු කරන්න';
  @override
  String get cancel => 'අවලංගු කරන්න';
  @override
  String get edit => 'සංස්කරණය කරන්න';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'පූරණය කළ නොහැකි විය';
  @override
  String get original => 'මුල් පිටපත';
  @override
  String get preview => 'පෙරදසුන';
  @override
  String get select => 'තෝරන්න';
  @override
  String get emptyList => 'හිස් ලැයිස්තුව';
  @override
  String get unSupportedAssetType => 'සහය නොමැති ගොනු වර්ගයකි.';
  @override
  String get unableToAccessAll => 'උපාංගයේ ඇති සියලුම ගොනු වෙත පිවිසීමට නොහැක';
  @override
  String get viewingLimitedAssetsTip => 'යෙදුමට ප්‍රවේශ විය හැකි ගොනු සහ ඇල්බම පමණක් පෙනේ.';
  @override
  String get changeAccessibleLimitedAssets => 'ප්‍රවේශ විය හැකි ගොනු වෙනස් කිරීමට තට්ටු කරන්න';
  @override
  String get accessAllTip =>
      'යෙදුමට ප්‍රවේශ විය හැක්කේ ගොනු කිහිපයකට පමණි. පද්ධති සැකසුම්වලින් උපාංගයේ සියලුම මාධ්‍ය වෙත ප්‍රවේශ වීමට යෙදුමට අවසර දෙන්න.';
  @override
  String get goToSystemSettings => 'පද්ධති සැකසුම් වෙත යන්න';
  @override
  String get accessLimitedAssets => 'සීමිත ප්‍රවේශය සමඟ කරගෙන යන්න';
  @override
  String get accessiblePathName => 'ප්‍රවේශ කළ හැකි ගොනු';
  @override
  String get sTypeAudioLabel => 'හඬ';
  @override
  String get sTypeImageLabel => 'රූපය';
  @override
  String get sTypeVideoLabel => 'වීඩියෝ';
  @override
  String get sTypeOtherLabel => 'වෙනත් මාධ්‍ය';
  @override
  String get sActionPlayHint => 'වාදනය කරන්න';
  @override
  String get sActionPreviewHint => 'පෙරදසුන';
  @override
  String get sActionSelectHint => 'තෝරන්න';
  @override
  String get sActionSwitchPathLabel => 'මාර්ගය වෙනස් කරන්න';
  @override
  String get sActionUseCameraHint => 'කැමරාව භාවිතා කරන්න';
  @override
  String get sNameDurationLabel => 'කාලසීමාව';
  @override
  String get sUnitAssetCountLabel => 'ගණන';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$si extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'පෝට් අංකය:';
  @override
  String get alias => 'උපාංගයේ නම:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$si extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'හැම විටම අසන්න';
  @override
  String get favorites => 'ප්‍රියතම උපාංග පමණයි';
  @override
  String get on => 'සියලු උපාංග';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$si extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'අන්තර්ගතය තෝරන්න';
  @override
  String get contentHint => 'ගොනු, ෆෝල්ඩර, ඡායාරූප හෝ පෙළ';
  @override
  String get receiverOff => 'ලබාගැනීම අක්‍රියයි';
  @override
  String get stoppingReceiver => 'ලබාගැනීම නවත්වමින්';
  @override
  String get receiverInUse => 'හුවමාරු කිරීම සහ බෙදාගැනීම අවසන් වූ පසු මෙය වෙනස් කළ හැක.';
  @override
  String get receiverChanged => 'ලබාගැනීමේ තත්ත්වය වෙනස් වී ඇත. පරීක්ෂා කර නැවත උත්සාහ කරන්න.';
  @override
  String get receiverStopFailed => 'ලබාගැනීම නතර වූ බව තහවුරු කළ නොහැකි විය.';
  @override
  String selected({required Object n}) => '${n}ක් තෝරා ඇත';
  @override
  String get clear => 'හිස් කරන්න';
  @override
  String get cleared => 'තේරීම ඉවත් කළා';
  @override
  String get undo => 'අහෝසි කරන්න';
  @override
  String get newDevice => 'උපාංගයක් එක් කරන්න';
  @override
  String get to => 'ලබන්නා';
  @override
  String several({required Object n}) => 'උපාංග ${n}කට යවන්න';
  @override
  String get link => 'සබැඳිය';
  @override
  String get browse => 'ගොනු බලන්න';
  @override
  String get browseHint => 'පද්ධතියේ ගොනු තේරීම් කවුළුවෙන් ගොනු කිහිපයක් තෝරන්න';
  @override
  String get folder => 'ෆෝල්ඩරයක් තෝරන්න';
  @override
  String get folderHint => 'උප ෆෝල්ඩරවල ගොනුත් ඇතුළත් කරන්න';
  @override
  String get emptyFolder => 'මෙම ෆෝල්ඩරයේ යැවීමට ගොනු නැත.';
  @override
  String get receive => 'ගොනු ලබාගන්නද?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$si extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'යැවීමට සූදානම්';
  @override
  String get empty => 'තවම කිසිවක් තෝරා නැත';
  @override
  String pasteHint({required Object shortcut}) => 'ගොනු, රූප හෝ පෙළ ඇලවීමට ${shortcut} ඔබන්න';
  @override
  String get remove => 'තේරීමෙන් ඉවත් කරන්න';
  @override
  String get clear => 'තේරීම හිස් කරන්න';
  @override
  String get title => 'තේරීම';
  @override
  String files({required Object files}) => 'ගොනු ${files}ක් තෝරා ඇත';
  @override
  String size({required Object size}) => 'ප්‍රමාණය: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$si extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'කැමරාව';
  @override
  String get albums => 'ඇල්බම';
  @override
  String get images => 'රූප';
  @override
  String get audio => 'ශ්‍රව්‍ය';
  @override
  String get videos => 'වීඩියෝ';
  @override
  String get otherFiles => 'වෙනත් ගොනු';
  @override
  String get file => 'ගොනුව';
  @override
  String get folder => 'ෆෝල්ඩරය';
  @override
  String get media => 'මාධ්‍ය';
  @override
  String get text => 'පෙළ';
  @override
  String get app => 'යෙදුම';
  @override
  String get clipboard => 'පසුරු පුවරුව';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$si extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'එක් ලබන්නෙක්';
  @override
  String get multiple => 'ලබන්නන් කිහිප දෙනෙක්';
  @override
  String get link => 'සබැඳියෙන් බෙදාගන්න';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$si extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සාමාන්‍ය';
  @override
  String get brightness => 'තේමාව';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$si brightnessOptions = _Translations$settingsTab$general$brightnessOptions$si._(
    _root,
  );
  @override
  String get color => 'වර්ණය';
  @override
  late final _Translations$settingsTab$general$colorOptions$si colorOptions = _Translations$settingsTab$general$colorOptions$si._(_root);
  @override
  String get language => 'භාෂාව';
  @override
  late final _Translations$settingsTab$general$languageOptions$si languageOptions = _Translations$settingsTab$general$languageOptions$si._(_root);
  @override
  String get saveWindowPlacement => 'පිටවීමේදී කවුළුවේ පිහිටීම සුරකින්න';
  @override
  String get saveWindowPlacementWindows => 'කවුළුවේ ප්‍රමාණය සහ පිහිටීම මතක තබාගන්න';
  @override
  String get alwaysOnTop => 'සැමවිටම ඉහළින්';
  @override
  String get alwaysOnTopUnavailable => 'Wayland හි සහාය නොදක්වයි';
  @override
  String get minimizeToTray => 'වසන විට පද්ධති තැටියට හෝ මෙනු තීරුවට හකුළන්න';
  @override
  String get launchAtStartup => 'පිවිසුණු පසු ස්වයංක්‍රීයව අරඹන්න';
  @override
  String get launchMinimized => 'ස්වයංක්‍රීයව අරඹන විට කවුළුව සඟවන්න';
  @override
  String get showInContextMenu => 'ගොනු ගවේෂකයේ මෙනුවල Kaze පෙන්වන්න';
  @override
  String get contextMenuHint => 'ගොනු මත දකුණු ක්ලික් කර යවන්න → Kaze තෝරන්න. ෆෝල්ඩරයට ගොනු ලබාගැනීමට එහි හිස් තැනක දකුණු ක්ලික් කරන්න.';
  @override
  String get softwareRendering => 'මෘදුකාංග විදැහුම්කරණය';
  @override
  String get softwareRenderingDescription =>
      'කවුළුව හිස්ව පවතී නම්, දෝෂ සහිතව පෙනේ නම් හෝ ආරම්භයේදීම වැසේ නම් භාවිතා කරන්න. නැවත ආරම්භ කිරීමෙන් පසු ක්‍රියාත්මක වේ.';
  @override
  String get animations => 'සජීවීකරණ';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$si extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ලබාගන්න';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'ස්වයංක්‍රීය අවසන් කිරීම';
  @override
  String get destination => 'ගොනු සුරකින ෆෝල්ඩරය';
  @override
  String get downloads => 'බාගැනීම්';
  @override
  String get saveToGallery => 'මාධ්‍ය ගැලරියට සුරකින්න';
  @override
  String get saveToHistory => 'ඉතිහාසයට සුරකින්න';
  @override
  String get verifyChecksums => 'ගොනු ලැබෙන විට පිරික්සුම් එකතුව තහවුරු කරන්න';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$si extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'යවන්න';
  @override
  String get shareViaLinkAutoAccept => '“සබැඳියෙන් බෙදාගන්න” ක්‍රමයේ ඉල්ලීම් ස්වයංක්‍රීයව පිළිගන්න';
  @override
  String get createChecksums => 'ගොනු යවන විට පිරික්සුම් එකතු සාදන්න';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$si extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ජාලය';
  @override
  String get needRestart => 'වෙනස්කම් යෙදීමට ගොනු ලබාගැනීමේ සේවාව නැවත අරඹන්න';
  @override
  String get server => 'ගොනු ලබාගැනීමේ සේවාව';
  @override
  String get alias => 'උපාංගයේ නම';
  @override
  String get deviceType => 'උපාංග වර්ගය';
  @override
  late final _Translations$settingsTab$network$deviceTypes$si deviceTypes = _Translations$settingsTab$network$deviceTypes$si._(_root);
  @override
  String get deviceModel => 'උපාංගයේ ආකෘතිය';
  @override
  String get port => 'පෝට් අංකය';
  @override
  String get network => 'ජාලය';
  @override
  late final _Translations$settingsTab$network$networkOptions$si networkOptions = _Translations$settingsTab$network$networkOptions$si._(_root);
  @override
  String get discoveryTimeout => 'සෙවුම් කාල සීමාව (මිලිතත්පර)';
  @override
  String get invalidTimeout => 'මිලිතත්පර ගණන ශුන්‍යයට වඩා වැඩි පූර්ණ සංඛ්‍යාවක් ලෙස ඇතුළත් කරන්න.';
  @override
  String get useSystemName => 'පද්ධති නම භාවිතා කරන්න';
  @override
  String get generateRandomAlias => 'උපාංග නමක් සාදන්න';
  @override
  String portWarning({required Object defaultPort}) =>
      'වෙනත් පෝට් අංකයක් භාවිත කරන නිසා අනෙක් උපාංගවලට මෙම උපාංගය හමු නොවිය හැක. පෙරනිමි අංකය ${defaultPort} යි.';
  @override
  String get encryption => 'සංකේතනය';
  @override
  String get multicastGroup => 'බහු විකාශ ලිපිනය';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'වෙනත් බහු විකාශ ලිපිනයක් භාවිත කරන නිසා අනෙක් උපාංගවලට මෙම උපාංගය හමු නොවිය හැක. පෙරනිමි ලිපිනය ${defaultMulticast} යි.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$si extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'වෙනත්';
  @override
  String get support => 'LocalSend සඳහා සහය දක්වන්න';
  @override
  String get donate => 'ආධාර කරන්න';
  @override
  String get privacyPolicy => 'පුද්ගලික තොරතුරු ප්‍රතිපත්තිය';
  @override
  String get termsOfUse => 'භාවිතා කිරීමේ කොන්දේසි';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$si extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'මෙය සම්පූර්ණ කළ නොහැකි විය. ඔබගේ අවසර හෝ ෆයර්වෝල් සැකසුම් පරීක්ෂා කරන්න.';
  @override
  String confirm({required Object port}) =>
      'මෙම නීති මඟින් සියලු ජාල පැතිකඩවල පෝට් අංක ${port} වෙත එන TCP සහ UDP සම්බන්ධතාවලට ඉඩ ලැබේ. Windows පරිපාලක අවසර ඉල්ලනු ඇත.';
  @override
  String get preview => 'ෆයර්වෝල් විධාන බලන්න';
  @override
  String get symptom => 'යැවිය හැකි නමුත් ලබාගත නොහැක';
  @override
  String solution({required Object port}) => 'පෝට් අංක ${port} වෙත එන TCP සහ UDP සම්බන්ධතා පිළිගැනීමට ෆයර්වෝලය Kaze වෙත ඉඩ දේ දැයි බලන්න.';
  @override
  String get openFirewall => 'ෆයර්වෝල් සැකසුම් විවෘත කරන්න';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$si extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'උපාංගය සොයාගත නොහැක';
  @override
  String get solution =>
      'උපාංග දෙකම එකම ප්‍රාදේශීය ජාලයට සම්බන්ධ කරන්න. පෝට් අංකය, බහු විකාශ ලිපිනය සහ සංකේතන සැකසුම් සසඳන්න. උපාංග ලැයිස්තුවෙන් IP ලිපිනය හරහා ද සම්බන්ධ විය හැක.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$si extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'උපාංග දෙකෙන් එකකටවත් සම්බන්ධ විය නොහැක';
  @override
  String get solution =>
      'උපාංග දෙකේම ගොනු ලබාගැනීම සක්‍රිය දැයි බලන්න. සමහර ආගන්තුක ජාල උපාංග වෙන් කර තබයි. ඒවාට එකිනෙක සමඟ සන්නිවේදනය කළ හැකි ජාලයක් උත්සාහ කරන්න.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$si extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'ගොනුව විවෘත කරන්න';
  @override
  String get showInFolder => 'ෆෝල්ඩරය තුළ පෙන්වන්න';
  @override
  String get info => 'තොරතුරු';
  @override
  String get deleteFromHistory => 'ඉතිහාසයෙන් මකන්න';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$si extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'නම';
  @override
  String get version => 'අනුවාදය';
  @override
  String protocol({required Object version}) => 'නියමාවලිය v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$si extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සම්බන්ධතා විස්තර';
  @override
  String get copy => 'ලිපිනය සහ පෝට් අංකය පිටපත් කරන්න';
  @override
  String get encrypted => 'සංකේතනය කළ සම්බන්ධතාව';
  @override
  String get unencrypted => 'සංකේතනය නොකළ සම්බන්ධතාව';
  @override
  String get mixed => 'සමහර ලිපිනවල සංකේතනය නැත';
  @override
  String get unavailable => 'ප්‍රාදේශීය ලිපිනයක් නැත';
  @override
  String get you => 'ඔබ';
  @override
  String get outgoing => 'මෙම උපාංගයෙන්';
  @override
  String get incoming => 'අනෙක් උපාංගයෙන්';
  @override
  String get unreachable => 'කිසිදු ලිපිනයකට සම්බන්ධ විය නොහැකි විය';
  @override
  String get works => 'ක්‍රියා කරයි';
  @override
  String get notTested => 'පරීක්ෂා කර නැත';
  @override
  String get failed => 'අසාර්ථකයි';
  @override
  String get notSeen => 'දැක නැත';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$si extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සම්බන්ධතා ඉතිහාසය';
  @override
  String get empty => 'තවම සම්බන්ධතා වාර්තා වී නැත.';
  @override
  String get refresh => 'ඉතිහාසය යාවත්කාලීන කරන්න';
  @override
  String get copy => 'සම්බන්ධතා ඉතිහාසය පිටපත් කරන්න';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) හරහා සම්බන්ධ විය';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) හරහා සම්බන්ධ විය නොහැකි විය. ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'අනෙක් උපාංගය ${protocol} (${host}) හරහා සම්බන්ධ විය';
  @override
  String multicastInbound({required Object host}) => 'බහු විකාශ නිවේදනයක් ලැබුණි (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$si extends Translations$progressPage$total$en {
  _Translations$progressPage$total$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$si title = _Translations$progressPage$total$title$si._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ගොනු: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'ප්‍රමාණය: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'වේගය: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$si extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    m,
    other: 'මිනිත්තු ${m}',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('si'))(
    h,
    other: 'පැය ${h}',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$si extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$si v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$si._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$si extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'තේරීමට එක් කරන්න';
  @override
  String get content => 'ඔබට එක් කිරීමට අවශ්‍ය මොනවාද?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$si extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ගොනුව විවෘත කරන්න';
  @override
  String get content => 'ලබාගත් ගොනුව විවෘත කිරීමට කැමතිද?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$si extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'උපාංගයකට සම්බන්ධ වන්න';
  @override
  String get hashtag => 'හැශ්ටැග්';
  @override
  String get ip => 'IP ලිපිනය';
  @override
  String get recentlyUsed => 'පෙර භාවිතා කළ: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$si extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'මෙම හුවමාරුව නවත්වන්නද?';
  @override
  String get content => 'හුවමාරුව අවසන් නොවූ ගොනු නැවත යැවීමට සිදු වේ.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$si extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ගොනුව විවෘත කළ නොහැක';
  @override
  String content({required Object file}) => '“${file}” වෙනත් තැනකට ගෙන ගොස්, නම වෙනස් කර හෝ මකා තිබේ දැයි බලන්න.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$si extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සංකේතනය අක්‍රියයි';
  @override
  String get content => 'සංකේතනය අක්‍රිය විට හුවමාරු සඳහා සංකේතනය නොකළ HTTP භාවිත වේ.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$si extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$si extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ප්‍රියතම';
  @override
  String get noFavorites => 'තවමත් ප්‍රියතම උපාංග නැත.';
  @override
  String get addFavorite => 'එක් කරන්න';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$si extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ප්‍රියතම ලැයිස්තුවෙන් ඉවත් කරන්න';
  @override
  String content({required Object name}) => '“${name}” ප්‍රියතම ලැයිස්තුවෙන් ඉවත් කරන්නද?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$si extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'මෙම උපාංගය දැනටමත් ප්‍රියතම ලැයිස්තුවේ ඇත. විස්තර යාවත්කාලීන කිරීමට සුරකින්න.';
  @override
  String get titleAdd => 'ප්‍රියතම වෙත එක් කරන්න';
  @override
  String get titleEdit => 'ප්‍රියතම උපාංගය සංස්කරණය කරන්න';
  @override
  String get name => 'උපාංගයේ නම';
  @override
  String get auto => '(ස්වයංක්‍රීය)';
  @override
  String get ip => 'IP ලිපිනය';
  @override
  String get port => 'පෝට් අංකය';
  @override
  String get invalidPort => '1 සිට 65535 දක්වා පූර්ණ සංඛ්‍යාවක් ඇතුළත් කරන්න.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$si extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ගොනු විස්තර';
  @override
  String get fileName => 'ගොනුවේ නම:';
  @override
  String get path => 'මාර්ගය:';
  @override
  String get size => 'ප්‍රමාණය:';
  @override
  String get sender => 'යවන්නා:';
  @override
  String get time => 'වේලාව:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$si extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ගොනුවේ නම වෙනස් කරන්න';
  @override
  String original({required Object original}) => 'මුල් නම: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$si extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ඉතිහාසය ඉවත් කරන්න';
  @override
  String get content => 'ඔබට ඇත්තටම ඉතිහාසය සම්පූර්ණයෙන් මකා දැමීමට අවශ්‍යද?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$si extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'සැකසුම් විවෘත කළ නොහැකි විය. Kaze වෙත දී ඇති අවසර පරීක්ෂා කරන්න.';
  @override
  String get title => 'ප්‍රාදේශීය ජාලයට පිවිසීමට ඉඩ දෙන්න';
  @override
  String get description => 'අවට උපාංග සොයා ගොනු හුවමාරු කිරීමට පද්ධති සැකසුම්වලින් Kaze වෙත ප්‍රාදේශීය ජාලය භාවිත කිරීමට අවසර දෙන්න.';
  @override
  String get gotoSettings => 'සැකසුම් විවෘත කරන්න';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$si extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'පණිවිඩය ටයිප් කරන්න';
  @override
  String get multiline => 'බහු පේලි';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$si extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'කිසිදු ගොනුවක් තෝරා නැත';
  @override
  String get content => 'කරුණාකර අවම වශයෙන් එක් ගොනුවක්වත් තෝරන්න.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$si extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'අවසර නැත';
  @override
  String get content => 'ප්‍රවේශය ප්‍රතික්ෂේප විය. සැකසුම්වලින් Kaze වෙත දී ඇති අවසර පරීක්ෂා කරන්න.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$si extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ලබා ගත නොහැක';
  @override
  String get content => 'මෙම විශේෂාංගය ලබා ගත හැක්කේ පහත ක්‍රමවේද තුල පමණි:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$si extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR කේතය';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$si extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'එකවර නම් කිහිපයක් වෙනස් කරන්න';
  @override
  String get counter => 'අංක';
  @override
  String get prefix => 'නමේ මුලට එක් කරන පෙළ';
  @override
  String get padZero => 'මුලට බින්දු එක් කරන්න';
  @override
  String get sortBeforeCount => 'පළමුව නම අනුව පෙළගස්වන්න';
  @override
  String get random => 'අහඹු';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$si extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'මෙම ජාලයේ ඕනෑම අයෙකුට ඔබෙන් නොඅසා ගොනු එවිය හැක.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$si extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze ඔබගේ ප්‍රියතම උපාංගවලින් ලැබෙන ගොනු ස්වයංක්‍රීයව පිළිගනී.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$si extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'බාගැනීමේ සබැඳිය විවෘත කරන අයට මෙම PIN අංකය අවශ්‍ය වේ.';
  @override
  String get receiveHint => 'මෙම උපාංගයට ගොනු එවීමට යවන්නාට මෙම PIN අංකය අවශ්‍ය වේ.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN අංකය වැරදියි. නැවත උත්සාහ කරන්න.';
  @override
  String get setTitle => 'PIN අංකය සකසන්න';
  @override
  String get title => 'PIN අංකය ඇතුළත් කරන්න';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$si extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'යැවීමේ ක්‍රම';
  @override
  String get single => 'එක් උපාංගයකට යවන්න. හුවමාරුව අවසන් වූ විට තේරීම ඉවත් වේ.';
  @override
  String get multiple => 'වෙනත් උපාංගවලටත් යැවීමට තේරීම තබාගන්න.';
  @override
  String get link => 'එකම ජාලයේ සිටින අයට තෝරාගත් ගොනු බ්‍රවුසරයෙන් බාගැනීමට සබැඳියක් බෙදාගන්න.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$si extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'සබැඳිය විශාල කරන්න';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$si extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'පද්ධතිය';
  @override
  String get dark => 'අඳුරු';
  @override
  String get light => 'ආලෝකමත්';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$si extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'පද්ධතිය';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'අභිරුචි';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$si extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'පද්ධතිය';
  @override
  String get search => 'භාෂා සොයන්න';
  @override
  String get noResults => 'ගැළපෙන භාෂාවක් නැත';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$si extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'ජංගම උපාංගය';
  @override
  String get desktop => 'පරිගණකය';
  @override
  String get web => 'බ්‍රවුසරය';
  @override
  String get headless => 'විධාන පේළිය';
  @override
  String get server => 'සේවාදායකය';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$si extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'සියල්ල';
  @override
  String get filtered => 'පෙරූ';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$si extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'සම්පූර්ණ ප්‍රගතිය (${time})';
  @override
  String get finishedError => 'දෝෂයක් සමඟ අවසන් විය';
  @override
  String get canceledSender => 'යවන්නා විසින් අවලංගු කරන ලදී';
  @override
  String get canceledReceiver => 'ලැබුම්කරු විසින් අවලංගු කරන ලදී';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$si extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$si._(TranslationsSi root) : this._root = root, super.internal(root);

  final TranslationsSi _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'සංකේතනය තවදුරටත් හුවමාරු මන්දගාමී නොකරයි. ඔබ කලින් එය අක්‍රිය කර තිබුණේ නම්, මෙම උපාංගයේ එය නැවත සක්‍රිය කර ඇත.',
    'ප්‍රියතමවලින් එන ඉල්ලීම් දැන් ස්වයංක්‍රීයව පිළිගනු ලැබේ. මෙය පෙරනිමියෙන් සක්‍රිය අතර සැකසුම් හරහා අක්‍රිය කළ හැක.',
    'Android හි, යෙදුම පසුබිමේ ඇති විට හෝ තිරය නිවා ඇති විට හුවමාරු දිගටම සිදුවේ. iOS හි, යෙදුම තවමත් පෙරබිමේ තිබිය යුතුය.',
  ];
}
