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
class TranslationsEt extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEt({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.et,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <et>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsEt _root = this; // ignore: unused_field

  @override
  TranslationsEt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEt(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$et safety = _Translations$safety$et._(_root);
  @override
  late final _Translations$failures$et failures = _Translations$failures$et._(_root);
  @override
  late final _Translations$general$et general = _Translations$general$et._(_root);
  @override
  late final _Translations$receiveTab$et receiveTab = _Translations$receiveTab$et._(_root);
  @override
  late final _Translations$favoriteDevices$et favoriteDevices = _Translations$favoriteDevices$et._(_root);
  @override
  late final _Translations$sendTab$et sendTab = _Translations$sendTab$et._(_root);
  @override
  late final _Translations$settingsTab$et settingsTab = _Translations$settingsTab$et._(_root);
  @override
  late final _Translations$troubleshootPage$et troubleshootPage = _Translations$troubleshootPage$et._(_root);
  @override
  late final _Translations$networkInterfacesPage$et networkInterfacesPage = _Translations$networkInterfacesPage$et._(_root);
  @override
  late final _Translations$receiveHistoryPage$et receiveHistoryPage = _Translations$receiveHistoryPage$et._(_root);
  @override
  late final _Translations$apkPickerPage$et apkPickerPage = _Translations$apkPickerPage$et._(_root);
  @override
  late final _Translations$deviceDetailsPage$et deviceDetailsPage = _Translations$deviceDetailsPage$et._(_root);
  @override
  late final _Translations$verifyPage$et verifyPage = _Translations$verifyPage$et._(_root);
  @override
  late final _Translations$receivePage$et receivePage = _Translations$receivePage$et._(_root);
  @override
  late final _Translations$receiveOptionsPage$et receiveOptionsPage = _Translations$receiveOptionsPage$et._(_root);
  @override
  late final _Translations$sendPage$et sendPage = _Translations$sendPage$et._(_root);
  @override
  late final _Translations$progressPage$et progressPage = _Translations$progressPage$et._(_root);
  @override
  late final _Translations$webSharePage$et webSharePage = _Translations$webSharePage$et._(_root);
  @override
  late final _Translations$webReceivePage$et webReceivePage = _Translations$webReceivePage$et._(_root);
  @override
  late final _Translations$aboutPage$et aboutPage = _Translations$aboutPage$et._(_root);
  @override
  late final _Translations$donationPage$et donationPage = _Translations$donationPage$et._(_root);
  @override
  late final _Translations$diagnostics$et diagnostics = _Translations$diagnostics$et._(_root);
  @override
  late final _Translations$changelogPage$et changelogPage = _Translations$changelogPage$et._(_root);
  @override
  late final _Translations$whatsNewPage$et whatsNewPage = _Translations$whatsNewPage$et._(_root);
  @override
  late final _Translations$dialogs$et dialogs = _Translations$dialogs$et._(_root);
  @override
  late final _Translations$sanitization$et sanitization = _Translations$sanitization$et._(_root);
  @override
  late final _Translations$tray$et tray = _Translations$tray$et._(_root);
  @override
  late final _Translations$web$et web = _Translations$web$et._(_root);
  @override
  late final _Translations$assetPicker$et assetPicker = _Translations$assetPicker$et._(_root);
}

// Path: safety
class _Translations$safety$et extends Translations$safety$en {
  _Translations$safety$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Kinnitamata seade';
  @override
  String get review => 'Kontrolli enne vastuvõtmist saatjat';
  @override
  String get manual => 'Ava failihalduris';
  @override
  String get manualHint => 'Kaze salvestas faili, kuid ei ava seda. Enne avamist kontrolli faili nime ja päritolu.';
}

// Path: failures
class _Translations$failures$et extends Translations$failures$en {
  _Translations$failures$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Ajalugu ei õnnestunud uuendada. Proovi uuesti.';
  @override
  String get deviceName => 'Seadme nime ei õnnestunud tuvastada. Sisesta nimi või lase see luua.';
  @override
  String get setting => 'Sätet ei õnnestunud salvestada. Proovi uuesti.';
  @override
  String get pinLimit => 'Enne uuesti saatmist palu vastuvõtjal PIN-koodi kontrollida ja vastuvõtt taaskäivitada.';
  @override
  String get clipboardRead => 'Lõikelaua sisu ei õnnestunud lugeda. Kopeeri sisu uuesti ja proovi veel kord.';
  @override
  String get clipboardWrite => 'Lõikelauda ei õnnestunud uuendada';
  @override
  String get clipboardWriteHint => 'Sisu jõudis Kazesse. Kopeeri see otse edastuse vaatest.';
  @override
  String get clipboardRevoked => 'Lõikelaua sünkroonimine on selle seadme jaoks välja lülitatud. Tavaliseks saatmiseks alusta uut edastust.';
  @override
  String get clipboardMissing => 'Üks kopeeritud fail pole enam saadaval. Kopeeri see uuesti.';
  @override
  String get unreachable => 'Vastuvõtva seadmega ei saa ühendust';
  @override
  String get unreachableHint => 'Ühenda mõlemad seadmed sama võrguga. Ava teises seadmes Kaze ja lülita vastuvõtt sisse.';
  @override
  String get address => 'Seadmega ei saa ühendust';
  @override
  String get addressHint => 'Kontrolli aadressi ja porti ning veendu, et teine seade on vastuvõtuks valmis.';
  @override
  String get localAddress => 'See aadress kuulub sellele seadmele';
  @override
  String get localAddressHint => 'Sisesta selle seadme aadress, millega soovid ühendust luua.';
  @override
  String get identity => 'Seadme identiteeti ei õnnestunud kinnitada';
  @override
  String get identityHint => 'Võrdle seadme andmeid teise osapoolega ja vali seade uuesti.';
  @override
  String get timeout => 'Ühenduse loomine aegus';
  @override
  String get timeoutHint => 'Kontrolli mõlema seadme võrguühendust ja proovi uuesti.';
  @override
  String get interrupted => 'Edastus katkes';
  @override
  String get interruptedHint => 'Kontrolli, millised failid kohale jõudsid. Kui ühendus on taastunud, saab saatja puuduvad failid uuesti saata.';
  @override
  String get busy => 'Eelmise edastuse lõpetamine on veel pooleli';
  @override
  String get busyHint => 'Proovi hetke pärast uuesti.';
  @override
  String get expired => 'Päring aegus';
  @override
  String get expiredHint => 'Palu saatjal failid uuesti saata.';
  @override
  String get checksum => 'Faili kontrollimine ebaõnnestus';
  @override
  String get checksumHint => 'Saadud andmed ei vasta algsele failile. Proovi faili uuesti edastada.';
  @override
  String get storage => 'Salvestusruumi napib';
  @override
  String get storageHint => 'Vabasta ruumi või vali teine kaust. Seejärel palu saatjal puuduvad failid uuesti saata.';
  @override
  String get save => 'Faili ei õnnestunud salvestada';
  @override
  String get saveHint => 'Kontrolli sihtkausta ja kirjutusõigust ning palu saatjal uuesti proovida.';
  @override
  String get unreadable => 'Faili ei saa lugeda';
  @override
  String get unreadableHint => 'Veendu, et fail on alles, ja vali see uuesti.';
  @override
  String get send => 'Saatmine jäi pooleli';
  @override
  String get sendHint => 'Kontrolli valitud faile ja vastuvõtvat seadet ning proovi uuesti.';
  @override
  String get receive => 'Vastuvõtt jäi pooleli';
  @override
  String get receiveHint => 'Kontrolli sihtkausta ja võrguühendust ning palu saatjal uuesti proovida.';
  @override
  String get notSent => 'Saatmata';
  @override
  String get notReceived => 'Vastu võtmata';
  @override
  String get unconfirmed => 'Kohalejõudmist ei õnnestunud kinnitada';
  @override
  String get unconfirmedHint => 'Enne uuesti saatmist kontrolli, kas failid on juba vastuvõtvas seadmes.';
  @override
  String get startup => 'Kaze ei käivitunud';
  @override
  String get startupHint => 'Sulge Kaze ja ava see uuesti.';
  @override
  String get receiver => 'Vastuvõttu ei õnnestunud käivitada. Kontrolli võrgu- ja pordisätteid ja proovi uuesti.';
  @override
  String get folder => 'Kausta ei õnnestunud avada. Kontrolli, kas see on alles.';
  @override
  String get gallery => 'Fotosid ei õnnestunud avada. Salvestatud pilte näed galeriirakenduses.';
  @override
  String get destination => 'Sellesse kausta ei saa salvestada. Vali teine kaust.';
  @override
  String get copy => 'Lõikelauale kopeerimine ebaõnnestus. Proovi uuesti.';
  @override
  String get openLink => 'Linki ei õnnestunud avada. Kontrolli aadressi või kopeeri see brauserisse.';
  @override
  String get logs => 'Ühenduste ajalugu ei õnnestunud laadida';
  @override
  String get refreshLogs => 'Värskendamine ebaõnnestus. Kuvatakse varasemad kirjed.';
  @override
  String get shareLink => 'Kontrolli võrguühendust ja veendu, et vastuvõtt on sisse lülitatud. Seejärel proovi uuesti.';
  @override
  String get share => 'Jagamine ebaõnnestus. Vali failid või seade uuesti.';
  @override
  String get favorite => 'Lemmikuid ei õnnestunud uuendada. Proovi uuesti.';
  @override
  String get nickname => 'Hüüdnime ei õnnestunud salvestada. Proovi uuesti.';
  @override
  String get summary => 'Edastus jäi pooleli';
}

// Path: general
class _Translations$general$et extends Translations$general$en {
  _Translations$general$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Võta vastu';
  @override
  String get accepted => 'Vastu võetud';
  @override
  String get add => 'Lisa';
  @override
  String get advanced => 'Lisavalikud';
  @override
  String get cancel => 'Loobu';
  @override
  String get close => 'Sulge';
  @override
  String get confirm => 'Kinnita';
  @override
  String get continueStr => 'Jätka';
  @override
  String get copy => 'Kopeeri';
  @override
  String get copiedToClipboard => 'Kopeeritud lõikelauale';
  @override
  String get decline => 'Keeldu';
  @override
  String get done => 'Valmis';
  @override
  String get delete => 'Kustuta';
  @override
  String get edit => 'Muuda';
  @override
  String get error => 'Viga';
  @override
  String get example => 'Näide';
  @override
  String get files => 'Failid';
  @override
  String get finished => 'Valmis';
  @override
  String get hide => 'Peida';
  @override
  String get off => 'Väljas';
  @override
  String get offline => 'Pole võrgus';
  @override
  String get on => 'Sees';
  @override
  String get online => 'Võrgus';
  @override
  String get open => 'Ava';
  @override
  String get queue => 'Järjekord';
  @override
  String get quickSave => 'Automaatne salvestamine';
  @override
  String get quickSaveFromFavorites => 'Salvesta lemmikutelt automaatselt';
  @override
  String get renamed => 'Nimi muudetud';
  @override
  String get reset => 'Tühista muudatused';
  @override
  String get restart => 'Käivita uuesti';
  @override
  String get settings => 'Seaded';
  @override
  String get skipped => 'Vahele jäetud';
  @override
  String get start => 'Alusta';
  @override
  String get stop => 'Peata';
  @override
  String get save => 'Salvesta';
  @override
  String get unchanged => 'Muutmata';
  @override
  String get unknown => 'Teadmata';
  @override
  String get noItemInClipboard => 'Lõikelaual pole midagi.';
}

// Path: receiveTab
class _Translations$receiveTab$et extends Translations$receiveTab$en {
  _Translations$receiveTab$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Võta vastu';
  @override
  late final _Translations$receiveTab$infoBox$et infoBox = _Translations$receiveTab$infoBox$et._(_root);
  @override
  late final _Translations$receiveTab$quickSave$et quickSave = _Translations$receiveTab$quickSave$et._(_root);
  @override
  String get link => 'Võta vastu lingi kaudu';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$et extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Lemmikud';
  @override
  String get other => 'Muud seadmed';
  @override
  String get missing => 'Ei leitud';
  @override
  String offlineGroup({required Object n}) => 'Kättesaamatud lemmikud (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Ühendus ${n} seadmega nurjus';
  @override
  String get reconnect => 'Ühenda uuesti';
  @override
  String get refresh => 'Otsi kättesaamatuid lemmikuid uuesti';
  @override
  String get remembered => 'Ühenduse taastumisel valitakse see seade uuesti';
  @override
  String get connect => 'Ühenda';
  @override
  String get save => 'Lisa ka lemmikutesse';
  @override
  String get update => 'Uuenda ja vali';
  @override
  String get removeFavorite => 'Eemalda lemmikutest';
  @override
  String get ipRequired => 'Sisesta IP-aadress.';
  @override
  String get sticky => 'Kui ühendad uuesti, kontrollib Kaze, kas tegu on sama seadmega, isegi kui aadress on muutunud.';
  @override
  String get fullAddress => 'Sisesta kogu IP-aadress';
  @override
  String get shortAddress => 'Sisesta ainult viimane arv';
  @override
  String get editAddress => 'Muuda aadressi';
  @override
  String get saveAndSelect => 'Salvesta ja vali';
  @override
  String get check => 'Kontrolli seadet';
  @override
  String get checkHint => 'Enne seadme lisamist lemmikutesse kontrolli selle nime ja aadressi.';
  @override
  String get updateHint => 'See seade on juba lemmikute hulgas. Aadressi uuendamisel jääb hüüdnimi alles.';
}

// Path: sendTab
class _Translations$sendTab$et extends Translations$sendTab$en {
  _Translations$sendTab$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Nende üksuste lisamiseks pole piisavalt ruumi. Vabasta seadmes ruumi ja proovi uuesti.';
  @override
  String get readFailed => 'Valitud üksusi ei õnnestunud lugeda. Veendu, et need on alles, ja vali need uuesti.';
  @override
  String get mediaFailed => 'Fototeeki ei õnnestunud avada. Proovi uuesti või vali fail.';
  @override
  late final _Translations$sendTab$mobile$et mobile = _Translations$sendTab$mobile$et._(_root);
  @override
  String get ready => 'Vastuvõtuks valmis';
  @override
  String get startingReceiver => 'Vastuvõtu käivitamine';
  @override
  String get replaceContent => 'Asenda valik';
  @override
  String get dropToReplace => 'Praeguse valiku asendamiseks lohista siia';
  @override
  String get noDevices => 'Läheduses pole seadmeid';
  @override
  String get chooseDevice => 'Vali seade';
  @override
  String get connectByIp => 'Ühenda IP-aadressi abil';
  @override
  String get preparingShare => 'Jagatava sisu ettevalmistamine';
  @override
  String get connecting => 'Ühenduse loomine seadmega';
  @override
  String get scanning => 'Läheduses olevate seadmete otsimine…';
  @override
  String get discoveryHint => 'Ava Kaze mõlemas seadmes ja ühenda need sama võrguga.';
  @override
  String sendTo({required Object device}) => 'Saada seadmesse ${device}';
  @override
  String get ipSuffix => 'Viimane oktett';
  @override
  String get dropHere => 'Lohista failid või kaustad siia';
  @override
  String get selectFiles => 'Vali failid';
  @override
  String get receiveHere => 'Võta järgmine saadetis vastu siia';
  @override
  String get currentBatch => 'Viimati vastu võetud';
  @override
  String get nextBatch => 'Järgmise saadetise sihtkaust';
  @override
  String get restoreFolder => 'Kasuta vaikekausta';
  @override
  String get invalidFolder => 'Vali järgmiseks edastuseks üks olemasolev kaust.';
  @override
  String get shareFailed => 'Mõnda jagatud faili ei õnnestunud avada. Vali need Kazes uuesti.';
  @override
  String get pickerFailed => 'Süsteemi failivalijat ei õnnestunud avada. Proovi faile failihaldurist Kazega jagada.';
  @override
  String get unreadableSelection => 'Mõnda valitud faili ei õnnestunud lugeda. Vali need uuesti.';
  @override
  String get cameraFailed => 'Pilti ei õnnestunud teha. Proovi uuesti või vali foto albumist.';
  @override
  String get transfers => 'Edastused';
  @override
  String get chooseContent => 'Vali saadetav sisu';
  @override
  String get transfer => 'Edastus';
  @override
  String get attribution => 'Kaze põhineb LocalSendil. Cedarflake arendab Kazet iseseisvalt.';
  @override
  String get title => 'Saada';
  @override
  late final _Translations$sendTab$selection$et selection = _Translations$sendTab$selection$et._(_root);
  @override
  late final _Translations$sendTab$picker$et picker = _Translations$sendTab$picker$et._(_root);
  @override
  String get shareIntentInfo => 'Failide valimiseks võid kasutada ka telefoni jagamisfunktsiooni „Jaga“.';
  @override
  String get nearbyDevices => 'Läheduses olevad seadmed';
  @override
  String get thisDevice => 'See seade';
  @override
  String get scan => 'Otsi seadmeid';
  @override
  String get manualSending => 'Saada käsitsi';
  @override
  String get sendMode => 'Saatmisviis';
  @override
  late final _Translations$sendTab$sendModes$et sendModes = _Translations$sendTab$sendModes$et._(_root);
  @override
  String get sendModeHelp => 'Selgitus';
  @override
  String get help => 'Kontrolli, et mõlemad seadmed oleksid samas võrgus.';
  @override
  String get placeItems => 'Jagamiseks lohista üksused siia.';
}

// Path: settingsTab
class _Translations$settingsTab$et extends Translations$settingsTab$en {
  _Translations$settingsTab$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seaded';
  @override
  late final _Translations$settingsTab$general$et general = _Translations$settingsTab$general$et._(_root);
  @override
  late final _Translations$settingsTab$receive$et receive = _Translations$settingsTab$receive$et._(_root);
  @override
  late final _Translations$settingsTab$send$et send = _Translations$settingsTab$send$et._(_root);
  @override
  late final _Translations$settingsTab$network$et network = _Translations$settingsTab$network$et._(_root);
  @override
  late final _Translations$settingsTab$other$et other = _Translations$settingsTab$other$et._(_root);
  @override
  String get advancedSettings => 'Täpsemad seaded';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$et extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Veaotsing';
  @override
  String get subTitle => 'Võrdle neid seadeid mõlemas seadmes.';
  @override
  String get solution => 'Lahendus:';
  @override
  String get fixButton => 'Luba sissetulevad ühendused';
  @override
  late final _Translations$troubleshootPage$firewall$et firewall = _Translations$troubleshootPage$firewall$et._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$et noDiscovery = _Translations$troubleshootPage$noDiscovery$et._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$et noConnection = _Translations$troubleshootPage$noConnection$et._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$et extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Võrguliidesed';
  @override
  String get info =>
      'Kaze kasutab vaikimisi kõiki saadaval olevaid võrke. Vali välistatavad võrgud ja käivita muudatuste rakendamiseks vastuvõtt uuesti.';
  @override
  String get preview => 'Eelvaade';
  @override
  String get whitelist => 'Lubatud võrgud';
  @override
  String get blacklist => 'Blokeeritud võrgud';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$et extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Osaliselt valmis';
  @override
  String get timedOut => 'Aegunud';
  @override
  String get declined => 'Tagasi lükatud';
  @override
  String get withdrawn => 'Tagasi võetud';
  @override
  String get canceled => 'Tühistatud';
  @override
  String get failed => 'Ebaõnnestus';
  @override
  String get clipboardFile => 'Fail lõikelaualt';
  @override
  String get clipboardExpired => 'Lõikelaua fail on aegunud';
  @override
  String get earlier => 'Varasemad kirjed';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
    n,
    one: '1 üksus',
    other: '${n} üksust',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
    n,
    one: '1 edastus',
    other: '${n} edastust',
  );
  @override
  String get title => 'Ajalugu';
  @override
  String get openFolder => 'Ava kaust';
  @override
  String get deleteHistory => 'Tühjenda ajalugu';
  @override
  String get empty => 'Edastusi pole veel';
  @override
  String get hint => 'Siin kuvatakse saadetud ja vastuvõetud failid ning sõnumid.';
  @override
  String get disabledHint => 'Uute edastuste ajaloo säilitamiseks lülita seadetes sisse „Salvesta ajalukku“.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$et entryActions = _Translations$receiveHistoryPage$entryActions$et._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$et extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rakendused (APK)';
  @override
  String get excludeSystemApps => 'Välista süsteemirakendused';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Välista rakendused, mida ei saa käivitada';
  @override
  String get filters => 'Filtreeri rakendusi';
  @override
  String get noResults => 'Sobivaid rakendusi ei leitud';
  @override
  String get loadFailed => 'Rakendusi ei õnnestunud laadida';
  @override
  String apps({required Object n}) => 'Rakendusi: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$et extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sünkrooni lõikelaud';
  @override
  String get clipboardSyncHint =>
      'Kui sünkroonimine on mõlemas seadmes lubatud, asendab valiku „Lõikelaud“ kaudu saadetud sisu teise seadme lõikelaua sisu. Kaze säilitab faile 24 tundi.';
  @override
  String get clipboardNotSaved => 'Sätet ei õnnestunud salvestada. Sünkroonimine on väljas.';
  @override
  String get clipboardRevokePending => 'Sünkroonimine on praegu välja lülitatud. Proovi valik enne Kaze taaskäivitamist uuesti salvestada.';
  @override
  String get clipboardUnavailable => 'Vajalik on kinnitatud identiteediga krüptitud ühendus.';
  @override
  String get title => 'Seadme üksikasjad';
  @override
  String get nickname => 'Hüüdnimi';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Nähtav ainult selles seadmes. Kui jätad välja tühjaks, kuvatakse seadme nimi.';
  @override
  String get favorite => 'Lemmik';
  @override
  String get verify => 'Kontrolli seadme identiteeti';
  @override
  String get verifyHint => 'Kontrolli, kas ikoonid või sõrmejäljed on mõlemas seadmes samad.';
  @override
  late final _Translations$deviceDetailsPage$info$et info = _Translations$deviceDetailsPage$info$et._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$et channels = _Translations$deviceDetailsPage$channels$et._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$et logs = _Translations$deviceDetailsPage$logs$et._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$et extends Translations$verifyPage$en {
  _Translations$verifyPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kontrolli';
  @override
  String get icons => 'Ikoonid';
  @override
  String get text => 'Tekst';
  @override
  String get question => 'Kas see näeb teises seadmes samasugune välja?';
}

// Path: receivePage
class _Translations$receivePage$et extends Translations$receivePage$en {
  _Translations$receivePage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Vastuvõttu ei õnnestunud kinnitada. Taaskäivita failide vastuvõtt ja palu saatjal uuesti proovida.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
    n,
    one: 'soovib sulle saata faili',
    other: 'soovib sulle saata ${n} faili',
  );
  @override
  String get subTitleMessage => 'saatis sulle sõnumi:';
  @override
  String get subTitleLink => 'saatis sulle lingi:';
  @override
  String get canceled => 'Saatja tühistas päringu.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$et extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Ei võeta vastu';
  @override
  String selected({required Object selected, required Object total}) => 'Valitud ${selected}/${total}';
  @override
  String get title => 'Vastuvõtu valikud';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Rakenduse kaust';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Lülitati automaatselt välja, sest edastus sisaldab kaustu.';
}

// Path: sendPage
class _Translations$sendPage$et extends Translations$sendPage$en {
  _Translations$sendPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Kontrollsumma arvutamine (${curr} / ${n})';
  @override
  String get waiting => 'Vastuvõtja ootel';
  @override
  String get rejected => 'Vastuvõtja lükkas päringu tagasi.';
  @override
  String get tooManyAttempts => 'Liiga palju PIN-koodi sisestamise katseid';
  @override
  String get busy => 'Vastuvõtja tegeleb teise päringuga.';
}

// Path: progressPage
class _Translations$progressPage$et extends Translations$progressPage$en {
  _Translations$progressPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Failid vastu võetud';
  @override
  String get sent => 'Failid saadetud';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
    n,
    one: '1 fail',
    other: '${n} faili',
  );
  @override
  String get retry => 'Proovi uuesti';
  @override
  String get titleSending => 'Failide saatmine';
  @override
  String get titleReceiving => 'Failide vastuvõtmine';
  @override
  String get savedToGallery => 'Salvestatud fotode hulka';
  @override
  late final _Translations$progressPage$total$et total = _Translations$progressPage$total$et._(_root);
  @override
  late final _Translations$progressPage$remainingTime$et remainingTime = _Translations$progressPage$remainingTime$et._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$et extends Translations$webSharePage$en {
  _Translations$webSharePage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Jaga lingiga';
  @override
  String get loading => 'Allalaadimislingi ettevalmistamine';
  @override
  String get stopping => 'Lingiga jagamise lõpetamine';
  @override
  String get error => 'Allalaadimislinki ei õnnestunud luua';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
    n,
    one: 'Ava link brauseris',
    other: 'Ava brauseris üks neist linkidest',
  );
  @override
  String get requests => 'Päringud';
  @override
  String get noRequests => 'Päringuid veel pole.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Nõustu päringutega automaatselt';
  @override
  String get requirePin => 'Küsi PIN-koodi';
  @override
  String pinHint({required Object pin}) => 'PIN-kood on „${pin}“';
  @override
  String get encryptionHint => 'Kaze kasutab enda allkirjastatud sertifikaati. Brauser võib paluda sul selle kinnitada.';
  @override
  String pendingRequests({required Object n}) => 'Ootel päringuid: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$et extends Translations$webReceivePage$en {
  _Translations$webReceivePage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Võta vastu lingi kaudu';
}

// Path: aboutPage
class _Translations$aboutPage$et extends Translations$aboutPage$en {
  _Translations$aboutPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Teave Kaze kohta';
  @override
  List<String> get description => [
    'Kazega saad edastada faile, kaustu ja teksti samas kohtvõrgus olevate seadmete vahel. Kontot ega internetiühendust pole vaja.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Kaasautorid';
  @override
  String get packagers => 'Pakendajad';
  @override
  String get translators => 'Tõlkijad';
  @override
  String get licenses => 'Avatud lähtekoodi litsentsid';
  @override
  String get diagnostics => 'Diagnostika';
  @override
  String get project => 'Kaze GitHubis';
  @override
  String get credits => 'Tänu LocalSendi tegijatele';
}

// Path: donationPage
class _Translations$donationPage$et extends Translations$donationPage$en {
  _Translations$donationPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Anneta';
  @override
  String get info =>
      'LocalSend on tasuta avatud lähtekoodiga rakendus, milles pole reklaame. Kui sulle rakendus meeldib, saad selle arendust annetusega toetada.';
  @override
  String donate({required Object amount}) => 'Anneta ${amount}';
  @override
  String get thanks => 'Suur tänu!';
  @override
  String get restore => 'Taasta ost';
}

// Path: diagnostics
class _Translations$diagnostics$et extends Translations$diagnostics$en {
  _Translations$diagnostics$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Silumisrežiim';
  @override
  String get portableMode => 'Kaasaskantav režiim';
  @override
  String get executable => 'Käivitatava faili asukoht';
  @override
  String get workingDirectory => 'Töökataloog';
  @override
  String get settingsPath => 'Seadete fail';
  @override
  String get arguments => 'Käivitusparameetrid';
  @override
  String get discovery => 'Seadmete otsing';
  @override
  String get httpLogs => 'HTTP-logid';
  @override
  String get copyLogs => 'Kopeeri kõik logid';
  @override
  String get clearLogs => 'Tühjenda logid';
  @override
  String get clearSettings => 'Kustuta seaded';
  @override
  String get clearWarning => 'Sinu eelistused, lemmikud, ajalugu ja seadme identiteet kustutatakse. Seejärel taaskäivita Kaze.';
  @override
  String get resetIdentity => 'Lähtesta seadme identiteet';
  @override
  String get resetWarning => 'Kaze loob sellele seadmele uue identiteedi. Teistes seadmetes tuleb see uuesti kinnitada.';
  @override
  String get fingerprint => 'Serdi sõrmejälg (SHA-256)';
  @override
  String get certificate => 'Sert';
  @override
  String get publicKey => 'Avalik võti';
}

// Path: changelogPage
class _Translations$changelogPage$et extends Translations$changelogPage$en {
  _Translations$changelogPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Muudatuste logi ei õnnestunud laadida.';
  @override
  String get translation => 'Tõlge';
  @override
  String get mobile => 'Mobiilseadmed';
  @override
  String get desktop => 'Arvutid';
  @override
  String get breaking => 'Ühildumatu muudatus';
  @override
  String get other => 'Muud muudatused';
  @override
  String get fixes => 'Veaparandused';
  @override
  String get performance => 'Jõudlus';
  @override
  String get security => 'Turvalisus';
  @override
  String get features => 'Uued võimalused';
  @override
  String get title => 'Muudatuste logi';
  @override
  String get preview => 'Kaze eelversioon';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Vali Windowsi failihalduris kaust järgmise saadetise vastuvõtmiseks.',
      'Jaga faile Androidi rakendusest või vali need Kazes ja saada korraga mitmesse seadmesse.',
      'Kaze säilitab algse muutmisaja, kui nii lähte- kui ka sihtkoht seda toetavad.',
    ],
    '0.1.0-beta.1': [
      'Lemmikseadmed on näha ka siis, kui need pole võrgus. Failid saadetakse ainult valitud seadmetele, mis on võrgus.',
      'IP-aadressi kaudu ühenduse loomisel vali tärn, et seadet kontrollida ja see lemmikutesse lisada.',
      'Puuduta telefonis või tahvelarvutis saaja kõrval olevat noolt, et vahetada seadet. Failid jäävad valituks.',
      'Kui Kaze ei saa mõnda jagatud faili avada, annab ta sellest teada. Ülejäänud failid on saatmiseks valmis.',
    ],
    '0.1.0-alpha.8': [
      'Puuduta telefonis ülaservas olevat seadmeikooni, et vaadata võrguandmeid või lülitada vastuvõtt sisse või välja.',
      'Ava mõlemas seadmes teise seadme andmed ja lülita sisse „Sünkrooni lõikelaud“. Saada tekst või toetatud failid valiku „Lõikelaud“ kaudu ja kleebi need teises seadmes. Ainult kopeerides ei saadeta midagi.',
      'Windowsi vastuvõtumenüüs saad vaadata järgmiseks edastuseks valitud kausta või valiku tühistada. Vaikekaust ei muutu.',
      'Ava edastus ajaloos, et näha, millised failid kohale jõudsid. Seda saad teha ka siis, kui edastus tühistati või saabus ainult osa failidest.',
      'Kui edastus ebaõnnestub, selgitab Kaze nüüd, mis juhtus ja mida saad edasi teha.',
      'Laadi alla eraldi käsureatööriist Kaze CLI Windowsi, macOS-i või Linuxi jaoks, et saata terminalist faile, kaustu ja teksti.',
    ],
    '0.1.0-alpha.7': [
      'Ühe veeruga tahvelarvutivaates saad faile ja meediat valida seadmeloendi kohal. Leitud seadmed ilmuvad valikute alla niipea, kui need on võrgus.',
      'Kahe veeruga vaates puuduta seadme valimiseks selle rida. Tärniga saad hallata lemmikuid ja teabenupuga vaadata seadme andmeid.',
      'Kui kahe veeruga tahvelarvutivaates pole veel ühtegi seadet valitud, puuduta nuppu „Saada“. Vali üks või mitu vastuvõtjat või sulge paneel, et mustand alles jätta.',
      'Tahvelarvuti pööramisel jäävad failid ja vastuvõtjad valituks ka siis, kui lemmikud on avatud.',
    ],
    '0.1.0-alpha.6': [
      'Ühe või mitme seadme valimiseks klõpsa arvutis nuppu „Saada“. Kui seadmed on juba valitud, algab edastus kohe. Kaze jätab valiku järgmiseks korraks meelde.',
      'Arvutis saad seadme valida selle real klõpsates. Tärni ja teabenupuga saad valikut muutmata hallata lemmikuid või vaadata seadme andmeid.',
      'Seadme andmetes, ajaloos ja seadetes on nüüd samad leheüleminekud. Need arvestavad süsteemi liikumise vähendamise seadega.',
      'Jälgi iga faili edastamist eraldi. Tulemuste sulgemisel jäävad saatmata failid valituks.',
      'Failide vaatamiseks ava ajaloos vastav edastus. Vanemad kirjed, millel puudub saadetise number, kuvatakse eraldi.',
      'Androidis saad vastuvõetud failid salvestada süsteemi kausta „Allalaadimised“. Galeriist jagatud fotode algne muutmisaeg säilib võimaluse korral.',
      'Jagatud lingilt saad alla laadida valitud failid või terve saadetise ZIP-failina.',
      'Väiksema uuenduse allalaadimiseks vali oma Androidi seadmele sobiv APK-fail.',
    ],
    '0.1.0-alpha.5': [
      'Otsi arvutis ja telefonis uut vöötoravaikooni.',
      'Proovi kastanpruune toone heledas või tumedas kujunduses. Süsteemi või oma värvide asemel vali „Seaded → Värv → Kaze“.',
      'Androidis näed vöötoravat ka kujundusega sobitatud ikoonidel, kiirseadetes ja edastuste märguannetes.',
      'macOS-is kaob eelmine tulemus Docki ikoonilt, kui sulged tulemuse või alustad uut edastust.',
    ],
    '0.1.0-alpha.4': [
      'Telefoni rõhtvaates näed faile ja läheduses olevaid seadmeid kõrvuti. Saatmisnupp on käeulatuses ka faililoendit kerides.',
      'Tahvelarvuti pööramisel või jaotatud vaate suuruse muutmisel säilib failide ja seadmete valik. Laias aknas kuvatakse kaks veergu.',
      'Androidist jagatud fotosid saad sirvida samal ajal, kui pisipildid taustal laaditakse.',
      'Jagamispaneeli sulgemisel ei vilksata enam ekraanil mõnda muud seadet ega tühja Kaze vaadet.',
      'Saabuvate failide ülevaatamisel jäävad pikad failinimed ühele reale.',
    ],
    '0.1.0-alpha.3': [
      'Jälgi edastuse edenemist ja ava sihtkaust seadme realt.',
      'Vaata saabuvaid faile, sõnumeid ja linke otse edastusvaates. Kui oled lõpetanud, näed jälle oma varasemat valikut.',
      'Teisest Androidi rakendusest jagamisel jääb algne rakendus Kaze paneeli taha nähtavale.',
      'Windowsi failihalduris leiad Kaze menüüst „Saada“.',
    ],
    '0.1.0-alpha.2': [
      'Muuda arvutis akna suurust, maksimeeri või taasta aken. Läheduses olevad seadmed ja valitud failid jäävad kõrvuti.',
      'Lülita seadetes sisse „Jäta akna suurus ja asukoht meelde“, et Kaze avaneks akna viimases tavasuuruses.',
    ],
    '0.1.0-alpha.1': [
      'Saada arvutist faile või vali kaust järgmise saadetise vastuvõtuks.',
      'Jaga sisu telefoni rakendusest, vaata valik üle ja vali üks või mitu seadet.',
      'Algne muutmisaeg säilib, kui nii lähte- kui ka sihtkoht seda toetavad.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$et extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Uuendused versioonis ${version}';
  @override
  late final _Translations$whatsNewPage$changes$et changes = _Translations$whatsNewPage$changes$et._(_root);
}

// Path: dialogs
class _Translations$dialogs$et extends Translations$dialogs$en {
  _Translations$dialogs$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$et addFile = _Translations$dialogs$addFile$et._(_root);
  @override
  late final _Translations$dialogs$openFile$et openFile = _Translations$dialogs$openFile$et._(_root);
  @override
  late final _Translations$dialogs$addressInput$et addressInput = _Translations$dialogs$addressInput$et._(_root);
  @override
  late final _Translations$dialogs$cancelSession$et cancelSession = _Translations$dialogs$cancelSession$et._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$et cannotOpenFile = _Translations$dialogs$cannotOpenFile$et._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$et encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$et._(_root);
  @override
  late final _Translations$dialogs$errorDialog$et errorDialog = _Translations$dialogs$errorDialog$et._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$et favoriteDialog = _Translations$dialogs$favoriteDialog$et._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$et favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$et._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$et favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$et._(_root);
  @override
  late final _Translations$dialogs$fileInfo$et fileInfo = _Translations$dialogs$fileInfo$et._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$et fileNameInput = _Translations$dialogs$fileNameInput$et._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$et historyClearDialog = _Translations$dialogs$historyClearDialog$et._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$et localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$et._(_root);
  @override
  late final _Translations$dialogs$messageInput$et messageInput = _Translations$dialogs$messageInput$et._(_root);
  @override
  late final _Translations$dialogs$noFiles$et noFiles = _Translations$dialogs$noFiles$et._(_root);
  @override
  late final _Translations$dialogs$noPermission$et noPermission = _Translations$dialogs$noPermission$et._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$et notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$et._(_root);
  @override
  late final _Translations$dialogs$qr$et qr = _Translations$dialogs$qr$et._(_root);
  @override
  late final _Translations$dialogs$quickActions$et quickActions = _Translations$dialogs$quickActions$et._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$et quickSaveNotice = _Translations$dialogs$quickSaveNotice$et._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$et quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$et._(_root);
  @override
  late final _Translations$dialogs$pin$et pin = _Translations$dialogs$pin$et._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$et sendModeHelp = _Translations$dialogs$sendModeHelp$et._(_root);
  @override
  late final _Translations$dialogs$zoom$et zoom = _Translations$dialogs$zoom$et._(_root);
}

// Path: sanitization
class _Translations$sanitization$et extends Translations$sanitization$en {
  _Translations$sanitization$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Failil peab olema nimi';
  @override
  String get invalid => 'Failinimes on valesid tähemärke';
}

// Path: tray
class _Translations$tray$et extends Translations$tray$en {
  _Translations$tray$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Sulge Kaze';
  @override
  String get closeWindows => 'Välju';
}

// Path: web
class _Translations$web$et extends Translations$web$en {
  _Translations$web$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Sisesta PIN-kood';
  @override
  String get invalidPin => 'Vale PIN-kood';
  @override
  String get tooManyAttempts => 'Liiga palju sisestuskatseid';
  @override
  String get rejected => 'Tagasi lükatud';
  @override
  String get files => 'Failid';
  @override
  String get fileName => 'Failinimi';
  @override
  String get size => 'Suurus';
}

// Path: assetPicker
class _Translations$assetPicker$et extends Translations$assetPicker$en {
  _Translations$assetPicker$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Kinnita';
  @override
  String get cancel => 'Loobu';
  @override
  String get edit => 'Muuda';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Laadimine ei õnnestunud';
  @override
  String get original => 'Algne';
  @override
  String get preview => 'Eelvaade';
  @override
  String get select => 'Vali';
  @override
  String get emptyList => 'Tühi loend';
  @override
  String get unSupportedAssetType => 'Failitüüp pole toetatud.';
  @override
  String get unableToAccessAll => 'Kõikidele seadme failidele pole juurdepääsu';
  @override
  String get viewingLimitedAssetsTip => 'Kuva ainult need failid ja albumid, millele rakendusel on juurdepääs.';
  @override
  String get changeAccessibleLimitedAssets => 'Puuduta, et muuta rakendusele kättesaadavaid faile';
  @override
  String get accessAllTip =>
      'Rakendusel on juurdepääs vaid osale failidest. Luba süsteemi seadetes rakendusele juurdepääs kõigile selle seadme meediafailidele.';
  @override
  String get goToSystemSettings => 'Ava süsteemi seaded';
  @override
  String get accessLimitedAssets => 'Jätka piiratud juurdepääsuga';
  @override
  String get accessiblePathName => 'Kättesaadavad failid';
  @override
  String get sTypeAudioLabel => 'Heli';
  @override
  String get sTypeImageLabel => 'Pilt';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Muu meedia';
  @override
  String get sActionPlayHint => 'esita';
  @override
  String get sActionPreviewHint => 'eelvaade';
  @override
  String get sActionSelectHint => 'vali';
  @override
  String get sActionSwitchPathLabel => 'vaheta kausta';
  @override
  String get sActionUseCameraHint => 'kasuta kaamerat';
  @override
  String get sNameDurationLabel => 'kestus';
  @override
  String get sUnitAssetCountLabel => 'kogus';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$et extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP-aadress:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Seadme nimi:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$et extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Küsi alati';
  @override
  String get favorites => 'Ainult lemmikud';
  @override
  String get on => 'Kõik seadmed';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$et extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Vali sisu';
  @override
  String get contentHint => 'Failid, kaustad, fotod või tekst';
  @override
  String get receiverOff => 'Vastuvõtt on väljas';
  @override
  String get stoppingReceiver => 'Vastuvõtu peatamine';
  @override
  String get receiverInUse => 'Saad seda muuta, kui edastused ja jagamine on lõppenud.';
  @override
  String get receiverChanged => 'Vastuvõtu olek muutus. Kontrolli seda ja proovi uuesti.';
  @override
  String get receiverStopFailed => 'Vastuvõtu peatumist ei õnnestunud kinnitada.';
  @override
  String selected({required Object n}) => 'Valitud: ${n}';
  @override
  String get clear => 'Tühjenda';
  @override
  String get cleared => 'Valik tühjendatud';
  @override
  String get undo => 'Võta tagasi';
  @override
  String get newDevice => 'Lisa seade';
  @override
  String get to => 'Saada';
  @override
  String several({required Object n}) => 'Saada ${n} seadmesse';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Sirvi faile';
  @override
  String get browseHint => 'Vali süsteemi failivalijas mitu faili';
  @override
  String get folder => 'Vali kaust';
  @override
  String get folderHint => 'Kaasa alamkaustades olevad failid';
  @override
  String get emptyFolder => 'Selles kaustas pole saatmiseks ühtegi faili.';
  @override
  String get receive => 'Kas võtta failid vastu?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$et extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Saatmiseks valmis';
  @override
  String get empty => 'Midagi pole veel valitud';
  @override
  String pasteHint({required Object shortcut}) => 'Failide, piltide või teksti kleepimiseks vajuta ${shortcut}';
  @override
  String get remove => 'Eemalda valikust';
  @override
  String get clear => 'Tühjenda valik';
  @override
  String get title => 'Valik';
  @override
  String files({required Object files}) => 'Valitud: ${files}';
  @override
  String size({required Object size}) => 'Suurus: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$et extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kaamera';
  @override
  String get albums => 'Albumid';
  @override
  String get images => 'Pildid';
  @override
  String get audio => 'Heli';
  @override
  String get videos => 'Videod';
  @override
  String get otherFiles => 'Muud failid';
  @override
  String get file => 'Fail';
  @override
  String get folder => 'Kaust';
  @override
  String get media => 'Meedia';
  @override
  String get text => 'Tekst';
  @override
  String get app => 'Rakendus';
  @override
  String get clipboard => 'Lõikelaud';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$et extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Üks vastuvõtja';
  @override
  String get multiple => 'Mitu vastuvõtjat';
  @override
  String get link => 'Jaga lingiga';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$et extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Üldine';
  @override
  String get brightness => 'Kujundus';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$et brightnessOptions = _Translations$settingsTab$general$brightnessOptions$et._(
    _root,
  );
  @override
  String get color => 'Värv';
  @override
  late final _Translations$settingsTab$general$colorOptions$et colorOptions = _Translations$settingsTab$general$colorOptions$et._(_root);
  @override
  String get language => 'Keel';
  @override
  late final _Translations$settingsTab$general$languageOptions$et languageOptions = _Translations$settingsTab$general$languageOptions$et._(_root);
  @override
  String get saveWindowPlacement => 'Salvesta väljumisel akna asukoht';
  @override
  String get saveWindowPlacementWindows => 'Jäta akna suurus ja asukoht meelde';
  @override
  String get alwaysOnTop => 'Alati teiste akende peal';
  @override
  String get alwaysOnTopUnavailable => 'Waylandis pole toetatud';
  @override
  String get minimizeToTray => 'Minimeeri sulgemisel süsteemisalve või menüüribale';
  @override
  String get launchAtStartup => 'Käivita sisselogimisel automaatselt';
  @override
  String get launchMinimized => 'Peida aken automaatkäivitusel';
  @override
  String get showInContextMenu => 'Näita Kazet Windowsi failihalduri menüüdes';
  @override
  String get contextMenuHint =>
      'Paremklõpsa failidel ja vali „Saada → Kaze“. Failide vastuvõtmiseks soovitud kausta paremklõpsa selle kausta tühjal alal.';
  @override
  String get softwareRendering => 'Tarkvaraline renderdamine';
  @override
  String get softwareRenderingDescription => 'Kasuta, kui aken jääb tühjaks, vilgub või sulgub käivitamisel. Jõustub pärast uuesti käivitamist.';
  @override
  String get animations => 'Animatsioonid';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$et extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vastuvõtmine';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Lõpeta edastus automaatselt';
  @override
  String get destination => 'Salvesta kausta';
  @override
  String get downloads => 'Allalaadimised';
  @override
  String get saveToGallery => 'Lisa meedia galeriisse';
  @override
  String get saveToHistory => 'Salvesta ajalukku';
  @override
  String get verifyChecksums => 'Kontrolli failide vastuvõtmisel kontrollsummasid';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$et extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Saatmine';
  @override
  String get shareViaLinkAutoAccept => 'Nõustu lingiga jagamisel päringutega automaatselt';
  @override
  String get createChecksums => 'Loo failide saatmisel kontrollsummad';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$et extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Võrk';
  @override
  String get needRestart => 'Muudatuste rakendamiseks käivita vastuvõtt uuesti';
  @override
  String get server => 'Failide vastuvõtt';
  @override
  String get alias => 'Seadme nimi';
  @override
  String get deviceType => 'Seadme tüüp';
  @override
  late final _Translations$settingsTab$network$deviceTypes$et deviceTypes = _Translations$settingsTab$network$deviceTypes$et._(_root);
  @override
  String get deviceModel => 'Seadme mudel';
  @override
  String get port => 'Port';
  @override
  String get network => 'Võrk';
  @override
  late final _Translations$settingsTab$network$networkOptions$et networkOptions = _Translations$settingsTab$network$networkOptions$et._(_root);
  @override
  String get discoveryTimeout => 'Seadmeotsingu ajalimiit (ms)';
  @override
  String get invalidTimeout => 'Sisesta millisekundite arv positiivse täisarvuna.';
  @override
  String get useSystemName => 'Kasuta süsteemset nime';
  @override
  String get generateRandomAlias => 'Loo seadme nimi';
  @override
  String portWarning({required Object defaultPort}) =>
      'Kui kasutad teist porti, ei pruugi teised seadmed seda seadet leida. Vaikeport: ${defaultPort}';
  @override
  String get encryption => 'Krüptimine';
  @override
  String get multicastGroup => 'Multiedastuse aadress';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Kui kasutad teist multiedastuse aadressi, ei pruugi teised seadmed seda seadet leida. Vaikeaadress: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$et extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Muu';
  @override
  String get support => 'Toeta LocalSendi';
  @override
  String get donate => 'Anneta';
  @override
  String get privacyPolicy => 'Andmekaitsepõhimõtted';
  @override
  String get termsOfUse => 'Kasutustingimused';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$et extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Toiming jäi pooleli. Kontrolli oma õigusi või vaata tulemüüri seaded käsitsi üle.';
  @override
  String confirm({required Object port}) =>
      'Need reeglid lubavad sissetulevaid TCP- ja UDP-ühendusi pordis ${port} kõigis võrguprofiilides. Windows küsib administraatoriõigusi.';
  @override
  String get preview => 'Vaata tulemüüri käske';
  @override
  String get symptom => 'Saatmine toimib, vastuvõtt ei toimi';
  @override
  String solution({required Object port}) => 'Kontrolli, kas tulemüür lubab Kazel võtta vastu TCP- ja UDP-ühendusi pordis ${port}.';
  @override
  String get openFirewall => 'Ava tulemüüri seaded';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$et extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Seadet ei leitud';
  @override
  String get solution =>
      'Ühenda mõlemad seadmed sama kohtvõrguga. Võrdle porti, multiedastuse aadressi ja krüptimisseadeid. Seadmete loendis saad ühenduse luua ka IP-aadressi abil.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$et extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Kumbki seade ei saa ühendust';
  @override
  String get solution =>
      'Veendu, et vastuvõtt oleks mõlemas seadmes sisse lülitatud. Mõni külalisvõrk eraldab seadmed üksteisest. Proovi võrku, kus seadmed saavad omavahel suhelda.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$et extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Ava fail';
  @override
  String get showInFolder => 'Näita kaustas';
  @override
  String get info => 'Teave';
  @override
  String get deleteFromHistory => 'Eemalda ajaloost';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$et extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nimi';
  @override
  String get version => 'Versioon';
  @override
  String protocol({required Object version}) => 'Protokoll v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$et extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ühenduse andmed';
  @override
  String get copy => 'Kopeeri aadress ja port';
  @override
  String get encrypted => 'Krüptitud ühendus';
  @override
  String get unencrypted => 'Krüptimata ühendus';
  @override
  String get mixed => 'Osa aadresse on krüptimata';
  @override
  String get unavailable => 'Kohalikku aadressi pole saadaval';
  @override
  String get you => 'Sina';
  @override
  String get outgoing => 'Sellest seadmest';
  @override
  String get incoming => 'Teisest seadmest';
  @override
  String get unreachable => 'Ühegi aadressiga ei õnnestunud ühendust luua';
  @override
  String get works => 'Toimib';
  @override
  String get notTested => 'Testimata';
  @override
  String get failed => 'Ebaõnnestus';
  @override
  String get notSeen => 'Pole vastu võetud';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$et extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ühenduste ajalugu';
  @override
  String get empty => 'Ühendusi pole veel salvestatud.';
  @override
  String get refresh => 'Värskenda ajalugu';
  @override
  String get copy => 'Kopeeri ühenduste ajalugu';
  @override
  String outbound({required Object protocol, required Object host}) => 'Ühendus loodud: ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Ühendus ebaõnnestus: ${protocol} (${host}) – ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Sissetulev ühendus: ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Saabus multiedastuse teade (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$et extends Translations$progressPage$total$en {
  _Translations$progressPage$total$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$et title = _Translations$progressPage$total$title$et._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Faile: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Andmemaht: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Kiirus: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$et extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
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
class _Translations$whatsNewPage$changes$et extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$et v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$et._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$et extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lisa valikusse';
  @override
  String get content => 'Mida soovid lisada?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$et extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ava fail';
  @override
  String get content => 'Kas avada vastuvõetud fail?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$et extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ühenda seadmega';
  @override
  String get hashtag => 'Teemaviide';
  @override
  String get ip => 'IP-aadress';
  @override
  String get recentlyUsed => 'Hiljuti kasutatud: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$et extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kas katkestada edastus?';
  @override
  String get content => 'Pooleli jäänud failid tuleb uuesti saata.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$et extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faili avamine ei õnnestu';
  @override
  String content({required Object file}) => 'Kontrolli, kas fail „${file}“ on teisaldatud, ümber nimetatud või kustutatud.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$et extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Krüptimine pole kasutusel';
  @override
  String get content => 'Kui krüptimine on välja lülitatud, edastatakse andmed krüptimata HTTP-ühenduse kaudu.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$et extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$et extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lemmikud';
  @override
  String get noFavorites => 'Ühtegi lemmikseadet veel pole.';
  @override
  String get addFavorite => 'Lisa';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$et extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Eemalda lemmikutest';
  @override
  String content({required Object name}) => 'Kas eemaldada „${name}“ lemmikutest?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$et extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'See seade on juba lemmikute hulgas. Andmete uuendamiseks vali „Salvesta“.';
  @override
  String get titleAdd => 'Lisa lemmikutesse';
  @override
  String get titleEdit => 'Muuda lemmikut';
  @override
  String get name => 'Seadme nimi';
  @override
  String get auto => '(automaatne)';
  @override
  String get ip => 'IP-aadress';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Sisesta täisarv vahemikus 1 kuni 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$et extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faili teave';
  @override
  String get fileName => 'Failinimi:';
  @override
  String get path => 'Asukoht:';
  @override
  String get size => 'Suurus:';
  @override
  String get sender => 'Saatja:';
  @override
  String get time => 'Kellaaeg:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$et extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nimeta fail ümber';
  @override
  String original({required Object original}) => 'Algne: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$et extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tühjenda ajalugu';
  @override
  String get content => 'Kas kustutada kogu ajalugu?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$et extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Seadeid ei õnnestunud avada. Kontrolli Kaze õigusi käsitsi.';
  @override
  String get title => 'Luba juurdepääs kohtvõrgule';
  @override
  String get description => 'Läheduses olevate seadmete leidmiseks ja failide edastamiseks luba Kazel süsteemi seadetes kohtvõrku kasutada.';
  @override
  String get gotoSettings => 'Ava seaded';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$et extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kirjuta sõnum';
  @override
  String get multiline => 'Mitmerealine';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$et extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ühtegi faili pole valitud';
  @override
  String get content => 'Palun vali vähemalt üks fail.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$et extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Õigused puuduvad';
  @override
  String get content => 'Juurdepääs on keelatud. Kontrolli Kaze õigusi seadetes.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$et extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pole saadaval';
  @override
  String get content => 'See funktsioon on saadaval ainult järgmistel platvormidel:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$et extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-kood';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$et extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nimeta mitu faili ümber';
  @override
  String get counter => 'Numbrid';
  @override
  String get prefix => 'Nime eesliide';
  @override
  String get padZero => 'Lisa algusnullid';
  @override
  String get sortBeforeCount => 'Sordi esmalt nime järgi';
  @override
  String get random => 'Juhuslikult';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$et extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Igaüks selles võrgus saab sulle faile saata ilma sinult eelnevalt luba küsimata.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$et extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze võtab lemmikute hulka lisatud seadmetelt failid automaatselt vastu.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$et extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Igaüks, kes avab allalaadimislingi, vajab seda PIN-koodi.';
  @override
  String get receiveHint => 'Sellesse seadmesse failide saatmiseks on vaja seda PIN-koodi.';
  @override
  String get field => 'PIN-kood';
  @override
  String get retry => 'Vale PIN-kood. Proovi uuesti.';
  @override
  String get setTitle => 'Määra PIN-kood';
  @override
  String get title => 'Sisesta PIN-kood';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$et extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Saatmisviisid';
  @override
  String get single => 'Saada ühte seadmesse ja tühjenda valik pärast edastust.';
  @override
  String get multiple => 'Säilita valik, et saaksid selle saata ka teistele seadmetele.';
  @override
  String get link => 'Jaga linki, et teised samas võrgus saaksid valitud failid brauseris alla laadida.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$et extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Suurenda linki';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$et extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Süsteemi kujundus';
  @override
  String get dark => 'Tume';
  @override
  String get light => 'Hele';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$et extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Süsteemi värvid';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Kohandatud';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$et extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Süsteemi keel';
  @override
  String get search => 'Otsi keeli';
  @override
  String get noResults => 'Sobivaid keeli ei leitud';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$et extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobiilseade';
  @override
  String get desktop => 'Arvuti';
  @override
  String get web => 'Brauser';
  @override
  String get headless => 'Käsurida';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$et extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Kõik';
  @override
  String get filtered => 'Filtreeritud';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$et extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Üldine edenemine (${time})';
  @override
  String get finishedError => 'Lõppes veaga';
  @override
  String get canceledSender => 'Saatja tühistas';
  @override
  String get canceledReceiver => 'Vastuvõtja tühistas';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$et extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$et._(TranslationsEt root) : this._root = root, super.internal(root);

  final TranslationsEt _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Krüptimine ei aeglusta enam edastusi. Kui olid selle välja lülitanud, on see nüüd selles seadmes uuesti sisse lülitatud.',
    'Lemmikute päringud võetakse nüüd automaatselt vastu. Vaikimisi on see valik sisse lülitatud ja selle saab seadetes välja lülitada.',
    'Androidis jätkuvad edastused ka siis, kui rakendus töötab taustal või ekraan on välja lülitatud. iOS-is peab rakendus endiselt olema esiplaanil.',
  ];
}
