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
class TranslationsSk extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsSk({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.sk,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <sk>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsSk _root = this; // ignore: unused_field

  @override
  TranslationsSk $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSk(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$sk safety = _Translations$safety$sk._(_root);
  @override
  late final _Translations$failures$sk failures = _Translations$failures$sk._(_root);
  @override
  late final _Translations$general$sk general = _Translations$general$sk._(_root);
  @override
  late final _Translations$receiveTab$sk receiveTab = _Translations$receiveTab$sk._(_root);
  @override
  late final _Translations$favoriteDevices$sk favoriteDevices = _Translations$favoriteDevices$sk._(_root);
  @override
  late final _Translations$sendTab$sk sendTab = _Translations$sendTab$sk._(_root);
  @override
  late final _Translations$settingsTab$sk settingsTab = _Translations$settingsTab$sk._(_root);
  @override
  late final _Translations$troubleshootPage$sk troubleshootPage = _Translations$troubleshootPage$sk._(_root);
  @override
  late final _Translations$networkInterfacesPage$sk networkInterfacesPage = _Translations$networkInterfacesPage$sk._(_root);
  @override
  late final _Translations$receiveHistoryPage$sk receiveHistoryPage = _Translations$receiveHistoryPage$sk._(_root);
  @override
  late final _Translations$apkPickerPage$sk apkPickerPage = _Translations$apkPickerPage$sk._(_root);
  @override
  late final _Translations$deviceDetailsPage$sk deviceDetailsPage = _Translations$deviceDetailsPage$sk._(_root);
  @override
  late final _Translations$verifyPage$sk verifyPage = _Translations$verifyPage$sk._(_root);
  @override
  late final _Translations$receivePage$sk receivePage = _Translations$receivePage$sk._(_root);
  @override
  late final _Translations$receiveOptionsPage$sk receiveOptionsPage = _Translations$receiveOptionsPage$sk._(_root);
  @override
  late final _Translations$sendPage$sk sendPage = _Translations$sendPage$sk._(_root);
  @override
  late final _Translations$progressPage$sk progressPage = _Translations$progressPage$sk._(_root);
  @override
  late final _Translations$webSharePage$sk webSharePage = _Translations$webSharePage$sk._(_root);
  @override
  late final _Translations$webReceivePage$sk webReceivePage = _Translations$webReceivePage$sk._(_root);
  @override
  late final _Translations$aboutPage$sk aboutPage = _Translations$aboutPage$sk._(_root);
  @override
  late final _Translations$donationPage$sk donationPage = _Translations$donationPage$sk._(_root);
  @override
  late final _Translations$diagnostics$sk diagnostics = _Translations$diagnostics$sk._(_root);
  @override
  late final _Translations$changelogPage$sk changelogPage = _Translations$changelogPage$sk._(_root);
  @override
  late final _Translations$whatsNewPage$sk whatsNewPage = _Translations$whatsNewPage$sk._(_root);
  @override
  late final _Translations$aliasGenerator$sk aliasGenerator = _Translations$aliasGenerator$sk._(_root);
  @override
  late final _Translations$dialogs$sk dialogs = _Translations$dialogs$sk._(_root);
  @override
  late final _Translations$sanitization$sk sanitization = _Translations$sanitization$sk._(_root);
  @override
  late final _Translations$tray$sk tray = _Translations$tray$sk._(_root);
  @override
  late final _Translations$web$sk web = _Translations$web$sk._(_root);
  @override
  late final _Translations$assetPicker$sk assetPicker = _Translations$assetPicker$sk._(_root);
}

// Path: safety
class _Translations$safety$sk extends Translations$safety$en {
  _Translations$safety$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Neoverené zariadenie';
  @override
  String get review => 'Pred prijatím overte zdroj';
  @override
  String get manual => 'Otvoriť v správcovi súborov';
  @override
  String get manualHint => 'Kaze súbor uložil, ale nespustí ho. Pred otvorením skontrolujte názov a zdroj súboru.';
}

// Path: failures
class _Translations$failures$sk extends Translations$failures$en {
  _Translations$failures$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Históriu sa nepodarilo aktualizovať. Skúste to znova.';
  @override
  String get deviceName => 'Názov zariadenia sa nepodarilo zistiť. Zadajte ho alebo vygenerujte nový.';
  @override
  String get setting => 'Nastavenie sa nepodarilo uložiť. Skúste to znova.';
  @override
  String get pinLimit => 'Požiadajte príjemcu, aby skontroloval PIN a reštartoval príjem. Potom skúste odoslať znova.';
  @override
  String get clipboardRead => 'Obsah schránky sa nedá prečítať. Skopírujte položku znova a zopakujte akciu.';
  @override
  String get clipboardWrite => 'Schránku sa nepodarilo aktualizovať';
  @override
  String get clipboardWriteHint => 'Obsah je v Kaze. Skopírujte ho priamo z prenosu.';
  @override
  String get clipboardRevoked => 'Synchronizácia schránky s týmto zariadením je vypnutá. Na bežné odoslanie spustite nový prenos.';
  @override
  String get clipboardMissing => 'Skopírovaný súbor už nie je dostupný. Skopírujte ho znova.';
  @override
  String get unreachable => 'K prijímajúcemu zariadeniu sa nedá pripojiť';
  @override
  String get unreachableHint => 'Pripojte obe zariadenia k rovnakej sieti. Na druhom zariadení otvorte Kaze a zapnite príjem.';
  @override
  String get address => 'K zariadeniu sa nedá pripojiť';
  @override
  String get addressHint => 'Skontrolujte adresu a port a overte, či je na druhom zariadení zapnutý príjem.';
  @override
  String get localAddress => 'Táto adresa patrí tomuto zariadeniu';
  @override
  String get localAddressHint => 'Zadajte adresu zariadenia, ku ktorému sa chcete pripojiť.';
  @override
  String get identity => 'Identitu zariadenia sa nepodarilo overiť';
  @override
  String get identityHint => 'Porovnajte údaje o zariadení s druhou stranou a potom zariadenie vyberte znova.';
  @override
  String get timeout => 'Časový limit pripojenia vypršal';
  @override
  String get timeoutHint => 'Skontrolujte pripojenie oboch zariadení a skúste to znova.';
  @override
  String get interrupted => 'Prenos bol prerušený';
  @override
  String get interruptedHint => 'Skontrolujte, ktoré súbory prišli. Po obnovení pripojenia môže odosielateľ chýbajúce súbory poslať znova.';
  @override
  String get busy => 'Predchádzajúci prenos sa ešte ukončuje';
  @override
  String get busyHint => 'Skúste to o chvíľu znova.';
  @override
  String get expired => 'Platnosť žiadosti vypršala';
  @override
  String get expiredHint => 'Požiadajte odosielateľa, aby súbory poslal znova.';
  @override
  String get checksum => 'Overenie súboru zlyhalo';
  @override
  String get checksumHint => 'Prijaté údaje sa líšia od pôvodného súboru. Skúste prenos zopakovať.';
  @override
  String get storage => 'Nedostatok miesta v úložisku';
  @override
  String get storageHint => 'Uvoľnite miesto alebo vyberte iný priečinok. Potom požiadajte odosielateľa, aby znova poslal chýbajúce súbory.';
  @override
  String get save => 'Súbor sa nepodarilo uložiť';
  @override
  String get saveHint => 'Skontrolujte cieľový priečinok a oprávnenia na zápis. Potom požiadajte odosielateľa, aby to skúsil znova.';
  @override
  String get unreadable => 'Súbor sa nedá prečítať';
  @override
  String get unreadableHint => 'Overte, či je súbor stále na pôvodnom mieste, a vyberte ho znova.';
  @override
  String get send => 'Odosielanie sa nepodarilo dokončiť';
  @override
  String get sendHint => 'Skontrolujte vybrané súbory a prijímajúce zariadenie a skúste to znova.';
  @override
  String get receive => 'Príjem sa nepodarilo dokončiť';
  @override
  String get receiveHint => 'Skontrolujte cieľový priečinok a pripojenie k sieti. Potom požiadajte odosielateľa, aby to skúsil znova.';
  @override
  String get notSent => 'Neodoslané';
  @override
  String get notReceived => 'Neprijaté';
  @override
  String get unconfirmed => 'Doručenie sa nepodarilo potvrdiť';
  @override
  String get unconfirmedHint => 'Pred opätovným odoslaním overte, či súbory už nie sú na druhom zariadení.';
  @override
  String get startup => 'Kaze sa nepodarilo spustiť';
  @override
  String get startupHint => 'Zatvorte Kaze a znova ho otvorte.';
  @override
  String get receiver => 'Príjem sa nepodarilo spustiť. Skontrolujte nastavenia siete a portu a skúste to znova.';
  @override
  String get folder => 'Priečinok sa nedá otvoriť. Overte, či je stále na pôvodnom mieste.';
  @override
  String get gallery => 'Fotografie sa nedajú otvoriť. Uložené položky nájdete v galérii.';
  @override
  String get destination => 'Do tohto priečinka sa nedá ukladať. Vyberte iný.';
  @override
  String get copy => 'Kopírovanie do schránky zlyhalo. Skúste to znova.';
  @override
  String get openLink => 'Odkaz sa nedá otvoriť. Skontrolujte adresu alebo ju skopírujte do prehliadača.';
  @override
  String get logs => 'Históriu pripojení sa nepodarilo načítať';
  @override
  String get refreshLogs => 'Aktualizácia zlyhala. Zobrazujú sa predchádzajúce záznamy.';
  @override
  String get shareLink => 'Skontrolujte sieť a overte, či je zapnutý príjem. Potom to skúste znova.';
  @override
  String get share => 'Položky sa nepodarilo zdieľať. Znova vyberte súbory alebo zariadenie.';
  @override
  String get favorite => 'Obľúbené zariadenia sa nepodarilo aktualizovať. Skúste to znova.';
  @override
  String get nickname => 'Prezývku sa nepodarilo uložiť. Skúste to znova.';
  @override
  String get summary => 'Prenos nie je dokončený';
}

// Path: general
class _Translations$general$sk extends Translations$general$en {
  _Translations$general$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Prijať';
  @override
  String get accepted => 'Prijaté';
  @override
  String get add => 'Pridať';
  @override
  String get advanced => 'Pokročilé';
  @override
  String get cancel => 'Zrušiť';
  @override
  String get close => 'Zavrieť';
  @override
  String get confirm => 'Potvrdiť';
  @override
  String get continueStr => 'Pokračovať';
  @override
  String get copy => 'Kopírovať';
  @override
  String get copiedToClipboard => 'Skopírované do schránky';
  @override
  String get decline => 'Odmietnuť';
  @override
  String get done => 'Hotovo';
  @override
  String get delete => 'Odstrániť';
  @override
  String get edit => 'Upraviť';
  @override
  String get error => 'Chyba';
  @override
  String get example => 'Príklad';
  @override
  String get files => 'Súbory';
  @override
  String get finished => 'Dokončené';
  @override
  String get hide => 'Skryť';
  @override
  String get off => 'Vypnuté';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Zapnuté';
  @override
  String get online => 'Online';
  @override
  String get open => 'Otvoriť';
  @override
  String get queue => 'Čaká v rade';
  @override
  String get quickSave => 'Automatické ukladanie';
  @override
  String get quickSaveFromFavorites => 'Automaticky ukladať z obľúbených zariadení';
  @override
  String get renamed => 'Premenované';
  @override
  String get reset => 'Vrátiť zmeny';
  @override
  String get restart => 'Reštartovať';
  @override
  String get settings => 'Nastavenia';
  @override
  String get skipped => 'Preskočené';
  @override
  String get start => 'Spustiť';
  @override
  String get stop => 'Zastaviť';
  @override
  String get save => 'Uložiť';
  @override
  String get unchanged => 'Nezmenené';
  @override
  String get unknown => 'Neznáme';
  @override
  String get noItemInClipboard => 'Schránka je prázdna.';
}

// Path: receiveTab
class _Translations$receiveTab$sk extends Translations$receiveTab$en {
  _Translations$receiveTab$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prijať';
  @override
  late final _Translations$receiveTab$infoBox$sk infoBox = _Translations$receiveTab$infoBox$sk._(_root);
  @override
  late final _Translations$receiveTab$quickSave$sk quickSave = _Translations$receiveTab$quickSave$sk._(_root);
  @override
  String get link => 'Prijať cez odkaz';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$sk extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Obľúbené';
  @override
  String get other => 'Ďalšie zariadenia';
  @override
  String get missing => 'Nenašlo sa';
  @override
  String offlineGroup({required Object n}) => 'Nedostupné obľúbené zariadenia (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Pripojenie k zariadeniam zlyhalo (${n})';
  @override
  String get reconnect => 'Znova pripojiť';
  @override
  String get refresh => 'Znova vyhľadať nedostupné obľúbené zariadenia';
  @override
  String get remembered => 'Po opätovnom pripojení sa zariadenie znova vyberie';
  @override
  String get connect => 'Pripojiť';
  @override
  String get save => 'Pridať aj k obľúbeným';
  @override
  String get update => 'Aktualizovať a vybrať';
  @override
  String get removeFavorite => 'Odstrániť z obľúbených';
  @override
  String get ipRequired => 'Zadajte IP adresu.';
  @override
  String get sticky => 'Pri opätovnom pripojení Kaze overí, či ide o to isté zariadenie, aj keď zmeníte adresu.';
  @override
  String get fullAddress => 'Zadať celú IP adresu';
  @override
  String get shortAddress => 'Použiť iba posledný oktet';
  @override
  String get editAddress => 'Upraviť adresu';
  @override
  String get saveAndSelect => 'Uložiť a vybrať';
  @override
  String get check => 'Skontrolovať zariadenie';
  @override
  String get checkHint => 'Pred pridaním zariadenia k obľúbeným skontrolujte jeho názov a adresu.';
  @override
  String get updateHint => 'Zariadenie už je medzi obľúbenými. Pri zmene adresy sa prezývka zachová.';
}

// Path: sendTab
class _Translations$sendTab$sk extends Translations$sendTab$en {
  _Translations$sendTab$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Na pridanie týchto položiek nie je dosť miesta. Uvoľnite miesto v tomto zariadení a skúste to znova.';
  @override
  String get readFailed => 'Vybrané položky sa nedajú prečítať. Overte, či sú stále dostupné, a vyberte ich znova.';
  @override
  String get mediaFailed => 'Knižnica fotografií sa nedá otvoriť. Skúste to znova alebo vyberte súbor.';
  @override
  late final _Translations$sendTab$mobile$sk mobile = _Translations$sendTab$mobile$sk._(_root);
  @override
  String get ready => 'Pripravené na príjem';
  @override
  String get startingReceiver => 'Spúšťa sa príjem';
  @override
  String get replaceContent => 'Nahradiť výber';
  @override
  String get dropToReplace => 'Pustením nahradíte aktuálny výber';
  @override
  String get noDevices => 'V okolí nie sú žiadne zariadenia';
  @override
  String get chooseDevice => 'Vybrať zariadenie';
  @override
  String get connectByIp => 'Pripojiť cez IP';
  @override
  String get preparingShare => 'Pripravujú sa zdieľané položky';
  @override
  String get connecting => 'Pripája sa k zariadeniu';
  @override
  String get scanning => 'Hľadajú sa zariadenia v okolí…';
  @override
  String get discoveryHint => 'Otvorte Kaze na oboch zariadeniach a pripojte ich k rovnakej sieti.';
  @override
  String sendTo({required Object device}) => 'Odoslať na ${device}';
  @override
  String get ipSuffix => 'Posledný oktet';
  @override
  String get dropHere => 'Sem presuňte súbory alebo priečinky';
  @override
  String get selectFiles => 'Vybrať súbory';
  @override
  String get receiveHere => 'Prijať ďalšiu dávku sem';
  @override
  String get currentBatch => 'Naposledy prijaté';
  @override
  String get nextBatch => 'Ďalšia dávka sa uloží do';
  @override
  String get restoreFolder => 'Použiť predvolený priečinok';
  @override
  String get invalidFolder => 'Na ďalší prenos vyberte jeden existujúci priečinok.';
  @override
  String get shareFailed => 'Niektoré zdieľané súbory sa nedajú otvoriť. Vyberte ich znova v Kaze.';
  @override
  String get pickerFailed => 'Systémový výber súborov sa nedá otvoriť. Skúste súbory zdieľať do Kaze zo správcu súborov.';
  @override
  String get unreadableSelection => 'Niektoré vybrané súbory sa nedajú prečítať. Vyberte ich znova.';
  @override
  String get cameraFailed => 'Fotku sa nepodarilo nasnímať. Skúste to znova alebo vyberte fotku z albumu.';
  @override
  String get transfers => 'Prenosy';
  @override
  String get chooseContent => 'Vyberte, čo chcete odoslať';
  @override
  String get transfer => 'Prenos';
  @override
  String get attribution => 'Kaze vychádza z projektu LocalSend a nezávisle ho spravuje Cedarflake.';
  @override
  String get title => 'Odoslať';
  @override
  late final _Translations$sendTab$selection$sk selection = _Translations$sendTab$selection$sk._(_root);
  @override
  late final _Translations$sendTab$picker$sk picker = _Translations$sendTab$picker$sk._(_root);
  @override
  String get shareIntentInfo => 'Na jednoduchší výber súborov môžete použiť aj funkciu "Zdieľať" vášho mobilného zariadenia.';
  @override
  String get nearbyDevices => 'Zariadenia v okolí';
  @override
  String get thisDevice => 'Toto zariadenie';
  @override
  String get scan => 'Vyhľadať zariadenia';
  @override
  String get manualSending => 'Manuálne odoslanie';
  @override
  String get sendMode => 'Režim odosielania';
  @override
  late final _Translations$sendTab$sendModes$sk sendModes = _Translations$sendTab$sendModes$sk._(_root);
  @override
  String get sendModeHelp => 'Vysvetlenie';
  @override
  String get help => 'Skontrolujte, či sú obe zariadenia v rovnakej sieti.';
  @override
  String get placeItems => 'Umiestnite položky na zdieľanie.';
}

// Path: settingsTab
class _Translations$settingsTab$sk extends Translations$settingsTab$en {
  _Translations$settingsTab$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nastavenia';
  @override
  late final _Translations$settingsTab$general$sk general = _Translations$settingsTab$general$sk._(_root);
  @override
  late final _Translations$settingsTab$receive$sk receive = _Translations$settingsTab$receive$sk._(_root);
  @override
  late final _Translations$settingsTab$send$sk send = _Translations$settingsTab$send$sk._(_root);
  @override
  late final _Translations$settingsTab$network$sk network = _Translations$settingsTab$network$sk._(_root);
  @override
  late final _Translations$settingsTab$other$sk other = _Translations$settingsTab$other$sk._(_root);
  @override
  String get advancedSettings => 'Pokročilé nastavenia';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$sk extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Riešenie problémov';
  @override
  String get subTitle => 'Porovnajte tieto nastavenia na oboch zariadeniach.';
  @override
  String get solution => 'Riešenie:';
  @override
  String get fixButton => 'Povoliť prichádzajúce pripojenia';
  @override
  late final _Translations$troubleshootPage$firewall$sk firewall = _Translations$troubleshootPage$firewall$sk._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$sk noDiscovery = _Translations$troubleshootPage$noDiscovery$sk._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$sk noConnection = _Translations$troubleshootPage$noConnection$sk._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$sk extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sieťové rozhrania';
  @override
  String get info => 'Kaze predvolene používa všetky dostupné siete. Vyberte siete, ktoré chcete vylúčiť, a reštartujte príjem.';
  @override
  String get preview => 'Náhľad';
  @override
  String get whitelist => 'Zoznam povolených';
  @override
  String get blacklist => 'Zoznam zakázaných';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$sk extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Čiastočne dokončené';
  @override
  String get timedOut => 'Vypršal časový limit';
  @override
  String get declined => 'Odmietnuté';
  @override
  String get withdrawn => 'Odvolané';
  @override
  String get canceled => 'Zrušené';
  @override
  String get failed => 'Zlyhalo';
  @override
  String get clipboardFile => 'Súbor zo schránky';
  @override
  String get clipboardExpired => 'Platnosť súboru zo schránky vypršala';
  @override
  String get earlier => 'Staršie záznamy';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
    n,
    one: '${n} položka',
    few: '${n} položky',
    many: '${n} položky',
    other: '${n} položiek',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
    n,
    one: '${n} prenos',
    few: '${n} prenosy',
    many: '${n} prenosu',
    other: '${n} prenosov',
  );
  @override
  String get title => 'História';
  @override
  String get openFolder => 'Otvoriť priečinok';
  @override
  String get deleteHistory => 'Vymazať históriu';
  @override
  String get empty => 'Zatiaľ žiadne prenosy';
  @override
  String get hint => 'Tu sa zobrazia odoslané a prijaté súbory a správy.';
  @override
  String get disabledHint => 'Ak chcete zaznamenávať nové prenosy, v nastaveniach zapnite možnosť „Ukladať do histórie“.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$sk entryActions = _Translations$receiveHistoryPage$entryActions$sk._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$sk extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikácie (APK)';
  @override
  String get excludeSystemApps => 'Vylúčiť systémové aplikácie';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Vylúčiť aplikácie, ktoré sa nedajú spustiť';
  @override
  String get filters => 'Filtrovať aplikácie';
  @override
  String get noResults => 'Žiadne zodpovedajúce aplikácie';
  @override
  String get loadFailed => 'Aplikácie sa nepodarilo načítať';
  @override
  String apps({required Object n}) => 'Aplikácie: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$sk extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synchronizovať schránku';
  @override
  String get clipboardSyncHint =>
      'Ak synchronizáciu povolíte na oboch zariadeniach, odoslaním cez možnosť „Schránka“ nahradíte obsah schránky na druhom zariadení. Kaze uchováva súbory 24 hodín.';
  @override
  String get clipboardNotSaved => 'Nastavenie sa nepodarilo uložiť. Synchronizácia je vypnutá.';
  @override
  String get clipboardRevokePending => 'Synchronizácia je dočasne vypnutá. Pred reštartovaním Kaze skúste nastavenie uložiť znova.';
  @override
  String get clipboardUnavailable => 'Vyžaduje sa overené šifrované pripojenie.';
  @override
  String get title => 'Podrobnosti o zariadení';
  @override
  String get nickname => 'Prezývka';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Viditeľná len na tomto zariadení. Ak chcete pôvodný názov, nechajte pole prázdne.';
  @override
  String get favorite => 'Obľúbené';
  @override
  String get verify => 'Overiť identitu zariadenia';
  @override
  String get verifyHint => 'Overte, či sa ikony alebo odtlačky na oboch zariadeniach zhodujú.';
  @override
  late final _Translations$deviceDetailsPage$info$sk info = _Translations$deviceDetailsPage$info$sk._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$sk channels = _Translations$deviceDetailsPage$channels$sk._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$sk logs = _Translations$deviceDetailsPage$logs$sk._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$sk extends Translations$verifyPage$en {
  _Translations$verifyPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Overiť';
  @override
  String get icons => 'Ikony';
  @override
  String get text => 'Text';
  @override
  String get question => 'Vyzerá to na druhom zariadení rovnako?';
}

// Path: receivePage
class _Translations$receivePage$sk extends Translations$receivePage$en {
  _Translations$receivePage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Prijatie sa nepodarilo potvrdiť. Reštartujte príjem súborov a požiadajte odosielateľa, aby to skúsil znova.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
    n,
    one: 'vám chce poslať ${n} súbor',
    few: 'vám chce poslať ${n} súbory',
    many: 'vám chce poslať ${n} súboru',
    other: 'vám chce poslať ${n} súborov',
  );
  @override
  String get subTitleMessage => 'vám poslal správu:';
  @override
  String get subTitleLink => 'vám poslal odkaz:';
  @override
  String get canceled => 'Odosielateľ zrušil žiadosť.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$sk extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Neprijme sa';
  @override
  String selected({required Object selected, required Object total}) => 'Vybrané: ${selected} z ${total}';
  @override
  String get title => 'Možnosti príjmu';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Priečinok aplikácie';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automaticky vypnuté, pretože prenos obsahuje priečinky.';
}

// Path: sendPage
class _Translations$sendPage$sk extends Translations$sendPage$en {
  _Translations$sendPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Výpočet kontrolného súčtu (${curr} / ${n})';
  @override
  String get waiting => 'Čaká sa na príjemcu';
  @override
  String get rejected => 'Príjemca zamietol žiadosť.';
  @override
  String get tooManyAttempts => 'Príliš veľa pokusov o zadanie PIN kódu';
  @override
  String get busy => 'Príjemca práve spracúva inú žiadosť.';
}

// Path: progressPage
class _Translations$progressPage$sk extends Translations$progressPage$en {
  _Translations$progressPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Súbory prijaté';
  @override
  String get sent => 'Súbory odoslané';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
    n,
    one: '${n} súbor',
    few: '${n} súbory',
    many: '${n} súboru',
    other: '${n} súborov',
  );
  @override
  String get retry => 'Skúsiť znova';
  @override
  String get titleSending => 'Odosielanie súborov';
  @override
  String get titleReceiving => 'Prijímanie súborov';
  @override
  String get savedToGallery => 'Uložené vo Fotkách';
  @override
  late final _Translations$progressPage$total$sk total = _Translations$progressPage$total$sk._(_root);
  @override
  late final _Translations$progressPage$remainingTime$sk remainingTime = _Translations$progressPage$remainingTime$sk._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$sk extends Translations$webSharePage$en {
  _Translations$webSharePage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zdieľať cez odkaz';
  @override
  String get loading => 'Pripravuje sa odkaz na stiahnutie';
  @override
  String get stopping => 'Ukončuje sa zdieľanie cez odkaz';
  @override
  String get error => 'Odkaz na stiahnutie sa nepodarilo pripraviť';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
    n,
    one: 'Otvorte tento odkaz v prehliadači',
    few: 'V prehliadači otvorte jeden z týchto odkazov',
    many: 'V prehliadači otvorte jeden z týchto odkazov',
    other: 'V prehliadači otvorte jeden z týchto odkazov',
  );
  @override
  String get requests => 'Žiadosti';
  @override
  String get noRequests => 'Zatiaľ žiadne žiadosti.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Automaticky prijímať žiadosti';
  @override
  String get requirePin => 'Vyžadovať PIN kód';
  @override
  String pinHint({required Object pin}) => 'PIN kód: ${pin}';
  @override
  String get encryptionHint => 'Kaze používa certifikát s vlastným podpisom. Prehliadač vás môže požiadať o jeho potvrdenie.';
  @override
  String pendingRequests({required Object n}) => 'Nespracované žiadosti: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$sk extends Translations$webReceivePage$en {
  _Translations$webReceivePage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prijať cez odkaz';
}

// Path: aboutPage
class _Translations$aboutPage$sk extends Translations$aboutPage$en {
  _Translations$aboutPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'O aplikácii Kaze';
  @override
  List<String> get description => [
    'Kaze prenáša súbory, priečinky a text medzi zariadeniami v rovnakej lokálnej sieti. Nepotrebujete účet ani pripojenie na internet.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Prispievatelia';
  @override
  String get packagers => 'Správcovia balíkov';
  @override
  String get translators => 'Prekladatelia';
  @override
  String get licenses => 'Licencie otvoreného softvéru';
  @override
  String get diagnostics => 'Diagnostika';
  @override
  String get project => 'Kaze na GitHube';
  @override
  String get credits => 'Poďakovanie projektu LocalSend';
}

// Path: donationPage
class _Translations$donationPage$sk extends Translations$donationPage$en {
  _Translations$donationPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Darovať';
  @override
  String get info => 'LocalSend je bezplatný, s otvoreným kódom a bez reklám. Ak sa vám aplikácia páči, môžete jej vývoj podporiť darom.';
  @override
  String donate({required Object amount}) => 'Darovať ${amount}';
  @override
  String get thanks => 'Ďakujeme veľmi pekne!';
  @override
  String get restore => 'Obnoviť nákup';
}

// Path: diagnostics
class _Translations$diagnostics$sk extends Translations$diagnostics$en {
  _Translations$diagnostics$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Režim ladenia';
  @override
  String get portableMode => 'Prenosný režim';
  @override
  String get executable => 'Cesta k spustiteľnému súboru';
  @override
  String get workingDirectory => 'Pracovný priečinok';
  @override
  String get settingsPath => 'Súbor nastavení';
  @override
  String get arguments => 'Parametre spustenia';
  @override
  String get discovery => 'Vyhľadávanie zariadení';
  @override
  String get httpLogs => 'Denníky HTTP';
  @override
  String get copyLogs => 'Kopírovať všetky denníky';
  @override
  String get clearLogs => 'Vymazať denníky';
  @override
  String get clearSettings => 'Vymazať nastavenia';
  @override
  String get clearWarning => 'Odstránia sa nastavenia, obľúbené zariadenia, história a identita zariadenia. Potom reštartujte Kaze.';
  @override
  String get resetIdentity => 'Obnoviť identitu zariadenia';
  @override
  String get resetWarning => 'Kaze vytvorí pre toto zariadenie novú identitu. Ostatné zariadenia ju budú musieť znova overiť.';
  @override
  String get fingerprint => 'Odtlačok certifikátu (SHA-256)';
  @override
  String get certificate => 'Certifikát';
  @override
  String get publicKey => 'Verejný kľúč';
}

// Path: changelogPage
class _Translations$changelogPage$sk extends Translations$changelogPage$en {
  _Translations$changelogPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Zoznam zmien sa nepodarilo načítať.';
  @override
  String get translation => 'Preklady';
  @override
  String get mobile => 'Mobilné zariadenia';
  @override
  String get desktop => 'Počítače';
  @override
  String get breaking => 'Nekompatibilná zmena';
  @override
  String get other => 'Ďalšie zmeny';
  @override
  String get fixes => 'Opravy chýb';
  @override
  String get performance => 'Výkon';
  @override
  String get security => 'Zabezpečenie';
  @override
  String get features => 'Nové funkcie';
  @override
  String get title => 'Zoznam zmien';
  @override
  String get preview => 'Ukážková verzia Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'V Prieskumníkovi vyberte priečinok na prijatie ďalšej dávky súborov.',
      'Zdieľajte obsah z aplikácie pre Android alebo vyberte súbory v Kaze a odošlite ich do viacerých zariadení.',
      'Ak to zdroj aj cieľ podporujú, Kaze zachová pôvodný čas poslednej úpravy súboru.',
    ],
    '0.1.0-beta.1': [
      'Obľúbené zariadenia sa zobrazujú aj offline. Súbory sa odošlú len do vybraných zariadení, ktoré sú online.',
      'Pri pripájaní cez IP adresu vyberte hviezdičku, aby ste mohli zariadenie skontrolovať a pridať medzi obľúbené.',
      'V telefóne alebo tablete ťuknite na šípku vedľa príjemcu a zmeňte zariadenie. Výber súborov sa zachová.',
      'Ak sa niektoré zdieľané súbory nedajú otvoriť, Kaze vás upozorní. Ostatné zostanú pripravené na odoslanie.',
    ],
    '0.1.0-alpha.8': [
      'Ťuknutím na ikonu zariadenia v hornej časti obrazovky telefónu zobrazíte údaje o sieti a môžete zapnúť alebo vypnúť príjem.',
      'Na oboch zariadeniach otvorte podrobnosti o tom druhom a zapnite „Synchronizovať schránku“. Cez možnosť „Schránka“ odošlite text alebo podporované súbory a na druhom zariadení ich prilepte. Samotným skopírovaním sa nič neodošle.',
      'Vo Windowse môžete v ponuke príjmu skontrolovať alebo zrušiť výber priečinka pre ďalšiu dávku. Predvolený priečinok sa nezmení.',
      'V histórii otvorte prenos a pozrite sa, ktoré súbory prišli. Platí to aj pre zrušené alebo len čiastočne dokončené prenosy.',
      'Ak prenos zlyhá, Kaze vysvetlí, čo sa stalo a ako ďalej postupovať.',
      'Stiahnite si samostatný nástroj Kaze CLI pre Windows, macOS alebo Linux a posielajte súbory, priečinky a text z terminálu.',
    ],
    '0.1.0-alpha.7': [
      'Na tablete s jedným stĺpcom vyberáte súbory a médiá nad zoznamom zariadení. Dostupné zariadenia v okolí sa zobrazujú pod ovládacími prvkami.',
      'V zobrazení s dvoma stĺpcami vyberiete zariadenie ťuknutím na riadok. Hviezdičkou spravujete obľúbené a tlačidlom informácií zobrazíte podrobnosti.',
      'Na tablete s dvoma stĺpcami ťuknite na „Odoslať“ bez vybraného zariadenia. V ponuke príjemcov vyberte jedno alebo viac zariadení. Ak ju zavriete, výber súborov sa zachová.',
      'Po otočení tabletu sa zachová výber súborov aj príjemcov, aj keď máte otvorené obľúbené položky.',
    ],
    '0.1.0-alpha.6': [
      'Kliknutím na „Odoslať“ v počítači vyberiete jedno alebo viac zariadení. Ak už sú vybrané, prenos sa začne ihneď. Kaze si výber zapamätá pre ďalšiu dávku.',
      'V počítači vyberiete zariadenie kliknutím na jeho riadok. Hviezdičkou a tlačidlom informácií môžete spravovať obľúbené alebo zobraziť podrobnosti bez zmeny výberu.',
      'Podrobnosti o zariadení, história a nastavenia používajú rovnaké prechody medzi stránkami a rešpektujú systémové nastavenie obmedzenia pohybu.',
      'Sledujte priebeh prenosu každého súboru. Po zatvorení výsledkov sa zachová aj doteraz neodoslaný výber.',
      'V histórii otvorte prenos a prezrite si jeho súbory. Staršie záznamy o prijatí bez čísla dávky sa zobrazujú samostatne.',
      'V Androide môžete prijaté súbory ukladať do systémového priečinka Stiahnuté súbory. Fotky zdieľané z galérie si zachovajú čas poslednej úpravy, ak je dostupný.',
      'Zo zdieľaného odkazu môžete stiahnuť vybrané súbory alebo celú dávku v archíve ZIP.',
      'Ak chcete stiahnuť menšiu aktualizáciu, vyberte balík APK pre svoje zariadenie s Androidom.',
    ],
    '0.1.0-alpha.5': [
      'V počítači aj telefóne nájdete novú ikonu s burundukom.',
      'Vyskúšajte novú gaštanovú paletu vo svetlom aj tmavom režime. Namiesto systémových alebo vlastných farieb vyberte v ponuke Nastavenia → Farba možnosť Kaze.',
      'V Androide sa burunduk zobrazí aj na tematických ikonách, v rýchlych nastaveniach a v oznámeniach o prenose.',
      'V macOS sa z ikony v Docku odstráni posledný výsledok, keď zavriete prenos alebo spustíte nový.',
    ],
    '0.1.0-alpha.4': [
      'Na telefóne na šírku uvidíte súbory a zariadenia v okolí vedľa seba. Tlačidlo odoslania zostáva poruke aj pri posúvaní zoznamu súborov.',
      'Po otočení tabletu alebo zmene veľkosti rozdelenej obrazovky sa zachová výber súborov a zariadení. V širokých oknách sa zobrazia dva stĺpce.',
      'Fotky zdieľané z Androidu môžete prehliadať, kým sa na pozadí načítavajú miniatúry.',
      'Pri zatváraní panela zdieľania už nepreblikne iné zariadenie ani prázdna obrazovka Kaze.',
      'Pri kontrole prijímaných súborov sa aj dlhé názvy zobrazia v jednom riadku.',
    ],
    '0.1.0-alpha.3': [
      'Na obrazovke prenosu môžete sledovať priebeh a z riadka zariadenia otvoriť cieľový priečinok.',
      'Prichádzajúce súbory, správy a odkazy môžete skontrolovať priamo na obrazovke prenosu. Potom sa vrátite k predchádzajúcemu výberu.',
      'Pri zdieľaní z inej aplikácie v Androide zostane pôvodná aplikácia viditeľná za panelom Kaze.',
      'V Prieskumníkovi nájdete Kaze v ponuke „Odoslať kam“.',
    ],
    '0.1.0-alpha.2': [
      'Aj po zmene veľkosti, maximalizovaní alebo obnovení okna v počítači uvidíte zariadenia v okolí a vybrané súbory vedľa seba.',
      'V nastaveniach zapnite „Zapamätať si veľkosť a polohu okna“. Kaze sa nabudúce otvorí s poslednou veľkosťou bežného okna.',
    ],
    '0.1.0-alpha.1': [
      'Posielajte súbory z počítača alebo vyberte priečinok pre ďalšiu dávku prijatých súborov.',
      'Zdieľajte obsah z aplikácie v telefóne, skontrolujte výber a zvoľte jedno alebo viac zariadení.',
      'Pôvodný čas poslednej úpravy sa zachová, ak to zdroj aj cieľ podporujú.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$sk extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novinky vo verzii ${version}';
  @override
  late final _Translations$whatsNewPage$changes$sk changes = _Translations$whatsNewPage$changes$sk._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$sk extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Rozkošná',
    'Krásna',
    'Veľká',
    'Ľahká',
    'Okúzľujúca',
    'Šikovná',
    'Pohodová',
    'Roztomilá',
    'Prefíkaná',
    'Odhodlaná',
    'Energická',
    'Efektívna',
    'Fantastická',
    'Rýchla',
    'Fajná',
    'Čerstvá',
    'Dobrá',
    'Nádherná',
    'Skvelá',
    'Sympatická',
    'Horúca',
    'Milá',
    'Zvodná',
    'Mystická',
    'Čistá',
    'Úhľadná',
    'Trpezlivá',
    'Pekná',
    'Výkonná',
    'Bohatá',
    'Tajomná',
    'Inteligentná',
    'Pôvabná',
    'Špeciálna',
    'Strategická',
    'Silná',
    'Vášnivá',
    'Múdra',
  ];
  @override
  List<String> get fruits => [
    'hruška',
    'višňa',
    'čerešňa',
    'broskyňa',
    'slivka',
    'marhuľa',
    'ringlota',
    'čučoriedka',
    'brusnica',
    'ríbezľa',
    'malina',
    'jahoda',
    'moruša',
    'mandarínka',
    'marakuja',
    'datľa',
    'dula',
    'figa',
    'limetka',
    'papája',
    'tekvica',
    'akébia',
    'brokolica',
    'cibuľa',
    'kapusta',
    'paradajka',
  ];

  /// V niektorých jazykoch musí byť prídavné meno posledné.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$sk extends Translations$dialogs$en {
  _Translations$dialogs$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$sk addFile = _Translations$dialogs$addFile$sk._(_root);
  @override
  late final _Translations$dialogs$openFile$sk openFile = _Translations$dialogs$openFile$sk._(_root);
  @override
  late final _Translations$dialogs$addressInput$sk addressInput = _Translations$dialogs$addressInput$sk._(_root);
  @override
  late final _Translations$dialogs$cancelSession$sk cancelSession = _Translations$dialogs$cancelSession$sk._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$sk cannotOpenFile = _Translations$dialogs$cannotOpenFile$sk._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$sk encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$sk._(_root);
  @override
  late final _Translations$dialogs$errorDialog$sk errorDialog = _Translations$dialogs$errorDialog$sk._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$sk favoriteDialog = _Translations$dialogs$favoriteDialog$sk._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$sk favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$sk._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$sk favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$sk._(_root);
  @override
  late final _Translations$dialogs$fileInfo$sk fileInfo = _Translations$dialogs$fileInfo$sk._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$sk fileNameInput = _Translations$dialogs$fileNameInput$sk._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$sk historyClearDialog = _Translations$dialogs$historyClearDialog$sk._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$sk localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$sk._(_root);
  @override
  late final _Translations$dialogs$messageInput$sk messageInput = _Translations$dialogs$messageInput$sk._(_root);
  @override
  late final _Translations$dialogs$noFiles$sk noFiles = _Translations$dialogs$noFiles$sk._(_root);
  @override
  late final _Translations$dialogs$noPermission$sk noPermission = _Translations$dialogs$noPermission$sk._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$sk notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$sk._(_root);
  @override
  late final _Translations$dialogs$qr$sk qr = _Translations$dialogs$qr$sk._(_root);
  @override
  late final _Translations$dialogs$quickActions$sk quickActions = _Translations$dialogs$quickActions$sk._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$sk quickSaveNotice = _Translations$dialogs$quickSaveNotice$sk._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$sk quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$sk._(_root);
  @override
  late final _Translations$dialogs$pin$sk pin = _Translations$dialogs$pin$sk._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$sk sendModeHelp = _Translations$dialogs$sendModeHelp$sk._(_root);
  @override
  late final _Translations$dialogs$zoom$sk zoom = _Translations$dialogs$zoom$sk._(_root);
}

// Path: sanitization
class _Translations$sanitization$sk extends Translations$sanitization$en {
  _Translations$sanitization$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Názov súboru nemôže byť prázdny';
  @override
  String get invalid => 'Názov súboru obsahuje neplatné znaky';
}

// Path: tray
class _Translations$tray$sk extends Translations$tray$en {
  _Translations$tray$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Ukončiť Kaze';
  @override
  String get closeWindows => 'Ukončiť';
}

// Path: web
class _Translations$web$sk extends Translations$web$en {
  _Translations$web$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Zadajte PIN kód';
  @override
  String get invalidPin => 'Neplatný PIN kód';
  @override
  String get tooManyAttempts => 'Príliš veľa pokusov';
  @override
  String get rejected => 'Odmietnuté';
  @override
  String get files => 'Súbory';
  @override
  String get fileName => 'Názov súboru';
  @override
  String get size => 'Veľkosť';
}

// Path: assetPicker
class _Translations$assetPicker$sk extends Translations$assetPicker$en {
  _Translations$assetPicker$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Potvrdiť';
  @override
  String get cancel => 'Zrušiť';
  @override
  String get edit => 'Upraviť';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Načítanie zlyhalo';
  @override
  String get original => 'Originál';
  @override
  String get preview => 'Ukážka';
  @override
  String get select => 'Vybrať';
  @override
  String get emptyList => 'Prázdny zoznam';
  @override
  String get unSupportedAssetType => 'Nepodporovaný typ súboru.';
  @override
  String get unableToAccessAll => 'Nie je možné získať prístup ku všetkým súborom v zariadení';
  @override
  String get viewingLimitedAssetsTip => 'Zobrazia sa len súbory a albumy, ku ktorým má aplikácia prístup.';
  @override
  String get changeAccessibleLimitedAssets => 'Ťuknutím zmeníte výber prístupných súborov';
  @override
  String get accessAllTip =>
      'Aplikácia má prístup iba k niektorým súborom v zariadení. Prejdite do systémových nastavení a povoľte aplikácii prístup ku všetkým médiám v zariadení.';
  @override
  String get goToSystemSettings => 'Prejdite do nastavení systému';
  @override
  String get accessLimitedAssets => 'Pokračovať s obmedzeným prístupom';
  @override
  String get accessiblePathName => 'Prístupné súbory';
  @override
  String get sTypeAudioLabel => 'Zvuk';
  @override
  String get sTypeImageLabel => 'Obrázok';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Iné médiá';
  @override
  String get sActionPlayHint => 'prehrať';
  @override
  String get sActionPreviewHint => 'náhľad';
  @override
  String get sActionSelectHint => 'vybrať';
  @override
  String get sActionSwitchPathLabel => 'zmeniť cestu';
  @override
  String get sActionUseCameraHint => 'použiť fotoaparát';
  @override
  String get sNameDurationLabel => 'trvanie';
  @override
  String get sUnitAssetCountLabel => 'počet';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$sk extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Názov zariadenia:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$sk extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Vždy sa opýtať';
  @override
  String get favorites => 'Len obľúbené zariadenia';
  @override
  String get on => 'Všetky zariadenia';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$sk extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Vybrať obsah';
  @override
  String get contentHint => 'Súbory, priečinky, fotky alebo text';
  @override
  String get receiverOff => 'Príjem je vypnutý';
  @override
  String get stoppingReceiver => 'Vypína sa príjem';
  @override
  String get receiverInUse => 'Príjem môžete zmeniť po dokončení prenosov a zdieľania.';
  @override
  String get receiverChanged => 'Stav príjmu sa zmenil. Skontrolujte ho a skúste to znova.';
  @override
  String get receiverStopFailed => 'Vypnutie príjmu sa nepodarilo potvrdiť.';
  @override
  String selected({required Object n}) => 'Vybrané: ${n}';
  @override
  String get clear => 'Vymazať';
  @override
  String get cleared => 'Výber bol vymazaný';
  @override
  String get undo => 'Späť';
  @override
  String get newDevice => 'Pridať zariadenie';
  @override
  String get to => 'Príjemcovia';
  @override
  String several({required Object n}) => 'Odoslať na zariadenia (${n})';
  @override
  String get link => 'Odkaz';
  @override
  String get browse => 'Prehľadávať súbory';
  @override
  String get browseHint => 'V systémovom okne môžete vybrať viac súborov';
  @override
  String get folder => 'Vybrať priečinok';
  @override
  String get folderHint => 'Zahrnúť súbory z podpriečinkov';
  @override
  String get emptyFolder => 'V priečinku nie sú žiadne súbory na odoslanie.';
  @override
  String get receive => 'Prijať súbory?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$sk extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Pripravené na odoslanie';
  @override
  String get empty => 'Zatiaľ nie je nič vybrané';
  @override
  String pasteHint({required Object shortcut}) => 'Stlačením ${shortcut} vložíte súbory, obrázky alebo text';
  @override
  String get remove => 'Odobrať z výberu';
  @override
  String get clear => 'Vymazať výber';
  @override
  String get title => 'Výber';
  @override
  String files({required Object files}) => 'Počet vybraných súborov: ${files}';
  @override
  String size({required Object size}) => 'Veľkosť: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$sk extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Fotoaparát';
  @override
  String get albums => 'Albumy';
  @override
  String get images => 'Obrázky';
  @override
  String get audio => 'Zvuk';
  @override
  String get videos => 'Videá';
  @override
  String get otherFiles => 'Iné súbory';
  @override
  String get file => 'Súbor';
  @override
  String get folder => 'Priečinok';
  @override
  String get media => 'Médiá';
  @override
  String get text => 'Text';
  @override
  String get app => 'Aplikácia';
  @override
  String get clipboard => 'Schránka';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$sk extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Jeden príjemca';
  @override
  String get multiple => 'Viacerí príjemcovia';
  @override
  String get link => 'Zdieľať cez odkaz';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$sk extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Všeobecné';
  @override
  String get brightness => 'Téma';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$sk brightnessOptions = _Translations$settingsTab$general$brightnessOptions$sk._(
    _root,
  );
  @override
  String get color => 'Farba';
  @override
  late final _Translations$settingsTab$general$colorOptions$sk colorOptions = _Translations$settingsTab$general$colorOptions$sk._(_root);
  @override
  String get language => 'Jazyk';
  @override
  late final _Translations$settingsTab$general$languageOptions$sk languageOptions = _Translations$settingsTab$general$languageOptions$sk._(_root);
  @override
  String get saveWindowPlacement => 'Uložiť polohu okna po ukončení';
  @override
  String get saveWindowPlacementWindows => 'Zapamätať si veľkosť a polohu okna';
  @override
  String get alwaysOnTop => 'Vždy navrchu';
  @override
  String get alwaysOnTopUnavailable => 'Nepodporované vo Waylande';
  @override
  String get minimizeToTray => 'Pri zatvorení skryť do oblasti oznámení alebo lišty ponúk';
  @override
  String get launchAtStartup => 'Spustiť automaticky po prihlásení';
  @override
  String get launchMinimized => 'Pri automatickom spustení skryť okno';
  @override
  String get showInContextMenu => 'Zobraziť Kaze v ponukách Prieskumníka';
  @override
  String get contextMenuHint =>
      'Kliknite pravým tlačidlom na súbory a vyberte Odoslať kam → Kaze. Miesto na príjem vyberiete kliknutím pravým tlačidlom na prázdne miesto v priečinku.';
  @override
  String get softwareRendering => 'Softvérové vykresľovanie';
  @override
  String get softwareRenderingDescription =>
      'Použite, ak okno zostáva prázdne, má grafické chyby alebo sa pri spustení zavrie. Prejaví sa po reštarte.';
  @override
  String get animations => 'Animácie';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$sk extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Príjem';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Automaticky dokončiť prenos';
  @override
  String get destination => 'Uložiť do priečinka';
  @override
  String get downloads => 'Stiahnuté súbory';
  @override
  String get saveToGallery => 'Ukladať médiá do galérie';
  @override
  String get saveToHistory => 'Ukladať do histórie';
  @override
  String get verifyChecksums => 'Overovať kontrolné súčty pri prijímaní súborov';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$sk extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odosielanie';
  @override
  String get shareViaLinkAutoAccept => 'Pri zdieľaní cez odkaz automaticky prijímať žiadosti';
  @override
  String get createChecksums => 'Vytvárať kontrolné súčty pri odosielaní súborov';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$sk extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sieť';
  @override
  String get needRestart => 'Zmeny sa prejavia po reštartovaní príjmu';
  @override
  String get server => 'Príjem súborov';
  @override
  String get alias => 'Názov zariadenia';
  @override
  String get deviceType => 'Typ zariadenia';
  @override
  late final _Translations$settingsTab$network$deviceTypes$sk deviceTypes = _Translations$settingsTab$network$deviceTypes$sk._(_root);
  @override
  String get deviceModel => 'Model zariadenia';
  @override
  String get port => 'Port';
  @override
  String get network => 'Sieť';
  @override
  late final _Translations$settingsTab$network$networkOptions$sk networkOptions = _Translations$settingsTab$network$networkOptions$sk._(_root);
  @override
  String get discoveryTimeout => 'Časový limit vyhľadávania (ms)';
  @override
  String get invalidTimeout => 'Zadajte kladný celý počet milisekúnd.';
  @override
  String get useSystemName => 'Použiť systémový názov';
  @override
  String get generateRandomAlias => 'Vygenerovať názov zariadenia';
  @override
  String portWarning({required Object defaultPort}) =>
      'Ak používate vlastný port, ostatné zariadenia vás nemusia nájsť. Predvolený port: ${defaultPort}.';
  @override
  String get encryption => 'Šifrovanie';
  @override
  String get multicastGroup => 'Adresa skupinového vysielania';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Ak používate vlastnú adresu skupinového vysielania, ostatné zariadenia vás nemusia nájsť. Predvolená adresa: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$sk extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Iné';
  @override
  String get support => 'Podporte LocalSend';
  @override
  String get donate => 'Darovať';
  @override
  String get privacyPolicy => 'Zásady ochrany osobných údajov';
  @override
  String get termsOfUse => 'Podmienky používania';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$sk extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Akciu sa nepodarilo dokončiť. Skontrolujte oprávnenia alebo ručne overte nastavenia brány firewall.';
  @override
  String confirm({required Object port}) =>
      'Tieto pravidlá povolia prichádzajúce pripojenia TCP a UDP na porte ${port} vo všetkých sieťových profiloch. Windows požiada o oprávnenia správcu.';
  @override
  String get preview => 'Zobraziť príkazy brány firewall';
  @override
  String get symptom => 'Odosielanie funguje, príjem nie';
  @override
  String solution({required Object port}) => 'Overte, či brána firewall povoľuje aplikácii Kaze prichádzajúce pripojenia TCP a UDP na porte ${port}.';
  @override
  String get openFirewall => 'Otvoriť nastavenia brány firewall';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$sk extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Zariadenie sa nedá nájsť';
  @override
  String get solution =>
      'Pripojte obe zariadenia k rovnakej lokálnej sieti. Porovnajte port, adresu skupinového vysielania a nastavenia šifrovania. V zozname zariadení sa môžete pripojiť aj cez IP adresu.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$sk extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ani jedno zariadenie sa nemôže pripojiť';
  @override
  String get solution =>
      'Skontrolujte, či je na oboch zariadeniach zapnutý príjem. Niektoré hosťovské siete zariadenia navzájom izolujú. Skúste sieť, ktorá umožňuje komunikáciu medzi zariadeniami.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$sk extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Otvoriť súbor';
  @override
  String get showInFolder => 'Zobraziť v priečinku';
  @override
  String get info => 'Informácie';
  @override
  String get deleteFromHistory => 'Vymazať z histórie';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$sk extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Názov';
  @override
  String get version => 'Verzia';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$sk extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Podrobnosti pripojenia';
  @override
  String get copy => 'Kopírovať adresu a port';
  @override
  String get encrypted => 'Šifrované pripojenie';
  @override
  String get unencrypted => 'Nešifrované pripojenie';
  @override
  String get mixed => 'Niektoré adresy nepoužívajú šifrovanie';
  @override
  String get unavailable => 'Nie je dostupná žiadna lokálna adresa';
  @override
  String get you => 'Vy';
  @override
  String get outgoing => 'Z tohto zariadenia';
  @override
  String get incoming => 'Z druhého zariadenia';
  @override
  String get unreachable => 'Nedá sa pripojiť k žiadnej adrese';
  @override
  String get works => 'Funguje';
  @override
  String get notTested => 'Netestované';
  @override
  String get failed => 'Zlyhalo';
  @override
  String get notSeen => 'Nezaznamenané';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$sk extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'História pripojení';
  @override
  String get empty => 'Zatiaľ nebolo zaznamenané žiadne pripojenie.';
  @override
  String get refresh => 'Obnoviť históriu';
  @override
  String get copy => 'Kopírovať históriu pripojení';
  @override
  String outbound({required Object protocol, required Object host}) => 'Pripojené cez ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Nepodarilo sa pripojiť cez ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Druhé zariadenie sa pripojilo cez ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Prijaté oznámenie skupinového vysielania (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$sk extends Translations$progressPage$total$en {
  _Translations$progressPage$total$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$sk title = _Translations$progressPage$total$title$sk._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Súbory: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Veľkosť: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Rýchlosť: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$sk extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sk'))(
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
class _Translations$whatsNewPage$changes$sk extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$sk v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$sk._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$sk extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pridať do výberu';
  @override
  String get content => 'Čo chcete pridať?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$sk extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Otvoriť súbor';
  @override
  String get content => 'Chcete otvoriť prijatý súbor?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$sk extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pripojiť sa k zariadeniu';
  @override
  String get hashtag => 'Kód #';
  @override
  String get ip => 'IP adresa';
  @override
  String get recentlyUsed => 'Nedávno použité: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$sk extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zastaviť prenos?';
  @override
  String get content => 'Súbory, ktoré sa nestihli preniesť celé, bude potrebné odoslať znova.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$sk extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nie je možné otvoriť súbor';
  @override
  String content({required Object file}) => 'Skontrolujte, či súbor „${file}“ nebol presunutý, premenovaný alebo odstránený.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$sk extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Šifrovanie je vypnuté';
  @override
  String get content => 'Ak je šifrovanie vypnuté, prenosy používajú nešifrované pripojenie HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$sk extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$sk extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Obľúbené';
  @override
  String get noFavorites => 'Zatiaľ žiadne obľúbené zariadenia.';
  @override
  String get addFavorite => 'Pridať';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$sk extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odstrániť z obľúbených';
  @override
  String content({required Object name}) => 'Odstrániť zariadenie „${name}“ z obľúbených?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$sk extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Zariadenie už je medzi obľúbenými. Uložením aktualizujete jeho údaje.';
  @override
  String get titleAdd => 'Pridať k obľúbeným';
  @override
  String get titleEdit => 'Upraviť obľúbené zariadenie';
  @override
  String get name => 'Názov zariadenia';
  @override
  String get auto => '(automaticky)';
  @override
  String get ip => 'IP adresa';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Zadajte celé číslo od 1 do 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$sk extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informácie o súbore';
  @override
  String get fileName => 'Názov súboru:';
  @override
  String get path => 'Cesta:';
  @override
  String get size => 'Veľkosť:';
  @override
  String get sender => 'Odosielateľ:';
  @override
  String get time => 'Čas:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$sk extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Premenovať súbor';
  @override
  String original({required Object original}) => 'Originál: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$sk extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vymazať históriu';
  @override
  String get content => 'Naozaj chcete vymazať celú históriu?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$sk extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nastavenia sa nedajú otvoriť. Skontrolujte povolenia aplikácie Kaze ručne.';
  @override
  String get title => 'Povoliť prístup k lokálnej sieti';
  @override
  String get description =>
      'Aby Kaze mohol vyhľadávať zariadenia v okolí a prenášať súbory, povoľte mu v systémových nastaveniach prístup k lokálnej sieti.';
  @override
  String get gotoSettings => 'Otvoriť nastavenia';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$sk extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Napíšte správu';
  @override
  String get multiline => 'Viac riadkov';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$sk extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nie sú vybraté žiadne súbory';
  @override
  String get content => 'Vyberte aspoň jeden súbor.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$sk extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Žiadne povolenie';
  @override
  String get content => 'Prístup bol zamietnutý. Skontrolujte povolenia aplikácie Kaze v nastaveniach.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$sk extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nie je k dispozícii';
  @override
  String get content => 'Táto funkcia je dostupná iba na:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$sk extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR kód';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$sk extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hromadné premenovanie';
  @override
  String get counter => 'Číslovanie';
  @override
  String get prefix => 'Predpona názvu';
  @override
  String get padZero => 'Doplniť nuly na začiatok';
  @override
  String get sortBeforeCount => 'Najprv zoradiť podľa názvu';
  @override
  String get random => 'Náhodne';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$sk extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Ktokoľvek v tejto sieti vám môže posielať súbory bez vášho potvrdenia.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$sk extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze automaticky prijme súbory z obľúbených zariadení.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$sk extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Na otvorenie odkazu na stiahnutie bude potrebný tento PIN kód.';
  @override
  String get receiveHint => 'Na odoslanie súborov do tohto zariadenia je potrebné zadať tento PIN kód.';
  @override
  String get field => 'PIN kód';
  @override
  String get retry => 'Nesprávny PIN kód. Skúste to znova.';
  @override
  String get setTitle => 'Nastaviť PIN kód';
  @override
  String get title => 'Zadajte PIN kód';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$sk extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Režimy odosielania';
  @override
  String get single => 'Odošle súbory do jedného zariadenia a po dokončení prenosu vymaže výber.';
  @override
  String get multiple => 'Ponechá výber, aby ste ho mohli odoslať aj do ďalších zariadení.';
  @override
  String get link => 'Zdieľajte odkaz, aby si ľudia v rovnakej sieti mohli stiahnuť vybrané súbory v prehliadači.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$sk extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zväčšiť odkaz';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$sk extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systémová';
  @override
  String get dark => 'Tmavá';
  @override
  String get light => 'Svetlá';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$sk extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systémová';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Vlastná';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$sk extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Systémový';
  @override
  String get search => 'Hľadať jazyk';
  @override
  String get noResults => 'Nenašiel sa žiadny jazyk';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$sk extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobilné zariadenie';
  @override
  String get desktop => 'Počítač';
  @override
  String get web => 'Prehliadač';
  @override
  String get headless => 'Príkazový riadok';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$sk extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Všetky';
  @override
  String get filtered => 'Filtrované';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$sk extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Celkový priebeh (${time})';
  @override
  String get finishedError => 'Dokončené s chybou';
  @override
  String get canceledSender => 'Zrušené odosielateľom';
  @override
  String get canceledReceiver => 'Zrušené príjemcom';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$sk extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$sk._(TranslationsSk root) : this._root = root, super.internal(root);

  final TranslationsSk _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Šifrovanie už nespomaľuje prenosy. Ak ste ho predtým vypli, na tomto zariadení bolo opäť zapnuté.',
    'Žiadosti od obľúbených sa teraz prijímajú automaticky. Táto funkcia je štandardne zapnutá a je možné ju vypnúť v nastaveniach.',
    'V systéme Android prebiehajú prenosy aj vtedy, keď je aplikácia spustená na pozadí alebo je obrazovka vypnutá. V systéme iOS musí aplikácia zostať spustená v popredí.',
  ];
}
