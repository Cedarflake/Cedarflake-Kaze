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
class TranslationsUr extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsUr({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ur,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ur>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsUr _root = this; // ignore: unused_field

  @override
  TranslationsUr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsUr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ur safety = _Translations$safety$ur._(_root);
  @override
  late final _Translations$failures$ur failures = _Translations$failures$ur._(_root);
  @override
  late final _Translations$general$ur general = _Translations$general$ur._(_root);
  @override
  late final _Translations$receiveTab$ur receiveTab = _Translations$receiveTab$ur._(_root);
  @override
  late final _Translations$favoriteDevices$ur favoriteDevices = _Translations$favoriteDevices$ur._(_root);
  @override
  late final _Translations$sendTab$ur sendTab = _Translations$sendTab$ur._(_root);
  @override
  late final _Translations$settingsTab$ur settingsTab = _Translations$settingsTab$ur._(_root);
  @override
  late final _Translations$troubleshootPage$ur troubleshootPage = _Translations$troubleshootPage$ur._(_root);
  @override
  late final _Translations$networkInterfacesPage$ur networkInterfacesPage = _Translations$networkInterfacesPage$ur._(_root);
  @override
  late final _Translations$receiveHistoryPage$ur receiveHistoryPage = _Translations$receiveHistoryPage$ur._(_root);
  @override
  late final _Translations$apkPickerPage$ur apkPickerPage = _Translations$apkPickerPage$ur._(_root);
  @override
  late final _Translations$deviceDetailsPage$ur deviceDetailsPage = _Translations$deviceDetailsPage$ur._(_root);
  @override
  late final _Translations$verifyPage$ur verifyPage = _Translations$verifyPage$ur._(_root);
  @override
  late final _Translations$receivePage$ur receivePage = _Translations$receivePage$ur._(_root);
  @override
  late final _Translations$receiveOptionsPage$ur receiveOptionsPage = _Translations$receiveOptionsPage$ur._(_root);
  @override
  late final _Translations$sendPage$ur sendPage = _Translations$sendPage$ur._(_root);
  @override
  late final _Translations$progressPage$ur progressPage = _Translations$progressPage$ur._(_root);
  @override
  late final _Translations$webSharePage$ur webSharePage = _Translations$webSharePage$ur._(_root);
  @override
  late final _Translations$webReceivePage$ur webReceivePage = _Translations$webReceivePage$ur._(_root);
  @override
  late final _Translations$aboutPage$ur aboutPage = _Translations$aboutPage$ur._(_root);
  @override
  late final _Translations$donationPage$ur donationPage = _Translations$donationPage$ur._(_root);
  @override
  late final _Translations$diagnostics$ur diagnostics = _Translations$diagnostics$ur._(_root);
  @override
  late final _Translations$changelogPage$ur changelogPage = _Translations$changelogPage$ur._(_root);
  @override
  late final _Translations$whatsNewPage$ur whatsNewPage = _Translations$whatsNewPage$ur._(_root);
  @override
  late final _Translations$dialogs$ur dialogs = _Translations$dialogs$ur._(_root);
  @override
  late final _Translations$sanitization$ur sanitization = _Translations$sanitization$ur._(_root);
  @override
  late final _Translations$tray$ur tray = _Translations$tray$ur._(_root);
  @override
  late final _Translations$web$ur web = _Translations$web$ur._(_root);
  @override
  late final _Translations$assetPicker$ur assetPicker = _Translations$assetPicker$ur._(_root);
}

// Path: safety
class _Translations$safety$ur extends Translations$safety$en {
  _Translations$safety$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'غیر تصدیق شدہ آلہ';
  @override
  String get review => 'قبول کرنے سے پہلے ماخذ کی تصدیق کریں';
  @override
  String get manual => 'فائل مینیجر سے کھولیں';
  @override
  String get manualHint => 'Kaze نے فائل محفوظ کر لی ہے مگر اسے نہیں کھولے گا۔ کھولنے سے پہلے فائل کا نام اور ماخذ دیکھ لیں۔';
}

// Path: failures
class _Translations$failures$ur extends Translations$failures$en {
  _Translations$failures$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'تاریخچہ اپ ڈیٹ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';
  @override
  String get deviceName => 'آلے کا نام نہیں ملا۔ خود نام درج کریں یا نیا نام بنائیں۔';
  @override
  String get setting => 'یہ ترتیب محفوظ نہیں ہو سکی۔ دوبارہ کوشش کریں۔';
  @override
  String get pinLimit => 'پھر سے بھیجنے سے پہلے وصول کنندہ سے کہیں کہ PIN چیک کرے اور فائلیں وصول کرنے کی سروس دوبارہ شروع کرے۔';
  @override
  String get clipboardRead => 'کلپ بورڈ پڑھا نہیں جا سکا۔ مواد دوبارہ کاپی کر کے پھر کوشش کریں۔';
  @override
  String get clipboardWrite => 'کلپ بورڈ اپ ڈیٹ نہیں ہو سکا';
  @override
  String get clipboardWriteHint => 'مواد Kaze میں مل گیا ہے۔ اسے منتقلی کی تفصیلات سے کاپی کریں۔';
  @override
  String get clipboardRevoked => 'اس آلے کے ساتھ کلپ بورڈ کی ہم آہنگی بند ہے۔ عام طریقے سے بھیجنے کے لیے نئی منتقلی شروع کریں۔';
  @override
  String get clipboardMissing => 'کاپی کی گئی ایک فائل اب دستیاب نہیں۔ اسے دوبارہ کاپی کریں۔';
  @override
  String get unreachable => 'وصول کرنے والے آلے سے رابطہ نہیں ہو رہا';
  @override
  String get unreachableHint => 'دونوں آلات کو ایک ہی نیٹ ورک سے جوڑیں۔ دوسرے آلے پر Kaze کھول کر وصولی آن کریں۔';
  @override
  String get address => 'اس آلے سے رابطہ نہیں ہو رہا';
  @override
  String get addressHint => 'پتہ اور پورٹ چیک کریں۔ یقینی بنائیں کہ دوسرا آلہ وصولی کے لیے تیار ہے۔';
  @override
  String get localAddress => 'یہ پتہ اسی آلے کا ہے';
  @override
  String get localAddressHint => 'جس آلے سے رابطہ کرنا چاہتے ہیں اس کا پتہ درج کریں۔';
  @override
  String get identity => 'اس آلے کی شناخت کی تصدیق نہیں ہو سکی';
  @override
  String get identityHint => 'دوسرے شخص سے آلے کی تفصیلات ملا کر آلہ دوبارہ منتخب کریں۔';
  @override
  String get timeout => 'رابطے کا وقت ختم ہو گیا';
  @override
  String get timeoutHint => 'دونوں آلات کا کنکشن چیک کر کے دوبارہ کوشش کریں۔';
  @override
  String get interrupted => 'منتقلی درمیان میں رک گئی';
  @override
  String get interruptedHint => 'دیکھیں کون سی فائلیں پہنچ گئی ہیں۔ رابطہ بحال ہونے پر بھیجنے والا باقی فائلیں پھر بھیج سکتا ہے۔';
  @override
  String get busy => 'پچھلی منتقلی ابھی ختم ہو رہی ہے';
  @override
  String get busyHint => 'کچھ دیر بعد دوبارہ کوشش کریں۔';
  @override
  String get expired => 'درخواست کی مدت ختم ہو گئی';
  @override
  String get expiredHint => 'بھیجنے والے سے فائلیں دوبارہ بھیجنے کو کہیں۔';
  @override
  String get checksum => 'فائل کی تصدیق نہیں ہو سکی';
  @override
  String get checksumHint => 'موصولہ ڈیٹا اصل فائل سے مختلف ہے۔ دوبارہ منتقل کریں۔';
  @override
  String get storage => 'اسٹوریج میں کافی جگہ نہیں';
  @override
  String get storageHint => 'جگہ خالی کریں یا کوئی اور فولڈر چنیں۔ پھر بھیجنے والے سے باقی فائلیں دوبارہ بھیجنے کو کہیں۔';
  @override
  String get save => 'فائل محفوظ نہیں ہو سکی';
  @override
  String get saveHint => 'منزل کا فولڈر اور اس میں لکھنے کی اجازت چیک کریں، پھر بھیجنے والے سے دوبارہ کوشش کرنے کو کہیں۔';
  @override
  String get unreadable => 'فائل پڑھی نہیں جا رہی';
  @override
  String get unreadableHint => 'دیکھیں کہ فائل اب بھی اسی جگہ ہے اور اسے دوبارہ منتخب کریں۔';
  @override
  String get send => 'بھیجنے کا عمل مکمل نہیں ہو سکا';
  @override
  String get sendHint => 'منتخب فائلیں اور وصول کرنے والا آلہ چیک کر کے دوبارہ کوشش کریں۔';
  @override
  String get receive => 'وصولی مکمل نہیں ہو سکی';
  @override
  String get receiveHint => 'منزل کا فولڈر اور نیٹ ورک چیک کریں، پھر بھیجنے والے سے دوبارہ کوشش کرنے کو کہیں۔';
  @override
  String get notSent => 'نہیں بھیجا گیا';
  @override
  String get notReceived => 'موصول نہیں ہوا';
  @override
  String get unconfirmed => 'وصولی کی تصدیق نہیں ہو سکی';
  @override
  String get unconfirmedHint => 'دوبارہ بھیجنے سے پہلے دوسرے آلے پر دیکھ لیں کہ فائلیں پہنچ گئی ہیں یا نہیں۔';
  @override
  String get startup => 'Kaze شروع نہیں ہو سکا';
  @override
  String get startupHint => 'Kaze بند کر کے دوبارہ کھولیں۔';
  @override
  String get receiver => 'وصولی شروع نہیں ہو سکی۔ نیٹ ورک اور پورٹ کی ترتیبات چیک کر کے دوبارہ کوشش کریں۔';
  @override
  String get folder => 'فولڈر نہیں کھل سکا۔ دیکھیں کہ وہ اب بھی اسی جگہ ہے۔';
  @override
  String get gallery => 'تصاویر نہیں کھل سکیں۔ محفوظ شدہ مواد دیکھنے کے لیے گیلری ایپ کھولیں۔';
  @override
  String get destination => 'اس فولڈر میں محفوظ نہیں ہو سکتا۔ کوئی اور فولڈر چنیں۔';
  @override
  String get copy => 'کلپ بورڈ پر کاپی نہیں ہو سکا۔ دوبارہ کوشش کریں۔';
  @override
  String get openLink => 'لنک نہیں کھل سکا۔ پتہ چیک کریں یا اسے کاپی کر کے براؤزر میں کھولیں۔';
  @override
  String get logs => 'رابطوں کا تاریخچہ لوڈ نہیں ہو سکا';
  @override
  String get refreshLogs => 'تازہ معلومات نہیں مل سکیں۔ پچھلا ریکارڈ دکھایا جا رہا ہے۔';
  @override
  String get shareLink => 'نیٹ ورک چیک کریں اور یقینی بنائیں کہ وصولی آن ہے، پھر دوبارہ کوشش کریں۔';
  @override
  String get share => 'منتخب مواد شیئر نہیں ہو سکا۔ فائلیں یا آلہ دوبارہ چنیں۔';
  @override
  String get favorite => 'پسندیدہ فہرست اپ ڈیٹ نہیں ہو سکی۔ دوبارہ کوشش کریں۔';
  @override
  String get nickname => 'عرفی نام محفوظ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';
  @override
  String get summary => 'منتقلی نامکمل ہے';
}

// Path: general
class _Translations$general$ur extends Translations$general$en {
  _Translations$general$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'قبول کریں';
  @override
  String get accepted => 'قبول ہو گیا';
  @override
  String get add => 'شامل کریں';
  @override
  String get advanced => 'اعلیٰ';
  @override
  String get cancel => 'منسوخ کریں';
  @override
  String get close => 'بند کریں';
  @override
  String get confirm => 'تصدیق کریں';
  @override
  String get continueStr => 'جاری رکھیں';
  @override
  String get copy => 'کاپی کریں';
  @override
  String get copiedToClipboard => 'کلپ بورڈ پر کاپی کیا گیا';
  @override
  String get decline => 'مسترد کریں';
  @override
  String get done => 'ہو گیا';
  @override
  String get delete => 'حذف کریں';
  @override
  String get edit => 'ترمیم کریں';
  @override
  String get error => 'خرابی';
  @override
  String get example => 'مثال';
  @override
  String get files => 'فائلیں';
  @override
  String get finished => 'مکمل';
  @override
  String get hide => 'چھپائیں';
  @override
  String get off => 'بند';
  @override
  String get offline => 'آف لائن';
  @override
  String get on => 'آن';
  @override
  String get online => 'آن لائن';
  @override
  String get open => 'کھولیں';
  @override
  String get queue => 'قطار';
  @override
  String get quickSave => 'خود بخود محفوظ کریں';
  @override
  String get quickSaveFromFavorites => 'پسندیدہ آلات کی فائلیں خود بخود محفوظ کریں';
  @override
  String get renamed => 'نام تبدیل کر دیا گیا';
  @override
  String get reset => 'تبدیلیاں واپس لیں';
  @override
  String get restart => 'دوبارہ شروع کریں';
  @override
  String get settings => 'ترتیبات';
  @override
  String get skipped => 'چھوڑ دیا';
  @override
  String get start => 'شروع کریں';
  @override
  String get stop => 'روکیں';
  @override
  String get save => 'محفوظ کریں';
  @override
  String get unchanged => 'غیر تبدیل شدہ';
  @override
  String get unknown => 'نامعلوم';
  @override
  String get noItemInClipboard => 'کلپ بورڈ میں کوئی چیز نہیں ہے۔';
}

// Path: receiveTab
class _Translations$receiveTab$ur extends Translations$receiveTab$en {
  _Translations$receiveTab$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'وصول کریں';
  @override
  late final _Translations$receiveTab$infoBox$ur infoBox = _Translations$receiveTab$infoBox$ur._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ur quickSave = _Translations$receiveTab$quickSave$ur._(_root);
  @override
  String get link => 'لنک کے ذریعے وصول کریں';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ur extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'پسندیدہ آلات';
  @override
  String get other => 'دیگر آلات';
  @override
  String get missing => 'نہیں ملا';
  @override
  String offlineGroup({required Object n}) => 'غیر دستیاب پسندیدہ آلات (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} آلات سے رابطہ نہیں ہو سکا';
  @override
  String get reconnect => 'دوبارہ رابطہ کریں';
  @override
  String get refresh => 'غیر دستیاب پسندیدہ آلات دوبارہ تلاش کریں';
  @override
  String get remembered => 'رابطہ بحال ہونے پر یہ آلہ خود بخود دوبارہ منتخب ہو جائے گا۔';
  @override
  String get connect => 'رابطہ کریں';
  @override
  String get save => 'پسندیدہ میں بھی شامل کریں';
  @override
  String get update => 'پتہ بدل کر منتخب کریں';
  @override
  String get removeFavorite => 'پسندیدہ فہرست سے ہٹائیں';
  @override
  String get ipRequired => 'آئی پی پتہ درج کریں۔';
  @override
  String get sticky => 'دوبارہ رابطے پر آلے کی شناخت کی تصدیق ہوتی ہے۔ پتہ بدلنے سے پسندیدہ فہرست میں موجود آلہ نہیں بدلے گا۔';
  @override
  String get fullAddress => 'مکمل آئی پی پتہ درج کریں';
  @override
  String get shortAddress => 'آئی پی کا صرف آخری حصہ درج کریں';
  @override
  String get editAddress => 'پتہ بدلیں';
  @override
  String get saveAndSelect => 'پسندیدہ میں شامل کر کے منتخب کریں';
  @override
  String get check => 'آلہ چیک کریں';
  @override
  String get checkHint => 'پسندیدہ فہرست میں شامل کرنے سے پہلے آلے کا نام اور پتہ چیک کریں۔';
  @override
  String get updateHint => 'یہ آلہ پہلے ہی پسندیدہ فہرست میں ہے۔ پتہ بدلنے سے اس کا عرفی نام نہیں بدلے گا۔';
}

// Path: sendTab
class _Translations$sendTab$ur extends Translations$sendTab$en {
  _Translations$sendTab$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'یہ مواد شامل کرنے کے لیے کافی جگہ نہیں۔ اس آلے پر جگہ خالی کر کے دوبارہ کوشش کریں۔';
  @override
  String get readFailed => 'منتخب مواد پڑھا نہیں جا سکا۔ اس کی دستیابی چیک کر کے دوبارہ منتخب کریں۔';
  @override
  String get mediaFailed => 'تصاویر کی لائبریری نہیں کھل سکی۔ دوبارہ کوشش کریں یا فائل چنیں۔';
  @override
  late final _Translations$sendTab$mobile$ur mobile = _Translations$sendTab$mobile$ur._(_root);
  @override
  String get ready => 'وصولی کے لیے تیار';
  @override
  String get startingReceiver => 'وصولی شروع ہو رہی ہے';
  @override
  String get replaceContent => 'انتخاب بدلیں';
  @override
  String get dropToReplace => 'موجودہ انتخاب بدلنے کے لیے یہاں چھوڑیں';
  @override
  String get noDevices => 'قریب کوئی آلہ نہیں ملا';
  @override
  String get chooseDevice => 'آلہ چنیں';
  @override
  String get connectByIp => 'آئی پی کے ذریعے رابطہ کریں';
  @override
  String get preparingShare => 'شیئر کیا گیا مواد تیار ہو رہا ہے';
  @override
  String get connecting => 'آلے سے رابطہ ہو رہا ہے';
  @override
  String get scanning => 'قریبی آلات تلاش کیے جا رہے ہیں…';
  @override
  String get discoveryHint => 'دونوں آلات پر Kaze کھولیں اور انہیں ایک ہی نیٹ ورک سے جوڑیں۔';
  @override
  String sendTo({required Object device}) => '${device} پر بھیجیں';
  @override
  String get ipSuffix => 'آئی پی کا آخری حصہ';
  @override
  String get dropHere => 'فائلیں یا فولڈر یہاں چھوڑیں';
  @override
  String get selectFiles => 'فائلیں چنیں';
  @override
  String get receiveHere => 'اگلی فائلیں یہاں وصول کریں';
  @override
  String get currentBatch => 'آخری بار موصول ہوا';
  @override
  String get nextBatch => 'اگلی فائلیں یہاں محفوظ ہوں گی';
  @override
  String get restoreFolder => 'طے شدہ فولڈر استعمال کریں';
  @override
  String get invalidFolder => 'اگلی منتقلی کے لیے پہلے سے موجود ایک فولڈر منتخب کریں۔';
  @override
  String get shareFailed => 'کچھ شیئر کی گئی فائلیں نہیں کھل سکیں۔ انہیں Kaze میں دوبارہ چنیں۔';
  @override
  String get pickerFailed => 'سسٹم کا فائل سلیکٹر نہیں کھل سکا۔ فائل مینیجر سے فائلیں Kaze پر شیئر کر کے دیکھیں۔';
  @override
  String get unreadableSelection => 'کچھ منتخب فائلیں پڑھی نہیں جا سکیں۔ انہیں دوبارہ چنیں۔';
  @override
  String get cameraFailed => 'تصویر نہیں لی جا سکی۔ دوبارہ کوشش کریں یا البم سے تصویر چنیں۔';
  @override
  String get transfers => 'منتقلیاں';
  @override
  String get chooseContent => 'چنیں کہ کیا بھیجنا ہے';
  @override
  String get transfer => 'منتقلی';
  @override
  String get attribution => 'Kaze کی بنیاد LocalSend پر ہے۔ Cedarflake آزادانہ طور پر اس کی دیکھ بھال کرتا ہے۔';
  @override
  String get title => 'بھیجیں';
  @override
  late final _Translations$sendTab$selection$ur selection = _Translations$sendTab$selection$ur._(_root);
  @override
  late final _Translations$sendTab$picker$ur picker = _Translations$sendTab$picker$ur._(_root);
  @override
  String get shareIntentInfo => 'آپ فون پر “شیئر کریں” کا اختیار استعمال کر کے بھی آسانی سے فائلیں چن سکتے ہیں۔';
  @override
  String get nearbyDevices => 'قریبی آلات';
  @override
  String get thisDevice => 'یہ آلہ';
  @override
  String get scan => 'آلات تلاش کریں';
  @override
  String get manualSending => 'خود پتہ درج کر کے بھیجیں';
  @override
  String get sendMode => 'بھیجنے کا طریقہ';
  @override
  late final _Translations$sendTab$sendModes$ur sendModes = _Translations$sendTab$sendModes$ur._(_root);
  @override
  String get sendModeHelp => 'وضاحت';
  @override
  String get help => 'دیکھیں کہ دونوں آلات ایک ہی نیٹ ورک سے جڑے ہیں۔';
  @override
  String get placeItems => 'شیئر کرنے کے لیے مواد یہاں چھوڑیں۔';
}

// Path: settingsTab
class _Translations$settingsTab$ur extends Translations$settingsTab$en {
  _Translations$settingsTab$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ترتیبات';
  @override
  late final _Translations$settingsTab$general$ur general = _Translations$settingsTab$general$ur._(_root);
  @override
  late final _Translations$settingsTab$receive$ur receive = _Translations$settingsTab$receive$ur._(_root);
  @override
  late final _Translations$settingsTab$send$ur send = _Translations$settingsTab$send$ur._(_root);
  @override
  late final _Translations$settingsTab$network$ur network = _Translations$settingsTab$network$ur._(_root);
  @override
  late final _Translations$settingsTab$other$ur other = _Translations$settingsTab$other$ur._(_root);
  @override
  String get advancedSettings => 'اعلیٰ ترتیبات';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ur extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'مسائل کا حل';
  @override
  String get subTitle => 'دونوں آلات پر ان ترتیبات کا موازنہ کریں۔';
  @override
  String get solution => 'حل:';
  @override
  String get fixButton => 'آنے والے کنکشنز کی اجازت دیں';
  @override
  late final _Translations$troubleshootPage$firewall$ur firewall = _Translations$troubleshootPage$firewall$ur._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ur noDiscovery = _Translations$troubleshootPage$noDiscovery$ur._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ur noConnection = _Translations$troubleshootPage$noConnection$ur._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ur extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'نیٹ ورک انٹرفیسز';
  @override
  String get info =>
      'Kaze عام طور پر تمام دستیاب نیٹ ورک استعمال کرتا ہے۔ جنہیں استعمال نہیں کرنا انہیں چنیں اور تبدیلیاں لاگو کرنے کے لیے وصولی کی سروس دوبارہ شروع کریں۔';
  @override
  String get preview => 'پیش نظارہ';
  @override
  String get whitelist => 'اجازت یافتہ فہرست';
  @override
  String get blacklist => 'ممنوعہ فہرست';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ur extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'جزوی طور پر مکمل';
  @override
  String get timedOut => 'وقت ختم ہو گیا';
  @override
  String get declined => 'مسترد کر دیا گیا';
  @override
  String get withdrawn => 'واپس لے لیا گیا';
  @override
  String get canceled => 'منسوخ ہو گیا';
  @override
  String get failed => 'ناکام';
  @override
  String get clipboardFile => 'کلپ بورڈ کی فائل';
  @override
  String get clipboardExpired => 'کلپ بورڈ کی فائل کی مدت ختم ہو گئی';
  @override
  String get earlier => 'پرانے ریکارڈ';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    n,
    one: '${n} آئٹم',
    other: '${n} آئٹمز',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    n,
    one: '${n} منتقلی',
    other: '${n} منتقلیاں',
  );
  @override
  String get title => 'تاریخچہ';
  @override
  String get openFolder => 'فولڈر کھولیں';
  @override
  String get deleteHistory => 'تاریخچہ حذف کریں';
  @override
  String get empty => 'ابھی کوئی منتقلی نہیں ہوئی';
  @override
  String get hint => 'بھیجی اور موصول کی گئی فائلیں اور پیغامات یہاں نظر آئیں گے۔';
  @override
  String get disabledHint => 'نئی منتقلیوں کا ریکارڈ رکھنے کے لیے ترتیبات میں “تاریخچے میں محفوظ کریں” آن کریں۔';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ur entryActions = _Translations$receiveHistoryPage$entryActions$ur._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ur extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ایپس (APK)';
  @override
  String get excludeSystemApps => 'سسٹم ایپس شامل نہ کریں';
  @override
  String get excludeAppsWithoutLaunchIntent => 'نہ کھلنے والی ایپس شامل نہ کریں';
  @override
  String get filters => 'ایپس فلٹر کریں';
  @override
  String get noResults => 'کوئی ایپ نہیں ملی';
  @override
  String get loadFailed => 'ایپس لوڈ نہیں ہو سکیں';
  @override
  String apps({required Object n}) => '${n} ایپس';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ur extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'کلپ بورڈ ہم آہنگ کریں';
  @override
  String get clipboardSyncHint =>
      'دونوں آلات پر ہم آہنگی آن ہو تو کلپ بورڈ سے بھیجا ہوا مواد دوسرے آلے کے کلپ بورڈ کا مواد بدل دے گا۔ فائلیں Kaze میں 24 گھنٹے رہتی ہیں۔';
  @override
  String get clipboardNotSaved => 'ترتیب محفوظ نہیں ہو سکی۔ ہم آہنگی بند ہے۔';
  @override
  String get clipboardRevokePending => 'فی الحال ہم آہنگی بند ہے۔ Kaze دوبارہ شروع کرنے سے پہلے ترتیب پھر سے محفوظ کرنے کی کوشش کریں۔';
  @override
  String get clipboardUnavailable => 'تصدیق شدہ خفیہ کنکشن درکار ہے۔';
  @override
  String get title => 'آلے کی تفصیلات';
  @override
  String get nickname => 'عرفی نام';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'صرف اسی آلے پر نظر آئے گا۔ آلے کا نام استعمال کرنے کے لیے خالی چھوڑ دیں۔';
  @override
  String get favorite => 'پسندیدہ';
  @override
  String get verify => 'آلے کی شناخت کی تصدیق کریں';
  @override
  String get verifyHint => 'دونوں آلات پر آئیکن یا فنگرپرنٹ ملا کر دیکھیں۔';
  @override
  late final _Translations$deviceDetailsPage$info$ur info = _Translations$deviceDetailsPage$info$ur._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ur channels = _Translations$deviceDetailsPage$channels$ur._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ur logs = _Translations$deviceDetailsPage$logs$ur._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ur extends Translations$verifyPage$en {
  _Translations$verifyPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تصدیق کریں';
  @override
  String get icons => 'آئیکنز';
  @override
  String get text => 'متن';
  @override
  String get question => 'کیا یہ دوسرے آلے پر ویسا ہی نظر آتا ہے؟';
}

// Path: receivePage
class _Translations$receivePage$ur extends Translations$receivePage$en {
  _Translations$receivePage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'وصولی کی تصدیق نہیں ہو سکی۔ وصولی کی سروس دوبارہ شروع کریں اور بھیجنے والے سے دوبارہ کوشش کرنے کو کہیں۔';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    n,
    one: 'آپ کو ${n} فائل بھیجنا چاہتا ہے',
    other: 'آپ کو ${n} فائلیں بھیجنا چاہتا ہے',
  );
  @override
  String get subTitleMessage => 'آپ کو پیغام بھیجا ہے:';
  @override
  String get subTitleLink => 'آپ کو لنک بھیجا ہے:';
  @override
  String get canceled => 'بھیجنے والے نے درخواست منسوخ کر دی ہے۔';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ur extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'وصول نہیں کریں گے';
  @override
  String selected({required Object total, required Object selected}) => '${total} میں سے ${selected} منتخب';
  @override
  String get title => 'وصولی کے اختیارات';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'ایپ کا فولڈر';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'فولڈر شامل ہونے کی وجہ سے خود بخود بند ہو گیا۔';
}

// Path: sendPage
class _Translations$sendPage$ur extends Translations$sendPage$en {
  _Translations$sendPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object n, required Object curr}) => 'چیک سم کا حساب لگایا جا رہا ہے، ${n} میں سے ${curr}';
  @override
  String get waiting => 'وصول کنندہ کے جواب کا انتظار ہے';
  @override
  String get rejected => 'وصول کنندہ نے درخواست مسترد کر دی ہے۔';
  @override
  String get tooManyAttempts => 'PIN درج کرنے کی بہت زیادہ کوششیں ہوئیں';
  @override
  String get busy => 'وصول کنندہ دوسری درخواست میں مصروف ہے۔';
}

// Path: progressPage
class _Translations$progressPage$ur extends Translations$progressPage$en {
  _Translations$progressPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'فائلیں موصول ہو گئیں';
  @override
  String get sent => 'فائلیں بھیج دی گئیں';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    n,
    one: '${n} فائل',
    other: '${n} فائلیں',
  );
  @override
  String get retry => 'دوبارہ کوشش کریں';
  @override
  String get titleSending => 'فائلیں بھیجی جا رہی ہیں';
  @override
  String get titleReceiving => 'فائلیں موصول ہو رہی ہیں';
  @override
  String get savedToGallery => 'تصاویر میں محفوظ کیا گیا';
  @override
  late final _Translations$progressPage$total$ur total = _Translations$progressPage$total$ur._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ur remainingTime = _Translations$progressPage$remainingTime$ur._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ur extends Translations$webSharePage$en {
  _Translations$webSharePage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'لنک کے ذریعے شیئر کریں';
  @override
  String get loading => 'ڈاؤن لوڈ لنک تیار ہو رہا ہے';
  @override
  String get stopping => 'لنک شیئر کرنا بند ہو رہا ہے';
  @override
  String get error => 'ڈاؤن لوڈ لنک تیار نہیں ہو سکا';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    n,
    one: 'یہ لنک اپنے براؤزر میں کھولیں',
    other: 'ان میں سے کوئی ایک لنک اپنے براؤزر میں کھولیں',
  );
  @override
  String get requests => 'درخواستیں';
  @override
  String get noRequests => 'ابھی تک کوئی درخواست نہیں۔';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'درخواستیں خود بخود قبول کریں';
  @override
  String get requirePin => 'PIN درکار ہے';
  @override
  String pinHint({required Object pin}) => 'آپ کا PIN یہ ہے: ${pin}';
  @override
  String get encryptionHint => 'Kaze اپنی دستخط شدہ سند استعمال کرتا ہے۔ براؤزر آپ سے اس کی تصدیق کرنے کو کہہ سکتا ہے۔';
  @override
  String pendingRequests({required Object n}) => 'زیرِ التوا درخواستیں: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ur extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'لنک کے ذریعے وصول کریں';
}

// Path: aboutPage
class _Translations$aboutPage$ur extends Translations$aboutPage$en {
  _Translations$aboutPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze کے بارے میں';
  @override
  List<String> get description => [
    'Kaze سے آپ ایک ہی مقامی نیٹ ورک پر موجود آلات کے درمیان فائلیں، فولڈر اور متن بھیج سکتے ہیں۔ اکاؤنٹ یا انٹرنیٹ کنکشن کی ضرورت نہیں۔',
  ];
  @override
  String get author => 'مصنف';
  @override
  String get contributors => 'تعاون کنندگان';
  @override
  String get packagers => 'پیکجرز';
  @override
  String get translators => 'مترجمین';
  @override
  String get licenses => 'اوپن سورس لائسنس';
  @override
  String get diagnostics => 'تشخیص';
  @override
  String get project => 'GitHub پر Kaze';
  @override
  String get credits => 'LocalSend کا شکریہ';
}

// Path: donationPage
class _Translations$donationPage$ur extends Translations$donationPage$en {
  _Translations$donationPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'عطیہ کریں';
  @override
  String get info => 'LocalSend مفت اور اوپن سورس ہے۔ اس میں اشتہارات نہیں ہیں۔ ایپ پسند آئے تو عطیہ دے کر اس کی تیاری میں مدد کر سکتے ہیں۔';
  @override
  String donate({required Object amount}) => '${amount} عطیہ کریں';
  @override
  String get thanks => 'آپ کا بہت بہت شکریہ!';
  @override
  String get restore => 'خریداری بحال کریں';
}

// Path: diagnostics
class _Translations$diagnostics$ur extends Translations$diagnostics$en {
  _Translations$diagnostics$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'ڈیبگ موڈ';
  @override
  String get portableMode => 'پورٹیبل موڈ';
  @override
  String get executable => 'پروگرام فائل کا راستہ';
  @override
  String get workingDirectory => 'کام کا فولڈر';
  @override
  String get settingsPath => 'ترتیبات کی فائل';
  @override
  String get arguments => 'آغاز کے پیرامیٹرز';
  @override
  String get discovery => 'آلات کی تلاش';
  @override
  String get httpLogs => 'HTTP لاگز';
  @override
  String get copyLogs => 'تمام لاگز کاپی کریں';
  @override
  String get clearLogs => 'لاگز صاف کریں';
  @override
  String get clearSettings => 'ترتیبات صاف کریں';
  @override
  String get clearWarning => 'آپ کی ترتیبات، پسندیدہ آلات، سرگزشت اور آلے کی شناخت مٹ جائے گی۔ اس کے بعد Kaze دوبارہ شروع کریں۔';
  @override
  String get resetIdentity => 'آلے کی شناخت ری سیٹ کریں';
  @override
  String get resetWarning => 'Kaze اس آلے کے لیے ایک نئی شناخت بنائے گا۔ دوسرے آلات پر اس کی دوبارہ تصدیق کرنی ہوگی۔';
  @override
  String get fingerprint => 'سرٹیفکیٹ کا فنگر پرنٹ (SHA-256)';
  @override
  String get certificate => 'سرٹیفکیٹ';
  @override
  String get publicKey => 'عوامی کلید';
}

// Path: changelogPage
class _Translations$changelogPage$ur extends Translations$changelogPage$en {
  _Translations$changelogPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'تبدیلیوں کی فہرست لوڈ نہیں ہو سکی۔';
  @override
  String get translation => 'ترجمہ';
  @override
  String get mobile => 'موبائل';
  @override
  String get desktop => 'ڈیسک ٹاپ';
  @override
  String get breaking => 'پرانے ورژن سے غیر موافق تبدیلی';
  @override
  String get other => 'دیگر تبدیلیاں';
  @override
  String get fixes => 'خرابیوں کی اصلاح';
  @override
  String get performance => 'کارکردگی';
  @override
  String get security => 'سلامتی';
  @override
  String get features => 'نئی خصوصیات';
  @override
  String get title => 'تبدیلیوں کی فہرست';
  @override
  String get preview => 'Kaze کا پیش نظارہ';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'اگلی فائلیں وصول کرنے کے لیے فائل ایکسپلورر میں فولڈر چنیں۔',
      'کسی Android ایپ سے شیئر کریں یا Kaze میں فائلیں چن کر متعدد آلات پر بھیجیں۔',
      'اگر ماخذ اور منزل دونوں اس کی سہولت دیتے ہیں تو Kaze فائل میں آخری تبدیلی کا اصل وقت برقرار رکھتا ہے۔',
    ],
    '0.1.0-beta.1': [
      'پسندیدہ آلات آف لائن ہونے پر بھی نظر آتے ہیں۔ Kaze منتخب آلات میں سے صرف آن لائن آلات کو فائلیں بھیجتا ہے۔',
      'IP پتے کے ذریعے منسلک ہوتے وقت ستارے پر ٹیپ کریں، آلے کی تفصیلات دیکھیں اور اسے پسندیدہ میں شامل کریں۔',
      'فون یا ٹیبلیٹ پر وصول کنندہ کے نام کے ساتھ موجود تیر پر ٹیپ کر کے آلہ بدلیں۔ آپ کی منتخب کردہ فائلیں برقرار رہیں گی۔',
      'اگر شیئر کی گئی کچھ فائلیں نہ کھل سکیں تو Kaze آپ کو آگاہ کرے گا۔ آپ باقی فائلیں بھیج سکتے ہیں۔',
    ],
    '0.1.0-alpha.8': [
      'فون پر نیٹ ورک کی تفصیلات دیکھنے یا وصولی آن یا بند کرنے کے لیے اوپر آلے کے آئیکن کو تھپتھپائیں۔',
      'ہر آلے پر دوسرے آلے کی تفصیلات کھول کر “کلپ بورڈ ہم آہنگ کریں” آن کریں۔ کلپ بورڈ سے متن یا معاونت یافتہ فائلیں بھیج کر دوسرے آلے پر چسپاں کریں۔ صرف کاپی کرنے سے کچھ نہیں بھیجا جاتا۔',
      'Windows پر وصولی کے مینیو میں اگلی فائلوں کے لیے منتخب فولڈر دیکھیں یا اس کا انتخاب منسوخ کریں۔ طے شدہ فولڈر نہیں بدلے گا۔',
      'تاریخچے میں منتقلی کھول کر دیکھیں کہ کون سی فائلیں پہنچیں۔ منتقلی منسوخ ہونے یا صرف کچھ فائلیں پہنچنے پر بھی یہ تفصیلات نظر آئیں گی۔',
      'منتقلی ناکام ہونے پر اب Kaze بتاتا ہے کہ کیا ہوا اور آپ آگے کیا کر سکتے ہیں۔',
      'ٹرمینل سے فائلیں، فولڈر اور متن بھیجنے کے لیے Windows، macOS یا Linux کا الگ Kaze CLI ڈاؤن لوڈ کریں۔',
    ],
    '0.1.0-alpha.7': [
      'ایک پینل والے ٹیبلٹ پر آلات کی فہرست کے اوپر فائلیں اور میڈیا چنیں۔ قریبی آلات آن لائن ہوتے ہی نیچے نظر آئیں گے۔',
      'دو پینل والی ترتیب میں آلہ چننے کے لیے اس کی قطار تھپتھپائیں۔ پسندیدہ فہرست میں تبدیلی کے لیے ستارہ اور تفصیلات دیکھنے کے لیے معلومات کا بٹن استعمال کریں۔',
      'دو پینل والے ٹیبلٹ پر آلہ چننے سے پہلے “بھیجیں” تھپتھپائیں تاکہ وصول کنندگان کی فہرست کھلے۔ ایک یا زیادہ آلات چنیں یا فہرست بند کر دیں۔ آپ کا مسودہ برقرار رہے گا۔',
      'پسندیدہ فہرست کھلی ہو تب بھی ٹیبلٹ گھمانے پر منتخب فائلیں اور وصول کنندگان برقرار رہتے ہیں۔',
    ],
    '0.1.0-alpha.6': [
      'کمپیوٹر پر ایک یا زیادہ آلات چننے کے لیے “بھیجیں” پر کلک کریں۔ پہلے سے آلات منتخب ہوں تو منتقلی فوراً شروع ہو جائے گی۔ Kaze اگلی بار کے لیے آپ کا انتخاب یاد رکھے گا۔',
      'کمپیوٹر پر آلہ چننے کے لیے اس کی قطار پر کلک کریں۔ ستارے اور معلومات کے بٹن سے انتخاب بدلے بغیر پسندیدہ فہرست میں تبدیلی یا تفصیلات کا جائزہ لے سکتے ہیں۔',
      'آلے کی تفصیلات، تاریخچے اور ترتیبات کے صفحات پر جانے کی اینیمیشن اب یکساں ہے اور حرکت کم کرنے کی ترتیب کا لحاظ رکھتی ہے۔',
      'منتقلی کے دوران ہر فائل کی پیش رفت دیکھیں۔ نتائج بند کرنے پر جو مواد نہیں بھیجا گیا وہ منتخب رہے گا۔',
      'فائلیں دیکھنے کے لیے تاریخچے میں منتقلی کھولیں۔ بیچ نمبر کے بغیر پرانے ریکارڈ الگ دکھائی دیتے ہیں۔',
      'Android پر موصولہ فائلیں سسٹم کے ڈاؤن لوڈز فولڈر میں محفوظ کریں۔ گیلری سے شیئر کی گئی تصاویر میں آخری تبدیلی کا وقت دستیاب ہو تو برقرار رہتا ہے۔',
      'شیئر کیے گئے لنک سے منتخب فائلیں یا پورا مجموعہ ZIP کی شکل میں ڈاؤن لوڈ کریں۔',
      'چھوٹا اپ ڈیٹ ڈاؤن لوڈ کرنے کے لیے اپنے آلے کے مطابق Android APK منتخب کریں۔',
    ],
    '0.1.0-alpha.5': [
      'کمپیوٹر اور فون پر چپ منک کا آئیکن تلاش کریں۔',
      'ہلکی یا گہری تھیم میں نئے شاہ بلوطی رنگ آزمائیں۔ سسٹم یا اپنی پسند کے رنگ بدلنے کے لیے ترتیبات میں “رنگ” کھول کر Kaze منتخب کریں۔',
      'Android میں تھیم والے آئیکن، فوری ترتیبات اور منتقلی کی اطلاعات میں بھی چپ منک نظر آئے گا۔',
      'macOS پر منتقلی بند کرنے یا نئی منتقلی شروع کرنے سے Dock کے آئیکن سے پچھلا نتیجہ ہٹ جاتا ہے۔',
    ],
    '0.1.0-alpha.4': [
      'فون افقی رکھیں تو فائلیں اور قریبی آلات ساتھ ساتھ دکھائی دیتے ہیں۔ فائلیں اسکرول کرتے وقت بھی بھیجنے کا بٹن سامنے رہتا ہے۔',
      'ٹیبلٹ گھمانے یا تقسیم شدہ منظر کا سائز بدلنے پر فائلوں اور آلات کا انتخاب برقرار رہتا ہے۔ چوڑی ونڈو میں دو پینل نظر آتے ہیں۔',
      'Android سے شیئر کی گئی تصاویر اسکرول کریں۔ چھوٹے پیش نظارے پس منظر میں لوڈ ہوتے رہیں گے۔',
      'شیئرنگ پینل بند کرتے وقت اب کسی اور آلے یا Kaze کی خالی اسکرین کی جھلک نہیں دکھائی دیتی۔',
      'آنے والی فائلیں دیکھتے وقت لمبے نام بھی ایک ہی سطر میں رہتے ہیں۔',
    ],
    '0.1.0-alpha.3': [
      'منتقلی کے صفحے پر پیش رفت دیکھیں اور آلے کی قطار سے منزل کا فولڈر کھولیں۔',
      'اسی صفحے پر آنے والی فائلیں، پیغامات اور لنک دیکھیں۔ کام مکمل ہونے پر پچھلے انتخاب پر واپس آئیں۔',
      'دوسری Android ایپ سے شیئر کرتے وقت وہ ایپ Kaze کے پینل کے پیچھے نظر آتی ہے۔',
      'فائل ایکسپلورر کے **بھیجیں** مینیو میں Kaze تلاش کریں۔',
    ],
    '0.1.0-alpha.2': [
      'کمپیوٹر کی ونڈو کا سائز بدلیں، اسے بڑا کریں یا پہلے جیسا کر لیں۔ قریبی آلات اور منتخب فائلیں ساتھ ساتھ رہیں گی۔',
      'ترتیبات میں **ونڈو کا سائز اور جگہ یاد رکھیں** آن کریں۔ Kaze دوبارہ کھولنے پر ونڈو اپنے پچھلے معمول کے سائز میں کھلے گی۔',
    ],
    '0.1.0-alpha.1': [
      'کمپیوٹر سے فائلیں بھیجیں یا اگلی فائلوں کی وصولی کے لیے فولڈر چنیں۔',
      'فون کی ایپ سے شیئر کریں، انتخاب دیکھیں اور ایک یا زیادہ آلات چنیں۔',
      'اگر ماخذ اور منزل دونوں اس کی سہولت دیتے ہیں تو آخری تبدیلی کا اصل وقت برقرار رہتا ہے۔',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ur extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} میں نیا کیا ہے؟';
  @override
  late final _Translations$whatsNewPage$changes$ur changes = _Translations$whatsNewPage$changes$ur._(_root);
}

// Path: dialogs
class _Translations$dialogs$ur extends Translations$dialogs$en {
  _Translations$dialogs$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ur addFile = _Translations$dialogs$addFile$ur._(_root);
  @override
  late final _Translations$dialogs$openFile$ur openFile = _Translations$dialogs$openFile$ur._(_root);
  @override
  late final _Translations$dialogs$addressInput$ur addressInput = _Translations$dialogs$addressInput$ur._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ur cancelSession = _Translations$dialogs$cancelSession$ur._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ur cannotOpenFile = _Translations$dialogs$cannotOpenFile$ur._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ur encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ur._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ur errorDialog = _Translations$dialogs$errorDialog$ur._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ur favoriteDialog = _Translations$dialogs$favoriteDialog$ur._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ur favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ur._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ur favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ur._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ur fileInfo = _Translations$dialogs$fileInfo$ur._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ur fileNameInput = _Translations$dialogs$fileNameInput$ur._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ur historyClearDialog = _Translations$dialogs$historyClearDialog$ur._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ur localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ur._(_root);
  @override
  late final _Translations$dialogs$messageInput$ur messageInput = _Translations$dialogs$messageInput$ur._(_root);
  @override
  late final _Translations$dialogs$noFiles$ur noFiles = _Translations$dialogs$noFiles$ur._(_root);
  @override
  late final _Translations$dialogs$noPermission$ur noPermission = _Translations$dialogs$noPermission$ur._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ur notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ur._(_root);
  @override
  late final _Translations$dialogs$qr$ur qr = _Translations$dialogs$qr$ur._(_root);
  @override
  late final _Translations$dialogs$quickActions$ur quickActions = _Translations$dialogs$quickActions$ur._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ur quickSaveNotice = _Translations$dialogs$quickSaveNotice$ur._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ur quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ur._(_root);
  @override
  late final _Translations$dialogs$pin$ur pin = _Translations$dialogs$pin$ur._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ur sendModeHelp = _Translations$dialogs$sendModeHelp$ur._(_root);
  @override
  late final _Translations$dialogs$zoom$ur zoom = _Translations$dialogs$zoom$ur._(_root);
}

// Path: sanitization
class _Translations$sanitization$ur extends Translations$sanitization$en {
  _Translations$sanitization$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'فائل کا نام خالی نہیں ہو سکتا';
  @override
  String get invalid => 'فائل کے نام میں غلط حروف ہیں';
}

// Path: tray
class _Translations$tray$ur extends Translations$tray$en {
  _Translations$tray$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze بند کریں';
  @override
  String get closeWindows => 'باہر نکلیں';
}

// Path: web
class _Translations$web$ur extends Translations$web$en {
  _Translations$web$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN درج کریں';
  @override
  String get invalidPin => 'غلط PIN';
  @override
  String get tooManyAttempts => 'بہت زیادہ کوششیں';
  @override
  String get rejected => 'مسترد کر دیا گیا';
  @override
  String get files => 'فائلیں';
  @override
  String get fileName => 'فائل کا نام';
  @override
  String get size => 'سائز';
}

// Path: assetPicker
class _Translations$assetPicker$ur extends Translations$assetPicker$en {
  _Translations$assetPicker$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'تصدیق کریں';
  @override
  String get cancel => 'منسوخ کریں';
  @override
  String get edit => 'ترمیم کریں';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'لوڈ نہیں ہو سکا';
  @override
  String get original => 'اصل';
  @override
  String get preview => 'پیش نظارہ';
  @override
  String get select => 'منتخب کریں';
  @override
  String get emptyList => 'خالی فہرست';
  @override
  String get unSupportedAssetType => 'اس قسم کی فائل کی سہولت نہیں ہے۔';
  @override
  String get unableToAccessAll => 'آلے کی تمام فائلوں تک رسائی نہیں مل سکی';
  @override
  String get viewingLimitedAssetsTip => 'صرف وہ فائلیں اور البمز نظر آئیں گے جن تک ایپ کو رسائی حاصل ہے۔';
  @override
  String get changeAccessibleLimitedAssets => 'دستیاب فائلیں بدلنے کے لیے تھپتھپائیں';
  @override
  String get accessAllTip => 'ایپ کو صرف کچھ فائلوں تک رسائی حاصل ہے۔ سسٹم کی ترتیبات میں جا کر ایپ کو آلے کے تمام میڈیا تک رسائی دیں۔';
  @override
  String get goToSystemSettings => 'سسٹم کی ترتیبات کھولیں';
  @override
  String get accessLimitedAssets => 'محدود رسائی کے ساتھ جاری رکھیں';
  @override
  String get accessiblePathName => 'رسائی پذیر فائلیں';
  @override
  String get sTypeAudioLabel => 'آڈیو';
  @override
  String get sTypeImageLabel => 'تصویر';
  @override
  String get sTypeVideoLabel => 'ویڈیو';
  @override
  String get sTypeOtherLabel => 'دیگر میڈیا';
  @override
  String get sActionPlayHint => 'چلائیں';
  @override
  String get sActionPreviewHint => 'پیش نظارہ کریں';
  @override
  String get sActionSelectHint => 'منتخب کریں';
  @override
  String get sActionSwitchPathLabel => 'راستہ تبدیل کریں';
  @override
  String get sActionUseCameraHint => 'کیمرہ استعمال کریں';
  @override
  String get sNameDurationLabel => 'مدت';
  @override
  String get sUnitAssetCountLabel => 'تعداد';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ur extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'آئی پی:';
  @override
  String get port => 'پورٹ:';
  @override
  String get alias => 'آلے کا نام:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ur extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'ہر بار پوچھیں';
  @override
  String get favorites => 'صرف پسندیدہ آلات';
  @override
  String get on => 'تمام آلات';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ur extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'مواد چنیں';
  @override
  String get contentHint => 'فائلیں، فولڈر، تصاویر یا متن';
  @override
  String get receiverOff => 'وصولی بند ہے';
  @override
  String get stoppingReceiver => 'وصولی بند ہو رہی ہے';
  @override
  String get receiverInUse => 'منتقلی اور شیئرنگ مکمل ہونے پر آپ اسے بدل سکیں گے۔';
  @override
  String get receiverChanged => 'وصولی کی حالت بدل گئی ہے۔ چیک کر کے دوبارہ کوشش کریں۔';
  @override
  String get receiverStopFailed => 'وصولی بند ہونے کی تصدیق نہیں ہو سکی۔';
  @override
  String selected({required Object n}) => 'منتخب تعداد: ${n}';
  @override
  String get clear => 'صاف کریں';
  @override
  String get cleared => 'انتخاب ختم ہو گیا';
  @override
  String get undo => 'واپس لیں';
  @override
  String get newDevice => 'آلہ شامل کریں';
  @override
  String get to => 'وصول کنندہ';
  @override
  String several({required Object n}) => '${n} آلات پر بھیجیں';
  @override
  String get link => 'لنک';
  @override
  String get browse => 'فائلیں دیکھیں';
  @override
  String get browseHint => 'سسٹم کے فائل سلیکٹر سے ایک سے زیادہ فائلیں منتخب کریں';
  @override
  String get folder => 'فولڈر چنیں';
  @override
  String get folderHint => 'اندر کے فولڈروں کی فائلیں بھی شامل کریں';
  @override
  String get emptyFolder => 'اس فولڈر میں بھیجنے کے لیے کوئی فائل نہیں۔';
  @override
  String get receive => 'فائلیں وصول کریں؟';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ur extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'بھیجنے کے لیے تیار';
  @override
  String get empty => 'ابھی کچھ منتخب نہیں کیا';
  @override
  String pasteHint({required Object shortcut}) => 'فائلیں، تصاویر یا متن چسپاں کرنے کے لیے ${shortcut} دبائیں';
  @override
  String get remove => 'انتخاب سے ہٹائیں';
  @override
  String get clear => 'انتخاب ختم کریں';
  @override
  String get title => 'انتخاب';
  @override
  String files({required Object files}) => 'منتخب فائلیں: ${files}';
  @override
  String size({required Object size}) => 'سائز: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ur extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'کیمرہ';
  @override
  String get albums => 'البمز';
  @override
  String get images => 'تصاویر';
  @override
  String get audio => 'آڈیو';
  @override
  String get videos => 'ویڈیوز';
  @override
  String get otherFiles => 'دیگر فائلیں';
  @override
  String get file => 'فائل';
  @override
  String get folder => 'فولڈر';
  @override
  String get media => 'میڈیا';
  @override
  String get text => 'متن';
  @override
  String get app => 'ایپ';
  @override
  String get clipboard => 'کلپ بورڈ';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ur extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'ایک وصول کنندہ';
  @override
  String get multiple => 'متعدد وصول کنندگان';
  @override
  String get link => 'لنک کے ذریعے شیئر کریں';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ur extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'عمومی';
  @override
  String get brightness => 'تھیم';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ur brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ur._(
    _root,
  );
  @override
  String get color => 'رنگ';
  @override
  late final _Translations$settingsTab$general$colorOptions$ur colorOptions = _Translations$settingsTab$general$colorOptions$ur._(_root);
  @override
  String get language => 'زبان';
  @override
  late final _Translations$settingsTab$general$languageOptions$ur languageOptions = _Translations$settingsTab$general$languageOptions$ur._(_root);
  @override
  String get saveWindowPlacement => 'باہر نکلتے وقت ونڈو کی جگہ محفوظ کریں';
  @override
  String get saveWindowPlacementWindows => 'ونڈو کا سائز اور جگہ یاد رکھیں';
  @override
  String get alwaysOnTop => 'ہمیشہ سب سے اوپر';
  @override
  String get alwaysOnTopUnavailable => 'Wayland پر معاونت نہیں ہے';
  @override
  String get minimizeToTray => 'بند کرنے پر سسٹم ٹرے یا مینیو بار میں چھوٹا کر دیں';
  @override
  String get launchAtStartup => 'لاگ ان کے بعد خود بخود شروع کریں';
  @override
  String get launchMinimized => 'خود بخود شروع ہوتے وقت ونڈو چھپا دیں';
  @override
  String get showInContextMenu => 'فائل ایکسپلورر کے مینیو میں Kaze دکھائیں';
  @override
  String get contextMenuHint =>
      'فائلوں پر دایاں کلک کریں اور “بھیجیں” میں سے Kaze چنیں۔ کسی فولڈر میں فائلیں وصول کرنے کے لیے اس میں خالی جگہ پر دایاں کلک کریں۔';
  @override
  String get softwareRendering => 'سافٹ ویئر رینڈرنگ';
  @override
  String get softwareRenderingDescription =>
      'اگر ونڈو خالی رہے، خراب ہو یا شروع ہوتے ہی بند ہو جائے تو استعمال کریں۔ دوبارہ شروع کرنے کے بعد لاگو ہوگا۔';
  @override
  String get animations => 'اینیمیشن';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ur extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'وصول کریں';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'خودکار تکمیل';
  @override
  String get destination => 'محفوظ کرنے کا فولڈر';
  @override
  String get downloads => 'ڈاؤن لوڈز';
  @override
  String get saveToGallery => 'میڈیا کو گیلری میں محفوظ کریں';
  @override
  String get saveToHistory => 'تاریخچے میں محفوظ کریں';
  @override
  String get verifyChecksums => 'فائلیں وصول کرتے وقت چیک سم کی تصدیق کریں';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ur extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'بھیجیں';
  @override
  String get shareViaLinkAutoAccept => '"لنک کے ذریعے شیئر کریں" موڈ میں درخواستیں خود بخود قبول کریں';
  @override
  String get createChecksums => 'فائلیں بھیجتے وقت چیک سم بنائیں';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ur extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'نیٹ ورک';
  @override
  String get needRestart => 'تبدیلیاں لاگو کرنے کے لیے وصولی کی سروس دوبارہ شروع کریں';
  @override
  String get server => 'فائلوں کی وصولی کی سروس';
  @override
  String get alias => 'آلے کا نام';
  @override
  String get deviceType => 'آلے کی قسم';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ur deviceTypes = _Translations$settingsTab$network$deviceTypes$ur._(_root);
  @override
  String get deviceModel => 'آلے کا ماڈل';
  @override
  String get port => 'پورٹ';
  @override
  String get network => 'نیٹ ورک';
  @override
  late final _Translations$settingsTab$network$networkOptions$ur networkOptions = _Translations$settingsTab$network$networkOptions$ur._(_root);
  @override
  String get discoveryTimeout => 'تلاش کا وقت (ملی سیکنڈ)';
  @override
  String get invalidTimeout => 'ملی سیکنڈ میں صفر سے بڑا صحیح عدد درج کریں۔';
  @override
  String get useSystemName => 'سسٹم کا نام استعمال کریں';
  @override
  String get generateRandomAlias => 'آلے کا نام بنائیں';
  @override
  String portWarning({required Object defaultPort}) =>
      'اپنی منتخب کردہ پورٹ استعمال کرنے کی وجہ سے ہو سکتا ہے دوسرے آلات کو یہ آلہ نہ ملے۔ طے شدہ پورٹ ${defaultPort} ہے۔';
  @override
  String get encryption => 'خفیہ کاری';
  @override
  String get multicastGroup => 'ملٹی کاسٹ پتہ';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'اپنا منتخب کردہ ملٹی کاسٹ پتہ استعمال کرنے کی وجہ سے ہو سکتا ہے دوسرے آلات کو یہ آلہ نہ ملے۔ طے شدہ پتہ ${defaultMulticast} ہے۔';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ur extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'دیگر';
  @override
  String get support => 'LocalSend کی حمایت کریں';
  @override
  String get donate => 'عطیہ کریں';
  @override
  String get privacyPolicy => 'رازداری کی پالیسی';
  @override
  String get termsOfUse => 'استعمال کی شرائط';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ur extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'یہ عمل مکمل نہیں ہو سکا۔ اپنی اجازتیں یا فائر وال کی ترتیبات خود چیک کریں۔';
  @override
  String confirm({required Object port}) =>
      'ان قواعد سے تمام نیٹ ورک پروفائلز میں پورٹ ${port} پر آنے والے TCP اور UDP کنکشنز کی اجازت ملے گی۔ Windows منتظم کی اجازت طلب کرے گا۔';
  @override
  String get preview => 'فائر وال کی کمانڈز دیکھیں';
  @override
  String get symptom => 'بھیج سکتے ہیں مگر وصول نہیں کر سکتے';
  @override
  String solution({required Object port}) =>
      'دیکھیں کہ فائر وال Kaze کو پورٹ ${port} پر آنے والے TCP اور UDP کنکشنز قبول کرنے کی اجازت دیتی ہے یا نہیں۔';
  @override
  String get openFirewall => 'فائر وال کی ترتیبات کھولیں';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ur extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'آلہ نہیں مل رہا';
  @override
  String get solution =>
      'دونوں آلات کو ایک ہی مقامی نیٹ ورک سے جوڑیں۔ پورٹ، ملٹی کاسٹ پتے اور خفیہ کاری کی ترتیبات کا موازنہ کریں۔ آلات کی فہرست سے آئی پی پتے کے ذریعے بھی رابطہ کر سکتے ہیں۔';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ur extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'دونوں میں سے کوئی آلہ رابطہ نہیں کر پا رہا';
  @override
  String get solution =>
      'دونوں آلات پر وصولی آن ہونی چاہیے۔ بعض مہمان نیٹ ورک آلات کو الگ رکھتے ہیں۔ ایسا نیٹ ورک آزمائیں جہاں آلات آپس میں رابطہ کر سکیں۔';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ur extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'فائل کھولیں';
  @override
  String get showInFolder => 'فولڈر میں دکھائیں';
  @override
  String get info => 'معلومات';
  @override
  String get deleteFromHistory => 'تاریخچے سے حذف کریں';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ur extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'نام';
  @override
  String get version => 'ورژن';
  @override
  String protocol({required Object version}) => 'پروٹوکول v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ur extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'رابطے کی تفصیلات';
  @override
  String get copy => 'پتہ اور پورٹ کاپی کریں';
  @override
  String get encrypted => 'خفیہ کنکشن';
  @override
  String get unencrypted => 'خفیہ کاری کے بغیر کنکشن';
  @override
  String get mixed => 'بعض پتوں پر خفیہ کاری نہیں ہے';
  @override
  String get unavailable => 'کوئی مقامی پتہ دستیاب نہیں';
  @override
  String get you => 'آپ';
  @override
  String get outgoing => 'اس آلے سے';
  @override
  String get incoming => 'دوسرے آلے سے';
  @override
  String get unreachable => 'کسی بھی پتے پر رابطہ نہیں ہو سکا';
  @override
  String get works => 'کام کر رہا ہے';
  @override
  String get notTested => 'جانچ نہیں ہوئی';
  @override
  String get failed => 'ناکام';
  @override
  String get notSeen => 'نظر نہیں آیا';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ur extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'رابطوں کا تاریخچہ';
  @override
  String get empty => 'ابھی کوئی رابطہ ریکارڈ نہیں ہوا۔';
  @override
  String get refresh => 'تاریخچہ ریفریش کریں';
  @override
  String get copy => 'رابطوں کا تاریخچہ کاپی کریں';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} کے ذریعے ${host} سے رابطہ ہوا';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} کے ذریعے ${host} سے رابطہ نہیں ہو سکا۔ ${error}';
  @override
  String inbound({required Object host, required Object protocol}) => '${host} نے ${protocol} کے ذریعے اس آلے سے رابطہ کیا';
  @override
  String multicastInbound({required Object host}) => '${host} سے ملٹی کاسٹ اعلان موصول ہوا';
}

// Path: progressPage.total
class _Translations$progressPage$total$ur extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ur title = _Translations$progressPage$total$title$ur._(_root);
  @override
  String count({required Object n, required Object curr}) => 'فائلیں: ${n} میں سے ${curr}';
  @override
  String size({required Object n, required Object curr}) => 'سائز: ${n} میں سے ${curr}';
  @override
  String speed({required Object speed}) => 'رفتار: ${speed} فی سیکنڈ';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ur extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    m,
    other: '${m} منٹ',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
    h,
    other: '${h} گھنٹے',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ur extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ur v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ur._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ur extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'انتخاب میں شامل کریں';
  @override
  String get content => 'آپ کیا شامل کرنا چاہتے ہیں؟';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ur extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'فائل کھولیں';
  @override
  String get content => 'کیا آپ موصولہ فائل کھولنا چاہتے ہیں؟';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ur extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'آلے سے رابطہ کریں';
  @override
  String get hashtag => 'ہیش ٹیگ';
  @override
  String get ip => 'آئی پی پتہ';
  @override
  String get recentlyUsed => 'حال ہی میں استعمال ہوا: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ur extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'یہ منتقلی روکیں؟';
  @override
  String get content => 'جن فائلوں کی منتقلی مکمل نہیں ہوئی انہیں دوبارہ بھیجنا ہوگا۔';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ur extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'فائل نہیں کھل سکی';
  @override
  String content({required Object file}) => 'دیکھیں کہ “${file}” کو کہیں اور منتقل کیا گیا ہے، اس کا نام بدلا گیا ہے یا اسے حذف کر دیا گیا ہے۔';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ur extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'خفیہ کاری بند ہے';
  @override
  String get content => 'خفیہ کاری بند ہونے پر منتقلی HTTP کے ذریعے بغیر خفیہ کاری کے ہوتی ہے۔';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ur extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ur extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'پسندیدہ';
  @override
  String get noFavorites => 'ابھی کوئی آلہ پسندیدہ فہرست میں نہیں ہے۔';
  @override
  String get addFavorite => 'شامل کریں';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ur extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'پسندیدہ فہرست سے ہٹائیں';
  @override
  String content({required Object name}) => 'کیا “${name}” کو پسندیدہ فہرست سے ہٹائیں؟';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ur extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'یہ آلہ پہلے ہی پسندیدہ فہرست میں ہے۔ تفصیلات اپ ڈیٹ کرنے کے لیے محفوظ کریں۔';
  @override
  String get titleAdd => 'پسندیدہ میں شامل کریں';
  @override
  String get titleEdit => 'پسندیدہ آلے کی تفصیلات بدلیں';
  @override
  String get name => 'آلے کا نام';
  @override
  String get auto => '(خودکار)';
  @override
  String get ip => 'آئی پی پتہ';
  @override
  String get port => 'پورٹ';
  @override
  String get invalidPort => '1 سے 65535 تک کوئی صحیح عدد درج کریں۔';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ur extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'فائل کی معلومات';
  @override
  String get fileName => 'فائل کا نام:';
  @override
  String get path => 'راستہ:';
  @override
  String get size => 'سائز:';
  @override
  String get sender => 'بھیجنے والا:';
  @override
  String get time => 'وقت:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ur extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'فائل کا نام بدلیں';
  @override
  String original({required Object original}) => 'اصل: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ur extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تاریخچہ صاف کریں';
  @override
  String get content => 'کیا پورا تاریخچہ حذف کرنا ہے؟';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ur extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'ترتیبات نہیں کھل سکیں۔ Kaze کی اجازتیں خود چیک کریں۔';
  @override
  String get title => 'مقامی نیٹ ورک تک رسائی دیں';
  @override
  String get description => 'قریبی آلات تلاش کرنے اور فائلیں منتقل کرنے کے لیے سسٹم کی ترتیبات میں Kaze کو مقامی نیٹ ورک تک رسائی دیں۔';
  @override
  String get gotoSettings => 'ترتیبات کھولیں';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ur extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'پیغام لکھیں';
  @override
  String get multiline => 'متعدد سطریں';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ur extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'کوئی فائل منتخب نہیں کی گئی';
  @override
  String get content => 'براہ کرم کم از کم ایک فائل منتخب کریں۔';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ur extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'اجازت نہیں';
  @override
  String get content => 'رسائی نہیں ملی۔ ترتیبات میں Kaze کی اجازتیں چیک کریں۔';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ur extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'دستیاب نہیں';
  @override
  String get content => 'یہ خصوصیت صرف یہاں دستیاب ہے:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ur extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR کوڈ';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ur extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ایک ساتھ کئی نام بدلیں';
  @override
  String get counter => 'نمبر';
  @override
  String get prefix => 'نام کے شروع میں لگائیں';
  @override
  String get padZero => 'شروع میں صفر لگائیں';
  @override
  String get sortBeforeCount => 'پہلے نام کے لحاظ سے ترتیب دیں';
  @override
  String get random => 'بے ترتیب';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ur extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'اس نیٹ ورک پر کوئی بھی شخص آپ سے پوچھے بغیر فائلیں بھیج سکتا ہے۔';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ur extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze آپ کی پسندیدہ فہرست میں شامل آلات سے فائلیں خود بخود قبول کر لے گا۔',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ur extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ڈاؤن لوڈ لنک کھولنے کے لیے یہ PIN درکار ہوگا۔';
  @override
  String get receiveHint => 'اس آلے کو فائلیں بھیجنے کے لیے بھیجنے والے کو یہ PIN درکار ہوگا۔';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'غلط PIN۔ دوبارہ کوشش کریں۔';
  @override
  String get setTitle => 'PIN مقرر کریں';
  @override
  String get title => 'PIN درج کریں';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ur extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'بھیجنے کے طریقے';
  @override
  String get single => 'ایک آلے پر بھیجیں۔ منتقلی مکمل ہونے کے بعد انتخاب ختم ہو جائے گا۔';
  @override
  String get multiple => 'انتخاب برقرار رکھیں تاکہ وہی مواد مزید آلات پر بھیج سکیں۔';
  @override
  String get link => 'لنک شیئر کریں تاکہ اسی نیٹ ورک پر موجود شخص براؤزر سے منتخب فائلیں ڈاؤن لوڈ کر سکے۔';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ur extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'لنک بڑا کریں';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ur extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'سسٹم';
  @override
  String get dark => 'گہرا';
  @override
  String get light => 'ہلکا';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ur extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'سسٹم';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'حسب ضرورت';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ur extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'سسٹم';
  @override
  String get search => 'زبان تلاش کریں';
  @override
  String get noResults => 'کوئی زبان نہیں ملی';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ur extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'موبائل';
  @override
  String get desktop => 'کمپیوٹر';
  @override
  String get web => 'براؤزر';
  @override
  String get headless => 'کمانڈ لائن';
  @override
  String get server => 'سرور';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ur extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'تمام';
  @override
  String get filtered => 'فلٹر کیا گیا';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ur extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'کل پیش رفت (${time})';
  @override
  String get finishedError => 'خرابی کے ساتھ مکمل ہوا';
  @override
  String get canceledSender => 'بھیجنے والے نے منسوخ کر دیا';
  @override
  String get canceledReceiver => 'وصول کنندہ نے منسوخ کر دیا';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ur extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ur._(TranslationsUr root) : this._root = root, super.internal(root);

  final TranslationsUr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'خفیہ کاری اب منتقلی کو سست نہیں کرتی۔ اگر آپ نے اسے پہلے بند کیا تھا تو اس آلے پر اسے دوبارہ فعال کر دیا گیا ہے۔',
    'پسندیدہ آلات کی درخواستیں اب خودکار طور پر قبول کی جاتی ہیں۔ یہ طے شدہ طور پر فعال ہے اور ترتیبات میں غیر فعال کیا جا سکتا ہے۔',
    'Android پر، منتقلی جاری رہتی ہے جب ایپ پس منظر میں ہو یا اسکرین بند ہو۔ iOS پر، ایپ کو اب بھی پیش منظر میں رہنا ہوگا۔',
  ];
}
