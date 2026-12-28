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
class TranslationsFi extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsFi({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.fi,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <fi>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsFi _root = this; // ignore: unused_field

  @override
  TranslationsFi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFi(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$fi safety = _Translations$safety$fi._(_root);
  @override
  late final _Translations$failures$fi failures = _Translations$failures$fi._(_root);
  @override
  late final _Translations$general$fi general = _Translations$general$fi._(_root);
  @override
  late final _Translations$receiveTab$fi receiveTab = _Translations$receiveTab$fi._(_root);
  @override
  late final _Translations$favoriteDevices$fi favoriteDevices = _Translations$favoriteDevices$fi._(_root);
  @override
  late final _Translations$sendTab$fi sendTab = _Translations$sendTab$fi._(_root);
  @override
  late final _Translations$settingsTab$fi settingsTab = _Translations$settingsTab$fi._(_root);
  @override
  late final _Translations$troubleshootPage$fi troubleshootPage = _Translations$troubleshootPage$fi._(_root);
  @override
  late final _Translations$networkInterfacesPage$fi networkInterfacesPage = _Translations$networkInterfacesPage$fi._(_root);
  @override
  late final _Translations$receiveHistoryPage$fi receiveHistoryPage = _Translations$receiveHistoryPage$fi._(_root);
  @override
  late final _Translations$apkPickerPage$fi apkPickerPage = _Translations$apkPickerPage$fi._(_root);
  @override
  late final _Translations$deviceDetailsPage$fi deviceDetailsPage = _Translations$deviceDetailsPage$fi._(_root);
  @override
  late final _Translations$verifyPage$fi verifyPage = _Translations$verifyPage$fi._(_root);
  @override
  late final _Translations$receivePage$fi receivePage = _Translations$receivePage$fi._(_root);
  @override
  late final _Translations$receiveOptionsPage$fi receiveOptionsPage = _Translations$receiveOptionsPage$fi._(_root);
  @override
  late final _Translations$sendPage$fi sendPage = _Translations$sendPage$fi._(_root);
  @override
  late final _Translations$progressPage$fi progressPage = _Translations$progressPage$fi._(_root);
  @override
  late final _Translations$webSharePage$fi webSharePage = _Translations$webSharePage$fi._(_root);
  @override
  late final _Translations$webReceivePage$fi webReceivePage = _Translations$webReceivePage$fi._(_root);
  @override
  late final _Translations$aboutPage$fi aboutPage = _Translations$aboutPage$fi._(_root);
  @override
  late final _Translations$donationPage$fi donationPage = _Translations$donationPage$fi._(_root);
  @override
  late final _Translations$diagnostics$fi diagnostics = _Translations$diagnostics$fi._(_root);
  @override
  late final _Translations$changelogPage$fi changelogPage = _Translations$changelogPage$fi._(_root);
  @override
  late final _Translations$whatsNewPage$fi whatsNewPage = _Translations$whatsNewPage$fi._(_root);
  @override
  late final _Translations$aliasGenerator$fi aliasGenerator = _Translations$aliasGenerator$fi._(_root);
  @override
  late final _Translations$dialogs$fi dialogs = _Translations$dialogs$fi._(_root);
  @override
  late final _Translations$sanitization$fi sanitization = _Translations$sanitization$fi._(_root);
  @override
  late final _Translations$tray$fi tray = _Translations$tray$fi._(_root);
  @override
  late final _Translations$web$fi web = _Translations$web$fi._(_root);
  @override
  late final _Translations$assetPicker$fi assetPicker = _Translations$assetPicker$fi._(_root);
}

// Path: safety
class _Translations$safety$fi extends Translations$safety$en {
  _Translations$safety$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Vahvistamaton laite';
  @override
  String get review => 'Tarkista lähettäjä ennen hyväksymistä';
  @override
  String get manual => 'Avaa tiedostonhallinnassa';
  @override
  String get manualHint => 'Kaze tallensi tiedoston, mutta ei avaa sitä. Tarkista tiedoston nimi ja alkuperä ennen avaamista.';
}

// Path: failures
class _Translations$failures$fi extends Translations$failures$en {
  _Translations$failures$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Historian päivittäminen epäonnistui. Yritä uudelleen.';
  @override
  String get deviceName => 'Laitteen nimeä ei saatu selville. Anna nimi tai luo se automaattisesti.';
  @override
  String get setting => 'Asetusta ei voitu tallentaa. Yritä uudelleen.';
  @override
  String get pinLimit => 'Pyydä vastaanottajaa tarkistamaan PIN-koodi ja käynnistämään vastaanotto uudelleen ennen kuin lähetät tiedostot uudestaan.';
  @override
  String get clipboardRead => 'Leikepöytää ei voitu lukea. Kopioi sisältö uudelleen ja yritä sitten uudestaan.';
  @override
  String get clipboardWrite => 'Leikepöydän päivitys epäonnistui';
  @override
  String get clipboardWriteHint => 'Sisältö saapui Kazeen. Kopioi se suoraan siirrosta.';
  @override
  String get clipboardRevoked => 'Leikepöytää ei synkronoida tämän laitteen kanssa. Lähetä sisältö tavalliseen tapaan aloittamalla uusi siirto.';
  @override
  String get clipboardMissing => 'Kopioitu tiedosto ei ole enää saatavilla. Kopioi se uudelleen.';
  @override
  String get unreachable => 'Vastaanottavaan laitteeseen ei saada yhteyttä';
  @override
  String get unreachableHint => 'Yhdistä molemmat laitteet samaan verkkoon. Avaa Kaze toisessa laitteessa ja ota vastaanotto käyttöön.';
  @override
  String get address => 'Laitteeseen ei saada yhteyttä';
  @override
  String get addressHint => 'Tarkista osoite ja portti. Varmista, että toinen laite on valmis vastaanottamaan tiedostoja.';
  @override
  String get localAddress => 'Osoite kuuluu tälle laitteelle';
  @override
  String get localAddressHint => 'Anna sen laitteen osoite, johon haluat muodostaa yhteyden.';
  @override
  String get identity => 'Laitetta ei voitu vahvistaa';
  @override
  String get identityHint => 'Vertaa laitetietoja toisen osapuolen kanssa ja valitse laite uudelleen.';
  @override
  String get timeout => 'Yhteys aikakatkaistiin';
  @override
  String get timeoutHint => 'Tarkista molempien laitteiden yhteys ja yritä uudelleen.';
  @override
  String get interrupted => 'Siirto keskeytyi';
  @override
  String get interruptedHint =>
      'Tarkista, mitkä tiedostot saapuivat. Kun yhteys on palautunut, lähettäjä voi lähettää puuttuvat tiedostot uudelleen.';
  @override
  String get busy => 'Edellistä siirtoa viimeistellään';
  @override
  String get busyHint => 'Yritä hetken kuluttua uudelleen.';
  @override
  String get expired => 'Pyyntö on vanhentunut';
  @override
  String get expiredHint => 'Pyydä lähettäjää lähettämään tiedostot uudelleen.';
  @override
  String get checksum => 'Tiedoston tarkistus epäonnistui';
  @override
  String get checksumHint => 'Vastaanotetut tiedot eivät vastaa alkuperäistä tiedostoa. Yritä siirtää tiedosto uudelleen.';
  @override
  String get storage => 'Tallennustila ei riitä';
  @override
  String get storageHint => 'Vapauta tilaa tai valitse toinen kansio. Pyydä sitten lähettäjää lähettämään puuttuvat tiedostot uudelleen.';
  @override
  String get save => 'Tiedostoa ei voitu tallentaa';
  @override
  String get saveHint => 'Tarkista kohdekansio ja sen kirjoitusoikeudet. Pyydä sitten lähettäjää yrittämään uudelleen.';
  @override
  String get unreadable => 'Tiedostoa ei voi lukea';
  @override
  String get unreadableHint => 'Tarkista, että tiedosto on yhä saatavilla, ja valitse se uudelleen.';
  @override
  String get send => 'Lähetys jäi kesken';
  @override
  String get sendHint => 'Tarkista valitut tiedostot ja vastaanottava laite ja yritä uudelleen.';
  @override
  String get receive => 'Vastaanotto jäi kesken';
  @override
  String get receiveHint => 'Tarkista kohdekansio ja verkko. Pyydä sitten lähettäjää yrittämään uudelleen.';
  @override
  String get notSent => 'Ei lähetetty';
  @override
  String get notReceived => 'Ei vastaanotettu';
  @override
  String get unconfirmed => 'Toimitusta ei voitu vahvistaa';
  @override
  String get unconfirmedHint => 'Tarkista ennen uutta lähetystä, ovatko tiedostot jo vastaanottavassa laitteessa.';
  @override
  String get startup => 'Kaze ei käynnistynyt';
  @override
  String get startupHint => 'Sulje Kaze ja avaa se uudelleen.';
  @override
  String get receiver => 'Vastaanottoa ei voitu käynnistää. Tarkista verkko- ja porttiasetukset ja yritä uudelleen.';
  @override
  String get folder => 'Kansiota ei voitu avata. Tarkista, että se on yhä olemassa.';
  @override
  String get gallery => 'Kuvia ei voitu avata. Näet tallennetut kohteet galleriasovelluksessa.';
  @override
  String get destination => 'Tähän kansioon ei voi tallentaa. Valitse toinen kansio.';
  @override
  String get copy => 'Kopiointi leikepöydälle epäonnistui. Yritä uudelleen.';
  @override
  String get openLink => 'Linkkiä ei voitu avata. Tarkista osoite tai kopioi se selaimeen.';
  @override
  String get logs => 'Yhteyshistoriaa ei voitu ladata';
  @override
  String get refreshLogs => 'Päivitys epäonnistui. Näet aiemmat tiedot.';
  @override
  String get shareLink => 'Tarkista verkko ja varmista, että vastaanotto on käytössä. Yritä sitten uudelleen.';
  @override
  String get share => 'Jakaminen epäonnistui. Valitse tiedostot tai laite uudelleen.';
  @override
  String get favorite => 'Suosikkeja ei voitu päivittää. Yritä uudelleen.';
  @override
  String get nickname => 'Lempinimeä ei voitu tallentaa. Yritä uudelleen.';
  @override
  String get summary => 'Siirto jäi kesken';
}

// Path: general
class _Translations$general$fi extends Translations$general$en {
  _Translations$general$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Hyväksy';
  @override
  String get accepted => 'Hyväksytty';
  @override
  String get add => 'Lisää';
  @override
  String get advanced => 'Lisäasetukset';
  @override
  String get cancel => 'Peruuta';
  @override
  String get close => 'Sulje';
  @override
  String get confirm => 'Vahvista';
  @override
  String get continueStr => 'Jatka';
  @override
  String get copy => 'Kopioi';
  @override
  String get copiedToClipboard => 'Kopioitu leikepöydälle';
  @override
  String get decline => 'Hylkää';
  @override
  String get done => 'Valmis';
  @override
  String get delete => 'Poista';
  @override
  String get edit => 'Muokkaa';
  @override
  String get error => 'Virhe';
  @override
  String get example => 'Esimerkki';
  @override
  String get files => 'Tiedostot';
  @override
  String get finished => 'Valmis';
  @override
  String get hide => 'Piilota';
  @override
  String get off => 'Pois käytöstä';
  @override
  String get offline => 'Ei yhteyttä';
  @override
  String get on => 'Käytössä';
  @override
  String get online => 'Yhdistetty';
  @override
  String get open => 'Avaa';
  @override
  String get queue => 'Jono';
  @override
  String get quickSave => 'Automaattinen tallennus';
  @override
  String get quickSaveFromFavorites => 'Tallenna suosikeilta automaattisesti';
  @override
  String get renamed => 'Nimetty uudelleen';
  @override
  String get reset => 'Kumoa muutokset';
  @override
  String get restart => 'Käynnistä uudelleen';
  @override
  String get settings => 'Asetukset';
  @override
  String get skipped => 'Ohitettu';
  @override
  String get start => 'Aloita';
  @override
  String get stop => 'Pysäytä';
  @override
  String get save => 'Tallenna';
  @override
  String get unchanged => 'Ennallaan';
  @override
  String get unknown => 'Tuntematon';
  @override
  String get noItemInClipboard => 'Leikepöytä on tyhjä.';
}

// Path: receiveTab
class _Translations$receiveTab$fi extends Translations$receiveTab$en {
  _Translations$receiveTab$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vastaanota';
  @override
  late final _Translations$receiveTab$infoBox$fi infoBox = _Translations$receiveTab$infoBox$fi._(_root);
  @override
  late final _Translations$receiveTab$quickSave$fi quickSave = _Translations$receiveTab$quickSave$fi._(_root);
  @override
  String get link => 'Vastaanota linkin kautta';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$fi extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Suosikit';
  @override
  String get other => 'Muut laitteet';
  @override
  String get missing => 'Ei löytynyt';
  @override
  String offlineGroup({required Object n}) => 'Tavoittamattomat suosikit (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Yhteys ${n} laitteeseen epäonnistui';
  @override
  String get reconnect => 'Yhdistä uudelleen';
  @override
  String get refresh => 'Hae tavoittamattomia suosikkeja uudelleen';
  @override
  String get remembered => 'Laite valitaan uudelleen, kun yhteys palautuu';
  @override
  String get connect => 'Yhdistä';
  @override
  String get save => 'Lisää myös suosikkeihin';
  @override
  String get update => 'Päivitä ja valitse';
  @override
  String get removeFavorite => 'Poista suosikeista';
  @override
  String get ipRequired => 'Anna IP-osoite.';
  @override
  String get sticky => 'Kun yhteys muodostetaan uudelleen, Kaze tarkistaa, että laite on sama, vaikka osoite olisi vaihtunut.';
  @override
  String get fullAddress => 'Anna koko IP-osoite';
  @override
  String get shortAddress => 'Anna vain viimeinen luku';
  @override
  String get editAddress => 'Muokkaa osoitetta';
  @override
  String get saveAndSelect => 'Tallenna ja valitse';
  @override
  String get check => 'Tarkista laite';
  @override
  String get checkHint => 'Tarkista laitteen nimi ja osoite ennen kuin lisäät sen suosikkeihin.';
  @override
  String get updateHint => 'Laite on jo suosikeissa. Lempinimi säilyy, kun päivität osoitteen.';
}

// Path: sendTab
class _Translations$sendTab$fi extends Translations$sendTab$en {
  _Translations$sendTab$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Tila ei riitä näiden kohteiden lisäämiseen. Vapauta laitteesta tilaa ja yritä uudelleen.';
  @override
  String get readFailed => 'Valittuja kohteita ei voitu lukea. Tarkista, että ne ovat yhä saatavilla, ja valitse ne uudelleen.';
  @override
  String get mediaFailed => 'Kuvakirjastoa ei voitu avata. Yritä uudelleen tai valitse tiedosto.';
  @override
  late final _Translations$sendTab$mobile$fi mobile = _Translations$sendTab$mobile$fi._(_root);
  @override
  String get ready => 'Valmis vastaanottamaan';
  @override
  String get startingReceiver => 'Käynnistetään vastaanottoa';
  @override
  String get replaceContent => 'Korvaa valinta';
  @override
  String get dropToReplace => 'Korvaa nykyinen valinta pudottamalla tähän';
  @override
  String get noDevices => 'Ei laitteita lähellä';
  @override
  String get chooseDevice => 'Valitse laite';
  @override
  String get connectByIp => 'Yhdistä IP-osoitteella';
  @override
  String get preparingShare => 'Valmistellaan jaettavaa sisältöä';
  @override
  String get connecting => 'Muodostetaan yhteyttä laitteeseen';
  @override
  String get scanning => 'Etsitään lähellä olevia laitteita…';
  @override
  String get discoveryHint => 'Avaa Kaze molemmissa laitteissa ja yhdistä ne samaan verkkoon.';
  @override
  String sendTo({required Object device}) => 'Lähetä laitteeseen ${device}';
  @override
  String get ipSuffix => 'Viimeinen oktetti';
  @override
  String get dropHere => 'Pudota tiedostot tai kansiot tähän';
  @override
  String get selectFiles => 'Valitse tiedostot';
  @override
  String get receiveHere => 'Vastaanota seuraava erä tähän';
  @override
  String get currentBatch => 'Viimeksi vastaanotetut';
  @override
  String get nextBatch => 'Seuraavan erän tallennuskansio';
  @override
  String get restoreFolder => 'Käytä oletuskansiota';
  @override
  String get invalidFolder => 'Valitse seuraavaa siirtoa varten yksi olemassa oleva kansio.';
  @override
  String get shareFailed => 'Kaikkia jaettuja tiedostoja ei voitu avata. Valitse ne uudelleen Kazessa.';
  @override
  String get pickerFailed => 'Järjestelmän tiedostovalitsinta ei voitu avata. Kokeile jakaa tiedostot Kazeen tiedostonhallinnasta.';
  @override
  String get unreadableSelection => 'Kaikkia valittuja tiedostoja ei voitu lukea. Valitse ne uudelleen.';
  @override
  String get cameraFailed => 'Kuvan ottaminen epäonnistui. Yritä uudelleen tai valitse kuva albumeista.';
  @override
  String get transfers => 'Siirrot';
  @override
  String get chooseContent => 'Valitse lähetettävä sisältö';
  @override
  String get transfer => 'Siirto';
  @override
  String get attribution => 'Cedarflake ylläpitää Kazea itsenäisenä projektina, joka perustuu LocalSendiin.';
  @override
  String get title => 'Lähetä';
  @override
  late final _Translations$sendTab$selection$fi selection = _Translations$sendTab$selection$fi._(_root);
  @override
  late final _Translations$sendTab$picker$fi picker = _Translations$sendTab$picker$fi._(_root);
  @override
  String get shareIntentInfo => 'Voit valita tiedostoja myös puhelimesi Jaa-toiminnolla.';
  @override
  String get nearbyDevices => 'Lähellä olevat laitteet';
  @override
  String get thisDevice => 'Tämä laite';
  @override
  String get scan => 'Etsi laitteita';
  @override
  String get manualSending => 'Lähetä manuaalisesti';
  @override
  String get sendMode => 'Lähetystapa';
  @override
  late final _Translations$sendTab$sendModes$fi sendModes = _Translations$sendTab$sendModes$fi._(_root);
  @override
  String get sendModeHelp => 'Selitys';
  @override
  String get help => 'Tarkista, että molemmat laitteet ovat samassa verkossa.';
  @override
  String get placeItems => 'Jaa pudottamalla tähän.';
}

// Path: settingsTab
class _Translations$settingsTab$fi extends Translations$settingsTab$en {
  _Translations$settingsTab$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Asetukset';
  @override
  late final _Translations$settingsTab$general$fi general = _Translations$settingsTab$general$fi._(_root);
  @override
  late final _Translations$settingsTab$receive$fi receive = _Translations$settingsTab$receive$fi._(_root);
  @override
  late final _Translations$settingsTab$send$fi send = _Translations$settingsTab$send$fi._(_root);
  @override
  late final _Translations$settingsTab$network$fi network = _Translations$settingsTab$network$fi._(_root);
  @override
  late final _Translations$settingsTab$other$fi other = _Translations$settingsTab$other$fi._(_root);
  @override
  String get advancedSettings => 'Lisäasetukset';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$fi extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ongelmanratkaisu';
  @override
  String get subTitle => 'Vertaa näitä asetuksia molemmissa laitteissa.';
  @override
  String get solution => 'Ratkaisu:';
  @override
  String get fixButton => 'Salli saapuvat yhteydet';
  @override
  late final _Translations$troubleshootPage$firewall$fi firewall = _Translations$troubleshootPage$firewall$fi._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$fi noDiscovery = _Translations$troubleshootPage$noDiscovery$fi._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$fi noConnection = _Translations$troubleshootPage$noConnection$fi._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$fi extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verkkoliitännät';
  @override
  String get info =>
      'Kaze käyttää oletuksena kaikkia saatavilla olevia verkkoja. Valitse pois jätettävät verkot ja ota muutokset käyttöön käynnistämällä vastaanotto uudelleen.';
  @override
  String get preview => 'Esikatselu';
  @override
  String get whitelist => 'Sallitut verkot';
  @override
  String get blacklist => 'Estetyt verkot';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$fi extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Osittain valmis';
  @override
  String get timedOut => 'Aikakatkaisu';
  @override
  String get declined => 'Hylätty';
  @override
  String get withdrawn => 'Vedetty takaisin';
  @override
  String get canceled => 'Peruutettu';
  @override
  String get failed => 'Epäonnistui';
  @override
  String get clipboardFile => 'Tiedosto leikepöydältä';
  @override
  String get clipboardExpired => 'Leikepöydän tiedosto on vanhentunut';
  @override
  String get earlier => 'Aiemmat tiedot';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    n,
    one: '1 kohde',
    other: '${n} kohdetta',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    n,
    one: '1 siirto',
    other: '${n} siirtoa',
  );
  @override
  String get title => 'Historia';
  @override
  String get openFolder => 'Avaa kansio';
  @override
  String get deleteHistory => 'Tyhjennä historia';
  @override
  String get empty => 'Ei vielä siirtoja';
  @override
  String get hint => 'Lähetetyt ja vastaanotetut tiedostot ja viestit näkyvät tässä.';
  @override
  String get disabledHint => 'Ota asetuksista käyttöön Tallenna historiaan, niin uudet siirrot tallentuvat historiaan.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$fi entryActions = _Translations$receiveHistoryPage$entryActions$fi._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$fi extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sovellukset (APK)';
  @override
  String get excludeSystemApps => 'Jätä järjestelmäsovellukset pois';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Jätä pois sovellukset, joita ei voi käynnistää';
  @override
  String get filters => 'Suodata sovelluksia';
  @override
  String get noResults => 'Vastaavia sovelluksia ei löytynyt';
  @override
  String get loadFailed => 'Sovelluksia ei voitu ladata';
  @override
  String apps({required Object n}) => 'Sovelluksia: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$fi extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synkronoi leikepöytä';
  @override
  String get clipboardSyncHint =>
      'Kun synkronointi on käytössä molemmissa laitteissa, Leikepöytä-toiminnolla lähettämäsi sisältö korvaa toisen laitteen leikepöydän sisällön. Kaze säilyttää tiedostoja 24 tuntia.';
  @override
  String get clipboardNotSaved => 'Asetusta ei voitu tallentaa. Synkronointi ei ole käytössä.';
  @override
  String get clipboardRevokePending =>
      'Synkronointi on toistaiseksi pois käytöstä. Yritä tallentaa asetus uudelleen ennen Kazen seuraavaa käynnistystä.';
  @override
  String get clipboardUnavailable => 'Edellyttää vahvistettua ja salattua yhteyttä.';
  @override
  String get title => 'Laitteen tiedot';
  @override
  String get nickname => 'Lempinimi';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Näkyy vain tässä laitteessa. Jos jätät kentän tyhjäksi, käytetään laitteen nimeä.';
  @override
  String get favorite => 'Suosikki';
  @override
  String get verify => 'Varmista laitteen aitous';
  @override
  String get verifyHint => 'Tarkista, että kuvakkeet tai sormenjäljet täsmäävät molemmissa laitteissa.';
  @override
  late final _Translations$deviceDetailsPage$info$fi info = _Translations$deviceDetailsPage$info$fi._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$fi channels = _Translations$deviceDetailsPage$channels$fi._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$fi logs = _Translations$deviceDetailsPage$logs$fi._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$fi extends Translations$verifyPage$en {
  _Translations$verifyPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vahvista';
  @override
  String get icons => 'Kuvakkeet';
  @override
  String get text => 'Teksti';
  @override
  String get question => 'Näyttääkö se samalta toisessa laitteessa?';
}

// Path: receivePage
class _Translations$receivePage$fi extends Translations$receivePage$en {
  _Translations$receivePage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Vastaanottoa ei voitu vahvistaa. Käynnistä vastaanotto uudelleen ja pyydä lähettäjää yrittämään uudestaan.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    n,
    one: 'haluaa lähettää sinulle tiedoston',
    other: 'haluaa lähettää sinulle ${n} tiedostoa',
  );
  @override
  String get subTitleMessage => 'lähetti sinulle viestin:';
  @override
  String get subTitleLink => 'lähetti sinulle linkin:';
  @override
  String get canceled => 'Lähettäjä on peruuttanut pyynnön.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$fi extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Ei vastaanoteta';
  @override
  String selected({required Object selected, required Object total}) => 'Valittu ${selected}/${total}';
  @override
  String get title => 'Vastaanottoasetukset';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Sovelluksen kansio';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Poistettu automaattisesti käytöstä, koska siirrossa on kansioita.';
}

// Path: sendPage
class _Translations$sendPage$fi extends Translations$sendPage$en {
  _Translations$sendPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Lasketaan tarkistussummaa (${curr} / ${n})';
  @override
  String get waiting => 'Odotetaan vastaanottajaa';
  @override
  String get rejected => 'Vastaanottaja hylkäsi pyynnön.';
  @override
  String get tooManyAttempts => 'Liian monta PIN-yritystä';
  @override
  String get busy => 'Vastaanottaja käsittelee toista pyyntöä.';
}

// Path: progressPage
class _Translations$progressPage$fi extends Translations$progressPage$en {
  _Translations$progressPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Tiedostot vastaanotettu';
  @override
  String get sent => 'Tiedostot lähetetty';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    n,
    one: '1 tiedosto',
    other: '${n} tiedostoa',
  );
  @override
  String get retry => 'Yritä uudelleen';
  @override
  String get titleSending => 'Lähetetään tiedostoja';
  @override
  String get titleReceiving => 'Vastaanotetaan tiedostoja';
  @override
  String get savedToGallery => 'Tallennettu Kuviin';
  @override
  late final _Translations$progressPage$total$fi total = _Translations$progressPage$total$fi._(_root);
  @override
  late final _Translations$progressPage$remainingTime$fi remainingTime = _Translations$progressPage$remainingTime$fi._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$fi extends Translations$webSharePage$en {
  _Translations$webSharePage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Jaa linkillä';
  @override
  String get loading => 'Valmistellaan latauslinkkiä';
  @override
  String get stopping => 'Lopetetaan linkillä jakamista';
  @override
  String get error => 'Latauslinkkiä ei voitu luoda';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    n,
    one: 'Avaa tämä linkki selaimessa',
    other: 'Avaa jokin näistä linkeistä selaimessa',
  );
  @override
  String get requests => 'Pyynnöt';
  @override
  String get noRequests => 'Ei vielä pyyntöjä.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Hyväksy pyynnöt automaattisesti';
  @override
  String get requirePin => 'Vaadi PIN-koodi';
  @override
  String pinHint({required Object pin}) => 'PIN-koodi on ”${pin}”';
  @override
  String get encryptionHint => 'Kaze käyttää itse allekirjoitettua varmennetta. Selain saattaa pyytää sinua vahvistamaan sen.';
  @override
  String pendingRequests({required Object n}) => 'Odottavat pyynnöt: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$fi extends Translations$webReceivePage$en {
  _Translations$webReceivePage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vastaanota linkin kautta';
}

// Path: aboutPage
class _Translations$aboutPage$fi extends Translations$aboutPage$en {
  _Translations$aboutPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tietoja Kazesta';
  @override
  List<String> get description => [
    'Kazella voit lähettää tiedostoja, kansioita ja tekstiä saman lähiverkon laitteiden välillä. Et tarvitse käyttäjätiliä tai internetyhteyttä.',
  ];
  @override
  String get author => 'Tekijä';
  @override
  String get contributors => 'Avustajat';
  @override
  String get packagers => 'Pakkaajat';
  @override
  String get translators => 'Kääntäjät';
  @override
  String get licenses => 'Avoimen lähdekoodin lisenssit';
  @override
  String get diagnostics => 'Diagnostiikka';
  @override
  String get project => 'Kaze GitHubissa';
  @override
  String get credits => 'Kiitokset LocalSendin tekijöille';
}

// Path: donationPage
class _Translations$donationPage$fi extends Translations$donationPage$en {
  _Translations$donationPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lahjoita';
  @override
  String get info =>
      'LocalSend on ilmainen, avoimen lähdekoodin sovellus ilman mainoksia. Voit tukea projektia lahjoituksella, jos pidät sovelluksesta.';
  @override
  String donate({required Object amount}) => 'Lahjoita ${amount}';
  @override
  String get thanks => 'Suuret kiitokset!';
  @override
  String get restore => 'Palauta ostos';
}

// Path: diagnostics
class _Translations$diagnostics$fi extends Translations$diagnostics$en {
  _Translations$diagnostics$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Virheenkorjaustila';
  @override
  String get portableMode => 'Siirrettävä tila';
  @override
  String get executable => 'Ohjelmatiedoston polku';
  @override
  String get workingDirectory => 'Työhakemisto';
  @override
  String get settingsPath => 'Asetustiedosto';
  @override
  String get arguments => 'Käynnistysparametrit';
  @override
  String get discovery => 'Laitteiden etsintä';
  @override
  String get httpLogs => 'HTTP-lokit';
  @override
  String get copyLogs => 'Kopioi kaikki lokit';
  @override
  String get clearLogs => 'Tyhjennä lokit';
  @override
  String get clearSettings => 'Tyhjennä asetukset';
  @override
  String get clearWarning => 'Asetukset, suosikit, historia ja laitteen tunnistetiedot poistetaan. Käynnistä Kaze sen jälkeen uudelleen.';
  @override
  String get resetIdentity => 'Nollaa laitteen tunnistetiedot';
  @override
  String get resetWarning => 'Kaze luo laitteelle uudet tunnistetiedot. Ne on vahvistettava uudelleen muissa laitteissa.';
  @override
  String get fingerprint => 'Varmenteen sormenjälki (SHA-256)';
  @override
  String get certificate => 'Varmenne';
  @override
  String get publicKey => 'Julkinen avain';
}

// Path: changelogPage
class _Translations$changelogPage$fi extends Translations$changelogPage$en {
  _Translations$changelogPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Muutoslokia ei voitu ladata.';
  @override
  String get translation => 'Käännökset';
  @override
  String get mobile => 'Mobiililaitteet';
  @override
  String get desktop => 'Tietokoneet';
  @override
  String get breaking => 'Yhteensopimaton muutos';
  @override
  String get other => 'Muut muutokset';
  @override
  String get fixes => 'Virheenkorjaukset';
  @override
  String get performance => 'Suorituskyky';
  @override
  String get security => 'Tietoturva';
  @override
  String get features => 'Uudet ominaisuudet';
  @override
  String get title => 'Muutosloki';
  @override
  String get preview => 'Kazen esiversio';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Valitse Resurssienhallinnassa kansio seuraaville vastaanotettaville tiedostoille.',
      'Jaa tiedostoja Android-sovelluksesta tai valitse ne Kazessa ja lähetä useaan laitteeseen.',
      'Kaze säilyttää alkuperäisen muokkausajan, kun sekä lähde että kohde tukevat sitä.',
    ],
    '0.1.0-beta.1': [
      'Suosikkilaitteet näkyvät myös ilman yhteyttä. Tiedostot lähetetään vain valituille laitteille, jotka ovat verkossa.',
      'Kun muodostat yhteyden IP-osoitteella, voit tarkistaa laitteen ja lisätä sen suosikkeihin valitsemalla tähden.',
      'Vaihda vastaanottavaa laitetta napauttamalla puhelimessa tai tabletissa vastaanottajan vieressä olevaa nuolta. Tiedostovalintasi säilyy.',
      'Jos Kaze ei voi avata osaa jaetuista tiedostoista, saat ilmoituksen. Muut tiedostot ovat valmiina lähetettäviksi.',
    ],
    '0.1.0-alpha.8': [
      'Napauta puhelimen yläreunan laitekuvaketta, kun haluat tarkistaa verkkotiedot tai ottaa vastaanoton käyttöön tai poistaa sen käytöstä.',
      'Avaa kummassakin laitteessa toisen laitteen tiedot ja ota Synkronoi leikepöytä käyttöön. Lähetä tekstiä tai tuettuja tiedostoja Leikepöytä-toiminnolla ja liitä sisältö toisessa laitteessa. Pelkkä kopiointi ei lähetä mitään.',
      'Windowsin vastaanottovalikosta voit tarkistaa seuraavalle erälle valitun kansion tai perua valinnan. Oletuskansio ei muutu.',
      'Avaa siirto historiasta, niin näet, mitkä tiedostot saapuivat. Näet tiedot myös silloin, kun siirto peruttiin tai vain osa tiedostoista saapui.',
      'Jos siirto epäonnistuu, Kaze kertoo nyt, mitä tapahtui ja mitä voit tehdä seuraavaksi.',
      'Lataa erillinen Kaze CLI -komentorivityökalu Windowsille, macOS:lle tai Linuxille, jos haluat lähettää tiedostoja, kansioita ja tekstiä päätteestä.',
    ],
    '0.1.0-alpha.7': [
      'Tabletin yksipalstaisessa näkymässä tiedostot ja media valitaan laiteluettelon yläpuolelta. Lähellä olevat laitteet tulevat näkyviin valintojen alle, kun ne löytyvät.',
      'Valitse laite napauttamalla sen riviä kaksipalstaisessa näkymässä. Tähdellä voit hallita suosikkeja ja tietopainikkeella avata laitteen tiedot.',
      'Jos et ole vielä valinnut laitetta tabletin kaksipalstaisessa näkymässä, avaa vastaanottajavalikko napauttamalla Lähetä. Valitse yksi tai useampi laite tai sulje valikko säilyttääksesi luonnoksen.',
      'Valitut tiedostot ja vastaanottajat säilyvät, kun käännät tablettia, vaikka Suosikit olisi auki.',
    ],
    '0.1.0-alpha.6': [
      'Valitse tietokoneella yksi tai useampi laite napsauttamalla Lähetä. Jos olet jo valinnut laitteita, siirto alkaa heti. Kaze muistaa valintasi seuraavaa erää varten.',
      'Valitse laite napsauttamalla sen riviä tietokoneella. Tähti- ja tietopainikkeilla voit hallita suosikkeja ja tarkastella tietoja muuttamatta valintaa.',
      'Laitteen tiedoissa, historiassa ja asetuksissa on nyt samat sivusiirtymät. Ne noudattavat järjestelmän liikkeen vähentämisen asetusta.',
      'Seuraa jokaisen tiedoston siirtoa erikseen. Lähettämättä jääneet valinnat säilyvät, kun suljet tulokset.',
      'Katso siirron tiedostot avaamalla siirto historiasta. Vanhat merkinnät, joilta puuttuu erätunnus, näytetään erikseen.',
      'Androidissa voit tallentaa vastaanotetut tiedostot järjestelmän Lataukset-kansioon. Galleriasta jaettujen kuvien alkuperäinen muokkausaika säilytetään, jos mahdollista.',
      'Lataa jaetusta linkistä valitut tiedostot tai koko erä ZIP-tiedostona.',
      'Pienennä ladattavan päivityksen kokoa valitsemalla laitteellesi sopiva Androidin APK-paketti.',
    ],
    '0.1.0-alpha.5': [
      'Tunnistat Kazen tietokoneella ja puhelimella uudesta maaoravakuvakkeesta.',
      'Kokeile kastanjanruskeita sävyjä vaaleassa tai tummassa teemassa. Vaihda järjestelmän väreistä tai omista väreistä uuteen teemaan valitsemalla Asetukset → Väri → Kaze.',
      'Androidissa maaorava näkyy myös teemakuvakkeissa, pika-asetuksissa ja siirtoilmoituksissa.',
      'macOS:ssä edellinen tulos poistuu Dockin kuvakkeesta, kun suljet tuloksen tai aloitat uuden siirron.',
    ],
    '0.1.0-alpha.4': [
      'Puhelimen vaakanäkymässä tiedostot ja lähellä olevat laitteet näkyvät rinnakkain. Lähetä-painike pysyy näkyvissä tiedostoja selatessa.',
      'Käännä tablettia tai muuta jaetun näkymän kokoa menettämättä tiedosto- ja laitevalintoja. Leveissä ikkunoissa on kaksi palstaa.',
      'Voit selata Androidista jaettuja kuvia samalla, kun pienoiskuvat latautuvat taustalla.',
      'Kun suljet jakopaneelin, ruudulla ei enää välähdä toista laitetta tai tyhjää Kaze-näkymää.',
      'Pitkät tiedostonimet pysyvät yhdellä rivillä, kun tarkistat saapuvia tiedostoja.',
    ],
    '0.1.0-alpha.3': [
      'Seuraa siirron etenemistä siirtonäkymässä ja avaa kohdekansio laiteriviltä.',
      'Tarkista saapuvat tiedostot, viestit ja linkit suoraan siirtonäkymässä. Kun olet valmis, palaat aiempaan valintaasi.',
      'Kun jaat sisältöä toisesta Android-sovelluksesta, se pysyy näkyvissä Kazen jakopaneelin takana.',
      'Kaze löytyy Resurssienhallinnan Lähetä-valikosta.',
    ],
    '0.1.0-alpha.2': [
      'Lähellä olevat laitteet ja valitut tiedostot näkyvät rinnakkain myös silloin, kun muutat ikkunan kokoa, suurennat sen tai palautat sen aiempaan kokoon.',
      'Ota asetuksissa käyttöön ”Muista ikkunan koko ja sijainti”, jotta Kaze avautuu viimeksi käytetyssä normaalikoossa.',
    ],
    '0.1.0-alpha.1': [
      'Lähetä tiedostoja tietokoneelta tai valitse kohdekansio seuraaville saapuville tiedostoille.',
      'Jaa sisältöä puhelimen sovelluksesta, tarkista valinta ja valitse yksi tai useampi laite.',
      'Alkuperäinen muokkausaika säilytetään, kun sekä lähde että kohde tukevat sitä.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$fi extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Uutta versiossa ${version}';
  @override
  late final _Translations$whatsNewPage$changes$fi changes = _Translations$whatsNewPage$changes$fi._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$fi extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Stydi',
    'Jämä',
    'Raju',
    'Makee',
    'Siisti',
    'Kummallinen',
    'Hurja',
    'Hörisevä',
    'Naurava',
    'Suriseva',
    'Pöhelö',
    'Hölmö',
    'Spede',
    'Kummallinen',
    'Rampainen',
    'Jonne',
    'Lössi',
    'Kuuli',
    'Aukiva',
    'Lutsi',
    'Wallahi',
    'Pummi',
    'Köyhä',
    'Saunassa käyvä',
    'Bulkki',
    'Chilli',
    'Dokkaava',
    'Känni',
    'Broidi',
    'Kundi',
    'Göntsä',
    'Pelleilevä',
    'Haiseva',
    'Hakkeri',
  ];
  @override
  List<String> get fruits => [
    'Omena',
    'Banaani',
    'Appelsiini',
    'Mango',
    'Päärynä',
    'Kiivi',
    'Kirsikka',
    'Vadelma',
    'Mustikka',
    'Mansikka',
    'Luumu',
    'Persikka',
    'Punaherukka',
    'Mustaherukka',
    'Karhunvatukka',
    'Vesimeloni',
    'Hedelmä',
    'Päärynä',
    'Pihlajanmarja',
    'Karpalo',
    'Puolukka',
    'Lakka',
    'Kuusenkerkkä',
    'Kataja',
    'Kuusama',
    'Ananas',
    'Granaattiomena',
    'Sitruuna',
    'Lime',
    'Papaija',
    'Passionhedelmä',
    'Pomelo',
    'Kiinalainen karviainen',
    'Lychee',
    'Taateli',
    'Viikuna',
    'Rypäle',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$fi extends Translations$dialogs$en {
  _Translations$dialogs$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$fi addFile = _Translations$dialogs$addFile$fi._(_root);
  @override
  late final _Translations$dialogs$openFile$fi openFile = _Translations$dialogs$openFile$fi._(_root);
  @override
  late final _Translations$dialogs$addressInput$fi addressInput = _Translations$dialogs$addressInput$fi._(_root);
  @override
  late final _Translations$dialogs$cancelSession$fi cancelSession = _Translations$dialogs$cancelSession$fi._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$fi cannotOpenFile = _Translations$dialogs$cannotOpenFile$fi._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$fi encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$fi._(_root);
  @override
  late final _Translations$dialogs$errorDialog$fi errorDialog = _Translations$dialogs$errorDialog$fi._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$fi favoriteDialog = _Translations$dialogs$favoriteDialog$fi._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$fi favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$fi._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$fi favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$fi._(_root);
  @override
  late final _Translations$dialogs$fileInfo$fi fileInfo = _Translations$dialogs$fileInfo$fi._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$fi fileNameInput = _Translations$dialogs$fileNameInput$fi._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$fi historyClearDialog = _Translations$dialogs$historyClearDialog$fi._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$fi localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$fi._(_root);
  @override
  late final _Translations$dialogs$messageInput$fi messageInput = _Translations$dialogs$messageInput$fi._(_root);
  @override
  late final _Translations$dialogs$noFiles$fi noFiles = _Translations$dialogs$noFiles$fi._(_root);
  @override
  late final _Translations$dialogs$noPermission$fi noPermission = _Translations$dialogs$noPermission$fi._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$fi notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$fi._(_root);
  @override
  late final _Translations$dialogs$qr$fi qr = _Translations$dialogs$qr$fi._(_root);
  @override
  late final _Translations$dialogs$quickActions$fi quickActions = _Translations$dialogs$quickActions$fi._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$fi quickSaveNotice = _Translations$dialogs$quickSaveNotice$fi._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$fi quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$fi._(_root);
  @override
  late final _Translations$dialogs$pin$fi pin = _Translations$dialogs$pin$fi._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$fi sendModeHelp = _Translations$dialogs$sendModeHelp$fi._(_root);
  @override
  late final _Translations$dialogs$zoom$fi zoom = _Translations$dialogs$zoom$fi._(_root);
}

// Path: sanitization
class _Translations$sanitization$fi extends Translations$sanitization$en {
  _Translations$sanitization$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Tiedostonimi ei voi olla tyhjä';
  @override
  String get invalid => 'Tiedostonimi sisältää kiellettyjä merkkejä';
}

// Path: tray
class _Translations$tray$fi extends Translations$tray$en {
  _Translations$tray$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Lopeta Kaze';
  @override
  String get closeWindows => 'Lopeta';
}

// Path: web
class _Translations$web$fi extends Translations$web$en {
  _Translations$web$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Anna PIN-koodi';
  @override
  String get invalidPin => 'Virheellinen PIN-koodi';
  @override
  String get tooManyAttempts => 'Liian monta yritystä';
  @override
  String get rejected => 'Hylätty';
  @override
  String get files => 'Tiedostot';
  @override
  String get fileName => 'Tiedoston nimi';
  @override
  String get size => 'Koko';
}

// Path: assetPicker
class _Translations$assetPicker$fi extends Translations$assetPicker$en {
  _Translations$assetPicker$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Vahvista';
  @override
  String get cancel => 'Peruuta';
  @override
  String get edit => 'Muokkaa';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Lataus epäonnistui';
  @override
  String get original => 'Alkuperäinen';
  @override
  String get preview => 'Esikatselu';
  @override
  String get select => 'Valitse';
  @override
  String get emptyList => 'Tyhjä luettelo';
  @override
  String get unSupportedAssetType => 'Tiedostotyyppiä ei tueta.';
  @override
  String get unableToAccessAll => 'Kaikkiin laitteen tiedostoihin ei ole käyttöoikeutta';
  @override
  String get viewingLimitedAssetsTip => 'Näytä vain tiedostot ja albumit, joihin sovelluksella on pääsy.';
  @override
  String get changeAccessibleLimitedAssets => 'Muuta käytettävissä olevia tiedostoja napauttamalla';
  @override
  String get accessAllTip => 'Sovellus voi käyttää vain osaa laitteen tiedostoista. Salli kaikkien mediatiedostojen käyttö järjestelmäasetuksissa.';
  @override
  String get goToSystemSettings => 'Siirry järjestelmäasetuksiin';
  @override
  String get accessLimitedAssets => 'Jatka rajoitetuin oikeuksin';
  @override
  String get accessiblePathName => 'Käytettävissä olevat tiedostot';
  @override
  String get sTypeAudioLabel => 'Ääni';
  @override
  String get sTypeImageLabel => 'Kuva';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Muut mediatiedostot';
  @override
  String get sActionPlayHint => 'toista';
  @override
  String get sActionPreviewHint => 'esikatsele';
  @override
  String get sActionSelectHint => 'valitse';
  @override
  String get sActionSwitchPathLabel => 'vaihda kansiota';
  @override
  String get sActionUseCameraHint => 'käytä kameraa';
  @override
  String get sNameDurationLabel => 'kesto';
  @override
  String get sUnitAssetCountLabel => 'määrä';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$fi extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP-osoite:';
  @override
  String get port => 'Portti:';
  @override
  String get alias => 'Laitteen nimi:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$fi extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Kysy aina';
  @override
  String get favorites => 'Vain suosikit';
  @override
  String get on => 'Kaikki laitteet';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$fi extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Valitse sisältö';
  @override
  String get contentHint => 'Tiedostoja, kansioita, kuvia tai tekstiä';
  @override
  String get receiverOff => 'Vastaanotto ei ole käytössä';
  @override
  String get stoppingReceiver => 'Pysäytetään vastaanottoa';
  @override
  String get receiverInUse => 'Voit muuttaa asetusta, kun siirrot ja jakaminen ovat päättyneet.';
  @override
  String get receiverChanged => 'Vastaanoton tila muuttui. Tarkista tila ja yritä uudelleen.';
  @override
  String get receiverStopFailed => 'Vastaanoton päättymistä ei voitu vahvistaa.';
  @override
  String selected({required Object n}) => 'Valittu: ${n}';
  @override
  String get clear => 'Tyhjennä';
  @override
  String get cleared => 'Valinta tyhjennetty';
  @override
  String get undo => 'Kumoa';
  @override
  String get newDevice => 'Lisää laite';
  @override
  String get to => 'Lähetä';
  @override
  String several({required Object n}) => 'Lähetä ${n} laitteeseen';
  @override
  String get link => 'Linkki';
  @override
  String get browse => 'Selaa tiedostoja';
  @override
  String get browseHint => 'Valitse useita tiedostoja järjestelmän tiedostovalitsimella';
  @override
  String get folder => 'Valitse kansio';
  @override
  String get folderHint => 'Sisällytä alikansioiden tiedostot';
  @override
  String get emptyFolder => 'Kansiossa ei ole lähetettäviä tiedostoja.';
  @override
  String get receive => 'Vastaanotetaanko tiedostot?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$fi extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Lähetysvalmis';
  @override
  String get empty => 'Mitään ei ole vielä valittu';
  @override
  String pasteHint({required Object shortcut}) => 'Liitä tiedostoja, kuvia tai tekstiä painamalla ${shortcut}';
  @override
  String get remove => 'Poista valinnasta';
  @override
  String get clear => 'Tyhjennä valinta';
  @override
  String get title => 'Valinta';
  @override
  String files({required Object files}) => 'Valittu: ${files}';
  @override
  String size({required Object size}) => 'Koko: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$fi extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albumit';
  @override
  String get images => 'Kuvat';
  @override
  String get audio => 'Ääni';
  @override
  String get videos => 'Videot';
  @override
  String get otherFiles => 'Muut tiedostot';
  @override
  String get file => 'Tiedosto';
  @override
  String get folder => 'Kansio';
  @override
  String get media => 'Media';
  @override
  String get text => 'Teksti';
  @override
  String get app => 'Sovellus';
  @override
  String get clipboard => 'Leikepöytä';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$fi extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Yksi vastaanottaja';
  @override
  String get multiple => 'Useita vastaanottajia';
  @override
  String get link => 'Jaa linkillä';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$fi extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yleiset';
  @override
  String get brightness => 'Teema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$fi brightnessOptions = _Translations$settingsTab$general$brightnessOptions$fi._(
    _root,
  );
  @override
  String get color => 'Väri';
  @override
  late final _Translations$settingsTab$general$colorOptions$fi colorOptions = _Translations$settingsTab$general$colorOptions$fi._(_root);
  @override
  String get language => 'Kieli';
  @override
  late final _Translations$settingsTab$general$languageOptions$fi languageOptions = _Translations$settingsTab$general$languageOptions$fi._(_root);
  @override
  String get saveWindowPlacement => 'Tallenna ikkunan sijainti suljettaessa';
  @override
  String get saveWindowPlacementWindows => 'Muista ikkunan koko ja sijainti';
  @override
  String get alwaysOnTop => 'Aina päällimmäisenä';
  @override
  String get alwaysOnTopUnavailable => 'Ei tuettu Waylandissa';
  @override
  String get minimizeToTray => 'Pienennä suljettaessa ilmoitusalueelle tai valikkoriville';
  @override
  String get launchAtStartup => 'Käynnistä automaattisesti kirjautuessa';
  @override
  String get launchMinimized => 'Piilota ikkuna automaattikäynnistyksessä';
  @override
  String get showInContextMenu => 'Näytä Kaze Resurssienhallinnan valikoissa';
  @override
  String get contextMenuHint =>
      'Napsauta tiedostoja hiiren kakkospainikkeella ja valitse Lähetä → Kaze. Voit vastaanottaa tiedostoja kansioon napsauttamalla sen tyhjää kohtaa hiiren kakkospainikkeella.';
  @override
  String get softwareRendering => 'Ohjelmistorenderöinti';
  @override
  String get softwareRenderingDescription =>
      'Käytä, jos ikkuna jää tyhjäksi, välkkyy tai sulkeutuu käynnistyksessä. Tulee voimaan uudelleenkäynnistyksen jälkeen.';
  @override
  String get animations => 'Animaatiot';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$fi extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vastaanotto';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Viimeistele siirto automaattisesti';
  @override
  String get destination => 'Tallennuskansio';
  @override
  String get downloads => 'Lataukset';
  @override
  String get saveToGallery => 'Tallenna mediatiedostot galleriaan';
  @override
  String get saveToHistory => 'Tallenna historiaan';
  @override
  String get verifyChecksums => 'Tarkista tarkistussummat vastaanotettaessa';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$fi extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lähetys';
  @override
  String get shareViaLinkAutoAccept => 'Hyväksy pyynnöt automaattisesti linkillä jaettaessa';
  @override
  String get createChecksums => 'Luo tarkistussummat tiedostoja lähetettäessä';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$fi extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verkko';
  @override
  String get needRestart => 'Ota muutokset käyttöön käynnistämällä vastaanotto uudelleen';
  @override
  String get server => 'Tiedostojen vastaanotto';
  @override
  String get alias => 'Laitteen nimi';
  @override
  String get deviceType => 'Laitteen tyyppi';
  @override
  late final _Translations$settingsTab$network$deviceTypes$fi deviceTypes = _Translations$settingsTab$network$deviceTypes$fi._(_root);
  @override
  String get deviceModel => 'Laitteen malli';
  @override
  String get port => 'Portti';
  @override
  String get network => 'Verkko';
  @override
  late final _Translations$settingsTab$network$networkOptions$fi networkOptions = _Translations$settingsTab$network$networkOptions$fi._(_root);
  @override
  String get discoveryTimeout => 'Laitehaun aikaraja (ms)';
  @override
  String get invalidTimeout => 'Anna aika millisekunteina positiivisena kokonaislukuna.';
  @override
  String get useSystemName => 'Käytä järjestelmän nimeä';
  @override
  String get generateRandomAlias => 'Luo laitteen nimi';
  @override
  String portWarning({required Object defaultPort}) =>
      'Muut laitteet eivät välttämättä löydä tätä laitetta, jos vaihdat porttia. Oletusportti: ${defaultPort}';
  @override
  String get encryption => 'Salaus';
  @override
  String get multicastGroup => 'Monilähetysosoite';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Muut laitteet eivät välttämättä löydä tätä laitetta, jos vaihdat monilähetysosoitetta. Oletusosoite: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$fi extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Muut';
  @override
  String get support => 'Tue LocalSendia';
  @override
  String get donate => 'Lahjoita';
  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';
  @override
  String get termsOfUse => 'Käyttöehdot';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$fi extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Toimintoa ei voitu suorittaa. Tarkista käyttöoikeutesi tai käy palomuurin asetukset läpi itse.';
  @override
  String confirm({required Object port}) =>
      'Säännöt sallivat saapuvat TCP- ja UDP-yhteydet porttiin ${port} kaikissa verkkoprofiileissa. Windows pyytää järjestelmänvalvojan oikeuksia.';
  @override
  String get preview => 'Tarkista palomuurikomennot';
  @override
  String get symptom => 'Lähetys onnistuu, vastaanotto ei';
  @override
  String solution({required Object port}) => 'Tarkista, salliiko palomuuri Kazen vastaanottaa TCP- ja UDP-yhteyksiä portissa ${port}.';
  @override
  String get openFirewall => 'Avaa palomuurin asetukset';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$fi extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Laitetta ei löydy';
  @override
  String get solution =>
      'Yhdistä molemmat laitteet samaan lähiverkkoon. Vertaa porttia, monilähetysosoitetta ja salausasetuksia. Voit myös yhdistää laiteluettelosta IP-osoitteella.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$fi extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Kumpikaan laite ei saa yhteyttä';
  @override
  String get solution =>
      'Varmista, että vastaanotto on käytössä molemmissa laitteissa. Jotkin vierasverkot eristävät laitteet toisistaan. Kokeile verkkoa, jossa laitteet voivat viestiä keskenään.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$fi extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Avaa tiedosto';
  @override
  String get showInFolder => 'Näytä kansiossa';
  @override
  String get info => 'Tiedot';
  @override
  String get deleteFromHistory => 'Poista historiasta';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$fi extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nimi';
  @override
  String get version => 'Versio';
  @override
  String protocol({required Object version}) => 'Protokolla v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$fi extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yhteyden tiedot';
  @override
  String get copy => 'Kopioi osoite ja portti';
  @override
  String get encrypted => 'Salattu yhteys';
  @override
  String get unencrypted => 'Salaamaton yhteys';
  @override
  String get mixed => 'Osa osoitteista on salaamattomia';
  @override
  String get unavailable => 'Ei paikallista osoitetta saatavilla';
  @override
  String get you => 'Sinä';
  @override
  String get outgoing => 'Tästä laitteesta';
  @override
  String get incoming => 'Toisesta laitteesta';
  @override
  String get unreachable => 'Yhteyttä ei saatu mihinkään osoitteeseen';
  @override
  String get works => 'Toimii';
  @override
  String get notTested => 'Ei testattu';
  @override
  String get failed => 'Epäonnistui';
  @override
  String get notSeen => 'Ei vastaanotettu';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$fi extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yhteyshistoria';
  @override
  String get empty => 'Ei vielä tallennettuja yhteyksiä.';
  @override
  String get refresh => 'Päivitä historia';
  @override
  String get copy => 'Kopioi yhteyshistoria';
  @override
  String outbound({required Object protocol, required Object host}) => 'Yhteys muodostettu: ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Yhteys epäonnistui: ${protocol} (${host}) – ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Saapuva yhteys: ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Monilähetysilmoitus vastaanotettu (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$fi extends Translations$progressPage$total$en {
  _Translations$progressPage$total$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$fi title = _Translations$progressPage$total$title$fi._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Tiedostot: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Koko: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Nopeus: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$fi extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fi'))(
    h,
    other: '${h} t',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$fi extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$fi v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$fi._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$fi extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lisää valintaan';
  @override
  String get content => 'Mitä haluat lisätä?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$fi extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Avaa tiedosto';
  @override
  String get content => 'Haluatko avata vastaanotetun tiedoston?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$fi extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yhdistä laitteeseen';
  @override
  String get hashtag => 'Aihetunniste';
  @override
  String get ip => 'IP-osoite';
  @override
  String get recentlyUsed => 'Äskettäin käytetty: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$fi extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Keskeytetäänkö siirto?';
  @override
  String get content => 'Keskeneräiset tiedostot on lähetettävä uudelleen.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$fi extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tiedostoa ei voi avata';
  @override
  String content({required Object file}) => 'Tarkista, onko tiedosto ”${file}” siirretty, nimetty uudelleen tai poistettu.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$fi extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Salaus poistettu käytöstä';
  @override
  String get content => 'Kun salaus ei ole käytössä, siirrot käyttävät salaamatonta HTTP-yhteyttä.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$fi extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$fi extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Suosikit';
  @override
  String get noFavorites => 'Ei vielä suosikkilaitteita.';
  @override
  String get addFavorite => 'Lisää';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$fi extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Poista suosikeista';
  @override
  String content({required Object name}) => 'Poistetaanko ”${name}” suosikeista?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$fi extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Laite on jo suosikeissa. Päivitä sen tiedot valitsemalla Tallenna.';
  @override
  String get titleAdd => 'Lisää suosikkeihin';
  @override
  String get titleEdit => 'Muokkaa suosikkia';
  @override
  String get name => 'Laitteen nimi';
  @override
  String get auto => '(automaattinen)';
  @override
  String get ip => 'IP-osoite';
  @override
  String get port => 'Portti';
  @override
  String get invalidPort => 'Anna kokonaisluku väliltä 1–65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$fi extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tiedoston tiedot';
  @override
  String get fileName => 'Tiedoston nimi:';
  @override
  String get path => 'Polku:';
  @override
  String get size => 'Koko:';
  @override
  String get sender => 'Lähettäjä:';
  @override
  String get time => 'Aika:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$fi extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nimeä tiedosto uudelleen';
  @override
  String original({required Object original}) => 'Alkuperäinen: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$fi extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tyhjennä historia';
  @override
  String get content => 'Haluatko varmasti poistaa koko historian?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$fi extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Asetuksia ei voitu avata. Tarkista Kazen käyttöoikeudet itse.';
  @override
  String get title => 'Salli lähiverkon käyttö';
  @override
  String get description =>
      'Anna Kazelle järjestelmäasetuksissa lupa käyttää lähiverkkoa, jotta voit löytää lähellä olevia laitteita ja siirtää tiedostoja.';
  @override
  String get gotoSettings => 'Avaa asetukset';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$fi extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kirjoita viesti';
  @override
  String get multiline => 'Monirivinen';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$fi extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ei valittuja tiedostoja';
  @override
  String get content => 'Valitse vähintään yksi tiedosto.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$fi extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Käyttöoikeus puuttuu';
  @override
  String get content => 'Käyttö estetty. Tarkista Kazen käyttöoikeudet asetuksista.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$fi extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ei saatavilla';
  @override
  String get content => 'Tämä toiminto on käytettävissä vain seuraavilla alustoilla:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$fi extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-koodi';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$fi extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nimeä tiedostoja uudelleen';
  @override
  String get counter => 'Numerointi';
  @override
  String get prefix => 'Nimen etuliite';
  @override
  String get padZero => 'Lisää etunollat';
  @override
  String get sortBeforeCount => 'Lajittele ensin nimen mukaan';
  @override
  String get random => 'Satunnainen';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$fi extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Kuka tahansa tässä verkossa voi lähettää sinulle tiedostoja kysymättä ensin lupaa.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$fi extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze hyväksyy suosikkeihin lisätyiltä laitteilta tulevat tiedostot automaattisesti.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$fi extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Kaikki latauslinkin avaavat tarvitsevat tämän PIN-koodin.';
  @override
  String get receiveHint => 'Lähettäjä tarvitsee tämän PIN-koodin lähettääkseen tiedostoja tähän laitteeseen.';
  @override
  String get field => 'PIN-koodi';
  @override
  String get retry => 'Väärä PIN-koodi. Yritä uudelleen.';
  @override
  String get setTitle => 'Aseta PIN-koodi';
  @override
  String get title => 'Anna PIN-koodi';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$fi extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lähetystavat';
  @override
  String get single => 'Lähetä yhdelle laitteelle ja tyhjennä valinta siirron päätyttyä.';
  @override
  String get multiple => 'Säilytä valinta, jotta voit lähettää sen muillekin laitteille.';
  @override
  String get link => 'Jaa linkki, jotta muut samassa verkossa olevat voivat ladata valitut tiedostot selaimessa.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$fi extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Suurenna linkkiä';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$fi extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Järjestelmä';
  @override
  String get dark => 'Tumma';
  @override
  String get light => 'Vaalea';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$fi extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Järjestelmä';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Mukautettu';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$fi extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Järjestelmä';
  @override
  String get search => 'Hae kieliä';
  @override
  String get noResults => 'Vastaavia kieliä ei löytynyt';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$fi extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobiililaite';
  @override
  String get desktop => 'Tietokone';
  @override
  String get web => 'Selain';
  @override
  String get headless => 'Komentorivi';
  @override
  String get server => 'Palvelin';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$fi extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Kaikki';
  @override
  String get filtered => 'Suodatettu';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$fi extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Kokonaisedistyminen (${time})';
  @override
  String get finishedError => 'Valmis, siirrossa ilmeni virhe';
  @override
  String get canceledSender => 'Lähettäjä peruutti';
  @override
  String get canceledReceiver => 'Vastaanottaja peruutti';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$fi extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$fi._(TranslationsFi root) : this._root = root, super.internal(root);

  final TranslationsFi _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Salaus ei enää hidasta siirtoja. Se on otettu uudelleen käyttöön tällä laitteella, jos poistit sen aiemmin käytöstä.',
    'Suosikkien pyynnöt hyväksytään nyt automaattisesti. Tämä on oletuksena käytössä ja sen voi poistaa käytöstä asetuksista.',
    'Androidilla siirrot jatkuvat, kun sovellus on taustalla tai näyttö on sammutettu. iOS:llä sovelluksen on edelleen pysyttävä etualalla.',
  ];
}
