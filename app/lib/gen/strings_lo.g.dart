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
class TranslationsLo extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsLo({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.lo,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <lo>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsLo _root = this; // ignore: unused_field

  @override
  TranslationsLo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsLo(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$lo safety = _Translations$safety$lo._(_root);
  @override
  late final _Translations$failures$lo failures = _Translations$failures$lo._(_root);
  @override
  late final _Translations$general$lo general = _Translations$general$lo._(_root);
  @override
  late final _Translations$receiveTab$lo receiveTab = _Translations$receiveTab$lo._(_root);
  @override
  late final _Translations$favoriteDevices$lo favoriteDevices = _Translations$favoriteDevices$lo._(_root);
  @override
  late final _Translations$sendTab$lo sendTab = _Translations$sendTab$lo._(_root);
  @override
  late final _Translations$settingsTab$lo settingsTab = _Translations$settingsTab$lo._(_root);
  @override
  late final _Translations$troubleshootPage$lo troubleshootPage = _Translations$troubleshootPage$lo._(_root);
  @override
  late final _Translations$networkInterfacesPage$lo networkInterfacesPage = _Translations$networkInterfacesPage$lo._(_root);
  @override
  late final _Translations$receiveHistoryPage$lo receiveHistoryPage = _Translations$receiveHistoryPage$lo._(_root);
  @override
  late final _Translations$apkPickerPage$lo apkPickerPage = _Translations$apkPickerPage$lo._(_root);
  @override
  late final _Translations$deviceDetailsPage$lo deviceDetailsPage = _Translations$deviceDetailsPage$lo._(_root);
  @override
  late final _Translations$verifyPage$lo verifyPage = _Translations$verifyPage$lo._(_root);
  @override
  late final _Translations$receivePage$lo receivePage = _Translations$receivePage$lo._(_root);
  @override
  late final _Translations$receiveOptionsPage$lo receiveOptionsPage = _Translations$receiveOptionsPage$lo._(_root);
  @override
  late final _Translations$sendPage$lo sendPage = _Translations$sendPage$lo._(_root);
  @override
  late final _Translations$progressPage$lo progressPage = _Translations$progressPage$lo._(_root);
  @override
  late final _Translations$webSharePage$lo webSharePage = _Translations$webSharePage$lo._(_root);
  @override
  late final _Translations$webReceivePage$lo webReceivePage = _Translations$webReceivePage$lo._(_root);
  @override
  late final _Translations$aboutPage$lo aboutPage = _Translations$aboutPage$lo._(_root);
  @override
  late final _Translations$donationPage$lo donationPage = _Translations$donationPage$lo._(_root);
  @override
  late final _Translations$diagnostics$lo diagnostics = _Translations$diagnostics$lo._(_root);
  @override
  late final _Translations$changelogPage$lo changelogPage = _Translations$changelogPage$lo._(_root);
  @override
  late final _Translations$whatsNewPage$lo whatsNewPage = _Translations$whatsNewPage$lo._(_root);
  @override
  late final _Translations$aliasGenerator$lo aliasGenerator = _Translations$aliasGenerator$lo._(_root);
  @override
  late final _Translations$dialogs$lo dialogs = _Translations$dialogs$lo._(_root);
  @override
  late final _Translations$sanitization$lo sanitization = _Translations$sanitization$lo._(_root);
  @override
  late final _Translations$tray$lo tray = _Translations$tray$lo._(_root);
  @override
  late final _Translations$web$lo web = _Translations$web$lo._(_root);
  @override
  late final _Translations$assetPicker$lo assetPicker = _Translations$assetPicker$lo._(_root);
}

// Path: safety
class _Translations$safety$lo extends Translations$safety$en {
  _Translations$safety$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'ຍັງບໍ່ໄດ້ຢືນຢັນອຸປະກອນ';
  @override
  String get review => 'ກວດສອບແຫຼ່ງທີ່ມາກ່ອນຮັບ';
  @override
  String get manual => 'ເປີດຈາກຕົວຈັດການໄຟລ໌';
  @override
  String get manualHint => 'Kaze ບັນທຶກໄຟລ໌ນີ້ແລ້ວ ແຕ່ຈະບໍ່ເປີດໃຫ້ອັດຕະໂນມັດ. ກວດສອບຊື່ ແລະ ແຫຼ່ງທີ່ມາກ່ອນເປີດ.';
}

// Path: failures
class _Translations$failures$lo extends Translations$failures$en {
  _Translations$failures$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'ອັບເດດປະຫວັດບໍ່ໄດ້. ລອງອີກຄັ້ງ.';
  @override
  String get deviceName => 'ອ່ານຊື່ອຸປະກອນບໍ່ໄດ້. ໃສ່ຊື່ ຫຼື ສຸ່ມຊື່ໃໝ່.';
  @override
  String get setting => 'ບັນທຶກການຕັ້ງຄ່ານີ້ບໍ່ໄດ້. ລອງອີກຄັ້ງ.';
  @override
  String get pinLimit => 'ຂໍໃຫ້ຜູ້ຮັບກວດສອບ PIN ແລະ ເລີ່ມບໍລິການຮັບໄຟລ໌ໃໝ່ ກ່ອນສົ່ງອີກຄັ້ງ.';
  @override
  String get clipboardRead => 'ອ່ານຄລິບບອດບໍ່ໄດ້. ສຳເນົາລາຍການໃໝ່ແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get clipboardWrite => 'ອັບເດດຄລິບບອດບໍ່ໄດ້';
  @override
  String get clipboardWriteHint => 'Kaze ໄດ້ຮັບເນື້ອຫາແລ້ວ. ສຳເນົາໄດ້ຈາກໜ້າການໂອນ.';
  @override
  String get clipboardRevoked => 'ປິດການຊິງຄລິບບອດກັບອຸປະກອນນີ້ແລ້ວ. ເລີ່ມການໂອນໃໝ່ເພື່ອສົ່ງຕາມປົກກະຕິ.';
  @override
  String get clipboardMissing => 'ໄຟລ໌ທີ່ສຳເນົາໄວ້ໃຊ້ບໍ່ໄດ້ແລ້ວ. ສຳເນົາອີກຄັ້ງ.';
  @override
  String get unreachable => 'ເຊື່ອມຕໍ່ຫາເຄື່ອງຮັບບໍ່ໄດ້';
  @override
  String get unreachableHint => 'ເຊື່ອມຕໍ່ທັງສອງເຄື່ອງເຂົ້າເຄືອຂ່າຍດຽວກັນ. ເປີດ Kaze ແລະ ເປີດການຮັບໄຟລ໌ໃນອີກເຄື່ອງ.';
  @override
  String get address => 'ເຊື່ອມຕໍ່ຫາອຸປະກອນນີ້ບໍ່ໄດ້';
  @override
  String get addressHint => 'ກວດສອບທີ່ຢູ່ ແລະ ພອດ ແລ້ວເບິ່ງວ່າອີກເຄື່ອງພ້ອມຮັບໄຟລ໌ແລ້ວບໍ.';
  @override
  String get localAddress => 'ທີ່ຢູ່ນີ້ເປັນຂອງເຄື່ອງນີ້';
  @override
  String get localAddressHint => 'ໃສ່ທີ່ຢູ່ຂອງເຄື່ອງທີ່ຕ້ອງການເຊື່ອມຕໍ່.';
  @override
  String get identity => 'ຢືນຢັນຕົວຕົນຂອງອຸປະກອນບໍ່ໄດ້';
  @override
  String get identityHint => 'ກວດສອບລາຍລະອຽດອຸປະກອນກັບອີກຝ່າຍ ແລ້ວເລືອກອຸປະກອນອີກຄັ້ງ.';
  @override
  String get timeout => 'ໝົດເວລາເຊື່ອມຕໍ່';
  @override
  String get timeoutHint => 'ກວດສອບການເຊື່ອມຕໍ່ຂອງທັງສອງເຄື່ອງແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get interrupted => 'ການໂອນຂາດຕອນ';
  @override
  String get interruptedHint => 'ກວດເບິ່ງວ່າໄດ້ຮັບໄຟລ໌ໃດແລ້ວແດ່. ເມື່ອເຊື່ອມຕໍ່ໄດ້ອີກ ຜູ້ສົ່ງສາມາດສົ່ງໄຟລ໌ທີ່ຂາດໄປຄືນໃໝ່.';
  @override
  String get busy => 'ການໂອນຄັ້ງກ່ອນຍັງບໍ່ສິ້ນສຸດ';
  @override
  String get busyHint => 'ລໍຖ້າຈັກໜ້ອຍແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get expired => 'ຄຳຂໍໝົດອາຍຸແລ້ວ';
  @override
  String get expiredHint => 'ຂໍໃຫ້ຜູ້ສົ່ງສົ່ງໄຟລ໌ມາອີກຄັ້ງ.';
  @override
  String get checksum => 'ໄຟລ໌ບໍ່ຜ່ານການກວດສອບ';
  @override
  String get checksumHint => 'ຂໍ້ມູນທີ່ໄດ້ຮັບບໍ່ກົງກັບໄຟລ໌ຕົ້ນສະບັບ. ລອງໂອນອີກຄັ້ງ.';
  @override
  String get storage => 'ພື້ນທີ່ຈັດເກັບບໍ່ພໍ';
  @override
  String get storageHint => 'ເພີ່ມພື້ນທີ່ວ່າງ ຫຼື ເລືອກໂຟລເດີອື່ນ ແລ້ວຂໍໃຫ້ຜູ້ສົ່ງສົ່ງໄຟລ໌ທີ່ຂາດໄປອີກຄັ້ງ.';
  @override
  String get save => 'ບັນທຶກໄຟລ໌ບໍ່ໄດ້';
  @override
  String get saveHint => 'ກວດສອບໂຟລເດີປາຍທາງ ແລະ ສິດໃນການຂຽນໄຟລ໌ ແລ້ວຂໍໃຫ້ຜູ້ສົ່ງລອງອີກຄັ້ງ.';
  @override
  String get unreadable => 'ອ່ານໄຟລ໌ບໍ່ໄດ້';
  @override
  String get unreadableHint => 'ກວດເບິ່ງວ່າໄຟລ໌ຍັງຢູ່ບ່ອນເດີມ ແລ້ວເລືອກອີກຄັ້ງ.';
  @override
  String get send => 'ສົ່ງບໍ່ສຳເລັດ';
  @override
  String get sendHint => 'ກວດສອບໄຟລ໌ທີ່ເລືອກ ແລະ ເຄື່ອງຮັບ ແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get receive => 'ຮັບບໍ່ສຳເລັດ';
  @override
  String get receiveHint => 'ກວດສອບໂຟລເດີປາຍທາງ ແລະ ເຄືອຂ່າຍ ແລ້ວຂໍໃຫ້ຜູ້ສົ່ງລອງອີກຄັ້ງ.';
  @override
  String get notSent => 'ບໍ່ໄດ້ສົ່ງ';
  @override
  String get notReceived => 'ບໍ່ໄດ້ຮັບ';
  @override
  String get unconfirmed => 'ຢືນຢັນຜົນການຮັບບໍ່ໄດ້';
  @override
  String get unconfirmedHint => 'ກວດເບິ່ງໄຟລ໌ຢູ່ເຄື່ອງຮັບກ່ອນສົ່ງຄືນໃໝ່.';
  @override
  String get startup => 'ເປີດ Kaze ບໍ່ໄດ້';
  @override
  String get startupHint => 'ປິດ Kaze ແລ້ວເປີດໃໝ່.';
  @override
  String get receiver => 'ເລີ່ມຮັບໄຟລ໌ບໍ່ໄດ້. ກວດສອບການຕັ້ງຄ່າເຄືອຂ່າຍ ແລະ ພອດ ແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get folder => 'ເປີດໂຟລເດີບໍ່ໄດ້. ກວດເບິ່ງວ່າໂຟລເດີຍັງຢູ່ບ່ອນເດີມບໍ.';
  @override
  String get gallery => 'ເປີດຄັງຮູບບໍ່ໄດ້. ເປີດແອັບຄັງຮູບເພື່ອເບິ່ງລາຍການທີ່ບັນທຶກໄວ້.';
  @override
  String get destination => 'ບັນທຶກໃສ່ໂຟລເດີນີ້ບໍ່ໄດ້. ເລືອກໂຟລເດີອື່ນ.';
  @override
  String get copy => 'ສຳເນົາໃສ່ຄລິບບອດບໍ່ໄດ້. ລອງອີກຄັ້ງ.';
  @override
  String get openLink => 'ເປີດລິ້ງບໍ່ໄດ້. ກວດສອບທີ່ຢູ່ ຫຼື ສຳເນົາໄປເປີດໃນບຣາວເຊີ.';
  @override
  String get logs => 'ໂຫຼດປະຫວັດການເຊື່ອມຕໍ່ບໍ່ໄດ້';
  @override
  String get refreshLogs => 'ໂຫຼດຄືນໃໝ່ບໍ່ໄດ້. ຍັງສະແດງຂໍ້ມູນກ່ອນໜ້າຢູ່.';
  @override
  String get shareLink => 'ກວດສອບເຄືອຂ່າຍ ແລະ ໃຫ້ແນ່ໃຈວ່າເປີດການຮັບໄຟລ໌ແລ້ວ ຈາກນັ້ນລອງອີກຄັ້ງ.';
  @override
  String get share => 'ແບ່ງປັນລາຍການເຫຼົ່ານີ້ບໍ່ໄດ້. ເລືອກໄຟລ໌ ຫຼື ອຸປະກອນອີກຄັ້ງ.';
  @override
  String get favorite => 'ອັບເດດລາຍການໂປດບໍ່ໄດ້. ລອງອີກຄັ້ງ.';
  @override
  String get nickname => 'ບັນທຶກຊື່ຫຼິ້ນບໍ່ໄດ້. ລອງອີກຄັ້ງ.';
  @override
  String get summary => 'ໂອນບໍ່ສຳເລັດ';
}

// Path: general
class _Translations$general$lo extends Translations$general$en {
  _Translations$general$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'ຍອມຮັບ';
  @override
  String get accepted => 'ຍອມຮັບແລ້ວ';
  @override
  String get add => 'ເພີ່ມ';
  @override
  String get advanced => 'ຂັ້ນສູງ';
  @override
  String get cancel => 'ຍົກເລີກ';
  @override
  String get close => 'ປິດ';
  @override
  String get confirm => 'ຢືນຢັນ';
  @override
  String get continueStr => 'ສືບຕໍ່';
  @override
  String get copy => 'ສຳເນົາ';
  @override
  String get copiedToClipboard => 'ສຳເນົາໃສ່ຄລິບບອດແລ້ວ';
  @override
  String get decline => 'ປະຕິເສດ';
  @override
  String get done => 'ຮຽບຮ້ອຍ';
  @override
  String get delete => 'ລຶບ';
  @override
  String get edit => 'ແກ້ໄຂ';
  @override
  String get error => 'ຂໍ້ຜິດພາດ';
  @override
  String get example => 'ຕົວຢ່າງ';
  @override
  String get files => 'ໄຟລ໌';
  @override
  String get finished => 'ສຳເລັດ';
  @override
  String get hide => 'ເຊື່ອງ';
  @override
  String get off => 'ປິດ';
  @override
  String get offline => 'ອອບໄລນ໌';
  @override
  String get on => 'ເປີດ';
  @override
  String get online => 'ອອນໄລນ໌';
  @override
  String get open => 'ເປີດ';
  @override
  String get queue => 'ຄິວ';
  @override
  String get quickSave => 'ບັນທຶກອັດຕະໂນມັດ';
  @override
  String get quickSaveFromFavorites => 'ບັນທຶກອັດຕະໂນມັດຈາກອຸປະກອນໂປດ';
  @override
  String get renamed => 'ປ່ຽນຊື່ແລ້ວ';
  @override
  String get reset => 'ຍົກເລີກການປ່ຽນແປງ';
  @override
  String get restart => 'ເລີ່ມໃໝ່';
  @override
  String get settings => 'ການຕັ້ງຄ່າ';
  @override
  String get skipped => 'ຂ້າມແລ້ວ';
  @override
  String get start => 'ເລີ່ມ';
  @override
  String get stop => 'ຢຸດ';
  @override
  String get save => 'ບັນທຶກ';
  @override
  String get unchanged => 'ບໍ່ປ່ຽນແປງ';
  @override
  String get unknown => 'ບໍ່ຮູ້ຈັກ';
  @override
  String get noItemInClipboard => 'ບໍ່ມີລາຍການໃນຄລິບບອດ.';
}

// Path: receiveTab
class _Translations$receiveTab$lo extends Translations$receiveTab$en {
  _Translations$receiveTab$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ຮັບ';
  @override
  late final _Translations$receiveTab$infoBox$lo infoBox = _Translations$receiveTab$infoBox$lo._(_root);
  @override
  late final _Translations$receiveTab$quickSave$lo quickSave = _Translations$receiveTab$quickSave$lo._(_root);
  @override
  String get link => 'ຮັບຜ່ານລິ້ງ';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$lo extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'ອຸປະກອນໂປດ';
  @override
  String get other => 'ອຸປະກອນອື່ນ';
  @override
  String get missing => 'ບໍ່ພົບ';
  @override
  String offlineGroup({required Object n}) => 'ອຸປະກອນໂປດທີ່ບໍ່ພົບ (${n})';
  @override
  String reconnectFailed({required Object n}) => 'ເຊື່ອມຕໍ່ຫາ ${n} ອຸປະກອນບໍ່ໄດ້';
  @override
  String get reconnect => 'ເຊື່ອມຕໍ່ຄືນ';
  @override
  String get refresh => 'ຄົ້ນຫາອຸປະກອນໂປດທີ່ບໍ່ພົບອີກຄັ້ງ';
  @override
  String get remembered => 'ເມື່ອເຊື່ອມຕໍ່ຄືນ ລະບົບຈະເລືອກອຸປະກອນນີ້ໃຫ້ອີກຄັ້ງ.';
  @override
  String get connect => 'ເຊື່ອມຕໍ່';
  @override
  String get save => 'ເພີ່ມໃສ່ລາຍການໂປດນຳ';
  @override
  String get update => 'ອັບເດດທີ່ຢູ່ແລ້ວເລືອກ';
  @override
  String get removeFavorite => 'ເອົາອອກຈາກລາຍການໂປດ';
  @override
  String get ipRequired => 'ກະລຸນາໃສ່ທີ່ຢູ່ IP.';
  @override
  String get sticky => 'ເມື່ອເຊື່ອມຕໍ່ຄືນ Kaze ຈະກວດສອບວ່າແມ່ນອຸປະກອນເດີມ. ການປ່ຽນທີ່ຢູ່ຈະບໍ່ປ່ຽນອຸປະກອນໃນລາຍການໂປດ.';
  @override
  String get fullAddress => 'ໃສ່ທີ່ຢູ່ IP ເຕັມ';
  @override
  String get shortAddress => 'ໃສ່ສະເພາະເລກຊຸດສຸດທ້າຍຂອງ IP';
  @override
  String get editAddress => 'ແກ້ໄຂທີ່ຢູ່';
  @override
  String get saveAndSelect => 'ເພີ່ມໃສ່ລາຍການໂປດແລ້ວເລືອກ';
  @override
  String get check => 'ກວດສອບອຸປະກອນ';
  @override
  String get checkHint => 'ກວດສອບຊື່ ແລະ ທີ່ຢູ່ອຸປະກອນກ່ອນເພີ່ມໃສ່ລາຍການໂປດ.';
  @override
  String get updateHint => 'ອຸປະກອນນີ້ຢູ່ໃນລາຍການໂປດແລ້ວ. ຊື່ຫຼິ້ນຈະຍັງຄືເກົ່າເມື່ອອັບເດດທີ່ຢູ່.';
}

// Path: sendTab
class _Translations$sendTab$lo extends Translations$sendTab$en {
  _Translations$sendTab$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'ພື້ນທີ່ບໍ່ພໍເພື່ອເພີ່ມລາຍການເຫຼົ່ານີ້. ເພີ່ມພື້ນທີ່ວ່າງໃນເຄື່ອງນີ້ແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get readFailed => 'ອ່ານລາຍການທີ່ເລືອກບໍ່ໄດ້. ກວດເບິ່ງວ່າຍັງໃຊ້ໄດ້ ແລ້ວເລືອກອີກຄັ້ງ.';
  @override
  String get mediaFailed => 'ເປີດຄັງຮູບບໍ່ໄດ້. ລອງອີກຄັ້ງ ຫຼື ເລືອກຈາກໄຟລ໌.';
  @override
  late final _Translations$sendTab$mobile$lo mobile = _Translations$sendTab$mobile$lo._(_root);
  @override
  String get ready => 'ພ້ອມຮັບໄຟລ໌';
  @override
  String get startingReceiver => 'ກຳລັງກຽມຮັບໄຟລ໌';
  @override
  String get replaceContent => 'ປ່ຽນລາຍການທີ່ເລືອກ';
  @override
  String get dropToReplace => 'ປ່ອຍເພື່ອແທນທີ່ລາຍການທີ່ເລືອກໄວ້';
  @override
  String get noDevices => 'ບໍ່ພົບອຸປະກອນໃກ້ຄຽງ';
  @override
  String get chooseDevice => 'ເລືອກອຸປະກອນ';
  @override
  String get connectByIp => 'ເຊື່ອມຕໍ່ດ້ວຍ IP';
  @override
  String get preparingShare => 'ກຳລັງກຽມລາຍການທີ່ແບ່ງປັນ';
  @override
  String get connecting => 'ກຳລັງເຊື່ອມຕໍ່ຫາອຸປະກອນ';
  @override
  String get scanning => 'ກຳລັງຊອກຫາອຸປະກອນໃກ້ຄຽງ…';
  @override
  String get discoveryHint => 'ເປີດ Kaze ໃນທັງສອງເຄື່ອງ ແລ້ວເຊື່ອມຕໍ່ເຂົ້າເຄືອຂ່າຍດຽວກັນ.';
  @override
  String sendTo({required Object device}) => 'ສົ່ງໄປຫາ ${device}';
  @override
  String get ipSuffix => 'ເລກຊຸດສຸດທ້າຍຂອງ IP';
  @override
  String get dropHere => 'ວາງໄຟລ໌ ຫຼື ໂຟລເດີຢູ່ນີ້';
  @override
  String get selectFiles => 'ເລືອກໄຟລ໌';
  @override
  String get receiveHere => 'ຮັບໄຟລ໌ຊຸດຕໍ່ໄປຢູ່ນີ້';
  @override
  String get currentBatch => 'ຮັບຫຼ້າສຸດ';
  @override
  String get nextBatch => 'ໄຟລ໌ຊຸດຕໍ່ໄປຈະບັນທຶກໄວ້ທີ່';
  @override
  String get restoreFolder => 'ໃຊ້ໂຟລເດີເລີ່ມຕົ້ນ';
  @override
  String get invalidFolder => 'ເລືອກໂຟລເດີທີ່ມີຢູ່ແລ້ວໜຶ່ງໂຟລເດີສຳລັບການໂອນຄັ້ງຕໍ່ໄປ.';
  @override
  String get shareFailed => 'ເປີດບາງໄຟລ໌ທີ່ແບ່ງປັນບໍ່ໄດ້. ເລືອກອີກຄັ້ງໃນ Kaze.';
  @override
  String get pickerFailed => 'ເປີດຕົວເລືອກໄຟລ໌ຂອງລະບົບບໍ່ໄດ້. ລອງແບ່ງປັນໄຟລ໌ໄປຫາ Kaze ຈາກຕົວຈັດການໄຟລ໌.';
  @override
  String get unreadableSelection => 'ອ່ານບາງໄຟລ໌ທີ່ເລືອກບໍ່ໄດ້. ເລືອກອີກຄັ້ງ.';
  @override
  String get cameraFailed => 'ຖ່າຍຮູບບໍ່ໄດ້. ລອງອີກຄັ້ງ ຫຼື ເລືອກຈາກອະລະບ້ຳ.';
  @override
  String get transfers => 'ລາຍການໂອນ';
  @override
  String get chooseContent => 'ເລືອກສິ່ງທີ່ຈະສົ່ງ';
  @override
  String get transfer => 'ໂອນ';
  @override
  String get attribution => 'Kaze ພັດທະນາຕໍ່ຈາກ LocalSend ແລະ ດູແລໂດຍ Cedarflake ຢ່າງເປັນເອກະລາດ.';
  @override
  String get title => 'ສົ່ງ';
  @override
  late final _Translations$sendTab$selection$lo selection = _Translations$sendTab$selection$lo._(_root);
  @override
  late final _Translations$sendTab$picker$lo picker = _Translations$sendTab$picker$lo._(_root);
  @override
  String get shareIntentInfo => 'ທ່ານຍັງສາມາດໃຊ້ຄຸນສົມບັດ "ແບ່ງປັນ" ຂອງອຸປະກອນມືຖືຂອງທ່ານ ເພື່ອເລືອກໄຟລ໌ໄດ້ງ່າຍຂຶ້ນ.';
  @override
  String get nearbyDevices => 'ອຸປະກອນໃກ້ຄຽງ';
  @override
  String get thisDevice => 'ອຸປະກອນນີ້';
  @override
  String get scan => 'ຄົ້ນຫາອຸປະກອນ';
  @override
  String get manualSending => 'ສົ່ງດ້ວຍຕົນເອງ';
  @override
  String get sendMode => 'ໂໝດການສົ່ງ';
  @override
  late final _Translations$sendTab$sendModes$lo sendModes = _Translations$sendTab$sendModes$lo._(_root);
  @override
  String get sendModeHelp => 'ຄຳອະທິບາຍ';
  @override
  String get help => 'ກວດເບິ່ງວ່າທັງສອງເຄື່ອງເຊື່ອມຕໍ່ກັບເຄືອຂ່າຍດຽວກັນ.';
  @override
  String get placeItems => 'ວາງລາຍການເພື່ອແບ່ງປັນ.';
}

// Path: settingsTab
class _Translations$settingsTab$lo extends Translations$settingsTab$en {
  _Translations$settingsTab$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ການຕັ້ງຄ່າ';
  @override
  late final _Translations$settingsTab$general$lo general = _Translations$settingsTab$general$lo._(_root);
  @override
  late final _Translations$settingsTab$receive$lo receive = _Translations$settingsTab$receive$lo._(_root);
  @override
  late final _Translations$settingsTab$send$lo send = _Translations$settingsTab$send$lo._(_root);
  @override
  late final _Translations$settingsTab$network$lo network = _Translations$settingsTab$network$lo._(_root);
  @override
  late final _Translations$settingsTab$other$lo other = _Translations$settingsTab$other$lo._(_root);
  @override
  String get advancedSettings => 'ການຕັ້ງຄ່າຂັ້ນສູງ';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$lo extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ແກ້ໄຂບັນຫາ';
  @override
  String get subTitle => 'ປຽບທຽບການຕັ້ງຄ່າເຫຼົ່ານີ້ໃນທັງສອງເຄື່ອງ.';
  @override
  String get solution => 'ວິທີແກ້ໄຂ:';
  @override
  String get fixButton => 'ອະນຸຍາດການເຊື່ອມຕໍ່ຂາເຂົ້າ';
  @override
  late final _Translations$troubleshootPage$firewall$lo firewall = _Translations$troubleshootPage$firewall$lo._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$lo noDiscovery = _Translations$troubleshootPage$noDiscovery$lo._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$lo noConnection = _Translations$troubleshootPage$noConnection$lo._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$lo extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ອິນເຕີເຟສເຄືອຂ່າຍ';
  @override
  String get info => 'ຕາມຄ່າເລີ່ມຕົ້ນ Kaze ໃຊ້ທຸກເຄືອຂ່າຍທີ່ມີ. ເລືອກເຄືອຂ່າຍທີ່ຈະຍົກເວັ້ນ ແລ້ວເລີ່ມບໍລິການຮັບໄຟລ໌ໃໝ່ເພື່ອນຳໃຊ້ການປ່ຽນແປງ.';
  @override
  String get preview => 'ຕົວຢ່າງ';
  @override
  String get whitelist => 'ບັນຊີຂາວ';
  @override
  String get blacklist => 'ບັນຊີດຳ';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$lo extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'ສຳເລັດບາງສ່ວນ';
  @override
  String get timedOut => 'ໝົດເວລາ';
  @override
  String get declined => 'ປະຕິເສດແລ້ວ';
  @override
  String get withdrawn => 'ຖອນຄຳຂໍແລ້ວ';
  @override
  String get canceled => 'ຍົກເລີກແລ້ວ';
  @override
  String get failed => 'ລົ້ມເຫຼວ';
  @override
  String get clipboardFile => 'ໄຟລ໌ຈາກຄລິບບອດ';
  @override
  String get clipboardExpired => 'ໄຟລ໌ຈາກຄລິບບອດໝົດອາຍຸແລ້ວ';
  @override
  String get earlier => 'ບັນທຶກເກົ່າ';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    n,
    one: '1 ລາຍການ',
    other: '${n} ລາຍການ',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    n,
    one: 'ໂອນ 1 ຄັ້ງ',
    other: 'ໂອນ ${n} ຄັ້ງ',
  );
  @override
  String get title => 'ປະຫວັດ';
  @override
  String get openFolder => 'ເປີດໂຟລເດີ';
  @override
  String get deleteHistory => 'ລຶບປະຫວັດ';
  @override
  String get empty => 'ຍັງບໍ່ມີການໂອນ';
  @override
  String get hint => 'ໄຟລ໌ ແລະ ຂໍ້ຄວາມທີ່ສົ່ງ ຫຼື ຮັບ ຈະສະແດງຢູ່ນີ້.';
  @override
  String get disabledHint => 'ເປີດ “ບັນທຶກໃສ່ປະຫວັດ” ໃນການຕັ້ງຄ່າ ເພື່ອເກັບປະຫວັດການໂອນຄັ້ງຕໍ່ໄປ.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$lo entryActions = _Translations$receiveHistoryPage$entryActions$lo._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$lo extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ແອັບ (APK)';
  @override
  String get excludeSystemApps => 'ຍົກເວັ້ນແອັບຂອງລະບົບ';
  @override
  String get excludeAppsWithoutLaunchIntent => 'ຍົກເວັ້ນແອັບທີ່ເປີດບໍ່ໄດ້';
  @override
  String get filters => 'ກັ່ນຕອງແອັບ';
  @override
  String get noResults => 'ບໍ່ພົບແອັບທີ່ກົງກັນ';
  @override
  String get loadFailed => 'ໂຫຼດລາຍການແອັບບໍ່ໄດ້';
  @override
  String apps({required Object n}) => '${n} ແອັບ';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$lo extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'ຊິງຄລິບບອດ';
  @override
  String get clipboardSyncHint =>
      'ເມື່ອເປີດການຊິງໃນທັງສອງເຄື່ອງ ການສົ່ງຈາກ “ຄລິບບອດ” ຈະແທນທີ່ເນື້ອຫາໃນຄລິບບອດຂອງອີກເຄື່ອງ. Kaze ເກັບໄຟລ໌ໄວ້ 24 ຊົ່ວໂມງ.';
  @override
  String get clipboardNotSaved => 'ບັນທຶກການຕັ້ງຄ່າບໍ່ໄດ້. ການຊິງຍັງປິດຢູ່.';
  @override
  String get clipboardRevokePending => 'ປິດການຊິງຊົ່ວຄາວແລ້ວ. ລອງບັນທຶກອີກຄັ້ງກ່ອນເລີ່ມ Kaze ໃໝ່.';
  @override
  String get clipboardUnavailable => 'ຕ້ອງໃຊ້ການເຊື່ອມຕໍ່ທີ່ເຂົ້າລະຫັດ ແລະ ຢືນຢັນຕົວຕົນແລ້ວ.';
  @override
  String get title => 'ລາຍລະອຽດອຸປະກອນ';
  @override
  String get nickname => 'ຊື່ຫຼິ້ນ';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'ສະແດງສະເພາະໃນເຄື່ອງນີ້. ປະໄວ້ວ່າງເພື່ອໃຊ້ຊື່ອຸປະກອນ.';
  @override
  String get favorite => 'ລາຍການໂປດ';
  @override
  String get verify => 'ຢືນຢັນຕົວຕົນຂອງອຸປະກອນ';
  @override
  String get verifyHint => 'ກວດເບິ່ງວ່າໄອຄອນ ຫຼື ລາຍນິ້ວມືດິຈິຕອນຂອງທັງສອງເຄື່ອງກົງກັນບໍ.';
  @override
  late final _Translations$deviceDetailsPage$info$lo info = _Translations$deviceDetailsPage$info$lo._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$lo channels = _Translations$deviceDetailsPage$channels$lo._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$lo logs = _Translations$deviceDetailsPage$logs$lo._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$lo extends Translations$verifyPage$en {
  _Translations$verifyPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ກວດສອບ';
  @override
  String get icons => 'ໄອຄອນ';
  @override
  String get text => 'ຂໍ້ຄວາມ';
  @override
  String get question => 'ມັນເບິ່ງຄືກັນໃນອຸປະກອນອີກເຄື່ອງບໍ?';
}

// Path: receivePage
class _Translations$receivePage$lo extends Translations$receivePage$en {
  _Translations$receivePage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'ຢືນຢັນການຮັບບໍ່ໄດ້. ເລີ່ມບໍລິການຮັບໄຟລ໌ໃໝ່ ແລ້ວຂໍໃຫ້ຜູ້ສົ່ງລອງອີກຄັ້ງ.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    n,
    one: 'ຕ້ອງການສົ່ງໄຟລ໌ໃຫ້ທ່ານ',
    other: 'ຕ້ອງການສົ່ງໄຟລ໌ ${n} ໄຟລ໌ໃຫ້ທ່ານ',
  );
  @override
  String get subTitleMessage => 'ສົ່ງຂໍ້ຄວາມໃຫ້ທ່ານ:';
  @override
  String get subTitleLink => 'ສົ່ງລິ້ງໃຫ້ທ່ານ:';
  @override
  String get canceled => 'ຜູ້ສົ່ງໄດ້ຍົກເລີກຄຳຂໍ.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$lo extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'ບໍ່ຮັບ';
  @override
  String selected({required Object selected, required Object total}) => 'ເລືອກແລ້ວ ${selected} ຈາກ ${total} ລາຍການ';
  @override
  String get title => 'ຕົວເລືອກການຮັບ';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'ໂຟລເດີຂອງແອັບ';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'ປິດອັດຕະໂນມັດເພາະມີໂຟລເດີ.';
}

// Path: sendPage
class _Translations$sendPage$lo extends Translations$sendPage$en {
  _Translations$sendPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'ກຳລັງຄິດໄລ່ checksum (${curr} / ${n})';
  @override
  String get waiting => 'ກຳລັງລໍຖ້າຜູ້ຮັບ';
  @override
  String get rejected => 'ຜູ້ຮັບໄດ້ປະຕິເສດຄຳຂໍ.';
  @override
  String get tooManyAttempts => 'ລອງໃສ່ PIN ຫຼາຍຄັ້ງເກີນໄປ';
  @override
  String get busy => 'ຜູ້ຮັບກຳລັງຫຍຸ້ງກັບຄຳຂໍອື່ນ.';
}

// Path: progressPage
class _Translations$progressPage$lo extends Translations$progressPage$en {
  _Translations$progressPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ໄຟລ໌ທີ່ໄດ້ຮັບ';
  @override
  String get sent => 'ໄຟລ໌ທີ່ສົ່ງແລ້ວ';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    n,
    one: '1 ໄຟລ໌',
    other: '${n} ໄຟລ໌',
  );
  @override
  String get retry => 'ລອງອີກຄັ້ງ';
  @override
  String get titleSending => 'ກຳລັງສົ່ງໄຟລ໌';
  @override
  String get titleReceiving => 'ກຳລັງຮັບໄຟລ໌';
  @override
  String get savedToGallery => 'ບັນທຶກໃສ່ຄັງຮູບແລ້ວ';
  @override
  late final _Translations$progressPage$total$lo total = _Translations$progressPage$total$lo._(_root);
  @override
  late final _Translations$progressPage$remainingTime$lo remainingTime = _Translations$progressPage$remainingTime$lo._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$lo extends Translations$webSharePage$en {
  _Translations$webSharePage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ແບ່ງປັນຜ່ານລິ້ງ';
  @override
  String get loading => 'ກຳລັງກຽມລິ້ງດາວໂຫຼດ';
  @override
  String get stopping => 'ກຳລັງຢຸດແບ່ງປັນຜ່ານລິ້ງ';
  @override
  String get error => 'ກຽມລິ້ງດາວໂຫຼດບໍ່ໄດ້';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    n,
    one: 'ເປີດລິ້ງນີ້ໃນບຣາວເຊີຂອງທ່ານ:',
    other: 'ເປີດໜຶ່ງໃນລິ້ງເຫຼົ່ານີ້ໃນບຣາວເຊີຂອງທ່ານ:',
  );
  @override
  String get requests => 'ຄຳຂໍ';
  @override
  String get noRequests => 'ຍັງບໍ່ມີຄຳຂໍ.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'ຍອມຮັບຄຳຂໍອັດຕະໂນມັດ';
  @override
  String get requirePin => 'ຕ້ອງໃຊ້ PIN';
  @override
  String pinHint({required Object pin}) => 'PIN ຄື "${pin}"';
  @override
  String get encryptionHint => 'Kaze ໃຊ້ໃບຮັບຮອງທີ່ລົງນາມເອງ. ບຣາວເຊີອາດຂໍໃຫ້ທ່ານຢືນຢັນໃບຮັບຮອງນີ້.';
  @override
  String pendingRequests({required Object n}) => 'ຄຳຂໍທີ່ລໍຖ້າ: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$lo extends Translations$webReceivePage$en {
  _Translations$webReceivePage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ຮັບຜ່ານລິ້ງ';
}

// Path: aboutPage
class _Translations$aboutPage$lo extends Translations$aboutPage$en {
  _Translations$aboutPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ກ່ຽວກັບ Kaze';
  @override
  List<String> get description => [
    'Kaze ໃຊ້ສົ່ງໄຟລ໌, ໂຟລເດີ ແລະ ຂໍ້ຄວາມລະຫວ່າງອຸປະກອນໃນເຄືອຂ່າຍທ້ອງຖິ່ນດຽວກັນ ໂດຍບໍ່ຕ້ອງມີບັນຊີ ຫຼື ເຊື່ອມຕໍ່ອິນເຕີເນັດ.',
  ];
  @override
  String get author => 'ຜູ້ຂຽນ';
  @override
  String get contributors => 'ຜູ້ປະກອບສ່ວນ';
  @override
  String get packagers => 'ຜູ້ຈັດແພັກເກັດ';
  @override
  String get translators => 'ຜູ້ແປພາສາ';
  @override
  String get licenses => 'ໃບອະນຸຍາດຊອບແວໂອເພັນຊອດ';
  @override
  String get diagnostics => 'ການວິນິດໄສບັນຫາ';
  @override
  String get project => 'Kaze ໃນ GitHub';
  @override
  String get credits => 'ຂໍຂອບໃຈ LocalSend';
}

// Path: donationPage
class _Translations$donationPage$lo extends Translations$donationPage$en {
  _Translations$donationPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ບໍລິຈາກ';
  @override
  String get info => 'LocalSend ຟຣີ, ໂອເພັນຊອດ ແລະ ບໍ່ມີໂຄສະນາ. ຖ້າທ່ານມັກແອັບນີ້ ທ່ານສາມາດສະໜັບສະໜູນການພັດທະນາດ້ວຍການບໍລິຈາກ.';
  @override
  String donate({required Object amount}) => 'ບໍລິຈາກ ${amount}';
  @override
  String get thanks => 'ຂອບໃຈຫຼາຍໆ!';
  @override
  String get restore => 'ກູ້ຄືນການຊື້';
}

// Path: diagnostics
class _Translations$diagnostics$lo extends Translations$diagnostics$en {
  _Translations$diagnostics$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'ໂໝດດີບັກ';
  @override
  String get portableMode => 'ໂໝດພົກພາ';
  @override
  String get executable => 'ເສັ້ນທາງໄຟລ໌ໂປຣແກຣມ';
  @override
  String get workingDirectory => 'ໂຟນເດີເຮັດວຽກ';
  @override
  String get settingsPath => 'ໄຟລ໌ການຕັ້ງຄ່າ';
  @override
  String get arguments => 'ພາຣາມິເຕີຕອນເລີ່ມ';
  @override
  String get discovery => 'ການຄົ້ນຫາອຸປະກອນ';
  @override
  String get httpLogs => 'ບັນທຶກ HTTP';
  @override
  String get copyLogs => 'ສຳເນົາບັນທຶກທັງໝົດ';
  @override
  String get clearLogs => 'ລ້າງບັນທຶກ';
  @override
  String get clearSettings => 'ລ້າງການຕັ້ງຄ່າ';
  @override
  String get clearWarning => 'ການຕັ້ງຄ່າ, ອຸປະກອນທີ່ມັກ, ປະຫວັດ ແລະ ຕົວຕົນຂອງອຸປະກອນຈະຖືກລຶບ. ຈາກນັ້ນ ໃຫ້ເປີດ Kaze ຄືນໃໝ່.';
  @override
  String get resetIdentity => 'ຣີເຊັດຕົວຕົນຂອງອຸປະກອນ';
  @override
  String get resetWarning => 'Kaze ຈະສ້າງຕົວຕົນໃໝ່ໃຫ້ອຸປະກອນນີ້. ອຸປະກອນອື່ນຈະຕ້ອງຢືນຢັນອີກຄັ້ງ.';
  @override
  String get fingerprint => 'ລາຍນິ້ວມືໃບຢັ້ງຢືນ (SHA-256)';
  @override
  String get certificate => 'ໃບຢັ້ງຢືນ';
  @override
  String get publicKey => 'ກະແຈສາທາລະນະ';
}

// Path: changelogPage
class _Translations$changelogPage$lo extends Translations$changelogPage$en {
  _Translations$changelogPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'ໂຫຼດບັນທຶກການປ່ຽນແປງບໍ່ໄດ້.';
  @override
  String get translation => 'ການແປພາສາ';
  @override
  String get mobile => 'ອຸປະກອນມືຖື';
  @override
  String get desktop => 'ຄອມພິວເຕີ';
  @override
  String get breaking => 'ການປ່ຽນແປງທີ່ບໍ່ເຂົ້າກັບລຸ້ນເກົ່າ';
  @override
  String get other => 'ການປ່ຽນແປງອື່ນໆ';
  @override
  String get fixes => 'ການແກ້ໄຂຂໍ້ຜິດພາດ';
  @override
  String get performance => 'ປະສິດທິພາບ';
  @override
  String get security => 'ຄວາມປອດໄພ';
  @override
  String get features => 'ຄຸນສົມບັດໃໝ່';
  @override
  String get title => 'ບັນທຶກການປ່ຽນແປງ';
  @override
  String get preview => 'Kaze ລຸ້ນທົດລອງ';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'ເລືອກໂຟລເດີໃນ File Explorer ເພື່ອຮັບໄຟລ໌ຊຸດຕໍ່ໄປ.',
      'ແບ່ງປັນຈາກແອັບ Android ຫຼື ເລືອກໄຟລ໌ໃນ Kaze ແລ້ວສົ່ງໄປຫາຫຼາຍເຄື່ອງ.',
      'Kaze ຈະເກັບເວລາແກ້ໄຂເດີມຂອງໄຟລ໌ໄວ້ ຖ້າທັງຕົ້ນທາງ ແລະ ປາຍທາງຮອງຮັບ.',
    ],
    '0.1.0-beta.1': [
      'ອຸປະກອນທີ່ມັກຍັງຄົງສະແດງຢູ່ເຖິງວ່າຈະອອບລາຍ. Kaze ຈະສົ່ງໄຟລ໌ໃຫ້ສະເພາະອຸປະກອນທີ່ເລືອກໄວ້ ແລະ ກຳລັງອອນລາຍຢູ່ເທົ່ານັ້ນ.',
      'ເມື່ອເຊື່ອມຕໍ່ດ້ວຍທີ່ຢູ່ IP ໃຫ້ແຕະຮູບດາວເພື່ອກວດສອບອຸປະກອນ ແລະ ເພີ່ມໃສ່ລາຍການທີ່ມັກ.',
      'ໃນໂທລະສັບ ຫຼື ແທັບເລັດ ໃຫ້ແຕະລູກສອນຂ້າງຊື່ຜູ້ຮັບເພື່ອປ່ຽນອຸປະກອນ ໂດຍບໍ່ຕ້ອງເລືອກໄຟລ໌ໃໝ່.',
      'ຖ້າເປີດບາງໄຟລ໌ທີ່ແບ່ງປັນບໍ່ໄດ້ Kaze ຈະແຈ້ງໃຫ້ທ່ານຮູ້. ທ່ານຍັງສົ່ງໄຟລ໌ທີ່ເຫຼືອໄດ້.',
    ],
    '0.1.0-alpha.8': [
      'ໃນໂທລະສັບ ໃຫ້ແຕະໄອຄອນອຸປະກອນຢູ່ດ້ານເທິງເພື່ອເບິ່ງລາຍລະອຽດເຄືອຂ່າຍ ຫຼື ເປີດ ແລະ ປິດການຮັບໄຟລ໌.',
      'ໃນແຕ່ລະເຄື່ອງ ໃຫ້ເປີດລາຍລະອຽດຂອງອີກເຄື່ອງແລ້ວເປີດ “ຊິງຄລິບບອດ”. ສົ່ງຂໍ້ຄວາມ ຫຼື ໄຟລ໌ທີ່ຮອງຮັບຈາກ “ຄລິບບອດ” ແລ້ວວາງໃນອີກເຄື່ອງ. ການສຳເນົາຢ່າງດຽວຈະບໍ່ສົ່ງຫຍັງໄປ.',
      'ໃນ Windows ເປີດເມນູຮັບໄຟລ໌ເພື່ອກວດເບິ່ງ ຫຼື ຍົກເລີກໂຟລເດີທີ່ເລືອກໄວ້ສຳລັບໄຟລ໌ຊຸດຕໍ່ໄປ. ໂຟລເດີເລີ່ມຕົ້ນຍັງຄົງເດີມ.',
      'ເປີດລາຍການໂອນໃນປະຫວັດເພື່ອເບິ່ງວ່າໄດ້ຮັບໄຟລ໌ໃດແລ້ວແດ່ ເຖິງວ່າຈະຍົກເລີກການໂອນ ຫຼື ໄດ້ຮັບພຽງບາງສ່ວນ.',
      'ຖ້າໂອນບໍ່ສຳເລັດ Kaze ຈະບອກວ່າເກີດຫຍັງຂຶ້ນ ແລະ ທ່ານເຮັດຫຍັງຕໍ່ໄດ້ແດ່.',
      'ດາວໂຫຼດ Kaze CLI ແບບແຍກສຳລັບ Windows, macOS ຫຼື Linux ເພື່ອສົ່ງໄຟລ໌, ໂຟລເດີ ແລະ ຂໍ້ຄວາມຈາກເທີມິນອນ.',
    ],
    '0.1.0-alpha.7': [
      'ໃນແທັບເລັດແບບຖັນດຽວ ເລືອກໄຟລ໌ ແລະ ມີເດຍໄດ້ຢູ່ເທິງລາຍການອຸປະກອນ. ອຸປະກອນໃກ້ຄຽງຈະປາກົດຢູ່ລຸ່ມປຸ່ມເຫຼົ່ານີ້ເມື່ອອອນໄລນ໌.',
      'ໃນມຸມມອງສອງຖັນ ແຕະແຖວອຸປະກອນເພື່ອເລືອກ. ແຕະດາວເພື່ອຈັດການລາຍການໂປດ ຫຼື ປຸ່ມຂໍ້ມູນເພື່ອເບິ່ງລາຍລະອຽດ.',
      'ໃນແທັບເລັດແບບສອງຖັນ ແຕະ “ສົ່ງ” ກ່ອນເລືອກອຸປະກອນເພື່ອເປີດແຜງຜູ້ຮັບ. ເລືອກໜຶ່ງເຄື່ອງຂຶ້ນໄປ ຫຼື ປິດແຜງເພື່ອເກັບສະບັບຮ່າງໄວ້.',
      'ເມື່ອໝຸນແທັບເລັດ ໄຟລ໌ ແລະ ຜູ້ຮັບທີ່ເລືອກໄວ້ຈະຍັງຢູ່ ເຖິງວ່າເປີດລາຍການໂປດຢູ່ກໍຕາມ.',
    ],
    '0.1.0-alpha.6': [
      'ຄລິກ “ສົ່ງ” ໃນຄອມພິວເຕີເພື່ອເລືອກອຸປະກອນໜຶ່ງເຄື່ອງຂຶ້ນໄປ. ຖ້າເລືອກໄວ້ແລ້ວ ການໂອນຈະເລີ່ມທັນທີ. Kaze ຈະຈື່ອຸປະກອນທີ່ເລືອກໄວ້ສຳລັບຊຸດຕໍ່ໄປ.',
      'ຄລິກແຖວອຸປະກອນໃນຄອມພິວເຕີເພື່ອເລືອກ. ໃຊ້ປຸ່ມດາວ ແລະ ປຸ່ມຂໍ້ມູນເພື່ອຈັດການລາຍການໂປດ ຫຼື ເບິ່ງລາຍລະອຽດໂດຍບໍ່ປ່ຽນລາຍການທີ່ເລືອກ.',
      'ໜ້າລາຍລະອຽດອຸປະກອນ, ປະຫວັດ ແລະ ການຕັ້ງຄ່າ ໃຊ້ເອັບເຟັກປ່ຽນໜ້າແບບດຽວກັນ ແລະ ໃຊ້ຕາມການຕັ້ງຄ່າຫຼຸດການເຄື່ອນໄຫວ.',
      'ຕິດຕາມຄວາມຄືບໜ້າຂອງແຕ່ລະໄຟລ໌ໃນຂະນະໂອນ. ເມື່ອປິດໜ້າຜົນການໂອນ ລາຍການທີ່ຍັງບໍ່ໄດ້ສົ່ງຈະຍັງຖືກເລືອກໄວ້.',
      'ເປີດລາຍການໂອນໃນປະຫວັດເພື່ອເບິ່ງໄຟລ໌ໃນຊຸດນັ້ນ. ບັນທຶກເກົ່າທີ່ບໍ່ມີເລກຊຸດຈະສະແດງແຍກຕ່າງຫາກ.',
      'ໃນ Android ສາມາດບັນທຶກໄຟລ໌ທີ່ໄດ້ຮັບໃສ່ໂຟລເດີດາວໂຫຼດຂອງລະບົບ. ຮູບທີ່ແບ່ງປັນຈາກຄັງຮູບຈະເກັບເວລາແກ້ໄຂເດີມໄວ້ຖ້າມີຂໍ້ມູນ.',
      'ໃຊ້ລິ້ງທີ່ແບ່ງປັນເພື່ອດາວໂຫຼດສະເພາະໄຟລ໌ທີ່ເລືອກ ຫຼື ດາວໂຫຼດທັງຊຸດເປັນໄຟລ໌ ZIP.',
      'ເລືອກ APK ຂອງ Android ທີ່ກົງກັບອຸປະກອນເພື່ອຫຼຸດຂະໜາດໄຟລ໌ອັບເດດທີ່ຕ້ອງດາວໂຫຼດ.',
    ],
    '0.1.0-alpha.5': [
      'ຊອກຫາໄອຄອນກະຮອກລາຍໃນຄອມພິວເຕີ ແລະ ໂທລະສັບ.',
      'ລອງໃຊ້ຊຸດສີໝາກກໍ່ໃໝ່ທັງໃນໂໝດແຈ້ງ ຫຼື ມືດ. ເລືອກ Kaze ໃນ ການຕັ້ງຄ່າ → ສີ ເພື່ອປ່ຽນຈາກສີຂອງລະບົບ ຫຼື ສີທີ່ກຳນົດເອງ.',
      'ໃນ Android ທ່ານຈະເຫັນກະຮອກລາຍໃນໄອຄອນຕາມຮູບແບບສີ, ການຕັ້ງຄ່າດ່ວນ ແລະ ການແຈ້ງເຕືອນການໂອນ.',
      'ໃນ macOS ໄອຄອນໃນ Dock ຈະລ້າງຜົນຄັ້ງກ່ອນເມື່ອປິດໜ້າຜົນການໂອນ ຫຼື ເລີ່ມການໂອນໃໝ່.',
    ],
    '0.1.0-alpha.4': [
      'ເມື່ອຖືໂທລະສັບຕາມແນວນອນ ໄຟລ໌ ແລະ ອຸປະກອນໃກ້ຄຽງຈະສະແດງຄຽງກັນ. ຍັງແຕະປຸ່ມສົ່ງໄດ້ໃນຂະນະເລື່ອນເບິ່ງໄຟລ໌.',
      'ໝຸນແທັບເລັດ ຫຼື ປັບຂະໜາດໜ້າຈໍແບບແບ່ງໄດ້ໂດຍບໍ່ເສຍໄຟລ໌ ແລະ ອຸປະກອນທີ່ເລືອກໄວ້. ໜ້າຕ່າງກວ້າງຈະສະແດງສອງຖັນ.',
      'ເລື່ອນເບິ່ງຮູບທີ່ແບ່ງປັນຈາກ Android ໄດ້ໃນຂະນະທີ່ໂຫຼດຮູບຕົວຢ່າງຂະໜາດນ້ອຍຢູ່ເບື້ອງຫຼັງ.',
      'ເມື່ອປິດແຜງແບ່ງປັນ ຈະບໍ່ເຫັນອຸປະກອນອື່ນ ຫຼື ໜ້າຈໍວ່າງຂອງ Kaze ປາກົດຂຶ້ນຊົ່ວຄາວອີກ.',
      'ຊື່ໄຟລ໌ຍາວຍັງຄົງຢູ່ໃນແຖວດຽວເມື່ອກວດເບິ່ງໄຟລ໌ທີ່ສົ່ງເຂົ້າມາ.',
    ],
    '0.1.0-alpha.3': [
      'ຕິດຕາມຄວາມຄືບໜ້າໃນໜ້າການໂອນ ແລະ ເປີດໂຟລເດີປາຍທາງຈາກແຖວອຸປະກອນ.',
      'ກວດເບິ່ງໄຟລ໌, ຂໍ້ຄວາມ ແລະ ລິ້ງທີ່ສົ່ງເຂົ້າມາໃນໜ້າການໂອນ. ເມື່ອແລ້ວຈະກັບໄປຫາລາຍການທີ່ເລືອກໄວ້ກ່ອນໜ້າ.',
      'ເມື່ອແບ່ງປັນຈາກແອັບ Android ອື່ນ ທ່ານຍັງເຫັນແອັບຕົ້ນທາງຢູ່ດ້ານຫຼັງແຜງຂອງ Kaze.',
      'ຊອກຫາ Kaze ໃນເມນູ “ສົ່ງໄປຫາ” ຂອງ File Explorer.',
    ],
    '0.1.0-alpha.2': [
      'ອຸປະກອນໃກ້ຄຽງ ແລະ ໄຟລ໌ທີ່ເລືອກຈະຍັງສະແດງຄຽງກັນເມື່ອປັບຂະໜາດ, ຂະຫຍາຍເຕັມຈໍ ຫຼື ຄືນຂະໜາດໜ້າຕ່າງໃນຄອມພິວເຕີ.',
      'ເປີດ “ຈື່ຂະໜາດ ແລະ ຕຳແໜ່ງໜ້າຕ່າງ” ໃນການຕັ້ງຄ່າ ເພື່ອໃຫ້ Kaze ເປີດຄືນດ້ວຍຂະໜາດໜ້າຕ່າງປົກກະຕິຄັ້ງຫຼ້າສຸດ.',
    ],
    '0.1.0-alpha.1': [
      'ສົ່ງໄຟລ໌ຈາກຄອມພິວເຕີ ຫຼື ເລືອກໂຟລເດີເພື່ອຮັບໄຟລ໌ຊຸດຕໍ່ໄປ.',
      'ແບ່ງປັນຈາກແອັບໃນໂທລະສັບ, ກວດເບິ່ງລາຍການທີ່ເລືອກ ແລ້ວເລືອກອຸປະກອນໜຶ່ງເຄື່ອງຂຶ້ນໄປ.',
      'Kaze ຈະເກັບເວລາແກ້ໄຂເດີມຂອງໄຟລ໌ໄວ້ ຖ້າທັງຕົ້ນທາງ ແລະ ປາຍທາງຮອງຮັບ.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$lo extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'ມີຫຍັງໃໝ່ໃນ ${version}';
  @override
  late final _Translations$whatsNewPage$changes$lo changes = _Translations$whatsNewPage$changes$lo._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$lo extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'ໜ້າຮັກ',
    'ສວຍງາມ',
    'ໃຫຍ່',
    'ສະຫວ່າງ',
    'ສະອາດ',
    'ສະຫຼາດ',
    'ເທ່',
    'ໜ້າເອັນດູ',
    'ຫຼັກແຫຼມ',
    'ມຸ່ງໝັ້ນ',
    'ກະຕືລືລົ້ນ',
    'ມີປະສິດທິພາບ',
    'ມະຫັດສະຈັນ',
    'ໄວ',
    'ດີ',
    'ສົດ',
    'ດີງາມ',
    'ງົດງາມ',
    'ຍອດຢ້ຽມ',
    'ຫຼໍ່',
    'ຮ້ອນ',
    'ໃຈດີ',
    'ຮັກແພງ',
    'ລຶກລັບ',
    'ເປັນລະບຽບ',
    'ອ່ອນໂຍນ',
    'ອົດທົນ',
    'ສວຍ',
    'ຊົງພະລັງ',
    'ຮັ່ງມີ',
    'ລັບ',
    'ຫົວດີ',
    'ໜັກແໜ້ນ',
    'ພິເສດ',
    'ມີຍຸດທະສາດ',
    'ແຂງແຮງ',
    'ຮຽບຮ້ອຍ',
    'ມີປັນຍາ',
  ];
  @override
  List<String> get fruits => [
    'ໝາກແອບເປີ້ນ',
    'ໝາກອາໂວກາໂດ',
    'ໝາກກ້ວຍ',
    'ໝາກແບລກເບີຣີ',
    'ໝາກບລູເບີຣີ',
    'ບຣັອກໂຄລີ',
    'ໝາກກາລົດ',
    'ໝາກເຊີຣີ',
    'ໝາກພ້າວ',
    'ໝາກອະງຸ່ນ',
    'ໝາກນາວ',
    'ຜັກສະຫຼັດ',
    'ໝາກມ່ວງ',
    'ໝາກໂມ',
    'ເຫັດ',
    'ຫົວຜັກບົ່ວ',
    'ໝາກກ້ຽງ',
    'ໝາກຫຸ່ງ',
    'ໝາກພີດ',
    'ໝາກແພຣ໌',
    'ໝາກນັດ',
    'ມັນຝຣັ່ງ',
    'ໝາກອຶ',
    'ໝາກຣາສເບີຣີ',
    'ໝາກສະຕໍເບີຣີ',
    'ໝາກເລ່ນ',
  ];
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class _Translations$dialogs$lo extends Translations$dialogs$en {
  _Translations$dialogs$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$lo addFile = _Translations$dialogs$addFile$lo._(_root);
  @override
  late final _Translations$dialogs$openFile$lo openFile = _Translations$dialogs$openFile$lo._(_root);
  @override
  late final _Translations$dialogs$addressInput$lo addressInput = _Translations$dialogs$addressInput$lo._(_root);
  @override
  late final _Translations$dialogs$cancelSession$lo cancelSession = _Translations$dialogs$cancelSession$lo._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$lo cannotOpenFile = _Translations$dialogs$cannotOpenFile$lo._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$lo encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$lo._(_root);
  @override
  late final _Translations$dialogs$errorDialog$lo errorDialog = _Translations$dialogs$errorDialog$lo._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$lo favoriteDialog = _Translations$dialogs$favoriteDialog$lo._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$lo favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$lo._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$lo favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$lo._(_root);
  @override
  late final _Translations$dialogs$fileInfo$lo fileInfo = _Translations$dialogs$fileInfo$lo._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$lo fileNameInput = _Translations$dialogs$fileNameInput$lo._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$lo historyClearDialog = _Translations$dialogs$historyClearDialog$lo._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$lo localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$lo._(_root);
  @override
  late final _Translations$dialogs$messageInput$lo messageInput = _Translations$dialogs$messageInput$lo._(_root);
  @override
  late final _Translations$dialogs$noFiles$lo noFiles = _Translations$dialogs$noFiles$lo._(_root);
  @override
  late final _Translations$dialogs$noPermission$lo noPermission = _Translations$dialogs$noPermission$lo._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$lo notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$lo._(_root);
  @override
  late final _Translations$dialogs$qr$lo qr = _Translations$dialogs$qr$lo._(_root);
  @override
  late final _Translations$dialogs$quickActions$lo quickActions = _Translations$dialogs$quickActions$lo._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$lo quickSaveNotice = _Translations$dialogs$quickSaveNotice$lo._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$lo quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$lo._(_root);
  @override
  late final _Translations$dialogs$pin$lo pin = _Translations$dialogs$pin$lo._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$lo sendModeHelp = _Translations$dialogs$sendModeHelp$lo._(_root);
  @override
  late final _Translations$dialogs$zoom$lo zoom = _Translations$dialogs$zoom$lo._(_root);
}

// Path: sanitization
class _Translations$sanitization$lo extends Translations$sanitization$en {
  _Translations$sanitization$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ຊື່ໄຟລ໌ຫ້າມວ່າງເປົ່າ';
  @override
  String get invalid => 'ຊື່ໄຟລ໌ມີຕົວອັກສອນທີ່ບໍ່ຖືກຕ້ອງ';
}

// Path: tray
class _Translations$tray$lo extends Translations$tray$en {
  _Translations$tray$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'ອອກຈາກ Kaze';
  @override
  String get closeWindows => 'ອອກ';
}

// Path: web
class _Translations$web$lo extends Translations$web$en {
  _Translations$web$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'ໃສ່ PIN';
  @override
  String get invalidPin => 'PIN ບໍ່ຖືກຕ້ອງ';
  @override
  String get tooManyAttempts => 'ພະຍາຍາມຫຼາຍເກີນໄປ';
  @override
  String get rejected => 'ຖືກປະຕິເສດ';
  @override
  String get files => 'ໄຟລ໌';
  @override
  String get fileName => 'ຊື່ໄຟລ໌';
  @override
  String get size => 'ຂະໜາດ';
}

// Path: assetPicker
class _Translations$assetPicker$lo extends Translations$assetPicker$en {
  _Translations$assetPicker$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'ຢືນຢັນ';
  @override
  String get cancel => 'ຍົກເລີກ';
  @override
  String get edit => 'ແກ້ໄຂ';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'ໂຫຼດລົ້ມແຫຼວ';
  @override
  String get original => 'ຕົ້ນສະບັບ';
  @override
  String get preview => 'ຕົວຢ່າງ';
  @override
  String get select => 'ເລືອກ';
  @override
  String get emptyList => 'ລາຍການວ່າງເປົ່າ';
  @override
  String get unSupportedAssetType => 'ບໍ່ຮອງຮັບປະເພດໄຟລ໌ນີ້.';
  @override
  String get unableToAccessAll => 'ບໍ່ສາມາດເຂົ້າເຖິງໄຟລ໌ທັງໝົດໃນອຸປະກອນ';
  @override
  String get viewingLimitedAssetsTip => 'ເບິ່ງໄດ້ສະເພາະໄຟລ໌ ແລະ ອະລະບ້ຳທີ່ແອັບເຂົ້າເຖິງໄດ້.';
  @override
  String get changeAccessibleLimitedAssets => 'ຄລິກເພື່ອອັບເດດໄຟລ໌ທີ່ເຂົ້າເຖິງໄດ້';
  @override
  String get accessAllTip => 'ແອັບເຂົ້າເຖິງໄດ້ພຽງບາງໄຟລ໌ໃນອຸປະກອນເທົ່ານັ້ນ. ໃຫ້ໄປທີ່ການຕັ້ງຄ່າລະບົບ ແລ້ວອະນຸຍາດໃຫ້ແອັບເຂົ້າເຖິງມີເດຍທັງໝົດໃນອຸປະກອນ.';
  @override
  String get goToSystemSettings => 'ໄປທີ່ການຕັ້ງຄ່າລະບົບ';
  @override
  String get accessLimitedAssets => 'ສືບຕໍ່ດ້ວຍການເຂົ້າເຖິງແບບຈຳກັດ';
  @override
  String get accessiblePathName => 'ໄຟລ໌ທີ່ເຂົ້າເຖິງໄດ້';
  @override
  String get sTypeAudioLabel => 'ສຽງ';
  @override
  String get sTypeImageLabel => 'ຮູບພາບ';
  @override
  String get sTypeVideoLabel => 'ວິດີໂອ';
  @override
  String get sTypeOtherLabel => 'ມີເດຍອື່ນໆ';
  @override
  String get sActionPlayHint => 'ຫຼິ້ນ';
  @override
  String get sActionPreviewHint => 'ຕົວຢ່າງ';
  @override
  String get sActionSelectHint => 'ເລືອກ';
  @override
  String get sActionSwitchPathLabel => 'ປ່ຽນເສັ້ນທາງ';
  @override
  String get sActionUseCameraHint => 'ໃຊ້ກ້ອງ';
  @override
  String get sNameDurationLabel => 'ໄລຍະເວລາ';
  @override
  String get sUnitAssetCountLabel => 'ຈຳນວນ';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$lo extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'ພອດ:';
  @override
  String get alias => 'ຊື່ອຸປະກອນ:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$lo extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'ຖາມທຸກຄັ້ງ';
  @override
  String get favorites => 'ສະເພາະອຸປະກອນໂປດ';
  @override
  String get on => 'ທຸກອຸປະກອນ';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$lo extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'ເລືອກເນື້ອຫາ';
  @override
  String get contentHint => 'ໄຟລ໌, ໂຟລເດີ, ຮູບພາບ ຫຼື ຂໍ້ຄວາມ';
  @override
  String get receiverOff => 'ປິດການຮັບໄຟລ໌ແລ້ວ';
  @override
  String get stoppingReceiver => 'ກຳລັງປິດການຮັບໄຟລ໌';
  @override
  String get receiverInUse => 'ປ່ຽນຄ່ານີ້ໄດ້ເມື່ອໂອນ ແລະ ແບ່ງປັນສຳເລັດແລ້ວ.';
  @override
  String get receiverChanged => 'ສະຖານະການຮັບໄຟລ໌ປ່ຽນແລ້ວ. ກວດສອບແລ້ວລອງອີກຄັ້ງ.';
  @override
  String get receiverStopFailed => 'ຢືນຢັນບໍ່ໄດ້ວ່າປິດການຮັບໄຟລ໌ແລ້ວຫຼືບໍ່.';
  @override
  String selected({required Object n}) => 'ເລືອກແລ້ວ ${n} ລາຍການ';
  @override
  String get clear => 'ລ້າງ';
  @override
  String get cleared => 'ລ້າງລາຍການທີ່ເລືອກແລ້ວ';
  @override
  String get undo => 'ຍ້ອນກັບ';
  @override
  String get newDevice => 'ເພີ່ມອຸປະກອນ';
  @override
  String get to => 'ສົ່ງໄປຫາ';
  @override
  String several({required Object n}) => 'ສົ່ງໄປຫາ ${n} ເຄື່ອງ';
  @override
  String get link => 'ລິ້ງ';
  @override
  String get browse => 'ຊອກຫາໄຟລ໌';
  @override
  String get browseHint => 'ເລືອກຫຼາຍໄຟລ໌ດ້ວຍຕົວເລືອກໄຟລ໌ຂອງລະບົບ';
  @override
  String get folder => 'ເລືອກໂຟລເດີ';
  @override
  String get folderHint => 'ລວມໄຟລ໌ໃນໂຟລເດີຍ່ອຍ';
  @override
  String get emptyFolder => 'ໂຟລເດີນີ້ບໍ່ມີໄຟລ໌ທີ່ສົ່ງໄດ້.';
  @override
  String get receive => 'ຮັບໄຟລ໌ບໍ?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$lo extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'ພ້ອມສົ່ງ';
  @override
  String get empty => 'ຍັງບໍ່ໄດ້ເລືອກຫຍັງ';
  @override
  String pasteHint({required Object shortcut}) => 'ກົດ ${shortcut} ເພື່ອວາງໄຟລ໌, ຮູບພາບ ຫຼື ຂໍ້ຄວາມ';
  @override
  String get remove => 'ເອົາອອກຈາກລາຍການທີ່ເລືອກ';
  @override
  String get clear => 'ລ້າງລາຍການທີ່ເລືອກ';
  @override
  String get title => 'ລາຍການທີ່ເລືອກ';
  @override
  String files({required Object files}) => 'ເລືອກແລ້ວ ${files} ໄຟລ໌';
  @override
  String size({required Object size}) => 'ຂະໜາດ: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$lo extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'ກ້ອງ';
  @override
  String get albums => 'ອະລະບ້ຳ';
  @override
  String get images => 'ຮູບພາບ';
  @override
  String get audio => 'ສຽງ';
  @override
  String get videos => 'ວິດີໂອ';
  @override
  String get otherFiles => 'ໄຟລ໌ອື່ນໆ';
  @override
  String get file => 'ໄຟລ໌';
  @override
  String get folder => 'ໂຟລເດີ';
  @override
  String get media => 'ມີເດຍ';
  @override
  String get text => 'ຂໍ້ຄວາມ';
  @override
  String get app => 'ແອັບ';
  @override
  String get clipboard => 'ຄລິບບອດ';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$lo extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'ຜູ້ຮັບຄົນດຽວ';
  @override
  String get multiple => 'ຜູ້ຮັບຫຼາຍຄົນ';
  @override
  String get link => 'ແບ່ງປັນຜ່ານລິ້ງ';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$lo extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ທົ່ວໄປ';
  @override
  String get brightness => 'ຮູບແບບ';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$lo brightnessOptions = _Translations$settingsTab$general$brightnessOptions$lo._(
    _root,
  );
  @override
  String get color => 'ສີ';
  @override
  late final _Translations$settingsTab$general$colorOptions$lo colorOptions = _Translations$settingsTab$general$colorOptions$lo._(_root);
  @override
  String get language => 'ພາສາ';
  @override
  late final _Translations$settingsTab$general$languageOptions$lo languageOptions = _Translations$settingsTab$general$languageOptions$lo._(_root);
  @override
  String get saveWindowPlacement => 'ບັນທຶກຕຳແໜ່ງໜ້າຕ່າງຫຼັງອອກຈາກໂປຣແກຣມ';
  @override
  String get saveWindowPlacementWindows => 'ຈື່ຂະໜາດ ແລະ ຕຳແໜ່ງໜ້າຕ່າງ';
  @override
  String get alwaysOnTop => 'ຢູ່ເທິງສຸດສະເໝີ';
  @override
  String get alwaysOnTopUnavailable => 'ບໍ່ຮອງຮັບໃນ Wayland';
  @override
  String get minimizeToTray => 'ຫຍໍ້ໄປທີ່ຖາດລະບົບ ຫຼື ແຖບເມນູເມື່ອປິດ';
  @override
  String get launchAtStartup => 'ເປີດອັດຕະໂນມັດຫຼັງເຂົ້າສູ່ລະບົບ';
  @override
  String get launchMinimized => 'ເປີດອັດຕະໂນມັດ: ເລີ່ມແບບເຊື່ອງ';
  @override
  String get showInContextMenu => 'ສະແດງ Kaze ໃນເມນູຂອງ File Explorer';
  @override
  String get contextMenuHint => 'ຄລິກຂວາທີ່ໄຟລ໌ແລ້ວເລືອກ ສົ່ງໄປຫາ → Kaze. ຖ້າຕ້ອງການຮັບໄຟລ໌ໃນໂຟລເດີໃດ ໃຫ້ຄລິກຂວາທີ່ບ່ອນວ່າງໃນໂຟລເດີນັ້ນ.';
  @override
  String get softwareRendering => 'ສະແດງຜົນດ້ວຍຊອບແວ';
  @override
  String get softwareRenderingDescription => 'ໃຊ້ເມື່ອໜ້າຕ່າງວ່າງເປົ່າ, ສະແດງຜົນຜິດປົກກະຕິ ຫຼື ປິດເອງເມື່ອເລີ່ມ. ມີຜົນຫຼັງຈາກເລີ່ມໃໝ່.';
  @override
  String get animations => 'ອະນິເມຊັນ';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$lo extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ຮັບ';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'ສຳເລັດອັດຕະໂນມັດ';
  @override
  String get destination => 'ບັນທຶກໄປໃສ່ໂຟລເດີ';
  @override
  String get downloads => 'ດາວໂຫຼດ';
  @override
  String get saveToGallery => 'ບັນທຶກມີເດຍໃສ່ຄັງຮູບ';
  @override
  String get saveToHistory => 'ບັນທຶກໃສ່ປະຫວັດ';
  @override
  String get verifyChecksums => 'ກວດສອບ checksum ເມື່ອຮັບໄຟລ໌';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$lo extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ສົ່ງ';
  @override
  String get shareViaLinkAutoAccept => 'ຍອມຮັບຄຳຂໍອັດຕະໂນມັດໃນໂໝດ "ແບ່ງປັນຜ່ານລິ້ງ"';
  @override
  String get createChecksums => 'ສ້າງ checksum ເມື່ອສົ່ງໄຟລ໌';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$lo extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ເຄືອຂ່າຍ';
  @override
  String get needRestart => 'ເລີ່ມບໍລິການຮັບໄຟລ໌ໃໝ່ເພື່ອນຳໃຊ້ການປ່ຽນແປງ';
  @override
  String get server => 'ບໍລິການຮັບໄຟລ໌';
  @override
  String get alias => 'ຊື່ອຸປະກອນ';
  @override
  String get deviceType => 'ປະເພດອຸປະກອນ';
  @override
  late final _Translations$settingsTab$network$deviceTypes$lo deviceTypes = _Translations$settingsTab$network$deviceTypes$lo._(_root);
  @override
  String get deviceModel => 'ລຸ້ນອຸປະກອນ';
  @override
  String get port => 'ພອດ';
  @override
  String get network => 'ເຄືອຂ່າຍ';
  @override
  late final _Translations$settingsTab$network$networkOptions$lo networkOptions = _Translations$settingsTab$network$networkOptions$lo._(_root);
  @override
  String get discoveryTimeout => 'ເວລາຄົ້ນຫາອຸປະກອນ (ມິນລິວິນາທີ)';
  @override
  String get invalidTimeout => 'ໃສ່ເວລາເປັນຈຳນວນເຕັມທີ່ຫຼາຍກວ່າ 0 ໃນຫົວໜ່ວຍມິນລິວິນາທີ.';
  @override
  String get useSystemName => 'ໃຊ້ຊື່ລະບົບ';
  @override
  String get generateRandomAlias => 'ສຸ່ມຊື່ອຸປະກອນ';
  @override
  String portWarning({required Object defaultPort}) =>
      'ທ່ານອາດຈະບໍ່ຖືກກວດພົບໂດຍອຸປະກອນອື່ນ ເພາະທ່ານໃຊ້ພອດແບບກຳນົດເອງ. (ຄ່າເລີ່ມຕົ້ນ: ${defaultPort})';
  @override
  String get encryption => 'ການເຂົ້າລະຫັດ';
  @override
  String get multicastGroup => 'ທີ່ຢູ່ multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'ທ່ານອາດຈະບໍ່ຖືກກວດພົບໂດຍອຸປະກອນອື່ນ ເພາະທ່ານໃຊ້ທີ່ຢູ່ multicast ແບບກຳນົດເອງ. (ຄ່າເລີ່ມຕົ້ນ: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$lo extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ອື່ນໆ';
  @override
  String get support => 'ສະໜັບສະໜູນ LocalSend';
  @override
  String get donate => 'ບໍລິຈາກ';
  @override
  String get privacyPolicy => 'ນະໂຍບາຍຄວາມເປັນສ່ວນຕົວ';
  @override
  String get termsOfUse => 'ເງື່ອນໄຂການໃຊ້ງານ';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$lo extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'ດຳເນີນການບໍ່ສຳເລັດ. ກວດສອບສິດ ຫຼື ການຕັ້ງຄ່າໄຟວໍດ້ວຍຕົນເອງ.';
  @override
  String confirm({required Object port}) =>
      'ກົດເຫຼົ່ານີ້ອະນຸຍາດໃຫ້ເຊື່ອມຕໍ່ TCP ແລະ UDP ຂາເຂົ້າຜ່ານພອດ ${port} ໃນທຸກໂປຣໄຟລ໌ເຄືອຂ່າຍ. Windows ຈະຂໍສິດຜູ້ດູແລລະບົບ.';
  @override
  String get preview => 'ກວດສອບຄຳສັ່ງໄຟວໍ';
  @override
  String get symptom => 'ສົ່ງໄດ້ແຕ່ຮັບບໍ່ໄດ້';
  @override
  String solution({required Object port}) => 'ກວດເບິ່ງວ່າໄຟວໍອະນຸຍາດໃຫ້ Kaze ຮັບການເຊື່ອມຕໍ່ TCP ແລະ UDP ຜ່ານພອດ ${port} ຫຼືບໍ່.';
  @override
  String get openFirewall => 'ເປີດການຕັ້ງຄ່າໄຟວໍ';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$lo extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ຊອກຫາອຸປະກອນບໍ່ພົບ';
  @override
  String get solution =>
      'ເຊື່ອມຕໍ່ທັງສອງເຄື່ອງເຂົ້າເຄືອຂ່າຍທ້ອງຖິ່ນດຽວກັນ. ປຽບທຽບພອດ, ທີ່ຢູ່ multicast ແລະ ການຕັ້ງຄ່າເຂົ້າລະຫັດ. ທ່ານຍັງເຊື່ອມຕໍ່ດ້ວຍທີ່ຢູ່ IP ຈາກລາຍການອຸປະກອນໄດ້.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$lo extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ທັງສອງເຄື່ອງເຊື່ອມຕໍ່ຫາກັນບໍ່ໄດ້';
  @override
  String get solution =>
      'ກວດເບິ່ງວ່າທັງສອງເຄື່ອງເປີດການຮັບໄຟລ໌ແລ້ວ. ບາງເຄືອຂ່າຍສຳລັບແຂກແຍກອຸປະກອນອອກຈາກກັນ. ລອງໃຊ້ເຄືອຂ່າຍທີ່ໃຫ້ອຸປະກອນສື່ສານກັນໄດ້.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$lo extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'ເປີດໄຟລ໌';
  @override
  String get showInFolder => 'ສະແດງໃນໂຟລເດີ';
  @override
  String get info => 'ຂໍ້ມູນ';
  @override
  String get deleteFromHistory => 'ລຶບອອກຈາກປະຫວັດ';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$lo extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'ຊື່';
  @override
  String get version => 'ເວີຊັນ';
  @override
  String protocol({required Object version}) => 'ໂປຣໂຕຄໍ v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$lo extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ລາຍລະອຽດການເຊື່ອມຕໍ່';
  @override
  String get copy => 'ສຳເນົາທີ່ຢູ່ ແລະ ພອດ';
  @override
  String get encrypted => 'ການເຊື່ອມຕໍ່ທີ່ເຂົ້າລະຫັດ';
  @override
  String get unencrypted => 'ການເຊື່ອມຕໍ່ທີ່ບໍ່ເຂົ້າລະຫັດ';
  @override
  String get mixed => 'ບາງທີ່ຢູ່ບໍ່ໄດ້ເຂົ້າລະຫັດ';
  @override
  String get unavailable => 'ບໍ່ມີທີ່ຢູ່ໃນເຄືອຂ່າຍທ້ອງຖິ່ນ';
  @override
  String get you => 'ທ່ານ';
  @override
  String get outgoing => 'ຈາກເຄື່ອງນີ້';
  @override
  String get incoming => 'ຈາກອີກເຄື່ອງ';
  @override
  String get unreachable => 'ເຊື່ອມຕໍ່ຫາທີ່ຢູ່ໃດກໍບໍ່ໄດ້';
  @override
  String get works => 'ໃຊ້ໄດ້';
  @override
  String get notTested => 'ຍັງບໍ່ໄດ້ທົດສອບ';
  @override
  String get failed => 'ລົ້ມເຫຼວ';
  @override
  String get notSeen => 'ຍັງບໍ່ພົບ';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$lo extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ປະຫວັດການເຊື່ອມຕໍ່';
  @override
  String get empty => 'ຍັງບໍ່ມີປະຫວັດການເຊື່ອມຕໍ່.';
  @override
  String get refresh => 'ໂຫຼດປະຫວັດຄືນໃໝ່';
  @override
  String get copy => 'ສຳເນົາປະຫວັດການເຊື່ອມຕໍ່';
  @override
  String outbound({required Object protocol, required Object host}) => 'ເຊື່ອມຕໍ່ສຳເລັດຜ່ານ ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'ບໍ່ສາມາດເຊື່ອມຕໍ່ຜ່ານ ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'ອີກຝ່າຍເຊື່ອມຕໍ່ມາຜ່ານ ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'ໄດ້ຮັບປະກາດ multicast (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$lo extends Translations$progressPage$total$en {
  _Translations$progressPage$total$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$lo title = _Translations$progressPage$total$title$lo._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ໄຟລ໌: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'ຂະໜາດ: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'ຄວາມໄວ: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$lo extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    m,
    other: '${m} ນາທີ',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('lo'))(
    h,
    other: '${h} ຊົ່ວໂມງ',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$lo extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$lo v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$lo._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$lo extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ເພີ່ມໃສ່ການເລືອກ';
  @override
  String get content => 'ທ່ານຕ້ອງການເພີ່ມຫຍັງ?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$lo extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ເປີດໄຟລ໌';
  @override
  String get content => 'ທ່ານຕ້ອງການເປີດໄຟລ໌ທີ່ໄດ້ຮັບບໍ?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$lo extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ເຊື່ອມຕໍ່ຫາອຸປະກອນ';
  @override
  String get hashtag => 'ແຮັຊແທັກ';
  @override
  String get ip => 'ທີ່ຢູ່ IP';
  @override
  String get recentlyUsed => 'ໃຊ້ຫຼ້າສຸດ: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$lo extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ຢຸດການໂອນຄັ້ງນີ້ບໍ?';
  @override
  String get content => 'ໄຟລ໌ທີ່ຍັງໂອນບໍ່ແລ້ວຈະຕ້ອງສົ່ງໃໝ່.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$lo extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ບໍ່ສາມາດເປີດໄຟລ໌';
  @override
  String content({required Object file}) => 'ກວດເບິ່ງວ່າ “${file}” ຖືກຍ້າຍ, ປ່ຽນຊື່ ຫຼື ລຶບໄປແລ້ວບໍ.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$lo extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ປິດການເຂົ້າລະຫັດແລ້ວ';
  @override
  String get content => 'ເມື່ອປິດການເຂົ້າລະຫັດ ການໂອນຈະໃຊ້ HTTP ທີ່ບໍ່ເຂົ້າລະຫັດ.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$lo extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$lo extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ລາຍການໂປດ';
  @override
  String get noFavorites => 'ຍັງບໍ່ມີອຸປະກອນໂປດ.';
  @override
  String get addFavorite => 'ເພີ່ມ';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$lo extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ເອົາອອກຈາກລາຍການໂປດ';
  @override
  String content({required Object name}) => 'ເອົາ “${name}” ອອກຈາກລາຍການໂປດບໍ?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$lo extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'ອຸປະກອນນີ້ຢູ່ໃນລາຍການໂປດແລ້ວ. ກົດບັນທຶກເພື່ອອັບເດດລາຍລະອຽດ.';
  @override
  String get titleAdd => 'ເພີ່ມໃສ່ລາຍການໂປດ';
  @override
  String get titleEdit => 'ແກ້ໄຂລາຍການໂປດ';
  @override
  String get name => 'ຊື່ອຸປະກອນ';
  @override
  String get auto => '(ອັດຕະໂນມັດ)';
  @override
  String get ip => 'ທີ່ຢູ່ IP';
  @override
  String get port => 'ພອດ';
  @override
  String get invalidPort => 'ກະລຸນາໃສ່ຈຳນວນເຕັມລະຫວ່າງ 1 ຫາ 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$lo extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ຂໍ້ມູນໄຟລ໌';
  @override
  String get fileName => 'ຊື່ໄຟລ໌:';
  @override
  String get path => 'ເສັ້ນທາງ:';
  @override
  String get size => 'ຂະໜາດ:';
  @override
  String get sender => 'ຜູ້ສົ່ງ:';
  @override
  String get time => 'ເວລາ:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$lo extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ປ່ຽນຊື່ໄຟລ໌';
  @override
  String original({required Object original}) => 'ຕົ້ນສະບັບ: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$lo extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ລ້າງປະຫວັດ';
  @override
  String get content => 'ທ່ານຕ້ອງການລຶບປະຫວັດທັງໝົດແທ້ບໍ?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$lo extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'ເປີດການຕັ້ງຄ່າບໍ່ໄດ້. ກວດສອບສິດຂອງ Kaze ດ້ວຍຕົນເອງ.';
  @override
  String get title => 'ອະນຸຍາດໃຫ້ເຂົ້າເຖິງເຄືອຂ່າຍທ້ອງຖິ່ນ';
  @override
  String get description => 'ໄປທີ່ການຕັ້ງຄ່າລະບົບ ແລ້ວອະນຸຍາດໃຫ້ Kaze ເຂົ້າເຖິງເຄືອຂ່າຍທ້ອງຖິ່ນ ເພື່ອຊອກຫາອຸປະກອນໃກ້ຄຽງ ແລະ ໂອນໄຟລ໌.';
  @override
  String get gotoSettings => 'ເປີດການຕັ້ງຄ່າ';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$lo extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ພິມຂໍ້ຄວາມ';
  @override
  String get multiline => 'ຫຼາຍແຖວ';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$lo extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ບໍ່ໄດ້ເລືອກໄຟລ໌';
  @override
  String get content => 'ກະລຸນາເລືອກຢ່າງໜ້ອຍໜຶ່ງໄຟລ໌.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$lo extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ບໍ່ມີສິດ';
  @override
  String get content => 'ບໍ່ໄດ້ຮັບສິດເຂົ້າເຖິງ. ກວດສອບສິດຂອງ Kaze ໃນການຕັ້ງຄ່າ.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$lo extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ບໍ່ສາມາດໃຊ້ໄດ້';
  @override
  String get content => 'ຄຸນສົມບັດນີ້ໃຊ້ໄດ້ສະເພາະໃນ:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$lo extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR ໂຄດ';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$lo extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ປ່ຽນຊື່ຫຼາຍໄຟລ໌ພ້ອມກັນ';
  @override
  String get counter => 'ເລກລຳດັບ';
  @override
  String get prefix => 'ຄຳນຳໜ້າຊື່ໄຟລ໌';
  @override
  String get padZero => 'ຕື່ມເລກສູນທາງໜ້າ';
  @override
  String get sortBeforeCount => 'ຮຽງຕາມຊື່ກ່ອນ';
  @override
  String get random => 'ສຸ່ມ';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$lo extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'ທຸກຄົນໃນເຄືອຂ່າຍນີ້ສາມາດສົ່ງໄຟລ໌ໃຫ້ທ່ານໄດ້ໂດຍບໍ່ຕ້ອງຂໍອະນຸຍາດກ່ອນ.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$lo extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze ຈະຮັບໄຟລ໌ຈາກອຸປະກອນໃນລາຍການໂປດໂດຍອັດຕະໂນມັດ.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$lo extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ທຸກຄົນທີ່ເປີດລິ້ງດາວໂຫຼດຕ້ອງໃຊ້ PIN ນີ້.';
  @override
  String get receiveHint => 'ຜູ້ສົ່ງຕ້ອງໃຊ້ PIN ນີ້ເພື່ອສົ່ງໄຟລ໌ມາຫາເຄື່ອງນີ້.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN ບໍ່ຖືກຕ້ອງ. ລອງອີກຄັ້ງ.';
  @override
  String get setTitle => 'ຕັ້ງ PIN';
  @override
  String get title => 'ໃສ່ PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$lo extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ໂໝດການສົ່ງ';
  @override
  String get single => 'ສົ່ງໄປຫາເຄື່ອງດຽວ ແລ້ວລ້າງລາຍການທີ່ເລືອກເມື່ອໂອນສຳເລັດ.';
  @override
  String get multiple => 'ເກັບລາຍການທີ່ເລືອກໄວ້ເພື່ອສົ່ງໃຫ້ເຄື່ອງອື່ນຕໍ່ໄດ້.';
  @override
  String get link => 'ແບ່ງປັນລິ້ງເພື່ອໃຫ້ຄົນໃນເຄືອຂ່າຍດຽວກັນດາວໂຫຼດໄຟລ໌ທີ່ເລືອກຜ່ານບຣາວເຊີ.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$lo extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ຂະຫຍາຍລິ້ງ';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$lo extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'ລະບົບ';
  @override
  String get dark => 'ມືດ';
  @override
  String get light => 'ແຈ້ງ';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$lo extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'ລະບົບ';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'ກຳນົດເອງ';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$lo extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'ລະບົບ';
  @override
  String get search => 'ຄົ້ນຫາພາສາ';
  @override
  String get noResults => 'ບໍ່ພົບພາສາທີ່ກົງກັນ';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$lo extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'ອຸປະກອນມືຖື';
  @override
  String get desktop => 'ຄອມພິວເຕີ';
  @override
  String get web => 'ບຣາວເຊີ';
  @override
  String get headless => 'ແຖວຄຳສັ່ງ';
  @override
  String get server => 'ເຊີບເວີ';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$lo extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'ທັງໝົດ';
  @override
  String get filtered => 'ກັ່ນຕອງແລ້ວ';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$lo extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'ຄວາມຄືບໜ້າທັງໝົດ (${time})';
  @override
  String get finishedError => 'ສຳເລັດພ້ອມຂໍ້ຜິດພາດ';
  @override
  String get canceledSender => 'ຍົກເລີກໂດຍຜູ້ສົ່ງ';
  @override
  String get canceledReceiver => 'ຍົກເລີກໂດຍຜູ້ຮັບ';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$lo extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$lo._(TranslationsLo root) : this._root = root, super.internal(root);

  final TranslationsLo _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'ການເຂົ້າລະຫັດບໍ່ເຮັດໃຫ້ການໂອນຊ້າລົງອີກຕໍ່ໄປ. ມັນຖືກເປີດໃຊ້ຄືນໃໝ່ໃນອຸປະກອນນີ້ ຖ້າທ່ານໄດ້ປິດມັນໄວ້ກ່ອນ.',
    'ຄຳຮ້ອງຂໍຈາກລາຍການໂປດຖືກຍອມຮັບໂດຍອັດຕະໂນມັດແລ້ວ. ມັນຖືກເປີດໃຊ້ໂດຍຄ່າເລີ່ມຕົ້ນ ແລະສາມາດປິດໄດ້ໃນການຕັ້ງຄ່າ.',
    'ໃນ Android, ການໂອນໄຟລ໌ຍັງດຳເນີນຕໍ່ໃນຂະນະທີ່ແອັບຢູ່ເບື້ອງຫຼັງ ຫຼື ໜ້າຈໍດັບຢູ່. ໃນ iOS, ແອັບຍັງຕ້ອງຄົງຢູ່ໜ້າຈໍ.',
  ];
}
