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
class TranslationsPl extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsPl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.pl,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <pl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsPl _root = this; // ignore: unused_field

  @override
  TranslationsPl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$pl safety = _Translations$safety$pl._(_root);
  @override
  late final _Translations$failures$pl failures = _Translations$failures$pl._(_root);
  @override
  late final _Translations$general$pl general = _Translations$general$pl._(_root);
  @override
  late final _Translations$receiveTab$pl receiveTab = _Translations$receiveTab$pl._(_root);
  @override
  late final _Translations$favoriteDevices$pl favoriteDevices = _Translations$favoriteDevices$pl._(_root);
  @override
  late final _Translations$sendTab$pl sendTab = _Translations$sendTab$pl._(_root);
  @override
  late final _Translations$settingsTab$pl settingsTab = _Translations$settingsTab$pl._(_root);
  @override
  late final _Translations$troubleshootPage$pl troubleshootPage = _Translations$troubleshootPage$pl._(_root);
  @override
  late final _Translations$networkInterfacesPage$pl networkInterfacesPage = _Translations$networkInterfacesPage$pl._(_root);
  @override
  late final _Translations$receiveHistoryPage$pl receiveHistoryPage = _Translations$receiveHistoryPage$pl._(_root);
  @override
  late final _Translations$apkPickerPage$pl apkPickerPage = _Translations$apkPickerPage$pl._(_root);
  @override
  late final _Translations$deviceDetailsPage$pl deviceDetailsPage = _Translations$deviceDetailsPage$pl._(_root);
  @override
  late final _Translations$verifyPage$pl verifyPage = _Translations$verifyPage$pl._(_root);
  @override
  late final _Translations$receivePage$pl receivePage = _Translations$receivePage$pl._(_root);
  @override
  late final _Translations$receiveOptionsPage$pl receiveOptionsPage = _Translations$receiveOptionsPage$pl._(_root);
  @override
  late final _Translations$sendPage$pl sendPage = _Translations$sendPage$pl._(_root);
  @override
  late final _Translations$progressPage$pl progressPage = _Translations$progressPage$pl._(_root);
  @override
  late final _Translations$webSharePage$pl webSharePage = _Translations$webSharePage$pl._(_root);
  @override
  late final _Translations$webReceivePage$pl webReceivePage = _Translations$webReceivePage$pl._(_root);
  @override
  late final _Translations$aboutPage$pl aboutPage = _Translations$aboutPage$pl._(_root);
  @override
  late final _Translations$donationPage$pl donationPage = _Translations$donationPage$pl._(_root);
  @override
  late final _Translations$diagnostics$pl diagnostics = _Translations$diagnostics$pl._(_root);
  @override
  late final _Translations$changelogPage$pl changelogPage = _Translations$changelogPage$pl._(_root);
  @override
  late final _Translations$whatsNewPage$pl whatsNewPage = _Translations$whatsNewPage$pl._(_root);
  @override
  late final _Translations$dialogs$pl dialogs = _Translations$dialogs$pl._(_root);
  @override
  late final _Translations$sanitization$pl sanitization = _Translations$sanitization$pl._(_root);
  @override
  late final _Translations$tray$pl tray = _Translations$tray$pl._(_root);
  @override
  late final _Translations$web$pl web = _Translations$web$pl._(_root);
  @override
  late final _Translations$assetPicker$pl assetPicker = _Translations$assetPicker$pl._(_root);
}

// Path: safety
class _Translations$safety$pl extends Translations$safety$en {
  _Translations$safety$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Niezweryfikowane urządzenie';
  @override
  String get review => 'Przed odebraniem sprawdź źródło';
  @override
  String get manual => 'Otwórz w menedżerze plików';
  @override
  String get manualHint => 'Aplikacja Kaze zapisała plik, ale go nie uruchomi. Przed otwarciem sprawdź jego nazwę i źródło.';
}

// Path: failures
class _Translations$failures$pl extends Translations$failures$en {
  _Translations$failures$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Nie udało się zaktualizować historii. Spróbuj ponownie.';
  @override
  String get deviceName => 'Nie udało się odczytać nazwy urządzenia. Wpisz nazwę lub wygeneruj nową.';
  @override
  String get setting => 'Nie udało się zapisać ustawienia. Spróbuj ponownie.';
  @override
  String get pinLimit => 'Poproś odbiorcę o sprawdzenie kodu PIN i ponowne uruchomienie odbierania. Potem spróbuj wysłać ponownie.';
  @override
  String get clipboardRead => 'Nie udało się odczytać schowka. Skopiuj element jeszcze raz i ponów próbę.';
  @override
  String get clipboardWrite => 'Nie udało się zaktualizować schowka';
  @override
  String get clipboardWriteHint => 'Zawartość dotarła do Kaze. Skopiuj ją bezpośrednio z transferu.';
  @override
  String get clipboardRevoked =>
      'Synchronizacja schowka z tym urządzeniem jest wyłączona. Rozpocznij nowy transfer, aby wysłać zawartość w zwykły sposób.';
  @override
  String get clipboardMissing => 'Skopiowany plik nie jest już dostępny. Skopiuj go ponownie.';
  @override
  String get unreachable => 'Nie można połączyć się z urządzeniem odbiorcy';
  @override
  String get unreachableHint => 'Połącz oba urządzenia z tą samą siecią. Na drugim urządzeniu otwórz Kaze i włącz odbieranie.';
  @override
  String get address => 'Nie można połączyć się z tym urządzeniem';
  @override
  String get addressHint => 'Sprawdź adres i port. Upewnij się, że na drugim urządzeniu włączono odbieranie.';
  @override
  String get localAddress => 'To adres tego urządzenia';
  @override
  String get localAddressHint => 'Wpisz adres urządzenia, z którym chcesz się połączyć.';
  @override
  String get identity => 'Nie udało się zweryfikować urządzenia';
  @override
  String get identityHint => 'Porównaj dane urządzenia z drugą osobą i ponownie wybierz urządzenie.';
  @override
  String get timeout => 'Upłynął limit czasu połączenia';
  @override
  String get timeoutHint => 'Sprawdź połączenie na obu urządzeniach i spróbuj ponownie.';
  @override
  String get interrupted => 'Transfer przerwany';
  @override
  String get interruptedHint => 'Sprawdź, które pliki dotarły. Po przywróceniu połączenia nadawca może ponownie wysłać brakujące pliki.';
  @override
  String get busy => 'Poprzedni transfer wciąż się kończy';
  @override
  String get busyHint => 'Spróbuj ponownie za chwilę.';
  @override
  String get expired => 'Prośba wygasła';
  @override
  String get expiredHint => 'Poproś nadawcę o ponowne wysłanie plików.';
  @override
  String get checksum => 'Weryfikacja pliku nie powiodła się';
  @override
  String get checksumHint => 'Odebrane dane różnią się od oryginalnego pliku. Powtórz transfer.';
  @override
  String get storage => 'Za mało miejsca na urządzeniu';
  @override
  String get storageHint => 'Zwolnij miejsce lub wybierz inny folder. Następnie poproś nadawcę o ponowne wysłanie brakujących plików.';
  @override
  String get save => 'Nie udało się zapisać pliku';
  @override
  String get saveHint => 'Sprawdź folder docelowy i uprawnienia do zapisu. Następnie poproś nadawcę o ponowienie próby.';
  @override
  String get unreadable => 'Nie można odczytać pliku';
  @override
  String get unreadableHint => 'Sprawdź, czy plik nadal jest w tym samym miejscu, i wybierz go ponownie.';
  @override
  String get send => 'Nie udało się ukończyć wysyłania';
  @override
  String get sendHint => 'Sprawdź wybrane pliki i urządzenie odbiorcy, a potem spróbuj ponownie.';
  @override
  String get receive => 'Nie udało się ukończyć odbierania';
  @override
  String get receiveHint => 'Sprawdź folder docelowy i połączenie sieciowe. Następnie poproś nadawcę o ponowienie próby.';
  @override
  String get notSent => 'Nie wysłano';
  @override
  String get notReceived => 'Nie odebrano';
  @override
  String get unconfirmed => 'Nie udało się potwierdzić dostarczenia';
  @override
  String get unconfirmedHint => 'Przed ponownym wysłaniem sprawdź, czy pliki dotarły już na drugie urządzenie.';
  @override
  String get startup => 'Nie udało się uruchomić Kaze';
  @override
  String get startupHint => 'Zamknij Kaze i otwórz aplikację ponownie.';
  @override
  String get receiver => 'Nie udało się uruchomić odbierania. Sprawdź ustawienia sieci i portu, a potem spróbuj ponownie.';
  @override
  String get folder => 'Nie można otworzyć folderu. Sprawdź, czy nadal jest w tym samym miejscu.';
  @override
  String get gallery => 'Nie udało się otworzyć zdjęć. Zapisane elementy znajdziesz w galerii.';
  @override
  String get destination => 'Nie można zapisywać plików w tym folderze. Wybierz inny.';
  @override
  String get copy => 'Nie udało się skopiować do schowka. Spróbuj ponownie.';
  @override
  String get openLink => 'Nie można otworzyć linku. Sprawdź adres lub skopiuj go do przeglądarki.';
  @override
  String get logs => 'Nie udało się wczytać historii połączeń';
  @override
  String get refreshLogs => 'Nie udało się odświeżyć historii. Wyświetlono poprzednie wpisy.';
  @override
  String get shareLink => 'Sprawdź sieć i upewnij się, że odbieranie jest włączone. Następnie spróbuj ponownie.';
  @override
  String get share => 'Nie udało się udostępnić elementów. Ponownie wybierz pliki lub urządzenie.';
  @override
  String get favorite => 'Nie udało się zaktualizować ulubionych. Spróbuj ponownie.';
  @override
  String get nickname => 'Nie udało się zapisać nazwy własnej. Spróbuj ponownie.';
  @override
  String get summary => 'Transfer nieukończony';
}

// Path: general
class _Translations$general$pl extends Translations$general$en {
  _Translations$general$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Akceptuj';
  @override
  String get accepted => 'Przyjęto';
  @override
  String get add => 'Dodaj';
  @override
  String get advanced => 'Zaawansowane';
  @override
  String get cancel => 'Anuluj';
  @override
  String get close => 'Zamknij';
  @override
  String get confirm => 'Potwierdź';
  @override
  String get continueStr => 'Dalej';
  @override
  String get copy => 'Kopiuj';
  @override
  String get copiedToClipboard => 'Skopiowano do schowka';
  @override
  String get decline => 'Odrzuć';
  @override
  String get done => 'Gotowe';
  @override
  String get delete => 'Usuń';
  @override
  String get edit => 'Edytuj';
  @override
  String get error => 'Błąd';
  @override
  String get example => 'Przykład';
  @override
  String get files => 'Pliki';
  @override
  String get finished => 'Ukończono';
  @override
  String get hide => 'Ukryj';
  @override
  String get off => 'Wyłączony';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Włączony';
  @override
  String get online => 'Online';
  @override
  String get open => 'Otwórz';
  @override
  String get queue => 'W kolejce';
  @override
  String get quickSave => 'Automatyczny zapis';
  @override
  String get quickSaveFromFavorites => 'Automatyczny zapis z ulubionych urządzeń';
  @override
  String get renamed => 'Zmieniono nazwę';
  @override
  String get reset => 'Cofnij zmiany';
  @override
  String get restart => 'Uruchom ponownie';
  @override
  String get settings => 'Ustawienia';
  @override
  String get skipped => 'Pominięto';
  @override
  String get start => 'Uruchom';
  @override
  String get stop => 'Zatrzymaj';
  @override
  String get save => 'Zapisz';
  @override
  String get unchanged => 'Bez zmian';
  @override
  String get unknown => 'Nieznane';
  @override
  String get noItemInClipboard => 'Schowek jest pusty.';
}

// Path: receiveTab
class _Translations$receiveTab$pl extends Translations$receiveTab$en {
  _Translations$receiveTab$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odbierz';
  @override
  late final _Translations$receiveTab$infoBox$pl infoBox = _Translations$receiveTab$infoBox$pl._(_root);
  @override
  late final _Translations$receiveTab$quickSave$pl quickSave = _Translations$receiveTab$quickSave$pl._(_root);
  @override
  String get link => 'Odbierz przez link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$pl extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Ulubione';
  @override
  String get other => 'Inne urządzenia';
  @override
  String get missing => 'Nie znaleziono';
  @override
  String offlineGroup({required Object n}) => 'Niedostępne ulubione (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Nie udało się połączyć z urządzeniami (${n})';
  @override
  String get reconnect => 'Połącz ponownie';
  @override
  String get refresh => 'Wyszukaj ponownie niedostępne urządzenia z ulubionych';
  @override
  String get remembered => 'Po ponownym połączeniu urządzenie zostanie znów wybrane';
  @override
  String get connect => 'Połącz';
  @override
  String get save => 'Dodaj też do ulubionych';
  @override
  String get update => 'Zaktualizuj i wybierz';
  @override
  String get removeFavorite => 'Usuń z ulubionych';
  @override
  String get ipRequired => 'Wpisz adres IP.';
  @override
  String get sticky => 'Nawet po zmianie adresu Kaze sprawdza, czy ponownie łączy się z tym samym urządzeniem.';
  @override
  String get fullAddress => 'Wpisz pełny adres IP';
  @override
  String get shortAddress => 'Użyj tylko ostatniego oktetu';
  @override
  String get editAddress => 'Edytuj adres';
  @override
  String get saveAndSelect => 'Zapisz i wybierz';
  @override
  String get check => 'Sprawdź urządzenie';
  @override
  String get checkHint => 'Sprawdź nazwę i adres urządzenia przed dodaniem go do ulubionych.';
  @override
  String get updateHint => 'To urządzenie jest już w ulubionych. Po aktualizacji adresu nazwa własna pozostanie bez zmian.';
}

// Path: sendTab
class _Translations$sendTab$pl extends Translations$sendTab$en {
  _Translations$sendTab$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Za mało miejsca, aby dodać te elementy. Zwolnij miejsce na tym urządzeniu i spróbuj ponownie.';
  @override
  String get readFailed => 'Nie można odczytać wybranych elementów. Sprawdź, czy nadal są dostępne, i wybierz je ponownie.';
  @override
  String get mediaFailed => 'Nie można otworzyć biblioteki zdjęć. Spróbuj ponownie lub wybierz plik.';
  @override
  late final _Translations$sendTab$mobile$pl mobile = _Translations$sendTab$mobile$pl._(_root);
  @override
  String get ready => 'Gotowe do odbioru';
  @override
  String get startingReceiver => 'Uruchamianie odbierania';
  @override
  String get replaceContent => 'Zastąp wybór';
  @override
  String get dropToReplace => 'Upuść, aby zastąpić bieżący wybór';
  @override
  String get noDevices => 'Brak urządzeń w pobliżu';
  @override
  String get chooseDevice => 'Wybierz urządzenie';
  @override
  String get connectByIp => 'Połącz przez IP';
  @override
  String get preparingShare => 'Przygotowywanie udostępnionych elementów';
  @override
  String get connecting => 'Łączenie z urządzeniem';
  @override
  String get scanning => 'Wyszukiwanie urządzeń w pobliżu…';
  @override
  String get discoveryHint => 'Otwórz Kaze na obu urządzeniach i połącz je z tą samą siecią.';
  @override
  String sendTo({required Object device}) => 'Wyślij do ${device}';
  @override
  String get ipSuffix => 'Ostatni oktet';
  @override
  String get dropHere => 'Upuść tutaj pliki lub foldery';
  @override
  String get selectFiles => 'Wybierz pliki';
  @override
  String get receiveHere => 'Odbierz tutaj następną partię';
  @override
  String get currentBatch => 'Ostatnio odebrane';
  @override
  String get nextBatch => 'Następna partia zostanie zapisana w';
  @override
  String get restoreFolder => 'Użyj domyślnego folderu';
  @override
  String get invalidFolder => 'Wybierz jeden istniejący folder dla następnego transferu.';
  @override
  String get shareFailed => 'Nie udało się otworzyć części udostępnionych plików. Wybierz je ponownie w Kaze.';
  @override
  String get pickerFailed => 'Nie udało się otworzyć systemowego okna wyboru plików. Spróbuj udostępnić pliki aplikacji Kaze z menedżera plików.';
  @override
  String get unreadableSelection => 'Nie można odczytać części wybranych plików. Wybierz je ponownie.';
  @override
  String get cameraFailed => 'Nie udało się zrobić zdjęcia. Spróbuj ponownie lub wybierz zdjęcie z albumu.';
  @override
  String get transfers => 'Transfery';
  @override
  String get chooseContent => 'Wybierz, co wysłać';
  @override
  String get transfer => 'Transfer';
  @override
  String get attribution => 'Kaze bazuje na projekcie LocalSend. Cedarflake rozwija go niezależnie.';
  @override
  String get title => 'Wyślij';
  @override
  late final _Translations$sendTab$selection$pl selection = _Translations$sendTab$selection$pl._(_root);
  @override
  late final _Translations$sendTab$picker$pl picker = _Translations$sendTab$picker$pl._(_root);
  @override
  String get shareIntentInfo => 'Możesz także skorzystać z funkcji „Udostępnij” swojego urządzenia mobilnego, aby łatwiej wybierać pliki.';
  @override
  String get nearbyDevices => 'Pobliskie urządzenia';
  @override
  String get thisDevice => 'To urządzenie';
  @override
  String get scan => 'Szukaj urządzeń';
  @override
  String get manualSending => 'Wysyłanie ręczne';
  @override
  String get sendMode => 'Tryb wysyłania';
  @override
  late final _Translations$sendTab$sendModes$pl sendModes = _Translations$sendTab$sendModes$pl._(_root);
  @override
  String get sendModeHelp => 'Wyjaśnienie';
  @override
  String get help => 'Sprawdź, czy oba urządzenia są w tej samej sieci.';
  @override
  String get placeItems => 'Umieść elementy do udostępnienia.';
}

// Path: settingsTab
class _Translations$settingsTab$pl extends Translations$settingsTab$en {
  _Translations$settingsTab$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ustawienia';
  @override
  late final _Translations$settingsTab$general$pl general = _Translations$settingsTab$general$pl._(_root);
  @override
  late final _Translations$settingsTab$receive$pl receive = _Translations$settingsTab$receive$pl._(_root);
  @override
  late final _Translations$settingsTab$send$pl send = _Translations$settingsTab$send$pl._(_root);
  @override
  late final _Translations$settingsTab$network$pl network = _Translations$settingsTab$network$pl._(_root);
  @override
  late final _Translations$settingsTab$other$pl other = _Translations$settingsTab$other$pl._(_root);
  @override
  String get advancedSettings => 'Zaawansowane ustawienia';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$pl extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rozwiązywanie problemów';
  @override
  String get subTitle => 'Porównaj te ustawienia na obu urządzeniach.';
  @override
  String get solution => 'Rozwiązanie:';
  @override
  String get fixButton => 'Zezwól na połączenia przychodzące';
  @override
  late final _Translations$troubleshootPage$firewall$pl firewall = _Translations$troubleshootPage$firewall$pl._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$pl noDiscovery = _Translations$troubleshootPage$noDiscovery$pl._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$pl noConnection = _Translations$troubleshootPage$noConnection$pl._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$pl extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfejsy sieciowe';
  @override
  String get info => 'Kaze domyślnie korzysta ze wszystkich dostępnych sieci. Wybierz sieci do wykluczenia i uruchom ponownie odbieranie.';
  @override
  String get preview => 'Podgląd';
  @override
  String get whitelist => 'Biała lista';
  @override
  String get blacklist => 'Czarna lista';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$pl extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Ukończono częściowo';
  @override
  String get timedOut => 'Upłynął limit czasu';
  @override
  String get declined => 'Odrzucono';
  @override
  String get withdrawn => 'Wycofano';
  @override
  String get canceled => 'Anulowano';
  @override
  String get failed => 'Niepowodzenie';
  @override
  String get clipboardFile => 'Plik ze schowka';
  @override
  String get clipboardExpired => 'Plik ze schowka wygasł';
  @override
  String get earlier => 'Wcześniejsze wpisy';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    n,
    one: '${n} element',
    few: '${n} elementy',
    many: '${n} elementów',
    other: '${n} elementu',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    n,
    one: '${n} transfer',
    few: '${n} transfery',
    many: '${n} transferów',
    other: '${n} transferu',
  );
  @override
  String get title => 'Historia';
  @override
  String get openFolder => 'Otwórz folder';
  @override
  String get deleteHistory => 'Wyczyść historię';
  @override
  String get empty => 'Nie ma jeszcze transferów';
  @override
  String get hint => 'Tutaj pojawią się wysłane i odebrane pliki oraz wiadomości.';
  @override
  String get disabledHint => 'Aby zapisywać nowe transfery, włącz w ustawieniach opcję „Zapisuj w historii”.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$pl entryActions = _Translations$receiveHistoryPage$entryActions$pl._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$pl extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikacje (APK)';
  @override
  String get excludeSystemApps => 'Wyklucz aplikacje systemowe';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Pomiń aplikacje, których nie można uruchomić';
  @override
  String get filters => 'Filtruj aplikacje';
  @override
  String get noResults => 'Brak pasujących aplikacji';
  @override
  String get loadFailed => 'Nie udało się wczytać aplikacji';
  @override
  String apps({required Object n}) => 'Aplikacje: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$pl extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synchronizuj schowek';
  @override
  String get clipboardSyncHint =>
      'Gdy obie strony włączą synchronizację, wysłanie przez „Schowek” zastąpi zawartość schowka na drugim urządzeniu. Kaze przechowuje pliki przez 24 godziny.';
  @override
  String get clipboardNotSaved => 'Nie udało się zapisać ustawienia. Synchronizacja jest wyłączona.';
  @override
  String get clipboardRevokePending =>
      'Synchronizacja jest tymczasowo wyłączona. Przed ponownym uruchomieniem Kaze spróbuj ponownie zapisać ustawienie.';
  @override
  String get clipboardUnavailable => 'Wymagane jest zweryfikowane połączenie szyfrowane.';
  @override
  String get title => 'Szczegóły urządzenia';
  @override
  String get nickname => 'Nazwa własna';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Widoczna tylko na tym urządzeniu. Zostaw puste pole, aby użyć nazwy urządzenia.';
  @override
  String get favorite => 'Ulubione';
  @override
  String get verify => 'Zweryfikuj tożsamość urządzenia';
  @override
  String get verifyHint => 'Sprawdź, czy ikony lub odciski cyfrowe na obu urządzeniach są identyczne.';
  @override
  late final _Translations$deviceDetailsPage$info$pl info = _Translations$deviceDetailsPage$info$pl._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$pl channels = _Translations$deviceDetailsPage$channels$pl._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$pl logs = _Translations$deviceDetailsPage$logs$pl._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$pl extends Translations$verifyPage$en {
  _Translations$verifyPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zweryfikuj';
  @override
  String get icons => 'Ikony';
  @override
  String get text => 'Tekst';
  @override
  String get question => 'Czy na drugim urządzeniu wygląda tak samo?';
}

// Path: receivePage
class _Translations$receivePage$pl extends Translations$receivePage$en {
  _Translations$receivePage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Nie udało się potwierdzić odbioru. Uruchom ponownie odbieranie plików i poproś nadawcę o kolejną próbę.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    n,
    one: 'chce wysłać Ci ${n} plik',
    few: 'chce wysłać Ci ${n} pliki',
    many: 'chce wysłać Ci ${n} plików',
    other: 'chce wysłać Ci ${n} pliku',
  );
  @override
  String get subTitleMessage => 'wysłał Ci wiadomość:';
  @override
  String get subTitleLink => 'wysłał Ci link:';
  @override
  String get canceled => 'Nadawca anulował żądanie.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$pl extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Zostanie pominięty';
  @override
  String selected({required Object selected, required Object total}) => 'Wybrano ${selected} z ${total}';
  @override
  String get title => 'Opcje odbierania';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Folder aplikacji';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Wyłączono automatycznie, ponieważ transfer zawiera foldery.';
}

// Path: sendPage
class _Translations$sendPage$pl extends Translations$sendPage$en {
  _Translations$sendPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Obliczanie sumy kontrolnej (${curr} / ${n})';
  @override
  String get waiting => 'Oczekiwanie na odbiorcę';
  @override
  String get rejected => 'Odbiorca odrzucił żądanie.';
  @override
  String get tooManyAttempts => 'Zbyt wiele prób podania kodu PIN';
  @override
  String get busy => 'Odbiorca obsługuje teraz inną prośbę.';
}

// Path: progressPage
class _Translations$progressPage$pl extends Translations$progressPage$en {
  _Translations$progressPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Odebrano pliki';
  @override
  String get sent => 'Wysłano pliki';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    n,
    one: '${n} plik',
    few: '${n} pliki',
    many: '${n} plików',
    other: '${n} pliku',
  );
  @override
  String get retry => 'Ponów';
  @override
  String get titleSending => 'Wysyłanie plików';
  @override
  String get titleReceiving => 'Odbieranie plików';
  @override
  String get savedToGallery => 'Zapisane w galerii';
  @override
  late final _Translations$progressPage$total$pl total = _Translations$progressPage$total$pl._(_root);
  @override
  late final _Translations$progressPage$remainingTime$pl remainingTime = _Translations$progressPage$remainingTime$pl._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$pl extends Translations$webSharePage$en {
  _Translations$webSharePage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Udostępnij przez link';
  @override
  String get loading => 'Przygotowywanie linku do pobrania';
  @override
  String get stopping => 'Zatrzymywanie udostępniania przez link';
  @override
  String get error => 'Nie udało się przygotować linku do pobrania';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    n,
    one: 'Otwórz ten link w przeglądarce',
    few: 'Otwórz jeden z tych linków w przeglądarce',
    many: 'Otwórz jeden z tych linków w przeglądarce',
    other: 'Otwórz jeden z tych linków w przeglądarce',
  );
  @override
  String get requests => 'Prośby';
  @override
  String get noRequests => 'Brak próśb.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Automatycznie akceptuj prośby';
  @override
  String get requirePin => 'Wymagaj kodu PIN';
  @override
  String pinHint({required Object pin}) => 'Kod PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze używa certyfikatu z podpisem własnym. Przeglądarka może poprosić o jego potwierdzenie.';
  @override
  String pendingRequests({required Object n}) => 'Oczekujące prośby: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$pl extends Translations$webReceivePage$en {
  _Translations$webReceivePage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odbierz przez link';
}

// Path: aboutPage
class _Translations$aboutPage$pl extends Translations$aboutPage$en {
  _Translations$aboutPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'O aplikacji Kaze';
  @override
  List<String> get description => [
    'Kaze pozwala przesyłać pliki, foldery i tekst między urządzeniami w tej samej sieci lokalnej. Nie potrzebujesz konta ani połączenia z internetem.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Współautorzy';
  @override
  String get packagers => 'Opiekunowie pakietów';
  @override
  String get translators => 'Tłumacze';
  @override
  String get licenses => 'Licencje oprogramowania open source';
  @override
  String get diagnostics => 'Diagnostyka';
  @override
  String get project => 'Kaze na GitHubie';
  @override
  String get credits => 'Podziękowania dla twórców LocalSend';
}

// Path: donationPage
class _Translations$donationPage$pl extends Translations$donationPage$en {
  _Translations$donationPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Przekaż darowiznę';
  @override
  String get info =>
      'LocalSend jest darmową, otwartoźródłową aplikacją bez żadnych reklam. Jeśli podoba Ci się aplikacja, możesz wesprzeć jej rozwój darowizną.';
  @override
  String donate({required Object amount}) => 'Przekaż ${amount}';
  @override
  String get thanks => 'Bardzo Ci dziękuję!';
  @override
  String get restore => 'Przywróć zakup';
}

// Path: diagnostics
class _Translations$diagnostics$pl extends Translations$diagnostics$en {
  _Translations$diagnostics$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Tryb debugowania';
  @override
  String get portableMode => 'Tryb przenośny';
  @override
  String get executable => 'Ścieżka pliku wykonywalnego';
  @override
  String get workingDirectory => 'Katalog roboczy';
  @override
  String get settingsPath => 'Plik ustawień';
  @override
  String get arguments => 'Argumenty uruchomienia';
  @override
  String get discovery => 'Wykrywanie urządzeń';
  @override
  String get httpLogs => 'Dzienniki HTTP';
  @override
  String get copyLogs => 'Kopiuj wszystkie dzienniki';
  @override
  String get clearLogs => 'Wyczyść dzienniki';
  @override
  String get clearSettings => 'Wyczyść ustawienia';
  @override
  String get clearWarning => 'Preferencje, ulubione, historia i tożsamość urządzenia zostaną usunięte. Następnie uruchom Kaze ponownie.';
  @override
  String get resetIdentity => 'Zresetuj tożsamość urządzenia';
  @override
  String get resetWarning => 'Kaze utworzy nową tożsamość tego urządzenia. Pozostałe urządzenia będą musiały ją ponownie zweryfikować.';
  @override
  String get fingerprint => 'Odcisk certyfikatu (SHA-256)';
  @override
  String get certificate => 'Certyfikat';
  @override
  String get publicKey => 'Klucz publiczny';
}

// Path: changelogPage
class _Translations$changelogPage$pl extends Translations$changelogPage$en {
  _Translations$changelogPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Nie udało się wczytać dziennika zmian.';
  @override
  String get translation => 'Tłumaczenia';
  @override
  String get mobile => 'Urządzenia mobilne';
  @override
  String get desktop => 'Komputery';
  @override
  String get breaking => 'Zmiana naruszająca zgodność';
  @override
  String get other => 'Inne zmiany';
  @override
  String get fixes => 'Poprawki błędów';
  @override
  String get performance => 'Wydajność';
  @override
  String get security => 'Bezpieczeństwo';
  @override
  String get features => 'Nowe funkcje';
  @override
  String get title => 'Dziennik zmian';
  @override
  String get preview => 'Wersja poglądowa Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'W Eksploratorze plików wybierz folder, w którym ma zostać zapisana następna partia plików.',
      'Udostępnij zawartość z aplikacji na Androidzie lub wybierz pliki w Kaze i wyślij je na kilka urządzeń.',
      'Kaze zachowuje oryginalną datę i godzinę modyfikacji pliku, jeśli pozwalają na to źródło i miejsce docelowe.',
    ],
    '0.1.0-beta.1': [
      'Ulubione urządzenia są widoczne również w trybie offline. Pliki otrzymają tylko wybrane urządzenia, które są online.',
      'Podczas łączenia przez adres IP wybierz gwiazdkę, aby sprawdzić urządzenie i dodać je do ulubionych.',
      'Na telefonie lub tablecie dotknij strzałki obok odbiorcy, aby zmienić urządzenie bez utraty zaznaczenia plików.',
      'Jeśli nie uda się otworzyć niektórych udostępnionych plików, Kaze Cię o tym powiadomi. Pozostałe pliki będą gotowe do wysłania.',
    ],
    '0.1.0-alpha.8': [
      'Na telefonie dotknij ikony urządzenia u góry ekranu, aby zobaczyć szczegóły sieci lub włączyć albo wyłączyć odbieranie.',
      'Na każdym urządzeniu otwórz szczegóły drugiego i włącz „Synchronizuj schowek”. Wyślij tekst lub obsługiwane pliki za pomocą opcji „Schowek”, a następnie wklej je na drugim urządzeniu. Samo kopiowanie niczego nie wysyła.',
      'W systemie Windows możesz w menu odbierania sprawdzić lub anulować wybór folderu dla następnej partii plików. Folder domyślny się nie zmieni.',
      'Otwórz transfer w historii, aby sprawdzić, które pliki dotarły, nawet jeśli transfer anulowano lub odebrano tylko część plików.',
      'Jeśli transfer się nie powiedzie, Kaze wyjaśni, co się stało i co możesz zrobić dalej.',
      'Pobierz samodzielne narzędzie Kaze CLI dla systemu Windows, macOS lub Linux, aby wysyłać pliki, foldery i tekst z terminala.',
    ],
    '0.1.0-alpha.7': [
      'Na tablecie z jednym panelem wybieraj pliki i multimedia nad listą urządzeń. Pobliskie urządzenia pojawiają się pod przyciskami, gdy stają się dostępne.',
      'W widoku z dwoma panelami dotknij wiersza, aby wybrać urządzenie. Gwiazdka służy do zarządzania ulubionymi, a przycisk informacji otwiera szczegóły.',
      'Na tablecie z dwoma panelami dotknij „Wyślij” przed wybraniem urządzenia. Na panelu odbiorców wybierz jedno lub więcej urządzeń albo zamknij panel, aby zachować wersję roboczą.',
      'Po obróceniu tabletu wybrane pliki i odbiorcy pozostają zaznaczeni, nawet gdy lista ulubionych jest otwarta.',
    ],
    '0.1.0-alpha.6': [
      'Na komputerze kliknij „Wyślij”, aby wybrać jedno lub więcej urządzeń. Jeśli urządzenia są już wybrane, transfer rozpocznie się od razu. Kaze zapamięta wybór na następną partię.',
      'Na komputerze kliknij wiersz urządzenia, aby je wybrać. Gwiazdka i przycisk informacji pozwalają zarządzać ulubionymi lub przeglądać szczegóły bez zmiany wyboru.',
      'Szczegóły urządzenia, historia i ustawienia korzystają z tych samych przejść między stronami i uwzględniają systemowe ograniczenie animacji.',
      'Śledź postęp przesyłania każdego pliku. Po zamknięciu wyników nadal masz dostęp do wybranych, niewysłanych elementów.',
      'Otwórz transfer w historii, aby zobaczyć jego pliki. Starsze wpisy o odbiorze bez numeru partii są wyświetlane osobno.',
      'Na Androidzie możesz zapisywać odebrane pliki w systemowym folderze Pobrane. Zdjęcia udostępnione z galerii zachowują datę i godzinę modyfikacji, jeśli są dostępne.',
      'Za pomocą udostępnionego linku pobierz wybrane pliki lub całą partię jako archiwum ZIP.',
      'Aby pobrać mniejszą aktualizację, wybierz pakiet APK odpowiedni dla swojego urządzenia z Androidem.',
    ],
    '0.1.0-alpha.5': [
      'Na komputerze i telefonie znajdziesz nową ikonę z pręgowcem.',
      'Wypróbuj nową kasztanową paletę w trybie jasnym lub ciemnym. W sekcji Ustawienia → Kolor wybierz Kaze zamiast kolorów systemowych lub własnych.',
      'Na Androidzie pręgowiec pojawia się także na ikonach dopasowanych do motywu, w szybkich ustawieniach i w powiadomieniach o transferach.',
      'W macOS ikona w Docku przestaje pokazywać poprzedni wynik po zamknięciu transferu lub rozpoczęciu nowego.',
    ],
    '0.1.0-alpha.4': [
      'Na telefonie w orientacji poziomej pliki i pobliskie urządzenia są widoczne obok siebie. Przycisk wysyłania pozostaje dostępny podczas przewijania plików.',
      'Obrót tabletu lub zmiana rozmiaru podzielonego widoku nie zmienia wyboru plików ani urządzeń. W szerokich oknach widać dwa panele.',
      'Przewijaj zdjęcia udostępnione z Androida, gdy ich miniatury wczytują się w tle.',
      'Przy zamykaniu panelu udostępniania nie miga już inne urządzenie ani pusty ekran Kaze.',
      'Podczas przeglądania przychodzących plików ich długie nazwy pozostają w jednym wierszu.',
    ],
    '0.1.0-alpha.3': [
      'Na ekranie transferów możesz śledzić postęp i otworzyć folder docelowy z wiersza urządzenia.',
      'Sprawdź przychodzące pliki, wiadomości i linki bez opuszczania ekranu transferów. Po zakończeniu wrócisz do poprzedniego wyboru.',
      'Podczas udostępniania z innej aplikacji na Androidzie pozostaje ona widoczna za panelem Kaze.',
      'W Eksploratorze plików znajdziesz Kaze w menu „Wyślij do”.',
    ],
    '0.1.0-alpha.2': [
      'Po zmianie rozmiaru, zmaksymalizowaniu lub przywróceniu okna na komputerze pobliskie urządzenia i wybrane pliki nadal są widoczne obok siebie.',
      'W ustawieniach włącz „Zapamiętaj rozmiar i położenie okna”. Przy kolejnym uruchomieniu Kaze przywróci ostatni rozmiar okna w trybie normalnym.',
    ],
    '0.1.0-alpha.1': [
      'Wysyłaj pliki z komputera lub wybierz folder na następną partię przychodzących plików.',
      'Udostępnij zawartość z aplikacji na telefonie, sprawdź wybór i wskaż jedno lub więcej urządzeń.',
      'Oryginalna data i godzina modyfikacji zostają zachowane, jeśli pozwalają na to źródło i miejsce docelowe.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$pl extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Co nowego w ${version}';
  @override
  late final _Translations$whatsNewPage$changes$pl changes = _Translations$whatsNewPage$changes$pl._(_root);
}

// Path: dialogs
class _Translations$dialogs$pl extends Translations$dialogs$en {
  _Translations$dialogs$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$pl addFile = _Translations$dialogs$addFile$pl._(_root);
  @override
  late final _Translations$dialogs$openFile$pl openFile = _Translations$dialogs$openFile$pl._(_root);
  @override
  late final _Translations$dialogs$addressInput$pl addressInput = _Translations$dialogs$addressInput$pl._(_root);
  @override
  late final _Translations$dialogs$cancelSession$pl cancelSession = _Translations$dialogs$cancelSession$pl._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$pl cannotOpenFile = _Translations$dialogs$cannotOpenFile$pl._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$pl encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$pl._(_root);
  @override
  late final _Translations$dialogs$errorDialog$pl errorDialog = _Translations$dialogs$errorDialog$pl._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$pl favoriteDialog = _Translations$dialogs$favoriteDialog$pl._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$pl favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$pl._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$pl favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$pl._(_root);
  @override
  late final _Translations$dialogs$fileInfo$pl fileInfo = _Translations$dialogs$fileInfo$pl._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$pl fileNameInput = _Translations$dialogs$fileNameInput$pl._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$pl historyClearDialog = _Translations$dialogs$historyClearDialog$pl._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$pl localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$pl._(_root);
  @override
  late final _Translations$dialogs$messageInput$pl messageInput = _Translations$dialogs$messageInput$pl._(_root);
  @override
  late final _Translations$dialogs$noFiles$pl noFiles = _Translations$dialogs$noFiles$pl._(_root);
  @override
  late final _Translations$dialogs$noPermission$pl noPermission = _Translations$dialogs$noPermission$pl._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$pl notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$pl._(_root);
  @override
  late final _Translations$dialogs$qr$pl qr = _Translations$dialogs$qr$pl._(_root);
  @override
  late final _Translations$dialogs$quickActions$pl quickActions = _Translations$dialogs$quickActions$pl._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$pl quickSaveNotice = _Translations$dialogs$quickSaveNotice$pl._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$pl quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$pl._(_root);
  @override
  late final _Translations$dialogs$pin$pl pin = _Translations$dialogs$pin$pl._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$pl sendModeHelp = _Translations$dialogs$sendModeHelp$pl._(_root);
  @override
  late final _Translations$dialogs$zoom$pl zoom = _Translations$dialogs$zoom$pl._(_root);
}

// Path: sanitization
class _Translations$sanitization$pl extends Translations$sanitization$en {
  _Translations$sanitization$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Nazwa pliku nie może być pusta';
  @override
  String get invalid => 'Nazwa pliku zawiera nieprawidłowe znaki';
}

// Path: tray
class _Translations$tray$pl extends Translations$tray$en {
  _Translations$tray$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Zakończ Kaze';
  @override
  String get closeWindows => 'Zakończ';
}

// Path: web
class _Translations$web$pl extends Translations$web$en {
  _Translations$web$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Wpisz kod PIN';
  @override
  String get invalidPin => 'Nieprawidłowy kod PIN';
  @override
  String get tooManyAttempts => 'Zbyt wiele prób';
  @override
  String get rejected => 'Odrzucone';
  @override
  String get files => 'Pliki';
  @override
  String get fileName => 'Nazwa pliku';
  @override
  String get size => 'Rozmiar';
}

// Path: assetPicker
class _Translations$assetPicker$pl extends Translations$assetPicker$en {
  _Translations$assetPicker$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Potwierdź';
  @override
  String get cancel => 'Anuluj';
  @override
  String get edit => 'Edytuj';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Nie udało się załadować';
  @override
  String get original => 'Oryginał';
  @override
  String get preview => 'Podgląd';
  @override
  String get select => 'Wybierz';
  @override
  String get emptyList => 'Pusta lista';
  @override
  String get unSupportedAssetType => 'Nieobsługiwany typ pliku.';
  @override
  String get unableToAccessAll => 'Nie można uzyskać dostępu do wszystkich plików na urządzeniu';
  @override
  String get viewingLimitedAssetsTip => 'Widać tylko pliki i albumy dostępne dla aplikacji.';
  @override
  String get changeAccessibleLimitedAssets => 'Dotknij, aby zmienić listę dostępnych plików';
  @override
  String get accessAllTip =>
      'Aplikacja może uzyskać dostęp tylko do niektórych plików na urządzeniu. Przejdź do ustawień systemowych i zezwól aplikacji na dostęp do wszystkich mediów na urządzeniu.';
  @override
  String get goToSystemSettings => 'Przejdź do ustawień systemowych';
  @override
  String get accessLimitedAssets => 'Kontynuuj z ograniczonym dostępem';
  @override
  String get accessiblePathName => 'Dostępne pliki';
  @override
  String get sTypeAudioLabel => 'Dźwięk';
  @override
  String get sTypeImageLabel => 'Obraz';
  @override
  String get sTypeVideoLabel => 'Wideo';
  @override
  String get sTypeOtherLabel => 'Inne media';
  @override
  String get sActionPlayHint => 'odtwarzaj';
  @override
  String get sActionPreviewHint => 'podgląd';
  @override
  String get sActionSelectHint => 'wybierz';
  @override
  String get sActionSwitchPathLabel => 'zmień ścieżkę';
  @override
  String get sActionUseCameraHint => 'użyj aparatu';
  @override
  String get sNameDurationLabel => 'czas trwania';
  @override
  String get sUnitAssetCountLabel => 'liczba';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$pl extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Nazwa urządzenia:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$pl extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Zawsze pytaj';
  @override
  String get favorites => 'Tylko ulubione';
  @override
  String get on => 'Wszystkie urządzenia';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$pl extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Wybierz zawartość';
  @override
  String get contentHint => 'Pliki, foldery, zdjęcia lub tekst';
  @override
  String get receiverOff => 'Odbieranie wyłączone';
  @override
  String get stoppingReceiver => 'Wyłączanie odbierania';
  @override
  String get receiverInUse => 'Zmień to ustawienie po zakończeniu transferów i udostępniania.';
  @override
  String get receiverChanged => 'Stan odbierania się zmienił. Sprawdź go i spróbuj ponownie.';
  @override
  String get receiverStopFailed => 'Nie udało się potwierdzić wyłączenia odbierania.';
  @override
  String selected({required Object n}) => 'Wybrano: ${n}';
  @override
  String get clear => 'Wyczyść';
  @override
  String get cleared => 'Wyczyszczono wybór';
  @override
  String get undo => 'Cofnij';
  @override
  String get newDevice => 'Dodaj urządzenie';
  @override
  String get to => 'Odbiorcy';
  @override
  String several({required Object n}) => 'Wyślij na urządzenia (${n})';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Przeglądaj pliki';
  @override
  String get browseHint => 'Wybierz kilka plików w systemowym oknie wyboru';
  @override
  String get folder => 'Wybierz folder';
  @override
  String get folderHint => 'Uwzględnij pliki z podfolderów';
  @override
  String get emptyFolder => 'W tym folderze nie ma plików do wysłania.';
  @override
  String get receive => 'Odebrać pliki?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$pl extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Gotowe do wysłania';
  @override
  String get empty => 'Nic jeszcze nie wybrano';
  @override
  String pasteHint({required Object shortcut}) => 'Naciśnij ${shortcut}, aby wkleić pliki, obrazy lub tekst';
  @override
  String get remove => 'Usuń z wyboru';
  @override
  String get clear => 'Wyczyść wybór';
  @override
  String get title => 'Wybór';
  @override
  String files({required Object files}) => 'Wybrane pliki: ${files}';
  @override
  String size({required Object size}) => 'Rozmiar: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$pl extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Aparat';
  @override
  String get albums => 'Albumy';
  @override
  String get images => 'Obrazy';
  @override
  String get audio => 'Dźwięk';
  @override
  String get videos => 'Filmy';
  @override
  String get otherFiles => 'Inne pliki';
  @override
  String get file => 'Plik';
  @override
  String get folder => 'Folder';
  @override
  String get media => 'Media';
  @override
  String get text => 'Tekst';
  @override
  String get app => 'Aplikacja';
  @override
  String get clipboard => 'Schowek';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$pl extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Pojedynczy odbiorca';
  @override
  String get multiple => 'Wielu odbiorców';
  @override
  String get link => 'Udostępnij przez link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$pl extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ogólne';
  @override
  String get brightness => 'Motyw';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$pl brightnessOptions = _Translations$settingsTab$general$brightnessOptions$pl._(
    _root,
  );
  @override
  String get color => 'Kolor';
  @override
  late final _Translations$settingsTab$general$colorOptions$pl colorOptions = _Translations$settingsTab$general$colorOptions$pl._(_root);
  @override
  String get language => 'Język';
  @override
  late final _Translations$settingsTab$general$languageOptions$pl languageOptions = _Translations$settingsTab$general$languageOptions$pl._(_root);
  @override
  String get saveWindowPlacement => 'Zapisz położenie okna przy wyjściu';
  @override
  String get saveWindowPlacementWindows => 'Zapamiętaj rozmiar i położenie okna';
  @override
  String get alwaysOnTop => 'Zawsze na wierzchu';
  @override
  String get alwaysOnTopUnavailable => 'Nieobsługiwane w Wayland';
  @override
  String get minimizeToTray => 'Po zamknięciu zminimalizuj do zasobnika systemowego lub paska menu';
  @override
  String get launchAtStartup => 'Uruchamiaj po zalogowaniu';
  @override
  String get launchMinimized => 'Ukryj okno przy automatycznym uruchomieniu';
  @override
  String get showInContextMenu => 'Pokaż Kaze w menu Eksploratora plików';
  @override
  String get contextMenuHint =>
      'Kliknij pliki prawym przyciskiem myszy i wybierz Wyślij do → Kaze. Aby odbierać pliki w wybranym folderze, kliknij prawym przyciskiem myszy puste miejsce w tym folderze.';
  @override
  String get softwareRendering => 'Renderowanie programowe';
  @override
  String get softwareRenderingDescription =>
      'Użyj, jeśli okno pozostaje puste, wyświetla się błędnie lub zamyka się przy starcie. Zmiana zadziała po ponownym uruchomieniu.';
  @override
  String get animations => 'Animacje';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$pl extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odbieranie';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Automatycznie kończ transfer';
  @override
  String get destination => 'Zapisuj w folderze';
  @override
  String get downloads => 'Pobrane';
  @override
  String get saveToGallery => 'Zapisuj multimedia w galerii';
  @override
  String get saveToHistory => 'Zapisuj w historii';
  @override
  String get verifyChecksums => 'Sprawdź sumy kontrolne podczas odbierania plików';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$pl extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Wysyłanie';
  @override
  String get shareViaLinkAutoAccept => 'Automatycznie akceptuj prośby przy udostępnianiu przez link';
  @override
  String get createChecksums => 'Twórz sumy kontrolne podczas wysyłania plików';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$pl extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sieć';
  @override
  String get needRestart => 'Uruchom ponownie odbieranie, aby zastosować zmiany';
  @override
  String get server => 'Odbieranie plików';
  @override
  String get alias => 'Nazwa urządzenia';
  @override
  String get deviceType => 'Typ urządzenia';
  @override
  late final _Translations$settingsTab$network$deviceTypes$pl deviceTypes = _Translations$settingsTab$network$deviceTypes$pl._(_root);
  @override
  String get deviceModel => 'Model urządzenia';
  @override
  String get port => 'Port';
  @override
  String get network => 'Sieć';
  @override
  late final _Translations$settingsTab$network$networkOptions$pl networkOptions = _Translations$settingsTab$network$networkOptions$pl._(_root);
  @override
  String get discoveryTimeout => 'Limit czasu wykrywania (ms)';
  @override
  String get invalidTimeout => 'Podaj czas w milisekundach jako dodatnią liczbę całkowitą.';
  @override
  String get useSystemName => 'Użyj nazwy systemu';
  @override
  String get generateRandomAlias => 'Wygeneruj nazwę urządzenia';
  @override
  String portWarning({required Object defaultPort}) =>
      'Przy niestandardowym porcie inne urządzenia mogą Cię nie wykryć. Domyślny port: ${defaultPort}.';
  @override
  String get encryption => 'Szyfrowanie';
  @override
  String get multicastGroup => 'Adres rozsyłania grupowego';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Przy niestandardowym adresie rozsyłania grupowego inne urządzenia mogą Cię nie wykryć. Domyślny adres: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$pl extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Inne';
  @override
  String get support => 'Wesprzyj LocalSend';
  @override
  String get donate => 'Przekaż darowiznę';
  @override
  String get privacyPolicy => 'Polityka prywatności';
  @override
  String get termsOfUse => 'Warunki korzystania';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$pl extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Nie udało się zakończyć tej operacji. Sprawdź uprawnienia lub ręcznie przejrzyj ustawienia zapory.';
  @override
  String confirm({required Object port}) =>
      'Te reguły zezwolą na przychodzące połączenia TCP i UDP na porcie ${port} we wszystkich profilach sieciowych. Windows poprosi o uprawnienia administratora.';
  @override
  String get preview => 'Przejrzyj polecenia zapory';
  @override
  String get symptom => 'Wysyłanie działa, odbieranie nie';
  @override
  String solution({required Object port}) => 'Sprawdź, czy zapora zezwala aplikacji Kaze na przychodzące połączenia TCP i UDP na porcie ${port}.';
  @override
  String get openFirewall => 'Otwórz ustawienia zapory';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$pl extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nie można znaleźć urządzenia';
  @override
  String get solution =>
      'Połącz oba urządzenia z tą samą siecią lokalną. Porównaj port, adres rozsyłania grupowego i ustawienia szyfrowania. Z listy urządzeń możesz też połączyć się przez adres IP.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$pl extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Żadne urządzenie nie może się połączyć';
  @override
  String get solution =>
      'Upewnij się, że na obu urządzeniach włączono odbieranie. Niektóre sieci dla gości izolują urządzenia. Wypróbuj sieć, która pozwala im się komunikować.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$pl extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Otwórz plik';
  @override
  String get showInFolder => 'Pokaż w folderze';
  @override
  String get info => 'Informacje';
  @override
  String get deleteFromHistory => 'Usuń z historii';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$pl extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nazwa';
  @override
  String get version => 'Wersja';
  @override
  String protocol({required Object version}) => 'Protokół v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$pl extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Szczegóły połączenia';
  @override
  String get copy => 'Kopiuj adres i port';
  @override
  String get encrypted => 'Połączenie szyfrowane';
  @override
  String get unencrypted => 'Połączenie nieszyfrowane';
  @override
  String get mixed => 'Część adresów nie korzysta z szyfrowania';
  @override
  String get unavailable => 'Brak dostępnego adresu lokalnego';
  @override
  String get you => 'Ty';
  @override
  String get outgoing => 'Z tego urządzenia';
  @override
  String get incoming => 'Z drugiego urządzenia';
  @override
  String get unreachable => 'Nie udało się połączyć z żadnym adresem';
  @override
  String get works => 'Działa';
  @override
  String get notTested => 'Nie testowano';
  @override
  String get failed => 'Nieudane';
  @override
  String get notSeen => 'Nie wykryto';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$pl extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Historia połączeń';
  @override
  String get empty => 'Nie zarejestrowano jeszcze żadnego połączenia.';
  @override
  String get refresh => 'Odśwież historię';
  @override
  String get copy => 'Kopiuj historię połączeń';
  @override
  String outbound({required Object protocol, required Object host}) => 'Połączono przez ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Nie udało się połączyć przez ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Drugie urządzenie połączyło się przez ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Odebrano ogłoszenie grupowe (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$pl extends Translations$progressPage$total$en {
  _Translations$progressPage$total$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$pl title = _Translations$progressPage$total$title$pl._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Pliki: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Rozmiar: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Prędkość: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$pl extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pl'))(
    h,
    other: '${h} godz.',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$pl extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$pl v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$pl._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$pl extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dodaj do wyboru';
  @override
  String get content => 'Co chcesz dodać?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$pl extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Otwórz plik';
  @override
  String get content => 'Czy chcesz otworzyć odebrany plik?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$pl extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Połącz z urządzeniem';
  @override
  String get hashtag => 'Kod #';
  @override
  String get ip => 'Adres IP';
  @override
  String get recentlyUsed => 'Ostatnio używane: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$pl extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zatrzymać transfer?';
  @override
  String get content => 'Pliki, których przesyłanie się nie zakończyło, trzeba będzie wysłać ponownie.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$pl extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nie można otworzyć pliku';
  @override
  String content({required Object file}) => 'Sprawdź, czy plik „${file}” nie został przeniesiony, przemianowany lub usunięty.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$pl extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Szyfrowanie wyłączone';
  @override
  String get content => 'Po wyłączeniu szyfrowania transfery odbywają się przez nieszyfrowane połączenie HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$pl extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$pl extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ulubione';
  @override
  String get noFavorites => 'Brak ulubionych urządzeń.';
  @override
  String get addFavorite => 'Dodaj';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$pl extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Usuń z ulubionych';
  @override
  String content({required Object name}) => 'Usunąć urządzenie „${name}” z ulubionych?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$pl extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'To urządzenie jest już w ulubionych. Zapisz zmiany, aby zaktualizować jego dane.';
  @override
  String get titleAdd => 'Dodaj do ulubionych';
  @override
  String get titleEdit => 'Edytuj ulubione urządzenie';
  @override
  String get name => 'Nazwa urządzenia';
  @override
  String get auto => '(automatycznie)';
  @override
  String get ip => 'Adres IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Wpisz liczbę całkowitą od 1 do 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$pl extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informacje o pliku';
  @override
  String get fileName => 'Nazwa pliku:';
  @override
  String get path => 'Ścieżka:';
  @override
  String get size => 'Rozmiar:';
  @override
  String get sender => 'Nadawca:';
  @override
  String get time => 'Czas:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$pl extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zmień nazwę pliku';
  @override
  String original({required Object original}) => 'Pierwotna nazwa: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$pl extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Wyczyść historię';
  @override
  String get content => 'Czy na pewno chcesz usunąć całą historię?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$pl extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nie udało się otworzyć ustawień. Sprawdź ręcznie uprawnienia Kaze.';
  @override
  String get title => 'Zezwól na dostęp do sieci lokalnej';
  @override
  String get description => 'Aby wyszukiwać pobliskie urządzenia i przesyłać pliki, zezwól Kaze na dostęp do sieci lokalnej w ustawieniach systemu.';
  @override
  String get gotoSettings => 'Otwórz ustawienia';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$pl extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Wpisz wiadomość';
  @override
  String get multiline => 'Wiele wierszy';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$pl extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nie wybrano pliku';
  @override
  String get content => 'Wybierz co najmniej jeden plik.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$pl extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Brak uprawnień';
  @override
  String get content => 'Odmowa dostępu. Sprawdź uprawnienia Kaze w ustawieniach.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$pl extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Niedostępne';
  @override
  String get content => 'Ta funkcja jest dostępna tylko na:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$pl extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kod QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$pl extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seryjna zmiana nazw';
  @override
  String get counter => 'Numerowanie';
  @override
  String get prefix => 'Prefiks nazwy';
  @override
  String get padZero => 'Dodaj zera wiodące';
  @override
  String get sortBeforeCount => 'Najpierw sortuj według nazwy';
  @override
  String get random => 'Losowo';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$pl extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Każdy w tej sieci może wysyłać Ci pliki bez pytania o zgodę.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$pl extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze będzie automatycznie odbierać pliki z ulubionych urządzeń.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$pl extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Każdy, kto otworzy link do pobrania, będzie musiał podać ten kod PIN.';
  @override
  String get receiveHint => 'Aby wysłać pliki na to urządzenie, nadawca będzie musiał podać ten kod PIN.';
  @override
  String get field => 'Kod PIN';
  @override
  String get retry => 'Nieprawidłowy kod PIN. Spróbuj ponownie.';
  @override
  String get setTitle => 'Ustaw kod PIN';
  @override
  String get title => 'Wpisz kod PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$pl extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tryby wysyłania';
  @override
  String get single => 'Wysyła pliki na jedno urządzenie i czyści wybór po zakończeniu transferu.';
  @override
  String get multiple => 'Zachowuje wybór, aby można było wysłać pliki na kolejne urządzenia.';
  @override
  String get link => 'Udostępnij link, aby inne osoby w tej samej sieci mogły pobrać wybrane pliki w przeglądarce.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$pl extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Powiększ link';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$pl extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systemowy';
  @override
  String get dark => 'Ciemny';
  @override
  String get light => 'Jasny';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$pl extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systemowy';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Niestandardowy';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$pl extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systemowy';
  @override
  String get search => 'Szukaj języka';
  @override
  String get noResults => 'Brak pasujących języków';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$pl extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Urządzenie mobilne';
  @override
  String get desktop => 'Komputer';
  @override
  String get web => 'Przeglądarka';
  @override
  String get headless => 'Wiersz polecenia';
  @override
  String get server => 'Serwer';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$pl extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Wszystkie';
  @override
  String get filtered => 'Wybrane';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$pl extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Całkowity postęp (${time})';
  @override
  String get finishedError => 'Zakończono z błędem';
  @override
  String get canceledSender => 'Anulowane przez nadawcę';
  @override
  String get canceledReceiver => 'Anulowane przez odbiorcę';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$pl extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$pl._(TranslationsPl root) : this._root = root, super.internal(root);

  final TranslationsPl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Szyfrowanie nie spowalnia już transferów. Zostało ponownie włączone na tym urządzeniu, jeśli zostało wcześniej wyłączone.',
    'Prośby od ulubionych są teraz akceptowane automatycznie. Ta opcja jest domyślnie włączona i można ją wyłączyć w ustawieniach.',
    'Na Androidzie przesyłanie danych jest kontynuowane, gdy aplikacja działa w tle lub ekran jest wyłączony. Na iOS aplikacja musi pozostać na pierwszym planie.',
  ];
}
