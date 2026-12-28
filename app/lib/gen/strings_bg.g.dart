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
class TranslationsBg extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsBg({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.bg,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <bg>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsBg _root = this; // ignore: unused_field

  @override
  TranslationsBg $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsBg(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$bg safety = _Translations$safety$bg._(_root);
  @override
  late final _Translations$failures$bg failures = _Translations$failures$bg._(_root);
  @override
  late final _Translations$general$bg general = _Translations$general$bg._(_root);
  @override
  late final _Translations$receiveTab$bg receiveTab = _Translations$receiveTab$bg._(_root);
  @override
  late final _Translations$favoriteDevices$bg favoriteDevices = _Translations$favoriteDevices$bg._(_root);
  @override
  late final _Translations$sendTab$bg sendTab = _Translations$sendTab$bg._(_root);
  @override
  late final _Translations$settingsTab$bg settingsTab = _Translations$settingsTab$bg._(_root);
  @override
  late final _Translations$troubleshootPage$bg troubleshootPage = _Translations$troubleshootPage$bg._(_root);
  @override
  late final _Translations$networkInterfacesPage$bg networkInterfacesPage = _Translations$networkInterfacesPage$bg._(_root);
  @override
  late final _Translations$receiveHistoryPage$bg receiveHistoryPage = _Translations$receiveHistoryPage$bg._(_root);
  @override
  late final _Translations$apkPickerPage$bg apkPickerPage = _Translations$apkPickerPage$bg._(_root);
  @override
  late final _Translations$deviceDetailsPage$bg deviceDetailsPage = _Translations$deviceDetailsPage$bg._(_root);
  @override
  late final _Translations$verifyPage$bg verifyPage = _Translations$verifyPage$bg._(_root);
  @override
  late final _Translations$receivePage$bg receivePage = _Translations$receivePage$bg._(_root);
  @override
  late final _Translations$receiveOptionsPage$bg receiveOptionsPage = _Translations$receiveOptionsPage$bg._(_root);
  @override
  late final _Translations$sendPage$bg sendPage = _Translations$sendPage$bg._(_root);
  @override
  late final _Translations$progressPage$bg progressPage = _Translations$progressPage$bg._(_root);
  @override
  late final _Translations$webSharePage$bg webSharePage = _Translations$webSharePage$bg._(_root);
  @override
  late final _Translations$webReceivePage$bg webReceivePage = _Translations$webReceivePage$bg._(_root);
  @override
  late final _Translations$aboutPage$bg aboutPage = _Translations$aboutPage$bg._(_root);
  @override
  late final _Translations$donationPage$bg donationPage = _Translations$donationPage$bg._(_root);
  @override
  late final _Translations$diagnostics$bg diagnostics = _Translations$diagnostics$bg._(_root);
  @override
  late final _Translations$changelogPage$bg changelogPage = _Translations$changelogPage$bg._(_root);
  @override
  late final _Translations$whatsNewPage$bg whatsNewPage = _Translations$whatsNewPage$bg._(_root);
  @override
  late final _Translations$dialogs$bg dialogs = _Translations$dialogs$bg._(_root);
  @override
  late final _Translations$sanitization$bg sanitization = _Translations$sanitization$bg._(_root);
  @override
  late final _Translations$tray$bg tray = _Translations$tray$bg._(_root);
  @override
  late final _Translations$web$bg web = _Translations$web$bg._(_root);
  @override
  late final _Translations$assetPicker$bg assetPicker = _Translations$assetPicker$bg._(_root);
}

// Path: safety
class _Translations$safety$bg extends Translations$safety$en {
  _Translations$safety$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Непроверено устройство';
  @override
  String get review => 'Проверете източника, преди да приемете';
  @override
  String get manual => 'Отворете от файловия мениджър';
  @override
  String get manualHint => 'Kaze запази файла, но няма да го стартира. Проверете името и източника му, преди да го отворите.';
}

// Path: failures
class _Translations$failures$bg extends Translations$failures$en {
  _Translations$failures$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Историята не бе обновена. Опитайте отново.';
  @override
  String get deviceName => 'Името на устройството не бе открито. Въведете име или генерирайте ново.';
  @override
  String get setting => 'Настройката не бе запазена. Опитайте отново.';
  @override
  String get pinLimit => 'Преди да изпратите отново, помолете получателя да провери ПИН кода и да рестартира получаването.';
  @override
  String get clipboardRead => 'Клипбордът не може да бъде прочетен. Копирайте отново и опитайте пак.';
  @override
  String get clipboardWrite => 'Клипбордът не бе обновен';
  @override
  String get clipboardWriteHint => 'Данните са получени в Kaze. Копирайте ги от прозореца за прехвърляне.';
  @override
  String get clipboardRevoked =>
      'Синхронизирането на клипборда с това устройство е изключено. Започнете ново прехвърляне, за да изпратите по обичайния начин.';
  @override
  String get clipboardMissing => 'Копираният файл вече не е достъпен. Копирайте го отново.';
  @override
  String get unreachable => 'Няма връзка с устройството на получателя';
  @override
  String get unreachableHint => 'Свържете двете устройства към една и съща мрежа. Отворете Kaze на другото устройство и включете получаването.';
  @override
  String get address => 'Няма връзка с това устройство';
  @override
  String get addressHint => 'Проверете адреса и порта и се уверете, че другото устройство е готово да получава файлове.';
  @override
  String get localAddress => 'Това е адресът на вашето устройство';
  @override
  String get localAddressHint => 'Въведете адреса на устройството, с което искате да се свържете.';
  @override
  String get identity => 'Устройството не бе потвърдено';
  @override
  String get identityHint => 'Сверете данните за устройството с другия човек и изберете устройството отново.';
  @override
  String get timeout => 'Времето за свързване изтече';
  @override
  String get timeoutHint => 'Проверете връзката и на двете устройства и опитайте отново.';
  @override
  String get interrupted => 'Прехвърлянето бе прекъснато';
  @override
  String get interruptedHint =>
      'Проверете кои файлове сте получили. След възстановяване на връзката подателят може да изпрати липсващите файлове отново.';
  @override
  String get busy => 'Предишното прехвърляне още приключва';
  @override
  String get busyHint => 'Опитайте отново след малко.';
  @override
  String get expired => 'Срокът на заявката изтече';
  @override
  String get expiredHint => 'Помолете подателя да изпрати файловете отново.';
  @override
  String get checksum => 'Файлът не премина проверката';
  @override
  String get checksumHint => 'Получените данни не съвпадат с оригиналния файл. Прехвърлете го отново.';
  @override
  String get storage => 'Недостатъчно място';
  @override
  String get storageHint => 'Освободете място или изберете друга папка, след което помолете подателя да изпрати отново липсващите файлове.';
  @override
  String get save => 'Файлът не бе запазен';
  @override
  String get saveHint => 'Проверете целевата папка и правата за запис, след което помолете подателя да опита отново.';
  @override
  String get unreadable => 'Файлът не може да бъде прочетен';
  @override
  String get unreadableHint => 'Проверете дали файлът все още е там и го изберете отново.';
  @override
  String get send => 'Изпращането не завърши';
  @override
  String get sendHint => 'Проверете избраните файлове и устройството на получателя и опитайте отново.';
  @override
  String get receive => 'Получаването не завърши';
  @override
  String get receiveHint => 'Проверете целевата папка и мрежовата връзка, след което помолете подателя да опита отново.';
  @override
  String get notSent => 'Не е изпратено';
  @override
  String get notReceived => 'Не е получено';
  @override
  String get unconfirmed => 'Доставката не бе потвърдена';
  @override
  String get unconfirmedHint => 'Преди да изпратите отново, проверете дали файловете са на устройството на получателя.';
  @override
  String get startup => 'Kaze не успя да се стартира';
  @override
  String get startupHint => 'Затворете Kaze и го отворете отново.';
  @override
  String get receiver => 'Получаването не стартира. Проверете настройките на мрежата и порта и опитайте отново.';
  @override
  String get folder => 'Папката не се отваря. Проверете дали все още е там.';
  @override
  String get gallery => 'Снимките не се отварят. За да видите запазените файлове, отворете галерията.';
  @override
  String get destination => 'Не може да се записва в тази папка. Изберете друга.';
  @override
  String get copy => 'Копирането в клипборда не успя. Опитайте отново.';
  @override
  String get openLink => 'Връзката не се отваря. Проверете адреса или го копирайте в браузъра.';
  @override
  String get logs => 'Историята на връзките не се зареди';
  @override
  String get refreshLogs => 'Обновяването не успя. Показани са предишните записи.';
  @override
  String get shareLink => 'Проверете мрежата и се уверете, че получаването е включено. Опитайте отново.';
  @override
  String get share => 'Споделянето не успя. Изберете отново файловете или устройството.';
  @override
  String get favorite => 'Списъкът с любими не бе обновен. Опитайте отново.';
  @override
  String get nickname => 'Псевдонимът не бе запазен. Опитайте отново.';
  @override
  String get summary => 'Прехвърлянето е непълно';
}

// Path: general
class _Translations$general$bg extends Translations$general$en {
  _Translations$general$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Приеми';
  @override
  String get accepted => 'Прието';
  @override
  String get add => 'Добави';
  @override
  String get advanced => 'Разширено';
  @override
  String get cancel => 'Отказ';
  @override
  String get close => 'Затвори';
  @override
  String get confirm => 'Потвърди';
  @override
  String get continueStr => 'Продължи';
  @override
  String get copy => 'Копирай';
  @override
  String get copiedToClipboard => 'Копирано в клипборда';
  @override
  String get decline => 'Откажи';
  @override
  String get done => 'Готово';
  @override
  String get delete => 'Изтрий';
  @override
  String get edit => 'Редактирай';
  @override
  String get error => 'Грешка';
  @override
  String get example => 'Пример';
  @override
  String get files => 'Файлове';
  @override
  String get finished => 'Завършено';
  @override
  String get hide => 'Скрий';
  @override
  String get off => 'Изключено';
  @override
  String get offline => 'Офлайн';
  @override
  String get on => 'Включено';
  @override
  String get online => 'Онлайн';
  @override
  String get open => 'Отвори';
  @override
  String get queue => 'Опашка';
  @override
  String get quickSave => 'Бързо запазване';
  @override
  String get quickSaveFromFavorites => 'Бързо запазване от любими устройства';
  @override
  String get renamed => 'Преименуван';
  @override
  String get reset => 'Отмяна на промените';
  @override
  String get restart => 'Рестартирай';
  @override
  String get settings => 'Настройки';
  @override
  String get skipped => 'Пропуснато';
  @override
  String get start => 'Започни';
  @override
  String get stop => 'Спри';
  @override
  String get save => 'Запази';
  @override
  String get unchanged => 'Непроменено';
  @override
  String get unknown => 'Неизвестно';
  @override
  String get noItemInClipboard => 'Клипбордът е празен.';
}

// Path: receiveTab
class _Translations$receiveTab$bg extends Translations$receiveTab$en {
  _Translations$receiveTab$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Получаване';
  @override
  late final _Translations$receiveTab$infoBox$bg infoBox = _Translations$receiveTab$infoBox$bg._(_root);
  @override
  late final _Translations$receiveTab$quickSave$bg quickSave = _Translations$receiveTab$quickSave$bg._(_root);
  @override
  String get link => 'Получаване чрез връзка';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$bg extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Любими';
  @override
  String get other => 'Други устройства';
  @override
  String get missing => 'Не е открито';
  @override
  String offlineGroup({required Object n}) => 'Недостъпни любими устройства (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Неуспешно свързване с ${n} устройства';
  @override
  String get reconnect => 'Свържи отново';
  @override
  String get refresh => 'Потърси отново недостъпните любими устройства';
  @override
  String get remembered => 'След възстановяване на връзката устройството пак ще е избрано';
  @override
  String get connect => 'Свържи';
  @override
  String get save => 'Добави и към любими';
  @override
  String get update => 'Обнови и избери';
  @override
  String get removeFavorite => 'Премахни от любими';
  @override
  String get ipRequired => 'Въведете IP адрес.';
  @override
  String get sticky => 'При повторно свързване Kaze проверява дали устройството е същото, дори ако адресът е променен.';
  @override
  String get fullAddress => 'Въведи целия IP адрес';
  @override
  String get shortAddress => 'Въведи само последното число';
  @override
  String get editAddress => 'Промени адреса';
  @override
  String get saveAndSelect => 'Запази и избери';
  @override
  String get check => 'Провери устройството';
  @override
  String get checkHint => 'Проверете името и адреса на устройството, преди да го добавите към любими.';
  @override
  String get updateHint => 'Устройството вече е в любими. При обновяване на адреса псевдонимът му се запазва.';
}

// Path: sendTab
class _Translations$sendTab$bg extends Translations$sendTab$en {
  _Translations$sendTab$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Няма достатъчно място за избраните елементи. Освободете място на това устройство и опитайте отново.';
  @override
  String get readFailed => 'Избраните елементи не могат да бъдат прочетени. Проверете дали са достъпни и ги изберете отново.';
  @override
  String get mediaFailed => 'Галерията не се отваря. Опитайте отново или изберете файл.';
  @override
  late final _Translations$sendTab$mobile$bg mobile = _Translations$sendTab$mobile$bg._(_root);
  @override
  String get ready => 'Готовност за получаване';
  @override
  String get startingReceiver => 'Стартиране на получаването';
  @override
  String get replaceContent => 'Замени избраното';
  @override
  String get dropToReplace => 'Пуснете, за да замените избраното';
  @override
  String get noDevices => 'Няма устройства наблизо';
  @override
  String get chooseDevice => 'Избор на устройство';
  @override
  String get connectByIp => 'Свързване по IP';
  @override
  String get preparingShare => 'Подготовка за споделяне';
  @override
  String get connecting => 'Свързване с устройството';
  @override
  String get scanning => 'Търсене на устройства наблизо…';
  @override
  String get discoveryHint => 'Отворете Kaze на двете устройства и ги свържете към една и съща мрежа.';
  @override
  String sendTo({required Object device}) => 'Изпрати до ${device}';
  @override
  String get ipSuffix => 'Последен октет';
  @override
  String get dropHere => 'Пуснете файлове или папки тук';
  @override
  String get selectFiles => 'Избор на файлове';
  @override
  String get receiveHere => 'Получаване на следващата група тук';
  @override
  String get currentBatch => 'Последно получени';
  @override
  String get nextBatch => 'Следващата група ще се запази в';
  @override
  String get restoreFolder => 'Използвай папката по подразбиране';
  @override
  String get invalidFolder => 'Изберете една съществуваща папка за следващото прехвърляне.';
  @override
  String get shareFailed => 'Някои споделени файлове не се отварят. Изберете ги отново в Kaze.';
  @override
  String get pickerFailed => 'Системният прозорец за избор не се отваря. Опитайте да споделите файловете с Kaze от файловия мениджър.';
  @override
  String get unreadableSelection => 'Някои избрани файлове не могат да бъдат прочетени. Изберете ги отново.';
  @override
  String get cameraFailed => 'Снимането не успя. Опитайте отново или изберете снимка от „Албуми“.';
  @override
  String get transfers => 'Прехвърляния';
  @override
  String get chooseContent => 'Какво да се изпрати?';
  @override
  String get transfer => 'Прехвърляне';
  @override
  String get attribution => 'Cedarflake самостоятелно поддържа Kaze, което е базирано на LocalSend.';
  @override
  String get title => 'Изпрати';
  @override
  late final _Translations$sendTab$selection$bg selection = _Translations$sendTab$selection$bg._(_root);
  @override
  late final _Translations$sendTab$picker$bg picker = _Translations$sendTab$picker$bg._(_root);
  @override
  String get shareIntentInfo => 'Можете също да използвате функцията „Споделяне“ на вашето мобилно устройство, за да избирате файлове по-лесно.';
  @override
  String get nearbyDevices => 'Устройства в близост';
  @override
  String get thisDevice => 'Това устройство';
  @override
  String get scan => 'Търсене на устройства';
  @override
  String get manualSending => 'Изпрати ръчно';
  @override
  String get sendMode => 'Режим на изпращане';
  @override
  late final _Translations$sendTab$sendModes$bg sendModes = _Translations$sendTab$sendModes$bg._(_root);
  @override
  String get sendModeHelp => 'Обяснение';
  @override
  String get help => 'Проверете дали двете устройства са в една и съща мрежа.';
  @override
  String get placeItems => 'Поставете елементи за споделяне.';
}

// Path: settingsTab
class _Translations$settingsTab$bg extends Translations$settingsTab$en {
  _Translations$settingsTab$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Настройки';
  @override
  late final _Translations$settingsTab$general$bg general = _Translations$settingsTab$general$bg._(_root);
  @override
  late final _Translations$settingsTab$receive$bg receive = _Translations$settingsTab$receive$bg._(_root);
  @override
  late final _Translations$settingsTab$send$bg send = _Translations$settingsTab$send$bg._(_root);
  @override
  late final _Translations$settingsTab$network$bg network = _Translations$settingsTab$network$bg._(_root);
  @override
  late final _Translations$settingsTab$other$bg other = _Translations$settingsTab$other$bg._(_root);
  @override
  String get advancedSettings => 'Разширени настройки';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$bg extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отстраняване на неизправност';
  @override
  String get subTitle => 'Сравнете тези настройки на двете устройства.';
  @override
  String get solution => 'Решение:';
  @override
  String get fixButton => 'Разреши входящите връзки';
  @override
  late final _Translations$troubleshootPage$firewall$bg firewall = _Translations$troubleshootPage$firewall$bg._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$bg noDiscovery = _Translations$troubleshootPage$noDiscovery$bg._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$bg noConnection = _Translations$troubleshootPage$noConnection$bg._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$bg extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мрежови интерфейси';
  @override
  String get info =>
      'По подразбиране Kaze използва всички достъпни мрежи. Изберете кои да изключите и рестартирайте получаването, за да приложите промените.';
  @override
  String get preview => 'Преглед';
  @override
  String get whitelist => 'Бял списък';
  @override
  String get blacklist => 'Черен списък';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$bg extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Частично завършено';
  @override
  String get timedOut => 'Времето изтече';
  @override
  String get declined => 'Отказано';
  @override
  String get withdrawn => 'Оттеглено';
  @override
  String get canceled => 'Отменено';
  @override
  String get failed => 'Неуспешно';
  @override
  String get clipboardFile => 'Файл от клипборда';
  @override
  String get clipboardExpired => 'Срокът за съхранение на файла от клипборда изтече';
  @override
  String get earlier => 'По-стари записи';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
    n,
    one: '${n} елемент',
    other: '${n} елемента',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
    n,
    one: '${n} прехвърляне',
    other: '${n} прехвърляния',
  );
  @override
  String get title => 'История';
  @override
  String get openFolder => 'Отвори папка';
  @override
  String get deleteHistory => 'Изтриване на историята';
  @override
  String get empty => 'Все още няма прехвърляния';
  @override
  String get hint => 'Тук ще се показват изпратените и получените файлове и съобщения.';
  @override
  String get disabledHint => 'За да записвате новите прехвърляния, включете „Запази в история“ в настройките.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$bg entryActions = _Translations$receiveHistoryPage$entryActions$bg._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$bg extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Приложения (APK)';
  @override
  String get excludeSystemApps => 'Изключване на системни приложения';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Изключване на приложения, които не могат да се стартират';
  @override
  String get filters => 'Филтриране на приложения';
  @override
  String get noResults => 'Няма съответстващи приложения';
  @override
  String get loadFailed => 'Списъкът с приложения не се зареди';
  @override
  String apps({required Object n}) => 'Приложения: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$bg extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Синхронизиране на клипборда';
  @override
  String get clipboardSyncHint =>
      'Когато синхронизирането е включено и на двете устройства, изпращането от клипборда заменя съдържанието му на другото устройство. Kaze пази файловете 24 часа.';
  @override
  String get clipboardNotSaved => 'Настройката не бе запазена. Синхронизирането е изключено.';
  @override
  String get clipboardRevokePending => 'Засега синхронизирането е изключено. Опитайте да запазите настройката отново, преди да рестартирате Kaze.';
  @override
  String get clipboardUnavailable => 'Необходима е потвърдена шифрована връзка.';
  @override
  String get title => 'Данни за устройството';
  @override
  String get nickname => 'Псевдоним';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Вижда се само на това устройство. Оставете полето празно, за да използвате името на устройството.';
  @override
  String get favorite => 'Любимо';
  @override
  String get verify => 'Потвърди самоличността на устройството';
  @override
  String get verifyHint => 'Проверете дали иконите или цифровите отпечатъци съвпадат на двете устройства.';
  @override
  late final _Translations$deviceDetailsPage$info$bg info = _Translations$deviceDetailsPage$info$bg._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$bg channels = _Translations$deviceDetailsPage$channels$bg._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$bg logs = _Translations$deviceDetailsPage$logs$bg._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$bg extends Translations$verifyPage$en {
  _Translations$verifyPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Проверка';
  @override
  String get icons => 'Икони';
  @override
  String get text => 'Текст';
  @override
  String get question => 'Изглежда ли по същия начин на другото устройство?';
}

// Path: receivePage
class _Translations$receivePage$bg extends Translations$receivePage$en {
  _Translations$receivePage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Получаването не бе потвърдено. Рестартирайте получаването на файлове и помолете подателя да опита отново.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
    n,
    one: 'иска да ви изпрати ${n} файл',
    other: 'иска да ви изпрати ${n} файла',
  );
  @override
  String get subTitleMessage => 'ви изпрати съобщение:';
  @override
  String get subTitleLink => 'ви изпрати връзка:';
  @override
  String get canceled => 'Подателят е отменил заявката.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$bg extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Няма да бъде получено';
  @override
  String selected({required Object selected, required Object total}) => 'Избрани: ${selected} от ${total}';
  @override
  String get title => 'Опции за получаване';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Папка на приложението';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Изключва се автоматично, защото има папки.';
}

// Path: sendPage
class _Translations$sendPage$bg extends Translations$sendPage$en {
  _Translations$sendPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Изчисляване на контролна сума (${curr} / ${n})';
  @override
  String get waiting => 'Изчакване на получателя';
  @override
  String get rejected => 'Получателят е отхвърлил заявката.';
  @override
  String get tooManyAttempts => 'Твърде много опити за въвеждане на ПИН код';
  @override
  String get busy => 'Получателят е зает с друга заявка.';
}

// Path: progressPage
class _Translations$progressPage$bg extends Translations$progressPage$en {
  _Translations$progressPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Файловете са получени';
  @override
  String get sent => 'Файловете са изпратени';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
    n,
    one: '${n} файл',
    other: '${n} файла',
  );
  @override
  String get retry => 'Опитай отново';
  @override
  String get titleSending => 'Изпращане на файлове';
  @override
  String get titleReceiving => 'Получаване на файлове';
  @override
  String get savedToGallery => 'Запазено в галерията';
  @override
  late final _Translations$progressPage$total$bg total = _Translations$progressPage$total$bg._(_root);
  @override
  late final _Translations$progressPage$remainingTime$bg remainingTime = _Translations$progressPage$remainingTime$bg._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$bg extends Translations$webSharePage$en {
  _Translations$webSharePage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Споделете чрез връзка';
  @override
  String get loading => 'Подготовка на връзката за изтегляне';
  @override
  String get stopping => 'Спиране на споделянето чрез връзка';
  @override
  String get error => 'Връзката за изтегляне не бе създадена';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
    n,
    one: 'Отворете тази връзка в браузъра',
    other: 'Отворете една от тези връзки в браузъра',
  );
  @override
  String get requests => 'Заявки';
  @override
  String get noRequests => 'Все още няма заявки.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Автоматично приемане на заявки';
  @override
  String get requirePin => 'Изискване на ПИН код';
  @override
  String pinHint({required Object pin}) => 'ПИН код: ${pin}';
  @override
  String get encryptionHint => 'Kaze използва самоподписан сертификат. Браузърът може да поиска потвърждение.';
  @override
  String pendingRequests({required Object n}) => 'Чакащи заявки: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$bg extends Translations$webReceivePage$en {
  _Translations$webReceivePage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Получаване чрез връзка';
}

// Path: aboutPage
class _Translations$aboutPage$bg extends Translations$aboutPage$en {
  _Translations$aboutPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'За Kaze';
  @override
  List<String> get description => [
    'Kaze прехвърля файлове, папки и текст между устройства в една и съща локална мрежа. Не са нужни акаунт или интернет връзка.',
  ];
  @override
  String get author => 'Автор';
  @override
  String get contributors => 'Сътрудници';
  @override
  String get packagers => 'Опаковчици';
  @override
  String get translators => 'Преводачи';
  @override
  String get licenses => 'Лицензи за софтуер с отворен код';
  @override
  String get diagnostics => 'Диагностика';
  @override
  String get project => 'Kaze в GitHub';
  @override
  String get credits => 'Автори на LocalSend';
}

// Path: donationPage
class _Translations$donationPage$bg extends Translations$donationPage$en {
  _Translations$donationPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Дарение';
  @override
  String get info =>
      'LocalSend е безплатен, с отворен код и без никакви реклами. Ако харесвате приложението, можете да подкрепите разработката с дарение.';
  @override
  String donate({required Object amount}) => 'Дарение ${amount}';
  @override
  String get thanks => 'Благодаря много!';
  @override
  String get restore => 'Възстановяване на покупка';
}

// Path: diagnostics
class _Translations$diagnostics$bg extends Translations$diagnostics$en {
  _Translations$diagnostics$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Режим за отстраняване на грешки';
  @override
  String get portableMode => 'Преносим режим';
  @override
  String get executable => 'Път до изпълнимия файл';
  @override
  String get workingDirectory => 'Работна папка';
  @override
  String get settingsPath => 'Файл с настройки';
  @override
  String get arguments => 'Параметри при стартиране';
  @override
  String get discovery => 'Откриване на устройства';
  @override
  String get httpLogs => 'HTTP дневници';
  @override
  String get copyLogs => 'Копиране на всички дневници';
  @override
  String get clearLogs => 'Изчистване на дневниците';
  @override
  String get clearSettings => 'Изчистване на настройките';
  @override
  String get clearWarning => 'Настройките, любимите, историята и идентичността на устройството ще бъдат изтрити. След това рестартирайте Kaze.';
  @override
  String get resetIdentity => 'Нулиране на идентичността';
  @override
  String get resetWarning => 'Kaze ще създаде нова идентичност за това устройство. Останалите устройства ще трябва да я потвърдят отново.';
  @override
  String get fingerprint => 'Отпечатък на сертификата (SHA-256)';
  @override
  String get certificate => 'Сертификат';
  @override
  String get publicKey => 'Публичен ключ';
}

// Path: changelogPage
class _Translations$changelogPage$bg extends Translations$changelogPage$en {
  _Translations$changelogPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Дневникът на промените не се зареди.';
  @override
  String get translation => 'Превод';
  @override
  String get mobile => 'Мобилни устройства';
  @override
  String get desktop => 'Компютри';
  @override
  String get breaking => 'Несъвместима промяна';
  @override
  String get other => 'Други промени';
  @override
  String get fixes => 'Поправки на грешки';
  @override
  String get performance => 'Производителност';
  @override
  String get security => 'Сигурност';
  @override
  String get features => 'Нови възможности';
  @override
  String get title => 'Дневник на промените';
  @override
  String get preview => 'Предварителна версия на Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Изберете във файловия мениджър папка за следващата група входящи файлове.',
      'Споделете файлове от приложение за Android или ги изберете в Kaze и ги изпратете до няколко устройства.',
      'Kaze запазва първоначалното време на промяна на файла, ако източникът и местоназначението го поддържат.',
    ],
    '0.1.0-beta.1': [
      'Любимите устройства се виждат и когато са офлайн. Файловете се изпращат само до избраните устройства, които са онлайн.',
      'При свързване чрез IP адрес изберете звездата, за да проверите устройството и да го добавите в любими.',
      'На телефона или таблета докоснете стрелката до получателя, за да смените устройството. Изборът на файлове се запазва.',
      'Ако някои споделени файлове не могат да се отворят, Kaze ще ви уведоми. Останалите остават готови за изпращане.',
    ],
    '0.1.0-alpha.8': [
      'На телефона докоснете иконата на устройството горе, за да видите данните за мрежата или да включите или изключите получаването.',
      'На всяко устройство отворете данните за другото и включете „Синхронизиране на клипборда“. От „Клипборд“ изпратете текст или поддържани файлове, след което ги поставете на другото устройство. Самото копиране не изпраща нищо.',
      'В Windows от менюто за получаване можете да проверите или отмените избора на папка за следващата група. Папката по подразбиране не се променя.',
      'Отворете прехвърляне в историята, за да видите кои файлове са пристигнали, дори ако прехвърлянето е отменено или е получена само част от тях.',
      'При неуспешно прехвърляне Kaze вече обяснява какво се е случило и какво можете да направите.',
      'Изтеглете самостоятелния Kaze CLI за Windows, macOS или Linux, за да изпращате файлове, папки и текст от терминал.',
    ],
    '0.1.0-alpha.7': [
      'На таблет с един панел избирайте файлове и мултимедия над списъка с устройства. Устройствата наблизо се показват под бутоните, щом се свържат.',
      'В изгледа с два панела докоснете реда на устройството, за да го изберете. Използвайте звездата за любими, а бутона за информация за подробности.',
      'На таблет с два панела докоснете „Изпрати“, преди да изберете устройство. Изберете едно или повече устройства или затворете панела с получатели, за да запазите черновата.',
      'При завъртане на таблета избраните файлове и получатели се запазват дори при отворен списък с любими.',
    ],
    '0.1.0-alpha.6': [
      'На компютър щракнете върху „Изпрати“, за да изберете едно или повече устройства. Ако вече са избрани, прехвърлянето започва веднага. Kaze помни избора за следващата група.',
      'На компютър щракнете върху реда на устройството, за да го изберете. Със звездата и бутона за информация управлявате любими и преглеждате данни, без да променяте избора.',
      'Екраните с данни за устройството, история и настройки вече използват еднакви преходи и спазват настройката за намалено движение.',
      'Следете напредъка на всеки файл. Когато затворите резултатите, неизпратените файлове остават избрани.',
      'Отворете прехвърляне в историята, за да видите файловете му. Старите записи за получаване без номер на група се показват отделно.',
      'В Android можете да запазвате получените файлове в системната папка „Изтегляния“. Снимките, споделени от галерията, запазват времето на промяна, когато е налично.',
      'От споделена връзка можете да изтеглите избрани файлове или цялата група като ZIP архив.',
      'Изберете APK за вашето устройство с Android, за да изтеглите по-малка актуализация.',
    ],
    '0.1.0-alpha.5': [
      'Потърсете новата икона с бурундук на компютъра и телефона.',
      'Опитайте кестенявата палитра в светъл или тъмен режим. В „Настройки → Цвят“ изберете Kaze вместо системния или собствения си цвят.',
      'В Android бурундукът се появява и на тематичните икони, в бързите настройки и в известията за прехвърляне.',
      'В macOS предишният резултат изчезва от иконата в Dock, когато затворите резултатите или започнете ново прехвърляне.',
    ],
    '0.1.0-alpha.4': [
      'При хоризонтален екран на телефона файловете и устройствата наблизо се виждат едни до други. Бутонът за изпращане остава достъпен при превъртане.',
      'При завъртане на таблета или преоразмеряване на разделения изглед изборът на файлове и устройства се запазва. В широки прозорци се виждат два панела.',
      'Разглеждайте снимките, споделени от Android, докато миниатюрите се зареждат във фонов режим.',
      'При затваряне на панела за споделяне вече не се показва за миг друго устройство или празен екран на Kaze.',
      'При преглед на входящи файлове дългите имена остават на един ред.',
    ],
    '0.1.0-alpha.3': [
      'Следете напредъка на екрана за прехвърляне и отворете целевата папка от реда на устройството.',
      'Преглеждайте входящите файлове, съобщения и връзки на същия екран. След това се връщате към предишния избор.',
      'Когато споделяте от друго приложение за Android, то остава видимо зад панела на Kaze.',
      'Във файловия мениджър на Windows ще намерите Kaze в менюто „Изпрати до“.',
    ],
    '0.1.0-alpha.2': [
      'При преоразмеряване, увеличаване и възстановяване на прозореца на компютъра устройствата наблизо и избраните файлове остават едни до други.',
      'В настройките включете „Запомни размера и позицията на прозореца“, за да отваряте Kaze с последния нормален размер на прозореца.',
    ],
    '0.1.0-alpha.1': [
      'Изпращайте файлове от компютъра или изберете папка за следващата група входящи файлове.',
      'Споделете от приложение на телефона, проверете избраното и посочете едно или повече устройства.',
      'Първоначалното време на промяна на файловете се запазва, ако източникът и местоназначението го поддържат.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$bg extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Какво е новото във версия ${version}';
  @override
  late final _Translations$whatsNewPage$changes$bg changes = _Translations$whatsNewPage$changes$bg._(_root);
}

// Path: dialogs
class _Translations$dialogs$bg extends Translations$dialogs$en {
  _Translations$dialogs$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$bg addFile = _Translations$dialogs$addFile$bg._(_root);
  @override
  late final _Translations$dialogs$openFile$bg openFile = _Translations$dialogs$openFile$bg._(_root);
  @override
  late final _Translations$dialogs$addressInput$bg addressInput = _Translations$dialogs$addressInput$bg._(_root);
  @override
  late final _Translations$dialogs$cancelSession$bg cancelSession = _Translations$dialogs$cancelSession$bg._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$bg cannotOpenFile = _Translations$dialogs$cannotOpenFile$bg._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$bg encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$bg._(_root);
  @override
  late final _Translations$dialogs$errorDialog$bg errorDialog = _Translations$dialogs$errorDialog$bg._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$bg favoriteDialog = _Translations$dialogs$favoriteDialog$bg._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$bg favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$bg._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$bg favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$bg._(_root);
  @override
  late final _Translations$dialogs$fileInfo$bg fileInfo = _Translations$dialogs$fileInfo$bg._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$bg fileNameInput = _Translations$dialogs$fileNameInput$bg._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$bg historyClearDialog = _Translations$dialogs$historyClearDialog$bg._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$bg localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$bg._(_root);
  @override
  late final _Translations$dialogs$messageInput$bg messageInput = _Translations$dialogs$messageInput$bg._(_root);
  @override
  late final _Translations$dialogs$noFiles$bg noFiles = _Translations$dialogs$noFiles$bg._(_root);
  @override
  late final _Translations$dialogs$noPermission$bg noPermission = _Translations$dialogs$noPermission$bg._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$bg notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$bg._(_root);
  @override
  late final _Translations$dialogs$qr$bg qr = _Translations$dialogs$qr$bg._(_root);
  @override
  late final _Translations$dialogs$quickActions$bg quickActions = _Translations$dialogs$quickActions$bg._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$bg quickSaveNotice = _Translations$dialogs$quickSaveNotice$bg._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$bg quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$bg._(_root);
  @override
  late final _Translations$dialogs$pin$bg pin = _Translations$dialogs$pin$bg._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$bg sendModeHelp = _Translations$dialogs$sendModeHelp$bg._(_root);
  @override
  late final _Translations$dialogs$zoom$bg zoom = _Translations$dialogs$zoom$bg._(_root);
}

// Path: sanitization
class _Translations$sanitization$bg extends Translations$sanitization$en {
  _Translations$sanitization$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Името на файла не може да бъде празно';
  @override
  String get invalid => 'Името на файла съдържа невалидни знаци';
}

// Path: tray
class _Translations$tray$bg extends Translations$tray$en {
  _Translations$tray$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Изход от Kaze';
  @override
  String get closeWindows => 'Изход';
}

// Path: web
class _Translations$web$bg extends Translations$web$en {
  _Translations$web$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Въведете ПИН код';
  @override
  String get invalidPin => 'Невалиден ПИН код';
  @override
  String get tooManyAttempts => 'Твърде много опити';
  @override
  String get rejected => 'Отхвърлено';
  @override
  String get files => 'Файлове';
  @override
  String get fileName => 'Име на файл';
  @override
  String get size => 'Размер';
}

// Path: assetPicker
class _Translations$assetPicker$bg extends Translations$assetPicker$en {
  _Translations$assetPicker$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Потвърди';
  @override
  String get cancel => 'Отказ';
  @override
  String get edit => 'Редактирай';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Неуспешно зареждане';
  @override
  String get original => 'Произход';
  @override
  String get preview => 'Преглед';
  @override
  String get select => 'Избери';
  @override
  String get emptyList => 'Празен списък';
  @override
  String get unSupportedAssetType => 'Неподдържан тип файл.';
  @override
  String get unableToAccessAll => 'Няма достъп до всички файлове на устройството';
  @override
  String get viewingLimitedAssetsTip => 'Преглеждайте само файлове и албуми, достъпни за приложението.';
  @override
  String get changeAccessibleLimitedAssets => 'Щракнете, за да актуализирате достъпните файлове';
  @override
  String get accessAllTip =>
      'Приложението има достъп само до някои файлове на устройството. Отидете в системните настройки и разрешете на приложението достъп до всички медии на устройството.';
  @override
  String get goToSystemSettings => 'Отидете в системните настройки';
  @override
  String get accessLimitedAssets => 'Продължете с ограничен достъп';
  @override
  String get accessiblePathName => 'Достъпни файлове';
  @override
  String get sTypeAudioLabel => 'Аудио';
  @override
  String get sTypeImageLabel => 'Изображение';
  @override
  String get sTypeVideoLabel => 'Видео';
  @override
  String get sTypeOtherLabel => 'Друга медия';
  @override
  String get sActionPlayHint => 'изпълни';
  @override
  String get sActionPreviewHint => 'преглед';
  @override
  String get sActionSelectHint => 'избери';
  @override
  String get sActionSwitchPathLabel => 'промяна на пътя';
  @override
  String get sActionUseCameraHint => 'използвай камера';
  @override
  String get sNameDurationLabel => 'продължителност';
  @override
  String get sUnitAssetCountLabel => 'брой';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$bg extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Име на устройството:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$bg extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Питай всеки път';
  @override
  String get favorites => 'Само любими';
  @override
  String get on => 'Всички устройства';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$bg extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Избор на съдържание';
  @override
  String get contentHint => 'Файлове, папки, снимки или текст';
  @override
  String get receiverOff => 'Получаването е изключено';
  @override
  String get stoppingReceiver => 'Спиране на получаването';
  @override
  String get receiverInUse => 'Можете да промените това, след като прехвърлянето и споделянето приключат.';
  @override
  String get receiverChanged => 'Състоянието на получаването се промени. Проверете го и опитайте отново.';
  @override
  String get receiverStopFailed => 'Няма потвърждение, че получаването е спряло.';
  @override
  String selected({required Object n}) => 'Избрани: ${n}';
  @override
  String get clear => 'Изчисти';
  @override
  String get cleared => 'Изборът е изчистен';
  @override
  String get undo => 'Отмени';
  @override
  String get newDevice => 'Добави устройство';
  @override
  String get to => 'Изпрати до';
  @override
  String several({required Object n}) => 'Изпрати до ${n} устройства';
  @override
  String get link => 'Връзка';
  @override
  String get browse => 'Преглед на файлове';
  @override
  String get browseHint => 'Изберете няколко файла в системния прозорец за избор';
  @override
  String get folder => 'Избор на папка';
  @override
  String get folderHint => 'Включи файловете от подпапките';
  @override
  String get emptyFolder => 'В тази папка няма файлове за изпращане.';
  @override
  String get receive => 'Да се приемат ли файловете?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$bg extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Готово за изпращане';
  @override
  String get empty => 'Още няма нищо избрано';
  @override
  String pasteHint({required Object shortcut}) => 'Натиснете ${shortcut}, за да поставите файлове, изображения или текст';
  @override
  String get remove => 'Премахни от избора';
  @override
  String get clear => 'Изчисти избора';
  @override
  String get title => 'Избор';
  @override
  String files({required Object files}) => 'Избрани файлове: ${files}';
  @override
  String size({required Object size}) => 'Размер: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$bg extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камера';
  @override
  String get albums => 'Албуми';
  @override
  String get images => 'Изображения';
  @override
  String get audio => 'Аудио';
  @override
  String get videos => 'Видеоклипове';
  @override
  String get otherFiles => 'Други файлове';
  @override
  String get file => 'Файл';
  @override
  String get folder => 'Папка';
  @override
  String get media => 'Медия';
  @override
  String get text => 'Текст';
  @override
  String get app => 'Приложение';
  @override
  String get clipboard => 'Клипборд';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$bg extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Един получател';
  @override
  String get multiple => 'Няколко получатели';
  @override
  String get link => 'Споделяне чрез връзка';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$bg extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Общи';
  @override
  String get brightness => 'Тема';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$bg brightnessOptions = _Translations$settingsTab$general$brightnessOptions$bg._(
    _root,
  );
  @override
  String get color => 'Цвят';
  @override
  late final _Translations$settingsTab$general$colorOptions$bg colorOptions = _Translations$settingsTab$general$colorOptions$bg._(_root);
  @override
  String get language => 'Език';
  @override
  late final _Translations$settingsTab$general$languageOptions$bg languageOptions = _Translations$settingsTab$general$languageOptions$bg._(_root);
  @override
  String get saveWindowPlacement => 'Запази позицията на прозореца след напускане';
  @override
  String get saveWindowPlacementWindows => 'Запомни размера и позицията на прозореца';
  @override
  String get alwaysOnTop => 'Винаги отгоре';
  @override
  String get alwaysOnTopUnavailable => 'Не се поддържа под Wayland';
  @override
  String get minimizeToTray => 'Минимизирай в Системна област/Лента с менюта при затваряне';
  @override
  String get launchAtStartup => 'Автоматично стартиране след влизане';
  @override
  String get launchMinimized => 'Автоматично стартиране: Стартирай скрито';
  @override
  String get showInContextMenu => 'Показвай Kaze в менютата на файловия мениджър';
  @override
  String get contextMenuHint =>
      'Щракнете с десния бутон върху файловете и изберете „Изпрати до → Kaze“. За да получавате файлове в папка, щракнете с десния бутон на празно място в нея.';
  @override
  String get softwareRendering => 'Софтуерно изобразяване';
  @override
  String get softwareRenderingDescription =>
      'Използвайте, ако прозорецът остава празен, работи с проблеми или се затваря при стартиране. Влиза в сила след рестартиране.';
  @override
  String get animations => 'Анимации';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$bg extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Получаване';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Автоматично завършване';
  @override
  String get destination => 'Запази в папка';
  @override
  String get downloads => 'Изтегляния';
  @override
  String get saveToGallery => 'Запази медия в галерия';
  @override
  String get saveToHistory => 'Запази в история';
  @override
  String get verifyChecksums => 'Проверяване на контролните суми при получаване на файлове';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$bg extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Изпращане';
  @override
  String get shareViaLinkAutoAccept => 'Автоматично приемане на заявки в режим "Споделяне чрез връзка"';
  @override
  String get createChecksums => 'Създаване на контролни суми при изпращане на файлове';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$bg extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мрежа';
  @override
  String get needRestart => 'Рестартирайте получаването, за да приложите промените';
  @override
  String get server => 'Получаване на файлове';
  @override
  String get alias => 'Име на устройството';
  @override
  String get deviceType => 'Тип на устройството';
  @override
  late final _Translations$settingsTab$network$deviceTypes$bg deviceTypes = _Translations$settingsTab$network$deviceTypes$bg._(_root);
  @override
  String get deviceModel => 'Модел на устройството';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Мрежа';
  @override
  late final _Translations$settingsTab$network$networkOptions$bg networkOptions = _Translations$settingsTab$network$networkOptions$bg._(_root);
  @override
  String get discoveryTimeout => 'Време за откриване (мс)';
  @override
  String get invalidTimeout => 'Въведете цяло положително число в милисекунди.';
  @override
  String get useSystemName => 'Използвай системно име';
  @override
  String get generateRandomAlias => 'Генерирай име на устройство';
  @override
  String portWarning({required Object defaultPort}) =>
      'При нестандартен порт другите устройства може да не ви открият. Порт по подразбиране: ${defaultPort}.';
  @override
  String get encryption => 'Шифроване';
  @override
  String get multicastGroup => 'Адрес за групово предаване';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'При нестандартен адрес за групово предаване другите устройства може да не ви открият. Адрес по подразбиране: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$bg extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Други';
  @override
  String get support => 'Поддръжка на LocalSend';
  @override
  String get donate => 'Дарение';
  @override
  String get privacyPolicy => 'Политика за поверителност';
  @override
  String get termsOfUse => 'Условия за ползване';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$bg extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Действието не бе изпълнено. Проверете правата си или прегледайте ръчно настройките на защитната стена.';
  @override
  String confirm({required Object port}) =>
      'Тези правила разрешават входящи TCP и UDP връзки на порт ${port} за всички мрежови профили. Windows ще поиска администраторски права.';
  @override
  String get preview => 'Преглед на командите за защитната стена';
  @override
  String get symptom => 'Мога да изпращам, но не и да получавам';
  @override
  String solution({required Object port}) => 'Проверете дали защитната стена позволява на Kaze да приема TCP и UDP връзки на порт ${port}.';
  @override
  String get openFirewall => 'Отвори настройките на защитната стена';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$bg extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Устройството не е открито';
  @override
  String get solution =>
      'Свържете двете устройства към една и съща локална мрежа. Сравнете порта, адреса за групово предаване и настройките за шифроване. От списъка с устройства можете да се свържете и по IP адрес.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$bg extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Нито едно устройство не се свързва';
  @override
  String get solution =>
      'Проверете дали получаването е включено и на двете устройства. Някои мрежи за гости изолират устройствата. Опитайте мрежа, в която те могат да обменят данни.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$bg extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Отвори файл';
  @override
  String get showInFolder => 'Покажи в папка';
  @override
  String get info => 'Информация';
  @override
  String get deleteFromHistory => 'Изтриване от историята';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$bg extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Име';
  @override
  String get version => 'Версия';
  @override
  String protocol({required Object version}) => 'Протокол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$bg extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Данни за връзката';
  @override
  String get copy => 'Копирай адреса и порта';
  @override
  String get encrypted => 'Шифрована връзка';
  @override
  String get unencrypted => 'Нешифрована връзка';
  @override
  String get mixed => 'Връзката с някои адреси не е шифрована';
  @override
  String get unavailable => 'Няма достъпен локален адрес';
  @override
  String get you => 'Вие';
  @override
  String get outgoing => 'От това устройство';
  @override
  String get incoming => 'От другото устройство';
  @override
  String get unreachable => 'Няма връзка с нито един адрес';
  @override
  String get works => 'Работи';
  @override
  String get notTested => 'Не е проверена';
  @override
  String get failed => 'Неуспешна';
  @override
  String get notSeen => 'Не е засечена';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$bg extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'История на връзките';
  @override
  String get empty => 'Все още няма записани връзки.';
  @override
  String get refresh => 'Обнови историята';
  @override
  String get copy => 'Копирай историята на връзките';
  @override
  String outbound({required Object protocol, required Object host}) => 'Свързано чрез ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Неуспешно свързване чрез ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Входяща връзка чрез ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Получено мрежово съобщение (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$bg extends Translations$progressPage$total$en {
  _Translations$progressPage$total$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$bg title = _Translations$progressPage$total$title$bg._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Файлове: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Размер: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Скорост: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$bg extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
    m,
    other: '${m} мин',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bg'))(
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
class _Translations$whatsNewPage$changes$bg extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$bg v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$bg._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$bg extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Добави към избора';
  @override
  String get content => 'Какво искате да добавите?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$bg extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отвори файл';
  @override
  String get content => 'Искате ли да отворите получения файл?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$bg extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Свързване с устройство';
  @override
  String get hashtag => 'Хаштаг';
  @override
  String get ip => 'IP адрес';
  @override
  String get recentlyUsed => 'Наскоро използван: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$bg extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Да се спре ли прехвърлянето?';
  @override
  String get content => 'Файловете, които не са прехвърлени изцяло, ще трябва да се изпратят отново.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$bg extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не може да се отвори файл';
  @override
  String content({required Object file}) => 'Проверете дали „${file}“ е преместен, преименуван или изтрит.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$bg extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шифроването е деактивирано';
  @override
  String get content => 'Когато шифроването е изключено, данните се прехвърлят по нешифрована HTTP връзка.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$bg extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$bg extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Любими';
  @override
  String get noFavorites => 'Все още няма любими устройства.';
  @override
  String get addFavorite => 'Добави';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$bg extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Премахни от любими';
  @override
  String content({required Object name}) => 'Да се премахне ли „${name}“ от любими?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$bg extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Устройството вече е в любими. Запазете промените, за да обновите данните му.';
  @override
  String get titleAdd => 'Добави към любими';
  @override
  String get titleEdit => 'Редактиране на любимо устройство';
  @override
  String get name => 'Име на устройство';
  @override
  String get auto => '(автоматично)';
  @override
  String get ip => 'IP адрес';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => 'Въведете цяло число между 1 и 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$bg extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Информация за файла';
  @override
  String get fileName => 'Име на файл:';
  @override
  String get path => 'Път:';
  @override
  String get size => 'Размер:';
  @override
  String get sender => 'Подател:';
  @override
  String get time => 'Време:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$bg extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Преименуване на файл';
  @override
  String original({required Object original}) => 'Оригинално: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$bg extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Изчистване на история';
  @override
  String get content => 'Наистина ли искате да изтриете цялата история?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$bg extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Настройките не се отварят. Проверете ръчно разрешенията за Kaze.';
  @override
  String get title => 'Разреши достъп до локалната мрежа';
  @override
  String get description =>
      'За да откривате устройства наблизо и да прехвърляте файлове, разрешете на Kaze достъп до локалната мрежа в системните настройки.';
  @override
  String get gotoSettings => 'Отвори настройките';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$bg extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Въведете съобщение';
  @override
  String get multiline => 'Многоредов';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$bg extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Няма избрани файлове';
  @override
  String get content => 'Моля, изберете поне един файл.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$bg extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Няма разрешение';
  @override
  String get content => 'Достъпът е отказан. Проверете разрешенията за Kaze в настройките.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$bg extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не е налична';
  @override
  String get content => 'Тази функция е достъпна само на:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$bg extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$bg extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Групово преименуване';
  @override
  String get counter => 'Номериране';
  @override
  String get prefix => 'Префикс на името';
  @override
  String get padZero => 'Добави водещи нули';
  @override
  String get sortBeforeCount => 'Първо сортирай по име';
  @override
  String get random => 'Случаен';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$bg extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Всеки в тази мрежа ще може да ви изпраща файлове без потвърждение.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$bg extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze ще приема автоматично файлове от любимите устройства.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$bg extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Всеки, който отвори връзката за изтегляне, ще трябва да въведе този ПИН код.';
  @override
  String get receiveHint => 'За да изпращат файлове на това устройство, подателите ще трябва да въведат този ПИН код.';
  @override
  String get field => 'ПИН код';
  @override
  String get retry => 'Грешен ПИН код. Опитайте отново.';
  @override
  String get setTitle => 'Задай ПИН код';
  @override
  String get title => 'Въведете ПИН код';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$bg extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Режими на изпращане';
  @override
  String get single => 'Изпращане до едно устройство и изчистване на избора след прехвърлянето.';
  @override
  String get multiple => 'Запазване на избора за изпращане до други устройства.';
  @override
  String get link => 'Споделете връзка, за да могат хора в същата мрежа да изтеглят избраните файлове през браузър.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$bg extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Увеличи връзката';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$bg extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Система';
  @override
  String get dark => 'Тъмна';
  @override
  String get light => 'Светла';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$bg extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Система';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'По избор';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$bg extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Система';
  @override
  String get search => 'Търсене на език';
  @override
  String get noResults => 'Няма съответстващи езици';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$bg extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Мобилно устройство';
  @override
  String get desktop => 'Компютър';
  @override
  String get web => 'Браузър';
  @override
  String get headless => 'Команден ред';
  @override
  String get server => 'Сървър';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$bg extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Всички';
  @override
  String get filtered => 'С филтър';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$bg extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Общ напредък (${time})';
  @override
  String get finishedError => 'Завършено с грешка';
  @override
  String get canceledSender => 'Отменено от подателя';
  @override
  String get canceledReceiver => 'Отменено от получателя';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$bg extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$bg._(TranslationsBg root) : this._root = root, super.internal(root);

  final TranslationsBg _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шифроването вече няма да забавя прехвърлянията. Ако преди сте го били изключили на това устройство, то сега е включено отново.',
    'Заявките от любими устройства вече се приемат автоматично. Това е включено по подразбиране и може да се изключи в настройките.',
    'Под Андроид, прехвърлянията продължават дори когато приложението е на заден план и/или екранът е изключен. Под iOS, приложението все още трябва да бъде на преден план, за да работи.',
  ];
}
