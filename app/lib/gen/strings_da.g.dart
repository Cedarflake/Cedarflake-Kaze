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
class TranslationsDa extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsDa({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.da,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <da>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsDa _root = this; // ignore: unused_field

  @override
  TranslationsDa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$da safety = _Translations$safety$da._(_root);
  @override
  late final _Translations$failures$da failures = _Translations$failures$da._(_root);
  @override
  late final _Translations$general$da general = _Translations$general$da._(_root);
  @override
  late final _Translations$receiveTab$da receiveTab = _Translations$receiveTab$da._(_root);
  @override
  late final _Translations$favoriteDevices$da favoriteDevices = _Translations$favoriteDevices$da._(_root);
  @override
  late final _Translations$sendTab$da sendTab = _Translations$sendTab$da._(_root);
  @override
  late final _Translations$settingsTab$da settingsTab = _Translations$settingsTab$da._(_root);
  @override
  late final _Translations$troubleshootPage$da troubleshootPage = _Translations$troubleshootPage$da._(_root);
  @override
  late final _Translations$networkInterfacesPage$da networkInterfacesPage = _Translations$networkInterfacesPage$da._(_root);
  @override
  late final _Translations$receiveHistoryPage$da receiveHistoryPage = _Translations$receiveHistoryPage$da._(_root);
  @override
  late final _Translations$apkPickerPage$da apkPickerPage = _Translations$apkPickerPage$da._(_root);
  @override
  late final _Translations$deviceDetailsPage$da deviceDetailsPage = _Translations$deviceDetailsPage$da._(_root);
  @override
  late final _Translations$verifyPage$da verifyPage = _Translations$verifyPage$da._(_root);
  @override
  late final _Translations$receivePage$da receivePage = _Translations$receivePage$da._(_root);
  @override
  late final _Translations$receiveOptionsPage$da receiveOptionsPage = _Translations$receiveOptionsPage$da._(_root);
  @override
  late final _Translations$sendPage$da sendPage = _Translations$sendPage$da._(_root);
  @override
  late final _Translations$progressPage$da progressPage = _Translations$progressPage$da._(_root);
  @override
  late final _Translations$webSharePage$da webSharePage = _Translations$webSharePage$da._(_root);
  @override
  late final _Translations$webReceivePage$da webReceivePage = _Translations$webReceivePage$da._(_root);
  @override
  late final _Translations$aboutPage$da aboutPage = _Translations$aboutPage$da._(_root);
  @override
  late final _Translations$donationPage$da donationPage = _Translations$donationPage$da._(_root);
  @override
  late final _Translations$diagnostics$da diagnostics = _Translations$diagnostics$da._(_root);
  @override
  late final _Translations$changelogPage$da changelogPage = _Translations$changelogPage$da._(_root);
  @override
  late final _Translations$whatsNewPage$da whatsNewPage = _Translations$whatsNewPage$da._(_root);
  @override
  late final _Translations$dialogs$da dialogs = _Translations$dialogs$da._(_root);
  @override
  late final _Translations$sanitization$da sanitization = _Translations$sanitization$da._(_root);
  @override
  late final _Translations$tray$da tray = _Translations$tray$da._(_root);
  @override
  late final _Translations$web$da web = _Translations$web$da._(_root);
  @override
  late final _Translations$assetPicker$da assetPicker = _Translations$assetPicker$da._(_root);
}

// Path: safety
class _Translations$safety$da extends Translations$safety$en {
  _Translations$safety$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Ubekræftet enhed';
  @override
  String get review => 'Kontrollér afsenderen, før du accepterer';
  @override
  String get manual => 'Åbn i filhåndteringen';
  @override
  String get manualHint => 'Kaze har gemt filen, men åbner den ikke. Kontrollér navn og kilde, før du åbner filen.';
}

// Path: failures
class _Translations$failures$da extends Translations$failures$en {
  _Translations$failures$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Historikken kunne ikke opdateres. Prøv igen.';
  @override
  String get deviceName => 'Enhedsnavnet kunne ikke hentes. Skriv et navn, eller få et genereret.';
  @override
  String get setting => 'Indstillingen kunne ikke gemmes. Prøv igen.';
  @override
  String get pinLimit => 'Bed modtageren om at kontrollere pinkoden og genstarte modtagelsen, inden du sender igen.';
  @override
  String get clipboardRead => 'Udklipsholderen kunne ikke læses. Kopiér indholdet igen, og prøv på ny.';
  @override
  String get clipboardWrite => 'Udklipsholderen kunne ikke opdateres';
  @override
  String get clipboardWriteHint => 'Indholdet er modtaget i Kaze. Kopiér det fra overførslen.';
  @override
  String get clipboardRevoked => 'Synkronisering af udklipsholderen er slået fra for denne enhed. Start en ny overførsel for at sende som normalt.';
  @override
  String get clipboardMissing => 'En kopieret fil er ikke længere tilgængelig. Kopiér den igen.';
  @override
  String get unreachable => 'Ingen forbindelse til modtageren';
  @override
  String get unreachableHint => 'Slut begge enheder til samme netværk. Åbn Kaze på den anden enhed, og slå modtagelse til.';
  @override
  String get address => 'Kan ikke få forbindelse til enheden';
  @override
  String get addressHint => 'Kontrollér adresse og port, og sørg for, at den anden enhed er klar til at modtage.';
  @override
  String get localAddress => 'Adressen tilhører denne enhed';
  @override
  String get localAddressHint => 'Indtast adressen på den enhed, du vil oprette forbindelse til.';
  @override
  String get identity => 'Enheden kunne ikke bekræftes';
  @override
  String get identityHint => 'Sammenlign enhedsoplysningerne med den anden person, og vælg enheden igen.';
  @override
  String get timeout => 'Tidsfristen for forbindelsen udløb';
  @override
  String get timeoutHint => 'Kontrollér forbindelsen på begge enheder, og prøv igen.';
  @override
  String get interrupted => 'Overførslen blev afbrudt';
  @override
  String get interruptedHint => 'Se, hvilke filer der er modtaget. Når forbindelsen er genoprettet, kan afsenderen sende de manglende filer igen.';
  @override
  String get busy => 'Den seneste overførsel afsluttes stadig';
  @override
  String get busyHint => 'Prøv igen om lidt.';
  @override
  String get expired => 'Anmodningen er udløbet';
  @override
  String get expiredHint => 'Bed afsenderen om at sende filerne igen.';
  @override
  String get checksum => 'Filkontrol mislykkedes';
  @override
  String get checksumHint => 'De modtagne data stemmer ikke overens med den oprindelige fil. Prøv at overføre filen igen.';
  @override
  String get storage => 'Ikke nok lagerplads';
  @override
  String get storageHint => 'Frigør plads, eller vælg en anden mappe. Bed derefter afsenderen om at sende de manglende filer igen.';
  @override
  String get save => 'Filen kunne ikke gemmes';
  @override
  String get saveHint => 'Kontrollér destinationsmappen og din skriveadgang. Bed derefter afsenderen om at prøve igen.';
  @override
  String get unreadable => 'Filen kan ikke læses';
  @override
  String get unreadableHint => 'Kontrollér, at filen stadig findes, og vælg den igen.';
  @override
  String get send => 'Afsendelsen kunne ikke fuldføres';
  @override
  String get sendHint => 'Kontrollér de valgte filer og den modtagende enhed, og prøv igen.';
  @override
  String get receive => 'Modtagelsen kunne ikke fuldføres';
  @override
  String get receiveHint => 'Kontrollér destinationsmappen og netværket. Bed derefter afsenderen om at prøve igen.';
  @override
  String get notSent => 'Ikke sendt';
  @override
  String get notReceived => 'Ikke modtaget';
  @override
  String get unconfirmed => 'Leveringen kunne ikke bekræftes';
  @override
  String get unconfirmedHint => 'Se efter filerne på den modtagende enhed, før du sender dem igen.';
  @override
  String get startup => 'Kaze kunne ikke starte';
  @override
  String get startupHint => 'Luk Kaze, og åbn appen igen.';
  @override
  String get receiver => 'Modtagelsen kunne ikke starte. Kontrollér indstillingerne for netværk og port, og prøv igen.';
  @override
  String get folder => 'Mappen kunne ikke åbnes. Kontrollér, at den stadig findes.';
  @override
  String get gallery => 'Dine billeder kunne ikke åbnes. Åbn din galleriapp for at se de gemte filer.';
  @override
  String get destination => 'Du kan ikke gemme i denne mappe. Vælg en anden.';
  @override
  String get copy => 'Kunne ikke kopiere til udklipsholderen. Prøv igen.';
  @override
  String get openLink => 'Linket kunne ikke åbnes. Kontrollér adressen, eller kopiér den til din browser.';
  @override
  String get logs => 'Forbindelseshistorikken kunne ikke indlæses';
  @override
  String get refreshLogs => 'Opdateringen mislykkedes. De tidligere poster vises stadig.';
  @override
  String get shareLink => 'Kontrollér netværket, og sørg for, at modtagelse er slået til. Prøv derefter igen.';
  @override
  String get share => 'Indholdet kunne ikke deles. Vælg filerne eller enheden igen.';
  @override
  String get favorite => 'Favoritterne kunne ikke opdateres. Prøv igen.';
  @override
  String get nickname => 'Kaldenavnet kunne ikke gemmes. Prøv igen.';
  @override
  String get summary => 'Ufuldstændig overførsel';
}

// Path: general
class _Translations$general$da extends Translations$general$en {
  _Translations$general$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Acceptér';
  @override
  String get accepted => 'Accepteret';
  @override
  String get add => 'Tilføj';
  @override
  String get advanced => 'Avanceret';
  @override
  String get cancel => 'Annuller';
  @override
  String get close => 'Luk';
  @override
  String get confirm => 'Bekræft';
  @override
  String get continueStr => 'Fortsæt';
  @override
  String get copy => 'Kopiér';
  @override
  String get copiedToClipboard => 'Kopieret til udklipsholderen';
  @override
  String get decline => 'Afvis';
  @override
  String get done => 'Færdig';
  @override
  String get delete => 'Slet';
  @override
  String get edit => 'Rediger';
  @override
  String get error => 'Fejl';
  @override
  String get example => 'Eksempel';
  @override
  String get files => 'Filer';
  @override
  String get finished => 'Fuldført';
  @override
  String get hide => 'Skjul';
  @override
  String get off => 'Fra';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Til';
  @override
  String get online => 'Online';
  @override
  String get open => 'Åbn';
  @override
  String get queue => 'Kø';
  @override
  String get quickSave => 'Gem automatisk';
  @override
  String get quickSaveFromFavorites => 'Gem automatisk fra favoritter';
  @override
  String get renamed => 'Omdøbt';
  @override
  String get reset => 'Fortryd ændringer';
  @override
  String get restart => 'Genstart';
  @override
  String get settings => 'Indstillinger';
  @override
  String get skipped => 'Sprunget over';
  @override
  String get start => 'Start';
  @override
  String get stop => 'Stop';
  @override
  String get save => 'Gem';
  @override
  String get unchanged => 'Uændret';
  @override
  String get unknown => 'Ukendt';
  @override
  String get noItemInClipboard => 'Udklipsholderen er tom.';
}

// Path: receiveTab
class _Translations$receiveTab$da extends Translations$receiveTab$en {
  _Translations$receiveTab$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modtag';
  @override
  late final _Translations$receiveTab$infoBox$da infoBox = _Translations$receiveTab$infoBox$da._(_root);
  @override
  late final _Translations$receiveTab$quickSave$da quickSave = _Translations$receiveTab$quickSave$da._(_root);
  @override
  String get link => 'Modtag via link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$da extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoritter';
  @override
  String get other => 'Andre enheder';
  @override
  String get missing => 'Ikke fundet';
  @override
  String offlineGroup({required Object n}) => 'Utilgængelige favoritter (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Kunne ikke oprette forbindelse til ${n} enheder';
  @override
  String get reconnect => 'Forbind igen';
  @override
  String get refresh => 'Søg igen efter utilgængelige favoritter';
  @override
  String get remembered => 'Enheden vælges igen, når forbindelsen er genoprettet';
  @override
  String get connect => 'Forbind';
  @override
  String get save => 'Også som favorit';
  @override
  String get update => 'Opdater og vælg';
  @override
  String get removeFavorite => 'Fjern fra favoritter';
  @override
  String get ipRequired => 'Indtast en IP-adresse.';
  @override
  String get sticky => 'Når du forbinder igen, tjekker Kaze, at det er samme enhed, selvom adressen er ændret.';
  @override
  String get fullAddress => 'Indtast hele IP-adressen';
  @override
  String get shortAddress => 'Indtast kun det sidste tal';
  @override
  String get editAddress => 'Rediger adresse';
  @override
  String get saveAndSelect => 'Gem og vælg';
  @override
  String get check => 'Tjek enhed';
  @override
  String get checkHint => 'Tjek navn og adresse, før du føjer enheden til favoritter.';
  @override
  String get updateHint => 'Enheden er allerede en favorit. Kaldenavnet bevares, når du opdaterer adressen.';
}

// Path: sendTab
class _Translations$sendTab$da extends Translations$sendTab$en {
  _Translations$sendTab$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Der er ikke plads til at tilføje disse elementer. Frigør plads på enheden, og prøv igen.';
  @override
  String get readFailed => 'De valgte elementer kunne ikke læses. Kontrollér, at de stadig er tilgængelige, og vælg dem igen.';
  @override
  String get mediaFailed => 'Fotobiblioteket kunne ikke åbnes. Prøv igen, eller vælg en fil.';
  @override
  late final _Translations$sendTab$mobile$da mobile = _Translations$sendTab$mobile$da._(_root);
  @override
  String get ready => 'Klar til at modtage';
  @override
  String get startingReceiver => 'Starter modtagelse';
  @override
  String get replaceContent => 'Erstat valg';
  @override
  String get dropToReplace => 'Slip for at erstatte de valgte filer';
  @override
  String get noDevices => 'Ingen enheder i nærheden';
  @override
  String get chooseDevice => 'Vælg enhed';
  @override
  String get connectByIp => 'Forbind via IP';
  @override
  String get preparingShare => 'Forbereder delt indhold';
  @override
  String get connecting => 'Opretter forbindelse til enheden';
  @override
  String get scanning => 'Søger efter enheder i nærheden…';
  @override
  String get discoveryHint => 'Åbn Kaze på begge enheder, og slut dem til samme netværk.';
  @override
  String sendTo({required Object device}) => 'Send til ${device}';
  @override
  String get ipSuffix => 'Sidste oktet';
  @override
  String get dropHere => 'Slip filer eller mapper her';
  @override
  String get selectFiles => 'Vælg filer';
  @override
  String get receiveHere => 'Modtag næste overførsel her';
  @override
  String get currentBatch => 'Senest modtaget';
  @override
  String get nextBatch => 'Næste overførsel gemmes i';
  @override
  String get restoreFolder => 'Brug standardmappe';
  @override
  String get invalidFolder => 'Vælg én eksisterende mappe til den næste overførsel.';
  @override
  String get shareFailed => 'Nogle delte filer kunne ikke åbnes. Vælg dem igen i Kaze.';
  @override
  String get pickerFailed => 'Filvælgeren kunne ikke åbnes. Prøv at dele filerne med Kaze via filhåndteringen.';
  @override
  String get unreadableSelection => 'Nogle af de valgte filer kunne ikke læses. Vælg dem igen.';
  @override
  String get cameraFailed => 'Billedet kunne ikke tages. Prøv igen, eller vælg et billede i Album.';
  @override
  String get transfers => 'Overførsler';
  @override
  String get chooseContent => 'Vælg, hvad du vil sende';
  @override
  String get transfer => 'Overførsel';
  @override
  String get attribution => 'Cedarflake vedligeholder Kaze som et selvstændigt projekt baseret på LocalSend.';
  @override
  String get title => 'Send';
  @override
  late final _Translations$sendTab$selection$da selection = _Translations$sendTab$selection$da._(_root);
  @override
  late final _Translations$sendTab$picker$da picker = _Translations$sendTab$picker$da._(_root);
  @override
  String get shareIntentInfo => 'Du kan også vælge filer med funktionen „Del“ på din telefon.';
  @override
  String get nearbyDevices => 'Enheder i nærheden';
  @override
  String get thisDevice => 'Denne enhed';
  @override
  String get scan => 'Søg efter enheder';
  @override
  String get manualSending => 'Manuel afsendelse';
  @override
  String get sendMode => 'Sendemåde';
  @override
  late final _Translations$sendTab$sendModes$da sendModes = _Translations$sendTab$sendModes$da._(_root);
  @override
  String get sendModeHelp => 'Forklaring';
  @override
  String get help => 'Kontrollér, at begge enheder er på samme netværk.';
  @override
  String get placeItems => 'Slip indholdet for at dele det.';
}

// Path: settingsTab
class _Translations$settingsTab$da extends Translations$settingsTab$en {
  _Translations$settingsTab$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Indstillinger';
  @override
  late final _Translations$settingsTab$general$da general = _Translations$settingsTab$general$da._(_root);
  @override
  late final _Translations$settingsTab$receive$da receive = _Translations$settingsTab$receive$da._(_root);
  @override
  late final _Translations$settingsTab$send$da send = _Translations$settingsTab$send$da._(_root);
  @override
  late final _Translations$settingsTab$network$da network = _Translations$settingsTab$network$da._(_root);
  @override
  late final _Translations$settingsTab$other$da other = _Translations$settingsTab$other$da._(_root);
  @override
  String get advancedSettings => 'Avancerede indstillinger';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$da extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fejlsøgning';
  @override
  String get subTitle => 'Sammenlign disse indstillinger på begge enheder.';
  @override
  String get solution => 'Løsning:';
  @override
  String get fixButton => 'Tillad indgående forbindelser';
  @override
  late final _Translations$troubleshootPage$firewall$da firewall = _Translations$troubleshootPage$firewall$da._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$da noDiscovery = _Translations$troubleshootPage$noDiscovery$da._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$da noConnection = _Translations$troubleshootPage$noConnection$da._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$da extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Netværksgrænseflader';
  @override
  String get info =>
      'Kaze bruger som standard alle tilgængelige netværk. Vælg de netværk, der skal udelukkes, og genstart modtagelsen for at anvende ændringerne.';
  @override
  String get preview => 'Forhåndsvisning';
  @override
  String get whitelist => 'Tilladte netværk';
  @override
  String get blacklist => 'Blokerede netværk';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$da extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Delvist fuldført';
  @override
  String get timedOut => 'Tidsgrænse overskredet';
  @override
  String get declined => 'Afvist';
  @override
  String get withdrawn => 'Trukket tilbage';
  @override
  String get canceled => 'Annulleret';
  @override
  String get failed => 'Mislykkedes';
  @override
  String get clipboardFile => 'Fil fra udklipsholderen';
  @override
  String get clipboardExpired => 'Filen fra udklipsholderen er udløbet';
  @override
  String get earlier => 'Tidligere poster';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    n,
    one: '1 element',
    other: '${n} elementer',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    n,
    one: '1 overførsel',
    other: '${n} overførsler',
  );
  @override
  String get title => 'Historik';
  @override
  String get openFolder => 'Åbn mappe';
  @override
  String get deleteHistory => 'Ryd historik';
  @override
  String get empty => 'Ingen overførsler endnu';
  @override
  String get hint => 'Her vises filer og beskeder, du sender og modtager.';
  @override
  String get disabledHint => 'Slå „Gem i historik“ til i indstillingerne for at gemme oplysninger om nye overførsler.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$da entryActions = _Translations$receiveHistoryPage$entryActions$da._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$da extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apps (APK)';
  @override
  String get excludeSystemApps => 'Skjul systemapps';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Skjul apps, der ikke kan startes';
  @override
  String get filters => 'Filtrer apps';
  @override
  String get noResults => 'Ingen matchende apps';
  @override
  String get loadFailed => 'Apps kunne ikke indlæses';
  @override
  String apps({required Object n}) => '${n} apps';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$da extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synkroniser udklipsholder';
  @override
  String get clipboardSyncHint =>
      'Når funktionen er slået til på begge enheder, erstatter det, du sender via „Udklipsholder“, indholdet af den anden enheds udklipsholder. Kaze gemmer filer i 24 timer.';
  @override
  String get clipboardNotSaved => 'Indstillingen kunne ikke gemmes. Synkronisering er slået fra.';
  @override
  String get clipboardRevokePending => 'Synkronisering er midlertidigt slået fra. Prøv at gemme igen, før du genstarter Kaze.';
  @override
  String get clipboardUnavailable => 'Kræver en bekræftet, krypteret forbindelse.';
  @override
  String get title => 'Enhedsdetaljer';
  @override
  String get nickname => 'Kaldenavn';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Kun synligt på denne enhed. Lad feltet stå tomt for at bruge enhedsnavnet.';
  @override
  String get favorite => 'Favorit';
  @override
  String get verify => 'Bekræft enhedens identitet';
  @override
  String get verifyHint => 'Kontrollér, at ikonerne eller fingeraftrykkene er ens på begge enheder.';
  @override
  late final _Translations$deviceDetailsPage$info$da info = _Translations$deviceDetailsPage$info$da._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$da channels = _Translations$deviceDetailsPage$channels$da._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$da logs = _Translations$deviceDetailsPage$logs$da._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$da extends Translations$verifyPage$en {
  _Translations$verifyPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bekræft';
  @override
  String get icons => 'Ikoner';
  @override
  String get text => 'Tekst';
  @override
  String get question => 'Ser det ens ud på den anden enhed?';
}

// Path: receivePage
class _Translations$receivePage$da extends Translations$receivePage$en {
  _Translations$receivePage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Modtagelsen kunne ikke bekræftes. Genstart filmodtagelsen, og bed afsenderen om at prøve igen.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    n,
    one: 'vil sende dig en fil',
    other: 'vil sende dig ${n} filer',
  );
  @override
  String get subTitleMessage => 'sendte dig en besked:';
  @override
  String get subTitleLink => 'sendte dig et link:';
  @override
  String get canceled => 'Afsenderen har trukket anmodningen tilbage.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$da extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Modtages ikke';
  @override
  String selected({required Object selected, required Object total}) => 'Valgt: ${selected} af ${total}';
  @override
  String get title => 'Modtagelsesindstillinger';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Appmappe';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automatisk slået fra, fordi overførslen indeholder mapper.';
}

// Path: sendPage
class _Translations$sendPage$da extends Translations$sendPage$en {
  _Translations$sendPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Beregner kontrolsum (${curr} / ${n})';
  @override
  String get waiting => 'Venter på modtageren';
  @override
  String get rejected => 'Modtageren har afvist anmodningen.';
  @override
  String get tooManyAttempts => 'For mange forsøg med forkert pinkode';
  @override
  String get busy => 'Modtageren behandler en anden anmodning.';
}

// Path: progressPage
class _Translations$progressPage$da extends Translations$progressPage$en {
  _Translations$progressPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Filer modtaget';
  @override
  String get sent => 'Filer sendt';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    n,
    one: '1 fil',
    other: '${n} filer',
  );
  @override
  String get retry => 'Prøv igen';
  @override
  String get titleSending => 'Sender filer';
  @override
  String get titleReceiving => 'Modtager filer';
  @override
  String get savedToGallery => 'Gemt i Fotos';
  @override
  late final _Translations$progressPage$total$da total = _Translations$progressPage$total$da._(_root);
  @override
  late final _Translations$progressPage$remainingTime$da remainingTime = _Translations$progressPage$remainingTime$da._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$da extends Translations$webSharePage$en {
  _Translations$webSharePage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Del via link';
  @override
  String get loading => 'Forbereder downloadlink';
  @override
  String get stopping => 'Stopper deling via link';
  @override
  String get error => 'Downloadlinket kunne ikke oprettes';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    n,
    one: 'Åbn dette link i din browser',
    other: 'Åbn et af disse links i din browser',
  );
  @override
  String get requests => 'Anmodninger';
  @override
  String get noRequests => 'Ingen anmodninger endnu.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Acceptér anmodninger automatisk';
  @override
  String get requirePin => 'Kræv pinkode';
  @override
  String pinHint({required Object pin}) => 'Pinkoden er „${pin}“';
  @override
  String get encryptionHint => 'Kaze bruger et selvsigneret certifikat. Din browser kan bede dig om at bekræfte det.';
  @override
  String pendingRequests({required Object n}) => 'Afventende anmodninger: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$da extends Translations$webReceivePage$en {
  _Translations$webReceivePage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modtag via link';
}

// Path: aboutPage
class _Translations$aboutPage$da extends Translations$aboutPage$en {
  _Translations$aboutPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Om Kaze';
  @override
  List<String> get description => [
    'Med Kaze kan du sende filer, mapper og tekst mellem enheder på samme lokale netværk. Du behøver hverken en konto eller en internetforbindelse.',
  ];
  @override
  String get author => 'Udvikler';
  @override
  String get contributors => 'Bidragydere';
  @override
  String get packagers => 'Pakkeansvarlige';
  @override
  String get translators => 'Oversættere';
  @override
  String get licenses => 'Open source-licenser';
  @override
  String get diagnostics => 'Diagnosticering';
  @override
  String get project => 'Kaze på GitHub';
  @override
  String get credits => 'Tak til LocalSend';
}

// Path: donationPage
class _Translations$donationPage$da extends Translations$donationPage$en {
  _Translations$donationPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donér';
  @override
  String get info => 'LocalSend er gratis, open source og uden annoncer. Hvis du kan lide appen, kan du støtte udviklingen med en donation.';
  @override
  String donate({required Object amount}) => 'Donér ${amount}';
  @override
  String get thanks => 'Tusind tak for din støtte!';
  @override
  String get restore => 'Gendan køb';
}

// Path: diagnostics
class _Translations$diagnostics$da extends Translations$diagnostics$en {
  _Translations$diagnostics$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Fejlfindingstilstand';
  @override
  String get portableMode => 'Bærbar tilstand';
  @override
  String get executable => 'Sti til programfil';
  @override
  String get workingDirectory => 'Arbejdsmappe';
  @override
  String get settingsPath => 'Indstillingsfil';
  @override
  String get arguments => 'Startparametre';
  @override
  String get discovery => 'Søgning efter enheder';
  @override
  String get httpLogs => 'HTTP-logfiler';
  @override
  String get copyLogs => 'Kopiér alle logfiler';
  @override
  String get clearLogs => 'Ryd logfiler';
  @override
  String get clearSettings => 'Ryd indstillinger';
  @override
  String get clearWarning => 'Dine indstillinger, favoritter, din historik og enhedens identitet slettes. Genstart derefter Kaze.';
  @override
  String get resetIdentity => 'Nulstil enhedens identitet';
  @override
  String get resetWarning => 'Kaze opretter en ny identitet til denne enhed. Andre enheder skal bekræfte den igen.';
  @override
  String get fingerprint => 'Certifikatets fingeraftryk (SHA-256)';
  @override
  String get certificate => 'Certifikat';
  @override
  String get publicKey => 'Offentlig nøgle';
}

// Path: changelogPage
class _Translations$changelogPage$da extends Translations$changelogPage$en {
  _Translations$changelogPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Ændringsloggen kunne ikke indlæses.';
  @override
  String get translation => 'Oversættelse';
  @override
  String get mobile => 'Mobil';
  @override
  String get desktop => 'Computer';
  @override
  String get breaking => 'Inkompatibel ændring';
  @override
  String get other => 'Andre ændringer';
  @override
  String get fixes => 'Fejlrettelser';
  @override
  String get performance => 'Ydeevne';
  @override
  String get security => 'Sikkerhed';
  @override
  String get features => 'Nye funktioner';
  @override
  String get title => 'Ændringslog';
  @override
  String get preview => 'Prøveversion af Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Vælg en mappe i Stifinder til den næste overførsel, du modtager.',
      'Del fra en Android-app, eller vælg filer i Kaze, og send dem til flere enheder.',
      'Kaze bevarer det oprindelige ændringstidspunkt, når både kilden og destinationen understøtter det.',
    ],
    '0.1.0-beta.1': [
      'Favoritter er stadig synlige, når de er offline. Filer sendes kun til de valgte enheder, der er online.',
      'Når du opretter forbindelse via en IP-adresse, kan du vælge stjernen for at tjekke enheden og føje den til dine favoritter.',
      'Tryk på pilen ud for modtageren på din telefon eller tablet for at skifte enhed. Dine filer forbliver valgt.',
      'Hvis Kaze ikke kan åbne nogle af de delte filer, får du besked. Resten er stadig klar til at blive sendt.',
    ],
    '0.1.0-alpha.8': [
      'Tryk på enhedsikonet øverst på telefonen for at se netværksoplysninger eller slå modtagelse til og fra.',
      'Åbn den anden enheds oplysninger på begge enheder, og slå „Synkroniser udklipsholder“ til. Send tekst eller understøttede filer via „Udklipsholder“, og indsæt indholdet på den anden enhed. Der sendes ikke noget, når du blot kopierer.',
      'I Windows kan du i modtagermenuen se eller fravælge den mappe, du har valgt til næste overførsel. Din standardmappe ændres ikke.',
      'Åbn en overførsel i historikken for at se, hvilke filer der kom frem, også hvis overførslen blev annulleret eller kun delvist gennemført.',
      'Hvis en overførsel mislykkes, forklarer Kaze nu, hvad der skete, og hvad du kan gøre.',
      'Hent det separate kommandolinjeværktøj Kaze CLI til Windows, macOS eller Linux for at sende filer, mapper og tekst fra en terminal.',
    ],
    '0.1.0-alpha.7': [
      'På tablets med én kolonne kan du vælge filer og medier over enhedslisten. Enheder i nærheden vises nedenunder, når de kommer online.',
      'I visningen med to kolonner kan du vælge en enhed ved at trykke på dens række. Brug stjernen til at administrere favoritter og infoknappen til at se oplysninger.',
      'På en tablet med to kolonner kan du trykke på „Send“, før du vælger en enhed. Vælg en eller flere modtagere, eller luk panelet for at beholde din kladde.',
      'Når du drejer tabletten, bliver filer og modtagere ved med at være valgt, også når Favoritter er åben.',
    ],
    '0.1.0-alpha.6': [
      'Klik på „Send“ på computeren for at vælge en eller flere enheder. Hvis du allerede har valgt enheder, starter overførslen straks. Kaze husker dit valg til næste gang.',
      'Klik på en enheds række på computeren for at vælge den. Med stjernen og infoknappen kan du administrere favoritter og se oplysninger uden at ændre dit valg.',
      'Enhedsdetaljer, historik og indstillinger har nu samme sideovergange og følger systemets indstilling for reduceret bevægelse.',
      'Følg overførslen af hver enkelt fil. De valgte filer, du endnu ikke har sendt, bevares, når du lukker resultatet.',
      'Åbn en overførsel i historikken for at se filerne. Ældre poster uden et fælles overførselsnummer vises separat.',
      'På Android kan du gemme modtagne filer i systemets mappe Overførsler. Billeder delt fra galleriet bevarer om muligt det oprindelige ændringstidspunkt.',
      'Hent udvalgte filer eller hele overførslen som en ZIP-fil via et delt link.',
      'Vælg den Android-APK, der passer til enheden, for at hente en mindre opdatering.',
    ],
    '0.1.0-alpha.5': [
      'Se efter det nye ikon med et jordegern på din computer og telefon.',
      'Prøv de nye kastanjefarver i lyst eller mørkt tema. Vælg „Kaze“ under „Indstillinger → Farve“ for at skifte fra systemets eller dine egne farver.',
      'På Android vises jordegernet også på temaikoner, i hurtigindstillinger og i notifikationer om overførsler.',
      'På macOS forsvinder det tidligere resultat fra Dock-ikonet, når du lukker resultatet eller starter en ny overførsel.',
    ],
    '0.1.0-alpha.4': [
      'Drej telefonen til liggende format for at se filer og enheder i nærheden side om side. Sendeknappen er stadig synlig, når du ruller gennem filerne.',
      'Drej tabletten, eller juster størrelsen på den delte visning, uden at miste de valgte filer og enheder. Brede vinduer viser to kolonner.',
      'Gennemse billeder delt fra Android, mens miniaturebilleder indlæses i baggrunden.',
      'Når du lukker delingspanelet, vises der ikke længere kortvarigt en anden enhed eller en tom Kaze-skærm.',
      'Lange filnavne bliver på én linje, når du gennemgår indgående filer.',
    ],
    '0.1.0-alpha.3': [
      'Følg forløbet i overførselsvisningen, og åbn destinationsmappen fra enhedens række.',
      'Gennemgå indgående filer, beskeder og links direkte i overførselsvisningen. Du vender tilbage til dit tidligere valg, når du er færdig.',
      'Når du deler fra en anden Android-app, er denne app stadig synlig bag Kaze-panelet.',
      'Du finder Kaze under „Send til“ i Stifinder.',
    ],
    '0.1.0-alpha.2': [
      'Du kan ændre vinduets størrelse, maksimere det og gendanne det. Enheder i nærheden og valgte filer vises stadig side om side.',
      'Slå „Husk vinduets størrelse og placering“ til i indstillingerne, så Kaze åbner med vinduets seneste normale størrelse.',
    ],
    '0.1.0-alpha.1': [
      'Send filer fra din computer, eller vælg en mappe til den næste indgående overførsel.',
      'Del fra en app på din telefon, gennemgå de valgte filer, og vælg en eller flere enheder.',
      'Det oprindelige ændringstidspunkt bevares, når både kilden og destinationen understøtter det.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$da extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Nyheder i ${version}';
  @override
  late final _Translations$whatsNewPage$changes$da changes = _Translations$whatsNewPage$changes$da._(_root);
}

// Path: dialogs
class _Translations$dialogs$da extends Translations$dialogs$en {
  _Translations$dialogs$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$da addFile = _Translations$dialogs$addFile$da._(_root);
  @override
  late final _Translations$dialogs$openFile$da openFile = _Translations$dialogs$openFile$da._(_root);
  @override
  late final _Translations$dialogs$addressInput$da addressInput = _Translations$dialogs$addressInput$da._(_root);
  @override
  late final _Translations$dialogs$cancelSession$da cancelSession = _Translations$dialogs$cancelSession$da._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$da cannotOpenFile = _Translations$dialogs$cannotOpenFile$da._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$da encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$da._(_root);
  @override
  late final _Translations$dialogs$errorDialog$da errorDialog = _Translations$dialogs$errorDialog$da._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$da favoriteDialog = _Translations$dialogs$favoriteDialog$da._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$da favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$da._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$da favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$da._(_root);
  @override
  late final _Translations$dialogs$fileInfo$da fileInfo = _Translations$dialogs$fileInfo$da._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$da fileNameInput = _Translations$dialogs$fileNameInput$da._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$da historyClearDialog = _Translations$dialogs$historyClearDialog$da._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$da localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$da._(_root);
  @override
  late final _Translations$dialogs$messageInput$da messageInput = _Translations$dialogs$messageInput$da._(_root);
  @override
  late final _Translations$dialogs$noFiles$da noFiles = _Translations$dialogs$noFiles$da._(_root);
  @override
  late final _Translations$dialogs$noPermission$da noPermission = _Translations$dialogs$noPermission$da._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$da notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$da._(_root);
  @override
  late final _Translations$dialogs$qr$da qr = _Translations$dialogs$qr$da._(_root);
  @override
  late final _Translations$dialogs$quickActions$da quickActions = _Translations$dialogs$quickActions$da._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$da quickSaveNotice = _Translations$dialogs$quickSaveNotice$da._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$da quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$da._(_root);
  @override
  late final _Translations$dialogs$pin$da pin = _Translations$dialogs$pin$da._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$da sendModeHelp = _Translations$dialogs$sendModeHelp$da._(_root);
  @override
  late final _Translations$dialogs$zoom$da zoom = _Translations$dialogs$zoom$da._(_root);
}

// Path: sanitization
class _Translations$sanitization$da extends Translations$sanitization$en {
  _Translations$sanitization$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Filnavn må ikke være tomt';
  @override
  String get invalid => 'Filnavn indeholder ugyldige tegn';
}

// Path: tray
class _Translations$tray$da extends Translations$tray$en {
  _Translations$tray$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Afslut Kaze';
  @override
  String get closeWindows => 'Afslut';
}

// Path: web
class _Translations$web$da extends Translations$web$en {
  _Translations$web$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Indtast pinkode';
  @override
  String get invalidPin => 'Ugyldig pinkode';
  @override
  String get tooManyAttempts => 'For mange forsøg';
  @override
  String get rejected => 'Afvist';
  @override
  String get files => 'Filer';
  @override
  String get fileName => 'Filnavn';
  @override
  String get size => 'Størrelse';
}

// Path: assetPicker
class _Translations$assetPicker$da extends Translations$assetPicker$en {
  _Translations$assetPicker$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Bekræft';
  @override
  String get cancel => 'Annuller';
  @override
  String get edit => 'Rediger';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Indlæsning mislykkedes';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Forhåndsvisning';
  @override
  String get select => 'Vælg';
  @override
  String get emptyList => 'Tom liste';
  @override
  String get unSupportedAssetType => 'Ikke-understøttet filtype.';
  @override
  String get unableToAccessAll => 'Kan ikke tilgå alle filer på enheden';
  @override
  String get viewingLimitedAssetsTip => 'Vis kun de filer og album, som appen har adgang til.';
  @override
  String get changeAccessibleLimitedAssets => 'Tryk for at ændre, hvilke filer appen har adgang til';
  @override
  String get accessAllTip =>
      'Appen kan kun tilgå nogle filer på enheden. Gå til systemindstillingerne, og giv den adgang til alle medier på enheden.';
  @override
  String get goToSystemSettings => 'Gå til systemindstillinger';
  @override
  String get accessLimitedAssets => 'Fortsæt med begrænset adgang';
  @override
  String get accessiblePathName => 'Tilgængelige filer';
  @override
  String get sTypeAudioLabel => 'Lyd';
  @override
  String get sTypeImageLabel => 'Billede';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Andre medier';
  @override
  String get sActionPlayHint => 'Afspil';
  @override
  String get sActionPreviewHint => 'Forhåndsvisning';
  @override
  String get sActionSelectHint => 'Vælg';
  @override
  String get sActionSwitchPathLabel => 'Skift mappe';
  @override
  String get sActionUseCameraHint => 'Brug kamera';
  @override
  String get sNameDurationLabel => 'Varighed';
  @override
  String get sUnitAssetCountLabel => 'Antal';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$da extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Enhedsnavn:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$da extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Spørg hver gang';
  @override
  String get favorites => 'Kun favoritter';
  @override
  String get on => 'Alle enheder';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$da extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Vælg indhold';
  @override
  String get contentHint => 'Filer, mapper, billeder eller tekst';
  @override
  String get receiverOff => 'Modtagelse er slået fra';
  @override
  String get stoppingReceiver => 'Stopper modtagelse';
  @override
  String get receiverInUse => 'Du kan ændre dette, når alle overførsler og delinger er afsluttet.';
  @override
  String get receiverChanged => 'Status for modtagelse er ændret. Kontrollér den, og prøv igen.';
  @override
  String get receiverStopFailed => 'Det er ikke bekræftet, at modtagelsen er stoppet.';
  @override
  String selected({required Object n}) => 'Valgt: ${n}';
  @override
  String get clear => 'Ryd';
  @override
  String get cleared => 'Valg ryddet';
  @override
  String get undo => 'Fortryd';
  @override
  String get newDevice => 'Tilføj enhed';
  @override
  String get to => 'Send til';
  @override
  String several({required Object n}) => 'Send til ${n} enheder';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Gennemse filer';
  @override
  String get browseHint => 'Vælg flere filer i systemets filvælger';
  @override
  String get folder => 'Vælg mappe';
  @override
  String get folderHint => 'Medtag filer i undermapper';
  @override
  String get emptyFolder => 'Mappen indeholder ingen filer, der kan sendes.';
  @override
  String get receive => 'Modtag filer?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$da extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Klar til at sende';
  @override
  String get empty => 'Intet valgt endnu';
  @override
  String pasteHint({required Object shortcut}) => 'Tryk på ${shortcut} for at indsætte filer, billeder eller tekst';
  @override
  String get remove => 'Fjern fra valg';
  @override
  String get clear => 'Ryd valg';
  @override
  String get title => 'Valg';
  @override
  String files({required Object files}) => 'Valgt: ${files}';
  @override
  String size({required Object size}) => 'Størrelse: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$da extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Album';
  @override
  String get images => 'Billeder';
  @override
  String get audio => 'Lyd';
  @override
  String get videos => 'Videoer';
  @override
  String get otherFiles => 'Andre filer';
  @override
  String get file => 'Fil';
  @override
  String get folder => 'Mappe';
  @override
  String get media => 'Medier';
  @override
  String get text => 'Tekst';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Udklipsholder';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$da extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Én modtager';
  @override
  String get multiple => 'Flere modtagere';
  @override
  String get link => 'Del via link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$da extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Generelt';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$da brightnessOptions = _Translations$settingsTab$general$brightnessOptions$da._(
    _root,
  );
  @override
  String get color => 'Farve';
  @override
  late final _Translations$settingsTab$general$colorOptions$da colorOptions = _Translations$settingsTab$general$colorOptions$da._(_root);
  @override
  String get language => 'Sprog';
  @override
  late final _Translations$settingsTab$general$languageOptions$da languageOptions = _Translations$settingsTab$general$languageOptions$da._(_root);
  @override
  String get saveWindowPlacement => 'Husk vinduets placering ved afslutning';
  @override
  String get saveWindowPlacementWindows => 'Husk vinduets størrelse og placering';
  @override
  String get alwaysOnTop => 'Altid øverst';
  @override
  String get alwaysOnTopUnavailable => 'Understøttes ikke på Wayland';
  @override
  String get minimizeToTray => 'Minimer til meddelelsesområdet eller menulinjen ved lukning';
  @override
  String get launchAtStartup => 'Start automatisk efter login';
  @override
  String get launchMinimized => 'Skjul vinduet ved automatisk start';
  @override
  String get showInContextMenu => 'Vis Kaze i menuerne i Stifinder';
  @override
  String get contextMenuHint => 'Højreklik på filer, og vælg „Send til → Kaze“. Højreklik på et tomt område i en mappe for at modtage filer der.';
  @override
  String get softwareRendering => 'Softwarerendering';
  @override
  String get softwareRenderingDescription =>
      'Brug dette, hvis vinduet forbliver tomt, har grafikfejl eller lukker ved start. Træder i kraft efter en genstart.';
  @override
  String get animations => 'Animationer';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$da extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modtag';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Afslut automatisk';
  @override
  String get destination => 'Gem i mappe';
  @override
  String get downloads => 'Overførsler';
  @override
  String get saveToGallery => 'Gem medier i galleriet';
  @override
  String get saveToHistory => 'Gem i historik';
  @override
  String get verifyChecksums => 'Kontrollér kontrolsummer ved modtagelse';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$da extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Send';
  @override
  String get shareViaLinkAutoAccept => 'Acceptér automatisk anmodninger ved deling via link';
  @override
  String get createChecksums => 'Opret kontrolsummer ved afsendelse af filer';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$da extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Netværk';
  @override
  String get needRestart => 'Genstart modtagelsen for at anvende ændringerne';
  @override
  String get server => 'Filmodtagelse';
  @override
  String get alias => 'Enhedsnavn';
  @override
  String get deviceType => 'Enhedstype';
  @override
  late final _Translations$settingsTab$network$deviceTypes$da deviceTypes = _Translations$settingsTab$network$deviceTypes$da._(_root);
  @override
  String get deviceModel => 'Enhedsmodel';
  @override
  String get port => 'Port';
  @override
  String get network => 'Netværk';
  @override
  late final _Translations$settingsTab$network$networkOptions$da networkOptions = _Translations$settingsTab$network$networkOptions$da._(_root);
  @override
  String get discoveryTimeout => 'Tidsgrænse for søgning (ms)';
  @override
  String get invalidTimeout => 'Angiv et positivt helt antal millisekunder.';
  @override
  String get useSystemName => 'Brug systemnavn';
  @override
  String get generateRandomAlias => 'Generér enhedsnavn';
  @override
  String portWarning({required Object defaultPort}) =>
      'Andre enheder kan muligvis ikke finde denne enhed med den valgte port. Standardport: ${defaultPort}';
  @override
  String get encryption => 'Kryptering';
  @override
  String get multicastGroup => 'Multicast-adresse';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Andre enheder kan muligvis ikke finde denne enhed med den valgte multicast-adresse. Standardadresse: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$da extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Andet';
  @override
  String get support => 'Støt LocalSend';
  @override
  String get donate => 'Donér';
  @override
  String get privacyPolicy => 'Privatlivspolitik';
  @override
  String get termsOfUse => 'Brugsbetingelser';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$da extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Handlingen kunne ikke fuldføres. Kontrollér dine tilladelser, eller gennemgå firewallindstillingerne manuelt.';
  @override
  String confirm({required Object port}) =>
      'Reglerne tillader indgående TCP- og UDP-forbindelser på port ${port} på alle netværksprofiler. Windows beder om administratorrettigheder.';
  @override
  String get preview => 'Se firewallkommandoer';
  @override
  String get symptom => 'Kan sende, men ikke modtage';
  @override
  String solution({required Object port}) => 'Kontrollér, at firewallen tillader Kaze at modtage TCP- og UDP-forbindelser på port ${port}.';
  @override
  String get openFirewall => 'Åbn firewallindstillinger';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$da extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Kan ikke finde en enhed';
  @override
  String get solution =>
      'Slut begge enheder til samme lokale netværk. Sammenlign port, multicast-adresse og kryptering. Du kan også oprette forbindelse via IP-adressen på enhedslisten.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$da extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ingen af enhederne kan oprette forbindelse';
  @override
  String get solution =>
      'Kontrollér, at modtagelse er slået til på begge enheder. Nogle gæstenetværk isolerer enhederne. Prøv et netværk, hvor enhederne kan kommunikere.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$da extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Åbn fil';
  @override
  String get showInFolder => 'Vis i mappe';
  @override
  String get info => 'Information';
  @override
  String get deleteFromHistory => 'Fjern fra historik';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$da extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Navn';
  @override
  String get version => 'Version';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$da extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Forbindelsesoplysninger';
  @override
  String get copy => 'Kopiér adresse og port';
  @override
  String get encrypted => 'Krypteret forbindelse';
  @override
  String get unencrypted => 'Ukrypteret forbindelse';
  @override
  String get mixed => 'Nogle adresser er ukrypterede';
  @override
  String get unavailable => 'Ingen lokal adresse tilgængelig';
  @override
  String get you => 'Dig';
  @override
  String get outgoing => 'Fra denne enhed';
  @override
  String get incoming => 'Fra den anden enhed';
  @override
  String get unreachable => 'Kunne ikke oprette forbindelse til nogen af adresserne';
  @override
  String get works => 'Virker';
  @override
  String get notTested => 'Ikke testet';
  @override
  String get failed => 'Mislykkedes';
  @override
  String get notSeen => 'Ikke modtaget';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$da extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Forbindelseshistorik';
  @override
  String get empty => 'Ingen forbindelser registreret endnu.';
  @override
  String get refresh => 'Opdater historik';
  @override
  String get copy => 'Kopiér forbindelseshistorik';
  @override
  String outbound({required Object protocol, required Object host}) => 'Forbundet via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Kunne ikke oprette forbindelse via ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Indgående forbindelse via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Multicast-meddelelse modtaget (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$da extends Translations$progressPage$total$en {
  _Translations$progressPage$total$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$da title = _Translations$progressPage$total$title$da._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Filer: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Størrelse: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Hastighed: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$da extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    m,
    other: '${m} min.',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('da'))(
    h,
    other: '${h} t.',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$da extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$da v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$da._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$da extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Føj til valg';
  @override
  String get content => 'Hvad vil du tilføje?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$da extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Åbn fil';
  @override
  String get content => 'Vil du åbne den modtagne fil?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$da extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Opret forbindelse til en enhed';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP-adresse';
  @override
  String get recentlyUsed => 'Senest brugt: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$da extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Stop overførslen?';
  @override
  String get content => 'Filer, der ikke er overført helt, skal sendes igen.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$da extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kan ikke åbne filen';
  @override
  String content({required Object file}) => 'Kontrollér, om „${file}“ er flyttet, omdøbt eller slettet.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$da extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kryptering deaktiveret';
  @override
  String get content => 'Når kryptering er slået fra, overføres data via ukrypteret HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$da extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$da extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoritter';
  @override
  String get noFavorites => 'Ingen favoritter endnu.';
  @override
  String get addFavorite => 'Tilføj';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$da extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fjern fra favoritter';
  @override
  String content({required Object name}) => 'Vil du fjerne „${name}“ fra dine favoritter?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$da extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Enheden er allerede blandt dine favoritter. Vælg „Gem“ for at opdatere oplysningerne.';
  @override
  String get titleAdd => 'Føj til favoritter';
  @override
  String get titleEdit => 'Rediger favorit';
  @override
  String get name => 'Enhedsnavn';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'IP-adresse';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Indtast et heltal mellem 1 og 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$da extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Filoplysninger';
  @override
  String get fileName => 'Filnavn:';
  @override
  String get path => 'Sti:';
  @override
  String get size => 'Størrelse:';
  @override
  String get sender => 'Afsender:';
  @override
  String get time => 'Tidspunkt:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$da extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Omdøb fil';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$da extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ryd historik';
  @override
  String get content => 'Vil du virkelig slette hele historikken?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$da extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Indstillingerne kunne ikke åbnes. Kontrollér tilladelserne for Kaze manuelt.';
  @override
  String get title => 'Tillad adgang til det lokale netværk';
  @override
  String get description => 'Giv Kaze adgang til det lokale netværk i systemindstillingerne for at finde enheder i nærheden og overføre filer.';
  @override
  String get gotoSettings => 'Åbn indstillinger';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$da extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Skriv besked';
  @override
  String get multiline => 'Flerlinjet';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$da extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ingen filer valgt';
  @override
  String get content => 'Vælg mindst én fil.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$da extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ingen tilladelse';
  @override
  String get content => 'Adgang nægtet. Kontrollér tilladelserne for Kaze i indstillingerne.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$da extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ikke tilgængelig';
  @override
  String get content => 'Funktionen er kun tilgængelig på:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$da extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-kode';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$da extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Omdøb flere filer';
  @override
  String get counter => 'Tal';
  @override
  String get prefix => 'Navnepræfiks';
  @override
  String get padZero => 'Tilføj foranstillede nuller';
  @override
  String get sortBeforeCount => 'Sortér først efter navn';
  @override
  String get random => 'Tilfældig';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$da extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Alle på dette netværk kan sende dig filer uden at spørge først.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$da extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze accepterer automatisk filer fra enheder i dine favoritter.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$da extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Alle, der åbner downloadlinket, skal bruge denne pinkode.';
  @override
  String get receiveHint => 'Afsenderen skal bruge denne pinkode for at sende filer til enheden.';
  @override
  String get field => 'Pinkode';
  @override
  String get retry => 'Forkert pinkode. Prøv igen.';
  @override
  String get setTitle => 'Vælg pinkode';
  @override
  String get title => 'Indtast pinkode';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$da extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sendemåder';
  @override
  String get single => 'Send til én enhed, og ryd valget, når overførslen er færdig.';
  @override
  String get multiple => 'Behold valget, så du kan sende det til flere enheder.';
  @override
  String get link => 'Del et link, så andre på samme netværk kan hente de valgte filer i en browser.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$da extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Forstør link';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$da extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get dark => 'Mørk';
  @override
  String get light => 'Lys';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$da extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Brugerdefineret';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$da extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get search => 'Søg efter sprog';
  @override
  String get noResults => 'Ingen matchende sprog';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$da extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobilenhed';
  @override
  String get desktop => 'Computer';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Kommandolinje';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$da extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Alle';
  @override
  String get filtered => 'Filtreret';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$da extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Samlet status (${time})';
  @override
  String get finishedError => 'Fuldført med fejl';
  @override
  String get canceledSender => 'Annulleret af afsenderen';
  @override
  String get canceledReceiver => 'Annulleret af modtageren';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$da extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$da._(TranslationsDa root) : this._root = root, super.internal(root);

  final TranslationsDa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Kryptering gør ikke længere overførsler langsommere. Den er blevet genaktiveret på denne enhed, hvis du tidligere havde slået den fra.',
    'Anmodninger fra favoritter accepteres nu automatisk. Dette er slået til som standard og kan deaktiveres i indstillingerne.',
    'På Android fortsætter overførsler, mens appen er i baggrunden, eller skærmen er slukket. På iOS skal appen stadig forblive i forgrunden.',
  ];
}
