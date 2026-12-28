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
class TranslationsAz extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsAz({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.az,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <az>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsAz _root = this; // ignore: unused_field

  @override
  TranslationsAz $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAz(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$az safety = _Translations$safety$az._(_root);
  @override
  late final _Translations$failures$az failures = _Translations$failures$az._(_root);
  @override
  late final _Translations$general$az general = _Translations$general$az._(_root);
  @override
  late final _Translations$receiveTab$az receiveTab = _Translations$receiveTab$az._(_root);
  @override
  late final _Translations$favoriteDevices$az favoriteDevices = _Translations$favoriteDevices$az._(_root);
  @override
  late final _Translations$sendTab$az sendTab = _Translations$sendTab$az._(_root);
  @override
  late final _Translations$settingsTab$az settingsTab = _Translations$settingsTab$az._(_root);
  @override
  late final _Translations$troubleshootPage$az troubleshootPage = _Translations$troubleshootPage$az._(_root);
  @override
  late final _Translations$networkInterfacesPage$az networkInterfacesPage = _Translations$networkInterfacesPage$az._(_root);
  @override
  late final _Translations$receiveHistoryPage$az receiveHistoryPage = _Translations$receiveHistoryPage$az._(_root);
  @override
  late final _Translations$apkPickerPage$az apkPickerPage = _Translations$apkPickerPage$az._(_root);
  @override
  late final _Translations$deviceDetailsPage$az deviceDetailsPage = _Translations$deviceDetailsPage$az._(_root);
  @override
  late final _Translations$verifyPage$az verifyPage = _Translations$verifyPage$az._(_root);
  @override
  late final _Translations$receivePage$az receivePage = _Translations$receivePage$az._(_root);
  @override
  late final _Translations$receiveOptionsPage$az receiveOptionsPage = _Translations$receiveOptionsPage$az._(_root);
  @override
  late final _Translations$sendPage$az sendPage = _Translations$sendPage$az._(_root);
  @override
  late final _Translations$progressPage$az progressPage = _Translations$progressPage$az._(_root);
  @override
  late final _Translations$webSharePage$az webSharePage = _Translations$webSharePage$az._(_root);
  @override
  late final _Translations$webReceivePage$az webReceivePage = _Translations$webReceivePage$az._(_root);
  @override
  late final _Translations$aboutPage$az aboutPage = _Translations$aboutPage$az._(_root);
  @override
  late final _Translations$donationPage$az donationPage = _Translations$donationPage$az._(_root);
  @override
  late final _Translations$diagnostics$az diagnostics = _Translations$diagnostics$az._(_root);
  @override
  late final _Translations$changelogPage$az changelogPage = _Translations$changelogPage$az._(_root);
  @override
  late final _Translations$whatsNewPage$az whatsNewPage = _Translations$whatsNewPage$az._(_root);
  @override
  late final _Translations$dialogs$az dialogs = _Translations$dialogs$az._(_root);
  @override
  late final _Translations$sanitization$az sanitization = _Translations$sanitization$az._(_root);
  @override
  late final _Translations$tray$az tray = _Translations$tray$az._(_root);
  @override
  late final _Translations$web$az web = _Translations$web$az._(_root);
  @override
  late final _Translations$assetPicker$az assetPicker = _Translations$assetPicker$az._(_root);
}

// Path: safety
class _Translations$safety$az extends Translations$safety$en {
  _Translations$safety$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Təsdiqlənməmiş cihaz';
  @override
  String get review => 'Qəbul etməzdən əvvəl mənbəni yoxlayın';
  @override
  String get manual => 'Fayl menecerindən açın';
  @override
  String get manualHint => 'Kaze faylı yadda saxladı, lakin onu işə salmayacaq. Açmazdan əvvəl adını və mənbəyini yoxlayın.';
}

// Path: failures
class _Translations$failures$az extends Translations$failures$en {
  _Translations$failures$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Tarixçə yenilənmədi. Yenidən cəhd edin.';
  @override
  String get deviceName => 'Cihazın adı alınmadı. Ad daxil edin və ya yeni ad yaradın.';
  @override
  String get setting => 'Ayar saxlanmadı. Yenidən cəhd edin.';
  @override
  String get pinLimit => 'Yenidən göndərməzdən əvvəl alıcıdan PIN kodunu yoxlamağı və fayl qəbulunu yenidən başlatmağı xahiş edin.';
  @override
  String get clipboardRead => 'Mübadilə buferi oxunmadı. Elementi yenidən kopyalayıb bir də cəhd edin.';
  @override
  String get clipboardWrite => 'Mübadilə buferi yenilənmədi';
  @override
  String get clipboardWriteHint => 'Məlumat Kaze-də qəbul edilib. Onu ötürmə məlumatlarından kopyalaya bilərsiniz.';
  @override
  String get clipboardRevoked => 'Bu cihaz üçün bufer sinxronizasiyası söndürülüb. Adi qaydada göndərmək üçün yeni ötürmə başladın.';
  @override
  String get clipboardMissing => 'Kopyalanmış fayllardan biri artıq əlçatan deyil. Yenidən kopyalayın.';
  @override
  String get unreachable => 'Qəbul edən cihazla əlaqə yoxdur';
  @override
  String get unreachableHint => 'Hər iki cihazı eyni şəbəkəyə qoşun. Digər cihazda Kaze-ni açıb qəbulu aktiv edin.';
  @override
  String get address => 'Bu cihazla əlaqə yoxdur';
  @override
  String get addressHint => 'Ünvanı və portu yoxlayın. Digər cihazın qəbula hazır olduğuna əmin olun.';
  @override
  String get localAddress => 'Bu ünvan bu cihaza məxsusdur';
  @override
  String get localAddressHint => 'Qoşulmaq istədiyiniz cihazın ünvanını daxil edin.';
  @override
  String get identity => 'Cihaz təsdiqlənmədi';
  @override
  String get identityHint => 'Cihaz məlumatlarını qarşı tərəflə tutuşdurub cihazı yenidən seçin.';
  @override
  String get timeout => 'Bağlantı vaxtı bitdi';
  @override
  String get timeoutHint => 'Hər iki cihazın bağlantısını yoxlayıb yenidən cəhd edin.';
  @override
  String get interrupted => 'Ötürmə kəsildi';
  @override
  String get interruptedHint => 'Hansı faylların çatdığını yoxlayın. Əlaqə bərpa olunanda göndərən çatışmayan faylları yenidən göndərə bilər.';
  @override
  String get busy => 'Əvvəlki ötürmə yekunlaşır';
  @override
  String get busyHint => 'Bir az sonra yenidən cəhd edin.';
  @override
  String get expired => 'Sorğunun vaxtı bitdi';
  @override
  String get expiredHint => 'Göndərəndən faylları təkrar göndərməsini xahiş edin.';
  @override
  String get checksum => 'Fayl yoxlamadan keçmədi';
  @override
  String get checksumHint => 'Alınan məlumatlar ilkin faylla uyğun gəlmir. Ötürməni təkrarlayın.';
  @override
  String get storage => 'Kifayət qədər yer yoxdur';
  @override
  String get storageHint => 'Yer boşaldın və ya başqa qovluq seçin. Göndərəndən çatışmayan faylları yenidən göndərməsini xahiş edin.';
  @override
  String get save => 'Fayl saxlanmadı';
  @override
  String get saveHint => 'Hədəf qovluğunu və yazma icazəsini yoxlayın. Göndərəndən yenidən cəhd etməsini xahiş edin.';
  @override
  String get unreadable => 'Faylı oxumaq olmur';
  @override
  String get unreadableHint => 'Faylın hələ də yerində olduğunu yoxlayıb onu yenidən seçin.';
  @override
  String get send => 'Göndərmə tamamlanmadı';
  @override
  String get sendHint => 'Seçilmiş faylları və qəbul edən cihazı yoxlayıb yenidən cəhd edin.';
  @override
  String get receive => 'Qəbul tamamlanmadı';
  @override
  String get receiveHint => 'Hədəf qovluğunu və şəbəkəni yoxlayın. Göndərəndən yenidən cəhd etməsini xahiş edin.';
  @override
  String get notSent => 'Göndərilmədi';
  @override
  String get notReceived => 'Qəbul edilmədi';
  @override
  String get unconfirmed => 'Çatdırılma təsdiqlənmədi';
  @override
  String get unconfirmedHint => 'Yenidən göndərməzdən əvvəl faylların digər cihaza çatıb-çatmadığını yoxlayın.';
  @override
  String get startup => 'Kaze başlamadı';
  @override
  String get startupHint => 'Kaze-ni bağlayıb yenidən açın.';
  @override
  String get receiver => 'Qəbulu başlatmaq olmadı. Şəbəkə və port ayarlarını yoxlayıb yenidən cəhd edin.';
  @override
  String get folder => 'Qovluq açılmadı. Yerində olub-olmadığını yoxlayın.';
  @override
  String get gallery => 'Şəkillər açılmadı. Saxlanmış elementləri qalereyada görə bilərsiniz.';
  @override
  String get destination => 'Bu qovluqda saxlamaq olmur. Başqa qovluq seçin.';
  @override
  String get copy => 'Buferə kopyalanmadı. Yenidən cəhd edin.';
  @override
  String get openLink => 'Keçid açılmadı. Ünvanı yoxlayın və ya brauzerə kopyalayın.';
  @override
  String get logs => 'Bağlantı tarixçəsi yüklənmədi';
  @override
  String get refreshLogs => 'Yenilənmədi. Əvvəlki qeydlər göstərilir.';
  @override
  String get shareLink => 'Şəbəkəni və qəbulun aktiv olduğunu yoxlayıb yenidən cəhd edin.';
  @override
  String get share => 'Elementlər paylaşılmadı. Faylları və ya cihazı yenidən seçin.';
  @override
  String get favorite => 'Sevimlilər yenilənmədi. Yenidən cəhd edin.';
  @override
  String get nickname => 'Ləqəb saxlanmadı. Yenidən cəhd edin.';
  @override
  String get summary => 'Ötürmə yarımçıq qaldı';
}

// Path: general
class _Translations$general$az extends Translations$general$en {
  _Translations$general$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Qəbul et';
  @override
  String get accepted => 'Qəbul edildi';
  @override
  String get add => 'Əlavə et';
  @override
  String get advanced => 'Qabaqcıl';
  @override
  String get cancel => 'Ləğv et';
  @override
  String get close => 'Bağla';
  @override
  String get confirm => 'Təsdiqlə';
  @override
  String get continueStr => 'Davam et';
  @override
  String get copy => 'Köçür';
  @override
  String get copiedToClipboard => 'Məlumat buferinə köçürüldü';
  @override
  String get decline => 'İmtina et';
  @override
  String get done => 'Oldu';
  @override
  String get delete => 'Sil';
  @override
  String get edit => 'Düzəliş et';
  @override
  String get error => 'Xəta';
  @override
  String get example => 'Nümunə';
  @override
  String get files => 'Fayllar';
  @override
  String get finished => 'Bitdi';
  @override
  String get hide => 'Gizlət';
  @override
  String get off => 'Bağlı';
  @override
  String get offline => 'Oflayn';
  @override
  String get on => 'Aktiv';
  @override
  String get online => 'Onlayn';
  @override
  String get open => 'Aç';
  @override
  String get queue => 'Növbə';
  @override
  String get quickSave => 'Cəld yadda saxla';
  @override
  String get quickSaveFromFavorites => 'Sevimlilərdən tez saxla';
  @override
  String get renamed => 'Adı dəyişdirildi';
  @override
  String get reset => 'Dəyişiklikləri geri qaytar';
  @override
  String get restart => 'Yenidən başlat';
  @override
  String get settings => 'Parametrlər';
  @override
  String get skipped => 'Ötürüldü';
  @override
  String get start => 'Başlat';
  @override
  String get stop => 'Dayandır';
  @override
  String get save => 'Yadda saxla';
  @override
  String get unchanged => 'Dəyişdirilməmiş';
  @override
  String get unknown => 'Naməlum';
  @override
  String get noItemInClipboard => 'Məlumat buferində element yoxdur.';
}

// Path: receiveTab
class _Translations$receiveTab$az extends Translations$receiveTab$en {
  _Translations$receiveTab$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Qəbul et';
  @override
  late final _Translations$receiveTab$infoBox$az infoBox = _Translations$receiveTab$infoBox$az._(_root);
  @override
  late final _Translations$receiveTab$quickSave$az quickSave = _Translations$receiveTab$quickSave$az._(_root);
  @override
  String get link => 'Keçid vasitəsilə qəbul et';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$az extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Sevimlilər';
  @override
  String get other => 'Digər cihazlar';
  @override
  String get missing => 'Tapılmadı';
  @override
  String offlineGroup({required Object n}) => 'Əlçatmaz sevimlilər (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} cihaza qoşulmaq mümkün olmadı';
  @override
  String get reconnect => 'Yenidən qoşul';
  @override
  String get refresh => 'Əlçatmaz sevimli cihazları yenidən axtar';
  @override
  String get remembered => 'Əlaqə bərpa olunanda bu cihaz yenidən seçiləcək';
  @override
  String get connect => 'Qoşul';
  @override
  String get save => 'Sevimlilərə də əlavə et';
  @override
  String get update => 'Yenilə və seç';
  @override
  String get removeFavorite => 'Sevimlilərdən çıxar';
  @override
  String get ipRequired => 'IP ünvanı daxil edin.';
  @override
  String get sticky => 'Yenidən qoşularkən ünvan dəyişsə belə, Kaze cihazın eyni olduğunu yoxlayır.';
  @override
  String get fullAddress => 'Tam IP ünvanını daxil et';
  @override
  String get shortAddress => 'Yalnız son ədədi daxil et';
  @override
  String get editAddress => 'Ünvanı dəyiş';
  @override
  String get saveAndSelect => 'Yadda saxla və seç';
  @override
  String get check => 'Cihazı yoxla';
  @override
  String get checkHint => 'Cihazı sevimlilərə əlavə etməzdən əvvəl adını və ünvanını yoxlayın.';
  @override
  String get updateHint => 'Bu cihaz artıq sevimlilərdədir. Ünvanı yenilədikdə cihazın ləqəbi saxlanılır.';
}

// Path: sendTab
class _Translations$sendTab$az extends Translations$sendTab$en {
  _Translations$sendTab$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Bu elementləri əlavə etmək üçün kifayət qədər yer yoxdur. Cihazda yer boşaldıb yenidən cəhd edin.';
  @override
  String get readFailed => 'Seçilmiş elementlər oxunmadı. Hələ də əlçatan olduqlarını yoxlayın və yenidən seçin.';
  @override
  String get mediaFailed => 'Foto arxivi açılmadı. Yenidən cəhd edin və ya fayl seçin.';
  @override
  late final _Translations$sendTab$mobile$az mobile = _Translations$sendTab$mobile$az._(_root);
  @override
  String get ready => 'Qəbula hazırdır';
  @override
  String get startingReceiver => 'Qəbul başladılır';
  @override
  String get replaceContent => 'Seçimi əvəz et';
  @override
  String get dropToReplace => 'Cari seçimi əvəz etmək üçün buraxın';
  @override
  String get noDevices => 'Yaxınlıqda cihaz yoxdur';
  @override
  String get chooseDevice => 'Cihaz seç';
  @override
  String get connectByIp => 'IP ilə qoşul';
  @override
  String get preparingShare => 'Paylaşılan elementlər hazırlanır';
  @override
  String get connecting => 'Cihaza qoşulur';
  @override
  String get scanning => 'Yaxınlıqdakı cihazlar axtarılır…';
  @override
  String get discoveryHint => 'Hər iki cihazda Kaze-ni açın və cihazları eyni şəbəkəyə qoşun.';
  @override
  String sendTo({required Object device}) => 'Alıcı: ${device}';
  @override
  String get ipSuffix => 'Son oktet';
  @override
  String get dropHere => 'Faylları və ya qovluqları buraya atın';
  @override
  String get selectFiles => 'Faylları seç';
  @override
  String get receiveHere => 'Növbəti faylları burada qəbul et';
  @override
  String get currentBatch => 'Son qəbul edilənlər';
  @override
  String get nextBatch => 'Növbəti faylların saxlanacağı yer';
  @override
  String get restoreFolder => 'Standart qovluqdan istifadə et';
  @override
  String get invalidFolder => 'Növbəti ötürmə üçün mövcud qovluq seçin.';
  @override
  String get shareFailed => 'Bəzi paylaşılan fayllar açılmadı. Onları Kaze-də yenidən seçin.';
  @override
  String get pickerFailed => 'Sistemin fayl seçicisi açılmadı. Faylları fayl menecerindən Kaze ilə paylaşın.';
  @override
  String get unreadableSelection => 'Seçilmiş fayllardan bəziləri oxunmadı. Yenidən seçin.';
  @override
  String get cameraFailed => 'Şəkil çəkmək olmadı. Yenidən cəhd edin və ya albomdan şəkil seçin.';
  @override
  String get transfers => 'Ötürmələr';
  @override
  String get chooseContent => 'Göndəriləcək məzmunu seçin';
  @override
  String get transfer => 'Ötürmə';
  @override
  String get attribution => 'Kaze LocalSend əsasında hazırlanıb və Cedarflake tərəfindən müstəqil inkişaf etdirilir.';
  @override
  String get title => 'Göndər';
  @override
  late final _Translations$sendTab$selection$az selection = _Translations$sendTab$selection$az._(_root);
  @override
  late final _Translations$sendTab$picker$az picker = _Translations$sendTab$picker$az._(_root);
  @override
  String get shareIntentInfo => 'Faylları daha rahat seçmək üçün mobil cihazınızın "Paylaş" xüsusiyyətin də istifadə edə bilərsiniz.';
  @override
  String get nearbyDevices => 'Yaxınlıqdakı cihazlar';
  @override
  String get thisDevice => 'Bu Cihaz';
  @override
  String get scan => 'Cihazları axtar';
  @override
  String get manualSending => 'Əl ilə göndər';
  @override
  String get sendMode => 'Göndərmə üsulu';
  @override
  late final _Translations$sendTab$sendModes$az sendModes = _Translations$sendTab$sendModes$az._(_root);
  @override
  String get sendModeHelp => 'İzahat';
  @override
  String get help => 'Hər iki cihazın eyni şəbəkəyə qoşulduğunu yoxlayın.';
  @override
  String get placeItems => 'Paylaşmaq üçün elementləri yerləşdir.';
}

// Path: settingsTab
class _Translations$settingsTab$az extends Translations$settingsTab$en {
  _Translations$settingsTab$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tənzimləmələr';
  @override
  late final _Translations$settingsTab$general$az general = _Translations$settingsTab$general$az._(_root);
  @override
  late final _Translations$settingsTab$receive$az receive = _Translations$settingsTab$receive$az._(_root);
  @override
  late final _Translations$settingsTab$send$az send = _Translations$settingsTab$send$az._(_root);
  @override
  late final _Translations$settingsTab$network$az network = _Translations$settingsTab$network$az._(_root);
  @override
  late final _Translations$settingsTab$other$az other = _Translations$settingsTab$other$az._(_root);
  @override
  String get advancedSettings => 'Qabaqcıl parametrlər';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$az extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Problemləri həll etmə';
  @override
  String get subTitle => 'Hər iki cihazda bu ayarları müqayisə edin.';
  @override
  String get solution => 'Həll:';
  @override
  String get fixButton => 'Gələn bağlantılara icazə ver';
  @override
  late final _Translations$troubleshootPage$firewall$az firewall = _Translations$troubleshootPage$firewall$az._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$az noDiscovery = _Translations$troubleshootPage$noDiscovery$az._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$az noConnection = _Translations$troubleshootPage$noConnection$az._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$az extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Şəbəkə interfeysləri';
  @override
  String get info => 'Kaze standart olaraq bütün əlçatan şəbəkələrdən istifadə edir. İstisna ediləcək şəbəkələri seçib qəbulu yenidən başladın.';
  @override
  String get preview => 'Önizlə';
  @override
  String get whitelist => 'Ağ siyahı';
  @override
  String get blacklist => 'Qara siyahı';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$az extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Qismən tamamlandı';
  @override
  String get timedOut => 'Vaxt bitdi';
  @override
  String get declined => 'Rədd edildi';
  @override
  String get withdrawn => 'Geri götürüldü';
  @override
  String get canceled => 'Ləğv edildi';
  @override
  String get failed => 'Uğursuz oldu';
  @override
  String get clipboardFile => 'Buferdəki fayl';
  @override
  String get clipboardExpired => 'Buferdəki faylın vaxtı bitib';
  @override
  String get earlier => 'Əvvəlki qeydlər';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    n,
    other: '${n} element',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    n,
    other: '${n} ötürmə',
  );
  @override
  String get title => 'Tarixçə';
  @override
  String get openFolder => 'Qovluğu aç';
  @override
  String get deleteHistory => 'Tarixçəni sil';
  @override
  String get empty => 'Hələ ötürmə yoxdur';
  @override
  String get hint => 'Göndərilən və qəbul edilən fayllar və mesajlar burada görünəcək.';
  @override
  String get disabledHint => 'Yeni ötürmələri qeyd etmək üçün ayarlarda “Tarixçədə saxla” seçimini aktiv edin.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$az entryActions = _Translations$receiveHistoryPage$entryActions$az._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$az extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tətbiqlər (APK)';
  @override
  String get excludeSystemApps => 'Sistem tətbiqlərini istisna et';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Açıla bilməyən tətbiqləri istisna et';
  @override
  String get filters => 'Tətbiqləri filtrlə';
  @override
  String get noResults => 'Uyğun tətbiq yoxdur';
  @override
  String get loadFailed => 'Tətbiqlər yüklənmədi';
  @override
  String apps({required Object n}) => '${n} tətbiq';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$az extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Buferi sinxronlaşdır';
  @override
  String get clipboardSyncHint =>
      'Hər iki cihazda aktivdirsə, “Bufer”dən göndərilən məzmun digər cihazın buferini əvəz edir. Fayllar Kaze-də 24 saat saxlanılır.';
  @override
  String get clipboardNotSaved => 'Ayar saxlanmadı. Sinxronizasiya söndürülüb.';
  @override
  String get clipboardRevokePending => 'Sinxronizasiya müvəqqəti söndürülüb. Kaze-ni yenidən başlatmazdan əvvəl ayarı bir də saxlamağa çalışın.';
  @override
  String get clipboardUnavailable => 'Təsdiqlənmiş şifrəli bağlantı tələb olunur.';
  @override
  String get title => 'Cihaz təfərrüatları';
  @override
  String get nickname => 'Ləqəb';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Yalnız bu cihazda görünür. Cihazın adını istifadə etmək üçün boş saxlayın.';
  @override
  String get favorite => 'Sevimli';
  @override
  String get verify => 'Cihazın kimliyini yoxla';
  @override
  String get verifyHint => 'Hər iki cihazdakı nişanların və ya barmaq izlərinin eyni olmasını yoxlayın.';
  @override
  late final _Translations$deviceDetailsPage$info$az info = _Translations$deviceDetailsPage$info$az._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$az channels = _Translations$deviceDetailsPage$channels$az._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$az logs = _Translations$deviceDetailsPage$logs$az._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$az extends Translations$verifyPage$en {
  _Translations$verifyPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doğrula';
  @override
  String get icons => 'İkonlar';
  @override
  String get text => 'Mətn';
  @override
  String get question => 'Digər cihazda eyni görünür?';
}

// Path: receivePage
class _Translations$receivePage$az extends Translations$receivePage$en {
  _Translations$receivePage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Qəbul təsdiqlənmədi. Fayl qəbulunu yenidən başladın və göndərəndən bir də cəhd etməsini xahiş edin.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    n,
    one: 'sizə fayl göndərmək istəyir',
    other: 'sizə ${n} fayl göndərmək istəyir',
  );
  @override
  String get subTitleMessage => 'sənə mesaj göndərdi:';
  @override
  String get subTitleLink => 'sənə keçid göndərdi:';
  @override
  String get canceled => 'Göndərən bu sorğunu ləğv etdi.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$az extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Qəbul edilməyəcək';
  @override
  String selected({required Object total, required Object selected}) => '${total} elementdən ${selected} seçildi';
  @override
  String get title => 'Qəbul seçimləri';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Tətbiq qovluğu';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Qovluqlar olduğu üçün avtomatik söndürülür.';
}

// Path: sendPage
class _Translations$sendPage$az extends Translations$sendPage$en {
  _Translations$sendPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Yoxlama məbləği hesablanır (${curr} / ${n})';
  @override
  String get waiting => 'Alıcı gözlənilir';
  @override
  String get rejected => 'Qəbul edən bu sorğudan imtina etdi.';
  @override
  String get tooManyAttempts => 'Həddən artıq PIN cəhdi';
  @override
  String get busy => 'Qəbul edən başqa sorğu ilə məşğuldur.';
}

// Path: progressPage
class _Translations$progressPage$az extends Translations$progressPage$en {
  _Translations$progressPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Qəbul edilmiş fayllar';
  @override
  String get sent => 'Göndərilmiş fayllar';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    n,
    other: '${n} fayl',
  );
  @override
  String get retry => 'Yenidən cəhd et';
  @override
  String get titleSending => 'Fayllar göndərilir';
  @override
  String get titleReceiving => 'Fayllar qəbul edilir';
  @override
  String get savedToGallery => 'Qalereyada saxlanıldı';
  @override
  late final _Translations$progressPage$total$az total = _Translations$progressPage$total$az._(_root);
  @override
  late final _Translations$progressPage$remainingTime$az remainingTime = _Translations$progressPage$remainingTime$az._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$az extends Translations$webSharePage$en {
  _Translations$webSharePage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Keçid vasitəsilə paylaş';
  @override
  String get loading => 'Endirmə keçidi hazırlanır';
  @override
  String get stopping => 'Keçidlə paylaşma dayandırılır';
  @override
  String get error => 'Endirmə keçidi hazırlanmadı';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    n,
    one: 'Bu keçidi brauzerdə açın',
    other: 'Bu keçidlərdən birini brauzerdə açın',
  );
  @override
  String get requests => 'Sorğular';
  @override
  String get noRequests => 'Hələ ki, heç bir sorğu yoxdur.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Sorğuları avtomatik qəbul et';
  @override
  String get requirePin => 'PIN tələb et';
  @override
  String pinHint({required Object pin}) => 'Sizin PIN: "${pin}"';
  @override
  String get encryptionHint => 'Kaze öz imzaladığı sertifikatdan istifadə edir. Brauzeriniz təsdiq istəyə bilər.';
  @override
  String pendingRequests({required Object n}) => 'Gözləyən sorğular: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$az extends Translations$webReceivePage$en {
  _Translations$webReceivePage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Keçid vasitəsilə qəbul et';
}

// Path: aboutPage
class _Translations$aboutPage$az extends Translations$aboutPage$en {
  _Translations$aboutPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze haqqında';
  @override
  List<String> get description => [
    'Kaze ilə eyni lokal şəbəkədəki cihazlar arasında fayl, qovluq və mətn göndərin. Hesab və ya internet bağlantısı lazım deyil.',
  ];
  @override
  String get author => 'Müəllif';
  @override
  String get contributors => 'Töhfə verənlər';
  @override
  String get packagers => 'Paketləyənlər';
  @override
  String get translators => 'Tərcüməçilər';
  @override
  String get licenses => 'Açıq mənbə lisenziyaları';
  @override
  String get diagnostics => 'Diaqnostika';
  @override
  String get project => 'GitHub-da Kaze';
  @override
  String get credits => 'LocalSend-ə töhfə verənlər';
}

// Path: donationPage
class _Translations$donationPage$az extends Translations$donationPage$en {
  _Translations$donationPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'İanə et';
  @override
  String get info =>
      'LocalSend pulsuz, açıq mənbəlidir və heç bir reklam yoxdur. Proqramı bəyənirsinizsə, ianə ilə inkişafını dəstəkləyə bilərsiniz.';
  @override
  String donate({required Object amount}) => '${amount} ianə et';
  @override
  String get thanks => 'Çox təşəkkür edirəm!';
  @override
  String get restore => 'Satın almaları bərpa et';
}

// Path: diagnostics
class _Translations$diagnostics$az extends Translations$diagnostics$en {
  _Translations$diagnostics$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Sazlama rejimi';
  @override
  String get portableMode => 'Daşınan rejim';
  @override
  String get executable => 'İcra faylının yolu';
  @override
  String get workingDirectory => 'İş qovluğu';
  @override
  String get settingsPath => 'Ayarlar faylı';
  @override
  String get arguments => 'Başlatma arqumentləri';
  @override
  String get discovery => 'Cihaz axtarışı';
  @override
  String get httpLogs => 'HTTP jurnalları';
  @override
  String get copyLogs => 'Bütün qeydləri kopyala';
  @override
  String get clearLogs => 'Qeydləri təmizlə';
  @override
  String get clearSettings => 'Ayarları sil';
  @override
  String get clearWarning => 'Ayarlar, sevimlilər, tarixçə və cihazın kimliyi silinəcək. Sonra Kaze-ni yenidən başladın.';
  @override
  String get resetIdentity => 'Cihazın kimliyini sıfırla';
  @override
  String get resetWarning => 'Kaze bu cihaz üçün yeni kimlik yaradacaq. Digər cihazlar onu yenidən təsdiqləməlidir.';
  @override
  String get fingerprint => 'Sertifikatın barmaq izi (SHA-256)';
  @override
  String get certificate => 'Sertifikat';
  @override
  String get publicKey => 'Açıq açar';
}

// Path: changelogPage
class _Translations$changelogPage$az extends Translations$changelogPage$en {
  _Translations$changelogPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Dəyişiklik tarixçəsi yüklənmədi.';
  @override
  String get translation => 'Tərcümə';
  @override
  String get mobile => 'Mobil';
  @override
  String get desktop => 'Masaüstü';
  @override
  String get breaking => 'Uyğunluğu pozan dəyişiklik';
  @override
  String get other => 'Digər dəyişikliklər';
  @override
  String get fixes => 'Xəta düzəlişləri';
  @override
  String get performance => 'Məhsuldarlıq';
  @override
  String get security => 'Təhlükəsizlik';
  @override
  String get features => 'Yeniliklər';
  @override
  String get title => 'Versiya jurnalı';
  @override
  String get preview => 'Kaze ilkin versiyası';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Növbəti faylların saxlanacağı qovluğu Fayl Bələdçisində seçin.',
      'Android-in paylaşma menyusundan və ya Kaze-də məzmun seçərək bir neçə cihaza eyni anda göndərin.',
      'Mənbə və hədəf dəstəkləyirsə, Kaze faylın ilkin dəyişiklik vaxtını saxlayır.',
    ],
    '0.1.0-beta.1': [
      'Sevimli cihazlar oflayn olduqda da görünür. Fayllar yalnız seçdiyiniz onlayn cihazlara göndərilir.',
      'IP ünvanı ilə qoşularkən cihazı yoxlamaq və sevimlilərə əlavə etmək üçün ulduzu seçin.',
      'Telefonda və ya planşetdə seçdiyiniz faylları saxlayaraq cihazı dəyişmək üçün alıcının yanındakı oxa toxunun.',
      'Kaze paylaşılan faylların bəzilərini aça bilmədikdə sizə xəbər verir. Digər fayllar göndərilməyə hazır qalır.',
    ],
    '0.1.0-alpha.8': [
      'Şəbəkə məlumatlarına baxmaq, qəbulu açmaq və ya bağlamaq üçün telefonda yuxarıdakı cihaz nişanına toxunun.',
      'Hər cihazda digərinin məlumatlarını açıb bufer sinxronizasiyasını aktiv edin. “Bufer”dən mətni və ya dəstəklənən faylları göndərib digər cihazda yapışdırın. Təkcə kopyalayanda heç nə göndərilmir.',
      'Windows-da qəbul menyusundan növbəti ötürmə üçün seçilən qovluğa baxın və ya seçimi ləğv edin. Standart qovluq dəyişmir.',
      'Ötürmə ləğv ediləndə və ya qismən tamamlananda belə, hansı faylların çatdığını tarixçədən görə bilərsiniz.',
      'Ötürmə alınmayanda Kaze səbəbini və nə edə biləcəyinizi göstərir.',
      'Terminaldan fayl, qovluq və mətn göndərmək üçün Windows, macOS və Linux üçün ayrıca Kaze CLI alətini endirin.',
    ],
    '0.1.0-alpha.7': [
      'Birpanelli planşetdə faylları və medianı cihaz siyahısının üstündən seçin. Şəbəkəyə qoşulan cihazlar aşağıda görünür.',
      'İkipanelli görünüşdə cihazı seçmək üçün onun sətrinə toxunun. Ulduzla sevimliləri idarə edin, məlumat düyməsi ilə təfərrüatlara baxın.',
      'İkipanelli planşetdə cihaz seçmədən “Göndər”ə toxunun. Bir və ya bir neçə alıcı seçin, yaxud qaralamanı saxlamaq üçün paneli bağlayın.',
      'Planşeti döndərəndə hətta sevimlilər açıq olsa belə fayl və alıcı seçimi saxlanılır.',
    ],
    '0.1.0-alpha.6': [
      'Kompüterdə “Göndər”ə klikləyib bir və ya bir neçə cihaz seçin. Cihaz artıq seçilibsə, ötürmə dərhal başlayır. Kaze növbəti dəfə seçiminizi xatırlayır.',
      'Kompüterdə seçim üçün cihazın sətrinə klikləyin. Ulduz və məlumat düymələri seçimi dəyişmir.',
      'Cihaz məlumatları, tarixçə və ayarlar eyni keçidlərdən istifadə edir və hərəkəti azaltma ayarını nəzərə alır.',
      'Hər faylın gedişatını izləyin. Nəticələri bağlayanda göndərilməmiş seçim qalır.',
      'Faylları görmək üçün tarixçədə ötürməni açın. Qrup nömrəsi olmayan köhnə qeydlər ayrı göstərilir.',
      'Android-də gələn faylları Endirmələr qovluğunda saxlayın. Qalereyadan paylaşılan şəkillərin dəyişiklik vaxtı mümkün olduqda qorunur.',
      'Paylaşım keçidindən seçilmiş faylları və ya hamısını ZIP kimi endirin.',
      'Daha kiçik yeniləmə üçün cihazınıza uyğun Android APK faylını seçin.',
    ],
    '0.1.0-alpha.5': [
      'Kompüter və telefonda zolaqlı dələ nişanını axtarın.',
      'Açıq və tünd mövzuda şabalıdı rəngləri sınayın. Ayarlar → Rəng bölməsində Kaze-ni seçin.',
      'Android-də temalı nişanlarda, sürətli ayarlarda və ötürmə bildirişlərində zolaqlı dələ görünür.',
      'macOS-da nəticəni bağlayanda və ya yeni ötürmə başlayanda əvvəlki nəticə Dock nişanından silinir.',
    ],
    '0.1.0-alpha.4': [
      'Telefon üfüqi olanda faylları və cihazları yanaşı görün. Siyahını sürüşdürəndə göndərmə düyməsi əlçatan qalır.',
      'Planşeti çevirəndə və ya bölünmüş görünüşün ölçüsünü dəyişəndə seçim qalır. Geniş pəncərələrdə iki panel görünür.',
      'Android-dən paylaşılan şəkilləri sürüşdürərkən kiçik önizləmələr arxa planda yüklənir.',
      'Paylaşım paneli bağlananda başqa cihaz və ya boş Kaze ekranı bir anlıq görünmür.',
      'Gələn faylların uzun adları bir sətirdə göstərilir.',
    ],
    '0.1.0-alpha.3': [
      'Gedişatı ötürmə ekranında izləyin və cihaz sətrindən hədəf qovluğunu açın.',
      'Eyni ekranda gələn fayllara, mesajlara və keçidlərə baxıb əvvəlki seçiminizə qayıdın.',
      'Android-də başqa tətbiqdən paylaşanda həmin tətbiq Kaze panelinin arxasında görünür.',
      'Fayl Bələdçisində Göndər menyusundan Kaze-ni seçin.',
    ],
    '0.1.0-alpha.2': [
      'Kompüterdə pəncərənin ölçüsünü dəyişin, böyüdün və ya bərpa edin. Cihazlar və seçilmiş fayllar yanaşı qalır.',
      'Kaze-ni əvvəlki ölçüdə açmaq üçün ayarlarda pəncərə ölçüsü və mövqeyini yadda saxlamağı aktiv edin.',
    ],
    '0.1.0-alpha.1': [
      'Kompüterdən fayl göndərin və ya növbəti ötürmə üçün qovluq seçin.',
      'Telefonunuzda tətbiqdən paylaşın, seçimi yoxlayın və bir və ya bir neçə cihaz seçin.',
      'Mənbə və hədəf dəstəklədikdə ilkin dəyişiklik vaxtı qorunur.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$az extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} versiyasındakı yeniliklər';
  @override
  late final _Translations$whatsNewPage$changes$az changes = _Translations$whatsNewPage$changes$az._(_root);
}

// Path: dialogs
class _Translations$dialogs$az extends Translations$dialogs$en {
  _Translations$dialogs$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$az addFile = _Translations$dialogs$addFile$az._(_root);
  @override
  late final _Translations$dialogs$openFile$az openFile = _Translations$dialogs$openFile$az._(_root);
  @override
  late final _Translations$dialogs$addressInput$az addressInput = _Translations$dialogs$addressInput$az._(_root);
  @override
  late final _Translations$dialogs$cancelSession$az cancelSession = _Translations$dialogs$cancelSession$az._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$az cannotOpenFile = _Translations$dialogs$cannotOpenFile$az._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$az encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$az._(_root);
  @override
  late final _Translations$dialogs$errorDialog$az errorDialog = _Translations$dialogs$errorDialog$az._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$az favoriteDialog = _Translations$dialogs$favoriteDialog$az._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$az favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$az._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$az favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$az._(_root);
  @override
  late final _Translations$dialogs$fileInfo$az fileInfo = _Translations$dialogs$fileInfo$az._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$az fileNameInput = _Translations$dialogs$fileNameInput$az._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$az historyClearDialog = _Translations$dialogs$historyClearDialog$az._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$az localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$az._(_root);
  @override
  late final _Translations$dialogs$messageInput$az messageInput = _Translations$dialogs$messageInput$az._(_root);
  @override
  late final _Translations$dialogs$noFiles$az noFiles = _Translations$dialogs$noFiles$az._(_root);
  @override
  late final _Translations$dialogs$noPermission$az noPermission = _Translations$dialogs$noPermission$az._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$az notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$az._(_root);
  @override
  late final _Translations$dialogs$qr$az qr = _Translations$dialogs$qr$az._(_root);
  @override
  late final _Translations$dialogs$quickActions$az quickActions = _Translations$dialogs$quickActions$az._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$az quickSaveNotice = _Translations$dialogs$quickSaveNotice$az._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$az quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$az._(_root);
  @override
  late final _Translations$dialogs$pin$az pin = _Translations$dialogs$pin$az._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$az sendModeHelp = _Translations$dialogs$sendModeHelp$az._(_root);
  @override
  late final _Translations$dialogs$zoom$az zoom = _Translations$dialogs$zoom$az._(_root);
}

// Path: sanitization
class _Translations$sanitization$az extends Translations$sanitization$en {
  _Translations$sanitization$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Fayl adı boş ola bilməz';
  @override
  String get invalid => 'Fayl adında etibarsız simvollar ola bilməz';
}

// Path: tray
class _Translations$tray$az extends Translations$tray$en {
  _Translations$tray$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze-dən çıx';
  @override
  String get closeWindows => 'Çıxış';
}

// Path: web
class _Translations$web$az extends Translations$web$en {
  _Translations$web$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN-i daxil et';
  @override
  String get invalidPin => 'Səhv PIN';
  @override
  String get tooManyAttempts => 'Çoxsaylı cəhd';
  @override
  String get rejected => 'Rədd edildi';
  @override
  String get files => 'Fayllar';
  @override
  String get fileName => 'Fayl adı';
  @override
  String get size => 'Ölçü';
}

// Path: assetPicker
class _Translations$assetPicker$az extends Translations$assetPicker$en {
  _Translations$assetPicker$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Təsdiqlə';
  @override
  String get cancel => 'İmtina';
  @override
  String get edit => 'Düzəliş et';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Yükləmə uğursuz oldu';
  @override
  String get original => 'Orijinal';
  @override
  String get preview => 'Önizləmə';
  @override
  String get select => 'Seç';
  @override
  String get emptyList => 'Boş siyahı';
  @override
  String get unSupportedAssetType => 'Dəstəklənməyən fayl tipi.';
  @override
  String get unableToAccessAll => 'Cihazdakı bütün fayllara daxil olmaq mümkün deyil';
  @override
  String get viewingLimitedAssetsTip => 'Yalnız proqram üçün əlçatan olan fayl və albomlara bax.';
  @override
  String get changeAccessibleLimitedAssets => 'Əlçatan faylları yeniləmək üçün kliklə';
  @override
  String get accessAllTip =>
      'Tətbiq cihazdakı yalnız bəzi fayllara daxil ola bilər. Sistem parametrlərinə gedin və tətbiqin cihazdakı bütün mediaya daxil olmasına icazə verin.';
  @override
  String get goToSystemSettings => 'Sistem parametrlərinə get';
  @override
  String get accessLimitedAssets => 'Məhdud icazə ilə davam et';
  @override
  String get accessiblePathName => 'Əlçatan fayllar';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Şəkil';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Digər media';
  @override
  String get sActionPlayHint => 'aç';
  @override
  String get sActionPreviewHint => 'önizləmə';
  @override
  String get sActionSelectHint => 'seç';
  @override
  String get sActionSwitchPathLabel => 'yolu dəyiş';
  @override
  String get sActionUseCameraHint => 'kamera istifadə et';
  @override
  String get sNameDurationLabel => 'müddət';
  @override
  String get sUnitAssetCountLabel => 'say';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$az extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Cihazın adı:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$az extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Hər dəfə soruş';
  @override
  String get favorites => 'Yalnız sevimlilər';
  @override
  String get on => 'Bütün cihazlar';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$az extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Məzmun seç';
  @override
  String get contentHint => 'Fayl, qovluq, şəkil və ya mətn';
  @override
  String get receiverOff => 'Qəbul söndürülüb';
  @override
  String get stoppingReceiver => 'Qəbul dayandırılır';
  @override
  String get receiverInUse => 'Ötürmə və paylaşma bitəndən sonra bu ayarı dəyişə bilərsiniz.';
  @override
  String get receiverChanged => 'Qəbul vəziyyəti dəyişdi. Yoxlayıb yenidən cəhd edin.';
  @override
  String get receiverStopFailed => 'Qəbulun dayandığı təsdiqlənmədi.';
  @override
  String selected({required Object n}) => '${n} element seçildi';
  @override
  String get clear => 'Təmizlə';
  @override
  String get cleared => 'Seçim təmizləndi';
  @override
  String get undo => 'Geri al';
  @override
  String get newDevice => 'Cihaz əlavə et';
  @override
  String get to => 'Alıcılar';
  @override
  String several({required Object n}) => '${n} cihaza göndər';
  @override
  String get link => 'Keçid';
  @override
  String get browse => 'Fayllara bax';
  @override
  String get browseHint => 'Sistemin fayl seçicisində bir neçə fayl seçin';
  @override
  String get folder => 'Qovluq seç';
  @override
  String get folderHint => 'Alt qovluqlardakı faylları da əlavə et';
  @override
  String get emptyFolder => 'Bu qovluqda göndəriləcək fayl yoxdur.';
  @override
  String get receive => 'Fayllar qəbul edilsin?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$az extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Göndərməyə hazırdır';
  @override
  String get empty => 'Hələ heç nə seçilməyib';
  @override
  String pasteHint({required Object shortcut}) => 'Fayl, şəkil və ya mətn yapışdırmaq üçün ${shortcut} düymələrini basın';
  @override
  String get remove => 'Seçimdən çıxar';
  @override
  String get clear => 'Seçimi təmizlə';
  @override
  String get title => 'Seçim';
  @override
  String files({required Object files}) => '${files} seçildi';
  @override
  String size({required Object size}) => 'Ölçü: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$az extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albomlar';
  @override
  String get images => 'Şəkillər';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Videolar';
  @override
  String get otherFiles => 'Digər fayllar';
  @override
  String get file => 'Fayl';
  @override
  String get folder => 'Qovluq';
  @override
  String get media => 'Media';
  @override
  String get text => 'Mətn';
  @override
  String get app => 'Tətbiq';
  @override
  String get clipboard => 'Bufer';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$az extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Tək qəbul edən';
  @override
  String get multiple => 'Çoxsaylı alıcılar';
  @override
  String get link => 'Keçid vasitəsilə paylaş';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$az extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ümumi';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$az brightnessOptions = _Translations$settingsTab$general$brightnessOptions$az._(
    _root,
  );
  @override
  String get color => 'Rəng';
  @override
  late final _Translations$settingsTab$general$colorOptions$az colorOptions = _Translations$settingsTab$general$colorOptions$az._(_root);
  @override
  String get language => 'Dil';
  @override
  late final _Translations$settingsTab$general$languageOptions$az languageOptions = _Translations$settingsTab$general$languageOptions$az._(_root);
  @override
  String get saveWindowPlacement => 'Çıxdıqdan sonra pəncərə mövqeyini saxla';
  @override
  String get saveWindowPlacementWindows => 'Pəncərənin ölçüsünü və mövqeyini yadda saxla';
  @override
  String get alwaysOnTop => 'Həmişə üstdə';
  @override
  String get alwaysOnTopUnavailable => 'Wayland-də dəstəklənmir';
  @override
  String get minimizeToTray => 'Bağlayanda Sistem Sahəsi/Menyu Cizgisinə kiçilt';
  @override
  String get launchAtStartup => 'Girişdən sonra birbaşa başlat';
  @override
  String get launchMinimized => 'Birbaşa başlat: Gizli başlat';
  @override
  String get showInContextMenu => 'Kaze-ni Fayl Bələdçisinin menyularında göstər';
  @override
  String get contextMenuHint => 'Fayllara sağ klikləyib Göndər → Kaze seçin. Faylları qovluqda qəbul etmək üçün qovluqda boş yerə sağ klikləyin.';
  @override
  String get softwareRendering => 'Proqram təminatı ilə renderləmə';
  @override
  String get softwareRenderingDescription =>
      'Pəncərə boş qalırsa, nasaz görünürsə və ya açılışda bağlanırsa istifadə edin. Yenidən başladıqdan sonra qüvvəyə minir.';
  @override
  String get animations => 'Animasiyalar';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$az extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Qəbul et';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Avtomatik Bitirmə';
  @override
  String get destination => 'Qovluqda yadda saxla';
  @override
  String get downloads => 'Endirmələr';
  @override
  String get saveToGallery => 'Medianı qalereyada yadda saxla';
  @override
  String get saveToHistory => 'Tarixçədə yadda saxla';
  @override
  String get verifyChecksums => 'Faylları qəbul edərkən yoxlama məbləğlərini yoxla';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$az extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Göndər';
  @override
  String get shareViaLinkAutoAccept => '"Keçid vasitəsilə paylaş" rejimində sorğuları avtomatik qəbul et';
  @override
  String get createChecksums => 'Faylları göndərərkən yoxlama məbləğləri yarat';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$az extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Şəbəkə';
  @override
  String get needRestart => 'Dəyişiklikləri tətbiq etmək üçün qəbulu yenidən başladın';
  @override
  String get server => 'Fayl qəbulu';
  @override
  String get alias => 'Cihazın adı';
  @override
  String get deviceType => 'Cihazın tipi';
  @override
  late final _Translations$settingsTab$network$deviceTypes$az deviceTypes = _Translations$settingsTab$network$deviceTypes$az._(_root);
  @override
  String get deviceModel => 'Cihazın modeli';
  @override
  String get port => 'Port';
  @override
  String get network => 'Şəbəkə';
  @override
  late final _Translations$settingsTab$network$networkOptions$az networkOptions = _Translations$settingsTab$network$networkOptions$az._(_root);
  @override
  String get discoveryTimeout => 'Axtarış müddəti (ms)';
  @override
  String get invalidTimeout => 'Millisaniyə ilə müsbət tam ədəd daxil edin.';
  @override
  String get useSystemName => 'Sistemin adından istifadə et';
  @override
  String get generateRandomAlias => 'Cihaz adı yarat';
  @override
  String portWarning({required Object defaultPort}) =>
      'Fərdi portdan istifadə etdiyiniz üçün başqa cihazlar tərəfindən aşkarlanmaya bilərsiniz. (defolt: ${defaultPort})';
  @override
  String get encryption => 'Şifrələmə';
  @override
  String get multicastGroup => 'Multicast ünvanı';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Fərdi multicast ünvanından istifadə etdiyiniz üçün başqa cihazlar tərəfindən aşkarlanmaya bilərsiniz. (defolt: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$az extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Digər';
  @override
  String get support => 'LocalSend-i dəstəklə';
  @override
  String get donate => 'İanə et';
  @override
  String get privacyPolicy => 'Məxfilik siyasəti';
  @override
  String get termsOfUse => 'İstifadə şərtləri';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$az extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Əməliyyat tamamlanmadı. İcazələri və ya təhlükəsizlik divarının ayarlarını yoxlayın.';
  @override
  String confirm({required Object port}) =>
      'Bu qaydalar bütün şəbəkə profillərində ${port} portuna gələn TCP və UDP bağlantılarına icazə verir. Windows administrator icazəsi istəyəcək.';
  @override
  String get preview => 'Təhlükəsizlik divarı əmrlərini nəzərdən keçir';
  @override
  String get symptom => 'Göndərmək olur, amma qəbul etmək olmur';
  @override
  String solution({required Object port}) =>
      'Təhlükəsizlik divarının Kaze-yə ${port} portundan TCP və UDP bağlantılarını qəbul etməyə icazə verdiyini yoxlayın.';
  @override
  String get openFirewall => 'Təhlükəsizlik divarı ayarlarını aç';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$az extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Cihaz tapılmır';
  @override
  String get solution =>
      'Hər iki cihazı eyni lokal şəbəkəyə qoşun. Portu, çoxünvanlı yayım ünvanını və şifrələmə ayarlarını müqayisə edin. Cihaz siyahısından IP ünvanı ilə də qoşula bilərsiniz.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$az extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Heç bir cihaz qoşula bilmir';
  @override
  String get solution =>
      'Qəbulun hər iki cihazda aktiv olduğunu yoxlayın. Bəzi qonaq şəbəkələri cihazları bir-birindən təcrid edir. Cihazların əlaqə saxlaya bildiyi şəbəkəni sınayın.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$az extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Faylı aç';
  @override
  String get showInFolder => 'Qovluqda göstər';
  @override
  String get info => 'Məlumat';
  @override
  String get deleteFromHistory => 'Tarixçədən sil';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$az extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ad';
  @override
  String get version => 'Versiya';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$az extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantı məlumatları';
  @override
  String get copy => 'Ünvanı və portu kopyala';
  @override
  String get encrypted => 'Şifrəli bağlantı';
  @override
  String get unencrypted => 'Şifrəsiz bağlantı';
  @override
  String get mixed => 'Bəzi ünvanlar şifrələnməyib';
  @override
  String get unavailable => 'Yerli ünvan yoxdur';
  @override
  String get you => 'Siz';
  @override
  String get outgoing => 'Bu cihazdan';
  @override
  String get incoming => 'Digər cihazdan';
  @override
  String get unreachable => 'Heç bir ünvana qoşulmaq olmadı';
  @override
  String get works => 'İşləyir';
  @override
  String get notTested => 'Yoxlanılmayıb';
  @override
  String get failed => 'Uğursuz';
  @override
  String get notSeen => 'Görülməyib';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$az extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantı tarixçəsi';
  @override
  String get empty => 'Hələ bağlantı qeydə alınmayıb.';
  @override
  String get refresh => 'Tarixçəni yenilə';
  @override
  String get copy => 'Bağlantı tarixçəsini kopyala';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} üzərindən əlaqə quruldu (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} üzərindən əlaqə qurulmadı (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Bizimlə ${protocol} üzərindən əlaqə qurdu (${host})';
  @override
  String multicastInbound({required Object host}) => 'Elan alındı (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$az extends Translations$progressPage$total$en {
  _Translations$progressPage$total$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$az title = _Translations$progressPage$total$title$az._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fayl: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Ölçü: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Sürət: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$az extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    m,
    other: '${m}dəq',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('az'))(
    h,
    other: '${h}s',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$az extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$az v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$az._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$az extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seçilmişlərə əlavə et';
  @override
  String get content => 'Nə əlavə etmək istəyirsiniz?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$az extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faylı aç';
  @override
  String get content => 'Qəbul edilmiş faylı açmaq istəyirsiniz?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$az extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cihaza qoşul';
  @override
  String get hashtag => 'Heşteq';
  @override
  String get ip => 'IP ünvan';
  @override
  String get recentlyUsed => 'Son istifadə olunan: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$az extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ötürmə dayandırılsın?';
  @override
  String get content => 'Ötürülməsi tamamlanmayan faylları yenidən göndərmək lazım olacaq.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$az extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faylı açmaq mümkün olmadı';
  @override
  String content({required Object file}) =>
      '“${file}” faylının köçürülüb-köçürülmədiyini, adının dəyişdirilib-dəyişdirilmədiyini və ya silinib-silinmədiyini yoxlayın.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$az extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Şifrələmə deaktiv edilib';
  @override
  String get content => 'Şifrələmə söndürüldükdə ötürmələr şifrəsiz HTTP ilə aparılır.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$az extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$az extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sevimlilər';
  @override
  String get noFavorites => 'Hələ ki, sevimli cihaz yoxdur.';
  @override
  String get addFavorite => 'Əlavə et';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$az extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sevimlilərdən çıxar';
  @override
  String content({required Object name}) => '“${name}” cihazını sevimlilərdən çıxarmaq istəyirsiniz?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$az extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Cihaz artıq sevimlilərdədir. Məlumatları yeniləmək üçün saxlayın.';
  @override
  String get titleAdd => 'Sevimlilərə əlavə et';
  @override
  String get titleEdit => 'Sevimli cihazı redaktə et';
  @override
  String get name => 'Cihazın adı';
  @override
  String get auto => '(avtomatik)';
  @override
  String get ip => 'IP ünvan';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => '1 ilə 65535 arasında tam ədəd daxil edin.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$az extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fayl məlumatı';
  @override
  String get fileName => 'Faylın adı:';
  @override
  String get path => 'Yol:';
  @override
  String get size => 'Ölçüsü:';
  @override
  String get sender => 'Göndərən:';
  @override
  String get time => 'Vaxt:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$az extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faylın adını dəyiş';
  @override
  String original({required Object original}) => 'Orijinal: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$az extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tarixçəni təmizlə';
  @override
  String get content => 'Bütün tarixçəni silmək istədiyinizə əminsiniz?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$az extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Ayarlar açılmadı. Kaze-nin icazələrini əl ilə yoxlayın.';
  @override
  String get title => 'Lokal şəbəkəyə girişə icazə ver';
  @override
  String get description => 'Yaxınlıqdakı cihazları tapmaq və fayl ötürmək üçün sistem ayarlarında Kaze-yə lokal şəbəkəyə giriş icazəsi verin.';
  @override
  String get gotoSettings => 'Ayarları aç';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$az extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mesaj yaz';
  @override
  String get multiline => 'Çoxsətirli';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$az extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Heç bir fayl seçilməyib';
  @override
  String get content => 'Zəhmət olmasa, ən azı bir fayl seçin.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$az extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'İcazə yoxdur';
  @override
  String get content => 'Giriş rədd edildi. Ayarlarda Kaze-nin icazələrini yoxlayın.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$az extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mövcud deyil';
  @override
  String get content => 'Bu funksiya sadəcə burada mövcuddur:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$az extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-kod';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$az extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Toplu ad dəyişmə';
  @override
  String get counter => 'Nömrələr';
  @override
  String get prefix => 'Adın əvvəli';
  @override
  String get padZero => 'Əvvələ sıfır əlavə et';
  @override
  String get sortBeforeCount => 'Əvvəlcə ada görə sırala';
  @override
  String get random => 'Təsadüfi';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$az extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Bu şəbəkədə hər kəs əvvəlcədən soruşmadan sizə fayl göndərə bilər.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$az extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze sevimli cihazlardan gələn faylları avtomatik qəbul edəcək.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$az extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Endirmə keçidini açan hər kəs bu PIN kodunu daxil etməlidir.';
  @override
  String get receiveHint => 'Bu cihaza fayl göndərmək üçün bu PIN kodu lazımdır.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN yanlışdır. Yenidən cəhd edin.';
  @override
  String get setTitle => 'PIN təyin et';
  @override
  String get title => 'PIN-i daxil et';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$az extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Göndərmə rejimləri';
  @override
  String get single => 'Bir cihaza göndərin. Ötürmə bitəndə seçim təmizlənir.';
  @override
  String get multiple => 'Başqa cihazlara da göndərmək üçün seçimi saxlayın.';
  @override
  String get link => 'Eyni şəbəkədəki şəxslərin seçilmiş faylları brauzerdən endirməsi üçün keçid paylaşın.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$az extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Keçidi böyüt';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$az extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get dark => 'Qaranlıq';
  @override
  String get light => 'İşıqlı';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$az extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Fərdi';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$az extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get search => 'Dil axtar';
  @override
  String get noResults => 'Uyğun dil yoxdur';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$az extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobil cihaz';
  @override
  String get desktop => 'Kompüter';
  @override
  String get web => 'Brauzer';
  @override
  String get headless => 'Əmr sətri';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$az extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Hamısı';
  @override
  String get filtered => 'Filtrlənmiş';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$az extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Ümumi proses (${time})';
  @override
  String get finishedError => 'Proses xəta verərək dayandı';
  @override
  String get canceledSender => 'Göndərən tərəfindən dayandırıldı';
  @override
  String get canceledReceiver => 'Qəbul edən tərəfindən dayandırıldı';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$az extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$az._(TranslationsAz root) : this._root = root, super.internal(root);

  final TranslationsAz _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Şifrələmə artıq köçürmələri yavaşlatmır. Əvvəllər söndürmüsünüzsə, bu cihazda yenidən aktiv edilib.',
    'Sevimlilərdən gələn sorğular indi avtomatik qəbul edilir. Bu, standart olaraq aktivdir və parametrlərdə söndürülə bilər.',
    'Android-də köçürmələr tətbiq arxa fonda olarkən və ya ekran sönülü olarkən davam edir. iOS-da tətbiq hələ də ön planda qalmalıdır.',
  ];
}
