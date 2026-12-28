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
class TranslationsMn extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsMn({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.mn,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <mn>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsMn _root = this; // ignore: unused_field

  @override
  TranslationsMn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMn(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$mn safety = _Translations$safety$mn._(_root);
  @override
  late final _Translations$failures$mn failures = _Translations$failures$mn._(_root);
  @override
  late final _Translations$general$mn general = _Translations$general$mn._(_root);
  @override
  late final _Translations$receiveTab$mn receiveTab = _Translations$receiveTab$mn._(_root);
  @override
  late final _Translations$favoriteDevices$mn favoriteDevices = _Translations$favoriteDevices$mn._(_root);
  @override
  late final _Translations$sendTab$mn sendTab = _Translations$sendTab$mn._(_root);
  @override
  late final _Translations$settingsTab$mn settingsTab = _Translations$settingsTab$mn._(_root);
  @override
  late final _Translations$troubleshootPage$mn troubleshootPage = _Translations$troubleshootPage$mn._(_root);
  @override
  late final _Translations$networkInterfacesPage$mn networkInterfacesPage = _Translations$networkInterfacesPage$mn._(_root);
  @override
  late final _Translations$receiveHistoryPage$mn receiveHistoryPage = _Translations$receiveHistoryPage$mn._(_root);
  @override
  late final _Translations$apkPickerPage$mn apkPickerPage = _Translations$apkPickerPage$mn._(_root);
  @override
  late final _Translations$deviceDetailsPage$mn deviceDetailsPage = _Translations$deviceDetailsPage$mn._(_root);
  @override
  late final _Translations$verifyPage$mn verifyPage = _Translations$verifyPage$mn._(_root);
  @override
  late final _Translations$receivePage$mn receivePage = _Translations$receivePage$mn._(_root);
  @override
  late final _Translations$receiveOptionsPage$mn receiveOptionsPage = _Translations$receiveOptionsPage$mn._(_root);
  @override
  late final _Translations$sendPage$mn sendPage = _Translations$sendPage$mn._(_root);
  @override
  late final _Translations$progressPage$mn progressPage = _Translations$progressPage$mn._(_root);
  @override
  late final _Translations$webSharePage$mn webSharePage = _Translations$webSharePage$mn._(_root);
  @override
  late final _Translations$webReceivePage$mn webReceivePage = _Translations$webReceivePage$mn._(_root);
  @override
  late final _Translations$aboutPage$mn aboutPage = _Translations$aboutPage$mn._(_root);
  @override
  late final _Translations$donationPage$mn donationPage = _Translations$donationPage$mn._(_root);
  @override
  late final _Translations$diagnostics$mn diagnostics = _Translations$diagnostics$mn._(_root);
  @override
  late final _Translations$changelogPage$mn changelogPage = _Translations$changelogPage$mn._(_root);
  @override
  late final _Translations$whatsNewPage$mn whatsNewPage = _Translations$whatsNewPage$mn._(_root);
  @override
  late final _Translations$dialogs$mn dialogs = _Translations$dialogs$mn._(_root);
  @override
  late final _Translations$sanitization$mn sanitization = _Translations$sanitization$mn._(_root);
  @override
  late final _Translations$tray$mn tray = _Translations$tray$mn._(_root);
  @override
  late final _Translations$web$mn web = _Translations$web$mn._(_root);
  @override
  late final _Translations$assetPicker$mn assetPicker = _Translations$assetPicker$mn._(_root);
}

// Path: safety
class _Translations$safety$mn extends Translations$safety$en {
  _Translations$safety$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Баталгаажаагүй төхөөрөмж';
  @override
  String get review => 'Хүлээн авахаасаа өмнө эх сурвалжийг шалгана уу';
  @override
  String get manual => 'Файл удирдах аппдаа нээнэ үү';
  @override
  String get manualHint => 'Kaze файлыг хадгалсан ч ажиллуулахгүй. Нээхээсээ өмнө файлын нэр, эх сурвалжийг шалгана уу.';
}

// Path: failures
class _Translations$failures$mn extends Translations$failures$en {
  _Translations$failures$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Түүхийг шинэчилж чадсангүй. Дахин оролдоно уу.';
  @override
  String get deviceName => 'Төхөөрөмжийн нэрийг авч чадсангүй. Нэр оруулах эсвэл санамсаргүй нэр үүсгэнэ үү.';
  @override
  String get setting => 'Тохиргоог хадгалж чадсангүй. Дахин оролдоно уу.';
  @override
  String get pinLimit => 'Дахин илгээхээсээ өмнө хүлээн авагчаас PIN кодоо шалгаж, хүлээн авах үйлчилгээг дахин эхлүүлэхийг хүснэ үү.';
  @override
  String get clipboardRead => 'Түр санах ойг уншиж чадсангүй. Дахин хуулаад оролдоно уу.';
  @override
  String get clipboardWrite => 'Түр санах ойг шинэчилж чадсангүй';
  @override
  String get clipboardWriteHint => 'Kaze хүлээн авсан. Шилжүүлгийн цонхноос хуулна уу.';
  @override
  String get clipboardRevoked => 'Энэ төхөөрөмжтэй түр санах ойг синк хийхийг унтраасан. Ердийн аргаар илгээхийн тулд шинэ шилжүүлэг эхлүүлнэ үү.';
  @override
  String get clipboardMissing => 'Хуулсан файлд хандах боломжгүй болсон. Дахин хуулна уу.';
  @override
  String get unreachable => 'Хүлээн авах төхөөрөмжтэй холбогдож чадсангүй';
  @override
  String get unreachableHint => 'Хоёр төхөөрөмжийг нэг сүлжээнд холбоно уу. Нөгөө төхөөрөмж дээр Kaze-г нээгээд хүлээн авах горимыг асаана уу.';
  @override
  String get address => 'Энэ төхөөрөмжтэй холбогдож чадсангүй';
  @override
  String get addressHint => 'Хаяг, портоо шалгаад нөгөө төхөөрөмж хүлээн авахад бэлэн эсэхийг нягтална уу.';
  @override
  String get localAddress => 'Энэ нь таны төхөөрөмжийн хаяг байна';
  @override
  String get localAddressHint => 'Холбогдох төхөөрөмжийнхөө хаягийг оруулна уу.';
  @override
  String get identity => 'Төхөөрөмжийг баталгаажуулж чадсангүй';
  @override
  String get identityHint => 'Нөгөө хүнтэйгээ төхөөрөмжийн мэдээллийг тулгаж шалгаад төхөөрөмжөө дахин сонгоно уу.';
  @override
  String get timeout => 'Холболт хүлээх хугацаа дууслаа';
  @override
  String get timeoutHint => 'Хоёр төхөөрөмжийн холболтыг шалгаад дахин оролдоно уу.';
  @override
  String get interrupted => 'Шилжүүлэг тасарлаа';
  @override
  String get interruptedHint => 'Ямар файлууд ирснийг шалгана уу. Холболт сэргэхэд илгээгч дутуу файлуудыг дахин илгээж болно.';
  @override
  String get busy => 'Өмнөх шилжүүлэг дуусаж байна';
  @override
  String get busyHint => 'Түр хүлээгээд дахин оролдоно уу.';
  @override
  String get expired => 'Хүсэлтийн хугацаа дууслаа';
  @override
  String get expiredHint => 'Файлуудыг дахин илгээхийг илгээгчээс хүснэ үү.';
  @override
  String get checksum => 'Файлын шалгалт амжилтгүй боллоо';
  @override
  String get checksumHint => 'Хүлээн авсан өгөгдөл эх файлтай тохирохгүй байна. Дахин шилжүүлнэ үү.';
  @override
  String get storage => 'Сул зай хүрэлцэхгүй байна';
  @override
  String get storageHint => 'Зай гаргах эсвэл өөр хавтас сонгоод дутуу файлуудыг дахин илгээхийг илгээгчээс хүснэ үү.';
  @override
  String get save => 'Файлыг хадгалж чадсангүй';
  @override
  String get saveHint => 'Хадгалах хавтас, бичих эрхээ шалгаад дахин оролдохыг илгээгчээс хүснэ үү.';
  @override
  String get unreadable => 'Файлыг уншиж чадсангүй';
  @override
  String get unreadableHint => 'Файл байрандаа байгаа эсэхийг шалгаад дахин сонгоно уу.';
  @override
  String get send => 'Илгээж дуусгаж чадсангүй';
  @override
  String get sendHint => 'Сонгосон файлууд болон хүлээн авах төхөөрөмжийг шалгаад дахин оролдоно уу.';
  @override
  String get receive => 'Бүрэн хүлээн авч чадсангүй';
  @override
  String get receiveHint => 'Хадгалах хавтас, сүлжээний холболтоо шалгаад дахин оролдохыг илгээгчээс хүснэ үү.';
  @override
  String get notSent => 'Илгээгээгүй';
  @override
  String get notReceived => 'Хүлээн аваагүй';
  @override
  String get unconfirmed => 'Хүрсэн эсэхийг баталгаажуулж чадсангүй';
  @override
  String get unconfirmedHint => 'Дахин илгээхээсээ өмнө файлууд нөгөө төхөөрөмжид очсон эсэхийг шалгана уу.';
  @override
  String get startup => 'Kaze-г эхлүүлж чадсангүй';
  @override
  String get startupHint => 'Kaze-г хаагаад дахин нээнэ үү.';
  @override
  String get receiver => 'Хүлээн авах горимыг асааж чадсангүй. Сүлжээ, портын тохиргоог шалгаад дахин оролдоно уу.';
  @override
  String get folder => 'Хавтсыг нээж чадсангүй. Байрандаа байгаа эсэхийг шалгана уу.';
  @override
  String get gallery => 'Зургийг нээж чадсангүй. Хадгалсан зүйлсээ зургийн сангаас харна уу.';
  @override
  String get destination => 'Энэ хавтаст хадгалах боломжгүй. Өөр хавтас сонгоно уу.';
  @override
  String get copy => 'Түр санах ойд хуулж чадсангүй. Дахин оролдоно уу.';
  @override
  String get openLink => 'Холбоосыг нээж чадсангүй. Хаягийг нь шалгах эсвэл хөтөч рүүгээ хуулна уу.';
  @override
  String get logs => 'Холболтын түүхийг ачаалж чадсангүй';
  @override
  String get refreshLogs => 'Шинэчилж чадсангүй. Өмнөх бүртгэлийг харуулж байна.';
  @override
  String get shareLink => 'Сүлжээгээ шалгаж, хүлээн авах горим асаалттай эсэхийг нягтлаад дахин оролдоно уу.';
  @override
  String get share => 'Сонгосон зүйлсийг хуваалцаж чадсангүй. Файлууд эсвэл төхөөрөмжөө дахин сонгоно уу.';
  @override
  String get favorite => 'Дуртай төхөөрөмжүүдийн жагсаалтыг шинэчилж чадсангүй. Дахин оролдоно уу.';
  @override
  String get nickname => 'Хоч нэрийг хадгалж чадсангүй. Дахин оролдоно уу.';
  @override
  String get summary => 'Шилжүүлэг дуусаагүй';
}

// Path: general
class _Translations$general$mn extends Translations$general$en {
  _Translations$general$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Зөвшөөрөх';
  @override
  String get accepted => 'Зөвшөөрсөн';
  @override
  String get add => 'Нэмэх';
  @override
  String get advanced => 'Нэмэлт';
  @override
  String get cancel => 'Цуцлах';
  @override
  String get close => 'Хаах';
  @override
  String get confirm => 'Баталгаажуулах';
  @override
  String get continueStr => 'Үргэлжлүүлэх';
  @override
  String get copy => 'Хуулах';
  @override
  String get copiedToClipboard => 'Түр санах ойд хууллаа';
  @override
  String get decline => 'Татгалзах';
  @override
  String get done => 'Болсон';
  @override
  String get delete => 'Устгах';
  @override
  String get edit => 'Өөрчлөх';
  @override
  String get error => 'Алдаа';
  @override
  String get example => 'Жишээ';
  @override
  String get files => 'Файлууд';
  @override
  String get finished => 'Дууссан';
  @override
  String get hide => 'Нуух';
  @override
  String get off => 'Унтраалттай';
  @override
  String get offline => 'Оффлайн';
  @override
  String get on => 'Асаалттай';
  @override
  String get online => 'Онлайн';
  @override
  String get open => 'Нээх';
  @override
  String get queue => 'Дараалал';
  @override
  String get quickSave => 'Шууд хадгалах';
  @override
  String get quickSaveFromFavorites => 'Дуртай төхөөрөмжөөс шууд хадгалах';
  @override
  String get renamed => 'Дахин нэрлэсэн';
  @override
  String get reset => 'Өөрчлөлтүүдийг буцаах';
  @override
  String get restart => 'Дахин ачаалах';
  @override
  String get settings => 'Тохиргоо';
  @override
  String get skipped => 'Алгассан';
  @override
  String get start => 'Эхлэх';
  @override
  String get stop => 'Зогсоох';
  @override
  String get save => 'Хадгалах';
  @override
  String get unchanged => 'Өөрчлөгдөөгүй';
  @override
  String get unknown => 'Үл мэдэгдэх';
  @override
  String get noItemInClipboard => 'Түр санах ой хоосон байна.';
}

// Path: receiveTab
class _Translations$receiveTab$mn extends Translations$receiveTab$en {
  _Translations$receiveTab$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Хүлээн авах';
  @override
  late final _Translations$receiveTab$infoBox$mn infoBox = _Translations$receiveTab$infoBox$mn._(_root);
  @override
  late final _Translations$receiveTab$quickSave$mn quickSave = _Translations$receiveTab$quickSave$mn._(_root);
  @override
  String get link => 'Холбоосоор хүлээн авах';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$mn extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Дуртай төхөөрөмжүүд';
  @override
  String get other => 'Бусад төхөөрөмж';
  @override
  String get missing => 'Олдсонгүй';
  @override
  String offlineGroup({required Object n}) => 'Олдоогүй дуртай төхөөрөмжүүд (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} төхөөрөмжид холбогдож чадсангүй';
  @override
  String get reconnect => 'Дахин холбогдох';
  @override
  String get refresh => 'Олдоогүй дуртай төхөөрөмжүүдийг дахин хайх';
  @override
  String get remembered => 'Дахин холбогдоход энэ төхөөрөмжийн сонголт сэргэнэ.';
  @override
  String get connect => 'Холбогдох';
  @override
  String get save => 'Дуртайд бас нэмэх';
  @override
  String get update => 'Хаягийг шинэчлээд сонгох';
  @override
  String get removeFavorite => 'Дуртайгаас хасах';
  @override
  String get ipRequired => 'IP хаяг оруулна уу.';
  @override
  String get sticky => 'Дахин холбогдох үед Kaze анхны төхөөрөмж мөн эсэхийг шалгана. Хаягийг өөрчилсөн ч дуртай төхөөрөмж солигдохгүй.';
  @override
  String get fullAddress => 'IP хаягийг бүтнээр нь оруулах';
  @override
  String get shortAddress => 'IP хаягийн сүүлийн хэсгийг л оруулах';
  @override
  String get editAddress => 'Хаягийг засах';
  @override
  String get saveAndSelect => 'Дуртайд нэмээд сонгох';
  @override
  String get check => 'Төхөөрөмжийг шалгах';
  @override
  String get checkHint => 'Дуртайд нэмэхээсээ өмнө төхөөрөмжийн нэр, хаягийг шалгана уу.';
  @override
  String get updateHint => 'Энэ төхөөрөмжийг дуртайд нэмсэн байна. Хаягийг шинэчилсэн ч хоч нэр хэвээр үлдэнэ.';
}

// Path: sendTab
class _Translations$sendTab$mn extends Translations$sendTab$en {
  _Translations$sendTab$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Сонгосон зүйлсийг нэмэхэд зай хүрэлцэхгүй байна. Энэ төхөөрөмж дээр зай гаргаад дахин оролдоно уу.';
  @override
  String get readFailed => 'Сонгосон зүйлсийг уншиж чадсангүй. Ашиглах боломжтой эсэхийг шалгаад дахин сонгоно уу.';
  @override
  String get mediaFailed => 'Зургийн санг нээж чадсангүй. Дахин оролдох эсвэл файл сонгоно уу.';
  @override
  late final _Translations$sendTab$mobile$mn mobile = _Translations$sendTab$mobile$mn._(_root);
  @override
  String get ready => 'Хүлээн авахад бэлэн';
  @override
  String get startingReceiver => 'Хүлээн авах горимыг асааж байна';
  @override
  String get replaceContent => 'Сонголтыг солих';
  @override
  String get dropToReplace => 'Одоогийн сонголтыг солихын тулд энд тавина уу';
  @override
  String get noDevices => 'Ойролцоо төхөөрөмж алга';
  @override
  String get chooseDevice => 'Төхөөрөмж сонгох';
  @override
  String get connectByIp => 'IP хаягаар холбогдох';
  @override
  String get preparingShare => 'Хуваалцах зүйлсийг бэлдэж байна';
  @override
  String get connecting => 'Төхөөрөмжтэй холбогдож байна';
  @override
  String get scanning => 'Ойролцоох төхөөрөмжүүдийг хайж байна…';
  @override
  String get discoveryHint => 'Хоёр төхөөрөмж дээр Kaze-г нээгээд нэг сүлжээнд холбоно уу.';
  @override
  String sendTo({required Object device}) => '${device} рүү илгээх';
  @override
  String get ipSuffix => 'Сүүлийн октет';
  @override
  String get dropHere => 'Файл эсвэл хавтсаа энд чирж тавина уу';
  @override
  String get selectFiles => 'Файл сонгох';
  @override
  String get receiveHere => 'Дараагийн багцыг энд авах';
  @override
  String get currentBatch => 'Сүүлд хүлээн авсан';
  @override
  String get nextBatch => 'Дараагийн багцыг хадгалах хавтас';
  @override
  String get restoreFolder => 'Өгөгдмөл хавтас ашиглах';
  @override
  String get invalidFolder => 'Дараагийн шилжүүлэгт одоо байгаа хавтаснуудаас нэгийг сонгоно уу.';
  @override
  String get shareFailed => 'Хуваалцсан зарим файлыг нээж чадсангүй. Kaze дотроос дахин сонгоно уу.';
  @override
  String get pickerFailed => 'Системийн файл сонгох цонхыг нээж чадсангүй. Файл удирдах аппынхаа хуваалцах цэснээс Kaze-г сонгоно уу.';
  @override
  String get unreadableSelection => 'Сонгосон зарим файлыг уншиж чадсангүй. Дахин сонгоно уу.';
  @override
  String get cameraFailed => 'Зураг авч чадсангүй. Дахин оролдох эсвэл «Цомгууд» хэсгээс зураг сонгоно уу.';
  @override
  String get transfers => 'Шилжүүлгүүд';
  @override
  String get chooseContent => 'Илгээх зүйлээ сонгох';
  @override
  String get transfer => 'Шилжүүлэг';
  @override
  String get attribution => 'Kaze-г LocalSend дээр суурилан бүтээсэн. Cedarflake бие даан хөгжүүлдэг.';
  @override
  String get title => 'Илгээх';
  @override
  late final _Translations$sendTab$selection$mn selection = _Translations$sendTab$selection$mn._(_root);
  @override
  late final _Translations$sendTab$picker$mn picker = _Translations$sendTab$picker$mn._(_root);
  @override
  String get shareIntentInfo => 'Та өөрийн төхөөрөмжийн "Хуваалцах" цэсийг ашиглан файлуудаа хялбар сонгох боломжтой.';
  @override
  String get nearbyDevices => 'Ойролцоо төхөөрөмжүүд';
  @override
  String get thisDevice => 'Энэ төхөөрөмж';
  @override
  String get scan => 'Төхөөрөмжүүд хайх';
  @override
  String get manualSending => 'Гараар илгээх';
  @override
  String get sendMode => 'Илгээх горим';
  @override
  late final _Translations$sendTab$sendModes$mn sendModes = _Translations$sendTab$sendModes$mn._(_root);
  @override
  String get sendModeHelp => 'Тайлбар';
  @override
  String get help => 'Хоёр төхөөрөмж нэг сүлжээнд холбогдсон эсэхийг шалгана уу.';
  @override
  String get placeItems => 'Хуваалцах зүйлсээ орулна уу.';
}

// Path: settingsTab
class _Translations$settingsTab$mn extends Translations$settingsTab$en {
  _Translations$settingsTab$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тохиргоо';
  @override
  late final _Translations$settingsTab$general$mn general = _Translations$settingsTab$general$mn._(_root);
  @override
  late final _Translations$settingsTab$receive$mn receive = _Translations$settingsTab$receive$mn._(_root);
  @override
  late final _Translations$settingsTab$send$mn send = _Translations$settingsTab$send$mn._(_root);
  @override
  late final _Translations$settingsTab$network$mn network = _Translations$settingsTab$network$mn._(_root);
  @override
  late final _Translations$settingsTab$other$mn other = _Translations$settingsTab$other$mn._(_root);
  @override
  String get advancedSettings => 'Нэмэлт тохиргоо';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$mn extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Асуудал илрүүлэх';
  @override
  String get subTitle => 'Эдгээр тохиргоог хоёр төхөөрөмж дээр харьцуулна уу.';
  @override
  String get solution => 'Шийдэл:';
  @override
  String get fixButton => 'Ирэх холболтыг зөвшөөрөх';
  @override
  late final _Translations$troubleshootPage$firewall$mn firewall = _Translations$troubleshootPage$firewall$mn._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$mn noDiscovery = _Translations$troubleshootPage$noDiscovery$mn._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$mn noConnection = _Translations$troubleshootPage$noConnection$mn._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$mn extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сүлжээний интерфэйсүүд';
  @override
  String get info =>
      'Kaze анхдагчаар бүх боломжтой сүлжээг ашигладаг. Хасах сүлжээгээ сонгоод өөрчлөлтийг хэрэгжүүлэхийн тулд хүлээн авах горимыг дахин асаана уу.';
  @override
  String get preview => 'Урьдчилан харах';
  @override
  String get whitelist => 'Цагаан жагсаалт';
  @override
  String get blacklist => 'Хар жагсаалт';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$mn extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Хэсэгчлэн дууссан';
  @override
  String get timedOut => 'Хугацаа дууссан';
  @override
  String get declined => 'Татгалзсан';
  @override
  String get withdrawn => 'Буцаан татсан';
  @override
  String get canceled => 'Цуцалсан';
  @override
  String get failed => 'Амжилтгүй';
  @override
  String get clipboardFile => 'Түр санах ойн файл';
  @override
  String get clipboardExpired => 'Түр санах ойн файлын хадгалах хугацаа дууссан';
  @override
  String get earlier => 'Өмнөх бүртгэлүүд';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    n,
    one: '${n} зүйл',
    other: '${n} зүйл',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    n,
    one: '${n} шилжүүлэг',
    other: '${n} шилжүүлэг',
  );
  @override
  String get title => 'Түүх';
  @override
  String get openFolder => 'Хавтас нээх';
  @override
  String get deleteHistory => 'Түүх устгах';
  @override
  String get empty => 'Одоогоор шилжүүлэг алга';
  @override
  String get hint => 'Илгээсэн болон хүлээн авсан файл, зурвас энд харагдана.';
  @override
  String get disabledHint => 'Шинэ шилжүүлгүүдийг бүртгэхийн тулд тохиргооноос «Түүхэнд хадгалах»-ыг асаана уу.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$mn entryActions = _Translations$receiveHistoryPage$entryActions$mn._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$mn extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Аппууд (APK)';
  @override
  String get excludeSystemApps => 'Системийн аппуудыг хасах';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Нээх боломжгүй аппуудыг хасах';
  @override
  String get filters => 'Апп шүүх';
  @override
  String get noResults => 'Тохирох апп олдсонгүй';
  @override
  String get loadFailed => 'Аппын жагсаалтыг ачаалж чадсангүй';
  @override
  String apps({required Object n}) => '${n} апп';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$mn extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Түр санах ойг синк хийх';
  @override
  String get clipboardSyncHint =>
      'Хоёр төхөөрөмж дээр синк хийх горим асаалттай үед түр санах ойгоос илгээвэл нөгөө төхөөрөмжийн түр санах ойн агуулга солигдоно. Kaze файлуудыг 24 цаг хадгална.';
  @override
  String get clipboardNotSaved => 'Тохиргоог хадгалж чадсангүй. Синк хийх горим унтраалттай байна.';
  @override
  String get clipboardRevokePending => 'Синк хийх горим одоогоор унтраалттай. Kaze-г дахин эхлүүлэхээсээ өмнө тохиргоог дахин хадгалж үзнэ үү.';
  @override
  String get clipboardUnavailable => 'Баталгаажсан, шифрлэсэн холболт шаардлагатай.';
  @override
  String get title => 'Төхөөрөмжийн дэлгэрэнгүй';
  @override
  String get nickname => 'Хоч нэр';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Зөвхөн энэ төхөөрөмж дээр харагдана. Төхөөрөмжийн нэрийг ашиглах бол хоосон үлдээнэ үү.';
  @override
  String get favorite => 'Дуртай';
  @override
  String get verify => 'Төхөөрөмжийг баталгаажуулах';
  @override
  String get verifyHint => 'Хоёр төхөөрөмж дээрх дүрс эсвэл тоон хээ таарч байгаа эсэхийг шалгана уу.';
  @override
  late final _Translations$deviceDetailsPage$info$mn info = _Translations$deviceDetailsPage$info$mn._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$mn channels = _Translations$deviceDetailsPage$channels$mn._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$mn logs = _Translations$deviceDetailsPage$logs$mn._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$mn extends Translations$verifyPage$en {
  _Translations$verifyPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Баталгаажуулах';
  @override
  String get icons => 'Дүрс';
  @override
  String get text => 'Бичвэр';
  @override
  String get question => 'Нөгөө төхөөрөмж дээр адилхан харагдаж байна уу?';
}

// Path: receivePage
class _Translations$receivePage$mn extends Translations$receivePage$en {
  _Translations$receivePage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Хүлээн авсныг баталгаажуулж чадсангүй. Файл хүлээн авах горимыг дахин асаагаад илгээгчээс дахин оролдохыг хүснэ үү.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    n,
    one: 'танд ${n} файл илгээхийг хүсэж байна',
    other: 'танд ${n} файл илгээхийг хүсэж байна',
  );
  @override
  String get subTitleMessage => 'танд зурвас илгээлээ:';
  @override
  String get subTitleLink => 'танд холбоос илгээлээ:';
  @override
  String get canceled => 'Илгээгч хүсэлтийг цуцалсан байна.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$mn extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Хүлээн авахгүй';
  @override
  String selected({required Object total, required Object selected}) => '${total}-аас ${selected} сонгосон';
  @override
  String get title => 'Хүлээн авах сонголтууд';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Аппын хавтас';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Хавтсууд байгаа учир автоматаар унтраалаа.';
}

// Path: sendPage
class _Translations$sendPage$mn extends Translations$sendPage$en {
  _Translations$sendPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Шалгах нийлбэрийг тооцоолж байна (${curr} / ${n})';
  @override
  String get waiting => 'Хүлээн авагчийг хүлээж байна';
  @override
  String get rejected => 'Хүлээн авагч хүсэлтээс татгалзлаа.';
  @override
  String get tooManyAttempts => 'PIN код оруулах оролдлогын тоо хэтэрлээ';
  @override
  String get busy => 'Хүлээн авагч өөр хүсэлт авсан тул завгүй байна.';
}

// Path: progressPage
class _Translations$progressPage$mn extends Translations$progressPage$en {
  _Translations$progressPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Файлуудыг хүлээн авлаа';
  @override
  String get sent => 'Файлуудыг илгээлээ';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    n,
    one: '${n} файл',
    other: '${n} файл',
  );
  @override
  String get retry => 'Дахин оролдох';
  @override
  String get titleSending => 'Файлууд илгээж байна';
  @override
  String get titleReceiving => 'Файлуудыг хүлээн авч байна';
  @override
  String get savedToGallery => 'Зургийн санд хадгаллаа';
  @override
  late final _Translations$progressPage$total$mn total = _Translations$progressPage$total$mn._(_root);
  @override
  late final _Translations$progressPage$remainingTime$mn remainingTime = _Translations$progressPage$remainingTime$mn._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$mn extends Translations$webSharePage$en {
  _Translations$webSharePage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Линкээр хуваалцах';
  @override
  String get loading => 'Татах холбоосыг бэлдэж байна';
  @override
  String get stopping => 'Холбоосоор хуваалцахыг зогсоож байна';
  @override
  String get error => 'Татах холбоосыг бэлдэж чадсангүй';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    n,
    one: 'Энэ холбоосыг хөтчөөрөө нээнэ үү',
    other: 'Эдгээр холбоосын аль нэгийг хөтчөөрөө нээнэ үү',
  );
  @override
  String get requests => 'Хүсэлтүүд';
  @override
  String get noRequests => 'Одоогоор хүсэлт байхгүй байна.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Хүсэлтийг автоматаар авах';
  @override
  String get requirePin => 'PIN код ашиглах';
  @override
  String pinHint({required Object pin}) => 'PIN код: ${pin}';
  @override
  String get encryptionHint => 'Kaze өөрөө гарын үсэг зурсан гэрчилгээ ашигладаг. Хөтөч танаас баталгаажуулахыг хүсэж магадгүй.';
  @override
  String pendingRequests({required Object n}) => 'Хүлээгдэж буй хүсэлт: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$mn extends Translations$webReceivePage$en {
  _Translations$webReceivePage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Холбоосоор хүлээн авах';
}

// Path: aboutPage
class _Translations$aboutPage$mn extends Translations$aboutPage$en {
  _Translations$aboutPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze-ийн тухай';
  @override
  List<String> get description => [
    'Kaze нь нэг дотоод сүлжээнд холбогдсон төхөөрөмжүүдийн хооронд файл, хавтас, бичвэр дамжуулна. Бүртгэл, интернэт холболт шаардлагагүй.',
  ];
  @override
  String get author => 'Зохиогч';
  @override
  String get contributors => 'Хувь нэмэр оруулсан хүмүүс';
  @override
  String get packagers => 'Багцлагчид';
  @override
  String get translators => 'Орчуулагчид';
  @override
  String get licenses => 'Нээлттэй эхийн лицензүүд';
  @override
  String get diagnostics => 'Оношилгоо';
  @override
  String get project => 'GitHub дээрх Kaze';
  @override
  String get credits => 'LocalSend-ийн бүтээгчид';
}

// Path: donationPage
class _Translations$donationPage$mn extends Translations$donationPage$en {
  _Translations$donationPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Хандив';
  @override
  String get info =>
      'LocalSend нь үнэ төлбөргүй, нээлттэй эх сурвалжтай бөгөөд ямар ч зар сурталчилгаагүй. Хэрэв энэ програм таалагдсан бол хандивын мөнгөөр хөгжлийг дэмжих боломжтой.';
  @override
  String donate({required Object amount}) => '${amount} аар хандивлах';
  @override
  String get thanks => 'Маш их баярлалаа!';
  @override
  String get restore => 'Буцаах';
}

// Path: diagnostics
class _Translations$diagnostics$mn extends Translations$diagnostics$en {
  _Translations$diagnostics$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Алдаа засах горим';
  @override
  String get portableMode => 'Зөөврийн горим';
  @override
  String get executable => 'Ажиллуулах файлын зам';
  @override
  String get workingDirectory => 'Ажлын хавтас';
  @override
  String get settingsPath => 'Тохиргооны файл';
  @override
  String get arguments => 'Эхлүүлэх параметрүүд';
  @override
  String get discovery => 'Төхөөрөмж хайх';
  @override
  String get httpLogs => 'HTTP бүртгэл';
  @override
  String get copyLogs => 'Бүх бүртгэлийг хуулах';
  @override
  String get clearLogs => 'Бүртгэл цэвэрлэх';
  @override
  String get clearSettings => 'Тохиргоо цэвэрлэх';
  @override
  String get clearWarning => 'Тохиргоо, дуртай төхөөрөмжүүд, түүх болон төхөөрөмжийн таних мэдээлэл устна. Дараа нь Kaze-г дахин эхлүүлнэ үү.';
  @override
  String get resetIdentity => 'Төхөөрөмжийн таних мэдээллийг шинэчлэх';
  @override
  String get resetWarning => 'Kaze энэ төхөөрөмжид шинэ таних мэдээлэл үүсгэнэ. Бусад төхөөрөмж үүнийг дахин баталгаажуулах шаардлагатай.';
  @override
  String get fingerprint => 'Сертификатын хурууны хээ (SHA-256)';
  @override
  String get certificate => 'Сертификат';
  @override
  String get publicKey => 'Нийтийн түлхүүр';
}

// Path: changelogPage
class _Translations$changelogPage$mn extends Translations$changelogPage$en {
  _Translations$changelogPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Өөрчлөлтийн түүхийг ачаалж чадсангүй.';
  @override
  String get translation => 'Орчуулга';
  @override
  String get mobile => 'Хөдөлгөөнт төхөөрөмж';
  @override
  String get desktop => 'Компьютер';
  @override
  String get breaking => 'Өмнөх хувилбартай нийцэхгүй өөрчлөлт';
  @override
  String get other => 'Бусад өөрчлөлт';
  @override
  String get fixes => 'Алдааны засвар';
  @override
  String get performance => 'Гүйцэтгэл';
  @override
  String get security => 'Аюулгүй байдал';
  @override
  String get features => 'Шинэ боломжууд';
  @override
  String get title => 'Өөрчлөлтийн түүх';
  @override
  String get preview => 'Kaze-ийн урьдчилсан хувилбар';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Файл удирдлагаас дараагийн багц файлыг хүлээн авах хавтсаа сонгоно уу.',
      'Android аппын хуваалцах цэсээр эсвэл Kaze дотроос файл сонгож хэд хэдэн төхөөрөмжид илгээнэ үү.',
      'Эх үүсвэр болон хадгалах байршил хоёулаа дэмждэг бол Kaze файлд өөрчлөлт оруулсан анхны цагийг хадгална.',
    ],
    '0.1.0-beta.1': [
      'Дуртай төхөөрөмжүүд сүлжээнд холбогдоогүй үед ч харагдана. Файлыг зөвхөн сонгосон төхөөрөмжүүдээс сүлжээнд холбогдсон руу нь илгээнэ.',
      'IP хаягаар холбогдохдоо од дээр дарж төхөөрөмжийг шалгаад дуртай төхөөрөмжүүддээ нэмээрэй.',
      'Утас эсвэл таблет дээр хүлээн авагчийн нэрийн хажуу дахь сумыг товшиж төхөөрөмжөө солино уу. Файлын сонголт хэвээр үлдэнэ.',
      'Хуваалцсан файлуудын заримыг нээх боломжгүй бол Kaze танд мэдэгдэнэ. Бусад файлыг илгээхэд бэлэн хэвээр байна.',
    ],
    '0.1.0-alpha.8': [
      'Утасныхаа дэлгэцийн дээд талд буй төхөөрөмжийн дүрсийг товшоод сүлжээний мэдээллээ харах, хүлээн авах горимыг асаах эсвэл унтраах боломжтой.',
      'Хоёр төхөөрөмж тус бүр дээр нөгөөгийнх нь мэдээллийг нээж «Түр санах ойг синк хийх»-ийг асаана уу. «Түр санах ой» хэсгээс бичвэр эсвэл дэмждэг файлыг илгээгээд нөгөө төхөөрөмж дээр буулгана уу. Зөвхөн хуулснаар юу ч илгээгдэхгүй.',
      'Windows дээр хүлээн авах цэснээс дараагийн багцын хавтсыг шалгах эсвэл сонголтыг цуцлах боломжтой. Өгөгдмөл хавтас өөрчлөгдөхгүй.',
      'Шилжүүлгийг цуцалсан эсвэл багцын зарим файл л ирсэн ч түүхээс тухайн шилжүүлгийг нээж ямар файлууд ирснийг харж болно.',
      'Шилжүүлэг амжилтгүй болбол Kaze юу болсон, цаашид яаж засахыг тайлбарлана.',
      'Windows, macOS эсвэл Linux-д зориулсан бие даасан Kaze CLI хэрэгслийг татаж аваад терминалаас файл, хавтас, бичвэр илгээнэ үү.',
    ],
    '0.1.0-alpha.7': [
      'Нэг самбартай таблет дээр төхөөрөмжийн жагсаалтын дээрээс файл болон медиа сонгоно уу. Ойролцоох төхөөрөмжүүд сүлжээнд холбогдох бүрд товчнуудын доор гарч ирнэ.',
      'Хоёр самбартай үед төхөөрөмжийн мөрийг товшиж сонгоно уу. Одоор дуртай төхөөрөмжүүдээ удирдаж, мэдээллийн товчоор дэлгэрэнгүйг харна.',
      'Хоёр самбартай таблет дээр төхөөрөмж сонгохоосоо өмнө «Илгээх» товчийг товшиж хүлээн авагчдын жагсаалтыг нээнэ үү. Нэг буюу хэд хэдэн төхөөрөмж сонгох эсвэл нооргоо хадгалаад жагсаалтыг хааж болно.',
      'Дуртай төхөөрөмжүүдийн жагсаалт нээлттэй байсан ч таблетыг эргүүлэхэд сонгосон файл, хүлээн авагчид хэвээр үлдэнэ.',
    ],
    '0.1.0-alpha.6': [
      'Компьютер дээр «Илгээх» товчийг дарж нэг буюу хэд хэдэн төхөөрөмж сонгоно уу. Аль хэдийн сонгосон бол шилжүүлэг шууд эхэлнэ. Kaze дараагийн багцад энэ сонголтыг санана.',
      'Компьютер дээр төхөөрөмжийн мөрийг дарж сонгоно уу. Од болон мэдээллийн товчоор сонголтоо өөрчлөхгүйгээр дуртай төхөөрөмжүүдээ удирдаж, дэлгэрэнгүйг харна.',
      'Төхөөрөмжийн мэдээлэл, түүх, тохиргооны хуудасны шилжилт ижил болж, системийн хөдөлгөөн багасгах тохиргоог дагана.',
      'Файл бүрийн явцыг харж болно. Үр дүнг хаасны дараа илгээгээгүй файлууд сонгогдсон хэвээр үлдэнэ.',
      'Түүхээс шилжүүлгийг нээж файлуудыг нь харна уу. Багцын дугааргүй хуучин бүртгэлүүд тусдаа харагдана.',
      'Android дээр ирсэн файлуудаа системийн «Татсан файлууд» хавтаст хадгалж болно. Зургийн сангаас хуваалцсан зургийн өөрчлөгдсөн цагийг боломжтой үед хадгална.',
      'Хуваалцсан холбоосоор сонгосон файлуудыг эсвэл бүх багцыг нэг ZIP архив болгон татаж болно.',
      'Android төхөөрөмждөө тохирсон APK-г сонговол шинэчлэлт татахад бага дата зарцуулна.',
    ],
    '0.1.0-alpha.5': [
      'Компьютер, утсан дээрх жирхний шинэ дүрсийг хараарай.',
      'Цайвар болон бараан горимд хүрэн өнгийн шинэ сонголтыг туршаарай. «Тохиргоо → Өнгө» хэсгээс системийн эсвэл өөрийн өнгөний оронд Kaze-г сонгоно уу.',
      'Android-ийн загварт тохирсон дүрс, шуурхай тохиргоо болон шилжүүлгийн мэдэгдэлд жирх харагдана.',
      'macOS дээр үр дүнг хаах эсвэл шинэ шилжүүлэг эхлүүлэхэд Dock дээрх дүрсээс өмнөх үр дүн арилна.',
    ],
    '0.1.0-alpha.4': [
      'Утсаа хөндлөн барихад файл болон ойролцоох төхөөрөмжүүд зэрэгцэж харагдана. Файлын жагсаалтыг гүйлгэхэд илгээх товч харагдсан хэвээр байна.',
      'Таблетыг эргүүлэх эсвэл хуваасан дэлгэцийн хэмжээг өөрчлөхөд файл, төхөөрөмжийн сонголт хадгалагдана. Өргөн цонхонд хоёр самбар гарна.',
      'Android-аас хуваалцсан зургуудын жижиг хувилбарыг цаана нь ачаалж байх зуур жагсаалтыг гүйлгэж болно.',
      'Хуваалцах самбарыг хаахад өөр төхөөрөмж эсвэл Kaze-ийн хоосон дэлгэц түр гарч ирэхээ болилоо.',
      'Ирж буй файлуудыг шалгахад урт нэрийг нэг мөрөнд харуулна.',
    ],
    '0.1.0-alpha.3': [
      'Шилжүүлгийн дэлгэцээс явцыг харж, төхөөрөмжийн мөрийг товшоод хадгалах хавтсыг нээнэ үү.',
      'Шилжүүлгийн дэлгэцээс гаралгүй ирсэн файл, зурвас, холбоосыг шалгана уу. Дуусахад өмнөх сонголт руу буцна.',
      'Android-ийн өөр аппаас хуваалцахад тухайн апп Kaze-ийн самбарын ард харагдсан хэвээр үлдэнэ.',
      'Windows-ийн файл удирдлагын «Илгээх» цэснээс Kaze-г сонгох боломжтой.',
    ],
    '0.1.0-alpha.2': [
      'Компьютер дээр цонхны хэмжээг өөрчлөх, дэлгэх, буцаан сэргээх үед ойролцоох төхөөрөмжүүд болон сонгосон файлууд зэрэгцэж харагдана.',
      'Тохиргооноос «Цонхны хэмжээ, байрлалыг санах»-ыг асаавал Kaze сүүлд ашигласан ердийн цонхны хэмжээгээр нээгдэнэ.',
    ],
    '0.1.0-alpha.1': [
      'Компьютероос файл илгээх эсвэл дараагийн багц файлыг хүлээн авах хавтсаа сонгоно уу.',
      'Утасныхаа аппын хуваалцах цэсийг нээж, сонгосон зүйлсээ шалгаад нэг буюу хэд хэдэн төхөөрөмж сонгоно уу.',
      'Эх үүсвэр болон хадгалах байршил хоёулаа дэмждэг бол файлын өөрчлөгдсөн анхны цаг хадгалагдана.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$mn extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} хувилбарын шинэлэг зүйлс';
  @override
  late final _Translations$whatsNewPage$changes$mn changes = _Translations$whatsNewPage$changes$mn._(_root);
}

// Path: dialogs
class _Translations$dialogs$mn extends Translations$dialogs$en {
  _Translations$dialogs$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$mn addFile = _Translations$dialogs$addFile$mn._(_root);
  @override
  late final _Translations$dialogs$openFile$mn openFile = _Translations$dialogs$openFile$mn._(_root);
  @override
  late final _Translations$dialogs$addressInput$mn addressInput = _Translations$dialogs$addressInput$mn._(_root);
  @override
  late final _Translations$dialogs$cancelSession$mn cancelSession = _Translations$dialogs$cancelSession$mn._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$mn cannotOpenFile = _Translations$dialogs$cannotOpenFile$mn._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$mn encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$mn._(_root);
  @override
  late final _Translations$dialogs$errorDialog$mn errorDialog = _Translations$dialogs$errorDialog$mn._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$mn favoriteDialog = _Translations$dialogs$favoriteDialog$mn._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$mn favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$mn._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$mn favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$mn._(_root);
  @override
  late final _Translations$dialogs$fileInfo$mn fileInfo = _Translations$dialogs$fileInfo$mn._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$mn fileNameInput = _Translations$dialogs$fileNameInput$mn._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$mn historyClearDialog = _Translations$dialogs$historyClearDialog$mn._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$mn localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$mn._(_root);
  @override
  late final _Translations$dialogs$messageInput$mn messageInput = _Translations$dialogs$messageInput$mn._(_root);
  @override
  late final _Translations$dialogs$noFiles$mn noFiles = _Translations$dialogs$noFiles$mn._(_root);
  @override
  late final _Translations$dialogs$noPermission$mn noPermission = _Translations$dialogs$noPermission$mn._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$mn notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$mn._(_root);
  @override
  late final _Translations$dialogs$qr$mn qr = _Translations$dialogs$qr$mn._(_root);
  @override
  late final _Translations$dialogs$quickActions$mn quickActions = _Translations$dialogs$quickActions$mn._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$mn quickSaveNotice = _Translations$dialogs$quickSaveNotice$mn._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$mn quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$mn._(_root);
  @override
  late final _Translations$dialogs$pin$mn pin = _Translations$dialogs$pin$mn._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$mn sendModeHelp = _Translations$dialogs$sendModeHelp$mn._(_root);
  @override
  late final _Translations$dialogs$zoom$mn zoom = _Translations$dialogs$zoom$mn._(_root);
}

// Path: sanitization
class _Translations$sanitization$mn extends Translations$sanitization$en {
  _Translations$sanitization$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Файлын нэр хоосон байж болохгүй';
  @override
  String get invalid => 'Файлын нэр буруу тэмдэгт агуулж байна';
}

// Path: tray
class _Translations$tray$mn extends Translations$tray$en {
  _Translations$tray$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze-ээс гарах';
  @override
  String get closeWindows => 'Гарах';
}

// Path: web
class _Translations$web$mn extends Translations$web$en {
  _Translations$web$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN код оруулах';
  @override
  String get invalidPin => 'Буруу PIN';
  @override
  String get tooManyAttempts => 'Хэт олон оролдлого';
  @override
  String get rejected => 'Татгалзсан';
  @override
  String get files => 'Файлууд';
  @override
  String get fileName => 'Файлын нэр';
  @override
  String get size => 'Хэмжээ';
}

// Path: assetPicker
class _Translations$assetPicker$mn extends Translations$assetPicker$en {
  _Translations$assetPicker$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Батлах';
  @override
  String get cancel => 'Цуцлах';
  @override
  String get edit => 'Засах';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Ачаалж чадсангүй';
  @override
  String get original => 'Эх';
  @override
  String get preview => 'Урьдчилан харах';
  @override
  String get select => 'Сонгох';
  @override
  String get emptyList => 'Хоосон жагсаалт';
  @override
  String get unSupportedAssetType => 'Дэмжигдээгүй файлын төрөл.';
  @override
  String get unableToAccessAll => 'Төхөөрөмж дээрх бүх файлд хандах боломжгүй';
  @override
  String get viewingLimitedAssetsTip => 'Зөвхөн аппд хандах боломжтой файл болон цомгуудыг харна.';
  @override
  String get changeAccessibleLimitedAssets => 'Хандах боломжтой файлуудыг шинэчлэхийн тулд дарна уу';
  @override
  String get accessAllTip =>
      'Апп төхөөрөмж дээрх зарим файлд л хандах боломжтой. Системийн тохиргоо руу орж аппд төхөөрөмжийн бүх медиад хандахыг зөвшөөрнө үү.';
  @override
  String get goToSystemSettings => 'Системийн тохиргоо руу очих';
  @override
  String get accessLimitedAssets => 'Хязгаарлагдмал хандалтаар үргэлжлүүлэх';
  @override
  String get accessiblePathName => 'Хандах боломжтой файлууд';
  @override
  String get sTypeAudioLabel => 'Аудио';
  @override
  String get sTypeImageLabel => 'Зураг';
  @override
  String get sTypeVideoLabel => 'Видео';
  @override
  String get sTypeOtherLabel => 'Бусад медиа';
  @override
  String get sActionPlayHint => 'тоглуулах';
  @override
  String get sActionPreviewHint => 'урьдчилан харах';
  @override
  String get sActionSelectHint => 'сонгох';
  @override
  String get sActionSwitchPathLabel => 'зам солих';
  @override
  String get sActionUseCameraHint => 'камер ашиглах';
  @override
  String get sNameDurationLabel => 'үргэлжлэх хугацаа';
  @override
  String get sUnitAssetCountLabel => 'тоо';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$mn extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP хаяг:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Төхөөрөмжийн нэр:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$mn extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Бүрд нь асуух';
  @override
  String get favorites => 'Зөвхөн дуртай төхөөрөмжүүд';
  @override
  String get on => 'Бүх төхөөрөмж';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$mn extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Агуулга сонгох';
  @override
  String get contentHint => 'Файл, хавтас, зураг эсвэл бичвэр';
  @override
  String get receiverOff => 'Хүлээн авах горим унтраалттай';
  @override
  String get stoppingReceiver => 'Хүлээн авах горимыг унтрааж байна';
  @override
  String get receiverInUse => 'Шилжүүлэг болон хуваалцах үйлдэл дууссаны дараа тохиргоог өөрчилж болно.';
  @override
  String get receiverChanged => 'Хүлээн авах горимын төлөв өөрчлөгдлөө. Шалгаад дахин оролдоно уу.';
  @override
  String get receiverStopFailed => 'Хүлээн авах горим унтарсан эсэхийг баталгаажуулж чадсангүй.';
  @override
  String selected({required Object n}) => '${n} сонгосон';
  @override
  String get clear => 'Цэвэрлэх';
  @override
  String get cleared => 'Сонголтыг арилгалаа';
  @override
  String get undo => 'Буцаах';
  @override
  String get newDevice => 'Төхөөрөмж нэмэх';
  @override
  String get to => 'Илгээх төхөөрөмж';
  @override
  String several({required Object n}) => '${n} төхөөрөмжид илгээх';
  @override
  String get link => 'Холбоос';
  @override
  String get browse => 'Файл үзэх';
  @override
  String get browseHint => 'Системийн файл сонгох цонхноос хэд хэдэн файл сонгоно уу';
  @override
  String get folder => 'Хавтас сонгох';
  @override
  String get folderHint => 'Дэд хавтас дахь файлуудыг оруулах';
  @override
  String get emptyFolder => 'Энэ хавтаст илгээх файл алга.';
  @override
  String get receive => 'Файл хүлээн авах уу?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$mn extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Илгээхэд бэлэн';
  @override
  String get empty => 'Одоогоор юу ч сонгоогүй';
  @override
  String pasteHint({required Object shortcut}) => 'Файл, зураг эсвэл бичвэр буулгахын тулд ${shortcut} дарна уу';
  @override
  String get remove => 'Сонголтоос хасах';
  @override
  String get clear => 'Сонголтыг арилгах';
  @override
  String get title => 'Сонголт';
  @override
  String files({required Object files}) => 'Сонгосон файл: ${files}';
  @override
  String size({required Object size}) => 'Хэмжээ: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$mn extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камер';
  @override
  String get albums => 'Цомгууд';
  @override
  String get images => 'Зураг';
  @override
  String get audio => 'Аудио';
  @override
  String get videos => 'Видео';
  @override
  String get otherFiles => 'Бусад файл';
  @override
  String get file => 'Файл';
  @override
  String get folder => 'Хавтас';
  @override
  String get media => 'Медиа';
  @override
  String get text => 'Бичвэр';
  @override
  String get app => 'Апп';
  @override
  String get clipboard => 'Түр санах ой';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$mn extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Ганц хүлээн авагч';
  @override
  String get multiple => 'Олон хүлээн авагч';
  @override
  String get link => 'Холбоосоор хуваалцах';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$mn extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ерөнхий';
  @override
  String get brightness => 'Үзэмж';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$mn brightnessOptions = _Translations$settingsTab$general$brightnessOptions$mn._(
    _root,
  );
  @override
  String get color => 'Өнгө';
  @override
  late final _Translations$settingsTab$general$colorOptions$mn colorOptions = _Translations$settingsTab$general$colorOptions$mn._(_root);
  @override
  String get language => 'Хэл';
  @override
  late final _Translations$settingsTab$general$languageOptions$mn languageOptions = _Translations$settingsTab$general$languageOptions$mn._(_root);
  @override
  String get saveWindowPlacement => 'Гарсаны дараа цонхны байрлал хадгалах';
  @override
  String get saveWindowPlacementWindows => 'Цонхны хэмжээ, байрлалыг санах';
  @override
  String get alwaysOnTop => 'Үргэлж дээр харуулах';
  @override
  String get alwaysOnTopUnavailable => 'Wayland дээр дэмжигдэхгүй';
  @override
  String get minimizeToTray => 'Цонх хаах үед програмыг нуух';
  @override
  String get launchAtStartup => 'Нэвтрэх үед хамт нээх';
  @override
  String get launchMinimized => 'Авто эхлүүлэх: Нуугдсан эхлэх';
  @override
  String get showInContextMenu => 'Файл удирдлагын цэсэнд Kaze-г харуулах';
  @override
  String get contextMenuHint =>
      'Файлууд дээр хулганы баруун товчийг дараад «Илгээх → Kaze» сонгоно уу. Тухайн хавтаст хүлээн авах бол доторх хоосон зайд баруун товчийг дарна уу.';
  @override
  String get softwareRendering => 'Програм хангамжийн рендеринг';
  @override
  String get softwareRenderingDescription =>
      'Цонх хоосон хэвээр байх, алдаатай харагдах эсвэл эхлэхдээ хаагдах үед ашиглана уу. Дахин ачаалсны дараа хүчинтэй болно.';
  @override
  String get animations => 'Анимэйшн';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$mn extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Хүлээн авах';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Авто-дуусгах';
  @override
  String get destination => 'Хавтаст хадгалах';
  @override
  String get downloads => 'Татсан файлууд';
  @override
  String get saveToGallery => 'Зургийн санд хадгалах';
  @override
  String get saveToHistory => 'Түүхэнд хадгалах';
  @override
  String get verifyChecksums => 'Файл хүлээн авахдаа шалгах нийлбэрийг баталгаажуулах';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$mn extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Илгээх';
  @override
  String get shareViaLinkAutoAccept => '«Холбоосоор хуваалцах» горимд хүсэлтийг автоматаар зөвшөөрөх';
  @override
  String get createChecksums => 'Файл илгээхдээ шалгах нийлбэр үүсгэх';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$mn extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сүлжээ';
  @override
  String get needRestart => 'Өөрчлөлтийг хэрэгжүүлэхийн тулд хүлээн авах горимыг дахин асаана уу';
  @override
  String get server => 'Файл хүлээн авах';
  @override
  String get alias => 'Төхөөрөмжийн нэр';
  @override
  String get deviceType => 'Төхөөрөмжийн төрөл';
  @override
  late final _Translations$settingsTab$network$deviceTypes$mn deviceTypes = _Translations$settingsTab$network$deviceTypes$mn._(_root);
  @override
  String get deviceModel => 'Төхөөрөмжийн загвар';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Сүлжээ';
  @override
  late final _Translations$settingsTab$network$networkOptions$mn networkOptions = _Translations$settingsTab$network$networkOptions$mn._(_root);
  @override
  String get discoveryTimeout => 'Хайх хугацаа (мс)';
  @override
  String get invalidTimeout => 'Хугацааг миллисекундээр, тэгээс их бүхэл тоогоор оруулна уу.';
  @override
  String get useSystemName => 'Системийн нэр ашиглах';
  @override
  String get generateRandomAlias => 'Төхөөрөмжийн нэр үүсгэх';
  @override
  String portWarning({required Object defaultPort}) =>
      'Өөр порт ашиглавал бусад төхөөрөмж таныг олохгүй байж магадгүй. Өгөгдмөл порт: ${defaultPort}.';
  @override
  String get encryption => 'Шифрлэлт';
  @override
  String get multicastGroup => 'Мультикаст хаяг';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Өөр мультикаст хаяг ашиглавал бусад төхөөрөмж таныг олохгүй байж магадгүй. Өгөгдмөл хаяг: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$mn extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Бусад';
  @override
  String get support => 'LocalSend-г дэмжих';
  @override
  String get donate => 'Хандив өгөх';
  @override
  String get privacyPolicy => 'Нууцлалын бодлого';
  @override
  String get termsOfUse => 'Ашиглах нөхцөл';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$mn extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Үйлдлийг гүйцэтгэж чадсангүй. Эрхээ шалгах эсвэл галт ханын тохиргоог гараар нягтална уу.';
  @override
  String confirm({required Object port}) =>
      'Эдгээр дүрэм нь сүлжээний бүх профайлд ${port} портоор ирэх TCP болон UDP холболтыг зөвшөөрнө. Windows администраторын зөвшөөрөл хүснэ.';
  @override
  String get preview => 'Галт ханын тушаалуудыг харах';
  @override
  String get symptom => 'Илгээж болох ч хүлээн авахгүй байна';
  @override
  String solution({required Object port}) => 'Галт хана Kaze-д ${port} портоор ирэх TCP болон UDP холболтыг зөвшөөрч байгаа эсэхийг шалгана уу.';
  @override
  String get openFirewall => 'Галт ханын тохиргоог нээх';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$mn extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Төхөөрөмж олдохгүй байна';
  @override
  String get solution =>
      'Хоёр төхөөрөмжийг нэг дотоод сүлжээнд холбоно уу. Порт, мультикаст хаяг, шифрлэлтийн тохиргоог харьцуулна уу. Мөн төхөөрөмжийн жагсаалтаас IP хаягаар холбогдож болно.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$mn extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Аль ч төхөөрөмж холбогдохгүй байна';
  @override
  String get solution =>
      'Хоёр төхөөрөмж дээр хүлээн авах горим асаалттай эсэхийг шалгана уу. Зарим зочны сүлжээ төхөөрөмжүүдийг тусгаарладаг. Хоорондоо холбогдохыг зөвшөөрдөг сүлжээнд туршина уу.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$mn extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Файл нээх';
  @override
  String get showInFolder => 'Хавтаст харуулах';
  @override
  String get info => 'Мэдээлэл';
  @override
  String get deleteFromHistory => 'Түүхээс устгах';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$mn extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Нэр';
  @override
  String get version => 'Хувилбар';
  @override
  String protocol({required Object version}) => 'Протокол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$mn extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Холболтын мэдээлэл';
  @override
  String get copy => 'Хаяг, портыг хуулах';
  @override
  String get encrypted => 'Шифрлэсэн холболт';
  @override
  String get unencrypted => 'Шифрлээгүй холболт';
  @override
  String get mixed => 'Зарим хаягийн холболт шифрлэгдээгүй';
  @override
  String get unavailable => 'Дотоод сүлжээний хаяг алга';
  @override
  String get you => 'Та';
  @override
  String get outgoing => 'Энэ төхөөрөмжөөс';
  @override
  String get incoming => 'Нөгөө төхөөрөмжөөс';
  @override
  String get unreachable => 'Аль ч хаягаар холбогдож чадсангүй';
  @override
  String get works => 'Ажиллаж байна';
  @override
  String get notTested => 'Шалгаагүй';
  @override
  String get failed => 'Амжилтгүй';
  @override
  String get notSeen => 'Илрээгүй';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$mn extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Холболтын түүх';
  @override
  String get empty => 'Одоогоор холболт бүртгэгдээгүй.';
  @override
  String get refresh => 'Түүхийг шинэчлэх';
  @override
  String get copy => 'Холболтын түүхийг хуулах';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) ашиглан холбогдсон';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) ашиглан холбогдож чадсангүй: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => '${protocol} (${host}) ашиглан бидэнтэй холбогдсон';
  @override
  String multicastInbound({required Object host}) => 'Зарлал хүлээн авсан (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$mn extends Translations$progressPage$total$en {
  _Translations$progressPage$total$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$mn title = _Translations$progressPage$total$title$mn._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Файл: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Хэмжээ: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Хурд: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$mn extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    m,
    other: '${m} мин',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('mn'))(
    h,
    other: '${h} ц',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$mn extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$mn v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$mn._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$mn extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сонголтод нэмэх';
  @override
  String get content => 'Та юу нэмэхийг хүсэж байна?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$mn extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файл нээх';
  @override
  String get content => 'Хүлээн авсан файлыг нээх үү?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$mn extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Төхөөрөмжтэй холбогдох';
  @override
  String get hashtag => 'Хаштаг';
  @override
  String get ip => 'IP хаяг';
  @override
  String get recentlyUsed => 'Саяхан ашигласан: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$mn extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шилжүүлгийг зогсоох уу?';
  @override
  String get content => 'Бүрэн шилжээгүй файлуудыг дахин илгээх шаардлагатай болно.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$mn extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлыг нээж чадсангүй';
  @override
  String content({required Object file}) => '«${file}» файлыг зөөсөн, нэрийг нь өөрчилсөн эсвэл устгасан эсэхийг шалгана уу.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$mn extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шифрлэлт идэвхгүй';
  @override
  String get content => 'Шифрлэлтийг унтраавал өгөгдлийг шифрлээгүй HTTP холболтоор дамжуулна.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$mn extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$mn extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Дуртай';
  @override
  String get noFavorites => 'Одоогоор дуртай төхөөрөмж алга.';
  @override
  String get addFavorite => 'Нэмэх';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$mn extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Дуртайгаас хасах';
  @override
  String content({required Object name}) => '«${name}»-г дуртайгаас хасах уу?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$mn extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Энэ төхөөрөмж дуртай төхөөрөмжүүдийн жагсаалтад байна. Хадгалахад мэдээлэл нь шинэчлэгдэнэ.';
  @override
  String get titleAdd => 'Дуртайд нэмэх';
  @override
  String get titleEdit => 'Дуртай төхөөрөмжийг засах';
  @override
  String get name => 'Төхөөрөмжийн нэр';
  @override
  String get auto => '(авто)';
  @override
  String get ip => 'IP хаяг';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => '1-ээс 65535 хүртэлх бүхэл тоо оруулна уу.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$mn extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлын мэдээлэл';
  @override
  String get fileName => 'Файлын нэр:';
  @override
  String get path => 'Зам:';
  @override
  String get size => 'Хэмжээ:';
  @override
  String get sender => 'Илгээгч:';
  @override
  String get time => 'Цаг:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$mn extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлын нэрийг өөрчлөх';
  @override
  String original({required Object original}) => 'Эх нэр: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$mn extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Түүхийг цэвэрлэх';
  @override
  String get content => 'Та бүх түүхийг үнэхээр устгах уу?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$mn extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Тохиргоог нээж чадсангүй. Kaze-ийн зөвшөөрлийг гараар шалгана уу.';
  @override
  String get title => 'Дотоод сүлжээнд хандахыг зөвшөөрөх';
  @override
  String get description =>
      'Ойролцоох төхөөрөмжийг олох, файл шилжүүлэхийн тулд системийн тохиргоонд Kaze-д дотоод сүлжээнд хандах зөвшөөрөл өгнө үү.';
  @override
  String get gotoSettings => 'Тохиргоог нээх';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$mn extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мессеж бичих';
  @override
  String get multiline => 'Олон мөр';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$mn extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файл сонгоогүй';
  @override
  String get content => 'Дор хаяж нэг файл сонгоно уу.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$mn extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Зөвшөөрөл алга';
  @override
  String get content => 'Хандах эрхгүй байна. Тохиргооноос Kaze-ийн зөвшөөрлийг шалгана уу.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$mn extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Боломжгүй';
  @override
  String get content => 'Энэ боломж зөвхөн дараах дээр ажиллана:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$mn extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$mn extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Олон файлын нэр өөрчлөх';
  @override
  String get counter => 'Дугаарлах';
  @override
  String get prefix => 'Нэрийн угтвар';
  @override
  String get padZero => 'Дугаарын өмнө тэг нэмэх';
  @override
  String get sortBeforeCount => 'Эхлээд нэрээр эрэмбэлэх';
  @override
  String get random => 'Санамсаргүй';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$mn extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Энэ сүлжээнд байгаа хэн ч танаас зөвшөөрөл авалгүй файл илгээх боломжтой.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$mn extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze дуртай төхөөрөмжүүдээс ирсэн файлыг автоматаар хүлээн авна.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$mn extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Татах холбоосыг нээх хүн бүр энэ PIN кодыг оруулна.';
  @override
  String get receiveHint => 'Энэ төхөөрөмж рүү файл илгээхэд илгээгч энэ PIN кодыг оруулах шаардлагатай.';
  @override
  String get field => 'PIN код';
  @override
  String get retry => 'PIN код буруу байна. Дахин оролдоно уу.';
  @override
  String get setTitle => 'PIN код тохируулах';
  @override
  String get title => 'PIN код оруулах';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$mn extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Илгээх горимууд';
  @override
  String get single => 'Нэг төхөөрөмжид илгээгээд шилжүүлэг дуусахад сонголтыг арилгана.';
  @override
  String get multiple => 'Өөр төхөөрөмж рүү илгээхэд зориулж сонголтыг хадгална.';
  @override
  String get link => 'Холбоосыг хуваалцвал нэг сүлжээнд байгаа хүн сонгосон файлуудыг хөтчөөрөө татаж авна.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$mn extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Холбоосыг томруулах';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$mn extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Систем';
  @override
  String get dark => 'Харанхуй';
  @override
  String get light => 'Гэгээлэг';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$mn extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Систем';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Өөрийн';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$mn extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Систем';
  @override
  String get search => 'Хэл хайх';
  @override
  String get noResults => 'Тохирох хэл олдсонгүй';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$mn extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Хөдөлгөөнт төхөөрөмж';
  @override
  String get desktop => 'Компьютер';
  @override
  String get web => 'Хөтөч';
  @override
  String get headless => 'Тушаалын мөр';
  @override
  String get server => 'Сервер';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$mn extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Бүгд';
  @override
  String get filtered => 'Шүүсэн';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$mn extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Нийт явц (${time})';
  @override
  String get finishedError => 'Амжилтгүй болсон';
  @override
  String get canceledSender => 'Илгээгч цуцалсан';
  @override
  String get canceledReceiver => 'Хүлээн авагч цуцалсан';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$mn extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$mn._(TranslationsMn root) : this._root = root, super.internal(root);

  final TranslationsMn _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шифрлэлт дамжуулалтыг удаашруулахаа больсон. Хэрэв та өмнө нь унтраасан бол энэ төхөөрөмж дээр дахин идэвхжүүлсэн.',
    'Дуртай төхөөрөмжүүдийн хүсэлтийг одоо автоматаар хүлээн авдаг боллоо. Энэ нь анхдагчаар идэвхтэй бөгөөд тохиргооноос унтрааж болно.',
    'Android дээр апп ар талд байх эсвэл дэлгэц унтарсан үед дамжуулалт үргэлжилнэ. iOS дээр апп урд талд байх ёстой хэвээр.',
  ];
}
