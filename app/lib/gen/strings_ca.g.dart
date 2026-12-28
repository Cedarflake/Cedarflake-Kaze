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
class TranslationsCa extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsCa({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ca,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ca>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsCa _root = this; // ignore: unused_field

  @override
  TranslationsCa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsCa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ca safety = _Translations$safety$ca._(_root);
  @override
  late final _Translations$failures$ca failures = _Translations$failures$ca._(_root);
  @override
  late final _Translations$general$ca general = _Translations$general$ca._(_root);
  @override
  late final _Translations$receiveTab$ca receiveTab = _Translations$receiveTab$ca._(_root);
  @override
  late final _Translations$favoriteDevices$ca favoriteDevices = _Translations$favoriteDevices$ca._(_root);
  @override
  late final _Translations$sendTab$ca sendTab = _Translations$sendTab$ca._(_root);
  @override
  late final _Translations$settingsTab$ca settingsTab = _Translations$settingsTab$ca._(_root);
  @override
  late final _Translations$troubleshootPage$ca troubleshootPage = _Translations$troubleshootPage$ca._(_root);
  @override
  late final _Translations$networkInterfacesPage$ca networkInterfacesPage = _Translations$networkInterfacesPage$ca._(_root);
  @override
  late final _Translations$receiveHistoryPage$ca receiveHistoryPage = _Translations$receiveHistoryPage$ca._(_root);
  @override
  late final _Translations$apkPickerPage$ca apkPickerPage = _Translations$apkPickerPage$ca._(_root);
  @override
  late final _Translations$deviceDetailsPage$ca deviceDetailsPage = _Translations$deviceDetailsPage$ca._(_root);
  @override
  late final _Translations$verifyPage$ca verifyPage = _Translations$verifyPage$ca._(_root);
  @override
  late final _Translations$receivePage$ca receivePage = _Translations$receivePage$ca._(_root);
  @override
  late final _Translations$receiveOptionsPage$ca receiveOptionsPage = _Translations$receiveOptionsPage$ca._(_root);
  @override
  late final _Translations$sendPage$ca sendPage = _Translations$sendPage$ca._(_root);
  @override
  late final _Translations$progressPage$ca progressPage = _Translations$progressPage$ca._(_root);
  @override
  late final _Translations$webSharePage$ca webSharePage = _Translations$webSharePage$ca._(_root);
  @override
  late final _Translations$webReceivePage$ca webReceivePage = _Translations$webReceivePage$ca._(_root);
  @override
  late final _Translations$aboutPage$ca aboutPage = _Translations$aboutPage$ca._(_root);
  @override
  late final _Translations$donationPage$ca donationPage = _Translations$donationPage$ca._(_root);
  @override
  late final _Translations$diagnostics$ca diagnostics = _Translations$diagnostics$ca._(_root);
  @override
  late final _Translations$changelogPage$ca changelogPage = _Translations$changelogPage$ca._(_root);
  @override
  late final _Translations$whatsNewPage$ca whatsNewPage = _Translations$whatsNewPage$ca._(_root);
  @override
  late final _Translations$aliasGenerator$ca aliasGenerator = _Translations$aliasGenerator$ca._(_root);
  @override
  late final _Translations$dialogs$ca dialogs = _Translations$dialogs$ca._(_root);
  @override
  late final _Translations$sanitization$ca sanitization = _Translations$sanitization$ca._(_root);
  @override
  late final _Translations$tray$ca tray = _Translations$tray$ca._(_root);
  @override
  late final _Translations$web$ca web = _Translations$web$ca._(_root);
  @override
  late final _Translations$assetPicker$ca assetPicker = _Translations$assetPicker$ca._(_root);
}

// Path: safety
class _Translations$safety$ca extends Translations$safety$en {
  _Translations$safety$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispositiu sense verificar';
  @override
  String get review => 'Comproveu l\'origen abans d\'acceptar';
  @override
  String get manual => 'Obriu el fitxer des del gestor de fitxers';
  @override
  String get manualHint => 'El Kaze ha desat el fitxer, però no l\'obrirà. Comproveu-ne el nom i l\'origen abans d\'obrir-lo.';
}

// Path: failures
class _Translations$failures$ca extends Translations$failures$en {
  _Translations$failures$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'No s\'ha pogut actualitzar l\'historial. Torneu-ho a provar.';
  @override
  String get deviceName => 'No s\'ha pogut obtenir el nom del dispositiu. Escriviu-ne un o genereu-ne un de nou.';
  @override
  String get setting => 'No s\'ha pogut desar aquest ajust. Torneu-ho a provar.';
  @override
  String get pinLimit => 'Abans de tornar a enviar els fitxers, demaneu al destinatari que comprovi el PIN i reiniciï la recepció.';
  @override
  String get clipboardRead => 'No s\'ha pogut llegir el porta-retalls. Torneu a copiar l\'element i proveu-ho de nou.';
  @override
  String get clipboardWrite => 'No s\'ha pogut actualitzar el porta-retalls';
  @override
  String get clipboardWriteHint => 'El Kaze ha rebut el contingut. Podeu copiar-lo des de la transferència.';
  @override
  String get clipboardRevoked =>
      'La sincronització del porta-retalls està desactivada per a aquest dispositiu. Inicieu una altra transferència per enviar el contingut de la manera habitual.';
  @override
  String get clipboardMissing => 'Un fitxer que heu copiat ja no està disponible. Torneu-lo a copiar.';
  @override
  String get unreachable => 'No es pot connectar amb el dispositiu receptor';
  @override
  String get unreachableHint => 'Connecteu els dos dispositius a la mateixa xarxa. Obriu el Kaze a l\'altre dispositiu i activeu-hi la recepció.';
  @override
  String get address => 'No es pot connectar amb aquest dispositiu';
  @override
  String get addressHint => 'Comproveu l\'adreça i el port, i assegureu-vos que l\'altre dispositiu estigui a punt per rebre fitxers.';
  @override
  String get localAddress => 'L\'adreça correspon a aquest dispositiu';
  @override
  String get localAddressHint => 'Introduïu l\'adreça del dispositiu al qual us voleu connectar.';
  @override
  String get identity => 'No s\'ha pogut verificar aquest dispositiu';
  @override
  String get identityHint => 'Confirmeu les dades del dispositiu amb l\'altra persona i torneu-lo a seleccionar.';
  @override
  String get timeout => 'S\'ha esgotat el temps d\'espera de la connexió';
  @override
  String get timeoutHint => 'Comproveu la connexió dels dos dispositius i torneu-ho a provar.';
  @override
  String get interrupted => 'S\'ha interromput la transferència';
  @override
  String get interruptedHint =>
      'Comproveu quins fitxers han arribat. Quan es restableixi la connexió, el remitent podrà tornar a enviar els que faltin.';
  @override
  String get busy => 'Encara s\'està acabant la transferència anterior';
  @override
  String get busyHint => 'Torneu-ho a provar d\'aquí a uns instants.';
  @override
  String get expired => 'La petició ha caducat';
  @override
  String get expiredHint => 'Demaneu al remitent que torni a enviar els fitxers.';
  @override
  String get checksum => 'Ha fallat la verificació del fitxer';
  @override
  String get checksumHint => 'Les dades rebudes no coincideixen amb el fitxer original. Repetiu la transferència.';
  @override
  String get storage => 'No hi ha prou espai';
  @override
  String get storageHint => 'Allibereu espai o trieu una altra carpeta i demaneu al remitent que torni a enviar els fitxers que faltin.';
  @override
  String get save => 'No s\'ha pogut desar el fitxer';
  @override
  String get saveHint => 'Comproveu la carpeta de destinació i els permisos d\'escriptura. Després, demaneu al remitent que ho torni a provar.';
  @override
  String get unreadable => 'No es pot llegir el fitxer';
  @override
  String get unreadableHint => 'Comproveu que el fitxer encara hi sigui i torneu-lo a seleccionar.';
  @override
  String get send => 'No s\'ha pogut completar l\'enviament';
  @override
  String get sendHint => 'Comproveu els fitxers seleccionats i el dispositiu receptor i torneu-ho a provar.';
  @override
  String get receive => 'No s\'ha pogut completar la recepció';
  @override
  String get receiveHint => 'Comproveu la carpeta de destinació i la xarxa. Després, demaneu al remitent que ho torni a provar.';
  @override
  String get notSent => 'Sense enviar';
  @override
  String get notReceived => 'Sense rebre';
  @override
  String get unconfirmed => 'No s\'ha pogut confirmar el lliurament';
  @override
  String get unconfirmedHint => 'Comproveu si els fitxers han arribat al dispositiu receptor abans de tornar-los a enviar.';
  @override
  String get startup => 'No s\'ha pogut iniciar el Kaze';
  @override
  String get startupHint => 'Tanqueu el Kaze i torneu-lo a obrir.';
  @override
  String get receiver => 'No s\'ha pogut iniciar la recepció. Comproveu la configuració de la xarxa i el port i torneu-ho a provar.';
  @override
  String get folder => 'No s\'ha pogut obrir la carpeta. Comproveu que encara existeixi.';
  @override
  String get gallery => 'No s\'han pogut obrir les fotos. Obriu la galeria per veure els elements desats.';
  @override
  String get destination => 'No es pot desar en aquesta carpeta. Trieu-ne una altra.';
  @override
  String get copy => 'No s\'ha pogut copiar al porta-retalls. Torneu-ho a provar.';
  @override
  String get openLink => 'No s\'ha pogut obrir l\'enllaç. Comproveu l\'adreça o copieu-la al navegador.';
  @override
  String get logs => 'No s\'ha pogut carregar l\'historial de connexions';
  @override
  String get refreshLogs => 'No s\'ha pogut actualitzar l\'historial. Es mostren els registres anteriors.';
  @override
  String get shareLink => 'Comproveu la xarxa i assegureu-vos que la recepció estigui activada. Després, torneu-ho a provar.';
  @override
  String get share => 'No s\'han pogut compartir aquests elements. Torneu a seleccionar els fitxers o el dispositiu.';
  @override
  String get favorite => 'No s\'han pogut actualitzar els preferits. Torneu-ho a provar.';
  @override
  String get nickname => 'No s\'ha pogut desar l\'àlies. Torneu-ho a provar.';
  @override
  String get summary => 'Transferència incompleta';
}

// Path: general
class _Translations$general$ca extends Translations$general$en {
  _Translations$general$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Accepta';
  @override
  String get accepted => 'Acceptat';
  @override
  String get add => 'Afegeix';
  @override
  String get advanced => 'Avançades';
  @override
  String get cancel => 'Cancel·la';
  @override
  String get close => 'Tanca';
  @override
  String get confirm => 'Confirma';
  @override
  String get continueStr => 'Continua';
  @override
  String get copy => 'Copia';
  @override
  String get copiedToClipboard => 'S\'ha copiat al porta-retalls';
  @override
  String get decline => 'Rebutja';
  @override
  String get done => 'Fet';
  @override
  String get delete => 'Elimina';
  @override
  String get edit => 'Edita';
  @override
  String get error => 'Error';
  @override
  String get example => 'Exemple';
  @override
  String get files => 'Fitxers';
  @override
  String get finished => 'Finalitzat';
  @override
  String get hide => 'Amaga';
  @override
  String get off => 'Desactivat';
  @override
  String get offline => 'Desconnectat';
  @override
  String get on => 'Activat';
  @override
  String get online => 'En línia';
  @override
  String get open => 'Obre';
  @override
  String get queue => 'Cua';
  @override
  String get quickSave => 'Desat automàtic';
  @override
  String get quickSaveFromFavorites => 'Desat automàtic dels preferits';
  @override
  String get renamed => 'S\'ha canviat el nom';
  @override
  String get reset => 'Desfés els canvis';
  @override
  String get restart => 'Reinicia';
  @override
  String get settings => 'Configuració';
  @override
  String get skipped => 'Omès';
  @override
  String get start => 'Inicia';
  @override
  String get stop => 'Atura';
  @override
  String get save => 'Desa';
  @override
  String get unchanged => 'Sense canvis';
  @override
  String get unknown => 'Desconegut';
  @override
  String get noItemInClipboard => 'No hi ha elements al porta-retalls.';
}

// Path: receiveTab
class _Translations$receiveTab$ca extends Translations$receiveTab$en {
  _Translations$receiveTab$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recepció';
  @override
  late final _Translations$receiveTab$infoBox$ca infoBox = _Translations$receiveTab$infoBox$ca._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ca quickSave = _Translations$receiveTab$quickSave$ca._(_root);
  @override
  String get link => 'Rep mitjançant un enllaç';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ca extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Preferits';
  @override
  String get other => 'Altres dispositius';
  @override
  String get missing => 'No s\'ha trobat';
  @override
  String offlineGroup({required Object n}) => 'Preferits no disponibles (${n})';
  @override
  String reconnectFailed({required Object n}) => 'No s’ha pogut connectar amb ${n} dispositius';
  @override
  String get reconnect => 'Torna a connectar';
  @override
  String get refresh => 'Torna a cercar els preferits no disponibles';
  @override
  String get remembered => 'El dispositiu es tornarà a seleccionar quan es reconnecti';
  @override
  String get connect => 'Connecta';
  @override
  String get save => 'També als preferits';
  @override
  String get update => 'Actualitza i selecciona';
  @override
  String get removeFavorite => 'Treu dels preferits';
  @override
  String get ipRequired => 'Introduïu una adreça IP.';
  @override
  String get sticky => 'En reconnectar, el Kaze comprova que sigui el mateix dispositiu, encara que en canvieu l\'adreça.';
  @override
  String get fullAddress => 'Introdueix l\'adreça IP completa';
  @override
  String get shortAddress => 'Fes servir només l\'últim octet';
  @override
  String get editAddress => 'Edita l\'adreça';
  @override
  String get saveAndSelect => 'Desa i selecciona';
  @override
  String get check => 'Revisa el dispositiu';
  @override
  String get checkHint => 'Comproveu el nom i l\'adreça abans d\'afegir el dispositiu als preferits.';
  @override
  String get updateHint => 'Aquest dispositiu ja és als preferits. Si n\'actualitzeu l\'adreça, es conservarà l\'àlies.';
}

// Path: sendTab
class _Translations$sendTab$ca extends Translations$sendTab$en {
  _Translations$sendTab$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'No hi ha prou espai per afegir aquests elements. Allibereu espai al dispositiu i torneu-ho a provar.';
  @override
  String get readFailed => 'No s\'han pogut llegir els elements seleccionats. Comproveu que encara estiguin disponibles i torneu-los a seleccionar.';
  @override
  String get mediaFailed => 'No s\'ha pogut obrir la fototeca. Torneu-ho a provar o trieu un fitxer.';
  @override
  late final _Translations$sendTab$mobile$ca mobile = _Translations$sendTab$mobile$ca._(_root);
  @override
  String get ready => 'A punt per rebre';
  @override
  String get startingReceiver => 'S\'està iniciant la recepció';
  @override
  String get replaceContent => 'Substitueix la selecció';
  @override
  String get dropToReplace => 'Deixeu anar els fitxers per substituir la selecció';
  @override
  String get noDevices => 'No hi ha dispositius a prop';
  @override
  String get chooseDevice => 'Tria un dispositiu';
  @override
  String get connectByIp => 'Connecta per IP';
  @override
  String get preparingShare => 'S\'està preparant el contingut compartit';
  @override
  String get connecting => 'S\'està connectant amb el dispositiu';
  @override
  String get scanning => 'S\'estan cercant dispositius propers…';
  @override
  String get discoveryHint => 'Connecteu els dos dispositius a la mateixa xarxa i obriu el Kaze a tots dos.';
  @override
  String sendTo({required Object device}) => 'Envia a ${device}';
  @override
  String get ipSuffix => 'Últim octet';
  @override
  String get dropHere => 'Deixeu anar fitxers o carpetes aquí';
  @override
  String get selectFiles => 'Selecciona fitxers';
  @override
  String get receiveHere => 'Rep aquí el lot següent';
  @override
  String get currentBatch => 'Última recepció';
  @override
  String get nextBatch => 'El lot següent es desarà a';
  @override
  String get restoreFolder => 'Fes servir la carpeta per defecte';
  @override
  String get invalidFolder => 'Trieu una sola carpeta existent per a la transferència següent.';
  @override
  String get shareFailed => 'No s\'han pogut obrir alguns fitxers compartits. Torneu-los a seleccionar al Kaze.';
  @override
  String get pickerFailed => 'No s\'ha pogut obrir el selector del sistema. Proveu de compartir els fitxers amb el Kaze des del gestor de fitxers.';
  @override
  String get unreadableSelection => 'No s\'han pogut llegir alguns fitxers seleccionats. Torneu-los a seleccionar.';
  @override
  String get cameraFailed => 'No s\'ha pogut fer la foto. Torneu-ho a provar o trieu-ne una a Àlbums.';
  @override
  String get transfers => 'Transferències';
  @override
  String get chooseContent => 'Trieu què voleu enviar';
  @override
  String get transfer => 'Transferència';
  @override
  String get attribution => 'El Kaze es basa en el LocalSend. Cedarflake s\'encarrega de mantenir-lo de manera independent.';
  @override
  String get title => 'Envia';
  @override
  late final _Translations$sendTab$selection$ca selection = _Translations$sendTab$selection$ca._(_root);
  @override
  late final _Translations$sendTab$picker$ca picker = _Translations$sendTab$picker$ca._(_root);
  @override
  String get shareIntentInfo => 'També podeu fer servir l\'opció «Comparteix» del mòbil per seleccionar fitxers més fàcilment.';
  @override
  String get nearbyDevices => 'Dispositius propers';
  @override
  String get thisDevice => 'Aquest dispositiu';
  @override
  String get scan => 'Cerca dispositius';
  @override
  String get manualSending => 'Enviament manual';
  @override
  String get sendMode => 'Mode d\'enviament';
  @override
  late final _Translations$sendTab$sendModes$ca sendModes = _Translations$sendTab$sendModes$ca._(_root);
  @override
  String get sendModeHelp => 'Explicació';
  @override
  String get help => 'Comproveu que els dos dispositius estiguin connectats a la mateixa xarxa.';
  @override
  String get placeItems => 'Afegiu els elements que voleu compartir.';
}

// Path: settingsTab
class _Translations$settingsTab$ca extends Translations$settingsTab$en {
  _Translations$settingsTab$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Configuració';
  @override
  late final _Translations$settingsTab$general$ca general = _Translations$settingsTab$general$ca._(_root);
  @override
  late final _Translations$settingsTab$receive$ca receive = _Translations$settingsTab$receive$ca._(_root);
  @override
  late final _Translations$settingsTab$send$ca send = _Translations$settingsTab$send$ca._(_root);
  @override
  late final _Translations$settingsTab$network$ca network = _Translations$settingsTab$network$ca._(_root);
  @override
  late final _Translations$settingsTab$other$ca other = _Translations$settingsTab$other$ca._(_root);
  @override
  String get advancedSettings => 'Configuració avançada';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ca extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Solució de problemes';
  @override
  String get subTitle => 'Compareu aquests ajustos als dos dispositius.';
  @override
  String get solution => 'Solució:';
  @override
  String get fixButton => 'Permet les connexions entrants';
  @override
  late final _Translations$troubleshootPage$firewall$ca firewall = _Translations$troubleshootPage$firewall$ca._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ca noDiscovery = _Translations$troubleshootPage$noDiscovery$ca._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ca noConnection = _Translations$troubleshootPage$noConnection$ca._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ca extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfícies de xarxa';
  @override
  String get info =>
      'Per defecte, el Kaze fa servir totes les xarxes disponibles. Trieu quines voleu excloure i reinicieu la recepció per aplicar els canvis.';
  @override
  String get preview => 'Previsualitza';
  @override
  String get whitelist => 'Llista de permeses';
  @override
  String get blacklist => 'Llista de denegades';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ca extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Parcialment completada';
  @override
  String get timedOut => 'Temps esgotat';
  @override
  String get declined => 'Rebutjada';
  @override
  String get withdrawn => 'Retirada';
  @override
  String get canceled => 'Cancel·lada';
  @override
  String get failed => 'Fallida';
  @override
  String get clipboardFile => 'Fitxer del porta-retalls';
  @override
  String get clipboardExpired => 'El fitxer del porta-retalls ha caducat';
  @override
  String get earlier => 'Registres anteriors';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
    n,
    one: '1 element',
    other: '${n} elements',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
    n,
    one: '1 transferència',
    other: '${n} transferències',
  );
  @override
  String get title => 'Historial';
  @override
  String get openFolder => 'Obre la carpeta';
  @override
  String get deleteHistory => 'Elimina l\'historial';
  @override
  String get empty => 'Encara no hi ha transferències';
  @override
  String get hint => 'Aquí es mostraran els fitxers i els missatges que envieu i rebeu.';
  @override
  String get disabledHint => 'Activeu «Desa a l\'historial» a Configuració per registrar les transferències noves.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ca entryActions = _Translations$receiveHistoryPage$entryActions$ca._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ca extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplicacions (APK)';
  @override
  String get excludeSystemApps => 'Exclou les aplicacions del sistema';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Exclou les aplicacions que no es poden obrir';
  @override
  String get filters => 'Filtra les aplicacions';
  @override
  String get noResults => 'Cap aplicació coincideix amb la cerca';
  @override
  String get loadFailed => 'No s\'han pogut carregar les aplicacions';
  @override
  String apps({required Object n}) => 'Aplicacions: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ca extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronitza el porta-retalls';
  @override
  String get clipboardSyncHint =>
      'Si activeu la sincronització als dos dispositius, el que envieu des de «Porta-retalls» substituirà el contingut del porta-retalls de l\'altre dispositiu. El Kaze conserva els fitxers durant 24 hores.';
  @override
  String get clipboardNotSaved => 'No s\'ha pogut desar aquest ajust. La sincronització està desactivada.';
  @override
  String get clipboardRevokePending => 'La sincronització està desactivada de moment. Torneu a desar l\'ajust abans de reiniciar el Kaze.';
  @override
  String get clipboardUnavailable => 'Cal una connexió xifrada i verificada.';
  @override
  String get title => 'Detalls del dispositiu';
  @override
  String get nickname => 'Àlies';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Només es veurà en aquest dispositiu. Deixeu el camp en blanc per fer servir el nom del dispositiu.';
  @override
  String get favorite => 'Preferit';
  @override
  String get verify => 'Verifica la identitat';
  @override
  String get verifyHint => 'Comproveu que les icones o les empremtes digitals coincideixin als dos dispositius.';
  @override
  late final _Translations$deviceDetailsPage$info$ca info = _Translations$deviceDetailsPage$info$ca._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ca channels = _Translations$deviceDetailsPage$channels$ca._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ca logs = _Translations$deviceDetailsPage$logs$ca._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ca extends Translations$verifyPage$en {
  _Translations$verifyPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verifica';
  @override
  String get icons => 'Icones';
  @override
  String get text => 'Text';
  @override
  String get question => 'Es veu igual a l\'altre dispositiu?';
}

// Path: receivePage
class _Translations$receivePage$ca extends Translations$receivePage$en {
  _Translations$receivePage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'No s\'ha pogut confirmar la recepció. Reinicieu la recepció de fitxers i demaneu al remitent que ho torni a provar.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
    n,
    one: 'vol enviar-vos un fitxer',
    other: 'vol enviar-vos ${n} fitxers',
  );
  @override
  String get subTitleMessage => 'us ha enviat un missatge:';
  @override
  String get subTitleLink => 'us ha enviat un enllaç:';
  @override
  String get canceled => 'El remitent ha cancel·lat la petició.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ca extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'No es rebrà';
  @override
  String selected({required Object selected, required Object total}) => 'Selecció: ${selected} de ${total}';
  @override
  String get title => 'Opcions de recepció';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Carpeta de l\'aplicació';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'S\'ha desactivat automàticament perquè hi ha carpetes.';
}

// Path: sendPage
class _Translations$sendPage$ca extends Translations$sendPage$en {
  _Translations$sendPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'S\'està calculant la suma de verificació (${curr} / ${n})';
  @override
  String get waiting => 'S\'està esperant el destinatari';
  @override
  String get rejected => 'El destinatari ha rebutjat la petició.';
  @override
  String get tooManyAttempts => 'Massa intents d\'introduir el PIN';
  @override
  String get busy => 'El destinatari està ocupat amb una altra petició.';
}

// Path: progressPage
class _Translations$progressPage$ca extends Translations$progressPage$en {
  _Translations$progressPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Fitxers rebuts';
  @override
  String get sent => 'Fitxers enviats';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
    n,
    one: '1 fitxer',
    other: '${n} fitxers',
  );
  @override
  String get retry => 'Torna-ho a provar';
  @override
  String get titleSending => 'S\'estan enviant els fitxers';
  @override
  String get titleReceiving => 'S\'estan rebent els fitxers';
  @override
  String get savedToGallery => 'Desat a Fotos';
  @override
  late final _Translations$progressPage$total$ca total = _Translations$progressPage$total$ca._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ca remainingTime = _Translations$progressPage$remainingTime$ca._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ca extends Translations$webSharePage$en {
  _Translations$webSharePage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Comparteix amb un enllaç';
  @override
  String get loading => 'S\'està preparant l\'enllaç de baixada';
  @override
  String get stopping => 'S\'està deixant de compartir l\'enllaç';
  @override
  String get error => 'No s\'ha pogut preparar l\'enllaç de baixada';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
    n,
    one: 'Obriu aquest enllaç al navegador',
    other: 'Obriu un d\'aquests enllaços al navegador',
  );
  @override
  String get requests => 'Peticions';
  @override
  String get noRequests => 'Encara no hi ha peticions.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Accepta les peticions automàticament';
  @override
  String get requirePin => 'Demana un PIN';
  @override
  String pinHint({required Object pin}) => 'El PIN és «${pin}»';
  @override
  String get encryptionHint => 'El Kaze utilitza un certificat autosignat. És possible que el navegador us demani que el confirmeu.';
  @override
  String pendingRequests({required Object n}) => 'Peticions pendents: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ca extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rep mitjançant un enllaç';
}

// Path: aboutPage
class _Translations$aboutPage$ca extends Translations$aboutPage$en {
  _Translations$aboutPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Quant al Kaze';
  @override
  List<String> get description => [
    'El Kaze permet enviar fitxers, carpetes i text entre dispositius de la mateixa xarxa local. No cal tenir cap compte ni connexió a Internet.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Col·laboradors';
  @override
  String get packagers => 'Empaquetadors';
  @override
  String get translators => 'Traductors';
  @override
  String get licenses => 'Llicències de codi obert';
  @override
  String get diagnostics => 'Diagnòstic';
  @override
  String get project => 'El Kaze al GitHub';
  @override
  String get credits => 'Crèdits del LocalSend';
}

// Path: donationPage
class _Translations$donationPage$ca extends Translations$donationPage$en {
  _Translations$donationPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donació';
  @override
  String get info =>
      'El LocalSend és gratuït, de codi obert i sense anuncis. Si us agrada l\'aplicació, podeu donar suport al desenvolupament amb una donació.';
  @override
  String donate({required Object amount}) => 'Donació: ${amount}';
  @override
  String get thanks => 'Moltes gràcies!';
  @override
  String get restore => 'Restaura la compra';
}

// Path: diagnostics
class _Translations$diagnostics$ca extends Translations$diagnostics$en {
  _Translations$diagnostics$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Mode de depuració';
  @override
  String get portableMode => 'Mode portàtil';
  @override
  String get executable => 'Camí de l\'executable';
  @override
  String get workingDirectory => 'Directori de treball';
  @override
  String get settingsPath => 'Fitxer de configuració';
  @override
  String get arguments => 'Arguments d\'inici';
  @override
  String get discovery => 'Detecció de dispositius';
  @override
  String get httpLogs => 'Registres HTTP';
  @override
  String get copyLogs => 'Copia tots els registres';
  @override
  String get clearLogs => 'Esborra els registres';
  @override
  String get clearSettings => 'Esborra la configuració';
  @override
  String get clearWarning =>
      'S\'esborraran les preferències, els dispositius preferits, l\'historial i la identitat del dispositiu. Després, reinicia el Kaze.';
  @override
  String get resetIdentity => 'Restableix la identitat del dispositiu';
  @override
  String get resetWarning => 'El Kaze crearà una identitat nova per a aquest dispositiu. Els altres dispositius l\'hauran de tornar a verificar.';
  @override
  String get fingerprint => 'Empremta digital del certificat (SHA-256)';
  @override
  String get certificate => 'Certificat';
  @override
  String get publicKey => 'Clau pública';
}

// Path: changelogPage
class _Translations$changelogPage$ca extends Translations$changelogPage$en {
  _Translations$changelogPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'No s\'ha pogut carregar el registre de canvis.';
  @override
  String get translation => 'Traducció';
  @override
  String get mobile => 'Mòbil';
  @override
  String get desktop => 'Escriptori';
  @override
  String get breaking => 'Canvi incompatible';
  @override
  String get other => 'Altres canvis';
  @override
  String get fixes => 'Correccions d\'errors';
  @override
  String get performance => 'Rendiment';
  @override
  String get security => 'Seguretat';
  @override
  String get features => 'Funcions noves';
  @override
  String get title => 'Registre de canvis';
  @override
  String get preview => 'Versió preliminar del Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Trieu una carpeta a l\'Explorador de fitxers per rebre el lot de fitxers següent.',
      'Compartiu fitxers des d\'una aplicació de l\'Android o seleccioneu-los al Kaze i envieu-los a diversos dispositius.',
      'El Kaze conserva la data i l\'hora de modificació originals si l\'origen i la destinació ho permeten.',
    ],
    '0.1.0-beta.1': [
      'Els dispositius preferits continuen visibles encara que estiguin fora de línia. Només reben fitxers els dispositius seleccionats que estan en línia.',
      'Quan et connectis per adreça IP, selecciona l’estrella per comprovar el dispositiu i afegir-lo als preferits.',
      'Al mòbil o a la tauleta, toca la fletxa al costat del destinatari per canviar de dispositiu sense perdre la selecció de fitxers.',
      'Si el Kaze no pot obrir alguns fitxers compartits, t’avisa i deixa la resta a punt per enviar.',
    ],
    '0.1.0-alpha.8': [
      'Al mòbil, toqueu la icona del dispositiu de la part superior per veure les dades de la xarxa o activar i desactivar la recepció.',
      'A cada dispositiu, obriu els detalls de l\'altre i activeu «Sincronitza el porta-retalls». Envieu text o fitxers compatibles des de «Porta-retalls» i enganxeu-los a l\'altre dispositiu. El fet de copiar no envia res.',
      'Al Windows, podeu consultar o anul·lar la carpeta triada per al lot següent des del menú de recepció. La carpeta per defecte no canvia.',
      'Obriu una transferència a l\'historial per veure quins fitxers han arribat, encara que s\'hagi cancel·lat o només se n\'hagi rebut una part.',
      'Si falla una transferència, el Kaze explica què ha passat i què podeu fer.',
      'Baixeu el Kaze CLI per al Windows, el macOS o el Linux per separat i envieu fitxers, carpetes i text des d\'un terminal.',
    ],
    '0.1.0-alpha.7': [
      'A les tauletes amb una sola columna, trieu fitxers i contingut multimèdia a sobre de la llista de dispositius. Els dispositius propers apareixen a sota a mesura que es connecten.',
      'A la vista de dues columnes, toqueu la fila d\'un dispositiu per seleccionar-lo. Feu servir l\'estrella per gestionar els preferits i el botó d\'informació per veure\'n els detalls.',
      'En una tauleta amb dues columnes, toqueu «Envia» abans de seleccionar cap dispositiu per obrir el tauler de destinataris. Trieu un o més dispositius o tanqueu el tauler per conservar l\'esborrany.',
      'Quan gireu la tauleta, es mantenen els fitxers i els destinataris seleccionats, fins i tot amb la llista de preferits oberta.',
    ],
    '0.1.0-alpha.6': [
      'A l\'ordinador, feu clic a «Envia» per triar un o més dispositius. Si ja n\'heu seleccionat, l\'enviament comença de seguida. El Kaze recorda la selecció per al lot següent.',
      'Feu clic a la fila d\'un dispositiu per seleccionar-lo. L\'estrella i el botó d\'informació permeten gestionar els preferits i consultar els detalls sense alterar la selecció.',
      'Els detalls del dispositiu, l\'historial i la configuració fan servir les mateixes transicions i respecten la preferència de reduir el moviment.',
      'Consulteu el progrés de cada fitxer durant la transferència. En tancar els resultats, es conserva allò que encara no heu enviat.',
      'Obriu una transferència a l\'historial per veure\'n els fitxers. Les recepcions antigues sense número de lot es mostren per separat.',
      'A l\'Android, podeu desar els fitxers rebuts a la carpeta Baixades del sistema. Les fotos compartides des de la galeria conserven la data de modificació si està disponible.',
      'Trieu els fitxers que voleu baixar des d\'un enllaç compartit o baixeu el lot sencer en un ZIP.',
      'Trieu l\'APK de l\'Android per al vostre dispositiu per reduir la mida de l\'actualització.',
    ],
    '0.1.0-alpha.5': [
      'Busqueu la icona de l\'esquirol ratllat a l\'ordinador i al mòbil.',
      'Proveu la nova paleta de colors castanys en mode clar o fosc. Trieu Kaze a Configuració → Color per substituir els colors del sistema o els personalitzats.',
      'A l\'Android, l\'esquirol ratllat també apareix a les icones temàtiques, la configuració ràpida i les notificacions de transferència.',
      'Al macOS, la icona del Dock deixa de mostrar el resultat anterior quan tanqueu una transferència o n\'inicieu una altra.',
    ],
    '0.1.0-alpha.4': [
      'Amb el mòbil en horitzontal, els fitxers i els dispositius propers es mostren de costat. Us podeu desplaçar per la llista sense perdre de vista el botó d\'enviament.',
      'Gireu la tauleta o canvieu la mida de la vista dividida sense perdre la selecció de fitxers i dispositius. Les finestres amples mostren dues columnes.',
      'Quan compartiu fotos des de l\'Android, les podeu recórrer mentre se\'n carreguen les miniatures en segon pla.',
      'En tancar el tauler per compartir, ja no apareixen per un instant un dispositiu diferent ni una pantalla buida del Kaze.',
      'Quan reviseu els fitxers entrants, els noms llargs ocupen una sola línia.',
    ],
    '0.1.0-alpha.3': [
      'Seguiu el progrés a la pantalla de transferència i obriu la carpeta de destinació des de la fila del dispositiu.',
      'Reviseu els fitxers, missatges i enllaços rebuts sense sortir de la pantalla de transferència. En acabar, recuperareu la selecció anterior.',
      'Quan compartiu des d\'una altra aplicació de l\'Android, l\'aplicació d\'origen es manté visible darrere del tauler del Kaze.',
      'Trobareu el Kaze al menú «Envia a» de l\'Explorador de fitxers del Windows.',
    ],
    '0.1.0-alpha.2': [
      'Quan canvieu la mida de la finestra, la maximitzeu o la restaureu, els dispositius propers i els fitxers seleccionats es mantenen de costat.',
      'Activeu «Recorda la mida i la posició de la finestra» a Configuració perquè el Kaze es torni a obrir amb l\'última mida que tenia sense maximitzar.',
    ],
    '0.1.0-alpha.1': [
      'Envieu fitxers des de l\'ordinador o trieu una carpeta per al lot de fitxers que rebreu a continuació.',
      'Compartiu contingut des d\'una aplicació del mòbil, reviseu la selecció i trieu un o més dispositius.',
      'Es conserven la data i l\'hora de modificació originals si l\'origen i la destinació ho permeten.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ca extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novetats de la versió ${version}';
  @override
  late final _Translations$whatsNewPage$changes$ca changes = _Translations$whatsNewPage$changes$ca._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ca extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Adorable',
    'Bonic',
    'Gran',
    'Brillant',
    'Neteja',
    'Intel·ligent',
    'Guai',
    'Bonic',
    'Astúcia',
    'Determinat',
    'Energètic',
    'Eficient',
    'Fantàstic',
    'Ràpid',
    'Bé',
    'Fresca',
    'Bo',
    'Preciós',
    'Genial',
    'Guapo',
    'Calent',
    'Amable',
    'Encantador',
    'Místic',
    'Producte',
    'Bonic',
    'Pacient',
    'Bonic',
    'Potent',
    'Ric',
    'Secret',
    'Intel·ligent',
    'Sòlid',
    'Especial',
    'Estratègic',
    'Fort',
    'Endreçat',
    'Savi',
  ];
  @override
  List<String> get fruits => [
    'Poma',
    'Alvocat',
    'Plàtan',
    'Blackberry',
    'Nabiu',
    'Bròquil',
    'Pastanaga',
    'Cirera',
    'Coco',
    'Raïm',
    'Llimona',
    'Enciam',
    'Mango',
    'Meló',
    'Bolet',
    'Ceba',
    'Taronja',
    'Papaia',
    'Préssec',
    'Pera',
    'Pinya',
    'Patata',
    'Carbassa',
    'Gerd',
    'Maduixa',
    'Tomàquet',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class _Translations$dialogs$ca extends Translations$dialogs$en {
  _Translations$dialogs$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ca addFile = _Translations$dialogs$addFile$ca._(_root);
  @override
  late final _Translations$dialogs$openFile$ca openFile = _Translations$dialogs$openFile$ca._(_root);
  @override
  late final _Translations$dialogs$addressInput$ca addressInput = _Translations$dialogs$addressInput$ca._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ca cancelSession = _Translations$dialogs$cancelSession$ca._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ca cannotOpenFile = _Translations$dialogs$cannotOpenFile$ca._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ca encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ca._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ca errorDialog = _Translations$dialogs$errorDialog$ca._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ca favoriteDialog = _Translations$dialogs$favoriteDialog$ca._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ca favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ca._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ca favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ca._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ca fileInfo = _Translations$dialogs$fileInfo$ca._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ca fileNameInput = _Translations$dialogs$fileNameInput$ca._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ca historyClearDialog = _Translations$dialogs$historyClearDialog$ca._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ca localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ca._(_root);
  @override
  late final _Translations$dialogs$messageInput$ca messageInput = _Translations$dialogs$messageInput$ca._(_root);
  @override
  late final _Translations$dialogs$noFiles$ca noFiles = _Translations$dialogs$noFiles$ca._(_root);
  @override
  late final _Translations$dialogs$noPermission$ca noPermission = _Translations$dialogs$noPermission$ca._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ca notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ca._(_root);
  @override
  late final _Translations$dialogs$qr$ca qr = _Translations$dialogs$qr$ca._(_root);
  @override
  late final _Translations$dialogs$quickActions$ca quickActions = _Translations$dialogs$quickActions$ca._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ca quickSaveNotice = _Translations$dialogs$quickSaveNotice$ca._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ca quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ca._(_root);
  @override
  late final _Translations$dialogs$pin$ca pin = _Translations$dialogs$pin$ca._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ca sendModeHelp = _Translations$dialogs$sendModeHelp$ca._(_root);
  @override
  late final _Translations$dialogs$zoom$ca zoom = _Translations$dialogs$zoom$ca._(_root);
}

// Path: sanitization
class _Translations$sanitization$ca extends Translations$sanitization$en {
  _Translations$sanitization$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'El nom del fitxer no pot estar buit';
  @override
  String get invalid => 'El nom del fitxer conté caràcters no vàlids';
}

// Path: tray
class _Translations$tray$ca extends Translations$tray$en {
  _Translations$tray$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Surt del Kaze';
  @override
  String get closeWindows => 'Surt';
}

// Path: web
class _Translations$web$ca extends Translations$web$en {
  _Translations$web$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Introduïu el PIN';
  @override
  String get invalidPin => 'PIN no vàlid';
  @override
  String get tooManyAttempts => 'Massa intents';
  @override
  String get rejected => 'Rebutjat';
  @override
  String get files => 'Fitxers';
  @override
  String get fileName => 'Nom del fitxer';
  @override
  String get size => 'Mida';
}

// Path: assetPicker
class _Translations$assetPicker$ca extends Translations$assetPicker$en {
  _Translations$assetPicker$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Confirma';
  @override
  String get cancel => 'Cancel·la';
  @override
  String get edit => 'Edita';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Càrrega fallida';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Previsualitza';
  @override
  String get select => 'Selecciona';
  @override
  String get emptyList => 'Llista buida';
  @override
  String get unSupportedAssetType => 'Tipus de fitxer no compatible.';
  @override
  String get unableToAccessAll => 'No es pot accedir a tots els fitxers del dispositiu';
  @override
  String get viewingLimitedAssetsTip => 'Només es mostren els fitxers i àlbums als quals pot accedir l\'aplicació.';
  @override
  String get changeAccessibleLimitedAssets => 'Toqueu aquí per canviar els fitxers accessibles';
  @override
  String get accessAllTip =>
      'L\'aplicació només pot accedir a alguns fitxers. A la configuració del sistema, permeteu-li accedir a tots els fitxers multimèdia del dispositiu.';
  @override
  String get goToSystemSettings => 'Vés a la configuració del sistema';
  @override
  String get accessLimitedAssets => 'Continua amb accés limitat';
  @override
  String get accessiblePathName => 'Fitxers accessibles';
  @override
  String get sTypeAudioLabel => 'Àudio';
  @override
  String get sTypeImageLabel => 'Imatge';
  @override
  String get sTypeVideoLabel => 'Vídeo';
  @override
  String get sTypeOtherLabel => 'Altres fitxers multimèdia';
  @override
  String get sActionPlayHint => 'reprodueix';
  @override
  String get sActionPreviewHint => 'previsualitza';
  @override
  String get sActionSelectHint => 'selecciona';
  @override
  String get sActionSwitchPathLabel => 'canvia la ruta';
  @override
  String get sActionUseCameraHint => 'utilitza la càmera';
  @override
  String get sNameDurationLabel => 'durada';
  @override
  String get sUnitAssetCountLabel => 'recompte';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ca extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Nom del dispositiu:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ca extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Pregunta sempre';
  @override
  String get favorites => 'Només els preferits';
  @override
  String get on => 'Tots els dispositius';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ca extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Tria el contingut';
  @override
  String get contentHint => 'Fitxers, carpetes, fotos o text';
  @override
  String get receiverOff => 'Recepció desactivada';
  @override
  String get stoppingReceiver => 'S\'està aturant la recepció';
  @override
  String get receiverInUse => 'Podreu canviar aquest ajust quan acabin les transferències i deixeu de compartir contingut.';
  @override
  String get receiverChanged => 'Ha canviat l\'estat de la recepció. Comproveu-lo i torneu-ho a provar.';
  @override
  String get receiverStopFailed => 'No s\'ha pogut confirmar que s\'hagi aturat la recepció.';
  @override
  String selected({required Object n}) => 'Selecció: ${n}';
  @override
  String get clear => 'Buida';
  @override
  String get cleared => 'S\'ha buidat la selecció';
  @override
  String get undo => 'Desfés';
  @override
  String get newDevice => 'Afegeix un dispositiu';
  @override
  String get to => 'Envia a';
  @override
  String several({required Object n}) => 'Envia a ${n} dispositius';
  @override
  String get link => 'Enllaç';
  @override
  String get browse => 'Explora els fitxers';
  @override
  String get browseHint => 'Trieu diversos fitxers amb el selector del sistema';
  @override
  String get folder => 'Tria una carpeta';
  @override
  String get folderHint => 'Inclou els fitxers de les subcarpetes';
  @override
  String get emptyFolder => 'Aquesta carpeta no conté cap fitxer que es pugui enviar.';
  @override
  String get receive => 'Voleu rebre els fitxers?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ca extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'A punt per enviar';
  @override
  String get empty => 'Encara no heu seleccionat res';
  @override
  String pasteHint({required Object shortcut}) => 'Premeu ${shortcut} per enganxar fitxers, imatges o text';
  @override
  String get remove => 'Treu de la selecció';
  @override
  String get clear => 'Buida la selecció';
  @override
  String get title => 'Selecció';
  @override
  String files({required Object files}) => 'Fitxers seleccionats: ${files}';
  @override
  String size({required Object size}) => 'Mida: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ca extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Càmera';
  @override
  String get albums => 'Àlbums';
  @override
  String get images => 'Imatges';
  @override
  String get audio => 'Àudio';
  @override
  String get videos => 'Vídeos';
  @override
  String get otherFiles => 'Altres fitxers';
  @override
  String get file => 'Fitxer';
  @override
  String get folder => 'Carpeta';
  @override
  String get media => 'Multimèdia';
  @override
  String get text => 'Text';
  @override
  String get app => 'Aplicació';
  @override
  String get clipboard => 'Porta-retalls';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ca extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Destinatari únic';
  @override
  String get multiple => 'Diversos destinataris';
  @override
  String get link => 'Comparteix amb un enllaç';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ca extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'General';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ca brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ca._(
    _root,
  );
  @override
  String get color => 'Color';
  @override
  late final _Translations$settingsTab$general$colorOptions$ca colorOptions = _Translations$settingsTab$general$colorOptions$ca._(_root);
  @override
  String get language => 'Llengua';
  @override
  late final _Translations$settingsTab$general$languageOptions$ca languageOptions = _Translations$settingsTab$general$languageOptions$ca._(_root);
  @override
  String get saveWindowPlacement => 'Desa la posició de la finestra en sortir';
  @override
  String get saveWindowPlacementWindows => 'Recorda la mida i la posició de la finestra';
  @override
  String get alwaysOnTop => 'Sempre al davant';
  @override
  String get alwaysOnTopUnavailable => 'No és compatible amb Wayland';
  @override
  String get minimizeToTray => 'Minimitza a la safata del sistema o a la barra de menús en tancar';
  @override
  String get launchAtStartup => 'Obre en iniciar la sessió';
  @override
  String get launchMinimized => 'Inicia amb la finestra oculta';
  @override
  String get showInContextMenu => 'Mostra el Kaze als menús de l\'Explorador de fitxers';
  @override
  String get contextMenuHint =>
      'Feu clic amb el botó dret als fitxers i trieu Envia a → Kaze. Per rebre fitxers en una carpeta, feu clic amb el botó dret en un espai buit de la carpeta.';
  @override
  String get softwareRendering => 'Renderització per programari';
  @override
  String get softwareRenderingDescription =>
      'Activeu aquesta opció si la finestra queda en blanc, presenta errors gràfics o es tanca en obrir-la. S\'aplicarà quan reinicieu l\'aplicació.';
  @override
  String get animations => 'Animacions';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ca extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recepció';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Finalització automàtica';
  @override
  String get destination => 'Desa en la carpeta';
  @override
  String get downloads => 'Baixades';
  @override
  String get saveToGallery => 'Desa els fitxers multimèdia a la galeria';
  @override
  String get saveToHistory => 'Desa a l\'historial';
  @override
  String get verifyChecksums => 'Comprova les sumes de verificació en rebre fitxers';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ca extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Enviament';
  @override
  String get shareViaLinkAutoAccept => 'Accepta les peticions automàticament quan es comparteix amb un enllaç';
  @override
  String get createChecksums => 'Crea sumes de verificació en enviar fitxers';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ca extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xarxa';
  @override
  String get needRestart => 'Reinicieu la recepció per aplicar els canvis';
  @override
  String get server => 'Recepció de fitxers';
  @override
  String get alias => 'Nom del dispositiu';
  @override
  String get deviceType => 'Tipus de dispositiu';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ca deviceTypes = _Translations$settingsTab$network$deviceTypes$ca._(_root);
  @override
  String get deviceModel => 'Model del dispositiu';
  @override
  String get port => 'Port';
  @override
  String get network => 'Xarxa';
  @override
  late final _Translations$settingsTab$network$networkOptions$ca networkOptions = _Translations$settingsTab$network$networkOptions$ca._(_root);
  @override
  String get discoveryTimeout => 'Temps màxim de cerca (ms)';
  @override
  String get invalidTimeout => 'Introduïu un nombre enter positiu de mil·lisegons.';
  @override
  String get useSystemName => 'Utilitza el nom del sistema';
  @override
  String get generateRandomAlias => 'Genera un nom de dispositiu';
  @override
  String portWarning({required Object defaultPort}) =>
      'Si canvieu el port, és possible que altres dispositius no us detectin. Port per defecte: ${defaultPort}.';
  @override
  String get encryption => 'Xifratge';
  @override
  String get multicastGroup => 'Adreça de multidifusió';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Si canvieu l\'adreça de multidifusió, és possible que altres dispositius no us detectin. Adreça per defecte: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ca extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Altres';
  @override
  String get support => 'Doneu suport al LocalSend';
  @override
  String get donate => 'Donació';
  @override
  String get privacyPolicy => 'Política de privadesa';
  @override
  String get termsOfUse => 'Condicions d\'ús';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ca extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'No s\'ha pogut completar l\'acció. Comproveu els permisos o reviseu manualment la configuració del tallafoc.';
  @override
  String confirm({required Object port}) =>
      'Aquestes regles permeten connexions entrants TCP i UDP al port ${port} en tots els perfils de xarxa. El Windows demanarà permisos d\'administrador.';
  @override
  String get preview => 'Revisa les ordres del tallafoc';
  @override
  String get symptom => 'Puc enviar fitxers, però no en puc rebre';
  @override
  String solution({required Object port}) => 'Comproveu que el tallafoc permeti al Kaze rebre connexions TCP i UDP al port ${port}.';
  @override
  String get openFirewall => 'Obre la configuració del tallafoc';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ca extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'No trobo un dispositiu';
  @override
  String get solution =>
      'Connecteu els dos dispositius a la mateixa xarxa local. Compareu el port, l\'adreça de multidifusió i el xifratge. També us podeu connectar per IP des de la llista de dispositius.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ca extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Cap dels dos dispositius es pot connectar';
  @override
  String get solution =>
      'Comproveu que la recepció estigui activada als dos dispositius. Algunes xarxes de convidats aïllen els dispositius. Proveu una xarxa que els permeti comunicar-se.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ca extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Obre el fitxer';
  @override
  String get showInFolder => 'Mostra a la carpeta';
  @override
  String get info => 'Informació';
  @override
  String get deleteFromHistory => 'Elimina de l\'historial';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ca extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nom';
  @override
  String get version => 'Versió';
  @override
  String protocol({required Object version}) => 'Protocol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ca extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detalls de la connexió';
  @override
  String get copy => 'Copia l\'adreça i el port';
  @override
  String get encrypted => 'Connexió xifrada';
  @override
  String get unencrypted => 'Connexió sense xifrar';
  @override
  String get mixed => 'Algunes adreces fan servir connexions sense xifrar';
  @override
  String get unavailable => 'No hi ha cap adreça local disponible';
  @override
  String get you => 'Vós';
  @override
  String get outgoing => 'Des d\'aquest dispositiu';
  @override
  String get incoming => 'Des de l\'altre dispositiu';
  @override
  String get unreachable => 'No s\'ha pogut connectar amb cap adreça';
  @override
  String get works => 'Funciona';
  @override
  String get notTested => 'No provat';
  @override
  String get failed => 'Ha fallat';
  @override
  String get notSeen => 'Sense detectar';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ca extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Historial de connexions';
  @override
  String get empty => 'Encara no s\'ha registrat cap connexió.';
  @override
  String get refresh => 'Actualitza l\'historial';
  @override
  String get copy => 'Copia l\'historial de connexions';
  @override
  String outbound({required Object protocol, required Object host}) => 'Connexió sortint via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'No s\'ha pogut connectar via ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Connexió entrant via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Anunci rebut (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ca extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ca title = _Translations$progressPage$total$title$ca._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fitxers: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Mida: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Velocitat: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ca extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ca'))(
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
class _Translations$whatsNewPage$changes$ca extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ca v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ca._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ca extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Afegeix-ho a la selecció';
  @override
  String get content => 'Què voleu afegir?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ca extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Obre el fitxer';
  @override
  String get content => 'Voleu obrir el fitxer rebut?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ca extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Connecta amb un dispositiu';
  @override
  String get hashtag => 'Etiqueta';
  @override
  String get ip => 'Adreça IP';
  @override
  String get recentlyUsed => 'Utilitzades recentment: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ca extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Voleu aturar la transferència?';
  @override
  String get content => 'Caldrà tornar a enviar els fitxers que no s\'hagin acabat de transferir.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ca extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No es pot obrir el fitxer';
  @override
  String content({required Object file}) => 'Comproveu si s\'ha mogut o suprimit «${file}» o si se n\'ha canviat el nom.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ca extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xifratge desactivat';
  @override
  String get content => 'Amb el xifratge desactivat, les transferències es fan per HTTP sense xifrar.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ca extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ca extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Preferits';
  @override
  String get noFavorites => 'Encara no hi ha cap dispositiu preferit.';
  @override
  String get addFavorite => 'Afegeix';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ca extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Treu dels preferits';
  @override
  String content({required Object name}) => 'Voleu treure «${name}» dels preferits?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ca extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Aquest dispositiu ja és als preferits. Deseu els canvis per actualitzar-ne les dades.';
  @override
  String get titleAdd => 'Afegeix als preferits';
  @override
  String get titleEdit => 'Edita el preferit';
  @override
  String get name => 'Nom del dispositiu';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'Adreça IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Introduïu un nombre enter entre 1 i 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ca extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informació del fitxer';
  @override
  String get fileName => 'Nom del fitxer:';
  @override
  String get path => 'Ruta:';
  @override
  String get size => 'Mida:';
  @override
  String get sender => 'Remitent:';
  @override
  String get time => 'Hora:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ca extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Canvia el nom del fitxer';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ca extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Esborra l\'historial';
  @override
  String get content => 'Segur que voleu eliminar tot l\'historial?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ca extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'No s\'ha pogut obrir la configuració. Comproveu manualment els permisos del Kaze.';
  @override
  String get title => 'Permet l\'accés a la xarxa local';
  @override
  String get description =>
      'Per trobar dispositius propers i transferir fitxers, permeteu que el Kaze accedeixi a la xarxa local a la configuració del sistema.';
  @override
  String get gotoSettings => 'Obre la configuració';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ca extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Escriviu un missatge';
  @override
  String get multiline => 'Multilínia';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ca extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No s\'ha seleccionat cap fitxer';
  @override
  String get content => 'Seleccioneu com a mínim un fitxer.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ca extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sense permisos';
  @override
  String get content => 'S\'ha denegat l\'accés. Comproveu els permisos del Kaze a Configuració.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ca extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No disponible';
  @override
  String get content => 'Aquesta característica només està disponible a:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ca extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Codi QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ca extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Canvia els noms en bloc';
  @override
  String get counter => 'Numeració';
  @override
  String get prefix => 'Prefix del nom';
  @override
  String get padZero => 'Afegeix zeros a l\'esquerra';
  @override
  String get sortBeforeCount => 'Ordena primer per nom';
  @override
  String get random => 'Aleatori';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ca extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Qualsevol persona d\'aquesta xarxa us podrà enviar fitxers sense demanar-vos permís.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ca extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'El Kaze acceptarà automàticament els fitxers dels dispositius que tingueu als preferits.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ca extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Qui obri l\'enllaç de baixada necessitarà aquest PIN.';
  @override
  String get receiveHint => 'Qui vulgui enviar fitxers a aquest dispositiu necessitarà aquest PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'El PIN no és correcte. Torneu-ho a provar.';
  @override
  String get setTitle => 'Defineix el PIN';
  @override
  String get title => 'Introduïu el PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ca extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modes d\'enviament';
  @override
  String get single => 'Envia el contingut a un sol dispositiu i buida la selecció quan s\'acaba la transferència.';
  @override
  String get multiple => 'Conserva la selecció per poder enviar-la a més dispositius.';
  @override
  String get link => 'Comparteix un enllaç perquè algú de la mateixa xarxa pugui baixar els fitxers seleccionats des del navegador.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ca extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Amplia l\'enllaç';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ca extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Fosc';
  @override
  String get light => 'Clar';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ca extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalitzat';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ca extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Cerca llengües';
  @override
  String get noResults => 'No hi ha cap llengua que coincideixi amb la cerca';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ca extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mòbil';
  @override
  String get desktop => 'Ordinador';
  @override
  String get web => 'Navegador';
  @override
  String get headless => 'Línia d\'ordres';
  @override
  String get server => 'Servidor';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ca extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Totes';
  @override
  String get filtered => 'Filtrades';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ca extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progrés total (${time})';
  @override
  String get finishedError => 'Finalitzat amb error';
  @override
  String get canceledSender => 'Cancel·lat pel remitent';
  @override
  String get canceledReceiver => 'Cancel·lat pel destinatari';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ca extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ca._(TranslationsCa root) : this._root = root, super.internal(root);

  final TranslationsCa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'El xifratge ja no alenteix les transferències. S\'ha tornat a activar en aquest dispositiu si abans l\'havíeu desactivat.',
    'Les sol·licituds dels preferits ara s\'accepten automàticament. Aquesta opció està activada per defecte i es pot desactivar a la configuració.',
    'A Android, les transferències continuen mentre l\'aplicació és en segon pla o la pantalla està apagada. A iOS, l\'aplicació encara ha de romandre en primer pla.',
  ];
}
