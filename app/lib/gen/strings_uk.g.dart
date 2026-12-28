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
class TranslationsUk extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsUk({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.uk,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <uk>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsUk _root = this; // ignore: unused_field

  @override
  TranslationsUk $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsUk(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$uk safety = _Translations$safety$uk._(_root);
  @override
  late final _Translations$failures$uk failures = _Translations$failures$uk._(_root);
  @override
  late final _Translations$general$uk general = _Translations$general$uk._(_root);
  @override
  late final _Translations$receiveTab$uk receiveTab = _Translations$receiveTab$uk._(_root);
  @override
  late final _Translations$favoriteDevices$uk favoriteDevices = _Translations$favoriteDevices$uk._(_root);
  @override
  late final _Translations$sendTab$uk sendTab = _Translations$sendTab$uk._(_root);
  @override
  late final _Translations$settingsTab$uk settingsTab = _Translations$settingsTab$uk._(_root);
  @override
  late final _Translations$troubleshootPage$uk troubleshootPage = _Translations$troubleshootPage$uk._(_root);
  @override
  late final _Translations$networkInterfacesPage$uk networkInterfacesPage = _Translations$networkInterfacesPage$uk._(_root);
  @override
  late final _Translations$receiveHistoryPage$uk receiveHistoryPage = _Translations$receiveHistoryPage$uk._(_root);
  @override
  late final _Translations$apkPickerPage$uk apkPickerPage = _Translations$apkPickerPage$uk._(_root);
  @override
  late final _Translations$deviceDetailsPage$uk deviceDetailsPage = _Translations$deviceDetailsPage$uk._(_root);
  @override
  late final _Translations$verifyPage$uk verifyPage = _Translations$verifyPage$uk._(_root);
  @override
  late final _Translations$receivePage$uk receivePage = _Translations$receivePage$uk._(_root);
  @override
  late final _Translations$receiveOptionsPage$uk receiveOptionsPage = _Translations$receiveOptionsPage$uk._(_root);
  @override
  late final _Translations$sendPage$uk sendPage = _Translations$sendPage$uk._(_root);
  @override
  late final _Translations$progressPage$uk progressPage = _Translations$progressPage$uk._(_root);
  @override
  late final _Translations$webSharePage$uk webSharePage = _Translations$webSharePage$uk._(_root);
  @override
  late final _Translations$webReceivePage$uk webReceivePage = _Translations$webReceivePage$uk._(_root);
  @override
  late final _Translations$aboutPage$uk aboutPage = _Translations$aboutPage$uk._(_root);
  @override
  late final _Translations$donationPage$uk donationPage = _Translations$donationPage$uk._(_root);
  @override
  late final _Translations$diagnostics$uk diagnostics = _Translations$diagnostics$uk._(_root);
  @override
  late final _Translations$changelogPage$uk changelogPage = _Translations$changelogPage$uk._(_root);
  @override
  late final _Translations$whatsNewPage$uk whatsNewPage = _Translations$whatsNewPage$uk._(_root);
  @override
  late final _Translations$dialogs$uk dialogs = _Translations$dialogs$uk._(_root);
  @override
  late final _Translations$sanitization$uk sanitization = _Translations$sanitization$uk._(_root);
  @override
  late final _Translations$tray$uk tray = _Translations$tray$uk._(_root);
  @override
  late final _Translations$web$uk web = _Translations$web$uk._(_root);
  @override
  late final _Translations$assetPicker$uk assetPicker = _Translations$assetPicker$uk._(_root);
}

// Path: safety
class _Translations$safety$uk extends Translations$safety$en {
  _Translations$safety$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Неперевірений пристрій';
  @override
  String get review => 'Перед прийманням перевірте джерело';
  @override
  String get manual => 'Відкрийте у файловому менеджері';
  @override
  String get manualHint => 'Файл збережено, але Kaze не запускатиме його. Перш ніж відкрити файл, перевірте його назву та джерело.';
}

// Path: failures
class _Translations$failures$uk extends Translations$failures$en {
  _Translations$failures$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Не вдалося оновити історію. Спробуйте ще раз.';
  @override
  String get deviceName => 'Не вдалося отримати назву пристрою. Введіть її або згенеруйте нову.';
  @override
  String get setting => 'Не вдалося зберегти налаштування. Спробуйте ще раз.';
  @override
  String get pinLimit => 'Перш ніж надсилати знову, попросіть отримувача перевірити PIN-код і перезапустити приймання.';
  @override
  String get clipboardRead => 'Не вдалося прочитати буфер обміну. Скопіюйте вміст знову й повторіть спробу.';
  @override
  String get clipboardWrite => 'Не вдалося оновити буфер обміну';
  @override
  String get clipboardWriteHint => 'Дані отримано в Kaze. Скопіюйте їх із вікна передавання.';
  @override
  String get clipboardRevoked =>
      'Синхронізацію буфера обміну з цим пристроєм вимкнено. Щоб надіслати дані у звичайний спосіб, почніть нове передавання.';
  @override
  String get clipboardMissing => 'Скопійований файл більше недоступний. Скопіюйте його ще раз.';
  @override
  String get unreachable => 'Немає зв’язку з пристроєм отримувача';
  @override
  String get unreachableHint => 'Під’єднайте обидва пристрої до однієї мережі. На іншому пристрої відкрийте Kaze й увімкніть приймання.';
  @override
  String get address => 'Немає зв’язку з цим пристроєм';
  @override
  String get addressHint => 'Перевірте адресу й порт. Переконайтеся, що інший пристрій готовий до приймання.';
  @override
  String get localAddress => 'Це адреса вашого пристрою';
  @override
  String get localAddressHint => 'Введіть адресу пристрою, до якого хочете під’єднатися.';
  @override
  String get identity => 'Не вдалося перевірити пристрій';
  @override
  String get identityHint => 'Звірте дані пристрою зі співрозмовником, а потім виберіть пристрій знову.';
  @override
  String get timeout => 'Час очікування з’єднання минув';
  @override
  String get timeoutHint => 'Перевірте з’єднання на обох пристроях і спробуйте ще раз.';
  @override
  String get interrupted => 'Передавання перервано';
  @override
  String get interruptedHint => 'Перевірте, які файли отримано. Коли зв’язок відновиться, відправник зможе надіслати решту файлів.';
  @override
  String get busy => 'Попереднє передавання ще завершується';
  @override
  String get busyHint => 'Спробуйте ще раз трохи згодом.';
  @override
  String get expired => 'Термін дії запиту минув';
  @override
  String get expiredHint => 'Попросіть відправника надіслати файли ще раз.';
  @override
  String get checksum => 'Файл не пройшов перевірку';
  @override
  String get checksumHint => 'Отримані дані не збігаються з вихідним файлом. Повторіть передавання.';
  @override
  String get storage => 'Недостатньо місця';
  @override
  String get storageHint => 'Звільніть місце або виберіть іншу папку, а потім попросіть відправника надіслати файли, яких бракує.';
  @override
  String get save => 'Не вдалося зберегти файл';
  @override
  String get saveHint => 'Перевірте папку призначення та права на запис, а потім попросіть відправника спробувати ще раз.';
  @override
  String get unreadable => 'Не вдається прочитати файл';
  @override
  String get unreadableHint => 'Переконайтеся, що файл на місці, і виберіть його знову.';
  @override
  String get send => 'Не вдалося завершити надсилання';
  @override
  String get sendHint => 'Перевірте вибрані файли й пристрій отримувача та спробуйте ще раз.';
  @override
  String get receive => 'Не вдалося завершити приймання';
  @override
  String get receiveHint => 'Перевірте папку призначення й підключення до мережі, а потім попросіть відправника спробувати ще раз.';
  @override
  String get notSent => 'Не надіслано';
  @override
  String get notReceived => 'Не отримано';
  @override
  String get unconfirmed => 'Не вдалося підтвердити доставку';
  @override
  String get unconfirmedHint => 'Перш ніж надсилати знову, перевірте, чи є файли на пристрої отримувача.';
  @override
  String get startup => 'Не вдалося запустити Kaze';
  @override
  String get startupHint => 'Закрийте Kaze й відкрийте знову.';
  @override
  String get receiver => 'Не вдалося ввімкнути приймання. Перевірте налаштування мережі й порту та спробуйте ще раз.';
  @override
  String get folder => 'Не вдалося відкрити папку. Перевірте, чи вона на місці.';
  @override
  String get gallery => 'Не вдалося відкрити фотографії. Перегляньте збережені файли в галереї.';
  @override
  String get destination => 'Не вдається зберегти файли в цю папку. Виберіть іншу.';
  @override
  String get copy => 'Не вдалося скопіювати в буфер обміну. Спробуйте ще раз.';
  @override
  String get openLink => 'Не вдалося відкрити посилання. Перевірте адресу або скопіюйте її в браузер.';
  @override
  String get logs => 'Не вдалося завантажити історію з’єднань';
  @override
  String get refreshLogs => 'Не вдалося оновити історію. Показано попередні записи.';
  @override
  String get shareLink => 'Перевірте мережу й переконайтеся, що приймання ввімкнено. Спробуйте ще раз.';
  @override
  String get share => 'Не вдалося поділитися вибраним. Виберіть файли або пристрій знову.';
  @override
  String get favorite => 'Не вдалося оновити список улюблених. Спробуйте ще раз.';
  @override
  String get nickname => 'Не вдалося зберегти псевдонім. Спробуйте ще раз.';
  @override
  String get summary => 'Передавання не завершено';
}

// Path: general
class _Translations$general$uk extends Translations$general$en {
  _Translations$general$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Прийняти';
  @override
  String get accepted => 'Прийнято';
  @override
  String get add => 'Додати';
  @override
  String get advanced => 'Додатково';
  @override
  String get cancel => 'Скасувати';
  @override
  String get close => 'Закрити';
  @override
  String get confirm => 'Підтвердити';
  @override
  String get continueStr => 'Продовжити';
  @override
  String get copy => 'Копіювати';
  @override
  String get copiedToClipboard => 'Скопійовано в буфер обміну';
  @override
  String get decline => 'Відхилити';
  @override
  String get done => 'Готово';
  @override
  String get delete => 'Видалити';
  @override
  String get edit => 'Редагувати';
  @override
  String get error => 'Помилка';
  @override
  String get example => 'Приклад';
  @override
  String get files => 'Файли';
  @override
  String get finished => 'Завершено';
  @override
  String get hide => 'Приховати';
  @override
  String get off => 'Вимкнено';
  @override
  String get offline => 'Не в мережі';
  @override
  String get on => 'Увімкнено';
  @override
  String get online => 'У мережі';
  @override
  String get open => 'Відкрити';
  @override
  String get queue => 'Черга';
  @override
  String get quickSave => 'Швидке збереження';
  @override
  String get quickSaveFromFavorites => 'Швидке збереження з улюблених пристроїв';
  @override
  String get renamed => 'Перейменовано';
  @override
  String get reset => 'Скасувати зміни';
  @override
  String get restart => 'Перезапустити';
  @override
  String get settings => 'Налаштування';
  @override
  String get skipped => 'Пропущено';
  @override
  String get start => 'Запустити';
  @override
  String get stop => 'Зупинити';
  @override
  String get save => 'Зберегти';
  @override
  String get unchanged => 'Без змін';
  @override
  String get unknown => 'Невідомо';
  @override
  String get noItemInClipboard => 'Буфер обміну порожній.';
}

// Path: receiveTab
class _Translations$receiveTab$uk extends Translations$receiveTab$en {
  _Translations$receiveTab$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отримати';
  @override
  late final _Translations$receiveTab$infoBox$uk infoBox = _Translations$receiveTab$infoBox$uk._(_root);
  @override
  late final _Translations$receiveTab$quickSave$uk quickSave = _Translations$receiveTab$quickSave$uk._(_root);
  @override
  String get link => 'Отримати за посиланням';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$uk extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Улюблені';
  @override
  String get other => 'Інші пристрої';
  @override
  String get missing => 'Не знайдено';
  @override
  String offlineGroup({required Object n}) => 'Недоступні улюблені пристрої (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Не вдалося підключитися до пристроїв (${n})';
  @override
  String get reconnect => 'Підключитися знову';
  @override
  String get refresh => 'Повторити пошук недоступних улюблених пристроїв';
  @override
  String get remembered => 'Коли зв’язок відновиться, пристрій знову буде вибрано';
  @override
  String get connect => 'Підключитися';
  @override
  String get save => 'Також додати до улюблених';
  @override
  String get update => 'Оновити й вибрати';
  @override
  String get removeFavorite => 'Прибрати з улюблених';
  @override
  String get ipRequired => 'Введіть IP-адресу.';
  @override
  String get sticky => 'Під час повторного підключення Kaze перевіряє, чи це той самий пристрій, навіть якщо адреса змінилася.';
  @override
  String get fullAddress => 'Ввести повну IP-адресу';
  @override
  String get shortAddress => 'Ввести лише останнє число';
  @override
  String get editAddress => 'Змінити адресу';
  @override
  String get saveAndSelect => 'Зберегти й вибрати';
  @override
  String get check => 'Перевірити пристрій';
  @override
  String get checkHint => 'Перш ніж додати пристрій до улюблених, перевірте його назву й адресу.';
  @override
  String get updateHint => 'Пристрій уже в улюблених. Після оновлення адреси його псевдонім збережеться.';
}

// Path: sendTab
class _Translations$sendTab$uk extends Translations$sendTab$en {
  _Translations$sendTab$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Бракує місця, щоб додати вибрані елементи. Звільніть місце на цьому пристрої та спробуйте ще раз.';
  @override
  String get readFailed => 'Не вдалося прочитати вибрані дані. Переконайтеся, що вони доступні, і виберіть їх знову.';
  @override
  String get mediaFailed => 'Не вдалося відкрити галерею. Спробуйте ще раз або виберіть файл.';
  @override
  late final _Translations$sendTab$mobile$uk mobile = _Translations$sendTab$mobile$uk._(_root);
  @override
  String get ready => 'Готово до приймання';
  @override
  String get startingReceiver => 'Запуск приймання';
  @override
  String get replaceContent => 'Замінити вибране';
  @override
  String get dropToReplace => 'Відпустіть, щоб замінити вибране';
  @override
  String get noDevices => 'Поблизу немає пристроїв';
  @override
  String get chooseDevice => 'Вибрати пристрій';
  @override
  String get connectByIp => 'Під’єднатися за IP';
  @override
  String get preparingShare => 'Підготовка до надсилання';
  @override
  String get connecting => 'Підключення до пристрою';
  @override
  String get scanning => 'Пошук пристроїв поблизу…';
  @override
  String get discoveryHint => 'Відкрийте Kaze на обох пристроях і під’єднайте їх до однієї мережі.';
  @override
  String sendTo({required Object device}) => 'Надіслати на ${device}';
  @override
  String get ipSuffix => 'Останній октет';
  @override
  String get dropHere => 'Перетягніть сюди файли або папки';
  @override
  String get selectFiles => 'Вибрати файли';
  @override
  String get receiveHere => 'Отримати наступну групу файлів тут';
  @override
  String get currentBatch => 'Останнє отримання';
  @override
  String get nextBatch => 'Наступну групу файлів буде збережено в папці';
  @override
  String get restoreFolder => 'Використати типову папку';
  @override
  String get invalidFolder => 'Для наступного передавання виберіть одну наявну папку.';
  @override
  String get shareFailed => 'Не вдалося відкрити деякі файли, якими ви поділилися. Виберіть їх знову в Kaze.';
  @override
  String get pickerFailed => 'Не вдалося відкрити системне вікно вибору. Спробуйте надіслати файли в Kaze з файлового менеджера.';
  @override
  String get unreadableSelection => 'Не вдалося прочитати деякі з вибраних файлів. Виберіть їх знову.';
  @override
  String get cameraFailed => 'Не вдалося зробити знімок. Спробуйте ще раз або виберіть фото в розділі «Альбоми».';
  @override
  String get transfers => 'Передавання';
  @override
  String get chooseContent => 'Що надіслати?';
  @override
  String get transfer => 'Передавання';
  @override
  String get attribution => 'Kaze створено на основі LocalSend. Cedarflake розвиває програму незалежно.';
  @override
  String get title => 'Надіслати';
  @override
  late final _Translations$sendTab$selection$uk selection = _Translations$sendTab$selection$uk._(_root);
  @override
  late final _Translations$sendTab$picker$uk picker = _Translations$sendTab$picker$uk._(_root);
  @override
  String get shareIntentInfo => 'Ви також можете скористатися функцією «Поділитися» на своєму мобільному пристрої, щоб швидше вибирати файли.';
  @override
  String get nearbyDevices => 'Пристрої поблизу';
  @override
  String get thisDevice => 'Цей пристрій';
  @override
  String get scan => 'Пошук пристроїв';
  @override
  String get manualSending => 'Надіслати вручну';
  @override
  String get sendMode => 'Режим надсилання';
  @override
  late final _Translations$sendTab$sendModes$uk sendModes = _Translations$sendTab$sendModes$uk._(_root);
  @override
  String get sendModeHelp => 'Довідка';
  @override
  String get help => 'Переконайтеся, що обидва пристрої під’єднані до однієї мережі.';
  @override
  String get placeItems => 'Додайте файли, щоб поділитися.';
}

// Path: settingsTab
class _Translations$settingsTab$uk extends Translations$settingsTab$en {
  _Translations$settingsTab$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Налаштування';
  @override
  late final _Translations$settingsTab$general$uk general = _Translations$settingsTab$general$uk._(_root);
  @override
  late final _Translations$settingsTab$receive$uk receive = _Translations$settingsTab$receive$uk._(_root);
  @override
  late final _Translations$settingsTab$send$uk send = _Translations$settingsTab$send$uk._(_root);
  @override
  late final _Translations$settingsTab$network$uk network = _Translations$settingsTab$network$uk._(_root);
  @override
  late final _Translations$settingsTab$other$uk other = _Translations$settingsTab$other$uk._(_root);
  @override
  String get advancedSettings => 'Розширені налаштування';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$uk extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Усунення несправностей';
  @override
  String get subTitle => 'Порівняйте ці налаштування на обох пристроях.';
  @override
  String get solution => 'Рішення:';
  @override
  String get fixButton => 'Дозволити вхідні з’єднання';
  @override
  late final _Translations$troubleshootPage$firewall$uk firewall = _Translations$troubleshootPage$firewall$uk._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$uk noDiscovery = _Translations$troubleshootPage$noDiscovery$uk._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$uk noConnection = _Translations$troubleshootPage$noConnection$uk._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$uk extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мережевий інтерфейс';
  @override
  String get info =>
      'Типово Kaze використовує всі доступні мережі. Виберіть, які мережі виключити, і перезапустіть приймання, щоб застосувати зміни.';
  @override
  String get preview => 'Передперегляд';
  @override
  String get whitelist => 'Білий список';
  @override
  String get blacklist => 'Чорний список';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$uk extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Завершено частково';
  @override
  String get timedOut => 'Час очікування минув';
  @override
  String get declined => 'Відхилено';
  @override
  String get withdrawn => 'Відкликано';
  @override
  String get canceled => 'Скасовано';
  @override
  String get failed => 'Помилка';
  @override
  String get clipboardFile => 'Файл із буфера обміну';
  @override
  String get clipboardExpired => 'Термін зберігання файлу з буфера обміну минув';
  @override
  String get earlier => 'Попередні записи';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    n,
    zero: '${n} елементів',
    one: '${n} елемент',
    few: '${n} елементи',
    many: '${n} елементів',
    other: '${n} елемента',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    n,
    zero: '${n} передавань',
    one: '${n} передавання',
    few: '${n} передавання',
    many: '${n} передавань',
    other: '${n} передавання',
  );
  @override
  String get title => 'Історія';
  @override
  String get openFolder => 'Відкрити папку';
  @override
  String get deleteHistory => 'Видалити історію';
  @override
  String get empty => 'Передавань ще немає';
  @override
  String get hint => 'Тут з’являться надіслані й отримані файли та повідомлення.';
  @override
  String get disabledHint => 'Щоб записувати нові передавання, увімкніть «Зберігати історію» в налаштуваннях.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$uk entryActions = _Translations$receiveHistoryPage$entryActions$uk._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$uk extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Програми (APK)';
  @override
  String get excludeSystemApps => 'Виключити системні програми';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Виключити програми, що не запускаються';
  @override
  String get filters => 'Фільтр програм';
  @override
  String get noResults => 'Відповідних програм немає';
  @override
  String get loadFailed => 'Не вдалося завантажити список програм';
  @override
  String apps({required Object n}) => 'Програм: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$uk extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Синхронізація буфера обміну';
  @override
  String get clipboardSyncHint =>
      'Якщо синхронізацію ввімкнено на обох пристроях, надсилання з буфера обміну замінить його вміст на іншому пристрої. Kaze зберігає файли 24 години.';
  @override
  String get clipboardNotSaved => 'Не вдалося зберегти налаштування. Синхронізацію вимкнено.';
  @override
  String get clipboardRevokePending => 'Зараз синхронізацію вимкнено. Перед перезапуском Kaze спробуйте ще раз зберегти налаштування.';
  @override
  String get clipboardUnavailable => 'Потрібне перевірене зашифроване з’єднання.';
  @override
  String get title => 'Відомості про пристрій';
  @override
  String get nickname => 'Псевдонім';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Видно лише на цьому пристрої. Залиште поле порожнім, щоб використовувати назву пристрою.';
  @override
  String get favorite => 'До улюблених';
  @override
  String get verify => 'Перевірити справжність пристрою';
  @override
  String get verifyHint => 'Перевірте, чи збігаються піктограми або відбитки на обох пристроях.';
  @override
  late final _Translations$deviceDetailsPage$info$uk info = _Translations$deviceDetailsPage$info$uk._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$uk channels = _Translations$deviceDetailsPage$channels$uk._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$uk logs = _Translations$deviceDetailsPage$logs$uk._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$uk extends Translations$verifyPage$en {
  _Translations$verifyPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Перевірка';
  @override
  String get icons => 'Піктограми';
  @override
  String get text => 'Текст';
  @override
  String get question => 'Чи виглядає це так само на іншому пристрої?';
}

// Path: receivePage
class _Translations$receivePage$uk extends Translations$receivePage$en {
  _Translations$receivePage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Не вдалося підтвердити отримання. Перезапустіть приймання файлів і попросіть відправника спробувати ще раз.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    n,
    zero: 'хоче надіслати вам ${n} файлів',
    one: 'хоче надіслати вам ${n} файл',
    few: 'хоче надіслати вам ${n} файли',
    many: 'хоче надіслати вам ${n} файлів',
    other: 'хоче надіслати вам ${n} файлу',
  );
  @override
  String get subTitleMessage => 'надіслав вам повідомлення:';
  @override
  String get subTitleLink => 'надіслав вам посилання:';
  @override
  String get canceled => 'Відправник скасував запит на передачу файлів.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$uk extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Не буде прийнято';
  @override
  String selected({required Object selected, required Object total}) => 'Вибрано: ${selected} з ${total}';
  @override
  String get title => 'Параметри приймання';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Папка програми';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Вимкнено автоматично, оскільки є папки.';
}

// Path: sendPage
class _Translations$sendPage$uk extends Translations$sendPage$en {
  _Translations$sendPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Обчислення контрольної суми (${curr} / ${n})';
  @override
  String get waiting => 'Очікування отримувача';
  @override
  String get rejected => 'Отримувач відхилив запит.';
  @override
  String get tooManyAttempts => 'Забагато спроб введення PIN-коду';
  @override
  String get busy => 'Отримувач зайнятий іншим запитом.';
}

// Path: progressPage
class _Translations$progressPage$uk extends Translations$progressPage$en {
  _Translations$progressPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Файли отримано';
  @override
  String get sent => 'Файли надіслано';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    n,
    zero: '${n} файлів',
    one: '${n} файл',
    few: '${n} файли',
    many: '${n} файлів',
    other: '${n} файлу',
  );
  @override
  String get retry => 'Повторити';
  @override
  String get titleSending => 'Надсилання файлів';
  @override
  String get titleReceiving => 'Отримання файлів';
  @override
  String get savedToGallery => 'Збережено в галереї';
  @override
  late final _Translations$progressPage$total$uk total = _Translations$progressPage$total$uk._(_root);
  @override
  late final _Translations$progressPage$remainingTime$uk remainingTime = _Translations$progressPage$remainingTime$uk._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$uk extends Translations$webSharePage$en {
  _Translations$webSharePage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Поділитися через посилання';
  @override
  String get loading => 'Підготовка посилання для завантаження';
  @override
  String get stopping => 'Вимкнення доступу за посиланням';
  @override
  String get error => 'Не вдалося підготувати посилання для завантаження';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    n,
    one: 'Відкрийте посилання в браузері',
    other: 'Відкрийте одне з цих посилань у браузері',
  );
  @override
  String get requests => 'Запити';
  @override
  String get noRequests => 'Запитів поки що немає.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Автоматично приймати запити';
  @override
  String get requirePin => 'Вимагати PIN-код';
  @override
  String pinHint({required Object pin}) => 'PIN-код: ${pin}';
  @override
  String get encryptionHint => 'Kaze використовує самопідписаний сертифікат. Браузер може запитати підтвердження.';
  @override
  String pendingRequests({required Object n}) => 'Запити, що очікують на розгляд: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$uk extends Translations$webReceivePage$en {
  _Translations$webReceivePage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отримати за посиланням';
}

// Path: aboutPage
class _Translations$aboutPage$uk extends Translations$aboutPage$en {
  _Translations$aboutPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Про Kaze';
  @override
  List<String> get description => [
    'Kaze передає файли, папки й текст між пристроями в одній локальній мережі. Обліковий запис та інтернет не потрібні.',
  ];
  @override
  String get author => 'Автор';
  @override
  String get contributors => 'Учасники';
  @override
  String get packagers => 'Пакувальники';
  @override
  String get translators => 'Перекладачі';
  @override
  String get licenses => 'Ліцензії відкритого ПЗ';
  @override
  String get diagnostics => 'Діагностика';
  @override
  String get project => 'Kaze на GitHub';
  @override
  String get credits => 'Автори LocalSend';
}

// Path: donationPage
class _Translations$donationPage$uk extends Translations$donationPage$en {
  _Translations$donationPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Пожертвувати';
  @override
  String get info =>
      'LocalSend — це безплатна програма з відкритим вихідним кодом та без реклами. Якщо вона вам подобається, ви можете підтримати її розробку пожертвою.';
  @override
  String donate({required Object amount}) => 'Пожертвувати ${amount}';
  @override
  String get thanks => 'Велике спасибі!';
  @override
  String get restore => 'Відновити покупку';
}

// Path: diagnostics
class _Translations$diagnostics$uk extends Translations$diagnostics$en {
  _Translations$diagnostics$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Режим налагодження';
  @override
  String get portableMode => 'Портативний режим';
  @override
  String get executable => 'Шлях до виконуваного файлу';
  @override
  String get workingDirectory => 'Робоча папка';
  @override
  String get settingsPath => 'Файл налаштувань';
  @override
  String get arguments => 'Параметри запуску';
  @override
  String get discovery => 'Пошук пристроїв';
  @override
  String get httpLogs => 'Журнали HTTP';
  @override
  String get copyLogs => 'Копіювати всі журнали';
  @override
  String get clearLogs => 'Очистити журнали';
  @override
  String get clearSettings => 'Очистити налаштування';
  @override
  String get clearWarning => 'Налаштування, улюблене, історію та ідентифікатор пристрою буде видалено. Потім перезапустіть Kaze.';
  @override
  String get resetIdentity => 'Скинути ідентифікатор пристрою';
  @override
  String get resetWarning => 'Kaze створить новий ідентифікатор для цього пристрою. Іншим пристроям знадобиться повторно його перевірити.';
  @override
  String get fingerprint => 'Відбиток сертифіката (SHA-256)';
  @override
  String get certificate => 'Сертифікат';
  @override
  String get publicKey => 'Відкритий ключ';
}

// Path: changelogPage
class _Translations$changelogPage$uk extends Translations$changelogPage$en {
  _Translations$changelogPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Не вдалося завантажити історію змін.';
  @override
  String get translation => 'Переклад';
  @override
  String get mobile => 'Мобільні пристрої';
  @override
  String get desktop => 'Комп’ютери';
  @override
  String get breaking => 'Порушення сумісності';
  @override
  String get other => 'Інші зміни';
  @override
  String get fixes => 'Виправлення помилок';
  @override
  String get performance => 'Продуктивність';
  @override
  String get security => 'Безпека';
  @override
  String get features => 'Нові можливості';
  @override
  String get title => 'Історія змін';
  @override
  String get preview => 'Попередня версія Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'У Провіднику виберіть папку для наступної групи вхідних файлів.',
      'Поділіться файлами з програми Android або виберіть їх у Kaze й надішліть на кілька пристроїв.',
      'Kaze зберігає початковий час зміни файлу, якщо це підтримують джерело й місце призначення.',
    ],
    '0.1.0-beta.1': [
      'Обрані пристрої видно, навіть коли вони не в мережі. Файли отримають лише позначені пристрої, які зараз у мережі.',
      'Під час підключення за IP-адресою натисніть зірочку, щоб перевірити пристрій і додати його до обраних.',
      'На телефоні або планшеті торкніться стрілки біля одержувача, щоб змінити пристрій. Файли залишаться вибраними.',
      'Якщо деякі файли, якими ви поділилися, не вдасться відкрити, Kaze повідомить про це. Решту можна надіслати.',
    ],
    '0.1.0-alpha.8': [
      'На телефоні торкніться піктограми пристрою вгорі, щоб переглянути дані мережі, увімкнути чи вимкнути приймання.',
      'На кожному пристрої відкрийте відомості про інший та ввімкніть «Синхронізація буфера обміну». У розділі «Буфер обміну» надішліть текст або підтримувані файли, а потім вставте їх на іншому пристрої. Саме копіювання нічого не надсилає.',
      'У Windows в меню приймання можна перевірити або скасувати вибір папки для наступної групи файлів. Типова папка залишиться без змін.',
      'Відкрийте передавання в історії, щоб побачити отримані файли, навіть якщо передавання скасовано чи надійшла лише частина файлів.',
      'Якщо передавання не вдалося, Kaze тепер пояснює, що сталося і як діяти далі.',
      'Завантажте окрему утиліту Kaze CLI для Windows, macOS або Linux, щоб надсилати файли, папки й текст із термінала.',
    ],
    '0.1.0-alpha.7': [
      'На планшеті з однією панеллю вибирайте файли й медіа над списком пристроїв. Пристрої поблизу з’являються під кнопками, щойно виходять у мережу.',
      'У режимі двох панелей торкніться рядка пристрою, щоб вибрати його. Зірочка керує улюбленими, а кнопка інформації відкриває відомості про пристрій.',
      'На планшеті з двома панелями торкніться «Надіслати», поки пристрій не вибрано. Виберіть один або кілька пристроїв чи закрийте панель отримувачів, щоб зберегти чернетку.',
      'Під час повороту планшета вибрані файли й отримувачі зберігаються, навіть коли відкрито список улюблених.',
    ],
    '0.1.0-alpha.6': [
      'На комп’ютері натисніть «Надіслати», щоб вибрати один або кілька пристроїв. Якщо їх уже вибрано, передавання почнеться одразу. Kaze запам’ятає вибір для наступної групи файлів.',
      'На комп’ютері клацніть рядок пристрою, щоб вибрати його. Зірочка й кнопка інформації дають змогу керувати улюбленими й переглядати відомості, не змінюючи вибір.',
      'Переходи до відомостей про пристрій, історії та налаштувань тепер однакові й враховують системне обмеження руху.',
      'Стежте за передаванням кожного файлу. Після закриття результатів ненадіслані файли залишаться вибраними.',
      'Відкрийте передавання в історії, щоб переглянути файли. Старі записи про отримання без номера групи показано окремо.',
      'На Android вхідні файли можна зберігати в системну папку «Завантаження». Для фото з галереї за можливості зберігається час зміни.',
      'За спільним посиланням можна завантажити вибрані файли або всю групу одним ZIP-архівом.',
      'Виберіть APK для свого пристрою Android, щоб зменшити обсяг завантаження оновлення.',
    ],
    '0.1.0-alpha.5': [
      'На комп’ютері й телефоні Kaze має нову піктограму з бурундуком.',
      'Спробуйте каштанову палітру у світлій або темній темі. У розділі «Налаштування → Колір» замість системного або власного кольору виберіть Kaze.',
      'На Android бурундук з’явився на тематичних піктограмах, у швидких налаштуваннях і сповіщеннях про передавання.',
      'У macOS попередній результат зникає з піктограми в Dock, коли ви закриваєте результати або починаєте нове передавання.',
    ],
    '0.1.0-alpha.4': [
      'На телефоні в альбомній орієнтації файли й пристрої поблизу видно поруч. Кнопка надсилання доступна й під час гортання списку.',
      'Після повороту планшета чи зміни розміру розділеного екрана вибрані файли й пристрої зберігаються. У широких вікнах видно дві панелі.',
      'Гортайте фото, якими поділилися з Android, поки мініатюри завантажуються у фоновому режимі.',
      'Коли закриваєте панель надсилання, інший пристрій або порожній екран Kaze більше не блимає.',
      'Під час перегляду вхідних файлів довгі назви залишаються в одному рядку.',
    ],
    '0.1.0-alpha.3': [
      'Стежте за перебігом передавання на тому ж екрані. Натисніть рядок пристрою, щоб відкрити папку призначення.',
      'Переглядайте вхідні файли, повідомлення й посилання на тому ж екрані. Після завершення ви повернетеся до попереднього вибору.',
      'Коли ви ділитеся з іншої програми Android, її видно за панеллю Kaze.',
      'У Провіднику Windows програму Kaze можна знайти в меню «Надіслати».',
    ],
    '0.1.0-alpha.2': [
      'Коли ви змінюєте розмір, розгортаєте чи відновлюєте вікно на комп’ютері, пристрої поблизу й вибрані файли залишаються поруч.',
      'Увімкніть у налаштуваннях «Запам’ятовувати розмір і положення вікна», щоб під час запуску Kaze відновлювався останній розмір звичайного вікна.',
    ],
    '0.1.0-alpha.1': [
      'Надсилайте файли з комп’ютера або виберіть папку для наступної групи вхідних файлів.',
      'У програмі на телефоні торкніться «Поділитися», перевірте вибране й укажіть один або кілька пристроїв.',
      'Початковий час зміни файлів зберігається, якщо це підтримують джерело й місце призначення.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$uk extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Що нового у ${version}';
  @override
  late final _Translations$whatsNewPage$changes$uk changes = _Translations$whatsNewPage$changes$uk._(_root);
}

// Path: dialogs
class _Translations$dialogs$uk extends Translations$dialogs$en {
  _Translations$dialogs$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$uk addFile = _Translations$dialogs$addFile$uk._(_root);
  @override
  late final _Translations$dialogs$openFile$uk openFile = _Translations$dialogs$openFile$uk._(_root);
  @override
  late final _Translations$dialogs$addressInput$uk addressInput = _Translations$dialogs$addressInput$uk._(_root);
  @override
  late final _Translations$dialogs$cancelSession$uk cancelSession = _Translations$dialogs$cancelSession$uk._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$uk cannotOpenFile = _Translations$dialogs$cannotOpenFile$uk._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$uk encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$uk._(_root);
  @override
  late final _Translations$dialogs$errorDialog$uk errorDialog = _Translations$dialogs$errorDialog$uk._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$uk favoriteDialog = _Translations$dialogs$favoriteDialog$uk._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$uk favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$uk._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$uk favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$uk._(_root);
  @override
  late final _Translations$dialogs$fileInfo$uk fileInfo = _Translations$dialogs$fileInfo$uk._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$uk fileNameInput = _Translations$dialogs$fileNameInput$uk._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$uk historyClearDialog = _Translations$dialogs$historyClearDialog$uk._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$uk localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$uk._(_root);
  @override
  late final _Translations$dialogs$messageInput$uk messageInput = _Translations$dialogs$messageInput$uk._(_root);
  @override
  late final _Translations$dialogs$noFiles$uk noFiles = _Translations$dialogs$noFiles$uk._(_root);
  @override
  late final _Translations$dialogs$noPermission$uk noPermission = _Translations$dialogs$noPermission$uk._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$uk notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$uk._(_root);
  @override
  late final _Translations$dialogs$qr$uk qr = _Translations$dialogs$qr$uk._(_root);
  @override
  late final _Translations$dialogs$quickActions$uk quickActions = _Translations$dialogs$quickActions$uk._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$uk quickSaveNotice = _Translations$dialogs$quickSaveNotice$uk._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$uk quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$uk._(_root);
  @override
  late final _Translations$dialogs$pin$uk pin = _Translations$dialogs$pin$uk._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$uk sendModeHelp = _Translations$dialogs$sendModeHelp$uk._(_root);
  @override
  late final _Translations$dialogs$zoom$uk zoom = _Translations$dialogs$zoom$uk._(_root);
}

// Path: sanitization
class _Translations$sanitization$uk extends Translations$sanitization$en {
  _Translations$sanitization$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Назва файлу не може бути порожньою';
  @override
  String get invalid => 'Назва файлу містить недопустимі символи';
}

// Path: tray
class _Translations$tray$uk extends Translations$tray$en {
  _Translations$tray$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Вийти з Kaze';
  @override
  String get closeWindows => 'Вийти';
}

// Path: web
class _Translations$web$uk extends Translations$web$en {
  _Translations$web$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Введіть PIN-код';
  @override
  String get invalidPin => 'Неправильний PIN-код';
  @override
  String get tooManyAttempts => 'Забагато спроб';
  @override
  String get rejected => 'Відхилено';
  @override
  String get files => 'Файли';
  @override
  String get fileName => 'Назва файлу';
  @override
  String get size => 'Розмір';
}

// Path: assetPicker
class _Translations$assetPicker$uk extends Translations$assetPicker$en {
  _Translations$assetPicker$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Підтвердити';
  @override
  String get cancel => 'Скасувати';
  @override
  String get edit => 'Редагувати';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Не вдалося завантажити';
  @override
  String get original => 'Оригінал';
  @override
  String get preview => 'Передперегляд';
  @override
  String get select => 'Вибрати';
  @override
  String get emptyList => 'Список порожній';
  @override
  String get unSupportedAssetType => 'Непідтримуваний тип файлу.';
  @override
  String get unableToAccessAll => 'Не вдалося отримати доступ до всіх файлів на пристрої';
  @override
  String get viewingLimitedAssetsTip => 'Програма може переглядати тільки файли та альбоми, до яких вона має доступ.';
  @override
  String get changeAccessibleLimitedAssets => 'Дозволити доступ до додаткових файлів';
  @override
  String get accessAllTip =>
      'Програма має доступ тільки до деяких файлів на пристрої. Перейдіть до системних налаштувань та дозвольте програмі отримати доступ до всіх медіафайлів на пристрої.';
  @override
  String get goToSystemSettings => 'Перейти до системних налаштувань';
  @override
  String get accessLimitedAssets => 'Продовжити з обмеженим доступом';
  @override
  String get accessiblePathName => 'Доступні файли';
  @override
  String get sTypeAudioLabel => 'Аудіо';
  @override
  String get sTypeImageLabel => 'Зображення';
  @override
  String get sTypeVideoLabel => 'Відео';
  @override
  String get sTypeOtherLabel => 'Інші медіафайли';
  @override
  String get sActionPlayHint => 'відтворити';
  @override
  String get sActionPreviewHint => 'передперегляд';
  @override
  String get sActionSelectHint => 'вибрати';
  @override
  String get sActionSwitchPathLabel => 'змінити шлях';
  @override
  String get sActionUseCameraHint => 'використати камеру';
  @override
  String get sNameDurationLabel => 'тривалість';
  @override
  String get sUnitAssetCountLabel => 'кількість';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$uk extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Порт:';
  @override
  String get alias => 'Назва пристрою:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$uk extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Завжди запитувати';
  @override
  String get favorites => 'Лише улюблені';
  @override
  String get on => 'Усі пристрої';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$uk extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Вибрати вміст';
  @override
  String get contentHint => 'Файли, папки, фото або текст';
  @override
  String get receiverOff => 'Приймання вимкнено';
  @override
  String get stoppingReceiver => 'Зупинення приймання';
  @override
  String get receiverInUse => 'Це налаштування можна змінити після завершення передавання та спільного доступу.';
  @override
  String get receiverChanged => 'Стан приймання змінився. Перевірте його й спробуйте ще раз.';
  @override
  String get receiverStopFailed => 'Не вдалося підтвердити зупинення приймання.';
  @override
  String selected({required Object n}) => 'Вибрано: ${n}';
  @override
  String get clear => 'Очистити';
  @override
  String get cleared => 'Вибір скасовано';
  @override
  String get undo => 'Скасувати дію';
  @override
  String get newDevice => 'Додати пристрій';
  @override
  String get to => 'Надіслати на';
  @override
  String several({required Object n}) => 'Надіслати на пристрої (${n})';
  @override
  String get link => 'Посилання';
  @override
  String get browse => 'Переглянути файли';
  @override
  String get browseHint => 'Виберіть кілька файлів у системному вікні вибору';
  @override
  String get folder => 'Вибрати папку';
  @override
  String get folderHint => 'Додати файли з вкладених папок';
  @override
  String get emptyFolder => 'У цій папці немає файлів для надсилання.';
  @override
  String get receive => 'Прийняти файли?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$uk extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Готово до надсилання';
  @override
  String get empty => 'Поки нічого не вибрано';
  @override
  String pasteHint({required Object shortcut}) => 'Натисніть ${shortcut}, щоб вставити файли, зображення або текст';
  @override
  String get remove => 'Вилучити з вибраного';
  @override
  String get clear => 'Скасувати вибір';
  @override
  String get title => 'Вибір';
  @override
  String files({required Object files}) => 'Вибрано файлів: ${files}';
  @override
  String size({required Object size}) => 'Розмір: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$uk extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Камера';
  @override
  String get albums => 'Альбоми';
  @override
  String get images => 'Зображення';
  @override
  String get audio => 'Аудіо';
  @override
  String get videos => 'Відео';
  @override
  String get otherFiles => 'Інші файли';
  @override
  String get file => 'Файл';
  @override
  String get folder => 'Папка';
  @override
  String get media => 'Медіа';
  @override
  String get text => 'Текст';
  @override
  String get app => 'Програма';
  @override
  String get clipboard => 'Буфер обміну';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$uk extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Один отримувач';
  @override
  String get multiple => 'Декілька отримувачів';
  @override
  String get link => 'Поділитися через посилання';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$uk extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Загальні';
  @override
  String get brightness => 'Тема';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$uk brightnessOptions = _Translations$settingsTab$general$brightnessOptions$uk._(
    _root,
  );
  @override
  String get color => 'Колір';
  @override
  late final _Translations$settingsTab$general$colorOptions$uk colorOptions = _Translations$settingsTab$general$colorOptions$uk._(_root);
  @override
  String get language => 'Мова';
  @override
  late final _Translations$settingsTab$general$languageOptions$uk languageOptions = _Translations$settingsTab$general$languageOptions$uk._(_root);
  @override
  String get saveWindowPlacement => 'Зберігати розташування вікна після виходу';
  @override
  String get saveWindowPlacementWindows => 'Запам’ятовувати розмір і положення вікна';
  @override
  String get alwaysOnTop => 'Поверх усіх вікон';
  @override
  String get alwaysOnTopUnavailable => 'Не підтримується у Wayland';
  @override
  String get minimizeToTray => 'Згортати в системний трей/смугу меню при закритті';
  @override
  String get launchAtStartup => 'Автозапуск';
  @override
  String get launchMinimized => 'Прихований автозапуск';
  @override
  String get showInContextMenu => 'Показувати Kaze в меню Провідника';
  @override
  String get contextMenuHint =>
      'Клацніть файли правою кнопкою миші й виберіть «Надіслати → Kaze». Щоб отримувати файли в папку, клацніть правою кнопкою вільне місце в ній.';
  @override
  String get softwareRendering => 'Програмний рендеринг';
  @override
  String get softwareRenderingDescription =>
      'Використовуйте, якщо вікно залишається порожнім, працює зі збоями або закривається під час запуску. Набуде чинності після перезапуску.';
  @override
  String get animations => 'Анімації';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$uk extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Отримання';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Автозавершення';
  @override
  String get destination => 'Зберігати в папку';
  @override
  String get downloads => 'Завантаження';
  @override
  String get saveToGallery => 'Зберігати медіафайли в галерею';
  @override
  String get saveToHistory => 'Зберігати історію';
  @override
  String get verifyChecksums => 'Перевіряти контрольні суми під час отримання файлів';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$uk extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Надсилання';
  @override
  String get shareViaLinkAutoAccept => 'Автоматично приймати запити в режимі «Поділитися через посилання»';
  @override
  String get createChecksums => 'Створювати контрольні суми під час надсилання файлів';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$uk extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Мережа';
  @override
  String get needRestart => 'Щоб застосувати зміни, перезапустіть приймання';
  @override
  String get server => 'Приймання файлів';
  @override
  String get alias => 'Назва пристрою';
  @override
  String get deviceType => 'Тип пристрою';
  @override
  late final _Translations$settingsTab$network$deviceTypes$uk deviceTypes = _Translations$settingsTab$network$deviceTypes$uk._(_root);
  @override
  String get deviceModel => 'Модель пристрою';
  @override
  String get port => 'Порт';
  @override
  String get network => 'Мережа';
  @override
  late final _Translations$settingsTab$network$networkOptions$uk networkOptions = _Translations$settingsTab$network$networkOptions$uk._(_root);
  @override
  String get discoveryTimeout => 'Час очікування пошуку (мс)';
  @override
  String get invalidTimeout => 'Введіть цілу кількість мілісекунд, більшу за нуль.';
  @override
  String get useSystemName => 'Використати системну назву';
  @override
  String get generateRandomAlias => 'Згенерувати назву пристрою';
  @override
  String portWarning({required Object defaultPort}) => 'Через нестандартний порт інші пристрої можуть вас не знайти. Типовий порт: ${defaultPort}.';
  @override
  String get encryption => 'Шифрування';
  @override
  String get multicastGroup => 'Адреса групової передачі';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Через нестандартну адресу групової передачі інші пристрої можуть вас не знайти. Типова адреса: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$uk extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Інше';
  @override
  String get support => 'Підтримати LocalSend';
  @override
  String get donate => 'Пожертвувати';
  @override
  String get privacyPolicy => 'Політика конфіденційності';
  @override
  String get termsOfUse => 'Умови використання';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$uk extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Не вдалося виконати дію. Перевірте права доступу або вручну перегляньте налаштування брандмауера.';
  @override
  String confirm({required Object port}) =>
      'Ці правила дозволяють вхідні з’єднання TCP та UDP через порт ${port} для всіх мережевих профілів. Windows запитає дозвіл адміністратора.';
  @override
  String get preview => 'Переглянути команди брандмауера';
  @override
  String get symptom => 'Можна надсилати, але не отримувати';
  @override
  String solution({required Object port}) => 'Перевірте, чи дозволяє брандмауер програмі Kaze приймати з’єднання TCP та UDP через порт ${port}.';
  @override
  String get openFirewall => 'Відкрити налаштування брандмауера';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$uk extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Не вдається знайти пристрій';
  @override
  String get solution =>
      'Під’єднайте обидва пристрої до однієї локальної мережі. Порівняйте порт, адресу групової передачі й налаштування шифрування. У списку пристроїв також можна під’єднатися за IP-адресою.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$uk extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Жоден пристрій не може під’єднатися';
  @override
  String get solution =>
      'Переконайтеся, що приймання ввімкнено на обох пристроях. Деякі гостьові мережі ізолюють пристрої. Спробуйте мережу, яка дозволяє обмін даними між ними.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$uk extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Відкрити файл';
  @override
  String get showInFolder => 'Показати в папці';
  @override
  String get info => 'Інформація';
  @override
  String get deleteFromHistory => 'Видалити з історії';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$uk extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Назва';
  @override
  String get version => 'Версія';
  @override
  String protocol({required Object version}) => 'Протокол v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$uk extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Відомості про з’єднання';
  @override
  String get copy => 'Скопіювати адресу й порт';
  @override
  String get encrypted => 'Зашифроване з’єднання';
  @override
  String get unencrypted => 'З’єднання без шифрування';
  @override
  String get mixed => 'Для деяких адрес з’єднання не шифрується';
  @override
  String get unavailable => 'Немає доступної локальної адреси';
  @override
  String get you => 'Ви';
  @override
  String get outgoing => 'Із цього пристрою';
  @override
  String get incoming => 'З іншого пристрою';
  @override
  String get unreachable => 'Не вдалося під’єднатися за жодною адресою';
  @override
  String get works => 'Працює';
  @override
  String get notTested => 'Не перевірено';
  @override
  String get failed => 'Помилка';
  @override
  String get notSeen => 'Не виявлено';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$uk extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Історія з’єднань';
  @override
  String get empty => 'З’єднань ще не записано.';
  @override
  String get refresh => 'Оновити історію';
  @override
  String get copy => 'Скопіювати історію з’єднань';
  @override
  String outbound({required Object protocol, required Object host}) => 'Підключено через ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Не вдалося підключитися через ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Вхідне підключення через ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Отримано оголошення (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$uk extends Translations$progressPage$total$en {
  _Translations$progressPage$total$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$uk title = _Translations$progressPage$total$title$uk._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Файлів: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Розмір: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Швидкість: ${speed}/с';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$uk extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    m,
    other: '${m} хв',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('uk'))(
    h,
    other: '${h} год',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$uk extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$uk v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$uk._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$uk extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Додати у вибірку';
  @override
  String get content => 'Що ви хочете додати?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$uk extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Відкрити файл';
  @override
  String get content => 'Хочете відкрити отриманий файл?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$uk extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Підключитися до пристрою';
  @override
  String get hashtag => 'Хештег';
  @override
  String get ip => 'IP-адреса';
  @override
  String get recentlyUsed => 'Нещодавно використані: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$uk extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Зупинити передавання?';
  @override
  String get content => 'Файли, які не встигли передатися повністю, доведеться надіслати знову.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$uk extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не вдалося відкрити файл';
  @override
  String content({required Object file}) => 'Перевірте, чи файл «${file}» не переміщено, не перейменовано або не видалено.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$uk extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Шифрування вимкнено';
  @override
  String get content => 'Коли шифрування вимкнено, дані передаються через HTTP без шифрування.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$uk extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$uk extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Улюблені';
  @override
  String get noFavorites => 'Улюблених пристроїв поки що немає.';
  @override
  String get addFavorite => 'Додати';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$uk extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Прибрати з улюблених';
  @override
  String content({required Object name}) => 'Прибрати «${name}» з улюблених?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$uk extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Пристрій уже в улюблених. Збережіть зміни, щоб оновити його дані.';
  @override
  String get titleAdd => 'Додати до улюблених';
  @override
  String get titleEdit => 'Змінити улюблений пристрій';
  @override
  String get name => 'Назва пристрою';
  @override
  String get auto => '(автоматично)';
  @override
  String get ip => 'IP-адреса';
  @override
  String get port => 'Порт';
  @override
  String get invalidPort => 'Введіть ціле число від 1 до 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$uk extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Інформація про файл';
  @override
  String get fileName => 'Назва файлу:';
  @override
  String get path => 'Шлях:';
  @override
  String get size => 'Розмір:';
  @override
  String get sender => 'Відправник:';
  @override
  String get time => 'Час:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$uk extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Перейменувати файл';
  @override
  String original({required Object original}) => 'Оригінальне ім\'я файлу: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$uk extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Очистити історію';
  @override
  String get content => 'Ви справді хочете видалити всю історію?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$uk extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Не вдалося відкрити налаштування. Перевірте дозволи Kaze вручну.';
  @override
  String get title => 'Дозволити доступ до локальної мережі';
  @override
  String get description => 'Щоб знаходити пристрої поблизу й передавати файли, надайте Kaze доступ до локальної мережі в системних налаштуваннях.';
  @override
  String get gotoSettings => 'Відкрити налаштування';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$uk extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Введіть повідомлення';
  @override
  String get multiline => 'Багаторядкове';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$uk extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Не вибрано жодного файлу';
  @override
  String get content => 'Будь ласка, додайте як мінімум один файл.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$uk extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Немає дозволу';
  @override
  String get content => 'Доступ заборонено. Перевірте дозволи Kaze в налаштуваннях.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$uk extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Недоступно';
  @override
  String get content => 'Ця функція доступна тільки на:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$uk extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-код';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$uk extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Групове перейменування';
  @override
  String get counter => 'Нумерація';
  @override
  String get prefix => 'Префікс назви';
  @override
  String get padZero => 'Додати нулі на початку номера';
  @override
  String get sortBeforeCount => 'Спочатку впорядкувати за назвою';
  @override
  String get random => 'Випадково';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$uk extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Будь-хто в цій мережі зможе надсилати вам файли без підтвердження.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$uk extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze автоматично прийматиме файли з улюблених пристроїв.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$uk extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Цей PIN-код знадобиться всім, хто відкриє посилання для завантаження.';
  @override
  String get receiveHint => 'Щоб надіслати файли на цей пристрій, відправникам знадобиться цей PIN-код.';
  @override
  String get field => 'PIN-код';
  @override
  String get retry => 'Неправильний PIN-код. Спробуйте ще раз.';
  @override
  String get setTitle => 'Установити PIN-код';
  @override
  String get title => 'Введіть PIN-код';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$uk extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Режими надсилання';
  @override
  String get single => 'Надіслати на один пристрій і скасувати вибір після передавання.';
  @override
  String get multiple => 'Зберегти вибір, щоб надіслати на інші пристрої.';
  @override
  String get link => 'Поділіться посиланням, щоб інші користувачі цієї мережі могли завантажити вибрані файли в браузері.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$uk extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Збільшити посилання';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$uk extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системна';
  @override
  String get dark => 'Темна';
  @override
  String get light => 'Світла';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$uk extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системний';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Власний';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$uk extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Системна';
  @override
  String get search => 'Пошук мови';
  @override
  String get noResults => 'Мов не знайдено';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$uk extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Мобільний пристрій';
  @override
  String get desktop => 'Комп’ютер';
  @override
  String get web => 'Браузер';
  @override
  String get headless => 'Командний рядок';
  @override
  String get server => 'Сервер';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$uk extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Усі';
  @override
  String get filtered => 'З фільтром';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$uk extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Загальний перебіг передавання (${time})';
  @override
  String get finishedError => 'Завершено з помилкою';
  @override
  String get canceledSender => 'Скасовано відправником';
  @override
  String get canceledReceiver => 'Скасовано отримувачем';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$uk extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$uk._(TranslationsUk root) : this._root = root, super.internal(root);

  final TranslationsUk _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Шифрування більше не сповільнює передачу даних. Якщо ви раніше вимкнули його на цьому пристрої, тепер воно знову увімкнене.',
    'Запити від улюблених тепер приймаються автоматично. Ця функція увімкнена за замовчуванням, і її можна вимкнути в налаштуваннях.',
    'На Android передача даних тепер триває, навіть коли програма працює у фоновому режимі або екран вимкнено. На iOS програма й надалі повинна залишатися на передньому плані.',
  ];
}
