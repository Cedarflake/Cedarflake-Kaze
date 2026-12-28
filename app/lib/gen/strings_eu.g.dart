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
class TranslationsEu extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEu({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.eu,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <eu>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsEu _root = this; // ignore: unused_field

  @override
  TranslationsEu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEu(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$eu safety = _Translations$safety$eu._(_root);
  @override
  late final _Translations$failures$eu failures = _Translations$failures$eu._(_root);
  @override
  late final _Translations$general$eu general = _Translations$general$eu._(_root);
  @override
  late final _Translations$receiveTab$eu receiveTab = _Translations$receiveTab$eu._(_root);
  @override
  late final _Translations$favoriteDevices$eu favoriteDevices = _Translations$favoriteDevices$eu._(_root);
  @override
  late final _Translations$sendTab$eu sendTab = _Translations$sendTab$eu._(_root);
  @override
  late final _Translations$settingsTab$eu settingsTab = _Translations$settingsTab$eu._(_root);
  @override
  late final _Translations$troubleshootPage$eu troubleshootPage = _Translations$troubleshootPage$eu._(_root);
  @override
  late final _Translations$networkInterfacesPage$eu networkInterfacesPage = _Translations$networkInterfacesPage$eu._(_root);
  @override
  late final _Translations$receiveHistoryPage$eu receiveHistoryPage = _Translations$receiveHistoryPage$eu._(_root);
  @override
  late final _Translations$apkPickerPage$eu apkPickerPage = _Translations$apkPickerPage$eu._(_root);
  @override
  late final _Translations$deviceDetailsPage$eu deviceDetailsPage = _Translations$deviceDetailsPage$eu._(_root);
  @override
  late final _Translations$verifyPage$eu verifyPage = _Translations$verifyPage$eu._(_root);
  @override
  late final _Translations$receivePage$eu receivePage = _Translations$receivePage$eu._(_root);
  @override
  late final _Translations$receiveOptionsPage$eu receiveOptionsPage = _Translations$receiveOptionsPage$eu._(_root);
  @override
  late final _Translations$sendPage$eu sendPage = _Translations$sendPage$eu._(_root);
  @override
  late final _Translations$progressPage$eu progressPage = _Translations$progressPage$eu._(_root);
  @override
  late final _Translations$webSharePage$eu webSharePage = _Translations$webSharePage$eu._(_root);
  @override
  late final _Translations$webReceivePage$eu webReceivePage = _Translations$webReceivePage$eu._(_root);
  @override
  late final _Translations$aboutPage$eu aboutPage = _Translations$aboutPage$eu._(_root);
  @override
  late final _Translations$donationPage$eu donationPage = _Translations$donationPage$eu._(_root);
  @override
  late final _Translations$diagnostics$eu diagnostics = _Translations$diagnostics$eu._(_root);
  @override
  late final _Translations$changelogPage$eu changelogPage = _Translations$changelogPage$eu._(_root);
  @override
  late final _Translations$whatsNewPage$eu whatsNewPage = _Translations$whatsNewPage$eu._(_root);
  @override
  late final _Translations$dialogs$eu dialogs = _Translations$dialogs$eu._(_root);
  @override
  late final _Translations$sanitization$eu sanitization = _Translations$sanitization$eu._(_root);
  @override
  late final _Translations$tray$eu tray = _Translations$tray$eu._(_root);
  @override
  late final _Translations$web$eu web = _Translations$web$eu._(_root);
  @override
  late final _Translations$assetPicker$eu assetPicker = _Translations$assetPicker$eu._(_root);
}

// Path: safety
class _Translations$safety$eu extends Translations$safety$en {
  _Translations$safety$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Egiaztatu gabeko gailua';
  @override
  String get review => 'Egiaztatu jatorria onartu aurretik';
  @override
  String get manual => 'Ireki fitxategi-kudeatzailetik';
  @override
  String get manualHint => 'Kazek fitxategia gorde du, baina ez du irekiko. Egiaztatu izena eta jatorria ireki aurretik.';
}

// Path: failures
class _Translations$failures$eu extends Translations$failures$en {
  _Translations$failures$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Ezin izan da historia eguneratu. Saiatu berriro.';
  @override
  String get deviceName => 'Ezin izan da gailuaren izena lortu. Idatzi izen bat edo sortu beste bat.';
  @override
  String get setting => 'Ezin izan da ezarpena gorde. Saiatu berriro.';
  @override
  String get pinLimit => 'Berriro bidali aurretik, eskatu hartzaileari PINa egiaztatzeko eta fitxategiak jasotzeko zerbitzua berrabiarazteko.';
  @override
  String get clipboardRead => 'Ezin izan da arbela irakurri. Kopiatu elementua berriro eta saiatu beste behin.';
  @override
  String get clipboardWrite => 'Ezin izan da arbela eguneratu';
  @override
  String get clipboardWriteHint => 'Kazek edukia jaso du. Transferentziaren pantailatik kopia dezakezu.';
  @override
  String get clipboardRevoked =>
      'Arbelaren sinkronizazioa desgaituta dago gailu honetarako. Hasi beste transferentzia bat edukia ohi bezala bidaltzeko.';
  @override
  String get clipboardMissing => 'Kopiatutako fitxategietako bat ez dago jada erabilgarri. Kopiatu berriro.';
  @override
  String get unreachable => 'Ezin izan da gailu hartzailearekin konektatu';
  @override
  String get unreachableHint => 'Konektatu bi gailuak sare berera. Ireki Kaze beste gailuan eta gaitu fitxategiak jasotzeko aukera.';
  @override
  String get address => 'Ezin izan da gailu honekin konektatu';
  @override
  String get addressHint => 'Egiaztatu helbidea eta ataka, eta ziurtatu beste gailua fitxategiak jasotzeko prest dagoela.';
  @override
  String get localAddress => 'Helbide hau gailu honena da';
  @override
  String get localAddressHint => 'Idatzi konektatu nahi duzun gailuaren helbidea.';
  @override
  String get identity => 'Ezin izan da gailua egiaztatu';
  @override
  String get identityHint => 'Egiaztatu gailuaren datuak beste pertsonarekin eta hautatu gailua berriro.';
  @override
  String get timeout => 'Konexioaren denbora-muga gainditu da';
  @override
  String get timeoutHint => 'Egiaztatu konexioa bi gailuetan eta saiatu berriro.';
  @override
  String get interrupted => 'Transferentzia eten da';
  @override
  String get interruptedHint => 'Begiratu zein fitxategi iritsi diren. Konexioa berrezarritakoan, bidaltzaileak berriro bidal ditzake falta direnak.';
  @override
  String get busy => 'Aurreko transferentzia amaitzen ari da oraindik';
  @override
  String get busyHint => 'Saiatu berriro hemendik pixka batera.';
  @override
  String get expired => 'Eskaera iraungi da';
  @override
  String get expiredHint => 'Eskatu bidaltzaileari fitxategiak berriro bidaltzeko.';
  @override
  String get checksum => 'Ezin izan da fitxategia egiaztatu';
  @override
  String get checksumHint => 'Jasotako datuak ez datoz bat jatorrizko fitxategiarekin. Errepikatu transferentzia.';
  @override
  String get storage => 'Ez dago nahikoa leku';
  @override
  String get storageHint => 'Egin lekua edo aukeratu beste karpeta bat. Ondoren, eskatu bidaltzaileari falta diren fitxategiak berriro bidaltzeko.';
  @override
  String get save => 'Ezin izan da fitxategia gorde';
  @override
  String get saveHint => 'Egiaztatu helburuko karpeta eta idazteko baimenak. Ondoren, eskatu bidaltzaileari berriro saiatzeko.';
  @override
  String get unreadable => 'Ezin da fitxategia irakurri';
  @override
  String get unreadableHint => 'Ziurtatu fitxategia oraindik erabilgarri dagoela eta hautatu berriro.';
  @override
  String get send => 'Ezin izan da bidalketa amaitu';
  @override
  String get sendHint => 'Egiaztatu hautatutako fitxategiak eta gailu hartzailea, eta saiatu berriro.';
  @override
  String get receive => 'Ezin izan dira fitxategi guztiak jaso';
  @override
  String get receiveHint => 'Egiaztatu helburuko karpeta eta sarea. Ondoren, eskatu bidaltzaileari berriro saiatzeko.';
  @override
  String get notSent => 'Bidali gabe';
  @override
  String get notReceived => 'Jaso gabe';
  @override
  String get unconfirmed => 'Ezin izan da baieztatu fitxategiak iritsi diren';
  @override
  String get unconfirmedHint => 'Berriro bidali aurretik, begiratu fitxategiak gailu hartzailera iritsi diren.';
  @override
  String get startup => 'Ezin izan da Kaze abiarazi';
  @override
  String get startupHint => 'Itxi Kaze eta ireki berriro.';
  @override
  String get receiver => 'Ezin izan da harrera-zerbitzua abiarazi. Egiaztatu sarearen eta atakaren ezarpenak eta saiatu berriro.';
  @override
  String get folder => 'Ezin izan da karpeta ireki. Ziurtatu oraindik badagoela.';
  @override
  String get gallery => 'Ezin izan dira argazkiak ireki. Ireki galeria gordetako elementuak ikusteko.';
  @override
  String get destination => 'Ezin da karpeta honetan gorde. Aukeratu beste bat.';
  @override
  String get copy => 'Ezin izan da arbelean kopiatu. Saiatu berriro.';
  @override
  String get openLink => 'Ezin izan da esteka ireki. Egiaztatu helbidea edo kopiatu nabigatzailean.';
  @override
  String get logs => 'Ezin izan da konexioen historia kargatu';
  @override
  String get refreshLogs => 'Ezin izan da historia eguneratu. Aurreko erregistroak erakusten dira.';
  @override
  String get shareLink => 'Egiaztatu sarea eta ziurtatu harrera gaituta dagoela. Ondoren, saiatu berriro.';
  @override
  String get share => 'Ezin izan dira elementu hauek partekatu. Hautatu berriro fitxategiak edo gailua.';
  @override
  String get favorite => 'Ezin izan dira gogokoak eguneratu. Saiatu berriro.';
  @override
  String get nickname => 'Ezin izan da goitizena gorde. Saiatu berriro.';
  @override
  String get summary => 'Transferentzia osatu gabe';
}

// Path: general
class _Translations$general$eu extends Translations$general$en {
  _Translations$general$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Onartu';
  @override
  String get accepted => 'Onartuta';
  @override
  String get add => 'Gehitu';
  @override
  String get advanced => 'Aurreratua';
  @override
  String get cancel => 'Utzi';
  @override
  String get close => 'Itxi';
  @override
  String get confirm => 'Baieztatu';
  @override
  String get continueStr => 'Jarraitu';
  @override
  String get copy => 'Kopiatu';
  @override
  String get copiedToClipboard => 'Arbelean kopiatu da';
  @override
  String get decline => 'Baztertu';
  @override
  String get done => 'Egina';
  @override
  String get delete => 'Ezabatu';
  @override
  String get edit => 'Editatu';
  @override
  String get error => 'Errorea';
  @override
  String get example => 'Adibidea';
  @override
  String get files => 'Fitxategiak';
  @override
  String get finished => 'Amaituta';
  @override
  String get hide => 'Ezkutatu';
  @override
  String get off => 'Desgaituta';
  @override
  String get offline => 'Deskonektatuta';
  @override
  String get on => 'Gaituta';
  @override
  String get online => 'Konektatuta';
  @override
  String get open => 'Ireki';
  @override
  String get queue => 'Ilara';
  @override
  String get quickSave => 'Gorde automatikoki';
  @override
  String get quickSaveFromFavorites => 'Gorde gogokoen fitxategiak automatikoki';
  @override
  String get renamed => 'Izena aldatuta';
  @override
  String get reset => 'Desegin aldaketak';
  @override
  String get restart => 'Berrabiarazi';
  @override
  String get settings => 'Ezarpenak';
  @override
  String get skipped => 'Saltatuta';
  @override
  String get start => 'Abiarazi';
  @override
  String get stop => 'Gelditu';
  @override
  String get save => 'Gorde';
  @override
  String get unchanged => 'Aldaketarik gabe';
  @override
  String get unknown => 'Ezezaguna';
  @override
  String get noItemInClipboard => 'Arbela hutsik dago.';
}

// Path: receiveTab
class _Translations$receiveTab$eu extends Translations$receiveTab$en {
  _Translations$receiveTab$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Jaso';
  @override
  late final _Translations$receiveTab$infoBox$eu infoBox = _Translations$receiveTab$infoBox$eu._(_root);
  @override
  late final _Translations$receiveTab$quickSave$eu quickSave = _Translations$receiveTab$quickSave$eu._(_root);
  @override
  String get link => 'Jaso esteka bidez';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$eu extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Gogokoak';
  @override
  String get other => 'Beste gailu batzuk';
  @override
  String get missing => 'Ez da aurkitu';
  @override
  String offlineGroup({required Object n}) => 'Erabilgarri ez dauden gogokoak (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Ezin izan da ${n} gailurekin konektatu';
  @override
  String get reconnect => 'Berriro konektatu';
  @override
  String get refresh => 'Bilatu berriro erabilgarri ez dauden gogokoak';
  @override
  String get remembered => 'Gailua berriro hautatuko da konektatzen denean';
  @override
  String get connect => 'Konektatu';
  @override
  String get save => 'Gehitu gogokoetara ere';
  @override
  String get update => 'Eguneratu eta hautatu';
  @override
  String get removeFavorite => 'Kendu gogokoetatik';
  @override
  String get ipRequired => 'Sartu IP helbide bat.';
  @override
  String get sticky => 'Helbidea aldatu arren, berriro konektatzean Kazek gailu bera dela egiaztatzen du.';
  @override
  String get fullAddress => 'Sartu IP helbide osoa';
  @override
  String get shortAddress => 'Erabili azken bytea soilik';
  @override
  String get editAddress => 'Editatu helbidea';
  @override
  String get saveAndSelect => 'Gorde eta hautatu';
  @override
  String get check => 'Berrikusi gailua';
  @override
  String get checkHint => 'Egiaztatu izena eta helbidea gailua gogokoetara gehitu aurretik.';
  @override
  String get updateHint => 'Gailua gogokoetan dago jada. Helbidea eguneratzean, goitizena mantenduko da.';
}

// Path: sendTab
class _Translations$sendTab$eu extends Translations$sendTab$en {
  _Translations$sendTab$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Ez dago leku nahikorik elementu hauek gehitzeko. Egin lekua gailuan eta saiatu berriro.';
  @override
  String get readFailed => 'Ezin izan dira hautatutako elementuak irakurri. Ziurtatu oraindik erabilgarri daudela eta hautatu berriro.';
  @override
  String get mediaFailed => 'Ezin izan da argazki-bilduma ireki. Saiatu berriro edo aukeratu fitxategi bat.';
  @override
  late final _Translations$sendTab$mobile$eu mobile = _Translations$sendTab$mobile$eu._(_root);
  @override
  String get ready => 'Jasotzeko prest';
  @override
  String get startingReceiver => 'Harrera abiarazten';
  @override
  String get replaceContent => 'Ordeztu hautapena';
  @override
  String get dropToReplace => 'Askatu uneko hautapena ordezteko';
  @override
  String get noDevices => 'Ez dago gailurik inguruan';
  @override
  String get chooseDevice => 'Aukeratu gailua';
  @override
  String get connectByIp => 'Konektatu IP bidez';
  @override
  String get preparingShare => 'Partekatutako elementuak prestatzen';
  @override
  String get connecting => 'Gailuarekin konektatzen';
  @override
  String get scanning => 'Inguruko gailuak bilatzen…';
  @override
  String get discoveryHint => 'Konektatu bi gailuak sare berera eta ireki Kaze bietan.';
  @override
  String sendTo({required Object device}) => 'Bidali ${device} gailura';
  @override
  String get ipSuffix => 'Azken bytea';
  @override
  String get dropHere => 'Askatu fitxategiak edo karpetak hemen';
  @override
  String get selectFiles => 'Hautatu fitxategiak';
  @override
  String get receiveHere => 'Jaso hurrengo sorta hemen';
  @override
  String get currentBatch => 'Jasotako azkenak';
  @override
  String get nextBatch => 'Hurrengo sorta hemen gordeko da';
  @override
  String get restoreFolder => 'Erabili karpeta lehenetsia';
  @override
  String get invalidFolder => 'Aukeratu lehendik dagoen karpeta bakarra hurrengo transferentziarako.';
  @override
  String get shareFailed => 'Ezin izan dira partekatutako fitxategi batzuk ireki. Hautatu berriro Kazen.';
  @override
  String get pickerFailed =>
      'Ezin izan da sistemaren fitxategi-hautatzailea ireki. Saiatu fitxategiak Kazerekin partekatzen fitxategi-kudeatzailetik.';
  @override
  String get unreadableSelection => 'Ezin izan dira hautatutako fitxategi batzuk irakurri. Hautatu berriro.';
  @override
  String get cameraFailed => 'Ezin izan da argazkia atera. Saiatu berriro edo aukeratu argazki bat «Albumak» atalean.';
  @override
  String get transfers => 'Transferentziak';
  @override
  String get chooseContent => 'Aukeratu zer bidali';
  @override
  String get transfer => 'Transferentzia';
  @override
  String get attribution => 'Kaze LocalSend aplikazioan oinarritzen da. Cedarflake arduratzen da haren mantentze-lanez, modu independentean.';
  @override
  String get title => 'Bidali';
  @override
  late final _Translations$sendTab$selection$eu selection = _Translations$sendTab$selection$eu._(_root);
  @override
  late final _Translations$sendTab$picker$eu picker = _Translations$sendTab$picker$eu._(_root);
  @override
  String get shareIntentInfo => 'Mugikorreko «Partekatu» aukera ere erabil dezakezu fitxategiak errazago hautatzeko.';
  @override
  String get nearbyDevices => 'Inguruko gailuak';
  @override
  String get thisDevice => 'Gailu hau';
  @override
  String get scan => 'Bilatu gailuak';
  @override
  String get manualSending => 'Bidali eskuz';
  @override
  String get sendMode => 'Bidalketa-modua';
  @override
  late final _Translations$sendTab$sendModes$eu sendModes = _Translations$sendTab$sendModes$eu._(_root);
  @override
  String get sendModeHelp => 'Azalpena';
  @override
  String get help => 'Ziurtatu bi gailuak sare berean daudela.';
  @override
  String get placeItems => 'Gehitu partekatu nahi dituzun elementuak.';
}

// Path: settingsTab
class _Translations$settingsTab$eu extends Translations$settingsTab$en {
  _Translations$settingsTab$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ezarpenak';
  @override
  late final _Translations$settingsTab$general$eu general = _Translations$settingsTab$general$eu._(_root);
  @override
  late final _Translations$settingsTab$receive$eu receive = _Translations$settingsTab$receive$eu._(_root);
  @override
  late final _Translations$settingsTab$send$eu send = _Translations$settingsTab$send$eu._(_root);
  @override
  late final _Translations$settingsTab$network$eu network = _Translations$settingsTab$network$eu._(_root);
  @override
  late final _Translations$settingsTab$other$eu other = _Translations$settingsTab$other$eu._(_root);
  @override
  String get advancedSettings => 'Ezarpen aurreratuak';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$eu extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Konpondu arazoak';
  @override
  String get subTitle => 'Alderatu ezarpen hauek bi gailuetan.';
  @override
  String get solution => 'Konponbidea:';
  @override
  String get fixButton => 'Baimendu sarrerako konexioak';
  @override
  late final _Translations$troubleshootPage$firewall$eu firewall = _Translations$troubleshootPage$firewall$eu._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$eu noDiscovery = _Translations$troubleshootPage$noDiscovery$eu._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$eu noConnection = _Translations$troubleshootPage$noConnection$eu._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$eu extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sare-interfazeak';
  @override
  String get info =>
      'Lehenespenez, Kazek erabilgarri dauden sare guztiak erabiltzen ditu. Aukeratu zein baztertu eta berrabiarazi harrera-zerbitzua aldaketak aplikatzeko.';
  @override
  String get preview => 'Aurrebista';
  @override
  String get whitelist => 'Baimendutako sareak';
  @override
  String get blacklist => 'Blokeatutako sareak';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$eu extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Zati bat osatuta';
  @override
  String get timedOut => 'Denbora-muga gaindituta';
  @override
  String get declined => 'Baztertuta';
  @override
  String get withdrawn => 'Erretiratuta';
  @override
  String get canceled => 'Bertan behera utzita';
  @override
  String get failed => 'Huts egin du';
  @override
  String get clipboardFile => 'Arbeleko fitxategia';
  @override
  String get clipboardExpired => 'Arbeleko fitxategia iraungi da';
  @override
  String get earlier => 'Aurreko erregistroak';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
    n,
    one: 'Elementu bat',
    other: '${n} elementu',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
    n,
    one: 'Transferentzia bat',
    other: '${n} transferentzia',
  );
  @override
  String get title => 'Historia';
  @override
  String get openFolder => 'Ireki karpeta';
  @override
  String get deleteHistory => 'Ezabatu historia';
  @override
  String get empty => 'Oraindik ez dago transferentziarik';
  @override
  String get hint => 'Bidalitako eta jasotako fitxategiak eta mezuak hemen agertuko dira.';
  @override
  String get disabledHint => 'Transferentzia berriak erregistratzeko, aktibatu «Gorde historialean» aukera ezarpenetan.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$eu entryActions = _Translations$receiveHistoryPage$entryActions$eu._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$eu extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikazioak (APK)';
  @override
  String get excludeSystemApps => 'Baztertu sistemako aplikazioak';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Baztertu ireki ezin diren aplikazioak';
  @override
  String get filters => 'Iragazi aplikazioak';
  @override
  String get noResults => 'Ez da aurkitu bat datorren aplikaziorik';
  @override
  String get loadFailed => 'Ezin izan dira aplikazioak kargatu';
  @override
  String apps({required Object n}) => '${n} aplikazio';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$eu extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sinkronizatu arbela';
  @override
  String get clipboardSyncHint =>
      'Sinkronizazioa bi gailuetan gaituta badago, «Arbela» aukeratik bidalitako edukiak beste gailuko arbelaren edukia ordeztuko du. Kazek 24 orduz gordetzen ditu fitxategiak.';
  @override
  String get clipboardNotSaved => 'Ezin izan da ezarpena gorde. Sinkronizazioa desgaituta dago.';
  @override
  String get clipboardRevokePending => 'Sinkronizazioa desgaituta dago oraingoz. Saiatu ezarpena berriro gordetzen Kaze berrabiarazi aurretik.';
  @override
  String get clipboardUnavailable => 'Konexio zifratua eta egiaztatua behar da.';
  @override
  String get title => 'Gailuaren xehetasunak';
  @override
  String get nickname => 'Goitizena';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Gailu honetan bakarrik ikusiko da. Utzi hutsik gailuaren izena erabiltzeko.';
  @override
  String get favorite => 'Gogokoa';
  @override
  String get verify => 'Egiaztatu identitatea';
  @override
  String get verifyHint => 'Egiaztatu bi gailuetako ikonoak edo hatz-markak bat datozen.';
  @override
  late final _Translations$deviceDetailsPage$info$eu info = _Translations$deviceDetailsPage$info$eu._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$eu channels = _Translations$deviceDetailsPage$channels$eu._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$eu logs = _Translations$deviceDetailsPage$logs$eu._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$eu extends Translations$verifyPage$en {
  _Translations$verifyPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Egiaztatu';
  @override
  String get icons => 'Ikonoak';
  @override
  String get text => 'Testua';
  @override
  String get question => 'Beste gailuan berdin ikusten da?';
}

// Path: receivePage
class _Translations$receivePage$eu extends Translations$receivePage$en {
  _Translations$receivePage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Ezin izan da harrera baieztatu. Berrabiarazi fitxategiak jasotzeko zerbitzua eta eskatu bidaltzaileari berriro saiatzeko.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
    n,
    one: 'fitxategi bat bidali nahi dizu',
    other: '${n} fitxategi bidali nahi dizkizu',
  );
  @override
  String get subTitleMessage => 'mezu bat bidali dizu:';
  @override
  String get subTitleLink => 'esteka bat bidali dizu:';
  @override
  String get canceled => 'Bidaltzaileak eskaera bertan behera utzi du.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$eu extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Ez da jasoko';
  @override
  String selected({required Object selected, required Object total}) => 'Hautatuta: ${selected} / ${total}';
  @override
  String get title => 'Harrera-aukerak';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Aplikazioaren karpeta';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automatikoki desgaitu da hautapenean karpetak daudelako.';
}

// Path: sendPage
class _Translations$sendPage$eu extends Translations$sendPage$en {
  _Translations$sendPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Kontrol-batura kalkulatzen (${curr} / ${n})';
  @override
  String get waiting => 'Hartzailearen zain';
  @override
  String get rejected => 'Hartzaileak eskaera baztertu du.';
  @override
  String get tooManyAttempts => 'Saiakera gehiegi PINa sartzean';
  @override
  String get busy => 'Hartzailea beste eskaera bati erantzuten ari da.';
}

// Path: progressPage
class _Translations$progressPage$eu extends Translations$progressPage$en {
  _Translations$progressPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Jasotako fitxategiak';
  @override
  String get sent => 'Bidalitako fitxategiak';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
    n,
    one: 'Fitxategi bat',
    other: '${n} fitxategi',
  );
  @override
  String get retry => 'Saiatu berriro';
  @override
  String get titleSending => 'Fitxategiak bidaltzen';
  @override
  String get titleReceiving => 'Fitxategiak jasotzen';
  @override
  String get savedToGallery => 'Argazkiak aplikazioan gordeta';
  @override
  late final _Translations$progressPage$total$eu total = _Translations$progressPage$total$eu._(_root);
  @override
  late final _Translations$progressPage$remainingTime$eu remainingTime = _Translations$progressPage$remainingTime$eu._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$eu extends Translations$webSharePage$en {
  _Translations$webSharePage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Partekatu esteka bidez';
  @override
  String get loading => 'Deskargatzeko esteka prestatzen';
  @override
  String get stopping => 'Esteka bidezko partekatzea gelditzen';
  @override
  String get error => 'Ezin izan da deskargatzeko esteka prestatu';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
    n,
    one: 'Ireki esteka hau nabigatzailean',
    other: 'Ireki esteka hauetako bat nabigatzailean',
  );
  @override
  String get requests => 'Eskaerak';
  @override
  String get noRequests => 'Oraindik ez dago eskaerarik.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Onartu eskaerak automatikoki';
  @override
  String get requirePin => 'Eskatu PINa';
  @override
  String pinHint({required Object pin}) => 'PINa «${pin}» da';
  @override
  String get encryptionHint => 'Kazek ziurtagiri autosinatua erabiltzen du. Baliteke nabigatzaileak ziurtagiria baieztatzeko eskatzea.';
  @override
  String pendingRequests({required Object n}) => 'Zain dauden eskaerak: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$eu extends Translations$webReceivePage$en {
  _Translations$webReceivePage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Jaso esteka bidez';
}

// Path: aboutPage
class _Translations$aboutPage$eu extends Translations$aboutPage$en {
  _Translations$aboutPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kazeri buruz';
  @override
  List<String> get description => [
    'Kazerekin fitxategiak, karpetak eta testua bidal ditzakezu sare lokal bereko gailuen artean. Ez duzu konturik edo Interneteko konexiorik behar.',
  ];
  @override
  String get author => 'Egilea';
  @override
  String get contributors => 'Laguntzaileak';
  @override
  String get packagers => 'Paketatzaileak';
  @override
  String get translators => 'Itzultzaileak';
  @override
  String get licenses => 'Kode irekiko lizentziak';
  @override
  String get diagnostics => 'Diagnostikoa';
  @override
  String get project => 'Kaze GitHuben';
  @override
  String get credits => 'LocalSend-en kredituak';
}

// Path: donationPage
class _Translations$donationPage$eu extends Translations$donationPage$en {
  _Translations$donationPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Egin dohaintza';
  @override
  String get info => 'LocalSend doakoa da, kode irekikoa eta iragarkirik gabea. Gustuko baduzu, dohaintza bat egin dezakezu garapena laguntzeko.';
  @override
  String donate({required Object amount}) => 'Eman ${amount}';
  @override
  String get thanks => 'Eskerrik asko!';
  @override
  String get restore => 'Berreskuratu erosketa';
}

// Path: diagnostics
class _Translations$diagnostics$eu extends Translations$diagnostics$en {
  _Translations$diagnostics$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Arazketa modua';
  @override
  String get portableMode => 'Modu eramangarria';
  @override
  String get executable => 'Exekutagarriaren bidea';
  @override
  String get workingDirectory => 'Laneko direktorioa';
  @override
  String get settingsPath => 'Ezarpenen fitxategia';
  @override
  String get arguments => 'Abioko argumentuak';
  @override
  String get discovery => 'Gailuen bilaketa';
  @override
  String get httpLogs => 'HTTP erregistroak';
  @override
  String get copyLogs => 'Kopiatu erregistro guztiak';
  @override
  String get clearLogs => 'Garbitu erregistroak';
  @override
  String get clearSettings => 'Garbitu ezarpenak';
  @override
  String get clearWarning => 'Zure hobespenak, gogokoak, historia eta gailuaren identitatea ezabatuko dira. Ondoren, berrabiarazi Kaze.';
  @override
  String get resetIdentity => 'Berrezarri gailuaren identitatea';
  @override
  String get resetWarning => 'Kazek identitate berri bat sortuko du gailu honetarako. Beste gailuek berriro egiaztatu beharko dute.';
  @override
  String get fingerprint => 'Ziurtagiriaren hatz-marka (SHA-256)';
  @override
  String get certificate => 'Ziurtagiria';
  @override
  String get publicKey => 'Gako publikoa';
}

// Path: changelogPage
class _Translations$changelogPage$eu extends Translations$changelogPage$en {
  _Translations$changelogPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Ezin izan da aldaketen erregistroa kargatu.';
  @override
  String get translation => 'Itzulpena';
  @override
  String get mobile => 'Mugikorra';
  @override
  String get desktop => 'Mahaigaina';
  @override
  String get breaking => 'Aldaketa bateraezina';
  @override
  String get other => 'Beste aldaketa batzuk';
  @override
  String get fixes => 'Erroreen konponketak';
  @override
  String get performance => 'Errendimendua';
  @override
  String get security => 'Segurtasuna';
  @override
  String get features => 'Eginbide berriak';
  @override
  String get title => 'Aldaketen erregistroa';
  @override
  String get preview => 'Kazeren aurrebista';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Aukeratu karpeta bat Fitxategi-esploratzailean hurrengo fitxategi-sorta jasotzeko.',
      'Partekatu Android aplikazio batetik edo hautatu fitxategiak Kazen, eta bidali hainbat gailutara.',
      'Kazek fitxategiaren jatorrizko aldaketa-data eta -ordua gordetzen ditu jatorriak eta helburuak horretarako aukera ematen badute.',
    ],
    '0.1.0-beta.1': [
      'Gailu gogokoak ikusgai geratzen dira konexiorik gabe ere. Hautatutako gailuetatik, konektatuta daudenek soilik jasoko dituzte fitxategiak.',
      'IP helbide bidez konektatzean, hautatu izarra gailua egiaztatu eta gogokoetara gehitzeko.',
      'Telefonoan edo tabletan, sakatu hartzailearen ondoko gezia gailuz aldatzeko, fitxategien hautapena galdu gabe.',
      'Kaze-k ezin baditu partekatutako fitxategi batzuk ireki, abisatu egingo dizu. Gainerakoak bidaltzeko prest izango dituzu.',
    ],
    '0.1.0-alpha.8': [
      'Mugikorrean, sakatu goiko gailuaren ikonoa sarearen xehetasunak ikusteko edo harrera gaitzeko zein desgaitzeko.',
      'Gailu bakoitzean, ireki bestearen xehetasunak eta gaitu «Sinkronizatu arbela». Bidali testua edo fitxategi bateragarriak «Arbela» aukeratik, eta itsatsi beste gailuan. Kopiatze hutsak ez du ezer bidaltzen.',
      'Windows-en, ikusi edo ezeztatu hurrengo sortarako aukeratutako karpeta harrera-menutik. Karpeta lehenetsia ez da aldatzen.',
      'Ireki transferentzia bat historian zer fitxategi iritsi diren ikusteko, baita transferentzia bertan behera utzi bada edo sortaren zati bat bakarrik iritsi bada ere.',
      'Transferentzia batek huts egiten badu, Kazek zer gertatu den eta zer egin dezakezun azaltzen du.',
      'Deskargatu Kaze CLI bereizita Windows, macOS edo Linux sistemetarako, eta bidali fitxategiak, karpetak eta testua terminaletik.',
    ],
    '0.1.0-alpha.7': [
      'Panel bakarreko tabletetan, hautatu fitxategiak eta multimedia-edukia gailuen zerrendaren gainean. Inguruko gailuak behean agertuko dira konektatu ahala.',
      'Bi paneleko ikuspegian, sakatu gailu baten errenkada hura hautatzeko. Erabili izarra gogokoak kudeatzeko eta informazio-botoia xehetasunak ikusteko.',
      'Bi paneleko tableta batean, sakatu «Bidali» gailurik hautatu aurretik hartzaileen panela irekitzeko. Aukeratu gailu bat edo gehiago, edo itxi panela zirriborroa gordetzeko.',
      'Tableta biratzean, hautatutako fitxategiak eta hartzaileak mantendu egiten dira, baita gogokoen zerrenda irekita badago ere.',
    ],
    '0.1.0-alpha.6': [
      'Ordenagailuan, sakatu «Bidali» gailu bat edo gehiago aukeratzeko. Gailuak hautatuta badituzu, bidalketa berehala hasiko da. Kazek hautapena gogoratuko du hurrengo sortarako.',
      'Egin klik gailuaren errenkadan hura hautatzeko. Izarrarekin eta informazio-botoiarekin gogokoak kudeatu eta xehetasunak ikus ditzakezu hautapena aldatu gabe.',
      'Gailuaren xehetasunek, historiak eta ezarpenek trantsizio berak erabiltzen dituzte eta mugimendua murrizteko ezarpena errespetatzen dute.',
      'Ikusi fitxategi bakoitzaren aurrerapena transferentzian zehar. Emaitzak ixtean, oraindik bidali ez dituzun elementuek hautatuta jarraituko dute.',
      'Ireki transferentzia bat historian haren fitxategiak ikusteko. Sorta-zenbakirik gabeko harrera-erregistro zaharrak bereizita agertzen dira.',
      'Android-en, gorde jasotako fitxategiak sistemaren Deskargak karpetan. Galeriatik partekatutako argazkiek jatorrizko aldaketa-data mantentzen dute, erabilgarri badago.',
      'Partekatutako esteka batetik, deskargatu hautatutako fitxategiak edo sorta osoa ZIP fitxategi batean.',
      'Aukeratu zure gailuari dagokion Android APK fitxategia eguneratze txikiagoa deskargatzeko.',
    ],
    '0.1.0-alpha.5': [
      'Bilatu katagorri marradunaren ikonoa ordenagailuan eta mugikorrean.',
      'Probatu gaztaina-koloreko paleta berria modu argian edo ilunean. Aukeratu Kaze Ezarpenak → Kolorea atalean, sistemaren koloreak edo kolore pertsonalizatuak ordezteko.',
      'Android-en, katagorri marraduna gaiaren araberako ikonoetan, ezarpen bizkorretan eta transferentzien jakinarazpenetan ere agertzen da.',
      'macOS-en, Dock-eko ikonoak aurreko emaitza erakusteari uzten dio transferentzia bat ixtean edo beste bat hastean.',
    ],
    '0.1.0-alpha.4': [
      'Mugikorra horizontalean dagoenean, fitxategiak eta inguruko gailuak elkarren ondoan agertzen dira. Mugitu fitxategien zerrendan bidaltzeko botoia bistatik galdu gabe.',
      'Biratu tableta edo aldatu ikuspegi zatituaren tamaina hautatutako fitxategiak eta gailuak galdu gabe. Leiho zabaletan bi panel agertzen dira.',
      'Android-etik argazkiak partekatzean, argazkien zerrendan mugi zaitezke miniaturak atzeko planoan kargatzen diren bitartean.',
      'Partekatze-panela ixtean, jada ez da une batez beste gailu bat edo Kazeren pantaila huts bat agertzen.',
      'Jasotako fitxategiak berrikustean, izen luzeak lerro bakarrean agertzen dira.',
    ],
    '0.1.0-alpha.3': [
      'Ikusi aurrerapena transferentzien pantailan eta ireki helburuko karpeta gailuaren errenkadatik.',
      'Berrikusi jasotako fitxategiak, mezuak eta estekak transferentzien pantailatik irten gabe. Amaitutakoan, aurreko hautapenera itzuliko zara.',
      'Android-eko beste aplikazio batetik partekatzean, jatorrizko aplikazioak ikusgai jarraitzen du Kazeren panelaren atzean.',
      'Windows-eko Fitxategi-esploratzaileko «Bidali hona» menuan aurkituko duzu Kaze.',
    ],
    '0.1.0-alpha.2': [
      'Ordenagailuko leihoaren tamaina aldatzean, maximizatzean edo leheneratzean, inguruko gailuak eta hautatutako fitxategiak elkarren ondoan mantentzen dira.',
      'Aktibatu «Gogoratu leihoaren tamaina eta kokapena» ezarpenetan, Kaze berriro irekitzean leihoak maximizatu gabe zeukan azken tamaina izan dezan.',
    ],
    '0.1.0-alpha.1': [
      'Bidali fitxategiak ordenagailutik edo aukeratu karpeta bat hurrengo fitxategi-sorta jasotzeko.',
      'Partekatu mugikorreko aplikazio batetik, berrikusi hautapena eta aukeratu gailu bat edo gehiago.',
      'Jatorrizko aldaketa-data eta -ordua gordetzen dira jatorriak eta helburuak horretarako aukera ematen badute.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$eu extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} bertsioaren berritasunak';
  @override
  late final _Translations$whatsNewPage$changes$eu changes = _Translations$whatsNewPage$changes$eu._(_root);
}

// Path: dialogs
class _Translations$dialogs$eu extends Translations$dialogs$en {
  _Translations$dialogs$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$eu addFile = _Translations$dialogs$addFile$eu._(_root);
  @override
  late final _Translations$dialogs$openFile$eu openFile = _Translations$dialogs$openFile$eu._(_root);
  @override
  late final _Translations$dialogs$addressInput$eu addressInput = _Translations$dialogs$addressInput$eu._(_root);
  @override
  late final _Translations$dialogs$cancelSession$eu cancelSession = _Translations$dialogs$cancelSession$eu._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$eu cannotOpenFile = _Translations$dialogs$cannotOpenFile$eu._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$eu encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$eu._(_root);
  @override
  late final _Translations$dialogs$errorDialog$eu errorDialog = _Translations$dialogs$errorDialog$eu._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$eu favoriteDialog = _Translations$dialogs$favoriteDialog$eu._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$eu favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$eu._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$eu favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$eu._(_root);
  @override
  late final _Translations$dialogs$fileInfo$eu fileInfo = _Translations$dialogs$fileInfo$eu._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$eu fileNameInput = _Translations$dialogs$fileNameInput$eu._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$eu historyClearDialog = _Translations$dialogs$historyClearDialog$eu._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$eu localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$eu._(_root);
  @override
  late final _Translations$dialogs$messageInput$eu messageInput = _Translations$dialogs$messageInput$eu._(_root);
  @override
  late final _Translations$dialogs$noFiles$eu noFiles = _Translations$dialogs$noFiles$eu._(_root);
  @override
  late final _Translations$dialogs$noPermission$eu noPermission = _Translations$dialogs$noPermission$eu._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$eu notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$eu._(_root);
  @override
  late final _Translations$dialogs$qr$eu qr = _Translations$dialogs$qr$eu._(_root);
  @override
  late final _Translations$dialogs$quickActions$eu quickActions = _Translations$dialogs$quickActions$eu._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$eu quickSaveNotice = _Translations$dialogs$quickSaveNotice$eu._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$eu quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$eu._(_root);
  @override
  late final _Translations$dialogs$pin$eu pin = _Translations$dialogs$pin$eu._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$eu sendModeHelp = _Translations$dialogs$sendModeHelp$eu._(_root);
  @override
  late final _Translations$dialogs$zoom$eu zoom = _Translations$dialogs$zoom$eu._(_root);
}

// Path: sanitization
class _Translations$sanitization$eu extends Translations$sanitization$en {
  _Translations$sanitization$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Fitxategi-izena ezin da hutsik egon';
  @override
  String get invalid => 'Fitxategiaren izenak karaktere baliogabeak ditu';
}

// Path: tray
class _Translations$tray$eu extends Translations$tray$en {
  _Translations$tray$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Irten Kazetik';
  @override
  String get closeWindows => 'Irten';
}

// Path: web
class _Translations$web$eu extends Translations$web$en {
  _Translations$web$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Sartu PINa';
  @override
  String get invalidPin => 'PIN baliogabea';
  @override
  String get tooManyAttempts => 'Saiakera gehiegi';
  @override
  String get rejected => 'Baztertuta';
  @override
  String get files => 'Fitxategiak';
  @override
  String get fileName => 'Fitxategiaren izena';
  @override
  String get size => 'Tamaina';
}

// Path: assetPicker
class _Translations$assetPicker$eu extends Translations$assetPicker$en {
  _Translations$assetPicker$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Baieztatu';
  @override
  String get cancel => 'Utzi';
  @override
  String get edit => 'Editatu';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Ezin izan da kargatu';
  @override
  String get original => 'Jatorrizkoa';
  @override
  String get preview => 'Aurrebista';
  @override
  String get select => 'Hautatu';
  @override
  String get emptyList => 'Zerrenda hutsik';
  @override
  String get unSupportedAssetType => 'Fitxategi mota hau ez da onartzen.';
  @override
  String get unableToAccessAll => 'Ezin dira gailuko fitxategi guztiak atzitu';
  @override
  String get viewingLimitedAssetsTip => 'Aplikazioak atzi ditzakeen fitxategiak eta albumak soilik erakutsi.';
  @override
  String get changeAccessibleLimitedAssets => 'Sakatu erabilgarri dauden fitxategiak aldatzeko';
  @override
  String get accessAllTip =>
      'Aplikazioak fitxategi batzuk soilik atzi ditzake. Joan sistemaren ezarpenetara eta eman aplikazioari gailuko multimedia-fitxategi guztiak atzitzeko baimena.';
  @override
  String get goToSystemSettings => 'Joan sistemaren ezarpenetara';
  @override
  String get accessLimitedAssets => 'Jarraitu sarbide mugatuarekin';
  @override
  String get accessiblePathName => 'Eskuragarri dauden fitxategiak';
  @override
  String get sTypeAudioLabel => 'Audioa';
  @override
  String get sTypeImageLabel => 'Irudia';
  @override
  String get sTypeVideoLabel => 'Bideoa';
  @override
  String get sTypeOtherLabel => 'Beste multimedia-fitxategi batzuk';
  @override
  String get sActionPlayHint => 'erreproduzitu';
  @override
  String get sActionPreviewHint => 'aurrebista';
  @override
  String get sActionSelectHint => 'hautatu';
  @override
  String get sActionSwitchPathLabel => 'aldatu bidea';
  @override
  String get sActionUseCameraHint => 'erabili kamera';
  @override
  String get sNameDurationLabel => 'iraupena';
  @override
  String get sUnitAssetCountLabel => 'kopurua';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$eu extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Ataka:';
  @override
  String get alias => 'Gailuaren izena:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$eu extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Galdetu beti';
  @override
  String get favorites => 'Gogokoak soilik';
  @override
  String get on => 'Gailu guztiak';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$eu extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Aukeratu edukia';
  @override
  String get contentHint => 'Fitxategiak, karpetak, argazkiak edo testua';
  @override
  String get receiverOff => 'Harrera desgaituta';
  @override
  String get stoppingReceiver => 'Harrera desgaitzen';
  @override
  String get receiverInUse => 'Transferentziak eta partekatzea amaitutakoan aldatu ahal izango duzu aukera hau.';
  @override
  String get receiverChanged => 'Harreraren egoera aldatu da. Egiaztatu eta saiatu berriro.';
  @override
  String get receiverStopFailed => 'Ezin izan da baieztatu harrera gelditu den.';
  @override
  String selected({required Object n}) => 'Hautatuta: ${n}';
  @override
  String get clear => 'Garbitu';
  @override
  String get cleared => 'Hautapena garbitu da';
  @override
  String get undo => 'Desegin';
  @override
  String get newDevice => 'Gehitu gailua';
  @override
  String get to => 'Bidali hona';
  @override
  String several({required Object n}) => 'Bidali ${n} gailutara';
  @override
  String get link => 'Esteka';
  @override
  String get browse => 'Arakatu fitxategiak';
  @override
  String get browseHint => 'Hautatu hainbat fitxategi sistemaren fitxategi-hautatzailean';
  @override
  String get folder => 'Aukeratu karpeta';
  @override
  String get folderHint => 'Azpikarpetetako fitxategiak ere hartzen ditu';
  @override
  String get emptyFolder => 'Karpeta honetan ez dago bidaltzeko fitxategirik.';
  @override
  String get receive => 'Fitxategiak jaso nahi dituzu?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$eu extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Bidaltzeko prest';
  @override
  String get empty => 'Oraindik ez duzu ezer hautatu';
  @override
  String pasteHint({required Object shortcut}) => 'Sakatu ${shortcut} fitxategiak, irudiak edo testua itsasteko';
  @override
  String get remove => 'Kendu hautapenetik';
  @override
  String get clear => 'Garbitu hautapena';
  @override
  String get title => 'Hautapena';
  @override
  String files({required Object files}) => 'Hautatutako fitxategiak: ${files}';
  @override
  String size({required Object size}) => 'Tamaina: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$eu extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albumak';
  @override
  String get images => 'Irudiak';
  @override
  String get audio => 'Audioa';
  @override
  String get videos => 'Bideoak';
  @override
  String get otherFiles => 'Beste fitxategi batzuk';
  @override
  String get file => 'Fitxategia';
  @override
  String get folder => 'Karpeta';
  @override
  String get media => 'Multimedia';
  @override
  String get text => 'Testua';
  @override
  String get app => 'Aplikazioa';
  @override
  String get clipboard => 'Arbela';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$eu extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Hartzaile bakarra';
  @override
  String get multiple => 'Hainbat hartzaile';
  @override
  String get link => 'Partekatu esteka bidez';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$eu extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Orokorra';
  @override
  String get brightness => 'Gaia';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$eu brightnessOptions = _Translations$settingsTab$general$brightnessOptions$eu._(
    _root,
  );
  @override
  String get color => 'Kolorea';
  @override
  late final _Translations$settingsTab$general$colorOptions$eu colorOptions = _Translations$settingsTab$general$colorOptions$eu._(_root);
  @override
  String get language => 'Hizkuntza';
  @override
  late final _Translations$settingsTab$general$languageOptions$eu languageOptions = _Translations$settingsTab$general$languageOptions$eu._(_root);
  @override
  String get saveWindowPlacement => 'Gorde leihoaren kokapena irtetean';
  @override
  String get saveWindowPlacementWindows => 'Gogoratu leihoaren tamaina eta kokapena';
  @override
  String get alwaysOnTop => 'Beti gainean';
  @override
  String get alwaysOnTopUnavailable => 'Ez dago erabilgarri Wayland-en';
  @override
  String get minimizeToTray => 'Minimizatu sistemaren erretilura edo menu-barrara ixtean';
  @override
  String get launchAtStartup => 'Abiarazi automatikoki saioa hastean';
  @override
  String get launchMinimized => 'Abiarazi leihoa ezkutatuta';
  @override
  String get showInContextMenu => 'Erakutsi Kaze Fitxategi-esploratzailearen menuetan';
  @override
  String get contextMenuHint =>
      'Egin klik eskuineko botoiaz fitxategietan eta hautatu Bidali hona → Kaze. Fitxategiak karpeta batean jasotzeko, egin klik eskuineko botoiaz karpetako eremu huts batean.';
  @override
  String get softwareRendering => 'Software bidezko errendatzea';
  @override
  String get softwareRenderingDescription =>
      'Erabili leihoa hutsik geratzen bada, akatsak baditu edo abiaraztean ixten bada. Berrabiarazi ondoren aplikatuko da.';
  @override
  String get animations => 'Animazioak';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$eu extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Harrera';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Amaitu automatikoki';
  @override
  String get destination => 'Gordetzeko karpeta';
  @override
  String get downloads => 'Deskargak';
  @override
  String get saveToGallery => 'Gorde multimedia-fitxategiak galerian';
  @override
  String get saveToHistory => 'Gorde historialean';
  @override
  String get verifyChecksums => 'Egiaztatu kontrol-baturak fitxategiak jasotzean';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$eu extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bidali';
  @override
  String get shareViaLinkAutoAccept => 'Onartu eskaerak automatikoki esteka bidez partekatzean';
  @override
  String get createChecksums => 'Sortu kontrol-baturak fitxategiak bidaltzean';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$eu extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sarea';
  @override
  String get needRestart => 'Berrabiarazi harrera-zerbitzua aldaketak aplikatzeko';
  @override
  String get server => 'Fitxategien harrera';
  @override
  String get alias => 'Gailuaren izena';
  @override
  String get deviceType => 'Gailu mota';
  @override
  late final _Translations$settingsTab$network$deviceTypes$eu deviceTypes = _Translations$settingsTab$network$deviceTypes$eu._(_root);
  @override
  String get deviceModel => 'Gailuaren modeloa';
  @override
  String get port => 'Ataka';
  @override
  String get network => 'Sarea';
  @override
  late final _Translations$settingsTab$network$networkOptions$eu networkOptions = _Translations$settingsTab$network$networkOptions$eu._(_root);
  @override
  String get discoveryTimeout => 'Bilaketaren denbora-muga (ms)';
  @override
  String get invalidTimeout => 'Sartu milisegundo kopurua zenbaki oso positibo batekin.';
  @override
  String get useSystemName => 'Erabili sistemaren izena';
  @override
  String get generateRandomAlias => 'Sortu gailu-izena';
  @override
  String portWarning({required Object defaultPort}) =>
      'Ataka pertsonalizatua erabiltzen baduzu, baliteke beste gailuek zu ez aurkitzea. Ataka lehenetsia: ${defaultPort}.';
  @override
  String get encryption => 'Zifratzea';
  @override
  String get multicastGroup => 'Multidifusioko helbidea';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Multidifusioko helbide pertsonalizatua erabiltzen baduzu, baliteke beste gailuek zu ez aurkitzea. Helbide lehenetsia: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$eu extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bestelakoak';
  @override
  String get support => 'Lagundu LocalSend proiektuari';
  @override
  String get donate => 'Egin dohaintza';
  @override
  String get privacyPolicy => 'Pribatutasun-politika';
  @override
  String get termsOfUse => 'Erabilera-baldintzak';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$eu extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Ezin izan da ekintza burutu. Egiaztatu baimenak edo berrikusi suebakiaren ezarpenak eskuz.';
  @override
  String confirm({required Object port}) =>
      'Arau hauek sarrerako TCP eta UDP konexioak baimentzen dituzte ${port} atakan sare-profil guztietan. Windows-ek administratzailearen baimena eskatuko du.';
  @override
  String get preview => 'Berrikusi suebakiaren komandoak';
  @override
  String get symptom => 'Bidali dezaket, baina ezin dut jaso';
  @override
  String solution({required Object port}) => 'Egiaztatu suebakiak Kaze aplikazioari TCP eta UDP konexioak ${port} atakan jasotzen uzten dion.';
  @override
  String get openFirewall => 'Ireki suebakiaren ezarpenak';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$eu extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ezin dut gailu bat aurkitu';
  @override
  String get solution =>
      'Konektatu bi gailuak sare lokal berera. Alderatu ataka, multidifusioko helbidea eta zifratze-ezarpenak. Gailuen zerrendatik IP bidez ere konekta zaitezke.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$eu extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Bi gailuetako bat ere ezin da konektatu';
  @override
  String get solution =>
      'Ziurtatu harrera gaituta dagoela bi gailuetan. Gonbidatuentzako sare batzuek gailuak isolatzen dituzte. Probatu gailuen arteko komunikazioa ahalbidetzen duen sare bat.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$eu extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Ireki fitxategia';
  @override
  String get showInFolder => 'Erakutsi karpetan';
  @override
  String get info => 'Informazioa';
  @override
  String get deleteFromHistory => 'Kendu historiatik';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$eu extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Izena';
  @override
  String get version => 'Bertsioa';
  @override
  String protocol({required Object version}) => 'Protokoloa: v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$eu extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Konexioaren xehetasunak';
  @override
  String get copy => 'Kopiatu helbidea eta ataka';
  @override
  String get encrypted => 'Konexio zifratua';
  @override
  String get unencrypted => 'Zifratu gabeko konexioa';
  @override
  String get mixed => 'Helbide batzuek zifratu gabeko konexioak erabiltzen dituzte';
  @override
  String get unavailable => 'Ez dago helbide lokalik erabilgarri';
  @override
  String get you => 'Zu';
  @override
  String get outgoing => 'Gailu honetatik';
  @override
  String get incoming => 'Beste gailutik';
  @override
  String get unreachable => 'Ezin izan da ezein helbiderekin konektatu';
  @override
  String get works => 'Badabil';
  @override
  String get notTested => 'Probatu gabe';
  @override
  String get failed => 'Huts egin du';
  @override
  String get notSeen => 'Detektatu gabe';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$eu extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Konexioen historia';
  @override
  String get empty => 'Oraindik ez da konexiorik erregistratu.';
  @override
  String get refresh => 'Eguneratu historia';
  @override
  String get copy => 'Kopiatu konexioen historia';
  @override
  String outbound({required Object protocol, required Object host}) => 'Irteerako konexioa ${protocol} bidez (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Ezin izan da ${protocol} bidez konektatu (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Sarrerako konexioa ${protocol} bidez (${host})';
  @override
  String multicastInbound({required Object host}) => 'Iragarkia jaso da (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$eu extends Translations$progressPage$total$en {
  _Translations$progressPage$total$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$eu title = _Translations$progressPage$total$title$eu._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fitxategiak: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Tamaina: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Abiadura: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$eu extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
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
class _Translations$whatsNewPage$changes$eu extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$eu v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$eu._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$eu extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gehitu hautapenari';
  @override
  String get content => 'Zer gehitu nahi duzu?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$eu extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ireki fitxategia';
  @override
  String get content => 'Jasotako fitxategia ireki nahi duzu?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$eu extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Konektatu gailu batera';
  @override
  String get hashtag => 'Gailu-zenbakia';
  @override
  String get ip => 'IP helbidea';
  @override
  String get recentlyUsed => 'Duela gutxi erabilitakoak: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$eu extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Transferentzia gelditu nahi duzu?';
  @override
  String get content => 'Amaitu gabe geratzen diren fitxategiak berriro bidali beharko dira.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$eu extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ezin da fitxategia ireki';
  @override
  String content({required Object file}) => 'Egiaztatu «${file}» fitxategia lekuz aldatu edo ezabatu den, edo izena aldatu zaion.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$eu extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zifratzea desgaituta';
  @override
  String get content => 'Zifratzea desgaituta dagoenean, transferentziek zifratu gabeko HTTP erabiltzen dute.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$eu extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$eu extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gogokoak';
  @override
  String get noFavorites => 'Ez dago gogoko gailurik.';
  @override
  String get addFavorite => 'Gehitu';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$eu extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kendu gogokoetatik';
  @override
  String content({required Object name}) => '«${name}» gogokoetatik kendu nahi duzu?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$eu extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Gailua gogokoetan dago jada. Gorde aldaketak haren datuak eguneratzeko.';
  @override
  String get titleAdd => 'Gehitu gogokoetara';
  @override
  String get titleEdit => 'Editatu gogokoa';
  @override
  String get name => 'Gailuaren izena';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'IP helbidea';
  @override
  String get port => 'Ataka';
  @override
  String get invalidPort => 'Sartu 1 eta 65535 arteko zenbaki oso bat.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$eu extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fitxategiari buruzko informazioa';
  @override
  String get fileName => 'Fitxategiaren izena:';
  @override
  String get path => 'Bidea:';
  @override
  String get size => 'Tamaina:';
  @override
  String get sender => 'Bidaltzailea:';
  @override
  String get time => 'Ordua:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$eu extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aldatu fitxategiaren izena';
  @override
  String original({required Object original}) => 'Jatorrizkoa: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$eu extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Garbitu historia';
  @override
  String get content => 'Ziur historia osoa ezabatu nahi duzula?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$eu extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Ezin izan dira ezarpenak ireki. Egiaztatu Kazeren baimenak eskuz.';
  @override
  String get title => 'Baimendu sare lokalerako sarbidea';
  @override
  String get description =>
      'Inguruko gailuak aurkitu eta fitxategiak transferitzeko, eman Kazeri sare lokala erabiltzeko baimena sistemaren ezarpenetan.';
  @override
  String get gotoSettings => 'Ireki ezarpenak';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$eu extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Idatzi mezu bat';
  @override
  String get multiline => 'Lerro anitz';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$eu extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ez da fitxategirik hautatu';
  @override
  String get content => 'Hautatu gutxienez fitxategi bat.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$eu extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Baimenik gabe';
  @override
  String get content => 'Sarbidea ukatu da. Egiaztatu Kazeren baimenak ezarpenetan.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$eu extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ez dago eskuragarri';
  @override
  String get content => 'Eginbide hau plataforma hauetan soilik dago erabilgarri:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$eu extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR kodea';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$eu extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aldatu izenak multzoka';
  @override
  String get counter => 'Zenbakiak';
  @override
  String get prefix => 'Izenaren aurrizkia';
  @override
  String get padZero => 'Gehitu zeroak hasieran';
  @override
  String get sortBeforeCount => 'Ordenatu izenaren arabera lehenik';
  @override
  String get random => 'Ausazkoa';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$eu extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Sare honetako edonork bidali ahal izango dizkizu fitxategiak aurrez baimenik eskatu gabe.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$eu extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kazek automatikoki onartuko ditu gogoko dituzun gailuetatik bidalitako fitxategiak.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$eu extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Deskargatzeko esteka irekitzen duen edonork PIN hau beharko du.';
  @override
  String get receiveHint => 'Gailu honetara fitxategiak bidaltzeko, bidaltzaileek PIN hau beharko dute.';
  @override
  String get field => 'PINa';
  @override
  String get retry => 'PIN okerra. Saiatu berriro.';
  @override
  String get setTitle => 'Ezarri PINa';
  @override
  String get title => 'Sartu PINa';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$eu extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bidalketa-moduak';
  @override
  String get single => 'Bidali gailu bakarrera eta garbitu hautapena transferentzia amaitzean.';
  @override
  String get multiple => 'Mantendu hautapena beste gailu batzuetara ere bidali ahal izateko.';
  @override
  String get link => 'Partekatu esteka bat sare bereko beste norbaitek hautatutako fitxategiak nabigatzailetik deskargatu ahal izan ditzan.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$eu extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Handitu esteka';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$eu extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Iluna';
  @override
  String get light => 'Argia';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$eu extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Pertsonalizatua';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$eu extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Bilatu hizkuntzak';
  @override
  String get noResults => 'Ez da aurkitu bat datorren hizkuntzarik';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$eu extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mugikorra';
  @override
  String get desktop => 'Ordenagailua';
  @override
  String get web => 'Nabigatzailea';
  @override
  String get headless => 'Komando-lerroa';
  @override
  String get server => 'Zerbitzaria';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$eu extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Guztiak';
  @override
  String get filtered => 'Iragazita';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$eu extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Aurrerapen osoa (${time})';
  @override
  String get finishedError => 'Errore batekin amaitu da';
  @override
  String get canceledSender => 'Bidaltzaileak bertan behera utzita';
  @override
  String get canceledReceiver => 'Hartzaileak bertan behera utzita';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$eu extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$eu._(TranslationsEu root) : this._root = root, super.internal(root);

  final TranslationsEu _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Zifratzeak jada ez ditu transferentziak moteltzen. Gailu honetan berriro gaitu da, lehen desgaitu bazenuen.',
    'Gogokoen eskaerak orain automatikoki onartzen dira. Lehenespenez gaituta dago eta ezarpenetan desgaitu daiteke.',
    'Android-en, transferentziek jarraitzen dute aplikazioa atzeko planoan dagoenean edo pantaila itzalita dagoenean. iOS-en, aplikazioak aurreko planoan egon behar du oraindik.',
  ];
}
