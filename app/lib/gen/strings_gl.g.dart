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
class TranslationsGl extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsGl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.gl,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <gl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsGl _root = this; // ignore: unused_field

  @override
  TranslationsGl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsGl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$gl safety = _Translations$safety$gl._(_root);
  @override
  late final _Translations$failures$gl failures = _Translations$failures$gl._(_root);
  @override
  late final _Translations$general$gl general = _Translations$general$gl._(_root);
  @override
  late final _Translations$receiveTab$gl receiveTab = _Translations$receiveTab$gl._(_root);
  @override
  late final _Translations$favoriteDevices$gl favoriteDevices = _Translations$favoriteDevices$gl._(_root);
  @override
  late final _Translations$sendTab$gl sendTab = _Translations$sendTab$gl._(_root);
  @override
  late final _Translations$settingsTab$gl settingsTab = _Translations$settingsTab$gl._(_root);
  @override
  late final _Translations$troubleshootPage$gl troubleshootPage = _Translations$troubleshootPage$gl._(_root);
  @override
  late final _Translations$networkInterfacesPage$gl networkInterfacesPage = _Translations$networkInterfacesPage$gl._(_root);
  @override
  late final _Translations$receiveHistoryPage$gl receiveHistoryPage = _Translations$receiveHistoryPage$gl._(_root);
  @override
  late final _Translations$apkPickerPage$gl apkPickerPage = _Translations$apkPickerPage$gl._(_root);
  @override
  late final _Translations$deviceDetailsPage$gl deviceDetailsPage = _Translations$deviceDetailsPage$gl._(_root);
  @override
  late final _Translations$verifyPage$gl verifyPage = _Translations$verifyPage$gl._(_root);
  @override
  late final _Translations$receivePage$gl receivePage = _Translations$receivePage$gl._(_root);
  @override
  late final _Translations$receiveOptionsPage$gl receiveOptionsPage = _Translations$receiveOptionsPage$gl._(_root);
  @override
  late final _Translations$sendPage$gl sendPage = _Translations$sendPage$gl._(_root);
  @override
  late final _Translations$progressPage$gl progressPage = _Translations$progressPage$gl._(_root);
  @override
  late final _Translations$webSharePage$gl webSharePage = _Translations$webSharePage$gl._(_root);
  @override
  late final _Translations$webReceivePage$gl webReceivePage = _Translations$webReceivePage$gl._(_root);
  @override
  late final _Translations$aboutPage$gl aboutPage = _Translations$aboutPage$gl._(_root);
  @override
  late final _Translations$donationPage$gl donationPage = _Translations$donationPage$gl._(_root);
  @override
  late final _Translations$diagnostics$gl diagnostics = _Translations$diagnostics$gl._(_root);
  @override
  late final _Translations$changelogPage$gl changelogPage = _Translations$changelogPage$gl._(_root);
  @override
  late final _Translations$whatsNewPage$gl whatsNewPage = _Translations$whatsNewPage$gl._(_root);
  @override
  late final _Translations$dialogs$gl dialogs = _Translations$dialogs$gl._(_root);
  @override
  late final _Translations$sanitization$gl sanitization = _Translations$sanitization$gl._(_root);
  @override
  late final _Translations$tray$gl tray = _Translations$tray$gl._(_root);
  @override
  late final _Translations$web$gl web = _Translations$web$gl._(_root);
  @override
  late final _Translations$assetPicker$gl assetPicker = _Translations$assetPicker$gl._(_root);
}

// Path: safety
class _Translations$safety$gl extends Translations$safety$en {
  _Translations$safety$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispositivo sen verificar';
  @override
  String get review => 'Comproba a orixe antes de aceptar';
  @override
  String get manual => 'Abre o ficheiro desde o xestor de ficheiros';
  @override
  String get manualHint => 'Kaze gardou o ficheiro, pero non o abrirá. Comproba o nome e a orixe antes de abrilo.';
}

// Path: failures
class _Translations$failures$gl extends Translations$failures$en {
  _Translations$failures$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Non se puido actualizar o historial. Téntao de novo.';
  @override
  String get deviceName => 'Non se puido obter o nome do dispositivo. Escribe un nome ou xera un novo.';
  @override
  String get setting => 'Non se puido gardar esta opción. Téntao de novo.';
  @override
  String get pinLimit => 'Antes de volver enviar os ficheiros, pídelle ao destinatario que comprobe o PIN e reinicie a recepción.';
  @override
  String get clipboardRead => 'Non se puido ler o portapapeis. Copia de novo o elemento e volve tentalo.';
  @override
  String get clipboardWrite => 'Non se puido actualizar o portapapeis';
  @override
  String get clipboardWriteHint => 'Kaze recibiu o contido. Podes copialo desde a transferencia.';
  @override
  String get clipboardRevoked =>
      'A sincronización do portapapeis está desactivada para este dispositivo. Inicia outra transferencia para enviar o contido do xeito habitual.';
  @override
  String get clipboardMissing => 'Un dos ficheiros copiados xa non está dispoñible. Volve copialo.';
  @override
  String get unreachable => 'Non se puido conectar co dispositivo receptor';
  @override
  String get unreachableHint => 'Conecta os dous dispositivos á mesma rede. Abre Kaze no outro dispositivo e activa a recepción.';
  @override
  String get address => 'Non se puido conectar con este dispositivo';
  @override
  String get addressHint => 'Comproba o enderezo e o porto e asegúrate de que o outro dispositivo estea listo para recibir.';
  @override
  String get localAddress => 'O enderezo pertence a este dispositivo';
  @override
  String get localAddressHint => 'Escribe o enderezo do dispositivo ao que queres conectarte.';
  @override
  String get identity => 'Non se puido verificar este dispositivo';
  @override
  String get identityHint => 'Confirma os datos do dispositivo coa outra persoa e volve seleccionalo.';
  @override
  String get timeout => 'Esgotouse o tempo de espera da conexión';
  @override
  String get timeoutHint => 'Comproba a conexión nos dous dispositivos e téntao de novo.';
  @override
  String get interrupted => 'Interrompeuse a transferencia';
  @override
  String get interruptedHint => 'Comproba que ficheiros chegaron. Cando se restableza a conexión, o remitente poderá volver enviar os que falten.';
  @override
  String get busy => 'Aínda está a rematar a transferencia anterior';
  @override
  String get busyHint => 'Téntao de novo nuns intres.';
  @override
  String get expired => 'Caducou a solicitude';
  @override
  String get expiredHint => 'Pídelle ao remitente que volva enviar os ficheiros.';
  @override
  String get checksum => 'Fallou a verificación do ficheiro';
  @override
  String get checksumHint => 'Os datos recibidos non coinciden co ficheiro orixinal. Repite a transferencia.';
  @override
  String get storage => 'Non hai espazo abondo';
  @override
  String get storageHint => 'Libera espazo ou escolle outro cartafol e pídelle ao remitente que volva enviar os ficheiros que falten.';
  @override
  String get save => 'Non se puido gardar o ficheiro';
  @override
  String get saveHint => 'Comproba o cartafol de destino e os permisos de escritura. Despois, pídelle ao remitente que o tente de novo.';
  @override
  String get unreadable => 'Non se pode ler o ficheiro';
  @override
  String get unreadableHint => 'Comproba que o ficheiro siga dispoñible e volve seleccionalo.';
  @override
  String get send => 'Non se puido completar o envío';
  @override
  String get sendHint => 'Comproba os ficheiros seleccionados e o dispositivo receptor e téntao de novo.';
  @override
  String get receive => 'Non se puido completar a recepción';
  @override
  String get receiveHint => 'Comproba o cartafol de destino e a rede. Despois, pídelle ao remitente que o tente de novo.';
  @override
  String get notSent => 'Sen enviar';
  @override
  String get notReceived => 'Sen recibir';
  @override
  String get unconfirmed => 'Non se puido confirmar a entrega';
  @override
  String get unconfirmedHint => 'Comproba se os ficheiros chegaron ao dispositivo receptor antes de volver envialos.';
  @override
  String get startup => 'Non se puido iniciar Kaze';
  @override
  String get startupHint => 'Pecha Kaze e volve abrilo.';
  @override
  String get receiver => 'Non se puido iniciar a recepción. Comproba a configuración da rede e o porto e téntao de novo.';
  @override
  String get folder => 'Non se puido abrir o cartafol. Comproba que aínda exista.';
  @override
  String get gallery => 'Non se puideron abrir as fotos. Abre a galería para ver os elementos gardados.';
  @override
  String get destination => 'Non se pode gardar neste cartafol. Escolle outro.';
  @override
  String get copy => 'Non se puido copiar ao portapapeis. Téntao de novo.';
  @override
  String get openLink => 'Non se puido abrir a ligazón. Comproba o enderezo ou cópiao no navegador.';
  @override
  String get logs => 'Non se puido cargar o historial de conexións';
  @override
  String get refreshLogs => 'Non se puido actualizar o historial. Amósanse os rexistros anteriores.';
  @override
  String get shareLink => 'Comproba a rede e asegúrate de que a recepción estea activada. Despois, téntao de novo.';
  @override
  String get share => 'Non se puideron compartir estes elementos. Volve seleccionar os ficheiros ou o dispositivo.';
  @override
  String get favorite => 'Non se puideron actualizar os favoritos. Téntao de novo.';
  @override
  String get nickname => 'Non se puido gardar o alcume. Téntao de novo.';
  @override
  String get summary => 'Transferencia incompleta';
}

// Path: general
class _Translations$general$gl extends Translations$general$en {
  _Translations$general$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Aceptar';
  @override
  String get accepted => 'Aceptado';
  @override
  String get add => 'Engadir';
  @override
  String get advanced => 'Avanzado';
  @override
  String get cancel => 'Cancelar';
  @override
  String get close => 'Pechar';
  @override
  String get confirm => 'Confirmar';
  @override
  String get continueStr => 'Continuar';
  @override
  String get copy => 'Copiar';
  @override
  String get copiedToClipboard => 'Copiouse no portapapeis';
  @override
  String get decline => 'Rexeitar';
  @override
  String get done => 'Feito';
  @override
  String get delete => 'Eliminar';
  @override
  String get edit => 'Editar';
  @override
  String get error => 'Erro';
  @override
  String get example => 'Exemplo';
  @override
  String get files => 'Ficheiros';
  @override
  String get finished => 'Rematado';
  @override
  String get hide => 'Ocultar';
  @override
  String get off => 'Desactivado';
  @override
  String get offline => 'Sen conexión';
  @override
  String get on => 'Activado';
  @override
  String get online => 'En liña';
  @override
  String get open => 'Abrir';
  @override
  String get queue => 'Cola';
  @override
  String get quickSave => 'Gardado automático';
  @override
  String get quickSaveFromFavorites => 'Gardado automático dos favoritos';
  @override
  String get renamed => 'Renomeado';
  @override
  String get reset => 'Desfacer os cambios';
  @override
  String get restart => 'Reiniciar';
  @override
  String get settings => 'Configuración';
  @override
  String get skipped => 'Omitido';
  @override
  String get start => 'Iniciar';
  @override
  String get stop => 'Parar';
  @override
  String get save => 'Gardar';
  @override
  String get unchanged => 'Sen cambios';
  @override
  String get unknown => 'Descoñecido';
  @override
  String get noItemInClipboard => 'O portapapeis está baleiro.';
}

// Path: receiveTab
class _Translations$receiveTab$gl extends Translations$receiveTab$en {
  _Translations$receiveTab$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recibir';
  @override
  late final _Translations$receiveTab$infoBox$gl infoBox = _Translations$receiveTab$infoBox$gl._(_root);
  @override
  late final _Translations$receiveTab$quickSave$gl quickSave = _Translations$receiveTab$quickSave$gl._(_root);
  @override
  String get link => 'Recibir mediante unha ligazón';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$gl extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoritos';
  @override
  String get other => 'Outros dispositivos';
  @override
  String get missing => 'Non se atopou';
  @override
  String offlineGroup({required Object n}) => 'Favoritos non dispoñibles (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Non se puido conectar con ${n} dispositivos';
  @override
  String get reconnect => 'Volver conectar';
  @override
  String get refresh => 'Volver buscar os favoritos non dispoñibles';
  @override
  String get remembered => 'O dispositivo volverá seleccionarse cando se reconecte';
  @override
  String get connect => 'Conectar';
  @override
  String get save => 'Engadir tamén a favoritos';
  @override
  String get update => 'Actualizar e seleccionar';
  @override
  String get removeFavorite => 'Quitar dos favoritos';
  @override
  String get ipRequired => 'Introduce un enderezo IP.';
  @override
  String get sticky => 'Ao volver conectar, Kaze comproba que sexa o mesmo dispositivo aínda que cambies o enderezo.';
  @override
  String get fullAddress => 'Introducir o enderezo IP completo';
  @override
  String get shortAddress => 'Usar só o último octeto';
  @override
  String get editAddress => 'Editar o enderezo';
  @override
  String get saveAndSelect => 'Gardar e seleccionar';
  @override
  String get check => 'Revisar o dispositivo';
  @override
  String get checkHint => 'Comproba o nome e o enderezo antes de engadir o dispositivo aos favoritos.';
  @override
  String get updateHint => 'Este dispositivo xa está nos favoritos. Ao actualizar o enderezo consérvase o alcume.';
}

// Path: sendTab
class _Translations$sendTab$gl extends Translations$sendTab$en {
  _Translations$sendTab$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Non hai espazo para engadir estes elementos. Libera espazo no dispositivo e téntao de novo.';
  @override
  String get readFailed => 'Non se puideron ler os elementos seleccionados. Comproba que sigan dispoñibles e volve seleccionalos.';
  @override
  String get mediaFailed => 'Non se puido abrir a galería. Téntao de novo ou escolle un ficheiro.';
  @override
  late final _Translations$sendTab$mobile$gl mobile = _Translations$sendTab$mobile$gl._(_root);
  @override
  String get ready => 'Listo para recibir';
  @override
  String get startingReceiver => 'Iniciando a recepción';
  @override
  String get replaceContent => 'Substituír a selección';
  @override
  String get dropToReplace => 'Solta os ficheiros para substituír a selección actual';
  @override
  String get noDevices => 'Non hai dispositivos preto';
  @override
  String get chooseDevice => 'Escoller dispositivo';
  @override
  String get connectByIp => 'Conectar por IP';
  @override
  String get preparingShare => 'Preparando o contido compartido';
  @override
  String get connecting => 'Conectando co dispositivo';
  @override
  String get scanning => 'Buscando dispositivos próximos…';
  @override
  String get discoveryHint => 'Conecta os dous dispositivos á mesma rede e abre Kaze nos dous.';
  @override
  String sendTo({required Object device}) => 'Enviar a ${device}';
  @override
  String get ipSuffix => 'Último octeto';
  @override
  String get dropHere => 'Solta aquí ficheiros ou cartafoles';
  @override
  String get selectFiles => 'Seleccionar ficheiros';
  @override
  String get receiveHere => 'Recibir aquí o seguinte lote';
  @override
  String get currentBatch => 'Última recepción';
  @override
  String get nextBatch => 'O seguinte lote gardarase en';
  @override
  String get restoreFolder => 'Usar o cartafol predeterminado';
  @override
  String get invalidFolder => 'Escolle un único cartafol que xa exista para a seguinte transferencia.';
  @override
  String get shareFailed => 'Non se puideron abrir algúns ficheiros compartidos. Volve seleccionalos en Kaze.';
  @override
  String get pickerFailed => 'Non se puido abrir o selector do sistema. Proba a compartir os ficheiros con Kaze desde o xestor de ficheiros.';
  @override
  String get unreadableSelection => 'Non se puideron ler algúns dos ficheiros seleccionados. Volve seleccionalos.';
  @override
  String get cameraFailed => 'Non se puido facer a foto. Téntao de novo ou escolle unha en Álbums.';
  @override
  String get transfers => 'Transferencias';
  @override
  String get chooseContent => 'Escolle que enviar';
  @override
  String get transfer => 'Transferencia';
  @override
  String get attribution => 'Kaze baséase en LocalSend. Cedarflake encárgase do seu mantemento de xeito independente.';
  @override
  String get title => 'Enviar';
  @override
  late final _Translations$sendTab$selection$gl selection = _Translations$sendTab$selection$gl._(_root);
  @override
  late final _Translations$sendTab$picker$gl picker = _Translations$sendTab$picker$gl._(_root);
  @override
  String get shareIntentInfo => 'Tamén podes usar a opción «Compartir» do móbil para seleccionar ficheiros máis facilmente.';
  @override
  String get nearbyDevices => 'Dispositivos próximos';
  @override
  String get thisDevice => 'Este dispositivo';
  @override
  String get scan => 'Buscar dispositivos';
  @override
  String get manualSending => 'Enviar manualmente';
  @override
  String get sendMode => 'Modo de envío';
  @override
  late final _Translations$sendTab$sendModes$gl sendModes = _Translations$sendTab$sendModes$gl._(_root);
  @override
  String get sendModeHelp => 'Explicación';
  @override
  String get help => 'Comproba que os dous dispositivos estean na mesma rede.';
  @override
  String get placeItems => 'Engade os elementos que queres compartir.';
}

// Path: settingsTab
class _Translations$settingsTab$gl extends Translations$settingsTab$en {
  _Translations$settingsTab$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Configuración';
  @override
  late final _Translations$settingsTab$general$gl general = _Translations$settingsTab$general$gl._(_root);
  @override
  late final _Translations$settingsTab$receive$gl receive = _Translations$settingsTab$receive$gl._(_root);
  @override
  late final _Translations$settingsTab$send$gl send = _Translations$settingsTab$send$gl._(_root);
  @override
  late final _Translations$settingsTab$network$gl network = _Translations$settingsTab$network$gl._(_root);
  @override
  late final _Translations$settingsTab$other$gl other = _Translations$settingsTab$other$gl._(_root);
  @override
  String get advancedSettings => 'Configuración avanzada';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$gl extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Solucionar problemas';
  @override
  String get subTitle => 'Compara estas opcións nos dous dispositivos.';
  @override
  String get solution => 'Solución:';
  @override
  String get fixButton => 'Permitir conexións entrantes';
  @override
  late final _Translations$troubleshootPage$firewall$gl firewall = _Translations$troubleshootPage$firewall$gl._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$gl noDiscovery = _Translations$troubleshootPage$noDiscovery$gl._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$gl noConnection = _Translations$troubleshootPage$noConnection$gl._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$gl extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfaces de rede';
  @override
  String get info =>
      'De xeito predeterminado, Kaze usa todas as redes dispoñibles. Escolle as que queres excluír e reinicia a recepción para aplicar os cambios.';
  @override
  String get preview => 'Vista previa';
  @override
  String get whitelist => 'Redes permitidas';
  @override
  String get blacklist => 'Redes bloqueadas';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$gl extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Completada en parte';
  @override
  String get timedOut => 'Tempo esgotado';
  @override
  String get declined => 'Rexeitada';
  @override
  String get withdrawn => 'Retirada';
  @override
  String get canceled => 'Cancelada';
  @override
  String get failed => 'Fallou';
  @override
  String get clipboardFile => 'Ficheiro do portapapeis';
  @override
  String get clipboardExpired => 'Caducou o ficheiro do portapapeis';
  @override
  String get earlier => 'Rexistros anteriores';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
    n,
    one: '1 elemento',
    other: '${n} elementos',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
    n,
    one: '1 transferencia',
    other: '${n} transferencias',
  );
  @override
  String get title => 'Historial';
  @override
  String get openFolder => 'Abrir o cartafol';
  @override
  String get deleteHistory => 'Limpar o historial';
  @override
  String get empty => 'Aínda non hai transferencias';
  @override
  String get hint => 'Aquí amosaranse os ficheiros e as mensaxes que envíes e recibas.';
  @override
  String get disabledHint => 'Activa «Gardar no historial» na configuración para rexistrar as novas transferencias.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$gl entryActions = _Translations$receiveHistoryPage$entryActions$gl._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$gl extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplicacións (APK)';
  @override
  String get excludeSystemApps => 'Excluír aplicacións do sistema';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Excluír as aplicacións que non se poden abrir';
  @override
  String get filters => 'Filtrar aplicacións';
  @override
  String get noResults => 'Non hai aplicacións que coincidan coa busca';
  @override
  String get loadFailed => 'Non se puideron cargar as aplicacións';
  @override
  String apps({required Object n}) => 'Aplicacións: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$gl extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronizar o portapapeis';
  @override
  String get clipboardSyncHint =>
      'Se activas a sincronización nos dous dispositivos, o que envíes desde «Portapapeis» substituirá o contido do portapapeis do outro dispositivo. Kaze conserva os ficheiros durante 24 horas.';
  @override
  String get clipboardNotSaved => 'Non se puido gardar esta opción. A sincronización está desactivada.';
  @override
  String get clipboardRevokePending => 'A sincronización está desactivada polo de agora. Tenta gardar a opción de novo antes de reiniciar Kaze.';
  @override
  String get clipboardUnavailable => 'Cómpre unha conexión cifrada e verificada.';
  @override
  String get title => 'Detalles do dispositivo';
  @override
  String get nickname => 'Alcume';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Só se verá neste dispositivo. Deixa o campo en branco para usar o nome do dispositivo.';
  @override
  String get favorite => 'Favorito';
  @override
  String get verify => 'Verificar a identidade';
  @override
  String get verifyHint => 'Comproba que as iconas ou as pegadas dixitais coincidan nos dous dispositivos.';
  @override
  late final _Translations$deviceDetailsPage$info$gl info = _Translations$deviceDetailsPage$info$gl._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$gl channels = _Translations$deviceDetailsPage$channels$gl._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$gl logs = _Translations$deviceDetailsPage$logs$gl._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$gl extends Translations$verifyPage$en {
  _Translations$verifyPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verificar';
  @override
  String get icons => 'Iconas';
  @override
  String get text => 'Texto';
  @override
  String get question => 'Vese igual no outro dispositivo?';
}

// Path: receivePage
class _Translations$receivePage$gl extends Translations$receivePage$en {
  _Translations$receivePage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Non se puido confirmar a recepción. Reinicia a recepción de ficheiros e pídelle ao remitente que o tente de novo.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
    n,
    one: 'quere enviarche un ficheiro',
    other: 'quere enviarche ${n} ficheiros',
  );
  @override
  String get subTitleMessage => 'enviouche unha mensaxe:';
  @override
  String get subTitleLink => 'enviouche unha ligazón:';
  @override
  String get canceled => 'O remitente cancelou a solicitude.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$gl extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Non se recibirá';
  @override
  String selected({required Object selected, required Object total}) => 'Selección: ${selected} de ${total}';
  @override
  String get title => 'Opcións de recepción';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Cartafol da aplicación';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Desactivouse automaticamente porque a selección inclúe cartafoles.';
}

// Path: sendPage
class _Translations$sendPage$gl extends Translations$sendPage$en {
  _Translations$sendPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Calculando a suma de comprobación (${curr} / ${n})';
  @override
  String get waiting => 'Agardando polo destinatario';
  @override
  String get rejected => 'O destinatario rexeitou a solicitude.';
  @override
  String get tooManyAttempts => 'Demasiados intentos de introducir o PIN';
  @override
  String get busy => 'O destinatario está atendendo outra solicitude.';
}

// Path: progressPage
class _Translations$progressPage$gl extends Translations$progressPage$en {
  _Translations$progressPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Ficheiros recibidos';
  @override
  String get sent => 'Ficheiros enviados';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
    n,
    one: '1 ficheiro',
    other: '${n} ficheiros',
  );
  @override
  String get retry => 'Tentar de novo';
  @override
  String get titleSending => 'Enviando ficheiros';
  @override
  String get titleReceiving => 'Recibindo ficheiros';
  @override
  String get savedToGallery => 'Gardado en Fotos';
  @override
  late final _Translations$progressPage$total$gl total = _Translations$progressPage$total$gl._(_root);
  @override
  late final _Translations$progressPage$remainingTime$gl remainingTime = _Translations$progressPage$remainingTime$gl._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$gl extends Translations$webSharePage$en {
  _Translations$webSharePage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compartir mediante unha ligazón';
  @override
  String get loading => 'Preparando a ligazón de descarga';
  @override
  String get stopping => 'Deixando de compartir a ligazón';
  @override
  String get error => 'Non se puido preparar a ligazón de descarga';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
    n,
    one: 'Abre esta ligazón no navegador',
    other: 'Abre unha destas ligazóns no navegador',
  );
  @override
  String get requests => 'Solicitudes';
  @override
  String get noRequests => 'Aínda non hai solicitudes.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Aceptar solicitudes automaticamente';
  @override
  String get requirePin => 'Pedir o PIN';
  @override
  String pinHint({required Object pin}) => 'O PIN é «${pin}»';
  @override
  String get encryptionHint => 'Kaze usa un certificado autoasinado. É posible que o navegador che pida que o confirmes.';
  @override
  String pendingRequests({required Object n}) => 'Solicitudes pendentes: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$gl extends Translations$webReceivePage$en {
  _Translations$webReceivePage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recibir mediante unha ligazón';
}

// Path: aboutPage
class _Translations$aboutPage$gl extends Translations$aboutPage$en {
  _Translations$aboutPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sobre Kaze';
  @override
  List<String> get description => [
    'Kaze permite enviar ficheiros, cartafoles e texto entre dispositivos da mesma rede local. Non precisas unha conta nin conexión a Internet.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Colaboradores';
  @override
  String get packagers => 'Empaquetadores';
  @override
  String get translators => 'Tradutores';
  @override
  String get licenses => 'Licenzas de código aberto';
  @override
  String get diagnostics => 'Diagnóstico';
  @override
  String get project => 'Kaze en GitHub';
  @override
  String get credits => 'Créditos de LocalSend';
}

// Path: donationPage
class _Translations$donationPage$gl extends Translations$donationPage$en {
  _Translations$donationPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doar';
  @override
  String get info =>
      'LocalSend é de balde, de código aberto e sen anuncios. Se che gusta a aplicación, podes apoiar o seu desenvolvemento cunha doazón.';
  @override
  String donate({required Object amount}) => 'Doar ${amount}';
  @override
  String get thanks => 'Moitas grazas!';
  @override
  String get restore => 'Restaurar a compra';
}

// Path: diagnostics
class _Translations$diagnostics$gl extends Translations$diagnostics$en {
  _Translations$diagnostics$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Modo de depuración';
  @override
  String get portableMode => 'Modo portátil';
  @override
  String get executable => 'Ruta do executable';
  @override
  String get workingDirectory => 'Directorio de traballo';
  @override
  String get settingsPath => 'Ficheiro de configuración';
  @override
  String get arguments => 'Argumentos de inicio';
  @override
  String get discovery => 'Detección de dispositivos';
  @override
  String get httpLogs => 'Rexistros HTTP';
  @override
  String get copyLogs => 'Copiar todos os rexistros';
  @override
  String get clearLogs => 'Borrar os rexistros';
  @override
  String get clearSettings => 'Borrar os axustes';
  @override
  String get clearWarning => 'Borraranse as preferencias, os favoritos, o historial e a identidade do dispositivo. Despois, reinicia Kaze.';
  @override
  String get resetIdentity => 'Restabelecer a identidade do dispositivo';
  @override
  String get resetWarning => 'Kaze creará unha identidade nova para este dispositivo. Os demais dispositivos terán que verificala de novo.';
  @override
  String get fingerprint => 'Pegada dixital do certificado (SHA-256)';
  @override
  String get certificate => 'Certificado';
  @override
  String get publicKey => 'Chave pública';
}

// Path: changelogPage
class _Translations$changelogPage$gl extends Translations$changelogPage$en {
  _Translations$changelogPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Non se puido cargar o rexistro de cambios.';
  @override
  String get translation => 'Tradución';
  @override
  String get mobile => 'Móbil';
  @override
  String get desktop => 'Escritorio';
  @override
  String get breaking => 'Cambio incompatible';
  @override
  String get other => 'Outros cambios';
  @override
  String get fixes => 'Correccións de erros';
  @override
  String get performance => 'Rendemento';
  @override
  String get security => 'Seguridade';
  @override
  String get features => 'Novas funcións';
  @override
  String get title => 'Rexistro de cambios';
  @override
  String get preview => 'Versión preliminar de Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Escolle un cartafol no Explorador de ficheiros para recibir o seguinte lote de ficheiros.',
      'Comparte desde unha aplicación de Android ou selecciona ficheiros en Kaze e envíaos a varios dispositivos.',
      'Kaze conserva a data e a hora de modificación orixinais se a orixe e o destino o permiten.',
    ],
    '0.1.0-beta.1': [
      'Os dispositivos favoritos seguen visibles aínda que estean sen conexión. Só reciben ficheiros os dispositivos seleccionados que están conectados.',
      'Ao conectar por enderezo IP, selecciona a estrela para comprobar o dispositivo e engadilo aos favoritos.',
      'No móbil ou na tableta, toca a frecha a carón do destinatario para cambiar de dispositivo sen perder a selección de ficheiros.',
      'Se Kaze non pode abrir algúns ficheiros compartidos, avísate e deixa os demais listos para enviar.',
    ],
    '0.1.0-alpha.8': [
      'No móbil, toca a icona do dispositivo na parte superior para consultar os datos da rede ou activar e desactivar a recepción.',
      'En cada dispositivo, abre os detalles do outro e activa «Sincronizar o portapapeis». Envía texto ou ficheiros compatibles desde «Portapapeis» e pega o contido no outro dispositivo. Copiar algo non o envía.',
      'En Windows, consulta ou anula a escolla do cartafol para o seguinte lote desde o menú de recepción. O cartafol predeterminado non cambia.',
      'Abre unha transferencia no historial para ver que ficheiros chegaron, aínda que se cancelase ou só chegase parte do lote.',
      'Se falla unha transferencia, Kaze explica que pasou e que podes facer.',
      'Descarga Kaze CLI por separado para Windows, macOS ou Linux e envía ficheiros, cartafoles e texto desde un terminal.',
    ],
    '0.1.0-alpha.7': [
      'Nas tabletas cun único panel, escolle ficheiros e contido multimedia enriba da lista de dispositivos. Os dispositivos próximos aparecen debaixo segundo se van conectando.',
      'Na vista con dous paneis, toca a fila dun dispositivo para seleccionalo. Usa a estrela para xestionar os favoritos e o botón de información para ver os detalles.',
      'Nunha tableta con dous paneis, toca «Enviar» sen seleccionar ningún dispositivo para abrir o panel de destinatarios. Escolle un ou máis dispositivos ou pecha o panel para conservar o borrador.',
      'Ao xirar a tableta, mantéñense os ficheiros e os destinatarios seleccionados, mesmo coa lista de favoritos aberta.',
    ],
    '0.1.0-alpha.6': [
      'No ordenador, preme en «Enviar» para escoller un ou máis dispositivos. Se xa os seleccionaches, o envío comeza deseguido. Kaze lembra a selección para o seguinte lote.',
      'Preme na fila dun dispositivo para seleccionalo. A estrela e o botón de información permítenche xestionar os favoritos e ver os detalles sen alterar a selección.',
      'Os detalles do dispositivo, o historial e a configuración usan as mesmas transicións e respectan a preferencia de reducir o movemento.',
      'Consulta o progreso de cada ficheiro durante a transferencia. Ao pechar os resultados mantense a selección que aínda non enviaches.',
      'Abre unha transferencia no historial para ver os seus ficheiros. Os rexistros de recepción antigos sen número de lote amósanse por separado.',
      'En Android, podes gardar os ficheiros recibidos no cartafol Descargas do sistema. As fotos compartidas desde a galería conservan a data de modificación se está dispoñible.',
      'Desde unha ligazón compartida, descarga os ficheiros seleccionados ou o lote completo nun ZIP.',
      'Escolle o APK de Android para o teu dispositivo e así reducirás o tamaño da actualización.',
    ],
    '0.1.0-alpha.5': [
      'Busca a icona do esquío raiado no ordenador e no móbil.',
      'Proba a nova paleta de tons castaños no modo claro ou escuro. Escolle Kaze en Configuración → Cor para substituír as cores do sistema ou as personalizadas.',
      'En Android, o esquío raiado tamén aparece nas iconas temáticas, na configuración rápida e nas notificacións de transferencia.',
      'En macOS, a icona do Dock deixa de amosar o resultado anterior cando pechas unha transferencia ou inicias outra.',
    ],
    '0.1.0-alpha.4': [
      'Co móbil en horizontal, os ficheiros e os dispositivos próximos amósanse en paralelo. Podes percorrer a lista de ficheiros sen perder de vista o botón de envío.',
      'Xira a tableta ou cambia o tamaño da vista dividida sen perder os ficheiros e dispositivos seleccionados. As xanelas anchas amosan dous paneis.',
      'Ao compartir fotos desde Android, podes percorrelas mentres se cargan as miniaturas en segundo plano.',
      'Ao pechar o panel para compartir, xa non se amosa por un intre outro dispositivo nin unha pantalla baleira de Kaze.',
      'Ao revisar os ficheiros entrantes, os nomes longos ocupan unha soa liña.',
    ],
    '0.1.0-alpha.3': [
      'Segue o progreso na pantalla de transferencia e abre o cartafol de destino desde a fila do dispositivo.',
      'Revisa os ficheiros, as mensaxes e as ligazóns recibidas sen saír da pantalla de transferencia. Ao rematar, volves á selección anterior.',
      'Ao compartir desde outra aplicación de Android, a aplicación de orixe segue visible detrás do panel de Kaze.',
      'Atoparás Kaze no menú «Enviar a» do Explorador de ficheiros de Windows.',
    ],
    '0.1.0-alpha.2': [
      'Ao cambiar o tamaño da xanela do ordenador, maximizala ou restaurala, os dispositivos próximos e os ficheiros seleccionados mantéñense en paralelo.',
      'Activa «Lembrar o tamaño e a posición da xanela» na configuración para que Kaze volva abrirse co último tamaño que tiña sen maximizar.',
    ],
    '0.1.0-alpha.1': [
      'Envía ficheiros desde o ordenador ou escolle un cartafol para recibir o seguinte lote.',
      'Comparte desde unha aplicación do móbil, revisa a selección e escolle un ou máis dispositivos.',
      'Mantéñense a data e a hora de modificación orixinais se a orixe e o destino o permiten.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$gl extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novidades da versión ${version}';
  @override
  late final _Translations$whatsNewPage$changes$gl changes = _Translations$whatsNewPage$changes$gl._(_root);
}

// Path: dialogs
class _Translations$dialogs$gl extends Translations$dialogs$en {
  _Translations$dialogs$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$gl addFile = _Translations$dialogs$addFile$gl._(_root);
  @override
  late final _Translations$dialogs$openFile$gl openFile = _Translations$dialogs$openFile$gl._(_root);
  @override
  late final _Translations$dialogs$addressInput$gl addressInput = _Translations$dialogs$addressInput$gl._(_root);
  @override
  late final _Translations$dialogs$cancelSession$gl cancelSession = _Translations$dialogs$cancelSession$gl._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$gl cannotOpenFile = _Translations$dialogs$cannotOpenFile$gl._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$gl encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$gl._(_root);
  @override
  late final _Translations$dialogs$errorDialog$gl errorDialog = _Translations$dialogs$errorDialog$gl._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$gl favoriteDialog = _Translations$dialogs$favoriteDialog$gl._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$gl favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$gl._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$gl favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$gl._(_root);
  @override
  late final _Translations$dialogs$fileInfo$gl fileInfo = _Translations$dialogs$fileInfo$gl._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$gl fileNameInput = _Translations$dialogs$fileNameInput$gl._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$gl historyClearDialog = _Translations$dialogs$historyClearDialog$gl._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$gl localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$gl._(_root);
  @override
  late final _Translations$dialogs$messageInput$gl messageInput = _Translations$dialogs$messageInput$gl._(_root);
  @override
  late final _Translations$dialogs$noFiles$gl noFiles = _Translations$dialogs$noFiles$gl._(_root);
  @override
  late final _Translations$dialogs$noPermission$gl noPermission = _Translations$dialogs$noPermission$gl._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$gl notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$gl._(_root);
  @override
  late final _Translations$dialogs$qr$gl qr = _Translations$dialogs$qr$gl._(_root);
  @override
  late final _Translations$dialogs$quickActions$gl quickActions = _Translations$dialogs$quickActions$gl._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$gl quickSaveNotice = _Translations$dialogs$quickSaveNotice$gl._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$gl quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$gl._(_root);
  @override
  late final _Translations$dialogs$pin$gl pin = _Translations$dialogs$pin$gl._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$gl sendModeHelp = _Translations$dialogs$sendModeHelp$gl._(_root);
  @override
  late final _Translations$dialogs$zoom$gl zoom = _Translations$dialogs$zoom$gl._(_root);
}

// Path: sanitization
class _Translations$sanitization$gl extends Translations$sanitization$en {
  _Translations$sanitization$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'O nome do ficheiro non pode estar baleiro';
  @override
  String get invalid => 'O nome do ficheiro contén caracteres non válidos';
}

// Path: tray
class _Translations$tray$gl extends Translations$tray$en {
  _Translations$tray$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Saír de Kaze';
  @override
  String get closeWindows => 'Saír';
}

// Path: web
class _Translations$web$gl extends Translations$web$en {
  _Translations$web$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Introduce o PIN';
  @override
  String get invalidPin => 'PIN non válido';
  @override
  String get tooManyAttempts => 'Demasiados intentos';
  @override
  String get rejected => 'Rexeitado';
  @override
  String get files => 'Ficheiros';
  @override
  String get fileName => 'Nome do ficheiro';
  @override
  String get size => 'Tamaño';
}

// Path: assetPicker
class _Translations$assetPicker$gl extends Translations$assetPicker$en {
  _Translations$assetPicker$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Confirmar';
  @override
  String get cancel => 'Cancelar';
  @override
  String get edit => 'Editar';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Fallou a carga';
  @override
  String get original => 'Orixinal';
  @override
  String get preview => 'Vista previa';
  @override
  String get select => 'Seleccionar';
  @override
  String get emptyList => 'Lista baleira';
  @override
  String get unSupportedAssetType => 'Tipo de ficheiro non compatible.';
  @override
  String get unableToAccessAll => 'Non se puido acceder a todos os ficheiros do dispositivo';
  @override
  String get viewingLimitedAssetsTip => 'Só se amosan os ficheiros e álbums aos que ten acceso a aplicación.';
  @override
  String get changeAccessibleLimitedAssets => 'Preme para cambiar os ficheiros accesibles';
  @override
  String get accessAllTip =>
      'A aplicación só pode acceder a algúns ficheiros. Na configuración do sistema, dálle acceso a todos os ficheiros multimedia do dispositivo.';
  @override
  String get goToSystemSettings => 'Ir á configuración do sistema';
  @override
  String get accessLimitedAssets => 'Continuar con acceso limitado';
  @override
  String get accessiblePathName => 'Ficheiros accesibles';
  @override
  String get sTypeAudioLabel => 'Son';
  @override
  String get sTypeImageLabel => 'Imaxe';
  @override
  String get sTypeVideoLabel => 'Vídeo';
  @override
  String get sTypeOtherLabel => 'Outros contidos multimedia';
  @override
  String get sActionPlayHint => 'reproducir';
  @override
  String get sActionPreviewHint => 'vista previa';
  @override
  String get sActionSelectHint => 'seleccionar';
  @override
  String get sActionSwitchPathLabel => 'cambiar ruta';
  @override
  String get sActionUseCameraHint => 'usar cámara';
  @override
  String get sNameDurationLabel => 'duración';
  @override
  String get sUnitAssetCountLabel => 'cantidade';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$gl extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Porto:';
  @override
  String get alias => 'Nome do dispositivo:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$gl extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Preguntar sempre';
  @override
  String get favorites => 'Só os favoritos';
  @override
  String get on => 'Todos os dispositivos';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$gl extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Escoller contido';
  @override
  String get contentHint => 'Ficheiros, cartafoles, fotos ou texto';
  @override
  String get receiverOff => 'Recepción desactivada';
  @override
  String get stoppingReceiver => 'Desactivando a recepción';
  @override
  String get receiverInUse => 'Poderás cambiar esta opción cando rematen as transferencias e deixes de compartir contido.';
  @override
  String get receiverChanged => 'Cambiou o estado da recepción. Compróbao e téntao de novo.';
  @override
  String get receiverStopFailed => 'Non se puido confirmar se a recepción se detivo.';
  @override
  String selected({required Object n}) => 'Selección: ${n}';
  @override
  String get clear => 'Baleirar';
  @override
  String get cleared => 'Baleirouse a selección';
  @override
  String get undo => 'Desfacer';
  @override
  String get newDevice => 'Engadir dispositivo';
  @override
  String get to => 'Enviar a';
  @override
  String several({required Object n}) => 'Enviar a ${n} dispositivos';
  @override
  String get link => 'Ligazón';
  @override
  String get browse => 'Explorar ficheiros';
  @override
  String get browseHint => 'Escolle varios ficheiros no selector do sistema';
  @override
  String get folder => 'Escoller cartafol';
  @override
  String get folderHint => 'Inclúe os ficheiros dos subcartafoles';
  @override
  String get emptyFolder => 'Neste cartafol non hai ficheiros para enviar.';
  @override
  String get receive => 'Recibir os ficheiros?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$gl extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Listo para enviar';
  @override
  String get empty => 'Aínda non seleccionaches nada';
  @override
  String pasteHint({required Object shortcut}) => 'Preme ${shortcut} para pegar ficheiros, imaxes ou texto';
  @override
  String get remove => 'Quitar da selección';
  @override
  String get clear => 'Baleirar a selección';
  @override
  String get title => 'Selección';
  @override
  String files({required Object files}) => 'Ficheiros seleccionados: ${files}';
  @override
  String size({required Object size}) => 'Tamaño: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$gl extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Cámara';
  @override
  String get albums => 'Álbums';
  @override
  String get images => 'Imaxes';
  @override
  String get audio => 'Son';
  @override
  String get videos => 'Vídeos';
  @override
  String get otherFiles => 'Outros ficheiros';
  @override
  String get file => 'Ficheiro';
  @override
  String get folder => 'Cartafol';
  @override
  String get media => 'Multimedia';
  @override
  String get text => 'Texto';
  @override
  String get app => 'Aplicación';
  @override
  String get clipboard => 'Portapapeis';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$gl extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Un destinatario';
  @override
  String get multiple => 'Varios destinatarios';
  @override
  String get link => 'Compartir mediante unha ligazón';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$gl extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xeral';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$gl brightnessOptions = _Translations$settingsTab$general$brightnessOptions$gl._(
    _root,
  );
  @override
  String get color => 'Cor';
  @override
  late final _Translations$settingsTab$general$colorOptions$gl colorOptions = _Translations$settingsTab$general$colorOptions$gl._(_root);
  @override
  String get language => 'Idioma';
  @override
  late final _Translations$settingsTab$general$languageOptions$gl languageOptions = _Translations$settingsTab$general$languageOptions$gl._(_root);
  @override
  String get saveWindowPlacement => 'Gardar a posición da xanela ao saír';
  @override
  String get saveWindowPlacementWindows => 'Lembrar o tamaño e a posición da xanela';
  @override
  String get alwaysOnTop => 'Sempre enriba';
  @override
  String get alwaysOnTopUnavailable => 'Non é compatible con Wayland';
  @override
  String get minimizeToTray => 'Minimizar na área de notificación ou na barra de menús ao pechar';
  @override
  String get launchAtStartup => 'Abrir automaticamente ao iniciar sesión';
  @override
  String get launchMinimized => 'Iniciar coa xanela oculta';
  @override
  String get showInContextMenu => 'Amosar Kaze nos menús do Explorador de ficheiros';
  @override
  String get contextMenuHint =>
      'Preme co botón dereito nos ficheiros e escolle Enviar a → Kaze. Para recibir nun cartafol, preme co botón dereito nun espazo baleiro dese cartafol.';
  @override
  String get softwareRendering => 'Renderizado por software';
  @override
  String get softwareRenderingDescription =>
      'Úsao se a xanela queda en branco, presenta erros gráficos ou se pecha ao iniciar. Aplícase despois de reiniciar.';
  @override
  String get animations => 'Animacións';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$gl extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recibir';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Rematar automaticamente';
  @override
  String get destination => 'Gardar no cartafol';
  @override
  String get downloads => 'Descargas';
  @override
  String get saveToGallery => 'Gardar os ficheiros multimedia na galería';
  @override
  String get saveToHistory => 'Gardar no historial';
  @override
  String get verifyChecksums => 'Verificar as sumas de comprobación ao recibir ficheiros';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$gl extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Enviar';
  @override
  String get shareViaLinkAutoAccept => 'Aceptar solicitudes automaticamente ao compartir mediante unha ligazón';
  @override
  String get createChecksums => 'Crear sumas de comprobación ao enviar ficheiros';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$gl extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rede';
  @override
  String get needRestart => 'Reinicia a recepción para aplicar os cambios';
  @override
  String get server => 'Recepción de ficheiros';
  @override
  String get alias => 'Nome do dispositivo';
  @override
  String get deviceType => 'Tipo de dispositivo';
  @override
  late final _Translations$settingsTab$network$deviceTypes$gl deviceTypes = _Translations$settingsTab$network$deviceTypes$gl._(_root);
  @override
  String get deviceModel => 'Modelo de dispositivo';
  @override
  String get port => 'Porto';
  @override
  String get network => 'Rede';
  @override
  late final _Translations$settingsTab$network$networkOptions$gl networkOptions = _Translations$settingsTab$network$networkOptions$gl._(_root);
  @override
  String get discoveryTimeout => 'Tempo límite de busca (ms)';
  @override
  String get invalidTimeout => 'Introduce un número enteiro positivo de milisegundos.';
  @override
  String get useSystemName => 'Usar o nome do sistema';
  @override
  String get generateRandomAlias => 'Xerar un nome de dispositivo';
  @override
  String portWarning({required Object defaultPort}) =>
      'Se cambias o porto, é posible que outros dispositivos non te detecten. Porto predeterminado: ${defaultPort}.';
  @override
  String get encryption => 'Cifrado';
  @override
  String get multicastGroup => 'Enderezo de multidifusión';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Se cambias o enderezo de multidifusión, é posible que outros dispositivos non te detecten. Enderezo predeterminado: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$gl extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Outros';
  @override
  String get support => 'Apoiar LocalSend';
  @override
  String get donate => 'Doar';
  @override
  String get privacyPolicy => 'Política de privacidade';
  @override
  String get termsOfUse => 'Condicións de uso';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$gl extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Non se puido completar a acción. Comproba os permisos ou revisa a configuración da devasa manualmente.';
  @override
  String confirm({required Object port}) =>
      'Estas regras permiten conexións entrantes TCP e UDP no porto ${port} en todos os perfís de rede. Windows pedirá permisos de administrador.';
  @override
  String get preview => 'Revisar as ordes da devasa';
  @override
  String get symptom => 'Podo enviar, pero non recibir';
  @override
  String solution({required Object port}) => 'Comproba se a devasa permite que Kaze reciba conexións TCP e UDP no porto ${port}.';
  @override
  String get openFirewall => 'Abrir a configuración da devasa';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$gl extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Non atopo un dispositivo';
  @override
  String get solution =>
      'Conecta os dous dispositivos á mesma rede local. Compara o porto, o enderezo de multidifusión e o cifrado. Tamén podes conectarte por IP desde a lista de dispositivos.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$gl extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ningún dos dispositivos se pode conectar';
  @override
  String get solution =>
      'Asegúrate de que a recepción estea activada nos dous dispositivos. Algunhas redes de convidados illan os dispositivos. Proba cunha rede que lles permita comunicarse.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$gl extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Abrir ficheiro';
  @override
  String get showInFolder => 'Amosar no cartafol';
  @override
  String get info => 'Información';
  @override
  String get deleteFromHistory => 'Eliminar do historial';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$gl extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nome';
  @override
  String get version => 'Versión';
  @override
  String protocol({required Object version}) => 'Protocolo v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$gl extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detalles da conexión';
  @override
  String get copy => 'Copiar o enderezo e o porto';
  @override
  String get encrypted => 'Conexión cifrada';
  @override
  String get unencrypted => 'Conexión sen cifrar';
  @override
  String get mixed => 'Algúns enderezos usan conexións sen cifrar';
  @override
  String get unavailable => 'Non hai ningún enderezo local dispoñible';
  @override
  String get you => 'Ti';
  @override
  String get outgoing => 'Desde este dispositivo';
  @override
  String get incoming => 'Desde o outro dispositivo';
  @override
  String get unreachable => 'Non se puido conectar con ningún enderezo';
  @override
  String get works => 'Funciona';
  @override
  String get notTested => 'Sen probar';
  @override
  String get failed => 'Fallou';
  @override
  String get notSeen => 'Sen detectar';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$gl extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Historial de conexións';
  @override
  String get empty => 'Aínda non se rexistrou ningunha conexión.';
  @override
  String get refresh => 'Actualizar o historial';
  @override
  String get copy => 'Copiar o historial de conexións';
  @override
  String outbound({required Object protocol, required Object host}) => 'Conexión saínte por ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Non se puido conectar por ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Conexión entrante por ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Anuncio recibido (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$gl extends Translations$progressPage$total$en {
  _Translations$progressPage$total$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$gl title = _Translations$progressPage$total$title$gl._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Ficheiros: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Tamaño: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Velocidade: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$gl extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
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
class _Translations$whatsNewPage$changes$gl extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$gl v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$gl._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$gl extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Engadir á selección';
  @override
  String get content => 'Que queres engadir?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$gl extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Abrir ficheiro';
  @override
  String get content => 'Queres abrir o ficheiro recibido?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$gl extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Conectar cun dispositivo';
  @override
  String get hashtag => 'Etiqueta';
  @override
  String get ip => 'Enderezo IP';
  @override
  String get recentlyUsed => 'Empregados recentemente: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$gl extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Deter esta transferencia?';
  @override
  String get content => 'Haberá que volver enviar os ficheiros que non se acabasen de transferir.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$gl extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Non se pode abrir o ficheiro';
  @override
  String content({required Object file}) => 'Comproba se «${file}» se moveu, se renomeou ou se eliminou.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$gl extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cifrado desactivado';
  @override
  String get content => 'Co cifrado desactivado, as transferencias usan HTTP sen cifrar.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$gl extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$gl extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoritos';
  @override
  String get noFavorites => 'Aínda non hai ningún dispositivo favorito.';
  @override
  String get addFavorite => 'Engadir';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$gl extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Quitar dos favoritos';
  @override
  String content({required Object name}) => 'Queres quitar «${name}» dos favoritos?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$gl extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Este dispositivo xa está nos favoritos. Garda os cambios para actualizar os seus datos.';
  @override
  String get titleAdd => 'Engadir a favoritos';
  @override
  String get titleEdit => 'Editar favorito';
  @override
  String get name => 'Nome do dispositivo';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'Enderezo IP';
  @override
  String get port => 'Porto';
  @override
  String get invalidPort => 'Introduce un número enteiro entre 1 e 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$gl extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Información do ficheiro';
  @override
  String get fileName => 'Nome do ficheiro:';
  @override
  String get path => 'Ruta:';
  @override
  String get size => 'Tamaño:';
  @override
  String get sender => 'Remitente:';
  @override
  String get time => 'Hora:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$gl extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renomear o ficheiro';
  @override
  String original({required Object original}) => 'Orixinal: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$gl extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Limpar o historial';
  @override
  String get content => 'Queres eliminar todo o historial?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$gl extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Non se puido abrir a configuración. Comproba os permisos de Kaze manualmente.';
  @override
  String get title => 'Permitir o acceso á rede local';
  @override
  String get description =>
      'Para atopar dispositivos próximos e transferir ficheiros, permite que Kaze acceda á rede local na configuración do sistema.';
  @override
  String get gotoSettings => 'Abrir a configuración';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$gl extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Escribir mensaxe';
  @override
  String get multiline => 'Multiliña';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$gl extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Non se seleccionaron ficheiros';
  @override
  String get content => 'Selecciona polo menos un ficheiro.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$gl extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sen permiso';
  @override
  String get content => 'Acceso denegado. Comproba os permisos de Kaze na configuración.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$gl extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Non dispoñible';
  @override
  String get content => 'Esta función só está dispoñible en:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$gl extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Código QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$gl extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renomear en lote';
  @override
  String get counter => 'Numeración';
  @override
  String get prefix => 'Prefixo do nome';
  @override
  String get padZero => 'Engadir ceros á esquerda';
  @override
  String get sortBeforeCount => 'Ordenar primeiro por nome';
  @override
  String get random => 'Aleatorio';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$gl extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Calquera persoa desta rede poderá enviarche ficheiros sen pedirche permiso.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$gl extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze aceptará automaticamente os ficheiros dos dispositivos que teñas nos favoritos.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$gl extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Quen abra a ligazón de descarga precisará este PIN.';
  @override
  String get receiveHint => 'Quen queira enviar ficheiros a este dispositivo precisará este PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN incorrecto. Téntao de novo.';
  @override
  String get setTitle => 'Establecer o PIN';
  @override
  String get title => 'Introduce o PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$gl extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modos de envío';
  @override
  String get single => 'Envía o contido a un dispositivo e baleira a selección ao rematar a transferencia.';
  @override
  String get multiple => 'Conserva a selección para poder enviala a máis dispositivos.';
  @override
  String get link => 'Comparte unha ligazón para que outra persoa da mesma rede poida descargar os ficheiros seleccionados desde o navegador.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$gl extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ampliar a ligazón';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$gl extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Escuro';
  @override
  String get light => 'Claro';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$gl extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalizado';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$gl extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Buscar idiomas';
  @override
  String get noResults => 'Non hai idiomas que coincidan coa busca';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$gl extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Móbil';
  @override
  String get desktop => 'Ordenador';
  @override
  String get web => 'Navegador';
  @override
  String get headless => 'Liña de ordes';
  @override
  String get server => 'Servidor';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$gl extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Todas';
  @override
  String get filtered => 'Filtradas';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$gl extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progreso total (${time})';
  @override
  String get finishedError => 'Rematado con erro';
  @override
  String get canceledSender => 'Cancelado polo remitente';
  @override
  String get canceledReceiver => 'Cancelado polo receptor';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$gl extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$gl._(TranslationsGl root) : this._root = root, super.internal(root);

  final TranslationsGl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'O cifrado xa non fai máis lentas as transferencias. Se o desactivaras, volveuse activar neste dispositivo.',
    'As solicitudes dos favoritos acéptanse automaticamente. Esta opción está activada de xeito predeterminado e podes desactivala na configuración.',
    'En Android, as transferencias continúan coa aplicación en segundo plano ou coa pantalla apagada. En iOS, a aplicación debe seguir en primeiro plano.',
  ];
}
