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
class TranslationsTr extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTr({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.tr,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <tr>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsTr _root = this; // ignore: unused_field

  @override
  TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$tr safety = _Translations$safety$tr._(_root);
  @override
  late final _Translations$failures$tr failures = _Translations$failures$tr._(_root);
  @override
  late final _Translations$general$tr general = _Translations$general$tr._(_root);
  @override
  late final _Translations$receiveTab$tr receiveTab = _Translations$receiveTab$tr._(_root);
  @override
  late final _Translations$favoriteDevices$tr favoriteDevices = _Translations$favoriteDevices$tr._(_root);
  @override
  late final _Translations$sendTab$tr sendTab = _Translations$sendTab$tr._(_root);
  @override
  late final _Translations$settingsTab$tr settingsTab = _Translations$settingsTab$tr._(_root);
  @override
  late final _Translations$troubleshootPage$tr troubleshootPage = _Translations$troubleshootPage$tr._(_root);
  @override
  late final _Translations$networkInterfacesPage$tr networkInterfacesPage = _Translations$networkInterfacesPage$tr._(_root);
  @override
  late final _Translations$receiveHistoryPage$tr receiveHistoryPage = _Translations$receiveHistoryPage$tr._(_root);
  @override
  late final _Translations$apkPickerPage$tr apkPickerPage = _Translations$apkPickerPage$tr._(_root);
  @override
  late final _Translations$deviceDetailsPage$tr deviceDetailsPage = _Translations$deviceDetailsPage$tr._(_root);
  @override
  late final _Translations$verifyPage$tr verifyPage = _Translations$verifyPage$tr._(_root);
  @override
  late final _Translations$receivePage$tr receivePage = _Translations$receivePage$tr._(_root);
  @override
  late final _Translations$receiveOptionsPage$tr receiveOptionsPage = _Translations$receiveOptionsPage$tr._(_root);
  @override
  late final _Translations$sendPage$tr sendPage = _Translations$sendPage$tr._(_root);
  @override
  late final _Translations$progressPage$tr progressPage = _Translations$progressPage$tr._(_root);
  @override
  late final _Translations$webSharePage$tr webSharePage = _Translations$webSharePage$tr._(_root);
  @override
  late final _Translations$webReceivePage$tr webReceivePage = _Translations$webReceivePage$tr._(_root);
  @override
  late final _Translations$aboutPage$tr aboutPage = _Translations$aboutPage$tr._(_root);
  @override
  late final _Translations$donationPage$tr donationPage = _Translations$donationPage$tr._(_root);
  @override
  late final _Translations$diagnostics$tr diagnostics = _Translations$diagnostics$tr._(_root);
  @override
  late final _Translations$changelogPage$tr changelogPage = _Translations$changelogPage$tr._(_root);
  @override
  late final _Translations$whatsNewPage$tr whatsNewPage = _Translations$whatsNewPage$tr._(_root);
  @override
  late final _Translations$aliasGenerator$tr aliasGenerator = _Translations$aliasGenerator$tr._(_root);
  @override
  late final _Translations$dialogs$tr dialogs = _Translations$dialogs$tr._(_root);
  @override
  late final _Translations$sanitization$tr sanitization = _Translations$sanitization$tr._(_root);
  @override
  late final _Translations$tray$tr tray = _Translations$tray$tr._(_root);
  @override
  late final _Translations$web$tr web = _Translations$web$tr._(_root);
  @override
  late final _Translations$assetPicker$tr assetPicker = _Translations$assetPicker$tr._(_root);
}

// Path: safety
class _Translations$safety$tr extends Translations$safety$en {
  _Translations$safety$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Doğrulanmamış cihaz';
  @override
  String get review => 'Kabul etmeden önce kaynağı kontrol edin';
  @override
  String get manual => 'Dosya yöneticisinden açın';
  @override
  String get manualHint => 'Kaze bu dosyayı kaydetti ancak çalıştırmayacak. Açmadan önce adını ve kaynağını kontrol edin.';
}

// Path: failures
class _Translations$failures$tr extends Translations$failures$en {
  _Translations$failures$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Geçmiş güncellenemedi. Tekrar deneyin.';
  @override
  String get deviceName => 'Cihaz adı alınamadı. Bir ad girin veya yeni bir ad oluşturun.';
  @override
  String get setting => 'Ayar kaydedilemedi. Tekrar deneyin.';
  @override
  String get pinLimit => 'Yeniden göndermeden önce alıcıdan PIN’i kontrol etmesini ve dosya alımını yeniden başlatmasını isteyin.';
  @override
  String get clipboardRead => 'Pano okunamadı. Öğeyi yeniden kopyalayıp tekrar deneyin.';
  @override
  String get clipboardWrite => 'Pano güncellenemedi';
  @override
  String get clipboardWriteHint => 'İçerik Kaze’ye ulaştı. Aktarım ayrıntılarından kopyalayabilirsiniz.';
  @override
  String get clipboardRevoked => 'Bu cihaz için pano eşitleme kapalı. Normal şekilde göndermek için yeni bir aktarım başlatın.';
  @override
  String get clipboardMissing => 'Kopyalanan dosyalardan biri artık kullanılamıyor. Yeniden kopyalayın.';
  @override
  String get unreachable => 'Alıcı cihaza ulaşılamıyor';
  @override
  String get unreachableHint => 'İki cihazı aynı ağa bağlayın. Diğer cihazda Kaze’yi açıp dosya alımını etkinleştirin.';
  @override
  String get address => 'Bu cihaza ulaşılamıyor';
  @override
  String get addressHint => 'Adresi ve bağlantı noktasını kontrol edin. Diğer cihazın almaya hazır olduğundan emin olun.';
  @override
  String get localAddress => 'Bu adres bu cihaza ait';
  @override
  String get localAddressHint => 'Bağlanmak istediğiniz cihazın adresini girin.';
  @override
  String get identity => 'Cihaz doğrulanamadı';
  @override
  String get identityHint => 'Cihaz bilgilerini karşı tarafla karşılaştırın, ardından cihazı yeniden seçin.';
  @override
  String get timeout => 'Bağlantı zaman aşımına uğradı';
  @override
  String get timeoutHint => 'İki cihazın da bağlantısını kontrol edip tekrar deneyin.';
  @override
  String get interrupted => 'Aktarım kesildi';
  @override
  String get interruptedHint => 'Hangi dosyaların geldiğini kontrol edin. Bağlantı kurulunca gönderen eksik dosyaları tekrar gönderebilir.';
  @override
  String get busy => 'Önceki aktarım sonlandırılıyor';
  @override
  String get busyHint => 'Biraz sonra tekrar deneyin.';
  @override
  String get expired => 'İsteğin süresi doldu';
  @override
  String get expiredHint => 'Gönderenden dosyaları tekrar göndermesini isteyin.';
  @override
  String get checksum => 'Dosya doğrulanamadı';
  @override
  String get checksumHint => 'Alınan veriler özgün dosyayla eşleşmiyor. Aktarımı tekrarlayın.';
  @override
  String get storage => 'Yeterli alan yok';
  @override
  String get storageHint => 'Yer açın veya başka bir klasör seçin. Gönderenden eksik dosyaları tekrar göndermesini isteyin.';
  @override
  String get save => 'Dosya kaydedilemedi';
  @override
  String get saveHint => 'Hedef klasörü ve yazma iznini kontrol edip gönderenden tekrar denemesini isteyin.';
  @override
  String get unreadable => 'Dosya okunamıyor';
  @override
  String get unreadableHint => 'Dosyanın hâlâ yerinde olduğunu kontrol edin ve yeniden seçin.';
  @override
  String get send => 'Gönderme tamamlanamadı';
  @override
  String get sendHint => 'Seçili dosyaları ve alıcı cihazı kontrol edip tekrar deneyin.';
  @override
  String get receive => 'Alma tamamlanamadı';
  @override
  String get receiveHint => 'Hedef klasörü ve ağı kontrol edip gönderenden tekrar denemesini isteyin.';
  @override
  String get notSent => 'Gönderilmedi';
  @override
  String get notReceived => 'Alınmadı';
  @override
  String get unconfirmed => 'Teslimat doğrulanamadı';
  @override
  String get unconfirmedHint => 'Tekrar göndermeden önce dosyaların alıcı cihaza ulaşıp ulaşmadığını kontrol edin.';
  @override
  String get startup => 'Kaze başlatılamadı';
  @override
  String get startupHint => 'Kaze’yi kapatıp tekrar açın.';
  @override
  String get receiver => 'Alım başlatılamadı. Ağ ve bağlantı noktası ayarlarını kontrol edip tekrar deneyin.';
  @override
  String get folder => 'Klasör açılamadı. Hâlâ yerinde olup olmadığını kontrol edin.';
  @override
  String get gallery => 'Fotoğraflar açılamadı. Kaydedilen öğeleri görmek için galeriyi açın.';
  @override
  String get destination => 'Bu klasöre kaydedilemiyor. Başka bir klasör seçin.';
  @override
  String get copy => 'Panoya kopyalanamadı. Tekrar deneyin.';
  @override
  String get openLink => 'Bağlantı açılamadı. Adresi kontrol edin veya tarayıcınıza kopyalayın.';
  @override
  String get logs => 'Bağlantı geçmişi yüklenemedi';
  @override
  String get refreshLogs => 'Yenilenemedi. Önceki kayıtlar gösteriliyor.';
  @override
  String get shareLink => 'Ağınızı ve dosya alımının açık olduğunu kontrol edip tekrar deneyin.';
  @override
  String get share => 'Bu öğeler paylaşılamadı. Dosyaları veya cihazı tekrar seçin.';
  @override
  String get favorite => 'Favoriler güncellenemedi. Tekrar deneyin.';
  @override
  String get nickname => 'Takma ad kaydedilemedi. Tekrar deneyin.';
  @override
  String get summary => 'Aktarım tamamlanmadı';
}

// Path: general
class _Translations$general$tr extends Translations$general$en {
  _Translations$general$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Kabul Et';
  @override
  String get accepted => 'Kabul Edildi';
  @override
  String get add => 'Ekle';
  @override
  String get advanced => 'Gelişmiş';
  @override
  String get cancel => 'İptal';
  @override
  String get close => 'Kapat';
  @override
  String get confirm => 'Onayla';
  @override
  String get continueStr => 'Devam Et';
  @override
  String get copy => 'Kopyala';
  @override
  String get copiedToClipboard => 'Panoya kopyalandı';
  @override
  String get decline => 'Reddet';
  @override
  String get done => 'Bitti';
  @override
  String get delete => 'Sil';
  @override
  String get edit => 'Düzenle';
  @override
  String get error => 'Hata';
  @override
  String get example => 'Örnek';
  @override
  String get files => 'Dosyalar';
  @override
  String get finished => 'Tamamlandı';
  @override
  String get hide => 'Gizle';
  @override
  String get off => 'Kapalı';
  @override
  String get offline => 'Çevrimdışı';
  @override
  String get on => 'Açık';
  @override
  String get online => 'Çevrimiçi';
  @override
  String get open => 'Aç';
  @override
  String get queue => 'Sıra';
  @override
  String get quickSave => 'Hızlı Kaydet';
  @override
  String get quickSaveFromFavorites => 'Favorilerden hızlı kaydet';
  @override
  String get renamed => 'Yeniden adlandırıldı';
  @override
  String get reset => 'Değişiklikleri geri al';
  @override
  String get restart => 'Yeniden başlat';
  @override
  String get settings => 'Ayarlar';
  @override
  String get skipped => 'Atlandı';
  @override
  String get start => 'Başlat';
  @override
  String get stop => 'Durdur';
  @override
  String get save => 'Kaydet';
  @override
  String get unchanged => 'Değişmedi';
  @override
  String get unknown => 'Bilinmiyor';
  @override
  String get noItemInClipboard => 'Panoda hiçbir öğe yok.';
}

// Path: receiveTab
class _Translations$receiveTab$tr extends Translations$receiveTab$en {
  _Translations$receiveTab$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Al';
  @override
  late final _Translations$receiveTab$infoBox$tr infoBox = _Translations$receiveTab$infoBox$tr._(_root);
  @override
  late final _Translations$receiveTab$quickSave$tr quickSave = _Translations$receiveTab$quickSave$tr._(_root);
  @override
  String get link => 'Bağlantıyla al';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$tr extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoriler';
  @override
  String get other => 'Diğer cihazlar';
  @override
  String get missing => 'Bulunamadı';
  @override
  String offlineGroup({required Object n}) => 'Ulaşılamayan favoriler (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} cihaza bağlanılamadı';
  @override
  String get reconnect => 'Yeniden bağlan';
  @override
  String get refresh => 'Ulaşılamayan favorileri yeniden ara';
  @override
  String get remembered => 'Bağlantı yeniden kurulduğunda bu cihaz tekrar seçilir';
  @override
  String get connect => 'Bağlan';
  @override
  String get save => 'Favorilere de ekle';
  @override
  String get update => 'Güncelle ve seç';
  @override
  String get removeFavorite => 'Favorilerden çıkar';
  @override
  String get ipRequired => 'Bir IP adresi girin.';
  @override
  String get sticky => 'Yeniden bağlanırken adres değişmiş olsa bile Kaze aynı cihaza bağlandığınızı doğrular.';
  @override
  String get fullAddress => 'IP adresinin tamamını gir';
  @override
  String get shortAddress => 'Yalnızca son sayıyı gir';
  @override
  String get editAddress => 'Adresi düzenle';
  @override
  String get saveAndSelect => 'Kaydet ve seç';
  @override
  String get check => 'Cihazı kontrol et';
  @override
  String get checkHint => 'Cihazı favorilere eklemeden önce adını ve adresini kontrol edin.';
  @override
  String get updateHint => 'Bu cihaz zaten favorilerde. Adresi güncellediğinizde cihazın takma adı korunur.';
}

// Path: sendTab
class _Translations$sendTab$tr extends Translations$sendTab$en {
  _Translations$sendTab$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Bu öğeleri eklemek için yeterli yer yok. Bu cihazda yer açıp tekrar deneyin.';
  @override
  String get readFailed => 'Seçili öğeler okunamadı. Hâlâ kullanılabilir olduklarını kontrol edin ve tekrar seçin.';
  @override
  String get mediaFailed => 'Fotoğraf arşivi açılamadı. Tekrar deneyin veya bir dosya seçin.';
  @override
  late final _Translations$sendTab$mobile$tr mobile = _Translations$sendTab$mobile$tr._(_root);
  @override
  String get ready => 'Almaya hazır';
  @override
  String get startingReceiver => 'Alım başlatılıyor';
  @override
  String get replaceContent => 'Seçimi değiştir';
  @override
  String get dropToReplace => 'Geçerli seçimi değiştirmek için bırakın';
  @override
  String get noDevices => 'Yakında cihaz yok';
  @override
  String get chooseDevice => 'Cihaz seç';
  @override
  String get connectByIp => 'IP ile bağlan';
  @override
  String get preparingShare => 'Paylaşılan öğeler hazırlanıyor';
  @override
  String get connecting => 'Cihaza bağlanılıyor';
  @override
  String get scanning => 'Yakındaki cihazlar aranıyor…';
  @override
  String get discoveryHint => 'Her iki cihazda da Kaze’yi açın ve cihazları aynı ağa bağlayın.';
  @override
  String sendTo({required Object device}) => 'Alıcı: ${device}';
  @override
  String get ipSuffix => 'Son sekizli';
  @override
  String get dropHere => 'Dosya veya klasörleri buraya bırakın';
  @override
  String get selectFiles => 'Dosya seç';
  @override
  String get receiveHere => 'Sonraki aktarımı burada al';
  @override
  String get currentBatch => 'Son alınanlar';
  @override
  String get nextBatch => 'Sonraki aktarımın kaydedileceği yer';
  @override
  String get restoreFolder => 'Varsayılan klasörü kullan';
  @override
  String get invalidFolder => 'Sonraki aktarım için mevcut bir klasör seçin.';
  @override
  String get shareFailed => 'Paylaşılan bazı dosyalar açılamadı. Bunları Kaze’de yeniden seçin.';
  @override
  String get pickerFailed => 'Sistem seçicisi açılamadı. Dosya yöneticinizden Kaze ile paylaşmayı deneyin.';
  @override
  String get unreadableSelection => 'Seçili bazı dosyalar okunamadı. Yeniden seçin.';
  @override
  String get cameraFailed => 'Fotoğraf çekilemedi. Tekrar deneyin veya albümlerden bir fotoğraf seçin.';
  @override
  String get transfers => 'Aktarımlar';
  @override
  String get chooseContent => 'Ne göndermek istiyorsunuz?';
  @override
  String get transfer => 'Aktarım';
  @override
  String get attribution => 'LocalSend tabanlı Kaze, Cedarflake tarafından bağımsız olarak geliştirilmektedir.';
  @override
  String get title => 'Gönder';
  @override
  late final _Translations$sendTab$selection$tr selection = _Translations$sendTab$selection$tr._(_root);
  @override
  late final _Translations$sendTab$picker$tr picker = _Translations$sendTab$picker$tr._(_root);
  @override
  String get shareIntentInfo => 'Dosyaları daha kolay seçmek için mobil cihazınızın "Paylaş" özelliğini de kullanabilirsiniz.';
  @override
  String get nearbyDevices => 'Yakındaki cihazlar';
  @override
  String get thisDevice => 'Bu Cihaz';
  @override
  String get scan => 'Cihaz ara';
  @override
  String get manualSending => 'Elle gönder';
  @override
  String get sendMode => 'Gönderim modu';
  @override
  late final _Translations$sendTab$sendModes$tr sendModes = _Translations$sendTab$sendModes$tr._(_root);
  @override
  String get sendModeHelp => 'Açıklama';
  @override
  String get help => 'İki cihazın da aynı ağa bağlı olduğunu kontrol edin.';
  @override
  String get placeItems => 'Paylaşmak istediğiniz öğeleri buraya bırakın.';
}

// Path: settingsTab
class _Translations$settingsTab$tr extends Translations$settingsTab$en {
  _Translations$settingsTab$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ayarlar';
  @override
  late final _Translations$settingsTab$general$tr general = _Translations$settingsTab$general$tr._(_root);
  @override
  late final _Translations$settingsTab$receive$tr receive = _Translations$settingsTab$receive$tr._(_root);
  @override
  late final _Translations$settingsTab$send$tr send = _Translations$settingsTab$send$tr._(_root);
  @override
  late final _Translations$settingsTab$network$tr network = _Translations$settingsTab$network$tr._(_root);
  @override
  late final _Translations$settingsTab$other$tr other = _Translations$settingsTab$other$tr._(_root);
  @override
  String get advancedSettings => 'Gelişmiş ayarlar';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$tr extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sorun Giderme';
  @override
  String get subTitle => 'İki cihazdaki ayarları karşılaştırın.';
  @override
  String get solution => 'Çözüm:';
  @override
  String get fixButton => 'Gelen bağlantılara izin ver';
  @override
  late final _Translations$troubleshootPage$firewall$tr firewall = _Translations$troubleshootPage$firewall$tr._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$tr noDiscovery = _Translations$troubleshootPage$noDiscovery$tr._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$tr noConnection = _Translations$troubleshootPage$noConnection$tr._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$tr extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ağ Arayüzleri';
  @override
  String get info => 'Kaze varsayılan olarak tüm kullanılabilir ağları kullanır. Hariç tutmak istediğiniz ağları seçip alımı yeniden başlatın.';
  @override
  String get preview => 'Önizleme';
  @override
  String get whitelist => 'Beyaz Liste';
  @override
  String get blacklist => 'Kara Liste';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$tr extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Kısmen tamamlandı';
  @override
  String get timedOut => 'Zaman aşımına uğradı';
  @override
  String get declined => 'Reddedildi';
  @override
  String get withdrawn => 'Geri çekildi';
  @override
  String get canceled => 'İptal edildi';
  @override
  String get failed => 'Başarısız';
  @override
  String get clipboardFile => 'Panodaki dosya';
  @override
  String get clipboardExpired => 'Panodaki dosyanın süresi doldu';
  @override
  String get earlier => 'Eski kayıtlar';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    n,
    other: '${n} öğe',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    n,
    other: '${n} aktarım',
  );
  @override
  String get title => 'Geçmiş';
  @override
  String get openFolder => 'Klasörü aç';
  @override
  String get deleteHistory => 'Geçmişi temizle';
  @override
  String get empty => 'Henüz aktarım yok';
  @override
  String get hint => 'Gönderilen ve alınan dosyalar ve mesajlar burada görünür.';
  @override
  String get disabledHint => 'Yeni aktarımları kaydetmek için Ayarlar’da “Geçmişe kaydet” seçeneğini açın.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$tr entryActions = _Translations$receiveHistoryPage$entryActions$tr._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$tr extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uygulamalar (APK)';
  @override
  String get excludeSystemApps => 'Sistem uygulamalarını gizle';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Başlatılamayan uygulamaları gizle';
  @override
  String get filters => 'Uygulamaları filtrele';
  @override
  String get noResults => 'Eşleşen uygulama yok';
  @override
  String get loadFailed => 'Uygulamalar yüklenemedi';
  @override
  String apps({required Object n}) => '${n} Uygulama';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$tr extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Panoyu eşitle';
  @override
  String get clipboardSyncHint =>
      'İki cihazda da açıksa Pano’dan gönderdiğiniz içerik diğer cihazın panosunun yerini alır. Dosyalar Kaze’de 24 saat saklanır.';
  @override
  String get clipboardNotSaved => 'Ayar kaydedilemedi. Eşitleme kapalı.';
  @override
  String get clipboardRevokePending => 'Eşitleme şimdilik kapalı. Kaze’yi yeniden başlatmadan önce kaydetmeyi tekrar deneyin.';
  @override
  String get clipboardUnavailable => 'Doğrulanmış, şifreli bir bağlantı gerekir.';
  @override
  String get title => 'Cihaz Ayrıntıları';
  @override
  String get nickname => 'Takma ad';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Yalnızca bu cihazda görünür. Cihaz adını kullanmak için boş bırakın.';
  @override
  String get favorite => 'Favori';
  @override
  String get verify => 'Cihaz kimliğini doğrula';
  @override
  String get verifyHint => 'Simgelerin veya parmak izlerinin iki cihazda da aynı olduğunu kontrol edin.';
  @override
  late final _Translations$deviceDetailsPage$info$tr info = _Translations$deviceDetailsPage$info$tr._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$tr channels = _Translations$deviceDetailsPage$channels$tr._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$tr logs = _Translations$deviceDetailsPage$logs$tr._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$tr extends Translations$verifyPage$en {
  _Translations$verifyPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doğrula';
  @override
  String get icons => 'Simgeler';
  @override
  String get text => 'Metin';
  @override
  String get question => 'Diğer cihazda da aynı şekilde mi görünüyor?';
}

// Path: receivePage
class _Translations$receivePage$tr extends Translations$receivePage$en {
  _Translations$receivePage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Alım doğrulanamadı. Dosya alımını yeniden başlatıp gönderenden tekrar denemesini isteyin.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    n,
    one: 'size bir dosya göndermek istiyor',
    other: 'size ${n} dosya göndermek istiyor',
  );
  @override
  String get subTitleMessage => 'size bir mesaj gönderdi:';
  @override
  String get subTitleLink => 'size bir bağlantı gönderdi:';
  @override
  String get canceled => 'Gönderici isteği iptal etti.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$tr extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Alınmayacak';
  @override
  String selected({required Object selected, required Object total}) => '${selected}/${total} seçildi';
  @override
  String get title => 'Alım seçenekleri';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Uygulama klasörü';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Klasör içerdiği için otomatik olarak kapatıldı.';
}

// Path: sendPage
class _Translations$sendPage$tr extends Translations$sendPage$en {
  _Translations$sendPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Sağlama toplamı hesaplanıyor (${curr} / ${n})';
  @override
  String get waiting => 'Alıcı bekleniyor';
  @override
  String get rejected => 'Alıcı isteği reddetti.';
  @override
  String get tooManyAttempts => 'Çok fazla PIN denemesi';
  @override
  String get busy => 'Alıcı şu anda başka bir istekle meşgul.';
}

// Path: progressPage
class _Translations$progressPage$tr extends Translations$progressPage$en {
  _Translations$progressPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Alınan dosyalar';
  @override
  String get sent => 'Gönderilen dosyalar';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    n,
    other: '${n} dosya',
  );
  @override
  String get retry => 'Tekrar dene';
  @override
  String get titleSending => 'Dosyalar gönderiliyor';
  @override
  String get titleReceiving => 'Dosyalar alınıyor';
  @override
  String get savedToGallery => 'Fotoğraflar\'a kaydedildi';
  @override
  late final _Translations$progressPage$total$tr total = _Translations$progressPage$total$tr._(_root);
  @override
  late final _Translations$progressPage$remainingTime$tr remainingTime = _Translations$progressPage$remainingTime$tr._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$tr extends Translations$webSharePage$en {
  _Translations$webSharePage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantıyla paylaş';
  @override
  String get loading => 'İndirme bağlantısı hazırlanıyor';
  @override
  String get stopping => 'Bağlantıyla paylaşım durduruluyor';
  @override
  String get error => 'İndirme bağlantısı hazırlanamadı';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    n,
    one: 'Tarayıcınızda bu bağlantıyı açın',
    other: 'Tarayıcınızda bu bağlantılardan birini açın',
  );
  @override
  String get requests => 'İstekler';
  @override
  String get noRequests => 'Henüz istek yok.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'İstekleri otomatik kabul et';
  @override
  String get requirePin => 'PIN iste';
  @override
  String pinHint({required Object pin}) => 'PIN kodu: "${pin}"';
  @override
  String get encryptionHint => 'Kaze kendinden imzalı bir sertifika kullanır. Tarayıcınız onay isteyebilir.';
  @override
  String pendingRequests({required Object n}) => 'Bekleyen istekler: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$tr extends Translations$webReceivePage$en {
  _Translations$webReceivePage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantıyla al';
}

// Path: aboutPage
class _Translations$aboutPage$tr extends Translations$aboutPage$en {
  _Translations$aboutPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze hakkında';
  @override
  List<String> get description => [
    'Kaze ile aynı yerel ağdaki cihazlar arasında dosya, klasör ve metin gönderin. Hesap veya internet bağlantısı gerekmez.',
  ];
  @override
  String get author => 'Geliştirici';
  @override
  String get contributors => 'Katkıda Bulunanlar';
  @override
  String get packagers => 'Paketleyiciler';
  @override
  String get translators => 'Çevirmenler';
  @override
  String get licenses => 'Açık kaynak lisansları';
  @override
  String get diagnostics => 'Tanılama';
  @override
  String get project => 'GitHub’da Kaze';
  @override
  String get credits => 'LocalSend’e katkıda bulunanlar';
}

// Path: donationPage
class _Translations$donationPage$tr extends Translations$donationPage$en {
  _Translations$donationPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağış Yap';
  @override
  String get info =>
      'LocalSend ücretsiz, açık kaynaklı ve reklamsız bir uygulamadır. Uygulamayı beğendiyseniz geliştirme sürecine bağış yaparak destek olabilirsiniz.';
  @override
  String donate({required Object amount}) => '${amount} Bağış Yap';
  @override
  String get thanks => 'Çok teşekkür ederiz!';
  @override
  String get restore => 'Satın alımı geri yükle';
}

// Path: diagnostics
class _Translations$diagnostics$tr extends Translations$diagnostics$en {
  _Translations$diagnostics$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Hata ayıklama modu';
  @override
  String get portableMode => 'Taşınabilir mod';
  @override
  String get executable => 'Çalıştırılabilir dosyanın yolu';
  @override
  String get workingDirectory => 'Çalışma dizini';
  @override
  String get settingsPath => 'Ayar dosyası';
  @override
  String get arguments => 'Başlatma bağımsız değişkenleri';
  @override
  String get discovery => 'Cihaz bulma';
  @override
  String get httpLogs => 'HTTP günlükleri';
  @override
  String get copyLogs => 'Tüm günlükleri kopyala';
  @override
  String get clearLogs => 'Günlükleri temizle';
  @override
  String get clearSettings => 'Ayarları temizle';
  @override
  String get clearWarning => 'Tercihler, favoriler, geçmiş ve cihaz kimliği silinecek. Ardından Kaze’yi yeniden başlatın.';
  @override
  String get resetIdentity => 'Cihaz kimliğini sıfırla';
  @override
  String get resetWarning => 'Kaze bu cihaz için yeni bir kimlik oluşturacak. Diğer cihazların bu kimliği yeniden doğrulaması gerekecek.';
  @override
  String get fingerprint => 'Sertifika parmak izi (SHA-256)';
  @override
  String get certificate => 'Sertifika';
  @override
  String get publicKey => 'Açık anahtar';
}

// Path: changelogPage
class _Translations$changelogPage$tr extends Translations$changelogPage$en {
  _Translations$changelogPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Değişiklik günlüğü yüklenemedi.';
  @override
  String get translation => 'Çeviri';
  @override
  String get mobile => 'Mobil';
  @override
  String get desktop => 'Masaüstü';
  @override
  String get breaking => 'Geriye uyumsuz değişiklik';
  @override
  String get other => 'Diğer değişiklikler';
  @override
  String get fixes => 'Hata düzeltmeleri';
  @override
  String get performance => 'Performans';
  @override
  String get security => 'Güvenlik';
  @override
  String get features => 'Yenilikler';
  @override
  String get title => 'Sürüm Notları';
  @override
  String get preview => 'Kaze önizlemesi';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Dosya Gezgini’nde bir sonraki aktarımın kaydedileceği klasörü seçin.',
      'Android paylaşım menüsünden veya Kaze’de içerik seçerek aynı anda birden fazla cihaza gönderin.',
      'Kaynak ve hedef destekliyorsa Kaze dosyanın özgün değiştirilme zamanını korur.',
    ],
    '0.1.0-beta.1': [
      'Favori cihazlar çevrimdışıyken de görünür. Dosyalar yalnızca seçtiğiniz çevrimiçi cihazlara gönderilir.',
      'IP adresiyle bağlanırken cihazı kontrol edip favorilerinize eklemek için yıldızı seçin.',
      'Telefonda veya tablette, dosya seçiminizi kaybetmeden cihaz değiştirmek için alıcının yanındaki oka dokunun.',
      'Kaze paylaşılan dosyalardan bazılarını açamazsa sizi uyarır. Diğer dosyalar gönderilmeye hazır kalır.',
    ],
    '0.1.0-alpha.8': [
      'Ağ bilgilerini görmek ya da alımı açıp kapatmak için telefonda üstteki cihaz simgesine dokunun.',
      'İki cihazda da diğerinin ayrıntılarını açıp Panoyu eşitle seçeneğini etkinleştirin. Pano’dan metin veya desteklenen dosyaları gönderip diğer cihazda yapıştırın. Sadece kopyalamak hiçbir şey göndermez.',
      'Windows’ta alım menüsünden bir sonraki aktarım için seçilen klasörü görebilir veya seçimi iptal edebilirsiniz. Varsayılan klasör değişmez.',
      'Aktarım iptal edilse veya kısmen tamamlansa bile hangi dosyaların ulaştığını Geçmiş’ten görebilirsiniz.',
      'Aktarım başarısız olursa Kaze ne olduğunu ve ne yapabileceğinizi açıklar.',
      'Terminalden dosya, klasör ve metin göndermek için Windows, macOS veya Linux’a yönelik bağımsız Kaze CLI aracını indirin.',
    ],
    '0.1.0-alpha.7': [
      'Tek bölmeli tablette dosyaları ve medyayı cihaz listesinin üstünden seçin. Çevrimiçi olan cihazlar altta görünür.',
      'İki bölmeli düzende seçmek için cihaz satırına dokunun. Yıldızla favorileri yönetin, bilgi düğmesiyle ayrıntıları açın.',
      'İki bölmeli tablette cihaz seçmeden Gönder’e dokunarak alıcı panelini açın. Bir veya daha fazla cihaz seçin ya da taslağı korumak için paneli kapatın.',
      'Tableti çevirdiğinizde Favoriler açık olsa bile dosyalarınız ve alıcılarınız korunur.',
    ],
    '0.1.0-alpha.6': [
      'Bilgisayarda Gönder’e tıklayıp bir veya daha fazla cihaz seçin. Seçim varsa aktarım hemen başlar. Kaze bir sonraki aktarım için seçimi hatırlar.',
      'Bilgisayarda seçmek için cihaz satırına tıklayın. Yıldız ve bilgi düğmeleri seçimi değiştirmez.',
      'Cihaz ayrıntıları, geçmiş ve ayarlar aynı geçişleri kullanır ve azaltılmış hareket ayarına uyar.',
      'Her dosyanın ilerlemesini izleyin. Sonuçları kapattığınızda gönderilmemiş seçim korunur.',
      'Dosyalarını görmek için Geçmiş’ten aktarımı açın. Grup numarası olmayan eski kayıtlar ayrı görünür.',
      'Android’de gelen dosyaları İndirilenler klasörüne kaydedin. Galeriden paylaşılan fotoğrafların değişiklik zamanı mümkünse korunur.',
      'Paylaşılan bağlantıdan seçili dosyaları veya hepsini ZIP olarak indirin.',
      'Daha küçük bir güncelleme için cihazınıza uygun Android APK’sını seçin.',
    ],
    '0.1.0-alpha.5': [
      'Bilgisayarınızda ve telefonunuzda çizgili sincap simgesini arayın.',
      'Açık veya koyu temada kestane renklerini deneyin. Ayarlar → Renk bölümünden Kaze’yi seçin.',
      'Android temalı simgelerinde, Hızlı Ayarlar’da ve aktarım bildirimlerinde sincap simgesi görünür.',
      'macOS’ta sonucu kapattığınızda veya yeni aktarım başlattığınızda Dock simgesindeki önceki sonuç temizlenir.',
    ],
    '0.1.0-alpha.4': [
      'Telefon yatayken dosyalarla yakındaki cihazlar yan yana görünür. Dosyaları kaydırırken gönderme düğmesi erişilebilir kalır.',
      'Tableti çevirirken veya bölünmüş görünümü yeniden boyutlandırırken seçimleriniz korunur. Geniş pencerelerde iki bölme görünür.',
      'Android’den paylaşılan fotoğrafları kaydırırken küçük önizlemeler arka planda yüklenir.',
      'Paylaşım panelini kapatırken başka bir cihaz veya boş bir Kaze ekranı anlık olarak görünmez.',
      'Gelen dosyaların uzun adları tek satırda görünür.',
    ],
    '0.1.0-alpha.3': [
      'İlerlemeyi aktarım ekranından izleyin ve cihaz satırından hedef klasörü açın.',
      'Gelen dosyaları, mesajları ve bağlantıları aynı ekranda inceleyip önceki seçiminize dönün.',
      'Android’de başka bir uygulamadan paylaşırken o uygulama Kaze panelinin arkasında görünür.',
      'Dosya Gezgini’nde Gönder menüsünde Kaze’yi bulun.',
    ],
    '0.1.0-alpha.2': [
      'Masaüstü penceresinin boyutunu değiştirin, büyütün veya geri yükleyin. Yakındaki cihazlar ve seçili dosyalar yan yana kalır.',
      'Kaze’yi son pencere boyutunda açmak için Ayarlar’da pencere boyutunu ve konumunu hatırlama seçeneğini açın.',
    ],
    '0.1.0-alpha.1': [
      'Bilgisayarınızdan dosya gönderin veya sonraki aktarım için hedef klasörü seçin.',
      'Telefondaki bir uygulamadan paylaşın, seçimi inceleyin ve bir veya daha fazla cihaz seçin.',
      'Kaynak ve hedef desteklediğinde özgün değiştirilme zamanlarını koruyun.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$tr extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} sürümündeki yenilikler';
  @override
  late final _Translations$whatsNewPage$changes$tr changes = _Translations$whatsNewPage$changes$tr._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$tr extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Sevimli',
    'Güzel',
    'Kocaman',
    'Parlak',
    'Temiz',
    'Zeki',
    'Havalı',
    'Şirin',
    'Kurnaz',
    'Kararlı',
    'Enerjik',
    'Becerikli',
    'Harika',
    'Hızlı',
    'Hoş',
    'Taze',
    'İyi',
    'Görkemli',
    'Şahane',
    'Yakışıklı',
    'Sıcak',
    'Nazik',
    'Tatlı',
    'Gizemli',
    'Şık',
    'Kibar',
    'Sabırlı',
    'Alımlı',
    'Güçlü',
    'Zengin',
    'Gizli',
    'Akıllı',
    'Sağlam',
    'Özel',
    'Stratejik',
    'Kuvvetli',
    'Titiz',
    'Bilge',
  ];
  @override
  List<String> get fruits => [
    'Elma',
    'Avokado',
    'Muz',
    'Böğürtlen',
    'Yaban Mersini',
    'Brokoli',
    'Havuç',
    'Kiraz',
    'Hindistan Cevizi',
    'Üzüm',
    'Limon',
    'Marul',
    'Mango',
    'Kavun',
    'Mantar',
    'Soğan',
    'Portakal',
    'Papaya',
    'Şeftali',
    'Armut',
    'Ananas',
    'Patates',
    'Balkabağı',
    'Ahududu',
    'Çilek',
    'Domates',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$tr extends Translations$dialogs$en {
  _Translations$dialogs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$tr addFile = _Translations$dialogs$addFile$tr._(_root);
  @override
  late final _Translations$dialogs$openFile$tr openFile = _Translations$dialogs$openFile$tr._(_root);
  @override
  late final _Translations$dialogs$addressInput$tr addressInput = _Translations$dialogs$addressInput$tr._(_root);
  @override
  late final _Translations$dialogs$cancelSession$tr cancelSession = _Translations$dialogs$cancelSession$tr._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$tr cannotOpenFile = _Translations$dialogs$cannotOpenFile$tr._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$tr encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$tr._(_root);
  @override
  late final _Translations$dialogs$errorDialog$tr errorDialog = _Translations$dialogs$errorDialog$tr._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$tr favoriteDialog = _Translations$dialogs$favoriteDialog$tr._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$tr favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$tr._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$tr favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$tr._(_root);
  @override
  late final _Translations$dialogs$fileInfo$tr fileInfo = _Translations$dialogs$fileInfo$tr._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$tr fileNameInput = _Translations$dialogs$fileNameInput$tr._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$tr historyClearDialog = _Translations$dialogs$historyClearDialog$tr._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$tr localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$tr._(_root);
  @override
  late final _Translations$dialogs$messageInput$tr messageInput = _Translations$dialogs$messageInput$tr._(_root);
  @override
  late final _Translations$dialogs$noFiles$tr noFiles = _Translations$dialogs$noFiles$tr._(_root);
  @override
  late final _Translations$dialogs$noPermission$tr noPermission = _Translations$dialogs$noPermission$tr._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$tr notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$tr._(_root);
  @override
  late final _Translations$dialogs$qr$tr qr = _Translations$dialogs$qr$tr._(_root);
  @override
  late final _Translations$dialogs$quickActions$tr quickActions = _Translations$dialogs$quickActions$tr._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$tr quickSaveNotice = _Translations$dialogs$quickSaveNotice$tr._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$tr quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$tr._(_root);
  @override
  late final _Translations$dialogs$pin$tr pin = _Translations$dialogs$pin$tr._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$tr sendModeHelp = _Translations$dialogs$sendModeHelp$tr._(_root);
  @override
  late final _Translations$dialogs$zoom$tr zoom = _Translations$dialogs$zoom$tr._(_root);
}

// Path: sanitization
class _Translations$sanitization$tr extends Translations$sanitization$en {
  _Translations$sanitization$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Dosya adı boş bırakılamaz';
  @override
  String get invalid => 'Dosya adı geçersiz karakterler içeriyor';
}

// Path: tray
class _Translations$tray$tr extends Translations$tray$en {
  _Translations$tray$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze’den çık';
  @override
  String get closeWindows => 'Çıkış';
}

// Path: web
class _Translations$web$tr extends Translations$web$en {
  _Translations$web$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN\'i girin';
  @override
  String get invalidPin => 'Geçersiz PIN';
  @override
  String get tooManyAttempts => 'Çok fazla deneme';
  @override
  String get rejected => 'Reddedildi';
  @override
  String get files => 'Dosyalar';
  @override
  String get fileName => 'Dosya adı';
  @override
  String get size => 'Boyut';
}

// Path: assetPicker
class _Translations$assetPicker$tr extends Translations$assetPicker$en {
  _Translations$assetPicker$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Onayla';
  @override
  String get cancel => 'İptal';
  @override
  String get edit => 'Düzenle';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Yüklenemedi';
  @override
  String get original => 'Orijinal';
  @override
  String get preview => 'Önizleme';
  @override
  String get select => 'Seç';
  @override
  String get emptyList => 'Liste boş';
  @override
  String get unSupportedAssetType => 'Desteklenmeyen dosya türü.';
  @override
  String get unableToAccessAll => 'Cihazdaki tüm dosyalara erişilemiyor';
  @override
  String get viewingLimitedAssetsTip => 'Yalnızca uygulamanın erişebildiği dosya ve albümleri görüntülüyorsunuz.';
  @override
  String get changeAccessibleLimitedAssets => 'Erişilebilir dosyaları güncellemek için dokunun';
  @override
  String get accessAllTip =>
      'Uygulama cihazdaki dosyaların yalnızca bir kısmına erişebiliyor. Tüm medyaya erişim izni vermek için sistem ayarlarına gidin.';
  @override
  String get goToSystemSettings => 'Sistem ayarlarına git';
  @override
  String get accessLimitedAssets => 'Sınırlı erişimle devam et';
  @override
  String get accessiblePathName => 'Erişilebilir dosyalar';
  @override
  String get sTypeAudioLabel => 'Ses';
  @override
  String get sTypeImageLabel => 'Görsel';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Diğer medya';
  @override
  String get sActionPlayHint => 'oynat';
  @override
  String get sActionPreviewHint => 'önizle';
  @override
  String get sActionSelectHint => 'seç';
  @override
  String get sActionSwitchPathLabel => 'klasör değiştir';
  @override
  String get sActionUseCameraHint => 'kamerayı kullan';
  @override
  String get sNameDurationLabel => 'süre';
  @override
  String get sUnitAssetCountLabel => 'adet';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$tr extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Cihaz adı:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$tr extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Her seferinde sor';
  @override
  String get favorites => 'Yalnızca favoriler';
  @override
  String get on => 'Tüm cihazlar';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$tr extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'İçerik seç';
  @override
  String get contentHint => 'Dosya, klasör, fotoğraf veya metin';
  @override
  String get receiverOff => 'Dosya alımı kapalı';
  @override
  String get stoppingReceiver => 'Alım durduruluyor';
  @override
  String get receiverInUse => 'Bu ayarı aktarım ve paylaşım bitince değiştirebilirsiniz.';
  @override
  String get receiverChanged => 'Alım durumu değişti. Kontrol edip tekrar deneyin.';
  @override
  String get receiverStopFailed => 'Alımın durduğu doğrulanamadı.';
  @override
  String selected({required Object n}) => '${n} öğe seçildi';
  @override
  String get clear => 'Temizle';
  @override
  String get cleared => 'Seçim temizlendi';
  @override
  String get undo => 'Geri al';
  @override
  String get newDevice => 'Cihaz ekle';
  @override
  String get to => 'Alıcılar';
  @override
  String several({required Object n}) => '${n} cihaza gönder';
  @override
  String get link => 'Bağlantı';
  @override
  String get browse => 'Dosyalara göz at';
  @override
  String get browseHint => 'Sistem dosya seçicisinden birden fazla dosya seçin';
  @override
  String get folder => 'Klasör seç';
  @override
  String get folderHint => 'Alt klasörlerdeki dosyaları da ekle';
  @override
  String get emptyFolder => 'Bu klasörde gönderilecek dosya yok.';
  @override
  String get receive => 'Dosyalar alınsın mı?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$tr extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Gönderime hazır';
  @override
  String get empty => 'Henüz seçim yapılmadı';
  @override
  String pasteHint({required Object shortcut}) => 'Dosya, resim veya metin yapıştırmak için ${shortcut} tuşlarına basın';
  @override
  String get remove => 'Seçimden çıkar';
  @override
  String get clear => 'Seçimi temizle';
  @override
  String get title => 'Seçilenler';
  @override
  String files({required Object files}) => '${files} seçildi';
  @override
  String size({required Object size}) => 'Boyut: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$tr extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albümler';
  @override
  String get images => 'Resimler';
  @override
  String get audio => 'Ses';
  @override
  String get videos => 'Videolar';
  @override
  String get otherFiles => 'Diğer dosyalar';
  @override
  String get file => 'Dosya';
  @override
  String get folder => 'Klasör';
  @override
  String get media => 'Medya';
  @override
  String get text => 'Metin';
  @override
  String get app => 'Uygulama';
  @override
  String get clipboard => 'Pano';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$tr extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Tek alıcı';
  @override
  String get multiple => 'Çoklu alıcı';
  @override
  String get link => 'Bağlantıyla paylaş';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$tr extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Genel';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$tr brightnessOptions = _Translations$settingsTab$general$brightnessOptions$tr._(
    _root,
  );
  @override
  String get color => 'Renk';
  @override
  late final _Translations$settingsTab$general$colorOptions$tr colorOptions = _Translations$settingsTab$general$colorOptions$tr._(_root);
  @override
  String get language => 'Dil';
  @override
  late final _Translations$settingsTab$general$languageOptions$tr languageOptions = _Translations$settingsTab$general$languageOptions$tr._(_root);
  @override
  String get saveWindowPlacement => 'Uygulamadan çıkınca pencere konumunu kaydet';
  @override
  String get saveWindowPlacementWindows => 'Pencere boyutunu ve konumunu hatırla';
  @override
  String get alwaysOnTop => 'Her zaman üstte tut';
  @override
  String get alwaysOnTopUnavailable => 'Wayland\'de desteklenmiyor';
  @override
  String get minimizeToTray => 'Kapatırken sistem tepsisine/menü çubuğuna küçült';
  @override
  String get launchAtStartup => 'Oturum açılışında otomatik başlat';
  @override
  String get launchMinimized => 'Otomatik başlatma: Gizli başlat';
  @override
  String get showInContextMenu => 'Kaze’yi Dosya Gezgini menülerinde göster';
  @override
  String get contextMenuHint =>
      'Dosyalara sağ tıklayıp Gönder → Kaze’yi seçin. Dosyaları bir klasöre almak için klasördeki boş bir yere sağ tıklayın.';
  @override
  String get softwareRendering => 'Yazılımsal işleme';
  @override
  String get softwareRenderingDescription =>
      'Pencere boş kalıyor, bozuk görünüyor veya açılışta kapanıyorsa kullanın. Yeniden başlatmadan sonra geçerli olur.';
  @override
  String get animations => 'Animasyonlar';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$tr extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Alma';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Otomatik Bitir';
  @override
  String get destination => 'Kaydedilecek klasör';
  @override
  String get downloads => 'İndirilenler';
  @override
  String get saveToGallery => 'Medyayı galeriye kaydet';
  @override
  String get saveToHistory => 'Geçmişe kaydet';
  @override
  String get verifyChecksums => 'Dosya alırken sağlama toplamını (checksum) doğrula';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$tr extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gönderme';
  @override
  String get shareViaLinkAutoAccept => '"Bağlantıyla paylaş" modunda istekleri otomatik kabul et';
  @override
  String get createChecksums => 'Dosya gönderirken sağlama toplamı (checksum) oluştur';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$tr extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ağ';
  @override
  String get needRestart => 'Değişiklikleri uygulamak için alımı yeniden başlatın';
  @override
  String get server => 'Dosya alımı';
  @override
  String get alias => 'Cihaz adı';
  @override
  String get deviceType => 'Cihaz türü';
  @override
  late final _Translations$settingsTab$network$deviceTypes$tr deviceTypes = _Translations$settingsTab$network$deviceTypes$tr._(_root);
  @override
  String get deviceModel => 'Cihaz modeli';
  @override
  String get port => 'Port';
  @override
  String get network => 'Ağ';
  @override
  late final _Translations$settingsTab$network$networkOptions$tr networkOptions = _Translations$settingsTab$network$networkOptions$tr._(_root);
  @override
  String get discoveryTimeout => 'Arama zaman aşımı (ms)';
  @override
  String get invalidTimeout => 'Milisaniye cinsinden pozitif bir tam sayı girin.';
  @override
  String get useSystemName => 'Sistem adını kullan';
  @override
  String get generateRandomAlias => 'Cihaz adı oluştur';
  @override
  String portWarning({required Object defaultPort}) =>
      'Özel bir port kullandığınız için diğer cihazlar sizi göremeyebilir. (varsayılan: ${defaultPort})';
  @override
  String get encryption => 'Şifreleme';
  @override
  String get multicastGroup => 'Multicast adresi';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Özel bir multicast adresi kullandığınız için diğer cihazlar sizi göremeyebilir. (varsayılan: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$tr extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Diğer';
  @override
  String get support => 'LocalSend’i destekle';
  @override
  String get donate => 'Bağış Yap';
  @override
  String get privacyPolicy => 'Gizlilik Politikası';
  @override
  String get termsOfUse => 'Kullanım Koşulları';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$tr extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'İşlem tamamlanamadı. İzinlerinizi veya güvenlik duvarı ayarlarını kontrol edin.';
  @override
  String confirm({required Object port}) =>
      'Bu kurallar, tüm ağ profillerinde ${port} bağlantı noktasından gelen TCP ve UDP bağlantılarına izin verir. Windows yönetici izni isteyecek.';
  @override
  String get preview => 'Güvenlik duvarı komutlarını incele';
  @override
  String get symptom => 'Gönderebiliyorum ama alamıyorum';
  @override
  String solution({required Object port}) =>
      'Güvenlik duvarının Kaze’ye ${port} bağlantı noktasından gelen TCP ve UDP bağlantılarına izin verdiğini kontrol edin.';
  @override
  String get openFirewall => 'Güvenlik duvarı ayarlarını aç';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$tr extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Cihaz bulunamıyor';
  @override
  String get solution =>
      'İki cihazı aynı yerel ağa bağlayın. Bağlantı noktasını, çok noktaya yayın adresini ve şifreleme ayarlarını karşılaştırın. Cihaz listesinden IP adresiyle de bağlanabilirsiniz.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$tr extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'İki cihaz da bağlanamıyor';
  @override
  String get solution =>
      'İki cihazda da alımın açık olduğundan emin olun. Bazı misafir ağları cihazları birbirinden yalıtır. Cihazların iletişim kurabildiği bir ağ deneyin.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$tr extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Dosyayı aç';
  @override
  String get showInFolder => 'Klasörde göster';
  @override
  String get info => 'Bilgiler';
  @override
  String get deleteFromHistory => 'Geçmişten sil';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$tr extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ad';
  @override
  String get version => 'Sürüm';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$tr extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantı ayrıntıları';
  @override
  String get copy => 'Adresi ve bağlantı noktasını kopyala';
  @override
  String get encrypted => 'Şifreli bağlantı';
  @override
  String get unencrypted => 'Şifresiz bağlantı';
  @override
  String get mixed => 'Bazı adreslerde şifreleme yok';
  @override
  String get unavailable => 'Yerel adres yok';
  @override
  String get you => 'Siz';
  @override
  String get outgoing => 'Bu cihazdan';
  @override
  String get incoming => 'Diğer cihazdan';
  @override
  String get unreachable => 'Hiçbir adrese bağlanılamadı';
  @override
  String get works => 'Çalışıyor';
  @override
  String get notTested => 'Test edilmedi';
  @override
  String get failed => 'Başarısız';
  @override
  String get notSeen => 'Görülmedi';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$tr extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantı geçmişi';
  @override
  String get empty => 'Henüz kaydedilmiş bağlantı yok.';
  @override
  String get refresh => 'Geçmişi yenile';
  @override
  String get copy => 'Bağlantı geçmişini kopyala';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} üzerinden ulaşıldı (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} üzerinden ulaşılamadı (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Bize ${protocol} üzerinden ulaştı (${host})';
  @override
  String multicastInbound({required Object host}) => 'Duyuru alındı (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$tr extends Translations$progressPage$total$en {
  _Translations$progressPage$total$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$tr title = _Translations$progressPage$total$title$tr._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Dosyalar: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Boyut: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Hız: ${speed}/sn';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$tr extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    m,
    other: '${m} dk',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
    h,
    other: '${h} sa',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$tr extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$tr v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$tr._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$tr extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seçime ekle';
  @override
  String get content => 'Ne eklemek istersiniz?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$tr extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dosyayı aç';
  @override
  String get content => 'Gelen dosyayı açmak istiyor musunuz?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$tr extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cihaza bağlan';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP Adresi';
  @override
  String get recentlyUsed => 'Son kullanılanlar: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$tr extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aktarım durdurulsun mu?';
  @override
  String get content => 'Aktarımı tamamlanmayan dosyaların yeniden gönderilmesi gerekir.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$tr extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dosya açılamıyor';
  @override
  String content({required Object file}) =>
      '“${file}” dosyasının taşınıp taşınmadığını, yeniden adlandırılıp adlandırılmadığını veya silinip silinmediğini kontrol edin.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$tr extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Şifreleme devre dışı';
  @override
  String get content => 'Şifreleme kapalıyken aktarımlar şifresiz HTTP üzerinden yapılır.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$tr extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$tr extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoriler';
  @override
  String get noFavorites => 'Henüz favori cihazınız yok.';
  @override
  String get addFavorite => 'Ekle';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$tr extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favorilerden çıkar';
  @override
  String content({required Object name}) => '“${name}” cihazı favorilerden çıkarılsın mı?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$tr extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Bu cihaz zaten favorilerde. Bilgilerini güncellemek için kaydedin.';
  @override
  String get titleAdd => 'Favorilere ekle';
  @override
  String get titleEdit => 'Favoriyi düzenle';
  @override
  String get name => 'Cihaz adı';
  @override
  String get auto => '(otomatik)';
  @override
  String get ip => 'IP Adresi';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => '1 ile 65535 arasında bir tam sayı girin.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$tr extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dosya bilgileri';
  @override
  String get fileName => 'Dosya adı:';
  @override
  String get path => 'Dosya yolu:';
  @override
  String get size => 'Boyut:';
  @override
  String get sender => 'Gönderen:';
  @override
  String get time => 'Zaman:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$tr extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dosyayı yeniden adlandır';
  @override
  String original({required Object original}) => 'Orijinali: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$tr extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geçmişi temizle';
  @override
  String get content => 'Tüm geçmişi temizlemek istediğinizden emin misiniz?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$tr extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Ayarlar açılamadı. Kaze izinlerini elle kontrol edin.';
  @override
  String get title => 'Yerel ağ erişimine izin ver';
  @override
  String get description => 'Yakındaki cihazları bulmak ve dosya aktarmak için sistem ayarlarından Kaze’ye yerel ağ erişimi verin.';
  @override
  String get gotoSettings => 'Ayarları aç';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$tr extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mesaj yazın';
  @override
  String get multiline => 'Çok satırlı';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$tr extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dosya seçilmedi';
  @override
  String get content => 'Lütfen en az bir dosya seçin.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$tr extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'İzin yok';
  @override
  String get content => 'Erişim reddedildi. Ayarlar’da Kaze’nin izinlerini kontrol edin.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$tr extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kullanılamıyor';
  @override
  String get content => 'Bu özellik yalnızca şu platformlarda kullanılabilir:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$tr extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR Kodu';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$tr extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Toplu adlandır';
  @override
  String get counter => 'Numaralar';
  @override
  String get prefix => 'Ad ön eki';
  @override
  String get padZero => 'Başa sıfır ekle';
  @override
  String get sortBeforeCount => 'Önce ada göre sırala';
  @override
  String get random => 'Rastgele';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$tr extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Bu ağdaki herkes önceden onay almadan size dosya gönderebilir.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$tr extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze favorilerinizdeki cihazlardan gelen dosyaları otomatik olarak kabul eder.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$tr extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'İndirme bağlantısını açan herkesin bu PIN’i girmesi gerekir.';
  @override
  String get receiveHint => 'Bu cihaza dosya göndermek için bu PIN gerekir.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN yanlış. Tekrar deneyin.';
  @override
  String get setTitle => 'PIN belirle';
  @override
  String get title => 'PIN\'i girin';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$tr extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gönderim modları';
  @override
  String get single => 'Tek cihaza gönderin. Aktarım bitince seçim temizlenir.';
  @override
  String get multiple => 'Başka cihazlara da göndermek için seçiminizi koruyun.';
  @override
  String get link => 'Aynı ağdaki kişiler seçili dosyaları tarayıcıdan indirebilsin diye bir bağlantı paylaşın.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$tr extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bağlantıyı büyüt';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$tr extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get dark => 'Koyu';
  @override
  String get light => 'Açık';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$tr extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Özel';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$tr extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get search => 'Dil ara';
  @override
  String get noResults => 'Eşleşen dil yok';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$tr extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobil cihaz';
  @override
  String get desktop => 'Bilgisayar';
  @override
  String get web => 'Tarayıcı';
  @override
  String get headless => 'Komut satırı';
  @override
  String get server => 'Sunucu';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$tr extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Tümü';
  @override
  String get filtered => 'Filtrelenmiş';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$tr extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Toplam ilerleme (${time})';
  @override
  String get finishedError => 'Hata ile sonuçlandı';
  @override
  String get canceledSender => 'Gönderici iptal etti';
  @override
  String get canceledReceiver => 'Alıcı iptal etti';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$tr extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$tr._(TranslationsTr root) : this._root = root, super.internal(root);

  final TranslationsTr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Şifreleme artık aktarımları yavaşlatmıyor. Daha önce kapattıysanız bu cihazda yeniden etkinleştirildi.',
    'Favorilerden gelen istekler artık otomatik olarak kabul ediliyor. Bu özellik varsayılan olarak açıktır; dilerseniz ayarlardan kapatabilirsiniz.',
    'Android\'de uygulama arka plandayken ya da ekran kapalıyken bile aktarımlar devam eder. iOS\'te ise uygulamanın ön planda kalması gerekir.',
  ];
}
