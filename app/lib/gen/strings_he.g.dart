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
class TranslationsHe extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsHe({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.he,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <he>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsHe _root = this; // ignore: unused_field

  @override
  TranslationsHe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHe(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$he safety = _Translations$safety$he._(_root);
  @override
  late final _Translations$failures$he failures = _Translations$failures$he._(_root);
  @override
  late final _Translations$general$he general = _Translations$general$he._(_root);
  @override
  late final _Translations$receiveTab$he receiveTab = _Translations$receiveTab$he._(_root);
  @override
  late final _Translations$favoriteDevices$he favoriteDevices = _Translations$favoriteDevices$he._(_root);
  @override
  late final _Translations$sendTab$he sendTab = _Translations$sendTab$he._(_root);
  @override
  late final _Translations$settingsTab$he settingsTab = _Translations$settingsTab$he._(_root);
  @override
  late final _Translations$troubleshootPage$he troubleshootPage = _Translations$troubleshootPage$he._(_root);
  @override
  late final _Translations$networkInterfacesPage$he networkInterfacesPage = _Translations$networkInterfacesPage$he._(_root);
  @override
  late final _Translations$receiveHistoryPage$he receiveHistoryPage = _Translations$receiveHistoryPage$he._(_root);
  @override
  late final _Translations$apkPickerPage$he apkPickerPage = _Translations$apkPickerPage$he._(_root);
  @override
  late final _Translations$deviceDetailsPage$he deviceDetailsPage = _Translations$deviceDetailsPage$he._(_root);
  @override
  late final _Translations$verifyPage$he verifyPage = _Translations$verifyPage$he._(_root);
  @override
  late final _Translations$receivePage$he receivePage = _Translations$receivePage$he._(_root);
  @override
  late final _Translations$receiveOptionsPage$he receiveOptionsPage = _Translations$receiveOptionsPage$he._(_root);
  @override
  late final _Translations$sendPage$he sendPage = _Translations$sendPage$he._(_root);
  @override
  late final _Translations$progressPage$he progressPage = _Translations$progressPage$he._(_root);
  @override
  late final _Translations$webSharePage$he webSharePage = _Translations$webSharePage$he._(_root);
  @override
  late final _Translations$webReceivePage$he webReceivePage = _Translations$webReceivePage$he._(_root);
  @override
  late final _Translations$aboutPage$he aboutPage = _Translations$aboutPage$he._(_root);
  @override
  late final _Translations$donationPage$he donationPage = _Translations$donationPage$he._(_root);
  @override
  late final _Translations$diagnostics$he diagnostics = _Translations$diagnostics$he._(_root);
  @override
  late final _Translations$changelogPage$he changelogPage = _Translations$changelogPage$he._(_root);
  @override
  late final _Translations$whatsNewPage$he whatsNewPage = _Translations$whatsNewPage$he._(_root);
  @override
  late final _Translations$dialogs$he dialogs = _Translations$dialogs$he._(_root);
  @override
  late final _Translations$sanitization$he sanitization = _Translations$sanitization$he._(_root);
  @override
  late final _Translations$tray$he tray = _Translations$tray$he._(_root);
  @override
  late final _Translations$web$he web = _Translations$web$he._(_root);
  @override
  late final _Translations$assetPicker$he assetPicker = _Translations$assetPicker$he._(_root);
}

// Path: safety
class _Translations$safety$he extends Translations$safety$en {
  _Translations$safety$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'מכשיר לא מאומת';
  @override
  String get review => 'כדאי לבדוק את המקור לפני האישור';
  @override
  String get manual => 'פתיחה דרך מנהל הקבצים';
  @override
  String get manualHint => 'הקובץ נשמר ב־Kaze אך לא יופעל אוטומטית. יש לבדוק את השם והמקור שלו לפני הפתיחה.';
}

// Path: failures
class _Translations$failures$he extends Translations$failures$en {
  _Translations$failures$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'לא ניתן לעדכן את ההיסטוריה. נסו שוב.';
  @override
  String get deviceName => 'לא ניתן לקבל את שם המכשיר. אפשר להזין שם או ליצור שם חדש.';
  @override
  String get setting => 'שמירת ההגדרה נכשלה. נסו שוב.';
  @override
  String get pinLimit => 'לפני שליחה חוזרת, בקשו מהנמען לבדוק את קוד ה־PIN ולהפעיל מחדש את הקבלה.';
  @override
  String get clipboardRead => 'לא ניתן לקרוא את לוח ההעתקה. העתיקו את הפריט מחדש ונסו שוב.';
  @override
  String get clipboardWrite => 'עדכון לוח ההעתקה נכשל';
  @override
  String get clipboardWriteHint => 'התוכן התקבל ב־Kaze. אפשר להעתיק אותו מפרטי ההעברה.';
  @override
  String get clipboardRevoked => 'סנכרון לוח ההעתקה כבוי למכשיר זה. לשליחה רגילה התחילו העברה חדשה.';
  @override
  String get clipboardMissing => 'אחד הקבצים שהועתקו כבר לא זמין. העתיקו אותו שוב.';
  @override
  String get unreachable => 'אין גישה למכשיר המקבל';
  @override
  String get unreachableHint => 'חברו את שני המכשירים לאותה רשת. פתחו את Kaze במכשיר השני והפעילו קבלת קבצים.';
  @override
  String get address => 'לא ניתן להתחבר למכשיר הזה';
  @override
  String get addressHint => 'בדקו את הכתובת ואת היציאה, וודאו שהמכשיר השני מוכן לקבל קבצים.';
  @override
  String get localAddress => 'זו הכתובת של המכשיר הזה';
  @override
  String get localAddressHint => 'הזינו את הכתובת של המכשיר שאליו ברצונכם להתחבר.';
  @override
  String get identity => 'אימות המכשיר נכשל';
  @override
  String get identityHint => 'השוו את פרטי המכשיר עם הצד השני ובחרו בו שוב.';
  @override
  String get timeout => 'הזמן הקצוב לחיבור הסתיים';
  @override
  String get timeoutHint => 'בדקו את החיבור בשני המכשירים ונסו שוב.';
  @override
  String get interrupted => 'ההעברה נקטעה';
  @override
  String get interruptedHint => 'בדקו אילו קבצים הגיעו. לאחר החיבור מחדש ניתן לשלוח שוב את הקבצים החסרים.';
  @override
  String get busy => 'ההעברה הקודמת עדיין מסתיימת';
  @override
  String get busyHint => 'נסו שוב בעוד רגע.';
  @override
  String get expired => 'תוקף הבקשה פג';
  @override
  String get expiredHint => 'בקשו מהשולח לשלוח שוב את הקבצים.';
  @override
  String get checksum => 'אימות הקובץ נכשל';
  @override
  String get checksumHint => 'הנתונים שהתקבלו לא תואמים לקובץ המקורי. נסו להעביר שוב.';
  @override
  String get storage => 'אין מספיק מקום אחסון';
  @override
  String get storageHint => 'פנו מקום או בחרו תיקייה אחרת, ואז בקשו מהשולח לשלוח שוב את הקבצים החסרים.';
  @override
  String get save => 'שמירת הקובץ נכשלה';
  @override
  String get saveHint => 'בדקו את תיקיית היעד ואת הרשאת הכתיבה ובקשו מהשולח לנסות שוב.';
  @override
  String get unreadable => 'לא ניתן לקרוא את הקובץ';
  @override
  String get unreadableHint => 'ודאו שהקובץ עדיין קיים ובחרו אותו שוב.';
  @override
  String get send => 'השליחה לא הושלמה';
  @override
  String get sendHint => 'בדקו את הקבצים שנבחרו ואת המכשיר המקבל ונסו שוב.';
  @override
  String get receive => 'הקבלה לא הושלמה';
  @override
  String get receiveHint => 'בדקו את תיקיית היעד ואת הרשת, ובקשו מהשולח לנסות שוב.';
  @override
  String get notSent => 'לא נשלח';
  @override
  String get notReceived => 'לא התקבל';
  @override
  String get unconfirmed => 'לא ניתן לאשר את המסירה';
  @override
  String get unconfirmedHint => 'לפני שליחה חוזרת, בדקו אם הקבצים הגיעו למכשיר המקבל.';
  @override
  String get startup => 'הפעלת Kaze נכשלה';
  @override
  String get startupHint => 'סגרו את Kaze ופתחו אותה שוב.';
  @override
  String get receiver => 'לא ניתן להתחיל בקבלה. בדקו את הגדרות הרשת והיציאה ונסו שוב.';
  @override
  String get folder => 'לא ניתן לפתוח את התיקייה. בדקו שהיא עדיין קיימת.';
  @override
  String get gallery => 'לא ניתן לפתוח את התמונות. אפשר לראות את הפריטים שנשמרו באפליקציית הגלריה.';
  @override
  String get destination => 'לא ניתן לשמור בתיקייה זו. בחרו תיקייה אחרת.';
  @override
  String get copy => 'ההעתקה ללוח נכשלה. נסו שוב.';
  @override
  String get openLink => 'לא ניתן לפתוח את הקישור. בדקו את הכתובת או העתיקו אותה לדפדפן.';
  @override
  String get logs => 'טעינת היסטוריית החיבורים נכשלה';
  @override
  String get refreshLogs => 'הרענון נכשל. הרשומות הקודמות מוצגות.';
  @override
  String get shareLink => 'בדקו את הרשת וודאו שהקבלה מופעלת, ואז נסו שוב.';
  @override
  String get share => 'שיתוף הפריטים נכשל. בחרו שוב את הקבצים או את המכשיר.';
  @override
  String get favorite => 'עדכון המועדפים נכשל. נסו שוב.';
  @override
  String get nickname => 'שמירת הכינוי נכשלה. נסו שוב.';
  @override
  String get summary => 'ההעברה לא הושלמה';
}

// Path: general
class _Translations$general$he extends Translations$general$en {
  _Translations$general$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'אישור';
  @override
  String get accepted => 'התקבל';
  @override
  String get add => 'הוספה';
  @override
  String get advanced => 'מידע נוסף';
  @override
  String get cancel => 'ביטול';
  @override
  String get close => 'סגור';
  @override
  String get confirm => 'אישור';
  @override
  String get continueStr => 'המשך';
  @override
  String get copy => 'העתקה';
  @override
  String get copiedToClipboard => 'הועתק ללוח';
  @override
  String get decline => 'דחיה';
  @override
  String get done => 'אישור';
  @override
  String get delete => 'מחיקה';
  @override
  String get edit => 'עריכה';
  @override
  String get error => 'שגיאה';
  @override
  String get example => 'דוגמא';
  @override
  String get files => 'קבצים';
  @override
  String get finished => 'הסתיים';
  @override
  String get hide => 'הסתרה';
  @override
  String get off => 'כבויה';
  @override
  String get offline => 'כבוי';
  @override
  String get on => 'פעילה';
  @override
  String get online => 'מקוון';
  @override
  String get open => 'פתח';
  @override
  String get queue => 'תור';
  @override
  String get quickSave => 'שמירה מהירה';
  @override
  String get quickSaveFromFavorites => 'שמירה מהירה ממועדפים';
  @override
  String get renamed => 'שונה שם';
  @override
  String get reset => 'איפוס';
  @override
  String get restart => 'הפעל מחדש';
  @override
  String get settings => 'הגדרות';
  @override
  String get skipped => 'דילג';
  @override
  String get start => 'התחל';
  @override
  String get stop => 'עצור';
  @override
  String get save => 'שמור';
  @override
  String get unchanged => 'ללא שינוי';
  @override
  String get unknown => 'לא ידוע';
  @override
  String get noItemInClipboard => 'לוח ההעתקה ריק.';
}

// Path: receiveTab
class _Translations$receiveTab$he extends Translations$receiveTab$en {
  _Translations$receiveTab$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'קבלה';
  @override
  late final _Translations$receiveTab$infoBox$he infoBox = _Translations$receiveTab$infoBox$he._(_root);
  @override
  late final _Translations$receiveTab$quickSave$he quickSave = _Translations$receiveTab$quickSave$he._(_root);
  @override
  String get link => 'קבלה באמצעות קישור';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$he extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'מכשירים מועדפים';
  @override
  String get other => 'מכשירים אחרים';
  @override
  String get missing => 'לא נמצא';
  @override
  String offlineGroup({required Object n}) => 'מועדפים לא זמינים (${n})';
  @override
  String reconnectFailed({required Object n}) => 'החיבור ל־${n} מכשירים נכשל';
  @override
  String get reconnect => 'חיבור מחדש';
  @override
  String get refresh => 'חיפוש חוזר של מועדפים לא זמינים';
  @override
  String get remembered => 'המכשיר ייבחר שוב כשיתחבר מחדש.';
  @override
  String get connect => 'חיבור';
  @override
  String get save => 'הוספה גם למועדפים';
  @override
  String get update => 'עדכון הכתובת ובחירה';
  @override
  String get removeFavorite => 'הסרה מהמועדפים';
  @override
  String get ipRequired => 'יש להזין כתובת IP.';
  @override
  String get sticky => 'בחיבור מחדש נבדקת זהות המכשיר. שינוי הכתובת לא יחליף את המכשיר שבמועדפים.';
  @override
  String get fullAddress => 'הזנת כתובת IP מלאה';
  @override
  String get shortAddress => 'הזנת החלק האחרון של כתובת ה-IP בלבד';
  @override
  String get editAddress => 'עריכת הכתובת';
  @override
  String get saveAndSelect => 'הוספה למועדפים ובחירה';
  @override
  String get check => 'בדיקת המכשיר';
  @override
  String get checkHint => 'לפני ההוספה למועדפים, יש לבדוק את שם המכשיר ואת הכתובת שלו.';
  @override
  String get updateHint => 'המכשיר כבר במועדפים. עדכון הכתובת לא ישנה את הכינוי שלו.';
}

// Path: sendTab
class _Translations$sendTab$he extends Translations$sendTab$en {
  _Translations$sendTab$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'אין מספיק מקום להוספת הפריטים. פנו מקום במכשיר ונסו שוב.';
  @override
  String get readFailed => 'לא ניתן לקרוא את הפריטים שנבחרו. ודאו שהם עדיין זמינים ובחרו אותם שוב.';
  @override
  String get mediaFailed => 'פתיחת ספריית התמונות נכשלה. נסו שוב או בחרו קובץ.';
  @override
  late final _Translations$sendTab$mobile$he mobile = _Translations$sendTab$mobile$he._(_root);
  @override
  String get ready => 'מוכן לקבלה';
  @override
  String get startingReceiver => 'הקבלה מופעלת';
  @override
  String get replaceContent => 'החלפת הבחירה';
  @override
  String get dropToReplace => 'שחררו כאן כדי להחליף את הבחירה הנוכחית';
  @override
  String get noDevices => 'אין מכשירים בקרבת מקום';
  @override
  String get chooseDevice => 'בחירת מכשיר';
  @override
  String get connectByIp => 'חיבור לפי כתובת IP';
  @override
  String get preparingShare => 'הפריטים לשיתוף בהכנה';
  @override
  String get connecting => 'מתבצע חיבור למכשיר';
  @override
  String get scanning => 'מתבצע חיפוש מכשירים בקרבת מקום…';
  @override
  String get discoveryHint => 'פתחו את Kaze בשני המכשירים וחברו אותם לאותה רשת.';
  @override
  String sendTo({required Object device}) => 'שליחה אל ${device}';
  @override
  String get ipSuffix => 'האוקטטה האחרונה';
  @override
  String get dropHere => 'גררו לכאן קבצים או תיקיות';
  @override
  String get selectFiles => 'בחירת קבצים';
  @override
  String get receiveHere => 'קבלת ההעברה הבאה כאן';
  @override
  String get currentBatch => 'התקבלו לאחרונה';
  @override
  String get nextBatch => 'ההעברה הבאה תישמר כאן';
  @override
  String get restoreFolder => 'שימוש בתיקיית ברירת המחדל';
  @override
  String get invalidFolder => 'בחרו תיקייה קיימת להעברה הבאה.';
  @override
  String get shareFailed => 'לא ניתן לפתוח חלק מהקבצים ששותפו. בחרו אותם שוב ב־Kaze.';
  @override
  String get pickerFailed => 'לא ניתן לפתוח את בורר הקבצים. נסו לשתף את הקבצים עם Kaze ממנהל הקבצים.';
  @override
  String get unreadableSelection => 'לא ניתן לקרוא חלק מהקבצים שנבחרו. בחרו אותם שוב.';
  @override
  String get cameraFailed => 'הצילום נכשל. נסו שוב או בחרו תמונה מהאלבומים.';
  @override
  String get transfers => 'העברות';
  @override
  String get chooseContent => 'מה לשלוח?';
  @override
  String get transfer => 'העברה';
  @override
  String get attribution => 'Kaze מבוססת על LocalSend ומתוחזקת בנפרד על ידי Cedarflake.';
  @override
  String get title => 'שליחה';
  @override
  late final _Translations$sendTab$selection$he selection = _Translations$sendTab$selection$he._(_root);
  @override
  late final _Translations$sendTab$picker$he picker = _Translations$sendTab$picker$he._(_root);
  @override
  String get shareIntentInfo => 'תוכל גם להשתמש בתכונת "שתף" של המכשיר הנייד שלך כדי לבחור קבצים בקלות.';
  @override
  String get nearbyDevices => 'מכשירים בקרבת מקום';
  @override
  String get thisDevice => 'המכשיר הזה';
  @override
  String get scan => 'חפש מכשירים';
  @override
  String get manualSending => 'שליחה ידנית';
  @override
  String get sendMode => 'מצב שליחה';
  @override
  late final _Translations$sendTab$sendModes$he sendModes = _Translations$sendTab$sendModes$he._(_root);
  @override
  String get sendModeHelp => 'עזרה';
  @override
  String get help => 'ודאו ששני המכשירים מחוברים לאותה רשת.';
  @override
  String get placeItems => 'הצב פריטים לשיתוף.';
}

// Path: settingsTab
class _Translations$settingsTab$he extends Translations$settingsTab$en {
  _Translations$settingsTab$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'הגדרות';
  @override
  late final _Translations$settingsTab$general$he general = _Translations$settingsTab$general$he._(_root);
  @override
  late final _Translations$settingsTab$receive$he receive = _Translations$settingsTab$receive$he._(_root);
  @override
  late final _Translations$settingsTab$send$he send = _Translations$settingsTab$send$he._(_root);
  @override
  late final _Translations$settingsTab$network$he network = _Translations$settingsTab$network$he._(_root);
  @override
  late final _Translations$settingsTab$other$he other = _Translations$settingsTab$other$he._(_root);
  @override
  String get advancedSettings => 'הגדרות מתקדמות';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$he extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'פתרון תקלות';
  @override
  String get subTitle => 'השוו את ההגדרות האלה בשני המכשירים.';
  @override
  String get solution => 'פתרון:';
  @override
  String get fixButton => 'אישור חיבורים נכנסים';
  @override
  late final _Translations$troubleshootPage$firewall$he firewall = _Translations$troubleshootPage$firewall$he._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$he noDiscovery = _Translations$troubleshootPage$noDiscovery$he._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$he noConnection = _Translations$troubleshootPage$noConnection$he._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$he extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ממשקי רשת';
  @override
  String get info => 'כברירת מחדל Kaze משתמשת בכל הרשתות הזמינות. בחרו אילו רשתות להחריג והפעילו מחדש את הקבלה.';
  @override
  String get preview => 'תצוגה מקדימה';
  @override
  String get whitelist => 'רשימה לבנה';
  @override
  String get blacklist => 'רשימה שחורה';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$he extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'הושלם חלקית';
  @override
  String get timedOut => 'תם הזמן הקצוב';
  @override
  String get declined => 'נדחה';
  @override
  String get withdrawn => 'הבקשה נמשכה בחזרה';
  @override
  String get canceled => 'בוטל';
  @override
  String get failed => 'נכשל';
  @override
  String get clipboardFile => 'קובץ מלוח ההעתקה';
  @override
  String get clipboardExpired => 'פג תוקף הקובץ בלוח ההעתקה';
  @override
  String get earlier => 'רשומות קודמות';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    n,
    one: 'פריט אחד',
    two: 'שני פריטים',
    other: '${n} פריטים',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    n,
    one: 'העברה אחת',
    two: 'שתי העברות',
    other: '${n} העברות',
  );
  @override
  String get title => 'היסטוריה';
  @override
  String get openFolder => 'פתח תיקייה';
  @override
  String get deleteHistory => 'מחק היסטוריה';
  @override
  String get empty => 'עדיין אין העברות';
  @override
  String get hint => 'קבצים והודעות שנשלחו והתקבלו יופיעו כאן.';
  @override
  String get disabledHint => 'להוספת העברות חדשות להיסטוריה הפעילו את ״שמירה בהיסטוריה״ בהגדרות.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$he entryActions = _Translations$receiveHistoryPage$entryActions$he._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$he extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'אפליקציות (APK)';
  @override
  String get excludeSystemApps => 'אל תכלול אפליקציות מערכת';
  @override
  String get excludeAppsWithoutLaunchIntent => 'אל תכלול אפליקציות שאינן ניתנות לפתיחה';
  @override
  String get filters => 'סינון אפליקציות';
  @override
  String get noResults => 'לא נמצאו אפליקציות מתאימות';
  @override
  String get loadFailed => 'טעינת האפליקציות נכשלה';
  @override
  String apps({required Object n}) => '${n} אפליקציות';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$he extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'סנכרון לוח ההעתקה';
  @override
  String get clipboardSyncHint =>
      'כשהסנכרון מופעל בשני המכשירים, שליחה מלוח ההעתקה מחליפה את תוכן הלוח במכשיר השני. הקבצים נשמרים ב־Kaze למשך 24 שעות.';
  @override
  String get clipboardNotSaved => 'שמירת ההגדרה נכשלה. הסנכרון כבוי.';
  @override
  String get clipboardRevokePending => 'הסנכרון כבוי בינתיים. נסו לשמור שוב לפני הפעלה מחדש של Kaze.';
  @override
  String get clipboardUnavailable => 'נדרש חיבור מוצפן ומאומת.';
  @override
  String get title => 'פרטי מכשיר';
  @override
  String get nickname => 'כינוי';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'מוצג רק במכשיר הזה. השאירו ריק כדי להשתמש בשם המכשיר.';
  @override
  String get favorite => 'מועדף';
  @override
  String get verify => 'אימות זהות המכשיר';
  @override
  String get verifyHint => 'ודאו שהסמלים או טביעות האצבע זהים בשני המכשירים.';
  @override
  late final _Translations$deviceDetailsPage$info$he info = _Translations$deviceDetailsPage$info$he._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$he channels = _Translations$deviceDetailsPage$channels$he._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$he logs = _Translations$deviceDetailsPage$logs$he._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$he extends Translations$verifyPage$en {
  _Translations$verifyPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'אימות';
  @override
  String get icons => 'סמלים';
  @override
  String get text => 'טקסט';
  @override
  String get question => 'האם זה נראה אותו דבר במכשיר השני?';
}

// Path: receivePage
class _Translations$receivePage$he extends Translations$receivePage$en {
  _Translations$receivePage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'לא ניתן לאשר קבלה. הפעילו מחדש את קבלת הקבצים ובקשו מהשולח לנסות שוב.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    n,
    one: 'רוצה לשלוח לך קובץ',
    two: 'רוצה לשלוח לך שני קבצים',
    other: 'רוצה לשלוח לך ${n} קבצים',
  );
  @override
  String get subTitleMessage => 'שלח לך הודעה:';
  @override
  String get subTitleLink => 'שלח לך קישור:';
  @override
  String get canceled => 'השולח ביטל את הבקשה.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$he extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'לא יתקבל';
  @override
  String selected({required Object selected, required Object total}) => 'נבחרו ${selected} מתוך ${total}';
  @override
  String get title => 'אפשרויות קבלה';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'תיקיית האפליקציה';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'כבוי באופן אוטומטי בשל קיום ספריות.';
}

// Path: sendPage
class _Translations$sendPage$he extends Translations$sendPage$en {
  _Translations$sendPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'מאמת שלמות (${curr} / ${n})';
  @override
  String get waiting => 'בהמתנה לנמען';
  @override
  String get rejected => 'הנמען דחה את הבקשה.';
  @override
  String get tooManyAttempts => 'יותר מדי ניסיונות להזנת קוד PIN';
  @override
  String get busy => 'הנמען תפוס בבקשה אחרת.';
}

// Path: progressPage
class _Translations$progressPage$he extends Translations$progressPage$en {
  _Translations$progressPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'קבצים שהתקבלו';
  @override
  String get sent => 'קבצים שנשלחו';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    n,
    one: 'קובץ אחד',
    two: 'שני קבצים',
    other: '${n} קבצים',
  );
  @override
  String get retry => 'ניסיון חוזר';
  @override
  String get titleSending => 'שולח קבצים';
  @override
  String get titleReceiving => 'מקבל קבצים';
  @override
  String get savedToGallery => 'נשמר בתמונות';
  @override
  late final _Translations$progressPage$total$he total = _Translations$progressPage$total$he._(_root);
  @override
  late final _Translations$progressPage$remainingTime$he remainingTime = _Translations$progressPage$remainingTime$he._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$he extends Translations$webSharePage$en {
  _Translations$webSharePage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'שיתוף באמצעות קישור';
  @override
  String get loading => 'קישור ההורדה בהכנה';
  @override
  String get stopping => 'השיתוף בקישור נעצר כעת';
  @override
  String get error => 'יצירת קישור ההורדה נכשלה';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    n,
    one: 'פתחו את הקישור הזה בדפדפן',
    other: 'פתחו אחד מהקישורים האלה בדפדפן',
  );
  @override
  String get requests => 'בקשות';
  @override
  String get noRequests => 'אין כרגע בקשות.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'אישור בקשות באופן אוטומטי';
  @override
  String get requirePin => 'דרוש סיסמה';
  @override
  String pinHint({required Object pin}) => 'הסיסמה היא "${pin}"';
  @override
  String get encryptionHint => 'Kaze משתמשת באישור בחתימה עצמית. הדפדפן עשוי לבקש מכם לאשר אותו.';
  @override
  String pendingRequests({required Object n}) => 'בקשות בהמתנה: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$he extends Translations$webReceivePage$en {
  _Translations$webReceivePage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'קבלה באמצעות קישור';
}

// Path: aboutPage
class _Translations$aboutPage$he extends Translations$aboutPage$en {
  _Translations$aboutPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'על Kaze';
  @override
  List<String> get description => [
    'באמצעות Kaze אפשר לשלוח קבצים, תיקיות וטקסט בין מכשירים באותה רשת מקומית. אין צורך בחשבון או בחיבור לאינטרנט.',
  ];
  @override
  String get author => 'יוצר';
  @override
  String get contributors => 'תורמים';
  @override
  String get packagers => 'אורזים';
  @override
  String get translators => 'מתרגמים';
  @override
  String get licenses => 'רישיונות קוד פתוח';
  @override
  String get diagnostics => 'אבחון';
  @override
  String get project => 'Kaze ב־GitHub';
  @override
  String get credits => 'תודות לתורמים ל־LocalSend';
}

// Path: donationPage
class _Translations$donationPage$he extends Translations$donationPage$en {
  _Translations$donationPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'תרומה';
  @override
  String get info => 'אפליקציית LocalSend היא חינמית, קוד פתוח וללא פרסומות. אם אתה אוהב את האפליקציה, אתה יכול לתמוך בפיתוח באמצעות תרומה.';
  @override
  String donate({required Object amount}) => 'תרומת ${amount}';
  @override
  String get thanks => 'תודה רבה!';
  @override
  String get restore => 'שחזור רכישה';
}

// Path: diagnostics
class _Translations$diagnostics$he extends Translations$diagnostics$en {
  _Translations$diagnostics$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'מצב ניפוי שגיאות';
  @override
  String get portableMode => 'מצב נייד';
  @override
  String get executable => 'נתיב קובץ ההפעלה';
  @override
  String get workingDirectory => 'תיקיית עבודה';
  @override
  String get settingsPath => 'קובץ הגדרות';
  @override
  String get arguments => 'פרמטרים להפעלה';
  @override
  String get discovery => 'גילוי מכשירים';
  @override
  String get httpLogs => 'יומני HTTP';
  @override
  String get copyLogs => 'העתקת כל היומנים';
  @override
  String get clearLogs => 'ניקוי יומנים';
  @override
  String get clearSettings => 'ניקוי הגדרות';
  @override
  String get clearWarning => 'ההעדפות, המועדפים, ההיסטוריה וזהות המכשיר יימחקו. לאחר מכן יש להפעיל מחדש את Kaze.';
  @override
  String get resetIdentity => 'איפוס זהות המכשיר';
  @override
  String get resetWarning => 'Kaze תיצור זהות חדשה למכשיר הזה. מכשירים אחרים יצטרכו לאמת אותה מחדש.';
  @override
  String get fingerprint => 'טביעת אצבע של האישור (SHA-256)';
  @override
  String get certificate => 'אישור';
  @override
  String get publicKey => 'מפתח ציבורי';
}

// Path: changelogPage
class _Translations$changelogPage$he extends Translations$changelogPage$en {
  _Translations$changelogPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'טעינת יומן השינויים נכשלה.';
  @override
  String get translation => 'תרגום';
  @override
  String get mobile => 'נייד';
  @override
  String get desktop => 'מחשב';
  @override
  String get breaking => 'שינוי שפוגע בתאימות';
  @override
  String get other => 'שינויים נוספים';
  @override
  String get fixes => 'תיקוני תקלות';
  @override
  String get performance => 'ביצועים';
  @override
  String get security => 'אבטחה';
  @override
  String get features => 'תכונות חדשות';
  @override
  String get title => 'יומן שינויים';
  @override
  String get preview => 'גרסת תצוגה מקדימה של Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'בחרו בסייר הקבצים תיקייה לקבלת ההעברה הבאה.',
      'שתפו מאפליקציה ב־Android או בחרו קבצים ב־Kaze ושלחו לכמה מכשירים בבת אחת.',
      'Kaze שומרת על מועד השינוי המקורי כשהמקור והיעד תומכים בכך.',
    ],
    '0.1.0-beta.1': [
      'מכשירים מועדפים נשארים גלויים גם כשהם לא מחוברים. רק המכשירים המחוברים מבין אלה שנבחרו יקבלו את הקבצים.',
      'בחיבור באמצעות כתובת IP, אפשר לבחור בכוכב כדי לבדוק את פרטי המכשיר ולהוסיף אותו למועדפים.',
      'בטלפון או בטאבלט, לחיצה על החץ לצד שם הנמען מאפשרת להחליף מכשיר בלי לאבד את בחירת הקבצים.',
      'אם אי אפשר לפתוח חלק מהקבצים ששיתפת, Kaze תציג הודעה ושאר הקבצים יישארו מוכנים לשליחה.',
    ],
    '0.1.0-alpha.8': [
      'בטלפון, לחצו על סמל המכשיר למעלה להצגת פרטי הרשת או להפעלה וכיבוי של הקבלה.',
      'בכל מכשיר פתחו את פרטי המכשיר השני והפעילו סנכרון לוח העתקה. שלחו טקסט או קבצים נתמכים מהלוח והדביקו במכשיר השני. העתקה בלבד לא שולחת דבר.',
      'ב־Windows אפשר לבדוק או לבטל מתפריט הקבלה את בחירת התיקייה להעברה הבאה. תיקיית ברירת המחדל לא תשתנה.',
      'פתחו העברה בהיסטוריה כדי לראות אילו קבצים הגיעו, גם אם ההעברה בוטלה או הושלמה חלקית.',
      'כשהעברה נכשלת Kaze מסבירה מה קרה ומה אפשר לעשות.',
      'הורידו את Kaze CLI הנפרד ל־Windows, ל־macOS או ללינוקס ושלחו מהמסוף קבצים, תיקיות וטקסט.',
    ],
    '0.1.0-alpha.7': [
      'בטאבלט עם חלונית אחת, בחרו קבצים ומדיה מעל רשימת המכשירים. מכשירים זמינים יופיעו למטה.',
      'בתצוגת שתי חלוניות, לחצו על שורת מכשיר לבחירה. הכוכב משמש לניהול מועדפים וכפתור המידע להצגת פרטים.',
      'בטאבלט עם שתי חלוניות, לחצו על שליחה לפני בחירת מכשיר כדי לפתוח את חלונית הנמענים. בחרו מכשיר אחד או יותר, או סגרו את החלונית לשמירת הטיוטה.',
      'סיבוב הטאבלט שומר על הקבצים והנמענים שנבחרו גם כשהמועדפים פתוחים.',
    ],
    '0.1.0-alpha.6': [
      'במחשב לחצו על שליחה לבחירת מכשיר אחד או יותר. אם כבר נבחרו מכשירים, ההעברה תתחיל מיד והבחירה תישמר לפעם הבאה.',
      'לחצו על שורת מכשיר במחשב כדי לבחור בו. הכוכב וכפתור המידע אינם משנים את הבחירה.',
      'מסכי פרטי המכשיר, ההיסטוריה וההגדרות משתמשים במעברים אחידים ומכבדים את הגדרת הפחתת התנועה.',
      'עקבו אחר התקדמות כל קובץ. בסגירת התוצאות נשמרת הבחירה שטרם נשלחה.',
      'פתחו העברה בהיסטוריה להצגת הקבצים שלה. רשומות ישנות ללא מספר קבוצה מוצגות בנפרד.',
      'ב־Android אפשר לשמור קבצים בתיקיית ההורדות של המערכת. מועד השינוי של תמונות ששותפו מהגלריה נשמר כאשר הוא זמין.',
      'הורידו מהקישור קבצים נבחרים או את כל הקבוצה כקובץ ZIP.',
      'בחרו את קובץ ה־APK המתאים למכשיר Android שלכם כדי להוריד עדכון קטן יותר.',
    ],
    '0.1.0-alpha.5': [
      'חפשו את סמל הסנאי המפוספס במחשב ובטלפון.',
      'נסו את גוני הערמון במצב בהיר וכהה. בחרו ב־Kaze בהגדרות הצבע.',
      'ב־Android הסנאי מופיע בסמלים לפי ערכת הנושא, בהגדרות המהירות ובהתראות ההעברה.',
      'ב־macOS התוצאה הקודמת נעלמת מסמל ה־Dock כשסוגרים אותה או מתחילים העברה חדשה.',
    ],
    '0.1.0-alpha.4': [
      'כשהטלפון לרוחב, קבצים ומכשירים מוצגים זה לצד זה. כפתור השליחה נגיש גם בזמן גלילה.',
      'סובבו את הטאבלט או שנו את גודל התצוגה המפוצלת בלי לאבד את הבחירה. בחלונות רחבים מוצגות שתי חלוניות.',
      'גללו בין תמונות ששותפו מ־Android בזמן שתצוגות מוקטנות נטענות ברקע.',
      'בסגירת חלונית השיתוף לא יופיעו לרגע מכשיר אחר או מסך Kaze ריק.',
      'שמות ארוכים של קבצים נכנסים מוצגים בשורה אחת.',
    ],
    '0.1.0-alpha.3': [
      'עקבו אחר ההתקדמות במסך ההעברה ופתחו את תיקיית היעד משורת המכשיר.',
      'בדקו קבצים, הודעות וקישורים נכנסים במסך ההעברה וחזרו לבחירה הקודמת.',
      'בשיתוף מאפליקציה אחרת ב־Android היא נשארת גלויה מאחורי חלונית Kaze.',
      'בסייר הקבצים תמצאו את Kaze בתפריט ״שלח אל״.',
    ],
    '0.1.0-alpha.2': [
      'שנו את גודל חלון המחשב, הגדילו או שחזרו אותו. מכשירים קרובים וקבצים נבחרים יישארו זה לצד זה.',
      'הפעילו שמירת גודל החלון ומיקומו בהגדרות כדי לפתוח את Kaze בגודל הרגיל האחרון.',
    ],
    '0.1.0-alpha.1': [
      'שלחו קבצים מהמחשב או בחרו תיקייה לקבלת ההעברה הבאה.',
      'שתפו מאפליקציה בטלפון, בדקו את הבחירה ובחרו מכשיר אחד או יותר.',
      'מועד השינוי המקורי נשמר כשהמקור והיעד תומכים בכך.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$he extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'מה חדש בגרסה ${version}';
  @override
  late final _Translations$whatsNewPage$changes$he changes = _Translations$whatsNewPage$changes$he._(_root);
}

// Path: dialogs
class _Translations$dialogs$he extends Translations$dialogs$en {
  _Translations$dialogs$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$he addFile = _Translations$dialogs$addFile$he._(_root);
  @override
  late final _Translations$dialogs$openFile$he openFile = _Translations$dialogs$openFile$he._(_root);
  @override
  late final _Translations$dialogs$addressInput$he addressInput = _Translations$dialogs$addressInput$he._(_root);
  @override
  late final _Translations$dialogs$cancelSession$he cancelSession = _Translations$dialogs$cancelSession$he._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$he cannotOpenFile = _Translations$dialogs$cannotOpenFile$he._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$he encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$he._(_root);
  @override
  late final _Translations$dialogs$errorDialog$he errorDialog = _Translations$dialogs$errorDialog$he._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$he favoriteDialog = _Translations$dialogs$favoriteDialog$he._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$he favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$he._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$he favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$he._(_root);
  @override
  late final _Translations$dialogs$fileInfo$he fileInfo = _Translations$dialogs$fileInfo$he._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$he fileNameInput = _Translations$dialogs$fileNameInput$he._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$he historyClearDialog = _Translations$dialogs$historyClearDialog$he._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$he localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$he._(_root);
  @override
  late final _Translations$dialogs$messageInput$he messageInput = _Translations$dialogs$messageInput$he._(_root);
  @override
  late final _Translations$dialogs$noFiles$he noFiles = _Translations$dialogs$noFiles$he._(_root);
  @override
  late final _Translations$dialogs$noPermission$he noPermission = _Translations$dialogs$noPermission$he._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$he notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$he._(_root);
  @override
  late final _Translations$dialogs$qr$he qr = _Translations$dialogs$qr$he._(_root);
  @override
  late final _Translations$dialogs$quickActions$he quickActions = _Translations$dialogs$quickActions$he._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$he quickSaveNotice = _Translations$dialogs$quickSaveNotice$he._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$he quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$he._(_root);
  @override
  late final _Translations$dialogs$pin$he pin = _Translations$dialogs$pin$he._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$he sendModeHelp = _Translations$dialogs$sendModeHelp$he._(_root);
  @override
  late final _Translations$dialogs$zoom$he zoom = _Translations$dialogs$zoom$he._(_root);
}

// Path: sanitization
class _Translations$sanitization$he extends Translations$sanitization$en {
  _Translations$sanitization$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'שם הקובץ לא יכול להיות ריק';
  @override
  String get invalid => 'שם הקובץ מכיל תווים לא חוקיים';
}

// Path: tray
class _Translations$tray$he extends Translations$tray$en {
  _Translations$tray$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'יציאה מ־Kaze';
  @override
  String get closeWindows => 'יציאה';
}

// Path: web
class _Translations$web$he extends Translations$web$en {
  _Translations$web$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'הזן סיסמה';
  @override
  String get invalidPin => 'סיסמה לא חוקית';
  @override
  String get tooManyAttempts => 'בוצעו יותר מידי ניסיונות כושלים';
  @override
  String get rejected => 'נדחה';
  @override
  String get files => 'קבצים';
  @override
  String get fileName => 'שם קובץ';
  @override
  String get size => 'גודל';
}

// Path: assetPicker
class _Translations$assetPicker$he extends Translations$assetPicker$en {
  _Translations$assetPicker$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'אישור';
  @override
  String get cancel => 'ביטול';
  @override
  String get edit => 'עריכה';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'טעינת הקובץ נכשלה';
  @override
  String get original => 'מקור';
  @override
  String get preview => 'תצוגה מקדימה';
  @override
  String get select => 'בחירה';
  @override
  String get emptyList => 'רשימה ריקה';
  @override
  String get unSupportedAssetType => 'סוג קובץ לא נתמך.';
  @override
  String get unableToAccessAll => 'לא ניתן לגשת לכל הקבצים במכשיר';
  @override
  String get viewingLimitedAssetsTip => 'ניתן להציג רק קבצים ואלבומים שנגישים לאפליקציה.';
  @override
  String get changeAccessibleLimitedAssets => 'לחץ כדי לעדכן את הקבצים הנגישים';
  @override
  String get accessAllTip => 'האפליקציה יכולה לגשת רק לקבצים מסוימים במכשיר. עבור להגדרות המערכת ואפשר לאפליקציה לגשת לכל הקבצים שבמכשיר.';
  @override
  String get goToSystemSettings => 'מעבר להגדרות המערכת';
  @override
  String get accessLimitedAssets => 'המשך עם גישה מוגבלת';
  @override
  String get accessiblePathName => 'קבצים שנגישים';
  @override
  String get sTypeAudioLabel => 'שמע';
  @override
  String get sTypeImageLabel => 'תמונה';
  @override
  String get sTypeVideoLabel => 'סרטון';
  @override
  String get sTypeOtherLabel => 'סוגים אחרים';
  @override
  String get sActionPlayHint => 'הפעלה';
  @override
  String get sActionPreviewHint => 'תצוגה מקדימה';
  @override
  String get sActionSelectHint => 'בחירה';
  @override
  String get sActionSwitchPathLabel => 'שינוי נתיב';
  @override
  String get sActionUseCameraHint => 'שימוש במצלמה';
  @override
  String get sNameDurationLabel => 'אורך';
  @override
  String get sUnitAssetCountLabel => 'מספר';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$he extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'יציאה:';
  @override
  String get alias => 'כינוי:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$he extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'לשאול בכל פעם';
  @override
  String get favorites => 'מועדפים בלבד';
  @override
  String get on => 'כל המכשירים';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$he extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'בחירת תוכן';
  @override
  String get contentHint => 'קבצים, תיקיות, תמונות או טקסט';
  @override
  String get receiverOff => 'הקבלה כבויה';
  @override
  String get stoppingReceiver => 'הקבלה נעצרת';
  @override
  String get receiverInUse => 'ניתן לשנות את ההגדרה בסיום ההעברה והשיתוף.';
  @override
  String get receiverChanged => 'מצב הקבלה השתנה. בדקו אותו ונסו שוב.';
  @override
  String get receiverStopFailed => 'לא ניתן לאשר שהקבלה נעצרה.';
  @override
  String selected({required Object n}) => 'נבחרו ${n}';
  @override
  String get clear => 'ניקוי';
  @override
  String get cleared => 'הבחירה נוקתה';
  @override
  String get undo => 'ביטול הפעולה';
  @override
  String get newDevice => 'הוספת מכשיר';
  @override
  String get to => 'שליחה אל';
  @override
  String several({required Object n}) => 'שליחה ל־${n} מכשירים';
  @override
  String get link => 'קישור';
  @override
  String get browse => 'עיון בקבצים';
  @override
  String get browseHint => 'בחירת מספר קבצים בבורר הקבצים של המערכת';
  @override
  String get folder => 'בחירת תיקייה';
  @override
  String get folderHint => 'כולל קבצים בתיקיות משנה';
  @override
  String get emptyFolder => 'אין בתיקייה קבצים לשליחה.';
  @override
  String get receive => 'לקבל את הקבצים?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$he extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'מוכן לשליחה';
  @override
  String get empty => 'עדיין לא נבחר דבר';
  @override
  String pasteHint({required Object shortcut}) => 'להדבקת קבצים, תמונות או טקסט לחצו על ${shortcut}';
  @override
  String get remove => 'הסרה מהבחירה';
  @override
  String get clear => 'ניקוי הבחירה';
  @override
  String get title => 'בחירה';
  @override
  String files({required Object files}) => 'נבחרו ${files}';
  @override
  String size({required Object size}) => 'גודל: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$he extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'מצלמה';
  @override
  String get albums => 'אלבומים';
  @override
  String get images => 'תמונות';
  @override
  String get audio => 'שמע';
  @override
  String get videos => 'סרטונים';
  @override
  String get otherFiles => 'קבצים אחרים';
  @override
  String get file => 'קובץ';
  @override
  String get folder => 'תיקייה';
  @override
  String get media => 'מדיה';
  @override
  String get text => 'טקסט';
  @override
  String get app => 'אפליקציה';
  @override
  String get clipboard => 'לוח העתקה';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$he extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'שליחה למקבל בודד';
  @override
  String get multiple => 'שליחה למקבלים מרובים';
  @override
  String get link => 'שיתוף באמצעות קישור';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$he extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'כללי';
  @override
  String get brightness => 'ערכת נושא';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$he brightnessOptions = _Translations$settingsTab$general$brightnessOptions$he._(
    _root,
  );
  @override
  String get color => 'צבע';
  @override
  late final _Translations$settingsTab$general$colorOptions$he colorOptions = _Translations$settingsTab$general$colorOptions$he._(_root);
  @override
  String get language => 'שפה';
  @override
  late final _Translations$settingsTab$general$languageOptions$he languageOptions = _Translations$settingsTab$general$languageOptions$he._(_root);
  @override
  String get saveWindowPlacement => 'יציאה: שמירת מיקום החלון';
  @override
  String get saveWindowPlacementWindows => 'שמירת גודל החלון ומיקומו';
  @override
  String get alwaysOnTop => 'הצג תמיד מעל חלונות אחרים';
  @override
  String get alwaysOnTopUnavailable => 'לא נתמך ב־Wayland';
  @override
  String get minimizeToTray => 'יציאה: מזעור למגש';
  @override
  String get launchAtStartup => 'הפעלה אוטומטית לאחר הכניסה';
  @override
  String get launchMinimized => 'הפעלה אוטומטית: התחל מוסתר';
  @override
  String get showInContextMenu => 'הצגת Kaze בתפריטי סייר הקבצים';
  @override
  String get contextMenuHint => 'לחצו לחיצה ימנית על קבצים ובחרו ״שלח אל״ ואז Kaze. לקבלה בתיקייה, לחצו לחיצה ימנית על שטח ריק בתוכה.';
  @override
  String get softwareRendering => 'רינדור תוכנה';
  @override
  String get softwareRenderingDescription => 'השתמש באפשרות זו אם החלון נשאר ריק, משתבש או נסגר בעת ההפעלה. ייכנס לתוקף לאחר הפעלה מחדש.';
  @override
  String get animations => 'אנימציות';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$he extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'קבלה';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'סיום אוטומטי';
  @override
  String get destination => 'יעד';
  @override
  String get downloads => 'הורדות';
  @override
  String get saveToGallery => 'שמור מדיה לגלריה';
  @override
  String get saveToHistory => 'שמור בהיסטוריה';
  @override
  String get verifyChecksums => 'אימות שלמות קבצים בעת קבלה';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$he extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'שליחה';
  @override
  String get shareViaLinkAutoAccept => 'שיתוף באמצעות קישור: אישור אוטומטי';
  @override
  String get createChecksums => 'צור סכומי שלמות קבצים בעת שליחה';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$he extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'רשת';
  @override
  String get needRestart => 'כדי להחיל את השינויים יש להפעיל מחדש את הקבלה';
  @override
  String get server => 'קבלת קבצים';
  @override
  String get alias => 'כינוי';
  @override
  String get deviceType => 'סוג המכשיר';
  @override
  late final _Translations$settingsTab$network$deviceTypes$he deviceTypes = _Translations$settingsTab$network$deviceTypes$he._(_root);
  @override
  String get deviceModel => 'דגם המכשיר';
  @override
  String get port => 'יציאה';
  @override
  String get network => 'רשת';
  @override
  late final _Translations$settingsTab$network$networkOptions$he networkOptions = _Translations$settingsTab$network$networkOptions$he._(_root);
  @override
  String get discoveryTimeout => 'זמן קצוב לגילוי (אלפיות שנייה)';
  @override
  String get invalidTimeout => 'הזינו מספר שלם וחיובי של אלפיות שנייה.';
  @override
  String get useSystemName => 'השתמש בשם מערכת';
  @override
  String get generateRandomAlias => 'יצירת שם מכשיר';
  @override
  String portWarning({required Object defaultPort}) =>
      'יתכן שלא יזוהו מכשירים אחרים בגלל שאתה משתמש ביציאה מותאמת אישית. (ברירת־מחדל: ${defaultPort})';
  @override
  String get encryption => 'הצפנה';
  @override
  String get multicastGroup => 'מולטיקאסט';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'יתכן שלא יזוהו מכשירים אחרים בגלל שאתה משתמש בכתובת מולטיקאסט מותאמת אישית. (ברירת־מחדל: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$he extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'אחר';
  @override
  String get support => 'תמיכה ב־LocalSend';
  @override
  String get donate => 'תרומה';
  @override
  String get privacyPolicy => 'מדיניות פרטיות';
  @override
  String get termsOfUse => 'תנאי השימוש';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$he extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'לא ניתן להשלים את הפעולה. בדקו את ההרשאות או את הגדרות חומת האש ידנית.';
  @override
  String confirm({required Object port}) => 'הכללים מאפשרים חיבורי TCP ו־UDP נכנסים ביציאה ${port} בכל פרופילי הרשת. Windows יבקש הרשאת מנהל.';
  @override
  String get preview => 'סקירת פקודות חומת האש';
  @override
  String get symptom => 'ניתן לשלוח אך לא לקבל';
  @override
  String solution({required Object port}) => 'בדקו שחומת האש מאפשרת ל־Kaze לקבל חיבורי TCP ו־UDP ביציאה ${port}.';
  @override
  String get openFirewall => 'פתיחת הגדרות חומת האש';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$he extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'מכשיר לא נמצא';
  @override
  String get solution =>
      'חברו את שני המכשירים לאותה רשת מקומית. השוו את היציאה, כתובת השידור לקבוצה והגדרות ההצפנה. אפשר גם להתחבר לפי כתובת IP מרשימת המכשירים.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$he extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'אין חיבור בשני הכיוונים';
  @override
  String get solution => 'ודאו שהקבלה מופעלת בשני המכשירים. חלק מרשתות האורחים מבודדות מכשירים זה מזה. נסו רשת שמאפשרת תקשורת ביניהם.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$he extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'פתח קובץ';
  @override
  String get showInFolder => 'הצג בתיקייה';
  @override
  String get info => 'מידע';
  @override
  String get deleteFromHistory => 'מחק מההיסטוריה';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$he extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'שם';
  @override
  String get version => 'גרסה';
  @override
  String protocol({required Object version}) => 'פרוטוקול גרסה ${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$he extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'פרטי החיבור';
  @override
  String get copy => 'העתקת הכתובת והיציאה';
  @override
  String get encrypted => 'חיבור מוצפן';
  @override
  String get unencrypted => 'חיבור לא מוצפן';
  @override
  String get mixed => 'חלק מהכתובות אינן מוצפנות';
  @override
  String get unavailable => 'אין כתובת מקומית זמינה';
  @override
  String get you => 'אתה';
  @override
  String get outgoing => 'מהמכשיר הזה';
  @override
  String get incoming => 'מהמכשיר השני';
  @override
  String get unreachable => 'לא ניתן להתחבר לאף כתובת';
  @override
  String get works => 'עובד';
  @override
  String get notTested => 'לא נבדק';
  @override
  String get failed => 'נכשל';
  @override
  String get notSeen => 'לא נראה';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$he extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'היסטוריית חיבורים';
  @override
  String get empty => 'עדיין לא נרשמו חיבורים.';
  @override
  String get refresh => 'רענון ההיסטוריה';
  @override
  String get copy => 'העתקת היסטוריית החיבורים';
  @override
  String outbound({required Object protocol, required Object host}) => 'נוצר קשר דרך ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'לא ניתן ליצור קשר דרך ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'יצר איתנו קשר דרך ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'התקבלה הכרזה (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$he extends Translations$progressPage$total$en {
  _Translations$progressPage$total$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$he title = _Translations$progressPage$total$title$he._(_root);
  @override
  String count({required Object curr, required Object n}) => 'קבצים: ${curr}/${n}';
  @override
  String size({required Object curr, required Object n}) => 'גודל: ${curr}/${n}';
  @override
  String speed({required Object speed}) => 'מהירות: ${speed}/שניה';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$he extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    m,
    other: 'ו־${m} דקות',
    one: 'ודקה',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(
    h,
    other: '${h} שעות',
    one: 'שעה',
    two: 'שעתיים',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$he extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$he v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$he._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$he extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'הוסף לבחירה';
  @override
  String get content => 'מה אתה רוצה להוסיף?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$he extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'פתח קובץ';
  @override
  String get content => 'האם ברצונך לפתוח את הקובץ שהתקבל?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$he extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'חיבור למכשיר';
  @override
  String get hashtag => 'סולמית';
  @override
  String get ip => 'כתובת ה-IP';
  @override
  String get recentlyUsed => 'בשימוש לאחרונה: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$he extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'לעצור את ההעברה?';
  @override
  String get content => 'קבצים שהעברתם לא הושלמה ידרשו שליחה חוזרת.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$he extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'לא ניתן לפתוח את הקובץ';
  @override
  String content({required Object file}) => 'בדקו אם הקובץ ״${file}״ הועבר, נמחק או ששמו שונה.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$he extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ההצפנה מנוטרלת';
  @override
  String get content => 'כשההצפנה כבויה, ההעברות מתבצעות דרך HTTP ללא הצפנה.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$he extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$he extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'מועדפים';
  @override
  String get noFavorites => 'עדיין אין מכשירים מועדפים.';
  @override
  String get addFavorite => 'הוספה';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$he extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'הסרה מהמועדפים';
  @override
  String content({required Object name}) => 'להסיר את ״${name}״ מהמועדפים?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$he extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'המכשיר כבר במועדפים. שמרו כדי לעדכן את פרטיו.';
  @override
  String get titleAdd => 'הוסף למועדפים';
  @override
  String get titleEdit => 'עריכת מכשיר מועדף';
  @override
  String get name => 'כינוי';
  @override
  String get auto => '(אוטומטי)';
  @override
  String get ip => 'כתובת IP';
  @override
  String get port => 'יציאה';
  @override
  String get invalidPort => 'יש להזין מספר שלם בין 1 ל־65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$he extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'מידע על הקובץ';
  @override
  String get fileName => 'שם הקובץ:';
  @override
  String get path => 'נתיב:';
  @override
  String get size => 'גודל:';
  @override
  String get sender => 'שולח:';
  @override
  String get time => 'זמן:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$he extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'שינוי שם הקובץ';
  @override
  String original({required Object original}) => 'מקורי: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$he extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ניקוי היסטוריה';
  @override
  String get content => 'האם אתה באמת רוצה למחוק את כל ההיסטוריה?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$he extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'לא ניתן לפתוח את ההגדרות. בדקו ידנית את ההרשאות של Kaze.';
  @override
  String get title => 'מתן גישה לרשת המקומית';
  @override
  String get description => 'כדי למצוא מכשירים קרובים ולהעביר קבצים, אפשרו ל־Kaze לגשת לרשת המקומית בהגדרות המערכת.';
  @override
  String get gotoSettings => 'פתיחת ההגדרות';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$he extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'הקלד הודעה';
  @override
  String get multiline => 'מרובה שורות';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$he extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'לא נבחר אף קובץ';
  @override
  String get content => 'אנא בחר קובץ אחד לפחות.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$he extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'אין הרשאה';
  @override
  String get content => 'הגישה נדחתה. בדקו את ההרשאות של Kaze בהגדרות.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$he extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'לא זמין';
  @override
  String get content => 'תכונה זו זמינה רק במערכות הבאות:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$he extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'קוד QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$he extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'שינוי שמות בקבוצה';
  @override
  String get counter => 'מספור';
  @override
  String get prefix => 'תחילית לשם';
  @override
  String get padZero => 'הוספת אפסים מובילים';
  @override
  String get sortBeforeCount => 'מיון לפי שם תחילה';
  @override
  String get random => 'אקראי';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$he extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'כל מי שמחובר לרשת הזו יוכל לשלוח אליכם קבצים ללא אישור מראש.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$he extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze תקבל אוטומטית קבצים ממכשירים במועדפים.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$he extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'כל מי שיפתח את קישור ההורדה יצטרך להזין את הקוד הזה.';
  @override
  String get receiveHint => 'כדי לשלוח קבצים למכשיר הזה יש להזין את הקוד הזה.';
  @override
  String get field => 'קוד PIN';
  @override
  String get retry => 'קוד PIN שגוי. נסו שוב.';
  @override
  String get setTitle => 'קביעת קוד PIN';
  @override
  String get title => 'הזן סיסמה';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$he extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'מצבי שליחה';
  @override
  String get single => 'שליחה למכשיר אחד וניקוי הבחירה בסיום ההעברה.';
  @override
  String get multiple => 'שמירת הבחירה כדי לשלוח גם למכשירים אחרים.';
  @override
  String get link => 'שתפו קישור כדי שאנשים באותה רשת יוכלו להוריד את הקבצים שנבחרו בדפדפן.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$he extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'הגדלת הקישור';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$he extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'מערכת';
  @override
  String get dark => 'כהה';
  @override
  String get light => 'בהירה';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$he extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'מערכת';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'מותאם אישית';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$he extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'מערכת';
  @override
  String get search => 'חיפוש שפה';
  @override
  String get noResults => 'לא נמצאו שפות מתאימות';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$he extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'מכשיר נייד';
  @override
  String get desktop => 'מחשב';
  @override
  String get web => 'דפדפן';
  @override
  String get headless => 'שורת פקודה';
  @override
  String get server => 'שרת';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$he extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'הכל';
  @override
  String get filtered => 'מסונן';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$he extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'סה"כ התקדמות (${time})';
  @override
  String get finishedError => 'הסתיים עם שגיאה';
  @override
  String get canceledSender => 'בוטל על ידי השולח';
  @override
  String get canceledReceiver => 'בוטל על ידי הצד המקבל';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$he extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$he._(TranslationsHe root) : this._root = root, super.internal(root);

  final TranslationsHe _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'הצפנה כבר לא מאטה את ההעברות! הפעלנו אותה מחדש אם כיבית אותה בעבר',
    'מהיום העברות ממכשירים מועדפים יתקבלו באופן אוטומטי. ניתן לבטל זאת בהגדרות האפליקציה',
    'באנדרואיד, ההעברות נמשכות גם כשהאפליקציה ברקע או שהמסך כבוי (ב-iOS כרגע האפליקציה עדיין חייבת להישאר פתוחה והמסך דולק)',
  ];
}
