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
class TranslationsAr extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsAr({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ar,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ar>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsAr _root = this; // ignore: unused_field

  @override
  TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ar safety = _Translations$safety$ar._(_root);
  @override
  late final _Translations$failures$ar failures = _Translations$failures$ar._(_root);
  @override
  late final _Translations$general$ar general = _Translations$general$ar._(_root);
  @override
  late final _Translations$receiveTab$ar receiveTab = _Translations$receiveTab$ar._(_root);
  @override
  late final _Translations$favoriteDevices$ar favoriteDevices = _Translations$favoriteDevices$ar._(_root);
  @override
  late final _Translations$sendTab$ar sendTab = _Translations$sendTab$ar._(_root);
  @override
  late final _Translations$settingsTab$ar settingsTab = _Translations$settingsTab$ar._(_root);
  @override
  late final _Translations$troubleshootPage$ar troubleshootPage = _Translations$troubleshootPage$ar._(_root);
  @override
  late final _Translations$networkInterfacesPage$ar networkInterfacesPage = _Translations$networkInterfacesPage$ar._(_root);
  @override
  late final _Translations$receiveHistoryPage$ar receiveHistoryPage = _Translations$receiveHistoryPage$ar._(_root);
  @override
  late final _Translations$apkPickerPage$ar apkPickerPage = _Translations$apkPickerPage$ar._(_root);
  @override
  late final _Translations$deviceDetailsPage$ar deviceDetailsPage = _Translations$deviceDetailsPage$ar._(_root);
  @override
  late final _Translations$verifyPage$ar verifyPage = _Translations$verifyPage$ar._(_root);
  @override
  late final _Translations$receivePage$ar receivePage = _Translations$receivePage$ar._(_root);
  @override
  late final _Translations$receiveOptionsPage$ar receiveOptionsPage = _Translations$receiveOptionsPage$ar._(_root);
  @override
  late final _Translations$sendPage$ar sendPage = _Translations$sendPage$ar._(_root);
  @override
  late final _Translations$progressPage$ar progressPage = _Translations$progressPage$ar._(_root);
  @override
  late final _Translations$webSharePage$ar webSharePage = _Translations$webSharePage$ar._(_root);
  @override
  late final _Translations$webReceivePage$ar webReceivePage = _Translations$webReceivePage$ar._(_root);
  @override
  late final _Translations$aboutPage$ar aboutPage = _Translations$aboutPage$ar._(_root);
  @override
  late final _Translations$donationPage$ar donationPage = _Translations$donationPage$ar._(_root);
  @override
  late final _Translations$diagnostics$ar diagnostics = _Translations$diagnostics$ar._(_root);
  @override
  late final _Translations$changelogPage$ar changelogPage = _Translations$changelogPage$ar._(_root);
  @override
  late final _Translations$whatsNewPage$ar whatsNewPage = _Translations$whatsNewPage$ar._(_root);
  @override
  late final _Translations$aliasGenerator$ar aliasGenerator = _Translations$aliasGenerator$ar._(_root);
  @override
  late final _Translations$dialogs$ar dialogs = _Translations$dialogs$ar._(_root);
  @override
  late final _Translations$sanitization$ar sanitization = _Translations$sanitization$ar._(_root);
  @override
  late final _Translations$tray$ar tray = _Translations$tray$ar._(_root);
  @override
  late final _Translations$web$ar web = _Translations$web$ar._(_root);
  @override
  late final _Translations$assetPicker$ar assetPicker = _Translations$assetPicker$ar._(_root);
}

// Path: safety
class _Translations$safety$ar extends Translations$safety$en {
  _Translations$safety$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'جهاز لم تُتحقَّق هويته';
  @override
  String get review => 'تحقّق من المصدر قبل القبول';
  @override
  String get manual => 'افتح الملف من مدير الملفات';
  @override
  String get manualHint => 'حفظ Kaze الملف ولن يشغّله. تحقّق من اسمه ومصدره قبل فتحه.';
}

// Path: failures
class _Translations$failures$ar extends Translations$failures$en {
  _Translations$failures$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'تعذّر تحديث السجل. أعِد المحاولة.';
  @override
  String get deviceName => 'تعذّر الحصول على اسم الجهاز. أدخل اسمًا أو أنشئ اسمًا جديدًا.';
  @override
  String get setting => 'تعذّر حفظ هذا الإعداد. أعِد المحاولة.';
  @override
  String get pinLimit => 'اطلب من المستلم التأكد من رمز PIN وإعادة تشغيل الاستقبال قبل الإرسال مجددًا.';
  @override
  String get clipboardRead => 'تعذّرت قراءة الحافظة. انسخ العنصر مجددًا وأعِد المحاولة.';
  @override
  String get clipboardWrite => 'تعذّر تحديث الحافظة';
  @override
  String get clipboardWriteHint => 'وصل المحتوى إلى Kaze. يمكنك نسخه من تفاصيل النقل.';
  @override
  String get clipboardRevoked => 'مزامنة الحافظة متوقفة لهذا الجهاز. ابدأ عملية نقل جديدة للإرسال بالطريقة المعتادة.';
  @override
  String get clipboardMissing => 'لم يعد أحد الملفات المنسوخة متاحًا. انسخه مجددًا.';
  @override
  String get unreachable => 'تعذّر الاتصال بالجهاز المستلم';
  @override
  String get unreachableHint => 'وصّل الجهازين بالشبكة نفسها. افتح Kaze على الجهاز الآخر وفعّل الاستقبال.';
  @override
  String get address => 'تعذّر الاتصال بهذا الجهاز';
  @override
  String get addressHint => 'تحقّق من العنوان والمنفذ وتأكّد من استعداد الجهاز الآخر للاستقبال.';
  @override
  String get localAddress => 'هذا عنوان جهازك الحالي';
  @override
  String get localAddressHint => 'أدخل عنوان الجهاز الذي تريد الاتصال به.';
  @override
  String get identity => 'تعذّر التحقّق من هوية الجهاز';
  @override
  String get identityHint => 'قارن معلومات الجهاز مع الطرف الآخر ثم اختر الجهاز من جديد.';
  @override
  String get timeout => 'انتهت مهلة الاتصال';
  @override
  String get timeoutHint => 'تحقّق من الاتصال على الجهازين وأعِد المحاولة.';
  @override
  String get interrupted => 'انقطع النقل';
  @override
  String get interruptedHint => 'تحقّق من الملفات التي وصلت. بعد استعادة الاتصال يمكن للمرسل إرسال الملفات الناقصة مجددًا.';
  @override
  String get busy => 'جارٍ إنهاء عملية النقل السابقة';
  @override
  String get busyHint => 'أعِد المحاولة بعد قليل.';
  @override
  String get expired => 'انتهت صلاحية الطلب';
  @override
  String get expiredHint => 'اطلب من المرسل إعادة إرسال الملفات.';
  @override
  String get checksum => 'فشل التحقّق من الملف';
  @override
  String get checksumHint => 'البيانات المستلمة لا تطابق الملف الأصلي. أعِد نقل الملف.';
  @override
  String get storage => 'مساحة التخزين غير كافية';
  @override
  String get storageHint => 'وفّر بعض المساحة أو اختر مجلدًا آخر، ثم اطلب من المرسل إعادة إرسال الملفات الناقصة.';
  @override
  String get save => 'تعذّر حفظ الملف';
  @override
  String get saveHint => 'تحقّق من مجلد الوجهة وإذن الكتابة ثم اطلب من المرسل إعادة المحاولة.';
  @override
  String get unreadable => 'تعذّرت قراءة الملف';
  @override
  String get unreadableHint => 'تأكّد من أن الملف لا يزال موجودًا ثم اختره مجددًا.';
  @override
  String get send => 'تعذّر إكمال الإرسال';
  @override
  String get sendHint => 'تحقّق من الملفات المختارة والجهاز المستلم وأعِد المحاولة.';
  @override
  String get receive => 'تعذّر إكمال الاستلام';
  @override
  String get receiveHint => 'تحقّق من مجلد الوجهة والشبكة ثم اطلب من المرسل إعادة المحاولة.';
  @override
  String get notSent => 'لم يُرسَل';
  @override
  String get notReceived => 'لم يُستلَم';
  @override
  String get unconfirmed => 'تعذّر تأكيد الوصول';
  @override
  String get unconfirmedHint => 'تحقّق من وصول الملفات إلى الجهاز المستلم قبل إعادة إرسالها.';
  @override
  String get startup => 'تعذّر بدء Kaze';
  @override
  String get startupHint => 'أغلق Kaze ثم افتحه مجددًا.';
  @override
  String get receiver => 'تعذّر بدء الاستقبال. تحقّق من إعدادات الشبكة والمنفذ وأعِد المحاولة.';
  @override
  String get folder => 'تعذّر فتح المجلد. تأكّد من أنه لا يزال موجودًا.';
  @override
  String get gallery => 'تعذّر فتح الصور. افتح تطبيق المعرض لعرض العناصر المحفوظة.';
  @override
  String get destination => 'يتعذّر الحفظ في هذا المجلد. اختر مجلدًا آخر.';
  @override
  String get copy => 'تعذّر النسخ إلى الحافظة. أعِد المحاولة.';
  @override
  String get openLink => 'تعذّر فتح الرابط. تحقّق من العنوان أو انسخه إلى المتصفح.';
  @override
  String get logs => 'تعذّر تحميل سجل الاتصالات';
  @override
  String get refreshLogs => 'تعذّر التحديث. تظهر السجلات السابقة.';
  @override
  String get shareLink => 'تحقّق من الشبكة وتأكّد من تفعيل الاستقبال ثم أعِد المحاولة.';
  @override
  String get share => 'تعذّرت مشاركة العناصر. اختر الملفات أو الجهاز من جديد.';
  @override
  String get favorite => 'تعذّر تحديث المفضلة. أعِد المحاولة.';
  @override
  String get nickname => 'تعذّر حفظ الاسم المستعار. أعِد المحاولة.';
  @override
  String get summary => 'لم يكتمل النقل';
}

// Path: general
class _Translations$general$ar extends Translations$general$en {
  _Translations$general$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'اقبل';
  @override
  String get accepted => 'قُبلت';
  @override
  String get add => 'إضافة';
  @override
  String get advanced => 'متقدم';
  @override
  String get cancel => 'ألغِ';
  @override
  String get close => 'أغلِق';
  @override
  String get confirm => 'أكِّد';
  @override
  String get continueStr => 'أكمل';
  @override
  String get copy => 'انسخ';
  @override
  String get copiedToClipboard => 'نُسخ إلى الحافظة';
  @override
  String get decline => 'ارفض';
  @override
  String get done => 'تم';
  @override
  String get delete => 'احذف';
  @override
  String get edit => 'عدِّل';
  @override
  String get error => 'خطأ';
  @override
  String get example => 'مثال';
  @override
  String get files => 'ملفات';
  @override
  String get finished => 'انتهى';
  @override
  String get hide => 'أخفِ';
  @override
  String get off => 'إيقاف';
  @override
  String get offline => 'غير متصل بالانترنت';
  @override
  String get on => 'تشغيل';
  @override
  String get online => 'متصل بالانترنت';
  @override
  String get open => 'افتح';
  @override
  String get queue => 'صفّ';
  @override
  String get quickSave => 'حفظ سريع';
  @override
  String get quickSaveFromFavorites => 'الحفظ السريع من المفضلة';
  @override
  String get renamed => 'اعادة تسمية';
  @override
  String get reset => 'إعادة ضبط';
  @override
  String get restart => 'إعادة تشغيل';
  @override
  String get settings => 'الإعدادات';
  @override
  String get skipped => 'تم تخطيه';
  @override
  String get start => 'ابدأ';
  @override
  String get stop => 'قف';
  @override
  String get save => 'احفظ';
  @override
  String get unchanged => 'دون تغيير';
  @override
  String get unknown => 'مجهول';
  @override
  String get noItemInClipboard => 'لا توجد عناصر في الحافظة.';
}

// Path: receiveTab
class _Translations$receiveTab$ar extends Translations$receiveTab$en {
  _Translations$receiveTab$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'استلام';
  @override
  late final _Translations$receiveTab$infoBox$ar infoBox = _Translations$receiveTab$infoBox$ar._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ar quickSave = _Translations$receiveTab$quickSave$ar._(_root);
  @override
  String get link => 'الاستلام عبر رابط';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ar extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'الأجهزة المفضلة';
  @override
  String get other => 'أجهزة أخرى';
  @override
  String get missing => 'غير موجود';
  @override
  String offlineGroup({required Object n}) => 'المفضلات غير المتاحة (${n})';
  @override
  String reconnectFailed({required Object n}) => 'تعذّر الاتصال بالأجهزة (${n})';
  @override
  String get reconnect => 'إعادة الاتصال';
  @override
  String get refresh => 'إعادة البحث عن الأجهزة المفضلة غير المتاحة';
  @override
  String get remembered => 'سيُحدَّد هذا الجهاز مجددًا عند إعادة الاتصال به.';
  @override
  String get connect => 'اتصال';
  @override
  String get save => 'إضافة إلى المفضلات أيضًا';
  @override
  String get update => 'تحديث العنوان والتحديد';
  @override
  String get removeFavorite => 'إزالة من المفضلات';
  @override
  String get ipRequired => 'أدخل عنوان IP.';
  @override
  String get sticky => 'يتحقق Kaze من هوية الجهاز عند إعادة الاتصال. تغيير العنوان لا يستبدل الجهاز المحفوظ في المفضلات.';
  @override
  String get fullAddress => 'إدخال عنوان IP كاملًا';
  @override
  String get shortAddress => 'إدخال الجزء الأخير فقط من عنوان IP';
  @override
  String get editAddress => 'تعديل العنوان';
  @override
  String get saveAndSelect => 'إضافة الجهاز للمفضلات وتحديده';
  @override
  String get check => 'مراجعة الجهاز';
  @override
  String get checkHint => 'تحقق من اسم الجهاز وعنوانه قبل إضافته إلى المفضلات.';
  @override
  String get updateHint => 'هذا الجهاز ضمن المفضلات. سيبقى اسمه المستعار كما هو عند تحديث العنوان.';
}

// Path: sendTab
class _Translations$sendTab$ar extends Translations$sendTab$en {
  _Translations$sendTab$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'المساحة لا تكفي لإضافة هذه العناصر. وفّر بعض المساحة على هذا الجهاز وأعِد المحاولة.';
  @override
  String get readFailed => 'تعذّرت قراءة العناصر المحددة. تحقّق من أنها لا تزال متاحة واخترها مجددًا.';
  @override
  String get mediaFailed => 'تعذّر فتح مكتبة الصور. أعِد المحاولة أو اختر ملفًا.';
  @override
  late final _Translations$sendTab$mobile$ar mobile = _Translations$sendTab$mobile$ar._(_root);
  @override
  String get ready => 'جاهز للاستقبال';
  @override
  String get startingReceiver => 'جارٍ بدء الاستقبال';
  @override
  String get replaceContent => 'استبدال التحديد';
  @override
  String get dropToReplace => 'أفلت لاستبدال التحديد الحالي';
  @override
  String get noDevices => 'لا توجد أجهزة قريبة';
  @override
  String get chooseDevice => 'اختيار جهاز';
  @override
  String get connectByIp => 'الاتصال بعنوان IP';
  @override
  String get preparingShare => 'جارٍ تحضير العناصر المشتركة';
  @override
  String get connecting => 'جارٍ الاتصال بالجهاز';
  @override
  String get scanning => 'جارٍ البحث عن أجهزة قريبة…';
  @override
  String get discoveryHint => 'افتح Kaze على الجهازين ووصّلهما بالشبكة نفسها.';
  @override
  String sendTo({required Object device}) => 'إرسال إلى ${device}';
  @override
  String get ipSuffix => 'الجزء الأخير من العنوان';
  @override
  String get dropHere => 'أفلت الملفات أو المجلدات هنا';
  @override
  String get selectFiles => 'اختيار ملفات';
  @override
  String get receiveHere => 'استقبال الدفعة التالية هنا';
  @override
  String get currentBatch => 'آخر ما تم استلامه';
  @override
  String get nextBatch => 'سيتم حفظ الدفعة التالية في';
  @override
  String get restoreFolder => 'استخدام المجلد الافتراضي';
  @override
  String get invalidFolder => 'اختر مجلدًا موجودًا لعملية النقل التالية.';
  @override
  String get shareFailed => 'تعذّر فتح بعض الملفات المشتركة. أعِد اختيارها في Kaze.';
  @override
  String get pickerFailed => 'تعذّر فتح منتقي ملفات النظام. جرّب مشاركة الملفات مع Kaze من مدير الملفات.';
  @override
  String get unreadableSelection => 'تعذّرت قراءة بعض الملفات المحددة. اخترها مجددًا.';
  @override
  String get cameraFailed => 'تعذّر التقاط صورة. أعِد المحاولة أو اختر صورة من الألبومات.';
  @override
  String get transfers => 'عمليات النقل';
  @override
  String get chooseContent => 'اختر ما تريد إرساله';
  @override
  String get transfer => 'نقل';
  @override
  String get attribution => 'يستند Kaze إلى LocalSend وتتولى Cedarflake تطويره بشكل مستقل.';
  @override
  String get title => 'إرسال';
  @override
  late final _Translations$sendTab$selection$ar selection = _Translations$sendTab$selection$ar._(_root);
  @override
  late final _Translations$sendTab$picker$ar picker = _Translations$sendTab$picker$ar._(_root);
  @override
  String get shareIntentInfo => 'يمكنك أيضًا استخدام ميزة "مشاركة" بجهازك المحمول لتحديد الملفات بسهولة.';
  @override
  String get nearbyDevices => 'الأجهزة القريبة';
  @override
  String get thisDevice => 'هذا الجهاز';
  @override
  String get scan => 'ابحث عن أجهزة';
  @override
  String get manualSending => 'إرسال يدوي';
  @override
  String get sendMode => 'وضع الإرسال';
  @override
  late final _Translations$sendTab$sendModes$ar sendModes = _Translations$sendTab$sendModes$ar._(_root);
  @override
  String get sendModeHelp => 'شرح';
  @override
  String get help => 'تأكّد من اتصال الجهازين بالشبكة نفسها.';
  @override
  String get placeItems => 'ضع العناصر للمشاركة.';
}

// Path: settingsTab
class _Translations$settingsTab$ar extends Translations$settingsTab$en {
  _Translations$settingsTab$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'الإعدادات';
  @override
  late final _Translations$settingsTab$general$ar general = _Translations$settingsTab$general$ar._(_root);
  @override
  late final _Translations$settingsTab$receive$ar receive = _Translations$settingsTab$receive$ar._(_root);
  @override
  late final _Translations$settingsTab$send$ar send = _Translations$settingsTab$send$ar._(_root);
  @override
  late final _Translations$settingsTab$network$ar network = _Translations$settingsTab$network$ar._(_root);
  @override
  late final _Translations$settingsTab$other$ar other = _Translations$settingsTab$other$ar._(_root);
  @override
  String get advancedSettings => 'الإعدادات المتقدمة';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ar extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'حل المشكلات';
  @override
  String get subTitle => 'قارن هذه الإعدادات على الجهازين.';
  @override
  String get solution => 'الحل:';
  @override
  String get fixButton => 'السماح بالاتصالات الواردة';
  @override
  late final _Translations$troubleshootPage$firewall$ar firewall = _Translations$troubleshootPage$firewall$ar._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ar noDiscovery = _Translations$troubleshootPage$noDiscovery$ar._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ar noConnection = _Translations$troubleshootPage$noConnection$ar._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ar extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'واجهات الشبكة';
  @override
  String get info => 'يستخدم Kaze كل الشبكات المتاحة تلقائيًا. اختر الشبكات التي تريد استبعادها ثم أعِد تشغيل الاستقبال لتطبيق التغييرات.';
  @override
  String get preview => 'معاينة';
  @override
  String get whitelist => 'القائمة البيضاء';
  @override
  String get blacklist => 'القائمة السوداء';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ar extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'اكتمل جزئيًا';
  @override
  String get timedOut => 'انتهت المهلة';
  @override
  String get declined => 'رُفض';
  @override
  String get withdrawn => 'سُحب الطلب';
  @override
  String get canceled => 'أُلغي';
  @override
  String get failed => 'فشل';
  @override
  String get clipboardFile => 'ملف من الحافظة';
  @override
  String get clipboardExpired => 'انتهت صلاحية ملف الحافظة';
  @override
  String get earlier => 'سجلات سابقة';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
    n,
    zero: 'لا عناصر',
    one: 'عنصر واحد',
    two: 'عنصران',
    few: '${n} عناصر',
    many: '${n} عنصرًا',
    other: '${n} عنصر',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
    n,
    zero: 'لا عمليات نقل',
    one: 'عملية نقل واحدة',
    two: 'عمليتا نقل',
    few: '${n} عمليات نقل',
    many: '${n} عملية نقل',
    other: '${n} عملية نقل',
  );
  @override
  String get title => 'التاريخ';
  @override
  String get openFolder => 'افتح المجلد';
  @override
  String get deleteHistory => 'احذف التاريخ';
  @override
  String get empty => 'لا توجد عمليات نقل بعد';
  @override
  String get hint => 'ستظهر هنا الملفات والرسائل التي ترسلها أو تستلمها.';
  @override
  String get disabledHint => 'فعّل «الحفظ في السجل» في الإعدادات للاحتفاظ بسجل لعمليات النقل الجديدة.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ar entryActions = _Translations$receiveHistoryPage$entryActions$ar._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ar extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'التطبيقات (APK)';
  @override
  String get excludeSystemApps => 'استبعاد التطبيقات النظام';
  @override
  String get excludeAppsWithoutLaunchIntent => 'استبعاد التطبيقات غير القابلة للتشغيل';
  @override
  String get filters => 'تصفية التطبيقات';
  @override
  String get noResults => 'لا توجد تطبيقات مطابقة';
  @override
  String get loadFailed => 'تعذّر تحميل التطبيقات';
  @override
  String apps({required Object n}) => '${n} تطبيق';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ar extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'مزامنة الحافظة';
  @override
  String get clipboardSyncHint =>
      'عند تفعيل المزامنة على الجهازين، يحل ما ترسله من «الحافظة» محل محتوى حافظة الجهاز الآخر. تبقى الملفات في Kaze لمدة 24 ساعة.';
  @override
  String get clipboardNotSaved => 'تعذّر حفظ الإعداد. المزامنة متوقفة.';
  @override
  String get clipboardRevokePending => 'المزامنة متوقفة مؤقتًا. أعِد محاولة حفظ الإعداد قبل إعادة تشغيل Kaze.';
  @override
  String get clipboardUnavailable => 'يلزم اتصال مشفّر تم التحقّق من هويته.';
  @override
  String get title => 'تفاصيل الجهاز';
  @override
  String get nickname => 'اسم مستعار';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'يظهر على هذا الجهاز فقط. اتركه فارغًا لاستخدام اسم الجهاز.';
  @override
  String get favorite => 'المفضلة';
  @override
  String get verify => 'التحقّق من هوية الجهاز';
  @override
  String get verifyHint => 'تأكّد من تطابق الرموز أو البصمات على الجهازين.';
  @override
  late final _Translations$deviceDetailsPage$info$ar info = _Translations$deviceDetailsPage$info$ar._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ar channels = _Translations$deviceDetailsPage$channels$ar._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ar logs = _Translations$deviceDetailsPage$logs$ar._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ar extends Translations$verifyPage$en {
  _Translations$verifyPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تحقق';
  @override
  String get icons => 'الأيقونات';
  @override
  String get text => 'النص';
  @override
  String get question => 'هل يبدو متطابقًا على الجهاز الآخر؟';
}

// Path: receivePage
class _Translations$receivePage$ar extends Translations$receivePage$en {
  _Translations$receivePage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'تعذّر تأكيد الاستلام. أعِد تشغيل استقبال الملفات واطلب من المرسل إعادة المحاولة.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
    n,
    zero: 'لا يريد إرسال أي ملفات',
    one: 'يريد إرسال ملف إليك',
    two: 'يريد إرسال ملفين إليك',
    few: 'يريد إرسال ${n} ملفات إليك',
    many: 'يريد إرسال ${n} ملفًا إليك',
    other: 'يريد إرسال ${n} ملف إليك',
  );
  @override
  String get subTitleMessage => 'أرسل لك رسالة:';
  @override
  String get subTitleLink => 'أرسل لك ارتباط:';
  @override
  String get canceled => 'أُلغِيَ المرسل الطلب.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ar extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'لن يُستلم';
  @override
  String selected({required Object selected, required Object total}) => 'تم تحديد ${selected} من ${total}';
  @override
  String get title => 'خيارات الاستقبال';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'مجلد التطبيق';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'تم إيقافه تلقائيًا لوجود مجلدات.';
}

// Path: sendPage
class _Translations$sendPage$ar extends Translations$sendPage$en {
  _Translations$sendPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'يحسب تدقيق المجموع (${curr} / ${n})';
  @override
  String get waiting => 'بانتظار المستلم';
  @override
  String get rejected => 'المستلم رفض الطلب.';
  @override
  String get tooManyAttempts => 'محاولات إدخال رمز PIN كثيرة جدًا';
  @override
  String get busy => 'المستلم مشغول بطلب آخر.';
}

// Path: progressPage
class _Translations$progressPage$ar extends Translations$progressPage$en {
  _Translations$progressPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'الملفات المستلمة';
  @override
  String get sent => 'الملفات المرسلة';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
    n,
    zero: 'لا ملفات',
    one: 'ملف واحد',
    two: 'ملفان',
    few: '${n} ملفات',
    many: '${n} ملفًا',
    other: '${n} ملف',
  );
  @override
  String get retry => 'إعادة المحاولة';
  @override
  String get titleSending => 'جارِ إرسال الملفات';
  @override
  String get titleReceiving => 'جارِ استلام الملفات';
  @override
  String get savedToGallery => 'حُفظ في الصور';
  @override
  late final _Translations$progressPage$total$ar total = _Translations$progressPage$total$ar._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ar remainingTime = _Translations$progressPage$remainingTime$ar._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ar extends Translations$webSharePage$en {
  _Translations$webSharePage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'مشاركة عبر الرابط';
  @override
  String get loading => 'جارٍ تجهيز رابط التنزيل';
  @override
  String get stopping => 'جارٍ إيقاف المشاركة عبر الرابط';
  @override
  String get error => 'تعذّر تجهيز رابط التنزيل';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
    n,
    one: 'افتح هذا الرابط في المتصفح',
    other: 'افتح أحد هذه الروابط في المتصفح',
  );
  @override
  String get requests => 'الطلبات';
  @override
  String get noRequests => 'لا يوجد طلبات حتى الآن.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'قبول الطلبات تلقائيًا';
  @override
  String get requirePin => 'يتطلب رمز PIN';
  @override
  String pinHint({required Object pin}) => 'رمز PIN هو "${pin}"';
  @override
  String get encryptionHint => 'يستخدم Kaze شهادة موقّعة ذاتيًا. قد يطلب المتصفح تأكيدها.';
  @override
  String pendingRequests({required Object n}) => 'الطلبات المعلقة: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ar extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'استلم من خلال رابط';
}

// Path: aboutPage
class _Translations$aboutPage$ar extends Translations$aboutPage$en {
  _Translations$aboutPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'حول Kaze';
  @override
  List<String> get description => [
    'أرسل الملفات والمجلدات والنصوص بين الأجهزة على الشبكة المحلية نفسها باستخدام Kaze. لا تحتاج إلى حساب أو اتصال بالإنترنت.',
  ];
  @override
  String get author => 'المؤلف';
  @override
  String get contributors => 'المساهمون';
  @override
  String get packagers => 'محزمي التطبيقات';
  @override
  String get translators => 'المترجمون';
  @override
  String get licenses => 'تراخيص البرامج مفتوحة المصدر';
  @override
  String get diagnostics => 'التشخيص';
  @override
  String get project => 'Kaze على GitHub';
  @override
  String get credits => 'شكر للمساهمين في LocalSend';
}

// Path: donationPage
class _Translations$donationPage$ar extends Translations$donationPage$en {
  _Translations$donationPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تبرّع';
  @override
  String get info => 'LocalSend مجاني ومفتوح المصدر وبدون أي إعلانات. إذا أعجبك التطبيق، يمكنك دعم التطوير بالتبرع.';
  @override
  String donate({required Object amount}) => 'تبرّع ${amount}';
  @override
  String get thanks => 'شكراً جزيلاً!';
  @override
  String get restore => 'استعادة شراء';
}

// Path: diagnostics
class _Translations$diagnostics$ar extends Translations$diagnostics$en {
  _Translations$diagnostics$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'وضع التصحيح';
  @override
  String get portableMode => 'الوضع المحمول';
  @override
  String get executable => 'مسار الملف التنفيذي';
  @override
  String get workingDirectory => 'مجلد العمل';
  @override
  String get settingsPath => 'ملف الإعدادات';
  @override
  String get arguments => 'وسائط التشغيل';
  @override
  String get discovery => 'اكتشاف الأجهزة';
  @override
  String get httpLogs => 'سجلات HTTP';
  @override
  String get copyLogs => 'نسخ كل السجلات';
  @override
  String get clearLogs => 'مسح السجلات';
  @override
  String get clearSettings => 'مسح الإعدادات';
  @override
  String get clearWarning => 'ستُحذف التفضيلات والمفضلة والسجل وهوية الجهاز. أعِد تشغيل Kaze بعد ذلك.';
  @override
  String get resetIdentity => 'إعادة تعيين هوية الجهاز';
  @override
  String get resetWarning => 'سينشئ Kaze هوية جديدة لهذا الجهاز. على الأجهزة الأخرى التحقّق منها مجددًا.';
  @override
  String get fingerprint => 'بصمة الشهادة (SHA-256)';
  @override
  String get certificate => 'الشهادة';
  @override
  String get publicKey => 'المفتاح العام';
}

// Path: changelogPage
class _Translations$changelogPage$ar extends Translations$changelogPage$en {
  _Translations$changelogPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'تعذّر تحميل سجل التغييرات.';
  @override
  String get translation => 'الترجمة';
  @override
  String get mobile => 'الأجهزة المحمولة';
  @override
  String get desktop => 'الحاسوب';
  @override
  String get breaking => 'تغيير يؤثر في التوافق';
  @override
  String get other => 'تغييرات أخرى';
  @override
  String get fixes => 'إصلاحات';
  @override
  String get performance => 'الأداء';
  @override
  String get security => 'الأمان';
  @override
  String get features => 'ميزات جديدة';
  @override
  String get title => 'سجل التغييرات';
  @override
  String get preview => 'نسخة Kaze التجريبية';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'اختر في مستكشف الملفات مجلدًا لاستقبال الدفعة التالية.',
      'شارك من تطبيق Android أو اختر ملفات في Kaze وأرسلها إلى عدة أجهزة في آن واحد.',
      'يحتفظ Kaze بوقت التعديل الأصلي متى سمح المصدر والوجهة بذلك.',
    ],
    '0.1.0-beta.1': [
      'تبقى الأجهزة المفضّلة ظاهرة حتى عند انقطاع اتصالها. تُرسل الملفات إلى الأجهزة المتصلة فقط من بين الأجهزة التي اخترتها.',
      'عند الاتصال عبر عنوان IP، اختر النجمة لمراجعة بيانات الجهاز وإضافته إلى المفضّلة.',
      'على الهاتف أو الجهاز اللوحي، اضغط على السهم بجانب اسم المستلِم لتغيير الجهاز مع الاحتفاظ بالملفات المحددة.',
      'إذا تعذّر فتح بعض الملفات التي شاركتها، ينبّهك Kaze وتبقى الملفات الأخرى جاهزة للإرسال.',
    ],
    '0.1.0-alpha.8': [
      'على الهاتف، اضغط على رمز الجهاز في الأعلى لعرض معلومات الشبكة أو لتشغيل الاستقبال أو إيقافه.',
      'افتح تفاصيل الجهاز الآخر على كل جهاز وفعّل مزامنة الحافظة. أرسل نصًا أو ملفات مدعومة من «الحافظة» ثم الصقها على الجهاز الآخر. النسخ وحده لا يرسل شيئًا.',
      'على Windows، اعرض مجلد الدفعة التالية أو ألغِ اختياره من قائمة الاستقبال. لن يتغيّر المجلد الافتراضي.',
      'افتح عملية النقل في السجل لمعرفة الملفات التي وصلت حتى لو أُلغيت العملية أو اكتمل جزء منها فقط.',
      'إذا تعذّر النقل يوضح Kaze ما حدث وما يمكنك فعله.',
      'نزّل أداة Kaze CLI المستقلة لأنظمة Windows وmacOS وLinux لإرسال الملفات والمجلدات والنصوص من سطر الأوامر.',
    ],
    '0.1.0-alpha.7': [
      'على الأجهزة اللوحية ذات اللوحة الواحدة، اختر الملفات والوسائط أعلى قائمة الأجهزة. تظهر الأجهزة القريبة أسفلها عند اتصالها.',
      'في العرض بلوحتين، اضغط على صف الجهاز لاختياره. استخدم النجمة لإدارة المفضلة وزر المعلومات لعرض التفاصيل.',
      'في العرض بلوحتين، اضغط على «إرسال» قبل تحديد جهاز لفتح لوحة المستلمين. اختر جهازًا أو أكثر أو أغلق اللوحة للاحتفاظ بالمسودة.',
      'عند تدوير الجهاز اللوحي تبقى الملفات والأجهزة محددة حتى لو كانت المفضلة مفتوحة.',
    ],
    '0.1.0-alpha.6': [
      'انقر على «إرسال» على الحاسوب لاختيار جهاز أو أكثر. يبدأ النقل فورًا إذا سبق اختيار الأجهزة، ويتذكر Kaze اختيارك للدفعة التالية.',
      'انقر على صف الجهاز لاختياره. لا تؤثر النجمة وزر المعلومات في اختيارك.',
      'تستخدم تفاصيل الجهاز والسجل والإعدادات حركات انتقال موحّدة وتراعي إعداد تقليل الحركة.',
      'تابع نقل كل ملف على حدة. تبقى العناصر التي لم تُرسل محددة عند إغلاق النتائج.',
      'افتح عملية النقل في السجل لعرض ملفاتها. تظهر السجلات القديمة التي لا تحمل رقم دفعة منفصلة.',
      'احفظ الملفات الواردة في مجلد التنزيلات على Android. تحتفظ الصور المشتركة من المعرض بوقت التعديل متى توفر.',
      'نزّل الملفات المحددة أو الدفعة كاملة بصيغة ZIP من رابط المشاركة.',
      'اختر ملف APK المناسب لجهاز Android لتنزيل تحديث أصغر.',
    ],
    '0.1.0-alpha.5': [
      'ابحث عن رمز السنجاب المخطط على الحاسوب والهاتف.',
      'جرّب اللون الكستنائي في الوضعين الفاتح والداكن. اختر Kaze من الإعدادات ثم اللون.',
      'يظهر السنجاب في الأيقونات ذات السمات والإعدادات السريعة وإشعارات النقل على Android.',
      'على macOS، تختفي النتيجة السابقة من أيقونة Dock عند إغلاقها أو بدء نقل جديد.',
    ],
    '0.1.0-alpha.4': [
      'عند تدوير الهاتف أفقيًا تظهر الملفات والأجهزة متجاورة ويبقى زر الإرسال في متناول يدك أثناء التمرير.',
      'يمكنك تدوير الجهاز اللوحي أو تغيير حجم النافذة المقسمة دون فقدان اختياراتك. تعرض النوافذ الواسعة لوحتين.',
      'تصفّح الصور المشتركة من Android بينما تُحمّل المعاينات المصغّرة في الخلفية.',
      'عند إغلاق لوحة المشاركة لا يظهر جهاز آخر أو شاشة Kaze فارغة للحظة.',
      'تبقى أسماء الملفات الطويلة في سطر واحد عند مراجعتها قبل الاستلام.',
    ],
    '0.1.0-alpha.3': [
      'تابع التقدم في شاشة النقل وافتح مجلد الوجهة من صف الجهاز.',
      'راجع الملفات والرسائل والروابط الواردة من شاشة النقل نفسها ثم عُد إلى اختيارك السابق.',
      'عند المشاركة من تطبيق آخر على Android، يظل التطبيق ظاهرًا خلف لوحة Kaze.',
      'ستجد Kaze في قائمة «إرسال إلى» في مستكشف الملفات.',
    ],
    '0.1.0-alpha.2': [
      'غيّر حجم نافذة الحاسوب أو كبّرها أو استعد حجمها مع إبقاء الأجهزة القريبة والملفات المحددة جنبًا إلى جنب.',
      'فعّل تذكّر حجم النافذة وموضعها من الإعدادات لفتح Kaze بآخر حجم عادي.',
    ],
    '0.1.0-alpha.1': [
      'أرسل ملفات من الحاسوب أو اختر مجلدًا لاستقبال الدفعة التالية.',
      'شارك من تطبيق على هاتفك وراجع العناصر ثم اختر جهازًا أو أكثر.',
      'يُحفظ وقت التعديل الأصلي عندما يدعمه المصدر والوجهة.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ar extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'الجديد في ${version}';
  @override
  late final _Translations$whatsNewPage$changes$ar changes = _Translations$whatsNewPage$changes$ar._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ar extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'محبوب',
    'جميل',
    'كبير',
    'ساطع',
    'نظيف',
    'ذكي',
    'رائع',
    'جذاب',
    'ماكر',
    'مصمم',
    'نشيط',
    'فعال',
    'خيالي',
    'سريع',
    'جيد',
    'طازج',
    'حسن',
    'خلاب',
    'رائع',
    'جميل المظهر',
    'حار',
    'حنون',
    'محبوب',
    'صوفي',
    'مرتب',
    'لطيف',
    'صبور',
    'جميل',
    'قوي',
    'ثري',
    'سري',
    'ذكي',
    'صلب',
    'مميز',
    'استراتيجي',
    'قوي',
    'مرتب',
    'حكيم',
  ];
  @override
  List<String> get fruits => [
    'تفاح',
    'أفوكادو',
    'موز',
    'بلاك بيري',
    'توت',
    'بروكلي',
    'جزر',
    'كرز',
    'جوز الهند',
    'عنب',
    'ليمون',
    'خَسّ',
    'مانجو',
    'شمام',
    'فطر',
    'بصل',
    'برتقال',
    'بابايا',
    'خَوخ',
    'إجاص',
    'أناناس',
    'بطاطس',
    'يقطين',
    'توت العُليق',
    'فراولة',
    'طماطم',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$ar extends Translations$dialogs$en {
  _Translations$dialogs$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ar addFile = _Translations$dialogs$addFile$ar._(_root);
  @override
  late final _Translations$dialogs$openFile$ar openFile = _Translations$dialogs$openFile$ar._(_root);
  @override
  late final _Translations$dialogs$addressInput$ar addressInput = _Translations$dialogs$addressInput$ar._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ar cancelSession = _Translations$dialogs$cancelSession$ar._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ar cannotOpenFile = _Translations$dialogs$cannotOpenFile$ar._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ar encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ar._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ar errorDialog = _Translations$dialogs$errorDialog$ar._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ar favoriteDialog = _Translations$dialogs$favoriteDialog$ar._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ar favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ar._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ar favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ar._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ar fileInfo = _Translations$dialogs$fileInfo$ar._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ar fileNameInput = _Translations$dialogs$fileNameInput$ar._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ar historyClearDialog = _Translations$dialogs$historyClearDialog$ar._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ar localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ar._(_root);
  @override
  late final _Translations$dialogs$messageInput$ar messageInput = _Translations$dialogs$messageInput$ar._(_root);
  @override
  late final _Translations$dialogs$noFiles$ar noFiles = _Translations$dialogs$noFiles$ar._(_root);
  @override
  late final _Translations$dialogs$noPermission$ar noPermission = _Translations$dialogs$noPermission$ar._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ar notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ar._(_root);
  @override
  late final _Translations$dialogs$qr$ar qr = _Translations$dialogs$qr$ar._(_root);
  @override
  late final _Translations$dialogs$quickActions$ar quickActions = _Translations$dialogs$quickActions$ar._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ar quickSaveNotice = _Translations$dialogs$quickSaveNotice$ar._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ar quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ar._(_root);
  @override
  late final _Translations$dialogs$pin$ar pin = _Translations$dialogs$pin$ar._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ar sendModeHelp = _Translations$dialogs$sendModeHelp$ar._(_root);
  @override
  late final _Translations$dialogs$zoom$ar zoom = _Translations$dialogs$zoom$ar._(_root);
}

// Path: sanitization
class _Translations$sanitization$ar extends Translations$sanitization$en {
  _Translations$sanitization$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'لا يمكن أن يكون اسم الملف فارغًا';
  @override
  String get invalid => 'يحتوي اسم الملف على أحرف غير صالحة';
}

// Path: tray
class _Translations$tray$ar extends Translations$tray$en {
  _Translations$tray$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'إنهاء Kaze';
  @override
  String get closeWindows => 'اخرج';
}

// Path: web
class _Translations$web$ar extends Translations$web$en {
  _Translations$web$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'أدخل رمز PIN';
  @override
  String get invalidPin => 'رمز PIN غير صالح';
  @override
  String get tooManyAttempts => 'محاولات كثيرة جدًا';
  @override
  String get rejected => 'رُفض';
  @override
  String get files => 'الملفات';
  @override
  String get fileName => 'اسم الملف';
  @override
  String get size => 'الحجم';
}

// Path: assetPicker
class _Translations$assetPicker$ar extends Translations$assetPicker$en {
  _Translations$assetPicker$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'أكّد';
  @override
  String get cancel => 'ألغِ';
  @override
  String get edit => 'عدّل';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'فشل التحميل';
  @override
  String get original => 'أصلي';
  @override
  String get preview => 'معاينة';
  @override
  String get select => 'حدّد';
  @override
  String get emptyList => 'القائمة فارغة';
  @override
  String get unSupportedAssetType => 'نوع الملف غير مدعوم.';
  @override
  String get unableToAccessAll => 'لا يمكن الوصول إلى جميع الملفات الموجودة على الجهاز';
  @override
  String get viewingLimitedAssetsTip => 'إظهار الملفات والألبومات التي يمكن للتطبيق الوصول إليها فقط.';
  @override
  String get changeAccessibleLimitedAssets => 'انقر لتحديث الملفات التي يمكن الوصول إليها';
  @override
  String get accessAllTip =>
      'يمكن للتطبيق الوصول فقط إلى بعض الملفات على الجهاز. اذهب إلى إعدادات النظام واسمح للتطبيق بالوصول إلى جميع الوسائط على الجهاز.';
  @override
  String get goToSystemSettings => 'اذهب إلى إعدادات النظام';
  @override
  String get accessLimitedAssets => 'استمر بوصول محدود';
  @override
  String get accessiblePathName => 'ملفات يمكن الوصول إليها';
  @override
  String get sTypeAudioLabel => 'صوتي';
  @override
  String get sTypeImageLabel => 'صورة';
  @override
  String get sTypeVideoLabel => 'فيديو';
  @override
  String get sTypeOtherLabel => 'وسائط أخرى';
  @override
  String get sActionPlayHint => 'شغِّل';
  @override
  String get sActionPreviewHint => 'معاينة';
  @override
  String get sActionSelectHint => 'حدّد';
  @override
  String get sActionSwitchPathLabel => 'غيّر المسار';
  @override
  String get sActionUseCameraHint => 'استخدم الكاميرا';
  @override
  String get sNameDurationLabel => 'مدة';
  @override
  String get sUnitAssetCountLabel => 'عدد';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ar extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'منفذ:';
  @override
  String get alias => 'اسم الجهاز:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ar extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'اسأل في كل مرة';
  @override
  String get favorites => 'المفضلة فقط';
  @override
  String get on => 'كل الأجهزة';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ar extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'اختيار المحتوى';
  @override
  String get contentHint => 'ملفات أو مجلدات أو صور أو نص';
  @override
  String get receiverOff => 'الاستقبال متوقف';
  @override
  String get stoppingReceiver => 'جارٍ إيقاف الاستقبال';
  @override
  String get receiverInUse => 'يمكنك تغيير هذا الإعداد بعد انتهاء النقل والمشاركة.';
  @override
  String get receiverChanged => 'تغيّرت حالة الاستقبال. تحقّق منها وأعِد المحاولة.';
  @override
  String get receiverStopFailed => 'تعذّر تأكيد إيقاف الاستقبال.';
  @override
  String selected({required Object n}) => 'المحدد: ${n}';
  @override
  String get clear => 'مسح التحديد';
  @override
  String get cleared => 'أُلغي التحديد';
  @override
  String get undo => 'تراجع';
  @override
  String get newDevice => 'إضافة جهاز';
  @override
  String get to => 'إرسال إلى';
  @override
  String several({required Object n}) => 'إرسال إلى ${n} من الأجهزة';
  @override
  String get link => 'رابط';
  @override
  String get browse => 'تصفّح الملفات';
  @override
  String get browseHint => 'اختر عدة ملفات من منتقي ملفات النظام';
  @override
  String get folder => 'اختيار مجلد';
  @override
  String get folderHint => 'تضمين الملفات في المجلدات الفرعية';
  @override
  String get emptyFolder => 'لا توجد ملفات لإرسالها في هذا المجلد.';
  @override
  String get receive => 'هل تريد استقبال الملفات؟';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ar extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'جاهز للإرسال';
  @override
  String get empty => 'لم تحدد أي عنصر بعد';
  @override
  String pasteHint({required Object shortcut}) => 'اضغط على ${shortcut} للصق ملفات أو صور أو نص';
  @override
  String get remove => 'إزالة من التحديد';
  @override
  String get clear => 'مسح التحديد';
  @override
  String get title => 'اختيار';
  @override
  String files({required Object files}) => 'المحدد: ${files}';
  @override
  String size({required Object size}) => 'حجم: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ar extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'الكاميرا';
  @override
  String get albums => 'الألبومات';
  @override
  String get images => 'الصور';
  @override
  String get audio => 'الصوت';
  @override
  String get videos => 'الفيديو';
  @override
  String get otherFiles => 'ملفات أخرى';
  @override
  String get file => 'ملف';
  @override
  String get folder => 'مجلد';
  @override
  String get media => 'وسائط';
  @override
  String get text => 'نص';
  @override
  String get app => 'تطبيق';
  @override
  String get clipboard => 'الحافظة';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ar extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'مستلم واحد';
  @override
  String get multiple => 'متعدد المستلمين';
  @override
  String get link => 'مشاركة عبر الرابط';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ar extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'عام';
  @override
  String get brightness => 'السمة';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ar brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ar._(
    _root,
  );
  @override
  String get color => 'اللون';
  @override
  late final _Translations$settingsTab$general$colorOptions$ar colorOptions = _Translations$settingsTab$general$colorOptions$ar._(_root);
  @override
  String get language => 'اللغة';
  @override
  late final _Translations$settingsTab$general$languageOptions$ar languageOptions = _Translations$settingsTab$general$languageOptions$ar._(_root);
  @override
  String get saveWindowPlacement => 'إنهاء: حفظ موقع النافذة';
  @override
  String get saveWindowPlacementWindows => 'تذكّر حجم النافذة وموضعها';
  @override
  String get alwaysOnTop => 'دائمًا في المقدمة';
  @override
  String get alwaysOnTopUnavailable => 'غير مدعوم على Wayland';
  @override
  String get minimizeToTray => 'إنهاء : أخفاء في شريط المهام';
  @override
  String get launchAtStartup => 'تشغيل تلقائي بعد تسجيل الدخول';
  @override
  String get launchMinimized => 'تشغيل تلقائي: ابدأ مخفيًا';
  @override
  String get showInContextMenu => 'إظهار Kaze في قوائم مستكشف الملفات';
  @override
  String get contextMenuHint =>
      'انقر بزر الفأرة الأيمن على الملفات واختر «إرسال إلى» ثم Kaze. للاستقبال في مجلد، انقر بزر الفأرة الأيمن على مساحة فارغة فيه.';
  @override
  String get softwareRendering => 'العرض البرمجي';
  @override
  String get softwareRenderingDescription => 'استخدمه إذا ظلت النافذة فارغة أو ظهرت بها أعطال أو أُغلقت عند البدء. يسري بعد إعادة التشغيل.';
  @override
  String get animations => 'الرسوم المتحركة';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ar extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'استلم';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'إنهاء تلقائي';
  @override
  String get destination => 'احفظ في المجلد';
  @override
  String get downloads => 'التنزيلات';
  @override
  String get saveToGallery => 'حفظ الوسائط في المعرض';
  @override
  String get saveToHistory => 'حفظ في التاريخ';
  @override
  String get verifyChecksums => 'التحقق من المجاميع الاختبارية عند استلام الملفات';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ar extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'أرسِل';
  @override
  String get shareViaLinkAutoAccept => 'المشاركة عبر الرابط: قبول تلقائي';
  @override
  String get createChecksums => 'إنشاء المجاميع الاختبارية عند إرسال الملفات';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ar extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'شبكة الاتصال';
  @override
  String get needRestart => 'أعِد تشغيل الاستقبال لتطبيق التغييرات';
  @override
  String get server => 'استقبال الملفات';
  @override
  String get alias => 'اسم مستعار';
  @override
  String get deviceType => 'نوع الجهاز';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ar deviceTypes = _Translations$settingsTab$network$deviceTypes$ar._(_root);
  @override
  String get deviceModel => 'نموذج الجهاز';
  @override
  String get port => 'منفذ';
  @override
  String get network => 'الشبكة';
  @override
  late final _Translations$settingsTab$network$networkOptions$ar networkOptions = _Translations$settingsTab$network$networkOptions$ar._(_root);
  @override
  String get discoveryTimeout => 'مهلة الاكتشاف بالمللي ثانية';
  @override
  String get invalidTimeout => 'أدخل عددًا صحيحًا موجبًا بالمللي ثانية.';
  @override
  String get useSystemName => 'استخدم اسم النظام';
  @override
  String get generateRandomAlias => 'إنشاء اسم للجهاز';
  @override
  String portWarning({required Object defaultPort}) =>
      'ربما لا يتم الكشف عنك من قبل الأجهزة الأخرى لأنك تستخدم منفذ مخصص. (الافتراضي: ${defaultPort})';
  @override
  String get encryption => 'التعمية';
  @override
  String get multicastGroup => 'فرق البث المتعدد';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'ربما لا يتم الكشف عنك من قبل الأجهزة الأخرى لأنك تستخدم عنوان بث متعدد مخصص. (الافتراضي: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ar extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'أخرى';
  @override
  String get support => 'دعم LocalSend';
  @override
  String get donate => 'تبرّع';
  @override
  String get privacyPolicy => 'سياسة الخصوصيّة';
  @override
  String get termsOfUse => 'شروط الاستخدام';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ar extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'تعذّر إكمال الإجراء. تحقّق من الأذونات أو راجع إعدادات جدار الحماية يدويًا.';
  @override
  String confirm({required Object port}) =>
      'تسمح هذه القواعد باتصالات TCP وUDP الواردة على المنفذ ${port} في جميع ملفات تعريف الشبكة. سيطلب Windows إذن المسؤول.';
  @override
  String get preview => 'مراجعة أوامر جدار الحماية';
  @override
  String get symptom => 'يمكنني الإرسال فقط دون الاستقبال';
  @override
  String solution({required Object port}) => 'تحقّق من أن جدار الحماية يسمح لتطبيق Kaze باستقبال اتصالات TCP وUDP على المنفذ ${port}.';
  @override
  String get openFirewall => 'فتح إعدادات جدار الحماية';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ar extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'لا أجد الجهاز';
  @override
  String get solution =>
      'وصّل الجهازين بالشبكة المحلية نفسها. قارن المنفذ وعنوان البث المتعدد وإعدادات التشفير. يمكنك أيضًا الاتصال بعنوان IP من قائمة الأجهزة.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ar extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'يتعذّر الاتصال من كلا الجهازين';
  @override
  String get solution => 'تأكّد من تفعيل الاستقبال على الجهازين. تعزل بعض شبكات الضيوف الأجهزة عن بعضها. جرّب شبكة تسمح لها بالتواصل.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ar extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'افتح الملف';
  @override
  String get showInFolder => 'اعرض في المجلد';
  @override
  String get info => 'معلومات';
  @override
  String get deleteFromHistory => 'احذف من التاريخ';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ar extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'الاسم';
  @override
  String get version => 'الإصدار';
  @override
  String protocol({required Object version}) => 'البروتوكول v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ar extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تفاصيل الاتصال';
  @override
  String get copy => 'نسخ العنوان والمنفذ';
  @override
  String get encrypted => 'اتصال مشفّر';
  @override
  String get unencrypted => 'اتصال غير مشفّر';
  @override
  String get mixed => 'بعض العناوين غير مشفّرة';
  @override
  String get unavailable => 'لا يتوفر عنوان محلي';
  @override
  String get you => 'أنت';
  @override
  String get outgoing => 'من هذا الجهاز';
  @override
  String get incoming => 'من الجهاز الآخر';
  @override
  String get unreachable => 'تعذّر الاتصال بأي عنوان';
  @override
  String get works => 'يعمل';
  @override
  String get notTested => 'لم يُختبر';
  @override
  String get failed => 'فشل';
  @override
  String get notSeen => 'لم يُرصد';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ar extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'سجل الاتصالات';
  @override
  String get empty => 'لا توجد اتصالات مسجّلة بعد.';
  @override
  String get refresh => 'تحديث السجل';
  @override
  String get copy => 'نسخ سجل الاتصالات';
  @override
  String outbound({required Object protocol, required Object host}) => 'تم الوصول عبر ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => 'تعذر الوصول عبر ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'وصل إلينا عبر ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'تم استقبال إعلان (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ar extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ar title = _Translations$progressPage$total$title$ar._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ملفات: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'حجم: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'سرعة: ${speed}/ثانية';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ar extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
    m,
    other: '${m}د',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ar'))(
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
class _Translations$whatsNewPage$changes$ar extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ar v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ar._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ar extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'أضف إلى الاختيار';
  @override
  String get content => 'ماذا تريد أن تضيف؟';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ar extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'افتح الملف';
  @override
  String get content => 'أتريد فتح الملف المُستلم؟';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ar extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'الاتصال بجهاز';
  @override
  String get hashtag => 'رابطة هاشتاق';
  @override
  String get ip => 'عنوان IP';
  @override
  String get recentlyUsed => 'المستخدمة حديثًا: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ar extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'هل تريد إيقاف النقل؟';
  @override
  String get content => 'ستحتاج إلى إعادة إرسال الملفات التي لم يكتمل نقلها.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ar extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'لا يمكن فتح الملف';
  @override
  String content({required Object file}) => 'تحقّق مما إذا كان الملف «${file}» قد نُقل أو أُعيدت تسميته أو حُذف.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ar extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'التعمية مُعطّلة';
  @override
  String get content => 'عند إيقاف التشفير يتم النقل عبر HTTP دون تشفير.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ar extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ar extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'المفضلات';
  @override
  String get noFavorites => 'لا توجد أجهزة مفضلة بعد.';
  @override
  String get addFavorite => 'أضف';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ar extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'إزالة من المفضلات';
  @override
  String content({required Object name}) => 'هل تريد إزالة «${name}» من المفضلات؟';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ar extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'هذا الجهاز في المفضلة بالفعل. احفظ لتحديث بياناته.';
  @override
  String get titleAdd => 'أضف إلى المفضلات';
  @override
  String get titleEdit => 'تعديل جهاز مفضل';
  @override
  String get name => 'اسم الجهاز';
  @override
  String get auto => '(تلقائي)';
  @override
  String get ip => 'عنوان IP';
  @override
  String get port => 'المنفذ';
  @override
  String get invalidPort => 'أدخل عددًا صحيحًا بين 1 و 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ar extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'معلومات الملف';
  @override
  String get fileName => 'اسم الملف:';
  @override
  String get path => 'المسار:';
  @override
  String get size => 'الحجم:';
  @override
  String get sender => 'المرسل:';
  @override
  String get time => 'الوقت:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ar extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'إعادة تسمية الملف';
  @override
  String original({required Object original}) => 'أصلي: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ar extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'امسح التاريخ';
  @override
  String get content => 'أترغب حقًا في مسح التاريخ بالكامل؟';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ar extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'تعذّر فتح الإعدادات. تحقّق من أذونات Kaze يدويًا.';
  @override
  String get title => 'السماح بالوصول إلى الشبكة المحلية';
  @override
  String get description => 'للعثور على الأجهزة القريبة ونقل الملفات، اسمح لتطبيق Kaze بالوصول إلى الشبكة المحلية في إعدادات النظام.';
  @override
  String get gotoSettings => 'فتح الإعدادات';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ar extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'اكتب رسالة';
  @override
  String get multiline => 'متعدد الأسطر';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ar extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'لم يتم اختيار اي ملف';
  @override
  String get content => 'الرجاء تحديد ملف واحد على الأقل.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ar extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'بدون إذن';
  @override
  String get content => 'رُفض الوصول. تحقّق من أذونات Kaze في الإعدادات.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ar extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'غير متاح';
  @override
  String get content => 'هذه الميزة متاحة فقط على:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ar extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'رمز QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ar extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'إعادة تسمية مجموعة ملفات';
  @override
  String get counter => 'الأرقام';
  @override
  String get prefix => 'بادئة الاسم';
  @override
  String get padZero => 'إضافة أصفار في البداية';
  @override
  String get sortBeforeCount => 'الترتيب بالاسم أولًا';
  @override
  String get random => 'عشوائي';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ar extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'يمكن لأي شخص على هذه الشبكة إرسال ملفات إليك دون طلب موافقتك أولًا.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ar extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'سيقبل Kaze الملفات الواردة من أجهزتك المفضلة تلقائيًا.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ar extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'يحتاج كل من يفتح رابط التنزيل إلى رمز PIN هذا.';
  @override
  String get receiveHint => 'يحتاج المرسل إلى رمز PIN هذا لإرسال الملفات إلى هذا الجهاز.';
  @override
  String get field => 'رمز PIN';
  @override
  String get retry => 'رمز PIN غير صحيح. أعِد المحاولة.';
  @override
  String get setTitle => 'تعيين رمز PIN';
  @override
  String get title => 'أدخل رمز PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ar extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'أوضاع الإرسال';
  @override
  String get single => 'أرسل إلى جهاز واحد وامسح التحديد عند اكتمال النقل.';
  @override
  String get multiple => 'احتفظ بالتحديد لإرساله إلى أجهزة أخرى.';
  @override
  String get link => 'شارك رابطًا ليتمكن شخص على الشبكة نفسها من تنزيل الملفات المحددة عبر المتصفح.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ar extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'تكبير الرابط';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ar extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'النظام';
  @override
  String get dark => 'داكنة';
  @override
  String get light => 'فاتحة';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ar extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'النظام';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'مخصص';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ar extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'النظام';
  @override
  String get search => 'البحث عن لغة';
  @override
  String get noResults => 'لا توجد لغات مطابقة';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ar extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'جهاز محمول';
  @override
  String get desktop => 'حاسوب';
  @override
  String get web => 'متصفح';
  @override
  String get headless => 'سطر الأوامر';
  @override
  String get server => 'خادم';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ar extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'الكل';
  @override
  String get filtered => 'مُصفاة';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ar extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'التقدم الكلي (${time})';
  @override
  String get finishedError => 'انتهى مع وجود خطأ';
  @override
  String get canceledSender => 'أُلغِيَ من قِبل المرسل';
  @override
  String get canceledReceiver => 'أُلغِيَ من قِبل المُستلم';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ar extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ar._(TranslationsAr root) : this._root = root, super.internal(root);

  final TranslationsAr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'لم تعد التعمية تُبطئ عمليات النقل. وقد أُعيد تفعيلها على هذا الجهاز إذا كنت قد أقفت تشغيلها من قبل.',
    'يتم الآن قبول الطلبات الواردة من المفضلات تلقائيًا. هذه الميزة مفعَّلة افتراضيًا ويمكن تعطيلها من خلال الإعدادات.',
    'في نظام أندرويد، تستمر عمليات النقل حتى عندما يكون التطبيق قيد التشغيل في الخلفية أو تكون الشاشة مطفأة. أما في نظام iOS، فيجب أن يظل التطبيق قيد التشغيل في المقدمة.',
  ];
}
