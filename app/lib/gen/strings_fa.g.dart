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
class TranslationsFa extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsFa({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.fa,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <fa>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsFa _root = this; // ignore: unused_field

  @override
  TranslationsFa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$fa safety = _Translations$safety$fa._(_root);
  @override
  late final _Translations$failures$fa failures = _Translations$failures$fa._(_root);
  @override
  late final _Translations$general$fa general = _Translations$general$fa._(_root);
  @override
  late final _Translations$receiveTab$fa receiveTab = _Translations$receiveTab$fa._(_root);
  @override
  late final _Translations$favoriteDevices$fa favoriteDevices = _Translations$favoriteDevices$fa._(_root);
  @override
  late final _Translations$sendTab$fa sendTab = _Translations$sendTab$fa._(_root);
  @override
  late final _Translations$settingsTab$fa settingsTab = _Translations$settingsTab$fa._(_root);
  @override
  late final _Translations$troubleshootPage$fa troubleshootPage = _Translations$troubleshootPage$fa._(_root);
  @override
  late final _Translations$networkInterfacesPage$fa networkInterfacesPage = _Translations$networkInterfacesPage$fa._(_root);
  @override
  late final _Translations$receiveHistoryPage$fa receiveHistoryPage = _Translations$receiveHistoryPage$fa._(_root);
  @override
  late final _Translations$apkPickerPage$fa apkPickerPage = _Translations$apkPickerPage$fa._(_root);
  @override
  late final _Translations$deviceDetailsPage$fa deviceDetailsPage = _Translations$deviceDetailsPage$fa._(_root);
  @override
  late final _Translations$verifyPage$fa verifyPage = _Translations$verifyPage$fa._(_root);
  @override
  late final _Translations$receivePage$fa receivePage = _Translations$receivePage$fa._(_root);
  @override
  late final _Translations$receiveOptionsPage$fa receiveOptionsPage = _Translations$receiveOptionsPage$fa._(_root);
  @override
  late final _Translations$sendPage$fa sendPage = _Translations$sendPage$fa._(_root);
  @override
  late final _Translations$progressPage$fa progressPage = _Translations$progressPage$fa._(_root);
  @override
  late final _Translations$webSharePage$fa webSharePage = _Translations$webSharePage$fa._(_root);
  @override
  late final _Translations$webReceivePage$fa webReceivePage = _Translations$webReceivePage$fa._(_root);
  @override
  late final _Translations$aboutPage$fa aboutPage = _Translations$aboutPage$fa._(_root);
  @override
  late final _Translations$donationPage$fa donationPage = _Translations$donationPage$fa._(_root);
  @override
  late final _Translations$diagnostics$fa diagnostics = _Translations$diagnostics$fa._(_root);
  @override
  late final _Translations$changelogPage$fa changelogPage = _Translations$changelogPage$fa._(_root);
  @override
  late final _Translations$whatsNewPage$fa whatsNewPage = _Translations$whatsNewPage$fa._(_root);
  @override
  late final _Translations$aliasGenerator$fa aliasGenerator = _Translations$aliasGenerator$fa._(_root);
  @override
  late final _Translations$dialogs$fa dialogs = _Translations$dialogs$fa._(_root);
  @override
  late final _Translations$sanitization$fa sanitization = _Translations$sanitization$fa._(_root);
  @override
  late final _Translations$tray$fa tray = _Translations$tray$fa._(_root);
  @override
  late final _Translations$web$fa web = _Translations$web$fa._(_root);
  @override
  late final _Translations$assetPicker$fa assetPicker = _Translations$assetPicker$fa._(_root);
}

// Path: safety
class _Translations$safety$fa extends Translations$safety$en {
  _Translations$safety$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'دستگاه تأییدنشده';
  @override
  String get review => 'پیش از پذیرش، فرستنده را بررسی کنید';
  @override
  String get manual => 'با مدیر فایل باز کنید';
  @override
  String get manualHint => 'Kaze این فایل را ذخیره کرد، اما آن را اجرا نمی‌کند. پیش از باز کردن، نام و منبع فایل را بررسی کنید.';
}

// Path: failures
class _Translations$failures$fa extends Translations$failures$en {
  _Translations$failures$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'تاریخچه به‌روز نشد. دوباره تلاش کنید.';
  @override
  String get deviceName => 'نام دستگاه دریافت نشد. نامی وارد یا ایجاد کنید.';
  @override
  String get setting => 'این تنظیم ذخیره نشد. دوباره تلاش کنید.';
  @override
  String get pinLimit => 'پیش از ارسال مجدد، از گیرنده بخواهید پین را بررسی و دریافت را دوباره راه‌اندازی کند.';
  @override
  String get clipboardRead => 'خواندن کلیپ‌بورد ممکن نیست. مورد را دوباره کپی کنید و مجدداً تلاش کنید.';
  @override
  String get clipboardWrite => 'کلیپ‌بورد به‌روز نشد';
  @override
  String get clipboardWriteHint => 'محتوا در Kaze دریافت شد. می‌توانید آن را از جزئیات انتقال کپی کنید.';
  @override
  String get clipboardRevoked => 'همگام‌سازی کلیپ‌بورد برای این دستگاه خاموش است. برای ارسال عادی، انتقال جدیدی شروع کنید.';
  @override
  String get clipboardMissing => 'یکی از فایل‌های کپی‌شده دیگر در دسترس نیست. آن را دوباره کپی کنید.';
  @override
  String get unreachable => 'دستگاه گیرنده در دسترس نیست';
  @override
  String get unreachableHint => 'هر دو دستگاه را به یک شبکه وصل کنید. در دستگاه دیگر Kaze را باز و دریافت را روشن کنید.';
  @override
  String get address => 'اتصال به این دستگاه ممکن نیست';
  @override
  String get addressHint => 'نشانی و درگاه را بررسی کنید و مطمئن شوید که دستگاه دیگر آمادهٔ دریافت است.';
  @override
  String get localAddress => 'این نشانی متعلق به همین دستگاه است';
  @override
  String get localAddressHint => 'نشانی دستگاهی را که می‌خواهید به آن وصل شوید وارد کنید.';
  @override
  String get identity => 'هویت دستگاه تأیید نشد';
  @override
  String get identityHint => 'مشخصات دستگاه را با طرف مقابل تطبیق دهید و دستگاه را دوباره انتخاب کنید.';
  @override
  String get timeout => 'مهلت اتصال تمام شد';
  @override
  String get timeoutHint => 'اتصال هر دو دستگاه را بررسی کنید و دوباره تلاش کنید.';
  @override
  String get interrupted => 'انتقال قطع شد';
  @override
  String get interruptedHint => 'فایل‌های دریافتی را بررسی کنید. پس از اتصال مجدد، فرستنده می‌تواند فایل‌های باقی‌مانده را دوباره بفرستد.';
  @override
  String get busy => 'انتقال قبلی در حال پایان است';
  @override
  String get busyHint => 'کمی بعد دوباره تلاش کنید.';
  @override
  String get expired => 'درخواست منقضی شد';
  @override
  String get expiredHint => 'از فرستنده بخواهید فایل‌ها را دوباره ارسال کند.';
  @override
  String get checksum => 'صحت فایل تأیید نشد';
  @override
  String get checksumHint => 'داده‌های دریافت‌شده با فایل اصلی مطابقت ندارند. انتقال را تکرار کنید.';
  @override
  String get storage => 'فضای ذخیره‌سازی کافی نیست';
  @override
  String get storageHint => 'مقداری فضا آزاد کنید یا پوشهٔ دیگری انتخاب کنید، سپس از فرستنده بخواهید فایل‌های باقی‌مانده را دوباره بفرستد.';
  @override
  String get save => 'فایل ذخیره نشد';
  @override
  String get saveHint => 'پوشهٔ مقصد و اجازهٔ نوشتن در آن را بررسی کنید و از فرستنده بخواهید دوباره تلاش کند.';
  @override
  String get unreadable => 'فایل خوانده نمی‌شود';
  @override
  String get unreadableHint => 'مطمئن شوید که فایل هنوز موجود است و آن را دوباره انتخاب کنید.';
  @override
  String get send => 'ارسال به پایان نرسید';
  @override
  String get sendHint => 'فایل‌های انتخاب‌شده و دستگاه گیرنده را بررسی کنید و دوباره تلاش کنید.';
  @override
  String get receive => 'دریافت به پایان نرسید';
  @override
  String get receiveHint => 'پوشهٔ مقصد و شبکه را بررسی کنید و از فرستنده بخواهید دوباره تلاش کند.';
  @override
  String get notSent => 'ارسال نشد';
  @override
  String get notReceived => 'دریافت نشد';
  @override
  String get unconfirmed => 'تحویل تأیید نشد';
  @override
  String get unconfirmedHint => 'پیش از ارسال مجدد، بررسی کنید که فایل‌ها به دستگاه گیرنده رسیده‌اند یا نه.';
  @override
  String get startup => 'Kaze اجرا نشد';
  @override
  String get startupHint => 'Kaze را ببندید و دوباره باز کنید.';
  @override
  String get receiver => 'دریافت شروع نشد. تنظیمات شبکه و درگاه را بررسی و دوباره تلاش کنید.';
  @override
  String get folder => 'پوشه باز نشد. مطمئن شوید که هنوز موجود است.';
  @override
  String get gallery => 'عکس‌ها باز نشدند. برای دیدن موارد ذخیره‌شده، گالری را باز کنید.';
  @override
  String get destination => 'ذخیره در این پوشه ممکن نیست. پوشهٔ دیگری انتخاب کنید.';
  @override
  String get copy => 'کپی در کلیپ‌بورد انجام نشد. دوباره تلاش کنید.';
  @override
  String get openLink => 'پیوند باز نشد. نشانی را بررسی یا در مرورگر کپی کنید.';
  @override
  String get logs => 'تاریخچهٔ اتصال‌ها بارگیری نشد';
  @override
  String get refreshLogs => 'به‌روزرسانی انجام نشد. سوابق قبلی نمایش داده می‌شوند.';
  @override
  String get shareLink => 'شبکه و روشن بودن دریافت را بررسی کنید و دوباره تلاش کنید.';
  @override
  String get share => 'اشتراک‌گذاری انجام نشد. فایل‌ها یا دستگاه را دوباره انتخاب کنید.';
  @override
  String get favorite => 'موارد دلخواه به‌روز نشد. دوباره تلاش کنید.';
  @override
  String get nickname => 'نام مستعار ذخیره نشد. دوباره تلاش کنید.';
  @override
  String get summary => 'انتقال ناقص';
}

// Path: general
class _Translations$general$fa extends Translations$general$en {
  _Translations$general$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'پذیرفتن';
  @override
  String get accepted => 'پذیرفته شد';
  @override
  String get add => 'افزودن';
  @override
  String get advanced => 'پیشرفته';
  @override
  String get cancel => 'لغو';
  @override
  String get close => 'بستن';
  @override
  String get confirm => 'تأیید';
  @override
  String get continueStr => 'ادامه';
  @override
  String get copy => 'کپی';
  @override
  String get copiedToClipboard => 'کپی شد';
  @override
  String get decline => 'رد کردن';
  @override
  String get done => 'انجام شد';
  @override
  String get delete => 'حذف';
  @override
  String get edit => 'ویرایش';
  @override
  String get error => 'خطا';
  @override
  String get example => 'نمونه';
  @override
  String get files => 'فایل‌ها';
  @override
  String get finished => 'تکمیل شد';
  @override
  String get hide => 'مخفی کردن';
  @override
  String get off => 'خاموش';
  @override
  String get offline => 'آفلاین';
  @override
  String get on => 'روشن';
  @override
  String get online => 'آنلاین';
  @override
  String get open => 'باز کردن';
  @override
  String get queue => 'صف';
  @override
  String get quickSave => 'ذخیره سریع';
  @override
  String get quickSaveFromFavorites => 'ذخیرهٔ سریع از دستگاه‌های دلخواه';
  @override
  String get renamed => 'تغییر نام یافت';
  @override
  String get reset => 'بازنشانی تغییرات';
  @override
  String get restart => 'راه‌اندازی مجدد';
  @override
  String get settings => 'تنظیمات';
  @override
  String get skipped => 'رد شد';
  @override
  String get start => 'شروع';
  @override
  String get stop => 'توقف';
  @override
  String get save => 'ذخیره';
  @override
  String get unchanged => 'بدون تغییر';
  @override
  String get unknown => 'ناشناخته';
  @override
  String get noItemInClipboard => 'موردی در کلیپ‌بورد نیست.';
}

// Path: receiveTab
class _Translations$receiveTab$fa extends Translations$receiveTab$en {
  _Translations$receiveTab$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'دریافت';
  @override
  late final _Translations$receiveTab$infoBox$fa infoBox = _Translations$receiveTab$infoBox$fa._(_root);
  @override
  late final _Translations$receiveTab$quickSave$fa quickSave = _Translations$receiveTab$quickSave$fa._(_root);
  @override
  String get link => 'دریافت از طریق لینک';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$fa extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'دستگاه‌های مورد علاقه';
  @override
  String get other => 'سایر دستگاه‌ها';
  @override
  String get missing => 'پیدا نشد';
  @override
  String offlineGroup({required Object n}) => 'علاقه‌مندی‌های یافت‌نشده (${n})';
  @override
  String reconnectFailed({required Object n}) => 'اتصال به ${n} دستگاه ممکن نشد';
  @override
  String get reconnect => 'اتصال مجدد';
  @override
  String get refresh => 'جستجوی دوبارهٔ علاقه‌مندی‌های یافت‌نشده';
  @override
  String get remembered => 'با برقراری مجدد اتصال، این دستگاه دوباره انتخاب می‌شود.';
  @override
  String get connect => 'اتصال';
  @override
  String get save => 'افزودن هم‌زمان به علاقه‌مندی‌ها';
  @override
  String get update => 'به‌روزرسانی آدرس و انتخاب';
  @override
  String get removeFavorite => 'حذف از علاقه‌مندی‌ها';
  @override
  String get ipRequired => 'آدرس آی‌پی را وارد کنید.';
  @override
  String get sticky => 'هنگام اتصال دوباره، هویت دستگاه بررسی می‌شود. با تغییر آدرس، دستگاه ذخیره‌شده در علاقه‌مندی‌ها عوض نمی‌شود.';
  @override
  String get fullAddress => 'وارد کردن آدرس کامل آی‌پی';
  @override
  String get shortAddress => 'وارد کردن فقط بخش آخر آی‌پی';
  @override
  String get editAddress => 'ویرایش آدرس';
  @override
  String get saveAndSelect => 'افزودن به علاقه‌مندی‌ها و انتخاب';
  @override
  String get check => 'بررسی دستگاه';
  @override
  String get checkHint => 'پیش از افزودن دستگاه به علاقه‌مندی‌ها، نام و آدرس آن را بررسی کنید.';
  @override
  String get updateHint => 'این دستگاه در علاقه‌مندی‌هاست. با به‌روزرسانی آدرس، نام مستعار آن حفظ می‌شود.';
}

// Path: sendTab
class _Translations$sendTab$fa extends Translations$sendTab$en {
  _Translations$sendTab$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'فضای کافی برای افزودن این موارد وجود ندارد. کمی فضا روی دستگاه آزاد کنید و دوباره تلاش کنید.';
  @override
  String get readFailed => 'موارد انتخاب‌شده خوانده نشدند. از دسترسی به آن‌ها مطمئن شوید و دوباره انتخابشان کنید.';
  @override
  String get mediaFailed => 'کتابخانهٔ عکس باز نشد. دوباره تلاش کنید یا یک فایل انتخاب کنید.';
  @override
  late final _Translations$sendTab$mobile$fa mobile = _Translations$sendTab$mobile$fa._(_root);
  @override
  String get ready => 'آمادهٔ دریافت';
  @override
  String get startingReceiver => 'در حال راه‌اندازی دریافت';
  @override
  String get replaceContent => 'جایگزینی انتخاب';
  @override
  String get dropToReplace => 'برای جایگزینی انتخاب فعلی، اینجا رها کنید';
  @override
  String get noDevices => 'دستگاهی در نزدیکی نیست';
  @override
  String get chooseDevice => 'انتخاب دستگاه';
  @override
  String get connectByIp => 'اتصال با IP';
  @override
  String get preparingShare => 'در حال آماده‌سازی موارد اشتراکی';
  @override
  String get connecting => 'در حال اتصال به دستگاه';
  @override
  String get scanning => 'جستجوی دستگاه‌های نزدیک…';
  @override
  String get discoveryHint => 'در هر دو دستگاه Kaze را باز کنید و آن‌ها را به یک شبکه وصل کنید.';
  @override
  String sendTo({required Object device}) => 'ارسال به ${device}';
  @override
  String get ipSuffix => 'بخش آخر نشانی';
  @override
  String get dropHere => 'فایل‌ها یا پوشه‌ها را اینجا رها کنید';
  @override
  String get selectFiles => 'انتخاب فایل‌ها';
  @override
  String get receiveHere => 'دریافت دستهٔ بعدی در اینجا';
  @override
  String get currentBatch => 'آخرین دریافتی‌ها';
  @override
  String get nextBatch => 'محل ذخیرهٔ دستهٔ بعدی';
  @override
  String get restoreFolder => 'استفاده از پوشهٔ پیش‌فرض';
  @override
  String get invalidFolder => 'برای انتقال بعدی یک پوشهٔ موجود انتخاب کنید.';
  @override
  String get shareFailed => 'بعضی از فایل‌های اشتراکی باز نشدند. در Kaze دوباره انتخابشان کنید.';
  @override
  String get pickerFailed => 'انتخابگر فایل سیستم باز نشد. فایل‌ها را از مدیر فایل با Kaze به اشتراک بگذارید.';
  @override
  String get unreadableSelection => 'بعضی از فایل‌های انتخاب‌شده خوانده نشدند. دوباره انتخابشان کنید.';
  @override
  String get cameraFailed => 'عکس گرفته نشد. دوباره تلاش کنید یا عکسی از آلبوم‌ها انتخاب کنید.';
  @override
  String get transfers => 'انتقال‌ها';
  @override
  String get chooseContent => 'محتوای ارسالی را انتخاب کنید';
  @override
  String get transfer => 'انتقال';
  @override
  String get attribution => 'Kaze بر پایهٔ LocalSend ساخته شده و Cedarflake آن را مستقل توسعه می‌دهد.';
  @override
  String get title => 'ارسال';
  @override
  late final _Translations$sendTab$selection$fa selection = _Translations$sendTab$selection$fa._(_root);
  @override
  late final _Translations$sendTab$picker$fa picker = _Translations$sendTab$picker$fa._(_root);
  @override
  String get shareIntentInfo => 'همچنین می‌توانید از قابلیت «اشتراک‌گذاری» دستگاه خود برای انتخاب آسان‌تر فایل‌ها استفاده کنید.';
  @override
  String get nearbyDevices => 'دستگاه‌های اطراف';
  @override
  String get thisDevice => 'این دستگاه';
  @override
  String get scan => 'جستجوی دستگاه‌ها';
  @override
  String get manualSending => 'ارسال دستی';
  @override
  String get sendMode => 'حالت ارسال';
  @override
  late final _Translations$sendTab$sendModes$fa sendModes = _Translations$sendTab$sendModes$fa._(_root);
  @override
  String get sendModeHelp => 'توضیحات';
  @override
  String get help => 'مطمئن شوید که هر دو دستگاه به یک شبکه وصل‌اند.';
  @override
  String get placeItems => 'موارد را برای اشتراک‌گذاری در اینجا قرار دهید.';
}

// Path: settingsTab
class _Translations$settingsTab$fa extends Translations$settingsTab$en {
  _Translations$settingsTab$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تنظیمات';
  @override
  late final _Translations$settingsTab$general$fa general = _Translations$settingsTab$general$fa._(_root);
  @override
  late final _Translations$settingsTab$receive$fa receive = _Translations$settingsTab$receive$fa._(_root);
  @override
  late final _Translations$settingsTab$send$fa send = _Translations$settingsTab$send$fa._(_root);
  @override
  late final _Translations$settingsTab$network$fa network = _Translations$settingsTab$network$fa._(_root);
  @override
  late final _Translations$settingsTab$other$fa other = _Translations$settingsTab$other$fa._(_root);
  @override
  String get advancedSettings => 'تنظیمات پیشرفته';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$fa extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'عیب‌یابی';
  @override
  String get subTitle => 'این تنظیمات را در هر دو دستگاه مقایسه کنید.';
  @override
  String get solution => 'راه‌حل:';
  @override
  String get fixButton => 'اجازه به اتصال‌های ورودی';
  @override
  late final _Translations$troubleshootPage$firewall$fa firewall = _Translations$troubleshootPage$firewall$fa._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$fa noDiscovery = _Translations$troubleshootPage$noDiscovery$fa._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$fa noConnection = _Translations$troubleshootPage$noConnection$fa._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$fa extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'رابط‌های شبکه';
  @override
  String get info =>
      'Kaze به‌طور پیش‌فرض از همهٔ شبکه‌های در دسترس استفاده می‌کند. شبکه‌های مستثنا را انتخاب کنید و دریافت را دوباره راه‌اندازی کنید.';
  @override
  String get preview => 'پیش‌نمایش';
  @override
  String get whitelist => 'لیست سفید';
  @override
  String get blacklist => 'لیست سیاه';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$fa extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'بخشی انجام شد';
  @override
  String get timedOut => 'پایان مهلت';
  @override
  String get declined => 'رد شد';
  @override
  String get withdrawn => 'پس گرفته شد';
  @override
  String get canceled => 'لغو شد';
  @override
  String get failed => 'ناموفق';
  @override
  String get clipboardFile => 'فایل کلیپ‌بورد';
  @override
  String get clipboardExpired => 'فایل کلیپ‌بورد منقضی شد';
  @override
  String get earlier => 'سوابق قبلی';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    n,
    other: '${n} مورد',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    n,
    other: '${n} انتقال',
  );
  @override
  String get title => 'تاریخچه';
  @override
  String get openFolder => 'باز کردن پوشه';
  @override
  String get deleteHistory => 'حذف تاریخچه';
  @override
  String get empty => 'هنوز انتقالی انجام نشده است';
  @override
  String get hint => 'فایل‌ها و پیام‌های ارسالی و دریافتی اینجا نمایش داده می‌شوند.';
  @override
  String get disabledHint => 'برای ثبت انتقال‌های جدید، «ذخیره در تاریخچه» را در تنظیمات فعال کنید.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$fa entryActions = _Translations$receiveHistoryPage$entryActions$fa._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$fa extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'برنامه (APK)';
  @override
  String get excludeSystemApps => 'شامل نشدن برنامه‌های سیستمی';
  @override
  String get excludeAppsWithoutLaunchIntent => 'شامل نشدن برنامه‌های غیر اجرایی';
  @override
  String get filters => 'پالایش برنامه‌ها';
  @override
  String get noResults => 'برنامه‌ای یافت نشد';
  @override
  String get loadFailed => 'برنامه‌ها بارگیری نشدند';
  @override
  String apps({required Object n}) => '${n} برنامه';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$fa extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'همگام‌سازی کلیپ‌بورد';
  @override
  String get clipboardSyncHint =>
      'اگر همگام‌سازی در هر دو دستگاه روشن باشد، ارسال از «کلیپ‌بورد» محتوای کلیپ‌بورد دستگاه دیگر را جایگزین می‌کند. فایل‌ها ۲۴ ساعت در Kaze می‌مانند.';
  @override
  String get clipboardNotSaved => 'تنظیم ذخیره نشد. همگام‌سازی خاموش است.';
  @override
  String get clipboardRevokePending => 'همگام‌سازی موقتاً خاموش است. پیش از راه‌اندازی مجدد Kaze دوباره برای ذخیره تلاش کنید.';
  @override
  String get clipboardUnavailable => 'به اتصال رمزگذاری‌شده و تأییدشده نیاز است.';
  @override
  String get title => 'جزئیات دستگاه';
  @override
  String get nickname => 'نام مستعار';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'فقط در این دستگاه دیده می‌شود. برای استفاده از نام دستگاه، خالی بگذارید.';
  @override
  String get favorite => 'علاقه‌مندی';
  @override
  String get verify => 'تأیید هویت دستگاه';
  @override
  String get verifyHint => 'بررسی کنید نمادها یا اثر انگشت‌ها در هر دو دستگاه یکسان باشند.';
  @override
  late final _Translations$deviceDetailsPage$info$fa info = _Translations$deviceDetailsPage$info$fa._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$fa channels = _Translations$deviceDetailsPage$channels$fa._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$fa logs = _Translations$deviceDetailsPage$logs$fa._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$fa extends Translations$verifyPage$en {
  _Translations$verifyPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تأیید هویت';
  @override
  String get icons => 'آیکون‌ها';
  @override
  String get text => 'متن';
  @override
  String get question => 'آیا در دستگاه دیگر هم همین‌طور به نظر می‌رسد؟';
}

// Path: receivePage
class _Translations$receivePage$fa extends Translations$receivePage$en {
  _Translations$receivePage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'دریافت تأیید نشد. دریافت فایل را دوباره راه‌اندازی کنید و از فرستنده بخواهید دوباره تلاش کند.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    n,
    other: 'می‌خواهد ${n} فایل برای شما بفرستد',
  );
  @override
  String get subTitleMessage => 'یک پیام برای شما فرستاد:';
  @override
  String get subTitleLink => 'یک لینک برای شما فرستاد';
  @override
  String get canceled => 'فرستنده درخواست را لغو کرد.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$fa extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'دریافت نمی‌شود';
  @override
  String selected({required Object selected, required Object total}) => '${selected} از ${total} انتخاب شد';
  @override
  String get title => 'گزینه‌های دریافت';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'پوشهٔ برنامه';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'به دلیل وجود پوشه‌ها به‌طور خودکار خاموش شد.';
}

// Path: sendPage
class _Translations$sendPage$fa extends Translations$sendPage$en {
  _Translations$sendPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'در حال محاسبه کد سلامت فایل (${curr} / ${n})';
  @override
  String get waiting => 'در انتظار گیرنده';
  @override
  String get rejected => 'گیرنده درخواست را رد کرد.';
  @override
  String get tooManyAttempts => 'پین بیش از حد مجاز وارد شده است';
  @override
  String get busy => 'گیرنده در حال پردازش درخواست دیگری است.';
}

// Path: progressPage
class _Translations$progressPage$fa extends Translations$progressPage$en {
  _Translations$progressPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'فایل‌های دریافتی';
  @override
  String get sent => 'فایل‌های ارسالی';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    n,
    other: '${n} فایل',
  );
  @override
  String get retry => 'تلاش مجدد';
  @override
  String get titleSending => 'در حال ارسال فایل‌ها';
  @override
  String get titleReceiving => 'در حال دریافت فایل‌ها';
  @override
  String get savedToGallery => 'در گالری ذخیره شد';
  @override
  late final _Translations$progressPage$total$fa total = _Translations$progressPage$total$fa._(_root);
  @override
  late final _Translations$progressPage$remainingTime$fa remainingTime = _Translations$progressPage$remainingTime$fa._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$fa extends Translations$webSharePage$en {
  _Translations$webSharePage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'اشتراک‌گذاری از طریق لینک';
  @override
  String get loading => 'در حال آماده‌سازی پیوند دانلود';
  @override
  String get stopping => 'در حال توقف اشتراک‌گذاری با پیوند';
  @override
  String get error => 'آماده‌سازی پیوند دانلود ممکن نشد';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    n,
    one: 'این پیوند را در مرورگر باز کنید',
    other: 'یکی از این پیوندها را در مرورگر باز کنید',
  );
  @override
  String get requests => 'درخواست‌ها';
  @override
  String get noRequests => 'هنوز درخواستی وجود ندارد.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'تأیید خودکار درخواست‌ها';
  @override
  String get requirePin => 'نیاز به رمز (PIN)';
  @override
  String pinHint({required Object pin}) => 'رمز ورود: "${pin}"';
  @override
  String get encryptionHint => 'Kaze از گواهی خودامضا استفاده می‌کند. ممکن است مرورگر از شما تأیید بخواهد.';
  @override
  String pendingRequests({required Object n}) => 'درخواست‌های در انتظار: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$fa extends Translations$webReceivePage$en {
  _Translations$webReceivePage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'دریافت از طریق لینک';
}

// Path: aboutPage
class _Translations$aboutPage$fa extends Translations$aboutPage$en {
  _Translations$aboutPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'دربارهٔ Kaze';
  @override
  List<String> get description => [
    'با Kaze بین دستگاه‌های یک شبکهٔ محلی فایل، پوشه و متن ارسال کنید. به حساب کاربری یا اینترنت نیاز ندارید.',
  ];
  @override
  String get author => 'توسعه‌دهنده';
  @override
  String get contributors => 'مشارکت کنندگان';
  @override
  String get packagers => 'بسته‌بندها';
  @override
  String get translators => 'مترجمان';
  @override
  String get licenses => 'مجوزهای متن‌باز';
  @override
  String get diagnostics => 'عیب‌یابی';
  @override
  String get project => 'Kaze در GitHub';
  @override
  String get credits => 'قدردانی از مشارکت‌کنندگان LocalSend';
}

// Path: donationPage
class _Translations$donationPage$fa extends Translations$donationPage$en {
  _Translations$donationPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'کمک مالی';
  @override
  String get info =>
      'لوکال‌سند رایگان، متن‌باز و فاقد هرگونه تبلیغات است. اگر به این برنامه علاقه‌مندید، می‌توانید با کمک مالی از توسعه آن حمایت کنید.';
  @override
  String donate({required Object amount}) => 'کمک مالی به میزان ${amount}';
  @override
  String get thanks => 'از حمایت شما بسیار سپاسگزاریم!';
  @override
  String get restore => 'بازیابی خرید';
}

// Path: diagnostics
class _Translations$diagnostics$fa extends Translations$diagnostics$en {
  _Translations$diagnostics$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'حالت اشکال‌زدایی';
  @override
  String get portableMode => 'حالت قابل‌حمل';
  @override
  String get executable => 'مسیر فایل اجرایی';
  @override
  String get workingDirectory => 'پوشهٔ کاری';
  @override
  String get settingsPath => 'فایل تنظیمات';
  @override
  String get arguments => 'پارامترهای اجرا';
  @override
  String get discovery => 'یافتن دستگاه‌ها';
  @override
  String get httpLogs => 'گزارش‌های HTTP';
  @override
  String get copyLogs => 'کپی همهٔ گزارش‌ها';
  @override
  String get clearLogs => 'پاک کردن گزارش‌ها';
  @override
  String get clearSettings => 'پاک کردن تنظیمات';
  @override
  String get clearWarning => 'تنظیمات، موارد دلخواه، تاریخچه و هویت دستگاه پاک می‌شوند. سپس Kaze را دوباره راه‌اندازی کنید.';
  @override
  String get resetIdentity => 'بازنشانی هویت دستگاه';
  @override
  String get resetWarning => 'Kaze برای این دستگاه هویتی تازه می‌سازد. دستگاه‌های دیگر باید آن را دوباره تأیید کنند.';
  @override
  String get fingerprint => 'اثر انگشت گواهی (SHA-256)';
  @override
  String get certificate => 'گواهی';
  @override
  String get publicKey => 'کلید عمومی';
}

// Path: changelogPage
class _Translations$changelogPage$fa extends Translations$changelogPage$en {
  _Translations$changelogPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'تاریخچهٔ تغییرات بارگیری نشد.';
  @override
  String get translation => 'ترجمه';
  @override
  String get mobile => 'تلفن همراه';
  @override
  String get desktop => 'رایانه';
  @override
  String get breaking => 'تغییر ناسازگار با نسخهٔ قبل';
  @override
  String get other => 'سایر تغییرات';
  @override
  String get fixes => 'رفع اشکال';
  @override
  String get performance => 'کارایی';
  @override
  String get security => 'امنیت';
  @override
  String get features => 'ویژگی‌های جدید';
  @override
  String get title => 'تاریخچه تغییرات برنامه';
  @override
  String get preview => 'نسخهٔ پیش‌نمایش Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'در فایل اکسپلورر پوشه‌ای برای دریافت دستهٔ بعدی انتخاب کنید.',
      'از برنامه‌ای در اندروید به اشتراک بگذارید یا در Kaze فایل انتخاب کنید و هم‌زمان به چند دستگاه بفرستید.',
      'اگر مبدأ و مقصد پشتیبانی کنند، Kaze زمان آخرین تغییر فایل را حفظ می‌کند.',
    ],
    '0.1.0-beta.1': [
      'دستگاه‌های دلخواه حتی وقتی آفلاین هستند نمایش داده می‌شوند. فایل‌ها فقط به دستگاه‌های انتخاب‌شده‌ای فرستاده می‌شوند که آنلاین هستند.',
      'هنگام اتصال با نشانی IP، ستاره را انتخاب کنید تا مشخصات دستگاه را بررسی کنید و آن را به دلخواه‌ها بیفزایید.',
      'در گوشی یا تبلت، برای تغییر دستگاه بدون از دست دادن انتخاب فایل‌ها، روی پیکان کنار نام گیرنده بزنید.',
      'اگر برخی از فایل‌های به‌اشتراک‌گذاشته‌شده باز نشوند، Kaze به شما اطلاع می‌دهد. بقیهٔ فایل‌ها آمادهٔ ارسال می‌مانند.',
    ],
    '0.1.0-alpha.8': [
      'در تلفن روی نماد دستگاه در بالای صفحه بزنید تا اطلاعات شبکه را ببینید یا دریافت را روشن و خاموش کنید.',
      'در هر دستگاه جزئیات دستگاه دیگر را باز و همگام‌سازی کلیپ‌بورد را فعال کنید. متن یا فایل‌های پشتیبانی‌شده را از کلیپ‌بورد بفرستید و در دستگاه دیگر جای‌گذاری کنید. کپی به‌تنهایی باعث ارسال نمی‌شود.',
      'در ویندوز از منوی دریافت، پوشهٔ انتخابی برای دستهٔ بعدی را ببینید یا انتخابش را لغو کنید. پوشهٔ پیش‌فرض تغییر نمی‌کند.',
      'در تاریخچه یک انتقال را باز کنید تا حتی در صورت لغو یا انتقال ناقص، فایل‌های رسیده را ببینید.',
      'در صورت شکست انتقال، Kaze توضیح می‌دهد چه اتفاقی افتاده و چه می‌توانید بکنید.',
      'برای ارسال فایل، پوشه و متن از پایانه، ابزار مستقل Kaze CLI را برای ویندوز، macOS یا لینوکس دانلود کنید.',
    ],
    '0.1.0-alpha.7': [
      'در تبلت تک‌ستونه، فایل و رسانه را بالای فهرست دستگاه‌ها انتخاب کنید. دستگاه‌های نزدیک پس از اتصال در پایین نمایان می‌شوند.',
      'در نمای دوستونه، روی ردیف دستگاه بزنید تا انتخاب شود. از ستاره برای مدیریت دلخواه‌ها و از دکمهٔ اطلاعات برای دیدن جزئیات استفاده کنید.',
      'در تبلت دوستونه، پیش از انتخاب دستگاه روی ارسال بزنید. یک یا چند گیرنده انتخاب کنید یا پنل را ببندید تا پیش‌نویس حفظ شود.',
      'با چرخاندن تبلت، حتی اگر دلخواه‌ها باز باشد، انتخاب فایل‌ها و گیرنده‌ها حفظ می‌شود.',
    ],
    '0.1.0-alpha.6': [
      'در رایانه روی ارسال کلیک و یک یا چند دستگاه انتخاب کنید. اگر قبلاً انتخاب کرده باشید، انتقال بی‌درنگ شروع می‌شود. Kaze انتخاب را برای دفعهٔ بعد نگه می‌دارد.',
      'برای انتخاب دستگاه در رایانه روی ردیف آن کلیک کنید. ستاره و دکمهٔ اطلاعات انتخاب را تغییر نمی‌دهند.',
      'جزئیات دستگاه، تاریخچه و تنظیمات از حرکت‌های یکسان پیروی می‌کنند و گزینهٔ کاهش حرکت را رعایت می‌کنند.',
      'پیشرفت هر فایل را ببینید. با بستن نتایج، موارد ارسال‌نشده همچنان انتخاب‌شده می‌مانند.',
      'برای دیدن فایل‌ها، انتقال را از تاریخچه باز کنید. سوابق قدیمی بدون شمارهٔ دسته جدا نمایش داده می‌شوند.',
      'در اندروید، فایل‌های دریافتی را در پوشهٔ دانلودهای سیستم ذخیره کنید. در صورت امکان زمان تغییر عکس‌های ارسالی از گالری حفظ می‌شود.',
      'از پیوند اشتراکی فایل‌های دلخواه یا همهٔ آن‌ها را به‌صورت ZIP دانلود کنید.',
      'برای دریافت به‌روزرسانی کم‌حجم‌تر، فایل APK مناسب دستگاه خود را انتخاب کنید.',
    ],
    '0.1.0-alpha.5': [
      'در رایانه و تلفن به دنبال نماد سنجاب راه‌راه بگردید.',
      'رنگ شاه‌بلوطی را در حالت روشن و تیره امتحان کنید. در تنظیمات، از بخش رنگ، Kaze را انتخاب کنید.',
      'نماد سنجاب در آیکون‌های هماهنگ با تم، تنظیمات سریع و اعلان‌های انتقال اندروید دیده می‌شود.',
      'در macOS با بستن نتیجه یا شروع انتقال جدید، نتیجهٔ قبلی از نماد Dock حذف می‌شود.',
    ],
    '0.1.0-alpha.4': [
      'تلفن را افقی کنید تا فایل‌ها و دستگاه‌ها کنار هم قرار گیرند. هنگام پیمایش دکمهٔ ارسال در دسترس می‌ماند.',
      'با چرخاندن تبلت یا تغییر اندازهٔ نمای تقسیم‌شده، فایل‌ها و دستگاه‌های انتخابی حفظ می‌شوند. پنجره‌های عریض دوستونه‌اند.',
      'هنگام پیمایش عکس‌های اشتراکی از اندروید، پیش‌نمایش‌های کوچک در پس‌زمینه بارگیری می‌شوند.',
      'هنگام بستن پنل اشتراک‌گذاری دیگر دستگاهی دیگر یا صفحهٔ خالی Kaze لحظه‌ای دیده نمی‌شود.',
      'نام بلند فایل‌های دریافتی در یک سطر نمایش داده می‌شود.',
    ],
    '0.1.0-alpha.3': [
      'پیشرفت را در صفحهٔ انتقال دنبال و پوشهٔ مقصد را از ردیف دستگاه باز کنید.',
      'فایل‌ها، پیام‌ها و پیوندهای دریافتی را در همان صفحه بررسی کنید و به انتخاب قبلی برگردید.',
      'در اندروید، هنگام اشتراک‌گذاری از برنامه‌ای دیگر، آن برنامه پشت پنل Kaze نمایان می‌ماند.',
      'در فایل اکسپلورر، Kaze را در منوی «ارسال به» پیدا کنید.',
    ],
    '0.1.0-alpha.2': [
      'هنگام تغییر اندازه، بیشینه کردن یا بازگرداندن پنجره در رایانه، دستگاه‌های نزدیک و فایل‌های انتخابی کنار هم می‌مانند.',
      'در تنظیمات، به‌خاطر سپردن اندازه و جای پنجره را فعال کنید تا Kaze با آخرین اندازهٔ عادی باز شود.',
    ],
    '0.1.0-alpha.1': [
      'از رایانه فایل بفرستید یا برای دریافت دستهٔ بعدی پوشه انتخاب کنید.',
      'از برنامه‌ای روی تلفن به اشتراک بگذارید، انتخابتان را بررسی و یک یا چند دستگاه انتخاب کنید.',
      'اگر مبدأ و مقصد پشتیبانی کنند، زمان تغییر اصلی فایل حفظ می‌شود.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$fa extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'تازه‌های نسخهٔ ${version}';
  @override
  late final _Translations$whatsNewPage$changes$fa changes = _Translations$whatsNewPage$changes$fa._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$fa extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'ستودنی',
    'زیبا',
    'بزرگ',
    'درخشان',
    'تمیز',
    'باهوش',
    'باحال',
    'بامزه',
    'زرنگ',
    'مصمم',
    'پرانرژی',
    'چابک',
    'شگفت‌انگیز',
    'سریع',
    'شایسته',
    'سرحال',
    'خوب',
    'دلنشین',
    'باشکوه',
    'خوش‌تیپ',
    'جذاب',
    'مهربون',
    'دوست‌داشتنی',
    'رازآلود',
    'بی‌نظیر',
    'مودب',
    'صبور',
    'زیبا',
    'نیرومند',
    'مایه‌دار',
    'اسرارآمیز',
    'باهوش',
    'سرسخت',
    'خاص',
    'خوش‌فکر',
    'قدرتمند',
    'منظم',
    'خردمند',
  ];
  @override
  List<String> get fruits => [
    'سیب',
    'آووکادو',
    'موز',
    'توت',
    'بلوبری',
    'کلم',
    'هویج',
    'گیلاس',
    'نارگیل',
    'انگور',
    'لیمو',
    'کاهو',
    'انبه',
    'خربزه',
    'قارچ',
    'پیاز',
    'پرتقال',
    'پاپایا',
    'هلو',
    'گلابی',
    'آناناس',
    'سیب‌زمینی',
    'کدوتنبل',
    'تمشک',
    'توت‌فرنگی',
    'گوجه',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class _Translations$dialogs$fa extends Translations$dialogs$en {
  _Translations$dialogs$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$fa addFile = _Translations$dialogs$addFile$fa._(_root);
  @override
  late final _Translations$dialogs$openFile$fa openFile = _Translations$dialogs$openFile$fa._(_root);
  @override
  late final _Translations$dialogs$addressInput$fa addressInput = _Translations$dialogs$addressInput$fa._(_root);
  @override
  late final _Translations$dialogs$cancelSession$fa cancelSession = _Translations$dialogs$cancelSession$fa._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$fa cannotOpenFile = _Translations$dialogs$cannotOpenFile$fa._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$fa encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$fa._(_root);
  @override
  late final _Translations$dialogs$errorDialog$fa errorDialog = _Translations$dialogs$errorDialog$fa._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$fa favoriteDialog = _Translations$dialogs$favoriteDialog$fa._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$fa favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$fa._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$fa favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$fa._(_root);
  @override
  late final _Translations$dialogs$fileInfo$fa fileInfo = _Translations$dialogs$fileInfo$fa._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$fa fileNameInput = _Translations$dialogs$fileNameInput$fa._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$fa historyClearDialog = _Translations$dialogs$historyClearDialog$fa._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$fa localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$fa._(_root);
  @override
  late final _Translations$dialogs$messageInput$fa messageInput = _Translations$dialogs$messageInput$fa._(_root);
  @override
  late final _Translations$dialogs$noFiles$fa noFiles = _Translations$dialogs$noFiles$fa._(_root);
  @override
  late final _Translations$dialogs$noPermission$fa noPermission = _Translations$dialogs$noPermission$fa._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$fa notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$fa._(_root);
  @override
  late final _Translations$dialogs$qr$fa qr = _Translations$dialogs$qr$fa._(_root);
  @override
  late final _Translations$dialogs$quickActions$fa quickActions = _Translations$dialogs$quickActions$fa._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$fa quickSaveNotice = _Translations$dialogs$quickSaveNotice$fa._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$fa quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$fa._(_root);
  @override
  late final _Translations$dialogs$pin$fa pin = _Translations$dialogs$pin$fa._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$fa sendModeHelp = _Translations$dialogs$sendModeHelp$fa._(_root);
  @override
  late final _Translations$dialogs$zoom$fa zoom = _Translations$dialogs$zoom$fa._(_root);
}

// Path: sanitization
class _Translations$sanitization$fa extends Translations$sanitization$en {
  _Translations$sanitization$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'نام فایل نمی‌تواند خالی باشد';
  @override
  String get invalid => 'نام فایل حاوی کاراکترهای غیرمجاز است';
}

// Path: tray
class _Translations$tray$fa extends Translations$tray$en {
  _Translations$tray$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'خروج از Kaze';
  @override
  String get closeWindows => 'خروج';
}

// Path: web
class _Translations$web$fa extends Translations$web$en {
  _Translations$web$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'رمز (PIN) را وارد کنید';
  @override
  String get invalidPin => 'رمز اشتباه است';
  @override
  String get tooManyAttempts => 'تلاش‌های بیش از حد مجاز';
  @override
  String get rejected => 'پذیرفته نشد';
  @override
  String get files => 'فایل‌ها';
  @override
  String get fileName => 'نام فایل';
  @override
  String get size => 'حجم';
}

// Path: assetPicker
class _Translations$assetPicker$fa extends Translations$assetPicker$en {
  _Translations$assetPicker$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'تأیید';
  @override
  String get cancel => 'لغو';
  @override
  String get edit => 'ویرایش';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'بارگذاری ناموفق بود';
  @override
  String get original => 'اصلی';
  @override
  String get preview => 'پیش‌نمایش';
  @override
  String get select => 'انتخاب';
  @override
  String get emptyList => 'لیست خالی است';
  @override
  String get unSupportedAssetType => 'نوع فایل پشتیبانی نمی‌شود.';
  @override
  String get unableToAccessAll => 'عدم دسترسی به تمام فایل‌های دستگاه';
  @override
  String get viewingLimitedAssetsTip => 'تنها فایل‌ها و آلبوم‌های قابل دسترسی برای برنامه نمایش داده می‌شوند.';
  @override
  String get changeAccessibleLimitedAssets => 'برای به‌روزرسانی فایل‌های قابل دسترسی کلیک کنید';
  @override
  String get accessAllTip =>
      'برنامه فقط به برخی از فایل‌های دستگاه دسترسی دارد. به تنظیمات سیستم بروید و اجازه دسترسی به تمامی رسانه‌ها را اعطا کنید.';
  @override
  String get goToSystemSettings => 'رفتن به تنظیمات سیستم';
  @override
  String get accessLimitedAssets => 'ادامه با دسترسی محدود';
  @override
  String get accessiblePathName => 'فایل‌های قابل دسترسی';
  @override
  String get sTypeAudioLabel => 'صدا';
  @override
  String get sTypeImageLabel => 'تصویر';
  @override
  String get sTypeVideoLabel => 'ویدیو';
  @override
  String get sTypeOtherLabel => 'سایر رسانه‌ها';
  @override
  String get sActionPlayHint => 'پخش';
  @override
  String get sActionPreviewHint => 'پیش‌نمایش';
  @override
  String get sActionSelectHint => 'انتخاب';
  @override
  String get sActionSwitchPathLabel => 'تغییر مسیر';
  @override
  String get sActionUseCameraHint => 'استفاده از دوربین';
  @override
  String get sNameDurationLabel => 'مدت زمان';
  @override
  String get sUnitAssetCountLabel => 'تعداد';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$fa extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'آی‌پی:';
  @override
  String get port => 'پورت:';
  @override
  String get alias => 'نام دستگاه:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$fa extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'هر بار بپرس';
  @override
  String get favorites => 'فقط دستگاه‌های دلخواه';
  @override
  String get on => 'همهٔ دستگاه‌ها';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$fa extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'انتخاب محتوا';
  @override
  String get contentHint => 'فایل، پوشه، عکس یا متن';
  @override
  String get receiverOff => 'دریافت خاموش است';
  @override
  String get stoppingReceiver => 'در حال توقف دریافت';
  @override
  String get receiverInUse => 'پس از پایان انتقال و اشتراک‌گذاری می‌توانید این تنظیم را تغییر دهید.';
  @override
  String get receiverChanged => 'وضعیت دریافت تغییر کرد. بررسی کنید و دوباره تلاش کنید.';
  @override
  String get receiverStopFailed => 'توقف دریافت تأیید نشد.';
  @override
  String selected({required Object n}) => '${n} مورد انتخاب شد';
  @override
  String get clear => 'پاک کردن';
  @override
  String get cleared => 'انتخاب پاک شد';
  @override
  String get undo => 'واگرد';
  @override
  String get newDevice => 'افزودن دستگاه';
  @override
  String get to => 'ارسال به';
  @override
  String several({required Object n}) => 'ارسال به ${n} دستگاه';
  @override
  String get link => 'پیوند';
  @override
  String get browse => 'مرور فایل‌ها';
  @override
  String get browseHint => 'چند فایل را از انتخابگر فایل سیستم انتخاب کنید';
  @override
  String get folder => 'انتخاب پوشه';
  @override
  String get folderHint => 'فایل‌های زیرپوشه‌ها هم اضافه شوند';
  @override
  String get emptyFolder => 'این پوشه فایلی برای ارسال ندارد.';
  @override
  String get receive => 'فایل‌ها دریافت شوند؟';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$fa extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'آمادهٔ ارسال';
  @override
  String get empty => 'هنوز چیزی انتخاب نشده است';
  @override
  String pasteHint({required Object shortcut}) => 'برای جای‌گذاری فایل، تصویر یا متن، ${shortcut} را فشار دهید';
  @override
  String get remove => 'حذف از انتخاب';
  @override
  String get clear => 'پاک کردن انتخاب';
  @override
  String get title => 'انتخاب‌شده‌ها';
  @override
  String files({required Object files}) => '${files} انتخاب شد';
  @override
  String size({required Object size}) => 'حجم: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$fa extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'دوربین';
  @override
  String get albums => 'آلبوم‌ها';
  @override
  String get images => 'تصاویر';
  @override
  String get audio => 'صدا';
  @override
  String get videos => 'ویدیوها';
  @override
  String get otherFiles => 'سایر فایل‌ها';
  @override
  String get file => 'فایل';
  @override
  String get folder => 'پوشه';
  @override
  String get media => 'رسانه';
  @override
  String get text => 'متن';
  @override
  String get app => 'برنامه';
  @override
  String get clipboard => 'کلیپ‌بورد';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$fa extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'یک دریافت‌کننده';
  @override
  String get multiple => 'چندین دریافت‌کننده';
  @override
  String get link => 'اشتراک‌گذاری از طریق لینک';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$fa extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'عمومی';
  @override
  String get brightness => 'ظاهر';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$fa brightnessOptions = _Translations$settingsTab$general$brightnessOptions$fa._(
    _root,
  );
  @override
  String get color => 'رنگ';
  @override
  late final _Translations$settingsTab$general$colorOptions$fa colorOptions = _Translations$settingsTab$general$colorOptions$fa._(_root);
  @override
  String get language => 'زبان';
  @override
  late final _Translations$settingsTab$general$languageOptions$fa languageOptions = _Translations$settingsTab$general$languageOptions$fa._(_root);
  @override
  String get saveWindowPlacement => 'ذخیره موقعیت پنجره پس از خروج';
  @override
  String get saveWindowPlacementWindows => 'اندازه و جای پنجره به خاطر سپرده شود';
  @override
  String get alwaysOnTop => 'همیشه در بالا';
  @override
  String get alwaysOnTopUnavailable => 'در Wayland پشتیبانی نمی‌شود';
  @override
  String get minimizeToTray => 'ارسال برنامه به سیستم تری هنگام بستن';
  @override
  String get launchAtStartup => 'اجرای خودکار هنگام ورود به سیستم';
  @override
  String get launchMinimized => 'اجرای خودکار: اجرا به‌صورت پنجره پنهان';
  @override
  String get showInContextMenu => 'نمایش Kaze در منوهای فایل اکسپلورر';
  @override
  String get contextMenuHint =>
      'روی فایل‌ها راست‌کلیک کنید و از «ارسال به»، Kaze را انتخاب کنید. برای دریافت در پوشه، روی فضای خالی آن راست‌کلیک کنید.';
  @override
  String get softwareRendering => 'رندر نرم‌افزاری';
  @override
  String get softwareRenderingDescription =>
      'اگر پنجره هنگام اجرا خالی می‌ماند، دچار اختلال می‌شود یا بسته می‌شود، از این گزینه استفاده کنید. پس از راه‌اندازی مجدد اعمال می‌شود.';
  @override
  String get animations => 'پویانمایی‌ها';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$fa extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'دریافت';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'پایان خودکار';
  @override
  String get destination => 'مسیر ذخیره‌سازی';
  @override
  String get downloads => 'دانلودها';
  @override
  String get saveToGallery => 'ذخیره رسانه در گالری';
  @override
  String get saveToHistory => 'ذخیره در تاریخچه';
  @override
  String get verifyChecksums => 'تأیید اصالت و سلامت فایل‌ها هنگام دریافت';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$fa extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ارسال';
  @override
  String get shareViaLinkAutoAccept => 'تأیید خودکار درخواست‌ها در حالت «اشتراک‌گذاری از طریق لینک»';
  @override
  String get createChecksums => 'تولید کد ساختار و سلامت فایل هنگام ارسال';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$fa extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'شبکه';
  @override
  String get needRestart => 'برای اعمال تغییرات، دریافت را دوباره راه‌اندازی کنید';
  @override
  String get server => 'دریافت فایل';
  @override
  String get alias => 'نام دستگاه';
  @override
  String get deviceType => 'نوع دستگاه';
  @override
  late final _Translations$settingsTab$network$deviceTypes$fa deviceTypes = _Translations$settingsTab$network$deviceTypes$fa._(_root);
  @override
  String get deviceModel => 'مدل دستگاه';
  @override
  String get port => 'پورت';
  @override
  String get network => 'شبکه';
  @override
  late final _Translations$settingsTab$network$networkOptions$fa networkOptions = _Translations$settingsTab$network$networkOptions$fa._(_root);
  @override
  String get discoveryTimeout => 'مهلت جستجو (میلی‌ثانیه)';
  @override
  String get invalidTimeout => 'تعداد میلی‌ثانیه‌ها را به صورت عدد صحیح مثبت وارد کنید.';
  @override
  String get useSystemName => 'استفاده از نام سیستم';
  @override
  String get generateRandomAlias => 'ساخت نام دستگاه';
  @override
  String portWarning({required Object defaultPort}) =>
      'ممکن است به دلیل استفاده از پورت سفارشی، دستگاه‌های دیگر شما را شناسایی نکنند (پیش‌فرض: ${defaultPort})';
  @override
  String get encryption => 'رمزنگاری';
  @override
  String get multicastGroup => 'آدرس چندپخشی';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'ممکن است به دلیل استفاده از آدرس چندپخشی سفارشی، دستگاه‌های دیگر شما را شناسایی نکنند (پیش‌فرض: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$fa extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'سایر';
  @override
  String get support => 'حمایت از LocalSend';
  @override
  String get donate => 'کمک مالی';
  @override
  String get privacyPolicy => 'سیاست حفظ حریم خصوصی';
  @override
  String get termsOfUse => 'شرایط استفاده';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$fa extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'انجام این کار ممکن نشد. مجوزها را بررسی کنید یا تنظیمات دیوار آتش را دستی بازبینی کنید.';
  @override
  String confirm({required Object port}) =>
      'این قواعد اتصال‌های ورودی TCP و UDP را روی درگاه ${port} در همهٔ نمایه‌های شبکه مجاز می‌کنند. ویندوز اجازهٔ مدیر سیستم را درخواست می‌کند.';
  @override
  String get preview => 'مشاهدهٔ فرمان‌های دیوار آتش';
  @override
  String get symptom => 'می‌توانم بفرستم، اما دریافت نمی‌کنم';
  @override
  String solution({required Object port}) => 'بررسی کنید که دیوار آتش به Kaze اجازهٔ دریافت اتصال‌های TCP و UDP را روی درگاه ${port} می‌دهد.';
  @override
  String get openFirewall => 'باز کردن تنظیمات دیوار آتش';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$fa extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'دستگاه پیدا نمی‌شود';
  @override
  String get solution =>
      'هر دو دستگاه را به یک شبکهٔ محلی وصل کنید. درگاه، نشانی چندپخشی و تنظیمات رمزگذاری را مقایسه کنید. از فهرست دستگاه‌ها با نشانی IP هم می‌توانید وصل شوید.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$fa extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'هیچ‌یک از دستگاه‌ها وصل نمی‌شود';
  @override
  String get solution =>
      'مطمئن شوید دریافت در هر دو دستگاه روشن است. برخی شبکه‌های مهمان دستگاه‌ها را از هم جدا می‌کنند. شبکه‌ای را امتحان کنید که در آن ارتباط دستگاه‌ها مجاز باشد.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$fa extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'باز کردن فایل';
  @override
  String get showInFolder => 'نمایش پوشه';
  @override
  String get info => 'اطلاعات';
  @override
  String get deleteFromHistory => 'حذف از تاریخچه';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$fa extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'نام';
  @override
  String get version => 'نسخه';
  @override
  String protocol({required Object version}) => 'پروتکل نسخه ${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$fa extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'جزئیات اتصال';
  @override
  String get copy => 'کپی نشانی و درگاه';
  @override
  String get encrypted => 'اتصال رمزگذاری‌شده';
  @override
  String get unencrypted => 'اتصال بدون رمزگذاری';
  @override
  String get mixed => 'بعضی از نشانی‌ها رمزگذاری نشده‌اند';
  @override
  String get unavailable => 'نشانی محلی در دسترس نیست';
  @override
  String get you => 'شما';
  @override
  String get outgoing => 'از این دستگاه';
  @override
  String get incoming => 'از دستگاه دیگر';
  @override
  String get unreachable => 'اتصال به هیچ نشانی ممکن نشد';
  @override
  String get works => 'کار می‌کند';
  @override
  String get notTested => 'آزمایش نشده';
  @override
  String get failed => 'ناموفق';
  @override
  String get notSeen => 'دیده نشده';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$fa extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تاریخچهٔ اتصال‌ها';
  @override
  String get empty => 'هنوز اتصالی ثبت نشده است.';
  @override
  String get refresh => 'تازه‌سازی تاریخچه';
  @override
  String get copy => 'کپی تاریخچهٔ اتصال‌ها';
  @override
  String outbound({required Object protocol, required Object host}) => 'از طریق ${protocol} (${host}) در دسترس بود';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'از طریق ${protocol} (${host}) در دسترس نبود: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'از طریق ${protocol} (${host}) به ما متصل شد';
  @override
  String multicastInbound({required Object host}) => 'اعلان دریافت شد (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$fa extends Translations$progressPage$total$en {
  _Translations$progressPage$total$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$fa title = _Translations$progressPage$total$title$fa._(_root);
  @override
  String count({required Object curr, required Object n}) => 'فایل‌ها: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'حجم: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'سرعت: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$fa extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    m,
    other: '${m}د',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fa'))(
    h,
    other: '${h}س',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$fa extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$fa v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$fa._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$fa extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'افزودن به انتخاب‌شده‌ها';
  @override
  String get content => 'چه چیزی می‌خواهید اضافه کنید؟';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$fa extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'باز کردن فایل';
  @override
  String get content => 'آیا می‌خواهید فایل دریافتی را باز کنید؟';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$fa extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'اتصال به دستگاه';
  @override
  String get hashtag => 'هشتگ';
  @override
  String get ip => 'آدرس آی‌پی';
  @override
  String get recentlyUsed => 'اخیرا استفاده شده: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$fa extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'انتقال متوقف شود؟';
  @override
  String get content => 'فایل‌هایی را که انتقالشان کامل نشده است باید دوباره بفرستید.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$fa extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'نمی‌توان فایل را باز کرد ';
  @override
  String content({required Object file}) => 'بررسی کنید که «${file}» جابه‌جا، تغییر نام یا حذف نشده باشد.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$fa extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'رمزنگاری غیرفعال شد';
  @override
  String get content => 'وقتی رمزگذاری خاموش است، انتقال از طریق HTTP بدون رمزگذاری انجام می‌شود.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$fa extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$fa extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'علاقه‌مندی‌ها';
  @override
  String get noFavorites => 'هنوز دستگاه مورد علاقه‌ای وجود ندارد.';
  @override
  String get addFavorite => 'افزودن';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$fa extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'حذف از علاقه‌مندی‌ها';
  @override
  String content({required Object name}) => '«${name}» از علاقه‌مندی‌ها حذف شود؟';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$fa extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'این دستگاه از قبل در فهرست دلخواه است. برای به‌روزرسانی مشخصات آن را ذخیره کنید.';
  @override
  String get titleAdd => 'افزودن به علاقه‌مندی‌ها';
  @override
  String get titleEdit => 'ویرایش دستگاه دلخواه';
  @override
  String get name => 'نام دستگاه';
  @override
  String get auto => '(خودکار)';
  @override
  String get ip => 'آدرس آی پی';
  @override
  String get port => 'پورت';
  @override
  String get invalidPort => 'یک عدد صحیح بین 1 تا 65535 وارد کنید.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$fa extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'مشخصات فایل';
  @override
  String get fileName => 'نام فایل:';
  @override
  String get path => 'مسیر:';
  @override
  String get size => 'حجم:';
  @override
  String get sender => 'فرستنده:';
  @override
  String get time => 'زمان:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$fa extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تغییر نام فایل';
  @override
  String original({required Object original}) => 'اصلی: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$fa extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'پاکسازی تاریخچه';
  @override
  String get content => 'واقعاً می‌خواهید کل تاریخچه را حذف کنید؟';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$fa extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'تنظیمات باز نشد. اجازه‌های Kaze را دستی بررسی کنید.';
  @override
  String get title => 'اجازهٔ دسترسی به شبکهٔ محلی';
  @override
  String get description => 'برای یافتن دستگاه‌های نزدیک و انتقال فایل، در تنظیمات سیستم به Kaze اجازهٔ دسترسی به شبکهٔ محلی بدهید.';
  @override
  String get gotoSettings => 'باز کردن تنظیمات';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$fa extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'متن پیام';
  @override
  String get multiline => 'چندخطی';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$fa extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'فایلی انتخاب نشده است';
  @override
  String get content => 'لطفاً حداقل یک فایل را انتخاب کنید.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$fa extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'عدم وجود دسترسی';
  @override
  String get content => 'دسترسی رد شد. مجوزهای Kaze را در تنظیمات بررسی کنید.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$fa extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'در دسترس نیست';
  @override
  String get content => 'این ویژگی فقط در این پلتفرم‌ها پشتیبانی می‌شود:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$fa extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'کد QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$fa extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تغییر نام گروهی';
  @override
  String get counter => 'شماره‌ها';
  @override
  String get prefix => 'پیشوند نام';
  @override
  String get padZero => 'افزودن صفر در ابتدا';
  @override
  String get sortBeforeCount => 'ابتدا بر اساس نام مرتب کن';
  @override
  String get random => 'تصادفی';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$fa extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'هر کسی در این شبکه می‌تواند بدون درخواست تأیید برای شما فایل بفرستد.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$fa extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze فایل‌های دستگاه‌های دلخواه را خودکار می‌پذیرد.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$fa extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'هر کس پیوند دانلود را باز کند به این پین نیاز دارد.';
  @override
  String get receiveHint => 'برای ارسال فایل به این دستگاه باید این پین را وارد کرد.';
  @override
  String get field => 'پین';
  @override
  String get retry => 'پین درست نیست. دوباره تلاش کنید.';
  @override
  String get setTitle => 'تنظیم پین';
  @override
  String get title => 'رمز (PIN) را وارد کنید';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$fa extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'حالت‌های ارسال';
  @override
  String get single => 'به یک دستگاه ارسال کنید. پس از اتمام انتقال، انتخاب پاک می‌شود.';
  @override
  String get multiple => 'انتخاب را برای ارسال به دستگاه‌های دیگر نگه دارید.';
  @override
  String get link => 'پیوندی به اشتراک بگذارید تا افراد همان شبکه فایل‌های انتخاب‌شده را در مرورگر دانلود کنند.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$fa extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'بزرگ‌نمایی پیوند';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$fa extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'سیستم';
  @override
  String get dark => 'تیره';
  @override
  String get light => 'روشن';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$fa extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'سیستم';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'سفارشی';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$fa extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'سیستم';
  @override
  String get search => 'جستجوی زبان';
  @override
  String get noResults => 'زبانی یافت نشد';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$fa extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'همراه';
  @override
  String get desktop => 'رایانه';
  @override
  String get web => 'مرورگر';
  @override
  String get headless => 'خط فرمان';
  @override
  String get server => 'سرور';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$fa extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'همه';
  @override
  String get filtered => 'فیلترشده';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$fa extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'مجموع پیشرفت (${time})';
  @override
  String get finishedError => 'با خطا مواجه شد';
  @override
  String get canceledSender => 'توسط فرستنده لغو شد';
  @override
  String get canceledReceiver => 'توسط گیرنده لغو شد';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$fa extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$fa._(TranslationsFa root) : this._root = root, super.internal(root);

  final TranslationsFa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'رمزنگاری دیگر سرعت انتقال را کاهش نمی‌دهد. اگر قبلاً آن را خاموش کرده بودید، دوباره در این دستگاه فعال شده است.',
    'درخواست‌های دریافت شده از لیست علاقه‌مندی‌ها اکنون به صورت خودکار پذیرفته می‌شوند. این گزینه به صورت پیش‌فرض روشن است و می‌توانید آن را در تنظیمات غیرفعال کنید.',
    'در اندروید، انتقال فایل‌ها زمانی که برنامه در پس‌زمینه است یا صفحه نمایش خاموش است ادامه می‌یابد. در iOS، برنامه همچنان باید در پیش‌زمینه باقی بماند.',
  ];
}
