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
class TranslationsId extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsId({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.id,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <id>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsId _root = this; // ignore: unused_field

  @override
  TranslationsId $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsId(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$id safety = _Translations$safety$id._(_root);
  @override
  late final _Translations$failures$id failures = _Translations$failures$id._(_root);
  @override
  late final _Translations$general$id general = _Translations$general$id._(_root);
  @override
  late final _Translations$receiveTab$id receiveTab = _Translations$receiveTab$id._(_root);
  @override
  late final _Translations$favoriteDevices$id favoriteDevices = _Translations$favoriteDevices$id._(_root);
  @override
  late final _Translations$sendTab$id sendTab = _Translations$sendTab$id._(_root);
  @override
  late final _Translations$settingsTab$id settingsTab = _Translations$settingsTab$id._(_root);
  @override
  late final _Translations$troubleshootPage$id troubleshootPage = _Translations$troubleshootPage$id._(_root);
  @override
  late final _Translations$networkInterfacesPage$id networkInterfacesPage = _Translations$networkInterfacesPage$id._(_root);
  @override
  late final _Translations$receiveHistoryPage$id receiveHistoryPage = _Translations$receiveHistoryPage$id._(_root);
  @override
  late final _Translations$apkPickerPage$id apkPickerPage = _Translations$apkPickerPage$id._(_root);
  @override
  late final _Translations$deviceDetailsPage$id deviceDetailsPage = _Translations$deviceDetailsPage$id._(_root);
  @override
  late final _Translations$verifyPage$id verifyPage = _Translations$verifyPage$id._(_root);
  @override
  late final _Translations$receivePage$id receivePage = _Translations$receivePage$id._(_root);
  @override
  late final _Translations$receiveOptionsPage$id receiveOptionsPage = _Translations$receiveOptionsPage$id._(_root);
  @override
  late final _Translations$sendPage$id sendPage = _Translations$sendPage$id._(_root);
  @override
  late final _Translations$progressPage$id progressPage = _Translations$progressPage$id._(_root);
  @override
  late final _Translations$webSharePage$id webSharePage = _Translations$webSharePage$id._(_root);
  @override
  late final _Translations$webReceivePage$id webReceivePage = _Translations$webReceivePage$id._(_root);
  @override
  late final _Translations$aboutPage$id aboutPage = _Translations$aboutPage$id._(_root);
  @override
  late final _Translations$donationPage$id donationPage = _Translations$donationPage$id._(_root);
  @override
  late final _Translations$diagnostics$id diagnostics = _Translations$diagnostics$id._(_root);
  @override
  late final _Translations$changelogPage$id changelogPage = _Translations$changelogPage$id._(_root);
  @override
  late final _Translations$whatsNewPage$id whatsNewPage = _Translations$whatsNewPage$id._(_root);
  @override
  late final _Translations$dialogs$id dialogs = _Translations$dialogs$id._(_root);
  @override
  late final _Translations$sanitization$id sanitization = _Translations$sanitization$id._(_root);
  @override
  late final _Translations$tray$id tray = _Translations$tray$id._(_root);
  @override
  late final _Translations$web$id web = _Translations$web$id._(_root);
  @override
  late final _Translations$assetPicker$id assetPicker = _Translations$assetPicker$id._(_root);
}

// Path: safety
class _Translations$safety$id extends Translations$safety$en {
  _Translations$safety$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Perangkat belum terverifikasi';
  @override
  String get review => 'Periksa sumbernya sebelum menerima';
  @override
  String get manual => 'Buka dari pengelola berkas';
  @override
  String get manualHint => 'Kaze telah menyimpan berkas ini tanpa membukanya secara otomatis. Periksa nama dan sumber berkas sebelum membukanya.';
}

// Path: failures
class _Translations$failures$id extends Translations$failures$en {
  _Translations$failures$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Riwayat gagal diperbarui. Coba lagi.';
  @override
  String get deviceName => 'Nama perangkat tidak dapat diperoleh. Masukkan nama atau buat nama acak.';
  @override
  String get setting => 'Pengaturan ini gagal disimpan. Coba lagi.';
  @override
  String get pinLimit => 'Minta penerima memeriksa PIN dan memulai ulang layanan penerimaan sebelum Anda mengirim lagi.';
  @override
  String get clipboardRead => 'Papan klip tidak dapat dibaca. Salin ulang item dan coba lagi.';
  @override
  String get clipboardWrite => 'Papan klip gagal diperbarui';
  @override
  String get clipboardWriteHint => 'Item sudah diterima di Kaze. Salin item dari halaman transfer.';
  @override
  String get clipboardRevoked => 'Sinkronisasi papan klip untuk perangkat ini nonaktif. Mulai transfer baru untuk mengirim seperti biasa.';
  @override
  String get clipboardMissing => 'Berkas yang disalin sudah tidak tersedia. Salin lagi.';
  @override
  String get unreachable => 'Tidak dapat terhubung ke perangkat penerima';
  @override
  String get unreachableHint => 'Hubungkan kedua perangkat ke jaringan yang sama. Buka Kaze di perangkat lain dan aktifkan penerimaan.';
  @override
  String get address => 'Tidak dapat terhubung ke perangkat ini';
  @override
  String get addressHint => 'Periksa alamat dan port, lalu pastikan perangkat lain siap menerima.';
  @override
  String get localAddress => 'Alamat ini milik perangkat Anda';
  @override
  String get localAddressHint => 'Masukkan alamat perangkat yang ingin Anda hubungi.';
  @override
  String get identity => 'Perangkat tidak dapat diverifikasi';
  @override
  String get identityHint => 'Cocokkan detail perangkat dengan pengguna lain, lalu pilih ulang perangkat.';
  @override
  String get timeout => 'Waktu koneksi habis';
  @override
  String get timeoutHint => 'Periksa koneksi kedua perangkat dan coba lagi.';
  @override
  String get interrupted => 'Transfer terputus';
  @override
  String get interruptedHint =>
      'Periksa berkas yang sudah diterima. Setelah terhubung kembali, pengirim dapat mengirim ulang berkas yang belum diterima.';
  @override
  String get busy => 'Transfer sebelumnya belum berakhir';
  @override
  String get busyHint => 'Coba lagi nanti.';
  @override
  String get expired => 'Permintaan kedaluwarsa';
  @override
  String get expiredHint => 'Minta pengirim mengirim ulang berkas.';
  @override
  String get checksum => 'Verifikasi berkas gagal';
  @override
  String get checksumHint => 'Data yang diterima tidak sama dengan berkas asli. Ulangi transfer.';
  @override
  String get storage => 'Ruang penyimpanan tidak cukup';
  @override
  String get storageHint => 'Kosongkan ruang atau pilih folder lain, lalu minta pengirim mengirim ulang berkas yang belum diterima.';
  @override
  String get save => 'Berkas gagal disimpan';
  @override
  String get saveHint => 'Periksa folder tujuan dan izin tulis, lalu minta pengirim mencoba lagi.';
  @override
  String get unreadable => 'Berkas tidak dapat dibaca';
  @override
  String get unreadableHint => 'Pastikan berkas masih ada di lokasi semula, lalu pilih lagi.';
  @override
  String get send => 'Pengiriman tidak selesai';
  @override
  String get sendHint => 'Periksa berkas yang dipilih dan perangkat penerima, lalu coba lagi.';
  @override
  String get receive => 'Penerimaan tidak selesai';
  @override
  String get receiveHint => 'Periksa folder tujuan dan jaringan, lalu minta pengirim mencoba lagi.';
  @override
  String get notSent => 'Tidak terkirim';
  @override
  String get notReceived => 'Tidak diterima';
  @override
  String get unconfirmed => 'Penerimaan belum dapat dikonfirmasi';
  @override
  String get unconfirmedHint => 'Periksa berkas di perangkat penerima sebelum mengirim ulang.';
  @override
  String get startup => 'Kaze tidak dapat dijalankan';
  @override
  String get startupHint => 'Tutup Kaze dan buka kembali.';
  @override
  String get receiver => 'Layanan penerimaan tidak dapat dimulai. Periksa pengaturan jaringan dan port, lalu coba lagi.';
  @override
  String get folder => 'Folder tidak dapat dibuka. Pastikan folder masih ada di lokasi semula.';
  @override
  String get gallery => 'Galeri tidak dapat dibuka. Buka aplikasi galeri untuk melihat item yang disimpan.';
  @override
  String get destination => 'Tidak dapat menyimpan ke folder ini. Pilih folder lain.';
  @override
  String get copy => 'Gagal menyalin ke papan klip. Coba lagi.';
  @override
  String get openLink => 'Tautan tidak dapat dibuka. Periksa alamat atau salin tautan ke peramban.';
  @override
  String get logs => 'Riwayat koneksi gagal dimuat';
  @override
  String get refreshLogs => 'Gagal memuat ulang. Riwayat sebelumnya masih ditampilkan.';
  @override
  String get shareLink => 'Periksa jaringan dan pastikan penerimaan aktif, lalu coba lagi.';
  @override
  String get share => 'Gagal membagikan item ini. Pilih ulang berkas atau perangkat.';
  @override
  String get favorite => 'Favorit gagal diperbarui. Coba lagi.';
  @override
  String get nickname => 'Nama panggilan gagal disimpan. Coba lagi.';
  @override
  String get summary => 'Transfer tidak selesai';
}

// Path: general
class _Translations$general$id extends Translations$general$en {
  _Translations$general$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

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
  String get confirm => 'Konfirmasi';
  @override
  String get continueStr => 'Lanjut';
  @override
  String get copy => 'Salin';
  @override
  String get copiedToClipboard => 'Disalin ke papan klip';
  @override
  String get decline => 'Tolak';
  @override
  String get done => 'Selesai';
  @override
  String get delete => 'Hapus';
  @override
  String get edit => 'Sunting';
  @override
  String get error => 'Galat';
  @override
  String get example => 'Contoh';
  @override
  String get files => 'Berkas';
  @override
  String get finished => 'Selesai';
  @override
  String get hide => 'Sembunyikan';
  @override
  String get off => 'Nonaktif';
  @override
  String get offline => 'Luring';
  @override
  String get on => 'Aktif';
  @override
  String get online => 'Daring';
  @override
  String get open => 'Buka';
  @override
  String get queue => 'Antrean';
  @override
  String get quickSave => 'Simpan otomatis';
  @override
  String get quickSaveFromFavorites => 'Simpan otomatis dari perangkat favorit';
  @override
  String get renamed => 'Nama diubah';
  @override
  String get reset => 'Batalkan perubahan';
  @override
  String get restart => 'Mulai ulang';
  @override
  String get settings => 'Pengaturan';
  @override
  String get skipped => 'Dilewati';
  @override
  String get start => 'Mulai';
  @override
  String get stop => 'Berhenti';
  @override
  String get save => 'Simpan';
  @override
  String get unchanged => 'Tidak berubah';
  @override
  String get unknown => 'Tidak dikenal';
  @override
  String get noItemInClipboard => 'Papan klip kosong.';
}

// Path: receiveTab
class _Translations$receiveTab$id extends Translations$receiveTab$en {
  _Translations$receiveTab$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Terima';
  @override
  late final _Translations$receiveTab$infoBox$id infoBox = _Translations$receiveTab$infoBox$id._(_root);
  @override
  late final _Translations$receiveTab$quickSave$id quickSave = _Translations$receiveTab$quickSave$id._(_root);
  @override
  String get link => 'Terima melalui tautan';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$id extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favorit';
  @override
  String get other => 'Perangkat lain';
  @override
  String get missing => 'Tidak ditemukan';
  @override
  String offlineGroup({required Object n}) => 'Favorit tidak tersedia (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Gagal terhubung ke ${n} perangkat';
  @override
  String get reconnect => 'Hubungkan lagi';
  @override
  String get refresh => 'Cari lagi perangkat favorit yang tidak tersedia';
  @override
  String get remembered => 'Perangkat akan dipilih kembali saat terhubung lagi';
  @override
  String get connect => 'Hubungkan';
  @override
  String get save => 'Tambahkan juga ke favorit';
  @override
  String get update => 'Perbarui dan pilih';
  @override
  String get removeFavorite => 'Hapus dari favorit';
  @override
  String get ipRequired => 'Masukkan alamat IP.';
  @override
  String get sticky => 'Saat menyambung kembali, Kaze memastikan perangkatnya tetap sama meski Anda mengubah alamatnya.';
  @override
  String get fullAddress => 'Masukkan alamat IP lengkap';
  @override
  String get shortAddress => 'Gunakan oktet terakhir saja';
  @override
  String get editAddress => 'Edit alamat';
  @override
  String get saveAndSelect => 'Simpan dan pilih';
  @override
  String get check => 'Periksa perangkat';
  @override
  String get checkHint => 'Periksa nama dan alamat perangkat sebelum menambahkannya ke favorit.';
  @override
  String get updateHint => 'Perangkat ini sudah ada di favorit. Nama panggilannya tetap sama saat alamat diperbarui.';
}

// Path: sendTab
class _Translations$sendTab$id extends Translations$sendTab$en {
  _Translations$sendTab$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Ruang tidak cukup untuk menambahkan item ini. Kosongkan ruang di perangkat lalu coba lagi.';
  @override
  String get readFailed => 'Item yang dipilih tidak dapat dibaca. Pastikan item masih tersedia lalu pilih lagi.';
  @override
  String get mediaFailed => 'Galeri tidak dapat dibuka. Coba lagi atau pilih berkas.';
  @override
  late final _Translations$sendTab$mobile$id mobile = _Translations$sendTab$mobile$id._(_root);
  @override
  String get ready => 'Siap menerima';
  @override
  String get startingReceiver => 'Menyiapkan penerimaan';
  @override
  String get replaceContent => 'Ganti pilihan';
  @override
  String get dropToReplace => 'Lepaskan untuk mengganti pilihan saat ini';
  @override
  String get noDevices => 'Tidak ada perangkat di sekitar';
  @override
  String get chooseDevice => 'Pilih perangkat';
  @override
  String get connectByIp => 'Hubungkan lewat IP';
  @override
  String get preparingShare => 'Menyiapkan item yang dibagikan';
  @override
  String get connecting => 'Menghubungkan ke perangkat';
  @override
  String get scanning => 'Mencari perangkat di sekitar…';
  @override
  String get discoveryHint => 'Buka Kaze di kedua perangkat dan hubungkan ke jaringan yang sama.';
  @override
  String sendTo({required Object device}) => 'Kirim ke ${device}';
  @override
  String get ipSuffix => 'Oktet terakhir IP';
  @override
  String get dropHere => 'Letakkan berkas atau folder di sini';
  @override
  String get selectFiles => 'Pilih berkas';
  @override
  String get receiveHere => 'Terima kiriman berikutnya di sini';
  @override
  String get currentBatch => 'Terakhir diterima';
  @override
  String get nextBatch => 'Kiriman berikutnya akan disimpan di';
  @override
  String get restoreFolder => 'Gunakan folder bawaan';
  @override
  String get invalidFolder => 'Pilih satu folder yang sudah ada untuk transfer berikutnya.';
  @override
  String get shareFailed => 'Beberapa berkas yang dibagikan tidak dapat dibuka. Pilih lagi di Kaze.';
  @override
  String get pickerFailed => 'Pemilih berkas sistem tidak dapat dibuka. Coba bagikan berkas ke Kaze dari pengelola berkas.';
  @override
  String get unreadableSelection => 'Beberapa berkas yang dipilih tidak dapat dibaca. Pilih lagi.';
  @override
  String get cameraFailed => 'Gagal mengambil foto. Coba lagi atau pilih foto dari album.';
  @override
  String get transfers => 'Daftar transfer';
  @override
  String get chooseContent => 'Pilih yang ingin dikirim';
  @override
  String get transfer => 'Transfer';
  @override
  String get attribution => 'Kaze dikembangkan dari LocalSend dan dikelola secara mandiri oleh Cedarflake.';
  @override
  String get title => 'Kirim';
  @override
  late final _Translations$sendTab$selection$id selection = _Translations$sendTab$selection$id._(_root);
  @override
  late final _Translations$sendTab$picker$id picker = _Translations$sendTab$picker$id._(_root);
  @override
  String get shareIntentInfo => 'Anda juga dapat menggunakan fitur "Berbagi" agar dapat memilih berkas dengan lebih mudah.';
  @override
  String get nearbyDevices => 'Perangkat di sekitar';
  @override
  String get thisDevice => 'Perangkat ini';
  @override
  String get scan => 'Cari perangkat';
  @override
  String get manualSending => 'Kirim secara manual';
  @override
  String get sendMode => 'Mode pengiriman';
  @override
  late final _Translations$sendTab$sendModes$id sendModes = _Translations$sendTab$sendModes$id._(_root);
  @override
  String get sendModeHelp => 'Penjelasan';
  @override
  String get help => 'Pastikan kedua perangkat terhubung ke jaringan yang sama.';
  @override
  String get placeItems => 'Lepaskan item untuk membagikannya.';
}

// Path: settingsTab
class _Translations$settingsTab$id extends Translations$settingsTab$en {
  _Translations$settingsTab$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pengaturan';
  @override
  late final _Translations$settingsTab$general$id general = _Translations$settingsTab$general$id._(_root);
  @override
  late final _Translations$settingsTab$receive$id receive = _Translations$settingsTab$receive$id._(_root);
  @override
  late final _Translations$settingsTab$send$id send = _Translations$settingsTab$send$id._(_root);
  @override
  late final _Translations$settingsTab$network$id network = _Translations$settingsTab$network$id._(_root);
  @override
  late final _Translations$settingsTab$other$id other = _Translations$settingsTab$other$id._(_root);
  @override
  String get advancedSettings => 'Pengaturan Lanjutan';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$id extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pemecahan masalah';
  @override
  String get subTitle => 'Bandingkan pengaturan ini di kedua perangkat.';
  @override
  String get solution => 'Penyelesaian:';
  @override
  String get fixButton => 'Izinkan koneksi masuk';
  @override
  late final _Translations$troubleshootPage$firewall$id firewall = _Translations$troubleshootPage$firewall$id._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$id noDiscovery = _Translations$troubleshootPage$noDiscovery$id._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$id noConnection = _Translations$troubleshootPage$noConnection$id._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$id extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Antarmuka Jaringan';
  @override
  String get info =>
      'Secara bawaan, Kaze menggunakan semua jaringan yang tersedia. Pilih jaringan yang ingin dikecualikan, lalu mulai ulang layanan penerimaan untuk menerapkan perubahan.';
  @override
  String get preview => 'Pratinjau';
  @override
  String get whitelist => 'Daftar putih';
  @override
  String get blacklist => 'Daftar hitam';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$id extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Selesai sebagian';
  @override
  String get timedOut => 'Waktu habis';
  @override
  String get declined => 'Ditolak';
  @override
  String get withdrawn => 'Ditarik kembali';
  @override
  String get canceled => 'Dibatalkan';
  @override
  String get failed => 'Gagal';
  @override
  String get clipboardFile => 'Berkas papan klip';
  @override
  String get clipboardExpired => 'Berkas papan klip kedaluwarsa';
  @override
  String get earlier => 'Riwayat lama';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
    n,
    one: '1 item',
    other: '${n} item',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
    n,
    one: '1 transfer',
    other: '${n} transfer',
  );
  @override
  String get title => 'Riwayat';
  @override
  String get openFolder => 'Buka folder';
  @override
  String get deleteHistory => 'Hapus riwayat';
  @override
  String get empty => 'Belum ada transfer';
  @override
  String get hint => 'Berkas dan pesan yang dikirim atau diterima akan muncul di sini.';
  @override
  String get disabledHint => 'Aktifkan “Simpan ke riwayat” di Pengaturan untuk mencatat transfer berikutnya.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$id entryActions = _Translations$receiveHistoryPage$entryActions$id._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$id extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikasi (APK)';
  @override
  String get excludeSystemApps => 'Kecualikan aplikasi sistem';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Kecualikan aplikasi yang tidak dapat diluncurkan';
  @override
  String get filters => 'Filter aplikasi';
  @override
  String get noResults => 'Tidak ada aplikasi yang cocok';
  @override
  String get loadFailed => 'Daftar aplikasi gagal dimuat';
  @override
  String apps({required Object n}) => '${n} aplikasi';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$id extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sinkronkan papan klip';
  @override
  String get clipboardSyncHint =>
      'Jika sinkronisasi aktif di kedua perangkat, pengiriman lewat “Papan klip” akan mengganti isi papan klip perangkat lain. Berkas disimpan di Kaze selama 24 jam.';
  @override
  String get clipboardNotSaved => 'Pengaturan gagal disimpan. Sinkronisasi tetap nonaktif.';
  @override
  String get clipboardRevokePending => 'Sinkronisasi dinonaktifkan sementara. Coba simpan lagi sebelum memulai ulang Kaze.';
  @override
  String get clipboardUnavailable => 'Memerlukan koneksi terenkripsi yang terverifikasi.';
  @override
  String get title => 'Detail perangkat';
  @override
  String get nickname => 'Nama panggilan';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Hanya terlihat di perangkat ini. Kosongkan untuk menggunakan nama perangkat.';
  @override
  String get favorite => 'Favorit';
  @override
  String get verify => 'Verifikasi identitas perangkat';
  @override
  String get verifyHint => 'Pastikan ikon atau sidik jari perangkat cocok di kedua layar.';
  @override
  late final _Translations$deviceDetailsPage$info$id info = _Translations$deviceDetailsPage$info$id._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$id channels = _Translations$deviceDetailsPage$channels$id._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$id logs = _Translations$deviceDetailsPage$logs$id._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$id extends Translations$verifyPage$en {
  _Translations$verifyPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifikasi';
  @override
  String get icons => 'Ikon';
  @override
  String get text => 'Teks';
  @override
  String get question => 'Apakah tampilannya sama di perangkat lain?';
}

// Path: receivePage
class _Translations$receivePage$id extends Translations$receivePage$en {
  _Translations$receivePage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Penerimaan tidak dapat dikonfirmasi. Mulai ulang layanan penerimaan lalu minta pengirim mencoba lagi.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
    n,
    one: 'ingin mengirimi Anda sebuah berkas',
    other: 'ingin mengirimi Anda ${n} berkas',
  );
  @override
  String get subTitleMessage => 'mengirimi Anda pesan:';
  @override
  String get subTitleLink => 'mengirimi Anda tautan:';
  @override
  String get canceled => 'Pengirim membatalkan permintaan.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$id extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Lewati';
  @override
  String selected({required Object selected, required Object total}) => '${selected} dari ${total} dipilih';
  @override
  String get title => 'Opsi penerimaan';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Folder aplikasi';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Dinonaktifkan otomatis karena kiriman berisi folder.';
}

// Path: sendPage
class _Translations$sendPage$id extends Translations$sendPage$en {
  _Translations$sendPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Menghitung checksum (${curr} / ${n})';
  @override
  String get waiting => 'Menunggu penerima';
  @override
  String get rejected => 'Penerima menolak permintaan.';
  @override
  String get tooManyAttempts => 'Terlalu banyak percobaan PIN';
  @override
  String get busy => 'Penerima sedang sibuk dengan permintaan lain.';
}

// Path: progressPage
class _Translations$progressPage$id extends Translations$progressPage$en {
  _Translations$progressPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Berkas diterima';
  @override
  String get sent => 'Berkas terkirim';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
    n,
    one: '1 berkas',
    other: '${n} berkas',
  );
  @override
  String get retry => 'Coba lagi';
  @override
  String get titleSending => 'Mengirim berkas';
  @override
  String get titleReceiving => 'Menerima berkas';
  @override
  String get savedToGallery => 'Disimpan di galeri';
  @override
  late final _Translations$progressPage$total$id total = _Translations$progressPage$total$id._(_root);
  @override
  late final _Translations$progressPage$remainingTime$id remainingTime = _Translations$progressPage$remainingTime$id._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$id extends Translations$webSharePage$en {
  _Translations$webSharePage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bagikan melalui tautan';
  @override
  String get loading => 'Menyiapkan tautan unduhan';
  @override
  String get stopping => 'Menghentikan berbagi tautan';
  @override
  String get error => 'Gagal menyiapkan tautan unduhan';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
    n,
    one: 'Buka tautan ini di peramban:',
    other: 'Buka salah satu tautan ini di peramban:',
  );
  @override
  String get requests => 'Permintaan';
  @override
  String get noRequests => 'Belum ada permintaan.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Terima permintaan secara otomatis';
  @override
  String get requirePin => 'Memerlukan PIN';
  @override
  String pinHint({required Object pin}) => 'PIN-nya adalah "${pin}"';
  @override
  String get encryptionHint => 'Kaze menggunakan sertifikat yang ditandatangani sendiri. Peramban mungkin meminta konfirmasi Anda.';
  @override
  String pendingRequests({required Object n}) => 'Permintaan tertunda: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$id extends Translations$webReceivePage$en {
  _Translations$webReceivePage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Terima melalui tautan';
}

// Path: aboutPage
class _Translations$aboutPage$id extends Translations$aboutPage$en {
  _Translations$aboutPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tentang Kaze';
  @override
  List<String> get description => [
    'Kaze mengirim berkas, folder, dan teks antarperangkat di jaringan lokal yang sama. Anda tidak memerlukan akun atau koneksi internet.',
  ];
  @override
  String get author => 'Pembuat';
  @override
  String get contributors => 'Daftar Kontributor';
  @override
  String get packagers => 'Pengemas';
  @override
  String get translators => 'Daftar Penerjemah';
  @override
  String get licenses => 'Lisensi sumber terbuka';
  @override
  String get diagnostics => 'Diagnostik';
  @override
  String get project => 'Kaze di GitHub';
  @override
  String get credits => 'Penghargaan untuk LocalSend';
}

// Path: donationPage
class _Translations$donationPage$id extends Translations$donationPage$en {
  _Translations$donationPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donasi';
  @override
  String get info =>
      'LocalSend adalah aplikasi gratis, bersumber terbuka, dan bebas iklan. Jika Anda menyukai aplikasi ini, mohon berikan kami dukungan dengan cara memberikan donasi.';
  @override
  String donate({required Object amount}) => 'Donasi ${amount}';
  @override
  String get thanks => 'Terima kasih banyak!';
  @override
  String get restore => 'Pulihkan pembelian';
}

// Path: diagnostics
class _Translations$diagnostics$id extends Translations$diagnostics$en {
  _Translations$diagnostics$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Mode debug';
  @override
  String get portableMode => 'Mode portabel';
  @override
  String get executable => 'Lokasi berkas program';
  @override
  String get workingDirectory => 'Direktori kerja';
  @override
  String get settingsPath => 'Berkas pengaturan';
  @override
  String get arguments => 'Argumen saat memulai';
  @override
  String get discovery => 'Penemuan perangkat';
  @override
  String get httpLogs => 'Log HTTP';
  @override
  String get copyLogs => 'Salin semua log';
  @override
  String get clearLogs => 'Hapus log';
  @override
  String get clearSettings => 'Hapus pengaturan';
  @override
  String get clearWarning => 'Preferensi, perangkat favorit, riwayat, dan identitas perangkat Anda akan dihapus. Setelah itu, mulai ulang Kaze.';
  @override
  String get resetIdentity => 'Setel ulang identitas perangkat';
  @override
  String get resetWarning => 'Kaze akan membuat identitas baru untuk perangkat ini. Perangkat lain harus memverifikasinya kembali.';
  @override
  String get fingerprint => 'Sidik jari sertifikat (SHA-256)';
  @override
  String get certificate => 'Sertifikat';
  @override
  String get publicKey => 'Kunci publik';
}

// Path: changelogPage
class _Translations$changelogPage$id extends Translations$changelogPage$en {
  _Translations$changelogPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Catatan perubahan gagal dimuat.';
  @override
  String get translation => 'Terjemahan';
  @override
  String get mobile => 'Seluler';
  @override
  String get desktop => 'Desktop';
  @override
  String get breaking => 'Perubahan yang tidak kompatibel dengan versi sebelumnya';
  @override
  String get other => 'Perubahan lain';
  @override
  String get fixes => 'Perbaikan bug';
  @override
  String get performance => 'Performa';
  @override
  String get security => 'Keamanan';
  @override
  String get features => 'Fitur baru';
  @override
  String get title => 'Catatan perubahan';
  @override
  String get preview => 'Pratinjau Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Pilih folder di File Explorer untuk menerima kiriman berkas berikutnya.',
      'Bagikan dari aplikasi Android atau pilih berkas di Kaze, lalu kirim ke beberapa perangkat.',
      'Kaze mempertahankan waktu modifikasi asli jika lokasi asal dan tujuan mendukungnya.',
    ],
    '0.1.0-beta.1': [
      'Perangkat favorit tetap terlihat saat offline. File hanya dikirim ke perangkat terpilih yang sedang online.',
      'Saat menghubungkan lewat alamat IP, pilih ikon bintang untuk memeriksa perangkat dan menambahkannya ke favorit.',
      'Di ponsel atau tablet, ketuk panah di samping penerima untuk berganti perangkat tanpa kehilangan pilihan file.',
      'Jika sebagian file yang dibagikan tidak dapat dibuka, Kaze akan memberi tahu Anda. File lainnya tetap siap dikirim.',
    ],
    '0.1.0-alpha.8': [
      'Di ponsel, ketuk ikon perangkat di bagian atas untuk melihat detail jaringan atau mengaktifkan dan menonaktifkan penerimaan.',
      'Di setiap perangkat, buka detail perangkat lainnya dan aktifkan “Sinkronkan papan klip”. Kirim teks atau berkas yang didukung dari “Papan klip”, lalu tempelkan di perangkat lain. Menyalin saja tidak akan mengirim apa pun.',
      'Di Windows, buka menu penerimaan untuk memeriksa atau membatalkan pilihan folder untuk kiriman berikutnya. Folder bawaan Anda tetap sama.',
      'Buka transfer di Riwayat untuk melihat berkas yang sudah diterima, termasuk jika transfer dibatalkan atau hanya sebagian berkas yang diterima.',
      'Jika transfer gagal, Kaze kini menjelaskan apa yang terjadi dan langkah yang dapat Anda lakukan.',
      'Unduh Kaze CLI terpisah untuk Windows, macOS, atau Linux untuk mengirim berkas, folder, dan teks dari terminal.',
    ],
    '0.1.0-alpha.7': [
      'Pada tablet dengan satu panel, pilih berkas dan media di atas daftar perangkat. Perangkat di sekitar akan muncul di bawah tombol pilihan saat tersambung.',
      'Pada tampilan dua panel, ketuk baris perangkat untuk memilihnya. Gunakan ikon bintang untuk mengelola favorit dan tombol info untuk melihat detail.',
      'Pada tablet dengan dua panel, ketuk “Kirim” sebelum memilih perangkat untuk membuka daftar penerima. Pilih satu atau beberapa perangkat, atau tutup daftar untuk mempertahankan draf.',
      'Berkas dan penerima tetap terpilih saat tablet diputar, termasuk ketika Favorit terbuka.',
    ],
    '0.1.0-alpha.6': [
      'Klik “Kirim” di komputer untuk memilih satu atau beberapa perangkat. Jika sudah ada perangkat yang dipilih, transfer langsung dimulai. Kaze mengingat pilihan Anda untuk kiriman berikutnya.',
      'Klik baris perangkat di komputer untuk memilihnya. Gunakan tombol bintang dan info untuk mengelola favorit atau melihat detail tanpa mengubah pilihan.',
      'Halaman detail perangkat, riwayat, dan pengaturan kini memakai transisi yang sama dan mengikuti pengaturan pengurangan gerakan.',
      'Pantau progres setiap berkas selama transfer. Setelah hasil ditutup, item yang belum terkirim tetap terpilih.',
      'Buka transfer di Riwayat untuk melihat berkasnya. Catatan lama tanpa nomor kelompok transfer ditampilkan terpisah.',
      'Di Android, simpan berkas yang diterima ke folder Unduhan sistem. Foto yang dibagikan dari galeri mempertahankan waktu modifikasi asli jika tersedia.',
      'Gunakan tautan berbagi untuk mengunduh berkas pilihan atau seluruh kiriman dalam format ZIP.',
      'Pilih APK Android yang sesuai dengan perangkat Anda agar ukuran unduhan pembaruan lebih kecil.',
    ],
    '0.1.0-alpha.5': [
      'Cari ikon tupai bergaris di komputer dan ponsel Anda.',
      'Coba palet warna cokelat kastanye dalam mode terang atau gelap. Pilih Kaze di Pengaturan → Warna untuk beralih dari warna sistem atau kustom.',
      'Di Android, ikon tupai bergaris juga muncul di ikon bertema, Setelan Cepat, dan notifikasi transfer.',
      'Di macOS, ikon Dock menghapus status sebelumnya saat Anda menutup hasil transfer atau memulai transfer baru.',
    ],
    '0.1.0-alpha.4': [
      'Saat ponsel dalam posisi mendatar, berkas dan perangkat di sekitar tampil berdampingan. Tombol kirim tetap terjangkau saat daftar berkas digulir.',
      'Putar tablet atau ubah ukuran layar terbagi tanpa kehilangan pilihan berkas dan perangkat. Jendela lebar menampilkan dua panel.',
      'Gulir foto yang dibagikan dari Android sambil menunggu pratinjau kecil dimuat di latar belakang.',
      'Saat panel berbagi ditutup, perangkat lain atau layar kosong Kaze tidak lagi muncul sekilas.',
      'Nama berkas yang panjang tetap ditampilkan dalam satu baris saat Anda memeriksa kiriman masuk.',
    ],
    '0.1.0-alpha.3': [
      'Pantau progres di halaman transfer dan buka folder tujuan dari baris perangkat.',
      'Periksa berkas, pesan, dan tautan yang masuk tanpa meninggalkan halaman transfer. Setelah selesai, Anda kembali ke pilihan sebelumnya.',
      'Saat berbagi dari aplikasi Android lain, aplikasi asal tetap terlihat di balik panel Kaze.',
      'Temukan Kaze di menu “Kirim ke” di File Explorer.',
    ],
    '0.1.0-alpha.2': [
      'Saat Anda mengubah ukuran, memaksimalkan, atau memulihkan jendela komputer, perangkat di sekitar dan berkas pilihan tetap berdampingan.',
      'Aktifkan “Ingat ukuran dan posisi jendela” di Pengaturan agar Kaze dibuka kembali dengan ukuran jendela normal terakhir.',
    ],
    '0.1.0-alpha.1': [
      'Kirim berkas dari komputer atau pilih folder untuk kiriman masuk berikutnya.',
      'Bagikan dari aplikasi di ponsel, periksa pilihan Anda, lalu pilih satu atau beberapa perangkat.',
      'Kaze mempertahankan waktu modifikasi asli jika lokasi asal dan tujuan mendukungnya.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$id extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Apa yang baru di ${version}';
  @override
  late final _Translations$whatsNewPage$changes$id changes = _Translations$whatsNewPage$changes$id._(_root);
}

// Path: dialogs
class _Translations$dialogs$id extends Translations$dialogs$en {
  _Translations$dialogs$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$id addFile = _Translations$dialogs$addFile$id._(_root);
  @override
  late final _Translations$dialogs$openFile$id openFile = _Translations$dialogs$openFile$id._(_root);
  @override
  late final _Translations$dialogs$addressInput$id addressInput = _Translations$dialogs$addressInput$id._(_root);
  @override
  late final _Translations$dialogs$cancelSession$id cancelSession = _Translations$dialogs$cancelSession$id._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$id cannotOpenFile = _Translations$dialogs$cannotOpenFile$id._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$id encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$id._(_root);
  @override
  late final _Translations$dialogs$errorDialog$id errorDialog = _Translations$dialogs$errorDialog$id._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$id favoriteDialog = _Translations$dialogs$favoriteDialog$id._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$id favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$id._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$id favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$id._(_root);
  @override
  late final _Translations$dialogs$fileInfo$id fileInfo = _Translations$dialogs$fileInfo$id._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$id fileNameInput = _Translations$dialogs$fileNameInput$id._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$id historyClearDialog = _Translations$dialogs$historyClearDialog$id._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$id localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$id._(_root);
  @override
  late final _Translations$dialogs$messageInput$id messageInput = _Translations$dialogs$messageInput$id._(_root);
  @override
  late final _Translations$dialogs$noFiles$id noFiles = _Translations$dialogs$noFiles$id._(_root);
  @override
  late final _Translations$dialogs$noPermission$id noPermission = _Translations$dialogs$noPermission$id._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$id notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$id._(_root);
  @override
  late final _Translations$dialogs$qr$id qr = _Translations$dialogs$qr$id._(_root);
  @override
  late final _Translations$dialogs$quickActions$id quickActions = _Translations$dialogs$quickActions$id._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$id quickSaveNotice = _Translations$dialogs$quickSaveNotice$id._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$id quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$id._(_root);
  @override
  late final _Translations$dialogs$pin$id pin = _Translations$dialogs$pin$id._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$id sendModeHelp = _Translations$dialogs$sendModeHelp$id._(_root);
  @override
  late final _Translations$dialogs$zoom$id zoom = _Translations$dialogs$zoom$id._(_root);
}

// Path: sanitization
class _Translations$sanitization$id extends Translations$sanitization$en {
  _Translations$sanitization$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Nama berkas tidak boleh kosong';
  @override
  String get invalid => 'Nama berkas mengandung karakter yang tidak valid';
}

// Path: tray
class _Translations$tray$id extends Translations$tray$en {
  _Translations$tray$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Keluar dari Kaze';
  @override
  String get closeWindows => 'Keluar';
}

// Path: web
class _Translations$web$id extends Translations$web$en {
  _Translations$web$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Masukkan PIN';
  @override
  String get invalidPin => 'PIN Salah';
  @override
  String get tooManyAttempts => 'Terlalu banyak percobaan';
  @override
  String get rejected => 'Ditolak';
  @override
  String get files => 'Berkas';
  @override
  String get fileName => 'Nama Berkas';
  @override
  String get size => 'Ukuran';
}

// Path: assetPicker
class _Translations$assetPicker$id extends Translations$assetPicker$en {
  _Translations$assetPicker$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Konfirmasikan';
  @override
  String get cancel => 'Batalkan';
  @override
  String get edit => 'Sunting';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Gagal memuat';
  @override
  String get original => 'Asli';
  @override
  String get preview => 'Pratinjau';
  @override
  String get select => 'Pilih';
  @override
  String get emptyList => 'Daftar kosong';
  @override
  String get unSupportedAssetType => 'Jenis berkas tidak didukung.';
  @override
  String get unableToAccessAll => 'Tidak dapat mengakses semua berkas di perangkat';
  @override
  String get viewingLimitedAssetsTip => 'Hanya melihat berkas dan album yang dapat diakses oleh aplikasi.';
  @override
  String get changeAccessibleLimitedAssets => 'Klik untuk memutakhirkan berkas yang dapat diakses';
  @override
  String get accessAllTip =>
      'Aplikasi hanya dapat mengakses beberapa berkas di perangkat. Pergi ke pengaturan sistem dan izinkan aplikasi untuk mengakses semua media di perangkat.';
  @override
  String get goToSystemSettings => 'Ke pengaturan sistem';
  @override
  String get accessLimitedAssets => 'Lanjutkan dengan akses terbatas';
  @override
  String get accessiblePathName => 'Berkas yang dapat diakses';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Gambar';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Media lainnya';
  @override
  String get sActionPlayHint => 'Putar';
  @override
  String get sActionPreviewHint => 'Pratinjau';
  @override
  String get sActionSelectHint => 'Pilih';
  @override
  String get sActionSwitchPathLabel => 'Ubah jalur';
  @override
  String get sActionUseCameraHint => 'Gunakan kamera';
  @override
  String get sNameDurationLabel => 'Durasi';
  @override
  String get sUnitAssetCountLabel => 'Jumlah';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$id extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Nama perangkat:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$id extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Selalu tanya';
  @override
  String get favorites => 'Hanya perangkat favorit';
  @override
  String get on => 'Semua perangkat';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$id extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Pilih konten';
  @override
  String get contentHint => 'Berkas, folder, foto, atau teks';
  @override
  String get receiverOff => 'Penerimaan nonaktif';
  @override
  String get stoppingReceiver => 'Menghentikan penerimaan';
  @override
  String get receiverInUse => 'Pengaturan ini dapat diubah setelah transfer dan berbagi selesai.';
  @override
  String get receiverChanged => 'Status penerimaan berubah. Periksa lalu coba lagi.';
  @override
  String get receiverStopFailed => 'Belum dapat dipastikan apakah penerimaan sudah berhenti.';
  @override
  String selected({required Object n}) => '${n} dipilih';
  @override
  String get clear => 'Kosongkan';
  @override
  String get cleared => 'Pilihan dikosongkan';
  @override
  String get undo => 'Urungkan';
  @override
  String get newDevice => 'Tambah perangkat';
  @override
  String get to => 'Kirim ke';
  @override
  String several({required Object n}) => 'Kirim ke ${n} perangkat';
  @override
  String get link => 'Tautan';
  @override
  String get browse => 'Telusuri berkas';
  @override
  String get browseHint => 'Pilih beberapa berkas lewat pemilih berkas sistem';
  @override
  String get folder => 'Pilih folder';
  @override
  String get folderHint => 'Sertakan berkas dalam subfolder';
  @override
  String get emptyFolder => 'Tidak ada berkas yang dapat dikirim dari folder ini.';
  @override
  String get receive => 'Terima berkas?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$id extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Siap dikirim';
  @override
  String get empty => 'Belum ada yang dipilih';
  @override
  String pasteHint({required Object shortcut}) => 'Tekan ${shortcut} untuk menempelkan berkas, gambar, atau teks';
  @override
  String get remove => 'Hapus dari pilihan';
  @override
  String get clear => 'Kosongkan pilihan';
  @override
  String get title => 'Pilihan';
  @override
  String files({required Object files}) => '${files} berkas dipilih';
  @override
  String size({required Object size}) => 'Ukuran: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$id extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Album';
  @override
  String get images => 'Gambar';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Video';
  @override
  String get otherFiles => 'Berkas lain';
  @override
  String get file => 'Berkas';
  @override
  String get folder => 'Folder';
  @override
  String get media => 'Media';
  @override
  String get text => 'Teks';
  @override
  String get app => 'Aplikasi';
  @override
  String get clipboard => 'Papan klip';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$id extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Penerima tunggal';
  @override
  String get multiple => 'Banyak penerima';
  @override
  String get link => 'Bagikan melalui tautan';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$id extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Umum';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$id brightnessOptions = _Translations$settingsTab$general$brightnessOptions$id._(
    _root,
  );
  @override
  String get color => 'Warna';
  @override
  late final _Translations$settingsTab$general$colorOptions$id colorOptions = _Translations$settingsTab$general$colorOptions$id._(_root);
  @override
  String get language => 'Bahasa';
  @override
  late final _Translations$settingsTab$general$languageOptions$id languageOptions = _Translations$settingsTab$general$languageOptions$id._(_root);
  @override
  String get saveWindowPlacement => 'Simpan posisi jendela saat keluar';
  @override
  String get saveWindowPlacementWindows => 'Ingat ukuran dan posisi jendela';
  @override
  String get alwaysOnTop => 'Selalu di atas';
  @override
  String get alwaysOnTopUnavailable => 'Tidak didukung di Wayland';
  @override
  String get minimizeToTray => 'Minimalkan ke baki sistem atau bar menu saat ditutup';
  @override
  String get launchAtStartup => 'Mulai otomatis setelah masuk';
  @override
  String get launchMinimized => 'Sembunyikan jendela saat mulai otomatis';
  @override
  String get showInContextMenu => 'Tampilkan Kaze di menu File Explorer';
  @override
  String get contextMenuHint =>
      'Klik kanan berkas, lalu pilih Kirim ke → Kaze. Untuk menerima berkas di suatu folder, klik kanan area kosong di folder tersebut.';
  @override
  String get softwareRendering => 'Rendering perangkat lunak';
  @override
  String get softwareRenderingDescription =>
      'Gunakan jika jendela tetap kosong, bermasalah, atau tertutup saat dimulai. Berlaku setelah dimulai ulang.';
  @override
  String get animations => 'Animasi';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$id extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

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
  String get autoFinish => 'Selesaikan otomatis';
  @override
  String get destination => 'Simpan ke folder';
  @override
  String get downloads => 'Unduhan';
  @override
  String get saveToGallery => 'Simpan media ke galeri';
  @override
  String get saveToHistory => 'Simpan ke riwayat';
  @override
  String get verifyChecksums => 'Verifikasi checksum saat menerima berkas';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$id extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kirim';
  @override
  String get shareViaLinkAutoAccept => 'Terima permintaan otomatis saat berbagi melalui tautan';
  @override
  String get createChecksums => 'Buat checksum saat mengirim berkas';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$id extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Jaringan';
  @override
  String get needRestart => 'Mulai ulang layanan penerimaan untuk menerapkan perubahan';
  @override
  String get server => 'Layanan penerimaan berkas';
  @override
  String get alias => 'Nama perangkat';
  @override
  String get deviceType => 'Jenis perangkat';
  @override
  late final _Translations$settingsTab$network$deviceTypes$id deviceTypes = _Translations$settingsTab$network$deviceTypes$id._(_root);
  @override
  String get deviceModel => 'Model perangkat';
  @override
  String get port => 'Port';
  @override
  String get network => 'Jaringan';
  @override
  late final _Translations$settingsTab$network$networkOptions$id networkOptions = _Translations$settingsTab$network$networkOptions$id._(_root);
  @override
  String get discoveryTimeout => 'Batas waktu pencarian (ms)';
  @override
  String get invalidTimeout => 'Masukkan jumlah milidetik berupa bilangan bulat lebih dari 0.';
  @override
  String get useSystemName => 'Gunakan nama sistem';
  @override
  String get generateRandomAlias => 'Buat nama perangkat';
  @override
  String portWarning({required Object defaultPort}) =>
      'Jika Anda memakai port khusus, perangkat lain mungkin tidak dapat menemukan Anda. Port bawaan: ${defaultPort}';
  @override
  String get encryption => 'Enkripsi';
  @override
  String get multicastGroup => 'Alamat multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Jika Anda memakai alamat multicast khusus, perangkat lain mungkin tidak dapat menemukan Anda. Alamat bawaan: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$id extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lainnya';
  @override
  String get support => 'Dukung LocalSend';
  @override
  String get donate => 'Donasi';
  @override
  String get privacyPolicy => 'Kebijakan Privasi';
  @override
  String get termsOfUse => 'Syarat dan Ketentuan Penggunaan';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$id extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Tindakan ini tidak dapat diselesaikan. Periksa izin atau tinjau pengaturan firewall secara manual.';
  @override
  String confirm({required Object port}) =>
      'Aturan ini mengizinkan koneksi TCP dan UDP masuk di port ${port} untuk semua profil jaringan. Windows akan meminta izin administrator.';
  @override
  String get preview => 'Tinjau perintah firewall';
  @override
  String get symptom => 'Bisa mengirim tetapi tidak bisa menerima';
  @override
  String solution({required Object port}) => 'Periksa apakah firewall mengizinkan Kaze menerima koneksi TCP dan UDP di port ${port}.';
  @override
  String get openFirewall => 'Buka pengaturan firewall';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$id extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Perangkat tidak ditemukan';
  @override
  String get solution =>
      'Hubungkan kedua perangkat ke jaringan lokal yang sama. Cocokkan port, alamat multicast, dan pengaturan enkripsi. Anda juga bisa terhubung lewat alamat IP dari daftar perangkat.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$id extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Kedua perangkat tidak bisa terhubung';
  @override
  String get solution =>
      'Pastikan penerimaan aktif di kedua perangkat. Beberapa jaringan tamu mengisolasi perangkat. Coba jaringan yang mengizinkan komunikasi antarperangkat.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$id extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Buka berkas';
  @override
  String get showInFolder => 'Tampilkan di folder';
  @override
  String get info => 'Informasi';
  @override
  String get deleteFromHistory => 'Hapus dari riwayat';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$id extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nama';
  @override
  String get version => 'Versi';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$id extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detail koneksi';
  @override
  String get copy => 'Salin alamat dan port';
  @override
  String get encrypted => 'Koneksi terenkripsi';
  @override
  String get unencrypted => 'Koneksi tidak terenkripsi';
  @override
  String get mixed => 'Beberapa alamat tidak menggunakan enkripsi';
  @override
  String get unavailable => 'Alamat lokal tidak tersedia';
  @override
  String get you => 'Anda';
  @override
  String get outgoing => 'Dari perangkat ini';
  @override
  String get incoming => 'Dari perangkat lain';
  @override
  String get unreachable => 'Tidak dapat terhubung ke alamat mana pun';
  @override
  String get works => 'Berfungsi';
  @override
  String get notTested => 'Belum diuji';
  @override
  String get failed => 'Gagal';
  @override
  String get notSeen => 'Belum terlihat';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$id extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Riwayat koneksi';
  @override
  String get empty => 'Belum ada koneksi yang tercatat.';
  @override
  String get refresh => 'Muat ulang riwayat';
  @override
  String get copy => 'Salin riwayat koneksi';
  @override
  String outbound({required Object protocol, required Object host}) => 'Terhubung melalui ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Tidak dapat terhubung melalui ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Terhubung ke perangkat ini melalui ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Pengumuman multicast diterima (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$id extends Translations$progressPage$total$en {
  _Translations$progressPage$total$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$id title = _Translations$progressPage$total$title$id._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Berkas: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Ukuran: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Kecepatan: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$id extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
    m,
    other: '${m} mnt',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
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
class _Translations$whatsNewPage$changes$id extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$id v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$id._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$id extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tambahkan dalam pilihan';
  @override
  String get content => 'Apa yang ingin Anda tambahkan?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$id extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Buka berkas';
  @override
  String get content => 'Anda ingin membuka berkas yang diterima?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$id extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hubungkan ke perangkat';
  @override
  String get hashtag => 'Tagar';
  @override
  String get ip => 'Alamat IP';
  @override
  String get recentlyUsed => 'Baru saja digunakan: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$id extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hentikan transfer ini?';
  @override
  String get content => 'Berkas yang belum selesai ditransfer perlu dikirim ulang.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$id extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tidak dapat membuka berkas';
  @override
  String content({required Object file}) => 'Periksa apakah “${file}” dipindahkan, diganti namanya, atau dihapus.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$id extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Enkripsi dinonaktifkan';
  @override
  String get content => 'Saat enkripsi nonaktif, transfer menggunakan HTTP tanpa enkripsi.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$id extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$id extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favorit';
  @override
  String get noFavorites => 'Tidak ada perangkat favorit.';
  @override
  String get addFavorite => 'Tambah';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$id extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hapus dari favorit';
  @override
  String content({required Object name}) => 'Hapus “${name}” dari favorit?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$id extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Perangkat ini sudah ada di favorit. Simpan untuk memperbarui detailnya.';
  @override
  String get titleAdd => 'Tambah ke daftar favorit';
  @override
  String get titleEdit => 'Edit favorit';
  @override
  String get name => 'Nama perangkat';
  @override
  String get auto => '(otomatis)';
  @override
  String get ip => 'Alamat IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Masukkan bilangan bulat antara 1 dan 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$id extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informasi Berkas';
  @override
  String get fileName => 'Nama Berkas:';
  @override
  String get path => 'Lokasi:';
  @override
  String get size => 'Ukuran:';
  @override
  String get sender => 'Pengirim:';
  @override
  String get time => 'Waktu:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$id extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ubah nama berkas';
  @override
  String original({required Object original}) => 'Asli: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$id extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hapus Riwayat';
  @override
  String get content => 'Anda yakin ingin menghapus seluruh riwayat?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$id extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Pengaturan tidak dapat dibuka. Periksa izin Kaze secara manual.';
  @override
  String get title => 'Izinkan akses jaringan lokal';
  @override
  String get description =>
      'Izinkan Kaze mengakses jaringan lokal di pengaturan sistem agar dapat menemukan perangkat di sekitar dan mentransfer berkas.';
  @override
  String get gotoSettings => 'Buka pengaturan';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$id extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ketik pesan';
  @override
  String get multiline => 'Baris Ganda';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$id extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tidak ada berkas yang dipilih';
  @override
  String get content => 'Pilih setidaknya satu berkas.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$id extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tidak ada izin';
  @override
  String get content => 'Akses ditolak. Periksa izin Kaze di Pengaturan.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$id extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tidak tersedia';
  @override
  String get content => 'Fitur ini hanya tersedia di:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$id extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kode QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$id extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ubah nama sekaligus';
  @override
  String get counter => 'Nomor urut';
  @override
  String get prefix => 'Awalan nama';
  @override
  String get padZero => 'Tambahkan nol di depan';
  @override
  String get sortBeforeCount => 'Urutkan berdasarkan nama terlebih dahulu';
  @override
  String get random => 'Acak';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$id extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Siapa pun di jaringan ini dapat mengirim berkas kepada Anda tanpa perlu persetujuan.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$id extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze akan otomatis menerima berkas dari perangkat favorit Anda.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$id extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Siapa pun yang membuka tautan unduhan harus memasukkan PIN ini.';
  @override
  String get receiveHint => 'Pengirim memerlukan PIN ini untuk mengirim berkas ke perangkat ini.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN salah. Coba lagi.';
  @override
  String get setTitle => 'Atur PIN';
  @override
  String get title => 'Masukkan PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$id extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mode pengiriman';
  @override
  String get single => 'Kirim ke satu perangkat dan kosongkan pilihan setelah transfer selesai.';
  @override
  String get multiple => 'Pertahankan pilihan agar Anda bisa mengirimnya ke perangkat lain.';
  @override
  String get link => 'Bagikan tautan agar orang di jaringan yang sama dapat mengunduh berkas yang dipilih lewat peramban.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$id extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Perbesar tautan';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$id extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get dark => 'Gelap';
  @override
  String get light => 'Terang';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$id extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Kustom';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$id extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistem';
  @override
  String get search => 'Cari bahasa';
  @override
  String get noResults => 'Tidak ada bahasa yang cocok';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$id extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Perangkat seluler';
  @override
  String get desktop => 'Komputer';
  @override
  String get web => 'Peramban';
  @override
  String get headless => 'Baris perintah';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$id extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Semua';
  @override
  String get filtered => 'Tersaring';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$id extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progres keseluruhan (${time})';
  @override
  String get finishedError => 'Selesai, tetapi ada galat';
  @override
  String get canceledSender => 'Dibatalkan pengirim';
  @override
  String get canceledReceiver => 'Dibatalkan penerima';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$id extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$id._(TranslationsId root) : this._root = root, super.internal(root);

  final TranslationsId _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Enkripsi tidak lagi memperlambat transfer. Enkripsi telah diaktifkan kembali di perangkat ini jika sebelumnya Anda menonaktifkannya.',
    'Permintaan dari favorit kini diterima secara otomatis. Fitur ini aktif secara bawaan dan dapat dinonaktifkan di pengaturan.',
    'Di Android, transfer tetap berjalan saat aplikasi berada di latar belakang atau layar mati. Di iOS, aplikasi masih harus tetap berada di latar depan.',
  ];
}
