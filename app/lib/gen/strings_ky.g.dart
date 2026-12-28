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
class TranslationsKy extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsKy({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ky,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ky>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsKy _root = this; // ignore: unused_field

  @override
  TranslationsKy $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKy(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ky safety = _Translations$safety$ky._(_root);
  @override
  late final _Translations$failures$ky failures = _Translations$failures$ky._(_root);
  @override
  late final _Translations$general$ky general = _Translations$general$ky._(_root);
  @override
  late final _Translations$receiveTab$ky receiveTab = _Translations$receiveTab$ky._(_root);
  @override
  late final _Translations$favoriteDevices$ky favoriteDevices = _Translations$favoriteDevices$ky._(_root);
  @override
  late final _Translations$sendTab$ky sendTab = _Translations$sendTab$ky._(_root);
  @override
  late final _Translations$settingsTab$ky settingsTab = _Translations$settingsTab$ky._(_root);
  @override
  late final _Translations$troubleshootPage$ky troubleshootPage = _Translations$troubleshootPage$ky._(_root);
  @override
  late final _Translations$networkInterfacesPage$ky networkInterfacesPage = _Translations$networkInterfacesPage$ky._(_root);
  @override
  late final _Translations$receiveHistoryPage$ky receiveHistoryPage = _Translations$receiveHistoryPage$ky._(_root);
  @override
  late final _Translations$apkPickerPage$ky apkPickerPage = _Translations$apkPickerPage$ky._(_root);
  @override
  late final _Translations$deviceDetailsPage$ky deviceDetailsPage = _Translations$deviceDetailsPage$ky._(_root);
  @override
  late final _Translations$verifyPage$ky verifyPage = _Translations$verifyPage$ky._(_root);
  @override
  late final _Translations$receivePage$ky receivePage = _Translations$receivePage$ky._(_root);
  @override
  late final _Translations$receiveOptionsPage$ky receiveOptionsPage = _Translations$receiveOptionsPage$ky._(_root);
  @override
  late final _Translations$sendPage$ky sendPage = _Translations$sendPage$ky._(_root);
  @override
  late final _Translations$progressPage$ky progressPage = _Translations$progressPage$ky._(_root);
  @override
  late final _Translations$webSharePage$ky webSharePage = _Translations$webSharePage$ky._(_root);
  @override
  late final _Translations$webReceivePage$ky webReceivePage = _Translations$webReceivePage$ky._(_root);
  @override
  late final _Translations$aboutPage$ky aboutPage = _Translations$aboutPage$ky._(_root);
  @override
  late final _Translations$donationPage$ky donationPage = _Translations$donationPage$ky._(_root);
  @override
  late final _Translations$diagnostics$ky diagnostics = _Translations$diagnostics$ky._(_root);
  @override
  late final _Translations$changelogPage$ky changelogPage = _Translations$changelogPage$ky._(_root);
  @override
  late final _Translations$whatsNewPage$ky whatsNewPage = _Translations$whatsNewPage$ky._(_root);
  @override
  late final _Translations$aliasGenerator$ky aliasGenerator = _Translations$aliasGenerator$ky._(_root);
  @override
  late final _Translations$dialogs$ky dialogs = _Translations$dialogs$ky._(_root);
  @override
  late final _Translations$sanitization$ky sanitization = _Translations$sanitization$ky._(_root);
  @override
  late final _Translations$tray$ky tray = _Translations$tray$ky._(_root);
  @override
  late final _Translations$web$ky web = _Translations$web$ky._(_root);
  @override
  late final _Translations$assetPicker$ky assetPicker = _Translations$assetPicker$ky._(_root);
}

// Path: safety
class _Translations$safety$ky extends Translations$safety$en {
  _Translations$safety$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Текшериле элек түзмөк';
  @override
  String get review => 'Кабыл алардан мурда булагын текшериңиз';
  @override
  String get manual => 'Файл башкаргычтан ачыңыз';
  @override
  String get manualHint => 'Kaze файлды сактады, бирок аны иштетпейт. Ачардан мурда атын жана булагын текшериңиз.';
}

// Path: failures
class _Translations$failures$ky extends Translations$failures$en {
  _Translations$failures$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Таржымал жаңырган жок. Кайра аракет кылыңыз.';
  @override
  String get deviceName => 'Түзмөктүн атын алуу мүмкүн болгон жок. Ат жазыңыз же жаңы ат түзүңүз.';
  @override
  String get setting => 'Жөндөө сакталган жок. Кайра аракет кылыңыз.';
  @override
  String get pinLimit => 'Кайра жөнөтөрдөн мурда алуучудан PIN кодун текшерип, кабыл алууну кайра иштетүүнү сураныңыз.';
  @override
  String get clipboardRead => 'Алмашуу буфери окулган жок. Кайра көчүрүп, дагы бир жолу аракет кылыңыз.';
  @override
  String get clipboardWrite => 'Алмашуу буфери жаңырган жок';
  @override
  String get clipboardWriteHint => 'Мазмун Kaze аркылуу алынды. Аны өткөрүүнүн чоо-жайынан көчүрсөңүз болот.';
  @override
  String get clipboardRevoked => 'Бул түзмөк үчүн буферди шайкештештирүү өчүк. Адаттагыдай жөнөтүү үчүн жаңы өткөрүүнү баштаңыз.';
  @override
  String get clipboardMissing => 'Көчүрүлгөн файлдардын бири жеткиликсиз. Аны кайра көчүрүңүз.';
  @override
  String get unreachable => 'Кабыл алуучу түзмөккө туташуу мүмкүн эмес';
  @override
  String get unreachableHint => 'Эки түзмөктү бир тармакка туташтырыңыз. Башка түзмөктөн Kaze колдонмосун ачып, кабыл алууну күйгүзүңүз.';
  @override
  String get address => 'Бул түзмөккө туташуу мүмкүн эмес';
  @override
  String get addressHint => 'Даректи жана портту текшерип, башка түзмөк кабыл алууга даяр экенин тактаңыз.';
  @override
  String get localAddress => 'Бул дарек ушул түзмөккө таандык';
  @override
  String get localAddressHint => 'Туташкыңыз келген түзмөктүн дарегин киргизиңиз.';
  @override
  String get identity => 'Түзмөк ырасталган жок';
  @override
  String get identityHint => 'Түзмөктүн маалыматын экинчи тарап менен салыштырып, түзмөктү кайра тандаңыз.';
  @override
  String get timeout => 'Туташуу убактысы бүттү';
  @override
  String get timeoutHint => 'Эки түзмөктүн байланышын текшерип, кайра аракет кылыңыз.';
  @override
  String get interrupted => 'Өткөрүү үзгүлтүккө учурады';
  @override
  String get interruptedHint => 'Кайсы файлдар келгенин текшериңиз. Байланыш калыбына келгенде жөнөтүүчү жетпей калган файлдарды кайра жөнөтө алат.';
  @override
  String get busy => 'Мурунку өткөрүү аяктап жатат';
  @override
  String get busyHint => 'Бир аздан кийин кайра аракет кылыңыз.';
  @override
  String get expired => 'Сурамдын мөөнөтү бүттү';
  @override
  String get expiredHint => 'Жөнөтүүчүдөн файлдарды кайра жөнөтүүнү сураныңыз.';
  @override
  String get checksum => 'Файл текшерүүдөн өткөн жок';
  @override
  String get checksumHint => 'Алынган дайындар баштапкы файлга дал келбейт. Кайра өткөрүңүз.';
  @override
  String get storage => 'Сактагычта орун жетишсиз';
  @override
  String get storageHint => 'Орун бошотуңуз же башка папканы тандаңыз. Жөнөтүүчүдөн жетпей калган файлдарды кайра жөнөтүүнү сураныңыз.';
  @override
  String get save => 'Файл сакталган жок';
  @override
  String get saveHint => 'Сактоо папкасын жана жазууга уруксатты текшерип, жөнөтүүчүдөн кайра аракет кылууну сураныңыз.';
  @override
  String get unreadable => 'Файлды окуу мүмкүн эмес';
  @override
  String get unreadableHint => 'Файл ордунда экенин текшерип, аны кайра тандаңыз.';
  @override
  String get send => 'Жөнөтүү аяктаган жок';
  @override
  String get sendHint => 'Тандалган файлдарды жана алуучунун түзмөгүн текшерип, кайра аракет кылыңыз.';
  @override
  String get receive => 'Кабыл алуу аяктаган жок';
  @override
  String get receiveHint => 'Сактоо папкасын жана тармакты текшерип, жөнөтүүчүдөн кайра аракет кылууну сураныңыз.';
  @override
  String get notSent => 'Жөнөтүлгөн жок';
  @override
  String get notReceived => 'Кабыл алынган жок';
  @override
  String get unconfirmed => 'Жеткирилгени ырасталган жок';
  @override
  String get unconfirmedHint => 'Кайра жөнөтөрдөн мурда файлдар алуучунун түзмөгүнө жеткенин текшериңиз.';
  @override
  String get startup => 'Kaze ишке кирген жок';
  @override
  String get startupHint => 'Kaze колдонмосун жаап, кайра ачыңыз.';
  @override
  String get receiver => 'Кабыл алуу башталган жок. Тармак менен порттун жөндөөлөрүн текшерип, кайра аракет кылыңыз.';
  @override
  String get folder => 'Папка ачылган жок. Папка ордунда экенин текшериңиз.';
  @override
  String get gallery => 'Сүрөттөр ачылган жок. Сакталган нерселерди галереядан көрүңүз.';
  @override
  String get destination => 'Бул папкага сактоого болбойт. Башка папканы тандаңыз.';
  @override
  String get copy => 'Буферге көчүрүлгөн жок. Кайра аракет кылыңыз.';
  @override
  String get openLink => 'Шилтеме ачылган жок. Даректи текшериңиз же браузерге көчүрүңүз.';
  @override
  String get logs => 'Туташуулардын таржымалы жүктөлгөн жок';
  @override
  String get refreshLogs => 'Жаңырган жок. Мурунку жазуулар көрсөтүлүүдө.';
  @override
  String get shareLink => 'Тармакты жана кабыл алуу күйүп турганын текшерип, кайра аракет кылыңыз.';
  @override
  String get share => 'Бөлүшүү ишке ашкан жок. Файлдарды же түзмөктү кайра тандаңыз.';
  @override
  String get favorite => 'Тандалмалар жаңырган жок. Кайра аракет кылыңыз.';
  @override
  String get nickname => 'Кошумча ат сакталган жок. Кайра аракет кылыңыз.';
  @override
  String get summary => 'Өткөрүү толук аяктаган жок';
}

// Path: general
class _Translations$general$ky extends Translations$general$en {
  _Translations$general$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Кабыл алуу';
  @override
  String get accepted => 'Кабыл алынды';
  @override
  String get add => 'Кошуу';
  @override
  String get advanced => 'Өркүндөтүлгөн';
  @override
  String get cancel => 'Жокко чыгаруу';
  @override
  String get close => 'Жабуу';
  @override
  String get confirm => 'Ырастоо';
  @override
  String get continueStr => 'Улантуу';
  @override
  String get copy => 'Көчүрүү';
  @override
  String get copiedToClipboard => 'Алмашуу буферине көчүрүлдү';
  @override
  String get decline => 'Баш тартуу';
  @override
  String get done => 'Даяр';
  @override
  String get delete => 'Өчүрүү';
  @override
  String get edit => 'Оңдоо';
  @override
  String get error => 'Ката';
  @override
  String get example => 'Мисал';
  @override
  String get files => 'Файлдар';
  @override
  String get finished => 'Аяктады';
  @override
  String get hide => 'Жашыруу';
  @override
  String get off => 'Өчүк';
  @override
  String get offline => 'Тармактан тышкары';
  @override
  String get on => 'Күйүк';
  @override
  String get online => 'Тармакта';
  @override
  String get open => 'Ачуу';
  @override
  String get queue => 'Кезек';
  @override
  String get quickSave => 'Тез сактоо';
  @override
  String get quickSaveFromFavorites => 'Тандалмалардан тез сактоо';
  @override
  String get renamed => 'Аты өзгөртүлдү';
  @override
  String get reset => 'Өзгөртүүлөрдү кайтаруу';
  @override
  String get restart => 'Кайра иштетүү';
  @override
  String get settings => 'Жөндөөлөр';
  @override
  String get skipped => 'Өткөрүлүп жиберилди';
  @override
  String get start => 'Баштоо';
  @override
  String get stop => 'Токтотуу';
  @override
  String get save => 'Сактоо';
  @override
  String get unchanged => 'Өзгөртүлгөн жок';
  @override
  String get unknown => 'Белгисиз';
  @override
  String get noItemInClipboard => 'Алмашуу буферинде элементтер жок.';
}

// Path: receiveTab
class _Translations$receiveTab$ky extends Translations$receiveTab$en {
  _Translations$receiveTab$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Кабыл алуу';
  @override
  late final _Translations$receiveTab$infoBox$ky infoBox = _Translations$receiveTab$infoBox$ky._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ky quickSave = _Translations$receiveTab$quickSave$ky._(_root);
  @override
  String get link => 'Шилтеме аркылуу кабыл алуу';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ky extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Тандалмалар';
  @override
  String get other => 'Башка түзмөктөр';
  @override
  String get missing => 'Табылган жок';
  @override
  String offlineGroup({required Object n}) => 'Жеткиликсиз тандалмалар (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} түзмөккө туташуу мүмкүн болгон жок';
  @override
  String get reconnect => 'Кайра туташуу';
  @override
  String get refresh => 'Жеткиликсиз тандалма түзмөктөрдү кайра издөө';
  @override
  String get remembered => 'Байланыш калыбына келгенде бул түзмөк кайра тандалат';
  @override
  String get connect => 'Туташуу';
  @override
  String get save => 'Тандалмаларга да кошуу';
  @override
  String get update => 'Жаңыртуу жана тандоо';
  @override
  String get removeFavorite => 'Тандалмалардан чыгаруу';
  @override
  String get ipRequired => 'IP-даректи киргизиңиз.';
  @override
  String get sticky => 'Кайра туташканда дарек өзгөрсө да, Kaze бул ошол эле түзмөк экенин текшерет.';
  @override
  String get fullAddress => 'IP-даректи толук киргизүү';
  @override
  String get shortAddress => 'Акыркы санды гана киргизүү';
  @override
  String get editAddress => 'Даректи өзгөртүү';
  @override
  String get saveAndSelect => 'Сактоо жана тандоо';
  @override
  String get check => 'Түзмөктү текшерүү';
  @override
  String get checkHint => 'Түзмөктү тандалмаларга кошуудан мурун анын атын жана дарегин текшериңиз.';
  @override
  String get updateHint => 'Бул түзмөк тандалмаларда бар. Даректи жаңыртканда түзмөктүн кошумча аты сакталат.';
}

// Path: sendTab
class _Translations$sendTab$ky extends Translations$sendTab$en {
  _Translations$sendTab$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Буларды кошууга орун жетишсиз. Түзмөктө орун бошотуп, кайра аракет кылыңыз.';
  @override
  String get readFailed => 'Тандалган нерселер окулган жок. Жеткиликтүү экенин текшерип, кайра тандаңыз.';
  @override
  String get mediaFailed => 'Сүрөттөр жыйнагы ачылган жок. Кайра аракет кылыңыз же файл тандаңыз.';
  @override
  late final _Translations$sendTab$mobile$ky mobile = _Translations$sendTab$mobile$ky._(_root);
  @override
  String get ready => 'Кабыл алууга даяр';
  @override
  String get startingReceiver => 'Кабыл алуу башталууда';
  @override
  String get replaceContent => 'Тандоону алмаштыруу';
  @override
  String get dropToReplace => 'Учурдагы тандоону алмаштыруу үчүн бул жерге таштаңыз';
  @override
  String get noDevices => 'Жакын жерде түзмөк жок';
  @override
  String get chooseDevice => 'Түзмөк тандоо';
  @override
  String get connectByIp => 'IP аркылуу туташуу';
  @override
  String get preparingShare => 'Бөлүшүлүүчү нерселер даярдалууда';
  @override
  String get connecting => 'Түзмөккө туташууда';
  @override
  String get scanning => 'Жакын жердеги түзмөктөр изделүүдө…';
  @override
  String get discoveryHint => 'Эки түзмөктөн тең Kaze колдонмосун ачып, аларды бир тармакка туташтырыңыз.';
  @override
  String sendTo({required Object device}) => 'Алуучу: ${device}';
  @override
  String get ipSuffix => 'Акыркы октет';
  @override
  String get dropHere => 'Файлдарды же папкаларды бул жерге таштаңыз';
  @override
  String get selectFiles => 'Файлдарды тандоо';
  @override
  String get receiveHere => 'Кийинки топтомду бул жерге алуу';
  @override
  String get currentBatch => 'Акыркы алынгандар';
  @override
  String get nextBatch => 'Кийинки топтом сакталуучу жер';
  @override
  String get restoreFolder => 'Демейки папканы колдонуу';
  @override
  String get invalidFolder => 'Кийинки өткөрүү үчүн бар папканы тандаңыз.';
  @override
  String get shareFailed => 'Бөлүшүлгөн айрым файлдар ачылган жок. Аларды Kaze колдонмосунан кайра тандаңыз.';
  @override
  String get pickerFailed => 'Тутумдун файл тандагычы ачылган жок. Файл башкаргычтан Kaze аркылуу бөлүшүп көрүңүз.';
  @override
  String get unreadableSelection => 'Айрым файлдар окулган жок. Аларды кайра тандаңыз.';
  @override
  String get cameraFailed => 'Сүрөткө тартуу мүмкүн болгон жок. Кайра аракет кылыңыз же альбомдон тандаңыз.';
  @override
  String get transfers => 'Өткөрүүлөр';
  @override
  String get chooseContent => 'Жөнөтүлө турган мазмунду тандаңыз';
  @override
  String get transfer => 'Өткөрүү';
  @override
  String get attribution => 'Kaze колдонмосу LocalSend негизинде түзүлгөн. Аны Cedarflake өз алдынча өнүктүрөт.';
  @override
  String get title => 'Жөнөтүү';
  @override
  late final _Translations$sendTab$selection$ky selection = _Translations$sendTab$selection$ky._(_root);
  @override
  late final _Translations$sendTab$picker$ky picker = _Translations$sendTab$picker$ky._(_root);
  @override
  String get shareIntentInfo => 'Файлдарды оңой тандоо үчүн мобилдик түзмөгүңүздүн "Бөлүшүү" функциясын колдонсоңуз болот.';
  @override
  String get nearbyDevices => 'Жакындагы түзмөктөр';
  @override
  String get thisDevice => 'Бул түзмөк';
  @override
  String get scan => 'Түзмөктөрдү издөө';
  @override
  String get manualSending => 'Кол менен жөнөтүү';
  @override
  String get sendMode => 'Жөнөтүү режими';
  @override
  late final _Translations$sendTab$sendModes$ky sendModes = _Translations$sendTab$sendModes$ky._(_root);
  @override
  String get sendModeHelp => 'Түшүндүрмө';
  @override
  String get help => 'Эки түзмөк тең бир тармакка туташканын текшериңиз.';
  @override
  String get placeItems => 'Бөлүшө турган элементтерди кошуңуз.';
}

// Path: settingsTab
class _Translations$settingsTab$ky extends Translations$settingsTab$en {
  _Translations$settingsTab$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Жөндөөлөр';
  @override
  late final _Translations$settingsTab$general$ky general = _Translations$settingsTab$general$ky._(_root);
  @override
  late final _Translations$settingsTab$receive$ky receive = _Translations$settingsTab$receive$ky._(_root);
  @override
  late final _Translations$settingsTab$send$ky send = _Translations$settingsTab$send$ky._(_root);
  @override
  late final _Translations$settingsTab$network$ky network = _Translations$settingsTab$network$ky._(_root);
  @override
  late final _Translations$settingsTab$other$ky other = _Translations$settingsTab$other$ky._(_root);
  @override
  String get advancedSettings => 'Өркүндөтүлгөн жөндөөлөр';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ky extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Көйгөйлөрдү чечүү';
  @override
  String get subTitle => 'Эки түзмөктөгү ушул жөндөөлөрдү салыштырыңыз.';
  @override
  String get solution => 'Чечим:';
  @override
  String get fixButton => 'Кирген туташууларга уруксат берүү';
  @override
  late final _Translations$troubleshootPage$firewall$ky firewall = _Translations$troubleshootPage$firewall$ky._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ky noDiscovery = _Translations$troubleshootPage$noDiscovery$ky._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ky noConnection = _Translations$troubleshootPage$noConnection$ky._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ky extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тармак интерфейстери';
  @override
  String get info =>
      'Kaze демейки боюнча бардык жеткиликтүү тармактарды колдонот. Колдонулбай турган тармактарды тандап, кабыл алууну кайра иштетиңиз.';
  @override
  String get preview => 'Алдын ала көрүү';
  @override
  String get whitelist => 'Ак тизме';
  @override
  String get blacklist => 'Кара тизме';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ky extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Жарым-жартылай аяктады';
  @override
  String get timedOut => 'Убактысы бүттү';
  @override
  String get declined => 'Четке кагылды';
  @override
  String get withdrawn => 'Артка чакырылды';
  @override
  String get canceled => 'Жокко чыгарылды';
  @override
  String get failed => 'Ишке ашкан жок';
  @override
  String get clipboardFile => 'Буфердеги файл';
  @override
  String get clipboardExpired => 'Буфердеги файлдын мөөнөтү бүттү';
  @override
  String get earlier => 'Мурунку жазуулар';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    n,
    other: '${n} нерсе',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    n,
    other: '${n} өткөрүү',
  );
  @override
  String get title => 'Тарых';
  @override
  String get openFolder => 'Папканы ачуу';
  @override
  String get deleteHistory => 'Тарыхты тазалоо';
  @override
  String get empty => 'Азырынча өткөрүү жок';
  @override
  String get hint => 'Жөнөтүлгөн жана алынган файлдар менен билдирүүлөр бул жерден көрүнөт.';
  @override
  String get disabledHint => 'Жаңы өткөрүүлөрдү жазып туруу үчүн жөндөөлөрдөн «Таржымалга сактоо» параметрин күйгүзүңүз.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ky entryActions = _Translations$receiveHistoryPage$entryActions$ky._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ky extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тиркемелер (APK)';
  @override
  String get excludeSystemApps => 'Системалык тиркемелерди көрсөтпөө';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Ишке киргизүүгө мүмкүн болбогон тиркемелерди көрсөтпөө';
  @override
  String get filters => 'Колдонмолорду чыпкалоо';
  @override
  String get noResults => 'Ылайыктуу колдонмо жок';
  @override
  String get loadFailed => 'Колдонмолор жүктөлгөн жок';
  @override
  String apps({required Object n}) => '${n} тиркеме';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ky extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Буферди шайкештештирүү';
  @override
  String get clipboardSyncHint =>
      'Эки түзмөктө тең күйүп турса, буферден жөнөтүлгөн мазмун башка түзмөктүн буферин алмаштырат. Файлдар Kaze колдонмосунда 24 саат сакталат.';
  @override
  String get clipboardNotSaved => 'Жөндөө сакталган жок. Шайкештештирүү өчүк.';
  @override
  String get clipboardRevokePending => 'Шайкештештирүү убактылуу өчүк. Kaze колдонмосун өчүрүп-күйгүзөрдөн мурда кайра сактап көрүңүз.';
  @override
  String get clipboardUnavailable => 'Ырасталган жана шифрленген туташуу керек.';
  @override
  String get title => 'Түзмөк жөнүндө маалымат';
  @override
  String get nickname => 'Кошумча ат';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Ушул түзмөктө гана көрүнөт. Түзмөктүн өз атын колдонуу үчүн бош калтырыңыз.';
  @override
  String get favorite => 'Тандалма';
  @override
  String get verify => 'Түзмөктүн аныктыгын текшерүү';
  @override
  String get verifyHint => 'Эки түзмөктө сүрөтчөлөр же санарип издер дал келерин текшериңиз.';
  @override
  late final _Translations$deviceDetailsPage$info$ky info = _Translations$deviceDetailsPage$info$ky._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ky channels = _Translations$deviceDetailsPage$channels$ky._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ky logs = _Translations$deviceDetailsPage$logs$ky._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ky extends Translations$verifyPage$en {
  _Translations$verifyPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Текшерүү';
  @override
  String get icons => 'Сөлөкөттөр';
  @override
  String get text => 'Текст';
  @override
  String get question => 'Бул экинчи түзмөктө да ушундай көрүнүп жатабы?';
}

// Path: receivePage
class _Translations$receivePage$ky extends Translations$receivePage$en {
  _Translations$receivePage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Кабыл алуу ырасталган жок. Кабыл алууну кайра иштетип, жөнөтүүчүдөн дагы аракет кылууну сураныңыз.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    n,
    one: 'сизге файл жөнөткүсү келет',
    other: 'сизге ${n} файл жөнөткүсү келет',
  );
  @override
  String get subTitleMessage => 'сизге билдирүү жөнөттү:';
  @override
  String get subTitleLink => 'сизге шилтеме жөнөттү:';
  @override
  String get canceled => 'Жөнөтүүчү сурамды жокко чыгарды.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ky extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Кабыл алынбайт';
  @override
  String selected({required Object total, required Object selected}) => '${total} ичинен ${selected} тандалды';
  @override
  String get title => 'Кабыл алуу параметрлери';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Колдонмо папкасы';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Папкалар бар болгондуктан автоматтык түрдө өчүрүлдү.';
}

// Path: sendPage
class _Translations$sendPage$ky extends Translations$sendPage$en {
  _Translations$sendPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Текшерүү суммасын эсептөө (${curr} / ${n})';
  @override
  String get waiting => 'Алуучу күтүлүүдө';
  @override
  String get rejected => 'Кабыл алуучу сурамды четке какты.';
  @override
  String get tooManyAttempts => 'PIN кодду киргизүү аракеттери өтө көп';
  @override
  String get busy => 'Кабыл алуучу башка сурамды аткарып жатат.';
}

// Path: progressPage
class _Translations$progressPage$ky extends Translations$progressPage$en {
  _Translations$progressPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Алынган файлдар';
  @override
  String get sent => 'Жөнөтүлгөн файлдар';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    n,
    other: '${n} файл',
  );
  @override
  String get retry => 'Кайра аракет кылуу';
  @override
  String get titleSending => 'Файлдар жөнөтүлүүдө';
  @override
  String get titleReceiving => 'Файлдар кабыл алынууда';
  @override
  String get savedToGallery => 'Сүрөттөргө сакталды';
  @override
  late final _Translations$progressPage$total$ky total = _Translations$progressPage$total$ky._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ky remainingTime = _Translations$progressPage$remainingTime$ky._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ky extends Translations$webSharePage$en {
  _Translations$webSharePage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шилтеме аркылуу бөлүшүү';
  @override
  String get loading => 'Жүктөп алуу шилтемеси даярдалууда';
  @override
  String get stopping => 'Шилтеме аркылуу бөлүшүү токтотулууда';
  @override
  String get error => 'Жүктөп алуу шилтемеси даярдалган жок';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    n,
    one: 'Бул шилтемени браузерде ачыңыз',
    other: 'Шилтемелердин бирин браузерде ачыңыз',
  );
  @override
  String get requests => 'Сурамдар';
  @override
  String get noRequests => 'Сурамдар азырынча жок.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Сурамдарды автоматтык түрдө кабыл алуу';
  @override
  String get requirePin => 'PIN-код талап кылуу';
  @override
  String pinHint({required Object pin}) => 'PIN-код: "${pin}"';
  @override
  String get encryptionHint => 'Kaze өзү кол койгон сертификатты колдонот. Браузер аны ырастоону сурашы мүмкүн.';
  @override
  String pendingRequests({required Object n}) => 'Күтүлүп жаткан сурамдар: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ky extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шилтеме аркылуу кабыл алуу';
}

// Path: aboutPage
class _Translations$aboutPage$ky extends Translations$aboutPage$en {
  _Translations$aboutPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze жөнүндө';
  @override
  List<String> get description => [
    'Kaze менен бир жергиликтүү тармактагы түзмөктөргө файлдарды, папкаларды жана текстти жөнөтүңүз. Аккаунт же интернет байланышы талап кылынбайт.',
  ];
  @override
  String get author => 'Автор';
  @override
  String get contributors => 'Салым кошкондор';
  @override
  String get packagers => 'Пакеттөөчүлөр';
  @override
  String get translators => 'Котормочулар';
  @override
  String get licenses => 'Ачык коддун лицензиялары';
  @override
  String get diagnostics => 'Диагностика';
  @override
  String get project => 'GitHub платформасындагы Kaze';
  @override
  String get credits => 'LocalSend катышуучуларына ыраазычылык';
}

// Path: donationPage
class _Translations$donationPage$ky extends Translations$donationPage$en {
  _Translations$donationPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Кайрымдуулук кылуу';
  @override
  String get info =>
      'LocalSend — бул жарнамасыз, акысыз жана ачык булактуу тиркеме. Эгер сизге жакса, ыктыярдуу тартуу менен анын өнүгүшүн колдой аласыз.';
  @override
  String donate({required Object amount}) => '${amount} тартуулоо';
  @override
  String get thanks => 'Чоң рахмат!';
  @override
  String get restore => 'Сатып алууну калыбына келтирүү';
}

// Path: diagnostics
class _Translations$diagnostics$ky extends Translations$diagnostics$en {
  _Translations$diagnostics$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Мүчүлүштүктөрдү оңдоо режими';
  @override
  String get portableMode => 'Көчмө режим';
  @override
  String get executable => 'Аткарылуучу файлдын жолу';
  @override
  String get workingDirectory => 'Иш папкасы';
  @override
  String get settingsPath => 'Жөндөөлөр файлы';
  @override
  String get arguments => 'Ишке киргизүү аргументтери';
  @override
  String get discovery => 'Түзмөктөрдү издөө';
  @override
  String get httpLogs => 'HTTP журналдары';
  @override
  String get copyLogs => 'Бардык журналдарды көчүрүү';
  @override
  String get clearLogs => 'Журналдарды тазалоо';
  @override
  String get clearSettings => 'Жөндөөлөрдү тазалоо';
  @override
  String get clearWarning => 'Жөндөөлөр, тандалмалар, таржымал жана түзмөктүн аныктагычы өчөт. Андан кийин Kaze колдонмосун кайра иштетиңиз.';
  @override
  String get resetIdentity => 'Түзмөктүн аныктагычын жаңылоо';
  @override
  String get resetWarning => 'Kaze бул түзмөк үчүн жаңы аныктагыч түзөт. Башка түзмөктөр аны кайра ырасташы керек.';
  @override
  String get fingerprint => 'Сертификаттын санарип изи (SHA-256)';
  @override
  String get certificate => 'Сертификат';
  @override
  String get publicKey => 'Ачык ачкыч';
}

// Path: changelogPage
class _Translations$changelogPage$ky extends Translations$changelogPage$en {
  _Translations$changelogPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Өзгөртүүлөр таржымалы жүктөлгөн жок.';
  @override
  String get translation => 'Котормо';
  @override
  String get mobile => 'Мобилдик';
  @override
  String get desktop => 'Компьютер';
  @override
  String get breaking => 'Шайкештикти бузган өзгөртүү';
  @override
  String get other => 'Башка өзгөртүүлөр';
  @override
  String get fixes => 'Оңдолгон каталар';
  @override
  String get performance => 'Өндүрүмдүүлүк';
  @override
  String get security => 'Коопсуздук';
  @override
  String get features => 'Жаңы мүмкүнчүлүктөр';
  @override
  String get title => 'Өзгөрүүлөр тарыхы';
  @override
  String get preview => 'Kaze сынамык нускасы';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Кийинки топтомду кабыл алуу үчүн Файл жетектегичтен папка тандаңыз.',
      'Android колдонмосунан бөлүшүңүз же Kaze колдонмосунан файлдарды тандап, бир нече түзмөккө дароо жөнөтүңүз.',
      'Булак менен сакталуучу жер колдосо, Kaze файлдын баштапкы өзгөртүлгөн убактысын сактайт.',
    ],
    '0.1.0-beta.1': [
      'Сүйүктүү түзмөктөр офлайн болгондо да көрүнөт. Файлдар тандалган түзмөктөрдүн ичинен онлайн болгондоруна гана жөнөтүлөт.',
      'IP дарек аркылуу туташканда түзмөктү текшерип, сүйүктүүлөргө кошуу үчүн жылдызчаны тандаңыз.',
      'Телефондо же планшетте алуучунун жанындагы жебени басып, түзмөктү алмаштырыңыз. Тандалган файлдар өзгөрбөйт.',
      'Бөлүшүлгөн файлдардын айрымдары ачылбаса, Kaze сизге кабарлайт. Калгандары жөнөтүүгө даяр бойдон калат.',
    ],
    '0.1.0-alpha.8': [
      'Телефондо тармак маалыматын көрүү же кабыл алууну күйгүзүп-өчүрүү үчүн жогору жактагы түзмөк сүрөтчөсүн басыңыз.',
      'Эки түзмөктөн тең башка түзмөктүн чоо-жайын ачып, буферди шайкештештирүүнү күйгүзүңүз. Текстти же колдоого алынган файлдарды буферден жөнөтүп, башка түзмөккө чаптаңыз. Жөн гана көчүргөндө эч нерсе жөнөтүлбөйт.',
      'Windows тутумунда кабыл алуу менюсунан кийинки топтомдун папкасын көрүңүз же тандоону жокко чыгарыңыз. Демейки папка өзгөрбөйт.',
      'Өткөрүү жокко чыгарылса же жарым-жартылай бүтсө да, таржымалдан кайсы файлдар жеткенин көрө аласыз.',
      'Өткөрүү ишке ашпай калса, Kaze себебин жана эмне кылса болорун көрсөтөт.',
      'Терминалдан файл, папка жана текст жөнөтүү үчүн Windows, macOS же Linux тутумуна ылайык өзүнчө Kaze CLI куралын жүктөп алыңыз.',
    ],
    '0.1.0-alpha.7': [
      'Бир панелдүү планшетте файлдарды жана медианы түзмөктөр тизмесинин үстүнөн тандаңыз. Жакынкы түзмөктөр тармакка кошулганда төмөндө көрүнөт.',
      'Эки панелдүү көрүнүштө түзмөктү тандоо үчүн анын сабын басыңыз. Жылдызча тандалмаларды башкарат, маалымат баскычы чоо-жайын ачат.',
      'Эки панелдүү планшетте түзмөк тандай электе «Жөнөтүү» баскычын басыңыз. Бир же бир нече алуучуну тандаңыз же сомдомону сактоо үчүн панелди жабыңыз.',
      'Планшетти бурганда, тандалмалар ачык болсо да, файлдар менен алуучулардын тандоосу сакталат.',
    ],
    '0.1.0-alpha.6': [
      'Компьютерде «Жөнөтүү» баскычын басып, бир же бир нече түзмөк тандаңыз. Түзмөк тандалган болсо, өткөрүү дароо башталат. Kaze тандоону кийинки жолу да эстеп калат.',
      'Компьютерде түзмөктүн сабын басып тандаңыз. Жылдызча менен маалымат баскычы тандоого таасир этпейт.',
      'Түзмөктүн чоо-жайы, таржымал жана жөндөөлөр бирдей өтмөктөрдү колдонот жана кыймылды азайтуу жөндөөсүн эске алат.',
      'Ар бир файлдын өткөрүлүшүн байкаңыз. Натыйжаларды жапканда жөнөтүлбөгөн тандоо калат.',
      'Файлдарын көрүү үчүн таржымалдан өткөрүүнү ачыңыз. Топтом номери жок эски жазуулар өзүнчө көрүнөт.',
      'Android тутумунда келген файлдарды Жүктөлгөндөр папкасына сактаңыз. Мүмкүн болсо, галереядан бөлүшүлгөн сүрөттөрдүн өзгөртүлгөн убактысы сакталат.',
      'Шилтемеден тандалган файлдарды же топтомду толугу менен ZIP түрүндө жүктөп алыңыз.',
      'Жаңыртуунун көлөмүн азайтуу үчүн Android түзмөгүңүзгө ылайык APK файлын тандаңыз.',
    ],
    '0.1.0-alpha.5': [
      'Компьютер менен телефондон чаар тыйын чычкандын сүрөтчөсүн издеңиз.',
      'Жарык жана караңгы темада күрөң түстөрдү байкап көрүңүз. Жөндөөлөр → Түс бөлүмүнөн Kaze тандаңыз.',
      'Android темалык сүрөтчөлөрүндө, ыкчам жөндөөлөрдө жана өткөрүү эскертмелеринде тыйын чычкан көрүнөт.',
      'macOS тутумунда натыйжаны жапканда же жаңы өткөрүүнү баштаганда эски натыйжа Dock сүрөтчөсүнөн өчөт.',
    ],
    '0.1.0-alpha.4': [
      'Телефон туурасынан турганда файлдар менен түзмөктөр жанаша көрүнөт. Тизмени жылдырганда жөнөтүү баскычы ордунда калат.',
      'Планшетти бурсаңыз же бөлүнгөн терезенин көлөмүн өзгөртсөңүз да тандоо сакталат. Кең терезеде эки панель көрүнөт.',
      'Android аркылуу бөлүшүлгөн сүрөттөрдү карап жатканда кичирейтилген сүрөттөр фондо жүктөлөт.',
      'Бөлүшүү панелин жапканда башка түзмөк же бош Kaze экраны көз ирмемге көрүнүп кетпейт.',
      'Келген файлдардын узун аттары бир сапта көрсөтүлөт.',
    ],
    '0.1.0-alpha.3': [
      'Өткөрүүнү ошол эле экранда байкап, түзмөк сабынан сактоо папкасын ачыңыз.',
      'Келген файлдарды, билдирүүлөрдү жана шилтемелерди ошол эле экранда карап, мурунку тандоого кайтыңыз.',
      'Android колдонмосунан бөлүшкөндө ал колдонмо Kaze панелинин артында көрүнүп турат.',
      'Файл жетектегичтеги «Жөнөтүү» менюсунан Kaze колдонмосун табыңыз.',
    ],
    '0.1.0-alpha.2': [
      'Терезенин көлөмүн өзгөртүңүз, чоңойтуңуз же кайра калыбына келтириңиз. Түзмөктөр менен тандалган файлдар жанаша калат.',
      'Kaze акыркы кадимки өлчөмүндө ачылышы үчүн жөндөөлөрдөн терезенин өлчөмүн жана ордун эстеп калууну күйгүзүңүз.',
    ],
    '0.1.0-alpha.1': [
      'Компьютерден файл жөнөтүңүз же кийинки топтом үчүн папка тандаңыз.',
      'Телефондогу колдонмодон бөлүшүңүз, тандоону карап чыгып, бир же бир нече түзмөк тандаңыз.',
      'Булак менен сакталуучу жер колдосо, файлдын баштапкы өзгөртүлгөн убактысы сакталат.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ky extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} нускасындагы жаңылыктар';
  @override
  late final _Translations$whatsNewPage$changes$ky changes = _Translations$whatsNewPage$changes$ky._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ky extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Татынакай',
    'Кооз',
    'Чоң',
    'Жаркын',
    'Таза',
    'Зээндүү',
    'Укмуш',
    'Сүйкүмдүү',
    'Айлакер',
    'Чечкиндүү',
    'Энергиялуу',
    'Натыйжалуу',
    'Кереметтүү',
    'Тез',
    'Жакшы',
    'Жаңы',
    'Сонун',
    'Ажайып',
    'Улуу',
    'Көрктүү',
    'Ысык',
    'Боорукер',
    'Жагымдуу',
    'Сырдуу',
    'Тыканаак',
    'Ылайыктуу',
    'Сабырдуу',
    'Сулуу',
    'Кубаттуу',
    'Бай',
    'Жашыруун',
    'Зерек',
    'Бекем',
    'Өзгөчө',
    'Стратегиялык',
    'Күчтүү',
    'Тыкан',
    'Даанышман',
  ];
  @override
  List<String> get fruits => [
    'Алма',
    'Авокадо',
    'Банан',
    'Кара бүлдүркөн',
    'Черника',
    'Брокколи',
    'Сабиз',
    'Алча',
    'Кокос',
    'Жүзүм',
    'Лимон',
    'Салат жалбырагы',
    'Манго',
    'Ковун',
    'Козу карын',
    'Пияз',
    'Апельсин',
    'Папайя',
    'Шабдалы',
    'Алмурут',
    'Ананас',
    'Картөшкө',
    'Ашкабак',
    'Малина',
    'Кулпунай',
    'Помидор',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$ky extends Translations$dialogs$en {
  _Translations$dialogs$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ky addFile = _Translations$dialogs$addFile$ky._(_root);
  @override
  late final _Translations$dialogs$openFile$ky openFile = _Translations$dialogs$openFile$ky._(_root);
  @override
  late final _Translations$dialogs$addressInput$ky addressInput = _Translations$dialogs$addressInput$ky._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ky cancelSession = _Translations$dialogs$cancelSession$ky._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ky cannotOpenFile = _Translations$dialogs$cannotOpenFile$ky._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ky encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ky._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ky errorDialog = _Translations$dialogs$errorDialog$ky._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ky favoriteDialog = _Translations$dialogs$favoriteDialog$ky._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ky favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ky._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ky favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ky._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ky fileInfo = _Translations$dialogs$fileInfo$ky._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ky fileNameInput = _Translations$dialogs$fileNameInput$ky._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ky historyClearDialog = _Translations$dialogs$historyClearDialog$ky._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ky localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ky._(_root);
  @override
  late final _Translations$dialogs$messageInput$ky messageInput = _Translations$dialogs$messageInput$ky._(_root);
  @override
  late final _Translations$dialogs$noFiles$ky noFiles = _Translations$dialogs$noFiles$ky._(_root);
  @override
  late final _Translations$dialogs$noPermission$ky noPermission = _Translations$dialogs$noPermission$ky._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ky notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ky._(_root);
  @override
  late final _Translations$dialogs$qr$ky qr = _Translations$dialogs$qr$ky._(_root);
  @override
  late final _Translations$dialogs$quickActions$ky quickActions = _Translations$dialogs$quickActions$ky._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ky quickSaveNotice = _Translations$dialogs$quickSaveNotice$ky._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ky quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ky._(_root);
  @override
  late final _Translations$dialogs$pin$ky pin = _Translations$dialogs$pin$ky._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ky sendModeHelp = _Translations$dialogs$sendModeHelp$ky._(_root);
  @override
  late final _Translations$dialogs$zoom$ky zoom = _Translations$dialogs$zoom$ky._(_root);
}

// Path: sanitization
class _Translations$sanitization$ky extends Translations$sanitization$en {
  _Translations$sanitization$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Файлдын аты бош болбошу керек';
  @override
  String get invalid => 'Файлдын атында жараксыз белгилер бар';
}

// Path: tray
class _Translations$tray$ky extends Translations$tray$en {
  _Translations$tray$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze колдонмосунан чыгуу';
  @override
  String get closeWindows => 'Чыгуу';
}

// Path: web
class _Translations$web$ky extends Translations$web$en {
  _Translations$web$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN-кодду киргизиңиз';
  @override
  String get invalidPin => 'Туура эмес PIN-код';
  @override
  String get tooManyAttempts => 'Аракеттердин саны өтө көп';
  @override
  String get rejected => 'Четке кагылды';
  @override
  String get files => 'Файлдар';
  @override
  String get fileName => 'Файлдын аты';
  @override
  String get size => 'Көлөмү';
}

// Path: assetPicker
class _Translations$assetPicker$ky extends Translations$assetPicker$en {
  _Translations$assetPicker$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Ырастоо';
  @override
  String get cancel => 'Жокко чыгаруу';
  @override
  String get edit => 'Оңдоо';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Жүктөө оңунан чыкпады';
  @override
  String get original => 'Түпнуска';
  @override
  String get preview => 'Алдын ала көрүү';
  @override
  String get select => 'Тандоо';
  @override
  String get emptyList => 'Тизме бош';
  @override
  String get unSupportedAssetType => 'Колдоого алынбаган файл түрү.';
  @override
  String get unableToAccessAll => 'Түзмөктөгү бардык файлларга кирүүгө мүмкүн болбоду';
  @override
  String get viewingLimitedAssetsTip => 'Тиркеме өзү кире алган файлдарды жана альбомдорду гана көрө алат.';
  @override
  String get changeAccessibleLimitedAssets => 'Жеткиликтүү файлдарды жаңыртуу үчүн басыңыз';
  @override
  String get accessAllTip =>
      'Тиркеме түзмөктөгү кээ бир файлларга гана кире алат. Системалык жөндөөлөргө өтүп, тиркемеге бардык медиафайлдарга кирүүгө уруксат бериңиз.';
  @override
  String get goToSystemSettings => 'Системалык жөндөөлөргө өтүү';
  @override
  String get accessLimitedAssets => 'Чектелген мүмкүнчүлүк менен улантуу';
  @override
  String get accessiblePathName => 'Жеткиликтүү файлдар';
  @override
  String get sTypeAudioLabel => 'Аудио';
  @override
  String get sTypeImageLabel => 'Сүрөт';
  @override
  String get sTypeVideoLabel => 'Видео';
  @override
  String get sTypeOtherLabel => 'Башка медиа';
  @override
  String get sActionPlayHint => 'ойнотуу';
  @override
  String get sActionPreviewHint => 'алдын ала көрүү';
  @override
  String get sActionSelectHint => 'тандоо';
  @override
  String get sActionSwitchPathLabel => 'жолду өзгөртүү';
  @override
  String get sActionUseCameraHint => 'камераны колдонуу';
  @override
  String get sNameDurationLabel => 'узактыгы';
  @override
  String get sUnitAssetCountLabel => 'саны';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ky extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Түзмөктүн аты:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ky extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Ар дайым сура';
  @override
  String get favorites => 'Тандалмалар гана';
  @override
  String get on => 'Бардык түзмөктөр';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ky extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Мазмун тандоо';
  @override
  String get contentHint => 'Файл, папка, сүрөт же текст';
  @override
  String get receiverOff => 'Кабыл алуу өчүк';
  @override
  String get stoppingReceiver => 'Кабыл алуу токтотулууда';
  @override
  String get receiverInUse => 'Өткөрүү жана бөлүшүү бүткөндө бул жөндөөнү өзгөртө аласыз.';
  @override
  String get receiverChanged => 'Кабыл алуу абалы өзгөрдү. Текшерип, кайра аракет кылыңыз.';
  @override
  String get receiverStopFailed => 'Кабыл алуу токтогону ырасталган жок.';
  @override
  String selected({required Object n}) => '${n} нерсе тандалды';
  @override
  String get clear => 'Тазалоо';
  @override
  String get cleared => 'Тандоо тазаланды';
  @override
  String get undo => 'Артка кайтаруу';
  @override
  String get newDevice => 'Түзмөк кошуу';
  @override
  String get to => 'Алуучу';
  @override
  String several({required Object n}) => '${n} түзмөккө жөнөтүү';
  @override
  String get link => 'Шилтеме';
  @override
  String get browse => 'Файлдарды карап чыгуу';
  @override
  String get browseHint => 'Тутумдун файл тандагычынан бир нече файл тандаңыз';
  @override
  String get folder => 'Папка тандоо';
  @override
  String get folderHint => 'Ички папкалардагы файлдарды да кошуу';
  @override
  String get emptyFolder => 'Бул папкада жөнөтө турган файл жок.';
  @override
  String get receive => 'Файлдар кабыл алынсынбы?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ky extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Жөнөтүүгө даяр';
  @override
  String get empty => 'Эч нерсе тандала элек';
  @override
  String pasteHint({required Object shortcut}) => 'Файл, сүрөт же текст чаптоо үчүн ${shortcut} басыңыз';
  @override
  String get remove => 'Тандоодон чыгаруу';
  @override
  String get clear => 'Тандоону тазалоо';
  @override
  String get title => 'Тандоо';
  @override
  String files({required Object files}) => '${files} тандалды';
  @override
  String size({required Object size}) => 'Көлөмү: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ky extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камера';
  @override
  String get albums => 'Альбомдор';
  @override
  String get images => 'Сүрөттөр';
  @override
  String get audio => 'Аудио';
  @override
  String get videos => 'Видеолор';
  @override
  String get otherFiles => 'Башка файлдар';
  @override
  String get file => 'Файл';
  @override
  String get folder => 'Папка';
  @override
  String get media => 'Медиа';
  @override
  String get text => 'Текст';
  @override
  String get app => 'Тиркеме';
  @override
  String get clipboard => 'Буфер';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ky extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Бир кабыл алуучу';
  @override
  String get multiple => 'Бир нече кабыл алуучу';
  @override
  String get link => 'Шилтеме аркылуу бөлүшүү';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ky extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Жалпы';
  @override
  String get brightness => 'Тема';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ky brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ky._(
    _root,
  );
  @override
  String get color => 'Түс';
  @override
  late final _Translations$settingsTab$general$colorOptions$ky colorOptions = _Translations$settingsTab$general$colorOptions$ky._(_root);
  @override
  String get language => 'Тил';
  @override
  late final _Translations$settingsTab$general$languageOptions$ky languageOptions = _Translations$settingsTab$general$languageOptions$ky._(_root);
  @override
  String get saveWindowPlacement => 'Чыккандан кийин терезенин ордун сактоо';
  @override
  String get saveWindowPlacementWindows => 'Терезенин өлчөмүн жана ордун эстеп калуу';
  @override
  String get alwaysOnTop => 'Бардык терезелердин үстүндө';
  @override
  String get alwaysOnTopUnavailable => 'Wayland\'де колдоого алынбайт';
  @override
  String get minimizeToTray => 'Жапканда трейге/меню тилкесине жашыруу';
  @override
  String get launchAtStartup => 'Автоматтык ишке киргизүү';
  @override
  String get launchMinimized => 'Автоматтык ишке киргизүү: жашыруун баштоо';
  @override
  String get showInContextMenu => 'Файл жетектегичтин менюларында Kaze көрсөтүлсүн';
  @override
  String get contextMenuHint =>
      'Файлдарды оң баскыч менен басып, «Жөнөтүү» → Kaze тандаңыз. Папкага файл алуу үчүн андагы бош жерди оң баскыч менен басыңыз.';
  @override
  String get softwareRendering => 'Программалык рендеринг';
  @override
  String get softwareRenderingDescription =>
      'Терезе бош бойдон калса, катачылык менен көрсөтүлсө же ишке киргизүүдө жабылып калса колдонуңуз. Кайра иштеткенден кийин күчүнө кирет.';
  @override
  String get animations => 'Анимациялар';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ky extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Кабыл алуу';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Автоматтык аяктоо';
  @override
  String get destination => 'Сактала турган папка';
  @override
  String get downloads => 'Жүктөлгөндөр';
  @override
  String get saveToGallery => 'Медиафайлдарды галереяга сактоо';
  @override
  String get saveToHistory => 'Тарыхка сактоо';
  @override
  String get verifyChecksums => 'Файлдарды кабыл алууда текшерүү суммаларын текшерүү';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ky extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Жөнөтүү';
  @override
  String get shareViaLinkAutoAccept => '"Шилтеме аркылуу бөлүшүү" режиминде сурамдарды автоматтык түрдө кабыл алуу';
  @override
  String get createChecksums => 'Файлдарды жөнөтүүдө текшерүү суммаларын түзүү';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ky extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тармак';
  @override
  String get needRestart => 'Өзгөртүүлөрдү колдонуу үчүн кабыл алууну кайра иштетиңиз';
  @override
  String get server => 'Файл кабыл алуу';
  @override
  String get alias => 'Түзмөктүн аты';
  @override
  String get deviceType => 'Түзмөктүн түрү';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ky deviceTypes = _Translations$settingsTab$network$deviceTypes$ky._(_root);
  @override
  String get deviceModel => 'Түзмөктүн модели';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Тармак';
  @override
  late final _Translations$settingsTab$network$networkOptions$ky networkOptions = _Translations$settingsTab$network$networkOptions$ky._(_root);
  @override
  String get discoveryTimeout => 'Издөө убактысы (мс)';
  @override
  String get invalidTimeout => 'Миллисекунд менен оң бүтүн сан киргизиңиз.';
  @override
  String get useSystemName => 'Системалык аталышты колдонуу';
  @override
  String get generateRandomAlias => 'Түзмөккө ат түзүү';
  @override
  String portWarning({required Object defaultPort}) =>
      'Башка порт колдонулуп жаткандыктан, башка түзмөктөр сизди таппай калышы мүмкүн. (демейки: ${defaultPort})';
  @override
  String get encryption => 'Шифрлөө';
  @override
  String get multicastGroup => 'Мультикаст дареги';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Башка мультикаст дареги колдонулуп жаткандыктан, башка түзмөктөр сизди таппай калышы мүмкүн. (демейки: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ky extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Башка';
  @override
  String get support => 'LocalSend долбоорун колдоо';
  @override
  String get donate => 'Кайрымдуулук кылуу';
  @override
  String get privacyPolicy => 'Купуялуулук саясаты';
  @override
  String get termsOfUse => 'Колдонуу шарттары';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ky extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Аракет аягына чыккан жок. Уруксаттарды же брандмауэрдин жөндөөлөрүн текшериңиз.';
  @override
  String confirm({required Object port}) =>
      'Бул эрежелер бардык тармак профилдеринде ${port} портуна келген TCP жана UDP туташууларына уруксат берет. Windows администратордун уруксатын сурайт.';
  @override
  String get preview => 'Брандмауэр буйруктарын көрүү';
  @override
  String get symptom => 'Жөнөтө алам, бирок кабыл ала албайм';
  @override
  String solution({required Object port}) =>
      'Брандмауэр Kaze колдонмосуна ${port} порту аркылуу TCP жана UDP туташууларын кабыл алууга уруксат бергенин текшериңиз.';
  @override
  String get openFirewall => 'Брандмауэрдин жөндөөлөрүн ачуу';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ky extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Түзмөк табылган жок';
  @override
  String get solution =>
      'Түзмөктөрдү бир жергиликтүү тармакка туташтырыңыз. Портту, көп дарекке таратуу дарегин жана шифрлөө жөндөөлөрүн салыштырыңыз. Түзмөктөр тизмесинен IP дареги аркылуу да туташсаңыз болот.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ky extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Эки түзмөк тең туташа албай жатат';
  @override
  String get solution =>
      'Эки түзмөктө тең кабыл алуу күйүп турганын текшериңиз. Айрым конок тармактары түзмөктөрдү бири-биринен бөлүп коёт. Түзмөктөр байланышкан башка тармакты сынаңыз.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ky extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Файлды ачуу';
  @override
  String get showInFolder => 'Папкада көрсөтүү';
  @override
  String get info => 'Маалымат';
  @override
  String get deleteFromHistory => 'Тарыхтан өчүрүү';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ky extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Түзмөктүн аты';
  @override
  String get version => 'Версия';
  @override
  String protocol({required Object version}) => 'Протокол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ky extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Туташуу чоо-жайы';
  @override
  String get copy => 'Дарек менен портту көчүрүү';
  @override
  String get encrypted => 'Шифрленген туташуу';
  @override
  String get unencrypted => 'Шифрленбеген туташуу';
  @override
  String get mixed => 'Айрым даректерде шифрлөө жок';
  @override
  String get unavailable => 'Жергиликтүү дарек жок';
  @override
  String get you => 'Сиз';
  @override
  String get outgoing => 'Ушул түзмөктөн';
  @override
  String get incoming => 'Башка түзмөктөн';
  @override
  String get unreachable => 'Бир да дарекке туташуу мүмкүн болгон жок';
  @override
  String get works => 'Иштейт';
  @override
  String get notTested => 'Текшерилген эмес';
  @override
  String get failed => 'Ката';
  @override
  String get notSeen => 'Байкалган эмес';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ky extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Туташуулардын таржымалы';
  @override
  String get empty => 'Азырынча туташуулар каттала элек.';
  @override
  String get refresh => 'Таржымалды жаңыртуу';
  @override
  String get copy => 'Туташуулардын таржымалын көчүрүү';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) аркылуу байланышты';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) аркылуу байланышуу мүмкүн болгон жок: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Бизге ${protocol} (${host}) аркылуу байланышты';
  @override
  String multicastInbound({required Object host}) => 'Жарыя кабыл алынды (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ky extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ky title = _Translations$progressPage$total$title$ky._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Файлдар: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Көлөмү: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Тездиги: ${speed}/с';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ky extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    m,
    other: '${m}мүн',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ky'))(
    h,
    other: '${h}саат',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ky extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ky v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ky._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ky extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тандоого кошуу';
  @override
  String get content => 'Эмнени кошууну каалайсыз?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ky extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлды ачуу';
  @override
  String get content => 'Кабыл алынган файлды ачууну каалайсызбы?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ky extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Түзмөккө туташуу';
  @override
  String get hashtag => 'Хэштег';
  @override
  String get ip => 'IP-дарек';
  @override
  String get recentlyUsed => 'Акыркы колдонулгандар: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ky extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Өткөрүү токтотулсунбу?';
  @override
  String get content => 'Толук өткөрүлбөгөн файлдарды кайра жөнөтүүгө туура келет.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ky extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлды ачууга мүмкүн болбоду';
  @override
  String content({required Object file}) => '«${file}» башка жерге жылдырылганын, аты өзгөргөнүн же өчүрүлгөнүн текшериңиз.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ky extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шифрлөө өчүрүлгөн';
  @override
  String get content => 'Шифрлөө өчүк болгондо өткөрүү шифрленбеген HTTP аркылуу аткарылат.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ky extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ky extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тандалмалар';
  @override
  String get noFavorites => 'Азырынча тандалма түзмөктөр жок.';
  @override
  String get addFavorite => 'Кошуу';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ky extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тандалмалардан чыгаруу';
  @override
  String content({required Object name}) => '«${name}» түзмөгүн тандалмалардан чыгарасызбы?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ky extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Түзмөк тандалмаларда бар. Маалыматты жаңыртуу үчүн сактаңыз.';
  @override
  String get titleAdd => 'Тандалмаларга кошуу';
  @override
  String get titleEdit => 'Тандалма түзмөктү өзгөртүү';
  @override
  String get name => 'Түзмөктүн аты';
  @override
  String get auto => '(автоматтык)';
  @override
  String get ip => 'IP-дарек';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => '1ден 65535ке чейинки бүтүн санды киргизиңиз.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ky extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файл жөнүндө маалымат';
  @override
  String get fileName => 'Файлдын аты:';
  @override
  String get path => 'Жол:';
  @override
  String get size => 'Көлөмү:';
  @override
  String get sender => 'Жөнөтүүчү:';
  @override
  String get time => 'Убакыт:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ky extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Файлдын атын өзгөртүү';
  @override
  String original({required Object original}) => 'Түпнуска аты: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ky extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Тарыхты тазалоо';
  @override
  String get content => 'Бүткүл тарыхты өчүрүүнү чын эле каалайсызбы?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ky extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Жөндөөлөр ачылган жок. Kaze уруксаттарын кол менен текшериңиз.';
  @override
  String get title => 'Жергиликтүү тармакка кирүүгө уруксат берүү';
  @override
  String get description =>
      'Жакынкы түзмөктөрдү табуу жана файлдарды өткөрүү үчүн тутум жөндөөлөрүнөн Kaze колдонмосуна жергиликтүү тармакка кирүүгө уруксат бериңиз.';
  @override
  String get gotoSettings => 'Жөндөөлөрдү ачуу';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ky extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Билдирүү жазуу';
  @override
  String get multiline => 'Көп саптуу';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ky extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Бир да файл тандалган жок';
  @override
  String get content => 'Сураныч, кем дегенде бир файл тандаңыз.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ky extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Уруксат жок';
  @override
  String get content => 'Кирүүгө тыюу салынды. Жөндөөлөрдөн Kaze уруксаттарын текшериңиз.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ky extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Жеткиликсиз';
  @override
  String get content => 'Бул функция төмөнкү платформаларда гана жеткиликтүү:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ky extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ky extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Аттарды чогуу өзгөртүү';
  @override
  String get counter => 'Сандар';
  @override
  String get prefix => 'Аттын башына кошулуучу текст';
  @override
  String get padZero => 'Башына нөл кошуу';
  @override
  String get sortBeforeCount => 'Адегенде аты боюнча иреттөө';
  @override
  String get random => 'Кокустук';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ky extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Бул тармактагы каалаган адам сизден сурабай файл жөнөтө алат.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ky extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze тандалма түзмөктөрдөн келген файлдарды автоматтык түрдө кабыл алат.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ky extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Жүктөп алуу шилтемесин ачкан ар бир адамга бул PIN код керек.';
  @override
  String get receiveHint => 'Бул түзмөккө файл жөнөтүү үчүн ушул PIN код керек.';
  @override
  String get field => 'PIN код';
  @override
  String get retry => 'PIN код туура эмес. Кайра аракет кылыңыз.';
  @override
  String get setTitle => 'PIN код коюу';
  @override
  String get title => 'PIN-кодду киргизиңиз';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ky extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Жөнөтүү режимдери';
  @override
  String get single => 'Бир түзмөккө жөнөтүңүз. Өткөрүү аяктаганда тандоо тазаланат.';
  @override
  String get multiple => 'Башка түзмөктөргө да жөнөтүү үчүн тандоону сактаңыз.';
  @override
  String get link => 'Ошол эле тармактагы адамдар тандалган файлдарды браузерден жүктөп алышы үчүн шилтеме менен бөлүшүңүз.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ky extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шилтемени чоңойтуу';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ky extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системалык';
  @override
  String get dark => 'Күңүрт';
  @override
  String get light => 'Жарык';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ky extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системалык';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Ыңгайлаштырылган';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ky extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системалык';
  @override
  String get search => 'Тил издөө';
  @override
  String get noResults => 'Тил табылган жок';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ky extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Мобилдик түзмөк';
  @override
  String get desktop => 'Компьютер';
  @override
  String get web => 'Браузер';
  @override
  String get headless => 'Буйрук сабы';
  @override
  String get server => 'Сервер';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ky extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Баары';
  @override
  String get filtered => 'Чыпкаланган';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ky extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Жалпы прогресс (${time})';
  @override
  String get finishedError => 'Ката менен аяктады';
  @override
  String get canceledSender => 'Жөнөтүүчү жокко чыгарды';
  @override
  String get canceledReceiver => 'Кабыл алуучу жокко чыгарды';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ky extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ky._(TranslationsKy root) : this._root = root, super.internal(root);

  final TranslationsKy _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шифрлөө берилиштерди өткөрүүнү жайлатпайт. Эгер сиз аны мурда өчүргөн болсоңуз, ал кайра күйгүзүлдү.',
    'Тандалма түзмөктөрдөн келген сурамдар эми автоматтык түрдө кабыл алынат. Бул параметр демейки боюнча күйгүзүлгөн жана жөндөөлөрдөн өчүрүлөт.',
    'Android түзмөктөрүндө тиркеме фондо иштеп жатканда же экран өчүк кезде да берилиштер өткөрүлө берет. iOS түзмөктөрүндө тиркеме алдыңкы планда иштеп турушу керек.',
  ];
}
