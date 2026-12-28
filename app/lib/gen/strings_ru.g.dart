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
class TranslationsRu extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsRu({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ru,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ru>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsRu _root = this; // ignore: unused_field

  @override
  TranslationsRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRu(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ru safety = _Translations$safety$ru._(_root);
  @override
  late final _Translations$failures$ru failures = _Translations$failures$ru._(_root);
  @override
  late final _Translations$general$ru general = _Translations$general$ru._(_root);
  @override
  late final _Translations$receiveTab$ru receiveTab = _Translations$receiveTab$ru._(_root);
  @override
  late final _Translations$favoriteDevices$ru favoriteDevices = _Translations$favoriteDevices$ru._(_root);
  @override
  late final _Translations$sendTab$ru sendTab = _Translations$sendTab$ru._(_root);
  @override
  late final _Translations$settingsTab$ru settingsTab = _Translations$settingsTab$ru._(_root);
  @override
  late final _Translations$troubleshootPage$ru troubleshootPage = _Translations$troubleshootPage$ru._(_root);
  @override
  late final _Translations$networkInterfacesPage$ru networkInterfacesPage = _Translations$networkInterfacesPage$ru._(_root);
  @override
  late final _Translations$receiveHistoryPage$ru receiveHistoryPage = _Translations$receiveHistoryPage$ru._(_root);
  @override
  late final _Translations$apkPickerPage$ru apkPickerPage = _Translations$apkPickerPage$ru._(_root);
  @override
  late final _Translations$deviceDetailsPage$ru deviceDetailsPage = _Translations$deviceDetailsPage$ru._(_root);
  @override
  late final _Translations$verifyPage$ru verifyPage = _Translations$verifyPage$ru._(_root);
  @override
  late final _Translations$receivePage$ru receivePage = _Translations$receivePage$ru._(_root);
  @override
  late final _Translations$receiveOptionsPage$ru receiveOptionsPage = _Translations$receiveOptionsPage$ru._(_root);
  @override
  late final _Translations$sendPage$ru sendPage = _Translations$sendPage$ru._(_root);
  @override
  late final _Translations$progressPage$ru progressPage = _Translations$progressPage$ru._(_root);
  @override
  late final _Translations$webSharePage$ru webSharePage = _Translations$webSharePage$ru._(_root);
  @override
  late final _Translations$webReceivePage$ru webReceivePage = _Translations$webReceivePage$ru._(_root);
  @override
  late final _Translations$aboutPage$ru aboutPage = _Translations$aboutPage$ru._(_root);
  @override
  late final _Translations$donationPage$ru donationPage = _Translations$donationPage$ru._(_root);
  @override
  late final _Translations$diagnostics$ru diagnostics = _Translations$diagnostics$ru._(_root);
  @override
  late final _Translations$changelogPage$ru changelogPage = _Translations$changelogPage$ru._(_root);
  @override
  late final _Translations$whatsNewPage$ru whatsNewPage = _Translations$whatsNewPage$ru._(_root);
  @override
  late final _Translations$dialogs$ru dialogs = _Translations$dialogs$ru._(_root);
  @override
  late final _Translations$sanitization$ru sanitization = _Translations$sanitization$ru._(_root);
  @override
  late final _Translations$tray$ru tray = _Translations$tray$ru._(_root);
  @override
  late final _Translations$web$ru web = _Translations$web$ru._(_root);
  @override
  late final _Translations$assetPicker$ru assetPicker = _Translations$assetPicker$ru._(_root);
}

// Path: safety
class _Translations$safety$ru extends Translations$safety$en {
  _Translations$safety$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Непроверенное устройство';
  @override
  String get review => 'Перед приёмом проверьте источник';
  @override
  String get manual => 'Откройте в файловом менеджере';
  @override
  String get manualHint => 'Файл сохранён, но Kaze не будет его запускать. Перед открытием проверьте имя и источник файла.';
}

// Path: failures
class _Translations$failures$ru extends Translations$failures$en {
  _Translations$failures$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Не удалось обновить историю. Повторите попытку.';
  @override
  String get deviceName => 'Не удалось узнать имя устройства. Введите его или сгенерируйте новое.';
  @override
  String get setting => 'Не удалось сохранить настройку. Повторите попытку.';
  @override
  String get pinLimit => 'Перед повторной отправкой попросите получателя проверить PIN-код и перезапустить приём.';
  @override
  String get clipboardRead => 'Не удалось прочитать буфер обмена. Скопируйте содержимое заново и повторите попытку.';
  @override
  String get clipboardWrite => 'Не удалось обновить буфер обмена';
  @override
  String get clipboardWriteHint => 'Данные получены в Kaze. Скопируйте их из окна передачи.';
  @override
  String get clipboardRevoked => 'Синхронизация буфера обмена с этим устройством отключена. Для обычной отправки начните новую передачу.';
  @override
  String get clipboardMissing => 'Скопированный файл больше недоступен. Скопируйте его заново.';
  @override
  String get unreachable => 'Нет связи с устройством получателя';
  @override
  String get unreachableHint => 'Подключите оба устройства к одной сети. Откройте Kaze на другом устройстве и включите приём.';
  @override
  String get address => 'Нет связи с этим устройством';
  @override
  String get addressHint => 'Проверьте адрес и порт. Убедитесь, что другое устройство готово к приёму.';
  @override
  String get localAddress => 'Это адрес вашего устройства';
  @override
  String get localAddressHint => 'Введите адрес устройства, к которому хотите подключиться.';
  @override
  String get identity => 'Не удалось проверить устройство';
  @override
  String get identityHint => 'Сверьте данные устройства с собеседником, затем выберите устройство заново.';
  @override
  String get timeout => 'Время ожидания подключения истекло';
  @override
  String get timeoutHint => 'Проверьте подключение на обоих устройствах и повторите попытку.';
  @override
  String get interrupted => 'Передача прервана';
  @override
  String get interruptedHint => 'Проверьте, какие файлы получены. Когда связь восстановится, отправитель сможет дослать недостающие файлы.';
  @override
  String get busy => 'Предыдущая передача ещё завершается';
  @override
  String get busyHint => 'Повторите попытку чуть позже.';
  @override
  String get expired => 'Срок действия запроса истёк';
  @override
  String get expiredHint => 'Попросите отправителя прислать файлы ещё раз.';
  @override
  String get checksum => 'Файл не прошёл проверку';
  @override
  String get checksumHint => 'Полученные данные не совпадают с исходным файлом. Повторите передачу.';
  @override
  String get storage => 'Недостаточно места';
  @override
  String get storageHint => 'Освободите место или выберите другую папку, затем попросите отправителя дослать недостающие файлы.';
  @override
  String get save => 'Не удалось сохранить файл';
  @override
  String get saveHint => 'Проверьте папку назначения и права на запись, затем попросите отправителя повторить попытку.';
  @override
  String get unreadable => 'Не удаётся прочитать файл';
  @override
  String get unreadableHint => 'Проверьте, что файл на месте, и выберите его заново.';
  @override
  String get send => 'Не удалось завершить отправку';
  @override
  String get sendHint => 'Проверьте выбранные файлы и устройство получателя, затем повторите попытку.';
  @override
  String get receive => 'Не удалось завершить приём';
  @override
  String get receiveHint => 'Проверьте папку назначения и подключение к сети, затем попросите отправителя повторить попытку.';
  @override
  String get notSent => 'Не отправлено';
  @override
  String get notReceived => 'Не получено';
  @override
  String get unconfirmed => 'Не удалось подтвердить доставку';
  @override
  String get unconfirmedHint => 'Перед повторной отправкой проверьте, есть ли файлы на устройстве получателя.';
  @override
  String get startup => 'Не удалось запустить Kaze';
  @override
  String get startupHint => 'Закройте Kaze и откройте снова.';
  @override
  String get receiver => 'Не удалось включить приём. Проверьте настройки сети и порта и повторите попытку.';
  @override
  String get folder => 'Не удалось открыть папку. Проверьте, что она на месте.';
  @override
  String get gallery => 'Не удалось открыть фотографии. Посмотрите сохранённые файлы в галерее.';
  @override
  String get destination => 'Не удаётся сохранить файлы в эту папку. Выберите другую.';
  @override
  String get copy => 'Не удалось скопировать в буфер обмена. Повторите попытку.';
  @override
  String get openLink => 'Не удалось открыть ссылку. Проверьте адрес или скопируйте его в браузер.';
  @override
  String get logs => 'Не удалось загрузить историю подключений';
  @override
  String get refreshLogs => 'Не удалось обновить историю. Показаны прежние записи.';
  @override
  String get shareLink => 'Проверьте сеть и убедитесь, что приём включён. Затем повторите попытку.';
  @override
  String get share => 'Не удалось отправить выбранные данные. Заново выберите файлы или устройство.';
  @override
  String get favorite => 'Не удалось обновить избранное. Повторите попытку.';
  @override
  String get nickname => 'Не удалось сохранить псевдоним. Повторите попытку.';
  @override
  String get summary => 'Передача не завершена';
}

// Path: general
class _Translations$general$ru extends Translations$general$en {
  _Translations$general$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Принять';
  @override
  String get accepted => 'Принято';
  @override
  String get add => 'Добавить';
  @override
  String get advanced => 'Дополнительно';
  @override
  String get cancel => 'Отменить';
  @override
  String get close => 'Закрыть';
  @override
  String get confirm => 'Подтвердить';
  @override
  String get continueStr => 'Продолжить';
  @override
  String get copy => 'Копировать';
  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';
  @override
  String get decline => 'Отклонить';
  @override
  String get done => 'Готово';
  @override
  String get delete => 'Удалить';
  @override
  String get edit => 'Редактировать';
  @override
  String get error => 'Ошибка';
  @override
  String get example => 'Пример';
  @override
  String get files => 'Файлы';
  @override
  String get finished => 'Завершено';
  @override
  String get hide => 'Скрыть';
  @override
  String get off => 'Отключено';
  @override
  String get offline => 'Не в сети';
  @override
  String get on => 'Включено';
  @override
  String get online => 'В сети';
  @override
  String get open => 'Открыть';
  @override
  String get queue => 'Очередь';
  @override
  String get quickSave => 'Быстрое сохранение';
  @override
  String get quickSaveFromFavorites => 'Быстрое сохранение от избранных устройств';
  @override
  String get renamed => 'Переименовано';
  @override
  String get reset => 'Отменить изменения';
  @override
  String get restart => 'Перезапустить';
  @override
  String get settings => 'Настройки';
  @override
  String get skipped => 'Пропущено';
  @override
  String get start => 'Запустить';
  @override
  String get stop => 'Остановить';
  @override
  String get save => 'Сохранить';
  @override
  String get unchanged => 'Без изменений';
  @override
  String get unknown => 'Неизвестно';
  @override
  String get noItemInClipboard => 'Буфер обмена пуст.';
}

// Path: receiveTab
class _Translations$receiveTab$ru extends Translations$receiveTab$en {
  _Translations$receiveTab$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Получить';
  @override
  late final _Translations$receiveTab$infoBox$ru infoBox = _Translations$receiveTab$infoBox$ru._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ru quickSave = _Translations$receiveTab$quickSave$ru._(_root);
  @override
  String get link => 'Получить по ссылке';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ru extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Избранное';
  @override
  String get other => 'Другие устройства';
  @override
  String get missing => 'Не найдено';
  @override
  String offlineGroup({required Object n}) => 'Недоступные в избранном (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Не удалось подключиться к устройствам (${n})';
  @override
  String get reconnect => 'Подключиться снова';
  @override
  String get refresh => 'Повторить поиск недоступных устройств из избранного';
  @override
  String get remembered => 'При восстановлении связи устройство снова будет выбрано';
  @override
  String get connect => 'Подключиться';
  @override
  String get save => 'Также в избранное';
  @override
  String get update => 'Обновить и выбрать';
  @override
  String get removeFavorite => 'Убрать из избранного';
  @override
  String get ipRequired => 'Введите IP-адрес.';
  @override
  String get sticky => 'При повторном подключении Kaze проверяет, что это то же устройство, даже если адрес изменился.';
  @override
  String get fullAddress => 'Ввести полный IP-адрес';
  @override
  String get shortAddress => 'Ввести только последнее число';
  @override
  String get editAddress => 'Изменить адрес';
  @override
  String get saveAndSelect => 'Сохранить и выбрать';
  @override
  String get check => 'Проверить устройство';
  @override
  String get checkHint => 'Проверьте имя и адрес устройства, прежде чем добавить его в избранное.';
  @override
  String get updateHint => 'Устройство уже в избранном. При обновлении адреса его псевдоним сохранится.';
}

// Path: sendTab
class _Translations$sendTab$ru extends Translations$sendTab$en {
  _Translations$sendTab$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Не хватает места для добавления выбранных данных. Освободите место на этом устройстве и повторите попытку.';
  @override
  String get readFailed => 'Не удалось прочитать выбранные данные. Проверьте их доступность и выберите заново.';
  @override
  String get mediaFailed => 'Не удалось открыть галерею. Повторите попытку или выберите файл.';
  @override
  late final _Translations$sendTab$mobile$ru mobile = _Translations$sendTab$mobile$ru._(_root);
  @override
  String get ready => 'Готово к приёму';
  @override
  String get startingReceiver => 'Запуск приёма';
  @override
  String get replaceContent => 'Заменить выбранное';
  @override
  String get dropToReplace => 'Отпустите, чтобы заменить выбранное';
  @override
  String get noDevices => 'Поблизости нет устройств';
  @override
  String get chooseDevice => 'Выбрать устройство';
  @override
  String get connectByIp => 'Подключиться по IP';
  @override
  String get preparingShare => 'Подготовка к отправке';
  @override
  String get connecting => 'Подключение к устройству';
  @override
  String get scanning => 'Поиск устройств поблизости…';
  @override
  String get discoveryHint => 'Откройте Kaze на обоих устройствах и подключите их к одной сети.';
  @override
  String sendTo({required Object device}) => 'Отправить на ${device}';
  @override
  String get ipSuffix => 'Последний октет';
  @override
  String get dropHere => 'Перетащите сюда файлы или папки';
  @override
  String get selectFiles => 'Выбрать файлы';
  @override
  String get receiveHere => 'Принять следующую партию файлов сюда';
  @override
  String get currentBatch => 'Последнее получение';
  @override
  String get nextBatch => 'Папка для следующей партии файлов';
  @override
  String get restoreFolder => 'Использовать папку по умолчанию';
  @override
  String get invalidFolder => 'Для следующей передачи выберите одну существующую папку.';
  @override
  String get shareFailed => 'Не удалось открыть часть переданных в Kaze файлов. Выберите их заново в приложении.';
  @override
  String get pickerFailed => 'Не удалось открыть системное окно выбора. Попробуйте отправить файлы в Kaze из файлового менеджера.';
  @override
  String get unreadableSelection => 'Не удалось прочитать часть выбранных файлов. Выберите их заново.';
  @override
  String get cameraFailed => 'Не удалось сделать снимок. Повторите попытку или выберите фото в разделе «Альбомы».';
  @override
  String get transfers => 'Передачи';
  @override
  String get chooseContent => 'Что отправить?';
  @override
  String get transfer => 'Передача';
  @override
  String get attribution => 'Приложение Kaze основано на LocalSend. Команда Cedarflake развивает его самостоятельно.';
  @override
  String get title => 'Отправить';
  @override
  late final _Translations$sendTab$selection$ru selection = _Translations$sendTab$selection$ru._(_root);
  @override
  late final _Translations$sendTab$picker$ru picker = _Translations$sendTab$picker$ru._(_root);
  @override
  String get shareIntentInfo => 'Вы также можете воспользоваться функцией "Поделиться" на своем мобильном устройстве, чтобы быстрее выбирать файлы.';
  @override
  String get nearbyDevices => 'Устройства поблизости';
  @override
  String get thisDevice => 'Это устройство';
  @override
  String get scan => 'Поиск устройств';
  @override
  String get manualSending => 'Отправить вручную';
  @override
  String get sendMode => 'Режим отправки';
  @override
  late final _Translations$sendTab$sendModes$ru sendModes = _Translations$sendTab$sendModes$ru._(_root);
  @override
  String get sendModeHelp => 'Справка';
  @override
  String get help => 'Убедитесь, что оба устройства подключены к одной сети.';
  @override
  String get placeItems => 'Добавьте файлы, чтобы поделиться.';
}

// Path: settingsTab
class _Translations$settingsTab$ru extends Translations$settingsTab$en {
  _Translations$settingsTab$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Настройки';
  @override
  late final _Translations$settingsTab$general$ru general = _Translations$settingsTab$general$ru._(_root);
  @override
  late final _Translations$settingsTab$receive$ru receive = _Translations$settingsTab$receive$ru._(_root);
  @override
  late final _Translations$settingsTab$send$ru send = _Translations$settingsTab$send$ru._(_root);
  @override
  late final _Translations$settingsTab$network$ru network = _Translations$settingsTab$network$ru._(_root);
  @override
  late final _Translations$settingsTab$other$ru other = _Translations$settingsTab$other$ru._(_root);
  @override
  String get advancedSettings => 'Расширенные настройки';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ru extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Устранение неисправностей';
  @override
  String get subTitle => 'Сравните эти настройки на обоих устройствах.';
  @override
  String get solution => 'Решение:';
  @override
  String get fixButton => 'Разрешить входящие подключения';
  @override
  late final _Translations$troubleshootPage$firewall$ru firewall = _Translations$troubleshootPage$firewall$ru._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ru noDiscovery = _Translations$troubleshootPage$noDiscovery$ru._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ru noConnection = _Translations$troubleshootPage$noConnection$ru._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ru extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сетевые интерфейсы';
  @override
  String get info =>
      'По умолчанию Kaze использует все доступные сети. Выберите сети, которые нужно исключить, и перезапустите приём, чтобы применить изменения.';
  @override
  String get preview => 'Предпросмотр';
  @override
  String get whitelist => 'Белый список';
  @override
  String get blacklist => 'Черный список';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ru extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Завершено частично';
  @override
  String get timedOut => 'Время ожидания истекло';
  @override
  String get declined => 'Отклонено';
  @override
  String get withdrawn => 'Отозвано';
  @override
  String get canceled => 'Отменено';
  @override
  String get failed => 'Сбой';
  @override
  String get clipboardFile => 'Файл из буфера обмена';
  @override
  String get clipboardExpired => 'Срок хранения файла из буфера обмена истёк';
  @override
  String get earlier => 'Более ранние записи';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
    n,
    zero: '${n} элементов',
    one: '${n} элемент',
    few: '${n} элемента',
    many: '${n} элементов',
    other: '${n} элемента',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
    n,
    zero: '${n} передач',
    one: '${n} передача',
    few: '${n} передачи',
    many: '${n} передач',
    other: '${n} передачи',
  );
  @override
  String get title => 'История';
  @override
  String get openFolder => 'Открыть папку';
  @override
  String get deleteHistory => 'Очистить историю';
  @override
  String get empty => 'Передач пока нет';
  @override
  String get hint => 'Здесь появятся отправленные и полученные файлы и сообщения.';
  @override
  String get disabledHint => 'Чтобы записывать новые передачи, включите «Сохранять историю» в настройках.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ru entryActions = _Translations$receiveHistoryPage$entryActions$ru._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ru extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Приложения (APK)';
  @override
  String get excludeSystemApps => 'Исключить системные приложения';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Исключить незапускаемые приложения';
  @override
  String get filters => 'Фильтр приложений';
  @override
  String get noResults => 'Подходящих приложений нет';
  @override
  String get loadFailed => 'Не удалось загрузить список приложений';
  @override
  String apps({required Object n}) => 'Приложений: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ru extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Синхронизация буфера обмена';
  @override
  String get clipboardSyncHint =>
      'Если синхронизация включена на обоих устройствах, отправка из буфера обмена заменит его содержимое на другом устройстве. Kaze хранит файлы 24 часа.';
  @override
  String get clipboardNotSaved => 'Не удалось сохранить настройку. Синхронизация отключена.';
  @override
  String get clipboardRevokePending => 'Сейчас синхронизация отключена. Перед перезапуском Kaze попробуйте сохранить настройку ещё раз.';
  @override
  String get clipboardUnavailable => 'Требуется проверенное зашифрованное подключение.';
  @override
  String get title => 'Сведения об устройстве';
  @override
  String get nickname => 'Псевдоним';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Виден только на этом устройстве. Оставьте поле пустым, чтобы использовать имя устройства.';
  @override
  String get favorite => 'В избранное';
  @override
  String get verify => 'Проверить подлинность устройства';
  @override
  String get verifyHint => 'Убедитесь, что значки или отпечатки совпадают на обоих устройствах.';
  @override
  late final _Translations$deviceDetailsPage$info$ru info = _Translations$deviceDetailsPage$info$ru._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ru channels = _Translations$deviceDetailsPage$channels$ru._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ru logs = _Translations$deviceDetailsPage$logs$ru._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ru extends Translations$verifyPage$en {
  _Translations$verifyPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Проверка';
  @override
  String get icons => 'Значки';
  @override
  String get text => 'Текст';
  @override
  String get question => 'Выглядит ли это так же на другом устройстве?';
}

// Path: receivePage
class _Translations$receivePage$ru extends Translations$receivePage$en {
  _Translations$receivePage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Не удалось подтвердить получение. Перезапустите приём файлов и попросите отправителя повторить попытку.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
    n,
    zero: 'хочет отправить вам ${n} файлов',
    one: 'хочет отправить вам ${n} файл',
    few: 'хочет отправить вам ${n} файла',
    many: 'хочет отправить вам ${n} файлов',
    other: 'хочет отправить вам ${n} файла',
  );
  @override
  String get subTitleMessage => 'отправил вам сообщение:';
  @override
  String get subTitleLink => 'отправил вам ссылку:';
  @override
  String get canceled => 'Отправитель отменил запрос на передачу файлов.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ru extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Не будет принято';
  @override
  String selected({required Object selected, required Object total}) => 'Выбрано: ${selected} из ${total}';
  @override
  String get title => 'Параметры приёма';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Папка приложения';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Отключено автоматически, поскольку есть папки.';
}

// Path: sendPage
class _Translations$sendPage$ru extends Translations$sendPage$en {
  _Translations$sendPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Расчёт контрольной суммы (${curr} / ${n})';
  @override
  String get waiting => 'Ожидание получателя';
  @override
  String get rejected => 'Получатель отклонил запрос.';
  @override
  String get tooManyAttempts => 'Слишком много попыток ввода PIN-кода';
  @override
  String get busy => 'Получатель занят другим запросом.';
}

// Path: progressPage
class _Translations$progressPage$ru extends Translations$progressPage$en {
  _Translations$progressPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Файлы получены';
  @override
  String get sent => 'Файлы отправлены';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
    n,
    zero: '${n} файлов',
    one: '${n} файл',
    few: '${n} файла',
    many: '${n} файлов',
    other: '${n} файла',
  );
  @override
  String get retry => 'Повторить';
  @override
  String get titleSending => 'Отправка файлов';
  @override
  String get titleReceiving => 'Получение файлов';
  @override
  String get savedToGallery => 'Сохранено в галерее';
  @override
  late final _Translations$progressPage$total$ru total = _Translations$progressPage$total$ru._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ru remainingTime = _Translations$progressPage$remainingTime$ru._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ru extends Translations$webSharePage$en {
  _Translations$webSharePage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Поделиться по ссылке';
  @override
  String get loading => 'Подготовка ссылки для скачивания';
  @override
  String get stopping => 'Отключение доступа по ссылке';
  @override
  String get error => 'Не удалось подготовить ссылку для скачивания';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
    n,
    one: 'Откройте ссылку в браузере',
    other: 'Откройте одну из этих ссылок в браузере',
  );
  @override
  String get requests => 'Запросы';
  @override
  String get noRequests => 'Запросов пока нет.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Автоматически принимать запросы';
  @override
  String get requirePin => 'Требовать PIN-код';
  @override
  String pinHint({required Object pin}) => 'PIN-код: ${pin}';
  @override
  String get encryptionHint => 'Kaze использует самоподписанный сертификат. Браузер может запросить подтверждение.';
  @override
  String pendingRequests({required Object n}) => 'Ожидающие запросы: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ru extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Получить по ссылке';
}

// Path: aboutPage
class _Translations$aboutPage$ru extends Translations$aboutPage$en {
  _Translations$aboutPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'О Kaze';
  @override
  List<String> get description => [
    'В Kaze можно передавать файлы, папки и текст между устройствами в одной локальной сети. Аккаунт и доступ в интернет не нужны.',
  ];
  @override
  String get author => 'Автор';
  @override
  String get contributors => 'Участники';
  @override
  String get packagers => 'Сборщики';
  @override
  String get translators => 'Переводчики';
  @override
  String get licenses => 'Лицензии открытого ПО';
  @override
  String get diagnostics => 'Диагностика';
  @override
  String get project => 'Kaze на GitHub';
  @override
  String get credits => 'Авторы LocalSend';
}

// Path: donationPage
class _Translations$donationPage$ru extends Translations$donationPage$en {
  _Translations$donationPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Пожертвовать';
  @override
  String get info =>
      'LocalSend — это бесплатное приложение с открытым исходным кодом и без рекламы. Если оно вам нравится, вы можете поддержать его разработку пожертвованием.';
  @override
  String donate({required Object amount}) => 'Пожертвовать ${amount}';
  @override
  String get thanks => 'Большое спасибо!';
  @override
  String get restore => 'Восстановить покупку';
}

// Path: diagnostics
class _Translations$diagnostics$ru extends Translations$diagnostics$en {
  _Translations$diagnostics$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Режим отладки';
  @override
  String get portableMode => 'Портативный режим';
  @override
  String get executable => 'Путь к исполняемому файлу';
  @override
  String get workingDirectory => 'Рабочая папка';
  @override
  String get settingsPath => 'Файл настроек';
  @override
  String get arguments => 'Параметры запуска';
  @override
  String get discovery => 'Поиск устройств';
  @override
  String get httpLogs => 'Журналы HTTP';
  @override
  String get copyLogs => 'Копировать все журналы';
  @override
  String get clearLogs => 'Очистить журналы';
  @override
  String get clearSettings => 'Очистить настройки';
  @override
  String get clearWarning => 'Настройки, избранное, история и идентификатор устройства будут удалены. После этого перезапустите Kaze.';
  @override
  String get resetIdentity => 'Сбросить идентификатор устройства';
  @override
  String get resetWarning => 'Kaze создаст новый идентификатор этого устройства. На других устройствах потребуется повторная проверка.';
  @override
  String get fingerprint => 'Отпечаток сертификата (SHA-256)';
  @override
  String get certificate => 'Сертификат';
  @override
  String get publicKey => 'Открытый ключ';
}

// Path: changelogPage
class _Translations$changelogPage$ru extends Translations$changelogPage$en {
  _Translations$changelogPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Не удалось загрузить историю изменений.';
  @override
  String get translation => 'Перевод';
  @override
  String get mobile => 'Мобильные устройства';
  @override
  String get desktop => 'Компьютеры';
  @override
  String get breaking => 'Нарушение совместимости';
  @override
  String get other => 'Другие изменения';
  @override
  String get fixes => 'Исправления ошибок';
  @override
  String get performance => 'Производительность';
  @override
  String get security => 'Безопасность';
  @override
  String get features => 'Новые возможности';
  @override
  String get title => 'История изменений';
  @override
  String get preview => 'Предварительная версия Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'В Проводнике выберите папку для следующей партии входящих файлов.',
      'Поделитесь файлами из приложения Android или выберите их в Kaze и отправьте сразу на несколько устройств.',
      'Kaze сохраняет исходное время изменения файла, если это поддерживают источник и место сохранения.',
    ],
    '0.1.0-beta.1': [
      'Избранные устройства видны, даже когда они не в сети. Файлы получат только выбранные устройства, которые сейчас в сети.',
      'При подключении по IP-адресу нажмите на звезду, чтобы проверить устройство и добавить его в избранное.',
      'На телефоне или планшете нажмите на стрелку рядом с получателем, чтобы сменить устройство. Файлы останутся выбранными.',
      'Если некоторые файлы, которыми вы поделились, не откроются, Kaze предупредит об этом. Остальные можно отправить.',
    ],
    '0.1.0-alpha.8': [
      'На телефоне нажмите значок устройства вверху, чтобы посмотреть сведения о сети, включить или отключить приём.',
      'На каждом устройстве откройте сведения о другом и включите «Синхронизация буфера обмена». В разделе «Буфер обмена» отправьте текст или поддерживаемые файлы, затем вставьте их на другом устройстве. Само копирование ничего не отправляет.',
      'В Windows в меню приёма можно проверить или отменить выбор папки для следующей партии. Папка по умолчанию останется прежней.',
      'Откройте передачу в истории, чтобы увидеть полученные файлы, даже если передачу отменили или пришла лишь часть файлов.',
      'Если передача не удалась, Kaze теперь объясняет причину и подсказывает, что делать дальше.',
      'Скачайте отдельную утилиту Kaze CLI для Windows, macOS или Linux, чтобы отправлять файлы, папки и текст из терминала.',
    ],
    '0.1.0-alpha.7': [
      'На планшете с одной панелью выбирайте файлы и медиа над списком устройств. Устройства поблизости появляются под кнопками по мере подключения.',
      'В режиме двух панелей нажмите строку устройства, чтобы выбрать его. Звёздочка управляет избранным, а кнопка информации открывает сведения об устройстве.',
      'На планшете с двумя панелями нажмите «Отправить», пока устройство не выбрано. Выберите одного или нескольких получателей либо закройте панель, чтобы сохранить черновик.',
      'При повороте планшета выбранные файлы и получатели сохраняются, даже если открыто избранное.',
    ],
    '0.1.0-alpha.6': [
      'На компьютере нажмите «Отправить», чтобы выбрать одно или несколько устройств. Если они уже выбраны, передача начнётся сразу. Kaze запомнит выбор для следующей партии.',
      'На компьютере выберите устройство щелчком по строке. Звёздочка и кнопка информации позволяют управлять избранным и смотреть сведения, не меняя выбор.',
      'Для сведений об устройстве, истории и настроек используются одинаковые переходы с учётом системной настройки уменьшения движения.',
      'Следите за ходом передачи каждого файла. После закрытия результатов неотправленные файлы останутся выбранными.',
      'Откройте передачу в истории, чтобы увидеть файлы. Старые записи о получении без номера партии показаны отдельно.',
      'На Android входящие файлы можно сохранять в системную папку «Загрузки». При отправке фото из галереи по возможности сохраняется время изменения.',
      'По общей ссылке можно скачать выбранные файлы или всю партию одним ZIP-архивом.',
      'Выберите APK для своего устройства Android, чтобы уменьшить размер загружаемого обновления.',
    ],
    '0.1.0-alpha.5': [
      'На компьютере и телефоне у Kaze новый значок с бурундуком.',
      'Попробуйте каштановую палитру в светлой или тёмной теме. В разделе «Настройки → Цвет» вместо системного или своего цвета выберите Kaze.',
      'На Android бурундук появился на тематических значках, в быстрых настройках и уведомлениях о передаче.',
      'В macOS предыдущий результат исчезает со значка в Dock, когда вы закрываете результаты или начинаете новую передачу.',
    ],
    '0.1.0-alpha.4': [
      'На телефоне в альбомной ориентации файлы и устройства поблизости видны рядом. Кнопка отправки остаётся доступной при прокрутке списка.',
      'При повороте планшета или изменении размера разделённого экрана выбор файлов и устройств сохраняется. В широких окнах видны две панели.',
      'Листайте фотографии, которыми поделились из Android, пока миниатюры загружаются в фоне.',
      'При закрытии панели отправки больше не мелькает другое устройство или пустой экран Kaze.',
      'При просмотре входящих файлов длинные имена остаются на одной строке.',
    ],
    '0.1.0-alpha.3': [
      'Следите за ходом передачи на том же экране. Нажмите строку устройства, чтобы открыть папку назначения.',
      'Просматривайте входящие файлы, сообщения и ссылки прямо на экране передач. После этого вы вернётесь к прежнему выбору.',
      'При отправке из другого приложения Android оно остаётся видимым за панелью Kaze.',
      'В Проводнике Windows приложение Kaze доступно в меню «Отправить».',
    ],
    '0.1.0-alpha.2': [
      'При изменении размера, разворачивании и восстановлении окна на компьютере устройства поблизости и выбранные файлы остаются рядом.',
      'Включите в настройках «Запоминать размер и положение окна», чтобы при следующем запуске Kaze восстанавливался последний размер неразвёрнутого окна.',
    ],
    '0.1.0-alpha.1': [
      'Отправляйте файлы с компьютера или выберите папку для следующей партии входящих файлов.',
      'В приложении на телефоне нажмите «Поделиться», проверьте выбор и укажите одно или несколько устройств.',
      'Исходное время изменения файлов сохраняется, если это поддерживают источник и место сохранения.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ru extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Что нового в ${version}';
  @override
  late final _Translations$whatsNewPage$changes$ru changes = _Translations$whatsNewPage$changes$ru._(_root);
}

// Path: dialogs
class _Translations$dialogs$ru extends Translations$dialogs$en {
  _Translations$dialogs$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ru addFile = _Translations$dialogs$addFile$ru._(_root);
  @override
  late final _Translations$dialogs$openFile$ru openFile = _Translations$dialogs$openFile$ru._(_root);
  @override
  late final _Translations$dialogs$addressInput$ru addressInput = _Translations$dialogs$addressInput$ru._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ru cancelSession = _Translations$dialogs$cancelSession$ru._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ru cannotOpenFile = _Translations$dialogs$cannotOpenFile$ru._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ru encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ru._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ru errorDialog = _Translations$dialogs$errorDialog$ru._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ru favoriteDialog = _Translations$dialogs$favoriteDialog$ru._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ru favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ru._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ru favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ru._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ru fileInfo = _Translations$dialogs$fileInfo$ru._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ru fileNameInput = _Translations$dialogs$fileNameInput$ru._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ru historyClearDialog = _Translations$dialogs$historyClearDialog$ru._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ru localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ru._(_root);
  @override
  late final _Translations$dialogs$messageInput$ru messageInput = _Translations$dialogs$messageInput$ru._(_root);
  @override
  late final _Translations$dialogs$noFiles$ru noFiles = _Translations$dialogs$noFiles$ru._(_root);
  @override
  late final _Translations$dialogs$noPermission$ru noPermission = _Translations$dialogs$noPermission$ru._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ru notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ru._(_root);
  @override
  late final _Translations$dialogs$qr$ru qr = _Translations$dialogs$qr$ru._(_root);
  @override
  late final _Translations$dialogs$quickActions$ru quickActions = _Translations$dialogs$quickActions$ru._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ru quickSaveNotice = _Translations$dialogs$quickSaveNotice$ru._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ru quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ru._(_root);
  @override
  late final _Translations$dialogs$pin$ru pin = _Translations$dialogs$pin$ru._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ru sendModeHelp = _Translations$dialogs$sendModeHelp$ru._(_root);
  @override
  late final _Translations$dialogs$zoom$ru zoom = _Translations$dialogs$zoom$ru._(_root);
}

// Path: sanitization
class _Translations$sanitization$ru extends Translations$sanitization$en {
  _Translations$sanitization$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Имя файла не может быть пустым';
  @override
  String get invalid => 'Имя файла содержит недопустимые символы';
}

// Path: tray
class _Translations$tray$ru extends Translations$tray$en {
  _Translations$tray$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Выйти из Kaze';
  @override
  String get closeWindows => 'Выйти';
}

// Path: web
class _Translations$web$ru extends Translations$web$en {
  _Translations$web$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Введите PIN-код';
  @override
  String get invalidPin => 'Неверный PIN-код';
  @override
  String get tooManyAttempts => 'Слишком много попыток';
  @override
  String get rejected => 'Отклонено';
  @override
  String get files => 'Файлы';
  @override
  String get fileName => 'Имя файла';
  @override
  String get size => 'Размер';
}

// Path: assetPicker
class _Translations$assetPicker$ru extends Translations$assetPicker$en {
  _Translations$assetPicker$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Подтвердить';
  @override
  String get cancel => 'Отменить';
  @override
  String get edit => 'Редактировать';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Не удалось загрузить';
  @override
  String get original => 'Оригинал';
  @override
  String get preview => 'Предпросмотр';
  @override
  String get select => 'Выбрать';
  @override
  String get emptyList => 'Список пуст';
  @override
  String get unSupportedAssetType => 'Неподдерживаемый тип файла.';
  @override
  String get unableToAccessAll => 'Не удалось получить доступ ко всем файлам на устройстве';
  @override
  String get viewingLimitedAssetsTip => 'Приложение может просматривать только файлы и альбомы, к которым у него есть доступ.';
  @override
  String get changeAccessibleLimitedAssets => 'Разрешить доступ к дополнительным файлам';
  @override
  String get accessAllTip =>
      'Приложение имеет доступ только к некоторым файлам на устройстве. Перейдите к системным настройкам и разрешите приложению получить доступ ко всем медиафайлам на устройстве.';
  @override
  String get goToSystemSettings => 'Перейти к системным настройкам';
  @override
  String get accessLimitedAssets => 'Продолжить с ограниченным доступом';
  @override
  String get accessiblePathName => 'Доступные файлы';
  @override
  String get sTypeAudioLabel => 'Аудио';
  @override
  String get sTypeImageLabel => 'Изображение';
  @override
  String get sTypeVideoLabel => 'Видео';
  @override
  String get sTypeOtherLabel => 'Другие медиафайлы';
  @override
  String get sActionPlayHint => 'воспроизвести';
  @override
  String get sActionPreviewHint => 'предпросмотр';
  @override
  String get sActionSelectHint => 'выбрать';
  @override
  String get sActionSwitchPathLabel => 'изменить путь';
  @override
  String get sActionUseCameraHint => 'использовать камеру';
  @override
  String get sNameDurationLabel => 'продолжительность';
  @override
  String get sUnitAssetCountLabel => 'количество';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ru extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Имя устройства:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ru extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Всегда спрашивать';
  @override
  String get favorites => 'Только избранные';
  @override
  String get on => 'Все устройства';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ru extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Выбрать содержимое';
  @override
  String get contentHint => 'Файлы, папки, фото или текст';
  @override
  String get receiverOff => 'Приём отключён';
  @override
  String get stoppingReceiver => 'Остановка приёма';
  @override
  String get receiverInUse => 'Настройку можно изменить после завершения передачи файлов и отключения общего доступа.';
  @override
  String get receiverChanged => 'Состояние приёма изменилось. Проверьте его и повторите попытку.';
  @override
  String get receiverStopFailed => 'Не удалось подтвердить остановку приёма.';
  @override
  String selected({required Object n}) => 'Выбрано: ${n}';
  @override
  String get clear => 'Очистить';
  @override
  String get cleared => 'Выбор снят';
  @override
  String get undo => 'Отменить';
  @override
  String get newDevice => 'Добавить устройство';
  @override
  String get to => 'Отправить на';
  @override
  String several({required Object n}) => 'Отправить на устройства (${n})';
  @override
  String get link => 'Ссылка';
  @override
  String get browse => 'Обзор файлов';
  @override
  String get browseHint => 'Выберите несколько файлов в системном диалоге';
  @override
  String get folder => 'Выбрать папку';
  @override
  String get folderHint => 'Включить файлы из вложенных папок';
  @override
  String get emptyFolder => 'В этой папке нет файлов для отправки.';
  @override
  String get receive => 'Принять файлы?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ru extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Готово к отправке';
  @override
  String get empty => 'Пока ничего не выбрано';
  @override
  String pasteHint({required Object shortcut}) => 'Нажмите ${shortcut}, чтобы вставить файлы, изображения или текст';
  @override
  String get remove => 'Убрать из выбранного';
  @override
  String get clear => 'Снять выделение';
  @override
  String get title => 'Выбор';
  @override
  String files({required Object files}) => 'Выбрано файлов: ${files}';
  @override
  String size({required Object size}) => 'Размер: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ru extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камера';
  @override
  String get albums => 'Альбомы';
  @override
  String get images => 'Изображения';
  @override
  String get audio => 'Аудио';
  @override
  String get videos => 'Видео';
  @override
  String get otherFiles => 'Другие файлы';
  @override
  String get file => 'Файл';
  @override
  String get folder => 'Папка';
  @override
  String get media => 'Медиа';
  @override
  String get text => 'Текст';
  @override
  String get app => 'Приложение';
  @override
  String get clipboard => 'Буфер обмена';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ru extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Один получатель';
  @override
  String get multiple => 'Несколько получателей';
  @override
  String get link => 'Поделиться по ссылке';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ru extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Общие';
  @override
  String get brightness => 'Тема';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ru brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ru._(
    _root,
  );
  @override
  String get color => 'Цвет';
  @override
  late final _Translations$settingsTab$general$colorOptions$ru colorOptions = _Translations$settingsTab$general$colorOptions$ru._(_root);
  @override
  String get language => 'Язык';
  @override
  late final _Translations$settingsTab$general$languageOptions$ru languageOptions = _Translations$settingsTab$general$languageOptions$ru._(_root);
  @override
  String get saveWindowPlacement => 'Сохранять расположение окна после выхода';
  @override
  String get saveWindowPlacementWindows => 'Запоминать размер и положение окна';
  @override
  String get alwaysOnTop => 'Поверх всех окон';
  @override
  String get alwaysOnTopUnavailable => 'Не поддерживается в Wayland';
  @override
  String get minimizeToTray => 'Сворачивать в системный трей/строку меню при закрытии';
  @override
  String get launchAtStartup => 'Автозагрузка';
  @override
  String get launchMinimized => 'Скрытая автозагрузка';
  @override
  String get showInContextMenu => 'Показывать Kaze в меню Проводника';
  @override
  String get contextMenuHint =>
      'Щёлкните правой кнопкой мыши по файлам и выберите «Отправить → Kaze». Чтобы принимать файлы в папку, щёлкните правой кнопкой по пустому месту в ней.';
  @override
  String get softwareRendering => 'Программная отрисовка';
  @override
  String get softwareRenderingDescription =>
      'Используйте, если окно остается пустым, работает со сбоями или закрывается при запуске. Вступает в силу после перезапуска.';
  @override
  String get animations => 'Анимации';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ru extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Получение';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Автозавершение';
  @override
  String get destination => 'Сохранять в папку';
  @override
  String get downloads => 'Загрузки';
  @override
  String get saveToGallery => 'Сохранять медиафайлы в галерею';
  @override
  String get saveToHistory => 'Сохранять историю';
  @override
  String get verifyChecksums => 'Проверять контрольные суммы при получении файлов';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ru extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отправка';
  @override
  String get shareViaLinkAutoAccept => 'Автоматически принимать запросы в режиме "Поделиться по ссылке"';
  @override
  String get createChecksums => 'Создавать контрольные суммы при отправке файлов';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ru extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сеть';
  @override
  String get needRestart => 'Чтобы применить изменения, перезапустите приём';
  @override
  String get server => 'Приём файлов';
  @override
  String get alias => 'Имя устройства';
  @override
  String get deviceType => 'Тип устройства';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ru deviceTypes = _Translations$settingsTab$network$deviceTypes$ru._(_root);
  @override
  String get deviceModel => 'Модель устройства';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Сеть';
  @override
  late final _Translations$settingsTab$network$networkOptions$ru networkOptions = _Translations$settingsTab$network$networkOptions$ru._(_root);
  @override
  String get discoveryTimeout => 'Время ожидания поиска (мс)';
  @override
  String get invalidTimeout => 'Введите целое число миллисекунд больше нуля.';
  @override
  String get useSystemName => 'Использовать системное имя';
  @override
  String get generateRandomAlias => 'Сгенерировать имя устройства';
  @override
  String portWarning({required Object defaultPort}) =>
      'Из-за нестандартного порта другие устройства могут вас не найти. Порт по умолчанию: ${defaultPort}.';
  @override
  String get encryption => 'Шифрование';
  @override
  String get multicastGroup => 'Адрес групповой рассылки';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Из-за нестандартного адреса групповой рассылки другие устройства могут вас не найти. Адрес по умолчанию: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ru extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Другое';
  @override
  String get support => 'Поддержать LocalSend';
  @override
  String get donate => 'Пожертвовать';
  @override
  String get privacyPolicy => 'Политика конфиденциальности';
  @override
  String get termsOfUse => 'Условия использования';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ru extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Не удалось выполнить действие. Проверьте права доступа или настройки брандмауэра вручную.';
  @override
  String confirm({required Object port}) =>
      'Эти правила разрешают входящие подключения TCP и UDP через порт ${port} для всех сетевых профилей. Windows запросит права администратора.';
  @override
  String get preview => 'Просмотреть команды брандмауэра';
  @override
  String get symptom => 'Можно отправлять, но не получать';
  @override
  String solution({required Object port}) => 'Проверьте, разрешает ли брандмауэр приложению Kaze принимать подключения TCP и UDP через порт ${port}.';
  @override
  String get openFirewall => 'Открыть настройки брандмауэра';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ru extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Не удаётся найти устройство';
  @override
  String get solution =>
      'Подключите оба устройства к одной локальной сети. Сравните порт, адрес групповой рассылки и настройки шифрования. В списке устройств можно также подключиться по IP-адресу.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ru extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ни одно устройство не может подключиться';
  @override
  String get solution =>
      'Убедитесь, что приём включён на обоих устройствах. В некоторых гостевых сетях устройства изолированы. Попробуйте сеть, где они могут обмениваться данными.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ru extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Открыть файл';
  @override
  String get showInFolder => 'Показать в папке';
  @override
  String get info => 'Информация';
  @override
  String get deleteFromHistory => 'Удалить из истории';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ru extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Имя устройства';
  @override
  String get version => 'Версия';
  @override
  String protocol({required Object version}) => 'Протокол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ru extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Сведения о подключении';
  @override
  String get copy => 'Скопировать адрес и порт';
  @override
  String get encrypted => 'Зашифрованное подключение';
  @override
  String get unencrypted => 'Подключение без шифрования';
  @override
  String get mixed => 'Для некоторых адресов подключение не шифруется';
  @override
  String get unavailable => 'Нет доступного локального адреса';
  @override
  String get you => 'Вы';
  @override
  String get outgoing => 'С этого устройства';
  @override
  String get incoming => 'С другого устройства';
  @override
  String get unreachable => 'Не удалось подключиться ни по одному адресу';
  @override
  String get works => 'Работает';
  @override
  String get notTested => 'Не проверено';
  @override
  String get failed => 'Ошибка';
  @override
  String get notSeen => 'Не обнаружено';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ru extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'История подключений';
  @override
  String get empty => 'Подключений пока не зарегистрировано.';
  @override
  String get refresh => 'Обновить историю';
  @override
  String get copy => 'Скопировать историю подключений';
  @override
  String outbound({required Object protocol, required Object host}) => 'Подключено через ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Не удалось подключиться через ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Входящее подключение через ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Получено объявление (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ru extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ru title = _Translations$progressPage$total$title$ru._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Файлов: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Размер: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Скорость: ${speed}/с';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ru extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
    m,
    other: '${m} мин',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(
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
class _Translations$whatsNewPage$changes$ru extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ru v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ru._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ru extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Добавить в выборку';
  @override
  String get content => 'Что вы хотите добавить?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ru extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Открыть файл';
  @override
  String get content => 'Хотите открыть полученный файл?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ru extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Подключиться к устройству';
  @override
  String get hashtag => 'Хэштег';
  @override
  String get ip => 'IP-адрес';
  @override
  String get recentlyUsed => 'Недавно использованные: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ru extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Остановить передачу?';
  @override
  String get content => 'Файлы, которые не успели передаться полностью, придётся отправить заново.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ru extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не удалось открыть файл';
  @override
  String content({required Object file}) => 'Проверьте, не перемещён, не переименован и не удалён ли файл «${file}».';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ru extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шифрование отключено';
  @override
  String get content => 'При отключённом шифровании данные передаются по незащищённому протоколу HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ru extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ru extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Избранное';
  @override
  String get noFavorites => 'Избранных устройств пока нет.';
  @override
  String get addFavorite => 'Добавить';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ru extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Убрать из избранного';
  @override
  String content({required Object name}) => 'Убрать «${name}» из избранного?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ru extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Устройство уже в избранном. Сохраните изменения, чтобы обновить его данные.';
  @override
  String get titleAdd => 'Добавить в избранное';
  @override
  String get titleEdit => 'Изменить избранное устройство';
  @override
  String get name => 'Имя устройства';
  @override
  String get auto => '(автоматически)';
  @override
  String get ip => 'IP-адрес';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => 'Введите целое число от 1 до 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ru extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'О файле';
  @override
  String get fileName => 'Имя файла:';
  @override
  String get path => 'Путь:';
  @override
  String get size => 'Размер:';
  @override
  String get sender => 'Отправитель:';
  @override
  String get time => 'Время:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ru extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Переименовать файл';
  @override
  String original({required Object original}) => 'Оригинальное имя файла: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ru extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Очистить историю';
  @override
  String get content => 'Вы действительно хотите удалить всю историю?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ru extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Не удалось открыть настройки. Проверьте разрешения Kaze вручную.';
  @override
  String get title => 'Разрешить доступ к локальной сети';
  @override
  String get description => 'Чтобы находить устройства поблизости и передавать файлы, разрешите Kaze доступ к локальной сети в настройках системы.';
  @override
  String get gotoSettings => 'Открыть настройки';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ru extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Введите сообщение';
  @override
  String get multiline => 'Многострочное';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ru extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не выбрано ни одного файла';
  @override
  String get content => 'Пожалуйста, добавьте как минимум один файл.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ru extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Нет разрешения';
  @override
  String get content => 'Доступ запрещён. Проверьте разрешения Kaze в настройках.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ru extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Недоступно';
  @override
  String get content => 'Эта функция доступна только на:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ru extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ru extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Групповое переименование';
  @override
  String get counter => 'Нумерация';
  @override
  String get prefix => 'Начало имени';
  @override
  String get padZero => 'Добавить нули в начале номера';
  @override
  String get sortBeforeCount => 'Сначала отсортировать по имени';
  @override
  String get random => 'Случайно';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ru extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Любой пользователь этой сети сможет отправлять вам файлы без подтверждения.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ru extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze будет автоматически принимать файлы от избранных устройств.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ru extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Этот PIN-код понадобится всем, кто откроет ссылку для скачивания.';
  @override
  String get receiveHint => 'Этот PIN-код понадобится для отправки файлов на ваше устройство.';
  @override
  String get field => 'PIN-код';
  @override
  String get retry => 'Неверный PIN-код. Попробуйте ещё раз.';
  @override
  String get setTitle => 'Задать PIN-код';
  @override
  String get title => 'Введите PIN-код';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ru extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Режимы отправки';
  @override
  String get single => 'Отправить на одно устройство и снять выделение после передачи.';
  @override
  String get multiple => 'Сохранить выбор для отправки на другие устройства.';
  @override
  String get link => 'Поделитесь ссылкой, чтобы другие пользователи той же сети могли скачать выбранные файлы в браузере.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ru extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Увеличить ссылку';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ru extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системная';
  @override
  String get dark => 'Темная';
  @override
  String get light => 'Светлая';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ru extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системный';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Собственный';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ru extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системный';
  @override
  String get search => 'Поиск языка';
  @override
  String get noResults => 'Языки не найдены';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ru extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Мобильное устройство';
  @override
  String get desktop => 'Компьютер';
  @override
  String get web => 'Браузер';
  @override
  String get headless => 'Командная строка';
  @override
  String get server => 'Сервер';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ru extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Все';
  @override
  String get filtered => 'С фильтром';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ru extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Общий ход передачи (${time})';
  @override
  String get finishedError => 'Завершено с ошибкой';
  @override
  String get canceledSender => 'Отменено отправителем';
  @override
  String get canceledReceiver => 'Отменено получателем';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ru extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ru._(TranslationsRu root) : this._root = root, super.internal(root);

  final TranslationsRu _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шифрование больше не замедляет передачу данных. Если вы отключили его на этом устройстве, теперь оно снова включено.',
    'Запросы от избранных теперь принимаются автоматически. Эта функция включена по умолчанию, и ее можно отключить в настройках.',
    'На Android передача данных теперь продолжается, даже когда приложение работает в фоновом режиме или экран выключен. На iOS приложение по-прежнему должно оставаться на переднем плане.',
  ];
}
