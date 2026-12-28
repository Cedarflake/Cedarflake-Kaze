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
class TranslationsUz extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsUz({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.uz,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <uz>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsUz _root = this; // ignore: unused_field

  @override
  TranslationsUz $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsUz(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$uz safety = _Translations$safety$uz._(_root);
  @override
  late final _Translations$failures$uz failures = _Translations$failures$uz._(_root);
  @override
  late final _Translations$general$uz general = _Translations$general$uz._(_root);
  @override
  late final _Translations$receiveTab$uz receiveTab = _Translations$receiveTab$uz._(_root);
  @override
  late final _Translations$favoriteDevices$uz favoriteDevices = _Translations$favoriteDevices$uz._(_root);
  @override
  late final _Translations$sendTab$uz sendTab = _Translations$sendTab$uz._(_root);
  @override
  late final _Translations$settingsTab$uz settingsTab = _Translations$settingsTab$uz._(_root);
  @override
  late final _Translations$troubleshootPage$uz troubleshootPage = _Translations$troubleshootPage$uz._(_root);
  @override
  late final _Translations$networkInterfacesPage$uz networkInterfacesPage = _Translations$networkInterfacesPage$uz._(_root);
  @override
  late final _Translations$receiveHistoryPage$uz receiveHistoryPage = _Translations$receiveHistoryPage$uz._(_root);
  @override
  late final _Translations$apkPickerPage$uz apkPickerPage = _Translations$apkPickerPage$uz._(_root);
  @override
  late final _Translations$deviceDetailsPage$uz deviceDetailsPage = _Translations$deviceDetailsPage$uz._(_root);
  @override
  late final _Translations$verifyPage$uz verifyPage = _Translations$verifyPage$uz._(_root);
  @override
  late final _Translations$receivePage$uz receivePage = _Translations$receivePage$uz._(_root);
  @override
  late final _Translations$receiveOptionsPage$uz receiveOptionsPage = _Translations$receiveOptionsPage$uz._(_root);
  @override
  late final _Translations$sendPage$uz sendPage = _Translations$sendPage$uz._(_root);
  @override
  late final _Translations$progressPage$uz progressPage = _Translations$progressPage$uz._(_root);
  @override
  late final _Translations$webSharePage$uz webSharePage = _Translations$webSharePage$uz._(_root);
  @override
  late final _Translations$webReceivePage$uz webReceivePage = _Translations$webReceivePage$uz._(_root);
  @override
  late final _Translations$aboutPage$uz aboutPage = _Translations$aboutPage$uz._(_root);
  @override
  late final _Translations$donationPage$uz donationPage = _Translations$donationPage$uz._(_root);
  @override
  late final _Translations$diagnostics$uz diagnostics = _Translations$diagnostics$uz._(_root);
  @override
  late final _Translations$changelogPage$uz changelogPage = _Translations$changelogPage$uz._(_root);
  @override
  late final _Translations$whatsNewPage$uz whatsNewPage = _Translations$whatsNewPage$uz._(_root);
  @override
  late final _Translations$dialogs$uz dialogs = _Translations$dialogs$uz._(_root);
  @override
  late final _Translations$sanitization$uz sanitization = _Translations$sanitization$uz._(_root);
  @override
  late final _Translations$tray$uz tray = _Translations$tray$uz._(_root);
  @override
  late final _Translations$web$uz web = _Translations$web$uz._(_root);
  @override
  late final _Translations$assetPicker$uz assetPicker = _Translations$assetPicker$uz._(_root);
}

// Path: safety
class _Translations$safety$uz extends Translations$safety$en {
  _Translations$safety$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Tasdiqlanmagan qurilma';
  @override
  String get review => 'Qabul qilishdan oldin manbani tekshiring';
  @override
  String get manual => 'Fayl menejeridan oching';
  @override
  String get manualHint => 'Kaze faylni saqladi, lekin uni ishga tushirmaydi. Ochishdan oldin nomi va manbasini tekshiring.';
}

// Path: failures
class _Translations$failures$uz extends Translations$failures$en {
  _Translations$failures$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Tarix yangilanmadi. Qayta urining.';
  @override
  String get deviceName => 'Qurilma nomini olib boʻlmadi. Nom kiriting yoki yarating.';
  @override
  String get setting => 'Sozlama saqlanmadi. Qayta urining.';
  @override
  String get pinLimit => 'Qayta yuborishdan oldin qabul qiluvchidan PIN kodni tekshirib, qabul qilishni qayta ishga tushirishini soʻrang.';
  @override
  String get clipboardRead => 'Almashuv buferini oʻqib boʻlmadi. Elementni qayta nusxalab, yana urining.';
  @override
  String get clipboardWrite => 'Almashuv buferi yangilanmadi';
  @override
  String get clipboardWriteHint => 'Kontent Kaze orqali qabul qilindi. Uni uzatish tafsilotlaridan nusxalashingiz mumkin.';
  @override
  String get clipboardRevoked => 'Bu qurilma uchun bufer sinxronlash oʻchirilgan. Odatdagidek yuborish uchun yangi uzatishni boshlang.';
  @override
  String get clipboardMissing => 'Nusxalangan fayllardan biri endi mavjud emas. Uni qayta nusxalang.';
  @override
  String get unreachable => 'Qabul qiluvchi qurilmaga ulanib boʻlmadi';
  @override
  String get unreachableHint => 'Ikkala qurilmani bitta tarmoqqa ulang. Boshqa qurilmada Kaze’ni oching va qabul qilishni yoqing.';
  @override
  String get address => 'Bu qurilmaga ulanib boʻlmadi';
  @override
  String get addressHint => 'Manzil va portni tekshiring. Boshqa qurilma qabul qilishga tayyorligiga ishonch hosil qiling.';
  @override
  String get localAddress => 'Bu manzil shu qurilmaga tegishli';
  @override
  String get localAddressHint => 'Ulanmoqchi boʻlgan qurilmangiz manzilini kiriting.';
  @override
  String get identity => 'Qurilma tasdiqlanmadi';
  @override
  String get identityHint => 'Qurilma maʼlumotlarini boshqa tomon bilan solishtiring va qurilmani qayta tanlang.';
  @override
  String get timeout => 'Ulanish vaqti tugadi';
  @override
  String get timeoutHint => 'Ikkala qurilmadagi ulanishni tekshirib, qayta urining.';
  @override
  String get interrupted => 'Uzatish uzildi';
  @override
  String get interruptedHint =>
      'Qaysi fayllar yetib kelganini tekshiring. Qayta ulangach, yuboruvchi yetishmayotgan fayllarni yana yuborishi mumkin.';
  @override
  String get busy => 'Oldingi uzatish yakunlanmoqda';
  @override
  String get busyHint => 'Birozdan keyin yana urining.';
  @override
  String get expired => 'Soʻrov muddati tugadi';
  @override
  String get expiredHint => 'Yuboruvchidan fayllarni qayta yuborishini soʻrang.';
  @override
  String get checksum => 'Fayl tekshiruvdan oʻtmadi';
  @override
  String get checksumHint => 'Qabul qilingan maʼlumotlar asl faylga mos kelmadi. Qayta uzating.';
  @override
  String get storage => 'Xotirada joy yetarli emas';
  @override
  String get storageHint => 'Joy boʻshating yoki boshqa jild tanlang, soʻng yetishmayotgan fayllarni qayta yuborishni soʻrang.';
  @override
  String get save => 'Fayl saqlanmadi';
  @override
  String get saveHint => 'Saqlash jildini va yozish ruxsatini tekshiring, soʻng yuboruvchidan qayta urinishini soʻrang.';
  @override
  String get unreadable => 'Faylni oʻqib boʻlmadi';
  @override
  String get unreadableHint => 'Fayl hali ham oʻz joyida ekanini tekshirib, uni qayta tanlang.';
  @override
  String get send => 'Yuborish yakunlanmadi';
  @override
  String get sendHint => 'Tanlangan fayllar va qabul qiluvchi qurilmani tekshirib, qayta urining.';
  @override
  String get receive => 'Qabul qilish yakunlanmadi';
  @override
  String get receiveHint => 'Saqlash jildi va tarmoqni tekshiring, soʻng yuboruvchidan qayta urinishini soʻrang.';
  @override
  String get notSent => 'Yuborilmadi';
  @override
  String get notReceived => 'Qabul qilinmadi';
  @override
  String get unconfirmed => 'Yetkazilgani tasdiqlanmadi';
  @override
  String get unconfirmedHint => 'Qayta yuborishdan oldin fayllar qabul qiluvchi qurilmaga yetib borganini tekshiring.';
  @override
  String get startup => 'Kaze ishga tushmadi';
  @override
  String get startupHint => 'Kaze’ni yoping va qayta oching.';
  @override
  String get receiver => 'Qabul qilish boshlanmadi. Tarmoq va port sozlamalarini tekshirib, qayta urining.';
  @override
  String get folder => 'Jild ochilmadi. Hali mavjudligini tekshiring.';
  @override
  String get gallery => 'Rasmlar ochilmadi. Saqlangan elementlarni galereyada koʻring.';
  @override
  String get destination => 'Bu jildga saqlab boʻlmaydi. Boshqa jild tanlang.';
  @override
  String get copy => 'Buferga nusxalanmadi. Qayta urining.';
  @override
  String get openLink => 'Havola ochilmadi. Manzilni tekshiring yoki brauzerga nusxalang.';
  @override
  String get logs => 'Ulanishlar tarixi yuklanmadi';
  @override
  String get refreshLogs => 'Yangilanmadi. Oldingi yozuvlar koʻrsatilmoqda.';
  @override
  String get shareLink => 'Tarmoqni va qabul qilish yoqilganini tekshirib, qayta urining.';
  @override
  String get share => 'Bu elementlarni ulashib boʻlmadi. Fayllar yoki qurilmani qayta tanlang.';
  @override
  String get favorite => 'Saralanganlar yangilanmadi. Qayta urining.';
  @override
  String get nickname => 'Taxallus saqlanmadi. Qayta urining.';
  @override
  String get summary => 'Uzatish tugallanmagan';
}

// Path: general
class _Translations$general$uz extends Translations$general$en {
  _Translations$general$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Qabul qilish';
  @override
  String get accepted => 'Qabul qilindi';
  @override
  String get add => 'Qoʻshish';
  @override
  String get advanced => 'Qoʻshimcha';
  @override
  String get cancel => 'Bekor qilish';
  @override
  String get close => 'Yopish';
  @override
  String get confirm => 'Tasdiqlash';
  @override
  String get continueStr => 'Davom etish';
  @override
  String get copy => 'Nusxa olish';
  @override
  String get copiedToClipboard => 'Vaqtinchalik xotiraga nusxalandi';
  @override
  String get decline => 'Rad etish';
  @override
  String get done => 'Tayyor';
  @override
  String get delete => 'Oʻchirish';
  @override
  String get edit => 'Tahrirlash';
  @override
  String get error => 'Xato';
  @override
  String get example => 'Misol';
  @override
  String get files => 'Fayllar';
  @override
  String get finished => 'Tugadi';
  @override
  String get hide => 'Yashirish';
  @override
  String get off => 'Oʻchiq';
  @override
  String get offline => 'Oflayn';
  @override
  String get on => 'Yoniq';
  @override
  String get online => 'Onlayn';
  @override
  String get open => 'Ochish';
  @override
  String get queue => 'Navbat';
  @override
  String get quickSave => 'Tez saqlash';
  @override
  String get quickSaveFromFavorites => 'Saralanganlardan tez saqlash';
  @override
  String get renamed => 'Nomi oʻzgartirildi';
  @override
  String get reset => 'Oʻzgarishlarni bekor qilish';
  @override
  String get restart => 'Qayta ishga tushirish';
  @override
  String get settings => 'Sozlamalar';
  @override
  String get skipped => 'Oʻtkazib yuborildi';
  @override
  String get start => 'Boshlash';
  @override
  String get stop => 'Toʻxtatish';
  @override
  String get save => 'Saqlash';
  @override
  String get unchanged => 'Oʻzgarishsiz';
  @override
  String get unknown => 'Nomaʼlum';
  @override
  String get noItemInClipboard => 'Vaqtinchalik xotirada element yoʻq.';
}

// Path: receiveTab
class _Translations$receiveTab$uz extends Translations$receiveTab$en {
  _Translations$receiveTab$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Qabul qilish';
  @override
  late final _Translations$receiveTab$infoBox$uz infoBox = _Translations$receiveTab$infoBox$uz._(_root);
  @override
  late final _Translations$receiveTab$quickSave$uz quickSave = _Translations$receiveTab$quickSave$uz._(_root);
  @override
  String get link => 'Havola orqali qabul qilish';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$uz extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Sevimlilar';
  @override
  String get other => 'Boshqa qurilmalar';
  @override
  String get missing => 'Topilmadi';
  @override
  String offlineGroup({required Object n}) => 'Ulanib boʻlmagan sevimlilar (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} ta qurilmaga ulanib boʻlmadi';
  @override
  String get reconnect => 'Qayta ulanish';
  @override
  String get refresh => 'Ulanib boʻlmagan sevimli qurilmalarni qayta izlash';
  @override
  String get remembered => 'Aloqa tiklanganda bu qurilma qayta tanlanadi';
  @override
  String get connect => 'Ulanish';
  @override
  String get save => 'Sevimlilarga ham qoʻshish';
  @override
  String get update => 'Yangilash va tanlash';
  @override
  String get removeFavorite => 'Sevimlilardan chiqarish';
  @override
  String get ipRequired => 'IP manzilini kiriting.';
  @override
  String get sticky => 'Qayta ulanishda manzil oʻzgargan boʻlsa ham, Kaze aynan oʻsha qurilmaga ulanayotganingizni tekshiradi.';
  @override
  String get fullAddress => 'IP manzilini toʻliq kiritish';
  @override
  String get shortAddress => 'Faqat oxirgi sonni kiritish';
  @override
  String get editAddress => 'Manzilni tahrirlash';
  @override
  String get saveAndSelect => 'Saqlash va tanlash';
  @override
  String get check => 'Qurilmani tekshirish';
  @override
  String get checkHint => 'Qurilmani sevimlilarga qoʻshishdan oldin uning nomi va manzilini tekshiring.';
  @override
  String get updateHint => 'Bu qurilma allaqachon sevimlilar roʻyxatida. Manzilni yangilasangiz, qurilmaning taxallusi saqlanadi.';
}

// Path: sendTab
class _Translations$sendTab$uz extends Translations$sendTab$en {
  _Translations$sendTab$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Bu elementlarni qoʻshish uchun joy yetarli emas. Qurilmada joy boʻshatib, qayta urining.';
  @override
  String get readFailed => 'Tanlangan elementlar oʻqilmadi. Hali mavjudligini tekshirib, ularni qayta tanlang.';
  @override
  String get mediaFailed => 'Rasmlar kutubxonasi ochilmadi. Qayta urining yoki fayl tanlang.';
  @override
  late final _Translations$sendTab$mobile$uz mobile = _Translations$sendTab$mobile$uz._(_root);
  @override
  String get ready => 'Qabul qilishga tayyor';
  @override
  String get startingReceiver => 'Qabul qilish boshlanmoqda';
  @override
  String get replaceContent => 'Tanlovni almashtirish';
  @override
  String get dropToReplace => 'Joriy tanlovni almashtirish uchun shu yerga tashlang';
  @override
  String get noDevices => 'Yaqin atrofda qurilmalar yoʻq';
  @override
  String get chooseDevice => 'Qurilma tanlash';
  @override
  String get connectByIp => 'IP orqali ulanish';
  @override
  String get preparingShare => 'Ulashiladigan elementlar tayyorlanmoqda';
  @override
  String get connecting => 'Qurilmaga ulanilmoqda';
  @override
  String get scanning => 'Yaqin qurilmalar qidirilmoqda…';
  @override
  String get discoveryHint => 'Ikkala qurilmada Kaze’ni oching va ularni bitta tarmoqqa ulang.';
  @override
  String sendTo({required Object device}) => 'Qabul qiluvchi: ${device}';
  @override
  String get ipSuffix => 'Oxirgi oktet';
  @override
  String get dropHere => 'Fayl yoki jildlarni shu yerga tashlang';
  @override
  String get selectFiles => 'Fayllarni tanlash';
  @override
  String get receiveHere => 'Keyingi fayllarni shu yerga olish';
  @override
  String get currentBatch => 'Oxirgi qabul qilinganlar';
  @override
  String get nextBatch => 'Keyingi fayllar saqlanadigan joy';
  @override
  String get restoreFolder => 'Standart jilddan foydalanish';
  @override
  String get invalidFolder => 'Keyingi uzatish uchun mavjud jildni tanlang.';
  @override
  String get shareFailed => 'Ulashilgan ayrim fayllar ochilmadi. Ularni Kaze’da qayta tanlang.';
  @override
  String get pickerFailed => 'Tizim fayl tanlagichi ochilmadi. Fayl menejeridan Kaze orqali ulashib koʻring.';
  @override
  String get unreadableSelection => 'Tanlangan ayrim fayllar oʻqilmadi. Ularni qayta tanlang.';
  @override
  String get cameraFailed => 'Suratga olib boʻlmadi. Qayta urining yoki albomdan rasm tanlang.';
  @override
  String get transfers => 'Uzatishlar';
  @override
  String get chooseContent => 'Yuboriladigan kontentni tanlang';
  @override
  String get transfer => 'Uzatish';
  @override
  String get attribution => 'Kaze LocalSend asosida yaratilgan. Uni Cedarflake mustaqil rivojlantiradi.';
  @override
  String get title => 'Yuborish';
  @override
  late final _Translations$sendTab$selection$uz selection = _Translations$sendTab$selection$uz._(_root);
  @override
  late final _Translations$sendTab$picker$uz picker = _Translations$sendTab$picker$uz._(_root);
  @override
  String get shareIntentInfo => 'Fayllarni osonroq tanlash uchun mobil qurilmangizning "Ulashish" funksiyasidan ham foydalanishingiz mumkin.';
  @override
  String get nearbyDevices => 'Yaqin atrofdagi qurilmalar';
  @override
  String get thisDevice => 'Bu qurilma';
  @override
  String get scan => 'Qurilmalarni qidirish';
  @override
  String get manualSending => 'Qoʻlda yuborish';
  @override
  String get sendMode => 'Yuborish rejimi';
  @override
  late final _Translations$sendTab$sendModes$uz sendModes = _Translations$sendTab$sendModes$uz._(_root);
  @override
  String get sendModeHelp => 'Tushuntirish';
  @override
  String get help => 'Ikkala qurilma bir tarmoqqa ulanganini tekshiring.';
  @override
  String get placeItems => 'Ulashish uchun elementlarni joylashtiring.';
}

// Path: settingsTab
class _Translations$settingsTab$uz extends Translations$settingsTab$en {
  _Translations$settingsTab$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sozlamalar';
  @override
  late final _Translations$settingsTab$general$uz general = _Translations$settingsTab$general$uz._(_root);
  @override
  late final _Translations$settingsTab$receive$uz receive = _Translations$settingsTab$receive$uz._(_root);
  @override
  late final _Translations$settingsTab$send$uz send = _Translations$settingsTab$send$uz._(_root);
  @override
  late final _Translations$settingsTab$network$uz network = _Translations$settingsTab$network$uz._(_root);
  @override
  late final _Translations$settingsTab$other$uz other = _Translations$settingsTab$other$uz._(_root);
  @override
  String get advancedSettings => 'Qoʻshimcha sozlamalar';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$uz extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Muammolarni bartaraf etish';
  @override
  String get subTitle => 'Ikkala qurilmadagi sozlamalarni solishtiring.';
  @override
  String get solution => 'Yechim:';
  @override
  String get fixButton => 'Kiruvchi ulanishlarga ruxsat berish';
  @override
  late final _Translations$troubleshootPage$firewall$uz firewall = _Translations$troubleshootPage$firewall$uz._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$uz noDiscovery = _Translations$troubleshootPage$noDiscovery$uz._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$uz noConnection = _Translations$troubleshootPage$noConnection$uz._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$uz extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tarmoq interfeyslari';
  @override
  String get info =>
      'Kaze odatda barcha mavjud tarmoqlardan foydalanadi. Ishlatilmaydigan tarmoqlarni tanlang va qabul qilishni qayta ishga tushiring.';
  @override
  String get preview => 'Oldindan koʻrish';
  @override
  String get whitelist => 'Ruxsat etilganlar roʻyxati';
  @override
  String get blacklist => 'Taqiqlanganlar roʻyxati';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$uz extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Qisman bajarildi';
  @override
  String get timedOut => 'Vaqt tugadi';
  @override
  String get declined => 'Rad etildi';
  @override
  String get withdrawn => 'Qaytarib olindi';
  @override
  String get canceled => 'Bekor qilindi';
  @override
  String get failed => 'Xatolik';
  @override
  String get clipboardFile => 'Buferdagi fayl';
  @override
  String get clipboardExpired => 'Buferdagi fayl muddati tugadi';
  @override
  String get earlier => 'Avvalgi yozuvlar';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    n,
    other: '${n} ta element',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    n,
    other: '${n} ta uzatish',
  );
  @override
  String get title => 'Tarix';
  @override
  String get openFolder => 'Papkani ochish';
  @override
  String get deleteHistory => 'Tarixni oʻchirish';
  @override
  String get empty => 'Hozircha uzatishlar yoʻq';
  @override
  String get hint => 'Yuborilgan va qabul qilingan fayl hamda xabarlar shu yerda koʻrinadi.';
  @override
  String get disabledHint => 'Yangi uzatishlar saqlanishi uchun sozlamalarda “Tarixga saqlash”ni yoqing.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$uz entryActions = _Translations$receiveHistoryPage$entryActions$uz._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$uz extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ilovalar (APK)';
  @override
  String get excludeSystemApps => 'Tizim ilovalarini chiqarib tashlash';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Ishga tushmaydigan ilovalarni chiqarib tashlash';
  @override
  String get filters => 'Ilovalarni filtrlash';
  @override
  String get noResults => 'Mos ilova topilmadi';
  @override
  String get loadFailed => 'Ilovalar yuklanmadi';
  @override
  String apps({required Object n}) => '${n} ta ilova';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$uz extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Buferni sinxronlash';
  @override
  String get clipboardSyncHint =>
      'Ikkala qurilmada ham yoqilsa, buferdan yuborilgan kontent boshqa qurilma buferi tarkibini almashtiradi. Fayllar Kaze’da 24 soat saqlanadi.';
  @override
  String get clipboardNotSaved => 'Sozlama saqlanmadi. Sinxronlash oʻchiq.';
  @override
  String get clipboardRevokePending => 'Sinxronlash vaqtincha oʻchirilgan. Kaze’ni qayta ishga tushirishdan oldin yana saqlab koʻring.';
  @override
  String get clipboardUnavailable => 'Tasdiqlangan va shifrlangan ulanish kerak.';
  @override
  String get title => 'Qurilma tafsilotlari';
  @override
  String get nickname => 'Taxallus';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Faqat shu qurilmada koʻrinadi. Qurilma nomini ishlatish uchun boʻsh qoldiring.';
  @override
  String get favorite => 'Sevimli';
  @override
  String get verify => 'Qurilmani tasdiqlash';
  @override
  String get verifyHint => 'Ikkala qurilmada belgilar yoki raqamli izlar bir xil ekanini tekshiring.';
  @override
  late final _Translations$deviceDetailsPage$info$uz info = _Translations$deviceDetailsPage$info$uz._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$uz channels = _Translations$deviceDetailsPage$channels$uz._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$uz logs = _Translations$deviceDetailsPage$logs$uz._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$uz extends Translations$verifyPage$en {
  _Translations$verifyPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tasdiqlash';
  @override
  String get icons => 'Belgilar';
  @override
  String get text => 'Matn';
  @override
  String get question => 'Boshqa qurilmada ham xuddi shunday koʻrinyaptimi?';
}

// Path: receivePage
class _Translations$receivePage$uz extends Translations$receivePage$en {
  _Translations$receivePage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Qabul tasdiqlanmadi. Fayl qabul qilishni qayta ishga tushiring va yuboruvchidan yana urinishini soʻrang.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    n,
    one: 'sizga fayl yubormoqchi',
    other: 'sizga ${n} ta fayl yubormoqchi',
  );
  @override
  String get subTitleMessage => 'sizga xabar yubordi:';
  @override
  String get subTitleLink => 'sizga havola yubordi:';
  @override
  String get canceled => 'Yuboruvchi soʻrovni bekor qildi.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$uz extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Qabul qilinmaydi';
  @override
  String selected({required Object total, required Object selected}) => '${total} tadan ${selected} tasi tanlandi';
  @override
  String get title => 'Qabul qilish parametrlari';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Ilova jildi';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Papkalar mavjud boʻlgani uchun avtomatik oʻchirildi.';
}

// Path: sendPage
class _Translations$sendPage$uz extends Translations$sendPage$en {
  _Translations$sendPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Nazorat summasi hisoblanmoqda (${curr} / ${n})';
  @override
  String get waiting => 'Qabul qiluvchi kutilmoqda';
  @override
  String get rejected => 'Qabul qiluvchi soʻrovni rad etdi.';
  @override
  String get tooManyAttempts => 'PIN kod kiritish urinishlari haddan oshdi';
  @override
  String get busy => 'Qabul qiluvchi boshqa soʻrov bilan band.';
}

// Path: progressPage
class _Translations$progressPage$uz extends Translations$progressPage$en {
  _Translations$progressPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Qabul qilingan fayllar';
  @override
  String get sent => 'Yuborilgan fayllar';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    n,
    other: '${n} ta fayl',
  );
  @override
  String get retry => 'Qayta urinish';
  @override
  String get titleSending => 'Fayllar yuborilmoqda';
  @override
  String get titleReceiving => 'Fayllar qabul qilinmoqda';
  @override
  String get savedToGallery => 'Suratlarga saqlandi';
  @override
  late final _Translations$progressPage$total$uz total = _Translations$progressPage$total$uz._(_root);
  @override
  late final _Translations$progressPage$remainingTime$uz remainingTime = _Translations$progressPage$remainingTime$uz._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$uz extends Translations$webSharePage$en {
  _Translations$webSharePage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Havola orqali ulashish';
  @override
  String get loading => 'Yuklab olish havolasi tayyorlanmoqda';
  @override
  String get stopping => 'Havola orqali ulashish toʻxtatilmoqda';
  @override
  String get error => 'Yuklab olish havolasi tayyorlanmadi';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    n,
    one: 'Havolani brauzerda oching',
    other: 'Havolalardan birini brauzerda oching',
  );
  @override
  String get requests => 'Soʻrovlar';
  @override
  String get noRequests => 'Hali soʻrovlar yoʻq.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Soʻrovlarni avtomatik qabul qilish';
  @override
  String get requirePin => 'PIN talab qilish';
  @override
  String pinHint({required Object pin}) => 'PIN "${pin}"';
  @override
  String get encryptionHint => 'Kaze oʻzi imzolagan sertifikatdan foydalanadi. Brauzer uni tasdiqlashingizni soʻrashi mumkin.';
  @override
  String pendingRequests({required Object n}) => 'Kutilayotgan soʻrovlar: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$uz extends Translations$webReceivePage$en {
  _Translations$webReceivePage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Havola orqali qabul qilish';
}

// Path: aboutPage
class _Translations$aboutPage$uz extends Translations$aboutPage$en {
  _Translations$aboutPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze haqida';
  @override
  List<String> get description => [
    'Kaze orqali bitta mahalliy tarmoqdagi qurilmalar orasida fayl, jild va matn yuboring. Hisob yoki internet aloqasi shart emas.',
  ];
  @override
  String get author => 'Muallif';
  @override
  String get contributors => 'Hissa qoʻshuvchilar';
  @override
  String get packagers => 'Paketlovchilar';
  @override
  String get translators => 'Tarjimonlar';
  @override
  String get licenses => 'Ochiq kodli litsenziyalar';
  @override
  String get diagnostics => 'Diagnostika';
  @override
  String get project => 'GitHub’dagi Kaze';
  @override
  String get credits => 'LocalSend mualliflariga tashakkur';
}

// Path: donationPage
class _Translations$donationPage$uz extends Translations$donationPage$en {
  _Translations$donationPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xayriya';
  @override
  String get info =>
      'LocalSend bepul, ochiq manbali va reklamasiz. Agar ilova sizga yoqqan boʻlsa, xayriya bilan rivojlanishni qoʻllab-quvvatlashingiz mumkin.';
  @override
  String donate({required Object amount}) => '${amount} xayriya qilish';
  @override
  String get thanks => 'Katta rahmat!';
  @override
  String get restore => 'Xaridni tiklash';
}

// Path: diagnostics
class _Translations$diagnostics$uz extends Translations$diagnostics$en {
  _Translations$diagnostics$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Nosozliklarni tuzatish rejimi';
  @override
  String get portableMode => 'Koʻchma rejim';
  @override
  String get executable => 'Bajariladigan fayl yoʻli';
  @override
  String get workingDirectory => 'Ish jildi';
  @override
  String get settingsPath => 'Sozlamalar fayli';
  @override
  String get arguments => 'Ishga tushirish parametrlari';
  @override
  String get discovery => 'Qurilmalarni qidirish';
  @override
  String get httpLogs => 'HTTP jurnallari';
  @override
  String get copyLogs => 'Barcha jurnallarni nusxalash';
  @override
  String get clearLogs => 'Jurnallarni tozalash';
  @override
  String get clearSettings => 'Sozlamalarni tozalash';
  @override
  String get clearWarning => 'Sozlamalar, saralanganlar, tarix va qurilma identifikatori oʻchadi. Keyin Kaze’ni qayta ishga tushiring.';
  @override
  String get resetIdentity => 'Qurilma identifikatorini yangilash';
  @override
  String get resetWarning => 'Kaze bu qurilma uchun yangi identifikator yaratadi. Boshqa qurilmalar uni qayta tasdiqlashi kerak.';
  @override
  String get fingerprint => 'Sertifikatning raqamli izi (SHA-256)';
  @override
  String get certificate => 'Sertifikat';
  @override
  String get publicKey => 'Ochiq kalit';
}

// Path: changelogPage
class _Translations$changelogPage$uz extends Translations$changelogPage$en {
  _Translations$changelogPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Oʻzgarishlar tarixini yuklab boʻlmadi.';
  @override
  String get translation => 'Tarjima';
  @override
  String get mobile => 'Mobil';
  @override
  String get desktop => 'Kompyuter';
  @override
  String get breaking => 'Avvalgi versiyaga mos kelmaydigan oʻzgarish';
  @override
  String get other => 'Boshqa oʻzgarishlar';
  @override
  String get fixes => 'Tuzatilgan xatolar';
  @override
  String get performance => 'Unumdorlik';
  @override
  String get security => 'Xavfsizlik';
  @override
  String get features => 'Yangi imkoniyatlar';
  @override
  String get title => 'Oʻzgarishlar tarixi';
  @override
  String get preview => 'Kaze sinov versiyasi';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Fayl menejeridan keyingi uzatish uchun qabul jildini tanlang.',
      'Android ilovasidan ulashing yoki Kaze’da fayl tanlab, bir nechta qurilmaga bir vaqtda yuboring.',
      'Manba va manzil qoʻllasa, Kaze faylning asl oʻzgartirilgan vaqtini saqlaydi.',
    ],
    '0.1.0-beta.1': [
      'Sevimli qurilmalar oflayn holatda ham koʻrinadi. Fayllar faqat tanlangan qurilmalarning onlayn boʻlganlariga yuboriladi.',
      'IP manzil orqali ulanishda qurilmani tekshirish va sevimlilarga qoʻshish uchun yulduzchani tanlang.',
      'Telefon yoki planshetda tanlangan fayllarni saqlagan holda qurilmani almashtirish uchun qabul qiluvchi yonidagi strelkani bosing.',
      'Ulashilgan fayllarning ayrimlari ochilmasa, Kaze sizga xabar beradi. Qolgan fayllar yuborishga tayyor turadi.',
    ],
    '0.1.0-alpha.8': [
      'Tarmoq tafsilotlarini koʻrish, qabulni yoqish yoki oʻchirish uchun telefon ekranining yuqorisidagi qurilma belgisiga teging.',
      'Har bir qurilmada ikkinchi qurilma tafsilotlarini ochib, bufer sinxronlashni yoqing. Matn yoki qoʻllab-quvvatlanadigan fayllarni buferdan yuborib, boshqa qurilmaga joylang. Nusxalashning oʻzi hech narsa yubormaydi.',
      'Windows’da keyingi uzatish uchun tanlangan jildni qabul menyusidan tekshiring yoki tanlovni bekor qiling. Standart jild oʻzgarmaydi.',
      'Uzatish bekor qilingan yoki qisman yakunlangan boʻlsa ham, tarixdan qaysi fayllar yetib kelganini bilib oling.',
      'Uzatish amalga oshmasa, Kaze nima boʻlganini va nima qilish mumkinligini tushuntiradi.',
      'Terminaldan fayl, jild va matn yuborish uchun Windows, macOS yoki Linux tizimiga mos alohida Kaze CLI vositasini yuklab oling.',
    ],
    '0.1.0-alpha.7': [
      'Bir panelli planshetda fayllar va mediani qurilmalar roʻyxati ustidan tanlang. Yaqindagi qurilmalar tarmoqqa ulangach, pastda koʻrinadi.',
      'Ikki panelli koʻrinishda qurilma qatoriga tegib uni tanlang. Yulduzcha orqali saralanganlarni boshqaring, maʼlumot tugmasi orqali tafsilotlarni koʻring.',
      'Ikki panelli planshetda qurilma tanlashdan oldin Yuborish tugmasiga teging. Bir yoki bir nechta qurilmani tanlang yoki qoralamani saqlash uchun panelni yoping.',
      'Planshetni aylantirganda, hatto saralanganlar ochiq boʻlsa ham, tanlangan fayl va qurilmalar saqlanadi.',
    ],
    '0.1.0-alpha.6': [
      'Kompyuterda Yuborish tugmasini bosib, bir yoki bir nechta qurilmani tanlang. Tanlov mavjud boʻlsa, uzatish darhol boshlanadi. Kaze keyingi safar ham uni eslab qoladi.',
      'Qurilmani tanlash uchun kompyuterda uning qatorini bosing. Yulduzcha va maʼlumot tugmasi tanlovni oʻzgartirmaydi.',
      'Qurilma tafsilotlari, tarix va sozlamalar bir xil oʻtish effektlarini ishlatadi va harakatni kamaytirish sozlamasini hisobga oladi.',
      'Har bir fayl uzatilishini kuzating. Natijalarni yopganda yuborilmagan tanlov saqlanib qoladi.',
      'Fayllarni koʻrish uchun tarixdagi uzatishni oching. Guruh raqamisiz eski yozuvlar alohida koʻrsatiladi.',
      'Android’da qabul qilingan fayllarni tizimning Yuklanmalar jildiga saqlang. Galereyadan ulashilgan rasmlarning oʻzgartirilgan vaqti imkoni boʻlsa saqlanadi.',
      'Havola orqali tanlangan fayllarni yoki hammasini ZIP shaklida yuklab oling.',
      'Kichikroq yangilanish uchun Android qurilmangizga mos APK faylini tanlang.',
    ],
    '0.1.0-alpha.5': [
      'Kompyuter va telefonda yoʻl-yoʻl olmaxon belgisini qidiring.',
      'Och va toʻq mavzularda kashtan ranglarini sinab koʻring. Sozlamalar → Rang boʻlimida Kaze’ni tanlang.',
      'Android mavzuli belgilarida, tezkor sozlamalarda va uzatish bildirishnomalarida olmaxon koʻrinadi.',
      'macOS’da natijani yopganingizda yoki yangi uzatishni boshlaganingizda Dock belgisidagi avvalgi natija oʻchadi.',
    ],
    '0.1.0-alpha.4': [
      'Telefonni yotiq tutganda fayllar va qurilmalar yonma-yon turadi. Roʻyxatni aylantirganda ham yuborish tugmasi koʻrinadi.',
      'Planshetni aylantirganda yoki boʻlingan oyna oʻlchami oʻzgarganda tanlov saqlanadi. Keng oynada ikki panel koʻrinadi.',
      'Android’dan ulashilgan rasmlarni varaqlayotganda kichik tasvirlar fonda yuklanadi.',
      'Ulashish paneli yopilganda boshqa qurilma yoki boʻsh Kaze ekrani bir zumga koʻrinib ketmaydi.',
      'Kiruvchi fayllarning uzun nomlari bir satrda koʻrsatiladi.',
    ],
    '0.1.0-alpha.3': [
      'Jarayonni uzatish sahifasida kuzating va qurilma qatoridan saqlash jildini oching.',
      'Kelgan fayllar, xabarlar va havolalarni shu ekranda koʻrib, avvalgi tanlovga qayting.',
      'Boshqa Android ilovasidan ulashganda oʻsha ilova Kaze paneli ortida koʻrinib turadi.',
      'Fayl menejeridagi Yuborish menyusidan Kaze’ni toping.',
    ],
    '0.1.0-alpha.2': [
      'Kompyuter oynasini oʻzgartiring, kattalashtiring yoki avvalgi oʻlchamga qaytaring. Qurilmalar va tanlangan fayllar yonma-yon qoladi.',
      'Kaze oxirgi odatiy oʻlchamda ochilishi uchun sozlamalarda oyna oʻlchamini va joylashuvini eslab qolishni yoqing.',
    ],
    '0.1.0-alpha.1': [
      'Kompyuterdan fayl yuboring yoki keyingi uzatish uchun jild tanlang.',
      'Telefondagi ilovadan ulashing, tanlovni tekshiring va bir yoki bir nechta qurilmani tanlang.',
      'Manba va manzil qoʻllasa, asl oʻzgartirilgan vaqt saqlanadi.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$uz extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} versiyasidagi yangiliklar';
  @override
  late final _Translations$whatsNewPage$changes$uz changes = _Translations$whatsNewPage$changes$uz._(_root);
}

// Path: dialogs
class _Translations$dialogs$uz extends Translations$dialogs$en {
  _Translations$dialogs$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$uz addFile = _Translations$dialogs$addFile$uz._(_root);
  @override
  late final _Translations$dialogs$openFile$uz openFile = _Translations$dialogs$openFile$uz._(_root);
  @override
  late final _Translations$dialogs$addressInput$uz addressInput = _Translations$dialogs$addressInput$uz._(_root);
  @override
  late final _Translations$dialogs$cancelSession$uz cancelSession = _Translations$dialogs$cancelSession$uz._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$uz cannotOpenFile = _Translations$dialogs$cannotOpenFile$uz._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$uz encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$uz._(_root);
  @override
  late final _Translations$dialogs$errorDialog$uz errorDialog = _Translations$dialogs$errorDialog$uz._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$uz favoriteDialog = _Translations$dialogs$favoriteDialog$uz._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$uz favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$uz._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$uz favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$uz._(_root);
  @override
  late final _Translations$dialogs$fileInfo$uz fileInfo = _Translations$dialogs$fileInfo$uz._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$uz fileNameInput = _Translations$dialogs$fileNameInput$uz._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$uz historyClearDialog = _Translations$dialogs$historyClearDialog$uz._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$uz localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$uz._(_root);
  @override
  late final _Translations$dialogs$messageInput$uz messageInput = _Translations$dialogs$messageInput$uz._(_root);
  @override
  late final _Translations$dialogs$noFiles$uz noFiles = _Translations$dialogs$noFiles$uz._(_root);
  @override
  late final _Translations$dialogs$noPermission$uz noPermission = _Translations$dialogs$noPermission$uz._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$uz notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$uz._(_root);
  @override
  late final _Translations$dialogs$qr$uz qr = _Translations$dialogs$qr$uz._(_root);
  @override
  late final _Translations$dialogs$quickActions$uz quickActions = _Translations$dialogs$quickActions$uz._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$uz quickSaveNotice = _Translations$dialogs$quickSaveNotice$uz._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$uz quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$uz._(_root);
  @override
  late final _Translations$dialogs$pin$uz pin = _Translations$dialogs$pin$uz._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$uz sendModeHelp = _Translations$dialogs$sendModeHelp$uz._(_root);
  @override
  late final _Translations$dialogs$zoom$uz zoom = _Translations$dialogs$zoom$uz._(_root);
}

// Path: sanitization
class _Translations$sanitization$uz extends Translations$sanitization$en {
  _Translations$sanitization$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Fayl nomi boʻsh boʻlishi mumkin emas';
  @override
  String get invalid => 'Fayl nomida yaroqsiz belgilar mavjud';
}

// Path: tray
class _Translations$tray$uz extends Translations$tray$en {
  _Translations$tray$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze’dan chiqish';
  @override
  String get closeWindows => 'Chiqish';
}

// Path: web
class _Translations$web$uz extends Translations$web$en {
  _Translations$web$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN kiriting';
  @override
  String get invalidPin => 'Notoʻgʻri PIN';
  @override
  String get tooManyAttempts => 'Juda koʻp urinishlar';
  @override
  String get rejected => 'Rad etildi';
  @override
  String get files => 'Fayllar';
  @override
  String get fileName => 'Fayl nomi';
  @override
  String get size => 'Hajmi';
}

// Path: assetPicker
class _Translations$assetPicker$uz extends Translations$assetPicker$en {
  _Translations$assetPicker$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Tasdiqlash';
  @override
  String get cancel => 'Bekor qilish';
  @override
  String get edit => 'Tahrirlash';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Yuklab boʻlmadi';
  @override
  String get original => 'Asl';
  @override
  String get preview => 'Oldindan koʻrish';
  @override
  String get select => 'Tanlash';
  @override
  String get emptyList => 'Roʻyxat boʻsh';
  @override
  String get unSupportedAssetType => 'Qoʻllab-quvvatlanmaydigan fayl turi.';
  @override
  String get unableToAccessAll => 'Qurilmadagi barcha fayllarga kirib boʻlmadi';
  @override
  String get viewingLimitedAssetsTip => 'Faqat ilova kira oladigan fayllar va albomlarni koʻring.';
  @override
  String get changeAccessibleLimitedAssets => 'Kirish mumkin boʻlgan fayllarni yangilash uchun bosing';
  @override
  String get accessAllTip =>
      'Ilova qurilmadagi baʼzi fayllarga kira oladi. Tizim sozlamalariga oʻting va ilovaga qurilmadagi barcha mediaga kirishga ruxsat bering.';
  @override
  String get goToSystemSettings => 'Tizim sozlamalariga oʻtish';
  @override
  String get accessLimitedAssets => 'Cheklangan kirish bilan davom etish';
  @override
  String get accessiblePathName => 'Kirish mumkin boʻlgan fayllar';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Rasm';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Boshqa media';
  @override
  String get sActionPlayHint => 'ijro etish';
  @override
  String get sActionPreviewHint => 'oldindan koʻrish';
  @override
  String get sActionSelectHint => 'tanlash';
  @override
  String get sActionSwitchPathLabel => 'yoʻlni oʻzgartirish';
  @override
  String get sActionUseCameraHint => 'kameradan foydalanish';
  @override
  String get sNameDurationLabel => 'davomiylik';
  @override
  String get sUnitAssetCountLabel => 'soni';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$uz extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Qurilma nomi:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$uz extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Har safar soʻrash';
  @override
  String get favorites => 'Faqat saralanganlar';
  @override
  String get on => 'Barcha qurilmalar';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$uz extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Kontent tanlash';
  @override
  String get contentHint => 'Fayllar, jildlar, rasmlar yoki matn';
  @override
  String get receiverOff => 'Qabul qilish oʻchiq';
  @override
  String get stoppingReceiver => 'Qabul qilish toʻxtatilmoqda';
  @override
  String get receiverInUse => 'Uzatish va ulashish tugagach, bu sozlamani oʻzgartirish mumkin.';
  @override
  String get receiverChanged => 'Qabul holati oʻzgardi. Tekshirib, qayta urining.';
  @override
  String get receiverStopFailed => 'Qabul qilish toʻxtagani tasdiqlanmadi.';
  @override
  String selected({required Object n}) => '${n} ta tanlandi';
  @override
  String get clear => 'Tozalash';
  @override
  String get cleared => 'Tanlov tozalandi';
  @override
  String get undo => 'Qaytarish';
  @override
  String get newDevice => 'Qurilma qoʻshish';
  @override
  String get to => 'Kimga';
  @override
  String several({required Object n}) => '${n} ta qurilmaga yuborish';
  @override
  String get link => 'Havola';
  @override
  String get browse => 'Fayllarni koʻrish';
  @override
  String get browseHint => 'Tizim fayl tanlagichida bir nechta faylni tanlang';
  @override
  String get folder => 'Jild tanlash';
  @override
  String get folderHint => 'Ichki jildlardagi fayllarni ham qoʻshish';
  @override
  String get emptyFolder => 'Bu jildda yuboriladigan fayl yoʻq.';
  @override
  String get receive => 'Fayllar qabul qilinsinmi?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$uz extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Yuborishga tayyor';
  @override
  String get empty => 'Hali hech narsa tanlanmagan';
  @override
  String pasteHint({required Object shortcut}) => 'Fayl, rasm yoki matn joylash uchun ${shortcut} tugmalarini bosing';
  @override
  String get remove => 'Tanlovdan chiqarish';
  @override
  String get clear => 'Tanlovni tozalash';
  @override
  String get title => 'Tanlov';
  @override
  String files({required Object files}) => '${files} tanlandi';
  @override
  String size({required Object size}) => 'Hajmi: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$uz extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albomlar';
  @override
  String get images => 'Rasmlar';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Videolar';
  @override
  String get otherFiles => 'Boshqa fayllar';
  @override
  String get file => 'Fayl';
  @override
  String get folder => 'Papka';
  @override
  String get media => 'Media';
  @override
  String get text => 'Matn';
  @override
  String get app => 'Ilova';
  @override
  String get clipboard => 'Bufer';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$uz extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Bitta qabul qiluvchi';
  @override
  String get multiple => 'Bir nechta qabul qiluvchi';
  @override
  String get link => 'Havola orqali ulashish';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$uz extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Umumiy';
  @override
  String get brightness => 'Mavzu';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$uz brightnessOptions = _Translations$settingsTab$general$brightnessOptions$uz._(
    _root,
  );
  @override
  String get color => 'Rang';
  @override
  late final _Translations$settingsTab$general$colorOptions$uz colorOptions = _Translations$settingsTab$general$colorOptions$uz._(_root);
  @override
  String get language => 'Til';
  @override
  late final _Translations$settingsTab$general$languageOptions$uz languageOptions = _Translations$settingsTab$general$languageOptions$uz._(_root);
  @override
  String get saveWindowPlacement => 'Chiqishdan soʻng oyna joylashuvini saqlash';
  @override
  String get saveWindowPlacementWindows => 'Oyna oʻlchami va joylashuvini eslab qolish';
  @override
  String get alwaysOnTop => 'Doim yuqorida';
  @override
  String get alwaysOnTopUnavailable => 'Waylandda qoʻllab-quvvatlanmaydi';
  @override
  String get minimizeToTray => 'Yopganda tizim treyi/menyu paneliga kichraytirish';
  @override
  String get launchAtStartup => 'Tizimga kirgandan soʻng avtomatik ishga tushirish';
  @override
  String get launchMinimized => 'Avtomatik ishga tushirish: yashirin holda boshlash';
  @override
  String get showInContextMenu => 'Fayl menejeri menyularida Kaze’ni koʻrsatish';
  @override
  String get contextMenuHint =>
      'Fayllarni oʻng tugma bilan bosing va Yuborish → Kaze ni tanlang. Fayllarni jildga qabul qilish uchun undagi boʻsh joyni oʻng tugma bilan bosing.';
  @override
  String get softwareRendering => 'Dasturiy renderlash';
  @override
  String get softwareRenderingDescription =>
      'Oyna boʻsh qolsa, buzilib koʻrinsa yoki ishga tushganda yopilsa, foydalaning. Qayta ishga tushirilgandan soʻng kuchga kiradi.';
  @override
  String get animations => 'Animatsiyalar';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$uz extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Qabul qilish';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Avtomatik tugatish';
  @override
  String get destination => 'Papkaga saqlash';
  @override
  String get downloads => 'Yuklanmalar';
  @override
  String get saveToGallery => 'Mediani galereyaga saqlash';
  @override
  String get saveToHistory => 'Tarixga saqlash';
  @override
  String get verifyChecksums => 'Fayllarni qabul qilishda nazorat summalarini tekshirish';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$uz extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yuborish';
  @override
  String get shareViaLinkAutoAccept => '"Havola orqali ulashish" rejimida soʻrovlarni avtomatik qabul qilish';
  @override
  String get createChecksums => 'Fayllarni yuborishda nazorat summalarini yaratish';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$uz extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tarmoq';
  @override
  String get needRestart => 'Oʻzgarishlar kuchga kirishi uchun qabul qilishni qayta ishga tushiring';
  @override
  String get server => 'Fayl qabul qilish';
  @override
  String get alias => 'Qurilma nomi';
  @override
  String get deviceType => 'Qurilma turi';
  @override
  late final _Translations$settingsTab$network$deviceTypes$uz deviceTypes = _Translations$settingsTab$network$deviceTypes$uz._(_root);
  @override
  String get deviceModel => 'Qurilma modeli';
  @override
  String get port => 'Port';
  @override
  String get network => 'Tarmoq';
  @override
  late final _Translations$settingsTab$network$networkOptions$uz networkOptions = _Translations$settingsTab$network$networkOptions$uz._(_root);
  @override
  String get discoveryTimeout => 'Qidirish muddati (ms)';
  @override
  String get invalidTimeout => 'Millisekundda musbat butun son kiriting.';
  @override
  String get useSystemName => 'Tizim nomidan foydalanish';
  @override
  String get generateRandomAlias => 'Qurilma nomini yaratish';
  @override
  String portWarning({required Object defaultPort}) =>
      'Maxsus portdan foydalanayotganingiz uchun boshqa qurilmalar sizni aniqlay olmasligi mumkin. (standart: ${defaultPort})';
  @override
  String get encryption => 'Shifrlash';
  @override
  String get multicastGroup => 'Multicast manzili';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Maxsus multicast manzilidan foydalanayotganingiz uchun boshqa qurilmalar sizni aniqlay olmasligi mumkin. (standart: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$uz extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Boshqa';
  @override
  String get support => 'LocalSend’ni qoʻllab-quvvatlash';
  @override
  String get donate => 'Xayriya';
  @override
  String get privacyPolicy => 'Maxfiylik siyosati';
  @override
  String get termsOfUse => 'Foydalanish shartlari';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$uz extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Amal bajarilmadi. Ruxsatlar yoki tarmoqlararo ekran sozlamalarini tekshiring.';
  @override
  String confirm({required Object port}) =>
      'Bu qoidalar barcha tarmoq profillarida ${port} porti orqali kiruvchi TCP va UDP ulanishlariga ruxsat beradi. Windows administrator ruxsatini soʻraydi.';
  @override
  String get preview => 'Tarmoqlararo ekran buyruqlarini koʻrish';
  @override
  String get symptom => 'Yubora olaman, ammo qabul qila olmayman';
  @override
  String solution({required Object port}) =>
      'Tarmoqlararo ekran Kaze’ga ${port} portida TCP va UDP ulanishlarini qabul qilishga ruxsat berishini tekshiring.';
  @override
  String get openFirewall => 'Tarmoqlararo ekran sozlamalarini ochish';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$uz extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Qurilma topilmadi';
  @override
  String get solution =>
      'Qurilmalarni bir xil mahalliy tarmoqqa ulang. Port, guruhli uzatish manzili va shifrlash sozlamalarini solishtiring. Qurilmalar roʻyxatidan IP manzil orqali ham ulanish mumkin.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$uz extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ikkala qurilma ham ulana olmayapti';
  @override
  String get solution =>
      'Ikkala qurilmada ham qabul qilish yoqilganini tekshiring. Ayrim mehmon tarmoqlari qurilmalarni ajratib turadi. Oʻzaro aloqa qilish mumkin boʻlgan tarmoqni sinab koʻring.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$uz extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Faylni ochish';
  @override
  String get showInFolder => 'Papkada koʻrsatish';
  @override
  String get info => 'Maʼlumot';
  @override
  String get deleteFromHistory => 'Tarixdan oʻchirish';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$uz extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nomi';
  @override
  String get version => 'Versiya';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$uz extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ulanish tafsilotlari';
  @override
  String get copy => 'Manzil va portni nusxalash';
  @override
  String get encrypted => 'Shifrlangan ulanish';
  @override
  String get unencrypted => 'Shifrlanmagan ulanish';
  @override
  String get mixed => 'Ayrim manzillar shifrlanmagan';
  @override
  String get unavailable => 'Mahalliy manzil mavjud emas';
  @override
  String get you => 'Siz';
  @override
  String get outgoing => 'Shu qurilmadan';
  @override
  String get incoming => 'Boshqa qurilmadan';
  @override
  String get unreachable => 'Hech bir manzilga ulanib boʻlmadi';
  @override
  String get works => 'Ishlaydi';
  @override
  String get notTested => 'Sinalmagan';
  @override
  String get failed => 'Muvaffaqiyatsiz';
  @override
  String get notSeen => 'Koʻrilmagan';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$uz extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ulanishlar tarixi';
  @override
  String get empty => 'Hozircha ulanishlar qayd etilmagan.';
  @override
  String get refresh => 'Tarixni yangilash';
  @override
  String get copy => 'Ulanishlar tarixini nusxalash';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} orqali ulanildi (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} orqali ulanib boʻlmadi (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Biz bilan ${protocol} orqali bogʻlandi (${host})';
  @override
  String multicastInbound({required Object host}) => 'Eʼlon qabul qilindi (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$uz extends Translations$progressPage$total$en {
  _Translations$progressPage$total$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$uz title = _Translations$progressPage$total$title$uz._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fayllar: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Hajmi: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Tezlik: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$uz extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    m,
    other: '${m}daq',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uz'))(
    h,
    other: '${h}soat',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$uz extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$uz v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$uz._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$uz extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tanlovga qoʻshish';
  @override
  String get content => 'Nima qoʻshmoqchisiz?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$uz extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faylni ochish';
  @override
  String get content => 'Qabul qilingan faylni ochmoqchimisiz?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$uz extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Qurilmaga ulanish';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP manzil';
  @override
  String get recentlyUsed => 'Yaqinda ishlatilgan: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$uz extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uzatish toʻxtatilsinmi?';
  @override
  String get content => 'Oxirigacha uzatilmagan fayllarni qayta yuborish kerak boʻladi.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$uz extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faylni ochib boʻlmadi';
  @override
  String content({required Object file}) => '“${file}” boshqa joyga koʻchirilgani, qayta nomlangani yoki oʻchirilganini tekshiring.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$uz extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Shifrlash oʻchirildi';
  @override
  String get content => 'Shifrlash oʻchirilganda fayllar shifrlanmagan HTTP orqali uzatiladi.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$uz extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$uz extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sevimlilar';
  @override
  String get noFavorites => 'Hali sevimli qurilmalar yoʻq.';
  @override
  String get addFavorite => 'Qoʻshish';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$uz extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sevimlilardan chiqarish';
  @override
  String content({required Object name}) => '“${name}” qurilmasi sevimlilardan chiqarilsinmi?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$uz extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Bu qurilma allaqachon saralangan. Tafsilotlarni yangilash uchun saqlang.';
  @override
  String get titleAdd => 'Sevimlilarga qoʻshish';
  @override
  String get titleEdit => 'Saralangan qurilmani tahrirlash';
  @override
  String get name => 'Qurilma nomi';
  @override
  String get auto => '(avto)';
  @override
  String get ip => 'IP manzil';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => '1 dan 65535 gacha butun son kiriting.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$uz extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fayl maʼlumoti';
  @override
  String get fileName => 'Fayl nomi:';
  @override
  String get path => 'Yoʻl:';
  @override
  String get size => 'Hajmi:';
  @override
  String get sender => 'Yuboruvchi:';
  @override
  String get time => 'Vaqt:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$uz extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faylni qayta nomlash';
  @override
  String original({required Object original}) => 'Asl: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$uz extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tarixni tozalash';
  @override
  String get content => 'Butun tarixni haqiqatan ham oʻchirmoqchimisiz?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$uz extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Sozlamalar ochilmadi. Kaze ruxsatlarini qoʻlda tekshiring.';
  @override
  String get title => 'Mahalliy tarmoqqa kirishga ruxsat berish';
  @override
  String get description =>
      'Yaqin qurilmalarni topish va fayl uzatish uchun tizim sozlamalarida Kaze’ga mahalliy tarmoqdan foydalanishga ruxsat bering.';
  @override
  String get gotoSettings => 'Sozlamalarni ochish';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$uz extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xabar yozing';
  @override
  String get multiline => 'Koʻp qatorli';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$uz extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hech qanday fayl tanlanmagan';
  @override
  String get content => 'Iltimos, kamida bitta faylni tanlang.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$uz extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ruxsat yoʻq';
  @override
  String get content => 'Kirish rad etildi. Sozlamalarda Kaze ruxsatlarini tekshiring.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$uz extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mavjud emas';
  @override
  String get content => 'Bu funksiya faqat quyidagilarda mavjud:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$uz extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR kod';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$uz extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ommaviy qayta nomlash';
  @override
  String get counter => 'Raqamlar';
  @override
  String get prefix => 'Nom boshiga qoʻshiladigan matn';
  @override
  String get padZero => 'Boshiga nol qoʻshish';
  @override
  String get sortBeforeCount => 'Avval nomi boʻyicha saralash';
  @override
  String get random => 'Tasodifiy';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$uz extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Bu tarmoqdagi har kim oldindan soʻramay sizga fayl yuborishi mumkin.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$uz extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze saralangan qurilmalardan fayllarni avtomatik qabul qiladi.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$uz extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Yuklab olish havolasini ochgan har kimga bu PIN kod kerak boʻladi.';
  @override
  String get receiveHint => 'Bu qurilmaga fayl yuborish uchun ushbu PIN kod kerak.';
  @override
  String get field => 'PIN kod';
  @override
  String get retry => 'PIN kod xato. Qayta urining.';
  @override
  String get setTitle => 'PIN kod belgilash';
  @override
  String get title => 'PIN kiriting';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$uz extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yuborish rejimlari';
  @override
  String get single => 'Bitta qurilmaga yuboring. Uzatish tugagach, tanlov tozalanadi.';
  @override
  String get multiple => 'Boshqa qurilmalarga ham yuborish uchun tanlovni saqlang.';
  @override
  String get link => 'Havolani ulashing. Shu tarmoqdagi odamlar tanlangan fayllarni brauzer orqali yuklab olishi mumkin.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$uz extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Havolani kattalashtirish';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$uz extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Tizim';
  @override
  String get dark => 'Qorongʻi';
  @override
  String get light => 'Yorugʻ';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$uz extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Tizim';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Maxsus';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$uz extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Tizim';
  @override
  String get search => 'Tilni qidirish';
  @override
  String get noResults => 'Mos til topilmadi';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$uz extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobil qurilma';
  @override
  String get desktop => 'Kompyuter';
  @override
  String get web => 'Brauzer';
  @override
  String get headless => 'Buyruq satri';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$uz extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Barchasi';
  @override
  String get filtered => 'Filtrlangan';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$uz extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Umumiy jarayon (${time})';
  @override
  String get finishedError => 'Xato bilan tugadi';
  @override
  String get canceledSender => 'Yuboruvchi tomonidan bekor qilindi';
  @override
  String get canceledReceiver => 'Qabul qiluvchi tomonidan bekor qilindi';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$uz extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$uz._(TranslationsUz root) : this._root = root, super.internal(root);

  final TranslationsUz _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Shifrlash endi uzatishlarni sekinlashtirmaydi. Agar avval oʻchirib qoʻygan boʻlsangiz, bu qurilmada u qayta yoqildi.',
    'Sevimlilardan kelgan soʻrovlar endi avtomatik qabul qilinadi. Bu sukut boʻyicha yoqilgan va sozlamalarda oʻchirib qoʻyish mumkin.',
    'Androidda ilova fonda boʻlsa yoki ekran oʻchiq boʻlsa ham uzatishlar davom etadi. iOSda ilova hali ham old fonda qolishi kerak.',
  ];
}
