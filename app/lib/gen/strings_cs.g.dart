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
class TranslationsCs extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsCs({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.cs,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <cs>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsCs _root = this; // ignore: unused_field

  @override
  TranslationsCs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsCs(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$cs safety = _Translations$safety$cs._(_root);
  @override
  late final _Translations$failures$cs failures = _Translations$failures$cs._(_root);
  @override
  late final _Translations$general$cs general = _Translations$general$cs._(_root);
  @override
  late final _Translations$receiveTab$cs receiveTab = _Translations$receiveTab$cs._(_root);
  @override
  late final _Translations$favoriteDevices$cs favoriteDevices = _Translations$favoriteDevices$cs._(_root);
  @override
  late final _Translations$sendTab$cs sendTab = _Translations$sendTab$cs._(_root);
  @override
  late final _Translations$settingsTab$cs settingsTab = _Translations$settingsTab$cs._(_root);
  @override
  late final _Translations$troubleshootPage$cs troubleshootPage = _Translations$troubleshootPage$cs._(_root);
  @override
  late final _Translations$networkInterfacesPage$cs networkInterfacesPage = _Translations$networkInterfacesPage$cs._(_root);
  @override
  late final _Translations$receiveHistoryPage$cs receiveHistoryPage = _Translations$receiveHistoryPage$cs._(_root);
  @override
  late final _Translations$apkPickerPage$cs apkPickerPage = _Translations$apkPickerPage$cs._(_root);
  @override
  late final _Translations$deviceDetailsPage$cs deviceDetailsPage = _Translations$deviceDetailsPage$cs._(_root);
  @override
  late final _Translations$verifyPage$cs verifyPage = _Translations$verifyPage$cs._(_root);
  @override
  late final _Translations$receivePage$cs receivePage = _Translations$receivePage$cs._(_root);
  @override
  late final _Translations$receiveOptionsPage$cs receiveOptionsPage = _Translations$receiveOptionsPage$cs._(_root);
  @override
  late final _Translations$sendPage$cs sendPage = _Translations$sendPage$cs._(_root);
  @override
  late final _Translations$progressPage$cs progressPage = _Translations$progressPage$cs._(_root);
  @override
  late final _Translations$webSharePage$cs webSharePage = _Translations$webSharePage$cs._(_root);
  @override
  late final _Translations$webReceivePage$cs webReceivePage = _Translations$webReceivePage$cs._(_root);
  @override
  late final _Translations$aboutPage$cs aboutPage = _Translations$aboutPage$cs._(_root);
  @override
  late final _Translations$donationPage$cs donationPage = _Translations$donationPage$cs._(_root);
  @override
  late final _Translations$diagnostics$cs diagnostics = _Translations$diagnostics$cs._(_root);
  @override
  late final _Translations$changelogPage$cs changelogPage = _Translations$changelogPage$cs._(_root);
  @override
  late final _Translations$whatsNewPage$cs whatsNewPage = _Translations$whatsNewPage$cs._(_root);
  @override
  late final _Translations$dialogs$cs dialogs = _Translations$dialogs$cs._(_root);
  @override
  late final _Translations$sanitization$cs sanitization = _Translations$sanitization$cs._(_root);
  @override
  late final _Translations$tray$cs tray = _Translations$tray$cs._(_root);
  @override
  late final _Translations$web$cs web = _Translations$web$cs._(_root);
  @override
  late final _Translations$assetPicker$cs assetPicker = _Translations$assetPicker$cs._(_root);
}

// Path: safety
class _Translations$safety$cs extends Translations$safety$en {
  _Translations$safety$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Neověřené zařízení';
  @override
  String get review => 'Před přijetím ověřte zdroj';
  @override
  String get manual => 'Otevřít ve správci souborů';
  @override
  String get manualHint => 'Kaze soubor uložil, ale nespustí ho. Před otevřením zkontrolujte název a zdroj souboru.';
}

// Path: failures
class _Translations$failures$cs extends Translations$failures$en {
  _Translations$failures$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Historii se nepodařilo aktualizovat. Zkuste to znovu.';
  @override
  String get deviceName => 'Název zařízení se nepodařilo zjistit. Zadejte ho nebo vygenerujte nový.';
  @override
  String get setting => 'Nastavení se nepodařilo uložit. Zkuste to znovu.';
  @override
  String get pinLimit => 'Požádejte příjemce, aby zkontroloval PIN a znovu spustil příjem. Pak zkuste odeslání znovu.';
  @override
  String get clipboardRead => 'Obsah schránky nelze přečíst. Zkopírujte položku znovu a opakujte akci.';
  @override
  String get clipboardWrite => 'Schránku se nepodařilo aktualizovat';
  @override
  String get clipboardWriteHint => 'Obsah dorazil do Kaze. Zkopírujte ho přímo z přenosu.';
  @override
  String get clipboardRevoked => 'Synchronizace schránky s tímto zařízením je vypnutá. Pro běžné odeslání zahajte nový přenos.';
  @override
  String get clipboardMissing => 'Zkopírovaný soubor už není dostupný. Zkopírujte ho znovu.';
  @override
  String get unreachable => 'K přijímajícímu zařízení se nelze připojit';
  @override
  String get unreachableHint => 'Připojte obě zařízení ke stejné síti. Na druhém zařízení otevřete Kaze a zapněte příjem.';
  @override
  String get address => 'K zařízení se nelze připojit';
  @override
  String get addressHint => 'Zkontrolujte adresu a port a ověřte, že je na druhém zařízení zapnutý příjem.';
  @override
  String get localAddress => 'Tato adresa patří tomuto zařízení';
  @override
  String get localAddressHint => 'Zadejte adresu zařízení, ke kterému se chcete připojit.';
  @override
  String get identity => 'Identitu zařízení se nepodařilo ověřit';
  @override
  String get identityHint => 'Porovnejte údaje o zařízení s druhou stranou a pak zařízení vyberte znovu.';
  @override
  String get timeout => 'Časový limit připojení vypršel';
  @override
  String get timeoutHint => 'Zkontrolujte připojení obou zařízení a zkuste to znovu.';
  @override
  String get interrupted => 'Přenos byl přerušen';
  @override
  String get interruptedHint => 'Zkontrolujte, které soubory dorazily. Po obnovení připojení může odesílatel chybějící soubory poslat znovu.';
  @override
  String get busy => 'Předchozí přenos se stále ukončuje';
  @override
  String get busyHint => 'Zkuste to za chvíli znovu.';
  @override
  String get expired => 'Platnost žádosti vypršela';
  @override
  String get expiredHint => 'Požádejte odesílatele, aby soubory poslal znovu.';
  @override
  String get checksum => 'Ověření souboru selhalo';
  @override
  String get checksumHint => 'Přijatá data se liší od původního souboru. Zkuste přenos zopakovat.';
  @override
  String get storage => 'Nedostatek místa v úložišti';
  @override
  String get storageHint => 'Uvolněte místo nebo vyberte jinou složku. Pak požádejte odesílatele o opětovné zaslání chybějících souborů.';
  @override
  String get save => 'Soubor se nepodařilo uložit';
  @override
  String get saveHint => 'Zkontrolujte cílovou složku a oprávnění k zápisu. Pak požádejte odesílatele, aby to zkusil znovu.';
  @override
  String get unreadable => 'Soubor nelze přečíst';
  @override
  String get unreadableHint => 'Ověřte, že je soubor stále na původním místě, a vyberte ho znovu.';
  @override
  String get send => 'Odesílání se nepodařilo dokončit';
  @override
  String get sendHint => 'Zkontrolujte vybrané soubory a přijímající zařízení a zkuste to znovu.';
  @override
  String get receive => 'Příjem se nepodařilo dokončit';
  @override
  String get receiveHint => 'Zkontrolujte cílovou složku a připojení k síti. Pak požádejte odesílatele, aby to zkusil znovu.';
  @override
  String get notSent => 'Neodesláno';
  @override
  String get notReceived => 'Nepřijato';
  @override
  String get unconfirmed => 'Doručení se nepodařilo potvrdit';
  @override
  String get unconfirmedHint => 'Než soubory odešlete znovu, ověřte, zda už na druhé zařízení nedorazily.';
  @override
  String get startup => 'Kaze se nepodařilo spustit';
  @override
  String get startupHint => 'Zavřete Kaze a znovu ho otevřete.';
  @override
  String get receiver => 'Příjem se nepodařilo spustit. Zkontrolujte nastavení sítě a portu a zkuste to znovu.';
  @override
  String get folder => 'Složku nelze otevřít. Ověřte, že je stále na původním místě.';
  @override
  String get gallery => 'Fotky nelze otevřít. Uložené položky najdete v galerii.';
  @override
  String get destination => 'Do této složky nelze ukládat. Vyberte jinou.';
  @override
  String get copy => 'Kopírování do schránky se nezdařilo. Zkuste to znovu.';
  @override
  String get openLink => 'Odkaz nelze otevřít. Zkontrolujte adresu nebo ji zkopírujte do prohlížeče.';
  @override
  String get logs => 'Historii připojení nelze načíst';
  @override
  String get refreshLogs => 'Aktualizace se nezdařila. Zobrazují se předchozí záznamy.';
  @override
  String get shareLink => 'Zkontrolujte síť a ověřte, že je zapnutý příjem. Pak to zkuste znovu.';
  @override
  String get share => 'Položky se nepodařilo sdílet. Vyberte soubory nebo zařízení znovu.';
  @override
  String get favorite => 'Oblíbená zařízení se nepodařilo aktualizovat. Zkuste to znovu.';
  @override
  String get nickname => 'Přezdívku se nepodařilo uložit. Zkuste to znovu.';
  @override
  String get summary => 'Přenos není dokončen';
}

// Path: general
class _Translations$general$cs extends Translations$general$en {
  _Translations$general$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Přijmout';
  @override
  String get accepted => 'Přijato';
  @override
  String get add => 'Přidat';
  @override
  String get advanced => 'Pokročilé';
  @override
  String get cancel => 'Zrušit';
  @override
  String get close => 'Zavřít';
  @override
  String get confirm => 'Potvrdit';
  @override
  String get continueStr => 'Pokračovat';
  @override
  String get copy => 'Kopírovat';
  @override
  String get copiedToClipboard => 'Zkopírováno do schránky';
  @override
  String get decline => 'Odmítnout';
  @override
  String get done => 'Hotovo';
  @override
  String get delete => 'Odstranit';
  @override
  String get edit => 'Upravit';
  @override
  String get error => 'Chyba';
  @override
  String get example => 'Příklad';
  @override
  String get files => 'Soubory';
  @override
  String get finished => 'Dokončeno';
  @override
  String get hide => 'Skrýt';
  @override
  String get off => 'Vypnuto';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Zapnuto';
  @override
  String get online => 'Online';
  @override
  String get open => 'Otevřít';
  @override
  String get queue => 'Ve frontě';
  @override
  String get quickSave => 'Automatické ukládání';
  @override
  String get quickSaveFromFavorites => 'Automaticky ukládat z oblíbených zařízení';
  @override
  String get renamed => 'Přejmenováno';
  @override
  String get reset => 'Vrátit změny';
  @override
  String get restart => 'Restartovat';
  @override
  String get settings => 'Nastavení';
  @override
  String get skipped => 'Přeskočeno';
  @override
  String get start => 'Spustit';
  @override
  String get stop => 'Zastavit';
  @override
  String get save => 'Uložit';
  @override
  String get unchanged => 'Nezměněno';
  @override
  String get unknown => 'Neznámé';
  @override
  String get noItemInClipboard => 'Schránka je prázdná.';
}

// Path: receiveTab
class _Translations$receiveTab$cs extends Translations$receiveTab$en {
  _Translations$receiveTab$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Přijmout';
  @override
  late final _Translations$receiveTab$infoBox$cs infoBox = _Translations$receiveTab$infoBox$cs._(_root);
  @override
  late final _Translations$receiveTab$quickSave$cs quickSave = _Translations$receiveTab$quickSave$cs._(_root);
  @override
  String get link => 'Přijmout přes odkaz';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$cs extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Oblíbené';
  @override
  String get other => 'Ostatní zařízení';
  @override
  String get missing => 'Nenalezeno';
  @override
  String offlineGroup({required Object n}) => 'Nedostupná oblíbená zařízení (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Připojení se nezdařilo (${n})';
  @override
  String get reconnect => 'Znovu připojit';
  @override
  String get refresh => 'Znovu vyhledat nedostupná oblíbená zařízení';
  @override
  String get remembered => 'Po opětovném připojení se zařízení znovu vybere';
  @override
  String get connect => 'Připojit';
  @override
  String get save => 'Přidat i k oblíbeným';
  @override
  String get update => 'Aktualizovat a vybrat';
  @override
  String get removeFavorite => 'Odebrat z oblíbených';
  @override
  String get ipRequired => 'Zadejte IP adresu.';
  @override
  String get sticky => 'Při každém připojení Kaze ověří, že jde o stejné zařízení, i když změníte adresu.';
  @override
  String get fullAddress => 'Zadat celou IP adresu';
  @override
  String get shortAddress => 'Použít jen poslední oktet';
  @override
  String get editAddress => 'Upravit adresu';
  @override
  String get saveAndSelect => 'Uložit a vybrat';
  @override
  String get check => 'Zkontrolovat zařízení';
  @override
  String get checkHint => 'Než zařízení přidáte k oblíbeným, zkontrolujte jeho název a adresu.';
  @override
  String get updateHint => 'Zařízení už je v oblíbených. Při změně adresy se přezdívka zachová.';
}

// Path: sendTab
class _Translations$sendTab$cs extends Translations$sendTab$en {
  _Translations$sendTab$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Na přidání těchto položek není dost místa. Uvolněte místo v tomto zařízení a zkuste to znovu.';
  @override
  String get readFailed => 'Vybrané položky nelze přečíst. Ověřte, že jsou stále dostupné, a vyberte je znovu.';
  @override
  String get mediaFailed => 'Knihovnu fotek nelze otevřít. Zkuste to znovu nebo vyberte soubor.';
  @override
  late final _Translations$sendTab$mobile$cs mobile = _Translations$sendTab$mobile$cs._(_root);
  @override
  String get ready => 'Připraveno k příjmu';
  @override
  String get startingReceiver => 'Spouštění příjmu';
  @override
  String get replaceContent => 'Nahradit výběr';
  @override
  String get dropToReplace => 'Puštěním nahradíte aktuální výběr';
  @override
  String get noDevices => 'Žádná zařízení v okolí';
  @override
  String get chooseDevice => 'Vybrat zařízení';
  @override
  String get connectByIp => 'Připojit přes IP';
  @override
  String get preparingShare => 'Příprava sdílených položek';
  @override
  String get connecting => 'Připojování k zařízení';
  @override
  String get scanning => 'Vyhledávání zařízení v okolí…';
  @override
  String get discoveryHint => 'Otevřete Kaze na obou zařízeních a připojte je ke stejné síti.';
  @override
  String sendTo({required Object device}) => 'Odeslat na ${device}';
  @override
  String get ipSuffix => 'Poslední oktet';
  @override
  String get dropHere => 'Sem přetáhněte soubory nebo složky';
  @override
  String get selectFiles => 'Vybrat soubory';
  @override
  String get receiveHere => 'Přijmout další dávku sem';
  @override
  String get currentBatch => 'Naposledy přijato';
  @override
  String get nextBatch => 'Další dávka se uloží do';
  @override
  String get restoreFolder => 'Použít výchozí složku';
  @override
  String get invalidFolder => 'Pro příští přenos vyberte jednu existující složku.';
  @override
  String get shareFailed => 'Některé sdílené soubory nelze otevřít. Vyberte je znovu v Kaze.';
  @override
  String get pickerFailed => 'Systémový výběr souborů nelze otevřít. Zkuste soubory sdílet do Kaze ze správce souborů.';
  @override
  String get unreadableSelection => 'Některé vybrané soubory nelze přečíst. Vyberte je znovu.';
  @override
  String get cameraFailed => 'Fotku se nepodařilo pořídit. Zkuste to znovu nebo vyberte fotku z alba.';
  @override
  String get transfers => 'Přenosy';
  @override
  String get chooseContent => 'Vyberte, co chcete odeslat';
  @override
  String get transfer => 'Přenos';
  @override
  String get attribution => 'Kaze vychází z projektu LocalSend a nezávisle ho spravuje Cedarflake.';
  @override
  String get title => 'Odeslat';
  @override
  late final _Translations$sendTab$selection$cs selection = _Translations$sendTab$selection$cs._(_root);
  @override
  late final _Translations$sendTab$picker$cs picker = _Translations$sendTab$picker$cs._(_root);
  @override
  String get shareIntentInfo => 'Pro snazší výběr souborů můžete také použít funkci "Sdílet" svého mobilního zařízení.';
  @override
  String get nearbyDevices => 'Zařízení v okolí';
  @override
  String get thisDevice => 'Toto zařízení';
  @override
  String get scan => 'Hledat zařízení';
  @override
  String get manualSending => 'Manuální odeslání';
  @override
  String get sendMode => 'Režim odesílání';
  @override
  late final _Translations$sendTab$sendModes$cs sendModes = _Translations$sendTab$sendModes$cs._(_root);
  @override
  String get sendModeHelp => 'Vysvětlení';
  @override
  String get help => 'Ověřte, že jsou obě zařízení ve stejné síti.';
  @override
  String get placeItems => 'Vložte položky, které chcete sdílet.';
}

// Path: settingsTab
class _Translations$settingsTab$cs extends Translations$settingsTab$en {
  _Translations$settingsTab$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nastavení';
  @override
  late final _Translations$settingsTab$general$cs general = _Translations$settingsTab$general$cs._(_root);
  @override
  late final _Translations$settingsTab$receive$cs receive = _Translations$settingsTab$receive$cs._(_root);
  @override
  late final _Translations$settingsTab$send$cs send = _Translations$settingsTab$send$cs._(_root);
  @override
  late final _Translations$settingsTab$network$cs network = _Translations$settingsTab$network$cs._(_root);
  @override
  late final _Translations$settingsTab$other$cs other = _Translations$settingsTab$other$cs._(_root);
  @override
  String get advancedSettings => 'Pokročilá nastavení';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$cs extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odstraňování problémů';
  @override
  String get subTitle => 'Porovnejte tato nastavení na obou zařízeních.';
  @override
  String get solution => 'Řešení:';
  @override
  String get fixButton => 'Povolit příchozí připojení';
  @override
  late final _Translations$troubleshootPage$firewall$cs firewall = _Translations$troubleshootPage$firewall$cs._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$cs noDiscovery = _Translations$troubleshootPage$noDiscovery$cs._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$cs noConnection = _Translations$troubleshootPage$noConnection$cs._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$cs extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Síťová rozhraní';
  @override
  String get info => 'Kaze ve výchozím nastavení používá všechny dostupné sítě. Vyberte sítě, které chcete vyloučit, a restartujte příjem.';
  @override
  String get preview => 'Náhled';
  @override
  String get whitelist => 'Seznam povolených';
  @override
  String get blacklist => 'Seznam zakázaných';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$cs extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Částečně dokončeno';
  @override
  String get timedOut => 'Vypršel časový limit';
  @override
  String get declined => 'Odmítnuto';
  @override
  String get withdrawn => 'Odvoláno';
  @override
  String get canceled => 'Zrušeno';
  @override
  String get failed => 'Nezdařilo se';
  @override
  String get clipboardFile => 'Soubor ze schránky';
  @override
  String get clipboardExpired => 'Platnost souboru ze schránky vypršela';
  @override
  String get earlier => 'Starší záznamy';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
    n,
    one: '${n} položka',
    few: '${n} položky',
    many: '${n} položky',
    other: '${n} položek',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
    n,
    one: '${n} přenos',
    few: '${n} přenosy',
    many: '${n} přenosu',
    other: '${n} přenosů',
  );
  @override
  String get title => 'Historie';
  @override
  String get openFolder => 'Otevřít složku';
  @override
  String get deleteHistory => 'Smazat historii';
  @override
  String get empty => 'Zatím žádné přenosy';
  @override
  String get hint => 'Zde se zobrazí odeslané a přijaté soubory a zprávy.';
  @override
  String get disabledHint => 'Chcete-li zaznamenávat nové přenosy, zapněte v nastavení možnost „Ukládat do historie“.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$cs entryActions = _Translations$receiveHistoryPage$entryActions$cs._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$cs extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikace (APK)';
  @override
  String get excludeSystemApps => 'Vyloučit systémové aplikace';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Vyloučit aplikace, které nelze spustit';
  @override
  String get filters => 'Filtrovat aplikace';
  @override
  String get noResults => 'Žádné odpovídající aplikace';
  @override
  String get loadFailed => 'Aplikace se nepodařilo načíst';
  @override
  String apps({required Object n}) => 'Aplikace: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$cs extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synchronizovat schránku';
  @override
  String get clipboardSyncHint =>
      'Pokud synchronizaci povolíte na obou zařízeních, odesláním přes volbu „Schránka“ nahradíte obsah schránky na druhém zařízení. Kaze uchovává soubory 24 hodin.';
  @override
  String get clipboardNotSaved => 'Nastavení se nepodařilo uložit. Synchronizace je vypnutá.';
  @override
  String get clipboardRevokePending => 'Synchronizace je dočasně vypnutá. Před restartováním Kaze zkuste nastavení uložit znovu.';
  @override
  String get clipboardUnavailable => 'Je nutné ověřené šifrované připojení.';
  @override
  String get title => 'Podrobnosti o zařízení';
  @override
  String get nickname => 'Přezdívka';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Viditelná jen na tomto zařízení. Pro původní název nechte pole prázdné.';
  @override
  String get favorite => 'Oblíbené';
  @override
  String get verify => 'Ověřit identitu zařízení';
  @override
  String get verifyHint => 'Ověřte, že se ikony nebo otisky na obou zařízeních shodují.';
  @override
  late final _Translations$deviceDetailsPage$info$cs info = _Translations$deviceDetailsPage$info$cs._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$cs channels = _Translations$deviceDetailsPage$channels$cs._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$cs logs = _Translations$deviceDetailsPage$logs$cs._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$cs extends Translations$verifyPage$en {
  _Translations$verifyPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ověřit';
  @override
  String get icons => 'Ikony';
  @override
  String get text => 'Text';
  @override
  String get question => 'Vypadá to na druhém zařízení stejně?';
}

// Path: receivePage
class _Translations$receivePage$cs extends Translations$receivePage$en {
  _Translations$receivePage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Příjem nelze potvrdit. Restartujte příjem souborů a požádejte odesílatele, aby to zkusil znovu.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
    n,
    one: 'vám chce poslat ${n} soubor',
    few: 'vám chce poslat ${n} soubory',
    many: 'vám chce poslat ${n} souboru',
    other: 'vám chce poslat ${n} souborů',
  );
  @override
  String get subTitleMessage => 'vám poslal zprávu:';
  @override
  String get subTitleLink => 'vám poslal odkaz:';
  @override
  String get canceled => 'Odesílatel zrušil požadavek.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$cs extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Nebude přijato';
  @override
  String selected({required Object selected, required Object total}) => 'Vybráno ${selected} z ${total}';
  @override
  String get title => 'Možnosti příjmu';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Složka aplikace';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automaticky vypnuto, protože přenos obsahuje složky.';
}

// Path: sendPage
class _Translations$sendPage$cs extends Translations$sendPage$en {
  _Translations$sendPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Výpočet kontrolního součtu (${curr} / ${n})';
  @override
  String get waiting => 'Čekání na příjemce';
  @override
  String get rejected => 'Příjemce žádost odmítl.';
  @override
  String get tooManyAttempts => 'Příliš mnoho pokusů o zadání PINu';
  @override
  String get busy => 'Příjemce právě vyřizuje jinou žádost.';
}

// Path: progressPage
class _Translations$progressPage$cs extends Translations$progressPage$en {
  _Translations$progressPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Soubory přijaty';
  @override
  String get sent => 'Soubory odeslány';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
    n,
    one: '${n} soubor',
    few: '${n} soubory',
    many: '${n} souboru',
    other: '${n} souborů',
  );
  @override
  String get retry => 'Zkusit znovu';
  @override
  String get titleSending => 'Odesílání souborů';
  @override
  String get titleReceiving => 'Přijímání souborů';
  @override
  String get savedToGallery => 'Uloženo ve Fotkách';
  @override
  late final _Translations$progressPage$total$cs total = _Translations$progressPage$total$cs._(_root);
  @override
  late final _Translations$progressPage$remainingTime$cs remainingTime = _Translations$progressPage$remainingTime$cs._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$cs extends Translations$webSharePage$en {
  _Translations$webSharePage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sdílet přes odkaz';
  @override
  String get loading => 'Příprava odkazu ke stažení';
  @override
  String get stopping => 'Ukončování sdílení přes odkaz';
  @override
  String get error => 'Odkaz ke stažení se nepodařilo připravit';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
    n,
    one: 'Otevřete tento odkaz v prohlížeči',
    few: 'V prohlížeči otevřete jeden z těchto odkazů',
    many: 'V prohlížeči otevřete jeden z těchto odkazů',
    other: 'V prohlížeči otevřete jeden z těchto odkazů',
  );
  @override
  String get requests => 'Žádosti';
  @override
  String get noRequests => 'Zatím žádné žádosti.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Automaticky přijímat žádosti';
  @override
  String get requirePin => 'Vyžadovat PIN';
  @override
  String pinHint({required Object pin}) => 'PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze používá certifikát podepsaný vlastním klíčem. Prohlížeč může požádat o jeho potvrzení.';
  @override
  String pendingRequests({required Object n}) => 'Čekající žádosti: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$cs extends Translations$webReceivePage$en {
  _Translations$webReceivePage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Přijmout přes odkaz';
}

// Path: aboutPage
class _Translations$aboutPage$cs extends Translations$aboutPage$en {
  _Translations$aboutPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'O aplikaci Kaze';
  @override
  List<String> get description => [
    'S Kaze můžete přenášet soubory, složky a text mezi zařízeními ve stejné místní síti. Nepotřebujete účet ani připojení k internetu.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Přispěvatelé';
  @override
  String get packagers => 'Správci balíčků';
  @override
  String get translators => 'Překladatelé';
  @override
  String get licenses => 'Licence otevřeného softwaru';
  @override
  String get diagnostics => 'Diagnostika';
  @override
  String get project => 'Kaze na GitHubu';
  @override
  String get credits => 'Poděkování projektu LocalSend';
}

// Path: donationPage
class _Translations$donationPage$cs extends Translations$donationPage$en {
  _Translations$donationPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Darovat';
  @override
  String get info => 'LocalSend je zdarma, open source a bez reklam. Pokud se vám aplikace líbí, můžete její vývoj podpořit darem.';
  @override
  String donate({required Object amount}) => 'Darovat ${amount}';
  @override
  String get thanks => 'Děkuji mnohokrát!';
  @override
  String get restore => 'Obnovit nákup';
}

// Path: diagnostics
class _Translations$diagnostics$cs extends Translations$diagnostics$en {
  _Translations$diagnostics$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Režim ladění';
  @override
  String get portableMode => 'Přenosný režim';
  @override
  String get executable => 'Cesta ke spustitelnému souboru';
  @override
  String get workingDirectory => 'Pracovní adresář';
  @override
  String get settingsPath => 'Soubor nastavení';
  @override
  String get arguments => 'Parametry spuštění';
  @override
  String get discovery => 'Vyhledávání zařízení';
  @override
  String get httpLogs => 'Protokoly HTTP';
  @override
  String get copyLogs => 'Kopírovat všechny protokoly';
  @override
  String get clearLogs => 'Vymazat protokoly';
  @override
  String get clearSettings => 'Vymazat nastavení';
  @override
  String get clearWarning => 'Odstraní se předvolby, oblíbená zařízení, historie a identita zařízení. Poté Kaze restartujte.';
  @override
  String get resetIdentity => 'Obnovit identitu zařízení';
  @override
  String get resetWarning => 'Kaze vytvoří tomuto zařízení novou identitu. Ostatní zařízení ji budou muset znovu ověřit.';
  @override
  String get fingerprint => 'Otisk certifikátu (SHA-256)';
  @override
  String get certificate => 'Certifikát';
  @override
  String get publicKey => 'Veřejný klíč';
}

// Path: changelogPage
class _Translations$changelogPage$cs extends Translations$changelogPage$en {
  _Translations$changelogPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Seznam změn se nepodařilo načíst.';
  @override
  String get translation => 'Překlady';
  @override
  String get mobile => 'Mobilní zařízení';
  @override
  String get desktop => 'Počítače';
  @override
  String get breaking => 'Nekompatibilní změna';
  @override
  String get other => 'Další změny';
  @override
  String get fixes => 'Opravy chyb';
  @override
  String get performance => 'Výkon';
  @override
  String get security => 'Zabezpečení';
  @override
  String get features => 'Nové funkce';
  @override
  String get title => 'Seznam změn';
  @override
  String get preview => 'Náhledová verze Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'V Průzkumníku souborů vyberte složku pro příjem další dávky souborů.',
      'Sdílejte obsah z aplikace pro Android nebo vyberte soubory v Kaze a odešlete je na více zařízení.',
      'Pokud to zdroj i cíl podporují, Kaze zachová původní čas poslední změny souboru.',
    ],
    '0.1.0-beta.1': [
      'Oblíbená zařízení zůstávají viditelná i bez připojení. Soubory se odešlou jen na vybraná zařízení, která jsou online.',
      'Při připojování přes IP adresu vyberte hvězdičku, abyste mohli zařízení zkontrolovat a přidat k oblíbeným.',
      'Na telefonu nebo tabletu klepněte na šipku vedle příjemce a změňte zařízení. Výběr souborů zůstane zachován.',
      'Pokud Kaze nedokáže otevřít některé sdílené soubory, upozorní vás. Ostatní soubory zůstanou připravené k odeslání.',
    ],
    '0.1.0-alpha.8': [
      'Klepnutím na ikonu zařízení nahoře na telefonu zobrazíte údaje o síti a můžete zapnout nebo vypnout příjem.',
      'Na obou zařízeních otevřete podrobnosti o tom druhém a zapněte „Synchronizovat schránku“. Přes volbu „Schránka“ odešlete text nebo podporované soubory a na druhém zařízení je vložte. Samotným zkopírováním se nic neodešle.',
      'Ve Windows můžete v nabídce příjmu zkontrolovat nebo zrušit volbu složky pro další dávku. Výchozí složka se nezmění.',
      'V historii otevřete přenos a podívejte se, které soubory dorazily. Zjistíte to i u zrušených nebo jen částečně dokončených přenosů.',
      'Pokud se přenos nezdaří, Kaze vysvětlí, co se stalo a jak dál postupovat.',
      'Stáhněte si samostatný nástroj Kaze CLI pro Windows, macOS nebo Linux a posílejte soubory, složky a text z terminálu.',
    ],
    '0.1.0-alpha.7': [
      'Na tabletu s jedním sloupcem vybíráte soubory a média nad seznamem zařízení. Nově nalezená zařízení v okolí se zobrazují pod ovládacími prvky.',
      'Při zobrazení ve dvou sloupcích klepnutím na řádek vyberete zařízení. Hvězdičkou spravujete oblíbené a tlačítkem informací zobrazíte podrobnosti.',
      'Na tabletu se dvěma sloupci klepněte na „Odeslat“ bez vybraného zařízení. V nabídce příjemců vyberte jedno nebo více zařízení, nebo ji zavřete a výběr souborů zůstane zachovaný.',
      'Po otočení tabletu zůstanou soubory i příjemci vybraní, i když máte otevřené oblíbené položky.',
    ],
    '0.1.0-alpha.6': [
      'Kliknutím na „Odeslat“ v počítači vyberete jedno nebo více zařízení. Pokud už máte vybráno, přenos začne ihned. Kaze si volbu zapamatuje pro příští dávku.',
      'V počítači vyberete zařízení kliknutím na jeho řádek. Hvězdička a tlačítko informací umožňují spravovat oblíbené nebo zobrazit podrobnosti beze změny výběru.',
      'Podrobnosti o zařízení, historie a nastavení používají stejné přechody mezi stránkami a respektují systémové omezení pohybu.',
      'Sledujte průběh přenosu každého souboru. Po zavření výsledků zůstane zachován i dosud neodeslaný výběr.',
      'Otevřete přenos v historii a prohlédněte si jeho soubory. Starší záznamy o příjmu bez čísla dávky se zobrazují samostatně.',
      'Na Androidu můžete ukládat přijaté soubory do systémové složky Stažené soubory. U fotek sdílených z galerie se zachová čas poslední změny, pokud je k dispozici.',
      'Ze sdíleného odkazu můžete stáhnout vybrané soubory nebo celou dávku v archivu ZIP.',
      'Chcete-li stáhnout menší aktualizaci, vyberte balíček APK pro své zařízení s Androidem.',
    ],
    '0.1.0-alpha.5': [
      'Na počítači i telefonu najdete novou ikonu s burundukem.',
      'Vyzkoušejte novou kaštanovou paletu ve světlém i tmavém režimu. Místo systémových nebo vlastních barev vyberte v nabídce Nastavení → Barva možnost Kaze.',
      'Na Androidu se burunduk objeví i na tematických ikonách, v rychlém nastavení a v oznámeních o přenosu.',
      'Na macOS se z ikony v Docku odstraní poslední výsledek, jakmile zavřete přenos nebo spustíte nový.',
    ],
    '0.1.0-alpha.4': [
      'Na telefonu na šířku uvidíte soubory a zařízení v okolí vedle sebe. Tlačítko pro odeslání zůstane po ruce i při posouvání seznamu souborů.',
      'Po otočení tabletu nebo změně velikosti rozděleného zobrazení zůstanou soubory i zařízení vybrané. V širokých oknech se zobrazí dva sloupce.',
      'Fotkami sdílenými z Androidu můžete procházet, zatímco se na pozadí načítají miniatury.',
      'Při zavírání panelu sdílení už neproblikne jiné zařízení ani prázdná obrazovka Kaze.',
      'Při kontrole příchozích souborů se i dlouhé názvy vejdou na jeden řádek.',
    ],
    '0.1.0-alpha.3': [
      'Na obrazovce přenosu můžete sledovat průběh a z řádku zařízení otevřít cílovou složku.',
      'Příchozí soubory, zprávy a odkazy můžete zkontrolovat přímo na obrazovce přenosu. Potom se vrátíte k předchozímu výběru.',
      'Při sdílení z jiné aplikace na Androidu zůstane původní aplikace viditelná za panelem Kaze.',
      'V Průzkumníku souborů najdete Kaze v nabídce „Odeslat“.',
    ],
    '0.1.0-alpha.2': [
      'I po změně velikosti, maximalizaci nebo obnovení okna v počítači uvidíte zařízení v okolí a vybrané soubory vedle sebe.',
      'V nastavení zapněte „Pamatovat si velikost a polohu okna“. Kaze se příště otevře v poslední velikosti běžného okna.',
    ],
    '0.1.0-alpha.1': [
      'Posílejte soubory z počítače nebo vyberte složku pro další dávku příchozích souborů.',
      'Sdílejte obsah z aplikace v telefonu, zkontrolujte výběr a zvolte jedno nebo více zařízení.',
      'Původní čas poslední změny se zachová, pokud to zdroj i cíl podporují.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$cs extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Co je nového ve verzi ${version}';
  @override
  late final _Translations$whatsNewPage$changes$cs changes = _Translations$whatsNewPage$changes$cs._(_root);
}

// Path: dialogs
class _Translations$dialogs$cs extends Translations$dialogs$en {
  _Translations$dialogs$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$cs addFile = _Translations$dialogs$addFile$cs._(_root);
  @override
  late final _Translations$dialogs$openFile$cs openFile = _Translations$dialogs$openFile$cs._(_root);
  @override
  late final _Translations$dialogs$addressInput$cs addressInput = _Translations$dialogs$addressInput$cs._(_root);
  @override
  late final _Translations$dialogs$cancelSession$cs cancelSession = _Translations$dialogs$cancelSession$cs._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$cs cannotOpenFile = _Translations$dialogs$cannotOpenFile$cs._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$cs encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$cs._(_root);
  @override
  late final _Translations$dialogs$errorDialog$cs errorDialog = _Translations$dialogs$errorDialog$cs._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$cs favoriteDialog = _Translations$dialogs$favoriteDialog$cs._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$cs favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$cs._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$cs favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$cs._(_root);
  @override
  late final _Translations$dialogs$fileInfo$cs fileInfo = _Translations$dialogs$fileInfo$cs._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$cs fileNameInput = _Translations$dialogs$fileNameInput$cs._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$cs historyClearDialog = _Translations$dialogs$historyClearDialog$cs._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$cs localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$cs._(_root);
  @override
  late final _Translations$dialogs$messageInput$cs messageInput = _Translations$dialogs$messageInput$cs._(_root);
  @override
  late final _Translations$dialogs$noFiles$cs noFiles = _Translations$dialogs$noFiles$cs._(_root);
  @override
  late final _Translations$dialogs$noPermission$cs noPermission = _Translations$dialogs$noPermission$cs._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$cs notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$cs._(_root);
  @override
  late final _Translations$dialogs$qr$cs qr = _Translations$dialogs$qr$cs._(_root);
  @override
  late final _Translations$dialogs$quickActions$cs quickActions = _Translations$dialogs$quickActions$cs._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$cs quickSaveNotice = _Translations$dialogs$quickSaveNotice$cs._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$cs quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$cs._(_root);
  @override
  late final _Translations$dialogs$pin$cs pin = _Translations$dialogs$pin$cs._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$cs sendModeHelp = _Translations$dialogs$sendModeHelp$cs._(_root);
  @override
  late final _Translations$dialogs$zoom$cs zoom = _Translations$dialogs$zoom$cs._(_root);
}

// Path: sanitization
class _Translations$sanitization$cs extends Translations$sanitization$en {
  _Translations$sanitization$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Název souboru nemůže být prázdný';
  @override
  String get invalid => 'Název souboru obsahuje neplatné znaky';
}

// Path: tray
class _Translations$tray$cs extends Translations$tray$en {
  _Translations$tray$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Ukončit Kaze';
  @override
  String get closeWindows => 'Ukončit';
}

// Path: web
class _Translations$web$cs extends Translations$web$en {
  _Translations$web$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Zadat PIN';
  @override
  String get invalidPin => 'Neplatný PIN';
  @override
  String get tooManyAttempts => 'Příliš mnoho pokusů';
  @override
  String get rejected => 'Odmítnuto';
  @override
  String get files => 'Soubory';
  @override
  String get fileName => 'Název souboru';
  @override
  String get size => 'Velikost';
}

// Path: assetPicker
class _Translations$assetPicker$cs extends Translations$assetPicker$en {
  _Translations$assetPicker$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Potvrdit';
  @override
  String get cancel => 'Zrušit';
  @override
  String get edit => 'Upravit';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Načtení se nezdařilo';
  @override
  String get original => 'Originál';
  @override
  String get preview => 'Náhled';
  @override
  String get select => 'Vybrat';
  @override
  String get emptyList => 'Prázdný seznam';
  @override
  String get unSupportedAssetType => 'Nepodporovaný typ souboru.';
  @override
  String get unableToAccessAll => 'Nelze získat přístup ke všem souborům v zařízení';
  @override
  String get viewingLimitedAssetsTip => 'Zobrazí se jen soubory a alba, ke kterým má aplikace přístup.';
  @override
  String get changeAccessibleLimitedAssets => 'Klepnutím změníte výběr přístupných souborů';
  @override
  String get accessAllTip =>
      'Aplikace má přístup pouze k některým souborům v zařízení. Přejděte do nastavení systému a povolte aplikaci přístup ke všem médiím v zařízení.';
  @override
  String get goToSystemSettings => 'Přejít do nastavení systému';
  @override
  String get accessLimitedAssets => 'Pokračovat s omezeným přístupem';
  @override
  String get accessiblePathName => 'Přístupné soubory';
  @override
  String get sTypeAudioLabel => 'Zvuk';
  @override
  String get sTypeImageLabel => 'Obrázek';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Ostatní média';
  @override
  String get sActionPlayHint => 'přehrát';
  @override
  String get sActionPreviewHint => 'náhled';
  @override
  String get sActionSelectHint => 'vybrat';
  @override
  String get sActionSwitchPathLabel => 'změnit cestu';
  @override
  String get sActionUseCameraHint => 'použít fotoaparát';
  @override
  String get sNameDurationLabel => 'doba trvání';
  @override
  String get sUnitAssetCountLabel => 'počet';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$cs extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Název zařízení:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$cs extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Vždy se zeptat';
  @override
  String get favorites => 'Jen oblíbená zařízení';
  @override
  String get on => 'Všechna zařízení';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$cs extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Vybrat obsah';
  @override
  String get contentHint => 'Soubory, složky, fotky nebo text';
  @override
  String get receiverOff => 'Příjem je vypnutý';
  @override
  String get stoppingReceiver => 'Vypínání příjmu';
  @override
  String get receiverInUse => 'Příjem můžete změnit po dokončení přenosů a sdílení.';
  @override
  String get receiverChanged => 'Stav příjmu se změnil. Zkontrolujte ho a zkuste to znovu.';
  @override
  String get receiverStopFailed => 'Vypnutí příjmu se nepodařilo potvrdit.';
  @override
  String selected({required Object n}) => 'Vybráno: ${n}';
  @override
  String get clear => 'Vymazat';
  @override
  String get cleared => 'Výběr byl vymazán';
  @override
  String get undo => 'Zpět';
  @override
  String get newDevice => 'Přidat zařízení';
  @override
  String get to => 'Příjemci';
  @override
  String several({required Object n}) => 'Odeslat na ${n} zařízení';
  @override
  String get link => 'Odkaz';
  @override
  String get browse => 'Procházet soubory';
  @override
  String get browseHint => 'V systémovém dialogu můžete vybrat více souborů';
  @override
  String get folder => 'Vybrat složku';
  @override
  String get folderHint => 'Zahrnout soubory z podsložek';
  @override
  String get emptyFolder => 'Ve složce nejsou žádné soubory k odeslání.';
  @override
  String get receive => 'Přijmout soubory?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$cs extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Připraveno k odeslání';
  @override
  String get empty => 'Zatím není nic vybráno';
  @override
  String pasteHint({required Object shortcut}) => 'Stisknutím ${shortcut} vložíte soubory, obrázky nebo text';
  @override
  String get remove => 'Odebrat z výběru';
  @override
  String get clear => 'Vymazat výběr';
  @override
  String get title => 'Výběr';
  @override
  String files({required Object files}) => 'Vybráno souborů: ${files}';
  @override
  String size({required Object size}) => 'Velikost: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$cs extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Fotoaparát';
  @override
  String get albums => 'Alba';
  @override
  String get images => 'Obrázky';
  @override
  String get audio => 'Zvuk';
  @override
  String get videos => 'Videa';
  @override
  String get otherFiles => 'Další soubory';
  @override
  String get file => 'Soubor';
  @override
  String get folder => 'Složka';
  @override
  String get media => 'Média';
  @override
  String get text => 'Text';
  @override
  String get app => 'Aplikace';
  @override
  String get clipboard => 'Schránka';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$cs extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Jediný příjemce';
  @override
  String get multiple => 'Více příjemců';
  @override
  String get link => 'Sdílet přes odkaz';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$cs extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Obecné';
  @override
  String get brightness => 'Motiv';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$cs brightnessOptions = _Translations$settingsTab$general$brightnessOptions$cs._(
    _root,
  );
  @override
  String get color => 'Barva';
  @override
  late final _Translations$settingsTab$general$colorOptions$cs colorOptions = _Translations$settingsTab$general$colorOptions$cs._(_root);
  @override
  String get language => 'Jazyk';
  @override
  late final _Translations$settingsTab$general$languageOptions$cs languageOptions = _Translations$settingsTab$general$languageOptions$cs._(_root);
  @override
  String get saveWindowPlacement => 'Při ukončení uložit umístění okna';
  @override
  String get saveWindowPlacementWindows => 'Pamatovat si velikost a polohu okna';
  @override
  String get alwaysOnTop => 'Vždy navrchu';
  @override
  String get alwaysOnTopUnavailable => 'Není podporováno ve Waylandu';
  @override
  String get minimizeToTray => 'Při zavření skrýt do oznamovací oblasti nebo řádku nabídek';
  @override
  String get launchAtStartup => 'Automatické spuštění po přihlášení';
  @override
  String get launchMinimized => 'Při automatickém spuštění skrýt okno';
  @override
  String get showInContextMenu => 'Zobrazit Kaze v nabídkách Průzkumníka souborů';
  @override
  String get contextMenuHint =>
      'Klikněte pravým tlačítkem na soubory a zvolte Odeslat → Kaze. Kliknutím pravým tlačítkem na prázdné místo ve složce ji zvolíte pro příjem.';
  @override
  String get softwareRendering => 'Softwarové vykreslování';
  @override
  String get softwareRenderingDescription =>
      'Použijte, pokud okno zůstává prázdné, má grafické chyby nebo se při spuštění zavře. Projeví se po restartu.';
  @override
  String get animations => 'Animace';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$cs extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Příjem';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Automaticky dokončit přenos';
  @override
  String get destination => 'Uložit do složky';
  @override
  String get downloads => 'Stažené soubory';
  @override
  String get saveToGallery => 'Ukládat média do galerie';
  @override
  String get saveToHistory => 'Ukládat do historie';
  @override
  String get verifyChecksums => 'Ověřovat kontrolní součty při přijímání souborů';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$cs extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odesílání';
  @override
  String get shareViaLinkAutoAccept => 'Při sdílení přes odkaz automaticky přijímat žádosti';
  @override
  String get createChecksums => 'Vytvářet kontrolní součty při odesílání souborů';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$cs extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Síť';
  @override
  String get needRestart => 'Změny se projeví po restartování příjmu';
  @override
  String get server => 'Příjem souborů';
  @override
  String get alias => 'Název zařízení';
  @override
  String get deviceType => 'Typ zařízení';
  @override
  late final _Translations$settingsTab$network$deviceTypes$cs deviceTypes = _Translations$settingsTab$network$deviceTypes$cs._(_root);
  @override
  String get deviceModel => 'Model zařízení';
  @override
  String get port => 'Port';
  @override
  String get network => 'Síť';
  @override
  late final _Translations$settingsTab$network$networkOptions$cs networkOptions = _Translations$settingsTab$network$networkOptions$cs._(_root);
  @override
  String get discoveryTimeout => 'Časový limit vyhledávání (ms)';
  @override
  String get invalidTimeout => 'Zadejte kladný celý počet milisekund.';
  @override
  String get useSystemName => 'Použít název systému';
  @override
  String get generateRandomAlias => 'Vygenerovat název zařízení';
  @override
  String portWarning({required Object defaultPort}) => 'Při použití vlastního portu vás ostatní zařízení nemusí najít. Výchozí port: ${defaultPort}.';
  @override
  String get encryption => 'Šifrování';
  @override
  String get multicastGroup => 'Adresa vícesměrového vysílání';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Při použití vlastní adresy vícesměrového vysílání vás ostatní zařízení nemusí najít. Výchozí adresa: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$cs extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ostatní';
  @override
  String get support => 'Podpořit LocalSend';
  @override
  String get donate => 'Darovat';
  @override
  String get privacyPolicy => 'Zásady ochrany osobních údajů';
  @override
  String get termsOfUse => 'Podmínky použití';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$cs extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Akci nelze dokončit. Zkontrolujte oprávnění nebo ručně ověřte nastavení brány firewall.';
  @override
  String confirm({required Object port}) =>
      'Tato pravidla povolí příchozí připojení TCP a UDP na portu ${port} ve všech síťových profilech. Windows požádá o oprávnění správce.';
  @override
  String get preview => 'Zobrazit příkazy brány firewall';
  @override
  String get symptom => 'Odesílání funguje, příjem ne';
  @override
  String solution({required Object port}) => 'Ověřte, že brána firewall povoluje aplikaci Kaze příchozí připojení TCP a UDP na portu ${port}.';
  @override
  String get openFirewall => 'Otevřít nastavení brány firewall';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$cs extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Zařízení nelze najít';
  @override
  String get solution =>
      'Připojte obě zařízení ke stejné místní síti. Porovnejte port, adresu vícesměrového vysílání a nastavení šifrování. V seznamu zařízení se také můžete připojit přes IP adresu.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$cs extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ani jedno zařízení se nemůže připojit';
  @override
  String get solution =>
      'Ověřte, že je na obou zařízeních zapnutý příjem. Některé sítě pro hosty zařízení vzájemně izolují. Zkuste síť, která umožňuje komunikaci mezi zařízeními.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$cs extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Otevřít soubor';
  @override
  String get showInFolder => 'Zobrazit ve složce';
  @override
  String get info => 'Informace';
  @override
  String get deleteFromHistory => 'Smazat z historie';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$cs extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Název';
  @override
  String get version => 'Verze';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$cs extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Podrobnosti připojení';
  @override
  String get copy => 'Kopírovat adresu a port';
  @override
  String get encrypted => 'Šifrované připojení';
  @override
  String get unencrypted => 'Nešifrované připojení';
  @override
  String get mixed => 'Některé adresy nepoužívají šifrování';
  @override
  String get unavailable => 'Žádná místní adresa není dostupná';
  @override
  String get you => 'Vy';
  @override
  String get outgoing => 'Z tohoto zařízení';
  @override
  String get incoming => 'Z druhého zařízení';
  @override
  String get unreachable => 'K žádné adrese se nelze připojit';
  @override
  String get works => 'Funguje';
  @override
  String get notTested => 'Netestováno';
  @override
  String get failed => 'Selhalo';
  @override
  String get notSeen => 'Nezaznamenáno';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$cs extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Historie připojení';
  @override
  String get empty => 'Zatím nebylo zaznamenáno žádné připojení.';
  @override
  String get refresh => 'Aktualizovat historii';
  @override
  String get copy => 'Kopírovat historii připojení';
  @override
  String outbound({required Object protocol, required Object host}) => 'Připojeno přes ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Nelze se připojit přes ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Druhé zařízení se připojilo přes ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Přijato oznámení vícesměrového vysílání (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$cs extends Translations$progressPage$total$en {
  _Translations$progressPage$total$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$cs title = _Translations$progressPage$total$title$cs._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Soubory: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Velikost: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Rychlost: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$cs extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('cs'))(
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
class _Translations$whatsNewPage$changes$cs extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$cs v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$cs._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$cs extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Přidat do výběru';
  @override
  String get content => 'Co chcete přidat?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$cs extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Otevřít soubor';
  @override
  String get content => 'Chcete otevřít přijatý soubor?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$cs extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Připojit se k zařízení';
  @override
  String get hashtag => 'Kód #';
  @override
  String get ip => 'IP adresa';
  @override
  String get recentlyUsed => 'Nedávno použité: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$cs extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zastavit přenos?';
  @override
  String get content => 'Soubory, které se nestihly přenést celé, bude nutné odeslat znovu.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$cs extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nelze otevřít soubor';
  @override
  String content({required Object file}) => 'Zkontrolujte, zda soubor „${file}“ nebyl přesunut, přejmenován nebo odstraněn.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$cs extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Šifrování zakázáno';
  @override
  String get content => 'Když je šifrování vypnuté, přenosy používají nešifrované připojení HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$cs extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$cs extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oblíbené';
  @override
  String get noFavorites => 'Zatím nemáte žádná oblíbená zařízení.';
  @override
  String get addFavorite => 'Přidat';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$cs extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Odebrat z oblíbených';
  @override
  String content({required Object name}) => 'Odebrat zařízení „${name}“ z oblíbených?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$cs extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Zařízení už je v oblíbených. Uložením aktualizujete jeho údaje.';
  @override
  String get titleAdd => 'Přidat k oblíbeným';
  @override
  String get titleEdit => 'Upravit oblíbené zařízení';
  @override
  String get name => 'Název zařízení';
  @override
  String get auto => '(automaticky)';
  @override
  String get ip => 'IP adresa';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Zadejte celé číslo od 1 do 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$cs extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informace o souboru';
  @override
  String get fileName => 'Název souboru:';
  @override
  String get path => 'Cesta:';
  @override
  String get size => 'Velikost:';
  @override
  String get sender => 'Odesílatel:';
  @override
  String get time => 'Čas:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$cs extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Přejmenovat soubor';
  @override
  String original({required Object original}) => 'Původní: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$cs extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Smazat historii';
  @override
  String get content => 'Opravdu chcete smazat celou historii?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$cs extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nastavení nelze otevřít. Zkontrolujte oprávnění aplikace Kaze ručně.';
  @override
  String get title => 'Povolit přístup k místní síti';
  @override
  String get description => 'Aby Kaze mohl vyhledávat zařízení v okolí a přenášet soubory, povolte mu v nastavení systému přístup k místní síti.';
  @override
  String get gotoSettings => 'Otevřít nastavení';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$cs extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Napište zprávu';
  @override
  String get multiline => 'Více řádků';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$cs extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Žádný soubor nevybrán';
  @override
  String get content => 'Vyberte alespoň jeden soubor.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$cs extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Žádné oprávnění';
  @override
  String get content => 'Přístup byl odepřen. Zkontrolujte oprávnění aplikace Kaze v nastavení.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$cs extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Není k dispozici';
  @override
  String get content => 'Tato funkce je dostupná pouze na:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$cs extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR kód';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$cs extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hromadné přejmenování';
  @override
  String get counter => 'Číslování';
  @override
  String get prefix => 'Předpona názvu';
  @override
  String get padZero => 'Doplnit nuly na začátek';
  @override
  String get sortBeforeCount => 'Nejdřív seřadit podle názvu';
  @override
  String get random => 'Náhodně';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$cs extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Kdokoliv v této síti vám může posílat soubory bez vašeho potvrzení.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$cs extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze automaticky přijme soubory z oblíbených zařízení.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$cs extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Tento PIN bude potřeba k otevření odkazu ke stažení.';
  @override
  String get receiveHint => 'Kdo chce na toto zařízení posílat soubory, musí zadat tento PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Nesprávný PIN. Zkuste to znovu.';
  @override
  String get setTitle => 'Nastavit PIN';
  @override
  String get title => 'Zadat PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$cs extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Režimy odesílání';
  @override
  String get single => 'Odešle soubory na jedno zařízení a po dokončení přenosu vymaže výběr.';
  @override
  String get multiple => 'Ponechá výběr, abyste ho mohli odeslat i na další zařízení.';
  @override
  String get link => 'Sdílejte odkaz, aby si lidé ve stejné síti mohli vybrané soubory stáhnout v prohlížeči.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$cs extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zvětšit odkaz';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$cs extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Podle systému';
  @override
  String get dark => 'Tmavý';
  @override
  String get light => 'Světlý';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$cs extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Podle systému';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Vlastní';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$cs extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Podle systému';
  @override
  String get search => 'Hledat jazyk';
  @override
  String get noResults => 'Žádný jazyk neodpovídá hledání';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$cs extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobilní zařízení';
  @override
  String get desktop => 'Počítač';
  @override
  String get web => 'Prohlížeč';
  @override
  String get headless => 'Příkazový řádek';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$cs extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Vše';
  @override
  String get filtered => 'Filtrované';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$cs extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Celkový průběh (${time})';
  @override
  String get finishedError => 'Dokončeno s chybou';
  @override
  String get canceledSender => 'Zrušeno odesílatelem';
  @override
  String get canceledReceiver => 'Zrušeno příjemcem';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$cs extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$cs._(TranslationsCs root) : this._root = root, super.internal(root);

  final TranslationsCs _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Šifrování již nezpomaluje přenosy. Pokud jste je dříve vypnuli, bylo na tomto zařízení znovu zapnuto.',
    'Požadavky od oblíbených zařízení jsou nyní přijímány automaticky. Tato funkce je ve výchozím nastavení zapnutá a lze ji v nastavení vypnout.',
    'Na Androidu přenosy pokračují, i když je aplikace na pozadí nebo je obrazovka vypnutá. Na iOS musí aplikace stále zůstat v popředí.',
  ];
}
