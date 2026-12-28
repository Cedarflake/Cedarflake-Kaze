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
class TranslationsNl extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsNl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.nl,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <nl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsNl _root = this; // ignore: unused_field

  @override
  TranslationsNl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$nl safety = _Translations$safety$nl._(_root);
  @override
  late final _Translations$failures$nl failures = _Translations$failures$nl._(_root);
  @override
  late final _Translations$general$nl general = _Translations$general$nl._(_root);
  @override
  late final _Translations$receiveTab$nl receiveTab = _Translations$receiveTab$nl._(_root);
  @override
  late final _Translations$favoriteDevices$nl favoriteDevices = _Translations$favoriteDevices$nl._(_root);
  @override
  late final _Translations$sendTab$nl sendTab = _Translations$sendTab$nl._(_root);
  @override
  late final _Translations$settingsTab$nl settingsTab = _Translations$settingsTab$nl._(_root);
  @override
  late final _Translations$troubleshootPage$nl troubleshootPage = _Translations$troubleshootPage$nl._(_root);
  @override
  late final _Translations$networkInterfacesPage$nl networkInterfacesPage = _Translations$networkInterfacesPage$nl._(_root);
  @override
  late final _Translations$receiveHistoryPage$nl receiveHistoryPage = _Translations$receiveHistoryPage$nl._(_root);
  @override
  late final _Translations$apkPickerPage$nl apkPickerPage = _Translations$apkPickerPage$nl._(_root);
  @override
  late final _Translations$deviceDetailsPage$nl deviceDetailsPage = _Translations$deviceDetailsPage$nl._(_root);
  @override
  late final _Translations$verifyPage$nl verifyPage = _Translations$verifyPage$nl._(_root);
  @override
  late final _Translations$receivePage$nl receivePage = _Translations$receivePage$nl._(_root);
  @override
  late final _Translations$receiveOptionsPage$nl receiveOptionsPage = _Translations$receiveOptionsPage$nl._(_root);
  @override
  late final _Translations$sendPage$nl sendPage = _Translations$sendPage$nl._(_root);
  @override
  late final _Translations$progressPage$nl progressPage = _Translations$progressPage$nl._(_root);
  @override
  late final _Translations$webSharePage$nl webSharePage = _Translations$webSharePage$nl._(_root);
  @override
  late final _Translations$webReceivePage$nl webReceivePage = _Translations$webReceivePage$nl._(_root);
  @override
  late final _Translations$aboutPage$nl aboutPage = _Translations$aboutPage$nl._(_root);
  @override
  late final _Translations$donationPage$nl donationPage = _Translations$donationPage$nl._(_root);
  @override
  late final _Translations$diagnostics$nl diagnostics = _Translations$diagnostics$nl._(_root);
  @override
  late final _Translations$changelogPage$nl changelogPage = _Translations$changelogPage$nl._(_root);
  @override
  late final _Translations$whatsNewPage$nl whatsNewPage = _Translations$whatsNewPage$nl._(_root);
  @override
  late final _Translations$dialogs$nl dialogs = _Translations$dialogs$nl._(_root);
  @override
  late final _Translations$sanitization$nl sanitization = _Translations$sanitization$nl._(_root);
  @override
  late final _Translations$tray$nl tray = _Translations$tray$nl._(_root);
  @override
  late final _Translations$web$nl web = _Translations$web$nl._(_root);
  @override
  late final _Translations$assetPicker$nl assetPicker = _Translations$assetPicker$nl._(_root);
}

// Path: safety
class _Translations$safety$nl extends Translations$safety$en {
  _Translations$safety$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Niet-geverifieerd apparaat';
  @override
  String get review => 'Controleer de afzender voordat je accepteert';
  @override
  String get manual => 'Openen via bestandsbeheer';
  @override
  String get manualHint => 'Kaze heeft dit bestand opgeslagen, maar opent het niet. Controleer de naam en herkomst voordat je het opent.';
}

// Path: failures
class _Translations$failures$nl extends Translations$failures$en {
  _Translations$failures$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'De geschiedenis kon niet worden bijgewerkt. Probeer het opnieuw.';
  @override
  String get deviceName => 'De apparaatnaam kon niet worden opgehaald. Voer een naam in of laat er een maken.';
  @override
  String get setting => 'Deze instelling kon niet worden opgeslagen. Probeer het opnieuw.';
  @override
  String get pinLimit => 'Vraag de ontvanger om de pincode te controleren en de ontvangst opnieuw te starten voordat je het nogmaals probeert.';
  @override
  String get clipboardRead => 'Het klembord kon niet worden gelezen. Kopieer het item opnieuw en probeer het nog eens.';
  @override
  String get clipboardWrite => 'Klembord bijwerken mislukt';
  @override
  String get clipboardWriteHint => 'De inhoud is ontvangen in Kaze. Kopieer deze vanuit de overdracht.';
  @override
  String get clipboardRevoked =>
      'Klembordsynchronisatie staat uit voor dit apparaat. Start een nieuwe overdracht om de inhoud op de gewone manier te versturen.';
  @override
  String get clipboardMissing => 'Een gekopieerd bestand is niet meer beschikbaar. Kopieer het opnieuw.';
  @override
  String get unreachable => 'Ontvangend apparaat niet bereikbaar';
  @override
  String get unreachableHint => 'Verbind beide apparaten met hetzelfde netwerk. Open Kaze op het andere apparaat en schakel de ontvangst in.';
  @override
  String get address => 'Dit apparaat is niet bereikbaar';
  @override
  String get addressHint => 'Controleer het adres en de poort. Zorg dat het andere apparaat klaar is om te ontvangen.';
  @override
  String get localAddress => 'Dit is het adres van dit apparaat';
  @override
  String get localAddressHint => 'Voer het adres in van het apparaat waarmee je verbinding wilt maken.';
  @override
  String get identity => 'Verificatie van het apparaat mislukt';
  @override
  String get identityHint => 'Controleer samen met de andere persoon de apparaatgegevens en selecteer het apparaat opnieuw.';
  @override
  String get timeout => 'Verbindingstime-out';
  @override
  String get timeoutHint => 'Controleer de verbinding op beide apparaten en probeer het opnieuw.';
  @override
  String get interrupted => 'Overdracht onderbroken';
  @override
  String get interruptedHint =>
      'Controleer welke bestanden zijn aangekomen. Zodra de verbinding is hersteld, kan de afzender de ontbrekende bestanden opnieuw verzenden.';
  @override
  String get busy => 'De vorige overdracht wordt nog afgerond';
  @override
  String get busyHint => 'Probeer het zo nog eens.';
  @override
  String get expired => 'Verzoek verlopen';
  @override
  String get expiredHint => 'Vraag de afzender om de bestanden opnieuw te verzenden.';
  @override
  String get checksum => 'Bestandscontrole mislukt';
  @override
  String get checksumHint => 'De ontvangen gegevens komen niet overeen met het oorspronkelijke bestand. Probeer de overdracht opnieuw.';
  @override
  String get storage => 'Onvoldoende opslagruimte';
  @override
  String get storageHint => 'Maak ruimte vrij of kies een andere map. Vraag de afzender vervolgens om de ontbrekende bestanden opnieuw te verzenden.';
  @override
  String get save => 'Bestand opslaan mislukt';
  @override
  String get saveHint => 'Controleer de doelmap en je schrijfrechten. Vraag de afzender het daarna opnieuw te proberen.';
  @override
  String get unreadable => 'Bestand niet leesbaar';
  @override
  String get unreadableHint => 'Controleer of het bestand er nog is en selecteer het opnieuw.';
  @override
  String get send => 'Verzenden niet voltooid';
  @override
  String get sendHint => 'Controleer de geselecteerde bestanden en het ontvangende apparaat. Probeer het daarna opnieuw.';
  @override
  String get receive => 'Ontvangst niet voltooid';
  @override
  String get receiveHint => 'Controleer de doelmap en het netwerk. Vraag de afzender het daarna opnieuw te proberen.';
  @override
  String get notSent => 'Niet verzonden';
  @override
  String get notReceived => 'Niet ontvangen';
  @override
  String get unconfirmed => 'Aflevering niet bevestigd';
  @override
  String get unconfirmedHint => 'Controleer op het ontvangende apparaat of de bestanden er al zijn voordat je ze opnieuw verzendt.';
  @override
  String get startup => 'Kaze kon niet worden gestart';
  @override
  String get startupHint => 'Sluit Kaze en open het opnieuw.';
  @override
  String get receiver => 'De ontvangst kon niet worden gestart. Controleer de netwerk- en poortinstellingen en probeer het opnieuw.';
  @override
  String get folder => 'De map kon niet worden geopend. Controleer of deze nog bestaat.';
  @override
  String get gallery => 'Je foto\'s konden niet worden geopend. Bekijk de opgeslagen items in je galerij.';
  @override
  String get destination => 'Opslaan in deze map is niet mogelijk. Kies een andere map.';
  @override
  String get copy => 'Kopiëren naar het klembord is mislukt. Probeer het opnieuw.';
  @override
  String get openLink => 'De link kon niet worden geopend. Controleer het adres of kopieer het naar je browser.';
  @override
  String get logs => 'Verbindingsgeschiedenis laden mislukt';
  @override
  String get refreshLogs => 'Vernieuwen mislukt. Je ziet de vorige gegevens.';
  @override
  String get shareLink => 'Controleer je netwerk en ga na of de ontvangst is ingeschakeld. Probeer het daarna opnieuw.';
  @override
  String get share => 'Delen mislukt. Kies de bestanden of het apparaat opnieuw.';
  @override
  String get favorite => 'Favorieten bijwerken is mislukt. Probeer het opnieuw.';
  @override
  String get nickname => 'De bijnaam kon niet worden opgeslagen. Probeer het opnieuw.';
  @override
  String get summary => 'Overdracht onvolledig';
}

// Path: general
class _Translations$general$nl extends Translations$general$en {
  _Translations$general$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Accepteren';
  @override
  String get accepted => 'Geaccepteerd';
  @override
  String get add => 'Toevoegen';
  @override
  String get advanced => 'Geavanceerd';
  @override
  String get cancel => 'Annuleren';
  @override
  String get close => 'Sluiten';
  @override
  String get confirm => 'Bevestigen';
  @override
  String get continueStr => 'Doorgaan';
  @override
  String get copy => 'Kopiëren';
  @override
  String get copiedToClipboard => 'Naar het klembord gekopieerd';
  @override
  String get decline => 'Weigeren';
  @override
  String get done => 'Gereed';
  @override
  String get delete => 'Verwijderen';
  @override
  String get edit => 'Bewerken';
  @override
  String get error => 'Fout';
  @override
  String get example => 'Voorbeeld';
  @override
  String get files => 'Bestanden';
  @override
  String get finished => 'Voltooid';
  @override
  String get hide => 'Verbergen';
  @override
  String get off => 'Uit';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Aan';
  @override
  String get online => 'Online';
  @override
  String get open => 'Openen';
  @override
  String get queue => 'Wachtrij';
  @override
  String get quickSave => 'Automatisch opslaan';
  @override
  String get quickSaveFromFavorites => 'Bestanden van favorieten automatisch opslaan';
  @override
  String get renamed => 'Hernoemd';
  @override
  String get reset => 'Wijzigingen ongedaan maken';
  @override
  String get restart => 'Opnieuw starten';
  @override
  String get settings => 'Instellingen';
  @override
  String get skipped => 'Overgeslagen';
  @override
  String get start => 'Starten';
  @override
  String get stop => 'Stoppen';
  @override
  String get save => 'Opslaan';
  @override
  String get unchanged => 'Ongewijzigd';
  @override
  String get unknown => 'Onbekend';
  @override
  String get noItemInClipboard => 'Het klembord is leeg.';
}

// Path: receiveTab
class _Translations$receiveTab$nl extends Translations$receiveTab$en {
  _Translations$receiveTab$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ontvangen';
  @override
  late final _Translations$receiveTab$infoBox$nl infoBox = _Translations$receiveTab$infoBox$nl._(_root);
  @override
  late final _Translations$receiveTab$quickSave$nl quickSave = _Translations$receiveTab$quickSave$nl._(_root);
  @override
  String get link => 'Ontvangen via link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$nl extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favorieten';
  @override
  String get other => 'Andere apparaten';
  @override
  String get missing => 'Niet gevonden';
  @override
  String offlineGroup({required Object n}) => 'Onbereikbare favorieten (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Verbinding met ${n} apparaten mislukt';
  @override
  String get reconnect => 'Opnieuw verbinden';
  @override
  String get refresh => 'Opnieuw zoeken naar onbereikbare favorieten';
  @override
  String get remembered => 'Het apparaat wordt opnieuw geselecteerd zodra de verbinding is hersteld';
  @override
  String get connect => 'Verbinden';
  @override
  String get save => 'Ook als favoriet';
  @override
  String get update => 'Bijwerken en kiezen';
  @override
  String get removeFavorite => 'Verwijderen uit favorieten';
  @override
  String get ipRequired => 'Voer een IP-adres in.';
  @override
  String get sticky => 'Bij het opnieuw verbinden controleert Kaze of het om hetzelfde apparaat gaat, ook als het adres is gewijzigd.';
  @override
  String get fullAddress => 'Volledig IP-adres invoeren';
  @override
  String get shortAddress => 'Alleen het laatste getal invoeren';
  @override
  String get editAddress => 'Adres bewerken';
  @override
  String get saveAndSelect => 'Opslaan en kiezen';
  @override
  String get check => 'Apparaat controleren';
  @override
  String get checkHint => 'Controleer de naam en het adres voordat je dit apparaat aan je favorieten toevoegt.';
  @override
  String get updateHint => 'Dit apparaat staat al in je favorieten. De bijnaam blijft behouden als je het adres bijwerkt.';
}

// Path: sendTab
class _Translations$sendTab$nl extends Translations$sendTab$en {
  _Translations$sendTab$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Onvoldoende ruimte voor deze items. Maak ruimte vrij op dit apparaat en probeer het opnieuw.';
  @override
  String get readFailed => 'De geselecteerde items konden niet worden gelezen. Controleer of ze nog beschikbaar zijn en selecteer ze opnieuw.';
  @override
  String get mediaFailed => 'De fotobibliotheek kon niet worden geopend. Probeer het opnieuw of kies een bestand.';
  @override
  late final _Translations$sendTab$mobile$nl mobile = _Translations$sendTab$mobile$nl._(_root);
  @override
  String get ready => 'Klaar voor ontvangst';
  @override
  String get startingReceiver => 'Ontvangst wordt gestart';
  @override
  String get replaceContent => 'Selectie vervangen';
  @override
  String get dropToReplace => 'Hier neerzetten om de selectie te vervangen';
  @override
  String get noDevices => 'Geen apparaten in de buurt';
  @override
  String get chooseDevice => 'Apparaat kiezen';
  @override
  String get connectByIp => 'Verbinden via IP';
  @override
  String get preparingShare => 'Gedeelde items worden voorbereid';
  @override
  String get connecting => 'Verbinding maken met apparaat';
  @override
  String get scanning => 'Apparaten in de buurt zoeken…';
  @override
  String get discoveryHint => 'Open Kaze op beide apparaten en verbind ze met hetzelfde netwerk.';
  @override
  String sendTo({required Object device}) => 'Verzenden naar ${device}';
  @override
  String get ipSuffix => 'Laatste octet';
  @override
  String get dropHere => 'Zet bestanden of mappen hier neer';
  @override
  String get selectFiles => 'Bestanden kiezen';
  @override
  String get receiveHere => 'Volgende overdracht hier ontvangen';
  @override
  String get currentBatch => 'Laatst ontvangen';
  @override
  String get nextBatch => 'Doelmap voor de volgende overdracht';
  @override
  String get restoreFolder => 'Standaardmap gebruiken';
  @override
  String get invalidFolder => 'Kies één bestaande map voor de volgende overdracht.';
  @override
  String get shareFailed => 'Enkele gedeelde bestanden konden niet worden geopend. Selecteer ze opnieuw in Kaze.';
  @override
  String get pickerFailed => 'De bestandskiezer kon niet worden geopend. Deel de bestanden via bestandsbeheer met Kaze.';
  @override
  String get unreadableSelection => 'Enkele geselecteerde bestanden konden niet worden gelezen. Selecteer ze opnieuw.';
  @override
  String get cameraFailed => 'Er kon geen foto worden gemaakt. Probeer het opnieuw of kies een foto uit Albums.';
  @override
  String get transfers => 'Overdrachten';
  @override
  String get chooseContent => 'Wat wil je verzenden?';
  @override
  String get transfer => 'Overdracht';
  @override
  String get attribution => 'Kaze is gebaseerd op LocalSend en wordt onafhankelijk onderhouden door Cedarflake.';
  @override
  String get title => 'Verzenden';
  @override
  late final _Translations$sendTab$selection$nl selection = _Translations$sendTab$selection$nl._(_root);
  @override
  late final _Translations$sendTab$picker$nl picker = _Translations$sendTab$picker$nl._(_root);
  @override
  String get shareIntentInfo => 'Op je telefoon kun je ook ‘Delen’ gebruiken om bestanden te selecteren.';
  @override
  String get nearbyDevices => 'Apparaten in de buurt';
  @override
  String get thisDevice => 'Dit apparaat';
  @override
  String get scan => 'Apparaten zoeken';
  @override
  String get manualSending => 'Handmatig verzenden';
  @override
  String get sendMode => 'Verzendmodus';
  @override
  late final _Translations$sendTab$sendModes$nl sendModes = _Translations$sendTab$sendModes$nl._(_root);
  @override
  String get sendModeHelp => 'Informatie';
  @override
  String get help => 'Controleer of beide apparaten op hetzelfde netwerk zitten.';
  @override
  String get placeItems => 'Zet de items neer om ze te delen.';
}

// Path: settingsTab
class _Translations$settingsTab$nl extends Translations$settingsTab$en {
  _Translations$settingsTab$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Instellingen';
  @override
  late final _Translations$settingsTab$general$nl general = _Translations$settingsTab$general$nl._(_root);
  @override
  late final _Translations$settingsTab$receive$nl receive = _Translations$settingsTab$receive$nl._(_root);
  @override
  late final _Translations$settingsTab$send$nl send = _Translations$settingsTab$send$nl._(_root);
  @override
  late final _Translations$settingsTab$network$nl network = _Translations$settingsTab$network$nl._(_root);
  @override
  late final _Translations$settingsTab$other$nl other = _Translations$settingsTab$other$nl._(_root);
  @override
  String get advancedSettings => 'Geavanceerde instellingen';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$nl extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Problemen oplossen';
  @override
  String get subTitle => 'Vergelijk deze instellingen op beide apparaten.';
  @override
  String get solution => 'Oplossing:';
  @override
  String get fixButton => 'Inkomende verbindingen toestaan';
  @override
  late final _Translations$troubleshootPage$firewall$nl firewall = _Translations$troubleshootPage$firewall$nl._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$nl noDiscovery = _Translations$troubleshootPage$noDiscovery$nl._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$nl noConnection = _Translations$troubleshootPage$noConnection$nl._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$nl extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Netwerkinterfaces';
  @override
  String get info =>
      'Kaze gebruikt standaard alle beschikbare netwerken. Kies de netwerken die je wilt uitsluiten en start de ontvangst opnieuw om de wijzigingen toe te passen.';
  @override
  String get preview => 'Voorbeeld';
  @override
  String get whitelist => 'Toegestane netwerken';
  @override
  String get blacklist => 'Geblokkeerde netwerken';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$nl extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Deels voltooid';
  @override
  String get timedOut => 'Time-out';
  @override
  String get declined => 'Geweigerd';
  @override
  String get withdrawn => 'Ingetrokken';
  @override
  String get canceled => 'Geannuleerd';
  @override
  String get failed => 'Mislukt';
  @override
  String get clipboardFile => 'Bestand van het klembord';
  @override
  String get clipboardExpired => 'Klembordbestand verlopen';
  @override
  String get earlier => 'Eerdere overdrachten';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    n,
    one: '1 item',
    other: '${n} items',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    n,
    one: '1 overdracht',
    other: '${n} overdrachten',
  );
  @override
  String get title => 'Geschiedenis';
  @override
  String get openFolder => 'Map openen';
  @override
  String get deleteHistory => 'Geschiedenis wissen';
  @override
  String get empty => 'Nog geen overdrachten';
  @override
  String get hint => 'Hier verschijnen de bestanden en berichten die je verzendt en ontvangt.';
  @override
  String get disabledHint => 'Schakel ‘Opslaan in geschiedenis’ in via Instellingen om nieuwe overdrachten bij te houden.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$nl entryActions = _Translations$receiveHistoryPage$entryActions$nl._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$nl extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apps (APK)';
  @override
  String get excludeSystemApps => 'Systeemapps uitsluiten';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Apps uitsluiten die je niet kunt starten';
  @override
  String get filters => 'Apps filteren';
  @override
  String get noResults => 'Geen overeenkomende apps';
  @override
  String get loadFailed => 'Apps laden mislukt';
  @override
  String apps({required Object n}) => '${n} apps';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$nl extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Klembord synchroniseren';
  @override
  String get clipboardSyncHint =>
      'Als synchronisatie op beide apparaten aanstaat, vervangt wat je via ‘Klembord’ verstuurt de inhoud van het andere klembord. Kaze bewaart bestanden 24 uur.';
  @override
  String get clipboardNotSaved => 'Opslaan is mislukt. Synchronisatie staat uit.';
  @override
  String get clipboardRevokePending => 'Synchronisatie staat voorlopig uit. Probeer de instelling opnieuw op te slaan voordat je Kaze opnieuw start.';
  @override
  String get clipboardUnavailable => 'Een geverifieerde, versleutelde verbinding is vereist.';
  @override
  String get title => 'Apparaatdetails';
  @override
  String get nickname => 'Bijnaam';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Alleen zichtbaar op dit apparaat. Laat dit leeg om de apparaatnaam te gebruiken.';
  @override
  String get favorite => 'Favoriet';
  @override
  String get verify => 'Identiteit verifiëren';
  @override
  String get verifyHint => 'Controleer of de pictogrammen of vingerafdrukken op beide apparaten overeenkomen.';
  @override
  late final _Translations$deviceDetailsPage$info$nl info = _Translations$deviceDetailsPage$info$nl._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$nl channels = _Translations$deviceDetailsPage$channels$nl._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$nl logs = _Translations$deviceDetailsPage$logs$nl._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$nl extends Translations$verifyPage$en {
  _Translations$verifyPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifiëren';
  @override
  String get icons => 'Pictogrammen';
  @override
  String get text => 'Tekst';
  @override
  String get question => 'Ziet het er hetzelfde uit op het andere apparaat?';
}

// Path: receivePage
class _Translations$receivePage$nl extends Translations$receivePage$en {
  _Translations$receivePage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Ontvangst kon niet worden bevestigd. Start de bestandsontvangst opnieuw en vraag de afzender het nogmaals te proberen.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    n,
    one: 'wil een bestand naar je verzenden',
    other: 'wil ${n} bestanden naar je verzenden',
  );
  @override
  String get subTitleMessage => 'heeft je een bericht gestuurd:';
  @override
  String get subTitleLink => 'heeft je een link gestuurd:';
  @override
  String get canceled => 'De afzender heeft het verzoek ingetrokken.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$nl extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Niet ontvangen';
  @override
  String selected({required Object selected, required Object total}) => '${selected} van ${total} geselecteerd';
  @override
  String get title => 'Ontvangstopties';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'App-map';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automatisch uitgeschakeld omdat je ook mappen ontvangt.';
}

// Path: sendPage
class _Translations$sendPage$nl extends Translations$sendPage$en {
  _Translations$sendPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Controlesom berekenen (${curr} / ${n})';
  @override
  String get waiting => 'Wachten op de ontvanger';
  @override
  String get rejected => 'De ontvanger heeft het verzoek geweigerd.';
  @override
  String get tooManyAttempts => 'Te veel pogingen om de pincode in te voeren';
  @override
  String get busy => 'De ontvanger is bezig met een ander verzoek.';
}

// Path: progressPage
class _Translations$progressPage$nl extends Translations$progressPage$en {
  _Translations$progressPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Bestanden ontvangen';
  @override
  String get sent => 'Bestanden verzonden';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    n,
    one: '1 bestand',
    other: '${n} bestanden',
  );
  @override
  String get retry => 'Opnieuw proberen';
  @override
  String get titleSending => 'Bestanden verzenden';
  @override
  String get titleReceiving => 'Bestanden ontvangen';
  @override
  String get savedToGallery => 'Opgeslagen in galerij';
  @override
  late final _Translations$progressPage$total$nl total = _Translations$progressPage$total$nl._(_root);
  @override
  late final _Translations$progressPage$remainingTime$nl remainingTime = _Translations$progressPage$remainingTime$nl._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$nl extends Translations$webSharePage$en {
  _Translations$webSharePage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Delen via link';
  @override
  String get loading => 'Downloadlink wordt voorbereid';
  @override
  String get stopping => 'Delen via link wordt gestopt';
  @override
  String get error => 'Downloadlink maken mislukt';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    n,
    one: 'Open deze link in je browser',
    other: 'Open een van deze links in je browser',
  );
  @override
  String get requests => 'Verzoeken';
  @override
  String get noRequests => 'Nog geen verzoeken.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Verzoeken automatisch accepteren';
  @override
  String get requirePin => 'Pincode vereisen';
  @override
  String pinHint({required Object pin}) => 'De pincode is ‘${pin}’';
  @override
  String get encryptionHint => 'Kaze gebruikt een zelfondertekend certificaat. Je browser kan om bevestiging vragen.';
  @override
  String pendingRequests({required Object n}) => 'Openstaande verzoeken: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$nl extends Translations$webReceivePage$en {
  _Translations$webReceivePage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ontvangen via link';
}

// Path: aboutPage
class _Translations$aboutPage$nl extends Translations$aboutPage$en {
  _Translations$aboutPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Over Kaze';
  @override
  List<String> get description => [
    'Met Kaze verstuur je bestanden, mappen en tekst tussen apparaten op hetzelfde lokale netwerk. Je hebt geen account of internetverbinding nodig.',
  ];
  @override
  String get author => 'Auteur';
  @override
  String get contributors => 'Bijdragers';
  @override
  String get packagers => 'Distributeurs';
  @override
  String get translators => 'Vertalers';
  @override
  String get licenses => 'Opensourcelicenties';
  @override
  String get diagnostics => 'Diagnostiek';
  @override
  String get project => 'Kaze op GitHub';
  @override
  String get credits => 'Met dank aan LocalSend';
}

// Path: donationPage
class _Translations$donationPage$nl extends Translations$donationPage$en {
  _Translations$donationPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doneren';
  @override
  String get info => 'LocalSend is gratis, open source en vrij van advertenties. Je kunt de ontwikkeling steunen met een donatie.';
  @override
  String donate({required Object amount}) => '${amount} doneren';
  @override
  String get thanks => 'Ontzettend bedankt!';
  @override
  String get restore => 'Aankoop herstellen';
}

// Path: diagnostics
class _Translations$diagnostics$nl extends Translations$diagnostics$en {
  _Translations$diagnostics$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Foutopsporingsmodus';
  @override
  String get portableMode => 'Draagbare modus';
  @override
  String get executable => 'Pad naar het uitvoerbare bestand';
  @override
  String get workingDirectory => 'Werkmap';
  @override
  String get settingsPath => 'Instellingenbestand';
  @override
  String get arguments => 'Opstartparameters';
  @override
  String get discovery => 'Apparaten zoeken';
  @override
  String get httpLogs => 'HTTP-logboeken';
  @override
  String get copyLogs => 'Alle logboeken kopiëren';
  @override
  String get clearLogs => 'Logboeken wissen';
  @override
  String get clearSettings => 'Instellingen wissen';
  @override
  String get clearWarning => 'Je voorkeuren, favorieten, geschiedenis en de identiteit van het apparaat worden gewist. Start Kaze daarna opnieuw.';
  @override
  String get resetIdentity => 'Apparaatidentiteit opnieuw instellen';
  @override
  String get resetWarning => 'Kaze maakt een nieuwe identiteit aan voor dit apparaat. Andere apparaten moeten die opnieuw verifiëren.';
  @override
  String get fingerprint => 'Vingerafdruk van het certificaat (SHA-256)';
  @override
  String get certificate => 'Certificaat';
  @override
  String get publicKey => 'Openbare sleutel';
}

// Path: changelogPage
class _Translations$changelogPage$nl extends Translations$changelogPage$en {
  _Translations$changelogPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Het wijzigingenoverzicht kon niet worden geladen.';
  @override
  String get translation => 'Vertaling';
  @override
  String get mobile => 'Mobiel';
  @override
  String get desktop => 'Computer';
  @override
  String get breaking => 'Incompatibele wijziging';
  @override
  String get other => 'Overige wijzigingen';
  @override
  String get fixes => 'Opgeloste problemen';
  @override
  String get performance => 'Prestaties';
  @override
  String get security => 'Beveiliging';
  @override
  String get features => 'Nieuwe functies';
  @override
  String get title => 'Wijzigingenoverzicht';
  @override
  String get preview => 'Voorproefje van Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Kies in Verkenner een map om de volgende reeks bestanden te ontvangen.',
      'Deel bestanden vanuit een Android-app of kies ze in Kaze en verstuur ze naar meerdere apparaten.',
      'Kaze behoudt de oorspronkelijke wijzigingsdatum als de bron en de bestemming dit ondersteunen.',
    ],
    '0.1.0-beta.1': [
      'Favoriete apparaten blijven ook offline zichtbaar. Alleen geselecteerde apparaten die online zijn, ontvangen bestanden.',
      'Kies de ster als je verbinding maakt via een IP-adres om het apparaat te controleren en aan je favorieten toe te voegen.',
      'Tik op je telefoon of tablet op de pijl naast de ontvanger om van apparaat te wisselen. Je bestanden blijven geselecteerd.',
      'Als Kaze sommige gedeelde bestanden niet kan openen, krijg je een melding. De overige bestanden blijven klaarstaan voor verzending.',
    ],
    '0.1.0-alpha.8': [
      'Tik op je telefoon bovenaan op het apparaatpictogram om je netwerkgegevens te bekijken of de ontvangst in of uit te schakelen.',
      'Open op beide apparaten de details van het andere apparaat en schakel ‘Klembord synchroniseren’ in. Verstuur tekst of ondersteunde bestanden via ‘Klembord’ en plak ze op het andere apparaat. Alleen kopiëren verstuurt niets.',
      'In Windows kun je in het ontvangstmenu de doelmap voor de volgende overdracht bekijken of de keuze ongedaan maken. Je standaardmap blijft ongewijzigd.',
      'Open een overdracht in de geschiedenis om te zien welke bestanden zijn aangekomen, ook als de overdracht is geannuleerd of maar deels is voltooid.',
      'Als een overdracht mislukt, legt Kaze nu uit wat er is gebeurd en wat je kunt doen.',
      'Download de losse Kaze-CLI voor Windows, macOS of Linux om bestanden, mappen en tekst vanuit een terminal te verzenden.',
    ],
    '0.1.0-alpha.7': [
      'Op tablets met één kolom kies je bestanden en media boven de apparatenlijst. Apparaten in de buurt verschijnen daaronder zodra ze online komen.',
      'Tik in de weergave met twee kolommen op een apparaat om het te selecteren. Met de ster beheer je favorieten en met de infoknop bekijk je details.',
      'Tik op een tablet met twee kolommen op ‘Verzenden’ zonder eerst een apparaat te kiezen. Selecteer een of meer ontvangers of sluit het paneel om je concept te bewaren.',
      'Je bestanden en ontvangers blijven geselecteerd wanneer je de tablet draait, ook als Favorieten openstaat.',
    ],
    '0.1.0-alpha.6': [
      'Klik op je computer op ‘Verzenden’ om een of meer apparaten te kiezen. Als je al apparaten hebt geselecteerd, begint de overdracht meteen. Kaze onthoudt je keuze voor de volgende keer.',
      'Klik op een apparaat in de lijst op je computer om het te selecteren. Met de ster en de infoknop beheer je favorieten en bekijk je details zonder je selectie te wijzigen.',
      'De pagina’s voor apparaatdetails, geschiedenis en instellingen gebruiken nu dezelfde overgangen en houden rekening met je voorkeur voor minder beweging.',
      'Volg de voortgang per bestand. Als je de resultaten sluit, blijft je nog niet verzonden selectie bewaard.',
      'Open een overdracht in de geschiedenis om de bestanden te bekijken. Oudere vermeldingen zonder groepsnummer worden afzonderlijk weergegeven.',
      'Op Android kun je ontvangen bestanden opslaan in de systeemmap Downloads. Foto’s die je deelt vanuit de galerij behouden waar mogelijk hun oorspronkelijke wijzigingsdatum.',
      'Via een gedeelde link kun je geselecteerde bestanden of de hele reeks als ZIP-bestand downloaden.',
      'Kies de Android-APK voor je apparaat om een kleinere update te downloaden.',
    ],
    '0.1.0-alpha.5': [
      'Kijk uit naar het nieuwe pictogram met de gestreepte eekhoorn op je computer en telefoon.',
      'Probeer de nieuwe kastanjekleuren in het lichte of donkere thema. Kies ‘Kaze’ bij ‘Instellingen → Kleur’ om over te stappen van de systeemkleuren of je eigen kleuren.',
      'Op Android verschijnt de eekhoorn ook in themapictogrammen, snelle instellingen en meldingen over overdrachten.',
      'Op macOS verdwijnt het vorige resultaat uit het Dock-pictogram als je het resultaat sluit of een nieuwe overdracht start.',
    ],
    '0.1.0-alpha.4': [
      'Houd je telefoon horizontaal om bestanden en apparaten in de buurt naast elkaar te zien. Tijdens het scrollen blijft de verzendknop binnen handbereik.',
      'Draai je tablet of pas de grootte van de gesplitste weergave aan zonder je bestands- of apparaatselectie te verliezen. Brede vensters tonen twee kolommen.',
      'Blader door foto’s die je vanuit Android deelt terwijl de miniaturen op de achtergrond laden.',
      'Als je het deelpaneel sluit, verschijnt er niet meer even een ander apparaat of een leeg Kaze-scherm.',
      'Lange bestandsnamen blijven op één regel staan wanneer je binnenkomende bestanden bekijkt.',
    ],
    '0.1.0-alpha.3': [
      'Volg de voortgang in de overdrachtsweergave en open de doelmap via de rij van het apparaat.',
      'Bekijk binnenkomende bestanden, berichten en links in de overdrachtsweergave. Als je klaar bent, zie je je eerdere selectie weer.',
      'Bij het delen vanuit een andere Android-app blijft die app zichtbaar achter het paneel van Kaze.',
      'Je vindt Kaze in Verkenner onder ‘Kopiëren naar’.',
    ],
    '0.1.0-alpha.2': [
      'Wijzig de grootte van het venster, maximaliseer het of herstel het. Apparaten in de buurt en geselecteerde bestanden blijven naast elkaar staan.',
      'Schakel ‘Venstergrootte en -positie onthouden’ in bij Instellingen om Kaze weer in de laatst gebruikte normale venstergrootte te openen.',
    ],
    '0.1.0-alpha.1': [
      'Verstuur bestanden vanaf je computer of kies een map voor de volgende inkomende overdracht.',
      'Deel vanuit een app op je telefoon, controleer de selectie en kies een of meer apparaten.',
      'De oorspronkelijke wijzigingsdatum blijft bewaard als de bron en de bestemming dit ondersteunen.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$nl extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Nieuw in ${version}';
  @override
  late final _Translations$whatsNewPage$changes$nl changes = _Translations$whatsNewPage$changes$nl._(_root);
}

// Path: dialogs
class _Translations$dialogs$nl extends Translations$dialogs$en {
  _Translations$dialogs$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$nl addFile = _Translations$dialogs$addFile$nl._(_root);
  @override
  late final _Translations$dialogs$openFile$nl openFile = _Translations$dialogs$openFile$nl._(_root);
  @override
  late final _Translations$dialogs$addressInput$nl addressInput = _Translations$dialogs$addressInput$nl._(_root);
  @override
  late final _Translations$dialogs$cancelSession$nl cancelSession = _Translations$dialogs$cancelSession$nl._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$nl cannotOpenFile = _Translations$dialogs$cannotOpenFile$nl._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$nl encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$nl._(_root);
  @override
  late final _Translations$dialogs$errorDialog$nl errorDialog = _Translations$dialogs$errorDialog$nl._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$nl favoriteDialog = _Translations$dialogs$favoriteDialog$nl._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$nl favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$nl._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$nl favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$nl._(_root);
  @override
  late final _Translations$dialogs$fileInfo$nl fileInfo = _Translations$dialogs$fileInfo$nl._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$nl fileNameInput = _Translations$dialogs$fileNameInput$nl._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$nl historyClearDialog = _Translations$dialogs$historyClearDialog$nl._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$nl localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$nl._(_root);
  @override
  late final _Translations$dialogs$messageInput$nl messageInput = _Translations$dialogs$messageInput$nl._(_root);
  @override
  late final _Translations$dialogs$noFiles$nl noFiles = _Translations$dialogs$noFiles$nl._(_root);
  @override
  late final _Translations$dialogs$noPermission$nl noPermission = _Translations$dialogs$noPermission$nl._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$nl notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$nl._(_root);
  @override
  late final _Translations$dialogs$qr$nl qr = _Translations$dialogs$qr$nl._(_root);
  @override
  late final _Translations$dialogs$quickActions$nl quickActions = _Translations$dialogs$quickActions$nl._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$nl quickSaveNotice = _Translations$dialogs$quickSaveNotice$nl._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$nl quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$nl._(_root);
  @override
  late final _Translations$dialogs$pin$nl pin = _Translations$dialogs$pin$nl._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$nl sendModeHelp = _Translations$dialogs$sendModeHelp$nl._(_root);
  @override
  late final _Translations$dialogs$zoom$nl zoom = _Translations$dialogs$zoom$nl._(_root);
}

// Path: sanitization
class _Translations$sanitization$nl extends Translations$sanitization$en {
  _Translations$sanitization$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Bestandsnaam mag niet leeg zijn';
  @override
  String get invalid => 'Bestandsnaam bevat ongeldige tekens';
}

// Path: tray
class _Translations$tray$nl extends Translations$tray$en {
  _Translations$tray$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze afsluiten';
  @override
  String get closeWindows => 'Afsluiten';
}

// Path: web
class _Translations$web$nl extends Translations$web$en {
  _Translations$web$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Pincode invoeren';
  @override
  String get invalidPin => 'Ongeldige pincode';
  @override
  String get tooManyAttempts => 'Te veel pogingen';
  @override
  String get rejected => 'Geweigerd';
  @override
  String get files => 'Bestanden';
  @override
  String get fileName => 'Bestandsnaam';
  @override
  String get size => 'Grootte';
}

// Path: assetPicker
class _Translations$assetPicker$nl extends Translations$assetPicker$en {
  _Translations$assetPicker$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Bevestigen';
  @override
  String get cancel => 'Annuleren';
  @override
  String get edit => 'Bewerken';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Laden mislukt';
  @override
  String get original => 'Origineel';
  @override
  String get preview => 'Voorbeeld';
  @override
  String get select => 'Selecteren';
  @override
  String get emptyList => 'Lijst is leeg';
  @override
  String get unSupportedAssetType => 'Niet-ondersteund bestandstype.';
  @override
  String get unableToAccessAll => 'Geen toegang tot alle bestanden op het apparaat';
  @override
  String get viewingLimitedAssetsTip => 'Toon alleen de bestanden en albums waartoe de app toegang heeft.';
  @override
  String get changeAccessibleLimitedAssets => 'Tik om te wijzigen welke bestanden toegankelijk zijn';
  @override
  String get accessAllTip =>
      'De app heeft slechts toegang tot enkele bestanden. Geef in de systeeminstellingen toegang tot alle media op dit apparaat.';
  @override
  String get goToSystemSettings => 'Naar systeeminstellingen';
  @override
  String get accessLimitedAssets => 'Doorgaan met beperkte toegang';
  @override
  String get accessiblePathName => 'Toegankelijke bestanden';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Afbeelding';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Andere media';
  @override
  String get sActionPlayHint => 'afspelen';
  @override
  String get sActionPreviewHint => 'voorbeeld';
  @override
  String get sActionSelectHint => 'selecteren';
  @override
  String get sActionSwitchPathLabel => 'map wijzigen';
  @override
  String get sActionUseCameraHint => 'camera gebruiken';
  @override
  String get sNameDurationLabel => 'duur';
  @override
  String get sUnitAssetCountLabel => 'aantal';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$nl extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP-adres:';
  @override
  String get port => 'Poort:';
  @override
  String get alias => 'Apparaatnaam:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$nl extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Altijd vragen';
  @override
  String get favorites => 'Alleen favorieten';
  @override
  String get on => 'Alle apparaten';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$nl extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Inhoud kiezen';
  @override
  String get contentHint => 'Bestanden, mappen, foto\'s of tekst';
  @override
  String get receiverOff => 'Ontvangst uitgeschakeld';
  @override
  String get stoppingReceiver => 'Ontvangst wordt gestopt';
  @override
  String get receiverInUse => 'Je kunt dit wijzigen zodra alle overdrachten en het delen zijn afgelopen.';
  @override
  String get receiverChanged => 'De ontvangststatus is gewijzigd. Controleer de status en probeer het opnieuw.';
  @override
  String get receiverStopFailed => 'Het is niet zeker of de ontvangst is gestopt.';
  @override
  String selected({required Object n}) => '${n} geselecteerd';
  @override
  String get clear => 'Wissen';
  @override
  String get cleared => 'Selectie gewist';
  @override
  String get undo => 'Ongedaan maken';
  @override
  String get newDevice => 'Apparaat toevoegen';
  @override
  String get to => 'Verzenden naar';
  @override
  String several({required Object n}) => 'Stuur naar ${n} apparaten';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Bestanden zoeken';
  @override
  String get browseHint => 'Meerdere bestanden kiezen via de bestandskiezer van het systeem';
  @override
  String get folder => 'Map kiezen';
  @override
  String get folderHint => 'Ook bestanden in submappen toevoegen';
  @override
  String get emptyFolder => 'Deze map bevat geen bestanden om te verzenden.';
  @override
  String get receive => 'Bestanden ontvangen?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$nl extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Klaar om te verzenden';
  @override
  String get empty => 'Nog niets geselecteerd';
  @override
  String pasteHint({required Object shortcut}) => 'Druk op ${shortcut} om bestanden, afbeeldingen of tekst te plakken';
  @override
  String get remove => 'Uit selectie verwijderen';
  @override
  String get clear => 'Selectie wissen';
  @override
  String get title => 'Selectie';
  @override
  String files({required Object files}) => '${files} geselecteerd';
  @override
  String size({required Object size}) => 'Grootte: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$nl extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Camera';
  @override
  String get albums => 'Albums';
  @override
  String get images => 'Afbeeldingen';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Video\'s';
  @override
  String get otherFiles => 'Andere bestanden';
  @override
  String get file => 'Bestand';
  @override
  String get folder => 'Map';
  @override
  String get media => 'Media';
  @override
  String get text => 'Tekst';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Klembord';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$nl extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Eén ontvanger';
  @override
  String get multiple => 'Meerdere ontvangers';
  @override
  String get link => 'Delen via link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$nl extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Algemeen';
  @override
  String get brightness => 'Thema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$nl brightnessOptions = _Translations$settingsTab$general$brightnessOptions$nl._(
    _root,
  );
  @override
  String get color => 'Kleur';
  @override
  late final _Translations$settingsTab$general$colorOptions$nl colorOptions = _Translations$settingsTab$general$colorOptions$nl._(_root);
  @override
  String get language => 'Taal';
  @override
  late final _Translations$settingsTab$general$languageOptions$nl languageOptions = _Translations$settingsTab$general$languageOptions$nl._(_root);
  @override
  String get saveWindowPlacement => 'Vensterpositie bij afsluiten opslaan';
  @override
  String get saveWindowPlacementWindows => 'Venstergrootte en -positie onthouden';
  @override
  String get alwaysOnTop => 'Altijd op de voorgrond';
  @override
  String get alwaysOnTopUnavailable => 'Niet ondersteund op Wayland';
  @override
  String get minimizeToTray => 'Bij sluiten minimaliseren naar systeemvak of menubalk';
  @override
  String get launchAtStartup => 'Automatisch starten na aanmelden';
  @override
  String get launchMinimized => 'Venster verbergen bij automatisch starten';
  @override
  String get showInContextMenu => 'Kaze in de menu’s van Verkenner tonen';
  @override
  String get contextMenuHint =>
      'Klik met de rechtermuisknop op bestanden en kies ‘Kopiëren naar → Kaze’. Klik met de rechtermuisknop op een lege plek in een map om daar bestanden te ontvangen.';
  @override
  String get softwareRendering => 'Softwarematige weergave';
  @override
  String get softwareRenderingDescription =>
      'Gebruik dit als het venster leeg blijft, haperingen vertoont of bij het opstarten sluit. Wordt na een herstart toegepast.';
  @override
  String get animations => 'Animaties';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$nl extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ontvangen';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Automatisch voltooien';
  @override
  String get destination => 'Opslaan in map';
  @override
  String get downloads => 'Downloads';
  @override
  String get saveToGallery => 'Media opslaan in galerij';
  @override
  String get saveToHistory => 'Opslaan in geschiedenis';
  @override
  String get verifyChecksums => 'Controlesommen bij ontvangst controleren';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$nl extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verzenden';
  @override
  String get shareViaLinkAutoAccept => 'Verzoeken bij ‘Delen via link’ automatisch accepteren';
  @override
  String get createChecksums => 'Controlesommen maken bij het verzenden';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$nl extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Netwerk';
  @override
  String get needRestart => 'Start de ontvangst opnieuw om de wijzigingen toe te passen';
  @override
  String get server => 'Bestandsontvangst';
  @override
  String get alias => 'Apparaatnaam';
  @override
  String get deviceType => 'Apparaattype';
  @override
  late final _Translations$settingsTab$network$deviceTypes$nl deviceTypes = _Translations$settingsTab$network$deviceTypes$nl._(_root);
  @override
  String get deviceModel => 'Apparaatmodel';
  @override
  String get port => 'Poort';
  @override
  String get network => 'Netwerk';
  @override
  late final _Translations$settingsTab$network$networkOptions$nl networkOptions = _Translations$settingsTab$network$networkOptions$nl._(_root);
  @override
  String get discoveryTimeout => 'Zoektijd voor apparaten (ms)';
  @override
  String get invalidTimeout => 'Voer een positief geheel aantal milliseconden in.';
  @override
  String get useSystemName => 'Systeemnaam gebruiken';
  @override
  String get generateRandomAlias => 'Apparaatnaam genereren';
  @override
  String portWarning({required Object defaultPort}) =>
      'Andere apparaten vinden dit apparaat mogelijk niet door de aangepaste poort. Standaardpoort: ${defaultPort}';
  @override
  String get encryption => 'Versleuteling';
  @override
  String get multicastGroup => 'Multicastadres';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Andere apparaten vinden dit apparaat mogelijk niet door het aangepaste multicastadres. Standaardadres: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$nl extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Overig';
  @override
  String get support => 'LocalSend steunen';
  @override
  String get donate => 'Doneren';
  @override
  String get privacyPolicy => 'Privacybeleid';
  @override
  String get termsOfUse => 'Gebruiksvoorwaarden';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$nl extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'De actie kon niet worden voltooid. Controleer je rechten of bekijk de firewallinstellingen handmatig.';
  @override
  String confirm({required Object port}) =>
      'Deze regels staan inkomende TCP- en UDP-verbindingen op poort ${port} toe voor alle netwerkprofielen. Windows vraagt om beheerdersrechten.';
  @override
  String get preview => 'Firewallopdrachten bekijken';
  @override
  String get symptom => 'Verzenden lukt, ontvangen niet';
  @override
  String solution({required Object port}) => 'Controleer of de firewall inkomende TCP- en UDP-verbindingen voor Kaze op poort ${port} toestaat.';
  @override
  String get openFirewall => 'Firewallinstellingen openen';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$nl extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Apparaat niet gevonden';
  @override
  String get solution =>
      'Verbind beide apparaten met hetzelfde lokale netwerk en vergelijk de poort, het multicastadres en de versleuteling. In de apparatenlijst kun je ook verbinding maken via het IP-adres.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$nl extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Geen van beide apparaten kan verbinding maken';
  @override
  String get solution =>
      'Schakel de ontvangst in op beide apparaten. Sommige gastnetwerken isoleren apparaten. Kies een netwerk waarop apparaten met elkaar kunnen communiceren.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$nl extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Bestand openen';
  @override
  String get showInFolder => 'Weergeven in map';
  @override
  String get info => 'Informatie';
  @override
  String get deleteFromHistory => 'Verwijderen uit geschiedenis';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$nl extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Naam';
  @override
  String get version => 'Versie';
  @override
  String protocol({required Object version}) => 'Protocol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$nl extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verbindingsgegevens';
  @override
  String get copy => 'Adres en poort kopiëren';
  @override
  String get encrypted => 'Versleutelde verbinding';
  @override
  String get unencrypted => 'Onversleutelde verbinding';
  @override
  String get mixed => 'Sommige adressen zijn niet versleuteld';
  @override
  String get unavailable => 'Geen lokaal adres beschikbaar';
  @override
  String get you => 'Jij';
  @override
  String get outgoing => 'Vanaf dit apparaat';
  @override
  String get incoming => 'Vanaf het andere apparaat';
  @override
  String get unreachable => 'Geen enkel adres bereikbaar';
  @override
  String get works => 'Werkt';
  @override
  String get notTested => 'Niet getest';
  @override
  String get failed => 'Mislukt';
  @override
  String get notSeen => 'Niet waargenomen';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$nl extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verbindingsgeschiedenis';
  @override
  String get empty => 'Nog geen verbindingen vastgelegd.';
  @override
  String get refresh => 'Geschiedenis vernieuwen';
  @override
  String get copy => 'Verbindingsgeschiedenis kopiëren';
  @override
  String outbound({required Object protocol, required Object host}) => 'Verbonden via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Geen verbinding via ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Inkomende verbinding via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Multicastaankondiging ontvangen (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$nl extends Translations$progressPage$total$en {
  _Translations$progressPage$total$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$nl title = _Translations$progressPage$total$title$nl._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Bestanden: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Grootte: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Snelheid: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$nl extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
    h,
    other: '${h} uur',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$nl extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$nl v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$nl._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$nl extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Toevoegen aan selectie';
  @override
  String get content => 'Wat wil je toevoegen?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$nl extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bestand openen';
  @override
  String get content => 'Wil je het ontvangen bestand openen?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$nl extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verbinden met een apparaat';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP-adres';
  @override
  String get recentlyUsed => 'Onlangs gebruikt: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$nl extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Deze overdracht stoppen?';
  @override
  String get content => 'Bestanden die nog niet volledig zijn overgedragen, moeten opnieuw worden verzonden.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$nl extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kan bestand niet openen';
  @override
  String content({required Object file}) => 'Controleer of ‘${file}’ is verplaatst, hernoemd of verwijderd.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$nl extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Versleuteling uitgeschakeld';
  @override
  String get content => 'Als versleuteling uitstaat, verlopen overdrachten via onversleuteld HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$nl extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$nl extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favorieten';
  @override
  String get noFavorites => 'Nog geen favoriete apparaten.';
  @override
  String get addFavorite => 'Toevoegen';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$nl extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verwijderen uit favorieten';
  @override
  String content({required Object name}) => 'Wil je \'${name}\' uit je favorieten verwijderen?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$nl extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Dit apparaat staat al in je favorieten. Kies ‘Opslaan’ om de gegevens bij te werken.';
  @override
  String get titleAdd => 'Toevoegen aan favorieten';
  @override
  String get titleEdit => 'Favoriet bewerken';
  @override
  String get name => 'Apparaatnaam';
  @override
  String get auto => '(automatisch)';
  @override
  String get ip => 'IP-adres';
  @override
  String get port => 'Poort';
  @override
  String get invalidPort => 'Vul een geheel getal in tussen 1 en 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$nl extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bestandsinformatie';
  @override
  String get fileName => 'Bestandsnaam:';
  @override
  String get path => 'Locatie:';
  @override
  String get size => 'Grootte:';
  @override
  String get sender => 'Afzender:';
  @override
  String get time => 'Tijd:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$nl extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bestand hernoemen';
  @override
  String original({required Object original}) => 'Origineel: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$nl extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geschiedenis wissen';
  @override
  String get content => 'Wil je de volledige geschiedenis verwijderen?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$nl extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'De instellingen konden niet worden geopend. Controleer de rechten van Kaze handmatig.';
  @override
  String get title => 'Toegang tot het lokale netwerk toestaan';
  @override
  String get description =>
      'Geef Kaze in de systeeminstellingen toegang tot je lokale netwerk om apparaten in de buurt te vinden en bestanden over te dragen.';
  @override
  String get gotoSettings => 'Instellingen openen';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$nl extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Typ een bericht';
  @override
  String get multiline => 'Meerdere regels';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$nl extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geen bestanden geselecteerd';
  @override
  String get content => 'Selecteer ten minste één bestand.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$nl extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geen rechten';
  @override
  String get content => 'Toegang geweigerd. Controleer de rechten van Kaze in de instellingen.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$nl extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Niet beschikbaar';
  @override
  String get content => 'Deze functie is alleen beschikbaar op:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$nl extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-code';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$nl extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Meerdere bestanden hernoemen';
  @override
  String get counter => 'Nummers';
  @override
  String get prefix => 'Voorvoegsel voor naam';
  @override
  String get padZero => 'Voorloopnullen toevoegen';
  @override
  String get sortBeforeCount => 'Eerst op naam sorteren';
  @override
  String get random => 'Willekeurig';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$nl extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Iedereen op dit netwerk kan je bestanden sturen zonder eerst toestemming te vragen.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$nl extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze accepteert automatisch bestanden van apparaten in je favorieten.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$nl extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Iedereen die de downloadlink opent, heeft deze pincode nodig.';
  @override
  String get receiveHint => 'Afzenders hebben deze pincode nodig om bestanden naar dit apparaat te verzenden.';
  @override
  String get field => 'Pincode';
  @override
  String get retry => 'Onjuiste pincode. Probeer het opnieuw.';
  @override
  String get setTitle => 'Pincode instellen';
  @override
  String get title => 'Pincode invoeren';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$nl extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verzendmodi';
  @override
  String get single => 'Verstuur de selectie naar één apparaat en wis de selectie na de overdracht.';
  @override
  String get multiple => 'Bewaar de selectie om deze naar meer apparaten te verzenden.';
  @override
  String get link => 'Deel een link zodat anderen op hetzelfde netwerk de geselecteerde bestanden in een browser kunnen downloaden.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$nl extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Link vergroten';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$nl extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systeem';
  @override
  String get dark => 'Donker';
  @override
  String get light => 'Licht';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$nl extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systeem';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Aangepast';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$nl extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systeem';
  @override
  String get search => 'Talen zoeken';
  @override
  String get noResults => 'Geen overeenkomende talen';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$nl extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobiel apparaat';
  @override
  String get desktop => 'Computer';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Opdrachtregel';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$nl extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Alle';
  @override
  String get filtered => 'Gefilterd';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$nl extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Totale voortgang (${time})';
  @override
  String get finishedError => 'Voltooid met fouten';
  @override
  String get canceledSender => 'Geannuleerd door afzender';
  @override
  String get canceledReceiver => 'Geannuleerd door ontvanger';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$nl extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$nl._(TranslationsNl root) : this._root = root, super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Versleuteling vertraagt overdrachten niet meer. Als je de versleuteling eerder had uitgezet, staat deze op dit apparaat nu weer aan.',
    'Verzoeken van favorieten worden nu automatisch geaccepteerd. Deze optie staat standaard aan en kan worden uitgeschakeld in de instellingen.',
    'Op Android gaan overdrachten door als de app op de achtergrond draait of het scherm uit is. Op iOS moet de app op de voorgrond blijven.',
  ];
}
