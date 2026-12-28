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
class TranslationsSl extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsSl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.sl,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <sl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsSl _root = this; // ignore: unused_field

  @override
  TranslationsSl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$sl safety = _Translations$safety$sl._(_root);
  @override
  late final _Translations$failures$sl failures = _Translations$failures$sl._(_root);
  @override
  late final _Translations$general$sl general = _Translations$general$sl._(_root);
  @override
  late final _Translations$receiveTab$sl receiveTab = _Translations$receiveTab$sl._(_root);
  @override
  late final _Translations$favoriteDevices$sl favoriteDevices = _Translations$favoriteDevices$sl._(_root);
  @override
  late final _Translations$sendTab$sl sendTab = _Translations$sendTab$sl._(_root);
  @override
  late final _Translations$settingsTab$sl settingsTab = _Translations$settingsTab$sl._(_root);
  @override
  late final _Translations$troubleshootPage$sl troubleshootPage = _Translations$troubleshootPage$sl._(_root);
  @override
  late final _Translations$networkInterfacesPage$sl networkInterfacesPage = _Translations$networkInterfacesPage$sl._(_root);
  @override
  late final _Translations$receiveHistoryPage$sl receiveHistoryPage = _Translations$receiveHistoryPage$sl._(_root);
  @override
  late final _Translations$apkPickerPage$sl apkPickerPage = _Translations$apkPickerPage$sl._(_root);
  @override
  late final _Translations$deviceDetailsPage$sl deviceDetailsPage = _Translations$deviceDetailsPage$sl._(_root);
  @override
  late final _Translations$verifyPage$sl verifyPage = _Translations$verifyPage$sl._(_root);
  @override
  late final _Translations$receivePage$sl receivePage = _Translations$receivePage$sl._(_root);
  @override
  late final _Translations$receiveOptionsPage$sl receiveOptionsPage = _Translations$receiveOptionsPage$sl._(_root);
  @override
  late final _Translations$sendPage$sl sendPage = _Translations$sendPage$sl._(_root);
  @override
  late final _Translations$progressPage$sl progressPage = _Translations$progressPage$sl._(_root);
  @override
  late final _Translations$webSharePage$sl webSharePage = _Translations$webSharePage$sl._(_root);
  @override
  late final _Translations$webReceivePage$sl webReceivePage = _Translations$webReceivePage$sl._(_root);
  @override
  late final _Translations$aboutPage$sl aboutPage = _Translations$aboutPage$sl._(_root);
  @override
  late final _Translations$donationPage$sl donationPage = _Translations$donationPage$sl._(_root);
  @override
  late final _Translations$diagnostics$sl diagnostics = _Translations$diagnostics$sl._(_root);
  @override
  late final _Translations$changelogPage$sl changelogPage = _Translations$changelogPage$sl._(_root);
  @override
  late final _Translations$whatsNewPage$sl whatsNewPage = _Translations$whatsNewPage$sl._(_root);
  @override
  late final _Translations$aliasGenerator$sl aliasGenerator = _Translations$aliasGenerator$sl._(_root);
  @override
  late final _Translations$dialogs$sl dialogs = _Translations$dialogs$sl._(_root);
  @override
  late final _Translations$sanitization$sl sanitization = _Translations$sanitization$sl._(_root);
  @override
  late final _Translations$tray$sl tray = _Translations$tray$sl._(_root);
  @override
  late final _Translations$web$sl web = _Translations$web$sl._(_root);
  @override
  late final _Translations$assetPicker$sl assetPicker = _Translations$assetPicker$sl._(_root);
}

// Path: safety
class _Translations$safety$sl extends Translations$safety$en {
  _Translations$safety$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Nepreverjena naprava';
  @override
  String get review => 'Pred sprejemom preverite vir';
  @override
  String get manual => 'Odprite v upravljalniku datotek';
  @override
  String get manualHint => 'Kaze je datoteko shranil, vendar je ne bo zagnal. Preden jo odprete, preverite njeno ime in vir.';
}

// Path: failures
class _Translations$failures$sl extends Translations$failures$en {
  _Translations$failures$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Zgodovine ni bilo mogoče posodobiti. Poskusite znova.';
  @override
  String get deviceName => 'Imena naprave ni bilo mogoče pridobiti. Vnesite ga ali ustvarite novega.';
  @override
  String get setting => 'Nastavitve ni bilo mogoče shraniti. Poskusite znova.';
  @override
  String get pinLimit => 'Prejemnika prosite, naj preveri PIN in znova zažene prejemanje. Nato poskusite poslati znova.';
  @override
  String get clipboardRead => 'Vsebine odložišča ni bilo mogoče prebrati. Znova kopirajte element in poskusite še enkrat.';
  @override
  String get clipboardWrite => 'Odložišča ni bilo mogoče posodobiti';
  @override
  String get clipboardWriteHint => 'Kaze je vsebino prejel. Kopirajte jo neposredno iz prenosa.';
  @override
  String get clipboardRevoked => 'Sinhronizacija odložišča s to napravo je izklopljena. Za običajno pošiljanje začnite nov prenos.';
  @override
  String get clipboardMissing => 'Kopirana datoteka ni več na voljo. Kopirajte jo znova.';
  @override
  String get unreachable => 'Povezava s prejemnikovo napravo ni mogoča';
  @override
  String get unreachableHint => 'Obe napravi povežite z istim omrežjem. V drugi napravi odprite Kaze in vklopite prejemanje.';
  @override
  String get address => 'Povezava s to napravo ni mogoča';
  @override
  String get addressHint => 'Preverite naslov in vrata ter se prepričajte, da je v drugi napravi vklopljeno prejemanje.';
  @override
  String get localAddress => 'Ta naslov pripada tej napravi';
  @override
  String get localAddressHint => 'Vnesite naslov naprave, s katero se želite povezati.';
  @override
  String get identity => 'Identitete naprave ni bilo mogoče preveriti';
  @override
  String get identityHint => 'Z drugo osebo primerjajte podatke o napravi in nato napravo znova izberite.';
  @override
  String get timeout => 'Čas za vzpostavitev povezave je potekel';
  @override
  String get timeoutHint => 'Preverite povezavo v obeh napravah in poskusite znova.';
  @override
  String get interrupted => 'Prenos je prekinjen';
  @override
  String get interruptedHint => 'Preverite, katere datoteke so prispele. Ko se povezava obnovi, lahko pošiljatelj manjkajoče datoteke pošlje znova.';
  @override
  String get busy => 'Prejšnji prenos se še zaključuje';
  @override
  String get busyHint => 'Čez nekaj trenutkov poskusite znova.';
  @override
  String get expired => 'Zahteva je potekla';
  @override
  String get expiredHint => 'Pošiljatelja prosite, naj datoteke znova pošlje.';
  @override
  String get checksum => 'Preverjanje datoteke ni uspelo';
  @override
  String get checksumHint => 'Prejeti podatki se ne ujemajo z izvirno datoteko. Ponovite prenos.';
  @override
  String get storage => 'Premalo prostora v shrambi';
  @override
  String get storageHint => 'Sprostite prostor ali izberite drugo mapo. Nato pošiljatelja prosite, naj znova pošlje manjkajoče datoteke.';
  @override
  String get save => 'Datoteke ni bilo mogoče shraniti';
  @override
  String get saveHint => 'Preverite ciljno mapo in dovoljenje za pisanje. Nato pošiljatelja prosite, naj poskusi znova.';
  @override
  String get unreadable => 'Datoteke ni mogoče prebrati';
  @override
  String get unreadableHint => 'Preverite, ali je datoteka še na istem mestu, in jo znova izberite.';
  @override
  String get send => 'Pošiljanja ni bilo mogoče dokončati';
  @override
  String get sendHint => 'Preverite izbrane datoteke in prejemnikovo napravo ter poskusite znova.';
  @override
  String get receive => 'Prejemanja ni bilo mogoče dokončati';
  @override
  String get receiveHint => 'Preverite ciljno mapo in omrežno povezavo. Nato pošiljatelja prosite, naj poskusi znova.';
  @override
  String get notSent => 'Ni poslano';
  @override
  String get notReceived => 'Ni prejeto';
  @override
  String get unconfirmed => 'Dostave ni bilo mogoče potrditi';
  @override
  String get unconfirmedHint => 'Preden datoteke znova pošljete, preverite, ali so že prispele v drugo napravo.';
  @override
  String get startup => 'Aplikacije Kaze ni bilo mogoče zagnati';
  @override
  String get startupHint => 'Zaprite Kaze in ga znova odprite.';
  @override
  String get receiver => 'Prejemanja ni bilo mogoče zagnati. Preverite nastavitve omrežja in vrat ter poskusite znova.';
  @override
  String get folder => 'Mape ni mogoče odpreti. Preverite, ali je še na istem mestu.';
  @override
  String get gallery => 'Fotografij ni mogoče odpreti. Shranjene elemente si oglejte v galeriji.';
  @override
  String get destination => 'V to mapo ni mogoče shranjevati. Izberite drugo.';
  @override
  String get copy => 'Kopiranje v odložišče ni uspelo. Poskusite znova.';
  @override
  String get openLink => 'Povezave ni mogoče odpreti. Preverite naslov ali ga kopirajte v brskalnik.';
  @override
  String get logs => 'Zgodovine povezav ni mogoče naložiti';
  @override
  String get refreshLogs => 'Osvežitev ni uspela. Prikazani so prejšnji zapisi.';
  @override
  String get shareLink => 'Preverite omrežno povezavo in se prepričajte, da je prejemanje vklopljeno. Nato poskusite znova.';
  @override
  String get share => 'Elementov ni bilo mogoče deliti. Znova izberite datoteke ali napravo.';
  @override
  String get favorite => 'Priljubljenih ni bilo mogoče posodobiti. Poskusite znova.';
  @override
  String get nickname => 'Vzdevka ni bilo mogoče shraniti. Poskusite znova.';
  @override
  String get summary => 'Prenos ni končan';
}

// Path: general
class _Translations$general$sl extends Translations$general$en {
  _Translations$general$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Sprejmi';
  @override
  String get accepted => 'Sprejeto';
  @override
  String get add => 'Dodaj';
  @override
  String get advanced => 'Napredno';
  @override
  String get cancel => 'Prekliči';
  @override
  String get close => 'Zapri';
  @override
  String get confirm => 'Potrdi';
  @override
  String get continueStr => 'Nadaljuj';
  @override
  String get copy => 'Kopiraj';
  @override
  String get copiedToClipboard => 'Kopirano v odložišče';
  @override
  String get decline => 'Zavrni';
  @override
  String get done => 'Končano';
  @override
  String get delete => 'Izbriši';
  @override
  String get edit => 'Uredi';
  @override
  String get error => 'Napaka';
  @override
  String get example => 'Primer';
  @override
  String get files => 'Datoteke';
  @override
  String get finished => 'Končano';
  @override
  String get hide => 'Skrij';
  @override
  String get off => 'Izklopljeno';
  @override
  String get offline => 'Brez povezave';
  @override
  String get on => 'Vklopljeno';
  @override
  String get online => 'Povezano';
  @override
  String get open => 'Odpri';
  @override
  String get queue => 'V čakalni vrsti';
  @override
  String get quickSave => 'Samodejno shranjevanje';
  @override
  String get quickSaveFromFavorites => 'Samodejno shrani iz priljubljenih naprav';
  @override
  String get renamed => 'Preimenovano';
  @override
  String get reset => 'Razveljavi spremembe';
  @override
  String get restart => 'Znova zaženi';
  @override
  String get settings => 'Nastavitve';
  @override
  String get skipped => 'Preskočeno';
  @override
  String get start => 'Začni';
  @override
  String get stop => 'Ustavi';
  @override
  String get save => 'Shrani';
  @override
  String get unchanged => 'Nespremenjeno';
  @override
  String get unknown => 'Neznano';
  @override
  String get noItemInClipboard => 'Odložišče je prazno.';
}

// Path: receiveTab
class _Translations$receiveTab$sl extends Translations$receiveTab$en {
  _Translations$receiveTab$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prejmi';
  @override
  late final _Translations$receiveTab$infoBox$sl infoBox = _Translations$receiveTab$infoBox$sl._(_root);
  @override
  late final _Translations$receiveTab$quickSave$sl quickSave = _Translations$receiveTab$quickSave$sl._(_root);
  @override
  String get link => 'Prejmi prek povezave';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$sl extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Priljubljene naprave';
  @override
  String get other => 'Druge naprave';
  @override
  String get missing => 'Ni najdena';
  @override
  String offlineGroup({required Object n}) => 'Nedosegljive priljubljene naprave (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Povezava z napravami ni uspela (${n})';
  @override
  String get reconnect => 'Znova poveži';
  @override
  String get refresh => 'Znova poišči nedosegljive priljubljene naprave';
  @override
  String get remembered => 'Ob ponovni povezavi bo naprava znova izbrana';
  @override
  String get connect => 'Poveži';
  @override
  String get save => 'Dodaj tudi med priljubljene';
  @override
  String get update => 'Posodobi in izberi';
  @override
  String get removeFavorite => 'Odstrani iz priljubljenih';
  @override
  String get ipRequired => 'Vnesite naslov IP.';
  @override
  String get sticky => 'Ob ponovni povezavi Kaze preveri, ali gre za isto napravo, tudi če spremenite naslov.';
  @override
  String get fullAddress => 'Vnesi celoten naslov IP';
  @override
  String get shortAddress => 'Uporabi le zadnji oktet';
  @override
  String get editAddress => 'Uredi naslov';
  @override
  String get saveAndSelect => 'Shrani in izberi';
  @override
  String get check => 'Preveri napravo';
  @override
  String get checkHint => 'Preden napravo dodate med priljubljene, preverite njeno ime in naslov.';
  @override
  String get updateHint => 'Ta naprava je že med priljubljenimi. Ob posodobitvi naslova se vzdevek ohrani.';
}

// Path: sendTab
class _Translations$sendTab$sl extends Translations$sendTab$en {
  _Translations$sendTab$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Za dodajanje teh elementov ni dovolj prostora. Sprostite prostor v tej napravi in poskusite znova.';
  @override
  String get readFailed => 'Izbranih elementov ni mogoče prebrati. Preverite, ali so še na voljo, in jih znova izberite.';
  @override
  String get mediaFailed => 'Knjižnice fotografij ni mogoče odpreti. Poskusite znova ali izberite datoteko.';
  @override
  late final _Translations$sendTab$mobile$sl mobile = _Translations$sendTab$mobile$sl._(_root);
  @override
  String get ready => 'Pripravljeno za prejemanje';
  @override
  String get startingReceiver => 'Zaganjanje prejemanja';
  @override
  String get replaceContent => 'Zamenjaj izbiro';
  @override
  String get dropToReplace => 'Spustite, da zamenjate trenutno izbiro';
  @override
  String get noDevices => 'V bližini ni naprav';
  @override
  String get chooseDevice => 'Izberi napravo';
  @override
  String get connectByIp => 'Poveži prek IP';
  @override
  String get preparingShare => 'Priprava elementov za deljenje';
  @override
  String get connecting => 'Povezovanje z napravo';
  @override
  String get scanning => 'Iskanje naprav v bližini…';
  @override
  String get discoveryHint => 'V obeh napravah odprite Kaze in ju povežite z istim omrežjem.';
  @override
  String sendTo({required Object device}) => 'Pošlji v ${device}';
  @override
  String get ipSuffix => 'Zadnji oktet';
  @override
  String get dropHere => 'Sem povlecite datoteke ali mape';
  @override
  String get selectFiles => 'Izberi datoteke';
  @override
  String get receiveHere => 'Naslednji paket prejmi tukaj';
  @override
  String get currentBatch => 'Nazadnje prejeto';
  @override
  String get nextBatch => 'Naslednji paket bo shranjen v';
  @override
  String get restoreFolder => 'Uporabi privzeto mapo';
  @override
  String get invalidFolder => 'Za naslednji prenos izberite eno obstoječo mapo.';
  @override
  String get shareFailed => 'Nekaterih datotek v skupni rabi ni bilo mogoče odpreti. Znova jih izberite v aplikaciji Kaze.';
  @override
  String get pickerFailed => 'Sistemskega izbirnika datotek ni bilo mogoče odpreti. Poskusite jih deliti z aplikacijo Kaze iz upravljalnika datotek.';
  @override
  String get unreadableSelection => 'Nekaterih izbranih datotek ni bilo mogoče prebrati. Znova jih izberite.';
  @override
  String get cameraFailed => 'Fotografiranje ni uspelo. Poskusite znova ali izberite fotografijo iz albuma.';
  @override
  String get transfers => 'Prenosi';
  @override
  String get chooseContent => 'Izberite, kaj želite poslati';
  @override
  String get transfer => 'Prenos';
  @override
  String get attribution => 'Kaze temelji na projektu LocalSend. Neodvisno ga vzdržuje Cedarflake.';
  @override
  String get title => 'Pošlji';
  @override
  late final _Translations$sendTab$selection$sl selection = _Translations$sendTab$selection$sl._(_root);
  @override
  late final _Translations$sendTab$picker$sl picker = _Translations$sendTab$picker$sl._(_root);
  @override
  String get shareIntentInfo => 'Lahko uporabite funkcijo »Deli« na vaši mobilni napravi za lažjo izbiro datotek.';
  @override
  String get nearbyDevices => 'Naprave v bližini';
  @override
  String get thisDevice => 'Ta naprava';
  @override
  String get scan => 'Išči naprave';
  @override
  String get manualSending => 'Ročno pošiljanje';
  @override
  String get sendMode => 'Način pošiljanja';
  @override
  late final _Translations$sendTab$sendModes$sl sendModes = _Translations$sendTab$sendModes$sl._(_root);
  @override
  String get sendModeHelp => 'Pojasnilo';
  @override
  String get help => 'Preverite, ali sta obe napravi v istem omrežju.';
  @override
  String get placeItems => 'Postavite elemente za deljenje.';
}

// Path: settingsTab
class _Translations$settingsTab$sl extends Translations$settingsTab$en {
  _Translations$settingsTab$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nastavitve';
  @override
  late final _Translations$settingsTab$general$sl general = _Translations$settingsTab$general$sl._(_root);
  @override
  late final _Translations$settingsTab$receive$sl receive = _Translations$settingsTab$receive$sl._(_root);
  @override
  late final _Translations$settingsTab$send$sl send = _Translations$settingsTab$send$sl._(_root);
  @override
  late final _Translations$settingsTab$network$sl network = _Translations$settingsTab$network$sl._(_root);
  @override
  late final _Translations$settingsTab$other$sl other = _Translations$settingsTab$other$sl._(_root);
  @override
  String get advancedSettings => 'Napredne nastavitve';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$sl extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odpravljanje težav';
  @override
  String get subTitle => 'Primerjajte te nastavitve v obeh napravah.';
  @override
  String get solution => 'Rešitev:';
  @override
  String get fixButton => 'Dovoli dohodne povezave';
  @override
  late final _Translations$troubleshootPage$firewall$sl firewall = _Translations$troubleshootPage$firewall$sl._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$sl noDiscovery = _Translations$troubleshootPage$noDiscovery$sl._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$sl noConnection = _Translations$troubleshootPage$noConnection$sl._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$sl extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Omrežni vmesniki';
  @override
  String get info => 'Kaze privzeto uporablja vsa razpoložljiva omrežja. Izberite tista, ki jih želite izključiti, in znova zaženite prejemanje.';
  @override
  String get preview => 'Predogled';
  @override
  String get whitelist => 'Seznam dovoljenih';
  @override
  String get blacklist => 'Seznam blokiranih';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$sl extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Delno končano';
  @override
  String get timedOut => 'Čas je potekel';
  @override
  String get declined => 'Zavrnjeno';
  @override
  String get withdrawn => 'Umaknjeno';
  @override
  String get canceled => 'Preklicano';
  @override
  String get failed => 'Ni uspelo';
  @override
  String get clipboardFile => 'Datoteka iz odložišča';
  @override
  String get clipboardExpired => 'Datoteka iz odložišča je potekla';
  @override
  String get earlier => 'Starejši zapisi';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
    n,
    one: '${n} element',
    two: '${n} elementa',
    few: '${n} elementi',
    other: '${n} elementov',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
    n,
    one: '${n} prenos',
    two: '${n} prenosa',
    few: '${n} prenosi',
    other: '${n} prenosov',
  );
  @override
  String get title => 'Zgodovina';
  @override
  String get openFolder => 'Odpri mapo';
  @override
  String get deleteHistory => 'Izbriši zgodovino';
  @override
  String get empty => 'Za zdaj ni prenosov';
  @override
  String get hint => 'Tu bodo prikazane poslane in prejete datoteke ter sporočila.';
  @override
  String get disabledHint => 'Če želite beležiti nove prenose, v nastavitvah vklopite možnost »Shrani v zgodovino«.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$sl entryActions = _Translations$receiveHistoryPage$entryActions$sl._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$sl extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikacije (APK)';
  @override
  String get excludeSystemApps => 'Izključi sistemske aplikacije';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Izključi aplikacije, ki jih ni mogoče zagnati';
  @override
  String get filters => 'Filtriraj aplikacije';
  @override
  String get noResults => 'Ni ustreznih aplikacij';
  @override
  String get loadFailed => 'Aplikacij ni bilo mogoče naložiti';
  @override
  String apps({required Object n}) => 'Aplikacije: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$sl extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sinhroniziraj odložišče';
  @override
  String get clipboardSyncHint =>
      'Če na obeh napravah omogočite sinhronizacijo, pošiljanje z možnostjo »Odložišče« zamenja vsebino odložišča v drugi napravi. Kaze hrani datoteke 24 ur.';
  @override
  String get clipboardNotSaved => 'Nastavitve ni bilo mogoče shraniti. Sinhronizacija je izklopljena.';
  @override
  String get clipboardRevokePending =>
      'Sinhronizacija je začasno izklopljena. Pred ponovnim zagonom aplikacije Kaze znova poskusite shraniti nastavitev.';
  @override
  String get clipboardUnavailable => 'Potrebna je preverjena šifrirana povezava.';
  @override
  String get title => 'Podrobnosti naprave';
  @override
  String get nickname => 'Vzdevek';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Viden je le v tej napravi. Če želite uporabiti ime naprave, pustite polje prazno.';
  @override
  String get favorite => 'Priljubljena';
  @override
  String get verify => 'Preveri identiteto naprave';
  @override
  String get verifyHint => 'Preverite, ali se ikone ali prstni odtisi v obeh napravah ujemajo.';
  @override
  late final _Translations$deviceDetailsPage$info$sl info = _Translations$deviceDetailsPage$info$sl._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$sl channels = _Translations$deviceDetailsPage$channels$sl._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$sl logs = _Translations$deviceDetailsPage$logs$sl._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$sl extends Translations$verifyPage$en {
  _Translations$verifyPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Preveri';
  @override
  String get icons => 'Ikone';
  @override
  String get text => 'Besedilo';
  @override
  String get question => 'Ali je na drugi napravi videti enako?';
}

// Path: receivePage
class _Translations$receivePage$sl extends Translations$receivePage$en {
  _Translations$receivePage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Prejema ni bilo mogoče potrditi. Znova zaženite prejemanje datotek in prosite pošiljatelja, naj poskusi znova.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
    n,
    one: 'vam želi poslati ${n} datoteko',
    two: 'vam želi poslati ${n} datoteki',
    few: 'vam želi poslati ${n} datoteke',
    other: 'vam želi poslati ${n} datotek',
  );
  @override
  String get subTitleMessage => 'vam je poslal sporočilo:';
  @override
  String get subTitleLink => 'vam je poslal povezavo:';
  @override
  String get canceled => 'Pošiljatelj je preklical zahtevo.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$sl extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Ne bo prejeto';
  @override
  String selected({required Object selected, required Object total}) => 'Izbrano: ${selected} od ${total}';
  @override
  String get title => 'Možnosti prejemanja';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Mapa aplikacije';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Samodejno izklopljeno, ker prenos vključuje mape.';
}

// Path: sendPage
class _Translations$sendPage$sl extends Translations$sendPage$en {
  _Translations$sendPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Izračunavanje kontrolne vsote (${curr} / ${n})';
  @override
  String get waiting => 'Čakanje na prejemnika';
  @override
  String get rejected => 'Prejemnik je zavrnil zahtevo.';
  @override
  String get tooManyAttempts => 'Preveč poskusov vnosa kode PIN';
  @override
  String get busy => 'Prejemnik trenutno obravnava drugo zahtevo.';
}

// Path: progressPage
class _Translations$progressPage$sl extends Translations$progressPage$en {
  _Translations$progressPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Datoteke prejete';
  @override
  String get sent => 'Datoteke poslane';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
    n,
    one: '${n} datoteka',
    two: '${n} datoteki',
    few: '${n} datoteke',
    other: '${n} datotek',
  );
  @override
  String get retry => 'Poskusi znova';
  @override
  String get titleSending => 'Pošiljanje datotek';
  @override
  String get titleReceiving => 'Prejemanje datotek';
  @override
  String get savedToGallery => 'Shranjeno v Fotografije';
  @override
  late final _Translations$progressPage$total$sl total = _Translations$progressPage$total$sl._(_root);
  @override
  late final _Translations$progressPage$remainingTime$sl remainingTime = _Translations$progressPage$remainingTime$sl._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$sl extends Translations$webSharePage$en {
  _Translations$webSharePage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Deli prek povezave';
  @override
  String get loading => 'Priprava povezave za prenos';
  @override
  String get stopping => 'Ustavljanje deljenja prek povezave';
  @override
  String get error => 'Povezave za prenos ni bilo mogoče pripraviti';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
    n,
    one: 'V brskalniku odprite povezavo',
    two: 'V brskalniku odprite eno od teh povezav',
    few: 'V brskalniku odprite eno od teh povezav',
    other: 'V brskalniku odprite eno od teh povezav',
  );
  @override
  String get requests => 'Zahteve';
  @override
  String get noRequests => 'Zaenkrat ni nobenih zahtev.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Samodejno sprejemaj zahteve';
  @override
  String get requirePin => 'Zahtevaj kodo PIN';
  @override
  String pinHint({required Object pin}) => 'Koda PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze uporablja samopodpisano potrdilo. Brskalnik vas bo morda prosil, da ga potrdite.';
  @override
  String pendingRequests({required Object n}) => 'Čakajoče zahteve: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$sl extends Translations$webReceivePage$en {
  _Translations$webReceivePage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prejmi prek povezave';
}

// Path: aboutPage
class _Translations$aboutPage$sl extends Translations$aboutPage$en {
  _Translations$aboutPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'O aplikaciji Kaze';
  @override
  List<String> get description => [
    'Z aplikacijo Kaze lahko med napravami v istem lokalnem omrežju pošiljate datoteke, mape in besedilo. Ne potrebujete računa ali internetne povezave.',
  ];
  @override
  String get author => 'Avtor';
  @override
  String get contributors => 'Sodelavci';
  @override
  String get packagers => 'Vzdrževalci paketov';
  @override
  String get translators => 'Prevajalci';
  @override
  String get licenses => 'Licence odprtokodne programske opreme';
  @override
  String get diagnostics => 'Diagnostika';
  @override
  String get project => 'Kaze na GitHubu';
  @override
  String get credits => 'Zahvale projektu LocalSend';
}

// Path: donationPage
class _Translations$donationPage$sl extends Translations$donationPage$en {
  _Translations$donationPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doniraj';
  @override
  String get info => 'LocalSend je brezplačna, odprtokodna in brez oglasov. Če vam je aplikacija všeč, lahko podprete razvoj z donacijo.';
  @override
  String donate({required Object amount}) => 'Doniraj ${amount}';
  @override
  String get thanks => 'Najlepša hvala!';
  @override
  String get restore => 'Obnovi nakup';
}

// Path: diagnostics
class _Translations$diagnostics$sl extends Translations$diagnostics$en {
  _Translations$diagnostics$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Način za odpravljanje napak';
  @override
  String get portableMode => 'Prenosni način';
  @override
  String get executable => 'Pot do izvedljive datoteke';
  @override
  String get workingDirectory => 'Delovna mapa';
  @override
  String get settingsPath => 'Datoteka z nastavitvami';
  @override
  String get arguments => 'Zagonski parametri';
  @override
  String get discovery => 'Odkrivanje naprav';
  @override
  String get httpLogs => 'Dnevniki HTTP';
  @override
  String get copyLogs => 'Kopiraj vse dnevnike';
  @override
  String get clearLogs => 'Počisti dnevnike';
  @override
  String get clearSettings => 'Počisti nastavitve';
  @override
  String get clearWarning => 'Nastavitve, priljubljene naprave, zgodovina in identiteta naprave bodo izbrisani. Nato znova zaženite Kaze.';
  @override
  String get resetIdentity => 'Ponastavi identiteto naprave';
  @override
  String get resetWarning => 'Kaze bo za to napravo ustvaril novo identiteto. Druge naprave jo bodo morale znova preveriti.';
  @override
  String get fingerprint => 'Prstni odtis potrdila (SHA-256)';
  @override
  String get certificate => 'Potrdilo';
  @override
  String get publicKey => 'Javni ključ';
}

// Path: changelogPage
class _Translations$changelogPage$sl extends Translations$changelogPage$en {
  _Translations$changelogPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Dnevnika sprememb ni bilo mogoče naložiti.';
  @override
  String get translation => 'Prevodi';
  @override
  String get mobile => 'Mobilne naprave';
  @override
  String get desktop => 'Računalniki';
  @override
  String get breaking => 'Nezdružljiva sprememba';
  @override
  String get other => 'Druge spremembe';
  @override
  String get fixes => 'Odpravljene napake';
  @override
  String get performance => 'Zmogljivost';
  @override
  String get security => 'Varnost';
  @override
  String get features => 'Nove funkcije';
  @override
  String get title => 'Dnevnik sprememb';
  @override
  String get preview => 'Predogledna različica Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'V Raziskovalcu izberite mapo za naslednji paket prejetih datotek.',
      'Delite vsebino iz aplikacije za Android ali izberite datoteke v aplikaciji Kaze in jih pošljite v več naprav.',
      'Če to podpirata izvor in cilj, Kaze ohrani prvotni čas zadnje spremembe datoteke.',
    ],
    '0.1.0-beta.1': [
      'Priljubljene naprave so vidne tudi brez povezave. Datoteke se pošljejo samo izbranim napravam, ki so povezane.',
      'Ko se povezujete prek naslova IP, izberite zvezdico, da preverite napravo in jo dodate med priljubljene.',
      'V telefonu ali tablici tapnite puščico ob prejemniku, da zamenjate napravo. Izbrane datoteke ostanejo označene.',
      'Če Kaze ne more odpreti nekaterih datotek v skupni rabi, vas o tem obvesti. Preostale datoteke so še vedno pripravljene za pošiljanje.',
    ],
    '0.1.0-alpha.8': [
      'Na telefonu se dotaknite ikone naprave na vrhu zaslona, da si ogledate podatke o omrežju ter vklopite ali izklopite prejemanje.',
      'V vsaki napravi odprite podrobnosti druge naprave in vklopite »Sinhroniziraj odložišče«. Z možnostjo »Odložišče« pošljite besedilo ali podprte datoteke in jih prilepite v drugi napravi. S kopiranjem samim ne pošljete ničesar.',
      'V sistemu Windows lahko v meniju za prejemanje preverite ali prekličete izbiro mape za naslednji paket. Privzeta mapa se ne spremeni.',
      'V zgodovini odprite prenos in preverite, katere datoteke so prispele, tudi če je bil prenos preklican ali le delno končan.',
      'Če prenos ne uspe, Kaze pojasni, kaj se je zgodilo in kaj lahko storite.',
      'Prenesite samostojno orodje Kaze CLI za Windows, macOS ali Linux ter iz terminala pošiljajte datoteke, mape in besedilo.',
    ],
    '0.1.0-alpha.7': [
      'Na tablicah z enim podoknom lahko datoteke in medije izbirate nad seznamom naprav. Naprave v bližini se prikažejo pod gumbi, ko so na voljo.',
      'V prikazu z dvema podoknoma se dotaknite vrstice, da izberete napravo. Z zvezdico urejate priljubljene naprave, z informacijskim gumbom pa odprete podrobnosti.',
      'V prikazu z dvema podoknoma na tablici se pred izbiro naprave dotaknite »Pošlji«. Na plošči s prejemniki izberite eno ali več naprav. Če ploščo zaprete, se osnutek ohrani.',
      'Ko obrnete tablico, se izbira datotek in prejemnikov ohrani, tudi če je odprt seznam priljubljenih naprav.',
    ],
    '0.1.0-alpha.6': [
      'V računalniku kliknite »Pošlji« in izberite eno ali več naprav. Če so naprave že izbrane, se prenos začne takoj. Kaze si izbiro zapomni za naslednji paket.',
      'V računalniku napravo izberete s klikom na njeno vrstico. Z zvezdico in informacijskim gumbom lahko urejate priljubljene ali si ogledate podrobnosti, ne da bi spremenili izbiro.',
      'Podrobnosti naprave, zgodovina in nastavitve imajo enake prehode med stranmi in upoštevajo sistemsko nastavitev za zmanjšanje gibanja.',
      'Spremljajte napredek prenosa vsake datoteke. Ko zaprete rezultate, se izbor še neposlanih datotek ohrani.',
      'V zgodovini odprite prenos, da si ogledate njegove datoteke. Starejši zapisi o prejemu brez številke paketa so prikazani ločeno.',
      'V Androidu lahko prejete datoteke shranite v sistemsko mapo Prenosi. Fotografije, deljene iz galerije, ohranijo čas zadnje spremembe, če je na voljo.',
      'Prek deljene povezave lahko prenesete izbrane datoteke ali celoten paket v arhivu ZIP.',
      'Za manjšo posodobitev izberite datoteko APK za svojo napravo Android.',
    ],
    '0.1.0-alpha.5': [
      'V računalniku in telefonu poiščite novo ikono s progasto veverico.',
      'Preizkusite novo kostanjevo paleto v svetlem ali temnem načinu. Če želite zamenjati sistemske barve ali barve po meri, v razdelku Nastavitve → Barva izberite Kaze.',
      'V Androidu se veverica pojavi tudi med tematskimi ikonami, v hitrih nastavitvah in v obvestilih o prenosu.',
      'V sistemu macOS ikona v vrstici Dock neha prikazovati prejšnji rezultat, ko zaprete prenos ali začnete novega.',
    ],
    '0.1.0-alpha.4': [
      'Ko telefon obrnete ležeče, so datoteke in naprave v bližini prikazane druga ob drugi. Gumb za pošiljanje ostane na dosegu med pomikanjem po datotekah.',
      'Ko obrnete tablico ali spremenite velikost razdeljenega pogleda, se izbira datotek in naprav ohrani. Široka okna imajo dve podokni.',
      'Medtem ko se v ozadju nalagajo sličice, se lahko pomikate po fotografijah, deljenih iz Androida.',
      'Ko zaprete ploščo za deljenje, se druga naprava ali prazen zaslon aplikacije Kaze ne prikaže več niti za trenutek.',
      'Med pregledom dohodnih datotek so tudi dolga imena prikazana v eni vrstici.',
    ],
    '0.1.0-alpha.3': [
      'Na zaslonu za prenose lahko spremljate napredek in iz vrstice naprave odprete ciljno mapo.',
      'Dohodne datoteke, sporočila in povezave preglejte kar na zaslonu za prenose. Ko končate, se vrnete k prejšnji izbiri.',
      'Ko delite vsebino iz druge aplikacije za Android, ta ostane vidna za ploščo aplikacije Kaze.',
      'V Raziskovalcu najdete Kaze v meniju »Pošlji«.',
    ],
    '0.1.0-alpha.2': [
      'V računalniku lahko spremenite velikost okna, ga povečate ali obnovite. Naprave v bližini in izbrane datoteke ostanejo prikazane druga ob drugi.',
      'V nastavitvah vklopite »Zapomni si velikost in položaj okna«. Kaze se bo znova odprl v zadnji velikosti nepovečanega okna.',
    ],
    '0.1.0-alpha.1': [
      'Pošljite datoteke iz računalnika ali izberite mapo za naslednji paket dohodnih datotek.',
      'Delite vsebino iz aplikacije v telefonu, preverite izbiro in izberite eno ali več naprav.',
      'Prvotni čas zadnje spremembe se ohrani, če to podpirata izvor in cilj.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$sl extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novosti v ${version}';
  @override
  late final _Translations$whatsNewPage$changes$sl changes = _Translations$whatsNewPage$changes$sl._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$sl extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Ljubek',
    'Lep',
    'Velik',
    'Svetel',
    'Čist',
    'Pameten',
    'Kul',
    'Prisrčen',
    'Prebrisan',
    'Odločen',
    'Energijski',
    'Učinkovit',
    'Fantastičen',
    'Hiter',
    'Fin',
    'Svež',
    'Dober',
    'Čudovit',
    'Odličen',
    'Postaven',
    'Vroč',
    'Prijazen',
    'Ljubek',
    'Mističen',
    'Urejen',
    'Lep',
    'Potrpežljiv',
    'Prikupen',
    'Mogočen',
    'Bogat',
    'Skrivnosten',
    'Pameten',
    'Trden',
    'Poseben',
    'Strateški',
    'Močan',
    'Pospravljeno',
    'Moder',
  ];
  @override
  List<String> get fruits => [
    'Jabolko',
    'Avokado',
    'Banana',
    'Robida',
    'Borovnica',
    'Brokoli',
    'Korenček',
    'Češnja',
    'Kokos',
    'Grozdje',
    'Limona',
    'Solata',
    'Mango',
    'Melona',
    'Goba',
    'Čebula',
    'Pomaranča',
    'Papaja',
    'Breskev',
    'Hruška',
    'Ananas',
    'Krompir',
    'Buča',
    'Malina',
    'Jagoda',
    'Paradižnik',
  ];

  /// V nekaterih jezikih mora biti pridevnik na koncu.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$sl extends Translations$dialogs$en {
  _Translations$dialogs$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$sl addFile = _Translations$dialogs$addFile$sl._(_root);
  @override
  late final _Translations$dialogs$openFile$sl openFile = _Translations$dialogs$openFile$sl._(_root);
  @override
  late final _Translations$dialogs$addressInput$sl addressInput = _Translations$dialogs$addressInput$sl._(_root);
  @override
  late final _Translations$dialogs$cancelSession$sl cancelSession = _Translations$dialogs$cancelSession$sl._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$sl cannotOpenFile = _Translations$dialogs$cannotOpenFile$sl._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$sl encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$sl._(_root);
  @override
  late final _Translations$dialogs$errorDialog$sl errorDialog = _Translations$dialogs$errorDialog$sl._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$sl favoriteDialog = _Translations$dialogs$favoriteDialog$sl._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$sl favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$sl._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$sl favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$sl._(_root);
  @override
  late final _Translations$dialogs$fileInfo$sl fileInfo = _Translations$dialogs$fileInfo$sl._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$sl fileNameInput = _Translations$dialogs$fileNameInput$sl._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$sl historyClearDialog = _Translations$dialogs$historyClearDialog$sl._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$sl localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$sl._(_root);
  @override
  late final _Translations$dialogs$messageInput$sl messageInput = _Translations$dialogs$messageInput$sl._(_root);
  @override
  late final _Translations$dialogs$noFiles$sl noFiles = _Translations$dialogs$noFiles$sl._(_root);
  @override
  late final _Translations$dialogs$noPermission$sl noPermission = _Translations$dialogs$noPermission$sl._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$sl notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$sl._(_root);
  @override
  late final _Translations$dialogs$qr$sl qr = _Translations$dialogs$qr$sl._(_root);
  @override
  late final _Translations$dialogs$quickActions$sl quickActions = _Translations$dialogs$quickActions$sl._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$sl quickSaveNotice = _Translations$dialogs$quickSaveNotice$sl._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$sl quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$sl._(_root);
  @override
  late final _Translations$dialogs$pin$sl pin = _Translations$dialogs$pin$sl._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$sl sendModeHelp = _Translations$dialogs$sendModeHelp$sl._(_root);
  @override
  late final _Translations$dialogs$zoom$sl zoom = _Translations$dialogs$zoom$sl._(_root);
}

// Path: sanitization
class _Translations$sanitization$sl extends Translations$sanitization$en {
  _Translations$sanitization$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Ime datoteke ne sme biti prazno';
  @override
  String get invalid => 'Ime datoteke vsebuje neveljavne znake';
}

// Path: tray
class _Translations$tray$sl extends Translations$tray$en {
  _Translations$tray$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Končaj Kaze';
  @override
  String get closeWindows => 'Izhod';
}

// Path: web
class _Translations$web$sl extends Translations$web$en {
  _Translations$web$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Vnesite kodo PIN';
  @override
  String get invalidPin => 'Neveljavna koda PIN';
  @override
  String get tooManyAttempts => 'Preveč poskusov';
  @override
  String get rejected => 'Zavrnjeno';
  @override
  String get files => 'Datoteke';
  @override
  String get fileName => 'Ime datoteke';
  @override
  String get size => 'Velikost';
}

// Path: assetPicker
class _Translations$assetPicker$sl extends Translations$assetPicker$en {
  _Translations$assetPicker$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Potrdi';
  @override
  String get cancel => 'Prekliči';
  @override
  String get edit => 'Uredi';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Nalaganje ni uspelo';
  @override
  String get original => 'Izvirnik';
  @override
  String get preview => 'Predogled';
  @override
  String get select => 'Izberi';
  @override
  String get emptyList => 'Prazno';
  @override
  String get unSupportedAssetType => 'Nepodprt tip datoteke.';
  @override
  String get unableToAccessAll => 'Ni mogoče dostopati do vseh datotek na napravi';
  @override
  String get viewingLimitedAssetsTip => 'Prikazane so le datoteke in albumi, do katerih ima aplikacija dostop.';
  @override
  String get changeAccessibleLimitedAssets => 'Dotaknite se za spremembo izbire dostopnih datotek';
  @override
  String get accessAllTip =>
      'Aplikacija lahko dostopa le do nekaterih datotek na napravi. Pojdite v sistemske nastavitve in omogočite dostop do vseh medijev na napravi.';
  @override
  String get goToSystemSettings => 'Pojdi v sistemske nastavitve';
  @override
  String get accessLimitedAssets => 'Nadaljuj z omejenim dostopom';
  @override
  String get accessiblePathName => 'Dostopne datoteke';
  @override
  String get sTypeAudioLabel => 'Zvok';
  @override
  String get sTypeImageLabel => 'Slika';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Ostalo';
  @override
  String get sActionPlayHint => 'predvajaj';
  @override
  String get sActionPreviewHint => 'predogled';
  @override
  String get sActionSelectHint => 'izberi';
  @override
  String get sActionSwitchPathLabel => 'spremeni pot';
  @override
  String get sActionUseCameraHint => 'uporabi kamero';
  @override
  String get sNameDurationLabel => 'trajanje';
  @override
  String get sUnitAssetCountLabel => 'število';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$sl extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Vrata:';
  @override
  String get alias => 'Ime naprave:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$sl extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Vedno vprašaj';
  @override
  String get favorites => 'Samo priljubljene naprave';
  @override
  String get on => 'Vse naprave';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$sl extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Izberi vsebino';
  @override
  String get contentHint => 'Datoteke, mape, fotografije ali besedilo';
  @override
  String get receiverOff => 'Prejemanje je izklopljeno';
  @override
  String get stoppingReceiver => 'Izklapljanje prejemanja';
  @override
  String get receiverInUse => 'Nastavitev lahko spremenite, ko se prenosi in deljenje končajo.';
  @override
  String get receiverChanged => 'Stanje prejemanja se je spremenilo. Preverite ga in poskusite znova.';
  @override
  String get receiverStopFailed => 'Izklopa prejemanja ni bilo mogoče potrditi.';
  @override
  String selected({required Object n}) => 'Izbrano: ${n}';
  @override
  String get clear => 'Počisti';
  @override
  String get cleared => 'Izbira je počiščena';
  @override
  String get undo => 'Razveljavi';
  @override
  String get newDevice => 'Dodaj napravo';
  @override
  String get to => 'Prejemniki';
  @override
  String several({required Object n}) => 'Pošlji v naprave (${n})';
  @override
  String get link => 'Povezava';
  @override
  String get browse => 'Prebrskaj datoteke';
  @override
  String get browseHint => 'V sistemskem izbirniku izberite več datotek';
  @override
  String get folder => 'Izberi mapo';
  @override
  String get folderHint => 'Vključi datoteke iz podmap';
  @override
  String get emptyFolder => 'V mapi ni datotek za pošiljanje.';
  @override
  String get receive => 'Želite prejeti datoteke?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$sl extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Pripravljeno za pošiljanje';
  @override
  String get empty => 'Nič še ni izbrano';
  @override
  String pasteHint({required Object shortcut}) => 'S tipkami ${shortcut} prilepite datoteke, slike ali besedilo';
  @override
  String get remove => 'Odstrani iz izbire';
  @override
  String get clear => 'Počisti izbiro';
  @override
  String get title => 'Izbira';
  @override
  String files({required Object files}) => 'Izbrane datoteke: ${files}';
  @override
  String size({required Object size}) => 'Velikost: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$sl extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Fotoaparat';
  @override
  String get albums => 'Albumi';
  @override
  String get images => 'Slike';
  @override
  String get audio => 'Zvok';
  @override
  String get videos => 'Videi';
  @override
  String get otherFiles => 'Druge datoteke';
  @override
  String get file => 'Datoteka';
  @override
  String get folder => 'Mapa';
  @override
  String get media => 'Mediji';
  @override
  String get text => 'Besedilo';
  @override
  String get app => 'Aplikacija';
  @override
  String get clipboard => 'Odložišče';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$sl extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'En prejemnik';
  @override
  String get multiple => 'Več prejemnikov';
  @override
  String get link => 'Deli prek povezave';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$sl extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Splošno';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$sl brightnessOptions = _Translations$settingsTab$general$brightnessOptions$sl._(
    _root,
  );
  @override
  String get color => 'Barva';
  @override
  late final _Translations$settingsTab$general$colorOptions$sl colorOptions = _Translations$settingsTab$general$colorOptions$sl._(_root);
  @override
  String get language => 'Jezik';
  @override
  late final _Translations$settingsTab$general$languageOptions$sl languageOptions = _Translations$settingsTab$general$languageOptions$sl._(_root);
  @override
  String get saveWindowPlacement => 'Shrani položaj okna ob izhodu';
  @override
  String get saveWindowPlacementWindows => 'Zapomni si velikost in položaj okna';
  @override
  String get alwaysOnTop => 'Vedno na vrhu';
  @override
  String get alwaysOnTopUnavailable => 'Ni podprto v Waylandu';
  @override
  String get minimizeToTray => 'Ob zaprtju skrij v sistemsko vrstico ali menijsko vrstico';
  @override
  String get launchAtStartup => 'Samodejni zagon po prijavi';
  @override
  String get launchMinimized => 'Ob samodejnem zagonu skrij okno';
  @override
  String get showInContextMenu => 'Prikaži Kaze v menijih Raziskovalca';
  @override
  String get contextMenuHint =>
      'Z desno tipko kliknite datoteke in izberite Pošlji → Kaze. Če želite datoteke prejeti v določeno mapo, v njej z desno tipko kliknite prazen prostor.';
  @override
  String get softwareRendering => 'Programsko upodabljanje';
  @override
  String get softwareRenderingDescription =>
      'Uporabite, če okno ostane prazno, se napačno prikazuje ali se ob zagonu zapre. Učinkuje po ponovnem zagonu.';
  @override
  String get animations => 'Animacije';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$sl extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prejemanje';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Samodejno končaj prenos';
  @override
  String get destination => 'Shrani v mapo';
  @override
  String get downloads => 'Prenosi';
  @override
  String get saveToGallery => 'Shrani medije v galerijo';
  @override
  String get saveToHistory => 'Shrani v zgodovino';
  @override
  String get verifyChecksums => 'Preveri kontrolne vsote ob prejemanju datotek';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$sl extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pošiljanje';
  @override
  String get shareViaLinkAutoAccept => 'Pri deljenju prek povezave samodejno sprejmi zahteve';
  @override
  String get createChecksums => 'Ustvari kontrolne vsote ob pošiljanju datotek';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$sl extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Omrežje';
  @override
  String get needRestart => 'Za uveljavitev sprememb znova zaženite prejemanje';
  @override
  String get server => 'Prejemanje datotek';
  @override
  String get alias => 'Ime naprave';
  @override
  String get deviceType => 'Tip naprave';
  @override
  late final _Translations$settingsTab$network$deviceTypes$sl deviceTypes = _Translations$settingsTab$network$deviceTypes$sl._(_root);
  @override
  String get deviceModel => 'Model naprave';
  @override
  String get port => 'Vrata';
  @override
  String get network => 'Omrežje';
  @override
  late final _Translations$settingsTab$network$networkOptions$sl networkOptions = _Translations$settingsTab$network$networkOptions$sl._(_root);
  @override
  String get discoveryTimeout => 'Časovna omejitev iskanja (ms)';
  @override
  String get invalidTimeout => 'Vnesite pozitivno celo število milisekund.';
  @override
  String get useSystemName => 'Uporabi sistemsko ime';
  @override
  String get generateRandomAlias => 'Ustvari ime naprave';
  @override
  String portWarning({required Object defaultPort}) =>
      'Če uporabite vrata po meri, vas druge naprave morda ne bodo zaznale. Privzeta vrata: ${defaultPort}.';
  @override
  String get encryption => 'Šifriranje';
  @override
  String get multicastGroup => 'Večtočkovni naslov';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Če uporabite večtočkovni naslov po meri, vas druge naprave morda ne bodo zaznale. Privzeti naslov: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$sl extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Drugo';
  @override
  String get support => 'Podprite LocalSend';
  @override
  String get donate => 'Donirajte';
  @override
  String get privacyPolicy => 'Politika zasebnosti';
  @override
  String get termsOfUse => 'Pogoji uporabe';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$sl extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Dejanja ni bilo mogoče dokončati. Preverite dovoljenja ali ročno preglejte nastavitve požarnega zidu.';
  @override
  String confirm({required Object port}) =>
      'Ta pravila omogočajo dohodne povezave TCP in UDP na vratih ${port} v vseh omrežnih profilih. Windows bo zahteval skrbniške pravice.';
  @override
  String get preview => 'Preglej ukaze požarnega zidu';
  @override
  String get symptom => 'Pošiljanje deluje, prejemanje pa ne';
  @override
  String solution({required Object port}) => 'Preverite, ali požarni zid aplikaciji Kaze dovoljuje dohodne povezave TCP in UDP na vratih ${port}.';
  @override
  String get openFirewall => 'Odpri nastavitve požarnega zidu';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$sl extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Naprave ni mogoče najti';
  @override
  String get solution =>
      'Obe napravi povežite z istim lokalnim omrežjem. Primerjajte vrata, večtočkovni naslov in nastavitve šifriranja. Na seznamu naprav se lahko povežete tudi prek naslova IP.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$sl extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nobena naprava se ne more povezati';
  @override
  String get solution =>
      'Preverite, ali je prejemanje vklopljeno v obeh napravah. Nekatera omrežja za goste ločujejo naprave med seboj. Poskusite omrežje, ki omogoča komunikacijo med napravami.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$sl extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Odpri datoteko';
  @override
  String get showInFolder => 'Prikaži v mapi';
  @override
  String get info => 'Informacije';
  @override
  String get deleteFromHistory => 'Izbriši iz zgodovine';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$sl extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ime';
  @override
  String get version => 'Različica';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$sl extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Podrobnosti povezave';
  @override
  String get copy => 'Kopiraj naslov in vrata';
  @override
  String get encrypted => 'Šifrirana povezava';
  @override
  String get unencrypted => 'Nešifrirana povezava';
  @override
  String get mixed => 'Nekateri naslovi ne uporabljajo šifriranja';
  @override
  String get unavailable => 'Lokalni naslov ni na voljo';
  @override
  String get you => 'Vi';
  @override
  String get outgoing => 'Iz te naprave';
  @override
  String get incoming => 'Iz druge naprave';
  @override
  String get unreachable => 'Povezava ni mogoča z nobenim naslovom';
  @override
  String get works => 'Deluje';
  @override
  String get notTested => 'Ni preizkušeno';
  @override
  String get failed => 'Ni uspelo';
  @override
  String get notSeen => 'Ni zaznano';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$sl extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zgodovina povezav';
  @override
  String get empty => 'Zabeležena ni še nobena povezava.';
  @override
  String get refresh => 'Osveži zgodovino';
  @override
  String get copy => 'Kopiraj zgodovino povezav';
  @override
  String outbound({required Object protocol, required Object host}) => 'Dosegljivo prek ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Ni dosegljivo prek ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Druga naprava se je povezala prek ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Prejeta večtočkovna najava (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$sl extends Translations$progressPage$total$en {
  _Translations$progressPage$total$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$sl title = _Translations$progressPage$total$title$sl._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Datoteke: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Velikost: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Hitrost: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$sl extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sl'))(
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
class _Translations$whatsNewPage$changes$sl extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$sl v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$sl._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$sl extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dodaj k izbiri';
  @override
  String get content => 'Kaj želite dodati?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$sl extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odpri datoteko';
  @override
  String get content => 'Ali želite odpreti prejeto datoteko?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$sl extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Poveži se z napravo';
  @override
  String get hashtag => 'Koda #';
  @override
  String get ip => 'Naslov IP';
  @override
  String get recentlyUsed => 'Nedavno uporabljeno: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$sl extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Želite ustaviti prenos?';
  @override
  String get content => 'Datoteke, ki se še niso v celoti prenesle, bo treba znova poslati.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$sl extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ne morem odpreti datoteke';
  @override
  String content({required Object file}) => 'Preverite, ali je bila datoteka »${file}« premaknjena, preimenovana ali izbrisana.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$sl extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Šifriranje onemogočeno';
  @override
  String get content => 'Ko je šifriranje izklopljeno, prenosi potekajo prek nešifrirane povezave HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$sl extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$sl extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Priljubljene naprave';
  @override
  String get noFavorites => 'Ni še priljubljenih naprav.';
  @override
  String get addFavorite => 'Dodaj';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$sl extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odstrani iz priljubljenih';
  @override
  String content({required Object name}) => 'Želite napravo »${name}« odstraniti iz priljubljenih?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$sl extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Ta naprava je že med priljubljenimi. Če shranite spremembe, se bodo njeni podatki posodobili.';
  @override
  String get titleAdd => 'Dodaj v priljubljene';
  @override
  String get titleEdit => 'Uredi priljubljeno napravo';
  @override
  String get name => 'Ime naprave';
  @override
  String get auto => '(samodejno)';
  @override
  String get ip => 'Naslov IP';
  @override
  String get port => 'Vrata';
  @override
  String get invalidPort => 'Vnesite celo število med 1 in 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$sl extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informacije o datoteki';
  @override
  String get fileName => 'Ime datoteke:';
  @override
  String get path => 'Pot:';
  @override
  String get size => 'Velikost:';
  @override
  String get sender => 'Pošiljatelj:';
  @override
  String get time => 'Čas:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$sl extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Preimenuj datoteko';
  @override
  String original({required Object original}) => 'Izvirno: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$sl extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Počisti zgodovino';
  @override
  String get content => 'Ali res želite izbrisati celotno zgodovino?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$sl extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nastavitev ni bilo mogoče odpreti. Ročno preverite dovoljenja za Kaze.';
  @override
  String get title => 'Dovoli dostop do lokalnega omrežja';
  @override
  String get description =>
      'Za iskanje naprav v bližini in prenos datotek v sistemskih nastavitvah dovolite aplikaciji Kaze dostop do lokalnega omrežja.';
  @override
  String get gotoSettings => 'Odpri nastavitve';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$sl extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vnesite sporočilo';
  @override
  String get multiline => 'Več vrstic';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$sl extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ni izbranih datotek';
  @override
  String get content => 'Izberite vsaj eno datoteko.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$sl extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ni dovoljenja';
  @override
  String get content => 'Dostop je zavrnjen. V nastavitvah preverite dovoljenja za Kaze.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$sl extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ni na voljo';
  @override
  String get content => 'Ta funkcija je na voljo samo na:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$sl extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Koda QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$sl extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Paketno preimenovanje';
  @override
  String get counter => 'Številčenje';
  @override
  String get prefix => 'Predpona imena';
  @override
  String get padZero => 'Dodaj vodilne ničle';
  @override
  String get sortBeforeCount => 'Najprej razvrsti po imenu';
  @override
  String get random => 'Naključno';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$sl extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Vsakdo v tem omrežju vam lahko pošlje datoteke brez vaše potrditve.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$sl extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze bo samodejno sprejel datoteke iz priljubljenih naprav.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$sl extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Za odpiranje povezave za prenos bo treba vnesti to kodo PIN.';
  @override
  String get receiveHint => 'Za pošiljanje datotek v to napravo bo moral pošiljatelj vnesti to kodo PIN.';
  @override
  String get field => 'Koda PIN';
  @override
  String get retry => 'Napačna koda PIN. Poskusite znova.';
  @override
  String get setTitle => 'Nastavi kodo PIN';
  @override
  String get title => 'Vnesite kodo PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$sl extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Načini pošiljanja';
  @override
  String get single => 'Datoteke pošlje v eno napravo in po koncu prenosa počisti izbiro.';
  @override
  String get multiple => 'Ohrani izbiro, da lahko datoteke pošljete še v druge naprave.';
  @override
  String get link => 'Delite povezavo, da lahko drugi v istem omrežju prenesejo izbrane datoteke v brskalniku.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$sl extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Povečaj povezavo';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$sl extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistemska';
  @override
  String get dark => 'Temna';
  @override
  String get light => 'Svetla';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$sl extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistemska';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Po meri';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$sl extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistemski';
  @override
  String get search => 'Poišči jezik';
  @override
  String get noResults => 'Ni ustreznih jezikov';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$sl extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobilna naprava';
  @override
  String get desktop => 'Računalnik';
  @override
  String get web => 'Brskalnik';
  @override
  String get headless => 'Ukazna vrstica';
  @override
  String get server => 'Strežnik';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$sl extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Vsa';
  @override
  String get filtered => 'Filtrirana';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$sl extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Skupni napredek (${time})';
  @override
  String get finishedError => 'Zaključeno z napako';
  @override
  String get canceledSender => 'Preklical pošiljatelj';
  @override
  String get canceledReceiver => 'Preklical prejemnik';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$sl extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$sl._(TranslationsSl root) : this._root = root, super.internal(root);

  final TranslationsSl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Šifriranje ne upočasnjuje več prenosov. Če ste ga prej izklopili, je bilo na tej napravi znova omogočeno.',
    'Zahteve priljubljenih naprav so zdaj samodejno sprejete. To je privzeto vklopljeno in se lahko izklopi v nastavitvah.',
    'V sistemu Android se prenosi nadaljujejo, ko je aplikacija v ozadju ali je zaslon izklopljen. V sistemu iOS mora aplikacija še vedno ostati v ospredju.',
  ];
}
