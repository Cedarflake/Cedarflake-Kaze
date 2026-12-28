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
class TranslationsSv extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsSv({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.sv,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <sv>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsSv _root = this; // ignore: unused_field

  @override
  TranslationsSv $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSv(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$sv safety = _Translations$safety$sv._(_root);
  @override
  late final _Translations$failures$sv failures = _Translations$failures$sv._(_root);
  @override
  late final _Translations$general$sv general = _Translations$general$sv._(_root);
  @override
  late final _Translations$receiveTab$sv receiveTab = _Translations$receiveTab$sv._(_root);
  @override
  late final _Translations$favoriteDevices$sv favoriteDevices = _Translations$favoriteDevices$sv._(_root);
  @override
  late final _Translations$sendTab$sv sendTab = _Translations$sendTab$sv._(_root);
  @override
  late final _Translations$settingsTab$sv settingsTab = _Translations$settingsTab$sv._(_root);
  @override
  late final _Translations$troubleshootPage$sv troubleshootPage = _Translations$troubleshootPage$sv._(_root);
  @override
  late final _Translations$networkInterfacesPage$sv networkInterfacesPage = _Translations$networkInterfacesPage$sv._(_root);
  @override
  late final _Translations$receiveHistoryPage$sv receiveHistoryPage = _Translations$receiveHistoryPage$sv._(_root);
  @override
  late final _Translations$apkPickerPage$sv apkPickerPage = _Translations$apkPickerPage$sv._(_root);
  @override
  late final _Translations$deviceDetailsPage$sv deviceDetailsPage = _Translations$deviceDetailsPage$sv._(_root);
  @override
  late final _Translations$verifyPage$sv verifyPage = _Translations$verifyPage$sv._(_root);
  @override
  late final _Translations$receivePage$sv receivePage = _Translations$receivePage$sv._(_root);
  @override
  late final _Translations$receiveOptionsPage$sv receiveOptionsPage = _Translations$receiveOptionsPage$sv._(_root);
  @override
  late final _Translations$sendPage$sv sendPage = _Translations$sendPage$sv._(_root);
  @override
  late final _Translations$progressPage$sv progressPage = _Translations$progressPage$sv._(_root);
  @override
  late final _Translations$webSharePage$sv webSharePage = _Translations$webSharePage$sv._(_root);
  @override
  late final _Translations$webReceivePage$sv webReceivePage = _Translations$webReceivePage$sv._(_root);
  @override
  late final _Translations$aboutPage$sv aboutPage = _Translations$aboutPage$sv._(_root);
  @override
  late final _Translations$donationPage$sv donationPage = _Translations$donationPage$sv._(_root);
  @override
  late final _Translations$diagnostics$sv diagnostics = _Translations$diagnostics$sv._(_root);
  @override
  late final _Translations$changelogPage$sv changelogPage = _Translations$changelogPage$sv._(_root);
  @override
  late final _Translations$whatsNewPage$sv whatsNewPage = _Translations$whatsNewPage$sv._(_root);
  @override
  late final _Translations$aliasGenerator$sv aliasGenerator = _Translations$aliasGenerator$sv._(_root);
  @override
  late final _Translations$dialogs$sv dialogs = _Translations$dialogs$sv._(_root);
  @override
  late final _Translations$sanitization$sv sanitization = _Translations$sanitization$sv._(_root);
  @override
  late final _Translations$tray$sv tray = _Translations$tray$sv._(_root);
  @override
  late final _Translations$web$sv web = _Translations$web$sv._(_root);
  @override
  late final _Translations$assetPicker$sv assetPicker = _Translations$assetPicker$sv._(_root);
}

// Path: safety
class _Translations$safety$sv extends Translations$safety$en {
  _Translations$safety$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Overifierad enhet';
  @override
  String get review => 'Kontrollera avsändaren innan du godkänner';
  @override
  String get manual => 'Öppna i filhanteraren';
  @override
  String get manualHint => 'Kaze har sparat filen men öppnar den inte. Kontrollera filnamnet och varifrån filen kommer innan du öppnar den.';
}

// Path: failures
class _Translations$failures$sv extends Translations$failures$en {
  _Translations$failures$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Det gick inte att uppdatera historiken. Försök igen.';
  @override
  String get deviceName => 'Det gick inte att hämta enhetsnamnet. Ange ett namn eller låt Kaze skapa ett.';
  @override
  String get setting => 'Det gick inte att spara inställningen. Försök igen.';
  @override
  String get pinLimit => 'Be mottagaren kontrollera PIN-koden och starta om mottagningen innan du skickar igen.';
  @override
  String get clipboardRead => 'Det gick inte att läsa urklippet. Kopiera innehållet igen och försök på nytt.';
  @override
  String get clipboardWrite => 'Det gick inte att uppdatera urklippet';
  @override
  String get clipboardWriteHint => 'Innehållet har tagits emot i Kaze. Kopiera det från överföringen.';
  @override
  String get clipboardRevoked => 'Urklipp synkroniseras inte med den här enheten. Starta en ny överföring för att skicka som vanligt.';
  @override
  String get clipboardMissing => 'En kopierad fil är inte längre tillgänglig. Kopiera den igen.';
  @override
  String get unreachable => 'Det går inte att nå mottagaren';
  @override
  String get unreachableHint => 'Anslut båda enheterna till samma nätverk. Öppna Kaze på den andra enheten och slå på mottagningen.';
  @override
  String get address => 'Det går inte att nå enheten';
  @override
  String get addressHint => 'Kontrollera adressen och porten och se till att den andra enheten är redo att ta emot filer.';
  @override
  String get localAddress => 'Adressen tillhör den här enheten';
  @override
  String get localAddressHint => 'Ange adressen till den enhet du vill ansluta till.';
  @override
  String get identity => 'Enheten kunde inte verifieras';
  @override
  String get identityHint => 'Jämför enhetsuppgifterna med den andra personen och välj sedan enheten igen.';
  @override
  String get timeout => 'Tidsgränsen för anslutningen överskreds';
  @override
  String get timeoutHint => 'Kontrollera anslutningen på båda enheterna och försök igen.';
  @override
  String get interrupted => 'Överföringen avbröts';
  @override
  String get interruptedHint => 'Kontrollera vilka filer som kom fram. När anslutningen är tillbaka kan avsändaren skicka de filer som saknas igen.';
  @override
  String get busy => 'Den förra överföringen håller på att avslutas';
  @override
  String get busyHint => 'Försök igen om en liten stund.';
  @override
  String get expired => 'Förfrågan har gått ut';
  @override
  String get expiredHint => 'Be avsändaren skicka filerna igen.';
  @override
  String get checksum => 'Filkontrollen misslyckades';
  @override
  String get checksumHint => 'Mottagna data stämmer inte överens med originalfilen. Försök överföra filen igen.';
  @override
  String get storage => 'Otillräckligt lagringsutrymme';
  @override
  String get storageHint => 'Frigör utrymme eller välj en annan mapp. Be sedan avsändaren skicka de filer som saknas igen.';
  @override
  String get save => 'Det gick inte att spara filen';
  @override
  String get saveHint => 'Kontrollera målmappen och att du har skrivbehörighet. Be sedan avsändaren försöka igen.';
  @override
  String get unreadable => 'Det går inte att läsa filen';
  @override
  String get unreadableHint => 'Kontrollera att filen finns kvar och välj den igen.';
  @override
  String get send => 'Det gick inte att slutföra sändningen';
  @override
  String get sendHint => 'Kontrollera de valda filerna och den mottagande enheten och försök igen.';
  @override
  String get receive => 'Det gick inte att slutföra mottagningen';
  @override
  String get receiveHint => 'Kontrollera målmappen och nätverket. Be sedan avsändaren försöka igen.';
  @override
  String get notSent => 'Inte skickat';
  @override
  String get notReceived => 'Inte mottaget';
  @override
  String get unconfirmed => 'Leveransen kunde inte bekräftas';
  @override
  String get unconfirmedHint => 'Kontrollera om filerna redan finns på den mottagande enheten innan du skickar dem igen.';
  @override
  String get startup => 'Kaze kunde inte starta';
  @override
  String get startupHint => 'Stäng Kaze och öppna appen igen.';
  @override
  String get receiver => 'Det gick inte att starta mottagningen. Kontrollera nätverks- och portinställningarna och försök igen.';
  @override
  String get folder => 'Det gick inte att öppna mappen. Kontrollera att den finns kvar.';
  @override
  String get gallery => 'Det gick inte att öppna bilderna. Öppna galleriappen för att se vad som sparats.';
  @override
  String get destination => 'Det går inte att spara i den här mappen. Välj en annan.';
  @override
  String get copy => 'Det gick inte att kopiera till urklipp. Försök igen.';
  @override
  String get openLink => 'Det gick inte att öppna länken. Kontrollera adressen eller kopiera den till webbläsaren.';
  @override
  String get logs => 'Anslutningshistoriken kunde inte läsas in';
  @override
  String get refreshLogs => 'Uppdateringen misslyckades. De tidigare posterna visas fortfarande.';
  @override
  String get shareLink => 'Kontrollera nätverket och se till att mottagningen är på. Försök sedan igen.';
  @override
  String get share => 'Det gick inte att dela innehållet. Välj filerna eller enheten igen.';
  @override
  String get favorite => 'Det gick inte att uppdatera favoriterna. Försök igen.';
  @override
  String get nickname => 'Det gick inte att spara smeknamnet. Försök igen.';
  @override
  String get summary => 'Ofullständig överföring';
}

// Path: general
class _Translations$general$sv extends Translations$general$en {
  _Translations$general$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Godkänn';
  @override
  String get accepted => 'Godkänd';
  @override
  String get add => 'Lägg till';
  @override
  String get advanced => 'Avancerat';
  @override
  String get cancel => 'Avbryt';
  @override
  String get close => 'Stäng';
  @override
  String get confirm => 'Bekräfta';
  @override
  String get continueStr => 'Fortsätt';
  @override
  String get copy => 'Kopiera';
  @override
  String get copiedToClipboard => 'Kopierat till urklipp';
  @override
  String get decline => 'Avböj';
  @override
  String get done => 'Klar';
  @override
  String get delete => 'Ta bort';
  @override
  String get edit => 'Redigera';
  @override
  String get error => 'Fel';
  @override
  String get example => 'Exempel';
  @override
  String get files => 'Filer';
  @override
  String get finished => 'Slutförd';
  @override
  String get hide => 'Dölj';
  @override
  String get off => 'Av';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'På';
  @override
  String get online => 'Online';
  @override
  String get open => 'Öppna';
  @override
  String get queue => 'Kö';
  @override
  String get quickSave => 'Spara automatiskt';
  @override
  String get quickSaveFromFavorites => 'Spara automatiskt från favoriter';
  @override
  String get renamed => 'Namn ändrat';
  @override
  String get reset => 'Ångra ändringar';
  @override
  String get restart => 'Starta om';
  @override
  String get settings => 'Inställningar';
  @override
  String get skipped => 'Hoppades över';
  @override
  String get start => 'Starta';
  @override
  String get stop => 'Stoppa';
  @override
  String get save => 'Spara';
  @override
  String get unchanged => 'Oförändrad';
  @override
  String get unknown => 'Okänd';
  @override
  String get noItemInClipboard => 'Urklipp är tomt.';
}

// Path: receiveTab
class _Translations$receiveTab$sv extends Translations$receiveTab$en {
  _Translations$receiveTab$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ta emot';
  @override
  late final _Translations$receiveTab$infoBox$sv infoBox = _Translations$receiveTab$infoBox$sv._(_root);
  @override
  late final _Translations$receiveTab$quickSave$sv quickSave = _Translations$receiveTab$quickSave$sv._(_root);
  @override
  String get link => 'Ta emot via länk';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$sv extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoriter';
  @override
  String get other => 'Andra enheter';
  @override
  String get missing => 'Hittades inte';
  @override
  String offlineGroup({required Object n}) => 'Otillgängliga favoriter (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Kunde inte ansluta till ${n} enheter';
  @override
  String get reconnect => 'Anslut igen';
  @override
  String get refresh => 'Sök efter otillgängliga favoriter igen';
  @override
  String get remembered => 'Enheten väljs igen när anslutningen återupprättas';
  @override
  String get connect => 'Anslut';
  @override
  String get save => 'Lägg även till i favoriter';
  @override
  String get update => 'Uppdatera och välj';
  @override
  String get removeFavorite => 'Ta bort från favoriter';
  @override
  String get ipRequired => 'Ange en IP-adress.';
  @override
  String get sticky => 'När du ansluter igen kontrollerar Kaze att det är samma enhet, även om adressen har ändrats.';
  @override
  String get fullAddress => 'Ange hela IP-adressen';
  @override
  String get shortAddress => 'Ange bara det sista talet';
  @override
  String get editAddress => 'Redigera adress';
  @override
  String get saveAndSelect => 'Spara och välj';
  @override
  String get check => 'Kontrollera enhet';
  @override
  String get checkHint => 'Kontrollera namnet och adressen innan du lägger till enheten i favoriter.';
  @override
  String get updateHint => 'Enheten finns redan bland favoriterna. Smeknamnet finns kvar när du uppdaterar adressen.';
}

// Path: sendTab
class _Translations$sendTab$sv extends Translations$sendTab$en {
  _Translations$sendTab$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Det finns inte plats för de valda objekten. Frigör utrymme på enheten och försök igen.';
  @override
  String get readFailed => 'Det gick inte att läsa de valda objekten. Kontrollera att de finns kvar och välj dem igen.';
  @override
  String get mediaFailed => 'Det gick inte att öppna bildbiblioteket. Försök igen eller välj en fil.';
  @override
  late final _Translations$sendTab$mobile$sv mobile = _Translations$sendTab$mobile$sv._(_root);
  @override
  String get ready => 'Redo att ta emot';
  @override
  String get startingReceiver => 'Startar mottagningen';
  @override
  String get replaceContent => 'Ersätt val';
  @override
  String get dropToReplace => 'Släpp för att ersätta det aktuella valet';
  @override
  String get noDevices => 'Inga enheter i närheten';
  @override
  String get chooseDevice => 'Välj enhet';
  @override
  String get connectByIp => 'Anslut via IP';
  @override
  String get preparingShare => 'Förbereder delat innehåll';
  @override
  String get connecting => 'Ansluter till enheten';
  @override
  String get scanning => 'Söker efter enheter i närheten…';
  @override
  String get discoveryHint => 'Öppna Kaze på båda enheterna och anslut dem till samma nätverk.';
  @override
  String sendTo({required Object device}) => 'Skicka till ${device}';
  @override
  String get ipSuffix => 'Sista oktetten';
  @override
  String get dropHere => 'Släpp filer eller mappar här';
  @override
  String get selectFiles => 'Välj filer';
  @override
  String get receiveHere => 'Ta emot nästa överföring här';
  @override
  String get currentBatch => 'Senast mottaget';
  @override
  String get nextBatch => 'Nästa överföring sparas i';
  @override
  String get restoreFolder => 'Använd standardmapp';
  @override
  String get invalidFolder => 'Välj en enda befintlig mapp för nästa överföring.';
  @override
  String get shareFailed => 'Vissa delade filer kunde inte öppnas. Välj dem igen i Kaze.';
  @override
  String get pickerFailed => 'Filväljaren kunde inte öppnas. Försök dela filerna med Kaze från filhanteraren.';
  @override
  String get unreadableSelection => 'Det gick inte att läsa vissa valda filer. Välj dem igen.';
  @override
  String get cameraFailed => 'Det gick inte att ta ett foto. Försök igen eller välj ett foto från Album.';
  @override
  String get transfers => 'Överföringar';
  @override
  String get chooseContent => 'Välj vad du vill skicka';
  @override
  String get transfer => 'Överföring';
  @override
  String get attribution => 'Cedarflake underhåller Kaze som ett fristående projekt baserat på LocalSend.';
  @override
  String get title => 'Skicka';
  @override
  late final _Translations$sendTab$selection$sv selection = _Translations$sendTab$selection$sv._(_root);
  @override
  late final _Translations$sendTab$picker$sv picker = _Translations$sendTab$picker$sv._(_root);
  @override
  String get shareIntentInfo => 'Du kan också använda funktionen ”Dela” på mobilen för att enklare välja filer.';
  @override
  String get nearbyDevices => 'Enheter i närheten';
  @override
  String get thisDevice => 'Den här enheten';
  @override
  String get scan => 'Sök efter enheter';
  @override
  String get manualSending => 'Skicka manuellt';
  @override
  String get sendMode => 'Sändningsläge';
  @override
  late final _Translations$sendTab$sendModes$sv sendModes = _Translations$sendTab$sendModes$sv._(_root);
  @override
  String get sendModeHelp => 'Förklaring';
  @override
  String get help => 'Kontrollera att båda enheterna är anslutna till samma nätverk.';
  @override
  String get placeItems => 'Släpp objekten för att dela dem.';
}

// Path: settingsTab
class _Translations$settingsTab$sv extends Translations$settingsTab$en {
  _Translations$settingsTab$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Inställningar';
  @override
  late final _Translations$settingsTab$general$sv general = _Translations$settingsTab$general$sv._(_root);
  @override
  late final _Translations$settingsTab$receive$sv receive = _Translations$settingsTab$receive$sv._(_root);
  @override
  late final _Translations$settingsTab$send$sv send = _Translations$settingsTab$send$sv._(_root);
  @override
  late final _Translations$settingsTab$network$sv network = _Translations$settingsTab$network$sv._(_root);
  @override
  late final _Translations$settingsTab$other$sv other = _Translations$settingsTab$other$sv._(_root);
  @override
  String get advancedSettings => 'Avancerade inställningar';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$sv extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Felsökning';
  @override
  String get subTitle => 'Jämför de här inställningarna på båda enheterna.';
  @override
  String get solution => 'Lösning:';
  @override
  String get fixButton => 'Tillåt inkommande anslutningar';
  @override
  late final _Translations$troubleshootPage$firewall$sv firewall = _Translations$troubleshootPage$firewall$sv._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$sv noDiscovery = _Translations$troubleshootPage$noDiscovery$sv._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$sv noConnection = _Translations$troubleshootPage$noConnection$sv._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$sv extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nätverksgränssnitt';
  @override
  String get info =>
      'Kaze använder alla tillgängliga nätverk som standard. Välj vilka som ska undantas och starta sedan om mottagningen för att använda ändringarna.';
  @override
  String get preview => 'Förhandsvisning';
  @override
  String get whitelist => 'Tillåtna nätverk';
  @override
  String get blacklist => 'Blockerade nätverk';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$sv extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Delvis slutförd';
  @override
  String get timedOut => 'Tidsgränsen överskreds';
  @override
  String get declined => 'Avböjd';
  @override
  String get withdrawn => 'Återkallad';
  @override
  String get canceled => 'Avbruten';
  @override
  String get failed => 'Misslyckades';
  @override
  String get clipboardFile => 'Fil från urklipp';
  @override
  String get clipboardExpired => 'Filen från urklipp har gått ut';
  @override
  String get earlier => 'Äldre poster';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    n,
    one: '1 objekt',
    other: '${n} objekt',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    n,
    one: '1 överföring',
    other: '${n} överföringar',
  );
  @override
  String get title => 'Historik';
  @override
  String get openFolder => 'Öppna mapp';
  @override
  String get deleteHistory => 'Rensa historiken';
  @override
  String get empty => 'Inga överföringar ännu';
  @override
  String get hint => 'Här visas filer och meddelanden som du skickar och tar emot.';
  @override
  String get disabledHint => 'Aktivera ”Spara i historiken” i inställningarna för att spara uppgifter om nya överföringar.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$sv entryActions = _Translations$receiveHistoryPage$entryActions$sv._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$sv extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Appar (APK)';
  @override
  String get excludeSystemApps => 'Uteslut systemappar';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Uteslut appar som inte kan startas';
  @override
  String get filters => 'Filtrera appar';
  @override
  String get noResults => 'Inga matchande appar';
  @override
  String get loadFailed => 'Det gick inte att läsa in apparna';
  @override
  String apps({required Object n}) => '${n} appar';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$sv extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synkronisera urklipp';
  @override
  String get clipboardSyncHint =>
      'När synkronisering är aktiverad på båda enheterna ersätter det du skickar via ”Urklipp” innehållet i den andra enhetens urklipp. Kaze sparar filerna i 24 timmar.';
  @override
  String get clipboardNotSaved => 'Inställningen kunde inte sparas. Synkroniseringen är avstängd.';
  @override
  String get clipboardRevokePending => 'Synkroniseringen är tillfälligt avstängd. Försök spara igen innan du startar om Kaze.';
  @override
  String get clipboardUnavailable => 'Kräver en verifierad, krypterad anslutning.';
  @override
  String get title => 'Enhetsdetaljer';
  @override
  String get nickname => 'Smeknamn';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Visas bara på den här enheten. Lämna fältet tomt för att använda enhetsnamnet.';
  @override
  String get favorite => 'Favorit';
  @override
  String get verify => 'Verifiera enheten';
  @override
  String get verifyHint => 'Kontrollera att ikonerna eller fingeravtrycken är likadana på båda enheterna.';
  @override
  late final _Translations$deviceDetailsPage$info$sv info = _Translations$deviceDetailsPage$info$sv._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$sv channels = _Translations$deviceDetailsPage$channels$sv._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$sv logs = _Translations$deviceDetailsPage$logs$sv._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$sv extends Translations$verifyPage$en {
  _Translations$verifyPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifiera';
  @override
  String get icons => 'Ikoner';
  @override
  String get text => 'Text';
  @override
  String get question => 'Ser det likadant ut på den andra enheten?';
}

// Path: receivePage
class _Translations$receivePage$sv extends Translations$receivePage$en {
  _Translations$receivePage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Mottagningen kunde inte bekräftas. Starta om filmottagningen och be avsändaren försöka igen.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    n,
    one: 'vill skicka en fil till dig',
    other: 'vill skicka ${n} filer till dig',
  );
  @override
  String get subTitleMessage => 'skickade ett meddelande till dig:';
  @override
  String get subTitleLink => 'skickade en länk till dig:';
  @override
  String get canceled => 'Avsändaren har återkallat förfrågan.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$sv extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Tas inte emot';
  @override
  String selected({required Object selected, required Object total}) => 'Valda: ${selected} av ${total}';
  @override
  String get title => 'Mottagningsalternativ';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Appmapp';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Inaktiverades automatiskt eftersom överföringen innehåller mappar.';
}

// Path: sendPage
class _Translations$sendPage$sv extends Translations$sendPage$en {
  _Translations$sendPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Beräknar kontrollsumma (${curr} / ${n})';
  @override
  String get waiting => 'Väntar på mottagaren';
  @override
  String get rejected => 'Mottagaren avböjde förfrågan.';
  @override
  String get tooManyAttempts => 'För många PIN-försök';
  @override
  String get busy => 'Mottagaren är upptagen med en annan förfrågan.';
}

// Path: progressPage
class _Translations$progressPage$sv extends Translations$progressPage$en {
  _Translations$progressPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Filer mottagna';
  @override
  String get sent => 'Filer skickade';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    n,
    one: '1 fil',
    other: '${n} filer',
  );
  @override
  String get retry => 'Försök igen';
  @override
  String get titleSending => 'Skickar filer';
  @override
  String get titleReceiving => 'Tar emot filer';
  @override
  String get savedToGallery => 'Sparat bland bilderna';
  @override
  late final _Translations$progressPage$total$sv total = _Translations$progressPage$total$sv._(_root);
  @override
  late final _Translations$progressPage$remainingTime$sv remainingTime = _Translations$progressPage$remainingTime$sv._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$sv extends Translations$webSharePage$en {
  _Translations$webSharePage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dela via länk';
  @override
  String get loading => 'Förbereder hämtningslänken';
  @override
  String get stopping => 'Avslutar länkdelningen';
  @override
  String get error => 'Det gick inte att skapa hämtningslänken';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    n,
    one: 'Öppna länken i webbläsaren',
    other: 'Öppna en av länkarna i webbläsaren',
  );
  @override
  String get requests => 'Förfrågningar';
  @override
  String get noRequests => 'Inga förfrågningar ännu.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Godkänn förfrågningar automatiskt';
  @override
  String get requirePin => 'Kräv PIN-kod';
  @override
  String pinHint({required Object pin}) => 'PIN-koden är ”${pin}”';
  @override
  String get encryptionHint => 'Kaze använder ett självsignerat certifikat. Webbläsaren kan be dig bekräfta det.';
  @override
  String pendingRequests({required Object n}) => 'Väntande förfrågningar: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$sv extends Translations$webReceivePage$en {
  _Translations$webReceivePage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ta emot via länk';
}

// Path: aboutPage
class _Translations$aboutPage$sv extends Translations$aboutPage$en {
  _Translations$aboutPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Om Kaze';
  @override
  List<String> get description => [
    'Med Kaze kan du skicka filer, mappar och text mellan enheter i samma lokala nätverk. Du behöver varken ett konto eller en internetanslutning.',
  ];
  @override
  String get author => 'Upphovsperson';
  @override
  String get contributors => 'Bidragsgivare';
  @override
  String get packagers => 'Paketerare';
  @override
  String get translators => 'Översättare';
  @override
  String get licenses => 'Licenser för öppen källkod';
  @override
  String get diagnostics => 'Diagnostik';
  @override
  String get project => 'Kaze på GitHub';
  @override
  String get credits => 'Tack till LocalSend';
}

// Path: donationPage
class _Translations$donationPage$sv extends Translations$donationPage$en {
  _Translations$donationPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donera';
  @override
  String get info => 'LocalSend är en fri app med öppen källkod och utan annonser. Om du gillar appen kan du stödja utvecklingen genom att donera.';
  @override
  String donate({required Object amount}) => 'Donera ${amount}';
  @override
  String get thanks => 'Tack så mycket!';
  @override
  String get restore => 'Återställ köp';
}

// Path: diagnostics
class _Translations$diagnostics$sv extends Translations$diagnostics$en {
  _Translations$diagnostics$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Felsökningsläge';
  @override
  String get portableMode => 'Portabelt läge';
  @override
  String get executable => 'Sökväg till programfilen';
  @override
  String get workingDirectory => 'Arbetsmapp';
  @override
  String get settingsPath => 'Inställningsfil';
  @override
  String get arguments => 'Startparametrar';
  @override
  String get discovery => 'Enhetssökning';
  @override
  String get httpLogs => 'HTTP-loggar';
  @override
  String get copyLogs => 'Kopiera alla loggar';
  @override
  String get clearLogs => 'Rensa loggar';
  @override
  String get clearSettings => 'Rensa inställningar';
  @override
  String get clearWarning => 'Dina inställningar, favoriter, din historik och enhetens identitet tas bort. Starta sedan om Kaze.';
  @override
  String get resetIdentity => 'Återställ enhetens identitet';
  @override
  String get resetWarning => 'Kaze skapar en ny identitet för den här enheten. Andra enheter behöver verifiera den igen.';
  @override
  String get fingerprint => 'Certifikatets fingeravtryck (SHA-256)';
  @override
  String get certificate => 'Certifikat';
  @override
  String get publicKey => 'Offentlig nyckel';
}

// Path: changelogPage
class _Translations$changelogPage$sv extends Translations$changelogPage$en {
  _Translations$changelogPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Det gick inte att läsa in ändringsloggen.';
  @override
  String get translation => 'Översättning';
  @override
  String get mobile => 'Mobil';
  @override
  String get desktop => 'Dator';
  @override
  String get breaking => 'Inkompatibel ändring';
  @override
  String get other => 'Övriga ändringar';
  @override
  String get fixes => 'Felkorrigeringar';
  @override
  String get performance => 'Prestanda';
  @override
  String get security => 'Säkerhet';
  @override
  String get features => 'Nya funktioner';
  @override
  String get title => 'Ändringslogg';
  @override
  String get preview => 'Förhandsversion av Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Välj en mapp i Utforskaren för nästa omgång filer du tar emot.',
      'Dela från en Android-app eller välj filer i Kaze och skicka dem till flera enheter.',
      'Kaze bevarar den ursprungliga ändringstiden när både källan och målet har stöd för det.',
    ],
    '0.1.0-beta.1': [
      'Favoritenheter visas även när de är offline. Bara valda enheter som är online får filerna.',
      'Välj stjärnan när du ansluter via en IP-adress för att kontrollera enheten och lägga till den bland favoriterna.',
      'Tryck på pilen bredvid mottagaren på mobilen eller surfplattan för att byta enhet. Dina filer förblir valda.',
      'Om några av de delade filerna inte går att öppna meddelar Kaze dig. Resten är fortfarande klara att skickas.',
    ],
    '0.1.0-alpha.8': [
      'Tryck på enhetsikonen högst upp på mobilen för att se nätverksuppgifter eller slå på och av mottagningen.',
      'Öppna uppgifterna om den andra enheten på båda enheterna och slå på ”Synkronisera urklipp”. Skicka text eller filer som stöds via ”Urklipp” och klistra sedan in innehållet på den andra enheten. Inget skickas när du bara kopierar.',
      'I Windows kan du öppna mottagningsmenyn för att se vilken mapp du valt för nästa överföring eller ångra valet. Standardmappen ändras inte.',
      'Öppna en överföring i historiken för att se vilka filer som kom fram, även om överföringen avbröts eller bara vissa filer togs emot.',
      'Om en överföring misslyckas förklarar Kaze nu vad som hände och vad du kan göra.',
      'Hämta det fristående kommandoradsverktyget Kaze CLI för Windows, macOS eller Linux för att skicka filer, mappar och text från en terminal.',
    ],
    '0.1.0-alpha.7': [
      'På surfplattor med en kolumn väljer du filer och medier ovanför enhetslistan. Enheter i närheten visas nedanför så snart de blir tillgängliga.',
      'Tryck på en enhetsrad i tvåkolumnsvyn för att välja enheten. Använd stjärnan för att hantera favoriter och informationsknappen för att visa detaljer.',
      'På surfplattor med två kolumner kan du trycka på ”Skicka” innan du väljer enhet. Välj en eller flera mottagare eller stäng panelen för att behålla utkastet.',
      'Valda filer och mottagare finns kvar när du vrider surfplattan, även om du har Favoriter öppet.',
    ],
    '0.1.0-alpha.6': [
      'Klicka på ”Skicka” på datorn för att välja en eller flera enheter. Om enheter redan har valts startar överföringen direkt. Kaze kommer ihåg valet till nästa gång.',
      'Klicka på en enhetsrad på datorn för att välja enheten. Med stjärnan och informationsknappen kan du hantera favoriter och visa detaljer utan att ändra urvalet.',
      'Enhetsdetaljer, historik och inställningar använder nu samma sidövergångar och följer systemets inställning för minskad rörelse.',
      'Följ överföringen av varje fil. Det du har valt men inte skickat finns kvar när du stänger resultatet.',
      'Öppna en överföring i historiken för att se filerna. Äldre poster som saknar gemensamt överföringsnummer visas separat.',
      'På Android kan du spara mottagna filer i systemmappen Hämtade filer. Foton som delas från galleriet behåller om möjligt sin ursprungliga ändringstid.',
      'Hämta valda filer eller hela överföringen som en ZIP-fil via en delad länk.',
      'Välj den APK-fil för Android som passar din enhet för att hämta en mindre uppdatering.',
    ],
    '0.1.0-alpha.5': [
      'Leta efter den nya ikonen med en jordekorre på datorn och mobilen.',
      'Prova de nya kastanjebruna färgerna i ljust eller mörkt tema. Välj ”Kaze” under ”Inställningar → Färg” för att byta från systemets eller dina egna färger.',
      'På Android syns jordekorren även i temaikoner, snabbinställningar och aviseringar om överföringar.',
      'På macOS försvinner det senaste resultatet från Dock-symbolen när du stänger resultatet eller startar en ny överföring.',
    ],
    '0.1.0-alpha.4': [
      'Vrid mobilen till liggande läge för att se filer och enheter i närheten sida vid sida. Skicka-knappen är synlig när du bläddrar bland filerna.',
      'Vrid surfplattan eller ändra storlek på den delade vyn utan att förlora urvalet av filer och enheter. Breda fönster visar två kolumner.',
      'Bläddra bland foton som delas från Android medan miniatyrerna läses in i bakgrunden.',
      'När du stänger delningspanelen visas inte längre en annan enhet eller en tom Kaze-vy ett kort ögonblick.',
      'Långa filnamn visas på en rad när du granskar inkommande filer.',
    ],
    '0.1.0-alpha.3': [
      'Följ förloppet i överföringsvyn och öppna målmappen från enhetsraden.',
      'Granska inkommande filer, meddelanden och länkar direkt i överföringsvyn. När du är klar kommer du tillbaka till det tidigare urvalet.',
      'När du delar från en annan Android-app syns den fortfarande bakom Kaze-panelen.',
      'Du hittar Kaze under ”Skicka till” i Utforskaren.',
    ],
    '0.1.0-alpha.2': [
      'Ändra storlek på datorfönstret, maximera det eller återställ det. Enheter i närheten och valda filer visas fortfarande sida vid sida.',
      'Aktivera ”Kom ihåg fönstrets storlek och position” i inställningarna för att öppna Kaze i fönstrets senaste normala storlek.',
    ],
    '0.1.0-alpha.1': [
      'Skicka filer från datorn eller välj en mapp för nästa inkommande överföring.',
      'Dela från en app på mobilen, granska urvalet och välj en eller flera enheter.',
      'Den ursprungliga ändringstiden bevaras när både källan och målet har stöd för det.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$sv extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Nyheter i ${version}';
  @override
  late final _Translations$whatsNewPage$changes$sv changes = _Translations$whatsNewPage$changes$sv._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$sv extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Bedårande',
    'Vacker',
    'Stor',
    'Ljus',
    'Ren',
    'Klyftig',
    'Cool',
    'Söt',
    'Listig',
    'Bestämd',
    'Energisk',
    'Effektiv',
    'Fantastisk',
    'Snabb',
    'Fint',
    'Fräsch',
    'Bra',
    'Underbar',
    'Jättebra',
    'Stilig',
    'Het',
    'Snäll',
    'Underbar',
    'Mystiker',
    'Prydlig',
    'Trevlig',
    'Tålmodig',
    'Snygg',
    'Kraftfull',
    'Rik',
    'Hemlig',
    'Smart',
    'Solid',
    'Speciell',
    'Strategisk',
    'Stark',
    'Ordentlig',
    'Vis',
  ];
  @override
  List<String> get fruits => [
    'Äpple',
    'Avocado',
    'Banan',
    'Björnbär',
    'Blåbär',
    'Broccoli',
    'Morot',
    'Körsbär',
    'Kokosnöt',
    'Druva',
    'Citron',
    'Sallad',
    'Mango',
    'Melon',
    'Svamp',
    'Lök',
    'Apelsin',
    'Papaya',
    'Persika',
    'Päron',
    'Ananas',
    'Potatis',
    'Pumpa',
    'Hallon',
    'Jordgubbe',
    'Tomat',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$sv extends Translations$dialogs$en {
  _Translations$dialogs$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$sv addFile = _Translations$dialogs$addFile$sv._(_root);
  @override
  late final _Translations$dialogs$openFile$sv openFile = _Translations$dialogs$openFile$sv._(_root);
  @override
  late final _Translations$dialogs$addressInput$sv addressInput = _Translations$dialogs$addressInput$sv._(_root);
  @override
  late final _Translations$dialogs$cancelSession$sv cancelSession = _Translations$dialogs$cancelSession$sv._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$sv cannotOpenFile = _Translations$dialogs$cannotOpenFile$sv._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$sv encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$sv._(_root);
  @override
  late final _Translations$dialogs$errorDialog$sv errorDialog = _Translations$dialogs$errorDialog$sv._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$sv favoriteDialog = _Translations$dialogs$favoriteDialog$sv._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$sv favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$sv._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$sv favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$sv._(_root);
  @override
  late final _Translations$dialogs$fileInfo$sv fileInfo = _Translations$dialogs$fileInfo$sv._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$sv fileNameInput = _Translations$dialogs$fileNameInput$sv._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$sv historyClearDialog = _Translations$dialogs$historyClearDialog$sv._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$sv localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$sv._(_root);
  @override
  late final _Translations$dialogs$messageInput$sv messageInput = _Translations$dialogs$messageInput$sv._(_root);
  @override
  late final _Translations$dialogs$noFiles$sv noFiles = _Translations$dialogs$noFiles$sv._(_root);
  @override
  late final _Translations$dialogs$noPermission$sv noPermission = _Translations$dialogs$noPermission$sv._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$sv notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$sv._(_root);
  @override
  late final _Translations$dialogs$qr$sv qr = _Translations$dialogs$qr$sv._(_root);
  @override
  late final _Translations$dialogs$quickActions$sv quickActions = _Translations$dialogs$quickActions$sv._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$sv quickSaveNotice = _Translations$dialogs$quickSaveNotice$sv._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$sv quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$sv._(_root);
  @override
  late final _Translations$dialogs$pin$sv pin = _Translations$dialogs$pin$sv._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$sv sendModeHelp = _Translations$dialogs$sendModeHelp$sv._(_root);
  @override
  late final _Translations$dialogs$zoom$sv zoom = _Translations$dialogs$zoom$sv._(_root);
}

// Path: sanitization
class _Translations$sanitization$sv extends Translations$sanitization$en {
  _Translations$sanitization$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Filnamnet får inte vara tomt';
  @override
  String get invalid => 'Filnamnet innehåller ogiltiga tecken';
}

// Path: tray
class _Translations$tray$sv extends Translations$tray$en {
  _Translations$tray$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Avsluta Kaze';
  @override
  String get closeWindows => 'Avsluta';
}

// Path: web
class _Translations$web$sv extends Translations$web$en {
  _Translations$web$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Ange PIN-kod';
  @override
  String get invalidPin => 'Ogiltig PIN-kod';
  @override
  String get tooManyAttempts => 'För många försök';
  @override
  String get rejected => 'Avvisad';
  @override
  String get files => 'Filer';
  @override
  String get fileName => 'Filnamn';
  @override
  String get size => 'Storlek';
}

// Path: assetPicker
class _Translations$assetPicker$sv extends Translations$assetPicker$en {
  _Translations$assetPicker$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Bekräfta';
  @override
  String get cancel => 'Avbryt';
  @override
  String get edit => 'Redigera';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Inläsningen misslyckades';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Förhandsvisning';
  @override
  String get select => 'Välj';
  @override
  String get emptyList => 'Listan är tom';
  @override
  String get unSupportedAssetType => 'Filtypen stöds inte.';
  @override
  String get unableToAccessAll => 'Det går inte att komma åt alla filer på enheten';
  @override
  String get viewingLimitedAssetsTip => 'Visa endast filer och album som appen har åtkomst till.';
  @override
  String get changeAccessibleLimitedAssets => 'Tryck för att ändra vilka filer appen har åtkomst till';
  @override
  String get accessAllTip =>
      'Appen har endast åtkomst till vissa filer på enheten. Gå till systeminställningarna och ge appen åtkomst till alla mediefiler på enheten.';
  @override
  String get goToSystemSettings => 'Gå till systeminställningarna';
  @override
  String get accessLimitedAssets => 'Fortsätt med begränsad åtkomst';
  @override
  String get accessiblePathName => 'Åtkomliga filer';
  @override
  String get sTypeAudioLabel => 'Ljud';
  @override
  String get sTypeImageLabel => 'Bild';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Övriga medier';
  @override
  String get sActionPlayHint => 'spela upp';
  @override
  String get sActionPreviewHint => 'förhandsvisa';
  @override
  String get sActionSelectHint => 'välj';
  @override
  String get sActionSwitchPathLabel => 'byt mapp';
  @override
  String get sActionUseCameraHint => 'använd kameran';
  @override
  String get sNameDurationLabel => 'längd';
  @override
  String get sUnitAssetCountLabel => 'antal';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$sv extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Enhetsnamn:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$sv extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Fråga varje gång';
  @override
  String get favorites => 'Endast favoriter';
  @override
  String get on => 'Alla enheter';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$sv extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Välj innehåll';
  @override
  String get contentHint => 'Filer, mappar, foton eller text';
  @override
  String get receiverOff => 'Mottagningen är avstängd';
  @override
  String get stoppingReceiver => 'Stänger av mottagningen';
  @override
  String get receiverInUse => 'Du kan ändra detta när överföringar och delning har avslutats.';
  @override
  String get receiverChanged => 'Mottagningsstatusen har ändrats. Kontrollera den och försök igen.';
  @override
  String get receiverStopFailed => 'Det gick inte att bekräfta att mottagningen stängts av.';
  @override
  String selected({required Object n}) => 'Valda: ${n}';
  @override
  String get clear => 'Rensa';
  @override
  String get cleared => 'Valet har rensats';
  @override
  String get undo => 'Ångra';
  @override
  String get newDevice => 'Lägg till enhet';
  @override
  String get to => 'Skicka till';
  @override
  String several({required Object n}) => 'Skicka till ${n} enheter';
  @override
  String get link => 'Länk';
  @override
  String get browse => 'Bläddra bland filer';
  @override
  String get browseHint => 'Välj flera filer i systemets filväljare';
  @override
  String get folder => 'Välj mapp';
  @override
  String get folderHint => 'Ta med filer i undermappar';
  @override
  String get emptyFolder => 'Mappen innehåller inga filer att skicka.';
  @override
  String get receive => 'Ta emot filer?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$sv extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Redo att skicka';
  @override
  String get empty => 'Inget valt än';
  @override
  String pasteHint({required Object shortcut}) => 'Tryck på ${shortcut} för att klistra in filer, bilder eller text';
  @override
  String get remove => 'Ta bort från urvalet';
  @override
  String get clear => 'Rensa urvalet';
  @override
  String get title => 'Urval';
  @override
  String files({required Object files}) => 'Valda: ${files}';
  @override
  String size({required Object size}) => 'Storlek: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$sv extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Album';
  @override
  String get images => 'Bilder';
  @override
  String get audio => 'Ljud';
  @override
  String get videos => 'Videor';
  @override
  String get otherFiles => 'Övriga filer';
  @override
  String get file => 'Fil';
  @override
  String get folder => 'Mapp';
  @override
  String get media => 'Medier';
  @override
  String get text => 'Text';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Urklipp';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$sv extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'En mottagare';
  @override
  String get multiple => 'Flera mottagare';
  @override
  String get link => 'Dela via länk';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$sv extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Allmänt';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$sv brightnessOptions = _Translations$settingsTab$general$brightnessOptions$sv._(
    _root,
  );
  @override
  String get color => 'Färg';
  @override
  late final _Translations$settingsTab$general$colorOptions$sv colorOptions = _Translations$settingsTab$general$colorOptions$sv._(_root);
  @override
  String get language => 'Språk';
  @override
  late final _Translations$settingsTab$general$languageOptions$sv languageOptions = _Translations$settingsTab$general$languageOptions$sv._(_root);
  @override
  String get saveWindowPlacement => 'Spara fönstrets position vid avslut';
  @override
  String get saveWindowPlacementWindows => 'Kom ihåg fönstrets storlek och position';
  @override
  String get alwaysOnTop => 'Alltid överst';
  @override
  String get alwaysOnTopUnavailable => 'Stöds inte på Wayland';
  @override
  String get minimizeToTray => 'Minimera till systemfältet eller menyraden vid stängning';
  @override
  String get launchAtStartup => 'Starta automatiskt efter inloggning';
  @override
  String get launchMinimized => 'Dölj fönstret vid automatisk start';
  @override
  String get showInContextMenu => 'Visa Kaze i Utforskarens snabbmenyer';
  @override
  String get contextMenuHint => 'Högerklicka på filer och välj ”Skicka till → Kaze”. Högerklicka på en tom yta i en mapp för att ta emot filer där.';
  @override
  String get softwareRendering => 'Programvarurendering';
  @override
  String get softwareRenderingDescription =>
      'Använd om fönstret förblir tomt, får grafikfel eller stängs vid start. Träder i kraft efter en omstart.';
  @override
  String get animations => 'Animationer';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$sv extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ta emot';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Slutför automatiskt';
  @override
  String get destination => 'Spara i mapp';
  @override
  String get downloads => 'Hämtade filer';
  @override
  String get saveToGallery => 'Spara medier i galleriet';
  @override
  String get saveToHistory => 'Spara i historiken';
  @override
  String get verifyChecksums => 'Verifiera kontrollsummor när filer tas emot';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$sv extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Skicka';
  @override
  String get shareViaLinkAutoAccept => 'Godkänn förfrågningar automatiskt vid delning via länk';
  @override
  String get createChecksums => 'Skapa kontrollsummor när filer skickas';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$sv extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nätverk';
  @override
  String get needRestart => 'Starta om mottagningen för att använda ändringarna';
  @override
  String get server => 'Filmottagning';
  @override
  String get alias => 'Enhetsnamn';
  @override
  String get deviceType => 'Enhetstyp';
  @override
  late final _Translations$settingsTab$network$deviceTypes$sv deviceTypes = _Translations$settingsTab$network$deviceTypes$sv._(_root);
  @override
  String get deviceModel => 'Enhetsmodell';
  @override
  String get port => 'Port';
  @override
  String get network => 'Nätverk';
  @override
  late final _Translations$settingsTab$network$networkOptions$sv networkOptions = _Translations$settingsTab$network$networkOptions$sv._(_root);
  @override
  String get discoveryTimeout => 'Tidsgräns för enhetssökning (ms)';
  @override
  String get invalidTimeout => 'Ange ett positivt heltal i millisekunder.';
  @override
  String get useSystemName => 'Använd systemnamn';
  @override
  String get generateRandomAlias => 'Skapa ett enhetsnamn';
  @override
  String portWarning({required Object defaultPort}) =>
      'Andra enheter kanske inte hittar den här enheten om du använder en annan port. Standardport: ${defaultPort}';
  @override
  String get encryption => 'Kryptering';
  @override
  String get multicastGroup => 'Multicast-adress';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Andra enheter kanske inte hittar den här enheten om du använder en annan multicast-adress. Standardadress: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$sv extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Övrigt';
  @override
  String get support => 'Stöd LocalSend';
  @override
  String get donate => 'Donera';
  @override
  String get privacyPolicy => 'Sekretesspolicy';
  @override
  String get termsOfUse => 'Användarvillkor';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$sv extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Det gick inte att slutföra åtgärden. Kontrollera dina behörigheter eller granska brandväggsinställningarna manuellt.';
  @override
  String confirm({required Object port}) =>
      'Reglerna tillåter inkommande TCP- och UDP-anslutningar på port ${port} för alla nätverksprofiler. Windows kommer att be om administratörsbehörighet.';
  @override
  String get preview => 'Granska brandväggskommandon';
  @override
  String get symptom => 'Det går att skicka men inte att ta emot';
  @override
  String solution({required Object port}) => 'Kontrollera om brandväggen tillåter inkommande TCP- och UDP-anslutningar till Kaze på port ${port}.';
  @override
  String get openFirewall => 'Öppna brandväggsinställningarna';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$sv extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Det går inte att hitta en enhet';
  @override
  String get solution =>
      'Anslut båda enheterna till samma lokala nätverk. Jämför port, multicast-adress och kryptering. Du kan också ansluta via IP-adressen i enhetslistan.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$sv extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ingen av enheterna kan ansluta';
  @override
  String get solution =>
      'Se till att mottagningen är påslagen på båda enheterna. Vissa gästnätverk isolerar enheterna. Prova ett nätverk som låter dem kommunicera.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$sv extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Öppna fil';
  @override
  String get showInFolder => 'Visa i mapp';
  @override
  String get info => 'Information';
  @override
  String get deleteFromHistory => 'Ta bort från historiken';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$sv extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Namn';
  @override
  String get version => 'Version';
  @override
  String protocol({required Object version}) => 'Protokoll v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$sv extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Anslutningsuppgifter';
  @override
  String get copy => 'Kopiera adress och port';
  @override
  String get encrypted => 'Krypterad anslutning';
  @override
  String get unencrypted => 'Okrypterad anslutning';
  @override
  String get mixed => 'Vissa adresser är okrypterade';
  @override
  String get unavailable => 'Ingen lokal adress tillgänglig';
  @override
  String get you => 'Du';
  @override
  String get outgoing => 'Från den här enheten';
  @override
  String get incoming => 'Från den andra enheten';
  @override
  String get unreachable => 'Det gick inte att ansluta till någon av adresserna';
  @override
  String get works => 'Fungerar';
  @override
  String get notTested => 'Inte testad';
  @override
  String get failed => 'Misslyckades';
  @override
  String get notSeen => 'Inte mottagen';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$sv extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Anslutningshistorik';
  @override
  String get empty => 'Inga anslutningar har registrerats ännu.';
  @override
  String get refresh => 'Uppdatera historiken';
  @override
  String get copy => 'Kopiera anslutningshistoriken';
  @override
  String outbound({required Object protocol, required Object host}) => 'Ansluten via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Anslutningen via ${protocol} (${host}) misslyckades: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Inkommande anslutning via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Multicast-meddelande mottaget (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$sv extends Translations$progressPage$total$en {
  _Translations$progressPage$total$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$sv title = _Translations$progressPage$total$title$sv._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Filer: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Storlek: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Hastighet: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$sv extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sv'))(
    h,
    other: '${h} tim',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$sv extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$sv v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$sv._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$sv extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lägg till i urvalet';
  @override
  String get content => 'Vad vill du lägga till?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$sv extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Öppna fil';
  @override
  String get content => 'Vill du öppna den mottagna filen?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$sv extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Anslut till en enhet';
  @override
  String get hashtag => 'Hashtagg';
  @override
  String get ip => 'IP-adress';
  @override
  String get recentlyUsed => 'Senast använda: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$sv extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Avbryta överföringen?';
  @override
  String get content => 'Filer som inte har överförts helt behöver skickas igen.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$sv extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kan inte öppna fil';
  @override
  String content({required Object file}) => 'Kontrollera om ”${file}” har flyttats, bytt namn eller tagits bort.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$sv extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kryptering inaktiverad';
  @override
  String get content => 'När krypteringen är avstängd överförs data via okrypterad HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$sv extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$sv extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoriter';
  @override
  String get noFavorites => 'Inga favoritenheter ännu.';
  @override
  String get addFavorite => 'Lägg till';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$sv extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ta bort från favoriter';
  @override
  String content({required Object name}) => 'Vill du ta bort ”${name}” från favoriterna?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$sv extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Enheten finns redan bland favoriterna. Välj ”Spara” för att uppdatera uppgifterna.';
  @override
  String get titleAdd => 'Lägg till i favoriter';
  @override
  String get titleEdit => 'Redigera favorit';
  @override
  String get name => 'Enhetens namn';
  @override
  String get auto => '(automatiskt)';
  @override
  String get ip => 'IP-adress';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Ange ett heltal mellan 1 och 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$sv extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Filinformation';
  @override
  String get fileName => 'Filnamn:';
  @override
  String get path => 'Sökväg:';
  @override
  String get size => 'Storlek:';
  @override
  String get sender => 'Avsändare:';
  @override
  String get time => 'Tid:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$sv extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Byt namn på filen';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$sv extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rensa historiken';
  @override
  String get content => 'Vill du verkligen rensa hela historiken?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$sv extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Det gick inte att öppna inställningarna. Kontrollera behörigheterna för Kaze manuellt.';
  @override
  String get title => 'Tillåt åtkomst till det lokala nätverket';
  @override
  String get description => 'Ge Kaze åtkomst till det lokala nätverket i systeminställningarna för att hitta enheter i närheten och överföra filer.';
  @override
  String get gotoSettings => 'Öppna inställningarna';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$sv extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Skriv ett meddelande';
  @override
  String get multiline => 'Flera rader';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$sv extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Inga filer valda';
  @override
  String get content => 'Välj minst en fil.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$sv extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Behörighet saknas';
  @override
  String get content => 'Åtkomst nekad. Kontrollera behörigheterna för Kaze i inställningarna.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$sv extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Inte tillgängligt';
  @override
  String get content => 'Funktionen är endast tillgänglig på:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$sv extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-kod';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$sv extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Byt namn på flera filer';
  @override
  String get counter => 'Numrering';
  @override
  String get prefix => 'Namnprefix';
  @override
  String get padZero => 'Lägg till inledande nollor';
  @override
  String get sortBeforeCount => 'Sortera först efter namn';
  @override
  String get random => 'Slumpmässig';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$sv extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Alla i det här nätverket kan skicka filer till dig utan att fråga först.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$sv extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze tar automatiskt emot filer från enheter i dina favoriter.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$sv extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Alla som öppnar hämtningslänken behöver den här PIN-koden.';
  @override
  String get receiveHint => 'Avsändare behöver den här PIN-koden för att skicka filer till enheten.';
  @override
  String get field => 'PIN-kod';
  @override
  String get retry => 'Fel PIN-kod. Försök igen.';
  @override
  String get setTitle => 'Ange ny PIN-kod';
  @override
  String get title => 'Ange PIN-kod';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$sv extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sändningslägen';
  @override
  String get single => 'Skicka till en enhet och rensa urvalet när överföringen är klar.';
  @override
  String get multiple => 'Behåll urvalet så att du kan skicka det till fler enheter.';
  @override
  String get link => 'Dela en länk så att andra i samma nätverk kan hämta de valda filerna i en webbläsare.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$sv extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Förstora länken';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$sv extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get dark => 'Mörkt';
  @override
  String get light => 'Ljust';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$sv extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Anpassad';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$sv extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get search => 'Sök språk';
  @override
  String get noResults => 'Inga matchande språk';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$sv extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobil enhet';
  @override
  String get desktop => 'Dator';
  @override
  String get web => 'Webbläsare';
  @override
  String get headless => 'Kommandorad';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$sv extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Alla';
  @override
  String get filtered => 'Filtrerad';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$sv extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Totalt förlopp (${time})';
  @override
  String get finishedError => 'Slutförd med fel';
  @override
  String get canceledSender => 'Avbruten av avsändaren';
  @override
  String get canceledReceiver => 'Avbruten av mottagaren';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$sv extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$sv._(TranslationsSv root) : this._root = root, super.internal(root);

  final TranslationsSv _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Kryptering gör inte längre överföringar långsammare. Den har aktiverats igen på den här enheten om du tidigare stängde av den.',
    'Förfrågningar från favoriter accepteras nu automatiskt. Detta är påslaget som standard och kan inaktiveras i inställningarna.',
    'På Android fortsätter överföringar medan appen är i bakgrunden eller skärmen är avstängd. På iOS måste appen fortfarande vara i förgrunden.',
  ];
}
