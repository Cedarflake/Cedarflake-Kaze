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
class TranslationsDe extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsDe({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.de,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <de>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsDe _root = this; // ignore: unused_field

  @override
  TranslationsDe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDe(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$de safety = _Translations$safety$de._(_root);
  @override
  late final _Translations$failures$de failures = _Translations$failures$de._(_root);
  @override
  late final _Translations$general$de general = _Translations$general$de._(_root);
  @override
  late final _Translations$receiveTab$de receiveTab = _Translations$receiveTab$de._(_root);
  @override
  late final _Translations$favoriteDevices$de favoriteDevices = _Translations$favoriteDevices$de._(_root);
  @override
  late final _Translations$sendTab$de sendTab = _Translations$sendTab$de._(_root);
  @override
  late final _Translations$settingsTab$de settingsTab = _Translations$settingsTab$de._(_root);
  @override
  late final _Translations$troubleshootPage$de troubleshootPage = _Translations$troubleshootPage$de._(_root);
  @override
  late final _Translations$networkInterfacesPage$de networkInterfacesPage = _Translations$networkInterfacesPage$de._(_root);
  @override
  late final _Translations$receiveHistoryPage$de receiveHistoryPage = _Translations$receiveHistoryPage$de._(_root);
  @override
  late final _Translations$apkPickerPage$de apkPickerPage = _Translations$apkPickerPage$de._(_root);
  @override
  late final _Translations$deviceDetailsPage$de deviceDetailsPage = _Translations$deviceDetailsPage$de._(_root);
  @override
  late final _Translations$verifyPage$de verifyPage = _Translations$verifyPage$de._(_root);
  @override
  late final _Translations$receivePage$de receivePage = _Translations$receivePage$de._(_root);
  @override
  late final _Translations$receiveOptionsPage$de receiveOptionsPage = _Translations$receiveOptionsPage$de._(_root);
  @override
  late final _Translations$sendPage$de sendPage = _Translations$sendPage$de._(_root);
  @override
  late final _Translations$progressPage$de progressPage = _Translations$progressPage$de._(_root);
  @override
  late final _Translations$webSharePage$de webSharePage = _Translations$webSharePage$de._(_root);
  @override
  late final _Translations$webReceivePage$de webReceivePage = _Translations$webReceivePage$de._(_root);
  @override
  late final _Translations$aboutPage$de aboutPage = _Translations$aboutPage$de._(_root);
  @override
  late final _Translations$donationPage$de donationPage = _Translations$donationPage$de._(_root);
  @override
  late final _Translations$diagnostics$de diagnostics = _Translations$diagnostics$de._(_root);
  @override
  late final _Translations$changelogPage$de changelogPage = _Translations$changelogPage$de._(_root);
  @override
  late final _Translations$whatsNewPage$de whatsNewPage = _Translations$whatsNewPage$de._(_root);
  @override
  late final _Translations$dialogs$de dialogs = _Translations$dialogs$de._(_root);
  @override
  late final _Translations$sanitization$de sanitization = _Translations$sanitization$de._(_root);
  @override
  late final _Translations$tray$de tray = _Translations$tray$de._(_root);
  @override
  late final _Translations$web$de web = _Translations$web$de._(_root);
  @override
  late final _Translations$assetPicker$de assetPicker = _Translations$assetPicker$de._(_root);
}

// Path: safety
class _Translations$safety$de extends Translations$safety$en {
  _Translations$safety$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Gerät nicht verifiziert';
  @override
  String get review => 'Quelle vor dem Annehmen prüfen';
  @override
  String get manual => 'Im Dateimanager öffnen';
  @override
  String get manualHint => 'Kaze hat die Datei gespeichert, öffnet sie aber nicht. Prüfe vor dem Öffnen den Dateinamen und die Quelle.';
}

// Path: failures
class _Translations$failures$de extends Translations$failures$en {
  _Translations$failures$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Der Verlauf konnte nicht aktualisiert werden. Versuche es erneut.';
  @override
  String get deviceName => 'Der Gerätename konnte nicht ermittelt werden. Gib einen Namen ein oder lass einen erstellen.';
  @override
  String get setting => 'Die Einstellung konnte nicht gespeichert werden. Versuche es erneut.';
  @override
  String get pinLimit => 'Bitte die andere Person, die PIN zu prüfen und den Empfang neu zu starten. Sende die Dateien dann erneut.';
  @override
  String get clipboardRead => 'Die Zwischenablage konnte nicht gelesen werden. Kopiere den Inhalt erneut und versuche es noch einmal.';
  @override
  String get clipboardWrite => 'Zwischenablage konnte nicht aktualisiert werden';
  @override
  String get clipboardWriteHint => 'Der Inhalt ist in Kaze angekommen. Kopiere ihn direkt aus der Übertragung.';
  @override
  String get clipboardRevoked =>
      'Die Zwischenablage wird mit diesem Gerät nicht mehr synchronisiert. Starte eine neue Übertragung, um den Inhalt normal zu senden.';
  @override
  String get clipboardMissing => 'Eine kopierte Datei ist nicht mehr verfügbar. Kopiere sie erneut.';
  @override
  String get unreachable => 'Empfangsgerät nicht erreichbar';
  @override
  String get unreachableHint => 'Verbinde beide Geräte mit demselben Netzwerk. Öffne Kaze auf dem anderen Gerät und aktiviere den Empfang.';
  @override
  String get address => 'Gerät nicht erreichbar';
  @override
  String get addressHint => 'Prüfe Adresse und Port. Stelle sicher, dass das andere Gerät empfangsbereit ist.';
  @override
  String get localAddress => 'Das ist die Adresse dieses Geräts';
  @override
  String get localAddressHint => 'Gib die Adresse des Geräts ein, mit dem du dich verbinden möchtest.';
  @override
  String get identity => 'Gerät konnte nicht verifiziert werden';
  @override
  String get identityHint => 'Gleiche die Gerätedaten mit der anderen Person ab und wähle das Gerät erneut aus.';
  @override
  String get timeout => 'Zeitüberschreitung beim Verbinden';
  @override
  String get timeoutHint => 'Prüfe die Verbindung auf beiden Geräten und versuche es erneut.';
  @override
  String get interrupted => 'Übertragung unterbrochen';
  @override
  String get interruptedHint =>
      'Prüfe, welche Dateien angekommen sind. Sobald die Verbindung wieder steht, kann der Absender die fehlenden Dateien erneut senden.';
  @override
  String get busy => 'Die letzte Übertragung wird noch beendet';
  @override
  String get busyHint => 'Versuche es gleich noch einmal.';
  @override
  String get expired => 'Anfrage abgelaufen';
  @override
  String get expiredHint => 'Bitte den Absender, die Dateien erneut zu senden.';
  @override
  String get checksum => 'Dateiprüfung fehlgeschlagen';
  @override
  String get checksumHint => 'Die empfangenen Daten stimmen nicht mit der Originaldatei überein. Wiederhole die Übertragung.';
  @override
  String get storage => 'Nicht genug Speicherplatz';
  @override
  String get storageHint =>
      'Gib Speicherplatz frei oder wähle einen anderen Ordner. Bitte den Absender danach, die fehlenden Dateien erneut zu senden.';
  @override
  String get save => 'Datei konnte nicht gespeichert werden';
  @override
  String get saveHint => 'Prüfe den Zielordner und die Schreibrechte. Bitte den Absender dann um einen neuen Versuch.';
  @override
  String get unreadable => 'Datei kann nicht gelesen werden';
  @override
  String get unreadableHint => 'Prüfe, ob die Datei noch vorhanden ist, und wähle sie erneut aus.';
  @override
  String get send => 'Senden nicht abgeschlossen';
  @override
  String get sendHint => 'Prüfe die ausgewählten Dateien und das Empfangsgerät und versuche es erneut.';
  @override
  String get receive => 'Empfang nicht abgeschlossen';
  @override
  String get receiveHint => 'Prüfe den Zielordner und das Netzwerk. Bitte den Absender anschließend um einen neuen Versuch.';
  @override
  String get notSent => 'Nicht gesendet';
  @override
  String get notReceived => 'Nicht empfangen';
  @override
  String get unconfirmed => 'Zustellung nicht bestätigt';
  @override
  String get unconfirmedHint => 'Prüfe vor dem erneuten Senden, ob die Dateien auf dem Empfangsgerät angekommen sind.';
  @override
  String get startup => 'Kaze konnte nicht gestartet werden';
  @override
  String get startupHint => 'Schließe Kaze und öffne es erneut.';
  @override
  String get receiver => 'Der Empfang konnte nicht gestartet werden. Prüfe die Netzwerk- und Porteinstellungen und versuche es erneut.';
  @override
  String get folder => 'Der Ordner konnte nicht geöffnet werden. Prüfe, ob er noch vorhanden ist.';
  @override
  String get gallery => 'Die Fotos konnten nicht geöffnet werden. Du findest die gespeicherten Dateien in deiner Galerie.';
  @override
  String get destination => 'In diesem Ordner kann nichts gespeichert werden. Wähle einen anderen Ordner.';
  @override
  String get copy => 'Kopieren in die Zwischenablage fehlgeschlagen. Versuche es erneut.';
  @override
  String get openLink => 'Der Link konnte nicht geöffnet werden. Prüfe die Adresse oder kopiere sie in deinen Browser.';
  @override
  String get logs => 'Verbindungsverlauf konnte nicht geladen werden';
  @override
  String get refreshLogs => 'Aktualisierung fehlgeschlagen. Die bisherigen Einträge bleiben sichtbar.';
  @override
  String get shareLink => 'Prüfe das Netzwerk und stelle sicher, dass der Empfang aktiviert ist. Versuche es dann erneut.';
  @override
  String get share => 'Teilen fehlgeschlagen. Wähle die Dateien oder das Gerät erneut aus.';
  @override
  String get favorite => 'Die Favoriten konnten nicht aktualisiert werden. Versuche es erneut.';
  @override
  String get nickname => 'Der Spitzname konnte nicht gespeichert werden. Versuche es erneut.';
  @override
  String get summary => 'Übertragung unvollständig';
}

// Path: general
class _Translations$general$de extends Translations$general$en {
  _Translations$general$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Annehmen';
  @override
  String get accepted => 'Angenommen';
  @override
  String get add => 'Hinzufügen';
  @override
  String get advanced => 'Erweitert';
  @override
  String get cancel => 'Abbrechen';
  @override
  String get close => 'Schließen';
  @override
  String get confirm => 'Bestätigen';
  @override
  String get continueStr => 'Weiter';
  @override
  String get copy => 'Kopieren';
  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';
  @override
  String get decline => 'Ablehnen';
  @override
  String get done => 'Fertig';
  @override
  String get delete => 'Löschen';
  @override
  String get edit => 'Bearbeiten';
  @override
  String get error => 'Fehler';
  @override
  String get example => 'Beispiel';
  @override
  String get files => 'Dateien';
  @override
  String get finished => 'Abgeschlossen';
  @override
  String get hide => 'Ausblenden';
  @override
  String get off => 'Aus';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Ein';
  @override
  String get online => 'Online';
  @override
  String get open => 'Öffnen';
  @override
  String get queue => 'Warteschlange';
  @override
  String get quickSave => 'Automatisch speichern';
  @override
  String get quickSaveFromFavorites => 'Dateien von Favoriten automatisch speichern';
  @override
  String get renamed => 'Umbenannt';
  @override
  String get reset => 'Änderungen rückgängig machen';
  @override
  String get restart => 'Neu starten';
  @override
  String get settings => 'Einstellungen';
  @override
  String get skipped => 'Übersprungen';
  @override
  String get start => 'Starten';
  @override
  String get stop => 'Stoppen';
  @override
  String get save => 'Speichern';
  @override
  String get unchanged => 'Unverändert';
  @override
  String get unknown => 'Unbekannt';
  @override
  String get noItemInClipboard => 'Die Zwischenablage ist leer.';
}

// Path: receiveTab
class _Translations$receiveTab$de extends Translations$receiveTab$en {
  _Translations$receiveTab$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Empfangen';
  @override
  late final _Translations$receiveTab$infoBox$de infoBox = _Translations$receiveTab$infoBox$de._(_root);
  @override
  late final _Translations$receiveTab$quickSave$de quickSave = _Translations$receiveTab$quickSave$de._(_root);
  @override
  String get link => 'Per Link empfangen';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$de extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoriten';
  @override
  String get other => 'Andere Geräte';
  @override
  String get missing => 'Nicht gefunden';
  @override
  String offlineGroup({required Object n}) => 'Nicht erreichbare Favoriten (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Verbindung zu ${n} Geräten fehlgeschlagen';
  @override
  String get reconnect => 'Erneut verbinden';
  @override
  String get refresh => 'Nicht erreichbare Favoriten erneut suchen';
  @override
  String get remembered => 'Das Gerät wird beim erneuten Verbinden wieder ausgewählt';
  @override
  String get connect => 'Verbinden';
  @override
  String get save => 'Auch als Favorit';
  @override
  String get update => 'Aktualisieren und auswählen';
  @override
  String get removeFavorite => 'Aus Favoriten entfernen';
  @override
  String get ipRequired => 'Gib eine IP-Adresse ein.';
  @override
  String get sticky => 'Beim erneuten Verbinden prüft Kaze, ob es dasselbe Gerät ist, auch wenn sich die Adresse geändert hat.';
  @override
  String get fullAddress => 'Vollständige IP-Adresse eingeben';
  @override
  String get shortAddress => 'Nur die letzte Zahl eingeben';
  @override
  String get editAddress => 'Adresse bearbeiten';
  @override
  String get saveAndSelect => 'Speichern und auswählen';
  @override
  String get check => 'Gerät prüfen';
  @override
  String get checkHint => 'Prüfe Namen und Adresse, bevor du das Gerät zu den Favoriten hinzufügst.';
  @override
  String get updateHint => 'Dieses Gerät ist bereits in deinen Favoriten. Beim Aktualisieren der Adresse bleibt der Spitzname erhalten.';
}

// Path: sendTab
class _Translations$sendTab$de extends Translations$sendTab$en {
  _Translations$sendTab$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Zum Hinzufügen reicht der Speicherplatz nicht aus. Gib auf diesem Gerät Speicherplatz frei und versuche es erneut.';
  @override
  String get readFailed => 'Die Auswahl konnte nicht gelesen werden. Prüfe, ob die Elemente noch verfügbar sind, und wähle sie erneut aus.';
  @override
  String get mediaFailed => 'Die Fotomediathek konnte nicht geöffnet werden. Versuche es erneut oder wähle eine Datei.';
  @override
  late final _Translations$sendTab$mobile$de mobile = _Translations$sendTab$mobile$de._(_root);
  @override
  String get ready => 'Empfangsbereit';
  @override
  String get startingReceiver => 'Empfang wird gestartet';
  @override
  String get replaceContent => 'Auswahl ersetzen';
  @override
  String get dropToReplace => 'Hier ablegen, um die Auswahl zu ersetzen';
  @override
  String get noDevices => 'Keine Geräte in der Nähe';
  @override
  String get chooseDevice => 'Gerät auswählen';
  @override
  String get connectByIp => 'Per IP verbinden';
  @override
  String get preparingShare => 'Geteilte Inhalte werden vorbereitet';
  @override
  String get connecting => 'Verbindung wird hergestellt';
  @override
  String get scanning => 'Suche nach Geräten in der Nähe…';
  @override
  String get discoveryHint => 'Öffne Kaze auf beiden Geräten im selben Netzwerk.';
  @override
  String sendTo({required Object device}) => 'An ${device} senden';
  @override
  String get ipSuffix => 'Letztes Oktett';
  @override
  String get dropHere => 'Dateien oder Ordner hier ablegen';
  @override
  String get selectFiles => 'Dateien auswählen';
  @override
  String get receiveHere => 'Nächste Übertragung hier empfangen';
  @override
  String get currentBatch => 'Zuletzt empfangen';
  @override
  String get nextBatch => 'Ziel für die nächste Übertragung';
  @override
  String get restoreFolder => 'Standardordner verwenden';
  @override
  String get invalidFolder => 'Wähle für die nächste Übertragung einen einzelnen vorhandenen Ordner.';
  @override
  String get shareFailed => 'Einige geteilte Dateien konnten nicht geöffnet werden. Wähle sie in Kaze erneut aus.';
  @override
  String get pickerFailed => 'Die Dateiauswahl konnte nicht geöffnet werden. Teile die Dateien über den Dateimanager mit Kaze.';
  @override
  String get unreadableSelection => 'Einige ausgewählte Dateien konnten nicht gelesen werden. Wähle sie erneut aus.';
  @override
  String get cameraFailed => 'Es konnte kein Foto aufgenommen werden. Versuche es erneut oder wähle ein Foto aus den Alben.';
  @override
  String get transfers => 'Übertragungen';
  @override
  String get chooseContent => 'Was möchtest du senden?';
  @override
  String get transfer => 'Übertragung';
  @override
  String get attribution => 'Cedarflake pflegt Kaze als eigenständiges Projekt auf Basis von LocalSend.';
  @override
  String get title => 'Senden';
  @override
  late final _Translations$sendTab$selection$de selection = _Translations$sendTab$selection$de._(_root);
  @override
  late final _Translations$sendTab$picker$de picker = _Translations$sendTab$picker$de._(_root);
  @override
  String get shareIntentInfo => 'Du kannst Dateien auch über „Teilen“ auf deinem Mobilgerät auswählen.';
  @override
  String get nearbyDevices => 'Geräte in der Nähe';
  @override
  String get thisDevice => 'Dieses Gerät';
  @override
  String get scan => 'Geräte suchen';
  @override
  String get manualSending => 'Manuelles Senden';
  @override
  String get sendMode => 'Sendemodus';
  @override
  late final _Translations$sendTab$sendModes$de sendModes = _Translations$sendTab$sendModes$de._(_root);
  @override
  String get sendModeHelp => 'Erklärung';
  @override
  String get help => 'Prüfe, ob beide Geräte im selben Netzwerk sind.';
  @override
  String get placeItems => 'Zum Teilen hier ablegen.';
}

// Path: settingsTab
class _Translations$settingsTab$de extends Translations$settingsTab$en {
  _Translations$settingsTab$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Einstellungen';
  @override
  late final _Translations$settingsTab$general$de general = _Translations$settingsTab$general$de._(_root);
  @override
  late final _Translations$settingsTab$receive$de receive = _Translations$settingsTab$receive$de._(_root);
  @override
  late final _Translations$settingsTab$send$de send = _Translations$settingsTab$send$de._(_root);
  @override
  late final _Translations$settingsTab$network$de network = _Translations$settingsTab$network$de._(_root);
  @override
  late final _Translations$settingsTab$other$de other = _Translations$settingsTab$other$de._(_root);
  @override
  String get advancedSettings => 'Erweiterte Einstellungen';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$de extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fehlerbehebung';
  @override
  String get subTitle => 'Vergleiche diese Einstellungen auf beiden Geräten.';
  @override
  String get solution => 'Lösung:';
  @override
  String get fixButton => 'Eingehende Verbindungen zulassen';
  @override
  late final _Translations$troubleshootPage$firewall$de firewall = _Translations$troubleshootPage$firewall$de._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$de noDiscovery = _Translations$troubleshootPage$noDiscovery$de._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$de noConnection = _Translations$troubleshootPage$noConnection$de._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$de extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Netzwerkschnittstellen';
  @override
  String get info =>
      'Kaze nutzt standardmäßig alle verfügbaren Netzwerke. Wähle die Netzwerke aus, die du ausschließen möchtest, und starte den Empfang neu.';
  @override
  String get preview => 'Vorschau';
  @override
  String get whitelist => 'Zulassungsliste';
  @override
  String get blacklist => 'Sperrliste';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$de extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Teilweise abgeschlossen';
  @override
  String get timedOut => 'Zeitüberschreitung';
  @override
  String get declined => 'Abgelehnt';
  @override
  String get withdrawn => 'Zurückgezogen';
  @override
  String get canceled => 'Abgebrochen';
  @override
  String get failed => 'Fehlgeschlagen';
  @override
  String get clipboardFile => 'Datei aus der Zwischenablage';
  @override
  String get clipboardExpired => 'Datei aus der Zwischenablage abgelaufen';
  @override
  String get earlier => 'Ältere Einträge';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    n,
    one: '1 Element',
    other: '${n} Elemente',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    n,
    one: '1 Übertragung',
    other: '${n} Übertragungen',
  );
  @override
  String get title => 'Verlauf';
  @override
  String get openFolder => 'Ordner öffnen';
  @override
  String get deleteHistory => 'Verlauf löschen';
  @override
  String get empty => 'Noch keine Übertragungen';
  @override
  String get hint => 'Hier erscheinen gesendete und empfangene Dateien und Nachrichten.';
  @override
  String get disabledHint => 'Aktiviere „Im Verlauf speichern“ in den Einstellungen, um neue Übertragungen aufzuzeichnen.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$de entryActions = _Translations$receiveHistoryPage$entryActions$de._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$de extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apps (APK)';
  @override
  String get excludeSystemApps => 'System-Apps ausschließen';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Nicht startbare Apps ausschließen';
  @override
  String get filters => 'Apps filtern';
  @override
  String get noResults => 'Keine passenden Apps';
  @override
  String get loadFailed => 'Apps konnten nicht geladen werden';
  @override
  String apps({required Object n}) => '${n} Apps';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$de extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Zwischenablage synchronisieren';
  @override
  String get clipboardSyncHint =>
      'Ist die Funktion auf beiden Geräten aktiv, ersetzt das, was du über „Zwischenablage“ sendest, den Inhalt der anderen Zwischenablage. Kaze speichert Dateien 24 Stunden lang.';
  @override
  String get clipboardNotSaved => 'Die Einstellung konnte nicht gespeichert werden. Die Synchronisierung ist aus.';
  @override
  String get clipboardRevokePending => 'Die Synchronisierung ist vorerst aus. Speichere die Einstellung erneut, bevor du Kaze neu startest.';
  @override
  String get clipboardUnavailable => 'Eine verifizierte, verschlüsselte Verbindung ist erforderlich.';
  @override
  String get title => 'Gerätedetails';
  @override
  String get nickname => 'Spitzname';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Nur auf diesem Gerät sichtbar. Leer lassen, um den Gerätenamen zu verwenden.';
  @override
  String get favorite => 'Favorit';
  @override
  String get verify => 'Geräteidentität prüfen';
  @override
  String get verifyHint => 'Vergleiche die Symbole oder Fingerabdrücke auf beiden Geräten. Sie müssen übereinstimmen.';
  @override
  late final _Translations$deviceDetailsPage$info$de info = _Translations$deviceDetailsPage$info$de._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$de channels = _Translations$deviceDetailsPage$channels$de._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$de logs = _Translations$deviceDetailsPage$logs$de._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$de extends Translations$verifyPage$en {
  _Translations$verifyPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifizieren';
  @override
  String get icons => 'Symbole';
  @override
  String get text => 'Text';
  @override
  String get question => 'Stimmt die Anzeige auf beiden Geräten überein?';
}

// Path: receivePage
class _Translations$receivePage$de extends Translations$receivePage$en {
  _Translations$receivePage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Der Empfang konnte nicht bestätigt werden. Starte den Dateiempfang neu und bitte den Absender um einen neuen Versuch.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    n,
    one: 'möchte dir eine Datei senden',
    other: 'möchte dir ${n} Dateien senden',
  );
  @override
  String get subTitleMessage => 'hat dir eine Nachricht gesendet:';
  @override
  String get subTitleLink => 'hat dir einen Link gesendet:';
  @override
  String get canceled => 'Der Absender hat die Anfrage zurückgezogen.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$de extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Nicht empfangen';
  @override
  String selected({required Object selected, required Object total}) => '${selected} von ${total} ausgewählt';
  @override
  String get title => 'Empfangsoptionen';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'App-Ordner';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automatisch deaktiviert, weil die Auswahl Ordner enthält.';
}

// Path: sendPage
class _Translations$sendPage$de extends Translations$sendPage$en {
  _Translations$sendPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Berechne Prüfsumme (${curr} / ${n})';
  @override
  String get waiting => 'Warten auf den Empfänger';
  @override
  String get rejected => 'Der Empfänger hat die Anfrage abgelehnt.';
  @override
  String get tooManyAttempts => 'Zu viele PIN-Versuche';
  @override
  String get busy => 'Der Empfänger ist mit einer anderen Anfrage beschäftigt.';
}

// Path: progressPage
class _Translations$progressPage$de extends Translations$progressPage$en {
  _Translations$progressPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Dateien empfangen';
  @override
  String get sent => 'Dateien gesendet';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    n,
    one: '1 Datei',
    other: '${n} Dateien',
  );
  @override
  String get retry => 'Erneut versuchen';
  @override
  String get titleSending => 'Sende Dateien';
  @override
  String get titleReceiving => 'Empfange Dateien';
  @override
  String get savedToGallery => 'In „Fotos“ gespeichert';
  @override
  late final _Translations$progressPage$total$de total = _Translations$progressPage$total$de._(_root);
  @override
  late final _Translations$progressPage$remainingTime$de remainingTime = _Translations$progressPage$remainingTime$de._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$de extends Translations$webSharePage$en {
  _Translations$webSharePage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Per Link teilen';
  @override
  String get loading => 'Downloadlink wird vorbereitet';
  @override
  String get stopping => 'Linkfreigabe wird beendet';
  @override
  String get error => 'Downloadlink konnte nicht erstellt werden';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    n,
    one: 'Öffne diesen Link im Browser',
    other: 'Öffne einen dieser Links im Browser',
  );
  @override
  String get requests => 'Anfragen';
  @override
  String get noRequests => 'Bisher keine Anfragen erhalten.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Anfragen automatisch akzeptieren';
  @override
  String get requirePin => 'PIN anfordern';
  @override
  String pinHint({required Object pin}) => 'PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze verwendet ein selbstsigniertes Zertifikat. Dein Browser bittet dich eventuell um eine Bestätigung.';
  @override
  String pendingRequests({required Object n}) => 'Offene Anfragen: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$de extends Translations$webReceivePage$en {
  _Translations$webReceivePage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Per Link empfangen';
}

// Path: aboutPage
class _Translations$aboutPage$de extends Translations$aboutPage$en {
  _Translations$aboutPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Über Kaze';
  @override
  List<String> get description => [
    'Mit Kaze sendest du Dateien, Ordner und Text zwischen Geräten im selben lokalen Netzwerk. Du brauchst weder ein Konto noch eine Internetverbindung.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Mitwirkende';
  @override
  String get packagers => 'Paketierende';
  @override
  String get translators => 'Übersetzende';
  @override
  String get licenses => 'Open-Source-Lizenzen';
  @override
  String get diagnostics => 'Diagnose';
  @override
  String get project => 'Kaze auf GitHub';
  @override
  String get credits => 'Mitwirkende von LocalSend';
}

// Path: donationPage
class _Translations$donationPage$de extends Translations$donationPage$en {
  _Translations$donationPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Spenden';
  @override
  String get info =>
      'LocalSend ist kostenlos, quelloffen und frei von Werbung. Wenn dir diese App gefällt, kannst du die Entwicklung mit einer Spende unterstützen.';
  @override
  String donate({required Object amount}) => 'Spende ${amount}';
  @override
  String get thanks => 'Vielen Dank für deine Unterstützung!';
  @override
  String get restore => 'Käufe wiederherstellen';
}

// Path: diagnostics
class _Translations$diagnostics$de extends Translations$diagnostics$en {
  _Translations$diagnostics$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Debugmodus';
  @override
  String get portableMode => 'Portabler Modus';
  @override
  String get executable => 'Pfad zur Programmdatei';
  @override
  String get workingDirectory => 'Arbeitsverzeichnis';
  @override
  String get settingsPath => 'Einstellungsdatei';
  @override
  String get arguments => 'Startparameter';
  @override
  String get discovery => 'Gerätesuche';
  @override
  String get httpLogs => 'HTTP-Protokolle';
  @override
  String get copyLogs => 'Alle Protokolle kopieren';
  @override
  String get clearLogs => 'Protokolle löschen';
  @override
  String get clearSettings => 'Einstellungen löschen';
  @override
  String get clearWarning => 'Deine Einstellungen, Favoriten, der Verlauf und die Geräteidentität werden gelöscht. Starte Kaze anschließend neu.';
  @override
  String get resetIdentity => 'Geräteidentität zurücksetzen';
  @override
  String get resetWarning => 'Kaze erstellt eine neue Identität für dieses Gerät. Andere Geräte müssen sie erneut bestätigen.';
  @override
  String get fingerprint => 'Fingerabdruck des Zertifikats (SHA-256)';
  @override
  String get certificate => 'Zertifikat';
  @override
  String get publicKey => 'Öffentlicher Schlüssel';
}

// Path: changelogPage
class _Translations$changelogPage$de extends Translations$changelogPage$en {
  _Translations$changelogPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Das Änderungsprotokoll konnte nicht geladen werden.';
  @override
  String get translation => 'Übersetzung';
  @override
  String get mobile => 'Mobilgeräte';
  @override
  String get desktop => 'Desktop';
  @override
  String get breaking => 'Inkompatible Änderung';
  @override
  String get other => 'Weitere Änderungen';
  @override
  String get fixes => 'Fehlerbehebungen';
  @override
  String get performance => 'Leistung';
  @override
  String get security => 'Sicherheit';
  @override
  String get features => 'Neue Funktionen';
  @override
  String get title => 'Änderungsprotokoll';
  @override
  String get preview => 'Kaze-Vorschau';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Wähle im Datei-Explorer einen Zielordner für die nächste Übertragung.',
      'Teile Dateien aus einer Android-App oder wähle Inhalte in Kaze aus und sende sie an mehrere Geräte.',
      'Kaze behält das ursprüngliche Änderungsdatum bei, wenn Quelle und Ziel dies unterstützen.',
    ],
    '0.1.0-beta.1': [
      'Favoriten bleiben auch offline sichtbar. Dateien werden nur an ausgewählte Geräte gesendet, die online sind.',
      'Wähle beim Verbinden über eine IP-Adresse den Stern aus, um das Gerät zu prüfen und als Favorit zu speichern.',
      'Tippe auf dem Smartphone oder Tablet auf den Pfeil neben dem Empfänger, um das Ziel zu wechseln. Die Dateien bleiben ausgewählt.',
      'Kann Kaze einige geteilte Dateien nicht öffnen, erhältst du einen Hinweis. Die übrigen Dateien kannst du weiterhin senden.',
    ],
    '0.1.0-alpha.8': [
      'Tippe auf dem Smartphone oben auf das Gerätesymbol, um Netzwerkdetails anzuzeigen oder den Empfang ein- und auszuschalten.',
      'Öffne auf beiden Geräten die Details des jeweils anderen Geräts und aktiviere „Zwischenablage synchronisieren“. Sende Text oder unterstützte Dateien über „Zwischenablage“ und füge sie auf dem anderen Gerät ein. Kopieren allein sendet nichts.',
      'Unter Windows kannst du den für die nächste Übertragung gewählten Ordner im Empfangsmenü prüfen oder die Auswahl aufheben. Der Standardordner bleibt unverändert.',
      'Öffne eine Übertragung im Verlauf, um zu sehen, welche Dateien angekommen sind. Das geht auch bei abgebrochenen oder unvollständigen Übertragungen.',
      'Wenn eine Übertragung fehlschlägt, erklärt Kaze jetzt, was passiert ist und wie du fortfahren kannst.',
      'Mit der separat erhältlichen Kaze-CLI für Windows, macOS und Linux sendest du Dateien, Ordner und Text im Terminal.',
    ],
    '0.1.0-alpha.7': [
      'Auf Tablets mit einer Spalte wählst du Dateien und Medien oberhalb der Geräteliste aus. Geräte in der Nähe erscheinen darunter, sobald sie erreichbar sind.',
      'Tippe in der zweispaltigen Ansicht auf eine Gerätezeile, um das Gerät auszuwählen. Über den Stern verwaltest du Favoriten, über die Infotaste siehst du Details.',
      'Tippe auf Tablets mit zwei Spalten ohne vorherige Geräteauswahl auf „Senden“. Wähle ein oder mehrere Geräte oder schließe die Empfängerauswahl, um deinen Entwurf zu behalten.',
      'Beim Drehen des Tablets bleiben Dateien und Empfänger ausgewählt, auch wenn die Favoriten geöffnet sind.',
    ],
    '0.1.0-alpha.6': [
      'Klicke am Computer auf „Senden“, um ein oder mehrere Geräte auszuwählen. Sind bereits Geräte ausgewählt, beginnt die Übertragung sofort. Kaze merkt sich die Auswahl für die nächste Übertragung.',
      'Klicke am Computer auf eine Gerätezeile, um das Gerät auszuwählen. Mit der Stern- und der Infotaste kannst du Favoriten verwalten oder Details ansehen, ohne die Auswahl zu ändern.',
      'Gerätedetails, Verlauf und Einstellungen verwenden dieselben Seitenübergänge und berücksichtigen die Systemeinstellung für reduzierte Bewegung.',
      'Verfolge den Fortschritt jeder Datei. Beim Schließen der Ergebnisse bleibt die noch nicht gesendete Auswahl erhalten.',
      'Öffne eine Übertragung im Verlauf, um die zugehörigen Dateien zu sehen. Ältere Einträge ohne gemeinsame Übertragungsnummer werden einzeln angezeigt.',
      'Unter Android kannst du empfangene Dateien im Systemordner „Downloads“ speichern. Aus der Galerie geteilte Fotos behalten nach Möglichkeit ihr ursprüngliches Änderungsdatum.',
      'Über einen Freigabelink kannst du einzelne Dateien oder die gesamte Auswahl als ZIP-Archiv herunterladen.',
      'Lade die zu deinem Android-Gerät passende APK herunter, um beim Aktualisieren Datenvolumen zu sparen.',
    ],
    '0.1.0-alpha.5': [
      'Das neue Streifenhörnchen-Symbol ist auf dem Computer und dem Smartphone zu sehen.',
      'Probiere die neuen Kastanientöne im hellen oder dunklen Design aus. Wähle unter „Einstellungen → Farbe“ die Option „Kaze“, um von Systemfarben oder eigenen Farben zu wechseln.',
      'Unter Android erscheint das Streifenhörnchen auch auf themenbezogenen Symbolen, in den Schnelleinstellungen und in Übertragungsbenachrichtigungen.',
      'Unter macOS verschwindet das letzte Ergebnis vom Dock-Symbol, wenn du es schließt oder eine neue Übertragung startest.',
    ],
    '0.1.0-alpha.4': [
      'Im Querformat zeigt dein Smartphone Dateien und nahe Geräte nebeneinander an. Die Sendetaste bleibt beim Scrollen erreichbar.',
      'Drehe das Tablet oder ändere die Größe der geteilten Ansicht, ohne die Auswahl von Dateien und Geräten zu verlieren. Breite Fenster zeigen zwei Spalten.',
      'Beim Teilen von Fotos unter Android kannst du weiterblättern, während kleine Vorschaubilder im Hintergrund geladen werden.',
      'Beim Schließen der Freigabeansicht blitzt kein anderes Gerät und keine leere Kaze-Ansicht mehr auf.',
      'Beim Prüfen eingehender Dateien bleiben lange Dateinamen in einer Zeile.',
    ],
    '0.1.0-alpha.3': [
      'Verfolge den Fortschritt in der Übertragungsansicht und öffne den Zielordner über die Gerätezeile.',
      'Prüfe eingehende Dateien, Nachrichten und Links direkt in der Übertragungsansicht. Danach kehrst du zu deiner bisherigen Auswahl zurück.',
      'Beim Teilen aus einer anderen Android-App bleibt diese hinter dem Kaze-Fenster sichtbar.',
      'Im Datei-Explorer findest du Kaze unter „Senden an“.',
    ],
    '0.1.0-alpha.2': [
      'Beim Vergrößern, Verkleinern, Maximieren und Wiederherstellen des Fensters bleiben Geräte und ausgewählte Dateien nebeneinander sichtbar.',
      'Aktiviere in den Einstellungen „Fenstergröße und -position merken“, damit Kaze wieder in der letzten normalen Fenstergröße startet.',
    ],
    '0.1.0-alpha.1': [
      'Sende Dateien vom Computer oder wähle einen Zielordner für die nächste eingehende Übertragung.',
      'Teile Inhalte aus einer App auf deinem Smartphone, prüfe die Auswahl und wähle ein oder mehrere Geräte.',
      'Das ursprüngliche Änderungsdatum bleibt erhalten, wenn Quelle und Ziel dies unterstützen.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$de extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Neu in ${version}';
  @override
  late final _Translations$whatsNewPage$changes$de changes = _Translations$whatsNewPage$changes$de._(_root);
}

// Path: dialogs
class _Translations$dialogs$de extends Translations$dialogs$en {
  _Translations$dialogs$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$de addFile = _Translations$dialogs$addFile$de._(_root);
  @override
  late final _Translations$dialogs$openFile$de openFile = _Translations$dialogs$openFile$de._(_root);
  @override
  late final _Translations$dialogs$addressInput$de addressInput = _Translations$dialogs$addressInput$de._(_root);
  @override
  late final _Translations$dialogs$cancelSession$de cancelSession = _Translations$dialogs$cancelSession$de._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$de cannotOpenFile = _Translations$dialogs$cannotOpenFile$de._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$de encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$de._(_root);
  @override
  late final _Translations$dialogs$errorDialog$de errorDialog = _Translations$dialogs$errorDialog$de._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$de favoriteDialog = _Translations$dialogs$favoriteDialog$de._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$de favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$de._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$de favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$de._(_root);
  @override
  late final _Translations$dialogs$fileInfo$de fileInfo = _Translations$dialogs$fileInfo$de._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$de fileNameInput = _Translations$dialogs$fileNameInput$de._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$de historyClearDialog = _Translations$dialogs$historyClearDialog$de._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$de localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$de._(_root);
  @override
  late final _Translations$dialogs$messageInput$de messageInput = _Translations$dialogs$messageInput$de._(_root);
  @override
  late final _Translations$dialogs$noFiles$de noFiles = _Translations$dialogs$noFiles$de._(_root);
  @override
  late final _Translations$dialogs$noPermission$de noPermission = _Translations$dialogs$noPermission$de._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$de notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$de._(_root);
  @override
  late final _Translations$dialogs$qr$de qr = _Translations$dialogs$qr$de._(_root);
  @override
  late final _Translations$dialogs$quickActions$de quickActions = _Translations$dialogs$quickActions$de._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$de quickSaveNotice = _Translations$dialogs$quickSaveNotice$de._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$de quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$de._(_root);
  @override
  late final _Translations$dialogs$pin$de pin = _Translations$dialogs$pin$de._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$de sendModeHelp = _Translations$dialogs$sendModeHelp$de._(_root);
  @override
  late final _Translations$dialogs$zoom$de zoom = _Translations$dialogs$zoom$de._(_root);
}

// Path: sanitization
class _Translations$sanitization$de extends Translations$sanitization$en {
  _Translations$sanitization$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Dateiname darf nicht leer sein';
  @override
  String get invalid => 'Dateiname enthält ungültige Zeichen';
}

// Path: tray
class _Translations$tray$de extends Translations$tray$en {
  _Translations$tray$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze beenden';
  @override
  String get closeWindows => 'Beenden';
}

// Path: web
class _Translations$web$de extends Translations$web$en {
  _Translations$web$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN eingeben';
  @override
  String get invalidPin => 'Ungültige PIN';
  @override
  String get tooManyAttempts => 'Zu viele Versuche';
  @override
  String get rejected => 'Abgelehnt';
  @override
  String get files => 'Dateien';
  @override
  String get fileName => 'Dateiname';
  @override
  String get size => 'Größe';
}

// Path: assetPicker
class _Translations$assetPicker$de extends Translations$assetPicker$en {
  _Translations$assetPicker$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Bestätigen';
  @override
  String get cancel => 'Abbrechen';
  @override
  String get edit => 'Bearbeiten';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Laden fehlgeschlagen';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Vorschau';
  @override
  String get select => 'Auswählen';
  @override
  String get emptyList => 'Leere Liste';
  @override
  String get unSupportedAssetType => 'Dateityp nicht unterstützt.';
  @override
  String get unableToAccessAll => 'Kein Zugriff auf alle Dateien dieses Geräts';
  @override
  String get viewingLimitedAssetsTip => 'Nur Dateien und Alben anzeigen, auf die die App zugreifen kann.';
  @override
  String get changeAccessibleLimitedAssets => 'Tippen, um die zugänglichen Dateien zu ändern';
  @override
  String get accessAllTip =>
      'Die App kann nur auf einen Teil der Dateien zugreifen. Erlaube ihr in den Systemeinstellungen den Zugriff auf alle Medien des Geräts.';
  @override
  String get goToSystemSettings => 'Systemeinstellungen öffnen';
  @override
  String get accessLimitedAssets => 'Mit eingeschränktem Zugriff fortfahren';
  @override
  String get accessiblePathName => 'Zugängliche Dateien';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Bild';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Andere Medien';
  @override
  String get sActionPlayHint => 'Abspielen';
  @override
  String get sActionPreviewHint => 'Vorschau';
  @override
  String get sActionSelectHint => 'Auswählen';
  @override
  String get sActionSwitchPathLabel => 'Ordner wechseln';
  @override
  String get sActionUseCameraHint => 'Kamera verwenden';
  @override
  String get sNameDurationLabel => 'Dauer';
  @override
  String get sUnitAssetCountLabel => 'Anzahl';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$de extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Gerätename:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$de extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Jedes Mal fragen';
  @override
  String get favorites => 'Nur Favoriten';
  @override
  String get on => 'Alle Geräte';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$de extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Inhalt auswählen';
  @override
  String get contentHint => 'Dateien, Ordner, Fotos oder Text';
  @override
  String get receiverOff => 'Empfang deaktiviert';
  @override
  String get stoppingReceiver => 'Empfang wird beendet';
  @override
  String get receiverInUse => 'Du kannst den Empfang ändern, sobald alle Übertragungen und Freigaben beendet sind.';
  @override
  String get receiverChanged => 'Der Empfangsstatus hat sich geändert. Prüfe ihn und versuche es erneut.';
  @override
  String get receiverStopFailed => 'Es ist unklar, ob der Empfang beendet wurde.';
  @override
  String selected({required Object n}) => '${n} ausgewählt';
  @override
  String get clear => 'Leeren';
  @override
  String get cleared => 'Auswahl geleert';
  @override
  String get undo => 'Rückgängig';
  @override
  String get newDevice => 'Gerät hinzufügen';
  @override
  String get to => 'Senden an';
  @override
  String several({required Object n}) => 'An ${n} Geräte senden';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Dateien durchsuchen';
  @override
  String get browseHint => 'Mehrere Dateien im Dateidialog auswählen';
  @override
  String get folder => 'Ordner auswählen';
  @override
  String get folderHint => 'Dateien in Unterordnern einschließen';
  @override
  String get emptyFolder => 'Dieser Ordner enthält keine Dateien zum Senden.';
  @override
  String get receive => 'Dateien empfangen?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$de extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Sendebereit';
  @override
  String get empty => 'Noch nichts ausgewählt';
  @override
  String pasteHint({required Object shortcut}) => 'Mit ${shortcut} Dateien, Bilder oder Text einfügen';
  @override
  String get remove => 'Aus Auswahl entfernen';
  @override
  String get clear => 'Auswahl leeren';
  @override
  String get title => 'Auswahl';
  @override
  String files({required Object files}) => '${files} ausgewählt';
  @override
  String size({required Object size}) => 'Größe: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$de extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Alben';
  @override
  String get images => 'Bilder';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Videos';
  @override
  String get otherFiles => 'Andere Dateien';
  @override
  String get file => 'Datei';
  @override
  String get folder => 'Ordner';
  @override
  String get media => 'Medien';
  @override
  String get text => 'Text';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Zwischenablage';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$de extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Einzelner Empfänger';
  @override
  String get multiple => 'Mehrere Empfänger';
  @override
  String get link => 'Per Link teilen';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$de extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Allgemein';
  @override
  String get brightness => 'Design';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$de brightnessOptions = _Translations$settingsTab$general$brightnessOptions$de._(
    _root,
  );
  @override
  String get color => 'Farbe';
  @override
  late final _Translations$settingsTab$general$colorOptions$de colorOptions = _Translations$settingsTab$general$colorOptions$de._(_root);
  @override
  String get language => 'Sprache';
  @override
  late final _Translations$settingsTab$general$languageOptions$de languageOptions = _Translations$settingsTab$general$languageOptions$de._(_root);
  @override
  String get saveWindowPlacement => 'Fensterposition beim Beenden speichern';
  @override
  String get saveWindowPlacementWindows => 'Fenstergröße und -position merken';
  @override
  String get alwaysOnTop => 'Immer im Vordergrund';
  @override
  String get alwaysOnTopUnavailable => 'Unter Wayland nicht unterstützt';
  @override
  String get minimizeToTray => 'Beim Schließen in den Infobereich oder die Menüleiste minimieren';
  @override
  String get launchAtStartup => 'Nach der Anmeldung automatisch starten';
  @override
  String get launchMinimized => 'Beim Autostart Fenster ausblenden';
  @override
  String get showInContextMenu => 'Kaze im Kontextmenü des Explorers anzeigen';
  @override
  String get contextMenuHint =>
      'Klicke mit der rechten Maustaste auf Dateien und wähle „Senden an → Kaze“. Um Dateien in einem Ordner zu empfangen, klicke dort mit der rechten Maustaste auf eine freie Stelle.';
  @override
  String get softwareRendering => 'Software-Rendering';
  @override
  String get softwareRenderingDescription =>
      'Nutze dies, wenn das Fenster leer bleibt, Grafikfehler zeigt oder sich beim Start schließt. Wird nach einem Neustart wirksam.';
  @override
  String get animations => 'Animationen';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$de extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Empfangen';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Automatisch abschließen';
  @override
  String get destination => 'Zielordner';
  @override
  String get downloads => 'Downloads';
  @override
  String get saveToGallery => 'Medien in die Galerie speichern';
  @override
  String get saveToHistory => 'Im Verlauf speichern';
  @override
  String get verifyChecksums => 'Prüfsummen beim Empfangen überprüfen';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$de extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Senden';
  @override
  String get shareViaLinkAutoAccept => 'Anfragen bei „Per Link teilen“ automatisch annehmen';
  @override
  String get createChecksums => 'Prüfsummen beim Senden erstellen';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$de extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Netzwerk';
  @override
  String get needRestart => 'Starte den Empfang neu, um die Änderungen zu übernehmen.';
  @override
  String get server => 'Dateiempfang';
  @override
  String get alias => 'Gerätename';
  @override
  String get deviceType => 'Gerätetyp';
  @override
  late final _Translations$settingsTab$network$deviceTypes$de deviceTypes = _Translations$settingsTab$network$deviceTypes$de._(_root);
  @override
  String get deviceModel => 'Gerätemodell';
  @override
  String get port => 'Port';
  @override
  String get network => 'Netzwerk';
  @override
  late final _Translations$settingsTab$network$networkOptions$de networkOptions = _Translations$settingsTab$network$networkOptions$de._(_root);
  @override
  String get discoveryTimeout => 'Zeitlimit für Gerätesuche (ms)';
  @override
  String get invalidTimeout => 'Gib eine positive ganze Zahl in Millisekunden ein.';
  @override
  String get useSystemName => 'Systemnamen verwenden';
  @override
  String get generateRandomAlias => 'Gerätenamen generieren';
  @override
  String portWarning({required Object defaultPort}) =>
      'Bei einem anderen Port finden andere Geräte dieses Gerät eventuell nicht. Standardport: ${defaultPort}';
  @override
  String get encryption => 'Verschlüsselung';
  @override
  String get multicastGroup => 'Multicast-Adresse';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Bei einer anderen Multicast-Adresse finden andere Geräte dieses Gerät eventuell nicht. Standardadresse: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$de extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Weitere';
  @override
  String get support => 'LocalSend unterstützen';
  @override
  String get donate => 'Spenden';
  @override
  String get privacyPolicy => 'Datenschutzerklärung';
  @override
  String get termsOfUse => 'Nutzungsbedingungen';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$de extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Die Aktion konnte nicht abgeschlossen werden. Prüfe deine Berechtigungen oder die Firewall-Einstellungen.';
  @override
  String confirm({required Object port}) =>
      'Diese Regeln lassen eingehende TCP- und UDP-Verbindungen auf Port ${port} für alle Netzwerkprofile zu. Windows fragt nach Administratorrechten.';
  @override
  String get preview => 'Firewall-Befehle prüfen';
  @override
  String get symptom => 'Senden funktioniert, Empfangen nicht';
  @override
  String solution({required Object port}) => 'Prüfe, ob die Firewall eingehende TCP- und UDP-Verbindungen für Kaze auf Port ${port} zulässt.';
  @override
  String get openFirewall => 'Firewall-Einstellungen öffnen';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$de extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Gerät wird nicht gefunden';
  @override
  String get solution =>
      'Verbinde beide Geräte mit demselben lokalen Netzwerk. Vergleiche Port, Multicast-Adresse und Verschlüsselung. Du kannst dich auch über die IP-Adresse in der Geräteliste verbinden.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$de extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Keine Verbindung in beide Richtungen';
  @override
  String get solution =>
      'Prüfe, ob der Empfang auf beiden Geräten aktiviert ist. Manche Gastnetzwerke isolieren Geräte. Verwende ein Netzwerk, in dem die Geräte miteinander kommunizieren können.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$de extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Datei öffnen';
  @override
  String get showInFolder => 'Im Ordner anzeigen';
  @override
  String get info => 'Information';
  @override
  String get deleteFromHistory => 'Aus dem Verlauf löschen';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$de extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Name';
  @override
  String get version => 'Version';
  @override
  String protocol({required Object version}) => 'Protokoll v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$de extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verbindungsdetails';
  @override
  String get copy => 'Adresse und Port kopieren';
  @override
  String get encrypted => 'Verschlüsselte Verbindung';
  @override
  String get unencrypted => 'Unverschlüsselte Verbindung';
  @override
  String get mixed => 'Einige Adressen sind unverschlüsselt';
  @override
  String get unavailable => 'Keine lokale Adresse verfügbar';
  @override
  String get you => 'Du';
  @override
  String get outgoing => 'Von diesem Gerät';
  @override
  String get incoming => 'Vom anderen Gerät';
  @override
  String get unreachable => 'Keine der Adressen ist erreichbar';
  @override
  String get works => 'Funktioniert';
  @override
  String get notTested => 'Nicht getestet';
  @override
  String get failed => 'Fehlgeschlagen';
  @override
  String get notSeen => 'Nicht empfangen';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$de extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verbindungsverlauf';
  @override
  String get empty => 'Noch keine Verbindungen aufgezeichnet.';
  @override
  String get refresh => 'Verlauf aktualisieren';
  @override
  String get copy => 'Verbindungsverlauf kopieren';
  @override
  String outbound({required Object protocol, required Object host}) => 'Verbindung über ${protocol} (${host}) hergestellt';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Verbindung über ${protocol} (${host}) fehlgeschlagen: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Eingehende Verbindung über ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Multicast-Ankündigung empfangen (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$de extends Translations$progressPage$total$en {
  _Translations$progressPage$total$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$de title = _Translations$progressPage$total$title$de._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Dateien: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Größe: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Geschwindigkeit: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$de extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    m,
    other: '${m} Min.',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
    h,
    other: '${h} Std.',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$de extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$de v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$de._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$de extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zur Auswahl hinzufügen';
  @override
  String get content => 'Was möchtest du hinzufügen?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$de extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Datei öffnen';
  @override
  String get content => 'Möchtest du die empfangene Datei öffnen?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$de extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mit Gerät verbinden';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP-Adresse';
  @override
  String get recentlyUsed => 'Zuletzt verwendet: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$de extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Übertragung abbrechen?';
  @override
  String get content => 'Noch nicht vollständig übertragene Dateien müssen erneut gesendet werden.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$de extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Datei kann nicht geöffnet werden';
  @override
  String content({required Object file}) => 'Prüfe, ob „${file}“ verschoben, umbenannt oder gelöscht wurde.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$de extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verschlüsselung deaktiviert';
  @override
  String get content => 'Bei deaktivierter Verschlüsselung werden Daten über unverschlüsseltes HTTP übertragen.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$de extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$de extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoriten';
  @override
  String get noFavorites => 'Noch keine Geräte in den Favoriten.';
  @override
  String get addFavorite => 'Hinzufügen';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$de extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aus Favoriten entfernen';
  @override
  String content({required Object name}) => '„${name}“ aus den Favoriten entfernen?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$de extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Dieses Gerät ist bereits als Favorit gespeichert. Wähle „Speichern“, um seine Daten zu aktualisieren.';
  @override
  String get titleAdd => 'Zu Favoriten hinzufügen';
  @override
  String get titleEdit => 'Favorit bearbeiten';
  @override
  String get name => 'Gerätename';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'IP-Adresse';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Gib eine ganze Zahl zwischen 1 und 65535 ein.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$de extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dateiinformationen';
  @override
  String get fileName => 'Dateiname:';
  @override
  String get path => 'Pfad:';
  @override
  String get size => 'Größe:';
  @override
  String get sender => 'Absender:';
  @override
  String get time => 'Zeit:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$de extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Datei umbenennen';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$de extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verlauf löschen';
  @override
  String get content => 'Den gesamten Verlauf löschen?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$de extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Die Einstellungen konnten nicht geöffnet werden. Prüfe die Berechtigungen von Kaze manuell.';
  @override
  String get title => 'Zugriff auf das lokale Netzwerk erlauben';
  @override
  String get description =>
      'Erlaube Kaze in den Systemeinstellungen den Zugriff auf das lokale Netzwerk, um Geräte in der Nähe zu finden und Dateien zu übertragen.';
  @override
  String get gotoSettings => 'Einstellungen öffnen';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$de extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nachricht eingeben';
  @override
  String get multiline => 'Mehrzeilig';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$de extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Keine Datei ausgewählt';
  @override
  String get content => 'Bitte wähle mindestens eine Datei aus.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$de extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Keine Berechtigung';
  @override
  String get content => 'Zugriff verweigert. Prüfe die Berechtigungen von Kaze in den Einstellungen.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$de extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nicht verfügbar';
  @override
  String get content => 'Diese Funktion ist nur verfügbar auf:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$de extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-Code';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$de extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mehrere Dateien umbenennen';
  @override
  String get counter => 'Nummern';
  @override
  String get prefix => 'Namenspräfix';
  @override
  String get padZero => 'Führende Nullen hinzufügen';
  @override
  String get sortBeforeCount => 'Zuerst nach Namen sortieren';
  @override
  String get random => 'Zufällig';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$de extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Alle in diesem Netzwerk können dir ohne Rückfrage Dateien senden.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$de extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze nimmt Dateien von Geräten in deinen Favoriten automatisch an.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$de extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Wer den Downloadlink öffnet, muss diese PIN eingeben.';
  @override
  String get receiveHint => 'Zum Senden an dieses Gerät ist diese PIN erforderlich.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Falsche PIN. Versuche es erneut.';
  @override
  String get setTitle => 'PIN festlegen';
  @override
  String get title => 'PIN eingeben';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$de extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sendemodi';
  @override
  String get single => 'An ein Gerät senden und die Auswahl nach der Übertragung leeren.';
  @override
  String get multiple => 'Auswahl behalten, um sie an weitere Geräte zu senden.';
  @override
  String get link => 'Teile einen Link, damit andere im selben Netzwerk die ausgewählten Dateien im Browser herunterladen können.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$de extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Link vergrößern';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$de extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get dark => 'Dunkel';
  @override
  String get light => 'Hell';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$de extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Benutzerdefiniert';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$de extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get search => 'Sprachen suchen';
  @override
  String get noResults => 'Keine passenden Sprachen';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$de extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobilgerät';
  @override
  String get desktop => 'Computer';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Befehlszeile';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$de extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Alle';
  @override
  String get filtered => 'Gefiltert';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$de extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Gesamtfortschritt (${time})';
  @override
  String get finishedError => 'Abgeschlossen mit Fehler';
  @override
  String get canceledSender => 'Abgebrochen durch Absender';
  @override
  String get canceledReceiver => 'Abgebrochen durch Empfänger';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$de extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$de._(TranslationsDe root) : this._root = root, super.internal(root);

  final TranslationsDe _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Die Verschlüsselung bremst die Übertragung nicht mehr aus. Sie wurde auf diesem Gerät wieder aktiviert, falls du sie zuvor deaktiviert hattest.',
    'Anfragen von Favoriten werden jetzt automatisch akzeptiert. Diese Option ist standardmäßig aktiviert und kann in den Einstellungen deaktiviert werden.',
    'Unter Android laufen Übertragungen weiter, während die App im Hintergrund ist oder der Bildschirm aus ist. Unter iOS muss die App weiterhin im Vordergrund bleiben.',
  ];
}
