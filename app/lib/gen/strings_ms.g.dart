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
class TranslationsMs extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsMs({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ms,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ms>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsMs _root = this; // ignore: unused_field

  @override
  TranslationsMs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMs(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ms safety = _Translations$safety$ms._(_root);
  @override
  late final _Translations$failures$ms failures = _Translations$failures$ms._(_root);
  @override
  late final _Translations$general$ms general = _Translations$general$ms._(_root);
  @override
  late final _Translations$receiveTab$ms receiveTab = _Translations$receiveTab$ms._(_root);
  @override
  late final _Translations$favoriteDevices$ms favoriteDevices = _Translations$favoriteDevices$ms._(_root);
  @override
  late final _Translations$sendTab$ms sendTab = _Translations$sendTab$ms._(_root);
  @override
  late final _Translations$settingsTab$ms settingsTab = _Translations$settingsTab$ms._(_root);
  @override
  late final _Translations$troubleshootPage$ms troubleshootPage = _Translations$troubleshootPage$ms._(_root);
  @override
  late final _Translations$networkInterfacesPage$ms networkInterfacesPage = _Translations$networkInterfacesPage$ms._(_root);
  @override
  late final _Translations$receiveHistoryPage$ms receiveHistoryPage = _Translations$receiveHistoryPage$ms._(_root);
  @override
  late final _Translations$apkPickerPage$ms apkPickerPage = _Translations$apkPickerPage$ms._(_root);
  @override
  late final _Translations$deviceDetailsPage$ms deviceDetailsPage = _Translations$deviceDetailsPage$ms._(_root);
  @override
  late final _Translations$verifyPage$ms verifyPage = _Translations$verifyPage$ms._(_root);
  @override
  late final _Translations$receivePage$ms receivePage = _Translations$receivePage$ms._(_root);
  @override
  late final _Translations$receiveOptionsPage$ms receiveOptionsPage = _Translations$receiveOptionsPage$ms._(_root);
  @override
  late final _Translations$sendPage$ms sendPage = _Translations$sendPage$ms._(_root);
  @override
  late final _Translations$progressPage$ms progressPage = _Translations$progressPage$ms._(_root);
  @override
  late final _Translations$webSharePage$ms webSharePage = _Translations$webSharePage$ms._(_root);
  @override
  late final _Translations$webReceivePage$ms webReceivePage = _Translations$webReceivePage$ms._(_root);
  @override
  late final _Translations$aboutPage$ms aboutPage = _Translations$aboutPage$ms._(_root);
  @override
  late final _Translations$donationPage$ms donationPage = _Translations$donationPage$ms._(_root);
  @override
  late final _Translations$diagnostics$ms diagnostics = _Translations$diagnostics$ms._(_root);
  @override
  late final _Translations$changelogPage$ms changelogPage = _Translations$changelogPage$ms._(_root);
  @override
  late final _Translations$whatsNewPage$ms whatsNewPage = _Translations$whatsNewPage$ms._(_root);
  @override
  late final _Translations$aliasGenerator$ms aliasGenerator = _Translations$aliasGenerator$ms._(_root);
  @override
  late final _Translations$dialogs$ms dialogs = _Translations$dialogs$ms._(_root);
  @override
  late final _Translations$sanitization$ms sanitization = _Translations$sanitization$ms._(_root);
  @override
  late final _Translations$tray$ms tray = _Translations$tray$ms._(_root);
  @override
  late final _Translations$web$ms web = _Translations$web$ms._(_root);
  @override
  late final _Translations$assetPicker$ms assetPicker = _Translations$assetPicker$ms._(_root);
}

// Path: safety
class _Translations$safety$ms extends Translations$safety$en {
  _Translations$safety$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Peranti belum disahkan';
  @override
  String get review => 'Semak sumber sebelum menerima';
  @override
  String get manual => 'Buka melalui pengurus fail';
  @override
  String get manualHint => 'Kaze telah menyimpan fail ini dan tidak akan membukanya secara automatik. Semak nama dan sumber fail sebelum membukanya.';
}

// Path: failures
class _Translations$failures$ms extends Translations$failures$en {
  _Translations$failures$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Sejarah tidak dapat dikemas kini. Cuba lagi.';
  @override
  String get deviceName => 'Nama peranti tidak dapat diperoleh. Masukkan nama atau jana nama baharu.';
  @override
  String get setting => 'Tetapan ini tidak dapat disimpan. Cuba lagi.';
  @override
  String get pinLimit => 'Minta penerima menyemak PIN dan memulakan semula perkhidmatan penerimaan sebelum anda menghantar semula.';
  @override
  String get clipboardRead => 'Papan keratan tidak dapat dibaca. Salin item sekali lagi dan cuba semula.';
  @override
  String get clipboardWrite => 'Papan keratan tidak dapat dikemas kini';
  @override
  String get clipboardWriteHint => 'Item telah diterima dalam Kaze. Salin item daripada halaman pemindahan.';
  @override
  String get clipboardRevoked => 'Penyegerakan papan keratan dimatikan untuk peranti ini. Mulakan pemindahan baharu untuk menghantar seperti biasa.';
  @override
  String get clipboardMissing => 'Fail yang disalin tidak lagi tersedia. Salin semula fail tersebut.';
  @override
  String get unreachable => 'Tidak dapat menyambung ke peranti penerima';
  @override
  String get unreachableHint => 'Sambungkan kedua-dua peranti ke rangkaian yang sama. Buka Kaze pada peranti satu lagi dan hidupkan penerimaan.';
  @override
  String get address => 'Tidak dapat menyambung ke peranti ini';
  @override
  String get addressHint => 'Semak alamat dan port, kemudian pastikan peranti satu lagi sedia untuk menerima.';
  @override
  String get localAddress => 'Alamat ini milik peranti anda';
  @override
  String get localAddressHint => 'Masukkan alamat peranti yang ingin anda sambungkan.';
  @override
  String get identity => 'Identiti peranti tidak dapat disahkan';
  @override
  String get identityHint => 'Semak butiran peranti dengan pengguna satu lagi, kemudian pilih semula peranti tersebut.';
  @override
  String get timeout => 'Sambungan tamat masa';
  @override
  String get timeoutHint => 'Semak sambungan kedua-dua peranti dan cuba lagi.';
  @override
  String get interrupted => 'Pemindahan terputus';
  @override
  String get interruptedHint =>
      'Semak fail yang sudah diterima. Setelah sambungan pulih, penghantar boleh menghantar semula fail yang belum diterima.';
  @override
  String get busy => 'Pemindahan sebelumnya masih belum selesai';
  @override
  String get busyHint => 'Cuba lagi sebentar nanti.';
  @override
  String get expired => 'Permintaan telah tamat tempoh';
  @override
  String get expiredHint => 'Minta penghantar menghantar semula fail.';
  @override
  String get checksum => 'Pengesahan fail gagal';
  @override
  String get checksumHint => 'Data yang diterima tidak sepadan dengan fail asal. Cuba pindahkan semula.';
  @override
  String get storage => 'Ruang storan tidak mencukupi';
  @override
  String get storageHint => 'Kosongkan ruang atau pilih folder lain, kemudian minta penghantar menghantar semula fail yang belum diterima.';
  @override
  String get save => 'Fail tidak dapat disimpan';
  @override
  String get saveHint => 'Semak folder destinasi dan kebenaran menulis, kemudian minta penghantar mencuba lagi.';
  @override
  String get unreadable => 'Fail tidak dapat dibaca';
  @override
  String get unreadableHint => 'Pastikan fail masih di lokasi asal, kemudian pilih semula.';
  @override
  String get send => 'Penghantaran tidak selesai';
  @override
  String get sendHint => 'Semak fail yang dipilih dan peranti penerima, kemudian cuba lagi.';
  @override
  String get receive => 'Penerimaan tidak selesai';
  @override
  String get receiveHint => 'Semak folder destinasi dan rangkaian, kemudian minta penghantar mencuba lagi.';
  @override
  String get notSent => 'Tidak dihantar';
  @override
  String get notReceived => 'Tidak diterima';
  @override
  String get unconfirmed => 'Penerimaan tidak dapat disahkan';
  @override
  String get unconfirmedHint => 'Semak fail pada peranti penerima sebelum menghantarnya semula.';
  @override
  String get startup => 'Kaze tidak dapat dimulakan';
  @override
  String get startupHint => 'Tutup Kaze dan buka semula.';
  @override
  String get receiver => 'Penerimaan tidak dapat dimulakan. Semak tetapan rangkaian dan port, kemudian cuba lagi.';
  @override
  String get folder => 'Folder tidak dapat dibuka. Pastikan folder masih di lokasi asal.';
  @override
  String get gallery => 'Galeri tidak dapat dibuka. Buka aplikasi galeri untuk melihat item yang disimpan.';
  @override
  String get destination => 'Tidak dapat menyimpan ke folder ini. Pilih folder lain.';
  @override
  String get copy => 'Tidak dapat menyalin ke papan keratan. Cuba lagi.';
  @override
  String get openLink => 'Pautan tidak dapat dibuka. Semak alamat atau salin pautan ke dalam pelayar.';
  @override
  String get logs => 'Sejarah sambungan tidak dapat dimuatkan';
  @override
  String get refreshLogs => 'Gagal memuat semula. Rekod terdahulu masih dipaparkan.';
  @override
  String get shareLink => 'Semak rangkaian dan pastikan penerimaan dihidupkan, kemudian cuba lagi.';
  @override
  String get share => 'Item ini tidak dapat dikongsi. Pilih semula fail atau peranti.';
  @override
  String get favorite => 'Kegemaran tidak dapat dikemas kini. Cuba lagi.';
  @override
  String get nickname => 'Nama panggilan tidak dapat disimpan. Cuba lagi.';
  @override
  String get summary => 'Pemindahan tidak lengkap';
}

// Path: general
class _Translations$general$ms extends Translations$general$en {
  _Translations$general$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Terima';
  @override
  String get accepted => 'Diterima';
  @override
  String get add => 'Tambah';
  @override
  String get advanced => 'Lanjutan';
  @override
  String get cancel => 'Batal';
  @override
  String get close => 'Tutup';
  @override
  String get confirm => 'Sahkan';
  @override
  String get continueStr => 'Teruskan';
  @override
  String get copy => 'Salin';
  @override
  String get copiedToClipboard => 'Disalin ke papan keratan';
  @override
  String get decline => 'Tolak';
  @override
  String get done => 'Selesai';
  @override
  String get delete => 'Padam';
  @override
  String get edit => 'Sunting';
  @override
  String get error => 'Ralat';
  @override
  String get example => 'Contoh';
  @override
  String get files => 'Fail';
  @override
  String get finished => 'Selesai';
  @override
  String get hide => 'Sembunyi';
  @override
  String get off => 'Mati';
  @override
  String get offline => 'Luar talian';
  @override
  String get on => 'Hidup';
  @override
  String get online => 'Dalam talian';
  @override
  String get open => 'Buka';
  @override
  String get queue => 'Baris gilir';
  @override
  String get quickSave => 'Simpan secara automatik';
  @override
  String get quickSaveFromFavorites => 'Simpan secara automatik daripada peranti kegemaran';
  @override
  String get renamed => 'Dinamakan semula';
  @override
  String get reset => 'Buat asal perubahan';
  @override
  String get restart => 'Mula semula';
  @override
  String get settings => 'Tetapan';
  @override
  String get skipped => 'Dilangkau';
  @override
  String get start => 'Mula';
  @override
  String get stop => 'Henti';
  @override
  String get save => 'Simpan';
  @override
  String get unchanged => 'Tidak berubah';
  @override
  String get unknown => 'Tidak diketahui';
  @override
  String get noItemInClipboard => 'Tiada item dalam papan keratan.';
}

// Path: receiveTab
class _Translations$receiveTab$ms extends Translations$receiveTab$en {
  _Translations$receiveTab$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Terima';
  @override
  late final _Translations$receiveTab$infoBox$ms infoBox = _Translations$receiveTab$infoBox$ms._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ms quickSave = _Translations$receiveTab$quickSave$ms._(_root);
  @override
  String get link => 'Terima melalui pautan';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ms extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Kegemaran';
  @override
  String get other => 'Peranti lain';
  @override
  String get missing => 'Tidak ditemui';
  @override
  String offlineGroup({required Object n}) => 'Kegemaran tidak tersedia (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Gagal menyambung ke ${n} peranti';
  @override
  String get reconnect => 'Sambung semula';
  @override
  String get refresh => 'Cari semula peranti kegemaran yang tidak tersedia';
  @override
  String get remembered => 'Peranti akan dipilih semula apabila sambungan pulih';
  @override
  String get connect => 'Sambung';
  @override
  String get save => 'Tambah juga ke kegemaran';
  @override
  String get update => 'Kemas kini dan pilih';
  @override
  String get removeFavorite => 'Alih keluar daripada kegemaran';
  @override
  String get ipRequired => 'Masukkan alamat IP.';
  @override
  String get sticky => 'Apabila menyambung semula, Kaze memastikan peranti itu masih sama walaupun anda menukar alamatnya.';
  @override
  String get fullAddress => 'Masukkan alamat IP penuh';
  @override
  String get shortAddress => 'Gunakan oktet terakhir sahaja';
  @override
  String get editAddress => 'Sunting alamat';
  @override
  String get saveAndSelect => 'Simpan dan pilih';
  @override
  String get check => 'Semak peranti';
  @override
  String get checkHint => 'Semak nama dan alamat peranti sebelum menambahkannya ke kegemaran.';
  @override
  String get updateHint => 'Peranti ini sudah ada dalam kegemaran. Nama panggilannya kekal apabila alamat dikemas kini.';
}

// Path: sendTab
class _Translations$sendTab$ms extends Translations$sendTab$en {
  _Translations$sendTab$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Ruang tidak mencukupi untuk menambah item ini. Kosongkan ruang pada peranti ini dan cuba lagi.';
  @override
  String get readFailed => 'Item yang dipilih tidak dapat dibaca. Pastikan item masih tersedia dan pilih semula.';
  @override
  String get mediaFailed => 'Galeri foto tidak dapat dibuka. Cuba lagi atau pilih fail.';
  @override
  late final _Translations$sendTab$mobile$ms mobile = _Translations$sendTab$mobile$ms._(_root);
  @override
  String get ready => 'Sedia untuk menerima';
  @override
  String get startingReceiver => 'Memulakan penerimaan';
  @override
  String get replaceContent => 'Ganti pilihan';
  @override
  String get dropToReplace => 'Lepaskan untuk menggantikan pilihan semasa';
  @override
  String get noDevices => 'Tiada peranti berdekatan';
  @override
  String get chooseDevice => 'Pilih peranti';
  @override
  String get connectByIp => 'Sambung melalui IP';
  @override
  String get preparingShare => 'Menyediakan item yang dikongsi';
  @override
  String get connecting => 'Menyambung ke peranti';
  @override
  String get scanning => 'Mencari peranti berdekatan…';
  @override
  String get discoveryHint => 'Buka Kaze pada kedua-dua peranti dan sambungkan ke rangkaian yang sama.';
  @override
  String sendTo({required Object device}) => 'Hantar kepada ${device}';
  @override
  String get ipSuffix => 'Oktet terakhir IP';
  @override
  String get dropHere => 'Lepaskan fail atau folder di sini';
  @override
  String get selectFiles => 'Pilih fail';
  @override
  String get receiveHere => 'Terima kumpulan fail seterusnya di sini';
  @override
  String get currentBatch => 'Terakhir diterima';
  @override
  String get nextBatch => 'Kumpulan fail seterusnya akan disimpan di';
  @override
  String get restoreFolder => 'Gunakan folder lalai';
  @override
  String get invalidFolder => 'Pilih satu folder sedia ada untuk pemindahan seterusnya.';
  @override
  String get shareFailed => 'Sesetengah fail yang dikongsi tidak dapat dibuka. Pilih semula dalam Kaze.';
  @override
  String get pickerFailed => 'Pemilih fail sistem tidak dapat dibuka. Cuba kongsi fail ke Kaze melalui pengurus fail.';
  @override
  String get unreadableSelection => 'Sesetengah fail yang dipilih tidak dapat dibaca. Pilih semula.';
  @override
  String get cameraFailed => 'Tidak dapat mengambil foto. Cuba lagi atau pilih foto daripada album.';
  @override
  String get transfers => 'Senarai pemindahan';
  @override
  String get chooseContent => 'Pilih perkara yang ingin dihantar';
  @override
  String get transfer => 'Pemindahan';
  @override
  String get attribution => 'Kaze dibangunkan berasaskan LocalSend dan diselenggara secara bebas oleh Cedarflake.';
  @override
  String get title => 'Hantar';
  @override
  late final _Translations$sendTab$selection$ms selection = _Translations$sendTab$selection$ms._(_root);
  @override
  late final _Translations$sendTab$picker$ms picker = _Translations$sendTab$picker$ms._(_root);
  @override
  String get shareIntentInfo => 'Anda juga boleh menggunakan ciri "Kongsi" peranti mudah alih anda untuk memilih fail dengan lebih mudah.';
  @override
  String get nearbyDevices => 'Peranti berdekatan';
  @override
  String get thisDevice => 'Peranti ini';
  @override
  String get scan => 'Cari peranti';
  @override
  String get manualSending => 'Penghantaran manual';
  @override
  String get sendMode => 'Mod penghantaran';
  @override
  late final _Translations$sendTab$sendModes$ms sendModes = _Translations$sendTab$sendModes$ms._(_root);
  @override
  String get sendModeHelp => 'Penerangan';
  @override
  String get help => 'Pastikan kedua-dua peranti disambungkan ke rangkaian yang sama.';
  @override
  String get placeItems => 'Lepaskan item untuk dikongsi.';
}

// Path: settingsTab
class _Translations$settingsTab$ms extends Translations$settingsTab$en {
  _Translations$settingsTab$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tetapan';
  @override
  late final _Translations$settingsTab$general$ms general = _Translations$settingsTab$general$ms._(_root);
  @override
  late final _Translations$settingsTab$receive$ms receive = _Translations$settingsTab$receive$ms._(_root);
  @override
  late final _Translations$settingsTab$send$ms send = _Translations$settingsTab$send$ms._(_root);
  @override
  late final _Translations$settingsTab$network$ms network = _Translations$settingsTab$network$ms._(_root);
  @override
  late final _Translations$settingsTab$other$ms other = _Translations$settingsTab$other$ms._(_root);
  @override
  String get advancedSettings => 'Tetapan lanjutan';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ms extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Penyelesaian masalah';
  @override
  String get subTitle => 'Bandingkan tetapan ini pada kedua-dua peranti.';
  @override
  String get solution => 'Penyelesaian:';
  @override
  String get fixButton => 'Benarkan sambungan masuk';
  @override
  late final _Translations$troubleshootPage$firewall$ms firewall = _Translations$troubleshootPage$firewall$ms._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ms noDiscovery = _Translations$troubleshootPage$noDiscovery$ms._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ms noConnection = _Translations$troubleshootPage$noConnection$ms._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ms extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Antara Muka Rangkaian';
  @override
  String get info =>
      'Secara lalai, Kaze menggunakan semua rangkaian yang tersedia. Pilih rangkaian yang hendak dikecualikan, kemudian mulakan semula penerima untuk menggunakan perubahan.';
  @override
  String get preview => 'Pratonton';
  @override
  String get whitelist => 'Senarai Putih';
  @override
  String get blacklist => 'Senarai Hitam';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ms extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Sebahagian selesai';
  @override
  String get timedOut => 'Tamat masa';
  @override
  String get declined => 'Ditolak';
  @override
  String get withdrawn => 'Ditarik balik';
  @override
  String get canceled => 'Dibatalkan';
  @override
  String get failed => 'Gagal';
  @override
  String get clipboardFile => 'Fail papan keratan';
  @override
  String get clipboardExpired => 'Fail papan keratan telah tamat tempoh';
  @override
  String get earlier => 'Rekod terdahulu';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    n,
    one: '1 item',
    other: '${n} item',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    n,
    one: '1 pemindahan',
    other: '${n} pemindahan',
  );
  @override
  String get title => 'Sejarah';
  @override
  String get openFolder => 'Buka folder';
  @override
  String get deleteHistory => 'Padam sejarah';
  @override
  String get empty => 'Belum ada pemindahan';
  @override
  String get hint => 'Fail dan mesej yang dihantar atau diterima akan dipaparkan di sini.';
  @override
  String get disabledHint => 'Hidupkan “Simpan ke sejarah” dalam Tetapan untuk merekodkan pemindahan baharu.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ms entryActions = _Translations$receiveHistoryPage$entryActions$ms._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ms extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikasi (APK)';
  @override
  String get excludeSystemApps => 'Kecualikan aplikasi sistem';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Kecualikan aplikasi yang tidak boleh dilancarkan';
  @override
  String get filters => 'Tapis aplikasi';
  @override
  String get noResults => 'Tiada aplikasi yang sepadan';
  @override
  String get loadFailed => 'Senarai aplikasi tidak dapat dimuatkan';
  @override
  String apps({required Object n}) => '${n} aplikasi';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ms extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Segerakkan papan keratan';
  @override
  String get clipboardSyncHint =>
      'Apabila penyegerakan dihidupkan pada kedua-dua peranti, penghantaran daripada “Papan keratan” akan menggantikan kandungan papan keratan peranti satu lagi. Fail disimpan dalam Kaze selama 24 jam.';
  @override
  String get clipboardNotSaved => 'Tetapan tidak dapat disimpan. Penyegerakan kekal dimatikan.';
  @override
  String get clipboardRevokePending => 'Penyegerakan dimatikan buat sementara waktu. Cuba simpan semula sebelum memulakan semula Kaze.';
  @override
  String get clipboardUnavailable => 'Memerlukan sambungan yang disulitkan dan disahkan.';
  @override
  String get title => 'Butiran peranti';
  @override
  String get nickname => 'Nama panggilan';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Hanya dipaparkan pada peranti ini. Biarkan kosong untuk menggunakan nama peranti.';
  @override
  String get favorite => 'Kegemaran';
  @override
  String get verify => 'Sahkan identiti peranti';
  @override
  String get verifyHint => 'Pastikan ikon atau cap jari sepadan pada kedua-dua peranti.';
  @override
  late final _Translations$deviceDetailsPage$info$ms info = _Translations$deviceDetailsPage$info$ms._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ms channels = _Translations$deviceDetailsPage$channels$ms._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ms logs = _Translations$deviceDetailsPage$logs$ms._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ms extends Translations$verifyPage$en {
  _Translations$verifyPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sahkan';
  @override
  String get icons => 'Ikon';
  @override
  String get text => 'Teks';
  @override
  String get question => 'Adakah ia kelihatan sama pada peranti yang satu lagi?';
}

// Path: receivePage
class _Translations$receivePage$ms extends Translations$receivePage$en {
  _Translations$receivePage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Penerimaan tidak dapat disahkan. Mulakan semula penerima fail dan minta penghantar mencuba lagi.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    n,
    one: 'ingin menghantar fail kepada anda',
    other: 'ingin menghantar ${n} fail kepada anda',
  );
  @override
  String get subTitleMessage => 'menghantar mesej kepada anda:';
  @override
  String get subTitleLink => 'menghantar pautan kepada anda:';
  @override
  String get canceled => 'Penghantar telah membatalkan permintaan.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ms extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Langkau';
  @override
  String selected({required Object selected, required Object total}) => '${selected} daripada ${total} dipilih';
  @override
  String get title => 'Pilihan penerimaan';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Folder aplikasi';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Dimatikan secara automatik kerana terdapat folder.';
}

// Path: sendPage
class _Translations$sendPage$ms extends Translations$sendPage$en {
  _Translations$sendPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Mengira checksum (${curr} / ${n})';
  @override
  String get waiting => 'Menunggu penerima';
  @override
  String get rejected => 'Penerima telah menolak permintaan.';
  @override
  String get tooManyAttempts => 'Terlalu banyak percubaan PIN';
  @override
  String get busy => 'Penerima sibuk dengan permintaan lain.';
}

// Path: progressPage
class _Translations$progressPage$ms extends Translations$progressPage$en {
  _Translations$progressPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Fail diterima';
  @override
  String get sent => 'Fail dihantar';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    n,
    one: '1 fail',
    other: '${n} fail',
  );
  @override
  String get retry => 'Cuba lagi';
  @override
  String get titleSending => 'Menghantar fail';
  @override
  String get titleReceiving => 'Menerima fail';
  @override
  String get savedToGallery => 'Disimpan dalam Foto';
  @override
  late final _Translations$progressPage$total$ms total = _Translations$progressPage$total$ms._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ms remainingTime = _Translations$progressPage$remainingTime$ms._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ms extends Translations$webSharePage$en {
  _Translations$webSharePage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kongsi melalui pautan';
  @override
  String get loading => 'Menyediakan pautan muat turun';
  @override
  String get stopping => 'Menghentikan perkongsian pautan';
  @override
  String get error => 'Pautan muat turun tidak dapat disediakan';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    n,
    one: 'Buka pautan ini dalam pelayar anda:',
    other: 'Buka salah satu daripada pautan ini dalam pelayar anda:',
  );
  @override
  String get requests => 'Permintaan';
  @override
  String get noRequests => 'Tiada permintaan lagi.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Terima permintaan secara automatik';
  @override
  String get requirePin => 'Memerlukan PIN';
  @override
  String pinHint({required Object pin}) => 'PIN ialah "${pin}"';
  @override
  String get encryptionHint => 'Kaze menggunakan sijil yang ditandatangani sendiri. Pelayar mungkin meminta pengesahan anda.';
  @override
  String pendingRequests({required Object n}) => 'Permintaan menunggu: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ms extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Terima melalui pautan';
}

// Path: aboutPage
class _Translations$aboutPage$ms extends Translations$aboutPage$en {
  _Translations$aboutPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tentang Kaze';
  @override
  List<String> get description => [
    'Kaze menghantar fail, folder dan teks antara peranti pada rangkaian tempatan yang sama. Anda tidak memerlukan akaun atau sambungan internet.',
  ];
  @override
  String get author => 'Pengarang';
  @override
  String get contributors => 'Penyumbang';
  @override
  String get packagers => 'Penyedia pakej';
  @override
  String get translators => 'Penterjemah';
  @override
  String get licenses => 'Lesen sumber terbuka';
  @override
  String get diagnostics => 'Diagnostik';
  @override
  String get project => 'Kaze di GitHub';
  @override
  String get credits => 'Penghargaan kepada LocalSend';
}

// Path: donationPage
class _Translations$donationPage$ms extends Translations$donationPage$en {
  _Translations$donationPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Derma';
  @override
  String get info =>
      'LocalSend adalah percuma, sumber terbuka dan tanpa iklan. Jika anda menyukai aplikasi ini, anda boleh menyokong pembangunannya dengan derma.';
  @override
  String donate({required Object amount}) => 'Derma ${amount}';
  @override
  String get thanks => 'Terima kasih banyak!';
  @override
  String get restore => 'Pulihkan pembelian';
}

// Path: diagnostics
class _Translations$diagnostics$ms extends Translations$diagnostics$en {
  _Translations$diagnostics$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Mod nyahpepijat';
  @override
  String get portableMode => 'Mod mudah alih';
  @override
  String get executable => 'Laluan fail boleh laku';
  @override
  String get workingDirectory => 'Direktori kerja';
  @override
  String get settingsPath => 'Fail tetapan';
  @override
  String get arguments => 'Argumen permulaan';
  @override
  String get discovery => 'Penemuan peranti';
  @override
  String get httpLogs => 'Log HTTP';
  @override
  String get copyLogs => 'Salin semua log';
  @override
  String get clearLogs => 'Kosongkan log';
  @override
  String get clearSettings => 'Kosongkan tetapan';
  @override
  String get clearWarning => 'Tetapan, peranti kegemaran, sejarah dan identiti peranti anda akan dipadamkan. Mulakan semula Kaze selepas itu.';
  @override
  String get resetIdentity => 'Tetapkan semula identiti peranti';
  @override
  String get resetWarning => 'Kaze akan mencipta identiti baharu untuk peranti ini. Peranti lain perlu mengesahkannya semula.';
  @override
  String get fingerprint => 'Cap jari sijil (SHA-256)';
  @override
  String get certificate => 'Sijil';
  @override
  String get publicKey => 'Kunci awam';
}

// Path: changelogPage
class _Translations$changelogPage$ms extends Translations$changelogPage$en {
  _Translations$changelogPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Log perubahan tidak dapat dimuatkan.';
  @override
  String get translation => 'Terjemahan';
  @override
  String get mobile => 'Mudah alih';
  @override
  String get desktop => 'Desktop';
  @override
  String get breaking => 'Perubahan yang tidak serasi dengan versi terdahulu';
  @override
  String get other => 'Perubahan lain';
  @override
  String get fixes => 'Pembetulan pepijat';
  @override
  String get performance => 'Prestasi';
  @override
  String get security => 'Keselamatan';
  @override
  String get features => 'Ciri baharu';
  @override
  String get title => 'Log perubahan';
  @override
  String get preview => 'Pratonton Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Pilih folder dalam File Explorer untuk menerima kumpulan fail seterusnya.',
      'Kongsi daripada aplikasi Android atau pilih fail dalam Kaze, kemudian hantar ke beberapa peranti.',
      'Kaze mengekalkan masa pengubahsuaian asal jika lokasi sumber dan destinasi menyokongnya.',
    ],
    '0.1.0-beta.1': [
      'Peranti kegemaran masih dipaparkan walaupun di luar talian. Fail hanya dihantar kepada peranti terpilih yang berada dalam talian.',
      'Apabila menyambung melalui alamat IP, pilih bintang untuk menyemak peranti dan menambahkannya pada kegemaran.',
      'Pada telefon atau tablet, ketik anak panah di sebelah penerima untuk menukar peranti tanpa kehilangan pilihan fail.',
      'Jika sesetengah fail yang dikongsi tidak dapat dibuka, Kaze akan memaklumkan anda. Fail lain masih sedia untuk dihantar.',
    ],
    '0.1.0-alpha.8': [
      'Pada telefon, ketik ikon peranti di bahagian atas untuk melihat butiran rangkaian atau menghidupkan dan mematikan penerimaan.',
      'Pada setiap peranti, buka butiran peranti satu lagi dan hidupkan “Segerakkan papan keratan”. Hantar teks atau fail yang disokong daripada “Papan keratan”, kemudian tampalkan pada peranti satu lagi. Menyalin sahaja tidak akan menghantar apa-apa.',
      'Pada Windows, gunakan menu penerima untuk menyemak atau membatalkan pilihan folder bagi kumpulan fail seterusnya. Folder lalai anda kekal sama.',
      'Buka pemindahan dalam Sejarah untuk melihat fail yang telah diterima, walaupun pemindahan dibatalkan atau hanya sebahagian fail diterima.',
      'Jika pemindahan gagal, Kaze kini menerangkan perkara yang berlaku dan tindakan yang boleh anda ambil.',
      'Muat turun Kaze CLI kendiri untuk Windows, macOS atau Linux bagi menghantar fail, folder dan teks melalui terminal.',
    ],
    '0.1.0-alpha.7': [
      'Pada tablet dengan satu anak tetingkap, pilih fail dan media di atas senarai peranti. Peranti berdekatan muncul di bawah kawalan apabila berada dalam talian.',
      'Dalam paparan dua anak tetingkap, ketik baris peranti untuk memilihnya. Gunakan bintang untuk mengurus kegemaran dan butang maklumat untuk melihat butiran.',
      'Pada tablet dengan dua anak tetingkap, ketik “Hantar” sebelum memilih peranti untuk membuka panel penerima. Pilih satu atau beberapa peranti, atau tutup panel untuk mengekalkan draf anda.',
      'Pilihan fail dan penerima kekal apabila anda memutar tablet, walaupun Kegemaran dibuka.',
    ],
    '0.1.0-alpha.6': [
      'Klik “Hantar” pada komputer untuk memilih satu atau beberapa peranti. Jika peranti sudah dipilih, pemindahan terus bermula. Kaze mengingati pilihan anda untuk kumpulan fail seterusnya.',
      'Klik baris peranti pada komputer untuk memilihnya. Gunakan butang bintang dan maklumat untuk mengurus kegemaran atau melihat butiran tanpa mengubah pilihan.',
      'Halaman butiran peranti, sejarah dan tetapan kini menggunakan peralihan yang sama dan mengikut tetapan pengurangan gerakan.',
      'Pantau kemajuan setiap fail semasa pemindahan. Item yang belum dihantar kekal dipilih apabila anda menutup paparan hasil.',
      'Buka pemindahan dalam Sejarah untuk melihat failnya. Rekod lama tanpa nombor kumpulan dipaparkan secara berasingan.',
      'Pada Android, simpan fail yang diterima dalam folder Muat turun sistem. Foto yang dikongsi daripada galeri mengekalkan masa pengubahsuaian asal jika tersedia.',
      'Gunakan pautan perkongsian untuk memuat turun fail pilihan atau semua fail dalam kumpulan sebagai satu fail ZIP.',
      'Pilih APK Android yang sepadan dengan peranti anda untuk mengurangkan saiz muat turun kemas kini.',
    ],
    '0.1.0-alpha.5': [
      'Cari ikon tupai belang pada komputer dan telefon anda.',
      'Cuba palet warna berangan dalam mod cerah atau gelap. Pilih Kaze di Tetapan → Warna untuk beralih daripada warna sistem atau tersuai.',
      'Pada Android, tupai belang turut muncul pada ikon bertema, Tetapan Pantas dan pemberitahuan pemindahan.',
      'Pada macOS, ikon Dock memadamkan status terdahulu apabila anda menutup hasil pemindahan atau memulakan pemindahan baharu.',
    ],
    '0.1.0-alpha.4': [
      'Dalam mod landskap pada telefon, fail dan peranti berdekatan dipaparkan bersebelahan. Butang hantar kekal kelihatan semasa anda menatal senarai fail.',
      'Putar tablet atau ubah saiz paparan terpisah tanpa kehilangan pilihan fail dan peranti. Tetingkap lebar memaparkan dua anak tetingkap.',
      'Tatal foto yang dikongsi daripada Android sambil pratonton kecil dimuatkan di latar belakang.',
      'Apabila panel perkongsian ditutup, peranti lain atau skrin kosong Kaze tidak lagi muncul seketika.',
      'Nama fail yang panjang kekal pada satu baris semasa anda menyemak fail masuk.',
    ],
    '0.1.0-alpha.3': [
      'Pantau kemajuan pada halaman pemindahan dan buka folder destinasi daripada baris peranti.',
      'Semak fail, mesej dan pautan masuk pada halaman pemindahan. Anda akan kembali kepada pilihan terdahulu apabila selesai.',
      'Apabila berkongsi daripada aplikasi Android lain, aplikasi asal kekal kelihatan di belakang panel Kaze.',
      'Cari Kaze dalam menu “Hantar kepada” di File Explorer.',
    ],
    '0.1.0-alpha.2': [
      'Peranti berdekatan dan fail pilihan kekal bersebelahan apabila anda mengubah saiz, memaksimumkan atau memulihkan tetingkap komputer.',
      'Hidupkan “Ingat saiz dan kedudukan tetingkap” dalam Tetapan untuk membuka semula Kaze pada saiz tetingkap biasa yang terakhir.',
    ],
    '0.1.0-alpha.1': [
      'Hantar fail daripada komputer atau pilih folder untuk kumpulan fail masuk seterusnya.',
      'Kongsi daripada aplikasi pada telefon, semak pilihan anda, kemudian pilih satu atau beberapa peranti.',
      'Kaze mengekalkan masa pengubahsuaian asal jika lokasi sumber dan destinasi menyokongnya.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ms extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Apa yang baharu dalam ${version}';
  @override
  late final _Translations$whatsNewPage$changes$ms changes = _Translations$whatsNewPage$changes$ms._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ms extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Comel',
    'Cantik',
    'Besar',
    'Terang',
    'Bersih',
    'Bijak',
    'Keren',
    'Menarik',
    'Licik',
    'Bersemangat',
    'Cekap',
    'Hebat',
    'Pantas',
    'Baik',
    'Segar',
    'Bagus',
    'Menakjubkan',
    'Hebat',
    'Tampan',
    'Panas',
    'Baik hati',
    'Misteri',
    'Kemas',
    'Sabar',
    'Cantik',
    'Berkuasa',
    'Kaya',
    'Rahsia',
    'Pintar',
    'Kukuh',
    'Istimewa',
    'Strategik',
    'Kuat',
    'Kemas',
    'Bijaksana',
  ];
  @override
  List<String> get fruits => [
    'Epal',
    'Avokado',
    'Pisang',
    'Blackberi',
    'Bluberi',
    'Brokoli',
    'Lobak merah',
    'Ceri',
    'Kelapa',
    'Anggur',
    'Lemon',
    'Salad',
    'Mangga',
    'Tembikai',
    'Cendawan',
    'Bawang',
    'Oren',
    'Betik',
    'Pic',
    'Pir',
    'Nanas',
    'Kentang',
    'Labu',
    'Rasberi',
    'Strawberi',
    'Tomato',
  ];

  /// Dalam bahasa Melayu, kata sifat biasanya diletakkan selepas kata nama.
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} yang ${adjective}';
}

// Path: dialogs
class _Translations$dialogs$ms extends Translations$dialogs$en {
  _Translations$dialogs$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ms addFile = _Translations$dialogs$addFile$ms._(_root);
  @override
  late final _Translations$dialogs$openFile$ms openFile = _Translations$dialogs$openFile$ms._(_root);
  @override
  late final _Translations$dialogs$addressInput$ms addressInput = _Translations$dialogs$addressInput$ms._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ms cancelSession = _Translations$dialogs$cancelSession$ms._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ms cannotOpenFile = _Translations$dialogs$cannotOpenFile$ms._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ms encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ms._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ms errorDialog = _Translations$dialogs$errorDialog$ms._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ms favoriteDialog = _Translations$dialogs$favoriteDialog$ms._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ms favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ms._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ms favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ms._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ms fileInfo = _Translations$dialogs$fileInfo$ms._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ms fileNameInput = _Translations$dialogs$fileNameInput$ms._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ms historyClearDialog = _Translations$dialogs$historyClearDialog$ms._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ms localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ms._(_root);
  @override
  late final _Translations$dialogs$messageInput$ms messageInput = _Translations$dialogs$messageInput$ms._(_root);
  @override
  late final _Translations$dialogs$noFiles$ms noFiles = _Translations$dialogs$noFiles$ms._(_root);
  @override
  late final _Translations$dialogs$noPermission$ms noPermission = _Translations$dialogs$noPermission$ms._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ms notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ms._(_root);
  @override
  late final _Translations$dialogs$qr$ms qr = _Translations$dialogs$qr$ms._(_root);
  @override
  late final _Translations$dialogs$quickActions$ms quickActions = _Translations$dialogs$quickActions$ms._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ms quickSaveNotice = _Translations$dialogs$quickSaveNotice$ms._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ms quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ms._(_root);
  @override
  late final _Translations$dialogs$pin$ms pin = _Translations$dialogs$pin$ms._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ms sendModeHelp = _Translations$dialogs$sendModeHelp$ms._(_root);
  @override
  late final _Translations$dialogs$zoom$ms zoom = _Translations$dialogs$zoom$ms._(_root);
}

// Path: sanitization
class _Translations$sanitization$ms extends Translations$sanitization$en {
  _Translations$sanitization$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Nama fail tidak boleh kosong';
  @override
  String get invalid => 'Nama fail mengandungi aksara yang tidak sah';
}

// Path: tray
class _Translations$tray$ms extends Translations$tray$en {
  _Translations$tray$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Keluar daripada Kaze';
  @override
  String get closeWindows => 'Keluar';
}

// Path: web
class _Translations$web$ms extends Translations$web$en {
  _Translations$web$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Masukkan PIN';
  @override
  String get invalidPin => 'PIN Tidak Sah';
  @override
  String get tooManyAttempts => 'Terlalu banyak percubaan';
  @override
  String get rejected => 'Ditolak';
  @override
  String get files => 'Fail';
  @override
  String get fileName => 'Nama fail';
  @override
  String get size => 'Saiz';
}

// Path: assetPicker
class _Translations$assetPicker$ms extends Translations$assetPicker$en {
  _Translations$assetPicker$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Sahkan';
  @override
  String get cancel => 'Batal';
  @override
  String get edit => 'Sunting';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Gagal dimuat';
  @override
  String get original => 'Asal';
  @override
  String get preview => 'Pratonton';
  @override
  String get select => 'Pilih';
  @override
  String get emptyList => 'Senarai kosong';
  @override
  String get unSupportedAssetType => 'Jenis fail tidak disokong.';
  @override
  String get unableToAccessAll => 'Tidak dapat mengakses semua fail pada peranti';
  @override
  String get viewingLimitedAssetsTip => 'Hanya lihat fail dan album yang boleh diakses oleh aplikasi.';
  @override
  String get changeAccessibleLimitedAssets => 'Klik untuk mengemas kini fail yang boleh diakses';
  @override
  String get accessAllTip =>
      'Aplikasi hanya dapat mengakses beberapa fail pada peranti. Pergi ke tetapan sistem dan benarkan aplikasi mengakses semua media pada peranti.';
  @override
  String get goToSystemSettings => 'Pergi ke tetapan sistem';
  @override
  String get accessLimitedAssets => 'Teruskan dengan akses terhad';
  @override
  String get accessiblePathName => 'Fail yang boleh diakses';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Imej';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Media lain';
  @override
  String get sActionPlayHint => 'main';
  @override
  String get sActionPreviewHint => 'pratonton';
  @override
  String get sActionSelectHint => 'pilih';
  @override
  String get sActionSwitchPathLabel => 'tukar laluan';
  @override
  String get sActionUseCameraHint => 'guna kamera';
  @override
  String get sNameDurationLabel => 'tempoh';
  @override
  String get sUnitAssetCountLabel => 'kiraan';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ms extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Nama peranti:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ms extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Tanya setiap kali';
  @override
  String get favorites => 'Peranti kegemaran sahaja';
  @override
  String get on => 'Semua peranti';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ms extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Pilih kandungan';
  @override
  String get contentHint => 'Fail, folder, foto atau teks';
  @override
  String get receiverOff => 'Penerimaan dimatikan';
  @override
  String get stoppingReceiver => 'Menghentikan penerimaan';
  @override
  String get receiverInUse => 'Anda boleh mengubah tetapan ini setelah pemindahan dan perkongsian selesai.';
  @override
  String get receiverChanged => 'Status penerimaan telah berubah. Semak dan cuba lagi.';
  @override
  String get receiverStopFailed => 'Tidak dapat memastikan sama ada penerimaan telah dihentikan.';
  @override
  String selected({required Object n}) => '${n} dipilih';
  @override
  String get clear => 'Kosongkan';
  @override
  String get cleared => 'Pilihan dikosongkan';
  @override
  String get undo => 'Buat asal';
  @override
  String get newDevice => 'Tambah peranti';
  @override
  String get to => 'Hantar kepada';
  @override
  String several({required Object n}) => 'Hantar kepada ${n} peranti';
  @override
  String get link => 'Pautan';
  @override
  String get browse => 'Semak imbas fail';
  @override
  String get browseHint => 'Pilih beberapa fail menggunakan pemilih fail sistem';
  @override
  String get folder => 'Pilih folder';
  @override
  String get folderHint => 'Sertakan fail dalam subfolder';
  @override
  String get emptyFolder => 'Tiada fail untuk dihantar dalam folder ini.';
  @override
  String get receive => 'Terima fail?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ms extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Sedia untuk dihantar';
  @override
  String get empty => 'Belum ada pilihan';
  @override
  String pasteHint({required Object shortcut}) => 'Tekan ${shortcut} untuk menampal fail, imej atau teks';
  @override
  String get remove => 'Keluarkan daripada pilihan';
  @override
  String get clear => 'Kosongkan pilihan';
  @override
  String get title => 'Pilihan';
  @override
  String files({required Object files}) => '${files} fail dipilih';
  @override
  String size({required Object size}) => 'Saiz: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ms extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Album';
  @override
  String get images => 'Imej';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Video';
  @override
  String get otherFiles => 'Fail lain';
  @override
  String get file => 'Fail';
  @override
  String get folder => 'Folder';
  @override
  String get media => 'Media';
  @override
  String get text => 'Teks';
  @override
  String get app => 'Aplikasi';
  @override
  String get clipboard => 'Papan keratan';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ms extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Satu penerima';
  @override
  String get multiple => 'Beberapa penerima';
  @override
  String get link => 'Kongsi melalui pautan';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ms extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Umum';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ms brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ms._(
    _root,
  );
  @override
  String get color => 'Warna';
  @override
  late final _Translations$settingsTab$general$colorOptions$ms colorOptions = _Translations$settingsTab$general$colorOptions$ms._(_root);
  @override
  String get language => 'Bahasa';
  @override
  late final _Translations$settingsTab$general$languageOptions$ms languageOptions = _Translations$settingsTab$general$languageOptions$ms._(_root);
  @override
  String get saveWindowPlacement => 'Simpan kedudukan tetingkap selepas keluar';
  @override
  String get saveWindowPlacementWindows => 'Ingat saiz dan kedudukan tetingkap';
  @override
  String get alwaysOnTop => 'Sentiasa di atas';
  @override
  String get alwaysOnTopUnavailable => 'Tidak disokong pada Wayland';
  @override
  String get minimizeToTray => 'Minimumkan ke dulang sistem atau bar menu apabila ditutup';
  @override
  String get launchAtStartup => 'Mula automatik selepas log masuk';
  @override
  String get launchMinimized => 'Sembunyikan tetingkap semasa mula automatik';
  @override
  String get showInContextMenu => 'Paparkan Kaze dalam menu File Explorer';
  @override
  String get contextMenuHint =>
      'Klik kanan pada fail dan pilih Hantar kepada → Kaze. Klik kanan pada ruang kosong dalam folder untuk menerima fail di situ.';
  @override
  String get softwareRendering => 'Pemaparan perisian';
  @override
  String get softwareRenderingDescription =>
      'Gunakan jika tetingkap kekal kosong, bermasalah atau tertutup semasa dimulakan. Berkuat kuasa selepas dimulakan semula.';
  @override
  String get animations => 'Animasi';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ms extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Terima';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Selesaikan secara automatik';
  @override
  String get destination => 'Simpan ke folder';
  @override
  String get downloads => 'Muat turun';
  @override
  String get saveToGallery => 'Simpan media ke galeri';
  @override
  String get saveToHistory => 'Simpan ke sejarah';
  @override
  String get verifyChecksums => 'Sahkan checksum semasa menerima fail';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ms extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hantar';
  @override
  String get shareViaLinkAutoAccept => 'Terima permintaan secara automatik dalam mod "Kongsi melalui pautan"';
  @override
  String get createChecksums => 'Cipta checksum semasa menghantar fail';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ms extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rangkaian';
  @override
  String get needRestart => 'Mulakan semula penerima untuk menggunakan perubahan';
  @override
  String get server => 'Penerima fail';
  @override
  String get alias => 'Nama peranti';
  @override
  String get deviceType => 'Jenis peranti';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ms deviceTypes = _Translations$settingsTab$network$deviceTypes$ms._(_root);
  @override
  String get deviceModel => 'Model peranti';
  @override
  String get port => 'Port';
  @override
  String get network => 'Rangkaian';
  @override
  late final _Translations$settingsTab$network$networkOptions$ms networkOptions = _Translations$settingsTab$network$networkOptions$ms._(_root);
  @override
  String get discoveryTimeout => 'Had masa carian (ms)';
  @override
  String get invalidTimeout => 'Masukkan bilangan milisaat dalam nombor bulat yang lebih besar daripada 0.';
  @override
  String get useSystemName => 'Gunakan nama sistem';
  @override
  String get generateRandomAlias => 'Jana nama peranti';
  @override
  String portWarning({required Object defaultPort}) =>
      'Peranti lain mungkin tidak dapat mengesan anda jika anda menggunakan port tersuai. Port lalai: ${defaultPort}';
  @override
  String get encryption => 'Penyulitan';
  @override
  String get multicastGroup => 'Alamat multisiar';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Peranti lain mungkin tidak dapat mengesan anda jika anda menggunakan alamat multisiar tersuai. Alamat lalai: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ms extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lain-lain';
  @override
  String get support => 'Sokong LocalSend';
  @override
  String get donate => 'Derma';
  @override
  String get privacyPolicy => 'Dasar Privasi';
  @override
  String get termsOfUse => 'Syarat Penggunaan';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ms extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Tindakan ini tidak dapat diselesaikan. Semak kebenaran anda atau periksa tetapan tembok api secara manual.';
  @override
  String confirm({required Object port}) =>
      'Peraturan ini membenarkan sambungan TCP dan UDP masuk pada port ${port} untuk semua profil rangkaian. Windows akan meminta kebenaran pentadbir.';
  @override
  String get preview => 'Semak perintah tembok api';
  @override
  String get symptom => 'Boleh menghantar tetapi tidak boleh menerima';
  @override
  String solution({required Object port}) => 'Semak sama ada tembok api membenarkan Kaze menerima sambungan TCP dan UDP pada port ${port}.';
  @override
  String get openFirewall => 'Buka tetapan tembok api';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ms extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Peranti tidak ditemui';
  @override
  String get solution =>
      'Sambungkan kedua-dua peranti ke rangkaian tempatan yang sama. Bandingkan port, alamat multisiar dan tetapan penyulitan. Anda juga boleh menyambung melalui alamat IP daripada senarai peranti.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ms extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Kedua-dua peranti tidak dapat bersambung';
  @override
  String get solution =>
      'Pastikan penerimaan dihidupkan pada kedua-dua peranti. Sesetengah rangkaian tetamu mengasingkan peranti. Cuba rangkaian yang membenarkan peranti berkomunikasi antara satu sama lain.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ms extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Buka fail';
  @override
  String get showInFolder => 'Tunjukkan dalam folder';
  @override
  String get info => 'Maklumat';
  @override
  String get deleteFromHistory => 'Padam dari sejarah';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ms extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nama';
  @override
  String get version => 'Versi';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ms extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Butiran sambungan';
  @override
  String get copy => 'Salin alamat dan port';
  @override
  String get encrypted => 'Sambungan disulitkan';
  @override
  String get unencrypted => 'Sambungan tidak disulitkan';
  @override
  String get mixed => 'Sesetengah alamat tidak menggunakan penyulitan';
  @override
  String get unavailable => 'Tiada alamat tempatan tersedia';
  @override
  String get you => 'Anda';
  @override
  String get outgoing => 'Daripada peranti ini';
  @override
  String get incoming => 'Daripada peranti satu lagi';
  @override
  String get unreachable => 'Tidak dapat menyambung ke mana-mana alamat';
  @override
  String get works => 'Berfungsi';
  @override
  String get notTested => 'Belum diuji';
  @override
  String get failed => 'Gagal';
  @override
  String get notSeen => 'Belum dikesan';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ms extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sejarah sambungan';
  @override
  String get empty => 'Belum ada sambungan direkodkan.';
  @override
  String get refresh => 'Muat semula sejarah';
  @override
  String get copy => 'Salin sejarah sambungan';
  @override
  String outbound({required Object protocol, required Object host}) => 'Disambungkan melalui ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Tidak dapat menyambung melalui ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Disambungkan ke peranti ini melalui ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Pengumuman multisiar diterima (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ms extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ms title = _Translations$progressPage$total$title$ms._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fail: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Saiz: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Kelajuan: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ms extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ms'))(
    h,
    other: '${h} jam',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ms extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ms v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ms._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ms extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tambah ke pilihan';
  @override
  String get content => 'Apa yang anda ingin tambah?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ms extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Buka fail';
  @override
  String get content => 'Buka fail yang diterima?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ms extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sambung ke peranti';
  @override
  String get hashtag => 'Tanda pagar';
  @override
  String get ip => 'Alamat IP';
  @override
  String get recentlyUsed => 'Digunakan baru-baru ini: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ms extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hentikan pemindahan ini?';
  @override
  String get content => 'Fail yang belum selesai dipindahkan perlu dihantar semula.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ms extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tidak dapat membuka fail';
  @override
  String content({required Object file}) => 'Semak sama ada “${file}” telah dialihkan, dinamakan semula atau dipadamkan.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ms extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Penyulitan dimatikan';
  @override
  String get content => 'Apabila penyulitan dimatikan, pemindahan menggunakan HTTP tanpa penyulitan.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ms extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ms extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kegemaran';
  @override
  String get noFavorites => 'Tiada peranti kegemaran lagi.';
  @override
  String get addFavorite => 'Tambah';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ms extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Alih keluar daripada kegemaran';
  @override
  String content({required Object name}) => 'Alih keluar “${name}” daripada kegemaran?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ms extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Peranti ini sudah ada dalam kegemaran. Simpan untuk mengemas kini butirannya.';
  @override
  String get titleAdd => 'Tambah ke kegemaran';
  @override
  String get titleEdit => 'Sunting kegemaran';
  @override
  String get name => 'Nama peranti';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'Alamat IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Masukkan nombor bulat daripada 1 hingga 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ms extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Maklumat fail';
  @override
  String get fileName => 'Nama fail:';
  @override
  String get path => 'Laluan:';
  @override
  String get size => 'Saiz:';
  @override
  String get sender => 'Penghantar:';
  @override
  String get time => 'Masa:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ms extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Namakan semula fail';
  @override
  String original({required Object original}) => 'Asal: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ms extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kosongkan sejarah';
  @override
  String get content => 'Adakah anda benar-benar mahu memadamkan keseluruhan sejarah?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ms extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Tetapan tidak dapat dibuka. Semak kebenaran Kaze secara manual.';
  @override
  String get title => 'Benarkan akses rangkaian tempatan';
  @override
  String get description => 'Benarkan Kaze mengakses rangkaian tempatan dalam tetapan sistem untuk mencari peranti berdekatan dan memindahkan fail.';
  @override
  String get gotoSettings => 'Buka tetapan';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ms extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Taip mesej';
  @override
  String get multiline => 'Pelbagai baris';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ms extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tiada fail dipilih';
  @override
  String get content => 'Sila pilih sekurang-kurangnya satu fail.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ms extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tiada kebenaran';
  @override
  String get content => 'Akses ditolak. Semak kebenaran Kaze dalam Tetapan.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ms extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tidak tersedia';
  @override
  String get content => 'Ciri ini hanya tersedia di:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ms extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kod QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ms extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Namakan semula secara berkumpulan';
  @override
  String get counter => 'Nombor';
  @override
  String get prefix => 'Awalan nama';
  @override
  String get padZero => 'Tambah sifar di hadapan';
  @override
  String get sortBeforeCount => 'Isih mengikut nama dahulu';
  @override
  String get random => 'Rawak';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ms extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Sesiapa sahaja dalam rangkaian ini boleh menghantar fail kepada anda tanpa meminta izin terlebih dahulu.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ms extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze akan menerima fail daripada peranti kegemaran anda secara automatik.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ms extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Sesiapa yang membuka pautan muat turun perlu memasukkan PIN ini.';
  @override
  String get receiveHint => 'Penghantar memerlukan PIN ini untuk menghantar fail ke peranti ini.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN salah. Cuba lagi.';
  @override
  String get setTitle => 'Tetapkan PIN';
  @override
  String get title => 'Masukkan PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ms extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mod penghantaran';
  @override
  String get single => 'Hantar ke satu peranti dan kosongkan pilihan setelah pemindahan selesai.';
  @override
  String get multiple => 'Kekalkan pilihan untuk dihantar ke peranti lain.';
  @override
  String get link => 'Kongsi pautan supaya pengguna pada rangkaian yang sama boleh memuat turun fail pilihan melalui pelayar.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ms extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Besarkan pautan';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ms extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get dark => 'Gelap';
  @override
  String get light => 'Cerah';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ms extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Tersuai';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ms extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get search => 'Cari bahasa';
  @override
  String get noResults => 'Tiada bahasa yang sepadan';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ms extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Peranti mudah alih';
  @override
  String get desktop => 'Komputer';
  @override
  String get web => 'Pelayar';
  @override
  String get headless => 'Baris perintah';
  @override
  String get server => 'Pelayan';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ms extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Semua';
  @override
  String get filtered => 'Ditapis';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ms extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Kemajuan keseluruhan (${time})';
  @override
  String get finishedError => 'Selesai dengan ralat';
  @override
  String get canceledSender => 'Dibatalkan oleh penghantar';
  @override
  String get canceledReceiver => 'Dibatalkan oleh penerima';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ms extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ms._(TranslationsMs root) : this._root = root, super.internal(root);

  final TranslationsMs _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Penyulitan tidak lagi memperlahankan pemindahan. Ia telah diaktifkan semula pada peranti ini jika anda mematikannya sebelum ini.',
    'Permintaan daripada kegemaran kini diterima secara automatik. Ini diaktifkan secara lalai dan boleh dimatikan dalam tetapan.',
    'Pada Android, pemindahan diteruskan semasa aplikasi berada di latar belakang atau skrin dimatikan. Pada iOS, aplikasi masih perlu kekal di latar depan.',
  ];
}
