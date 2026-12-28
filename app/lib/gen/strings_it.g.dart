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
class TranslationsIt extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsIt({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.it,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <it>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsIt _root = this; // ignore: unused_field

  @override
  TranslationsIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIt(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$it safety = _Translations$safety$it._(_root);
  @override
  late final _Translations$failures$it failures = _Translations$failures$it._(_root);
  @override
  late final _Translations$general$it general = _Translations$general$it._(_root);
  @override
  late final _Translations$receiveTab$it receiveTab = _Translations$receiveTab$it._(_root);
  @override
  late final _Translations$favoriteDevices$it favoriteDevices = _Translations$favoriteDevices$it._(_root);
  @override
  late final _Translations$sendTab$it sendTab = _Translations$sendTab$it._(_root);
  @override
  late final _Translations$settingsTab$it settingsTab = _Translations$settingsTab$it._(_root);
  @override
  late final _Translations$troubleshootPage$it troubleshootPage = _Translations$troubleshootPage$it._(_root);
  @override
  late final _Translations$networkInterfacesPage$it networkInterfacesPage = _Translations$networkInterfacesPage$it._(_root);
  @override
  late final _Translations$receiveHistoryPage$it receiveHistoryPage = _Translations$receiveHistoryPage$it._(_root);
  @override
  late final _Translations$apkPickerPage$it apkPickerPage = _Translations$apkPickerPage$it._(_root);
  @override
  late final _Translations$deviceDetailsPage$it deviceDetailsPage = _Translations$deviceDetailsPage$it._(_root);
  @override
  late final _Translations$verifyPage$it verifyPage = _Translations$verifyPage$it._(_root);
  @override
  late final _Translations$receivePage$it receivePage = _Translations$receivePage$it._(_root);
  @override
  late final _Translations$receiveOptionsPage$it receiveOptionsPage = _Translations$receiveOptionsPage$it._(_root);
  @override
  late final _Translations$sendPage$it sendPage = _Translations$sendPage$it._(_root);
  @override
  late final _Translations$progressPage$it progressPage = _Translations$progressPage$it._(_root);
  @override
  late final _Translations$webSharePage$it webSharePage = _Translations$webSharePage$it._(_root);
  @override
  late final _Translations$webReceivePage$it webReceivePage = _Translations$webReceivePage$it._(_root);
  @override
  late final _Translations$aboutPage$it aboutPage = _Translations$aboutPage$it._(_root);
  @override
  late final _Translations$donationPage$it donationPage = _Translations$donationPage$it._(_root);
  @override
  late final _Translations$diagnostics$it diagnostics = _Translations$diagnostics$it._(_root);
  @override
  late final _Translations$changelogPage$it changelogPage = _Translations$changelogPage$it._(_root);
  @override
  late final _Translations$whatsNewPage$it whatsNewPage = _Translations$whatsNewPage$it._(_root);
  @override
  late final _Translations$dialogs$it dialogs = _Translations$dialogs$it._(_root);
  @override
  late final _Translations$sanitization$it sanitization = _Translations$sanitization$it._(_root);
  @override
  late final _Translations$tray$it tray = _Translations$tray$it._(_root);
  @override
  late final _Translations$web$it web = _Translations$web$it._(_root);
  @override
  late final _Translations$assetPicker$it assetPicker = _Translations$assetPicker$it._(_root);
}

// Path: safety
class _Translations$safety$it extends Translations$safety$en {
  _Translations$safety$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispositivo non verificato';
  @override
  String get review => 'Controlla la provenienza prima di accettare';
  @override
  String get manual => 'Apri dal gestore file';
  @override
  String get manualHint => 'Kaze ha salvato il file senza aprirlo. Controlla il nome e la provenienza prima di aprirlo.';
}

// Path: failures
class _Translations$failures$it extends Translations$failures$en {
  _Translations$failures$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Impossibile aggiornare la cronologia. Riprova.';
  @override
  String get deviceName => 'Impossibile recuperare il nome del dispositivo. Inseriscine uno o generalo.';
  @override
  String get setting => 'Impossibile salvare questa impostazione. Riprova.';
  @override
  String get pinLimit => 'Prima di riprovare, chiedi al destinatario di controllare il PIN e riavviare la ricezione.';
  @override
  String get clipboardRead => 'Impossibile leggere gli appunti. Copia di nuovo l’elemento e riprova.';
  @override
  String get clipboardWrite => 'Impossibile aggiornare gli appunti';
  @override
  String get clipboardWriteHint => 'Il contenuto è arrivato in Kaze. Copialo dalla schermata del trasferimento.';
  @override
  String get clipboardRevoked =>
      'La sincronizzazione degli appunti è disattivata per questo dispositivo. Avvia un nuovo trasferimento per inviare normalmente.';
  @override
  String get clipboardMissing => 'Un file copiato non è più disponibile. Copialo di nuovo.';
  @override
  String get unreachable => 'Dispositivo di destinazione non raggiungibile';
  @override
  String get unreachableHint => 'Collega entrambi i dispositivi alla stessa rete. Apri Kaze sull’altro dispositivo e attiva la ricezione.';
  @override
  String get address => 'Dispositivo non raggiungibile';
  @override
  String get addressHint => 'Controlla l’indirizzo e la porta e verifica che l’altro dispositivo sia pronto a ricevere.';
  @override
  String get localAddress => 'L’indirizzo è di questo dispositivo';
  @override
  String get localAddressHint => 'Inserisci l’indirizzo del dispositivo a cui vuoi connetterti.';
  @override
  String get identity => 'Impossibile verificare il dispositivo';
  @override
  String get identityHint => 'Confronta i dettagli del dispositivo con l’altra persona, poi selezionalo di nuovo.';
  @override
  String get timeout => 'Tempo di connessione scaduto';
  @override
  String get timeoutHint => 'Controlla la connessione su entrambi i dispositivi e riprova.';
  @override
  String get interrupted => 'Trasferimento interrotto';
  @override
  String get interruptedHint =>
      'Controlla quali file sono arrivati. Una volta ripristinata la connessione, il mittente può inviare di nuovo quelli mancanti.';
  @override
  String get busy => 'Il trasferimento precedente sta terminando';
  @override
  String get busyHint => 'Riprova tra poco.';
  @override
  String get expired => 'Richiesta scaduta';
  @override
  String get expiredHint => 'Chiedi al mittente di inviare di nuovo i file.';
  @override
  String get checksum => 'Verifica del file non riuscita';
  @override
  String get checksumHint => 'I dati ricevuti non corrispondono al file originale. Ripeti il trasferimento.';
  @override
  String get storage => 'Spazio insufficiente';
  @override
  String get storageHint => 'Libera spazio o scegli un’altra cartella, poi chiedi al mittente di inviare di nuovo i file mancanti.';
  @override
  String get save => 'Impossibile salvare il file';
  @override
  String get saveHint => 'Controlla la cartella di destinazione e i permessi di scrittura, poi chiedi al mittente di riprovare.';
  @override
  String get unreadable => 'Impossibile leggere il file';
  @override
  String get unreadableHint => 'Verifica che il file sia ancora disponibile e selezionalo di nuovo.';
  @override
  String get send => 'Invio incompleto';
  @override
  String get sendHint => 'Controlla i file selezionati e il dispositivo di destinazione, poi riprova.';
  @override
  String get receive => 'Ricezione incompleta';
  @override
  String get receiveHint => 'Controlla la cartella di destinazione e la rete, poi chiedi al mittente di riprovare.';
  @override
  String get notSent => 'Non inviato';
  @override
  String get notReceived => 'Non ricevuto';
  @override
  String get unconfirmed => 'Consegna non confermata';
  @override
  String get unconfirmedHint => 'Prima di inviare di nuovo i file, verifica se sono arrivati sul dispositivo di destinazione.';
  @override
  String get startup => 'Impossibile avviare Kaze';
  @override
  String get startupHint => 'Chiudi Kaze e riaprilo.';
  @override
  String get receiver => 'Impossibile avviare la ricezione. Controlla le impostazioni di rete e la porta, poi riprova.';
  @override
  String get folder => 'Impossibile aprire la cartella. Verifica che esista ancora.';
  @override
  String get gallery => 'Impossibile aprire le foto. Apri la galleria per vedere gli elementi salvati.';
  @override
  String get destination => 'Impossibile salvare in questa cartella. Scegline un’altra.';
  @override
  String get copy => 'Impossibile copiare negli appunti. Riprova.';
  @override
  String get openLink => 'Impossibile aprire il link. Controlla l’indirizzo o copialo nel browser.';
  @override
  String get logs => 'Impossibile caricare la cronologia delle connessioni';
  @override
  String get refreshLogs => 'Aggiornamento non riuscito. Sono visibili i dati precedenti.';
  @override
  String get shareLink => 'Controlla la rete e verifica che la ricezione sia attiva, poi riprova.';
  @override
  String get share => 'Impossibile condividere questi elementi. Seleziona di nuovo i file o il dispositivo.';
  @override
  String get favorite => 'Impossibile aggiornare i preferiti. Riprova.';
  @override
  String get nickname => 'Impossibile salvare il soprannome. Riprova.';
  @override
  String get summary => 'Trasferimento incompleto';
}

// Path: general
class _Translations$general$it extends Translations$general$en {
  _Translations$general$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Accetta';
  @override
  String get accepted => 'Accettato';
  @override
  String get add => 'Aggiungi';
  @override
  String get advanced => 'Avanzate';
  @override
  String get cancel => 'Annulla';
  @override
  String get close => 'Chiudi';
  @override
  String get confirm => 'Conferma';
  @override
  String get continueStr => 'Continua';
  @override
  String get copy => 'Copia';
  @override
  String get copiedToClipboard => 'Copiato negli appunti';
  @override
  String get decline => 'Rifiuta';
  @override
  String get done => 'Fatto';
  @override
  String get delete => 'Elimina';
  @override
  String get edit => 'Modifica';
  @override
  String get error => 'Errore';
  @override
  String get example => 'Esempio';
  @override
  String get files => 'File';
  @override
  String get finished => 'Completato';
  @override
  String get hide => 'Nascondi';
  @override
  String get off => 'Disattivato';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Attivato';
  @override
  String get online => 'Online';
  @override
  String get open => 'Apri';
  @override
  String get queue => 'Coda';
  @override
  String get quickSave => 'Salvataggio automatico';
  @override
  String get quickSaveFromFavorites => 'Salvataggio automatico dai preferiti';
  @override
  String get renamed => 'Rinominato';
  @override
  String get reset => 'Annulla modifiche';
  @override
  String get restart => 'Riavvia';
  @override
  String get settings => 'Impostazioni';
  @override
  String get skipped => 'Saltato';
  @override
  String get start => 'Inizia';
  @override
  String get stop => 'Interrompi';
  @override
  String get save => 'Salva';
  @override
  String get unchanged => 'Invariato';
  @override
  String get unknown => 'Sconosciuto';
  @override
  String get noItemInClipboard => 'Gli appunti sono vuoti.';
}

// Path: receiveTab
class _Translations$receiveTab$it extends Translations$receiveTab$en {
  _Translations$receiveTab$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ricevi';
  @override
  late final _Translations$receiveTab$infoBox$it infoBox = _Translations$receiveTab$infoBox$it._(_root);
  @override
  late final _Translations$receiveTab$quickSave$it quickSave = _Translations$receiveTab$quickSave$it._(_root);
  @override
  String get link => 'Ricevi tramite link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$it extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Preferiti';
  @override
  String get other => 'Altri dispositivi';
  @override
  String get missing => 'Non trovato';
  @override
  String offlineGroup({required Object n}) => 'Preferiti non disponibili (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Connessione a ${n} dispositivi non riuscita';
  @override
  String get reconnect => 'Riconnetti';
  @override
  String get refresh => 'Cerca di nuovo i preferiti non disponibili';
  @override
  String get remembered => 'Il dispositivo verrà selezionato di nuovo quando si riconnetterà';
  @override
  String get connect => 'Connetti';
  @override
  String get save => 'Anche nei preferiti';
  @override
  String get update => 'Aggiorna e seleziona';
  @override
  String get removeFavorite => 'Rimuovi dai preferiti';
  @override
  String get ipRequired => 'Inserisci un indirizzo IP.';
  @override
  String get sticky => 'A ogni riconnessione, Kaze verifica che sia lo stesso dispositivo anche se cambi l’indirizzo.';
  @override
  String get fullAddress => 'Inserisci l’indirizzo IP completo';
  @override
  String get shortAddress => 'Usa solo l’ultimo ottetto';
  @override
  String get editAddress => 'Modifica indirizzo';
  @override
  String get saveAndSelect => 'Salva e seleziona';
  @override
  String get check => 'Controlla dispositivo';
  @override
  String get checkHint => 'Controlla il nome e l’indirizzo del dispositivo prima di aggiungerlo ai preferiti.';
  @override
  String get updateHint => 'Questo dispositivo è già tra i preferiti. Se aggiorni l’indirizzo, il soprannome non cambia.';
}

// Path: sendTab
class _Translations$sendTab$it extends Translations$sendTab$en {
  _Translations$sendTab$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Spazio insufficiente per aggiungere questi elementi. Libera spazio sul dispositivo e riprova.';
  @override
  String get readFailed => 'Impossibile leggere gli elementi selezionati. Verifica che siano ancora disponibili e selezionali di nuovo.';
  @override
  String get mediaFailed => 'Impossibile aprire la raccolta foto. Riprova o scegli un file.';
  @override
  late final _Translations$sendTab$mobile$it mobile = _Translations$sendTab$mobile$it._(_root);
  @override
  String get ready => 'Pronto a ricevere';
  @override
  String get startingReceiver => 'Avvio della ricezione…';
  @override
  String get replaceContent => 'Sostituisci selezione';
  @override
  String get dropToReplace => 'Rilascia per sostituire la selezione';
  @override
  String get noDevices => 'Nessun dispositivo nelle vicinanze';
  @override
  String get chooseDevice => 'Scegli dispositivo';
  @override
  String get connectByIp => 'Connetti tramite IP';
  @override
  String get preparingShare => 'Preparazione degli elementi condivisi…';
  @override
  String get connecting => 'Connessione al dispositivo…';
  @override
  String get scanning => 'Ricerca di dispositivi vicini…';
  @override
  String get discoveryHint => 'Apri Kaze sull’altro dispositivo e collegali entrambi alla stessa rete.';
  @override
  String sendTo({required Object device}) => 'Invia a ${device}';
  @override
  String get ipSuffix => 'Ultimo ottetto';
  @override
  String get dropHere => 'Trascina qui file o cartelle';
  @override
  String get selectFiles => 'Scegli file';
  @override
  String get receiveHere => 'Ricevi qui il prossimo invio';
  @override
  String get currentBatch => 'Ultimi file ricevuti';
  @override
  String get nextBatch => 'Il prossimo invio verrà salvato in';
  @override
  String get restoreFolder => 'Usa cartella predefinita';
  @override
  String get invalidFolder => 'Scegli una sola cartella esistente per il prossimo trasferimento.';
  @override
  String get shareFailed => 'Impossibile aprire alcuni file condivisi. Selezionali di nuovo in Kaze.';
  @override
  String get pickerFailed => 'Impossibile aprire il selettore di sistema. Prova a condividere i file con Kaze dal gestore file.';
  @override
  String get unreadableSelection => 'Impossibile leggere alcuni file. Selezionali di nuovo.';
  @override
  String get cameraFailed => 'Impossibile scattare la foto. Riprova o scegline una dagli album.';
  @override
  String get transfers => 'Trasferimenti';
  @override
  String get chooseContent => 'Scegli cosa inviare';
  @override
  String get transfer => 'Trasferimento';
  @override
  String get attribution => 'Kaze si basa su LocalSend ed è gestito in modo indipendente da Cedarflake.';
  @override
  String get title => 'Invia';
  @override
  late final _Translations$sendTab$selection$it selection = _Translations$sendTab$selection$it._(_root);
  @override
  late final _Translations$sendTab$picker$it picker = _Translations$sendTab$picker$it._(_root);
  @override
  String get shareIntentInfo => 'Puoi anche scegliere i file con la funzione Condividi del telefono.';
  @override
  String get nearbyDevices => 'Dispositivi vicini';
  @override
  String get thisDevice => 'Questo dispositivo';
  @override
  String get scan => 'Cerca dispositivi';
  @override
  String get manualSending => 'Invio manuale';
  @override
  String get sendMode => 'Modalità di invio';
  @override
  late final _Translations$sendTab$sendModes$it sendModes = _Translations$sendTab$sendModes$it._(_root);
  @override
  String get sendModeHelp => 'Spiegazione';
  @override
  String get help => 'Verifica che i due dispositivi siano sulla stessa rete.';
  @override
  String get placeItems => 'Rilascia gli elementi da condividere.';
}

// Path: settingsTab
class _Translations$settingsTab$it extends Translations$settingsTab$en {
  _Translations$settingsTab$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Impostazioni';
  @override
  late final _Translations$settingsTab$general$it general = _Translations$settingsTab$general$it._(_root);
  @override
  late final _Translations$settingsTab$receive$it receive = _Translations$settingsTab$receive$it._(_root);
  @override
  late final _Translations$settingsTab$send$it send = _Translations$settingsTab$send$it._(_root);
  @override
  late final _Translations$settingsTab$network$it network = _Translations$settingsTab$network$it._(_root);
  @override
  late final _Translations$settingsTab$other$it other = _Translations$settingsTab$other$it._(_root);
  @override
  String get advancedSettings => 'Impostazioni avanzate';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$it extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Risoluzione dei problemi';
  @override
  String get subTitle => 'Confronta queste impostazioni sui due dispositivi.';
  @override
  String get solution => 'Soluzione';
  @override
  String get fixButton => 'Consenti connessioni in entrata';
  @override
  late final _Translations$troubleshootPage$firewall$it firewall = _Translations$troubleshootPage$firewall$it._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$it noDiscovery = _Translations$troubleshootPage$noDiscovery$it._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$it noConnection = _Translations$troubleshootPage$noConnection$it._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$it extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfacce di rete';
  @override
  String get info =>
      'Per impostazione predefinita, Kaze usa tutte le reti disponibili. Scegli quelle da escludere, poi riavvia la ricezione per applicare le modifiche.';
  @override
  String get preview => 'Anteprima';
  @override
  String get whitelist => 'Reti consentite';
  @override
  String get blacklist => 'Reti escluse';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$it extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Completato in parte';
  @override
  String get timedOut => 'Tempo scaduto';
  @override
  String get declined => 'Rifiutato';
  @override
  String get withdrawn => 'Ritirato';
  @override
  String get canceled => 'Annullato';
  @override
  String get failed => 'Non riuscito';
  @override
  String get clipboardFile => 'File dagli appunti';
  @override
  String get clipboardExpired => 'File degli appunti scaduto';
  @override
  String get earlier => 'Voci precedenti';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    n,
    one: '${n} elemento',
    other: '${n} elementi',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    n,
    one: '${n} trasferimento',
    other: '${n} trasferimenti',
  );
  @override
  String get title => 'Cronologia';
  @override
  String get openFolder => 'Apri cartella';
  @override
  String get deleteHistory => 'Cancella cronologia';
  @override
  String get empty => 'Ancora nessun trasferimento';
  @override
  String get hint => 'Qui vedrai i file e i messaggi inviati e ricevuti.';
  @override
  String get disabledHint => 'Attiva «Salva nella cronologia» nelle impostazioni per registrare i nuovi trasferimenti.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$it entryActions = _Translations$receiveHistoryPage$entryActions$it._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$it extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'App (APK)';
  @override
  String get excludeSystemApps => 'Escludi app di sistema';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Escludi app non avviabili';
  @override
  String get filters => 'Filtra app';
  @override
  String get noResults => 'Nessuna app trovata';
  @override
  String get loadFailed => 'Impossibile caricare le app';
  @override
  String apps({required Object n}) => '${n} app';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$it extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronizza appunti';
  @override
  String get clipboardSyncHint =>
      'Se attivi la sincronizzazione su entrambi i dispositivi, l’invio da «Appunti» sostituisce il contenuto degli appunti dell’altro dispositivo. Kaze conserva i file per 24 ore.';
  @override
  String get clipboardNotSaved => 'Impossibile salvare l’impostazione. La sincronizzazione resta disattivata.';
  @override
  String get clipboardRevokePending => 'La sincronizzazione è disattivata per ora. Riprova a salvare prima di riavviare Kaze.';
  @override
  String get clipboardUnavailable => 'Serve una connessione crittografata con identità verificata.';
  @override
  String get title => 'Dettagli dispositivo';
  @override
  String get nickname => 'Soprannome';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Visibile solo su questo dispositivo. Lascia vuoto per usare il nome originale.';
  @override
  String get favorite => 'Preferito';
  @override
  String get verify => 'Verifica identità';
  @override
  String get verifyHint => 'Verifica che le icone o le impronte digitali coincidano sui due dispositivi.';
  @override
  late final _Translations$deviceDetailsPage$info$it info = _Translations$deviceDetailsPage$info$it._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$it channels = _Translations$deviceDetailsPage$channels$it._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$it logs = _Translations$deviceDetailsPage$logs$it._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$it extends Translations$verifyPage$en {
  _Translations$verifyPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifica';
  @override
  String get icons => 'Icone';
  @override
  String get text => 'Testo';
  @override
  String get question => 'Vedi la stessa cosa sull’altro dispositivo?';
}

// Path: receivePage
class _Translations$receivePage$it extends Translations$receivePage$en {
  _Translations$receivePage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Impossibile confermare la ricezione. Riavvia la ricezione dei file e chiedi al mittente di riprovare.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    n,
    one: 'vuole inviarti ${n} file',
    other: 'vuole inviarti ${n} file',
  );
  @override
  String get subTitleMessage => 'ti ha inviato un messaggio:';
  @override
  String get subTitleLink => 'ti ha inviato un link:';
  @override
  String get canceled => 'Il mittente ha annullato la richiesta.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$it extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Non ricevere';
  @override
  String selected({required Object selected, required Object total}) => 'Selezione: ${selected} su ${total}';
  @override
  String get title => 'Opzioni di ricezione';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Cartella dell’app';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Disattivato automaticamente in presenza di cartelle.';
}

// Path: sendPage
class _Translations$sendPage$it extends Translations$sendPage$en {
  _Translations$sendPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Calcolo del checksum (${curr} / ${n})';
  @override
  String get waiting => 'In attesa del destinatario';
  @override
  String get rejected => 'Il destinatario ha rifiutato la richiesta.';
  @override
  String get tooManyAttempts => 'Troppi tentativi di inserimento del PIN';
  @override
  String get busy => 'Il destinatario è occupato con un\'altra richiesta.';
}

// Path: progressPage
class _Translations$progressPage$it extends Translations$progressPage$en {
  _Translations$progressPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'File ricevuti';
  @override
  String get sent => 'File inviati';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    n,
    one: '${n} file',
    other: '${n} file',
  );
  @override
  String get retry => 'Riprova';
  @override
  String get titleSending => 'Invio di file in corso';
  @override
  String get titleReceiving => 'Ricezione di file in corso';
  @override
  String get savedToGallery => 'Salvato in Foto';
  @override
  late final _Translations$progressPage$total$it total = _Translations$progressPage$total$it._(_root);
  @override
  late final _Translations$progressPage$remainingTime$it remainingTime = _Translations$progressPage$remainingTime$it._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$it extends Translations$webSharePage$en {
  _Translations$webSharePage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Condividi tramite link';
  @override
  String get loading => 'Preparazione del link di download…';
  @override
  String get stopping => 'Interruzione della condivisione tramite link…';
  @override
  String get error => 'Impossibile preparare il link di download';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    n,
    one: 'Apri questo link nel browser',
    other: 'Apri uno di questi link nel browser',
  );
  @override
  String get requests => 'Richieste';
  @override
  String get noRequests => 'Ancora nessuna richiesta.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Accetta automaticamente le richieste';
  @override
  String get requirePin => 'Richiedi PIN';
  @override
  String pinHint({required Object pin}) => 'Il PIN è «${pin}»';
  @override
  String get encryptionHint => 'Kaze usa un certificato autofirmato. Il browser potrebbe chiederti di confermarlo.';
  @override
  String pendingRequests({required Object n}) => 'Richieste in sospeso: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$it extends Translations$webReceivePage$en {
  _Translations$webReceivePage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ricevi tramite link';
}

// Path: aboutPage
class _Translations$aboutPage$it extends Translations$aboutPage$en {
  _Translations$aboutPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informazioni su Kaze';
  @override
  List<String> get description => [
    'Con Kaze puoi inviare file, cartelle e testo tra dispositivi sulla stessa rete locale. Non servono un account o una connessione a Internet.',
  ];
  @override
  String get author => 'Autore';
  @override
  String get contributors => 'Collaboratori';
  @override
  String get packagers => 'Responsabili dei pacchetti';
  @override
  String get translators => 'Traduttori';
  @override
  String get licenses => 'Licenze open source';
  @override
  String get diagnostics => 'Diagnostica';
  @override
  String get project => 'Kaze su GitHub';
  @override
  String get credits => 'Riconoscimenti di LocalSend';
}

// Path: donationPage
class _Translations$donationPage$it extends Translations$donationPage$en {
  _Translations$donationPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dona';
  @override
  String get info =>
      'LocalSend è gratuito, open-source e privo di pubblicità. Se ti piace l\'applicazione, puoi supportarne lo sviluppo con una donazione.';
  @override
  String donate({required Object amount}) => 'Dona ${amount}';
  @override
  String get thanks => 'Grazie per il tuo supporto!';
  @override
  String get restore => 'Ripristina acquisti';
}

// Path: diagnostics
class _Translations$diagnostics$it extends Translations$diagnostics$en {
  _Translations$diagnostics$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Modalità di debug';
  @override
  String get portableMode => 'Modalità portatile';
  @override
  String get executable => 'Percorso dell’eseguibile';
  @override
  String get workingDirectory => 'Cartella di lavoro';
  @override
  String get settingsPath => 'File delle impostazioni';
  @override
  String get arguments => 'Argomenti di avvio';
  @override
  String get discovery => 'Rilevamento dispositivi';
  @override
  String get httpLogs => 'Registri HTTP';
  @override
  String get copyLogs => 'Copia tutti i registri';
  @override
  String get clearLogs => 'Cancella registri';
  @override
  String get clearSettings => 'Cancella impostazioni';
  @override
  String get clearWarning => 'Le preferenze, i preferiti, la cronologia e l’identità del dispositivo verranno eliminati. Riavvia quindi Kaze.';
  @override
  String get resetIdentity => 'Reimposta identità del dispositivo';
  @override
  String get resetWarning => 'Kaze creerà una nuova identità per questo dispositivo. Gli altri dispositivi dovranno verificarla di nuovo.';
  @override
  String get fingerprint => 'Impronta del certificato (SHA-256)';
  @override
  String get certificate => 'Certificato';
  @override
  String get publicKey => 'Chiave pubblica';
}

// Path: changelogPage
class _Translations$changelogPage$it extends Translations$changelogPage$en {
  _Translations$changelogPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Impossibile caricare il registro delle modifiche.';
  @override
  String get translation => 'Traduzione';
  @override
  String get mobile => 'Dispositivi mobili';
  @override
  String get desktop => 'Computer';
  @override
  String get breaking => 'Modifica non retrocompatibile';
  @override
  String get other => 'Altre modifiche';
  @override
  String get fixes => 'Correzioni';
  @override
  String get performance => 'Prestazioni';
  @override
  String get security => 'Sicurezza';
  @override
  String get features => 'Novità';
  @override
  String get title => 'Registro delle modifiche';
  @override
  String get preview => 'Anteprima di Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Scegli in Esplora file una cartella in cui ricevere il prossimo invio.',
      'Condividi da un’app Android o seleziona i file in Kaze e inviali a più dispositivi.',
      'Kaze conserva la data di modifica originale quando l’origine e la destinazione lo consentono.',
    ],
    '0.1.0-beta.1': [
      'I dispositivi preferiti restano visibili anche offline. Solo i dispositivi selezionati e online ricevono i file.',
      'Quando ti connetti tramite indirizzo IP, seleziona la stella per verificare il dispositivo e aggiungerlo ai preferiti.',
      'Sul telefono o sul tablet, tocca la freccia accanto al destinatario per cambiare dispositivo senza perdere la selezione dei file.',
      'Se non riesce ad aprire alcuni file condivisi, Kaze ti avvisa e tiene gli altri pronti per l’invio.',
    ],
    '0.1.0-alpha.8': [
      'Sul telefono, tocca l’icona del dispositivo in alto per controllare i dettagli della rete o attivare e disattivare la ricezione.',
      'Su ciascun dispositivo apri i dettagli dell’altro e attiva «Sincronizza appunti». Invia testo o file supportati da «Appunti», poi incollali sull’altro dispositivo. La sola copia non invia nulla.',
      'Su Windows, dal menu di ricezione puoi controllare o annullare la scelta della cartella per il prossimo invio. La cartella predefinita non cambia.',
      'Apri un trasferimento nella cronologia per sapere quali file sono arrivati, anche se il trasferimento è stato annullato o è arrivata solo una parte dei file.',
      'Se un trasferimento non riesce, Kaze spiega cosa è successo e come procedere.',
      'Scarica la versione autonoma di Kaze CLI per Windows, macOS o Linux per inviare file, cartelle e testo dal terminale.',
    ],
    '0.1.0-alpha.7': [
      'Sui tablet con un solo riquadro, scegli file e contenuti multimediali sopra l’elenco dei dispositivi. I dispositivi vicini appaiono sotto i comandi man mano che vengono rilevati.',
      'Nella vista a due riquadri, tocca la riga di un dispositivo per selezionarlo. Usa la stella per gestire i preferiti e il pulsante delle informazioni per vedere i dettagli.',
      'Sui tablet con due riquadri, tocca «Invia» senza aver scelto un dispositivo. Puoi selezionare uno o più destinatari o chiudere il pannello mantenendo la bozza.',
      'Se ruoti il tablet, i file e i destinatari restano selezionati anche con i preferiti aperti.',
    ],
    '0.1.0-alpha.6': [
      'Sul computer, fai clic su «Invia» per scegliere uno o più dispositivi. Se ne hai già selezionati, l’invio parte subito. Kaze ricorda la scelta per il prossimo invio.',
      'Sul computer, fai clic sulla riga di un dispositivo per selezionarlo. La stella e il pulsante delle informazioni non cambiano la selezione.',
      'I dettagli del dispositivo, la cronologia e le impostazioni usano le stesse transizioni e rispettano la preferenza di sistema per la riduzione delle animazioni.',
      'Segui il trasferimento di ogni file. Quando chiudi i risultati, gli elementi non ancora inviati restano selezionati.',
      'Apri un trasferimento nella cronologia per vederne i file. Le vecchie ricezioni senza un identificativo di gruppo compaiono separatamente.',
      'Su Android puoi salvare i file ricevuti nella cartella Download di sistema. Le foto condivise dalla galleria conservano la data di modifica, se disponibile.',
      'Da un link condiviso puoi scaricare i file selezionati o l’intero gruppo in formato ZIP.',
      'Scegli l’APK Android adatto al tuo dispositivo per ridurre le dimensioni dell’aggiornamento.',
    ],
    '0.1.0-alpha.5': [
      'Trovi la nuova icona dello scoiattolo striato sul computer e sul telefono.',
      'Prova la palette color castagna in modalità chiara o scura. Scegli Kaze in Impostazioni → Colore.',
      'Su Android lo scoiattolo compare anche nelle icone a tema, nelle impostazioni rapide e nelle notifiche di trasferimento.',
      'Su macOS il risultato precedente scompare dall’icona nel Dock quando chiudi il riepilogo o avvii un nuovo trasferimento.',
    ],
    '0.1.0-alpha.4': [
      'Sul telefono in orizzontale, i file e i dispositivi vicini sono affiancati. Il pulsante di invio resta accessibile mentre scorri l’elenco dei file.',
      'Ruota il tablet o ridimensiona la vista divisa senza perdere la selezione di file e dispositivi. Le finestre ampie mostrano due riquadri.',
      'Scorri le foto condivise da Android mentre le miniature vengono caricate in background.',
      'Quando chiudi il pannello di condivisione, non appare più per un istante un altro dispositivo o una schermata vuota di Kaze.',
      'Quando controlli i file in arrivo, anche i nomi lunghi restano su una riga.',
    ],
    '0.1.0-alpha.3': [
      'Segui l’avanzamento nella schermata dei trasferimenti e apri la cartella di destinazione dalla riga del dispositivo.',
      'Controlla i file, i messaggi e i link ricevuti senza lasciare la schermata dei trasferimenti. Al termine ritrovi la selezione precedente.',
      'Quando condividi da un’altra app Android, l’app di origine rimane visibile dietro il pannello di Kaze.',
      'Trovi Kaze nel menu «Invia a» di Esplora file su Windows.',
    ],
    '0.1.0-alpha.2': [
      'Ridimensiona, ingrandisci o ripristina la finestra sul computer mantenendo affiancati i dispositivi vicini e i file selezionati.',
      'Attiva «Ricorda dimensioni e posizione della finestra» nelle impostazioni per riaprire Kaze con le ultime dimensioni della finestra non ingrandita.',
    ],
    '0.1.0-alpha.1': [
      'Invia file dal computer o scegli una cartella per il prossimo gruppo di file in arrivo.',
      'Condividi da un’app sul telefono, controlla la selezione e scegli uno o più dispositivi.',
      'La data di modifica originale dei file viene conservata se l’origine e la destinazione lo consentono.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$it extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novità della versione ${version}';
  @override
  late final _Translations$whatsNewPage$changes$it changes = _Translations$whatsNewPage$changes$it._(_root);
}

// Path: dialogs
class _Translations$dialogs$it extends Translations$dialogs$en {
  _Translations$dialogs$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$it addFile = _Translations$dialogs$addFile$it._(_root);
  @override
  late final _Translations$dialogs$openFile$it openFile = _Translations$dialogs$openFile$it._(_root);
  @override
  late final _Translations$dialogs$addressInput$it addressInput = _Translations$dialogs$addressInput$it._(_root);
  @override
  late final _Translations$dialogs$cancelSession$it cancelSession = _Translations$dialogs$cancelSession$it._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$it cannotOpenFile = _Translations$dialogs$cannotOpenFile$it._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$it encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$it._(_root);
  @override
  late final _Translations$dialogs$errorDialog$it errorDialog = _Translations$dialogs$errorDialog$it._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$it favoriteDialog = _Translations$dialogs$favoriteDialog$it._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$it favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$it._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$it favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$it._(_root);
  @override
  late final _Translations$dialogs$fileInfo$it fileInfo = _Translations$dialogs$fileInfo$it._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$it fileNameInput = _Translations$dialogs$fileNameInput$it._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$it historyClearDialog = _Translations$dialogs$historyClearDialog$it._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$it localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$it._(_root);
  @override
  late final _Translations$dialogs$messageInput$it messageInput = _Translations$dialogs$messageInput$it._(_root);
  @override
  late final _Translations$dialogs$noFiles$it noFiles = _Translations$dialogs$noFiles$it._(_root);
  @override
  late final _Translations$dialogs$noPermission$it noPermission = _Translations$dialogs$noPermission$it._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$it notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$it._(_root);
  @override
  late final _Translations$dialogs$qr$it qr = _Translations$dialogs$qr$it._(_root);
  @override
  late final _Translations$dialogs$quickActions$it quickActions = _Translations$dialogs$quickActions$it._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$it quickSaveNotice = _Translations$dialogs$quickSaveNotice$it._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$it quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$it._(_root);
  @override
  late final _Translations$dialogs$pin$it pin = _Translations$dialogs$pin$it._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$it sendModeHelp = _Translations$dialogs$sendModeHelp$it._(_root);
  @override
  late final _Translations$dialogs$zoom$it zoom = _Translations$dialogs$zoom$it._(_root);
}

// Path: sanitization
class _Translations$sanitization$it extends Translations$sanitization$en {
  _Translations$sanitization$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Il nome del file non può essere vuoto';
  @override
  String get invalid => 'Il nome del file contiene dei caratteri non validi';
}

// Path: tray
class _Translations$tray$it extends Translations$tray$en {
  _Translations$tray$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Esci da Kaze';
  @override
  String get closeWindows => 'Esci';
}

// Path: web
class _Translations$web$it extends Translations$web$en {
  _Translations$web$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Inserisci il PIN';
  @override
  String get invalidPin => 'PIN non valido';
  @override
  String get tooManyAttempts => 'Troppi tentativi';
  @override
  String get rejected => 'Rifiutato';
  @override
  String get files => 'File';
  @override
  String get fileName => 'Nome del file';
  @override
  String get size => 'Dimensione';
}

// Path: assetPicker
class _Translations$assetPicker$it extends Translations$assetPicker$en {
  _Translations$assetPicker$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Conferma';
  @override
  String get cancel => 'Annulla';
  @override
  String get edit => 'Modifica';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Caricamento non riuscito';
  @override
  String get original => 'Originale';
  @override
  String get preview => 'Anteprima';
  @override
  String get select => 'Seleziona';
  @override
  String get emptyList => 'Lista vuota';
  @override
  String get unSupportedAssetType => 'Tipo di file non supportato.';
  @override
  String get unableToAccessAll => 'Impossibile accedere a tutti i file sul dispositivo';
  @override
  String get viewingLimitedAssetsTip => 'Visualizza solo file e album accessibili dall\'app.';
  @override
  String get changeAccessibleLimitedAssets => 'Modifica i file accessibili';
  @override
  String get accessAllTip =>
      'L\'app può accedere solo ad alcuni file sul dispositivo. Vai alle impostazioni di sistema e consenti all\'app di accedere a tutti i file multimediali sul dispositivo.';
  @override
  String get goToSystemSettings => 'Vai alle impostazioni di sistema';
  @override
  String get accessLimitedAssets => 'Continua con accesso limitato';
  @override
  String get accessiblePathName => 'File accessibili';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Immagine';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Altri media';
  @override
  String get sActionPlayHint => 'riproduci';
  @override
  String get sActionPreviewHint => 'anteprima';
  @override
  String get sActionSelectHint => 'seleziona';
  @override
  String get sActionSwitchPathLabel => 'cambia percorso';
  @override
  String get sActionUseCameraHint => 'usa fotocamera';
  @override
  String get sNameDurationLabel => 'durata';
  @override
  String get sUnitAssetCountLabel => 'conteggio';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$it extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Porta:';
  @override
  String get alias => 'Nome dispositivo:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$it extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Chiedi sempre';
  @override
  String get favorites => 'Solo preferiti';
  @override
  String get on => 'Tutti i dispositivi';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$it extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Scegli contenuto';
  @override
  String get contentHint => 'File, cartelle, foto o testo';
  @override
  String get receiverOff => 'Ricezione disattivata';
  @override
  String get stoppingReceiver => 'Arresto della ricezione…';
  @override
  String get receiverInUse => 'Puoi cambiare questa impostazione al termine dei trasferimenti e delle condivisioni.';
  @override
  String get receiverChanged => 'Lo stato della ricezione è cambiato. Controllalo e riprova.';
  @override
  String get receiverStopFailed => 'Impossibile confermare l’arresto della ricezione.';
  @override
  String selected({required Object n}) => 'Selezione: ${n}';
  @override
  String get clear => 'Svuota';
  @override
  String get cleared => 'Selezione cancellata';
  @override
  String get undo => 'Annulla';
  @override
  String get newDevice => 'Aggiungi dispositivo';
  @override
  String get to => 'Invia a';
  @override
  String several({required Object n}) => 'Invia a ${n} dispositivi';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Sfoglia file';
  @override
  String get browseHint => 'Seleziona più file con il selettore di sistema';
  @override
  String get folder => 'Scegli cartella';
  @override
  String get folderHint => 'Include i file nelle sottocartelle';
  @override
  String get emptyFolder => 'Questa cartella non contiene file da inviare.';
  @override
  String get receive => 'Ricevere i file?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$it extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Pronto per l’invio';
  @override
  String get empty => 'Nessun elemento selezionato';
  @override
  String pasteHint({required Object shortcut}) => 'Premi ${shortcut} per incollare file, immagini o testo';
  @override
  String get remove => 'Rimuovi dalla selezione';
  @override
  String get clear => 'Cancella selezione';
  @override
  String get title => 'Selezione';
  @override
  String files({required Object files}) => 'File selezionati: ${files}';
  @override
  String size({required Object size}) => 'Dimensione: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$it extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Fotocamera';
  @override
  String get albums => 'Album';
  @override
  String get images => 'Immagini';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Video';
  @override
  String get otherFiles => 'Altri file';
  @override
  String get file => 'File';
  @override
  String get folder => 'Cartella';
  @override
  String get media => 'Media';
  @override
  String get text => 'Testo';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Appunti';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$it extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Destinatario singolo';
  @override
  String get multiple => 'Destinatari multipli';
  @override
  String get link => 'Condividi tramite link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$it extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Generale';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$it brightnessOptions = _Translations$settingsTab$general$brightnessOptions$it._(
    _root,
  );
  @override
  String get color => 'Colore';
  @override
  late final _Translations$settingsTab$general$colorOptions$it colorOptions = _Translations$settingsTab$general$colorOptions$it._(_root);
  @override
  String get language => 'Lingua';
  @override
  late final _Translations$settingsTab$general$languageOptions$it languageOptions = _Translations$settingsTab$general$languageOptions$it._(_root);
  @override
  String get saveWindowPlacement => 'Salva la posizione della finestra all’uscita';
  @override
  String get saveWindowPlacementWindows => 'Ricorda dimensioni e posizione della finestra';
  @override
  String get alwaysOnTop => 'Sempre in primo piano';
  @override
  String get alwaysOnTopUnavailable => 'Non supportato su Wayland';
  @override
  String get minimizeToTray => 'Alla chiusura riduci a icona nell’area di notifica o nella barra dei menu';
  @override
  String get launchAtStartup => 'Avvia all’accesso';
  @override
  String get launchMinimized => 'Avvia con la finestra nascosta';
  @override
  String get showInContextMenu => 'Mostra Kaze nei menu di Esplora file';
  @override
  String get contextMenuHint =>
      'Fai clic con il tasto destro sui file e scegli Invia a → Kaze. Per ricevere in una cartella, fai clic con il tasto destro in uno spazio vuoto al suo interno.';
  @override
  String get softwareRendering => 'Rendering software';
  @override
  String get softwareRenderingDescription =>
      'Usalo se la finestra resta vuota, presenta difetti grafici o si chiude all\'avvio. Ha effetto dopo il riavvio.';
  @override
  String get animations => 'Animazioni';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$it extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ricevi';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Chiudi al termine del trasferimento';
  @override
  String get destination => 'Cartella di destinazione';
  @override
  String get downloads => 'Download';
  @override
  String get saveToGallery => 'Salva i media nella galleria';
  @override
  String get saveToHistory => 'Salva nella cronologia';
  @override
  String get verifyChecksums => 'Verifica i checksum durante la ricezione dei file';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$it extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Invia';
  @override
  String get shareViaLinkAutoAccept => 'Accetta automaticamente le richieste di condivisione tramite link';
  @override
  String get createChecksums => 'Crea i checksum durante l\'invio dei file';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$it extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rete';
  @override
  String get needRestart => 'Riavvia la ricezione per applicare le modifiche';
  @override
  String get server => 'Ricezione file';
  @override
  String get alias => 'Nome del dispositivo';
  @override
  String get deviceType => 'Tipo di dispositivo';
  @override
  late final _Translations$settingsTab$network$deviceTypes$it deviceTypes = _Translations$settingsTab$network$deviceTypes$it._(_root);
  @override
  String get deviceModel => 'Modello del dispositivo';
  @override
  String get port => 'Porta';
  @override
  String get network => 'Rete';
  @override
  late final _Translations$settingsTab$network$networkOptions$it networkOptions = _Translations$settingsTab$network$networkOptions$it._(_root);
  @override
  String get discoveryTimeout => 'Tempo massimo di ricerca (ms)';
  @override
  String get invalidTimeout => 'Inserisci un numero intero di millisecondi maggiore di zero.';
  @override
  String get useSystemName => 'Usa nome di sistema';
  @override
  String get generateRandomAlias => 'Genera nome dispositivo';
  @override
  String portWarning({required Object defaultPort}) =>
      'Se cambi la porta, gli altri dispositivi potrebbero non trovarti. Porta predefinita: ${defaultPort}.';
  @override
  String get encryption => 'Crittografia';
  @override
  String get multicastGroup => 'Indirizzo multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Se cambi l’indirizzo multicast, gli altri dispositivi potrebbero non trovarti. Indirizzo predefinito: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$it extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Altro';
  @override
  String get support => 'Supporta LocalSend';
  @override
  String get donate => 'Dona';
  @override
  String get privacyPolicy => 'Informativa sulla privacy';
  @override
  String get termsOfUse => 'Termini di utilizzo';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$it extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Impossibile completare l’operazione. Controlla le autorizzazioni o verifica manualmente le impostazioni del firewall.';
  @override
  String confirm({required Object port}) =>
      'Queste regole consentono le connessioni TCP e UDP in entrata sulla porta ${port} per tutti i profili di rete. Windows richiederà i privilegi di amministratore.';
  @override
  String get preview => 'Controlla i comandi del firewall';
  @override
  String get symptom => 'Posso inviare ma non ricevere';
  @override
  String solution({required Object port}) => 'Verifica che il firewall consenta a Kaze di ricevere connessioni TCP e UDP sulla porta ${port}.';
  @override
  String get openFirewall => 'Apri le impostazioni del firewall';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$it extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Non trovo un dispositivo';
  @override
  String get solution =>
      'Collega entrambi i dispositivi alla stessa rete locale. Confronta porta, indirizzo multicast e crittografia. Puoi anche connetterti tramite indirizzo IP dall’elenco dei dispositivi.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$it extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nessuno dei dispositivi riesce a connettersi';
  @override
  String get solution =>
      'Verifica che la ricezione sia attiva su entrambi i dispositivi. Alcune reti per gli ospiti isolano i dispositivi. Provane una che permetta loro di comunicare.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$it extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Apri file';
  @override
  String get showInFolder => 'Mostra nella cartella';
  @override
  String get info => 'Informazioni';
  @override
  String get deleteFromHistory => 'Elimina dalla cronologia';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$it extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nome';
  @override
  String get version => 'Versione';
  @override
  String protocol({required Object version}) => 'Protocollo v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$it extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dettagli connessione';
  @override
  String get copy => 'Copia indirizzo e porta';
  @override
  String get encrypted => 'Connessione crittografata';
  @override
  String get unencrypted => 'Connessione non crittografata';
  @override
  String get mixed => 'Alcuni indirizzi usano connessioni non crittografate';
  @override
  String get unavailable => 'Nessun indirizzo locale disponibile';
  @override
  String get you => 'Tu';
  @override
  String get outgoing => 'Da questo dispositivo';
  @override
  String get incoming => 'Dall’altro dispositivo';
  @override
  String get unreachable => 'Nessun indirizzo raggiungibile';
  @override
  String get works => 'Funziona';
  @override
  String get notTested => 'Non testato';
  @override
  String get failed => 'Non riuscito';
  @override
  String get notSeen => 'Non rilevato';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$it extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cronologia connessioni';
  @override
  String get empty => 'Nessuna connessione registrata.';
  @override
  String get refresh => 'Aggiorna cronologia';
  @override
  String get copy => 'Copia cronologia connessioni';
  @override
  String outbound({required Object protocol, required Object host}) => 'Connessione stabilita tramite ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Connessione non riuscita tramite ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Connessione ricevuta tramite ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Annuncio multicast ricevuto (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$it extends Translations$progressPage$total$en {
  _Translations$progressPage$total$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$it title = _Translations$progressPage$total$title$it._(_root);
  @override
  String count({required Object curr, required Object n}) => 'File: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Dimensione: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Velocità: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$it extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
    h,
    other: '${h} h',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$it extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$it v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$it._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$it extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aggiungi alla selezione';
  @override
  String get content => 'Cosa vuoi aggiungere?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$it extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apri file';
  @override
  String get content => 'Vuoi aprire il file ricevuto?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$it extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Connetti a un dispositivo';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'Indirizzo IP';
  @override
  String get recentlyUsed => 'Usato di recente: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$it extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interrompere il trasferimento?';
  @override
  String get content => 'Dovrai inviare di nuovo i file il cui trasferimento non è terminato.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$it extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Impossibile aprire il file';
  @override
  String content({required Object file}) => 'Verifica se «${file}» è stato spostato, rinominato o eliminato.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$it extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Crittografia disabilitata';
  @override
  String get content => 'Se disattivi la crittografia, i trasferimenti avvengono tramite HTTP in chiaro.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$it extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$it extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Preferiti';
  @override
  String get noFavorites => 'Non ci sono ancora dispositivi preferiti.';
  @override
  String get addFavorite => 'Aggiungi';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$it extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rimuovi dai preferiti';
  @override
  String content({required Object name}) => 'Rimuovere «${name}» dai preferiti?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$it extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Questo dispositivo è già tra i preferiti. Salva per aggiornarne i dettagli.';
  @override
  String get titleAdd => 'Aggiungi ai preferiti';
  @override
  String get titleEdit => 'Modifica preferito';
  @override
  String get name => 'Nome del dispositivo';
  @override
  String get auto => '(automatico)';
  @override
  String get ip => 'Indirizzo IP';
  @override
  String get port => 'Porta';
  @override
  String get invalidPort => 'Inserisci un numero intero tra 1 e 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$it extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informazioni sul file';
  @override
  String get fileName => 'Nome del file:';
  @override
  String get path => 'Percorso:';
  @override
  String get size => 'Dimensione:';
  @override
  String get sender => 'Mittente:';
  @override
  String get time => 'Ora:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$it extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rinomina file';
  @override
  String original({required Object original}) => 'Originale: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$it extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cancella cronologia';
  @override
  String get content => 'Cancellare tutta la cronologia?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$it extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Impossibile aprire le impostazioni. Controlla manualmente le autorizzazioni di Kaze.';
  @override
  String get title => 'Consenti l’accesso alla rete locale';
  @override
  String get description =>
      'Per trovare i dispositivi vicini e trasferire file, consenti a Kaze di accedere alla rete locale nelle impostazioni di sistema.';
  @override
  String get gotoSettings => 'Apri impostazioni';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$it extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Scrivi un messaggio';
  @override
  String get multiline => 'Multilinea';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$it extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nessun file selezionato';
  @override
  String get content => 'Seleziona almeno un file.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$it extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Autorizzazione mancante';
  @override
  String get content => 'Accesso negato. Controlla le autorizzazioni di Kaze nelle impostazioni.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$it extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Non disponibile';
  @override
  String get content => 'Questa funzione è disponibile solo su:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$it extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Codice QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$it extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rinomina in blocco';
  @override
  String get counter => 'Numerazione';
  @override
  String get prefix => 'Prefisso del nome';
  @override
  String get padZero => 'Aggiungi zeri iniziali';
  @override
  String get sortBeforeCount => 'Ordina prima per nome';
  @override
  String get random => 'Casuale';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$it extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Chiunque su questa rete potrà inviarti file senza chiederti conferma.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$it extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze accetterà automaticamente i file dai dispositivi nei preferiti.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$it extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Chi apre il link di download dovrà inserire questo PIN.';
  @override
  String get receiveHint => 'Per inviare file a questo dispositivo, il mittente dovrà inserire questo PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN errato. Riprova.';
  @override
  String get setTitle => 'Imposta PIN';
  @override
  String get title => 'Inserisci il PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$it extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modalità di invio';
  @override
  String get single => 'Invia a un solo dispositivo e cancella la selezione al termine del trasferimento.';
  @override
  String get multiple => 'Mantieni la selezione per inviarla anche ad altri dispositivi.';
  @override
  String get link => 'Condividi un link per far scaricare i file selezionati dal browser a chi è sulla stessa rete.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$it extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ingrandisci link';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$it extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Scuro';
  @override
  String get light => 'Chiaro';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$it extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalizzato';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$it extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Cerca lingue';
  @override
  String get noResults => 'Nessuna lingua trovata';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$it extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Dispositivo mobile';
  @override
  String get desktop => 'Computer';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Riga di comando';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$it extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Tutte';
  @override
  String get filtered => 'Filtrate';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$it extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Avanzamento complessivo (${time})';
  @override
  String get finishedError => 'Terminato con errore';
  @override
  String get canceledSender => 'Annullato dal mittente';
  @override
  String get canceledReceiver => 'Annullato dal destinatario';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$it extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$it._(TranslationsIt root) : this._root = root, super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'La crittografia non rallenta più i trasferimenti. È stata riattivata su questo dispositivo se l\'avevi disattivata in precedenza.',
    'Le richieste dai preferiti ora vengono accettate automaticamente. Questa opzione è attiva per impostazione predefinita e può essere disattivata nelle impostazioni.',
    'Su Android, i trasferimenti continuano mentre l\'app è in background o lo schermo è spento. Su iOS, l\'app deve ancora rimanere in primo piano.',
  ];
}
