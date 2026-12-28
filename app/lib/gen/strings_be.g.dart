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
class TranslationsBe extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsBe({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.be,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <be>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsBe _root = this; // ignore: unused_field

  @override
  TranslationsBe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsBe(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$be safety = _Translations$safety$be._(_root);
  @override
  late final _Translations$failures$be failures = _Translations$failures$be._(_root);
  @override
  late final _Translations$general$be general = _Translations$general$be._(_root);
  @override
  late final _Translations$receiveTab$be receiveTab = _Translations$receiveTab$be._(_root);
  @override
  late final _Translations$favoriteDevices$be favoriteDevices = _Translations$favoriteDevices$be._(_root);
  @override
  late final _Translations$sendTab$be sendTab = _Translations$sendTab$be._(_root);
  @override
  late final _Translations$settingsTab$be settingsTab = _Translations$settingsTab$be._(_root);
  @override
  late final _Translations$troubleshootPage$be troubleshootPage = _Translations$troubleshootPage$be._(_root);
  @override
  late final _Translations$networkInterfacesPage$be networkInterfacesPage = _Translations$networkInterfacesPage$be._(_root);
  @override
  late final _Translations$receiveHistoryPage$be receiveHistoryPage = _Translations$receiveHistoryPage$be._(_root);
  @override
  late final _Translations$apkPickerPage$be apkPickerPage = _Translations$apkPickerPage$be._(_root);
  @override
  late final _Translations$deviceDetailsPage$be deviceDetailsPage = _Translations$deviceDetailsPage$be._(_root);
  @override
  late final _Translations$verifyPage$be verifyPage = _Translations$verifyPage$be._(_root);
  @override
  late final _Translations$receivePage$be receivePage = _Translations$receivePage$be._(_root);
  @override
  late final _Translations$receiveOptionsPage$be receiveOptionsPage = _Translations$receiveOptionsPage$be._(_root);
  @override
  late final _Translations$sendPage$be sendPage = _Translations$sendPage$be._(_root);
  @override
  late final _Translations$progressPage$be progressPage = _Translations$progressPage$be._(_root);
  @override
  late final _Translations$webSharePage$be webSharePage = _Translations$webSharePage$be._(_root);
  @override
  late final _Translations$webReceivePage$be webReceivePage = _Translations$webReceivePage$be._(_root);
  @override
  late final _Translations$aboutPage$be aboutPage = _Translations$aboutPage$be._(_root);
  @override
  late final _Translations$donationPage$be donationPage = _Translations$donationPage$be._(_root);
  @override
  late final _Translations$diagnostics$be diagnostics = _Translations$diagnostics$be._(_root);
  @override
  late final _Translations$changelogPage$be changelogPage = _Translations$changelogPage$be._(_root);
  @override
  late final _Translations$whatsNewPage$be whatsNewPage = _Translations$whatsNewPage$be._(_root);
  @override
  late final _Translations$dialogs$be dialogs = _Translations$dialogs$be._(_root);
  @override
  late final _Translations$sanitization$be sanitization = _Translations$sanitization$be._(_root);
  @override
  late final _Translations$tray$be tray = _Translations$tray$be._(_root);
  @override
  late final _Translations$web$be web = _Translations$web$be._(_root);
  @override
  late final _Translations$assetPicker$be assetPicker = _Translations$assetPicker$be._(_root);
}

// Path: safety
class _Translations$safety$be extends Translations$safety$en {
  _Translations$safety$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Неправераная прылада';
  @override
  String get review => 'Праверце крыніцу перад прыёмам';
  @override
  String get manual => 'Адкрыйце ў файлавым менеджары';
  @override
  String get manualHint => 'Kaze захавала файл, але не будзе яго запускаць. Перш чым адкрыць файл, праверце яго назву і крыніцу.';
}

// Path: failures
class _Translations$failures$be extends Translations$failures$en {
  _Translations$failures$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Не ўдалося абнавіць гісторыю. Паспрабуйце яшчэ раз.';
  @override
  String get deviceName => 'Не ўдалося атрымаць назву прылады. Увядзіце яе або стварыце выпадковую.';
  @override
  String get setting => 'Не ўдалося захаваць наладу. Паспрабуйце яшчэ раз.';
  @override
  String get pinLimit => 'Перад паўторнай адпраўкай папрасіце атрымальніка праверыць PIN-код і перазапусціць прыём.';
  @override
  String get clipboardRead => 'Не ўдалося прачытаць буфер абмену. Скапіруйце змесціва зноў і паўтарыце спробу.';
  @override
  String get clipboardWrite => 'Не ўдалося абнавіць буфер абмену';
  @override
  String get clipboardWriteHint => 'Даныя атрыманы ў Kaze. Скапіруйце іх з акна перадачы.';
  @override
  String get clipboardRevoked =>
      'Сінхранізацыя буфера абмену з гэтай прыладай адключана. Каб адправіць даныя звычайным спосабам, пачніце новую перадачу.';
  @override
  String get clipboardMissing => 'Скапіраваны файл больш недаступны. Скапіруйце яго зноў.';
  @override
  String get unreachable => 'Няма сувязі з прыладай атрымальніка';
  @override
  String get unreachableHint => 'Падключыце абедзве прылады да адной сеткі. Адкрыйце Kaze на іншай прыладзе і ўключыце прыём.';
  @override
  String get address => 'Няма сувязі з гэтай прыладай';
  @override
  String get addressHint => 'Праверце адрас і порт. Упэўніцеся, што іншая прылада гатовая да прыёму.';
  @override
  String get localAddress => 'Гэта адрас вашай прылады';
  @override
  String get localAddressHint => 'Увядзіце адрас прылады, да якой хочаце падключыцца.';
  @override
  String get identity => 'Не ўдалося праверыць прыладу';
  @override
  String get identityHint => 'Зверце звесткі пра прыладу з суразмоўцам, затым выберыце прыладу зноў.';
  @override
  String get timeout => 'Час чакання злучэння скончыўся';
  @override
  String get timeoutHint => 'Праверце злучэнне на абедзвюх прыладах і паспрабуйце яшчэ раз.';
  @override
  String get interrupted => 'Перадача перапынена';
  @override
  String get interruptedHint => 'Праверце, якія файлы атрыманы. Калі сувязь адновіцца, адпраўнік зможа даслаць астатнія файлы.';
  @override
  String get busy => 'Папярэдняя перадача яшчэ завяршаецца';
  @override
  String get busyHint => 'Паспрабуйце яшчэ раз крыху пазней.';
  @override
  String get expired => 'Тэрмін дзеяння запыту скончыўся';
  @override
  String get expiredHint => 'Папрасіце адпраўніка даслаць файлы яшчэ раз.';
  @override
  String get checksum => 'Файл не прайшоў праверку';
  @override
  String get checksumHint => 'Атрыманыя даныя не супадаюць з арыгіналам файла. Паўтарыце перадачу.';
  @override
  String get storage => 'Недастаткова месца';
  @override
  String get storageHint => 'Вызваліце месца або выберыце іншую папку, затым папрасіце адпраўніка даслаць файлы, якіх не хапае.';
  @override
  String get save => 'Не ўдалося захаваць файл';
  @override
  String get saveHint => 'Праверце папку прызначэння і правы на запіс, затым папрасіце адпраўніка паўтарыць спробу.';
  @override
  String get unreadable => 'Не атрымліваецца прачытаць файл';
  @override
  String get unreadableHint => 'Упэўніцеся, што файл на месцы, і выберыце яго зноў.';
  @override
  String get send => 'Не ўдалося завяршыць адпраўку';
  @override
  String get sendHint => 'Праверце выбраныя файлы і прыладу атрымальніка, затым паспрабуйце яшчэ раз.';
  @override
  String get receive => 'Не ўдалося завяршыць прыём';
  @override
  String get receiveHint => 'Праверце папку прызначэння і падключэнне да сеткі, затым папрасіце адпраўніка паўтарыць спробу.';
  @override
  String get notSent => 'Не адпраўлена';
  @override
  String get notReceived => 'Не атрымана';
  @override
  String get unconfirmed => 'Не ўдалося пацвердзіць дастаўку';
  @override
  String get unconfirmedHint => 'Перад паўторнай адпраўкай праверце, ці ёсць файлы на прыладзе атрымальніка.';
  @override
  String get startup => 'Не ўдалося запусціць Kaze';
  @override
  String get startupHint => 'Закрыйце Kaze і адкрыйце зноў.';
  @override
  String get receiver => 'Не ўдалося ўключыць прыём. Праверце налады сеткі і порта і паспрабуйце яшчэ раз.';
  @override
  String get folder => 'Не ўдалося адкрыць папку. Праверце, ці яна на месцы.';
  @override
  String get gallery => 'Не ўдалося адкрыць фота. Паглядзіце захаваныя файлы ў галерэі.';
  @override
  String get destination => 'Не атрымліваецца захаваць файлы ў гэтую папку. Выберыце іншую.';
  @override
  String get copy => 'Не ўдалося скапіяваць у буфер абмену. Паспрабуйце яшчэ раз.';
  @override
  String get openLink => 'Не ўдалося адкрыць спасылку. Праверце адрас або скапіруйце яго ў браўзер.';
  @override
  String get logs => 'Не ўдалося загрузіць гісторыю злучэнняў';
  @override
  String get refreshLogs => 'Не ўдалося абнавіць гісторыю. Паказаны папярэднія запісы.';
  @override
  String get shareLink => 'Праверце сетку і ўпэўніцеся, што прыём уключаны. Затым паспрабуйце яшчэ раз.';
  @override
  String get share => 'Не ўдалося абагуліць выбранае. Выберыце файлы або прыладу зноў.';
  @override
  String get favorite => 'Не ўдалося абнавіць спіс абраных. Паспрабуйце яшчэ раз.';
  @override
  String get nickname => 'Не ўдалося захаваць псеўданім. Паспрабуйце яшчэ раз.';
  @override
  String get summary => 'Перадача не завершана';
}

// Path: general
class _Translations$general$be extends Translations$general$en {
  _Translations$general$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Прыняць';
  @override
  String get accepted => 'Прынята';
  @override
  String get add => 'Дадаць';
  @override
  String get advanced => 'Пашыранае';
  @override
  String get cancel => 'Скасаваць';
  @override
  String get close => 'Закрыць';
  @override
  String get confirm => 'Пацвердзіць';
  @override
  String get continueStr => 'Працягнуць';
  @override
  String get copy => 'Капіраваць';
  @override
  String get copiedToClipboard => 'Скапіравана ў буфер абмену';
  @override
  String get decline => 'Адхіліць';
  @override
  String get done => 'Гатова';
  @override
  String get delete => 'Выдаліць';
  @override
  String get edit => 'Рэдагаваць';
  @override
  String get error => 'Памылка';
  @override
  String get example => 'Прыклад';
  @override
  String get files => 'Файлы';
  @override
  String get finished => 'Скончана';
  @override
  String get hide => 'Схаваць';
  @override
  String get off => 'Выключана';
  @override
  String get offline => 'Па-за сеткай';
  @override
  String get on => 'Уключана';
  @override
  String get online => 'У сетцы';
  @override
  String get open => 'Адкрыць';
  @override
  String get queue => 'Чарга';
  @override
  String get quickSave => 'Хуткае захаванне';
  @override
  String get quickSaveFromFavorites => 'Хуткае захаванне з абраных прылад';
  @override
  String get renamed => 'Перайменавана';
  @override
  String get reset => 'Адмяніць змены';
  @override
  String get restart => 'Перазапусціць';
  @override
  String get settings => 'Налады';
  @override
  String get skipped => 'Прапушчана';
  @override
  String get start => 'Пачаць';
  @override
  String get stop => 'Спыніць';
  @override
  String get save => 'Захаваць';
  @override
  String get unchanged => 'Без змяненняў';
  @override
  String get unknown => 'Невядома';
  @override
  String get noItemInClipboard => 'Буфер абмену пусты.';
}

// Path: receiveTab
class _Translations$receiveTab$be extends Translations$receiveTab$en {
  _Translations$receiveTab$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Атрымаць';
  @override
  late final _Translations$receiveTab$infoBox$be infoBox = _Translations$receiveTab$infoBox$be._(_root);
  @override
  late final _Translations$receiveTab$quickSave$be quickSave = _Translations$receiveTab$quickSave$be._(_root);
  @override
  String get link => 'Атрымаць праз спасылку';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$be extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Абраныя';
  @override
  String get other => 'Іншыя прылады';
  @override
  String get missing => 'Не знойдзена';
  @override
  String offlineGroup({required Object n}) => 'Недаступныя абраныя прылады (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Не ўдалося падключыцца да прылад (${n})';
  @override
  String get reconnect => 'Падключыцца зноў';
  @override
  String get refresh => 'Паўтарыць пошук недаступных абраных прылад';
  @override
  String get remembered => 'Калі злучэнне адновіцца, прылада зноў будзе выбрана';
  @override
  String get connect => 'Падключыцца';
  @override
  String get save => 'Таксама дадаць у абраныя';
  @override
  String get update => 'Абнавіць і выбраць';
  @override
  String get removeFavorite => 'Прыбраць з абраных';
  @override
  String get ipRequired => 'Увядзіце IP-адрас.';
  @override
  String get sticky => 'Пры паўторным падключэнні Kaze правярае, ці гэта тая ж прылада, нават калі адрас змяніўся.';
  @override
  String get fullAddress => 'Увесці поўны IP-адрас';
  @override
  String get shortAddress => 'Увесці толькі апошні лік';
  @override
  String get editAddress => 'Змяніць адрас';
  @override
  String get saveAndSelect => 'Захаваць і выбраць';
  @override
  String get check => 'Праверыць прыладу';
  @override
  String get checkHint => 'Праверце назву і адрас прылады, перш чым дадаць яе ў абраныя.';
  @override
  String get updateHint => 'Гэта прылада ўжо ў абраных. Пасля абнаўлення адраса яе псеўданім захаваецца.';
}

// Path: sendTab
class _Translations$sendTab$be extends Translations$sendTab$en {
  _Translations$sendTab$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Не хапае месца, каб дадаць выбраныя элементы. Вызваліце месца на гэтай прыладзе і паспрабуйце яшчэ раз.';
  @override
  String get readFailed => 'Не ўдалося прачытаць выбраныя даныя. Праверце, ці яны даступныя, і выберыце іх зноў.';
  @override
  String get mediaFailed => 'Не ўдалося адкрыць галерэю. Паспрабуйце яшчэ раз або выберыце файл.';
  @override
  late final _Translations$sendTab$mobile$be mobile = _Translations$sendTab$mobile$be._(_root);
  @override
  String get ready => 'Гатова да прыёму';
  @override
  String get startingReceiver => 'Запуск прыёму';
  @override
  String get replaceContent => 'Замяніць выбранае';
  @override
  String get dropToReplace => 'Адпусціце, каб замяніць выбранае';
  @override
  String get noDevices => 'Побач няма прылад';
  @override
  String get chooseDevice => 'Выбраць прыладу';
  @override
  String get connectByIp => 'Падключыцца праз IP';
  @override
  String get preparingShare => 'Падрыхтоўка да адпраўкі';
  @override
  String get connecting => 'Падключэнне да прылады';
  @override
  String get scanning => 'Пошук прылад побач…';
  @override
  String get discoveryHint => 'Адкрыйце Kaze на абедзвюх прыладах і падключыце іх да адной сеткі.';
  @override
  String sendTo({required Object device}) => 'Адправіць на ${device}';
  @override
  String get ipSuffix => 'Апошні актэт';
  @override
  String get dropHere => 'Перацягніце сюды файлы або папкі';
  @override
  String get selectFiles => 'Выбраць файлы';
  @override
  String get receiveHere => 'Прыняць наступную групу файлаў сюды';
  @override
  String get currentBatch => 'Апошняе атрыманне';
  @override
  String get nextBatch => 'Наступная група файлаў захаваецца ў папцы';
  @override
  String get restoreFolder => 'Выкарыстоўваць прадвызначаную папку';
  @override
  String get invalidFolder => 'Для наступнай перадачы выберыце адну наяўную папку.';
  @override
  String get shareFailed => 'Не ўдалося адкрыць некаторыя абагуленыя файлы. Выберыце іх зноў у Kaze.';
  @override
  String get pickerFailed => 'Не ўдалося адкрыць сістэмнае акно выбару. Паспрабуйце адправіць файлы ў Kaze з файлавага менеджара.';
  @override
  String get unreadableSelection => 'Не ўдалося прачытаць некаторыя выбраныя файлы. Выберыце іх зноў.';
  @override
  String get cameraFailed => 'Не ўдалося зрабіць здымак. Паспрабуйце яшчэ раз або выберыце фота ў раздзеле «Альбомы».';
  @override
  String get transfers => 'Перадачы';
  @override
  String get chooseContent => 'Што адправіць?';
  @override
  String get transfer => 'Перадача';
  @override
  String get attribution => 'Kaze створана на аснове LocalSend. Cedarflake самастойна развівае праграму.';
  @override
  String get title => 'Адправіць';
  @override
  late final _Translations$sendTab$selection$be selection = _Translations$sendTab$selection$be._(_root);
  @override
  late final _Translations$sendTab$picker$be picker = _Translations$sendTab$picker$be._(_root);
  @override
  String get shareIntentInfo => 'Вы таксама можаце выбіраць файлы праз функцыю «Абагуліць» на мабільнай прыладзе.';
  @override
  String get nearbyDevices => 'Прылады побач';
  @override
  String get thisDevice => 'Гэта прылада';
  @override
  String get scan => 'Пошук прылад';
  @override
  String get manualSending => 'Адправіць уручную';
  @override
  String get sendMode => 'Рэжым адпраўкі';
  @override
  late final _Translations$sendTab$sendModes$be sendModes = _Translations$sendTab$sendModes$be._(_root);
  @override
  String get sendModeHelp => 'Тлумачэнне';
  @override
  String get help => 'Упэўніцеся, што абедзве прылады падключаны да адной сеткі.';
  @override
  String get placeItems => 'Змясціце элементы для абагульвання.';
}

// Path: settingsTab
class _Translations$settingsTab$be extends Translations$settingsTab$en {
  _Translations$settingsTab$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Налады';
  @override
  late final _Translations$settingsTab$general$be general = _Translations$settingsTab$general$be._(_root);
  @override
  late final _Translations$settingsTab$receive$be receive = _Translations$settingsTab$receive$be._(_root);
  @override
  late final _Translations$settingsTab$send$be send = _Translations$settingsTab$send$be._(_root);
  @override
  late final _Translations$settingsTab$network$be network = _Translations$settingsTab$network$be._(_root);
  @override
  late final _Translations$settingsTab$other$be other = _Translations$settingsTab$other$be._(_root);
  @override
  String get advancedSettings => 'Пашыраныя налады';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$be extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Выпраўленне непаладак';
  @override
  String get subTitle => 'Параўнайце гэтыя налады на абедзвюх прыладах.';
  @override
  String get solution => 'Рашэнне:';
  @override
  String get fixButton => 'Дазволіць уваходныя злучэнні';
  @override
  late final _Translations$troubleshootPage$firewall$be firewall = _Translations$troubleshootPage$firewall$be._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$be noDiscovery = _Translations$troubleshootPage$noDiscovery$be._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$be noConnection = _Translations$troubleshootPage$noConnection$be._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$be extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сеткавыя інтэрфейсы';
  @override
  String get info =>
      'Прадвызначана Kaze выкарыстоўвае ўсе даступныя сеткі. Выберыце сеткі, якія трэба выключыць, і перазапусціце прыём, каб ужыць змены.';
  @override
  String get preview => 'Перадпрагляд';
  @override
  String get whitelist => 'Белы спіс';
  @override
  String get blacklist => 'Чорны спіс';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$be extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Завершана часткова';
  @override
  String get timedOut => 'Час чакання скончыўся';
  @override
  String get declined => 'Адхілена';
  @override
  String get withdrawn => 'Адклікана';
  @override
  String get canceled => 'Скасавана';
  @override
  String get failed => 'Збой';
  @override
  String get clipboardFile => 'Файл з буфера абмену';
  @override
  String get clipboardExpired => 'Тэрмін захоўвання файла з буфера абмену скончыўся';
  @override
  String get earlier => 'Ранейшыя запісы';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    n,
    zero: '${n} элементаў',
    one: '${n} элемент',
    few: '${n} элементы',
    many: '${n} элементаў',
    other: '${n} элемента',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    n,
    zero: '${n} перадач',
    one: '${n} перадача',
    few: '${n} перадачы',
    many: '${n} перадач',
    other: '${n} перадачы',
  );
  @override
  String get title => 'Гісторыя';
  @override
  String get openFolder => 'Адкрыць папку';
  @override
  String get deleteHistory => 'Выдаліць гісторыю';
  @override
  String get empty => 'Перадач пакуль няма';
  @override
  String get hint => 'Тут з’явяцца адпраўленыя і атрыманыя файлы і паведамленні.';
  @override
  String get disabledHint => 'Каб запісваць новыя перадачы, уключыце «Захоўваць у гісторыю» ў наладах.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$be entryActions = _Translations$receiveHistoryPage$entryActions$be._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$be extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Праграмы (APK)';
  @override
  String get excludeSystemApps => 'Выключыць сістэмныя праграмы';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Выключыць праграмы, якія не запускаюцца';
  @override
  String get filters => 'Фільтр праграм';
  @override
  String get noResults => 'Адпаведных праграм няма';
  @override
  String get loadFailed => 'Не ўдалося загрузіць спіс праграм';
  @override
  String apps({required Object n}) => 'Праграм: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$be extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Сінхранізацыя буфера абмену';
  @override
  String get clipboardSyncHint =>
      'Калі сінхранізацыя ўключана на абедзвюх прыладах, адпраўка з буфера абмену заменіць яго змесціва на іншай прыладзе. Kaze захоўвае файлы 24 гадзіны.';
  @override
  String get clipboardNotSaved => 'Не ўдалося захаваць наладу. Сінхранізацыя адключана.';
  @override
  String get clipboardRevokePending => 'Цяпер сінхранізацыя адключана. Перад перазапускам Kaze паспрабуйце яшчэ раз захаваць наладу.';
  @override
  String get clipboardUnavailable => 'Патрэбна праверанае зашыфраванае злучэнне.';
  @override
  String get title => 'Звесткі пра прыладу';
  @override
  String get nickname => 'Псеўданім';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Бачны толькі на гэтай прыладзе. Пакіньце поле пустым, каб выкарыстоўваць назву прылады.';
  @override
  String get favorite => 'Абранае';
  @override
  String get verify => 'Праверыць сапраўднасць прылады';
  @override
  String get verifyHint => 'Праверце, ці супадаюць значкі або адбіткі на абедзвюх прыладах.';
  @override
  late final _Translations$deviceDetailsPage$info$be info = _Translations$deviceDetailsPage$info$be._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$be channels = _Translations$deviceDetailsPage$channels$be._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$be logs = _Translations$deviceDetailsPage$logs$be._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$be extends Translations$verifyPage$en {
  _Translations$verifyPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Спраўджванне';
  @override
  String get icons => 'Значкі';
  @override
  String get text => 'Тэкст';
  @override
  String get question => 'На іншай прыладзе паказана тое самае?';
}

// Path: receivePage
class _Translations$receivePage$be extends Translations$receivePage$en {
  _Translations$receivePage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Не ўдалося пацвердзіць атрыманне. Перазапусціце прыём файлаў і папрасіце адпраўніка паўтарыць спробу.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    n,
    zero: 'хоча адправіць вам ${n} файлаў',
    one: 'хоча адправіць вам ${n} файл',
    few: 'хоча адправіць вам ${n} файлы',
    many: 'хоча адправіць вам ${n} файлаў',
    other: 'хоча адправіць вам ${n} файла',
  );
  @override
  String get subTitleMessage => 'адправіў(-ла) вам паведамленне:';
  @override
  String get subTitleLink => 'адправіў(-ла) вам спасылку:';
  @override
  String get canceled => 'Адпраўнік скасаваў запыт.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$be extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Не будзе прынята';
  @override
  String selected({required Object selected, required Object total}) => 'Выбрана: ${selected} з ${total}';
  @override
  String get title => 'Параметры прыёму';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Папка праграмы';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Аўтаматычна выключана з-за наяўнасці папак.';
}

// Path: sendPage
class _Translations$sendPage$be extends Translations$sendPage$en {
  _Translations$sendPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Ідзе разлік кантрольнай сумы (${curr} / ${n})';
  @override
  String get waiting => 'Чаканне атрымальніка';
  @override
  String get rejected => 'Атрымальнік адхіліў запыт.';
  @override
  String get tooManyAttempts => 'Зашмат спроб увесці PIN-код';
  @override
  String get busy => 'Атрымальнік заняты іншым запытам.';
}

// Path: progressPage
class _Translations$progressPage$be extends Translations$progressPage$en {
  _Translations$progressPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Файлы атрыманы';
  @override
  String get sent => 'Файлы адпраўлены';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    n,
    zero: '${n} файлаў',
    one: '${n} файл',
    few: '${n} файлы',
    many: '${n} файлаў',
    other: '${n} файла',
  );
  @override
  String get retry => 'Паўтарыць';
  @override
  String get titleSending => 'Адпраўка файлаў';
  @override
  String get titleReceiving => 'Атрыманне файлаў';
  @override
  String get savedToGallery => 'Захавана ў галерэі';
  @override
  late final _Translations$progressPage$total$be total = _Translations$progressPage$total$be._(_root);
  @override
  late final _Translations$progressPage$remainingTime$be remainingTime = _Translations$progressPage$remainingTime$be._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$be extends Translations$webSharePage$en {
  _Translations$webSharePage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Абагуліць праз спасылку';
  @override
  String get loading => 'Падрыхтоўка спасылкі для спампоўвання';
  @override
  String get stopping => 'Адключэнне доступу праз спасылку';
  @override
  String get error => 'Не ўдалося падрыхтаваць спасылку для спампоўвання';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    n,
    one: 'Адкрыйце спасылку ў браўзеры',
    other: 'Адкрыйце адну з гэтых спасылак у браўзеры',
  );
  @override
  String get requests => 'Запыты';
  @override
  String get noRequests => 'Няма запытаў.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Аўтаматычна прымаць запыты';
  @override
  String get requirePin => 'Патрабаваць PIN-код';
  @override
  String pinHint({required Object pin}) => 'PIN-код: ${pin}';
  @override
  String get encryptionHint => 'Kaze выкарыстоўвае самападпісаны сертыфікат. Браўзер можа запытаць пацвярджэнне.';
  @override
  String pendingRequests({required Object n}) => 'Запытаў у чаканні: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$be extends Translations$webReceivePage$en {
  _Translations$webReceivePage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Атрымаць праз спасылку';
}

// Path: aboutPage
class _Translations$aboutPage$be extends Translations$aboutPage$en {
  _Translations$aboutPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Пра Kaze';
  @override
  List<String> get description => [
    'Kaze перадае файлы, папкі і тэкст паміж прыладамі ў адной лакальнай сетцы. Уліковы запіс і доступ да інтэрнэту не патрэбныя.',
  ];
  @override
  String get author => 'Аўтар';
  @override
  String get contributors => 'Суаўтары';
  @override
  String get packagers => 'Зборшчыкі';
  @override
  String get translators => 'Перакладчыкі';
  @override
  String get licenses => 'Ліцэнзіі адкрытага ПЗ';
  @override
  String get diagnostics => 'Дыягностыка';
  @override
  String get project => 'Kaze на GitHub';
  @override
  String get credits => 'Аўтары LocalSend';
}

// Path: donationPage
class _Translations$donationPage$be extends Translations$donationPage$en {
  _Translations$donationPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ахвяраваць';
  @override
  String get info =>
      'LocalSend — бясплатная праграма з адкрытым зыходным кодам і без рэкламы. Калі вам падабаецца праграма, вы можаце падтрымаць яе распрацоўку ахвяраваннем.';
  @override
  String donate({required Object amount}) => 'Ахвяраваць ${amount}';
  @override
  String get thanks => 'Шчыра дзякуем!';
  @override
  String get restore => 'Аднавіць куплю';
}

// Path: diagnostics
class _Translations$diagnostics$be extends Translations$diagnostics$en {
  _Translations$diagnostics$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Рэжым адладкі';
  @override
  String get portableMode => 'Партатыўны рэжым';
  @override
  String get executable => 'Шлях да выканальнага файла';
  @override
  String get workingDirectory => 'Працоўны каталог';
  @override
  String get settingsPath => 'Файл налад';
  @override
  String get arguments => 'Параметры запуску';
  @override
  String get discovery => 'Пошук прылад';
  @override
  String get httpLogs => 'Журналы HTTP';
  @override
  String get copyLogs => 'Скапіяваць усе журналы';
  @override
  String get clearLogs => 'Ачысціць журналы';
  @override
  String get clearSettings => 'Ачысціць налады';
  @override
  String get clearWarning => 'Налады, абранае, гісторыя і ідэнтыфікатар прылады будуць выдалены. Затым перазапусціце Kaze.';
  @override
  String get resetIdentity => 'Скінуць ідэнтыфікатар прылады';
  @override
  String get resetWarning => 'Kaze створыць новы ідэнтыфікатар гэтай прылады. Іншым прыладам спатрэбіцца праверыць яго зноў.';
  @override
  String get fingerprint => 'Адбітак сертыфіката (SHA-256)';
  @override
  String get certificate => 'Сертыфікат';
  @override
  String get publicKey => 'Адкрыты ключ';
}

// Path: changelogPage
class _Translations$changelogPage$be extends Translations$changelogPage$en {
  _Translations$changelogPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Не ўдалося загрузіць журнал змяненняў.';
  @override
  String get translation => 'Пераклад';
  @override
  String get mobile => 'Мабільныя прылады';
  @override
  String get desktop => 'Камп’ютары';
  @override
  String get breaking => 'Парушэнне сумяшчальнасці';
  @override
  String get other => 'Іншыя змены';
  @override
  String get fixes => 'Выпраўленні памылак';
  @override
  String get performance => 'Прадукцыйнасць';
  @override
  String get security => 'Бяспека';
  @override
  String get features => 'Новыя магчымасці';
  @override
  String get title => 'Журнал змяненняў';
  @override
  String get preview => 'Папярэдняя версія Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'У Правадыры выберыце папку для наступнай групы ўваходных файлаў.',
      'Абагульце файлы з праграмы Android або выберыце іх у Kaze і адпраўце на некалькі прылад.',
      'Kaze захоўвае зыходны час змянення файла, калі гэта падтрымліваюць крыніца і месца захавання.',
    ],
    '0.1.0-beta.1': [
      'Абраныя прылады бачныя, нават калі яны не ў сетцы. Файлы атрымаюць толькі пазначаныя прылады, якія цяпер у сетцы.',
      'Пры падключэнні праз IP-адрас націсніце на зорачку, каб праверыць прыладу і дадаць яе ў абранае.',
      'На тэлефоне або планшэце націсніце на стрэлку побач з атрымальнікам, каб змяніць прыладу. Файлы застануцца выбранымі.',
      'Калі некаторыя файлы, якімі вы падзяліліся, не адкрыюцца, Kaze паведаміць пра гэта. Астатнія можна адправіць.',
    ],
    '0.1.0-alpha.8': [
      'На тэлефоне націсніце значок прылады ўверсе, каб паглядзець звесткі пра сетку, уключыць або адключыць прыём.',
      'На кожнай прыладзе адкрыйце звесткі пра іншую і ўключыце «Сінхранізацыя буфера абмену». З раздзела «Буфер абмену» адпраўце тэкст або файлы ў даступных фарматах, а потым устаўце іх на іншай прыладзе. Само капіраванне нічога не адпраўляе.',
      'У Windows у меню прыёму можна праверыць або скасаваць выбар папкі для наступнай групы файлаў. Прадвызначаная папка не зменіцца.',
      'Адкрыйце перадачу ў гісторыі, каб убачыць атрыманыя файлы, нават калі перадачу скасавалі або прыйшла толькі частка файлаў.',
      'Калі перадача не ўдалася, Kaze цяпер тлумачыць, што здарылася і як дзейнічаць далей.',
      'Спампуйце асобную ўтыліту Kaze CLI для Windows, macOS або Linux, каб адпраўляць файлы, папкі і тэкст з тэрмінала.',
    ],
    '0.1.0-alpha.7': [
      'На планшэце з адной панэллю выбірайце файлы і медыя над спісам прылад. Прылады побач з’яўляюцца пад кнопкамі па меры падключэння да сеткі.',
      'У рэжыме дзвюх панэляў націсніце радок прылады, каб выбраць яе. Зорачка кіруе спісам абраных, а кнопка інфармацыі адкрывае звесткі пра прыладу.',
      'На планшэце з дзвюма панэлямі націсніце «Адправіць», пакуль прылада не выбрана. Выберыце адну ці некалькі прылад або закрыйце панэль атрымальнікаў, каб захаваць чарнавік.',
      'Пры павароце планшэта выбраныя файлы і атрымальнікі захоўваюцца, нават калі адкрыты спіс абраных.',
    ],
    '0.1.0-alpha.6': [
      'На камп’ютары націсніце «Адправіць», каб выбраць адну або некалькі прылад. Калі прылады ўжо выбраны, перадача пачнецца адразу. Kaze запомніць выбар для наступнай групы файлаў.',
      'На камп’ютары націсніце радок прылады, каб выбраць яе. Зорачка і кнопка інфармацыі дазваляюць кіраваць спісам абраных і праглядаць звесткі без змены выбару.',
      'Пераходы да звестак пра прыладу, гісторыі і налад цяпер аднолькавыя і ўлічваюць сістэмную наладу змяншэння руху.',
      'Сачыце за перадачай кожнага файла. Пасля закрыцця вынікаў неадпраўленыя файлы застануцца выбранымі.',
      'Адкрыйце перадачу ў гісторыі, каб убачыць файлы. Старыя запісы аб атрыманні без нумара групы паказваюцца асобна.',
      'На Android ўваходныя файлы можна захоўваць у сістэмную папку «Спампоўкі». Пры адпраўцы фота з галерэі па магчымасці захоўваецца час змянення.',
      'Па агульнай спасылцы можна спампаваць выбраныя файлы або ўсю групу адным ZIP-архівам.',
      'Выберыце APK для сваёй прылады Android, каб спампаваць абнаўленне меншага памеру.',
    ],
    '0.1.0-alpha.5': [
      'На камп’ютары і тэлефоне ў Kaze новы значок з бурундуком.',
      'Паспрабуйце каштанавую палітру ў светлай або цёмнай тэме. У раздзеле «Налады → Колер» замест сістэмнага або ўласнага колеру выберыце Kaze.',
      'На Android бурундук з’явіўся на тэматычных значках, у хуткіх наладах і апавяшчэннях пра перадачы.',
      'У macOS папярэдні вынік знікае са значка ў Dock, калі вы закрываеце вынікі або пачынаеце новую перадачу.',
    ],
    '0.1.0-alpha.4': [
      'На тэлефоне ў альбомнай арыентацыі файлы і прылады побач паказваюцца поруч. Кнопка адпраўкі даступная і пры пракрутцы спіса.',
      'Пры павароце планшэта або змяненні памеру падзеленага экрана выбар файлаў і прылад захоўваецца. У шырокіх вокнах бачныя дзве панэлі.',
      'Гартайце фота, абагуленыя з Android, пакуль мініяцюры загружаюцца ў фоне.',
      'Пры закрыцці панэлі абагульвання больш не мільгае іншая прылада або пусты экран Kaze.',
      'Пры праглядзе ўваходных файлаў доўгія назвы застаюцца ў адным радку.',
    ],
    '0.1.0-alpha.3': [
      'Сачыце за ходам перадачы на тым жа экране. Націсніце радок прылады, каб адкрыць папку прызначэння.',
      'Праглядайце ўваходныя файлы, паведамленні і спасылкі на тым жа экране. Пасля завяршэння вы вернецеся да папярэдняга выбару.',
      'Пры адпраўцы з іншай праграмы Android яна застаецца бачнай за панэллю Kaze.',
      'У Правадыры Windows праграма Kaze даступная ў меню «Адправіць».',
    ],
    '0.1.0-alpha.2': [
      'Пры змяненні памеру, разгортванні і аднаўленні акна на камп’ютары прылады побач і выбраныя файлы застаюцца поруч.',
      'Уключыце ў наладах «Запамінаць памер і становішча акна», каб пры запуску Kaze аднаўляўся апошні памер звычайнага акна.',
    ],
    '0.1.0-alpha.1': [
      'Адпраўляйце файлы з камп’ютара або выберыце папку для наступнай групы ўваходных файлаў.',
      'У праграме на тэлефоне націсніце «Абагуліць», праверце выбранае і пазначце адну або некалькі прылад.',
      'Зыходны час змянення файлаў захоўваецца, калі гэта падтрымліваюць крыніца і месца захавання.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$be extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Што новага ў ${version}';
  @override
  late final _Translations$whatsNewPage$changes$be changes = _Translations$whatsNewPage$changes$be._(_root);
}

// Path: dialogs
class _Translations$dialogs$be extends Translations$dialogs$en {
  _Translations$dialogs$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$be addFile = _Translations$dialogs$addFile$be._(_root);
  @override
  late final _Translations$dialogs$openFile$be openFile = _Translations$dialogs$openFile$be._(_root);
  @override
  late final _Translations$dialogs$addressInput$be addressInput = _Translations$dialogs$addressInput$be._(_root);
  @override
  late final _Translations$dialogs$cancelSession$be cancelSession = _Translations$dialogs$cancelSession$be._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$be cannotOpenFile = _Translations$dialogs$cannotOpenFile$be._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$be encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$be._(_root);
  @override
  late final _Translations$dialogs$errorDialog$be errorDialog = _Translations$dialogs$errorDialog$be._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$be favoriteDialog = _Translations$dialogs$favoriteDialog$be._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$be favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$be._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$be favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$be._(_root);
  @override
  late final _Translations$dialogs$fileInfo$be fileInfo = _Translations$dialogs$fileInfo$be._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$be fileNameInput = _Translations$dialogs$fileNameInput$be._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$be historyClearDialog = _Translations$dialogs$historyClearDialog$be._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$be localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$be._(_root);
  @override
  late final _Translations$dialogs$messageInput$be messageInput = _Translations$dialogs$messageInput$be._(_root);
  @override
  late final _Translations$dialogs$noFiles$be noFiles = _Translations$dialogs$noFiles$be._(_root);
  @override
  late final _Translations$dialogs$noPermission$be noPermission = _Translations$dialogs$noPermission$be._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$be notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$be._(_root);
  @override
  late final _Translations$dialogs$qr$be qr = _Translations$dialogs$qr$be._(_root);
  @override
  late final _Translations$dialogs$quickActions$be quickActions = _Translations$dialogs$quickActions$be._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$be quickSaveNotice = _Translations$dialogs$quickSaveNotice$be._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$be quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$be._(_root);
  @override
  late final _Translations$dialogs$pin$be pin = _Translations$dialogs$pin$be._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$be sendModeHelp = _Translations$dialogs$sendModeHelp$be._(_root);
  @override
  late final _Translations$dialogs$zoom$be zoom = _Translations$dialogs$zoom$be._(_root);
}

// Path: sanitization
class _Translations$sanitization$be extends Translations$sanitization$en {
  _Translations$sanitization$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Назва файла не можа быць пустой';
  @override
  String get invalid => 'Назва файла змяшчае недапушчальныя сімвалы';
}

// Path: tray
class _Translations$tray$be extends Translations$tray$en {
  _Translations$tray$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Выйсці з Kaze';
  @override
  String get closeWindows => 'Выйсці';
}

// Path: web
class _Translations$web$be extends Translations$web$en {
  _Translations$web$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Увядзіце PIN-код';
  @override
  String get invalidPin => 'Памылковы PIN-код';
  @override
  String get tooManyAttempts => 'Занадта шмат спроб';
  @override
  String get rejected => 'Адхілена';
  @override
  String get files => 'Файлы';
  @override
  String get fileName => 'Назва файла';
  @override
  String get size => 'Памер';
}

// Path: assetPicker
class _Translations$assetPicker$be extends Translations$assetPicker$en {
  _Translations$assetPicker$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Пацвердзіць';
  @override
  String get cancel => 'Скасаваць';
  @override
  String get edit => 'Рэдагаваць';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Не ўдалося загрузіць';
  @override
  String get original => 'Арыгінал';
  @override
  String get preview => 'Перадпрагляд';
  @override
  String get select => 'Выбраць';
  @override
  String get emptyList => 'Спіс пусты';
  @override
  String get unSupportedAssetType => 'Тып файла не падтрымліваецца.';
  @override
  String get unableToAccessAll => 'Немагчыма атрымаць доступ да ўсіх файлаў на прыладзе';
  @override
  String get viewingLimitedAssetsTip => 'Праглядаць толькі файлы і альбомы, даступныя праграме.';
  @override
  String get changeAccessibleLimitedAssets => 'Націсніце, каб абнавіць даступныя файлы';
  @override
  String get accessAllTip =>
      'Праграма мае доступ толькі да некаторых файлаў на прыладзе. Перайдзіце ў налады сістэмы і дазвольце праграме доступ да ўсіх медыяфайлаў.';
  @override
  String get goToSystemSettings => 'Перайсці ў налады сістэмы';
  @override
  String get accessLimitedAssets => 'Працягнуць з абмежаваным доступам';
  @override
  String get accessiblePathName => 'Даступныя файлы';
  @override
  String get sTypeAudioLabel => 'Аўдыя';
  @override
  String get sTypeImageLabel => 'Відарыс';
  @override
  String get sTypeVideoLabel => 'Відэа';
  @override
  String get sTypeOtherLabel => 'Іншыя медыяфайлы';
  @override
  String get sActionPlayHint => 'прайграць';
  @override
  String get sActionPreviewHint => 'перадпрагляд';
  @override
  String get sActionSelectHint => 'выбраць';
  @override
  String get sActionSwitchPathLabel => 'змяніць шлях';
  @override
  String get sActionUseCameraHint => 'выкарыстоўваць камеру';
  @override
  String get sNameDurationLabel => 'працягласць';
  @override
  String get sUnitAssetCountLabel => 'колькасць';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$be extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP-адрас:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Назва прылады:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$be extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Заўсёды пытацца';
  @override
  String get favorites => 'Толькі абраныя';
  @override
  String get on => 'Усе прылады';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$be extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Выбраць змесціва';
  @override
  String get contentHint => 'Файлы, папкі, фота або тэкст';
  @override
  String get receiverOff => 'Прыём адключаны';
  @override
  String get stoppingReceiver => 'Спыненне прыёму';
  @override
  String get receiverInUse => 'Гэтую наладу можна змяніць пасля завяршэння перадачы і абагульвання.';
  @override
  String get receiverChanged => 'Стан прыёму змяніўся. Праверце яго і паспрабуйце яшчэ раз.';
  @override
  String get receiverStopFailed => 'Не ўдалося пацвердзіць спыненне прыёму.';
  @override
  String selected({required Object n}) => 'Выбрана: ${n}';
  @override
  String get clear => 'Ачысціць';
  @override
  String get cleared => 'Выбар скасаваны';
  @override
  String get undo => 'Адмяніць';
  @override
  String get newDevice => 'Дадаць прыладу';
  @override
  String get to => 'Адправіць на';
  @override
  String several({required Object n}) => 'Адправіць на прылады (${n})';
  @override
  String get link => 'Спасылка';
  @override
  String get browse => 'Прагляд файлаў';
  @override
  String get browseHint => 'Выберыце некалькі файлаў у сістэмным акне выбару';
  @override
  String get folder => 'Выбраць папку';
  @override
  String get folderHint => 'Уключыць файлы з укладзеных папак';
  @override
  String get emptyFolder => 'У гэтай папцы няма файлаў для адпраўкі.';
  @override
  String get receive => 'Прыняць файлы?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$be extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Гатова да адпраўкі';
  @override
  String get empty => 'Пакуль нічога не выбрана';
  @override
  String pasteHint({required Object shortcut}) => 'Націсніце ${shortcut}, каб уставіць файлы, выявы або тэкст';
  @override
  String get remove => 'Прыбраць з выбранага';
  @override
  String get clear => 'Скінуць выбар';
  @override
  String get title => 'Выбар';
  @override
  String files({required Object files}) => 'Выбрана файлаў: ${files}';
  @override
  String size({required Object size}) => 'Памер: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$be extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камера';
  @override
  String get albums => 'Альбомы';
  @override
  String get images => 'Выявы';
  @override
  String get audio => 'Аўдыя';
  @override
  String get videos => 'Відэа';
  @override
  String get otherFiles => 'Іншыя файлы';
  @override
  String get file => 'Файл';
  @override
  String get folder => 'Папка';
  @override
  String get media => 'Медыя';
  @override
  String get text => 'Тэкст';
  @override
  String get app => 'Праграма';
  @override
  String get clipboard => 'Буфер абмену';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$be extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Адзін атрымальнік';
  @override
  String get multiple => 'Некалькі атрымальнікаў';
  @override
  String get link => 'Абагуліць праз спасылку';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$be extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Агульныя';
  @override
  String get brightness => 'Тэма';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$be brightnessOptions = _Translations$settingsTab$general$brightnessOptions$be._(
    _root,
  );
  @override
  String get color => 'Колер';
  @override
  late final _Translations$settingsTab$general$colorOptions$be colorOptions = _Translations$settingsTab$general$colorOptions$be._(_root);
  @override
  String get language => 'Мова';
  @override
  late final _Translations$settingsTab$general$languageOptions$be languageOptions = _Translations$settingsTab$general$languageOptions$be._(_root);
  @override
  String get saveWindowPlacement => 'Запамінаць пазіцыю акна пасля выхаду';
  @override
  String get saveWindowPlacementWindows => 'Запамінаць памер і становішча акна';
  @override
  String get alwaysOnTop => 'Па-над усімі вокнамі';
  @override
  String get alwaysOnTopUnavailable => 'Не падтрымліваецца ў Wayland';
  @override
  String get minimizeToTray => 'Згортваць у вобласць апавяшчэнняў/панэль меню пры закрыцці';
  @override
  String get launchAtStartup => 'Аўтазапуск пасля ўваходу';
  @override
  String get launchMinimized => 'Аўтазапуск: запускаць схаванай';
  @override
  String get showInContextMenu => 'Паказваць Kaze у меню Правадыра';
  @override
  String get contextMenuHint =>
      'Націсніце правай кнопкай мышы на файлы і выберыце «Адправіць → Kaze». Каб прымаць файлы ў папку, націсніце правай кнопкай на вольнае месца ў ёй.';
  @override
  String get softwareRendering => 'Праграмная візуалізацыя';
  @override
  String get softwareRenderingDescription =>
      'Выкарыстоўвайце, калі акно застаецца пустым, працуе са збоямі або закрываецца пры запуску. Уступіць у сілу пасля перазапуску.';
  @override
  String get animations => 'Анімацыі';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$be extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Атрыманне';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Заканчваць аўтаматычна';
  @override
  String get destination => 'Захоўваць у папку';
  @override
  String get downloads => 'Спампоўкі';
  @override
  String get saveToGallery => 'Захоўваць медыя ў галерэю';
  @override
  String get saveToHistory => 'Захоўваць у гісторыю';
  @override
  String get verifyChecksums => 'Спраўджваць кантрольныя сумы пры атрыманні файлаў';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$be extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Адпраўка';
  @override
  String get shareViaLinkAutoAccept => 'Аўтаматычна прымаць запыты ў рэжыме «Абагуліць праз спасылку»';
  @override
  String get createChecksums => 'Ствараць кантрольныя сумы пры адпраўцы файлаў';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$be extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сетка';
  @override
  String get needRestart => 'Каб ужыць змены, перазапусціце прыём';
  @override
  String get server => 'Прыём файлаў';
  @override
  String get alias => 'Назва прылады';
  @override
  String get deviceType => 'Тып прылады';
  @override
  late final _Translations$settingsTab$network$deviceTypes$be deviceTypes = _Translations$settingsTab$network$deviceTypes$be._(_root);
  @override
  String get deviceModel => 'Мадэль прылады';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Сетка';
  @override
  late final _Translations$settingsTab$network$networkOptions$be networkOptions = _Translations$settingsTab$network$networkOptions$be._(_root);
  @override
  String get discoveryTimeout => 'Час чакання пошуку (мс)';
  @override
  String get invalidTimeout => 'Увядзіце цэлую колькасць мілісекунд, большую за нуль.';
  @override
  String get useSystemName => 'Выкарыстоўваць сістэмную назву';
  @override
  String get generateRandomAlias => 'Стварыць назву прылады';
  @override
  String portWarning({required Object defaultPort}) =>
      'Праз нестандартны порт іншыя прылады могуць вас не знайсці. Прадвызначаны порт: ${defaultPort}.';
  @override
  String get encryption => 'Шыфраванне';
  @override
  String get multicastGroup => 'Адрас групавой рассылкі';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Праз нестандартны адрас групавой рассылкі іншыя прылады могуць вас не знайсці. Прадвызначаны адрас: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$be extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Іншае';
  @override
  String get support => 'Падтрымаць LocalSend';
  @override
  String get donate => 'Ахвяраваць';
  @override
  String get privacyPolicy => 'Палітыка прыватнасці';
  @override
  String get termsOfUse => 'Умовы карыстання';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$be extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Не ўдалося выканаць дзеянне. Праверце правы доступу або ўручную праглядзіце налады брандмаўэра.';
  @override
  String confirm({required Object port}) =>
      'Гэтыя правілы дазваляюць уваходныя злучэнні TCP і UDP праз порт ${port} для ўсіх сеткавых профіляў. Windows запытае дазвол адміністратара.';
  @override
  String get preview => 'Праглядзець каманды брандмаўэра';
  @override
  String get symptom => 'Можна адпраўляць, але не атрымліваць';
  @override
  String solution({required Object port}) => 'Праверце, ці дазваляе брандмаўэр праграме Kaze прымаць злучэнні TCP і UDP праз порт ${port}.';
  @override
  String get openFirewall => 'Адкрыць налады брандмаўэра';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$be extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Не атрымліваецца знайсці прыладу';
  @override
  String get solution =>
      'Падключыце абедзве прылады да адной лакальнай сеткі. Параўнайце порт, адрас групавой рассылкі і налады шыфравання. У спісе прылад таксама можна падключыцца праз IP-адрас.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$be extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ніводная прылада не можа падключыцца';
  @override
  String get solution =>
      'Упэўніцеся, што прыём уключаны на абедзвюх прыладах. Некаторыя гасцявыя сеткі ізалююць прылады. Паспрабуйце сетку, якая дазваляе абмен данымі паміж імі.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$be extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Адкрыць файл';
  @override
  String get showInFolder => 'Паказаць у папцы';
  @override
  String get info => 'Інфармацыя';
  @override
  String get deleteFromHistory => 'Выдаліць з гісторыі';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$be extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Назва';
  @override
  String get version => 'Версія';
  @override
  String protocol({required Object version}) => 'Пратакол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$be extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Звесткі пра злучэнне';
  @override
  String get copy => 'Скапіяваць адрас і порт';
  @override
  String get encrypted => 'Зашыфраванае злучэнне';
  @override
  String get unencrypted => 'Злучэнне без шыфравання';
  @override
  String get mixed => 'Для некаторых адрасоў злучэнне не шыфруецца';
  @override
  String get unavailable => 'Няма даступнага лакальнага адраса';
  @override
  String get you => 'Вы';
  @override
  String get outgoing => 'З гэтай прылады';
  @override
  String get incoming => 'З іншай прылады';
  @override
  String get unreachable => 'Не ўдалося падключыцца ні па адным адрасе';
  @override
  String get works => 'Працуе';
  @override
  String get notTested => 'Не праверана';
  @override
  String get failed => 'Памылка';
  @override
  String get notSeen => 'Не выяўлена';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$be extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Гісторыя злучэнняў';
  @override
  String get empty => 'Злучэнні пакуль не запісаны.';
  @override
  String get refresh => 'Абнавіць гісторыю';
  @override
  String get copy => 'Скапіяваць гісторыю злучэнняў';
  @override
  String outbound({required Object protocol, required Object host}) => 'Падключана праз ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Не ўдалося падключыцца праз ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Уваходнае падключэнне праз ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Атрымана абвестка (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$be extends Translations$progressPage$total$en {
  _Translations$progressPage$total$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$be title = _Translations$progressPage$total$title$be._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Файлаў: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Памер: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Хуткасць: ${speed}/с';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$be extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    m,
    other: '${m} хв',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('be'))(
    h,
    other: '${h} гадз',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$be extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$be v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$be._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$be extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Дадаць да выбару';
  @override
  String get content => 'Што вы хочаце дадаць?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$be extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Адкрыць файл';
  @override
  String get content => 'Вы хочаце адкрыць атрыманы файл?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$be extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Падключыцца да прылады';
  @override
  String get hashtag => 'Хэштэг';
  @override
  String get ip => 'IP-адрас';
  @override
  String get recentlyUsed => 'Нядаўнія: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$be extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Спыніць перадачу?';
  @override
  String get content => 'Файлы, якія не паспелі перадацца цалкам, трэба будзе адправіць зноў.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$be extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не ўдалося адкрыць файл';
  @override
  String content({required Object file}) => 'Праверце, ці не перамясцілі, не перайменавалі або не выдалілі файл «${file}».';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$be extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шыфраванне адключана';
  @override
  String get content => 'Калі шыфраванне адключана, даныя перадаюцца праз неабаронены пратакол HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$be extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$be extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Абраныя';
  @override
  String get noFavorites => 'Пакуль няма абраных прылад.';
  @override
  String get addFavorite => 'Дадаць';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$be extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Прыбраць з абраных';
  @override
  String content({required Object name}) => 'Прыбраць «${name}» з абраных?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$be extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Прылада ўжо ў абраных. Захавайце змены, каб абнавіць звесткі пра яе.';
  @override
  String get titleAdd => 'Дадаць у абраныя';
  @override
  String get titleEdit => 'Змяніць абраную прыладу';
  @override
  String get name => 'Назва прылады';
  @override
  String get auto => '(аўта)';
  @override
  String get ip => 'IP-адрас';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => 'Увядзіце цэлы лік ад 1 да 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$be extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Звесткі пра файл';
  @override
  String get fileName => 'Назва файла:';
  @override
  String get path => 'Шлях:';
  @override
  String get size => 'Памер:';
  @override
  String get sender => 'Адпраўнік:';
  @override
  String get time => 'Час:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$be extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Перайменаваць файл';
  @override
  String original({required Object original}) => 'Арыгінальная назва: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$be extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ачысціць гісторыю';
  @override
  String get content => 'Вы сапраўды хочаце выдаліць усю гісторыю?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$be extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Не ўдалося адкрыць налады. Праверце дазволы Kaze ўручную.';
  @override
  String get title => 'Дазволіць доступ да лакальнай сеткі';
  @override
  String get description => 'Каб знаходзіць прылады побач і перадаваць файлы, дазвольце Kaze доступ да лакальнай сеткі ў сістэмных наладах.';
  @override
  String get gotoSettings => 'Адкрыць налады';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$be extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Увядзіце паведамленне';
  @override
  String get multiline => 'Шматрадковае';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$be extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлы не выбраны';
  @override
  String get content => 'Выберыце хаця б адзін файл.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$be extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Няма дазволу';
  @override
  String get content => 'У доступе адмоўлена. Праверце дазволы Kaze ў наладах.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$be extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Недаступна';
  @override
  String get content => 'Гэта функцыя даступная толькі на:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$be extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$be extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Групавое перайменаванне';
  @override
  String get counter => 'Нумарацыя';
  @override
  String get prefix => 'Пачатак назвы';
  @override
  String get padZero => 'Дадаць нулі ў пачатку нумара';
  @override
  String get sortBeforeCount => 'Спачатку адсартаваць па назве';
  @override
  String get random => 'Выпадкова';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$be extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Любы карыстальнік гэтай сеткі зможа адпраўляць вам файлы без пацвярджэння.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$be extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze будзе аўтаматычна прымаць файлы з абраных прылад.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$be extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Гэты PIN-код спатрэбіцца ўсім, хто адкрые спасылку для спампоўвання.';
  @override
  String get receiveHint => 'Каб адправіць файлы на гэтую прыладу, адпраўнікам спатрэбіцца гэты PIN-код.';
  @override
  String get field => 'PIN-код';
  @override
  String get retry => 'Няправільны PIN-код. Паспрабуйце яшчэ раз.';
  @override
  String get setTitle => 'Задаць PIN-код';
  @override
  String get title => 'Увядзіце PIN-код';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$be extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Рэжымы адпраўкі';
  @override
  String get single => 'Адправіць на адну прыладу і скінуць выбар пасля перадачы.';
  @override
  String get multiple => 'Захаваць выбар, каб адправіць на іншыя прылады.';
  @override
  String get link => 'Абагульце спасылку, каб іншыя карыстальнікі гэтай сеткі маглі спампаваць выбраныя файлы ў браўзеры.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$be extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Павялічыць спасылку';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$be extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Сістэмная';
  @override
  String get dark => 'Цёмная';
  @override
  String get light => 'Светлая';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$be extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Сістэмны';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Уласны';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$be extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Сістэмная';
  @override
  String get search => 'Пошук мовы';
  @override
  String get noResults => 'Моў не знойдзена';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$be extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Мабільная прылада';
  @override
  String get desktop => 'Камп’ютар';
  @override
  String get web => 'Браўзер';
  @override
  String get headless => 'Камандны радок';
  @override
  String get server => 'Сервер';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$be extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Усе';
  @override
  String get filtered => 'Фільтраваныя';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$be extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Агульны ход перадачы (${time})';
  @override
  String get finishedError => 'Скончана з памылкай';
  @override
  String get canceledSender => 'Скасавана адпраўніком';
  @override
  String get canceledReceiver => 'Скасавана атрымальнікам';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$be extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$be._(TranslationsBe root) : this._root = root, super.internal(root);

  final TranslationsBe _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шыфраванне больш не запавольвае перадачу. Калі вы раней выключылі яго на гэтай прыладзе, цяпер яно ўключана зноў.',
    'Запыты ад абраных прылад цяпер прымаюцца аўтаматычна. Гэтая функцыя ўключана прадвызначана, і яе можна адключыць у наладах.',
    'На Android перадача працягваецца, пакуль праграма працуе ў фонавым рэжыме ці экран выключаны. На iOS праграма па-ранейшаму мусіць заставацца на пярэднім плане.',
  ];
}
