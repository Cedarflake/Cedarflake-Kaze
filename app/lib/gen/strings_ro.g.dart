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
class TranslationsRo extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsRo({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ro,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ro>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsRo _root = this; // ignore: unused_field

  @override
  TranslationsRo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRo(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ro safety = _Translations$safety$ro._(_root);
  @override
  late final _Translations$failures$ro failures = _Translations$failures$ro._(_root);
  @override
  late final _Translations$general$ro general = _Translations$general$ro._(_root);
  @override
  late final _Translations$receiveTab$ro receiveTab = _Translations$receiveTab$ro._(_root);
  @override
  late final _Translations$favoriteDevices$ro favoriteDevices = _Translations$favoriteDevices$ro._(_root);
  @override
  late final _Translations$sendTab$ro sendTab = _Translations$sendTab$ro._(_root);
  @override
  late final _Translations$settingsTab$ro settingsTab = _Translations$settingsTab$ro._(_root);
  @override
  late final _Translations$troubleshootPage$ro troubleshootPage = _Translations$troubleshootPage$ro._(_root);
  @override
  late final _Translations$networkInterfacesPage$ro networkInterfacesPage = _Translations$networkInterfacesPage$ro._(_root);
  @override
  late final _Translations$receiveHistoryPage$ro receiveHistoryPage = _Translations$receiveHistoryPage$ro._(_root);
  @override
  late final _Translations$apkPickerPage$ro apkPickerPage = _Translations$apkPickerPage$ro._(_root);
  @override
  late final _Translations$deviceDetailsPage$ro deviceDetailsPage = _Translations$deviceDetailsPage$ro._(_root);
  @override
  late final _Translations$verifyPage$ro verifyPage = _Translations$verifyPage$ro._(_root);
  @override
  late final _Translations$receivePage$ro receivePage = _Translations$receivePage$ro._(_root);
  @override
  late final _Translations$receiveOptionsPage$ro receiveOptionsPage = _Translations$receiveOptionsPage$ro._(_root);
  @override
  late final _Translations$sendPage$ro sendPage = _Translations$sendPage$ro._(_root);
  @override
  late final _Translations$progressPage$ro progressPage = _Translations$progressPage$ro._(_root);
  @override
  late final _Translations$webSharePage$ro webSharePage = _Translations$webSharePage$ro._(_root);
  @override
  late final _Translations$webReceivePage$ro webReceivePage = _Translations$webReceivePage$ro._(_root);
  @override
  late final _Translations$aboutPage$ro aboutPage = _Translations$aboutPage$ro._(_root);
  @override
  late final _Translations$donationPage$ro donationPage = _Translations$donationPage$ro._(_root);
  @override
  late final _Translations$diagnostics$ro diagnostics = _Translations$diagnostics$ro._(_root);
  @override
  late final _Translations$changelogPage$ro changelogPage = _Translations$changelogPage$ro._(_root);
  @override
  late final _Translations$whatsNewPage$ro whatsNewPage = _Translations$whatsNewPage$ro._(_root);
  @override
  late final _Translations$aliasGenerator$ro aliasGenerator = _Translations$aliasGenerator$ro._(_root);
  @override
  late final _Translations$dialogs$ro dialogs = _Translations$dialogs$ro._(_root);
  @override
  late final _Translations$sanitization$ro sanitization = _Translations$sanitization$ro._(_root);
  @override
  late final _Translations$tray$ro tray = _Translations$tray$ro._(_root);
  @override
  late final _Translations$web$ro web = _Translations$web$ro._(_root);
  @override
  late final _Translations$assetPicker$ro assetPicker = _Translations$assetPicker$ro._(_root);
}

// Path: safety
class _Translations$safety$ro extends Translations$safety$en {
  _Translations$safety$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispozitiv neverificat';
  @override
  String get review => 'Verifică sursa înainte de a accepta';
  @override
  String get manual => 'Deschide din managerul de fișiere';
  @override
  String get manualHint => 'Kaze a salvat fișierul, dar nu îl va rula. Verifică numele și sursa fișierului înainte de a-l deschide.';
}

// Path: failures
class _Translations$failures$ro extends Translations$failures$en {
  _Translations$failures$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Nu s-a putut actualiza istoricul. Încearcă din nou.';
  @override
  String get deviceName => 'Nu s-a putut obține numele dispozitivului. Introdu un nume sau generează unul.';
  @override
  String get setting => 'Nu s-a putut salva setarea. Încearcă din nou.';
  @override
  String get pinLimit => 'Roagă destinatarul să verifice codul PIN și să repornească primirea, apoi încearcă din nou să trimiți.';
  @override
  String get clipboardRead => 'Nu s-a putut citi conținutul clipboardului. Copiază din nou elementul și reîncearcă.';
  @override
  String get clipboardWrite => 'Nu s-a putut actualiza clipboardul';
  @override
  String get clipboardWriteHint => 'Conținutul a ajuns în Kaze. Copiază-l direct din transfer.';
  @override
  String get clipboardRevoked =>
      'Sincronizarea clipboardului cu acest dispozitiv este dezactivată. Începe un transfer nou pentru a trimite în mod obișnuit.';
  @override
  String get clipboardMissing => 'Fișierul copiat nu mai este disponibil. Copiază-l din nou.';
  @override
  String get unreachable => 'Dispozitivul destinatarului nu este disponibil';
  @override
  String get unreachableHint => 'Conectează ambele dispozitive la aceeași rețea. Deschide Kaze pe celălalt dispozitiv și activează primirea.';
  @override
  String get address => 'Nu se poate stabili conexiunea cu acest dispozitiv';
  @override
  String get addressHint => 'Verifică adresa și portul și asigură-te că primirea este activată pe celălalt dispozitiv.';
  @override
  String get localAddress => 'Aceasta este adresa dispozitivului curent';
  @override
  String get localAddressHint => 'Introdu adresa dispozitivului la care vrei să te conectezi.';
  @override
  String get identity => 'Nu s-a putut verifica identitatea dispozitivului';
  @override
  String get identityHint => 'Verifică detaliile dispozitivului împreună cu cealaltă persoană, apoi selectează din nou dispozitivul.';
  @override
  String get timeout => 'A expirat timpul de conectare';
  @override
  String get timeoutHint => 'Verifică conexiunea pe ambele dispozitive și încearcă din nou.';
  @override
  String get interrupted => 'Transfer întrerupt';
  @override
  String get interruptedHint => 'Verifică ce fișiere au ajuns. După reconectare, expeditorul poate retrimite fișierele lipsă.';
  @override
  String get busy => 'Transferul anterior se încheie';
  @override
  String get busyHint => 'Încearcă din nou peste câteva clipe.';
  @override
  String get expired => 'Cererea a expirat';
  @override
  String get expiredHint => 'Roagă expeditorul să retrimită fișierele.';
  @override
  String get checksum => 'Verificarea fișierului a eșuat';
  @override
  String get checksumHint => 'Datele primite nu corespund fișierului original. Repetă transferul.';
  @override
  String get storage => 'Spațiu de stocare insuficient';
  @override
  String get storageHint => 'Eliberează spațiu sau alege alt dosar, apoi roagă expeditorul să retrimită fișierele lipsă.';
  @override
  String get save => 'Nu s-a putut salva fișierul';
  @override
  String get saveHint => 'Verifică dosarul de destinație și permisiunea de scriere, apoi roagă expeditorul să încerce din nou.';
  @override
  String get unreadable => 'Fișierul nu poate fi citit';
  @override
  String get unreadableHint => 'Verifică dacă fișierul este încă în același loc și selectează-l din nou.';
  @override
  String get send => 'Trimiterea nu s-a putut finaliza';
  @override
  String get sendHint => 'Verifică fișierele selectate și dispozitivul destinatarului, apoi încearcă din nou.';
  @override
  String get receive => 'Primirea nu s-a putut finaliza';
  @override
  String get receiveHint => 'Verifică dosarul de destinație și conexiunea la rețea, apoi roagă expeditorul să încerce din nou.';
  @override
  String get notSent => 'Netrimis';
  @override
  String get notReceived => 'Neprimit';
  @override
  String get unconfirmed => 'Livrarea nu a putut fi confirmată';
  @override
  String get unconfirmedHint => 'Înainte de a retrimite fișierele, verifică dacă au ajuns deja pe celălalt dispozitiv.';
  @override
  String get startup => 'Kaze nu a putut porni';
  @override
  String get startupHint => 'Închide și redeschide Kaze.';
  @override
  String get receiver => 'Primirea nu a putut porni. Verifică setările de rețea și de port și încearcă din nou.';
  @override
  String get folder => 'Nu s-a putut deschide dosarul. Verifică dacă se află încă în același loc.';
  @override
  String get gallery => 'Nu s-au putut deschide fotografiile. Vezi elementele salvate în aplicația de galerie.';
  @override
  String get destination => 'Nu se poate salva în acest dosar. Alege altul.';
  @override
  String get copy => 'Copierea în clipboard a eșuat. Încearcă din nou.';
  @override
  String get openLink => 'Nu s-a putut deschide linkul. Verifică adresa sau copiaz-o în browser.';
  @override
  String get logs => 'Nu s-a putut încărca istoricul conexiunilor';
  @override
  String get refreshLogs => 'Actualizarea a eșuat. Se afișează înregistrările anterioare.';
  @override
  String get shareLink => 'Verifică rețeaua, asigură-te că primirea este activată și încearcă din nou.';
  @override
  String get share => 'Elementele nu au putut fi partajate. Selectează din nou fișierele sau dispozitivul.';
  @override
  String get favorite => 'Nu s-au putut actualiza favoritele. Încearcă din nou.';
  @override
  String get nickname => 'Nu s-a putut salva numele local. Încearcă din nou.';
  @override
  String get summary => 'Transfer incomplet';
}

// Path: general
class _Translations$general$ro extends Translations$general$en {
  _Translations$general$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Acceptă';
  @override
  String get accepted => 'Acceptat';
  @override
  String get add => 'Adaugă';
  @override
  String get advanced => 'Avansat';
  @override
  String get cancel => 'Anulare';
  @override
  String get close => 'Închide';
  @override
  String get confirm => 'Confirmă';
  @override
  String get continueStr => 'Continuă';
  @override
  String get copy => 'Copiază';
  @override
  String get copiedToClipboard => 'Copiat în clipboard';
  @override
  String get decline => 'Respinge';
  @override
  String get done => 'Finalizat';
  @override
  String get delete => 'Șterge';
  @override
  String get edit => 'Editează';
  @override
  String get error => 'Eroare';
  @override
  String get example => 'Exemplu';
  @override
  String get files => 'Fișiere';
  @override
  String get finished => 'Finalizat';
  @override
  String get hide => 'Ascunde';
  @override
  String get off => 'Oprit';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Pornit';
  @override
  String get online => 'Online';
  @override
  String get open => 'Deschide';
  @override
  String get queue => 'În așteptare';
  @override
  String get quickSave => 'Salvare automată';
  @override
  String get quickSaveFromFavorites => 'Salvare automată de la dispozitivele favorite';
  @override
  String get renamed => 'Redenumit';
  @override
  String get reset => 'Anulează modificările';
  @override
  String get restart => 'Repornește';
  @override
  String get settings => 'Setări';
  @override
  String get skipped => 'Omis';
  @override
  String get start => 'Pornește';
  @override
  String get stop => 'Oprește';
  @override
  String get save => 'Salvează';
  @override
  String get unchanged => 'Neschimbat';
  @override
  String get unknown => 'Necunoscut';
  @override
  String get noItemInClipboard => 'Clipboardul este gol.';
}

// Path: receiveTab
class _Translations$receiveTab$ro extends Translations$receiveTab$en {
  _Translations$receiveTab$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Primește';
  @override
  late final _Translations$receiveTab$infoBox$ro infoBox = _Translations$receiveTab$infoBox$ro._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ro quickSave = _Translations$receiveTab$quickSave$ro._(_root);
  @override
  String get link => 'Primește prin link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ro extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favorite';
  @override
  String get other => 'Alte dispozitive';
  @override
  String get missing => 'Negăsit';
  @override
  String offlineGroup({required Object n}) => 'Favorite indisponibile (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Conectare nereușită la dispozitive (${n})';
  @override
  String get reconnect => 'Reconectează';
  @override
  String get refresh => 'Caută din nou favoritele indisponibile';
  @override
  String get remembered => 'Dispozitivul va fi selectat din nou la reconectare';
  @override
  String get connect => 'Conectează';
  @override
  String get save => 'Adaugă și la favorite';
  @override
  String get update => 'Actualizează și selectează';
  @override
  String get removeFavorite => 'Elimină din favorite';
  @override
  String get ipRequired => 'Introdu o adresă IP.';
  @override
  String get sticky => 'La reconectare, Kaze verifică dacă este același dispozitiv, chiar dacă îi schimbi adresa.';
  @override
  String get fullAddress => 'Introdu adresa IP completă';
  @override
  String get shortAddress => 'Folosește doar ultimul octet';
  @override
  String get editAddress => 'Editează adresa';
  @override
  String get saveAndSelect => 'Salvează și selectează';
  @override
  String get check => 'Verifică dispozitivul';
  @override
  String get checkHint => 'Verifică numele și adresa dispozitivului înainte de a-l adăuga la favorite.';
  @override
  String get updateHint => 'Acest dispozitiv este deja în favorite. Numele local se păstrează când actualizezi adresa.';
}

// Path: sendTab
class _Translations$sendTab$ro extends Translations$sendTab$en {
  _Translations$sendTab$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Nu este suficient spațiu pentru a adăuga aceste elemente. Eliberează spațiu pe acest dispozitiv și încearcă din nou.';
  @override
  String get readFailed => 'Nu s-au putut citi elementele selectate. Verifică dacă mai sunt disponibile, apoi selectează-le din nou.';
  @override
  String get mediaFailed => 'Nu s-a putut deschide biblioteca foto. Încearcă din nou sau alege un fișier.';
  @override
  late final _Translations$sendTab$mobile$ro mobile = _Translations$sendTab$mobile$ro._(_root);
  @override
  String get ready => 'Gata de primire';
  @override
  String get startingReceiver => 'Se pornește primirea';
  @override
  String get replaceContent => 'Înlocuiește selecția';
  @override
  String get dropToReplace => 'Plasează aici pentru a înlocui selecția';
  @override
  String get noDevices => 'Niciun dispozitiv în apropiere';
  @override
  String get chooseDevice => 'Alege un dispozitiv';
  @override
  String get connectByIp => 'Conectează prin IP';
  @override
  String get preparingShare => 'Se pregătesc elementele partajate';
  @override
  String get connecting => 'Se conectează la dispozitiv';
  @override
  String get scanning => 'Se caută dispozitive în apropiere…';
  @override
  String get discoveryHint => 'Deschide Kaze pe ambele dispozitive și conectează-le la aceeași rețea.';
  @override
  String sendTo({required Object device}) => 'Trimite către ${device}';
  @override
  String get ipSuffix => 'Ultimul octet';
  @override
  String get dropHere => 'Trage aici fișiere sau dosare';
  @override
  String get selectFiles => 'Selectează fișiere';
  @override
  String get receiveHere => 'Primește aici următorul lot';
  @override
  String get currentBatch => 'Ultimele fișiere primite';
  @override
  String get nextBatch => 'Următorul lot va fi salvat în';
  @override
  String get restoreFolder => 'Folosește dosarul implicit';
  @override
  String get invalidFolder => 'Alege un singur dosar existent pentru următorul transfer.';
  @override
  String get shareFailed => 'Unele fișiere partajate nu s-au putut deschide. Selectează-le din nou în Kaze.';
  @override
  String get pickerFailed =>
      'Nu s-a putut deschide selectorul de fișiere al sistemului. Încearcă să partajezi fișierele cu Kaze din managerul de fișiere.';
  @override
  String get unreadableSelection => 'Unele fișiere selectate nu au putut fi citite. Selectează-le din nou.';
  @override
  String get cameraFailed => 'Nu s-a putut face fotografia. Încearcă din nou sau alege o fotografie din albume.';
  @override
  String get transfers => 'Transferuri';
  @override
  String get chooseContent => 'Alege ce să trimiți';
  @override
  String get transfer => 'Transfer';
  @override
  String get attribution => 'Kaze se bazează pe LocalSend și este întreținut independent de Cedarflake.';
  @override
  String get title => 'Trimite';
  @override
  late final _Translations$sendTab$selection$ro selection = _Translations$sendTab$selection$ro._(_root);
  @override
  late final _Translations$sendTab$picker$ro picker = _Translations$sendTab$picker$ro._(_root);
  @override
  String get shareIntentInfo => 'Poți utiliza, de asemenea, funcția „Partajare” a dispozitivului pentru a selecta mai ușor fișierele.';
  @override
  String get nearbyDevices => 'Dispozitive apropiate';
  @override
  String get thisDevice => 'Acest dispozitiv';
  @override
  String get scan => 'Caută dispozitive';
  @override
  String get manualSending => 'Trimitere manuală';
  @override
  String get sendMode => 'Mod de trimitere';
  @override
  late final _Translations$sendTab$sendModes$ro sendModes = _Translations$sendTab$sendModes$ro._(_root);
  @override
  String get sendModeHelp => 'Explicație';
  @override
  String get help => 'Verifică dacă ambele dispozitive sunt conectate la aceeași rețea.';
  @override
  String get placeItems => 'Adaugă elemente pentru a partaja.';
}

// Path: settingsTab
class _Translations$settingsTab$ro extends Translations$settingsTab$en {
  _Translations$settingsTab$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Setări';
  @override
  late final _Translations$settingsTab$general$ro general = _Translations$settingsTab$general$ro._(_root);
  @override
  late final _Translations$settingsTab$receive$ro receive = _Translations$settingsTab$receive$ro._(_root);
  @override
  late final _Translations$settingsTab$send$ro send = _Translations$settingsTab$send$ro._(_root);
  @override
  late final _Translations$settingsTab$network$ro network = _Translations$settingsTab$network$ro._(_root);
  @override
  late final _Translations$settingsTab$other$ro other = _Translations$settingsTab$other$ro._(_root);
  @override
  String get advancedSettings => 'Setări avansate';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ro extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Depanare';
  @override
  String get subTitle => 'Compară aceste setări pe ambele dispozitive.';
  @override
  String get solution => 'Soluția:';
  @override
  String get fixButton => 'Permite conexiunile primite';
  @override
  late final _Translations$troubleshootPage$firewall$ro firewall = _Translations$troubleshootPage$firewall$ro._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ro noDiscovery = _Translations$troubleshootPage$noDiscovery$ro._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ro noConnection = _Translations$troubleshootPage$noConnection$ro._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ro extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfețe de rețea';
  @override
  String get info =>
      'În mod implicit, Kaze folosește toate rețelele disponibile. Alege rețelele de exclus, apoi repornește primirea pentru a aplica modificările.';
  @override
  String get preview => 'Previzualizare';
  @override
  String get whitelist => 'Lista albă';
  @override
  String get blacklist => 'Lista neagră';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ro extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Finalizat parțial';
  @override
  String get timedOut => 'Timp expirat';
  @override
  String get declined => 'Respins';
  @override
  String get withdrawn => 'Retras';
  @override
  String get canceled => 'Anulat';
  @override
  String get failed => 'Eșuat';
  @override
  String get clipboardFile => 'Fișier din clipboard';
  @override
  String get clipboardExpired => 'Fișierul din clipboard a expirat';
  @override
  String get earlier => 'Înregistrări anterioare';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
    n,
    one: '${n} element',
    few: '${n} elemente',
    other: '${n} de elemente',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
    n,
    one: '${n} transfer',
    few: '${n} transferuri',
    other: '${n} de transferuri',
  );
  @override
  String get title => 'Istoric';
  @override
  String get openFolder => 'Deschide dosarul';
  @override
  String get deleteHistory => 'Șterge istoricul';
  @override
  String get empty => 'Încă nu există transferuri';
  @override
  String get hint => 'Aici vor apărea fișierele și mesajele trimise și primite.';
  @override
  String get disabledHint => 'Pentru a înregistra transferurile noi, activează „Salvează în istoric” în setări.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ro entryActions = _Translations$receiveHistoryPage$entryActions$ro._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ro extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplicații (APK)';
  @override
  String get excludeSystemApps => 'Exclude aplicațiile de sistem';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Exclude aplicațiile care nu pot fi deschise';
  @override
  String get filters => 'Filtrează aplicațiile';
  @override
  String get noResults => 'Nicio aplicație găsită';
  @override
  String get loadFailed => 'Nu s-au putut încărca aplicațiile';
  @override
  String apps({required Object n}) => 'Aplicații: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ro extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronizează clipboardul';
  @override
  String get clipboardSyncHint =>
      'Când sincronizarea este activată pe ambele dispozitive, trimiterea prin „Clipboard” înlocuiește conținutul clipboardului de pe celălalt dispozitiv. Kaze păstrează fișierele timp de 24 de ore.';
  @override
  String get clipboardNotSaved => 'Setarea nu a putut fi salvată. Sincronizarea este dezactivată.';
  @override
  String get clipboardRevokePending => 'Sincronizarea este oprită temporar. Încearcă să salvezi din nou setarea înainte de a reporni Kaze.';
  @override
  String get clipboardUnavailable => 'Este necesară o conexiune criptată și verificată.';
  @override
  String get title => 'Detalii dispozitiv';
  @override
  String get nickname => 'Nume local';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Este vizibil doar pe acest dispozitiv. Lasă câmpul gol pentru a folosi numele dispozitivului.';
  @override
  String get favorite => 'Favorit';
  @override
  String get verify => 'Verifică identitatea dispozitivului';
  @override
  String get verifyHint => 'Verifică dacă pictogramele sau amprentele digitale coincid pe cele două dispozitive.';
  @override
  late final _Translations$deviceDetailsPage$info$ro info = _Translations$deviceDetailsPage$info$ro._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ro channels = _Translations$deviceDetailsPage$channels$ro._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ro logs = _Translations$deviceDetailsPage$logs$ro._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ro extends Translations$verifyPage$en {
  _Translations$verifyPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifică';
  @override
  String get icons => 'Pictograme';
  @override
  String get text => 'Text';
  @override
  String get question => 'Arată la fel pe celălalt dispozitiv?';
}

// Path: receivePage
class _Translations$receivePage$ro extends Translations$receivePage$en {
  _Translations$receivePage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Nu s-a putut confirma primirea. Repornește primirea fișierelor și roagă expeditorul să încerce din nou.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
    n,
    one: 'vrea să îți trimită ${n} fișier',
    few: 'vrea să îți trimită ${n} fișiere',
    other: 'vrea să îți trimită ${n} de fișiere',
  );
  @override
  String get subTitleMessage => 'ți-a trimis un mesaj:';
  @override
  String get subTitleLink => 'ți-a trimis un link:';
  @override
  String get canceled => 'Expeditorul a anulat cererea.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ro extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Nu va fi primit';
  @override
  String selected({required Object selected, required Object total}) => 'Selectate: ${selected} din ${total}';
  @override
  String get title => 'Opțiuni de primire';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Dosarul aplicației';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Dezactivată automat deoarece transferul include dosare.';
}

// Path: sendPage
class _Translations$sendPage$ro extends Translations$sendPage$en {
  _Translations$sendPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Se calculează suma de control (${curr} / ${n})';
  @override
  String get waiting => 'Se așteaptă destinatarul';
  @override
  String get rejected => 'Destinatarul a respins cererea.';
  @override
  String get tooManyAttempts => 'Prea multe încercări de introducere a codului PIN';
  @override
  String get busy => 'Destinatarul se ocupă de altă cerere.';
}

// Path: progressPage
class _Translations$progressPage$ro extends Translations$progressPage$en {
  _Translations$progressPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Fișiere primite';
  @override
  String get sent => 'Fișiere trimise';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
    n,
    one: '${n} fișier',
    few: '${n} fișiere',
    other: '${n} de fișiere',
  );
  @override
  String get retry => 'Reîncearcă';
  @override
  String get titleSending => 'Trimitere fișiere';
  @override
  String get titleReceiving => 'Primire fișiere';
  @override
  String get savedToGallery => 'Salvat în Galerie';
  @override
  late final _Translations$progressPage$total$ro total = _Translations$progressPage$total$ro._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ro remainingTime = _Translations$progressPage$remainingTime$ro._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ro extends Translations$webSharePage$en {
  _Translations$webSharePage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Partajează prin link';
  @override
  String get loading => 'Se pregătește linkul de descărcare';
  @override
  String get stopping => 'Se oprește partajarea prin link';
  @override
  String get error => 'Nu s-a putut pregăti linkul de descărcare';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
    n,
    one: 'Deschide acest link în browser',
    few: 'Deschide unul dintre aceste linkuri în browser',
    other: 'Deschide unul dintre aceste linkuri în browser',
  );
  @override
  String get requests => 'Cereri';
  @override
  String get noRequests => 'Nicio cerere încă.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Acceptă automat cererile';
  @override
  String get requirePin => 'Solicită cod PIN';
  @override
  String pinHint({required Object pin}) => 'Cod PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze folosește un certificat autosemnat. Browserul îți poate cere să îl confirmi.';
  @override
  String pendingRequests({required Object n}) => 'Cereri în așteptare: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ro extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Primește prin link';
}

// Path: aboutPage
class _Translations$aboutPage$ro extends Translations$aboutPage$en {
  _Translations$aboutPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Despre Kaze';
  @override
  List<String> get description => [
    'Cu Kaze poți trimite fișiere, dosare și text între dispozitive din aceeași rețea locală. Nu ai nevoie de cont sau de conexiune la internet.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Contribuitori';
  @override
  String get packagers => 'Responsabili de pachete';
  @override
  String get translators => 'Traducători';
  @override
  String get licenses => 'Licențe open-source';
  @override
  String get diagnostics => 'Diagnosticare';
  @override
  String get project => 'Kaze pe GitHub';
  @override
  String get credits => 'Mulțumiri echipei LocalSend';
}

// Path: donationPage
class _Translations$donationPage$ro extends Translations$donationPage$en {
  _Translations$donationPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donează';
  @override
  String get info => 'LocalSend este gratuit, open-source și fără reclame. Dacă îți place aplicația, poți susține dezvoltarea cu o donație.';
  @override
  String donate({required Object amount}) => 'Donează ${amount}';
  @override
  String get thanks => 'Îți mulțumim foarte mult!';
  @override
  String get restore => 'Restabilește achiziția';
}

// Path: diagnostics
class _Translations$diagnostics$ro extends Translations$diagnostics$en {
  _Translations$diagnostics$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Mod de depanare';
  @override
  String get portableMode => 'Mod portabil';
  @override
  String get executable => 'Calea fișierului executabil';
  @override
  String get workingDirectory => 'Director de lucru';
  @override
  String get settingsPath => 'Fișier de setări';
  @override
  String get arguments => 'Argumente de pornire';
  @override
  String get discovery => 'Descoperirea dispozitivelor';
  @override
  String get httpLogs => 'Jurnale HTTP';
  @override
  String get copyLogs => 'Copiază toate jurnalele';
  @override
  String get clearLogs => 'Șterge jurnalele';
  @override
  String get clearSettings => 'Șterge setările';
  @override
  String get clearWarning => 'Preferințele, favoritele, istoricul și identitatea dispozitivului vor fi șterse. Apoi repornește Kaze.';
  @override
  String get resetIdentity => 'Resetează identitatea dispozitivului';
  @override
  String get resetWarning => 'Kaze va crea o nouă identitate pentru acest dispozitiv. Celelalte dispozitive vor trebui să o verifice din nou.';
  @override
  String get fingerprint => 'Amprenta certificatului (SHA-256)';
  @override
  String get certificate => 'Certificat';
  @override
  String get publicKey => 'Cheie publică';
}

// Path: changelogPage
class _Translations$changelogPage$ro extends Translations$changelogPage$en {
  _Translations$changelogPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Nu s-a putut încărca jurnalul modificărilor.';
  @override
  String get translation => 'Traduceri';
  @override
  String get mobile => 'Dispozitive mobile';
  @override
  String get desktop => 'Calculatoare';
  @override
  String get breaking => 'Modificare incompatibilă';
  @override
  String get other => 'Alte modificări';
  @override
  String get fixes => 'Remedieri de erori';
  @override
  String get performance => 'Performanță';
  @override
  String get security => 'Securitate';
  @override
  String get features => 'Funcții noi';
  @override
  String get title => 'Jurnalul modificărilor';
  @override
  String get preview => 'Versiune preliminară Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'În Explorer, alege dosarul în care vrei să primești următorul lot de fișiere.',
      'Partajează conținut dintr-o aplicație Android sau alege fișiere în Kaze și trimite-le pe mai multe dispozitive.',
      'Kaze păstrează data și ora inițiale ale modificării fișierului dacă sursa și destinația permit acest lucru.',
    ],
    '0.1.0-beta.1': [
      'Dispozitivele favorite rămân vizibile și când sunt offline. Fișierele sunt trimise doar către dispozitivele selectate care sunt online.',
      'Când te conectezi prin adresa IP, selectează steaua pentru a verifica dispozitivul și a-l adăuga la favorite.',
      'Pe telefon sau tabletă, atinge săgeata de lângă destinatar pentru a schimba dispozitivul fără a pierde selecția de fișiere.',
      'Dacă unele fișiere partajate nu pot fi deschise, Kaze te anunță. Celelalte rămân pregătite pentru trimitere.',
    ],
    '0.1.0-alpha.8': [
      'Pe telefon, atinge pictograma dispozitivului din partea de sus pentru a vedea detaliile rețelei sau pentru a activa ori dezactiva primirea.',
      'Pe fiecare dispozitiv, deschide detaliile celuilalt și activează „Sincronizează clipboardul”. Trimite text sau fișiere acceptate prin „Clipboard”, apoi lipește-le pe celălalt dispozitiv. Simpla copiere nu trimite nimic.',
      'În Windows, poți verifica sau anula alegerea dosarului pentru următorul lot din meniul de primire. Dosarul implicit rămâne neschimbat.',
      'Deschide un transfer din istoric pentru a vedea ce fișiere au ajuns, chiar dacă transferul a fost anulat sau a ajuns doar o parte din lot.',
      'Dacă un transfer eșuează, Kaze îți explică ce s-a întâmplat și ce poți face în continuare.',
      'Descarcă utilitarul independent Kaze CLI pentru Windows, macOS sau Linux ca să trimiți fișiere, dosare și text din terminal.',
    ],
    '0.1.0-alpha.7': [
      'Pe tabletele cu un singur panou, alege fișiere și conținut media deasupra listei de dispozitive. Dispozitivele din apropiere apar sub comenzi pe măsură ce devin disponibile.',
      'În vizualizarea cu două panouri, atinge rândul unui dispozitiv pentru a-l selecta. Folosește steluța pentru a gestiona favoritele și butonul de informații pentru a vedea detaliile.',
      'Pe o tabletă cu două panouri, atinge „Trimite” înainte de a selecta un dispozitiv. În panoul destinatarilor, alege unul sau mai multe dispozitive sau închide panoul pentru a păstra ciorna.',
      'Fișierele și destinatarii selectați se păstrează când rotești tableta, chiar dacă lista de favorite este deschisă.',
    ],
    '0.1.0-alpha.6': [
      'Pe calculator, dă clic pe „Trimite” și alege unul sau mai multe dispozitive. Dacă sunt deja selectate, transferul începe imediat. Kaze reține selecția pentru următorul lot.',
      'Pe calculator, dă clic pe rândul dispozitivului pentru a-l selecta. Cu steluța și butonul de informații poți gestiona favoritele sau vedea detaliile fără a schimba selecția.',
      'Detaliile dispozitivului, istoricul și setările folosesc aceleași tranziții între pagini și respectă opțiunea sistemului de reducere a animațiilor.',
      'Urmărește progresul fiecărui fișier în timpul transferului. După ce închizi rezultatele, selecția netrimisă se păstrează.',
      'Deschide un transfer din istoric pentru a vedea fișierele acestuia. Înregistrările mai vechi ale primirilor fără număr de lot apar separat.',
      'Pe Android, poți salva fișierele primite în dosarul de sistem Descărcări. Fotografiile partajate din galerie își păstrează data și ora modificării, dacă sunt disponibile.',
      'Folosind linkul partajat, poți descărca fișierele selectate sau întregul lot ca arhivă ZIP.',
      'Alege pachetul APK potrivit dispozitivului tău Android pentru a descărca o actualizare mai mică.',
    ],
    '0.1.0-alpha.5': [
      'Pe calculator și pe telefon, caută noua pictogramă cu veverița dungată.',
      'Încearcă noua paletă de nuanțe castanii în modul luminos sau întunecat. În Setări → Culoare, alege Kaze în locul culorilor sistemului sau al celor personalizate.',
      'Pe Android, veverița apare și pe pictogramele tematice, în setările rapide și în notificările despre transferuri.',
      'În macOS, rezultatul anterior dispare de pe pictograma din Dock când închizi un transfer sau începi altul.',
    ],
    '0.1.0-alpha.4': [
      'Pe telefon, în modul peisaj, fișierele și dispozitivele din apropiere apar alături. Butonul de trimitere rămâne la îndemână când derulezi lista de fișiere.',
      'Poți roti tableta sau redimensiona vizualizarea divizată fără a pierde selecția de fișiere și dispozitive. Ferestrele late afișează două panouri.',
      'Poți derula fotografiile partajate din Android în timp ce miniaturile se încarcă în fundal.',
      'Când închizi panoul de partajare, nu mai apare pentru o clipă alt dispozitiv sau un ecran gol în Kaze.',
      'Când verifici fișierele primite, și numele lungi rămân pe un singur rând.',
    ],
    '0.1.0-alpha.3': [
      'Pe ecranul de transferuri poți urmări progresul și deschide dosarul de destinație din rândul dispozitivului.',
      'Verifică fișierele, mesajele și linkurile primite fără a părăsi ecranul de transferuri. La final, revii la selecția anterioară.',
      'Când partajezi din altă aplicație Android, aplicația inițială rămâne vizibilă în spatele panoului Kaze.',
      'În Explorer, găsești Kaze în meniul „Trimitere la”.',
    ],
    '0.1.0-alpha.2': [
      'Pe calculator, poți redimensiona, maximiza sau restaura fereastra. Dispozitivele din apropiere și fișierele selectate rămân afișate alături.',
      'În setări, activează „Reține dimensiunea și poziția ferestrei”. Kaze se va redeschide la ultima dimensiune a ferestrei în modul normal.',
    ],
    '0.1.0-alpha.1': [
      'Trimite fișiere de pe calculator sau alege un dosar pentru următorul lot de fișiere primite.',
      'Partajează dintr-o aplicație de pe telefon, verifică selecția și alege unul sau mai multe dispozitive.',
      'Data și ora inițiale ale modificării se păstrează dacă sursa și destinația permit acest lucru.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ro extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Noutăți în ${version}';
  @override
  late final _Translations$whatsNewPage$changes$ro changes = _Translations$whatsNewPage$changes$ro._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ro extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Adorabilă',
    'Frumoasă',
    'Mare',
    'Strălucitoare',
    'Curată',
    'Deșteaptă',
    'Cool',
    'Drăguță',
    'Vicleană',
    'Determinantă',
    'Energică',
    'Eficientă',
    'Fantastică',
    'Repede',
    'Bine',
    'Sănătoasă',
    'Proaspătă',
    'Bună',
    'Superbă',
    'Grozavă',
    'Coaptă',
    'Fierbinte',
    'Amabilă',
    'Iubitoare',
    'Mistică',
    'îngrijită',
    'Plăcută',
    'Răbdătoare',
    'Frumușică',
    'Puternică',
    'Delicioasă',
    'Secretă',
    'Inteligentă',
    'Solidă',
    'Specială',
    'Strategică',
    'Aromată',
    'Înțeleaptă',
  ];
  @override
  List<String> get fruits => [
    'Caisă',
    'Gutuie',
    'Banană',
    'Mură',
    'Nucă',
    'Afină',
    'Vișină',
    'Cireașă',
    'Lămâie',
    'Salată',
    'Fasole',
    'Conopidă',
    'Ciupercă',
    'Ceapă',
    'Portocală',
    'Piersică',
    'Pară',
    'Varză',
    'Mazăre',
    'Prună',
    'Rodie',
    'Zmeură',
    'Căpșună',
    'Roșie',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class _Translations$dialogs$ro extends Translations$dialogs$en {
  _Translations$dialogs$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ro addFile = _Translations$dialogs$addFile$ro._(_root);
  @override
  late final _Translations$dialogs$openFile$ro openFile = _Translations$dialogs$openFile$ro._(_root);
  @override
  late final _Translations$dialogs$addressInput$ro addressInput = _Translations$dialogs$addressInput$ro._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ro cancelSession = _Translations$dialogs$cancelSession$ro._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ro cannotOpenFile = _Translations$dialogs$cannotOpenFile$ro._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ro encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ro._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ro errorDialog = _Translations$dialogs$errorDialog$ro._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ro favoriteDialog = _Translations$dialogs$favoriteDialog$ro._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ro favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ro._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ro favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ro._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ro fileInfo = _Translations$dialogs$fileInfo$ro._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ro fileNameInput = _Translations$dialogs$fileNameInput$ro._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ro historyClearDialog = _Translations$dialogs$historyClearDialog$ro._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ro localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ro._(_root);
  @override
  late final _Translations$dialogs$messageInput$ro messageInput = _Translations$dialogs$messageInput$ro._(_root);
  @override
  late final _Translations$dialogs$noFiles$ro noFiles = _Translations$dialogs$noFiles$ro._(_root);
  @override
  late final _Translations$dialogs$noPermission$ro noPermission = _Translations$dialogs$noPermission$ro._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ro notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ro._(_root);
  @override
  late final _Translations$dialogs$qr$ro qr = _Translations$dialogs$qr$ro._(_root);
  @override
  late final _Translations$dialogs$quickActions$ro quickActions = _Translations$dialogs$quickActions$ro._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ro quickSaveNotice = _Translations$dialogs$quickSaveNotice$ro._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ro quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ro._(_root);
  @override
  late final _Translations$dialogs$pin$ro pin = _Translations$dialogs$pin$ro._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ro sendModeHelp = _Translations$dialogs$sendModeHelp$ro._(_root);
  @override
  late final _Translations$dialogs$zoom$ro zoom = _Translations$dialogs$zoom$ro._(_root);
}

// Path: sanitization
class _Translations$sanitization$ro extends Translations$sanitization$en {
  _Translations$sanitization$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Numele fișierului nu poate fi gol';
  @override
  String get invalid => 'Numele fișierului conține caractere greșite';
}

// Path: tray
class _Translations$tray$ro extends Translations$tray$en {
  _Translations$tray$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Închide Kaze';
  @override
  String get closeWindows => 'Ieșire';
}

// Path: web
class _Translations$web$ro extends Translations$web$en {
  _Translations$web$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Introdu codul PIN';
  @override
  String get invalidPin => 'Cod PIN incorect';
  @override
  String get tooManyAttempts => 'Prea multe încercări';
  @override
  String get rejected => 'Respins';
  @override
  String get files => 'Fișiere';
  @override
  String get fileName => 'Numele fișierului';
  @override
  String get size => 'Dimensiune';
}

// Path: assetPicker
class _Translations$assetPicker$ro extends Translations$assetPicker$en {
  _Translations$assetPicker$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Confirmă';
  @override
  String get cancel => 'Anulează';
  @override
  String get edit => 'Editează';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Eroare la încărcare';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Previzualizare';
  @override
  String get select => 'Selectează';
  @override
  String get emptyList => 'Listă goală';
  @override
  String get unSupportedAssetType => 'Tip de fișier neacceptat.';
  @override
  String get unableToAccessAll => 'Nu se pot accesa toate fișierele de pe dispozitiv';
  @override
  String get viewingLimitedAssetsTip => 'Sunt vizibile doar fișierele și albumele la care aplicația are acces.';
  @override
  String get changeAccessibleLimitedAssets => 'Atinge pentru a schimba lista fișierelor accesibile';
  @override
  String get accessAllTip =>
      'Aplicația are acces doar la unele fișiere de pe dispozitiv. Accesează setările de sistem și permite aplicației să acceseze toate fișierele media de pe dispozitiv.';
  @override
  String get goToSystemSettings => 'Accesează setările sistemului';
  @override
  String get accessLimitedAssets => 'Continuă cu acces limitat';
  @override
  String get accessiblePathName => 'Fișiere accesibile';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Imagine';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Alte fișiere media';
  @override
  String get sActionPlayHint => 'redare';
  @override
  String get sActionPreviewHint => 'previzualizare';
  @override
  String get sActionSelectHint => 'selectează';
  @override
  String get sActionSwitchPathLabel => 'schimbă calea';
  @override
  String get sActionUseCameraHint => 'folosește camera';
  @override
  String get sNameDurationLabel => 'durată';
  @override
  String get sUnitAssetCountLabel => 'număr';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ro extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Numele dispozitivului:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ro extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Întreabă de fiecare dată';
  @override
  String get favorites => 'Doar favoritele';
  @override
  String get on => 'Toate dispozitivele';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ro extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Alege conținutul';
  @override
  String get contentHint => 'Fișiere, dosare, fotografii sau text';
  @override
  String get receiverOff => 'Primire dezactivată';
  @override
  String get stoppingReceiver => 'Se oprește primirea';
  @override
  String get receiverInUse => 'Poți schimba această setare după încheierea transferurilor și a partajării.';
  @override
  String get receiverChanged => 'Starea primirii s-a schimbat. Verific-o și încearcă din nou.';
  @override
  String get receiverStopFailed => 'Nu s-a putut confirma oprirea primirii.';
  @override
  String selected({required Object n}) => 'Selectate: ${n}';
  @override
  String get clear => 'Golește';
  @override
  String get cleared => 'Selecția a fost golită';
  @override
  String get undo => 'Anulează';
  @override
  String get newDevice => 'Adaugă un dispozitiv';
  @override
  String get to => 'Destinatari';
  @override
  String several({required Object n}) => 'Trimite pe dispozitive (${n})';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Răsfoiește fișierele';
  @override
  String get browseHint => 'Selectează mai multe fișiere în selectorul de sistem';
  @override
  String get folder => 'Alege un dosar';
  @override
  String get folderHint => 'Include fișierele din subdosare';
  @override
  String get emptyFolder => 'Acest dosar nu conține fișiere de trimis.';
  @override
  String get receive => 'Primești fișierele?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ro extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Gata de trimis';
  @override
  String get empty => 'Nimic selectat încă';
  @override
  String pasteHint({required Object shortcut}) => 'Apasă ${shortcut} pentru a lipi fișiere, imagini sau text';
  @override
  String get remove => 'Elimină din selecție';
  @override
  String get clear => 'Golește selecția';
  @override
  String get title => 'Selecție';
  @override
  String files({required Object files}) => 'Fișiere selectate: ${files}';
  @override
  String size({required Object size}) => 'Dimensiune: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ro extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Cameră';
  @override
  String get albums => 'Albume';
  @override
  String get images => 'Imagini';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Videoclipuri';
  @override
  String get otherFiles => 'Alte fișiere';
  @override
  String get file => 'Fișier';
  @override
  String get folder => 'Dosar';
  @override
  String get media => 'Media';
  @override
  String get text => 'Text';
  @override
  String get app => 'Aplicație';
  @override
  String get clipboard => 'Clipboard';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ro extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Un singur destinatar';
  @override
  String get multiple => 'Mai mulți destinatari';
  @override
  String get link => 'Partajează prin link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ro extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'General';
  @override
  String get brightness => 'Temă';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ro brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ro._(
    _root,
  );
  @override
  String get color => 'Culoare';
  @override
  late final _Translations$settingsTab$general$colorOptions$ro colorOptions = _Translations$settingsTab$general$colorOptions$ro._(_root);
  @override
  String get language => 'Limbă';
  @override
  late final _Translations$settingsTab$general$languageOptions$ro languageOptions = _Translations$settingsTab$general$languageOptions$ro._(_root);
  @override
  String get saveWindowPlacement => 'Salvează poziția ferestrei la ieșire';
  @override
  String get saveWindowPlacementWindows => 'Reține dimensiunea și poziția ferestrei';
  @override
  String get alwaysOnTop => 'Mereu deasupra';
  @override
  String get alwaysOnTopUnavailable => 'Neacceptat pe Wayland';
  @override
  String get minimizeToTray => 'La închidere, minimizează în zona de notificări sau în bara de meniu';
  @override
  String get launchAtStartup => 'Pornire automată după autentificare';
  @override
  String get launchMinimized => 'Ascunde fereastra la pornirea automată';
  @override
  String get showInContextMenu => 'Afișează Kaze în meniurile din Explorer';
  @override
  String get contextMenuHint =>
      'Dă clic dreapta pe fișiere și alege Trimitere la → Kaze. Pentru a primi fișiere într-un dosar, dă clic dreapta într-un spațiu liber din acel dosar.';
  @override
  String get softwareRendering => 'Randare software';
  @override
  String get softwareRenderingDescription =>
      'Folosește dacă fereastra rămâne goală, are erori grafice sau se închide la pornire. Se aplică după repornire.';
  @override
  String get animations => 'Animații';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ro extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Primire';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Finalizează automat transferul';
  @override
  String get destination => 'Salvează în dosar';
  @override
  String get downloads => 'Descărcări';
  @override
  String get saveToGallery => 'Salvează fișierele media în galerie';
  @override
  String get saveToHistory => 'Salvează în istoric';
  @override
  String get verifyChecksums => 'Verifică sumele de control la primirea fișierelor';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ro extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Trimitere';
  @override
  String get shareViaLinkAutoAccept => 'Acceptă automat cererile la partajarea prin link';
  @override
  String get createChecksums => 'Creează sume de control la trimiterea fișierelor';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ro extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rețea';
  @override
  String get needRestart => 'Repornește primirea pentru a aplica modificările';
  @override
  String get server => 'Primirea fișierelor';
  @override
  String get alias => 'Numele dispozitivului';
  @override
  String get deviceType => 'Tipul dispozitivului';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ro deviceTypes = _Translations$settingsTab$network$deviceTypes$ro._(_root);
  @override
  String get deviceModel => 'Modelul dispozitivului';
  @override
  String get port => 'Port';
  @override
  String get network => 'Rețea';
  @override
  late final _Translations$settingsTab$network$networkOptions$ro networkOptions = _Translations$settingsTab$network$networkOptions$ro._(_root);
  @override
  String get discoveryTimeout => 'Timp maxim de căutare (ms)';
  @override
  String get invalidTimeout => 'Introdu un număr întreg pozitiv de milisecunde.';
  @override
  String get useSystemName => 'Folosește numele sistemului';
  @override
  String get generateRandomAlias => 'Generează un nume de dispozitiv';
  @override
  String portWarning({required Object defaultPort}) =>
      'Dacă folosești un port personalizat, alte dispozitive s-ar putea să nu îl găsească pe acesta. Port implicit: ${defaultPort}.';
  @override
  String get encryption => 'Criptare';
  @override
  String get multicastGroup => 'Adresă multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Dacă folosești o adresă multicast personalizată, alte dispozitive s-ar putea să nu îl găsească pe acesta. Adresă implicită: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ro extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Altele';
  @override
  String get support => 'Susține LocalSend';
  @override
  String get donate => 'Donează';
  @override
  String get privacyPolicy => 'Politica de confidențialitate';
  @override
  String get termsOfUse => 'Termeni de utilizare';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ro extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Operația nu s-a putut finaliza. Verifică permisiunile sau consultă manual setările paravanului de protecție.';
  @override
  String confirm({required Object port}) =>
      'Aceste reguli permit conexiuni TCP și UDP de intrare pe portul ${port} în toate profilurile de rețea. Windows va solicita drepturi de administrator.';
  @override
  String get preview => 'Vezi comenzile pentru paravanul de protecție';
  @override
  String get symptom => 'Pot trimite, dar nu pot primi';
  @override
  String solution({required Object port}) =>
      'Verifică dacă paravanul de protecție permite aplicației Kaze conexiuni TCP și UDP de intrare pe portul ${port}.';
  @override
  String get openFirewall => 'Deschide setările paravanului de protecție';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ro extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nu găsesc un dispozitiv';
  @override
  String get solution =>
      'Conectează ambele dispozitive la aceeași rețea locală. Compară portul, adresa multicast și setările de criptare. Din lista de dispozitive te poți conecta și prin adresa IP.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ro extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Niciun dispozitiv nu se poate conecta';
  @override
  String get solution =>
      'Verifică dacă primirea este activată pe ambele dispozitive. Unele rețele pentru oaspeți izolează dispozitivele. Încearcă o rețea care le permite să comunice.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ro extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Deschide fișierul';
  @override
  String get showInFolder => 'Afișează în dosar';
  @override
  String get info => 'Informații';
  @override
  String get deleteFromHistory => 'Șterge din istoric';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ro extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nume';
  @override
  String get version => 'Versiune';
  @override
  String protocol({required Object version}) => 'Protocol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ro extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detaliile conexiunii';
  @override
  String get copy => 'Copiază adresa și portul';
  @override
  String get encrypted => 'Conexiune criptată';
  @override
  String get unencrypted => 'Conexiune necriptată';
  @override
  String get mixed => 'Unele adrese nu folosesc criptarea';
  @override
  String get unavailable => 'Nicio adresă locală disponibilă';
  @override
  String get you => 'Tu';
  @override
  String get outgoing => 'De pe acest dispozitiv';
  @override
  String get incoming => 'De pe celălalt dispozitiv';
  @override
  String get unreachable => 'Nu s-a putut stabili conexiunea la nicio adresă';
  @override
  String get works => 'Funcționează';
  @override
  String get notTested => 'Netestat';
  @override
  String get failed => 'Eșuat';
  @override
  String get notSeen => 'Nedetectat';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ro extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Istoricul conexiunilor';
  @override
  String get empty => 'Încă nu s-a înregistrat nicio conexiune.';
  @override
  String get refresh => 'Actualizează istoricul';
  @override
  String get copy => 'Copiază istoricul conexiunilor';
  @override
  String outbound({required Object protocol, required Object host}) => 'Contactat prin ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Nu a putut fi contactat prin ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Celălalt dispozitiv s-a conectat prin ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Anunț multicast primit (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ro extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ro title = _Translations$progressPage$total$title$ro._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fișiere: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Dimensiune: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Viteză: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ro extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ro'))(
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
class _Translations$whatsNewPage$changes$ro extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ro v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ro._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ro extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Adaugă la selecție';
  @override
  String get content => 'Ce vrei să adaugi?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ro extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Deschide fișierul';
  @override
  String get content => 'Vrei să deschizi fișierul primit?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ro extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Conectare la un dispozitiv';
  @override
  String get hashtag => 'Cod #';
  @override
  String get ip => 'Adresă IP';
  @override
  String get recentlyUsed => 'Folosit recent: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ro extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oprești transferul?';
  @override
  String get content => 'Fișierele al căror transfer nu s-a încheiat vor trebui trimise din nou.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ro extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nu se poate deschide fișierul';
  @override
  String content({required Object file}) => 'Verifică dacă fișierul „${file}” a fost mutat, redenumit sau șters.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ro extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Criptare dezactivată';
  @override
  String get content => 'Când criptarea este dezactivată, transferurile folosesc o conexiune HTTP necriptată.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ro extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ro extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favorite';
  @override
  String get noFavorites => 'Încă nu sunt dispozitive favorite.';
  @override
  String get addFavorite => 'Adaugă';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ro extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Elimină din favorite';
  @override
  String content({required Object name}) => 'Elimini „${name}” din favorite?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ro extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Acest dispozitiv este deja în favorite. Salvează pentru a-i actualiza detaliile.';
  @override
  String get titleAdd => 'Adaugă la favorite';
  @override
  String get titleEdit => 'Editează dispozitivul favorit';
  @override
  String get name => 'Numele dispozitivului';
  @override
  String get auto => '(automat)';
  @override
  String get ip => 'Adresă IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Introdu un număr întreg între 1 și 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ro extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informații despre fișier';
  @override
  String get fileName => 'Numele fișierului:';
  @override
  String get path => 'Calea:';
  @override
  String get size => 'Dimensiune:';
  @override
  String get sender => 'Expeditor:';
  @override
  String get time => 'Timp:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ro extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Redenumește fișierul';
  @override
  String original({required Object original}) => 'Nume inițial: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ro extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Șterge istoricul';
  @override
  String get content => 'Ștergi întregul istoric?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ro extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nu s-au putut deschide setările. Verifică manual permisiunile aplicației Kaze.';
  @override
  String get title => 'Permite accesul la rețeaua locală';
  @override
  String get description =>
      'Pentru a găsi dispozitive din apropiere și a transfera fișiere, permite aplicației Kaze să acceseze rețeaua locală în setările sistemului.';
  @override
  String get gotoSettings => 'Deschide setările';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ro extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Scrie un mesaj';
  @override
  String get multiline => 'Mai multe rânduri';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ro extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Niciun fișier selectat';
  @override
  String get content => 'Selectează cel puțin un fișier.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ro extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fără permisiune';
  @override
  String get content => 'Acces refuzat. Verifică permisiunile aplicației Kaze în setări.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ro extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nu este disponibil';
  @override
  String get content => 'Această funcție este disponibilă doar pe:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ro extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cod QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ro extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Redenumire în lot';
  @override
  String get counter => 'Numerotare';
  @override
  String get prefix => 'Prefixul numelui';
  @override
  String get padZero => 'Adaugă zerouri la început';
  @override
  String get sortBeforeCount => 'Sortează mai întâi după nume';
  @override
  String get random => 'Aleatoriu';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ro extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Oricine din această rețea îți poate trimite fișiere fără să îți ceară acordul.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ro extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze va accepta automat fișierele de pe dispozitivele favorite.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ro extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Oricine deschide linkul de descărcare va trebui să introducă acest cod PIN.';
  @override
  String get receiveHint => 'Expeditorii vor avea nevoie de acest cod PIN pentru a trimite fișiere pe acest dispozitiv.';
  @override
  String get field => 'Cod PIN';
  @override
  String get retry => 'Cod PIN incorect. Încearcă din nou.';
  @override
  String get setTitle => 'Setează codul PIN';
  @override
  String get title => 'Introdu codul PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ro extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Moduri de trimitere';
  @override
  String get single => 'Trimite fișierele pe un singur dispozitiv și golește selecția la finalul transferului.';
  @override
  String get multiple => 'Păstrează selecția pentru a putea trimite fișierele și pe alte dispozitive.';
  @override
  String get link => 'Partajează un link pentru ca alte persoane din aceeași rețea să poată descărca fișierele selectate în browser.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ro extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mărește linkul';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ro extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Ca în sistem';
  @override
  String get dark => 'Întunecată';
  @override
  String get light => 'Luminoasă';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ro extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Ca în sistem';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalizată';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ro extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Ca în sistem';
  @override
  String get search => 'Caută o limbă';
  @override
  String get noResults => 'Nicio limbă găsită';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ro extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Dispozitiv mobil';
  @override
  String get desktop => 'Calculator';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Linie de comandă';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ro extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Toate';
  @override
  String get filtered => 'Filtrate';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ro extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progres total (${time})';
  @override
  String get finishedError => 'Finalizat cu eroare';
  @override
  String get canceledSender => 'Anulat de expeditor';
  @override
  String get canceledReceiver => 'Anulat de către destinatar';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ro extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ro._(TranslationsRo root) : this._root = root, super.internal(root);

  final TranslationsRo _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Criptarea nu mai încetinește transferurile. A fost reactivată pe acest dispozitiv dacă o dezactivaserăți înainte.',
    'Cererile de la favorite sunt acum acceptate automat. Această opțiune este activată implicit și poate fi dezactivată din setări.',
    'Pe Android, transferurile continuă cât timp aplicația este în fundal sau ecranul este stins. Pe iOS, aplicația trebuie în continuare să rămână în prim-plan.',
  ];
}
