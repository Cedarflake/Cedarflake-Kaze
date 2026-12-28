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
class TranslationsTh extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTh({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.th,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <th>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsTh _root = this; // ignore: unused_field

  @override
  TranslationsTh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTh(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$th safety = _Translations$safety$th._(_root);
  @override
  late final _Translations$failures$th failures = _Translations$failures$th._(_root);
  @override
  late final _Translations$general$th general = _Translations$general$th._(_root);
  @override
  late final _Translations$receiveTab$th receiveTab = _Translations$receiveTab$th._(_root);
  @override
  late final _Translations$favoriteDevices$th favoriteDevices = _Translations$favoriteDevices$th._(_root);
  @override
  late final _Translations$sendTab$th sendTab = _Translations$sendTab$th._(_root);
  @override
  late final _Translations$settingsTab$th settingsTab = _Translations$settingsTab$th._(_root);
  @override
  late final _Translations$troubleshootPage$th troubleshootPage = _Translations$troubleshootPage$th._(_root);
  @override
  late final _Translations$networkInterfacesPage$th networkInterfacesPage = _Translations$networkInterfacesPage$th._(_root);
  @override
  late final _Translations$receiveHistoryPage$th receiveHistoryPage = _Translations$receiveHistoryPage$th._(_root);
  @override
  late final _Translations$apkPickerPage$th apkPickerPage = _Translations$apkPickerPage$th._(_root);
  @override
  late final _Translations$deviceDetailsPage$th deviceDetailsPage = _Translations$deviceDetailsPage$th._(_root);
  @override
  late final _Translations$verifyPage$th verifyPage = _Translations$verifyPage$th._(_root);
  @override
  late final _Translations$receivePage$th receivePage = _Translations$receivePage$th._(_root);
  @override
  late final _Translations$receiveOptionsPage$th receiveOptionsPage = _Translations$receiveOptionsPage$th._(_root);
  @override
  late final _Translations$sendPage$th sendPage = _Translations$sendPage$th._(_root);
  @override
  late final _Translations$progressPage$th progressPage = _Translations$progressPage$th._(_root);
  @override
  late final _Translations$webSharePage$th webSharePage = _Translations$webSharePage$th._(_root);
  @override
  late final _Translations$webReceivePage$th webReceivePage = _Translations$webReceivePage$th._(_root);
  @override
  late final _Translations$aboutPage$th aboutPage = _Translations$aboutPage$th._(_root);
  @override
  late final _Translations$donationPage$th donationPage = _Translations$donationPage$th._(_root);
  @override
  late final _Translations$diagnostics$th diagnostics = _Translations$diagnostics$th._(_root);
  @override
  late final _Translations$changelogPage$th changelogPage = _Translations$changelogPage$th._(_root);
  @override
  late final _Translations$whatsNewPage$th whatsNewPage = _Translations$whatsNewPage$th._(_root);
  @override
  late final _Translations$aliasGenerator$th aliasGenerator = _Translations$aliasGenerator$th._(_root);
  @override
  late final _Translations$dialogs$th dialogs = _Translations$dialogs$th._(_root);
  @override
  late final _Translations$sanitization$th sanitization = _Translations$sanitization$th._(_root);
  @override
  late final _Translations$tray$th tray = _Translations$tray$th._(_root);
  @override
  late final _Translations$web$th web = _Translations$web$th._(_root);
  @override
  late final _Translations$assetPicker$th assetPicker = _Translations$assetPicker$th._(_root);
}

// Path: safety
class _Translations$safety$th extends Translations$safety$en {
  _Translations$safety$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'ยังไม่ได้ยืนยันตัวตนของอุปกรณ์';
  @override
  String get review => 'ตรวจสอบแหล่งที่มาก่อนรับ';
  @override
  String get manual => 'เปิดจากตัวจัดการไฟล์';
  @override
  String get manualHint => 'Kaze บันทึกไฟล์นี้ไว้แล้วแต่จะไม่เปิดให้โดยอัตโนมัติ ตรวจสอบชื่อไฟล์และแหล่งที่มาก่อนเปิด';
}

// Path: failures
class _Translations$failures$th extends Translations$failures$en {
  _Translations$failures$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'อัปเดตประวัติไม่ได้ โปรดลองอีกครั้ง';
  @override
  String get deviceName => 'อ่านชื่ออุปกรณ์ไม่ได้ โปรดป้อนชื่อหรือสุ่มชื่อใหม่';
  @override
  String get setting => 'บันทึกการตั้งค่านี้ไม่ได้ โปรดลองอีกครั้ง';
  @override
  String get pinLimit => 'ขอให้ผู้รับตรวจสอบรหัส PIN แล้วเริ่มบริการรับไฟล์ใหม่ก่อนส่งอีกครั้ง';
  @override
  String get clipboardRead => 'อ่านคลิปบอร์ดไม่ได้ โปรดคัดลอกรายการอีกครั้งแล้วลองใหม่';
  @override
  String get clipboardWrite => 'อัปเดตคลิปบอร์ดไม่ได้';
  @override
  String get clipboardWriteHint => 'Kaze ได้รับเนื้อหาแล้ว ให้คัดลอกจากหน้าการโอน';
  @override
  String get clipboardRevoked => 'ปิดการซิงค์คลิปบอร์ดกับอุปกรณ์นี้แล้ว เริ่มการโอนครั้งใหม่เพื่อส่งตามปกติ';
  @override
  String get clipboardMissing => 'ไฟล์ที่คัดลอกไว้ใช้ไม่ได้แล้ว โปรดคัดลอกอีกครั้ง';
  @override
  String get unreachable => 'เชื่อมต่อกับอุปกรณ์ปลายทางไม่ได้';
  @override
  String get unreachableHint => 'เชื่อมต่ออุปกรณ์ทั้งสองเครื่องกับเครือข่ายเดียวกัน แล้วเปิด Kaze และเปิดการรับไฟล์บนอีกเครื่อง';
  @override
  String get address => 'เชื่อมต่อกับอุปกรณ์นี้ไม่ได้';
  @override
  String get addressHint => 'ตรวจสอบที่อยู่และพอร์ต และดูว่าอีกเครื่องพร้อมรับไฟล์หรือไม่';
  @override
  String get localAddress => 'ที่อยู่นี้เป็นของอุปกรณ์เครื่องนี้';
  @override
  String get localAddressHint => 'ป้อนที่อยู่ของอุปกรณ์ที่ต้องการเชื่อมต่อ';
  @override
  String get identity => 'ยืนยันตัวตนของอุปกรณ์ไม่ได้';
  @override
  String get identityHint => 'ตรวจสอบรายละเอียดอุปกรณ์กับอีกฝ่าย แล้วเลือกอุปกรณ์อีกครั้ง';
  @override
  String get timeout => 'หมดเวลาเชื่อมต่อ';
  @override
  String get timeoutHint => 'ตรวจสอบการเชื่อมต่อของทั้งสองเครื่องแล้วลองอีกครั้ง';
  @override
  String get interrupted => 'การโอนหยุดชะงัก';
  @override
  String get interruptedHint => 'ตรวจสอบว่าได้รับไฟล์ใดแล้วบ้าง เมื่อเชื่อมต่ออีกครั้ง ผู้ส่งสามารถส่งไฟล์ที่ขาดไปซ้ำได้';
  @override
  String get busy => 'การโอนครั้งก่อนยังไม่สิ้นสุด';
  @override
  String get busyHint => 'โปรดรอสักครู่แล้วลองอีกครั้ง';
  @override
  String get expired => 'คำขอหมดอายุแล้ว';
  @override
  String get expiredHint => 'ขอให้ผู้ส่งส่งไฟล์มาอีกครั้ง';
  @override
  String get checksum => 'ตรวจสอบไฟล์ไม่ผ่าน';
  @override
  String get checksumHint => 'ข้อมูลที่ได้รับไม่ตรงกับไฟล์ต้นฉบับ โปรดโอนใหม่';
  @override
  String get storage => 'พื้นที่จัดเก็บไม่เพียงพอ';
  @override
  String get storageHint => 'เพิ่มพื้นที่ว่างหรือเลือกโฟลเดอร์อื่น แล้วขอให้ผู้ส่งส่งไฟล์ที่ขาดไปอีกครั้ง';
  @override
  String get save => 'บันทึกไฟล์ไม่ได้';
  @override
  String get saveHint => 'ตรวจสอบโฟลเดอร์ปลายทางและสิทธิ์ในการเขียนไฟล์ แล้วขอให้ผู้ส่งลองอีกครั้ง';
  @override
  String get unreadable => 'อ่านไฟล์ไม่ได้';
  @override
  String get unreadableHint => 'ตรวจสอบว่าไฟล์ยังอยู่ที่เดิม แล้วเลือกอีกครั้ง';
  @override
  String get send => 'ส่งไม่ครบ';
  @override
  String get sendHint => 'ตรวจสอบไฟล์ที่เลือกและอุปกรณ์ปลายทางแล้วลองอีกครั้ง';
  @override
  String get receive => 'รับไม่ครบ';
  @override
  String get receiveHint => 'ตรวจสอบโฟลเดอร์ปลายทางและเครือข่าย แล้วขอให้ผู้ส่งลองอีกครั้ง';
  @override
  String get notSent => 'ไม่ได้ส่ง';
  @override
  String get notReceived => 'ไม่ได้รับ';
  @override
  String get unconfirmed => 'ยืนยันผลการรับไฟล์ไม่ได้';
  @override
  String get unconfirmedHint => 'ตรวจสอบไฟล์บนอุปกรณ์ปลายทางก่อนส่งอีกครั้ง';
  @override
  String get startup => 'เปิด Kaze ไม่ได้';
  @override
  String get startupHint => 'ปิด Kaze แล้วเปิดใหม่';
  @override
  String get receiver => 'เริ่มรับไฟล์ไม่ได้ ตรวจสอบการตั้งค่าเครือข่ายและพอร์ตแล้วลองอีกครั้ง';
  @override
  String get folder => 'เปิดโฟลเดอร์ไม่ได้ ตรวจสอบว่าโฟลเดอร์ยังอยู่ที่เดิม';
  @override
  String get gallery => 'เปิดแกลเลอรีไม่ได้ เปิดแอปแกลเลอรีของเครื่องเพื่อดูรายการที่บันทึกไว้';
  @override
  String get destination => 'บันทึกในโฟลเดอร์นี้ไม่ได้ โปรดเลือกโฟลเดอร์อื่น';
  @override
  String get copy => 'คัดลอกไปยังคลิปบอร์ดไม่ได้ โปรดลองอีกครั้ง';
  @override
  String get openLink => 'เปิดลิงก์ไม่ได้ ตรวจสอบที่อยู่หรือคัดลอกไปเปิดในเบราว์เซอร์';
  @override
  String get logs => 'โหลดประวัติการเชื่อมต่อไม่ได้';
  @override
  String get refreshLogs => 'รีเฟรชไม่ได้ ขณะนี้ยังแสดงข้อมูลเดิมอยู่';
  @override
  String get shareLink => 'ตรวจสอบการเชื่อมต่อเครือข่ายและดูว่าเปิดการรับไฟล์อยู่ แล้วลองอีกครั้ง';
  @override
  String get share => 'แชร์รายการเหล่านี้ไม่ได้ โปรดเลือกไฟล์หรืออุปกรณ์อีกครั้ง';
  @override
  String get favorite => 'อัปเดตรายการโปรดไม่ได้ โปรดลองอีกครั้ง';
  @override
  String get nickname => 'บันทึกชื่อเล่นไม่ได้ โปรดลองอีกครั้ง';
  @override
  String get summary => 'โอนไม่เสร็จสมบูรณ์';
}

// Path: general
class _Translations$general$th extends Translations$general$en {
  _Translations$general$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'ยอมรับ';
  @override
  String get accepted => 'ยอมรับแล้ว';
  @override
  String get add => 'เพิ่ม';
  @override
  String get advanced => 'ขั้นสูง';
  @override
  String get cancel => 'ยกเลิก';
  @override
  String get close => 'ปิด';
  @override
  String get confirm => 'ยืนยัน';
  @override
  String get continueStr => 'ดำเนินการต่อ';
  @override
  String get copy => 'คัดลอก';
  @override
  String get copiedToClipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';
  @override
  String get decline => 'ปฏิเสธ';
  @override
  String get done => 'เสร็จแล้ว';
  @override
  String get delete => 'ลบ';
  @override
  String get edit => 'แก้ไข';
  @override
  String get error => 'ข้อผิดพลาด';
  @override
  String get example => 'ตัวอย่าง';
  @override
  String get files => 'ไฟล์';
  @override
  String get finished => 'สำเร็จแล้ว';
  @override
  String get hide => 'ซ่อน';
  @override
  String get off => 'ปิด';
  @override
  String get offline => 'ออฟไลน์';
  @override
  String get on => 'เปิด';
  @override
  String get online => 'ออนไลน์';
  @override
  String get open => 'เปิด';
  @override
  String get queue => 'คิว';
  @override
  String get quickSave => 'บันทึกอัตโนมัติ';
  @override
  String get quickSaveFromFavorites => 'บันทึกอัตโนมัติจากอุปกรณ์ในรายการโปรด';
  @override
  String get renamed => 'เปลี่ยนชื่อแล้ว';
  @override
  String get reset => 'เลิกทำการเปลี่ยนแปลง';
  @override
  String get restart => 'เริ่มใหม่';
  @override
  String get settings => 'การตั้งค่า';
  @override
  String get skipped => 'ข้ามแล้ว';
  @override
  String get start => 'เริ่ม';
  @override
  String get stop => 'หยุด';
  @override
  String get save => 'บันทึก';
  @override
  String get unchanged => 'ไม่เปลี่ยนแปลง';
  @override
  String get unknown => 'ไม่รู้จัก';
  @override
  String get noItemInClipboard => 'ไม่มีรายการใดในคลิปบอร์ด';
}

// Path: receiveTab
class _Translations$receiveTab$th extends Translations$receiveTab$en {
  _Translations$receiveTab$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'รับ';
  @override
  late final _Translations$receiveTab$infoBox$th infoBox = _Translations$receiveTab$infoBox$th._(_root);
  @override
  late final _Translations$receiveTab$quickSave$th quickSave = _Translations$receiveTab$quickSave$th._(_root);
  @override
  String get link => 'รับผ่านลิงก์';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$th extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'อุปกรณ์โปรด';
  @override
  String get other => 'อุปกรณ์อื่น';
  @override
  String get missing => 'ไม่พบ';
  @override
  String offlineGroup({required Object n}) => 'อุปกรณ์โปรดที่ไม่พบ (${n})';
  @override
  String reconnectFailed({required Object n}) => 'เชื่อมต่อกับอุปกรณ์ ${n} เครื่องไม่ได้';
  @override
  String get reconnect => 'เชื่อมต่ออีกครั้ง';
  @override
  String get refresh => 'ค้นหาอุปกรณ์โปรดที่ไม่พบอีกครั้ง';
  @override
  String get remembered => 'ระบบจะเลือกอุปกรณ์นี้ให้อีกครั้งเมื่อเชื่อมต่อใหม่';
  @override
  String get connect => 'เชื่อมต่อ';
  @override
  String get save => 'เพิ่มในรายการโปรดด้วย';
  @override
  String get update => 'อัปเดตที่อยู่และเลือก';
  @override
  String get removeFavorite => 'นำออกจากรายการโปรด';
  @override
  String get ipRequired => 'กรุณากรอกที่อยู่ IP';
  @override
  String get sticky => 'เมื่อเชื่อมต่ออีกครั้ง Kaze จะตรวจสอบว่าเป็นอุปกรณ์เดิม แม้จะเปลี่ยนที่อยู่ อุปกรณ์ในรายการโปรดก็จะไม่เปลี่ยน';
  @override
  String get fullAddress => 'กรอกที่อยู่ IP แบบเต็ม';
  @override
  String get shortAddress => 'กรอกเฉพาะเลขชุดสุดท้ายของ IP';
  @override
  String get editAddress => 'แก้ไขที่อยู่';
  @override
  String get saveAndSelect => 'เพิ่มในรายการโปรดและเลือก';
  @override
  String get check => 'ตรวจสอบอุปกรณ์';
  @override
  String get checkHint => 'ตรวจสอบชื่อและที่อยู่ของอุปกรณ์ก่อนเพิ่มในรายการโปรด';
  @override
  String get updateHint => 'อุปกรณ์นี้อยู่ในรายการโปรดแล้ว เมื่ออัปเดตที่อยู่ ชื่อเล่นจะยังคงเดิม';
}

// Path: sendTab
class _Translations$sendTab$th extends Translations$sendTab$en {
  _Translations$sendTab$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'พื้นที่ไม่พอสำหรับเพิ่มรายการเหล่านี้ เพิ่มพื้นที่ว่างในเครื่องแล้วลองอีกครั้ง';
  @override
  String get readFailed => 'อ่านรายการที่เลือกไม่ได้ ตรวจสอบว่ารายการยังใช้งานได้แล้วเลือกอีกครั้ง';
  @override
  String get mediaFailed => 'เปิดคลังรูปภาพไม่ได้ โปรดลองอีกครั้งหรือเลือกจากไฟล์';
  @override
  late final _Translations$sendTab$mobile$th mobile = _Translations$sendTab$mobile$th._(_root);
  @override
  String get ready => 'พร้อมรับไฟล์';
  @override
  String get startingReceiver => 'กำลังเตรียมรับไฟล์';
  @override
  String get replaceContent => 'แทนที่รายการที่เลือก';
  @override
  String get dropToReplace => 'ปล่อยเพื่อแทนที่รายการที่เลือกไว้';
  @override
  String get noDevices => 'ไม่พบอุปกรณ์ใกล้เคียง';
  @override
  String get chooseDevice => 'เลือกอุปกรณ์';
  @override
  String get connectByIp => 'เชื่อมต่อด้วย IP';
  @override
  String get preparingShare => 'กำลังเตรียมรายการที่แชร์';
  @override
  String get connecting => 'กำลังเชื่อมต่อกับอุปกรณ์';
  @override
  String get scanning => 'กำลังค้นหาอุปกรณ์ใกล้เคียง…';
  @override
  String get discoveryHint => 'เปิด Kaze บนอุปกรณ์ทั้งสองเครื่องและเชื่อมต่อกับเครือข่ายเดียวกัน';
  @override
  String sendTo({required Object device}) => 'ส่งไปยัง ${device}';
  @override
  String get ipSuffix => 'เลขชุดสุดท้ายของ IP';
  @override
  String get dropHere => 'วางไฟล์หรือโฟลเดอร์ที่นี่';
  @override
  String get selectFiles => 'เลือกไฟล์';
  @override
  String get receiveHere => 'รับไฟล์ชุดถัดไปที่นี่';
  @override
  String get currentBatch => 'รับล่าสุด';
  @override
  String get nextBatch => 'ไฟล์ชุดถัดไปจะบันทึกไว้ที่';
  @override
  String get restoreFolder => 'ใช้โฟลเดอร์เริ่มต้น';
  @override
  String get invalidFolder => 'เลือกโฟลเดอร์ที่มีอยู่แล้วหนึ่งโฟลเดอร์สำหรับการโอนครั้งถัดไป';
  @override
  String get shareFailed => 'เปิดไฟล์ที่แชร์บางไฟล์ไม่ได้ โปรดเลือกอีกครั้งใน Kaze';
  @override
  String get pickerFailed => 'เปิดตัวเลือกไฟล์ของระบบไม่ได้ ลองแชร์ไฟล์ไปยัง Kaze จากตัวจัดการไฟล์';
  @override
  String get unreadableSelection => 'อ่านไฟล์ที่เลือกบางไฟล์ไม่ได้ โปรดเลือกอีกครั้ง';
  @override
  String get cameraFailed => 'ถ่ายรูปไม่ได้ โปรดลองอีกครั้งหรือเลือกรูปจากอัลบั้ม';
  @override
  String get transfers => 'รายการโอน';
  @override
  String get chooseContent => 'เลือกสิ่งที่ต้องการส่ง';
  @override
  String get transfer => 'โอน';
  @override
  String get attribution => 'Kaze พัฒนาต่อยอดจาก LocalSend และดูแลโดย Cedarflake อย่างเป็นอิสระ';
  @override
  String get title => 'ส่ง';
  @override
  late final _Translations$sendTab$selection$th selection = _Translations$sendTab$selection$th._(_root);
  @override
  late final _Translations$sendTab$picker$th picker = _Translations$sendTab$picker$th._(_root);
  @override
  String get shareIntentInfo => 'คุณยังสามารถใช้ฟีเจอร์ "แชร์" บนอุปกรณ์ของคุณเพื่อเลือกไฟล์ที่ต้องการได้อย่างง่ายดาย';
  @override
  String get nearbyDevices => 'อุปกรณ์ใกล้เคียง';
  @override
  String get thisDevice => 'อุปกรณ์นี้';
  @override
  String get scan => 'ค้นหาอุปกรณ์';
  @override
  String get manualSending => 'ส่งด้วยตัวเอง';
  @override
  String get sendMode => 'โหมดการส่ง';
  @override
  late final _Translations$sendTab$sendModes$th sendModes = _Translations$sendTab$sendModes$th._(_root);
  @override
  String get sendModeHelp => 'คำอธิบาย';
  @override
  String get help => 'ตรวจสอบว่าอุปกรณ์ทั้งสองเครื่องเชื่อมต่อกับเครือข่ายเดียวกัน';
  @override
  String get placeItems => 'วางไฟล์ที่ต้องการแชร์';
}

// Path: settingsTab
class _Translations$settingsTab$th extends Translations$settingsTab$en {
  _Translations$settingsTab$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'การตั้งค่า';
  @override
  late final _Translations$settingsTab$general$th general = _Translations$settingsTab$general$th._(_root);
  @override
  late final _Translations$settingsTab$receive$th receive = _Translations$settingsTab$receive$th._(_root);
  @override
  late final _Translations$settingsTab$send$th send = _Translations$settingsTab$send$th._(_root);
  @override
  late final _Translations$settingsTab$network$th network = _Translations$settingsTab$network$th._(_root);
  @override
  late final _Translations$settingsTab$other$th other = _Translations$settingsTab$other$th._(_root);
  @override
  String get advancedSettings => 'ตั้งค่าขั้นสูง';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$th extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'แก้ไขปัญหาเบื้องต้น';
  @override
  String get subTitle => 'เปรียบเทียบการตั้งค่าเหล่านี้บนอุปกรณ์ทั้งสองเครื่อง';
  @override
  String get solution => 'วิธีแก้ปัญหา:';
  @override
  String get fixButton => 'อนุญาตการเชื่อมต่อขาเข้า';
  @override
  late final _Translations$troubleshootPage$firewall$th firewall = _Translations$troubleshootPage$firewall$th._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$th noDiscovery = _Translations$troubleshootPage$noDiscovery$th._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$th noConnection = _Translations$troubleshootPage$noConnection$th._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$th extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'อินเทอร์เฟซเครือข่าย';
  @override
  String get info => 'ตามค่าเริ่มต้น Kaze จะใช้ทุกเครือข่ายที่มีอยู่ เลือกเครือข่ายที่ต้องการยกเว้น แล้วเริ่มบริการรับไฟล์ใหม่เพื่อใช้การเปลี่ยนแปลง';
  @override
  String get preview => 'ดูตัวอย่าง';
  @override
  String get whitelist => 'รายการที่อนุญาต';
  @override
  String get blacklist => 'รายการที่บล็อก';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$th extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'สำเร็จบางส่วน';
  @override
  String get timedOut => 'หมดเวลา';
  @override
  String get declined => 'ปฏิเสธแล้ว';
  @override
  String get withdrawn => 'ถอนคำขอแล้ว';
  @override
  String get canceled => 'ยกเลิกแล้ว';
  @override
  String get failed => 'ล้มเหลว';
  @override
  String get clipboardFile => 'ไฟล์จากคลิปบอร์ด';
  @override
  String get clipboardExpired => 'ไฟล์จากคลิปบอร์ดหมดอายุแล้ว';
  @override
  String get earlier => 'ประวัติก่อนหน้า';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    n,
    one: '1 รายการ',
    other: '${n} รายการ',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    n,
    one: 'โอน 1 ครั้ง',
    other: 'โอน ${n} ครั้ง',
  );
  @override
  String get title => 'ประวัติ';
  @override
  String get openFolder => 'เปิดโฟลเดอร์';
  @override
  String get deleteHistory => 'ลบประวัติ';
  @override
  String get empty => 'ยังไม่มีประวัติการโอน';
  @override
  String get hint => 'ไฟล์และข้อความที่ส่งหรือรับจะแสดงที่นี่';
  @override
  String get disabledHint => 'เปิด “บันทึกลงในประวัติ” ในการตั้งค่าเพื่อเก็บประวัติการโอนครั้งถัดไป';
  @override
  late final _Translations$receiveHistoryPage$entryActions$th entryActions = _Translations$receiveHistoryPage$entryActions$th._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$th extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'แอป (APK)';
  @override
  String get excludeSystemApps => 'ไม่แสดงแอปของระบบ';
  @override
  String get excludeAppsWithoutLaunchIntent => 'ไม่แสดงแอปที่ไม่สามารถเปิดใช้งานได้';
  @override
  String get filters => 'กรองแอป';
  @override
  String get noResults => 'ไม่พบแอปที่ตรงกัน';
  @override
  String get loadFailed => 'โหลดรายการแอปไม่ได้';
  @override
  String apps({required Object n}) => '${n} แอป';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$th extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'ซิงค์คลิปบอร์ด';
  @override
  String get clipboardSyncHint =>
      'เมื่อเปิดการซิงค์ทั้งสองเครื่อง การส่งจาก “คลิปบอร์ด” จะแทนที่เนื้อหาในคลิปบอร์ดของอีกเครื่อง Kaze จะเก็บไฟล์ไว้ 24 ชั่วโมง';
  @override
  String get clipboardNotSaved => 'บันทึกการตั้งค่าไม่ได้ การซิงค์ยังคงปิดอยู่';
  @override
  String get clipboardRevokePending => 'ปิดการซิงค์ชั่วคราวแล้ว โปรดลองบันทึกอีกครั้งก่อนเริ่ม Kaze ใหม่';
  @override
  String get clipboardUnavailable => 'ต้องใช้การเชื่อมต่อที่เข้ารหัสและยืนยันตัวตนแล้ว';
  @override
  String get title => 'รายละเอียดอุปกรณ์';
  @override
  String get nickname => 'ชื่อเล่น';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'แสดงเฉพาะบนเครื่องนี้ เว้นว่างไว้เพื่อใช้ชื่ออุปกรณ์';
  @override
  String get favorite => 'รายการโปรด';
  @override
  String get verify => 'ยืนยันตัวตนของอุปกรณ์';
  @override
  String get verifyHint => 'ตรวจสอบว่าไอคอนหรือลายนิ้วมือดิจิทัลตรงกันบนทั้งสองเครื่อง';
  @override
  late final _Translations$deviceDetailsPage$info$th info = _Translations$deviceDetailsPage$info$th._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$th channels = _Translations$deviceDetailsPage$channels$th._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$th logs = _Translations$deviceDetailsPage$logs$th._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$th extends Translations$verifyPage$en {
  _Translations$verifyPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ตรวจสอบ';
  @override
  String get icons => 'ไอคอน';
  @override
  String get text => 'ข้อความ';
  @override
  String get question => 'บนอุปกรณ์อีกเครื่องแสดงเหมือนกันหรือไม่?';
}

// Path: receivePage
class _Translations$receivePage$th extends Translations$receivePage$en {
  _Translations$receivePage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'ยืนยันการรับไฟล์ไม่ได้ เริ่มบริการรับไฟล์ใหม่แล้วขอให้ผู้ส่งลองอีกครั้ง';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    n,
    one: 'ต้องการส่งไฟล์ให้คุณ 1 ไฟล์',
    other: 'ต้องการส่งไฟล์ให้คุณ ${n} ไฟล์',
  );
  @override
  String get subTitleMessage => 'ส่งข้อความถึงคุณ:';
  @override
  String get subTitleLink => 'ส่งลิงก์ให้คุณ:';
  @override
  String get canceled => 'ผู้ส่งยกเลิกคำขอแล้ว';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$th extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'ไม่รับ';
  @override
  String selected({required Object selected, required Object total}) => 'เลือกแล้ว ${selected} จาก ${total} รายการ';
  @override
  String get title => 'ตัวเลือกการรับ';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'โฟลเดอร์ของแอป';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'ปิดโดยอัตโนมัติเนื่องจากมีโฟลเดอร์รวมอยู่ด้วย';
}

// Path: sendPage
class _Translations$sendPage$th extends Translations$sendPage$en {
  _Translations$sendPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'กำลังคำนวณค่าเช็กซัม (${curr} / ${n})';
  @override
  String get waiting => 'กำลังรอผู้รับ';
  @override
  String get rejected => 'ผู้รับปฏิเสธคำขอแล้ว';
  @override
  String get tooManyAttempts => 'ลองป้อนรหัส PIN หลายครั้งเกินไป';
  @override
  String get busy => 'ผู้รับกำลังจัดการคำขออื่นอยู่';
}

// Path: progressPage
class _Translations$progressPage$th extends Translations$progressPage$en {
  _Translations$progressPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ไฟล์ที่ได้รับ';
  @override
  String get sent => 'ไฟล์ที่ส่งแล้ว';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    n,
    one: '1 ไฟล์',
    other: '${n} ไฟล์',
  );
  @override
  String get retry => 'ลองอีกครั้ง';
  @override
  String get titleSending => 'กำลังส่งไฟล์';
  @override
  String get titleReceiving => 'กำลังรับไฟล์';
  @override
  String get savedToGallery => 'บันทึกไว้ในแอปรูปถ่ายแล้ว';
  @override
  late final _Translations$progressPage$total$th total = _Translations$progressPage$total$th._(_root);
  @override
  late final _Translations$progressPage$remainingTime$th remainingTime = _Translations$progressPage$remainingTime$th._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$th extends Translations$webSharePage$en {
  _Translations$webSharePage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'แชร์ผ่านลิงก์';
  @override
  String get loading => 'กำลังเตรียมลิงก์ดาวน์โหลด';
  @override
  String get stopping => 'กำลังหยุดแชร์ผ่านลิงก์';
  @override
  String get error => 'เตรียมลิงก์ดาวน์โหลดไม่ได้';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    n,
    one: 'เปิดลิงก์นี้ในเบราว์เซอร์',
    other: 'เปิดลิงก์ใดลิงก์หนึ่งในเบราว์เซอร์',
  );
  @override
  String get requests => 'คำขอ';
  @override
  String get noRequests => 'ยังไม่มีคำขอ';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'ตอบรับคำขอโดยอัตโนมัติ';
  @override
  String get requirePin => 'ต้องใช้รหัส PIN';
  @override
  String pinHint({required Object pin}) => 'รหัส PIN คือ "${pin}"';
  @override
  String get encryptionHint => 'Kaze ใช้ใบรับรองที่ลงนามเอง เบราว์เซอร์อาจขอให้คุณยืนยันใบรับรอง';
  @override
  String pendingRequests({required Object n}) => 'คำขอที่รอดำเนินการ: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$th extends Translations$webReceivePage$en {
  _Translations$webReceivePage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'รับผ่านลิงก์';
}

// Path: aboutPage
class _Translations$aboutPage$th extends Translations$aboutPage$en {
  _Translations$aboutPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เกี่ยวกับ Kaze';
  @override
  List<String> get description => [
    'Kaze ใช้ส่งไฟล์ โฟลเดอร์ และข้อความระหว่างอุปกรณ์ในเครือข่ายท้องถิ่นเดียวกันได้โดยไม่ต้องมีบัญชีหรือเชื่อมต่ออินเทอร์เน็ต',
  ];
  @override
  String get author => 'ผู้เขียนโปรแกรม';
  @override
  String get contributors => 'รายชื่อผู้มีส่วนร่วมพัฒนา';
  @override
  String get packagers => 'ผู้จัดทำแพ็กเกจ';
  @override
  String get translators => 'รายชื่อนักแปล';
  @override
  String get licenses => 'ใบอนุญาตโอเพนซอร์ส';
  @override
  String get diagnostics => 'การวินิจฉัย';
  @override
  String get project => 'Kaze บน GitHub';
  @override
  String get credits => 'เครดิต LocalSend';
}

// Path: donationPage
class _Translations$donationPage$th extends Translations$donationPage$en {
  _Translations$donationPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'บริจาค';
  @override
  String get info =>
      'LocalSend เป็นแอปโอเพ่นซอร์สที่คุณสามารถดาวน์โหลดมาใช้ได้ฟรีโดยไม่เสียค่าใช้จ่ายหรือโฆษณาแฝง หากคุณชื่นชอบแอปนี้ คุณสามารถสนับสนุนการพัฒนาแอปได้ด้วยการบริจาคเงิน';
  @override
  String donate({required Object amount}) => 'บริจาคเงิน จำนวน ${amount}';
  @override
  String get thanks => 'ขอบคุณมาก!';
  @override
  String get restore => 'เรียกคืนข้อมูลการซื้อ';
}

// Path: diagnostics
class _Translations$diagnostics$th extends Translations$diagnostics$en {
  _Translations$diagnostics$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'โหมดแก้ไขข้อบกพร่อง';
  @override
  String get portableMode => 'โหมดพกพา';
  @override
  String get executable => 'เส้นทางไฟล์โปรแกรม';
  @override
  String get workingDirectory => 'โฟลเดอร์การทำงาน';
  @override
  String get settingsPath => 'ไฟล์การตั้งค่า';
  @override
  String get arguments => 'พารามิเตอร์เริ่มต้น';
  @override
  String get discovery => 'การค้นหาอุปกรณ์';
  @override
  String get httpLogs => 'บันทึก HTTP';
  @override
  String get copyLogs => 'คัดลอกบันทึกทั้งหมด';
  @override
  String get clearLogs => 'ล้างบันทึก';
  @override
  String get clearSettings => 'ล้างการตั้งค่า';
  @override
  String get clearWarning => 'การตั้งค่า อุปกรณ์โปรด ประวัติ และข้อมูลประจำตัวของอุปกรณ์จะถูกลบ จากนั้นให้เริ่ม Kaze ใหม่';
  @override
  String get resetIdentity => 'รีเซ็ตข้อมูลประจำตัวของอุปกรณ์';
  @override
  String get resetWarning => 'Kaze จะสร้างข้อมูลประจำตัวใหม่ให้อุปกรณ์นี้ อุปกรณ์อื่นจะต้องยืนยันอีกครั้ง';
  @override
  String get fingerprint => 'ลายนิ้วมือของใบรับรอง (SHA-256)';
  @override
  String get certificate => 'ใบรับรอง';
  @override
  String get publicKey => 'กุญแจสาธารณะ';
}

// Path: changelogPage
class _Translations$changelogPage$th extends Translations$changelogPage$en {
  _Translations$changelogPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'โหลดบันทึกการเปลี่ยนแปลงไม่ได้';
  @override
  String get translation => 'คำแปล';
  @override
  String get mobile => 'อุปกรณ์เคลื่อนที่';
  @override
  String get desktop => 'เดสก์ท็อป';
  @override
  String get breaking => 'การเปลี่ยนแปลงที่ไม่รองรับเวอร์ชันเดิม';
  @override
  String get other => 'การเปลี่ยนแปลงอื่นๆ';
  @override
  String get fixes => 'การแก้ไขข้อผิดพลาด';
  @override
  String get performance => 'ประสิทธิภาพ';
  @override
  String get security => 'ความปลอดภัย';
  @override
  String get features => 'ฟีเจอร์ใหม่';
  @override
  String get title => 'บันทึกการเปลี่ยนแปลง';
  @override
  String get preview => 'Kaze รุ่นตัวอย่าง';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'เลือกโฟลเดอร์ใน File Explorer เพื่อรับไฟล์ชุดถัดไป',
      'แชร์จากแอป Android หรือเลือกไฟล์ใน Kaze แล้วส่งไปยังอุปกรณ์หลายเครื่อง',
      'Kaze จะเก็บเวลาแก้ไขเดิมของไฟล์ไว้เมื่อทั้งต้นทางและปลายทางรองรับ',
    ],
    '0.1.0-beta.1': [
      'อุปกรณ์โปรดยังคงแสดงอยู่แม้จะออฟไลน์ ระบบจะส่งไฟล์ให้เฉพาะอุปกรณ์ที่เลือกไว้และออนไลน์อยู่เท่านั้น',
      'เมื่อเชื่อมต่อด้วยที่อยู่ IP ให้เลือกดาวเพื่อตรวจสอบอุปกรณ์และเพิ่มในรายการโปรด',
      'บนโทรศัพท์หรือแท็บเล็ต ให้แตะลูกศรข้างชื่อผู้รับเพื่อเปลี่ยนอุปกรณ์โดยไม่ต้องเลือกไฟล์ใหม่',
      'หากเปิดไฟล์ที่แชร์บางไฟล์ไม่ได้ Kaze จะแจ้งให้คุณทราบ ไฟล์ที่เหลือยังพร้อมส่ง',
    ],
    '0.1.0-alpha.8': [
      'บนโทรศัพท์ แตะไอคอนอุปกรณ์ด้านบนเพื่อดูรายละเอียดเครือข่ายหรือเปิดและปิดการรับไฟล์',
      'เปิดรายละเอียดของอีกเครื่องแล้วเปิด “ซิงค์คลิปบอร์ด” ให้ครบทั้งสองเครื่อง ส่งข้อความหรือไฟล์ที่รองรับจาก “คลิปบอร์ด” แล้ววางที่อีกเครื่อง การคัดลอกเพียงอย่างเดียวจะไม่ส่งอะไรไป',
      'บน Windows ใช้เมนูรับไฟล์เพื่อตรวจสอบหรือยกเลิกโฟลเดอร์ที่เลือกไว้สำหรับไฟล์ชุดถัดไปได้ โดยโฟลเดอร์เริ่มต้นจะไม่เปลี่ยน',
      'เปิดรายการโอนในหน้าประวัติเพื่อดูว่าได้รับไฟล์ใดแล้วบ้าง แม้จะยกเลิกการโอนหรือได้รับไฟล์เพียงบางส่วน',
      'เมื่อโอนไม่สำเร็จ Kaze จะแจ้งว่าเกิดอะไรขึ้นและคุณทำอะไรต่อได้บ้าง',
      'ดาวน์โหลด Kaze CLI แบบแยกสำหรับ Windows, macOS หรือ Linux เพื่อส่งไฟล์ โฟลเดอร์ และข้อความจากเทอร์มินัล',
    ],
    '0.1.0-alpha.7': [
      'บนแท็บเล็ตแบบคอลัมน์เดียว เลือกไฟล์และสื่อได้เหนือรายการอุปกรณ์ เมื่ออุปกรณ์ใกล้เคียงออนไลน์จะปรากฏใต้ปุ่มเหล่านี้',
      'ในมุมมองสองคอลัมน์ แตะแถวอุปกรณ์เพื่อเลือก แตะดาวเพื่อจัดการรายการโปรด หรือแตะปุ่มข้อมูลเพื่อดูรายละเอียด',
      'บนแท็บเล็ตแบบสองคอลัมน์ หากยังไม่ได้เลือกอุปกรณ์ ให้แตะ “ส่ง” เพื่อเปิดแผงผู้รับ เลือกอุปกรณ์หนึ่งเครื่องขึ้นไป หรือปิดแผงเพื่อเก็บฉบับร่างไว้',
      'หมุนแท็บเล็ตได้โดยไม่เสียรายการไฟล์และผู้รับที่เลือกไว้ แม้จะเปิดรายการโปรดอยู่',
    ],
    '0.1.0-alpha.6': [
      'บนคอมพิวเตอร์ คลิก “ส่ง” เพื่อเลือกอุปกรณ์หนึ่งเครื่องขึ้นไป หากเลือกไว้แล้วจะเริ่มโอนทันที Kaze จะจำตัวเลือกไว้สำหรับไฟล์ชุดถัดไป',
      'คลิกแถวอุปกรณ์บนคอมพิวเตอร์เพื่อเลือก ใช้ปุ่มดาวและปุ่มข้อมูลเพื่อจัดการรายการโปรดหรือดูรายละเอียดโดยไม่เปลี่ยนอุปกรณ์ที่เลือก',
      'หน้ารายละเอียดอุปกรณ์ ประวัติ และการตั้งค่าใช้เอฟเฟกต์เปลี่ยนหน้าแบบเดียวกัน และรองรับการตั้งค่าลดการเคลื่อนไหว',
      'ติดตามความคืบหน้าของแต่ละไฟล์ขณะโอน เมื่อปิดหน้าผลลัพธ์ รายการที่ยังไม่ได้ส่งจะยังคงถูกเลือกไว้',
      'เปิดรายการโอนในหน้าประวัติเพื่อดูไฟล์ในชุดนั้น รายการเก่าที่ไม่มีหมายเลขชุดจะแสดงแยกกัน',
      'บน Android บันทึกไฟล์ที่ได้รับลงในโฟลเดอร์ดาวน์โหลดของระบบได้ รูปภาพที่แชร์จากแกลเลอรีจะเก็บเวลาแก้ไขเดิมไว้หากมีข้อมูล',
      'ใช้ลิงก์ที่แชร์เพื่อดาวน์โหลดเฉพาะไฟล์ที่เลือกหรือดาวน์โหลดทั้งชุดเป็นไฟล์ ZIP',
      'เลือก APK สำหรับ Android ที่ตรงกับอุปกรณ์ของคุณเพื่อลดขนาดไฟล์อัปเดตที่ต้องดาวน์โหลด',
    ],
    '0.1.0-alpha.5': [
      'มองหาไอคอนกระรอกชิปมังก์บนคอมพิวเตอร์และโทรศัพท์',
      'ลองใช้ชุดสีเกาลัดใหม่ในโหมดสว่างหรือมืด ไปที่ การตั้งค่า → สี แล้วเลือก Kaze เพื่อเปลี่ยนจากสีของระบบหรือสีที่กำหนดเอง',
      'บน Android จะเห็นกระรอกชิปมังก์ในไอคอนตามธีม การตั้งค่าด่วน และการแจ้งเตือนการโอนด้วย',
      'บน macOS ไอคอนใน Dock จะล้างสถานะครั้งก่อนเมื่อคุณปิดผลการโอนหรือเริ่มการโอนครั้งใหม่',
    ],
    '0.1.0-alpha.4': [
      'เมื่อใช้โทรศัพท์ในแนวนอน ไฟล์และอุปกรณ์ใกล้เคียงจะแสดงคู่กัน แม้เลื่อนดูไฟล์ก็ยังแตะปุ่มส่งได้',
      'หมุนแท็บเล็ตหรือปรับขนาดหน้าจอแบบแบ่งได้โดยที่ไฟล์และอุปกรณ์ยังคงถูกเลือกไว้ หน้าต่างกว้างจะแสดงสองคอลัมน์',
      'เลื่อนดูรูปที่แชร์จาก Android ได้ขณะโหลดภาพขนาดย่อในเบื้องหลัง',
      'เมื่อปิดแผงแชร์ จะไม่เห็นอุปกรณ์อื่นหรือหน้าจอว่างของ Kaze แวบขึ้นมาอีก',
      'ชื่อไฟล์ยาวจะแสดงในบรรทัดเดียวเมื่อตรวจสอบไฟล์ที่ส่งเข้ามา',
    ],
    '0.1.0-alpha.3': [
      'ติดตามความคืบหน้าในหน้าการโอนและเปิดโฟลเดอร์ปลายทางได้จากแถวอุปกรณ์',
      'ตรวจสอบไฟล์ ข้อความ และลิงก์ที่ส่งเข้ามาได้ในหน้าการโอน เมื่อเสร็จแล้วจะกลับไปยังรายการที่เลือกไว้ก่อนหน้า',
      'เมื่อแชร์จากแอปอื่นบน Android จะยังเห็นแอปต้นทางอยู่ด้านหลังแผงของ Kaze',
      'ค้นหา Kaze ได้ในเมนู “ส่งไปยัง” ของ File Explorer',
    ],
    '0.1.0-alpha.2': [
      'อุปกรณ์ใกล้เคียงและไฟล์ที่เลือกจะแสดงคู่กันเสมอเมื่อปรับขนาด ขยายเต็มจอ หรือคืนขนาดหน้าต่างบนคอมพิวเตอร์',
      'เปิด “จำขนาดและตำแหน่งหน้าต่าง” ในการตั้งค่า เพื่อให้ Kaze เปิดขึ้นมาด้วยขนาดหน้าต่างปกติที่ใช้ครั้งล่าสุด',
    ],
    '0.1.0-alpha.1': [
      'ส่งไฟล์จากคอมพิวเตอร์หรือเลือกโฟลเดอร์เพื่อรับไฟล์ชุดถัดไป',
      'แชร์จากแอปบนโทรศัพท์ ตรวจสอบรายการที่เลือก แล้วเลือกอุปกรณ์หนึ่งเครื่องขึ้นไป',
      'Kaze จะเก็บเวลาแก้ไขเดิมของไฟล์ไว้เมื่อทั้งต้นทางและปลายทางรองรับ',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$th extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'มีอะไรใหม่ใน ${version}';
  @override
  late final _Translations$whatsNewPage$changes$th changes = _Translations$whatsNewPage$changes$th._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$th extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'น่ารัก',
    'สวย',
    'ใหญ่',
    'สว่าง',
    'ทำความสะอาด',
    'ฉลาด',
    'เย็น',
    'น่ารัก',
    'ฉลาดแกมโกง',
    'มุ่งมั่น',
    'กระฉับกระเฉง',
    'มีประสิทธิภาพ',
    'มหัศจรรย์',
    'เร็ว',
    'ดี',
    'สด',
    'ดี',
    'งดงาม',
    'ยอดเยี่ยม',
    'หล่อ',
    'ร้อน',
    'ใจดี',
    'น่ารัก',
    'มิสติก',
    'ประณีต',
    'ดี',
    'อดทน',
    'สวย',
    'ทรงพลัง',
    'รวย',
    'ความลับ',
    'ปราดเปรื่อง',
    'แข็ง',
    'พิเศษ',
    'เชิงกลยุทธ์',
    'แข็งแกร่ง',
    'เรียบร้อย',
    'ฉลาด',
  ];
  @override
  List<String> get fruits => [
    'แอปเปิล',
    'อาโวคาโด',
    'กล้วย',
    'แบล็คเบอร์รี่',
    'บลูเบอร์รี่',
    'บร็อคโคลี',
    'แครอท',
    'เชอร์รี่',
    'มะพร้าว',
    'องุ่น',
    'มะนาว',
    'ผักกาดหอม',
    'มะม่วง',
    'แตงโม',
    'เห็ด',
    'หัวหอม',
    'ส้ม',
    'มะละกอ',
    'ลูกพีช',
    'ลูกแพร์',
    'สัปปะรด',
    'มันฝรั่ง',
    'ฟักทอง',
    'ราสเบอร์รี่',
    'สตรอเบอร์รี่',
    'มะเขือเทศ',
  ];

  /// ในบางภาษา คำคุณศัพท์จะต้องอยู่ท้ายสุด
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class _Translations$dialogs$th extends Translations$dialogs$en {
  _Translations$dialogs$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$th addFile = _Translations$dialogs$addFile$th._(_root);
  @override
  late final _Translations$dialogs$openFile$th openFile = _Translations$dialogs$openFile$th._(_root);
  @override
  late final _Translations$dialogs$addressInput$th addressInput = _Translations$dialogs$addressInput$th._(_root);
  @override
  late final _Translations$dialogs$cancelSession$th cancelSession = _Translations$dialogs$cancelSession$th._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$th cannotOpenFile = _Translations$dialogs$cannotOpenFile$th._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$th encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$th._(_root);
  @override
  late final _Translations$dialogs$errorDialog$th errorDialog = _Translations$dialogs$errorDialog$th._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$th favoriteDialog = _Translations$dialogs$favoriteDialog$th._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$th favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$th._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$th favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$th._(_root);
  @override
  late final _Translations$dialogs$fileInfo$th fileInfo = _Translations$dialogs$fileInfo$th._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$th fileNameInput = _Translations$dialogs$fileNameInput$th._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$th historyClearDialog = _Translations$dialogs$historyClearDialog$th._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$th localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$th._(_root);
  @override
  late final _Translations$dialogs$messageInput$th messageInput = _Translations$dialogs$messageInput$th._(_root);
  @override
  late final _Translations$dialogs$noFiles$th noFiles = _Translations$dialogs$noFiles$th._(_root);
  @override
  late final _Translations$dialogs$noPermission$th noPermission = _Translations$dialogs$noPermission$th._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$th notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$th._(_root);
  @override
  late final _Translations$dialogs$qr$th qr = _Translations$dialogs$qr$th._(_root);
  @override
  late final _Translations$dialogs$quickActions$th quickActions = _Translations$dialogs$quickActions$th._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$th quickSaveNotice = _Translations$dialogs$quickSaveNotice$th._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$th quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$th._(_root);
  @override
  late final _Translations$dialogs$pin$th pin = _Translations$dialogs$pin$th._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$th sendModeHelp = _Translations$dialogs$sendModeHelp$th._(_root);
  @override
  late final _Translations$dialogs$zoom$th zoom = _Translations$dialogs$zoom$th._(_root);
}

// Path: sanitization
class _Translations$sanitization$th extends Translations$sanitization$en {
  _Translations$sanitization$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ชื่อไฟล์ไม่สามารถปล่อยเว้นว่างไว้ได้';
  @override
  String get invalid => 'ชื่อไฟล์ประกอบไปด้วยอักขระที่ไม่รองรับ';
}

// Path: tray
class _Translations$tray$th extends Translations$tray$en {
  _Translations$tray$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'ออกจาก Kaze';
  @override
  String get closeWindows => 'ออก';
}

// Path: web
class _Translations$web$th extends Translations$web$en {
  _Translations$web$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'กรอกรหัส PIN';
  @override
  String get invalidPin => 'รหัส PIN ไม่ถูกต้อง';
  @override
  String get tooManyAttempts => 'ลองหลายครั้งเกินไป';
  @override
  String get rejected => 'ถูกปฏิเสธ';
  @override
  String get files => 'ไฟล์';
  @override
  String get fileName => 'ชื่อไฟล์';
  @override
  String get size => 'ขนาด';
}

// Path: assetPicker
class _Translations$assetPicker$th extends Translations$assetPicker$en {
  _Translations$assetPicker$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'ยืนยัน';
  @override
  String get cancel => 'ยกเลิก';
  @override
  String get edit => 'แก้ไข';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'โหลดล้มเหลว';
  @override
  String get original => 'ต้นฉบับ';
  @override
  String get preview => 'ตัวอย่าง';
  @override
  String get select => 'เลือก';
  @override
  String get emptyList => 'รายการว่างเปล่า';
  @override
  String get unSupportedAssetType => 'ประเภทไฟล์ที่ไม่รองรับ';
  @override
  String get unableToAccessAll => 'ไม่สามารถเข้าถึงไฟล์ทั้งหมดบนอุปกรณ์ได้';
  @override
  String get viewingLimitedAssetsTip => 'เลือกดูเฉพาะไฟล์และอัลบั้มที่แอปสามารถเข้าถึงได้';
  @override
  String get changeAccessibleLimitedAssets => 'คลิกเพื่ออัปเดตไฟล์ที่แอปจะเข้าถึงได้';
  @override
  String get accessAllTip => 'แอปเข้าถึงได้เพียงบางไฟล์ ไปที่การตั้งค่าระบบแล้วอนุญาตให้แอปเข้าถึงสื่อทั้งหมดบนอุปกรณ์';
  @override
  String get goToSystemSettings => 'ไปที่การตั้งค่าระบบ';
  @override
  String get accessLimitedAssets => 'ดำเนินการต่อด้วยการเข้าถึงแบบจำกัด';
  @override
  String get accessiblePathName => 'ไฟล์ที่เข้าถึงได้';
  @override
  String get sTypeAudioLabel => 'เสียง';
  @override
  String get sTypeImageLabel => 'รูปภาพ';
  @override
  String get sTypeVideoLabel => 'วิดีโอ';
  @override
  String get sTypeOtherLabel => 'สื่ออื่นๆ';
  @override
  String get sActionPlayHint => 'เล่น';
  @override
  String get sActionPreviewHint => 'ดูตัวอย่าง';
  @override
  String get sActionSelectHint => 'เลือก';
  @override
  String get sActionSwitchPathLabel => 'เปลี่ยนที่เก็บไฟล์';
  @override
  String get sActionUseCameraHint => 'ใช้กล้อง';
  @override
  String get sNameDurationLabel => 'ความยาว';
  @override
  String get sUnitAssetCountLabel => 'จำนวน';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$th extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'พอร์ต:';
  @override
  String get alias => 'ชื่ออุปกรณ์:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$th extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'ถามทุกครั้ง';
  @override
  String get favorites => 'เฉพาะอุปกรณ์ในรายการโปรด';
  @override
  String get on => 'ทุกอุปกรณ์';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$th extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'เลือกเนื้อหา';
  @override
  String get contentHint => 'ไฟล์ โฟลเดอร์ รูปภาพ หรือข้อความ';
  @override
  String get receiverOff => 'ปิดการรับไฟล์อยู่';
  @override
  String get stoppingReceiver => 'กำลังปิดการรับไฟล์';
  @override
  String get receiverInUse => 'เปลี่ยนการตั้งค่านี้ได้เมื่อโอนและแชร์เสร็จแล้ว';
  @override
  String get receiverChanged => 'สถานะการรับไฟล์เปลี่ยนไป โปรดตรวจสอบแล้วลองอีกครั้ง';
  @override
  String get receiverStopFailed => 'ยืนยันไม่ได้ว่าปิดการรับไฟล์แล้ว';
  @override
  String selected({required Object n}) => 'เลือกแล้ว ${n} รายการ';
  @override
  String get clear => 'ล้าง';
  @override
  String get cleared => 'ล้างรายการที่เลือกแล้ว';
  @override
  String get undo => 'เลิกทำ';
  @override
  String get newDevice => 'เพิ่มอุปกรณ์';
  @override
  String get to => 'ส่งไปยัง';
  @override
  String several({required Object n}) => 'ส่งไปยัง ${n} เครื่อง';
  @override
  String get link => 'ลิงก์';
  @override
  String get browse => 'เรียกดูไฟล์';
  @override
  String get browseHint => 'เลือกหลายไฟล์ด้วยตัวเลือกไฟล์ของระบบ';
  @override
  String get folder => 'เลือกโฟลเดอร์';
  @override
  String get folderHint => 'รวมไฟล์ในโฟลเดอร์ย่อย';
  @override
  String get emptyFolder => 'โฟลเดอร์นี้ไม่มีไฟล์ที่ส่งได้';
  @override
  String get receive => 'รับไฟล์ไหม';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$th extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'พร้อมส่ง';
  @override
  String get empty => 'ยังไม่ได้เลือกรายการ';
  @override
  String pasteHint({required Object shortcut}) => 'กด ${shortcut} เพื่อวางไฟล์ รูปภาพ หรือข้อความ';
  @override
  String get remove => 'นำออกจากรายการที่เลือก';
  @override
  String get clear => 'ล้างรายการที่เลือก';
  @override
  String get title => 'รายการที่เลือก';
  @override
  String files({required Object files}) => 'เลือกแล้ว ${files} ไฟล์';
  @override
  String size({required Object size}) => 'ขนาด: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$th extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'กล้อง';
  @override
  String get albums => 'อัลบั้ม';
  @override
  String get images => 'รูปภาพ';
  @override
  String get audio => 'เสียง';
  @override
  String get videos => 'วิดีโอ';
  @override
  String get otherFiles => 'ไฟล์อื่นๆ';
  @override
  String get file => 'ไฟล์';
  @override
  String get folder => 'โฟลเดอร์';
  @override
  String get media => 'สื่อ';
  @override
  String get text => 'ข้อความ';
  @override
  String get app => 'แอป';
  @override
  String get clipboard => 'คลิปบอร์ด';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$th extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'ผู้รับคนเดียว';
  @override
  String get multiple => 'ผู้รับหลายคน';
  @override
  String get link => 'แชร์ผ่านลิงก์';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$th extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ทั่วไป';
  @override
  String get brightness => 'ธีม';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$th brightnessOptions = _Translations$settingsTab$general$brightnessOptions$th._(
    _root,
  );
  @override
  String get color => 'สี';
  @override
  late final _Translations$settingsTab$general$colorOptions$th colorOptions = _Translations$settingsTab$general$colorOptions$th._(_root);
  @override
  String get language => 'ภาษา';
  @override
  late final _Translations$settingsTab$general$languageOptions$th languageOptions = _Translations$settingsTab$general$languageOptions$th._(_root);
  @override
  String get saveWindowPlacement => 'บันทึกตำแหน่งหน้าต่างเมื่อออก';
  @override
  String get saveWindowPlacementWindows => 'จำขนาดและตำแหน่งหน้าต่าง';
  @override
  String get alwaysOnTop => 'อยู่ด้านบนเสมอ';
  @override
  String get alwaysOnTopUnavailable => 'ไม่รองรับบน Wayland';
  @override
  String get minimizeToTray => 'ย่อไปยังถาดระบบหรือแถบเมนูเมื่อปิดหน้าต่าง';
  @override
  String get launchAtStartup => 'เริ่มอัตโนมัติหลังจากเข้าสู่ระบบ';
  @override
  String get launchMinimized => 'ซ่อนหน้าต่างเมื่อเริ่มอัตโนมัติ';
  @override
  String get showInContextMenu => 'แสดง Kaze ในเมนูของ File Explorer';
  @override
  String get contextMenuHint => 'คลิกขวาที่ไฟล์แล้วเลือก ส่งไปยัง → Kaze หากต้องการรับไฟล์ในโฟลเดอร์ใด ให้คลิกขวาที่พื้นที่ว่างในโฟลเดอร์นั้น';
  @override
  String get softwareRendering => 'เรนเดอร์ด้วยซอฟต์แวร์';
  @override
  String get softwareRenderingDescription => 'ใช้เมื่อหน้าต่างว่างเปล่า แสดงผลผิดปกติ หรือปิดตัวเมื่อเริ่มต้น มีผลหลังจากเริ่มต้นใหม่';
  @override
  String get animations => 'ภาพเคลื่อนไหว';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$th extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'รับ';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'จบการโอนโดยอัตโนมัติ';
  @override
  String get destination => 'บันทึกลงในโฟลเดอร์';
  @override
  String get downloads => 'ดาวน์โหลด';
  @override
  String get saveToGallery => 'บันทึกสื่อลงในแกลเลอรี';
  @override
  String get saveToHistory => 'บันทึกลงในประวัติ';
  @override
  String get verifyChecksums => 'ตรวจสอบค่าเช็กซัมเมื่อรับไฟล์';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$th extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ส่ง';
  @override
  String get shareViaLinkAutoAccept => 'ตอบรับคำขออัตโนมัติเมื่อแชร์ผ่านลิงก์';
  @override
  String get createChecksums => 'สร้างค่าเช็กซัมเมื่อส่งไฟล์';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$th extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เครือข่าย';
  @override
  String get needRestart => 'เริ่มบริการรับไฟล์ใหม่เพื่อใช้การเปลี่ยนแปลง';
  @override
  String get server => 'บริการรับไฟล์';
  @override
  String get alias => 'ชื่ออุปกรณ์';
  @override
  String get deviceType => 'ประเภทอุปกรณ์';
  @override
  late final _Translations$settingsTab$network$deviceTypes$th deviceTypes = _Translations$settingsTab$network$deviceTypes$th._(_root);
  @override
  String get deviceModel => 'รุ่นอุปกรณ์';
  @override
  String get port => 'พอร์ต';
  @override
  String get network => 'เครือข่าย';
  @override
  late final _Translations$settingsTab$network$networkOptions$th networkOptions = _Translations$settingsTab$network$networkOptions$th._(_root);
  @override
  String get discoveryTimeout => 'ระยะเวลาค้นหาอุปกรณ์ (มิลลิวินาที)';
  @override
  String get invalidTimeout => 'ป้อนเวลาเป็นจำนวนเต็มที่มากกว่า 0 หน่วยเป็นมิลลิวินาที';
  @override
  String get useSystemName => 'ใช้ชื่อในระบบ';
  @override
  String get generateRandomAlias => 'สุ่มชื่ออุปกรณ์';
  @override
  String portWarning({required Object defaultPort}) => 'หากกำหนดพอร์ตเอง อุปกรณ์อื่นอาจค้นหาเครื่องนี้ไม่พบ พอร์ตเริ่มต้นคือ ${defaultPort}';
  @override
  String get encryption => 'การเข้ารหัส';
  @override
  String get multicastGroup => 'ที่อยู่มัลติคาสต์';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'หากกำหนดที่อยู่มัลติคาสต์เอง อุปกรณ์อื่นอาจค้นหาเครื่องนี้ไม่พบ ที่อยู่เริ่มต้นคือ ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$th extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'อื่นๆ';
  @override
  String get support => 'สนับสนุน LocalSend';
  @override
  String get donate => 'บริจาค';
  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';
  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$th extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'ดำเนินการไม่สำเร็จ ตรวจสอบสิทธิ์หรือตรวจสอบการตั้งค่าไฟร์วอลล์ด้วยตนเอง';
  @override
  String confirm({required Object port}) =>
      'กฎเหล่านี้จะอนุญาตการเชื่อมต่อ TCP และ UDP ขาเข้าที่พอร์ต ${port} ในทุกโปรไฟล์เครือข่าย Windows จะขอสิทธิ์ผู้ดูแลระบบ';
  @override
  String get preview => 'ตรวจสอบคำสั่งไฟร์วอลล์';
  @override
  String get symptom => 'ส่งได้แต่รับไม่ได้';
  @override
  String solution({required Object port}) => 'ตรวจสอบว่าไฟร์วอลล์อนุญาตให้ Kaze รับการเชื่อมต่อ TCP และ UDP ที่พอร์ต ${port} หรือไม่';
  @override
  String get openFirewall => 'เปิดการตั้งค่าไฟร์วอลล์';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$th extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'หาอุปกรณ์ไม่พบ';
  @override
  String get solution =>
      'เชื่อมต่อทั้งสองเครื่องกับเครือข่ายท้องถิ่นเดียวกัน แล้วเปรียบเทียบพอร์ต ที่อยู่มัลติคาสต์ และการตั้งค่าการเข้ารหัส นอกจากนี้ยังเชื่อมต่อด้วยที่อยู่ IP จากรายการอุปกรณ์ได้';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$th extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ทั้งสองเครื่องเชื่อมต่อกันไม่ได้';
  @override
  String get solution =>
      'ตรวจสอบว่าเปิดการรับไฟล์บนทั้งสองเครื่องแล้ว เครือข่ายสำหรับผู้เยี่ยมชมบางแห่งแยกอุปกรณ์ออกจากกัน ลองใช้เครือข่ายที่อนุญาตให้อุปกรณ์สื่อสารกันได้';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$th extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'เปิดไฟล์';
  @override
  String get showInFolder => 'แสดงในโฟลเดอร์';
  @override
  String get info => 'ข้อมูล';
  @override
  String get deleteFromHistory => 'ลบออกจากประวัติ';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$th extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'ชื่อ';
  @override
  String get version => 'เวอร์ชัน';
  @override
  String protocol({required Object version}) => 'โปรโตคอล v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$th extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'รายละเอียดการเชื่อมต่อ';
  @override
  String get copy => 'คัดลอกที่อยู่และพอร์ต';
  @override
  String get encrypted => 'การเชื่อมต่อที่เข้ารหัส';
  @override
  String get unencrypted => 'การเชื่อมต่อที่ไม่เข้ารหัส';
  @override
  String get mixed => 'บางที่อยู่ไม่ได้เข้ารหัส';
  @override
  String get unavailable => 'ไม่มีที่อยู่ในเครือข่ายท้องถิ่น';
  @override
  String get you => 'คุณ';
  @override
  String get outgoing => 'จากอุปกรณ์นี้';
  @override
  String get incoming => 'จากอุปกรณ์อีกเครื่อง';
  @override
  String get unreachable => 'เชื่อมต่อกับที่อยู่ใดไม่ได้เลย';
  @override
  String get works => 'ใช้งานได้';
  @override
  String get notTested => 'ยังไม่ได้ทดสอบ';
  @override
  String get failed => 'ล้มเหลว';
  @override
  String get notSeen => 'ยังไม่พบ';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$th extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ประวัติการเชื่อมต่อ';
  @override
  String get empty => 'ยังไม่มีประวัติการเชื่อมต่อ';
  @override
  String get refresh => 'รีเฟรชประวัติ';
  @override
  String get copy => 'คัดลอกประวัติการเชื่อมต่อ';
  @override
  String outbound({required Object protocol, required Object host}) => 'เชื่อมต่อสำเร็จผ่าน ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'ไม่สามารถเชื่อมต่อผ่าน ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'อีกฝ่ายเชื่อมต่อมาผ่าน ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'ได้รับประกาศมัลติคาสต์ (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$th extends Translations$progressPage$total$en {
  _Translations$progressPage$total$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$th title = _Translations$progressPage$total$title$th._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ไฟล์: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'ขนาด: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'ความเร็ว: ${speed}/วินาที';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$th extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    m,
    other: '${m} นาที',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
    h,
    other: '${h} ชม.',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$th extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$th v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$th._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$th extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เพิ่มไปยังส่วนที่เลือกไว้';
  @override
  String get content => 'คุณต้องการจะเพิ่มไฟล์ใด?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$th extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เปิดไฟล์';
  @override
  String get content => 'ต้องการเปิดไฟล์ที่ได้รับหรือไม่?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$th extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เชื่อมต่อกับอุปกรณ์';
  @override
  String get hashtag => 'แฮชแท็ก';
  @override
  String get ip => 'ที่อยู่ IP';
  @override
  String get recentlyUsed => 'ใช้ล่าสุด:';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$th extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'หยุดการโอนครั้งนี้ไหม';
  @override
  String get content => 'ไฟล์ที่ยังโอนไม่เสร็จจะต้องส่งใหม่';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$th extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ไม่สามารถเปิดไฟล์ได้';
  @override
  String content({required Object file}) => 'ตรวจสอบว่า “${file}” ถูกย้าย เปลี่ยนชื่อ หรือลบไปแล้วหรือไม่';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$th extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ปิดการเข้ารหัสแล้ว';
  @override
  String get content => 'เมื่อปิดการเข้ารหัส การโอนจะใช้ HTTP ที่ไม่เข้ารหัส';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$th extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$th extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'รายการโปรด';
  @override
  String get noFavorites => 'ยังไม่มีอุปกรณ์ในรายการโปรด';
  @override
  String get addFavorite => 'เพิ่มอุปกรณ์';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$th extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'นำออกจากรายการโปรด';
  @override
  String content({required Object name}) => 'นำ “${name}” ออกจากรายการโปรดไหม';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$th extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'อุปกรณ์นี้อยู่ในรายการโปรดแล้ว กดบันทึกเพื่ออัปเดตรายละเอียด';
  @override
  String get titleAdd => 'เพิ่มในรายการโปรด';
  @override
  String get titleEdit => 'แก้ไขรายการโปรด';
  @override
  String get name => 'ชื่ออุปกรณ์';
  @override
  String get auto => '(ตั้งให้อัตโนมัติ)';
  @override
  String get ip => 'ที่อยู่ IP';
  @override
  String get port => 'พอร์ต';
  @override
  String get invalidPort => 'กรุณากรอกจำนวนเต็มระหว่าง 1 ถึง 65535';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$th extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ข้อมูลไฟล์';
  @override
  String get fileName => 'ชื่อไฟล์:';
  @override
  String get path => 'ที่อยู่ไฟล์บนเครื่อง:';
  @override
  String get size => 'ขนาด:';
  @override
  String get sender => 'ผู้ส่ง:';
  @override
  String get time => 'เวลา:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$th extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เปลี่ยนชื่อไฟล์';
  @override
  String original({required Object original}) => 'ชื่อไฟล์เดิม: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$th extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ล้างประวัติ';
  @override
  String get content => 'คุณต้องการลบประวัติทั้งหมดหรือไม่?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$th extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'เปิดการตั้งค่าไม่ได้ โปรดตรวจสอบสิทธิ์ของ Kaze ด้วยตนเอง';
  @override
  String get title => 'อนุญาตให้เข้าถึงเครือข่ายท้องถิ่น';
  @override
  String get description => 'ไปที่การตั้งค่าระบบแล้วอนุญาตให้ Kaze เข้าถึงเครือข่ายท้องถิ่นเพื่อค้นหาอุปกรณ์ใกล้เคียงและโอนไฟล์';
  @override
  String get gotoSettings => 'เปิดการตั้งค่า';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$th extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'พิมพ์ข้อความ';
  @override
  String get multiline => 'หลายบรรทัด';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$th extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ไม่ได้เลือกไฟล์';
  @override
  String get content => 'กรุณาเลือกไฟล์อย่างน้อยหนึ่งไฟล์';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$th extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ไม่มีสิทธิ์';
  @override
  String get content => 'การเข้าถึงถูกปฏิเสธ โปรดตรวจสอบสิทธิ์ของ Kaze ในการตั้งค่า';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$th extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ไม่พร้อมใช้งาน';
  @override
  String get content => 'ฟีเจอร์นี้ใช้งานได้เฉพาะบน:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$th extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'คิวอาร์โค้ด';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$th extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'เปลี่ยนชื่อหลายไฟล์';
  @override
  String get counter => 'หมายเลขลำดับ';
  @override
  String get prefix => 'คำนำหน้าชื่อไฟล์';
  @override
  String get padZero => 'เติมศูนย์ด้านหน้า';
  @override
  String get sortBeforeCount => 'เรียงตามชื่อก่อน';
  @override
  String get random => 'สุ่ม';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$th extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'ทุกคนในเครือข่ายนี้ส่งไฟล์ถึงคุณได้โดยไม่ต้องขออนุญาตก่อน';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$th extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze จะรับไฟล์จากอุปกรณ์ในรายการโปรดโดยอัตโนมัติ',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$th extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ทุกคนที่เปิดลิงก์ดาวน์โหลดต้องใช้รหัส PIN นี้';
  @override
  String get receiveHint => 'ผู้ส่งต้องใช้รหัส PIN นี้เพื่อส่งไฟล์มายังเครื่องนี้';
  @override
  String get field => 'รหัส PIN';
  @override
  String get retry => 'รหัส PIN ไม่ถูกต้อง โปรดลองอีกครั้ง';
  @override
  String get setTitle => 'ตั้งรหัส PIN';
  @override
  String get title => 'กรอกรหัส PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$th extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'โหมดการส่ง';
  @override
  String get single => 'ส่งไปยังอุปกรณ์เครื่องเดียวแล้วล้างรายการที่เลือกเมื่อโอนเสร็จ';
  @override
  String get multiple => 'เก็บรายการที่เลือกไว้เพื่อส่งไปยังอุปกรณ์อื่นต่อได้';
  @override
  String get link => 'แชร์ลิงก์เพื่อให้คนในเครือข่ายเดียวกันดาวน์โหลดไฟล์ที่เลือกผ่านเบราว์เซอร์';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$th extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ขยายลิงก์';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$th extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'ตามระบบ';
  @override
  String get dark => 'มืด';
  @override
  String get light => 'สว่าง';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$th extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'ตามระบบ';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'กำหนดเอง';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$th extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'ตามระบบ';
  @override
  String get search => 'ค้นหาภาษา';
  @override
  String get noResults => 'ไม่พบภาษาที่ตรงกัน';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$th extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'อุปกรณ์เคลื่อนที่';
  @override
  String get desktop => 'คอมพิวเตอร์';
  @override
  String get web => 'เบราว์เซอร์';
  @override
  String get headless => 'บรรทัดคำสั่ง';
  @override
  String get server => 'เซิร์ฟเวอร์';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$th extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'ทั้งหมด';
  @override
  String get filtered => 'กรองแล้ว';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$th extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'ความคืบหน้าทั้งหมด (${time})';
  @override
  String get finishedError => 'เสร็จสิ้นแต่มีข้อผิดพลาด';
  @override
  String get canceledSender => 'ผู้ส่งยกเลิก';
  @override
  String get canceledReceiver => 'ผู้รับยกเลิก';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$th extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$th._(TranslationsTh root) : this._root = root, super.internal(root);

  final TranslationsTh _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'การเข้ารหัสไม่ทำให้การโอนช้าลงอีกต่อไป หากคุณเคยปิดไว้ ระบบได้เปิดใช้งานอีกครั้งบนอุปกรณ์นี้แล้ว',
    'คำขอจากรายการโปรดจะถูกยอมรับโดยอัตโนมัติแล้ว โดยเปิดใช้งานเป็นค่าเริ่มต้น และสามารถปิดได้ในการตั้งค่า',
    'บน Android การโอนจะดำเนินต่อขณะที่แอปอยู่เบื้องหลังหรือปิดหน้าจอ บน iOS แอปยังคงต้องอยู่เบื้องหน้า',
  ];
}
