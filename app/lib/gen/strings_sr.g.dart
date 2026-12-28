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
class TranslationsSr extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsSr({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.sr,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <sr>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsSr _root = this; // ignore: unused_field

  @override
  TranslationsSr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final Translations$safety$sr safety = Translations$safety$sr.internal(_root);
  @override
  late final Translations$failures$sr failures = Translations$failures$sr.internal(_root);
  @override
  late final Translations$general$sr general = Translations$general$sr.internal(_root);
  @override
  late final Translations$receiveTab$sr receiveTab = Translations$receiveTab$sr.internal(_root);
  @override
  late final Translations$favoriteDevices$sr favoriteDevices = Translations$favoriteDevices$sr.internal(_root);
  @override
  late final Translations$sendTab$sr sendTab = Translations$sendTab$sr.internal(_root);
  @override
  late final Translations$settingsTab$sr settingsTab = Translations$settingsTab$sr.internal(_root);
  @override
  late final Translations$troubleshootPage$sr troubleshootPage = Translations$troubleshootPage$sr.internal(_root);
  @override
  late final Translations$networkInterfacesPage$sr networkInterfacesPage = Translations$networkInterfacesPage$sr.internal(_root);
  @override
  late final Translations$receiveHistoryPage$sr receiveHistoryPage = Translations$receiveHistoryPage$sr.internal(_root);
  @override
  late final Translations$apkPickerPage$sr apkPickerPage = Translations$apkPickerPage$sr.internal(_root);
  @override
  late final Translations$deviceDetailsPage$sr deviceDetailsPage = Translations$deviceDetailsPage$sr.internal(_root);
  @override
  late final Translations$verifyPage$sr verifyPage = Translations$verifyPage$sr.internal(_root);
  @override
  late final Translations$receivePage$sr receivePage = Translations$receivePage$sr.internal(_root);
  @override
  late final Translations$receiveOptionsPage$sr receiveOptionsPage = Translations$receiveOptionsPage$sr.internal(_root);
  @override
  late final Translations$sendPage$sr sendPage = Translations$sendPage$sr.internal(_root);
  @override
  late final Translations$progressPage$sr progressPage = Translations$progressPage$sr.internal(_root);
  @override
  late final Translations$webSharePage$sr webSharePage = Translations$webSharePage$sr.internal(_root);
  @override
  late final Translations$webReceivePage$sr webReceivePage = Translations$webReceivePage$sr.internal(_root);
  @override
  late final Translations$aboutPage$sr aboutPage = Translations$aboutPage$sr.internal(_root);
  @override
  late final Translations$donationPage$sr donationPage = Translations$donationPage$sr.internal(_root);
  @override
  late final Translations$diagnostics$sr diagnostics = Translations$diagnostics$sr.internal(_root);
  @override
  late final Translations$changelogPage$sr changelogPage = Translations$changelogPage$sr.internal(_root);
  @override
  late final Translations$whatsNewPage$sr whatsNewPage = Translations$whatsNewPage$sr.internal(_root);
  @override
  late final Translations$aliasGenerator$sr aliasGenerator = Translations$aliasGenerator$sr.internal(_root);
  @override
  late final Translations$dialogs$sr dialogs = Translations$dialogs$sr.internal(_root);
  @override
  late final Translations$sanitization$sr sanitization = Translations$sanitization$sr.internal(_root);
  @override
  late final Translations$tray$sr tray = Translations$tray$sr.internal(_root);
  @override
  late final Translations$web$sr web = Translations$web$sr.internal(_root);
  @override
  late final Translations$assetPicker$sr assetPicker = Translations$assetPicker$sr.internal(_root);
}

// Path: safety
class Translations$safety$sr extends Translations$safety$en {
  Translations$safety$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Neproveren uređaj';
  @override
  String get review => 'Proverite izvor pre prihvatanja';
  @override
  String get manual => 'Otvorite iz menadžera fajlova';
  @override
  String get manualHint => 'Kaze je sačuvao fajl, ali ga neće pokrenuti. Pre otvaranja proverite naziv i izvor fajla.';
}

// Path: failures
class Translations$failures$sr extends Translations$failures$en {
  Translations$failures$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Ažuriranje istorije nije uspelo. Pokušajte ponovo.';
  @override
  String get deviceName => 'Nije moguće pročitati naziv uređaja. Unesite naziv ili generišite novi.';
  @override
  String get setting => 'Čuvanje podešavanja nije uspelo. Pokušajte ponovo.';
  @override
  String get pinLimit => 'Pre ponovnog slanja zamolite primaoca da proveri PIN i ponovo pokrene prijem.';
  @override
  String get clipboardRead => 'Nije moguće pročitati privremenu memoriju. Ponovo kopirajte sadržaj i pokušajte još jednom.';
  @override
  String get clipboardWrite => 'Ažuriranje privremene memorije nije uspelo';
  @override
  String get clipboardWriteHint => 'Sadržaj je stigao u Kaze. Kopirajte ga iz prikaza prenosa.';
  @override
  String get clipboardRevoked => 'Sinhronizacija privremene memorije sa ovim uređajem je isključena. Za uobičajeno slanje započnite novi prenos.';
  @override
  String get clipboardMissing => 'Kopirani fajl više nije dostupan. Kopirajte ga ponovo.';
  @override
  String get unreachable => 'Nema veze sa uređajem primaoca';
  @override
  String get unreachableHint => 'Povežite oba uređaja na istu mrežu. Na drugom uređaju otvorite Kaze i uključite prijem.';
  @override
  String get address => 'Nema veze sa ovim uređajem';
  @override
  String get addressHint => 'Proverite adresu i port i uverite se da je drugi uređaj spreman za prijem.';
  @override
  String get localAddress => 'Ovo je adresa vašeg uređaja';
  @override
  String get localAddressHint => 'Unesite adresu uređaja sa kojim želite da se povežete.';
  @override
  String get identity => 'Provera identiteta uređaja nije uspela';
  @override
  String get identityHint => 'Uporedite podatke o uređaju sa drugom osobom, pa ponovo izaberite uređaj.';
  @override
  String get timeout => 'Isteklo je vreme za povezivanje';
  @override
  String get timeoutHint => 'Proverite vezu na oba uređaja i pokušajte ponovo.';
  @override
  String get interrupted => 'Prenos je prekinut';
  @override
  String get interruptedHint => 'Proverite koji su fajlovi stigli. Kad se veza obnovi, pošiljalac može ponovo da pošalje fajlove koji nedostaju.';
  @override
  String get busy => 'Prethodni prenos se još završava';
  @override
  String get busyHint => 'Pokušajte ponovo za koji trenutak.';
  @override
  String get expired => 'Zahtev je istekao';
  @override
  String get expiredHint => 'Zamolite pošiljaoca da ponovo pošalje fajlove.';
  @override
  String get checksum => 'Provera fajla nije uspela';
  @override
  String get checksumHint => 'Primljeni podaci se ne podudaraju sa izvornim fajlom. Ponovite prenos.';
  @override
  String get storage => 'Nema dovoljno prostora';
  @override
  String get storageHint => 'Oslobodite prostor ili izaberite drugi folder, pa zamolite pošiljaoca da ponovo pošalje fajlove koji nedostaju.';
  @override
  String get save => 'Čuvanje fajla nije uspelo';
  @override
  String get saveHint => 'Proverite odredišni folder i dozvolu za upis, pa zamolite pošiljaoca da pokuša ponovo.';
  @override
  String get unreadable => 'Nije moguće pročitati fajl';
  @override
  String get unreadableHint => 'Proverite da li je fajl još tu i izaberite ga ponovo.';
  @override
  String get send => 'Slanje nije dovršeno';
  @override
  String get sendHint => 'Proverite izabrane fajlove i uređaj primaoca, pa pokušajte ponovo.';
  @override
  String get receive => 'Prijem nije dovršen';
  @override
  String get receiveHint => 'Proverite odredišni folder i vezu sa mrežom, pa zamolite pošiljaoca da pokuša ponovo.';
  @override
  String get notSent => 'Nije poslato';
  @override
  String get notReceived => 'Nije primljeno';
  @override
  String get unconfirmed => 'Isporuka nije potvrđena';
  @override
  String get unconfirmedHint => 'Pre ponovnog slanja proverite da li su fajlovi stigli na uređaj primaoca.';
  @override
  String get startup => 'Pokretanje aplikacije Kaze nije uspelo';
  @override
  String get startupHint => 'Zatvorite Kaze i ponovo ga otvorite.';
  @override
  String get receiver => 'Pokretanje prijema nije uspelo. Proverite podešavanja mreže i porta i pokušajte ponovo.';
  @override
  String get folder => 'Nije moguće otvoriti folder. Proverite da li je još tu.';
  @override
  String get gallery => 'Nije moguće otvoriti fotografije. Sačuvane fajlove pogledajte u galeriji.';
  @override
  String get destination => 'Nije moguće čuvati fajlove u ovom folderu. Izaberite drugi.';
  @override
  String get copy => 'Kopiranje u privremenu memoriju nije uspelo. Pokušajte ponovo.';
  @override
  String get openLink => 'Nije moguće otvoriti link. Proverite adresu ili je kopirajte u pregledač.';
  @override
  String get logs => 'Učitavanje istorije veza nije uspelo';
  @override
  String get refreshLogs => 'Ažuriranje nije uspelo. Prikazani su prethodni zapisi.';
  @override
  String get shareLink => 'Proverite mrežu i uverite se da je prijem uključen, pa pokušajte ponovo.';
  @override
  String get share => 'Deljenje nije uspelo. Ponovo izaberite fajlove ili uređaj.';
  @override
  String get favorite => 'Ažuriranje omiljenih uređaja nije uspelo. Pokušajte ponovo.';
  @override
  String get nickname => 'Čuvanje nadimka nije uspelo. Pokušajte ponovo.';
  @override
  String get summary => 'Prenos nije dovršen';
}

// Path: general
class Translations$general$sr extends Translations$general$en {
  Translations$general$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Prihvati';
  @override
  String get accepted => 'Prihvaćeno';
  @override
  String get add => 'Dodaj';
  @override
  String get advanced => 'Napredno';
  @override
  String get cancel => 'Otkaži';
  @override
  String get close => 'Zatvori';
  @override
  String get confirm => 'Potvrdi';
  @override
  String get continueStr => 'Nastavi';
  @override
  String get copy => 'Kopiraj';
  @override
  String get copiedToClipboard => 'Kopirano u privremenu memoriju';
  @override
  String get decline => 'Odbij';
  @override
  String get done => 'Gotovo';
  @override
  String get delete => 'Izbriši';
  @override
  String get edit => 'Izmeni';
  @override
  String get error => 'Greška';
  @override
  String get example => 'Primer';
  @override
  String get files => 'Fajlovi';
  @override
  String get finished => 'Završeno';
  @override
  String get hide => 'Sakrij';
  @override
  String get off => 'Isključeno';
  @override
  String get offline => 'Oflajn';
  @override
  String get on => 'Uključeno';
  @override
  String get online => 'Onlajn';
  @override
  String get open => 'Otvori';
  @override
  String get queue => 'Red čekanja';
  @override
  String get quickSave => 'Brzo čuvanje';
  @override
  String get quickSaveFromFavorites => 'Brzo čuvanje sa omiljenih uređaja';
  @override
  String get renamed => 'Preimenovano';
  @override
  String get reset => 'Poništi promene';
  @override
  String get restart => 'Restartuj';
  @override
  String get settings => 'Podešavanja';
  @override
  String get skipped => 'Preskočeno';
  @override
  String get start => 'Pokreni';
  @override
  String get stop => 'Zaustavi';
  @override
  String get save => 'Sačuvaj';
  @override
  String get unchanged => 'Nepromenjeno';
  @override
  String get unknown => 'Nepoznato';
  @override
  String get noItemInClipboard => 'Privremena memorija je prazna.';
}

// Path: receiveTab
class Translations$receiveTab$sr extends Translations$receiveTab$en {
  Translations$receiveTab$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Primanje';
  @override
  late final Translations$receiveTab$infoBox$sr infoBox = Translations$receiveTab$infoBox$sr.internal(_root);
  @override
  late final Translations$receiveTab$quickSave$sr quickSave = Translations$receiveTab$quickSave$sr.internal(_root);
  @override
  String get link => 'Primi putem linka';
}

// Path: favoriteDevices
class Translations$favoriteDevices$sr extends Translations$favoriteDevices$en {
  Translations$favoriteDevices$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Omiljeni uređaji';
  @override
  String get other => 'Ostali uređaji';
  @override
  String get missing => 'Nije pronađen';
  @override
  String offlineGroup({required Object n}) => 'Nedostupni omiljeni uređaji (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Povezivanje sa uređajima nije uspelo (${n})';
  @override
  String get reconnect => 'Poveži se ponovo';
  @override
  String get refresh => 'Ponovo potraži nedostupne omiljene uređaje';
  @override
  String get remembered => 'Uređaj će ponovo biti izabran kada se veza uspostavi';
  @override
  String get connect => 'Poveži se';
  @override
  String get save => 'Dodaj i u omiljene';
  @override
  String get update => 'Ažuriraj i izaberi';
  @override
  String get removeFavorite => 'Ukloni iz omiljenih';
  @override
  String get ipRequired => 'Unesite IP adresu.';
  @override
  String get sticky => 'Pri ponovnom povezivanju Kaze proverava da li je to isti uređaj, čak i ako se adresa promenila.';
  @override
  String get fullAddress => 'Unesi celu IP adresu';
  @override
  String get shortAddress => 'Unesi samo poslednji broj';
  @override
  String get editAddress => 'Izmeni adresu';
  @override
  String get saveAndSelect => 'Sačuvaj i izaberi';
  @override
  String get check => 'Proveri uređaj';
  @override
  String get checkHint => 'Proverite naziv i adresu uređaja pre nego što ga dodate u omiljene.';
  @override
  String get updateHint => 'Uređaj je već među omiljenima. Nadimak se čuva i kada ažurirate adresu.';
}

// Path: sendTab
class Translations$sendTab$sr extends Translations$sendTab$en {
  Translations$sendTab$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Nema dovoljno prostora za izabrane stavke. Oslobodite prostor na ovom uređaju i pokušajte ponovo.';
  @override
  String get readFailed => 'Nije moguće pročitati izabrane stavke. Proverite da li su još dostupne i izaberite ih ponovo.';
  @override
  String get mediaFailed => 'Nije moguće otvoriti galeriju. Pokušajte ponovo ili izaberite fajl.';
  @override
  late final Translations$sendTab$mobile$sr mobile = Translations$sendTab$mobile$sr.internal(_root);
  @override
  String get ready => 'Spremno za prijem';
  @override
  String get startingReceiver => 'Prijem se pokreće';
  @override
  String get replaceContent => 'Zameni izbor';
  @override
  String get dropToReplace => 'Otpustite da zamenite trenutni izbor';
  @override
  String get noDevices => 'Nema uređaja u blizini';
  @override
  String get chooseDevice => 'Izaberi uređaj';
  @override
  String get connectByIp => 'Poveži se preko IP adrese';
  @override
  String get preparingShare => 'Priprema sadržaja za deljenje';
  @override
  String get connecting => 'Povezivanje sa uređajem';
  @override
  String get scanning => 'Pretraga uređaja u blizini…';
  @override
  String get discoveryHint => 'Otvorite Kaze na oba uređaja i povežite ih na istu mrežu.';
  @override
  String sendTo({required Object device}) => 'Pošalji na ${device}';
  @override
  String get ipSuffix => 'Poslednji oktet';
  @override
  String get dropHere => 'Prevucite fajlove ili foldere ovde';
  @override
  String get selectFiles => 'Izaberi fajlove';
  @override
  String get receiveHere => 'Primi sledeću grupu ovde';
  @override
  String get currentBatch => 'Poslednje primljeno';
  @override
  String get nextBatch => 'Sledeća grupa će biti sačuvana u folderu';
  @override
  String get restoreFolder => 'Koristi podrazumevani folder';
  @override
  String get invalidFolder => 'Za sledeći prenos izaberite jedan postojeći folder.';
  @override
  String get shareFailed => 'Neke deljene fajlove nije moguće otvoriti. Ponovo ih izaberite u aplikaciji Kaze.';
  @override
  String get pickerFailed => 'Nije moguće otvoriti sistemski birač fajlova. Pokušajte da podelite fajlove sa aplikacijom Kaze iz menadžera fajlova.';
  @override
  String get unreadableSelection => 'Neke izabrane fajlove nije moguće pročitati. Ponovo ih izaberite.';
  @override
  String get cameraFailed => 'Snimanje nije uspelo. Pokušajte ponovo ili izaberite fotografiju u odeljku „Albumi“.';
  @override
  String get transfers => 'Prenosi';
  @override
  String get chooseContent => 'Šta želite da pošaljete?';
  @override
  String get transfer => 'Prenos';
  @override
  String get attribution => 'Aplikacija Kaze je zasnovana na projektu LocalSend. Cedarflake je samostalno održava.';
  @override
  String get title => 'Pošalji';
  @override
  late final Translations$sendTab$selection$sr selection = Translations$sendTab$selection$sr.internal(_root);
  @override
  late final Translations$sendTab$picker$sr picker = Translations$sendTab$picker$sr.internal(_root);
  @override
  String get shareIntentInfo => 'Takođe, možete da koristite funkciju „Deli“ na svom mobilnom uređaju da biste lakše birali fajlove.';
  @override
  String get nearbyDevices => 'Uređaji u blizini';
  @override
  String get thisDevice => 'Ovaj uređaj';
  @override
  String get scan => 'Pretraga uređaja';
  @override
  String get manualSending => 'Pošalji ručno';
  @override
  String get sendMode => 'Režim slanja';
  @override
  late final Translations$sendTab$sendModes$sr sendModes = Translations$sendTab$sendModes$sr.internal(_root);
  @override
  String get sendModeHelp => 'Objašnjenje';
  @override
  String get help => 'Proverite da li su oba uređaja na istoj mreži.';
  @override
  String get placeItems => 'Postavite predmete za deljenje.';
}

// Path: settingsTab
class Translations$settingsTab$sr extends Translations$settingsTab$en {
  Translations$settingsTab$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Podešavanja';
  @override
  late final Translations$settingsTab$general$sr general = Translations$settingsTab$general$sr.internal(_root);
  @override
  late final Translations$settingsTab$receive$sr receive = Translations$settingsTab$receive$sr.internal(_root);
  @override
  late final Translations$settingsTab$send$sr send = Translations$settingsTab$send$sr.internal(_root);
  @override
  late final Translations$settingsTab$network$sr network = Translations$settingsTab$network$sr.internal(_root);
  @override
  late final Translations$settingsTab$other$sr other = Translations$settingsTab$other$sr.internal(_root);
  @override
  String get advancedSettings => 'Napredna podešavanja';
}

// Path: troubleshootPage
class Translations$troubleshootPage$sr extends Translations$troubleshootPage$en {
  Translations$troubleshootPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Otklanjanje grešaka';
  @override
  String get subTitle => 'Uporedite ova podešavanja na oba uređaja.';
  @override
  String get solution => 'Rešenje:';
  @override
  String get fixButton => 'Dozvoli dolazne veze';
  @override
  late final Translations$troubleshootPage$firewall$sr firewall = Translations$troubleshootPage$firewall$sr.internal(_root);
  @override
  late final Translations$troubleshootPage$noDiscovery$sr noDiscovery = Translations$troubleshootPage$noDiscovery$sr.internal(_root);
  @override
  late final Translations$troubleshootPage$noConnection$sr noConnection = Translations$troubleshootPage$noConnection$sr.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$sr extends Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mrežni interfejsi';
  @override
  String get info => 'Kaze podrazumevano koristi sve dostupne mreže. Izaberite koje da izuzmete, pa ponovo pokrenite prijem da primenite promene.';
  @override
  String get preview => 'Pregled';
  @override
  String get whitelist => 'Bela lista';
  @override
  String get blacklist => 'Crna lista';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$sr extends Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Delimično završeno';
  @override
  String get timedOut => 'Vreme je isteklo';
  @override
  String get declined => 'Odbijeno';
  @override
  String get withdrawn => 'Povučeno';
  @override
  String get canceled => 'Otkazano';
  @override
  String get failed => 'Neuspešno';
  @override
  String get clipboardFile => 'Fajl iz privremene memorije';
  @override
  String get clipboardExpired => 'Istekao je rok čuvanja fajla iz privremene memorije';
  @override
  String get earlier => 'Raniji zapisi';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: '${n} stavka',
    few: '${n} stavke',
    other: '${n} stavki',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: '${n} prenos',
    few: '${n} prenosa',
    other: '${n} prenosa',
  );
  @override
  String get title => 'Istorija';
  @override
  String get openFolder => 'Otvori folder';
  @override
  String get deleteHistory => 'Izbriši istoriju';
  @override
  String get empty => 'Još nema prenosa';
  @override
  String get hint => 'Ovde će se pojaviti poslati i primljeni fajlovi i poruke.';
  @override
  String get disabledHint => 'Da biste beležili nove prenose, u podešavanjima uključite „Sačuvaj u istoriji“.';
  @override
  late final Translations$receiveHistoryPage$entryActions$sr entryActions = Translations$receiveHistoryPage$entryActions$sr.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$sr extends Translations$apkPickerPage$en {
  Translations$apkPickerPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplikacije (APK)';
  @override
  String get excludeSystemApps => 'Izuzmi sistemske aplikacije';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Izuzmi aplikacije koje se ne pokreću';
  @override
  String get filters => 'Filtriraj aplikacije';
  @override
  String get noResults => 'Nema odgovarajućih aplikacija';
  @override
  String get loadFailed => 'Učitavanje spiska aplikacija nije uspelo';
  @override
  String apps({required Object n}) => 'Aplikacija: ${n}';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$sr extends Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sinhronizacija privremene memorije';
  @override
  String get clipboardSyncHint =>
      'Kad je sinhronizacija uključena na oba uređaja, slanje iz privremene memorije zamenjuje njen sadržaj na drugom uređaju. Kaze čuva fajlove 24 sata.';
  @override
  String get clipboardNotSaved => 'Čuvanje podešavanja nije uspelo. Sinhronizacija je isključena.';
  @override
  String get clipboardRevokePending =>
      'Sinhronizacija je za sada isključena. Pre ponovnog pokretanja aplikacije Kaze pokušajte ponovo da sačuvate podešavanje.';
  @override
  String get clipboardUnavailable => 'Potrebna je proverena šifrovana veza.';
  @override
  String get title => 'Detalji uređaja';
  @override
  String get nickname => 'Nadimak';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Vidljiv je samo na ovom uređaju. Ostavite polje prazno da biste koristili naziv uređaja.';
  @override
  String get favorite => 'Omiljeni';
  @override
  String get verify => 'Proveri identitet uređaja';
  @override
  String get verifyHint => 'Proverite da li se ikone ili digitalni otisci podudaraju na oba uređaja.';
  @override
  late final Translations$deviceDetailsPage$info$sr info = Translations$deviceDetailsPage$info$sr.internal(_root);
  @override
  late final Translations$deviceDetailsPage$channels$sr channels = Translations$deviceDetailsPage$channels$sr.internal(_root);
  @override
  late final Translations$deviceDetailsPage$logs$sr logs = Translations$deviceDetailsPage$logs$sr.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$sr extends Translations$verifyPage$en {
  Translations$verifyPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Proveri';
  @override
  String get icons => 'Ikone';
  @override
  String get text => 'Tekst';
  @override
  String get question => 'Da li izgleda isto na drugom uređaju?';
}

// Path: receivePage
class Translations$receivePage$sr extends Translations$receivePage$en {
  Translations$receivePage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Potvrda prijema nije uspela. Ponovo pokrenite prijem fajlova i zamolite pošiljaoca da pokuša ponovo.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: 'želi da vam pošalje ${n} fajl',
    few: 'želi da vam pošalje ${n} fajla',
    other: 'želi da vam pošalje ${n} fajlova',
  );
  @override
  String get subTitleMessage => 'poslao vam je poruku:';
  @override
  String get subTitleLink => 'poslao vam je link:';
  @override
  String get canceled => 'Pošiljalac je otkazao zahtev.';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$sr extends Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Neće biti primljeno';
  @override
  String selected({required Object selected, required Object total}) => 'Izabrano: ${selected} od ${total}';
  @override
  String get title => 'Opcije prijema';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Folder aplikacije';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Automatski isključeno jer postoje folderi.';
}

// Path: sendPage
class Translations$sendPage$sr extends Translations$sendPage$en {
  Translations$sendPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Izračunavanje kontrolne sume (${curr} / ${n})';
  @override
  String get waiting => 'Čeka se primalac';
  @override
  String get rejected => 'Primalac je odbio zahtev.';
  @override
  String get tooManyAttempts => 'Previše pokušaja unosa PIN-a';
  @override
  String get busy => 'Primalac je zauzet drugim zahtevom.';
}

// Path: progressPage
class Translations$progressPage$sr extends Translations$progressPage$en {
  Translations$progressPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Fajlovi su primljeni';
  @override
  String get sent => 'Fajlovi su poslati';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: '${n} fajl',
    few: '${n} fajla',
    other: '${n} fajlova',
  );
  @override
  String get retry => 'Pokušaj ponovo';
  @override
  String get titleSending => 'Slanje fajlova';
  @override
  String get titleReceiving => 'Primanje fajlova';
  @override
  String get savedToGallery => 'Sačuvano u galeriji';
  @override
  late final Translations$progressPage$total$sr total = Translations$progressPage$total$sr.internal(_root);
  @override
  late final Translations$progressPage$remainingTime$sr remainingTime = Translations$progressPage$remainingTime$sr.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$sr extends Translations$webSharePage$en {
  Translations$webSharePage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Deljenje putem linka';
  @override
  String get loading => 'Priprema linka za preuzimanje';
  @override
  String get stopping => 'Zaustavljanje deljenja putem linka';
  @override
  String get error => 'Priprema linka za preuzimanje nije uspela';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    n,
    one: 'Otvorite link u pregledaču',
    other: 'Otvorite jedan od ovih linkova u pregledaču',
  );
  @override
  String get requests => 'Zahtevi';
  @override
  String get noRequests => 'Još uvek nema zahteva.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Automatski prihvati zahteve';
  @override
  String get requirePin => 'Zahtevaj PIN';
  @override
  String pinHint({required Object pin}) => 'PIN: ${pin}';
  @override
  String get encryptionHint => 'Kaze koristi samopotpisani sertifikat. Pregledač može zatražiti potvrdu.';
  @override
  String pendingRequests({required Object n}) => 'Zahtevi na čekanju: ${n}';
}

// Path: webReceivePage
class Translations$webReceivePage$sr extends Translations$webReceivePage$en {
  Translations$webReceivePage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Primi putem linka';
}

// Path: aboutPage
class Translations$aboutPage$sr extends Translations$aboutPage$en {
  Translations$aboutPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'O aplikaciji Kaze';
  @override
  List<String> get description => [
    'Kaze prenosi fajlove, foldere i tekst između uređaja u istoj lokalnoj mreži. Nisu potrebni nalog ni veza sa internetom.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Saradnici';
  @override
  String get packagers => 'Pakeri';
  @override
  String get translators => 'Prevodioci';
  @override
  String get licenses => 'Licence softvera otvorenog koda';
  @override
  String get diagnostics => 'Dijagnostika';
  @override
  String get project => 'Kaze na platformi GitHub';
  @override
  String get credits => 'Autori projekta LocalSend';
}

// Path: donationPage
class Translations$donationPage$sr extends Translations$donationPage$en {
  Translations$donationPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donacija';
  @override
  String get info => 'LocalSend je besplatan, otvorenog koda i bez ikakvih oglasa. Ako vam se sviđa aplikacija, možete podržati razvoj donacijom.';
  @override
  String donate({required Object amount}) => 'Doniraj ${amount}';
  @override
  String get thanks => 'Hvala vam puno!';
  @override
  String get restore => 'Vrati kupovinu';
}

// Path: diagnostics
class Translations$diagnostics$sr extends Translations$diagnostics$en {
  Translations$diagnostics$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Režim otklanjanja grešaka';
  @override
  String get portableMode => 'Prenosivi režim';
  @override
  String get executable => 'Putanja izvršne datoteke';
  @override
  String get workingDirectory => 'Radna fascikla';
  @override
  String get settingsPath => 'Datoteka podešavanja';
  @override
  String get arguments => 'Parametri pokretanja';
  @override
  String get discovery => 'Otkrivanje uređaja';
  @override
  String get httpLogs => 'HTTP dnevnici';
  @override
  String get copyLogs => 'Kopiraj sve dnevnike';
  @override
  String get clearLogs => 'Obriši dnevnike';
  @override
  String get clearSettings => 'Obriši podešavanja';
  @override
  String get clearWarning => 'Obrisaće se podešavanja, omiljeni uređaji, istorija i identitet uređaja. Zatim ponovo pokrenite Kaze.';
  @override
  String get resetIdentity => 'Resetuj identitet uređaja';
  @override
  String get resetWarning => 'Kaze će napraviti novi identitet ovog uređaja. Ostali uređaji će morati ponovo da ga potvrde.';
  @override
  String get fingerprint => 'Otisak sertifikata (SHA-256)';
  @override
  String get certificate => 'Sertifikat';
  @override
  String get publicKey => 'Javni ključ';
}

// Path: changelogPage
class Translations$changelogPage$sr extends Translations$changelogPage$en {
  Translations$changelogPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Učitavanje evidencije promena nije uspelo.';
  @override
  String get translation => 'Prevod';
  @override
  String get mobile => 'Mobilni uređaji';
  @override
  String get desktop => 'Računari';
  @override
  String get breaking => 'Promena koja narušava kompatibilnost';
  @override
  String get other => 'Ostale promene';
  @override
  String get fixes => 'Ispravke grešaka';
  @override
  String get performance => 'Performanse';
  @override
  String get security => 'Bezbednost';
  @override
  String get features => 'Nove mogućnosti';
  @override
  String get title => 'Evidencija promena';
  @override
  String get preview => 'Probna verzija aplikacije Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'U Istraživaču fajlova izaberite folder za prijem sledeće grupe fajlova.',
      'Podelite fajlove iz aplikacije za Android ili ih izaberite u aplikaciji Kaze i pošaljite na više uređaja.',
      'Kaze čuva izvorno vreme izmene fajla kada to podržavaju i izvor i odredište.',
    ],
    '0.1.0-beta.1': [
      'Omiljeni uređaji su vidljivi i kada su van mreže. Datoteke dobijaju samo izabrani uređaji koji su na mreži.',
      'Pri povezivanju preko IP adrese izaberite zvezdicu da proverite uređaj i dodate ga u omiljene.',
      'Na telefonu ili tabletu dodirnite strelicu pored primaoca da promenite uređaj. Izbor datoteka ostaje sačuvan.',
      'Ako neke deljene datoteke ne mogu da se otvore, Kaze će vas obavestiti. Ostale su spremne za slanje.',
    ],
    '0.1.0-alpha.8': [
      'Na telefonu dodirnite ikonu uređaja na vrhu da vidite podatke o mreži ili uključite i isključite prijem.',
      'Na svakom uređaju otvorite detalje drugog i uključite „Sinhronizacija privremene memorije“. Iz odeljka „Privremena memorija“ pošaljite tekst ili podržane fajlove, pa ih nalepite na drugom uređaju. Samo kopiranje ne šalje ništa.',
      'U sistemu Windows u meniju prijema možete proveriti ili poništiti izbor foldera za sledeću grupu. Podrazumevani folder se ne menja.',
      'Otvorite prenos u istoriji da vidite koji su fajlovi stigli, čak i ako je prenos otkazan ili je stigao samo deo fajlova.',
      'Ako prenos ne uspe, Kaze sada objašnjava šta se dogodilo i šta možete da uradite.',
      'Preuzmite zaseban alat Kaze CLI za Windows, macOS ili Linux da biste slali fajlove, foldere i tekst iz terminala.',
    ],
    '0.1.0-alpha.7': [
      'Na tabletu s jednim oknom izaberite fajlove i medije iznad spiska uređaja. Uređaji u blizini pojavljuju se ispod dugmadi čim se povežu.',
      'U prikazu sa dva okna dodirnite red uređaja da ga izaberete. Zvezdica služi za upravljanje omiljenim uređajima, a dugme za informacije otvara detalje.',
      'Na tabletu sa dva okna dodirnite „Pošalji“ pre izbora uređaja. Izaberite jedan ili više uređaja ili zatvorite panel primalaca da biste zadržali nacrt.',
      'Kada okrenete tablet, izbor fajlova i primalaca ostaje sačuvan čak i kad je otvoren spisak omiljenih.',
    ],
    '0.1.0-alpha.6': [
      'Na računaru kliknite na „Pošalji“ da izaberete jedan ili više uređaja. Ako su već izabrani, prenos počinje odmah. Kaze pamti izbor za sledeću grupu.',
      'Na računaru kliknite na red uređaja da ga izaberete. Zvezdicom i dugmetom za informacije upravljajte omiljenim uređajima i pregledajte detalje bez promene izbora.',
      'Detalji uređaja, istorija i podešavanja sada imaju iste prelaze i poštuju sistemsko podešavanje za smanjeno kretanje.',
      'Pratite napredak svakog fajla. Kad zatvorite rezultate, neposlati fajlovi ostaju izabrani.',
      'Otvorite prenos u istoriji da vidite fajlove. Stariji zapisi o prijemu bez broja grupe prikazuju se zasebno.',
      'Na Android uređajima čuvajte primljene fajlove u sistemskom folderu „Preuzimanja“. Fotografije deljene iz galerije zadržavaju vreme izmene kada je dostupno.',
      'Preko deljenog linka preuzmite izabrane fajlove ili celu grupu kao ZIP arhivu.',
      'Izaberite APK za svoj Android uređaj da preuzmete manje ažuriranje.',
    ],
    '0.1.0-alpha.5': [
      'Na računaru i telefonu potražite novu ikonu sa prugastom vevericom.',
      'Isprobajte paletu boje kestena u svetloj ili tamnoj temi. U odeljku „Podešavanja → Boja“ izaberite Kaze umesto sistemske ili prilagođene boje.',
      'Na Android uređajima prugasta veverica se pojavljuje i na tematskim ikonama, u brzim podešavanjima i obaveštenjima o prenosu.',
      'Na sistemu macOS prethodni rezultat nestaje sa ikone na traci Dock kada zatvorite rezultate ili započnete novi prenos.',
    ],
    '0.1.0-alpha.4': [
      'Na vodoravnom ekranu telefona fajlovi i uređaji u blizini prikazani su uporedo. Dugme za slanje je dostupno i dok listate fajlove.',
      'Kad okrenete tablet ili promenite veličinu podeljenog prikaza, izbor fajlova i uređaja ostaje sačuvan. Široki prozori imaju dva okna.',
      'Listajte fotografije deljene sa Android uređaja dok se umanjeni prikazi učitavaju u pozadini.',
      'Kad zatvorite panel za deljenje, više se na trenutak ne prikazuje drugi uređaj ili prazan ekran aplikacije Kaze.',
      'Pri pregledu dolaznih fajlova dugački nazivi ostaju u jednom redu.',
    ],
    '0.1.0-alpha.3': [
      'Pratite napredak na ekranu prenosa i otvorite odredišni folder iz reda uređaja.',
      'Pregledajte dolazne fajlove, poruke i linkove na istom ekranu. Kad završite, vraćate se na prethodni izbor.',
      'Kad delite iz druge aplikacije za Android, ona ostaje vidljiva iza panela aplikacije Kaze.',
      'U Istraživaču fajlova u sistemu Windows potražite Kaze u meniju „Pošalji na“.',
    ],
    '0.1.0-alpha.2': [
      'Kad promenite veličinu prozora na računaru, uvećate ga ili vratite na prethodnu veličinu, uređaji u blizini i izabrani fajlovi ostaju jedni pored drugih.',
      'U podešavanjima uključite „Zapamti veličinu i položaj prozora“ da se Kaze otvori u poslednjoj veličini neuvećanog prozora.',
    ],
    '0.1.0-alpha.1': [
      'Pošaljite fajlove sa računara ili izaberite folder za sledeću grupu dolaznih fajlova.',
      'Podelite sadržaj iz aplikacije na telefonu, proverite izbor i izaberite jedan ili više uređaja.',
      'Izvorno vreme izmene fajlova se čuva kada to podržavaju i izvor i odredište.',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$sr extends Translations$whatsNewPage$en {
  Translations$whatsNewPage$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Šta je novo u ${version}';
  @override
  late final Translations$whatsNewPage$changes$sr changes = Translations$whatsNewPage$changes$sr.internal(_root);
}

// Path: aliasGenerator
class Translations$aliasGenerator$sr extends Translations$aliasGenerator$en {
  Translations$aliasGenerator$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Neodoljiva',
    'Prelepa',
    'Velika',
    'Bistra',
    'Čista',
    'Pametna',
    'Hladnjikava',
    'Slatka',
    'Lukava',
    'Odlučna',
    'Energetska',
    'Efikasna',
    'Fantastična',
    'Brza',
    'Fina',
    'Sveža',
    'Dobra',
    'Divna',
    'Velika',
    'Zgodna',
    'Vruća',
    'Nežna',
    'Ljubazna',
    'Mistična',
    'Uredna',
    'Lepa',
    'Strpljiva',
    'Prelepa',
    'Moćna',
    'Bogata',
    'Tajnovita',
    'Pametna',
    'Čvrsta',
    'Specijalna',
    'Budjava',
    'Jaka',
    'Uredna',
    'Mudra',
  ];
  @override
  List<String> get fruits => [
    'Jabuka',
    'Šljiva',
    'Banana',
    'Borovnica',
    'Ribizla',
    'Kajsija',
    'Šargarepa',
    'Trešnja',
    'Paprika',
    'Papričica',
    'Krompiruša',
    'Kupusara',
    'Rotkvica',
    'Lubenica',
    'Pečurka',
    'Mandarina',
    'Pomorandža',
    'Papaja',
    'Breskva',
    'Kruška',
    'Šišarka',
    'Dinja',
    'Bundeva',
    'Višnja',
    'Jagoda',
    'Dunja',
  ];

  /// In some languages, the adjective must be last. Not the case in Serbian, but serbian adjectives must have endings which depend on the gender of the noun. That's why we put all the Fruits with the female form and corresponding adjective endings in female form for this translation.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class Translations$dialogs$sr extends Translations$dialogs$en {
  Translations$dialogs$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$dialogs$addFile$sr addFile = Translations$dialogs$addFile$sr.internal(_root);
  @override
  late final Translations$dialogs$openFile$sr openFile = Translations$dialogs$openFile$sr.internal(_root);
  @override
  late final Translations$dialogs$addressInput$sr addressInput = Translations$dialogs$addressInput$sr.internal(_root);
  @override
  late final Translations$dialogs$cancelSession$sr cancelSession = Translations$dialogs$cancelSession$sr.internal(_root);
  @override
  late final Translations$dialogs$cannotOpenFile$sr cannotOpenFile = Translations$dialogs$cannotOpenFile$sr.internal(_root);
  @override
  late final Translations$dialogs$encryptionDisabledNotice$sr encryptionDisabledNotice = Translations$dialogs$encryptionDisabledNotice$sr.internal(
    _root,
  );
  @override
  late final Translations$dialogs$errorDialog$sr errorDialog = Translations$dialogs$errorDialog$sr.internal(_root);
  @override
  late final Translations$dialogs$favoriteDialog$sr favoriteDialog = Translations$dialogs$favoriteDialog$sr.internal(_root);
  @override
  late final Translations$dialogs$favoriteDeleteDialog$sr favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$sr.internal(_root);
  @override
  late final Translations$dialogs$favoriteEditDialog$sr favoriteEditDialog = Translations$dialogs$favoriteEditDialog$sr.internal(_root);
  @override
  late final Translations$dialogs$fileInfo$sr fileInfo = Translations$dialogs$fileInfo$sr.internal(_root);
  @override
  late final Translations$dialogs$fileNameInput$sr fileNameInput = Translations$dialogs$fileNameInput$sr.internal(_root);
  @override
  late final Translations$dialogs$historyClearDialog$sr historyClearDialog = Translations$dialogs$historyClearDialog$sr.internal(_root);
  @override
  late final Translations$dialogs$localNetworkUnauthorized$sr localNetworkUnauthorized = Translations$dialogs$localNetworkUnauthorized$sr.internal(
    _root,
  );
  @override
  late final Translations$dialogs$messageInput$sr messageInput = Translations$dialogs$messageInput$sr.internal(_root);
  @override
  late final Translations$dialogs$noFiles$sr noFiles = Translations$dialogs$noFiles$sr.internal(_root);
  @override
  late final Translations$dialogs$noPermission$sr noPermission = Translations$dialogs$noPermission$sr.internal(_root);
  @override
  late final Translations$dialogs$notAvailableOnPlatform$sr notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$sr.internal(_root);
  @override
  late final Translations$dialogs$qr$sr qr = Translations$dialogs$qr$sr.internal(_root);
  @override
  late final Translations$dialogs$quickActions$sr quickActions = Translations$dialogs$quickActions$sr.internal(_root);
  @override
  late final Translations$dialogs$quickSaveNotice$sr quickSaveNotice = Translations$dialogs$quickSaveNotice$sr.internal(_root);
  @override
  late final Translations$dialogs$quickSaveFromFavoritesNotice$sr quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$sr.internal(_root);
  @override
  late final Translations$dialogs$pin$sr pin = Translations$dialogs$pin$sr.internal(_root);
  @override
  late final Translations$dialogs$sendModeHelp$sr sendModeHelp = Translations$dialogs$sendModeHelp$sr.internal(_root);
  @override
  late final Translations$dialogs$zoom$sr zoom = Translations$dialogs$zoom$sr.internal(_root);
}

// Path: sanitization
class Translations$sanitization$sr extends Translations$sanitization$en {
  Translations$sanitization$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Naziv fajla ne može biti prazan';
  @override
  String get invalid => 'Naziv fajla sadrži nevažeće znakove';
}

// Path: tray
class Translations$tray$sr extends Translations$tray$en {
  Translations$tray$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Izađi iz aplikacije Kaze';
  @override
  String get closeWindows => 'Izađi';
}

// Path: web
class Translations$web$sr extends Translations$web$en {
  Translations$web$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Unesite PIN';
  @override
  String get invalidPin => 'Neispravan PIN';
  @override
  String get tooManyAttempts => 'Previše pokušaja';
  @override
  String get rejected => 'Odbijeno';
  @override
  String get files => 'Fajlovi';
  @override
  String get fileName => 'Naziv fajla';
  @override
  String get size => 'Veličina';
}

// Path: assetPicker
class Translations$assetPicker$sr extends Translations$assetPicker$en {
  Translations$assetPicker$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Potvrdi';
  @override
  String get cancel => 'Otkaži';
  @override
  String get edit => 'Izmeni';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Učitavanje neuspešno';
  @override
  String get original => 'Poreklo';
  @override
  String get preview => 'Pregled';
  @override
  String get select => 'Izaberi';
  @override
  String get emptyList => 'Očisti listu';
  @override
  String get unSupportedAssetType => 'Nepodržan tip fajla.';
  @override
  String get unableToAccessAll => 'Nije moguće pristupiti svim fajlovima na uređaju';
  @override
  String get viewingLimitedAssetsTip => 'Samo fajlovi za gledanje i albumi dostupni aplikaciji.';
  @override
  String get changeAccessibleLimitedAssets => 'Dodirnite da ažurirate dostupne fajlove';
  @override
  String get accessAllTip =>
      'Aplikacija može da pristupi samo nekim fajlovima na uređaju. Idite u sistemska podešavanja i dozvolite aplikaciji pristup svim medijima na uređaju.';
  @override
  String get goToSystemSettings => 'Idi u sistemska podešavanja';
  @override
  String get accessLimitedAssets => 'Nastavi sa ograničenim pristupom';
  @override
  String get accessiblePathName => 'Dostupni fajlovi';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Slika';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Ostali mediji';
  @override
  String get sActionPlayHint => 'pusti';
  @override
  String get sActionPreviewHint => 'pregled';
  @override
  String get sActionSelectHint => 'izaberi';
  @override
  String get sActionSwitchPathLabel => 'promeni putanju';
  @override
  String get sActionUseCameraHint => 'koristi kameru';
  @override
  String get sNameDurationLabel => 'trajanje';
  @override
  String get sUnitAssetCountLabel => 'broj';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$sr extends Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Naziv uređaja:';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$sr extends Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Pitaj svaki put';
  @override
  String get favorites => 'Samo omiljeni';
  @override
  String get on => 'Svi uređaji';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$sr extends Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Izaberi sadržaj';
  @override
  String get contentHint => 'Fajlovi, folderi, fotografije ili tekst';
  @override
  String get receiverOff => 'Prijem je isključen';
  @override
  String get stoppingReceiver => 'Prijem se zaustavlja';
  @override
  String get receiverInUse => 'Ovo možete promeniti kada se prenos i deljenje završe.';
  @override
  String get receiverChanged => 'Status prijema je promenjen. Proverite ga i pokušajte ponovo.';
  @override
  String get receiverStopFailed => 'Nije potvrđeno da je prijem zaustavljen.';
  @override
  String selected({required Object n}) => 'Izabrano: ${n}';
  @override
  String get clear => 'Očisti';
  @override
  String get cleared => 'Izbor je očišćen';
  @override
  String get undo => 'Opozovi';
  @override
  String get newDevice => 'Dodaj uređaj';
  @override
  String get to => 'Pošalji na';
  @override
  String several({required Object n}) => 'Pošalji na uređaje (${n})';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Pregledaj fajlove';
  @override
  String get browseHint => 'Izaberite više fajlova u sistemskom biraču fajlova';
  @override
  String get folder => 'Izaberi folder';
  @override
  String get folderHint => 'Uključi fajlove iz podfoldera';
  @override
  String get emptyFolder => 'U ovom folderu nema fajlova za slanje.';
  @override
  String get receive => 'Prihvatiti fajlove?';
}

// Path: sendTab.selection
class Translations$sendTab$selection$sr extends Translations$sendTab$selection$en {
  Translations$sendTab$selection$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Spremno za slanje';
  @override
  String get empty => 'Još ništa nije izabrano';
  @override
  String pasteHint({required Object shortcut}) => 'Pritisnite ${shortcut} da nalepite fajlove, slike ili tekst';
  @override
  String get remove => 'Ukloni iz izbora';
  @override
  String get clear => 'Očisti izbor';
  @override
  String get title => 'Izbor';
  @override
  String files({required Object files}) => 'Izabrano fajlova: ${files}';
  @override
  String size({required Object size}) => 'Veličina: ${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$sr extends Translations$sendTab$picker$en {
  Translations$sendTab$picker$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Kamera';
  @override
  String get albums => 'Albumi';
  @override
  String get images => 'Slike';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Video-snimci';
  @override
  String get otherFiles => 'Ostali fajlovi';
  @override
  String get file => 'Fajl';
  @override
  String get folder => 'Folder';
  @override
  String get media => 'Mediji';
  @override
  String get text => 'Tekst';
  @override
  String get app => 'Aplikacija';
  @override
  String get clipboard => 'Privremena memorija';
}

// Path: sendTab.sendModes
class Translations$sendTab$sendModes$sr extends Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Jedan primalac';
  @override
  String get multiple => 'Više primalaca';
  @override
  String get link => 'Deljenje putem linka';
}

// Path: settingsTab.general
class Translations$settingsTab$general$sr extends Translations$settingsTab$general$en {
  Translations$settingsTab$general$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Opšte';
  @override
  String get brightness => 'Tema';
  @override
  late final Translations$settingsTab$general$brightnessOptions$sr brightnessOptions = Translations$settingsTab$general$brightnessOptions$sr.internal(
    _root,
  );
  @override
  String get color => 'Boja';
  @override
  late final Translations$settingsTab$general$colorOptions$sr colorOptions = Translations$settingsTab$general$colorOptions$sr.internal(_root);
  @override
  String get language => 'Jezik';
  @override
  late final Translations$settingsTab$general$languageOptions$sr languageOptions = Translations$settingsTab$general$languageOptions$sr.internal(
    _root,
  );
  @override
  String get saveWindowPlacement => 'Sačuvaj položaj prozora nakon napuštanja';
  @override
  String get saveWindowPlacementWindows => 'Zapamti veličinu i položaj prozora';
  @override
  String get alwaysOnTop => 'Uvek na vrhu';
  @override
  String get alwaysOnTopUnavailable => 'Nije podržano na Wayland-u';
  @override
  String get minimizeToTray => 'Minimiziraj na sistemsku traku/traku menija prilikom zatvaranja';
  @override
  String get launchAtStartup => 'Automatski pokreni nakon prijave';
  @override
  String get launchMinimized => 'Automatsko pokretanje: Pokretanje skriveno';
  @override
  String get showInContextMenu => 'Prikaži Kaze u menijima Istraživača fajlova';
  @override
  String get contextMenuHint =>
      'Kliknite desnim tasterom na fajlove i izaberite „Pošalji na → Kaze“. Za prijem u neki folder kliknite desnim tasterom na prazno mesto u njemu.';
  @override
  String get softwareRendering => 'Softversko iscrtavanje';
  @override
  String get softwareRenderingDescription =>
      'Koristite ako prozor ostaje prazan, ima greške u prikazu ili se zatvara pri pokretanju. Primenjuje se nakon restartovanja.';
  @override
  String get animations => 'Animacije';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$sr extends Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Primanje';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Automatski završi';
  @override
  String get destination => 'Čuvanje u folder';
  @override
  String get downloads => 'Preuzimanja';
  @override
  String get saveToGallery => 'Sačuvaj medije u galeriju';
  @override
  String get saveToHistory => 'Sačuvaj u istoriji';
  @override
  String get verifyChecksums => 'Proveri kontrolne sume pri prijemu fajlova';
}

// Path: settingsTab.send
class Translations$settingsTab$send$sr extends Translations$settingsTab$send$en {
  Translations$settingsTab$send$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Slanje';
  @override
  String get shareViaLinkAutoAccept => 'Automatski prihvati zahteve u režimu „Deljenje putem linka“';
  @override
  String get createChecksums => 'Napravi kontrolne sume pri slanju fajlova';
}

// Path: settingsTab.network
class Translations$settingsTab$network$sr extends Translations$settingsTab$network$en {
  Translations$settingsTab$network$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mreža';
  @override
  String get needRestart => 'Ponovo pokrenite prijem da primenite promene';
  @override
  String get server => 'Prijem fajlova';
  @override
  String get alias => 'Naziv uređaja';
  @override
  String get deviceType => 'Tip uređaja';
  @override
  late final Translations$settingsTab$network$deviceTypes$sr deviceTypes = Translations$settingsTab$network$deviceTypes$sr.internal(_root);
  @override
  String get deviceModel => 'Model uređaja';
  @override
  String get port => 'Port';
  @override
  String get network => 'Mreža';
  @override
  late final Translations$settingsTab$network$networkOptions$sr networkOptions = Translations$settingsTab$network$networkOptions$sr.internal(_root);
  @override
  String get discoveryTimeout => 'Vreme čekanja na otkrivanje (ms)';
  @override
  String get invalidTimeout => 'Unesite ceo broj milisekundi veći od nule.';
  @override
  String get useSystemName => 'Koristi sistemski naziv';
  @override
  String get generateRandomAlias => 'Generiši naziv uređaja';
  @override
  String portWarning({required Object defaultPort}) =>
      'Ako koristite drugi port, ostali uređaji vas možda neće pronaći. Podrazumevani port: ${defaultPort}.';
  @override
  String get encryption => 'Šifrovanje';
  @override
  String get multicastGroup => 'Adresa za grupno slanje';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Ako koristite drugu adresu za grupno slanje, ostali uređaji vas možda neće pronaći. Podrazumevana adresa: ${defaultMulticast}.';
}

// Path: settingsTab.other
class Translations$settingsTab$other$sr extends Translations$settingsTab$other$en {
  Translations$settingsTab$other$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ostalo';
  @override
  String get support => 'Podržite LocalSend';
  @override
  String get donate => 'Doniraj';
  @override
  String get privacyPolicy => 'Politika privatnosti';
  @override
  String get termsOfUse => 'Uslovi korišćenja';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$sr extends Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Radnja nije uspela. Proverite dozvole ili ručno pregledajte podešavanja zaštitnog zida.';
  @override
  String confirm({required Object port}) =>
      'Ova pravila dozvoljavaju dolazne TCP i UDP veze na portu ${port} za sve mrežne profile. Windows će zatražiti dozvolu administratora.';
  @override
  String get preview => 'Pregledaj komande zaštitnog zida';
  @override
  String get symptom => 'Slanje radi, ali prijem ne radi';
  @override
  String solution({required Object port}) => 'Proverite da li zaštitni zid dozvoljava aplikaciji Kaze da prihvata TCP i UDP veze na portu ${port}.';
  @override
  String get openFirewall => 'Otvori podešavanja zaštitnog zida';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$sr extends Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Uređaj nije pronađen';
  @override
  String get solution =>
      'Povežite oba uređaja na istu lokalnu mrežu. Uporedite port, adresu za grupno slanje i podešavanja šifrovanja. Sa spiska uređaja možete se povezati i preko IP adrese.';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$sr extends Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nijedan uređaj ne može da se poveže';
  @override
  String get solution =>
      'Proverite da li je prijem uključen na oba uređaja. Neke mreže za goste izoluju uređaje. Isprobajte mrežu koja im omogućava da razmenjuju podatke.';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$sr extends Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Otvori fajl';
  @override
  String get showInFolder => 'Prikaži u folderu';
  @override
  String get info => 'Informacije';
  @override
  String get deleteFromHistory => 'Izbriši iz istorije';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$sr extends Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ime';
  @override
  String get version => 'Verzija';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$sr extends Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detalji veze';
  @override
  String get copy => 'Kopiraj adresu i port';
  @override
  String get encrypted => 'Šifrovana veza';
  @override
  String get unencrypted => 'Nešifrovana veza';
  @override
  String get mixed => 'Veza sa nekim adresama nije šifrovana';
  @override
  String get unavailable => 'Nema dostupne lokalne adrese';
  @override
  String get you => 'Vi';
  @override
  String get outgoing => 'Sa ovog uređaja';
  @override
  String get incoming => 'Sa drugog uređaja';
  @override
  String get unreachable => 'Povezivanje nije uspelo ni na jednoj adresi';
  @override
  String get works => 'Radi';
  @override
  String get notTested => 'Nije testirana';
  @override
  String get failed => 'Neuspešna';
  @override
  String get notSeen => 'Nije uočena';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$sr extends Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Istorija veza';
  @override
  String get empty => 'Još nema zabeleženih veza.';
  @override
  String get refresh => 'Osveži istoriju';
  @override
  String get copy => 'Kopiraj istoriju veza';
  @override
  String outbound({required Object protocol, required Object host}) => 'Povezano preko ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Povezivanje preko ${protocol} (${host}) nije uspelo: ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Dolazna veza preko ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Primljena najava (${host})';
}

// Path: progressPage.total
class Translations$progressPage$total$sr extends Translations$progressPage$total$en {
  Translations$progressPage$total$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$progressPage$total$title$sr title = Translations$progressPage$total$title$sr.internal(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fajlova: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Veličina: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Brzina: ${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$sr extends Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('sr'))(
    h,
    other: '${h} č',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class Translations$whatsNewPage$changes$sr extends Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$whatsNewPage$changes$v1_18_0$sr v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$sr.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$sr extends Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dodajte u izbor';
  @override
  String get content => 'Šta želite dodati?';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$sr extends Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Otvori fajl';
  @override
  String get content => 'Želite li da otvorite primljeni fajl?';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$sr extends Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Poveži se sa uređajem';
  @override
  String get hashtag => 'Heš-oznaka';
  @override
  String get ip => 'IP adresa';
  @override
  String get recentlyUsed => 'Nedavno korišćeno: ';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$sr extends Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Zaustaviti prenos?';
  @override
  String get content => 'Fajlove koji nisu u potpunosti preneti moraćete ponovo da pošaljete.';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$sr extends Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nije moguće otvoriti fajl';
  @override
  String content({required Object file}) => 'Proverite da li je fajl „${file}“ premešten, preimenovan ili izbrisan.';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$sr extends Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Šifrovanje onemogućeno';
  @override
  String get content => 'Kad je šifrovanje isključeno, prenos se odvija preko nešifrovane HTTP veze.';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$sr extends Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$sr extends Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Omiljeno';
  @override
  String get noFavorites => 'Još uvek nema omiljenih uređaja.';
  @override
  String get addFavorite => 'Dodaj';
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$sr extends Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ukloni iz omiljenih';
  @override
  String content({required Object name}) => 'Želite li da uklonite „${name}“ iz omiljenih?';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$sr extends Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Uređaj je već među omiljenima. Sačuvajte izmene da ažurirate njegove podatke.';
  @override
  String get titleAdd => 'Dodaj u omiljene';
  @override
  String get titleEdit => 'Izmeni omiljeni uređaj';
  @override
  String get name => 'Naziv uređaja';
  @override
  String get auto => '(automatski)';
  @override
  String get ip => 'IP adresa';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Unesite ceo broj između 1 i 65535.';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$sr extends Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informacije o fajlu';
  @override
  String get fileName => 'Naziv fajla:';
  @override
  String get path => 'Putanja:';
  @override
  String get size => 'Veličina:';
  @override
  String get sender => 'Pošiljalac:';
  @override
  String get time => 'Vreme:';
}

// Path: dialogs.fileNameInput
class Translations$dialogs$fileNameInput$sr extends Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Preimenuj fajl';
  @override
  String original({required Object original}) => 'Originalni naziv fajla: ${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$sr extends Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Obriši istoriju';
  @override
  String get content => 'Želite li zaista da očistite čitavu istoriju?';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$sr extends Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Nije moguće otvoriti podešavanja. Ručno proverite dozvole za Kaze.';
  @override
  String get title => 'Dozvoli pristup lokalnoj mreži';
  @override
  String get description =>
      'Da biste pronalazili uređaje u blizini i prenosili fajlove, u sistemskim podešavanjima dozvolite aplikaciji Kaze pristup lokalnoj mreži.';
  @override
  String get gotoSettings => 'Otvori podešavanja';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$sr extends Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Napišite poruku';
  @override
  String get multiline => 'Više redova';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$sr extends Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nije izabran nijedan fajl';
  @override
  String get content => 'Izaberite bar jedan fajl.';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$sr extends Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nema dozvole';
  @override
  String get content => 'Pristup je odbijen. U podešavanjima proverite dozvole za Kaze.';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$sr extends Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nije dostupno';
  @override
  String get content => 'Ova funkcija je dostupna samo na:';
}

// Path: dialogs.qr
class Translations$dialogs$qr$sr extends Translations$dialogs$qr$en {
  Translations$dialogs$qr$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR kod';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$sr extends Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Grupno preimenovanje';
  @override
  String get counter => 'Numerisanje';
  @override
  String get prefix => 'Prefiks naziva';
  @override
  String get padZero => 'Dodaj vodeće nule';
  @override
  String get sortBeforeCount => 'Prvo sortiraj po nazivu';
  @override
  String get random => 'Nasumično';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$sr extends Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Svako na ovoj mreži moći će da vam šalje fajlove bez potvrde.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$sr extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze će automatski prihvatati fajlove sa omiljenih uređaja.',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$sr extends Translations$dialogs$pin$en {
  Translations$dialogs$pin$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Svako ko otvori link za preuzimanje moraće da unese ovaj PIN.';
  @override
  String get receiveHint => 'Za slanje fajlova na ovaj uređaj pošiljaoci će morati da unesu ovaj PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Pogrešan PIN. Pokušajte ponovo.';
  @override
  String get setTitle => 'Podesi PIN';
  @override
  String get title => 'Unesite PIN';
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$sr extends Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Režimi slanja';
  @override
  String get single => 'Pošaljite na jedan uređaj. Po završetku prenosa izbor se briše.';
  @override
  String get multiple => 'Zadržite izbor da biste sadržaj poslali na još uređaja.';
  @override
  String get link => 'Podelite link da bi drugi na istoj mreži mogli da preuzmu izabrane fajlove u pregledaču.';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$sr extends Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uvećaj link';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$sr extends Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistemska';
  @override
  String get dark => 'Tamna';
  @override
  String get light => 'Svetla';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$sr extends Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistemska';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Prilagođeno';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$sr extends Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistemski';
  @override
  String get search => 'Pretraga jezika';
  @override
  String get noResults => 'Nijedan jezik nije pronađen';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$sr extends Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobilni uređaj';
  @override
  String get desktop => 'Računar';
  @override
  String get web => 'Pregledač';
  @override
  String get headless => 'Komandna linija';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class Translations$settingsTab$network$networkOptions$sr extends Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Sve';
  @override
  String get filtered => 'Filtrirane';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$sr extends Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Ukupan napredak (${time})';
  @override
  String get finishedError => 'Završeno sa greškom';
  @override
  String get canceledSender => 'Pošiljalac je otkazao';
  @override
  String get canceledReceiver => 'Primalac je otkazao';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$sr extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$sr.internal(TranslationsSr root) : this._root = root, super.internal(root);

  final TranslationsSr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Šifrovanje više ne usporava prenose. Ponovo je omogućeno na ovom uređaju ako ste ga ranije isključili.',
    'Zahtevi od omiljenih se sada automatski prihvataju. Ovo je podrazumevano uključeno i može se isključiti u podešavanjima.',
    'Na Android-u, prenosi se nastavljaju dok je aplikacija u pozadini ili je ekran isključen. Na iOS-u, aplikacija i dalje mora ostati u prvom planu.',
  ];
}
