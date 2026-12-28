///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';

import 'strings.g.dart';
import 'strings_sr.g.dart';

// Path: <root>
class TranslationsSrCyrl extends TranslationsSr with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsSrCyrl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.srCyrl,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <sr-Cyrl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsSrCyrl _root = this; // ignore: unused_field

  @override
  TranslationsSrCyrl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSrCyrl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$sr_Cyrl safety = _Translations$safety$sr_Cyrl._(_root);
  @override
  late final _Translations$failures$sr_Cyrl failures = _Translations$failures$sr_Cyrl._(_root);
  @override
  late final _Translations$general$sr_Cyrl general = _Translations$general$sr_Cyrl._(_root);
  @override
  late final _Translations$receiveTab$sr_Cyrl receiveTab = _Translations$receiveTab$sr_Cyrl._(_root);
  @override
  late final _Translations$favoriteDevices$sr_Cyrl favoriteDevices = _Translations$favoriteDevices$sr_Cyrl._(_root);
  @override
  late final _Translations$sendTab$sr_Cyrl sendTab = _Translations$sendTab$sr_Cyrl._(_root);
  @override
  late final _Translations$settingsTab$sr_Cyrl settingsTab = _Translations$settingsTab$sr_Cyrl._(_root);
  @override
  late final _Translations$troubleshootPage$sr_Cyrl troubleshootPage = _Translations$troubleshootPage$sr_Cyrl._(_root);
  @override
  late final _Translations$networkInterfacesPage$sr_Cyrl networkInterfacesPage = _Translations$networkInterfacesPage$sr_Cyrl._(_root);
  @override
  late final _Translations$receiveHistoryPage$sr_Cyrl receiveHistoryPage = _Translations$receiveHistoryPage$sr_Cyrl._(_root);
  @override
  late final _Translations$apkPickerPage$sr_Cyrl apkPickerPage = _Translations$apkPickerPage$sr_Cyrl._(_root);
  @override
  late final _Translations$deviceDetailsPage$sr_Cyrl deviceDetailsPage = _Translations$deviceDetailsPage$sr_Cyrl._(_root);
  @override
  late final _Translations$verifyPage$sr_Cyrl verifyPage = _Translations$verifyPage$sr_Cyrl._(_root);
  @override
  late final _Translations$receivePage$sr_Cyrl receivePage = _Translations$receivePage$sr_Cyrl._(_root);
  @override
  late final _Translations$receiveOptionsPage$sr_Cyrl receiveOptionsPage = _Translations$receiveOptionsPage$sr_Cyrl._(_root);
  @override
  late final _Translations$sendPage$sr_Cyrl sendPage = _Translations$sendPage$sr_Cyrl._(_root);
  @override
  late final _Translations$progressPage$sr_Cyrl progressPage = _Translations$progressPage$sr_Cyrl._(_root);
  @override
  late final _Translations$webSharePage$sr_Cyrl webSharePage = _Translations$webSharePage$sr_Cyrl._(_root);
  @override
  late final _Translations$webReceivePage$sr_Cyrl webReceivePage = _Translations$webReceivePage$sr_Cyrl._(_root);
  @override
  late final _Translations$aboutPage$sr_Cyrl aboutPage = _Translations$aboutPage$sr_Cyrl._(_root);
  @override
  late final _Translations$donationPage$sr_Cyrl donationPage = _Translations$donationPage$sr_Cyrl._(_root);
  @override
  late final _Translations$diagnostics$sr_Cyrl diagnostics = _Translations$diagnostics$sr_Cyrl._(_root);
  @override
  late final _Translations$changelogPage$sr_Cyrl changelogPage = _Translations$changelogPage$sr_Cyrl._(_root);
  @override
  late final _Translations$whatsNewPage$sr_Cyrl whatsNewPage = _Translations$whatsNewPage$sr_Cyrl._(_root);
  @override
  late final _Translations$aliasGenerator$sr_Cyrl aliasGenerator = _Translations$aliasGenerator$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$sr_Cyrl dialogs = _Translations$dialogs$sr_Cyrl._(_root);
  @override
  late final _Translations$sanitization$sr_Cyrl sanitization = _Translations$sanitization$sr_Cyrl._(_root);
  @override
  late final _Translations$tray$sr_Cyrl tray = _Translations$tray$sr_Cyrl._(_root);
  @override
  late final _Translations$web$sr_Cyrl web = _Translations$web$sr_Cyrl._(_root);
  @override
  late final _Translations$assetPicker$sr_Cyrl assetPicker = _Translations$assetPicker$sr_Cyrl._(_root);
}

// Path: safety
class _Translations$safety$sr_Cyrl extends Translations$safety$sr {
  _Translations$safety$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Непроверен уређај';
  @override
  String get review => 'Проверите извор пре прихватања';
  @override
  String get manual => 'Отворите из менаџера фајлова';
  @override
  String get manualHint => 'Kaze је сачувао фајл, али га неће покренути. Пре отварања проверите назив и извор фајла.';
}

// Path: failures
class _Translations$failures$sr_Cyrl extends Translations$failures$sr {
  _Translations$failures$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Ажурирање историје није успело. Покушајте поново.';
  @override
  String get deviceName => 'Није могуће прочитати назив уређаја. Унесите назив или генеришите нови.';
  @override
  String get setting => 'Чување подешавања није успело. Покушајте поново.';
  @override
  String get pinLimit => 'Пре поновног слања замолите примаоца да провери PIN и поново покрене пријем.';
  @override
  String get clipboardRead => 'Није могуће прочитати привремену меморију. Поново копирајте садржај и покушајте још једном.';
  @override
  String get clipboardWrite => 'Ажурирање привремене меморије није успело';
  @override
  String get clipboardWriteHint => 'Садржај је стигао у Kaze. Копирајте га из приказа преноса.';
  @override
  String get clipboardRevoked => 'Синхронизација привремене меморије са овим уређајем је искључена. За уобичајено слање започните нови пренос.';
  @override
  String get clipboardMissing => 'Копирани фајл више није доступан. Копирајте га поново.';
  @override
  String get unreachable => 'Нема везе са уређајем примаоца';
  @override
  String get unreachableHint => 'Повежите оба уређаја на исту мрежу. На другом уређају отворите Kaze и укључите пријем.';
  @override
  String get address => 'Нема везе са овим уређајем';
  @override
  String get addressHint => 'Проверите адресу и порт и уверите се да је други уређај спреман за пријем.';
  @override
  String get localAddress => 'Ово је адреса вашег уређаја';
  @override
  String get localAddressHint => 'Унесите адресу уређаја са којим желите да се повежете.';
  @override
  String get identity => 'Провера идентитета уређаја није успела';
  @override
  String get identityHint => 'Упоредите податке о уређају са другом особом, па поново изаберите уређај.';
  @override
  String get timeout => 'Истекло је време за повезивање';
  @override
  String get timeoutHint => 'Проверите везу на оба уређаја и покушајте поново.';
  @override
  String get interrupted => 'Пренос је прекинут';
  @override
  String get interruptedHint => 'Проверите који су фајлови стигли. Кад се веза обнови, пошиљалац може поново да пошаље фајлове који недостају.';
  @override
  String get busy => 'Претходни пренос се још завршава';
  @override
  String get busyHint => 'Покушајте поново за који тренутак.';
  @override
  String get expired => 'Захтев је истекао';
  @override
  String get expiredHint => 'Замолите пошиљаоца да поново пошаље фајлове.';
  @override
  String get checksum => 'Провера фајла није успела';
  @override
  String get checksumHint => 'Примљени подаци се не подударају са изворним фајлом. Поновите пренос.';
  @override
  String get storage => 'Нема довољно простора';
  @override
  String get storageHint => 'Ослободите простор или изаберите други фолдер, па замолите пошиљаоца да поново пошаље фајлове који недостају.';
  @override
  String get save => 'Чување фајла није успело';
  @override
  String get saveHint => 'Проверите одредишни фолдер и дозволу за упис, па замолите пошиљаоца да покуша поново.';
  @override
  String get unreadable => 'Није могуће прочитати фајл';
  @override
  String get unreadableHint => 'Проверите да ли је фајл још ту и изаберите га поново.';
  @override
  String get send => 'Слање није довршено';
  @override
  String get sendHint => 'Проверите изабране фајлове и уређај примаоца, па покушајте поново.';
  @override
  String get receive => 'Пријем није довршен';
  @override
  String get receiveHint => 'Проверите одредишни фолдер и везу са мрежом, па замолите пошиљаоца да покуша поново.';
  @override
  String get notSent => 'Није послато';
  @override
  String get notReceived => 'Није примљено';
  @override
  String get unconfirmed => 'Испорука није потврђена';
  @override
  String get unconfirmedHint => 'Пре поновног слања проверите да ли су фајлови стигли на уређај примаоца.';
  @override
  String get startup => 'Покретање апликације Kaze није успело';
  @override
  String get startupHint => 'Затворите Kaze и поново га отворите.';
  @override
  String get receiver => 'Покретање пријема није успело. Проверите подешавања мреже и порта и покушајте поново.';
  @override
  String get folder => 'Није могуће отворити фолдер. Проверите да ли је још ту.';
  @override
  String get gallery => 'Није могуће отворити фотографије. Сачуване фајлове погледајте у галерији.';
  @override
  String get destination => 'Није могуће чувати фајлове у овом фолдеру. Изаберите други.';
  @override
  String get copy => 'Копирање у привремену меморију није успело. Покушајте поново.';
  @override
  String get openLink => 'Није могуће отворити линк. Проверите адресу или је копирајте у прегледач.';
  @override
  String get logs => 'Учитавање историје веза није успело';
  @override
  String get refreshLogs => 'Ажурирање није успело. Приказани су претходни записи.';
  @override
  String get shareLink => 'Проверите мрежу и уверите се да је пријем укључен, па покушајте поново.';
  @override
  String get share => 'Дељење није успело. Поново изаберите фајлове или уређај.';
  @override
  String get favorite => 'Ажурирање омиљених уређаја није успело. Покушајте поново.';
  @override
  String get nickname => 'Чување надимка није успело. Покушајте поново.';
  @override
  String get summary => 'Пренос није довршен';
}

// Path: general
class _Translations$general$sr_Cyrl extends Translations$general$sr {
  _Translations$general$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Прихвати';
  @override
  String get accepted => 'Прихваћено';
  @override
  String get add => 'Додај';
  @override
  String get advanced => 'Напредно';
  @override
  String get cancel => 'Откажи';
  @override
  String get close => 'Затвори';
  @override
  String get confirm => 'Потврди';
  @override
  String get continueStr => 'Настави';
  @override
  String get copy => 'Копирај';
  @override
  String get copiedToClipboard => 'Копирано у привремену меморију';
  @override
  String get decline => 'Одбиј';
  @override
  String get done => 'Готово';
  @override
  String get delete => 'Избриши';
  @override
  String get edit => 'Измени';
  @override
  String get error => 'Грешка';
  @override
  String get example => 'Пример';
  @override
  String get files => 'Фајлови';
  @override
  String get finished => 'Завршено';
  @override
  String get hide => 'Сакриј';
  @override
  String get off => 'Искључено';
  @override
  String get offline => 'Офлајн';
  @override
  String get on => 'Укључено';
  @override
  String get online => 'Онлајн';
  @override
  String get open => 'Отвори';
  @override
  String get queue => 'Ред чекања';
  @override
  String get quickSave => 'Брзо чување';
  @override
  String get quickSaveFromFavorites => 'Брзо чување са омиљених уређаја';
  @override
  String get renamed => 'Преименовано';
  @override
  String get reset => 'Поништи промене';
  @override
  String get restart => 'Рестартуј';
  @override
  String get settings => 'Подешавања';
  @override
  String get skipped => 'Прескочено';
  @override
  String get start => 'Покрени';
  @override
  String get stop => 'Заустави';
  @override
  String get save => 'Сачувај';
  @override
  String get unchanged => 'Непромењено';
  @override
  String get unknown => 'Непознато';
  @override
  String get noItemInClipboard => 'Привремена меморија је празна.';
}

// Path: receiveTab
class _Translations$receiveTab$sr_Cyrl extends Translations$receiveTab$sr {
  _Translations$receiveTab$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Примање';
  @override
  late final _Translations$receiveTab$infoBox$sr_Cyrl infoBox = _Translations$receiveTab$infoBox$sr_Cyrl._(_root);
  @override
  late final _Translations$receiveTab$quickSave$sr_Cyrl quickSave = _Translations$receiveTab$quickSave$sr_Cyrl._(_root);
  @override
  String get link => 'Прими путем линка';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$sr_Cyrl extends Translations$favoriteDevices$sr {
  _Translations$favoriteDevices$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Омиљени уређаји';
  @override
  String get other => 'Остали уређаји';
  @override
  String get missing => 'Није пронађен';
  @override
  String offlineGroup({required Object n}) => 'Недоступни омиљени уређаји (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Повезивање са уређајима није успело (${n})';
  @override
  String get reconnect => 'Повежи се поново';
  @override
  String get refresh => 'Поново потражи недоступне омиљене уређаје';
  @override
  String get remembered => 'Уређај ће поново бити изабран када се веза успостави';
  @override
  String get connect => 'Повежи се';
  @override
  String get save => 'Додај и у омиљене';
  @override
  String get update => 'Ажурирај и изабери';
  @override
  String get removeFavorite => 'Уклони из омиљених';
  @override
  String get ipRequired => 'Унесите IP адресу.';
  @override
  String get sticky => 'При поновном повезивању Kaze проверава да ли је то исти уређај, чак и ако се адреса променила.';
  @override
  String get fullAddress => 'Унеси целу IP адресу';
  @override
  String get shortAddress => 'Унеси само последњи број';
  @override
  String get editAddress => 'Измени адресу';
  @override
  String get saveAndSelect => 'Сачувај и изабери';
  @override
  String get check => 'Провери уређај';
  @override
  String get checkHint => 'Проверите назив и адресу уређаја пре него што га додате у омиљене.';
  @override
  String get updateHint => 'Уређај је већ међу омиљенима. Надимак се чува и када ажурирате адресу.';
}

// Path: sendTab
class _Translations$sendTab$sr_Cyrl extends Translations$sendTab$sr {
  _Translations$sendTab$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Нема довољно простора за изабране ставке. Ослободите простор на овом уређају и покушајте поново.';
  @override
  String get readFailed => 'Није могуће прочитати изабране ставке. Проверите да ли су још доступне и изаберите их поново.';
  @override
  String get mediaFailed => 'Није могуће отворити галерију. Покушајте поново или изаберите фајл.';
  @override
  late final _Translations$sendTab$mobile$sr_Cyrl mobile = _Translations$sendTab$mobile$sr_Cyrl._(_root);
  @override
  String get ready => 'Спремно за пријем';
  @override
  String get startingReceiver => 'Пријем се покреће';
  @override
  String get replaceContent => 'Замени избор';
  @override
  String get dropToReplace => 'Отпустите да замените тренутни избор';
  @override
  String get noDevices => 'Нема уређаја у близини';
  @override
  String get chooseDevice => 'Изабери уређај';
  @override
  String get connectByIp => 'Повежи се преко IP адресе';
  @override
  String get preparingShare => 'Припрема садржаја за дељење';
  @override
  String get connecting => 'Повезивање са уређајем';
  @override
  String get scanning => 'Претрага уређаја у близини…';
  @override
  String get discoveryHint => 'Отворите Kaze на оба уређаја и повежите их на исту мрежу.';
  @override
  String sendTo({required Object device}) => 'Пошаљи на ${device}';
  @override
  String get ipSuffix => 'Последњи октет';
  @override
  String get dropHere => 'Превуците фајлове или фолдере овде';
  @override
  String get selectFiles => 'Изабери фајлове';
  @override
  String get receiveHere => 'Прими следећу групу овде';
  @override
  String get currentBatch => 'Последње примљено';
  @override
  String get nextBatch => 'Следећа група ће бити сачувана у фолдеру';
  @override
  String get restoreFolder => 'Користи подразумевани фолдер';
  @override
  String get invalidFolder => 'За следећи пренос изаберите један постојећи фолдер.';
  @override
  String get shareFailed => 'Неке дељене фајлове није могуће отворити. Поново их изаберите у апликацији Kaze.';
  @override
  String get pickerFailed => 'Није могуће отворити системски бирач фајлова. Покушајте да поделите фајлове са апликацијом Kaze из менаџера фајлова.';
  @override
  String get unreadableSelection => 'Неке изабране фајлове није могуће прочитати. Поново их изаберите.';
  @override
  String get cameraFailed => 'Снимање није успело. Покушајте поново или изаберите фотографију у одељку „Албуми“.';
  @override
  String get transfers => 'Преноси';
  @override
  String get chooseContent => 'Шта желите да пошаљете?';
  @override
  String get transfer => 'Пренос';
  @override
  String get attribution => 'Апликација Kaze је заснована на пројекту LocalSend. Cedarflake је самостално одржава.';
  @override
  String get title => 'Пошаљи';
  @override
  late final _Translations$sendTab$selection$sr_Cyrl selection = _Translations$sendTab$selection$sr_Cyrl._(_root);
  @override
  late final _Translations$sendTab$picker$sr_Cyrl picker = _Translations$sendTab$picker$sr_Cyrl._(_root);
  @override
  String get shareIntentInfo => 'Такође, можете да користите функцију „Дели“ на свом мобилном уређају да бисте лакше бирали фајлове.';
  @override
  String get nearbyDevices => 'Уређаји у близини';
  @override
  String get thisDevice => 'Овај уређај';
  @override
  String get scan => 'Претрага уређаја';
  @override
  String get manualSending => 'Пошаљи ручно';
  @override
  String get sendMode => 'Режим слања';
  @override
  late final _Translations$sendTab$sendModes$sr_Cyrl sendModes = _Translations$sendTab$sendModes$sr_Cyrl._(_root);
  @override
  String get sendModeHelp => 'Објашњење';
  @override
  String get help => 'Проверите да ли су оба уређаја на истој мрежи.';
  @override
  String get placeItems => 'Поставите предмете за дељење.';
}

// Path: settingsTab
class _Translations$settingsTab$sr_Cyrl extends Translations$settingsTab$sr {
  _Translations$settingsTab$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Подешавања';
  @override
  late final _Translations$settingsTab$general$sr_Cyrl general = _Translations$settingsTab$general$sr_Cyrl._(_root);
  @override
  late final _Translations$settingsTab$receive$sr_Cyrl receive = _Translations$settingsTab$receive$sr_Cyrl._(_root);
  @override
  late final _Translations$settingsTab$send$sr_Cyrl send = _Translations$settingsTab$send$sr_Cyrl._(_root);
  @override
  late final _Translations$settingsTab$network$sr_Cyrl network = _Translations$settingsTab$network$sr_Cyrl._(_root);
  @override
  late final _Translations$settingsTab$other$sr_Cyrl other = _Translations$settingsTab$other$sr_Cyrl._(_root);
  @override
  String get advancedSettings => 'Напредна подешавања';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$sr_Cyrl extends Translations$troubleshootPage$sr {
  _Translations$troubleshootPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отклањање грешака';
  @override
  String get subTitle => 'Упоредите ова подешавања на оба уређаја.';
  @override
  String get solution => 'Решење:';
  @override
  String get fixButton => 'Дозволи долазне везе';
  @override
  late final _Translations$troubleshootPage$firewall$sr_Cyrl firewall = _Translations$troubleshootPage$firewall$sr_Cyrl._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$sr_Cyrl noDiscovery = _Translations$troubleshootPage$noDiscovery$sr_Cyrl._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$sr_Cyrl noConnection = _Translations$troubleshootPage$noConnection$sr_Cyrl._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$sr_Cyrl extends Translations$networkInterfacesPage$sr {
  _Translations$networkInterfacesPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мрежни интерфејси';
  @override
  String get info => 'Kaze подразумевано користи све доступне мреже. Изаберите које да изузмете, па поново покрените пријем да примените промене.';
  @override
  String get preview => 'Преглед';
  @override
  String get whitelist => 'Бела листа';
  @override
  String get blacklist => 'Црна листа';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$sr_Cyrl extends Translations$receiveHistoryPage$sr {
  _Translations$receiveHistoryPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Делимично завршено';
  @override
  String get timedOut => 'Време је истекло';
  @override
  String get declined => 'Одбијено';
  @override
  String get withdrawn => 'Повучено';
  @override
  String get canceled => 'Отказано';
  @override
  String get failed => 'Неуспешно';
  @override
  String get clipboardFile => 'Фајл из привремене меморије';
  @override
  String get clipboardExpired => 'Истекао је рок чувања фајла из привремене меморије';
  @override
  String get earlier => 'Ранији записи';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: '${n} ставка',
    few: '${n} ставке',
    other: '${n} ставки',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: '${n} пренос',
    few: '${n} преноса',
    other: '${n} преноса',
  );
  @override
  String get title => 'Историја';
  @override
  String get openFolder => 'Отвори фолдер';
  @override
  String get deleteHistory => 'Избриши историју';
  @override
  String get empty => 'Још нема преноса';
  @override
  String get hint => 'Овде ће се појавити послати и примљени фајлови и поруке.';
  @override
  String get disabledHint => 'Да бисте бележили нове преносе, у подешавањима укључите „Сачувај у историји“.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$sr_Cyrl entryActions = _Translations$receiveHistoryPage$entryActions$sr_Cyrl._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$sr_Cyrl extends Translations$apkPickerPage$sr {
  _Translations$apkPickerPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Апликације (APK)';
  @override
  String get excludeSystemApps => 'Изузми системске апликације';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Изузми апликације које се не покрећу';
  @override
  String get filters => 'Филтрирај апликације';
  @override
  String get noResults => 'Нема одговарајућих апликација';
  @override
  String get loadFailed => 'Учитавање списка апликација није успело';
  @override
  String apps({required Object n}) => 'Апликација: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$sr_Cyrl extends Translations$deviceDetailsPage$sr {
  _Translations$deviceDetailsPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Синхронизација привремене меморије';
  @override
  String get clipboardSyncHint =>
      'Кад је синхронизација укључена на оба уређаја, слање из привремене меморије замењује њен садржај на другом уређају. Kaze чува фајлове 24 сата.';
  @override
  String get clipboardNotSaved => 'Чување подешавања није успело. Синхронизација је искључена.';
  @override
  String get clipboardRevokePending =>
      'Синхронизација је за сада искључена. Пре поновног покретања апликације Kaze покушајте поново да сачувате подешавање.';
  @override
  String get clipboardUnavailable => 'Потребна је проверена шифрована веза.';
  @override
  String get title => 'Детаљи уређаја';
  @override
  String get nickname => 'Надимак';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Видљив је само на овом уређају. Оставите поље празно да бисте користили назив уређаја.';
  @override
  String get favorite => 'Омиљени';
  @override
  String get verify => 'Провери идентитет уређаја';
  @override
  String get verifyHint => 'Проверите да ли се иконе или дигитални отисци подударају на оба уређаја.';
  @override
  late final _Translations$deviceDetailsPage$info$sr_Cyrl info = _Translations$deviceDetailsPage$info$sr_Cyrl._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$sr_Cyrl channels = _Translations$deviceDetailsPage$channels$sr_Cyrl._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$sr_Cyrl logs = _Translations$deviceDetailsPage$logs$sr_Cyrl._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$sr_Cyrl extends Translations$verifyPage$sr {
  _Translations$verifyPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Провери';
  @override
  String get icons => 'Иконе';
  @override
  String get text => 'Текст';
  @override
  String get question => 'Да ли изгледа исто на другом уређају?';
}

// Path: receivePage
class _Translations$receivePage$sr_Cyrl extends Translations$receivePage$sr {
  _Translations$receivePage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Потврда пријема није успела. Поново покрените пријем фајлова и замолите пошиљаоца да покуша поново.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: 'жели да вам пошаље ${n} фајл',
    few: 'жели да вам пошаље ${n} фајла',
    other: 'жели да вам пошаље ${n} фајлова',
  );
  @override
  String get subTitleMessage => 'послао вам је поруку:';
  @override
  String get subTitleLink => 'послао вам је линк:';
  @override
  String get canceled => 'Пошиљалац је отказао захтев.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$sr_Cyrl extends Translations$receiveOptionsPage$sr {
  _Translations$receiveOptionsPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Неће бити примљено';
  @override
  String selected({required Object selected, required Object total}) => 'Изабрано: ${selected} од ${total}';
  @override
  String get title => 'Опције пријема';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Фолдер апликације';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Аутоматски искључено јер постоје фолдери.';
}

// Path: sendPage
class _Translations$sendPage$sr_Cyrl extends Translations$sendPage$sr {
  _Translations$sendPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Израчунавање контролне суме (${curr} / ${n})';
  @override
  String get waiting => 'Чека се прималац';
  @override
  String get rejected => 'Прималац је одбио захтев.';
  @override
  String get tooManyAttempts => 'Превише покушаја уноса PIN-а';
  @override
  String get busy => 'Прималац је заузет другим захтевом.';
}

// Path: progressPage
class _Translations$progressPage$sr_Cyrl extends Translations$progressPage$sr {
  _Translations$progressPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Фајлови су примљени';
  @override
  String get sent => 'Фајлови су послати';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: '${n} фајл',
    few: '${n} фајла',
    other: '${n} фајлова',
  );
  @override
  String get retry => 'Покушај поново';
  @override
  String get titleSending => 'Слање фајлова';
  @override
  String get titleReceiving => 'Примање фајлова';
  @override
  String get savedToGallery => 'Сачувано у галерији';
  @override
  late final _Translations$progressPage$total$sr_Cyrl total = _Translations$progressPage$total$sr_Cyrl._(_root);
  @override
  late final _Translations$progressPage$remainingTime$sr_Cyrl remainingTime = _Translations$progressPage$remainingTime$sr_Cyrl._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$sr_Cyrl extends Translations$webSharePage$sr {
  _Translations$webSharePage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Дељење путем линка';
  @override
  String get loading => 'Припрема линка за преузимање';
  @override
  String get stopping => 'Заустављање дељења путем линка';
  @override
  String get error => 'Припрема линка за преузимање није успела';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: 'Отворите линк у прегледачу',
    other: 'Отворите један од ових линкова у прегледачу',
  );
  @override
  String get requests => 'Захтеви';
  @override
  String get noRequests => 'Још увек нема захтева.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Аутоматски прихвати захтеве';
  @override
  String get requirePin => 'Захтевај PIN';
  @override
  String pinHint({required Object pin}) => 'PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze користи самопотписани сертификат. Прегледач може затражити потврду.';
  @override
  String pendingRequests({required Object n}) => 'Захтеви на чекању: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$sr_Cyrl extends Translations$webReceivePage$sr {
  _Translations$webReceivePage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Прими путем линка';
}

// Path: aboutPage
class _Translations$aboutPage$sr_Cyrl extends Translations$aboutPage$sr {
  _Translations$aboutPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'О апликацији Kaze';
  @override
  List<String> get description => [
    'Kaze преноси фајлове, фолдере и текст између уређаја у истој локалној мрежи. Нису потребни налог ни веза са интернетом.',
  ];
  @override
  String get author => 'Аутор';
  @override
  String get contributors => 'Сарадници';
  @override
  String get packagers => 'Пакери';
  @override
  String get translators => 'Преводиоци';
  @override
  String get licenses => 'Лиценце софтвера отвореног кода';
  @override
  String get diagnostics => 'Дијагностика';
  @override
  String get project => 'Kaze на платформи GitHub';
  @override
  String get credits => 'Аутори пројекта LocalSend';
}

// Path: donationPage
class _Translations$donationPage$sr_Cyrl extends Translations$donationPage$sr {
  _Translations$donationPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Донација';
  @override
  String get info => 'LocalSend је бесплатан, отвореног кода и без икаквих огласа. Ако вам се свиђа апликација, можете подржати развој донацијом.';
  @override
  String donate({required Object amount}) => 'Донирај ${amount}';
  @override
  String get thanks => 'Хвала вам пуно!';
  @override
  String get restore => 'Врати куповину';
}

// Path: diagnostics
class _Translations$diagnostics$sr_Cyrl extends Translations$diagnostics$sr {
  _Translations$diagnostics$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Режим отклањања грешака';
  @override
  String get portableMode => 'Преносиви режим';
  @override
  String get executable => 'Путања извршне датотеке';
  @override
  String get workingDirectory => 'Радна фасцикла';
  @override
  String get settingsPath => 'Датотека подешавања';
  @override
  String get arguments => 'Параметри покретања';
  @override
  String get discovery => 'Откривање уређаја';
  @override
  String get httpLogs => 'HTTP дневници';
  @override
  String get copyLogs => 'Копирај све дневнике';
  @override
  String get clearLogs => 'Обриши дневнике';
  @override
  String get clearSettings => 'Обриши подешавања';
  @override
  String get clearWarning => 'Обрисаће се подешавања, омиљени уређаји, историја и идентитет уређаја. Затим поново покрените Kaze.';
  @override
  String get resetIdentity => 'Ресетуј идентитет уређаја';
  @override
  String get resetWarning => 'Kaze ће направити нови идентитет овог уређаја. Остали уређаји ће морати поново да га потврде.';
  @override
  String get fingerprint => 'Отисак сертификата (SHA-256)';
  @override
  String get certificate => 'Сертификат';
  @override
  String get publicKey => 'Јавни кључ';
}

// Path: changelogPage
class _Translations$changelogPage$sr_Cyrl extends Translations$changelogPage$sr {
  _Translations$changelogPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Учитавање евиденције промена није успело.';
  @override
  String get translation => 'Превод';
  @override
  String get mobile => 'Мобилни уређаји';
  @override
  String get desktop => 'Рачунари';
  @override
  String get breaking => 'Промена која нарушава компатибилност';
  @override
  String get other => 'Остале промене';
  @override
  String get fixes => 'Исправке грешака';
  @override
  String get performance => 'Перформансе';
  @override
  String get security => 'Безбедност';
  @override
  String get features => 'Нове могућности';
  @override
  String get title => 'Евиденција промена';
  @override
  String get preview => 'Пробна верзија апликације Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'У Истраживачу фајлова изаберите фолдер за пријем следеће групе фајлова.',
      'Поделите фајлове из апликације за Android или их изаберите у апликацији Kaze и пошаљите на више уређаја.',
      'Kaze чува изворно време измене фајла када то подржавају и извор и одредиште.',
    ],
    '0.1.0-beta.1': [
      'Омиљени уређаји су видљиви и када су ван мреже. Датотеке добијају само изабрани уређаји који су на мрежи.',
      'При повезивању преко IP адресе изаберите звездицу да проверите уређај и додате га у омиљене.',
      'На телефону или таблету додирните стрелицу поред примаоца да промените уређај. Избор датотека остаје сачуван.',
      'Ако неке дељене датотеке не могу да се отворе, Kaze ће вас обавестити. Остале су спремне за слање.',
    ],
    '0.1.0-alpha.8': [
      'На телефону додирните икону уређаја на врху да видите податке о мрежи или укључите и искључите пријем.',
      'На сваком уређају отворите детаље другог и укључите „Синхронизација привремене меморије“. Из одељка „Привремена меморија“ пошаљите текст или подржане фајлове, па их налепите на другом уређају. Само копирање не шаље ништа.',
      'У систему Windows у менију пријема можете проверити или поништити избор фолдера за следећу групу. Подразумевани фолдер се не мења.',
      'Отворите пренос у историји да видите који су фајлови стигли, чак и ако је пренос отказан или је стигао само део фајлова.',
      'Ако пренос не успе, Kaze сада објашњава шта се догодило и шта можете да урадите.',
      'Преузмите засебан алат Kaze CLI за Windows, macOS или Linux да бисте слали фајлове, фолдере и текст из терминала.',
    ],
    '0.1.0-alpha.7': [
      'На таблету с једним окном изаберите фајлове и медије изнад списка уређаја. Уређаји у близини појављују се испод дугмади чим се повежу.',
      'У приказу са два окна додирните ред уређаја да га изаберете. Звездица служи за управљање омиљеним уређајима, а дугме за информације отвара детаље.',
      'На таблету са два окна додирните „Пошаљи“ пре избора уређаја. Изаберите један или више уређаја или затворите панел прималаца да бисте задржали нацрт.',
      'Када окренете таблет, избор фајлова и прималаца остаје сачуван чак и кад је отворен списак омиљених.',
    ],
    '0.1.0-alpha.6': [
      'На рачунару кликните на „Пошаљи“ да изаберете један или више уређаја. Ако су већ изабрани, пренос почиње одмах. Kaze памти избор за следећу групу.',
      'На рачунару кликните на ред уређаја да га изаберете. Звездицом и дугметом за информације управљајте омиљеним уређајима и прегледајте детаље без промене избора.',
      'Детаљи уређаја, историја и подешавања сада имају исте прелазе и поштују системско подешавање за смањено кретање.',
      'Пратите напредак сваког фајла. Кад затворите резултате, непослати фајлови остају изабрани.',
      'Отворите пренос у историји да видите фајлове. Старији записи о пријему без броја групе приказују се засебно.',
      'На Android уређајима чувајте примљене фајлове у системском фолдеру „Преузимања“. Фотографије дељене из галерије задржавају време измене када је доступно.',
      'Преко дељеног линка преузмите изабране фајлове или целу групу као ZIP архиву.',
      'Изаберите APK за свој Android уређај да преузмете мање ажурирање.',
    ],
    '0.1.0-alpha.5': [
      'На рачунару и телефону потражите нову икону са пругастом веверицом.',
      'Испробајте палету боје кестена у светлој или тамној теми. У одељку „Подешавања → Боја“ изаберите Kaze уместо системске или прилагођене боје.',
      'На Android уређајима пругаста веверица се појављује и на тематским иконама, у брзим подешавањима и обавештењима о преносу.',
      'На систему macOS претходни резултат нестаје са иконе на траци Dock када затворите резултате или започнете нови пренос.',
    ],
    '0.1.0-alpha.4': [
      'На водоравном екрану телефона фајлови и уређаји у близини приказани су упоредо. Дугме за слање је доступно и док листате фајлове.',
      'Кад окренете таблет или промените величину подељеног приказа, избор фајлова и уређаја остаје сачуван. Широки прозори имају два окна.',
      'Листајте фотографије дељене са Android уређаја док се умањени прикази учитавају у позадини.',
      'Кад затворите панел за дељење, више се на тренутак не приказује други уређај или празан екран апликације Kaze.',
      'При прегледу долазних фајлова дугачки називи остају у једном реду.',
    ],
    '0.1.0-alpha.3': [
      'Пратите напредак на екрану преноса и отворите одредишни фолдер из реда уређаја.',
      'Прегледајте долазне фајлове, поруке и линкове на истом екрану. Кад завршите, враћате се на претходни избор.',
      'Кад делите из друге апликације за Android, она остаје видљива иза панела апликације Kaze.',
      'У Истраживачу фајлова у систему Windows потражите Kaze у менију „Пошаљи на“.',
    ],
    '0.1.0-alpha.2': [
      'Кад промените величину прозора на рачунару, увећате га или вратите на претходну величину, уређаји у близини и изабрани фајлови остају једни поред других.',
      'У подешавањима укључите „Запамти величину и положај прозора“ да се Kaze отвори у последњој величини неувећаног прозора.',
    ],
    '0.1.0-alpha.1': [
      'Пошаљите фајлове са рачунара или изаберите фолдер за следећу групу долазних фајлова.',
      'Поделите садржај из апликације на телефону, проверите избор и изаберите један или више уређаја.',
      'Изворно време измене фајлова се чува када то подржавају и извор и одредиште.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$sr_Cyrl extends Translations$whatsNewPage$sr {
  _Translations$whatsNewPage$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Шта је ново у ${version}';
  @override
  late final _Translations$whatsNewPage$changes$sr_Cyrl changes = _Translations$whatsNewPage$changes$sr_Cyrl._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$sr_Cyrl extends Translations$aliasGenerator$sr {
  _Translations$aliasGenerator$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Неодољива',
    'Прелепа',
    'Велика',
    'Бистра',
    'Чиста',
    'Паметна',
    'Хладњикава',
    'Слатка',
    'Лукава',
    'Одлучна',
    'Енергетска',
    'Ефикасна',
    'Фантастична',
    'Брза',
    'Фина',
    'Свежа',
    'Добра',
    'Дивна',
    'Велика',
    'Згодна',
    'Врућа',
    'Нежна',
    'Љубазна',
    'Мистична',
    'Уредна',
    'Лепа',
    'Стрпљива',
    'Прелепа',
    'Моћна',
    'Богата',
    'Тајновита',
    'Паметна',
    'Чврста',
    'Специјална',
    'Буђава',
    'Јака',
    'Уредна',
    'Мудра',
  ];
  @override
  List<String> get fruits => [
    'Јабука',
    'Шљива',
    'Банана',
    'Боровница',
    'Рибизла',
    'Кајсија',
    'Шаргарепа',
    'Трешња',
    'Паприка',
    'Папричица',
    'Кромпируша',
    'Купусара',
    'Ротквица',
    'Лубеница',
    'Печурка',
    'Мандарина',
    'Поморанџа',
    'Папаја',
    'Бресква',
    'Крушка',
    'Шишарка',
    'Диња',
    'Бундева',
    'Вишња',
    'Јагода',
    'Дуња',
  ];

  /// In some languages, the adjective must be last. Not the case in Serbian, but serbian adjectives must have endings which depend on the gender of the noun. That's why we put all the Fruits with the female form and corresponding adjective endings in female form for this translation.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$sr_Cyrl extends Translations$dialogs$sr {
  _Translations$dialogs$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$sr_Cyrl addFile = _Translations$dialogs$addFile$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$openFile$sr_Cyrl openFile = _Translations$dialogs$openFile$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$addressInput$sr_Cyrl addressInput = _Translations$dialogs$addressInput$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$cancelSession$sr_Cyrl cancelSession = _Translations$dialogs$cancelSession$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$sr_Cyrl cannotOpenFile = _Translations$dialogs$cannotOpenFile$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$sr_Cyrl encryptionDisabledNotice =
      _Translations$dialogs$encryptionDisabledNotice$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$errorDialog$sr_Cyrl errorDialog = _Translations$dialogs$errorDialog$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$sr_Cyrl favoriteDialog = _Translations$dialogs$favoriteDialog$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$sr_Cyrl favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$sr_Cyrl favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$fileInfo$sr_Cyrl fileInfo = _Translations$dialogs$fileInfo$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$sr_Cyrl fileNameInput = _Translations$dialogs$fileNameInput$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$sr_Cyrl historyClearDialog = _Translations$dialogs$historyClearDialog$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$sr_Cyrl localNetworkUnauthorized =
      _Translations$dialogs$localNetworkUnauthorized$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$messageInput$sr_Cyrl messageInput = _Translations$dialogs$messageInput$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$noFiles$sr_Cyrl noFiles = _Translations$dialogs$noFiles$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$noPermission$sr_Cyrl noPermission = _Translations$dialogs$noPermission$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$sr_Cyrl notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$sr_Cyrl._(
    _root,
  );
  @override
  late final _Translations$dialogs$qr$sr_Cyrl qr = _Translations$dialogs$qr$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$quickActions$sr_Cyrl quickActions = _Translations$dialogs$quickActions$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$sr_Cyrl quickSaveNotice = _Translations$dialogs$quickSaveNotice$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$sr_Cyrl quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$pin$sr_Cyrl pin = _Translations$dialogs$pin$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$sr_Cyrl sendModeHelp = _Translations$dialogs$sendModeHelp$sr_Cyrl._(_root);
  @override
  late final _Translations$dialogs$zoom$sr_Cyrl zoom = _Translations$dialogs$zoom$sr_Cyrl._(_root);
}

// Path: sanitization
class _Translations$sanitization$sr_Cyrl extends Translations$sanitization$sr {
  _Translations$sanitization$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Назив фајла не може бити празан';
  @override
  String get invalid => 'Назив фајла садржи неважеће знакове';
}

// Path: tray
class _Translations$tray$sr_Cyrl extends Translations$tray$sr {
  _Translations$tray$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Изађи из апликације Kaze';
  @override
  String get closeWindows => 'Изађи';
}

// Path: web
class _Translations$web$sr_Cyrl extends Translations$web$sr {
  _Translations$web$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Унесите PIN';
  @override
  String get invalidPin => 'Неисправан PIN';
  @override
  String get tooManyAttempts => 'Превише покушаја';
  @override
  String get rejected => 'Одбијено';
  @override
  String get files => 'Фајлови';
  @override
  String get fileName => 'Назив фајла';
  @override
  String get size => 'Величина';
}

// Path: assetPicker
class _Translations$assetPicker$sr_Cyrl extends Translations$assetPicker$sr {
  _Translations$assetPicker$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Потврди';
  @override
  String get cancel => 'Откажи';
  @override
  String get edit => 'Измени';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Учитавање неуспешно';
  @override
  String get original => 'Порекло';
  @override
  String get preview => 'Преглед';
  @override
  String get select => 'Изабери';
  @override
  String get emptyList => 'Очисти листу';
  @override
  String get unSupportedAssetType => 'Неподржан тип фајла.';
  @override
  String get unableToAccessAll => 'Није могуће приступити свим фајловима на уређају';
  @override
  String get viewingLimitedAssetsTip => 'Само фајлови за гледање и албуми доступни апликацији.';
  @override
  String get changeAccessibleLimitedAssets => 'Додирните да ажурирате доступне фајлове';
  @override
  String get accessAllTip =>
      'Апликација може да приступи само неким фајловима на уређају. Идите у системска подешавања и дозволите апликацији приступ свим медијима на уређају.';
  @override
  String get goToSystemSettings => 'Иди у системска подешавања';
  @override
  String get accessLimitedAssets => 'Настави са ограниченим приступом';
  @override
  String get accessiblePathName => 'Доступни фајлови';
  @override
  String get sTypeAudioLabel => 'Аудио';
  @override
  String get sTypeImageLabel => 'Слика';
  @override
  String get sTypeVideoLabel => 'Видео';
  @override
  String get sTypeOtherLabel => 'Остали медији';
  @override
  String get sActionPlayHint => 'пусти';
  @override
  String get sActionPreviewHint => 'преглед';
  @override
  String get sActionSelectHint => 'изабери';
  @override
  String get sActionSwitchPathLabel => 'промени путању';
  @override
  String get sActionUseCameraHint => 'користи камеру';
  @override
  String get sNameDurationLabel => 'трајање';
  @override
  String get sUnitAssetCountLabel => 'број';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$sr_Cyrl extends Translations$receiveTab$infoBox$sr {
  _Translations$receiveTab$infoBox$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Назив уређаја:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$sr_Cyrl extends Translations$receiveTab$quickSave$sr {
  _Translations$receiveTab$quickSave$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Питај сваки пут';
  @override
  String get favorites => 'Само омиљени';
  @override
  String get on => 'Сви уређаји';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$sr_Cyrl extends Translations$sendTab$mobile$sr {
  _Translations$sendTab$mobile$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Изабери садржај';
  @override
  String get contentHint => 'Фајлови, фолдери, фотографије или текст';
  @override
  String get receiverOff => 'Пријем је искључен';
  @override
  String get stoppingReceiver => 'Пријем се зауставља';
  @override
  String get receiverInUse => 'Ово можете променити када се пренос и дељење заврше.';
  @override
  String get receiverChanged => 'Статус пријема је промењен. Проверите га и покушајте поново.';
  @override
  String get receiverStopFailed => 'Није потврђено да је пријем заустављен.';
  @override
  String selected({required Object n}) => 'Изабрано: ${n}';
  @override
  String get clear => 'Очисти';
  @override
  String get cleared => 'Избор је очишћен';
  @override
  String get undo => 'Опозови';
  @override
  String get newDevice => 'Додај уређај';
  @override
  String get to => 'Пошаљи на';
  @override
  String several({required Object n}) => 'Пошаљи на уређаје (${n})';
  @override
  String get link => 'Линк';
  @override
  String get browse => 'Прегледај фајлове';
  @override
  String get browseHint => 'Изаберите више фајлова у системском бирачу фајлова';
  @override
  String get folder => 'Изабери фолдер';
  @override
  String get folderHint => 'Укључи фајлове из подфолдера';
  @override
  String get emptyFolder => 'У овом фолдеру нема фајлова за слање.';
  @override
  String get receive => 'Прихватити фајлове?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$sr_Cyrl extends Translations$sendTab$selection$sr {
  _Translations$sendTab$selection$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Спремно за слање';
  @override
  String get empty => 'Још ништа није изабрано';
  @override
  String pasteHint({required Object shortcut}) => 'Притисните ${shortcut} да налепите фајлове, слике или текст';
  @override
  String get remove => 'Уклони из избора';
  @override
  String get clear => 'Очисти избор';
  @override
  String get title => 'Избор';
  @override
  String files({required Object files}) => 'Изабрано фајлова: ${files}';
  @override
  String size({required Object size}) => 'Величина: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$sr_Cyrl extends Translations$sendTab$picker$sr {
  _Translations$sendTab$picker$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камера';
  @override
  String get albums => 'Албуми';
  @override
  String get images => 'Слике';
  @override
  String get audio => 'Аудио';
  @override
  String get videos => 'Видео-снимци';
  @override
  String get otherFiles => 'Остали фајлови';
  @override
  String get file => 'Фајл';
  @override
  String get folder => 'Фолдер';
  @override
  String get media => 'Медији';
  @override
  String get text => 'Текст';
  @override
  String get app => 'Апликација';
  @override
  String get clipboard => 'Привремена меморија';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$sr_Cyrl extends Translations$sendTab$sendModes$sr {
  _Translations$sendTab$sendModes$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Један прималац';
  @override
  String get multiple => 'Више прималаца';
  @override
  String get link => 'Дељење путем линка';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$sr_Cyrl extends Translations$settingsTab$general$sr {
  _Translations$settingsTab$general$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Опште';
  @override
  String get brightness => 'Тема';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$sr_Cyrl brightnessOptions =
      _Translations$settingsTab$general$brightnessOptions$sr_Cyrl._(_root);
  @override
  String get color => 'Боја';
  @override
  late final _Translations$settingsTab$general$colorOptions$sr_Cyrl colorOptions = _Translations$settingsTab$general$colorOptions$sr_Cyrl._(_root);
  @override
  String get language => 'Језик';
  @override
  late final _Translations$settingsTab$general$languageOptions$sr_Cyrl languageOptions = _Translations$settingsTab$general$languageOptions$sr_Cyrl._(
    _root,
  );
  @override
  String get saveWindowPlacement => 'Сачувај положај прозора након напуштања';
  @override
  String get saveWindowPlacementWindows => 'Запамти величину и положај прозора';
  @override
  String get alwaysOnTop => 'Увек на врху';
  @override
  String get alwaysOnTopUnavailable => 'Није подржано на Wayland-у';
  @override
  String get minimizeToTray => 'Минимизирај на системску траку/траку менија приликом затварања';
  @override
  String get launchAtStartup => 'Аутоматски покрени након пријаве';
  @override
  String get launchMinimized => 'Аутоматско покретање: Покретање скривено';
  @override
  String get showInContextMenu => 'Прикажи Kaze у менијима Истраживача фајлова';
  @override
  String get contextMenuHint =>
      'Кликните десним тастером на фајлове и изаберите „Пошаљи на → Kaze“. За пријем у неки фолдер кликните десним тастером на празно место у њему.';
  @override
  String get softwareRendering => 'Софтверско исцртавање';
  @override
  String get softwareRenderingDescription =>
      'Користите ако прозор остаје празан, има грешке у приказу или се затвара при покретању. Примењује се након рестартовања.';
  @override
  String get animations => 'Анимације';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$sr_Cyrl extends Translations$settingsTab$receive$sr {
  _Translations$settingsTab$receive$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Примање';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Аутоматски заврши';
  @override
  String get destination => 'Чување у фолдер';
  @override
  String get downloads => 'Преузимања';
  @override
  String get saveToGallery => 'Сачувај медије у галерију';
  @override
  String get saveToHistory => 'Сачувај у историји';
  @override
  String get verifyChecksums => 'Провери контролне суме при пријему фајлова';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$sr_Cyrl extends Translations$settingsTab$send$sr {
  _Translations$settingsTab$send$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Слање';
  @override
  String get shareViaLinkAutoAccept => 'Аутоматски прихвати захтеве у режиму „Дељење путем линка“';
  @override
  String get createChecksums => 'Направи контролне суме при слању фајлова';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$sr_Cyrl extends Translations$settingsTab$network$sr {
  _Translations$settingsTab$network$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мрежа';
  @override
  String get needRestart => 'Поново покрените пријем да примените промене';
  @override
  String get server => 'Пријем фајлова';
  @override
  String get alias => 'Назив уређаја';
  @override
  String get deviceType => 'Тип уређаја';
  @override
  late final _Translations$settingsTab$network$deviceTypes$sr_Cyrl deviceTypes = _Translations$settingsTab$network$deviceTypes$sr_Cyrl._(_root);
  @override
  String get deviceModel => 'Модел уређаја';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Мрежа';
  @override
  late final _Translations$settingsTab$network$networkOptions$sr_Cyrl networkOptions = _Translations$settingsTab$network$networkOptions$sr_Cyrl._(
    _root,
  );
  @override
  String get discoveryTimeout => 'Време чекања на откривање (мс)';
  @override
  String get invalidTimeout => 'Унесите цео број милисекунди већи од нуле.';
  @override
  String get useSystemName => 'Користи системски назив';
  @override
  String get generateRandomAlias => 'Генериши назив уређаја';
  @override
  String portWarning({required Object defaultPort}) =>
      'Ако користите други порт, остали уређаји вас можда неће пронаћи. Подразумевани порт: ${defaultPort}.';
  @override
  String get encryption => 'Шифровање';
  @override
  String get multicastGroup => 'Адреса за групно слање';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Ако користите другу адресу за групно слање, остали уређаји вас можда неће пронаћи. Подразумевана адреса: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$sr_Cyrl extends Translations$settingsTab$other$sr {
  _Translations$settingsTab$other$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Остало';
  @override
  String get support => 'Подржите LocalSend';
  @override
  String get donate => 'Донирај';
  @override
  String get privacyPolicy => 'Политика приватности';
  @override
  String get termsOfUse => 'Услови коришћења';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$sr_Cyrl extends Translations$troubleshootPage$firewall$sr {
  _Translations$troubleshootPage$firewall$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Радња није успела. Проверите дозволе или ручно прегледајте подешавања заштитног зида.';
  @override
  String confirm({required Object port}) =>
      'Ова правила дозвољавају долазне TCP и UDP везе на порту ${port} за све мрежне профиле. Windows ће затражити дозволу администратора.';
  @override
  String get preview => 'Прегледај команде заштитног зида';
  @override
  String get symptom => 'Слање ради, али пријем не ради';
  @override
  String solution({required Object port}) => 'Проверите да ли заштитни зид дозвољава апликацији Kaze да прихвата TCP и UDP везе на порту ${port}.';
  @override
  String get openFirewall => 'Отвори подешавања заштитног зида';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$sr_Cyrl extends Translations$troubleshootPage$noDiscovery$sr {
  _Translations$troubleshootPage$noDiscovery$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Уређај није пронађен';
  @override
  String get solution =>
      'Повежите оба уређаја на исту локалну мрежу. Упоредите порт, адресу за групно слање и подешавања шифровања. Са списка уређаја можете се повезати и преко IP адресе.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$sr_Cyrl extends Translations$troubleshootPage$noConnection$sr {
  _Translations$troubleshootPage$noConnection$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ниједан уређај не може да се повеже';
  @override
  String get solution =>
      'Проверите да ли је пријем укључен на оба уређаја. Неке мреже за госте изолују уређаје. Испробајте мрежу која им омогућава да размењују податке.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$sr_Cyrl extends Translations$receiveHistoryPage$entryActions$sr {
  _Translations$receiveHistoryPage$entryActions$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Отвори фајл';
  @override
  String get showInFolder => 'Прикажи у фолдеру';
  @override
  String get info => 'Информације';
  @override
  String get deleteFromHistory => 'Избриши из историје';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$sr_Cyrl extends Translations$deviceDetailsPage$info$sr {
  _Translations$deviceDetailsPage$info$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Име';
  @override
  String get version => 'Верзија';
  @override
  String protocol({required Object version}) => 'Протокол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$sr_Cyrl extends Translations$deviceDetailsPage$channels$sr {
  _Translations$deviceDetailsPage$channels$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Детаљи везе';
  @override
  String get copy => 'Копирај адресу и порт';
  @override
  String get encrypted => 'Шифрована веза';
  @override
  String get unencrypted => 'Нешифрована веза';
  @override
  String get mixed => 'Веза са неким адресама није шифрована';
  @override
  String get unavailable => 'Нема доступне локалне адресе';
  @override
  String get you => 'Ви';
  @override
  String get outgoing => 'Са овог уређаја';
  @override
  String get incoming => 'Са другог уређаја';
  @override
  String get unreachable => 'Повезивање није успело ни на једној адреси';
  @override
  String get works => 'Ради';
  @override
  String get notTested => 'Није тестирана';
  @override
  String get failed => 'Неуспешна';
  @override
  String get notSeen => 'Није уочена';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$sr_Cyrl extends Translations$deviceDetailsPage$logs$sr {
  _Translations$deviceDetailsPage$logs$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Историја веза';
  @override
  String get empty => 'Још нема забележених веза.';
  @override
  String get refresh => 'Освежи историју';
  @override
  String get copy => 'Копирај историју веза';
  @override
  String outbound({required Object protocol, required Object host}) => 'Повезано преко ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Повезивање преко ${protocol} (${host}) није успело: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Долазна веза преко ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Примљена најава (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$sr_Cyrl extends Translations$progressPage$total$sr {
  _Translations$progressPage$total$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$sr_Cyrl title = _Translations$progressPage$total$title$sr_Cyrl._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Фајлова: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Величина: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Брзина: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$sr_Cyrl extends Translations$progressPage$remainingTime$sr {
  _Translations$progressPage$remainingTime$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    m,
    other: '${m} мин',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    h,
    other: '${h} ч',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$sr_Cyrl extends Translations$whatsNewPage$changes$sr {
  _Translations$whatsNewPage$changes$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$sr_Cyrl v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$sr_Cyrl._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$sr_Cyrl extends Translations$dialogs$addFile$sr {
  _Translations$dialogs$addFile$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Додајте у избор';
  @override
  String get content => 'Шта желите додати?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$sr_Cyrl extends Translations$dialogs$openFile$sr {
  _Translations$dialogs$openFile$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отвори фајл';
  @override
  String get content => 'Желите ли да отворите примљени фајл?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$sr_Cyrl extends Translations$dialogs$addressInput$sr {
  _Translations$dialogs$addressInput$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Повежи се са уређајем';
  @override
  String get hashtag => 'Хеш-ознака';
  @override
  String get ip => 'IP адреса';
  @override
  String get recentlyUsed => 'Недавно коришћено: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$sr_Cyrl extends Translations$dialogs$cancelSession$sr {
  _Translations$dialogs$cancelSession$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Зауставити пренос?';
  @override
  String get content => 'Фајлове који нису у потпуности пренети мораћете поново да пошаљете.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$sr_Cyrl extends Translations$dialogs$cannotOpenFile$sr {
  _Translations$dialogs$cannotOpenFile$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Није могуће отворити фајл';
  @override
  String content({required Object file}) => 'Проверите да ли је фајл „${file}“ премештен, преименован или избрисан.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$sr_Cyrl extends Translations$dialogs$encryptionDisabledNotice$sr {
  _Translations$dialogs$encryptionDisabledNotice$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шифровање онемогућено';
  @override
  String get content => 'Кад је шифровање искључено, пренос се одвија преко нешифроване HTTP везе.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$sr_Cyrl extends Translations$dialogs$errorDialog$sr {
  _Translations$dialogs$errorDialog$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$sr_Cyrl extends Translations$dialogs$favoriteDialog$sr {
  _Translations$dialogs$favoriteDialog$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Омиљено';
  @override
  String get noFavorites => 'Још увек нема омиљених уређаја.';
  @override
  String get addFavorite => 'Додај';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$sr_Cyrl extends Translations$dialogs$favoriteDeleteDialog$sr {
  _Translations$dialogs$favoriteDeleteDialog$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Уклони из омиљених';
  @override
  String content({required Object name}) => 'Желите ли да уклоните „${name}“ из омиљених?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$sr_Cyrl extends Translations$dialogs$favoriteEditDialog$sr {
  _Translations$dialogs$favoriteEditDialog$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Уређај је већ међу омиљенима. Сачувајте измене да ажурирате његове податке.';
  @override
  String get titleAdd => 'Додај у омиљене';
  @override
  String get titleEdit => 'Измени омиљени уређај';
  @override
  String get name => 'Назив уређаја';
  @override
  String get auto => '(аутоматски)';
  @override
  String get ip => 'IP адреса';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => 'Унесите цео број између 1 и 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$sr_Cyrl extends Translations$dialogs$fileInfo$sr {
  _Translations$dialogs$fileInfo$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Информације о фајлу';
  @override
  String get fileName => 'Назив фајла:';
  @override
  String get path => 'Путања:';
  @override
  String get size => 'Величина:';
  @override
  String get sender => 'Пошиљалац:';
  @override
  String get time => 'Време:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$sr_Cyrl extends Translations$dialogs$fileNameInput$sr {
  _Translations$dialogs$fileNameInput$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Преименуј фајл';
  @override
  String original({required Object original}) => 'Оригинални назив фајла: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$sr_Cyrl extends Translations$dialogs$historyClearDialog$sr {
  _Translations$dialogs$historyClearDialog$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Обриши историју';
  @override
  String get content => 'Желите ли заиста да очистите читаву историју?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$sr_Cyrl extends Translations$dialogs$localNetworkUnauthorized$sr {
  _Translations$dialogs$localNetworkUnauthorized$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Није могуће отворити подешавања. Ручно проверите дозволе за Kaze.';
  @override
  String get title => 'Дозволи приступ локалној мрежи';
  @override
  String get description =>
      'Да бисте проналазили уређаје у близини и преносили фајлове, у системским подешавањима дозволите апликацији Kaze приступ локалној мрежи.';
  @override
  String get gotoSettings => 'Отвори подешавања';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$sr_Cyrl extends Translations$dialogs$messageInput$sr {
  _Translations$dialogs$messageInput$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Напишите поруку';
  @override
  String get multiline => 'Више редова';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$sr_Cyrl extends Translations$dialogs$noFiles$sr {
  _Translations$dialogs$noFiles$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Није изабран ниједан фајл';
  @override
  String get content => 'Изаберите бар један фајл.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$sr_Cyrl extends Translations$dialogs$noPermission$sr {
  _Translations$dialogs$noPermission$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Нема дозволе';
  @override
  String get content => 'Приступ је одбијен. У подешавањима проверите дозволе за Kaze.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$sr_Cyrl extends Translations$dialogs$notAvailableOnPlatform$sr {
  _Translations$dialogs$notAvailableOnPlatform$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Није доступно';
  @override
  String get content => 'Ова функција је доступна само на:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$sr_Cyrl extends Translations$dialogs$qr$sr {
  _Translations$dialogs$qr$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$sr_Cyrl extends Translations$dialogs$quickActions$sr {
  _Translations$dialogs$quickActions$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Групно преименовање';
  @override
  String get counter => 'Нумерисање';
  @override
  String get prefix => 'Префикс назива';
  @override
  String get padZero => 'Додај водеће нуле';
  @override
  String get sortBeforeCount => 'Прво сортирај по називу';
  @override
  String get random => 'Насумично';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$sr_Cyrl extends Translations$dialogs$quickSaveNotice$sr {
  _Translations$dialogs$quickSaveNotice$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Свако на овој мрежи моћи ће да вам шаље фајлове без потврде.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$sr_Cyrl extends Translations$dialogs$quickSaveFromFavoritesNotice$sr {
  _Translations$dialogs$quickSaveFromFavoritesNotice$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze ће аутоматски прихватати фајлове са омиљених уређаја.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$sr_Cyrl extends Translations$dialogs$pin$sr {
  _Translations$dialogs$pin$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Свако ко отвори линк за преузимање мораће да унесе овај PIN.';
  @override
  String get receiveHint => 'За слање фајлова на овај уређај пошиљаоци ће морати да унесу овај PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Погрешан PIN. Покушајте поново.';
  @override
  String get setTitle => 'Подеси PIN';
  @override
  String get title => 'Унесите PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$sr_Cyrl extends Translations$dialogs$sendModeHelp$sr {
  _Translations$dialogs$sendModeHelp$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Режими слања';
  @override
  String get single => 'Пошаљите на један уређај. По завршетку преноса избор се брише.';
  @override
  String get multiple => 'Задржите избор да бисте садржај послали на још уређаја.';
  @override
  String get link => 'Поделите линк да би други на истој мрежи могли да преузму изабране фајлове у прегледачу.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$sr_Cyrl extends Translations$dialogs$zoom$sr {
  _Translations$dialogs$zoom$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Увећај линк';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$sr_Cyrl extends Translations$settingsTab$general$brightnessOptions$sr {
  _Translations$settingsTab$general$brightnessOptions$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системска';
  @override
  String get dark => 'Тамна';
  @override
  String get light => 'Светла';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$sr_Cyrl extends Translations$settingsTab$general$colorOptions$sr {
  _Translations$settingsTab$general$colorOptions$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системска';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Прилагођено';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$sr_Cyrl extends Translations$settingsTab$general$languageOptions$sr {
  _Translations$settingsTab$general$languageOptions$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системски';
  @override
  String get search => 'Претрага језика';
  @override
  String get noResults => 'Ниједан језик није пронађен';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$sr_Cyrl extends Translations$settingsTab$network$deviceTypes$sr {
  _Translations$settingsTab$network$deviceTypes$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Мобилни уређај';
  @override
  String get desktop => 'Рачунар';
  @override
  String get web => 'Прегледач';
  @override
  String get headless => 'Командна линија';
  @override
  String get server => 'Сервер';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$sr_Cyrl extends Translations$settingsTab$network$networkOptions$sr {
  _Translations$settingsTab$network$networkOptions$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Све';
  @override
  String get filtered => 'Филтриране';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$sr_Cyrl extends Translations$progressPage$total$title$sr {
  _Translations$progressPage$total$title$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Укупан напредак (${time})';
  @override
  String get finishedError => 'Завршено са грешком';
  @override
  String get canceledSender => 'Пошиљалац је отказао';
  @override
  String get canceledReceiver => 'Прималац је отказао';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$sr_Cyrl extends Translations$whatsNewPage$changes$v1_18_0$sr with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$sr_Cyrl._(TranslationsSrCyrl root) : this._root = root, super.internal(root);

  final TranslationsSrCyrl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шифровање више не успорава преносе. Поново је омогућено на овом уређају ако сте га раније искључили.',
    'Захтеви од омиљених се сада аутоматски прихватају. Ово је подразумевано укључено и може се искључити у подешавањима.',
    'На Android-у, преноси се настављају док је апликација у позадини или је екран искључен. На iOS-у, апликација и даље мора остати у првом плану.',
  ];
}
