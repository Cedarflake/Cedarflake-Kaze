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
class TranslationsHu extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsHu({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.hu,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <hu>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsHu _root = this; // ignore: unused_field

  @override
  TranslationsHu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHu(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$hu safety = _Translations$safety$hu._(_root);
  @override
  late final _Translations$failures$hu failures = _Translations$failures$hu._(_root);
  @override
  late final _Translations$general$hu general = _Translations$general$hu._(_root);
  @override
  late final _Translations$receiveTab$hu receiveTab = _Translations$receiveTab$hu._(_root);
  @override
  late final _Translations$favoriteDevices$hu favoriteDevices = _Translations$favoriteDevices$hu._(_root);
  @override
  late final _Translations$sendTab$hu sendTab = _Translations$sendTab$hu._(_root);
  @override
  late final _Translations$settingsTab$hu settingsTab = _Translations$settingsTab$hu._(_root);
  @override
  late final _Translations$troubleshootPage$hu troubleshootPage = _Translations$troubleshootPage$hu._(_root);
  @override
  late final _Translations$networkInterfacesPage$hu networkInterfacesPage = _Translations$networkInterfacesPage$hu._(_root);
  @override
  late final _Translations$receiveHistoryPage$hu receiveHistoryPage = _Translations$receiveHistoryPage$hu._(_root);
  @override
  late final _Translations$apkPickerPage$hu apkPickerPage = _Translations$apkPickerPage$hu._(_root);
  @override
  late final _Translations$deviceDetailsPage$hu deviceDetailsPage = _Translations$deviceDetailsPage$hu._(_root);
  @override
  late final _Translations$verifyPage$hu verifyPage = _Translations$verifyPage$hu._(_root);
  @override
  late final _Translations$receivePage$hu receivePage = _Translations$receivePage$hu._(_root);
  @override
  late final _Translations$receiveOptionsPage$hu receiveOptionsPage = _Translations$receiveOptionsPage$hu._(_root);
  @override
  late final _Translations$sendPage$hu sendPage = _Translations$sendPage$hu._(_root);
  @override
  late final _Translations$progressPage$hu progressPage = _Translations$progressPage$hu._(_root);
  @override
  late final _Translations$webSharePage$hu webSharePage = _Translations$webSharePage$hu._(_root);
  @override
  late final _Translations$webReceivePage$hu webReceivePage = _Translations$webReceivePage$hu._(_root);
  @override
  late final _Translations$aboutPage$hu aboutPage = _Translations$aboutPage$hu._(_root);
  @override
  late final _Translations$donationPage$hu donationPage = _Translations$donationPage$hu._(_root);
  @override
  late final _Translations$diagnostics$hu diagnostics = _Translations$diagnostics$hu._(_root);
  @override
  late final _Translations$changelogPage$hu changelogPage = _Translations$changelogPage$hu._(_root);
  @override
  late final _Translations$whatsNewPage$hu whatsNewPage = _Translations$whatsNewPage$hu._(_root);
  @override
  late final _Translations$dialogs$hu dialogs = _Translations$dialogs$hu._(_root);
  @override
  late final _Translations$sanitization$hu sanitization = _Translations$sanitization$hu._(_root);
  @override
  late final _Translations$tray$hu tray = _Translations$tray$hu._(_root);
  @override
  late final _Translations$web$hu web = _Translations$web$hu._(_root);
  @override
  late final _Translations$assetPicker$hu assetPicker = _Translations$assetPicker$hu._(_root);
}

// Path: safety
class _Translations$safety$hu extends Translations$safety$en {
  _Translations$safety$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Nem ellenőrzött eszköz';
  @override
  String get review => 'Fogadás előtt ellenőrizze a forrást';
  @override
  String get manual => 'Megnyitás a fájlkezelőben';
  @override
  String get manualHint => 'A Kaze mentette a fájlt, de nem indítja el. Megnyitás előtt ellenőrizze a fájl nevét és forrását.';
}

// Path: failures
class _Translations$failures$hu extends Translations$failures$en {
  _Translations$failures$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Nem sikerült frissíteni az előzményeket. Próbálja újra.';
  @override
  String get deviceName => 'Nem sikerült lekérni az eszköz nevét. Adjon meg egy nevet, vagy generáljon újat.';
  @override
  String get setting => 'Nem sikerült menteni a beállítást. Próbálja újra.';
  @override
  String get pinLimit => 'Kérje meg a címzettet, hogy ellenőrizze a PIN-kódot, és indítsa újra a fogadást. Ezután próbálja újra a küldést.';
  @override
  String get clipboardRead => 'Nem sikerült beolvasni a vágólap tartalmát. Másolja újra az elemet, majd próbálja ismét.';
  @override
  String get clipboardWrite => 'Nem sikerült frissíteni a vágólapot';
  @override
  String get clipboardWriteHint => 'A tartalom megérkezett a Kaze alkalmazásba. Másolja ki közvetlenül az átvitelből.';
  @override
  String get clipboardRevoked => 'A vágólap szinkronizálása ezzel az eszközzel ki van kapcsolva. A szokásos küldéshez indítson új átvitelt.';
  @override
  String get clipboardMissing => 'A másolt fájl már nem érhető el. Másolja újra.';
  @override
  String get unreachable => 'A fogadó eszköz nem érhető el';
  @override
  String get unreachableHint =>
      'Csatlakoztassa mindkét eszközt ugyanahhoz a hálózathoz. A másik eszközön nyissa meg a Kaze alkalmazást, és kapcsolja be a fogadást.';
  @override
  String get address => 'Az eszköz nem érhető el';
  @override
  String get addressHint => 'Ellenőrizze a címet és a portot, valamint azt, hogy a másik eszközön be van-e kapcsolva a fogadás.';
  @override
  String get localAddress => 'Ez a cím ehhez az eszközhöz tartozik';
  @override
  String get localAddressHint => 'Adja meg annak az eszköznek a címét, amelyhez csatlakozni szeretne.';
  @override
  String get identity => 'Nem sikerült ellenőrizni az eszköz azonosítóját';
  @override
  String get identityHint => 'Egyeztesse az eszköz adatait a másik féllel, majd válassza ki újra az eszközt.';
  @override
  String get timeout => 'A kapcsolódási időkorlát lejárt';
  @override
  String get timeoutHint => 'Ellenőrizze a kapcsolatot mindkét eszközön, majd próbálja újra.';
  @override
  String get interrupted => 'Az átvitel megszakadt';
  @override
  String get interruptedHint => 'Ellenőrizze, mely fájlok érkeztek meg. A kapcsolat helyreállása után a küldő újraküldheti a hiányzó fájlokat.';
  @override
  String get busy => 'Az előző átvitel még nem zárult le';
  @override
  String get busyHint => 'Próbálja újra egy kis idő múlva.';
  @override
  String get expired => 'A kérés lejárt';
  @override
  String get expiredHint => 'Kérje meg a küldőt, hogy küldje el újra a fájlokat.';
  @override
  String get checksum => 'A fájl ellenőrzése sikertelen';
  @override
  String get checksumHint => 'A fogadott adatok eltérnek az eredeti fájltól. Próbálja újra az átvitelt.';
  @override
  String get storage => 'Nincs elég tárhely';
  @override
  String get storageHint => 'Szabadítson fel helyet, vagy válasszon másik mappát. Ezután kérje meg a küldőt, hogy küldje el újra a hiányzó fájlokat.';
  @override
  String get save => 'Nem sikerült menteni a fájlt';
  @override
  String get saveHint => 'Ellenőrizze a célmappát és az írási jogosultságot, majd kérje meg a küldőt, hogy próbálja újra.';
  @override
  String get unreadable => 'A fájl nem olvasható';
  @override
  String get unreadableHint => 'Ellenőrizze, hogy a fájl még a helyén van-e, majd válassza ki újra.';
  @override
  String get send => 'Nem sikerült befejezni a küldést';
  @override
  String get sendHint => 'Ellenőrizze a kijelölt fájlokat és a fogadó eszközt, majd próbálja újra.';
  @override
  String get receive => 'Nem sikerült befejezni a fogadást';
  @override
  String get receiveHint => 'Ellenőrizze a célmappát és a hálózati kapcsolatot, majd kérje meg a küldőt, hogy próbálja újra.';
  @override
  String get notSent => 'Nincs elküldve';
  @override
  String get notReceived => 'Nem érkezett meg';
  @override
  String get unconfirmed => 'A kézbesítés nincs megerősítve';
  @override
  String get unconfirmedHint => 'Újraküldés előtt ellenőrizze, hogy a fájlok megérkeztek-e a másik eszközre.';
  @override
  String get startup => 'A Kaze nem indult el';
  @override
  String get startupHint => 'Zárja be, majd nyissa meg újra a Kaze alkalmazást.';
  @override
  String get receiver => 'Nem sikerült elindítani a fogadást. Ellenőrizze a hálózat és a port beállításait, majd próbálja újra.';
  @override
  String get folder => 'Nem sikerült megnyitni a mappát. Ellenőrizze, hogy még a helyén van-e.';
  @override
  String get gallery => 'Nem sikerült megnyitni a fotókat. A mentett elemeket a galériában tekintheti meg.';
  @override
  String get destination => 'Ebbe a mappába nem lehet menteni. Válasszon másikat.';
  @override
  String get copy => 'Nem sikerült a vágólapra másolni. Próbálja újra.';
  @override
  String get openLink => 'Nem sikerült megnyitni a hivatkozást. Ellenőrizze a címet, vagy másolja be a böngészőbe.';
  @override
  String get logs => 'Nem sikerült betölteni a kapcsolati előzményeket';
  @override
  String get refreshLogs => 'A frissítés sikertelen. A korábbi bejegyzések láthatók.';
  @override
  String get shareLink => 'Ellenőrizze a hálózatot és azt, hogy be van-e kapcsolva a fogadás. Ezután próbálja újra.';
  @override
  String get share => 'Nem sikerült megosztani az elemeket. Válassza ki újra a fájlokat vagy az eszközt.';
  @override
  String get favorite => 'Nem sikerült frissíteni a kedvenceket. Próbálja újra.';
  @override
  String get nickname => 'Nem sikerült menteni a becenevet. Próbálja újra.';
  @override
  String get summary => 'Az átvitel nem fejeződött be';
}

// Path: general
class _Translations$general$hu extends Translations$general$en {
  _Translations$general$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Elfogadás';
  @override
  String get accepted => 'Elfogadva';
  @override
  String get add => 'Hozzáadás';
  @override
  String get advanced => 'Haladó';
  @override
  String get cancel => 'Mégse';
  @override
  String get close => 'Bezárás';
  @override
  String get confirm => 'Megerősítés';
  @override
  String get continueStr => 'Folytatás';
  @override
  String get copy => 'Másolás';
  @override
  String get copiedToClipboard => 'Másolva a vágólapra';
  @override
  String get decline => 'Elutasítás';
  @override
  String get done => 'Kész';
  @override
  String get delete => 'Törlés';
  @override
  String get edit => 'Szerkesztés';
  @override
  String get error => 'Hiba';
  @override
  String get example => 'Példa';
  @override
  String get files => 'Fájlok';
  @override
  String get finished => 'Befejezve';
  @override
  String get hide => 'Elrejtés';
  @override
  String get off => 'Ki';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'Be';
  @override
  String get online => 'Online';
  @override
  String get open => 'Megnyitás';
  @override
  String get queue => 'Sorban áll';
  @override
  String get quickSave => 'Automatikus mentés';
  @override
  String get quickSaveFromFavorites => 'Automatikus mentés a kedvencektől';
  @override
  String get renamed => 'Átnevezve';
  @override
  String get reset => 'Módosítások visszavonása';
  @override
  String get restart => 'Újraindítás';
  @override
  String get settings => 'Beállítások';
  @override
  String get skipped => 'Kihagyva';
  @override
  String get start => 'Indítás';
  @override
  String get stop => 'Leállítás';
  @override
  String get save => 'Mentés';
  @override
  String get unchanged => 'Változatlan';
  @override
  String get unknown => 'Ismeretlen';
  @override
  String get noItemInClipboard => 'A vágólap üres.';
}

// Path: receiveTab
class _Translations$receiveTab$hu extends Translations$receiveTab$en {
  _Translations$receiveTab$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fogadás';
  @override
  late final _Translations$receiveTab$infoBox$hu infoBox = _Translations$receiveTab$infoBox$hu._(_root);
  @override
  late final _Translations$receiveTab$quickSave$hu quickSave = _Translations$receiveTab$quickSave$hu._(_root);
  @override
  String get link => 'Fogadás hivatkozással';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$hu extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Kedvencek';
  @override
  String get other => 'Más eszközök';
  @override
  String get missing => 'Nem található';
  @override
  String offlineGroup({required Object n}) => 'Nem elérhető kedvencek (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Nem sikerült ${n} eszközhöz csatlakozni';
  @override
  String get reconnect => 'Újracsatlakozás';
  @override
  String get refresh => 'Nem elérhető kedvencek újbóli keresése';
  @override
  String get remembered => 'Újracsatlakozáskor a Kaze ismét kijelöli az eszközt';
  @override
  String get connect => 'Csatlakozás';
  @override
  String get save => 'Kedvencekhez is';
  @override
  String get update => 'Frissítés és kijelölés';
  @override
  String get removeFavorite => 'Eltávolítás a kedvencek közül';
  @override
  String get ipRequired => 'Adjon meg egy IP-címet.';
  @override
  String get sticky => 'Újracsatlakozáskor a Kaze akkor is ellenőrzi, hogy ugyanarról az eszközről van-e szó, ha a cím megváltozott.';
  @override
  String get fullAddress => 'Teljes IP-cím megadása';
  @override
  String get shortAddress => 'Csak az utolsó szám megadása';
  @override
  String get editAddress => 'Cím szerkesztése';
  @override
  String get saveAndSelect => 'Mentés és kijelölés';
  @override
  String get check => 'Eszköz ellenőrzése';
  @override
  String get checkHint => 'Mielőtt hozzáadja az eszközt a kedvencekhez, ellenőrizze a nevét és a címét.';
  @override
  String get updateHint => 'Az eszköz már a kedvencek között van. A cím frissítésekor a becenév megmarad.';
}

// Path: sendTab
class _Translations$sendTab$hu extends Translations$sendTab$en {
  _Translations$sendTab$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Nincs elég tárhely az elemek hozzáadásához. Szabadítson fel helyet ezen az eszközön, majd próbálja újra.';
  @override
  String get readFailed => 'A kijelölt elemek nem olvashatók. Ellenőrizze, hogy még elérhetők-e, majd jelölje ki őket újra.';
  @override
  String get mediaFailed => 'Nem sikerült megnyitni a fotótárat. Próbálja újra, vagy válasszon egy fájlt.';
  @override
  late final _Translations$sendTab$mobile$hu mobile = _Translations$sendTab$mobile$hu._(_root);
  @override
  String get ready => 'Fogadásra kész';
  @override
  String get startingReceiver => 'Fogadás indítása folyamatban';
  @override
  String get replaceContent => 'Kijelölés cseréje';
  @override
  String get dropToReplace => 'A kijelölés cseréjéhez engedje el itt';
  @override
  String get noDevices => 'Nincs közeli eszköz';
  @override
  String get chooseDevice => 'Eszköz kiválasztása';
  @override
  String get connectByIp => 'Kapcsolódás IP-címmel';
  @override
  String get preparingShare => 'Megosztott elemek előkészítése';
  @override
  String get connecting => 'Csatlakozás az eszközhöz';
  @override
  String get scanning => 'Közeli eszközök keresése…';
  @override
  String get discoveryHint => 'Nyissa meg a Kaze alkalmazást mindkét eszközön, és csatlakoztassa őket ugyanahhoz a hálózathoz.';
  @override
  String sendTo({required Object device}) => 'Küldés ide: ${device}';
  @override
  String get ipSuffix => 'Utolsó oktett';
  @override
  String get dropHere => 'Húzza ide a fájlokat vagy mappákat';
  @override
  String get selectFiles => 'Fájlok kiválasztása';
  @override
  String get receiveHere => 'Következő köteg fogadása itt';
  @override
  String get currentBatch => 'Legutóbb fogadott fájlok';
  @override
  String get nextBatch => 'A következő köteg mentési helye';
  @override
  String get restoreFolder => 'Alapértelmezett mappa használata';
  @override
  String get invalidFolder => 'Válasszon egy meglévő mappát a következő átvitelhez.';
  @override
  String get shareFailed => 'Egyes megosztott fájlokat nem sikerült megnyitni. Jelölje ki őket újra a Kaze alkalmazásban.';
  @override
  String get pickerFailed =>
      'Nem sikerült megnyitni a rendszer fájlválasztóját. Próbálja meg a fájlkezelőből megosztani a fájlokat a Kaze alkalmazással.';
  @override
  String get unreadableSelection => 'Egyes kijelölt fájlok nem olvashatók. Jelölje ki őket újra.';
  @override
  String get cameraFailed => 'Nem sikerült fényképet készíteni. Próbálja újra, vagy válasszon egy fotót az albumokból.';
  @override
  String get transfers => 'Átvitelek';
  @override
  String get chooseContent => 'Válassza ki, mit küld';
  @override
  String get transfer => 'Átvitel';
  @override
  String get attribution => 'A Kaze a LocalSend projekten alapul. A Cedarflake önállóan tartja karban.';
  @override
  String get title => 'Küldés';
  @override
  late final _Translations$sendTab$selection$hu selection = _Translations$sendTab$selection$hu._(_root);
  @override
  late final _Translations$sendTab$picker$hu picker = _Translations$sendTab$picker$hu._(_root);
  @override
  String get shareIntentInfo => 'A fájlok könnyebb kiválasztásához használhatja mobileszköze "Megosztás" funkcióját is.';
  @override
  String get nearbyDevices => 'Közeli eszközök';
  @override
  String get thisDevice => 'Ez az eszköz';
  @override
  String get scan => 'Eszközök keresése';
  @override
  String get manualSending => 'Manuális küldés';
  @override
  String get sendMode => 'Küldési mód';
  @override
  late final _Translations$sendTab$sendModes$hu sendModes = _Translations$sendTab$sendModes$hu._(_root);
  @override
  String get sendModeHelp => 'Magyarázat';
  @override
  String get help => 'Ellenőrizze, hogy mindkét eszköz ugyanahhoz a hálózathoz csatlakozik-e.';
  @override
  String get placeItems => 'Helyezze el a megosztandó elemeket.';
}

// Path: settingsTab
class _Translations$settingsTab$hu extends Translations$settingsTab$en {
  _Translations$settingsTab$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Beállítások';
  @override
  late final _Translations$settingsTab$general$hu general = _Translations$settingsTab$general$hu._(_root);
  @override
  late final _Translations$settingsTab$receive$hu receive = _Translations$settingsTab$receive$hu._(_root);
  @override
  late final _Translations$settingsTab$send$hu send = _Translations$settingsTab$send$hu._(_root);
  @override
  late final _Translations$settingsTab$network$hu network = _Translations$settingsTab$network$hu._(_root);
  @override
  late final _Translations$settingsTab$other$hu other = _Translations$settingsTab$other$hu._(_root);
  @override
  String get advancedSettings => 'Haladó beállítások';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$hu extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hibaelhárítás';
  @override
  String get subTitle => 'Hasonlítsa össze ezeket a beállításokat a két eszközön.';
  @override
  String get solution => 'Megoldás:';
  @override
  String get fixButton => 'Bejövő kapcsolatok engedélyezése';
  @override
  late final _Translations$troubleshootPage$firewall$hu firewall = _Translations$troubleshootPage$firewall$hu._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$hu noDiscovery = _Translations$troubleshootPage$noDiscovery$hu._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$hu noConnection = _Translations$troubleshootPage$noConnection$hu._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$hu extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hálózati interfészek';
  @override
  String get info =>
      'A Kaze alapértelmezés szerint minden elérhető hálózatot használ. Válassza ki a kizárandó hálózatokat, majd indítsa újra a fogadást.';
  @override
  String get preview => 'Előnézet';
  @override
  String get whitelist => 'Fehérlista';
  @override
  String get blacklist => 'Tiltólista';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$hu extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Részben kész';
  @override
  String get timedOut => 'Időtúllépés';
  @override
  String get declined => 'Elutasítva';
  @override
  String get withdrawn => 'Visszavonva';
  @override
  String get canceled => 'Megszakítva';
  @override
  String get failed => 'Sikertelen';
  @override
  String get clipboardFile => 'Fájl a vágólapról';
  @override
  String get clipboardExpired => 'A vágólapról származó fájl lejárt';
  @override
  String get earlier => 'Korábbi bejegyzések';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    n,
    one: '${n} elem',
    other: '${n} elem',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    n,
    one: '${n} átvitel',
    other: '${n} átvitel',
  );
  @override
  String get title => 'Előzmények';
  @override
  String get openFolder => 'Mappa megnyitása';
  @override
  String get deleteHistory => 'Előzmények törlése';
  @override
  String get empty => 'Még nem volt átvitel';
  @override
  String get hint => 'Itt jelennek meg az elküldött és fogadott fájlok és üzenetek.';
  @override
  String get disabledHint => 'Az új átvitelek rögzítéséhez kapcsolja be a beállításokban a „Mentés az előzmények közé” lehetőséget.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$hu entryActions = _Translations$receiveHistoryPage$entryActions$hu._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$hu extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Alkalmazások (APK)';
  @override
  String get excludeSystemApps => 'Rendszeralkalmazások kizárása';
  @override
  String get excludeAppsWithoutLaunchIntent => 'A nem indítható alkalmazások kizárása';
  @override
  String get filters => 'Alkalmazások szűrése';
  @override
  String get noResults => 'Nincs megfelelő alkalmazás';
  @override
  String get loadFailed => 'Nem sikerült betölteni az alkalmazásokat';
  @override
  String apps({required Object n}) => '${n} alkalmazás';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$hu extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Vágólap szinkronizálása';
  @override
  String get clipboardSyncHint =>
      'Ha mindkét eszközön engedélyezi a szinkronizálást, a „Vágólap” lehetőséggel küldött tartalom felülírja a másik eszköz vágólapját. A Kaze 24 órán át őrzi meg a fájlokat.';
  @override
  String get clipboardNotSaved => 'Nem sikerült menteni a beállítást. A szinkronizálás ki van kapcsolva.';
  @override
  String get clipboardRevokePending =>
      'A szinkronizálás átmenetileg ki van kapcsolva. A Kaze újraindítása előtt próbálja meg újra menteni a beállítást.';
  @override
  String get clipboardUnavailable => 'Ellenőrzött, titkosított kapcsolat szükséges.';
  @override
  String get title => 'Eszköz részletei';
  @override
  String get nickname => 'Becenév';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Csak ezen az eszközön látható. Ha üresen hagyja, az eszköz neve jelenik meg.';
  @override
  String get favorite => 'Kedvenc';
  @override
  String get verify => 'Eszközazonosság ellenőrzése';
  @override
  String get verifyHint => 'Ellenőrizze, hogy a két eszközön megegyeznek-e az ikonok vagy az ujjlenyomatok.';
  @override
  late final _Translations$deviceDetailsPage$info$hu info = _Translations$deviceDetailsPage$info$hu._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$hu channels = _Translations$deviceDetailsPage$channels$hu._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$hu logs = _Translations$deviceDetailsPage$logs$hu._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$hu extends Translations$verifyPage$en {
  _Translations$verifyPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ellenőrzés';
  @override
  String get icons => 'Ikonok';
  @override
  String get text => 'Szöveg';
  @override
  String get question => 'Ugyanúgy néz ki a másik eszközön?';
}

// Path: receivePage
class _Translations$receivePage$hu extends Translations$receivePage$en {
  _Translations$receivePage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Nem sikerült visszaigazolni a fogadást. Indítsa újra a fájlok fogadását, majd kérje meg a küldőt, hogy próbálja újra.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    n,
    one: '${n} fájlt szeretne küldeni',
    other: '${n} fájlt szeretne küldeni',
  );
  @override
  String get subTitleMessage => 'üzenetet küldött:';
  @override
  String get subTitleLink => 'hivatkozást küldött:';
  @override
  String get canceled => 'A küldő visszavonta a kérést.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$hu extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Kimarad';
  @override
  String selected({required Object selected, required Object total}) => 'Kijelölve: ${selected} / ${total}';
  @override
  String get title => 'Fogadási beállítások';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Alkalmazásmappa';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'A mentés automatikusan kikapcsolt, mert az átvitel mappákat is tartalmaz.';
}

// Path: sendPage
class _Translations$sendPage$hu extends Translations$sendPage$en {
  _Translations$sendPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Ellenőrzőösszeg kiszámítása (${curr} / ${n})';
  @override
  String get waiting => 'Várakozás a címzettre';
  @override
  String get rejected => 'A fogadó elutasította a kérelmet.';
  @override
  String get tooManyAttempts => 'Túl sok sikertelen PIN-kísérlet';
  @override
  String get busy => 'A címzett éppen egy másik kérést kezel.';
}

// Path: progressPage
class _Translations$progressPage$hu extends Translations$progressPage$en {
  _Translations$progressPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Fájlok megérkeztek';
  @override
  String get sent => 'Fájlok elküldve';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    n,
    one: '${n} fájl',
    other: '${n} fájl',
  );
  @override
  String get retry => 'Újra';
  @override
  String get titleSending => 'Fájlok küldése';
  @override
  String get titleReceiving => 'Fájlok fogadása';
  @override
  String get savedToGallery => 'Mentve a Galériába';
  @override
  late final _Translations$progressPage$total$hu total = _Translations$progressPage$total$hu._(_root);
  @override
  late final _Translations$progressPage$remainingTime$hu remainingTime = _Translations$progressPage$remainingTime$hu._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$hu extends Translations$webSharePage$en {
  _Translations$webSharePage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Megosztás hivatkozással';
  @override
  String get loading => 'Letöltési hivatkozás előkészítése';
  @override
  String get stopping => 'Hivatkozásos megosztás leállítása';
  @override
  String get error => 'Nem sikerült létrehozni a letöltési hivatkozást';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    n,
    one: 'Nyissa meg ezt a hivatkozást a böngészőben',
    other: 'Nyissa meg a hivatkozások egyikét a böngészőben',
  );
  @override
  String get requests => 'Kérések';
  @override
  String get noRequests => 'Még nincsenek kérések.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Kérések automatikus elfogadása';
  @override
  String get requirePin => 'PIN-kód kérése';
  @override
  String pinHint({required Object pin}) => 'PIN-kód: ${pin}';
  @override
  String get encryptionHint => 'A Kaze önaláírt tanúsítványt használ. A böngésző kérheti ennek megerősítését.';
  @override
  String pendingRequests({required Object n}) => 'Függőben lévő kérések: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$hu extends Translations$webReceivePage$en {
  _Translations$webReceivePage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fogadás hivatkozással';
}

// Path: aboutPage
class _Translations$aboutPage$hu extends Translations$aboutPage$en {
  _Translations$aboutPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'A Kaze névjegye';
  @override
  List<String> get description => [
    'A Kaze segítségével fájlokat, mappákat és szöveget küldhet az azonos helyi hálózathoz csatlakozó eszközök között. Nincs szükség fiókra vagy internetkapcsolatra.',
  ];
  @override
  String get author => 'Szerző';
  @override
  String get contributors => 'Közreműködők';
  @override
  String get packagers => 'Csomagkészítők';
  @override
  String get translators => 'Fordítók';
  @override
  String get licenses => 'Nyílt forráskódú licencek';
  @override
  String get diagnostics => 'Diagnosztika';
  @override
  String get project => 'A Kaze a GitHubon';
  @override
  String get credits => 'Köszönet a LocalSend készítőinek';
}

// Path: donationPage
class _Translations$donationPage$hu extends Translations$donationPage$en {
  _Translations$donationPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Adomány';
  @override
  String get info =>
      'A LocalSend ingyenes, nyílt forráskódú és hirdetések nélküli. Ha megtetszett az alkalmazás, adományával támogathatja a fejlesztést.';
  @override
  String donate({required Object amount}) => 'Adomány ${amount}';
  @override
  String get thanks => 'Köszönöm szépen!';
  @override
  String get restore => 'Vásárlás visszaállítása';
}

// Path: diagnostics
class _Translations$diagnostics$hu extends Translations$diagnostics$en {
  _Translations$diagnostics$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Hibakeresési mód';
  @override
  String get portableMode => 'Hordozható mód';
  @override
  String get executable => 'A programfájl elérési útja';
  @override
  String get workingDirectory => 'Munkakönyvtár';
  @override
  String get settingsPath => 'Beállításfájl';
  @override
  String get arguments => 'Indítási paraméterek';
  @override
  String get discovery => 'Eszközök keresése';
  @override
  String get httpLogs => 'HTTP-naplók';
  @override
  String get copyLogs => 'Összes napló másolása';
  @override
  String get clearLogs => 'Naplók törlése';
  @override
  String get clearSettings => 'Beállítások törlése';
  @override
  String get clearWarning => 'A beállítások, a kedvencek, az előzmények és az eszköz azonosítója törlődnek. Ezután indítsd újra a Kaze alkalmazást.';
  @override
  String get resetIdentity => 'Eszközazonosító visszaállítása';
  @override
  String get resetWarning => 'A Kaze új azonosítót hoz létre ehhez az eszközhöz. A többi eszközön újra ellenőrizni kell.';
  @override
  String get fingerprint => 'Tanúsítvány ujjlenyomata (SHA-256)';
  @override
  String get certificate => 'Tanúsítvány';
  @override
  String get publicKey => 'Nyilvános kulcs';
}

// Path: changelogPage
class _Translations$changelogPage$hu extends Translations$changelogPage$en {
  _Translations$changelogPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Nem sikerült betölteni a változásnaplót.';
  @override
  String get translation => 'Fordítások';
  @override
  String get mobile => 'Mobileszközök';
  @override
  String get desktop => 'Számítógépek';
  @override
  String get breaking => 'Visszafelé nem kompatibilis módosítás';
  @override
  String get other => 'Egyéb változások';
  @override
  String get fixes => 'Hibajavítások';
  @override
  String get performance => 'Teljesítmény';
  @override
  String get security => 'Biztonság';
  @override
  String get features => 'Új funkciók';
  @override
  String get title => 'Változásnapló';
  @override
  String get preview => 'A Kaze előzetes verziója';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'A Fájlkezelőben válassza ki a következő fájlköteg fogadására szolgáló mappát.',
      'Osszon meg tartalmakat egy androidos alkalmazásból, vagy jelöljön ki fájlokat a Kaze alkalmazásban, és küldje el őket több eszközre.',
      'A Kaze megőrzi a fájl eredeti módosítási idejét, ha ezt a forrás és a cél is támogatja.',
    ],
    '0.1.0-beta.1': [
      'A kedvenc eszközök kapcsolat nélkül is láthatók. A fájlokat csak a kijelölt, online eszközök kapják meg.',
      'Ha IP-címmel csatlakozol, a csillagot választva ellenőrizheted és a kedvencekhez adhatod az eszközt.',
      'Telefonon vagy táblagépen a címzett melletti nyílra koppintva másik eszközt választhatsz. A fájlok kijelölése megmarad.',
      'A Kaze jelzi, ha egyes megosztott fájlokat nem tud megnyitni. A többi fájl továbbra is küldésre kész.',
    ],
    '0.1.0-alpha.8': [
      'A telefonon koppintson a képernyő tetején lévő eszközikonra. Itt megnézheti a hálózat adatait, és be- vagy kikapcsolhatja a fogadást.',
      'Mindkét eszközön nyissa meg a másik eszköz adatait, és kapcsolja be a „Vágólap szinkronizálása” lehetőséget. Küldje el a szöveget vagy a támogatott fájlokat a „Vágólap” menüpontból, majd illessze be őket a másik eszközön. A másolás önmagában nem indít küldést.',
      'Windows rendszeren a fogadás menüjében ellenőrizheti vagy visszavonhatja a következő köteghez választott mappát. Az alapértelmezett mappa nem változik.',
      'Nyisson meg egy átvitelt az előzményekben. Megnézheti, mely fájlok érkeztek meg, akkor is, ha az átvitel megszakadt vagy csak részben fejeződött be.',
      'Sikertelen átvitel esetén a Kaze elmagyarázza, mi történt, és mit tehet a folytatáshoz.',
      'Töltse le az önálló Kaze CLI eszközt Windows, macOS vagy Linux rendszerre, és küldjön fájlokat, mappákat és szöveget a terminálból.',
    ],
    '0.1.0-alpha.7': [
      'Táblagépen egypaneles nézetben az eszközlista felett választhat fájlokat és médiatartalmakat. Az elérhetővé váló közeli eszközök a gombok alatt jelennek meg.',
      'Kétpaneles nézetben koppintson az eszköz sorára a kijelöléshez. A csillaggal a kedvenceket kezelheti, az információs gombbal pedig a részleteket nézheti meg.',
      'A táblagép kétpaneles nézetében koppintson a „Küldés” gombra, mielőtt eszközt választana. A megnyíló panelen jelöljön ki egy vagy több címzettet, vagy zárja be a panelt a piszkozat megtartásához.',
      'A táblagép elforgatásakor a fájlok és címzettek kijelölése megmarad, még akkor is, ha a Kedvencek panel nyitva van.',
    ],
    '0.1.0-alpha.6': [
      'A számítógépen kattintson a „Küldés” gombra, és válasszon egy vagy több eszközt. Ha már kijelölte őket, az átvitel azonnal elindul. A Kaze a következő köteghez is megjegyzi a választást.',
      'A számítógépen az eszköz sorára kattintva jelölheti ki azt. A csillaggal a kedvenceket kezelheti, az információs gombbal pedig a részleteket nézheti meg a kijelölés módosítása nélkül.',
      'Az eszközadatok, az előzmények és a beállítások azonos oldalváltási animációkat használnak, és figyelembe veszik a rendszer csökkentett mozgásra vonatkozó beállítását.',
      'Kövesse nyomon az egyes fájlok átvitelét. Az eredmények bezárása után a még el nem küldött elemek kijelölése megmarad.',
      'Az előzményekben megnyitott átvitelben láthatja a hozzá tartozó fájlokat. A kötegazonosító nélküli régebbi fogadások külön jelennek meg.',
      'Androidon a rendszer Letöltések mappájába mentheti a fogadott fájlokat. A galériából megosztott fotók megőrzik a módosítás idejét, ha az elérhető.',
      'A megosztott hivatkozásról letöltheti a kijelölt fájlokat vagy a teljes köteget ZIP-archívumként.',
      'Válassza az androidos eszközéhez készült APK-t, hogy kevesebb adatot kelljen letöltenie a frissítéshez.',
    ],
    '0.1.0-alpha.5': [
      'A számítógépen és a telefonon is keresse az új, csíkos mókust ábrázoló ikont.',
      'Próbálja ki az új gesztenyebarna színpalettát világos vagy sötét módban. A rendszer vagy az egyéni színek helyett válassza a Kaze lehetőséget a Beállítások → Szín menüben.',
      'Androidon a csíkos mókus a témához igazodó ikonokon, a gyorsbeállításokban és az átviteli értesítésekben is megjelenik.',
      'macOS rendszeren az átvitel bezárásakor vagy új átvitel indításakor az előző eredmény eltűnik a Dock ikonjáról.',
    ],
    '0.1.0-alpha.4': [
      'Ha fekvő helyzetbe fordítja a telefont, a fájlok és a közeli eszközök egymás mellé kerülnek. A küldés gomb a fájlok görgetése közben is elérhető marad.',
      'A táblagép elforgatásakor vagy az osztott nézet átméretezésekor a fájlok és eszközök kijelölése megmarad. A széles ablakok két panelt jelenítenek meg.',
      'Miközben a bélyegképek a háttérben betöltődnek, görgethet az Androidról megosztott fotók között.',
      'A megosztási panel bezárásakor már nem villan fel egy másik eszköz vagy a Kaze üres képernyője.',
      'A beérkező fájlok áttekintésekor a hosszú fájlnevek is egy sorban jelennek meg.',
    ],
    '0.1.0-alpha.3': [
      'Az átviteli képernyőn követheti a folyamatot, az eszköz sorából pedig megnyithatja a célmappát.',
      'A beérkező fájlokat, üzeneteket és hivatkozásokat közvetlenül az átviteli képernyőn tekintheti át. Utána visszatérhet a korábbi kijelöléshez.',
      'Ha másik androidos alkalmazásból oszt meg tartalmat, az eredeti alkalmazás a Kaze panelje mögött is látható marad.',
      'A Fájlkezelőben a „Küldés” menüben találja a Kaze alkalmazást.',
    ],
    '0.1.0-alpha.2': [
      'A számítógépen az ablak átméretezésekor, teljes méretűre állításakor vagy visszaállításakor a közeli eszközök és a kijelölt fájlok egymás mellett maradnak.',
      'A beállításokban kapcsolja be az „Ablak méretének és helyzetének megjegyzése” lehetőséget. A Kaze a legutóbbi normál ablakmérettel nyílik meg újra.',
    ],
    '0.1.0-alpha.1': [
      'Küldjön fájlokat a számítógépéről, vagy válasszon mappát a következő fájlköteg fogadásához.',
      'Osszon meg tartalmat egy alkalmazásból a telefonján, ellenőrizze a kijelölést, majd válasszon egy vagy több eszközt.',
      'A fájlok eredeti módosítási ideje megmarad, ha ezt a forrás és a cél is támogatja.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$hu extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} verzió újdonságai';
  @override
  late final _Translations$whatsNewPage$changes$hu changes = _Translations$whatsNewPage$changes$hu._(_root);
}

// Path: dialogs
class _Translations$dialogs$hu extends Translations$dialogs$en {
  _Translations$dialogs$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$hu addFile = _Translations$dialogs$addFile$hu._(_root);
  @override
  late final _Translations$dialogs$openFile$hu openFile = _Translations$dialogs$openFile$hu._(_root);
  @override
  late final _Translations$dialogs$addressInput$hu addressInput = _Translations$dialogs$addressInput$hu._(_root);
  @override
  late final _Translations$dialogs$cancelSession$hu cancelSession = _Translations$dialogs$cancelSession$hu._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$hu cannotOpenFile = _Translations$dialogs$cannotOpenFile$hu._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$hu encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$hu._(_root);
  @override
  late final _Translations$dialogs$errorDialog$hu errorDialog = _Translations$dialogs$errorDialog$hu._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$hu favoriteDialog = _Translations$dialogs$favoriteDialog$hu._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$hu favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$hu._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$hu favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$hu._(_root);
  @override
  late final _Translations$dialogs$fileInfo$hu fileInfo = _Translations$dialogs$fileInfo$hu._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$hu fileNameInput = _Translations$dialogs$fileNameInput$hu._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$hu historyClearDialog = _Translations$dialogs$historyClearDialog$hu._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$hu localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$hu._(_root);
  @override
  late final _Translations$dialogs$messageInput$hu messageInput = _Translations$dialogs$messageInput$hu._(_root);
  @override
  late final _Translations$dialogs$noFiles$hu noFiles = _Translations$dialogs$noFiles$hu._(_root);
  @override
  late final _Translations$dialogs$noPermission$hu noPermission = _Translations$dialogs$noPermission$hu._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$hu notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$hu._(_root);
  @override
  late final _Translations$dialogs$qr$hu qr = _Translations$dialogs$qr$hu._(_root);
  @override
  late final _Translations$dialogs$quickActions$hu quickActions = _Translations$dialogs$quickActions$hu._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$hu quickSaveNotice = _Translations$dialogs$quickSaveNotice$hu._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$hu quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$hu._(_root);
  @override
  late final _Translations$dialogs$pin$hu pin = _Translations$dialogs$pin$hu._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$hu sendModeHelp = _Translations$dialogs$sendModeHelp$hu._(_root);
  @override
  late final _Translations$dialogs$zoom$hu zoom = _Translations$dialogs$zoom$hu._(_root);
}

// Path: sanitization
class _Translations$sanitization$hu extends Translations$sanitization$en {
  _Translations$sanitization$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'A fájlnév nem lehet üres';
  @override
  String get invalid => 'A fájlnév érvénytelen karaktereket tartalmaz';
}

// Path: tray
class _Translations$tray$hu extends Translations$tray$en {
  _Translations$tray$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kilépés a Kaze alkalmazásból';
  @override
  String get closeWindows => 'Kilépés';
}

// Path: web
class _Translations$web$hu extends Translations$web$en {
  _Translations$web$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN-kód megadása';
  @override
  String get invalidPin => 'Érvénytelen PIN-kód';
  @override
  String get tooManyAttempts => 'Túl sok kísérlet';
  @override
  String get rejected => 'Elutasítva';
  @override
  String get files => 'Fájlok';
  @override
  String get fileName => 'Fájlnév';
  @override
  String get size => 'Méret';
}

// Path: assetPicker
class _Translations$assetPicker$hu extends Translations$assetPicker$en {
  _Translations$assetPicker$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Megerősítés';
  @override
  String get cancel => 'Mégse';
  @override
  String get edit => 'Szerkesztés';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'A betöltés sikertelen';
  @override
  String get original => 'Eredeti';
  @override
  String get preview => 'Előnézet';
  @override
  String get select => 'Kiválasztás';
  @override
  String get emptyList => 'Üres lista';
  @override
  String get unSupportedAssetType => 'Nem támogatott fájltípus.';
  @override
  String get unableToAccessAll => 'Nem lehet hozzáférni az eszközön lévő összes fájlhoz';
  @override
  String get viewingLimitedAssetsTip => 'Csak az alkalmazás számára elérhető fájlok és albumok láthatók.';
  @override
  String get changeAccessibleLimitedAssets => 'Koppintson az elérhető fájlok módosításához';
  @override
  String get accessAllTip =>
      'Az alkalmazás csak néhány fájlhoz férhet hozzá az eszközön. Nyissa meg a rendszerbeállításokat és engedélyezze az alkalmazás számára, hogy hozzáférjen az eszközön lévő összes médiafájlhoz.';
  @override
  String get goToSystemSettings => 'Lépjen a rendszer beállításaihoz';
  @override
  String get accessLimitedAssets => 'Folytassa korlátozott hozzáféréssel';
  @override
  String get accessiblePathName => 'Elérhető fájlok';
  @override
  String get sTypeAudioLabel => 'Hang';
  @override
  String get sTypeImageLabel => 'Kép';
  @override
  String get sTypeVideoLabel => 'Videó';
  @override
  String get sTypeOtherLabel => 'Egyéb média';
  @override
  String get sActionPlayHint => 'lejátszás';
  @override
  String get sActionPreviewHint => 'előnézet';
  @override
  String get sActionSelectHint => 'kijelölés';
  @override
  String get sActionSwitchPathLabel => 'útvonal módosítása';
  @override
  String get sActionUseCameraHint => 'kamera használata';
  @override
  String get sNameDurationLabel => 'időtartam';
  @override
  String get sUnitAssetCountLabel => 'darabszám';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$hu extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Eszköz neve:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$hu extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Mindig kérdezzen rá';
  @override
  String get favorites => 'Csak a kedvencek';
  @override
  String get on => 'Minden eszköz';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$hu extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Tartalom kiválasztása';
  @override
  String get contentHint => 'Fájlok, mappák, fotók vagy szöveg';
  @override
  String get receiverOff => 'Fogadás kikapcsolva';
  @override
  String get stoppingReceiver => 'Fogadás leállítása folyamatban';
  @override
  String get receiverInUse => 'A beállítást az átvitelek és a megosztás befejezése után módosíthatja.';
  @override
  String get receiverChanged => 'Megváltozott a fogadás állapota. Ellenőrizze, majd próbálja újra.';
  @override
  String get receiverStopFailed => 'Nem sikerült megerősíteni a fogadás leállását.';
  @override
  String selected({required Object n}) => 'Kijelölve: ${n}';
  @override
  String get clear => 'Kiürítés';
  @override
  String get cleared => 'Kijelölés törölve';
  @override
  String get undo => 'Visszavonás';
  @override
  String get newDevice => 'Eszköz hozzáadása';
  @override
  String get to => 'Címzettek';
  @override
  String several({required Object n}) => 'Küldés ${n} eszközre';
  @override
  String get link => 'Hivatkozás';
  @override
  String get browse => 'Fájlok tallózása';
  @override
  String get browseHint => 'Több fájlt is kijelölhet a rendszer fájlválasztójában';
  @override
  String get folder => 'Mappa kiválasztása';
  @override
  String get folderHint => 'Az almappák fájljaival együtt';
  @override
  String get emptyFolder => 'A mappában nincs küldhető fájl.';
  @override
  String get receive => 'Fogadja a fájlokat?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$hu extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Küldésre kész';
  @override
  String get empty => 'Még semmi sincs kijelölve';
  @override
  String pasteHint({required Object shortcut}) => 'Fájlok, képek vagy szöveg beillesztése: ${shortcut}';
  @override
  String get remove => 'Kijelölés megszüntetése';
  @override
  String get clear => 'Kijelölés törlése';
  @override
  String get title => 'Kijelölés';
  @override
  String files({required Object files}) => 'Kijelölt fájlok: ${files}';
  @override
  String size({required Object size}) => 'Méret: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$hu extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albumok';
  @override
  String get images => 'Képek';
  @override
  String get audio => 'Hang';
  @override
  String get videos => 'Videók';
  @override
  String get otherFiles => 'Egyéb fájlok';
  @override
  String get file => 'Fájl';
  @override
  String get folder => 'Mappa';
  @override
  String get media => 'Média';
  @override
  String get text => 'Szöveg';
  @override
  String get app => 'Alkalmazás';
  @override
  String get clipboard => 'Vágólap';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$hu extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Egyetlen címzett';
  @override
  String get multiple => 'Több címzett';
  @override
  String get link => 'Megosztás hivatkozással';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$hu extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Általános';
  @override
  String get brightness => 'Téma';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$hu brightnessOptions = _Translations$settingsTab$general$brightnessOptions$hu._(
    _root,
  );
  @override
  String get color => 'Szín';
  @override
  late final _Translations$settingsTab$general$colorOptions$hu colorOptions = _Translations$settingsTab$general$colorOptions$hu._(_root);
  @override
  String get language => 'Nyelv';
  @override
  late final _Translations$settingsTab$general$languageOptions$hu languageOptions = _Translations$settingsTab$general$languageOptions$hu._(_root);
  @override
  String get saveWindowPlacement => 'Ablak helyzetének mentése kilépéskor';
  @override
  String get saveWindowPlacementWindows => 'Ablak méretének és helyzetének megjegyzése';
  @override
  String get alwaysOnTop => 'Mindig felül';
  @override
  String get alwaysOnTopUnavailable => 'Waylanden nem támogatott';
  @override
  String get minimizeToTray => 'Bezáráskor elrejtés az értesítési területre vagy a menüsorra';
  @override
  String get launchAtStartup => 'Automatikus indítás bejelentkezéskor';
  @override
  String get launchMinimized => 'Ablak elrejtése automatikus indításkor';
  @override
  String get showInContextMenu => 'A Kaze megjelenítése a Fájlkezelő menüiben';
  @override
  String get contextMenuHint =>
      'Kattintson a jobb gombbal a fájlokra, és válassza a Küldés → Kaze lehetőséget. A fogadási mappa kijelöléséhez kattintson a jobb gombbal a mappa üres területére.';
  @override
  String get softwareRendering => 'Szoftveres megjelenítés';
  @override
  String get softwareRenderingDescription =>
      'Akkor használja, ha az ablak üres marad, hibásan jelenik meg vagy indításkor bezárul. Újraindítás után lép életbe.';
  @override
  String get animations => 'Animációk';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$hu extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fogadás';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Átvitel automatikus befejezése';
  @override
  String get destination => 'Mentés helye';
  @override
  String get downloads => 'Letöltések';
  @override
  String get saveToGallery => 'Médiafájlok mentése a galériába';
  @override
  String get saveToHistory => 'Mentés az előzmények közé';
  @override
  String get verifyChecksums => 'Ellenőrzőösszegek ellenőrzése fájlok fogadásakor';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$hu extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Küldés';
  @override
  String get shareViaLinkAutoAccept => 'Kérések automatikus elfogadása hivatkozásos megosztáskor';
  @override
  String get createChecksums => 'Ellenőrzőösszegek létrehozása fájlok küldésekor';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$hu extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hálózat';
  @override
  String get needRestart => 'A módosításokhoz indítsa újra a fogadást';
  @override
  String get server => 'Fájlok fogadása';
  @override
  String get alias => 'Eszköz neve';
  @override
  String get deviceType => 'Eszköz típusa';
  @override
  late final _Translations$settingsTab$network$deviceTypes$hu deviceTypes = _Translations$settingsTab$network$deviceTypes$hu._(_root);
  @override
  String get deviceModel => 'Eszközmodell';
  @override
  String get port => 'Port';
  @override
  String get network => 'Hálózat';
  @override
  late final _Translations$settingsTab$network$networkOptions$hu networkOptions = _Translations$settingsTab$network$networkOptions$hu._(_root);
  @override
  String get discoveryTimeout => 'Keresési időkorlát (ms)';
  @override
  String get invalidTimeout => 'Adja meg az időt ezredmásodpercben, pozitív egész számként.';
  @override
  String get useSystemName => 'Rendszernév használata';
  @override
  String get generateRandomAlias => 'Eszköznév létrehozása';
  @override
  String portWarning({required Object defaultPort}) =>
      'Egyéni port használatakor előfordulhat, hogy más eszközök nem találják ezt az eszközt. Alapértelmezett port: ${defaultPort}.';
  @override
  String get encryption => 'Titkosítás';
  @override
  String get multicastGroup => 'Csoportos küldési cím';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Egyéni csoportos küldési cím használatakor előfordulhat, hogy más eszközök nem találják ezt az eszközt. Alapértelmezett cím: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$hu extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Egyéb';
  @override
  String get support => 'A LocalSend támogatása';
  @override
  String get donate => 'Adomány';
  @override
  String get privacyPolicy => 'Adatvédelmi irányelvek';
  @override
  String get termsOfUse => 'Használati feltételek';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$hu extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'A művelet nem fejeződött be. Ellenőrizze a jogosultságokat, vagy nézze át kézzel a tűzfal beállításait.';
  @override
  String confirm({required Object port}) =>
      'Ezek a szabályok minden hálózati profilban engedélyezik a bejövő TCP- és UDP-kapcsolatokat a(z) ${port} porton. A Windows rendszergazdai engedélyt kér majd.';
  @override
  String get preview => 'Tűzfalparancsok áttekintése';
  @override
  String get symptom => 'Csak a küldés működik';
  @override
  String solution({required Object port}) =>
      'Ellenőrizze, hogy a tűzfal engedélyezi-e a Kaze számára a bejövő TCP- és UDP-kapcsolatokat a(z) ${port} porton.';
  @override
  String get openFirewall => 'Tűzfalbeállítások megnyitása';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$hu extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Az eszköz nem található';
  @override
  String get solution =>
      'Csatlakoztassa mindkét eszközt ugyanahhoz a helyi hálózathoz. Hasonlítsa össze a portot, a csoportos küldési címet és a titkosítás beállításait. Az eszközlistából IP-cím alapján is csatlakozhat.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$hu extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Egyik eszköz sem tud csatlakozni';
  @override
  String get solution =>
      'Ellenőrizze, hogy mindkét eszközön be van-e kapcsolva a fogadás. Egyes vendéghálózatok elszigetelik egymástól az eszközöket. Próbáljon ki olyan hálózatot, ahol az eszközök elérik egymást.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$hu extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Fájl megnyitása';
  @override
  String get showInFolder => 'Megjelenítés a mappában';
  @override
  String get info => 'Információ';
  @override
  String get deleteFromHistory => 'Törlés az előzményekből';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$hu extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Név';
  @override
  String get version => 'Verzió';
  @override
  String protocol({required Object version}) => 'Protokoll v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$hu extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kapcsolat részletei';
  @override
  String get copy => 'Cím és port másolása';
  @override
  String get encrypted => 'Titkosított kapcsolat';
  @override
  String get unencrypted => 'Titkosítatlan kapcsolat';
  @override
  String get mixed => 'Egyes címek nem használnak titkosítást';
  @override
  String get unavailable => 'Nincs elérhető helyi cím';
  @override
  String get you => 'Ön';
  @override
  String get outgoing => 'Erről az eszközről';
  @override
  String get incoming => 'A másik eszközről';
  @override
  String get unreachable => 'Egyik címhez sem sikerült csatlakozni';
  @override
  String get works => 'Működik';
  @override
  String get notTested => 'Nem tesztelt';
  @override
  String get failed => 'Sikertelen';
  @override
  String get notSeen => 'Nem észlelhető';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$hu extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kapcsolati előzmények';
  @override
  String get empty => 'Még nincs rögzített kapcsolat.';
  @override
  String get refresh => 'Előzmények frissítése';
  @override
  String get copy => 'Kapcsolati előzmények másolása';
  @override
  String outbound({required Object protocol, required Object host}) => 'Elérve: ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => 'Nem érhető el: ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'A másik eszköz csatlakozott: ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Csoportos értesítés érkezett (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$hu extends Translations$progressPage$total$en {
  _Translations$progressPage$total$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$hu title = _Translations$progressPage$total$title$hu._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fájl: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Méret: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Sebesség: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$hu extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    m,
    other: '${m} perc',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hu'))(
    h,
    other: '${h} óra',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$hu extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$hu v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$hu._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$hu extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hozzáadás a kijelöléshez';
  @override
  String get content => 'Mit szeretne hozzáadni?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$hu extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fájl megnyitása';
  @override
  String get content => 'Meg akarja nyitni a fogadott fájlt?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$hu extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Csatlakozás eszközhöz';
  @override
  String get hashtag => 'Azonosító (#)';
  @override
  String get ip => 'IP-cím';
  @override
  String get recentlyUsed => 'Nemrég használt: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$hu extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Megszakítja az átvitelt?';
  @override
  String get content => 'A részben átvitt fájlokat újra el kell küldeni.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$hu extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'A fájl nem nyitható meg';
  @override
  String content({required Object file}) => 'Ellenőrizze, hogy nem helyezték-e át, nevezték-e át vagy törölték-e a következő fájlt: „${file}”.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$hu extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'A titkosítás letiltva';
  @override
  String get content => 'Kikapcsolt titkosítás esetén az átvitel titkosítatlan HTTP-kapcsolaton keresztül történik.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$hu extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$hu extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kedvencek';
  @override
  String get noFavorites => 'Nincsenek még kedvenc eszközök.';
  @override
  String get addFavorite => 'Hozzáadás';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$hu extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Eltávolítás a kedvencek közül';
  @override
  String content({required Object name}) => 'Eltávolítja a kedvencek közül ezt az eszközt: „${name}”?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$hu extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Az eszköz már szerepel a kedvencek között. Mentéskor frissülnek az adatai.';
  @override
  String get titleAdd => 'Hozzáadás a kedvencekhez';
  @override
  String get titleEdit => 'Kedvenc szerkesztése';
  @override
  String get name => 'Eszköz neve';
  @override
  String get auto => '(automatikus)';
  @override
  String get ip => 'IP-cím';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Adjon meg egy egész számot 1 és 65535 között.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$hu extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fájladatok';
  @override
  String get fileName => 'Fájl neve:';
  @override
  String get path => 'Útvonal:';
  @override
  String get size => 'Méret:';
  @override
  String get sender => 'Küldő:';
  @override
  String get time => 'Idő:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$hu extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fájl átnevezése';
  @override
  String original({required Object original}) => 'Eredeti: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$hu extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Előzmények törlése';
  @override
  String get content => 'Törli az összes előzményt?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$hu extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nem sikerült megnyitni a beállításokat. Ellenőrizze kézzel a Kaze engedélyeit.';
  @override
  String get title => 'Hozzáférés a helyi hálózathoz';
  @override
  String get description =>
      'A közeli eszközök kereséséhez és a fájlok átviteléhez engedélyezze a Kaze számára a helyi hálózat elérését a rendszerbeállításokban.';
  @override
  String get gotoSettings => 'Beállítások megnyitása';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$hu extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Írja be az üzenetét';
  @override
  String get multiline => 'Több sor';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$hu extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nincs fájl kiválasztva';
  @override
  String get content => 'Jelöljön ki legalább egy fájlt.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$hu extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nem engedélyezett';
  @override
  String get content => 'Hozzáférés megtagadva. Ellenőrizze a Kaze engedélyeit a beállításokban.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$hu extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nem érhető el';
  @override
  String get content => 'Ez a funkció csak itt érhető el:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$hu extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-kód';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$hu extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Csoportos átnevezés';
  @override
  String get counter => 'Számozás';
  @override
  String get prefix => 'Név előtagja';
  @override
  String get padZero => 'Vezető nullák hozzáadása';
  @override
  String get sortBeforeCount => 'Rendezés név szerint számozás előtt';
  @override
  String get random => 'Véletlenszerű';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$hu extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'A hálózaton bárki küldhet Önnek fájlokat előzetes jóváhagyás nélkül.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$hu extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'A Kaze automatikusan fogadja a kedvenc eszközökről érkező fájlokat.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$hu extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'A letöltési hivatkozás megnyitásához meg kell adni ezt a PIN-kódot.';
  @override
  String get receiveHint => 'Aki fájlokat küld erre az eszközre, annak meg kell adnia ezt a PIN-kódot.';
  @override
  String get field => 'PIN-kód';
  @override
  String get retry => 'Hibás PIN-kód. Próbálja újra.';
  @override
  String get setTitle => 'PIN-kód beállítása';
  @override
  String get title => 'PIN-kód megadása';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$hu extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Küldési módok';
  @override
  String get single => 'Egy eszközre küldi a fájlokat, majd az átvitel végén törli a kijelölést.';
  @override
  String get multiple => 'Megtartja a kijelölést, így más eszközökre is elküldheti a fájlokat.';
  @override
  String get link => 'Ossza meg a hivatkozást, hogy az azonos hálózaton lévők böngészőben tölthessék le a kijelölt fájlokat.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$hu extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hivatkozás nagyítása';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$hu extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Rendszerbeállítás';
  @override
  String get dark => 'Sötét';
  @override
  String get light => 'Világos';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$hu extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Rendszerbeállítás';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Egyéni';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$hu extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Rendszerbeállítás';
  @override
  String get search => 'Nyelv keresése';
  @override
  String get noResults => 'Nincs találat';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$hu extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobileszköz';
  @override
  String get desktop => 'Számítógép';
  @override
  String get web => 'Böngésző';
  @override
  String get headless => 'Parancssor';
  @override
  String get server => 'Kiszolgáló';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$hu extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Mindegyik';
  @override
  String get filtered => 'Szűrt';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$hu extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Teljes folyamat (${time})';
  @override
  String get finishedError => 'Hibával befejezve';
  @override
  String get canceledSender => 'A küldő megszakította';
  @override
  String get canceledReceiver => 'A címzett megszakította';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$hu extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$hu._(TranslationsHu root) : this._root = root, super.internal(root);

  final TranslationsHu _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'A titkosítás már nem lassítja az adatátvitelt. Ha korábban kikapcsolta, akkor ezen az eszközön újra engedélyezve lett.',
    'A kedvencekből érkező kéréseket már automatikusan elfogadjuk. Alapból be van kapcsolva, és a beállításokban kikapcsolható.',
    'Android rendszeren az adatátvitel akkor is folytatódik, ha az alkalmazás a háttérben fut, vagy a képernyő ki van kapcsolva. iOS rendszeren viszont az alkalmazásnak továbbra is az előtérben kell maradnia.',
  ];
}
