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
class TranslationsEsEs extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEsEs({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.esEs,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <es-ES>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsEsEs _root = this; // ignore: unused_field

  @override
  TranslationsEsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEsEs(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$es_ES safety = _Translations$safety$es_ES._(_root);
  @override
  late final _Translations$failures$es_ES failures = _Translations$failures$es_ES._(_root);
  @override
  late final _Translations$general$es_ES general = _Translations$general$es_ES._(_root);
  @override
  late final _Translations$receiveTab$es_ES receiveTab = _Translations$receiveTab$es_ES._(_root);
  @override
  late final _Translations$favoriteDevices$es_ES favoriteDevices = _Translations$favoriteDevices$es_ES._(_root);
  @override
  late final _Translations$sendTab$es_ES sendTab = _Translations$sendTab$es_ES._(_root);
  @override
  late final _Translations$settingsTab$es_ES settingsTab = _Translations$settingsTab$es_ES._(_root);
  @override
  late final _Translations$troubleshootPage$es_ES troubleshootPage = _Translations$troubleshootPage$es_ES._(_root);
  @override
  late final _Translations$networkInterfacesPage$es_ES networkInterfacesPage = _Translations$networkInterfacesPage$es_ES._(_root);
  @override
  late final _Translations$receiveHistoryPage$es_ES receiveHistoryPage = _Translations$receiveHistoryPage$es_ES._(_root);
  @override
  late final _Translations$apkPickerPage$es_ES apkPickerPage = _Translations$apkPickerPage$es_ES._(_root);
  @override
  late final _Translations$deviceDetailsPage$es_ES deviceDetailsPage = _Translations$deviceDetailsPage$es_ES._(_root);
  @override
  late final _Translations$verifyPage$es_ES verifyPage = _Translations$verifyPage$es_ES._(_root);
  @override
  late final _Translations$receivePage$es_ES receivePage = _Translations$receivePage$es_ES._(_root);
  @override
  late final _Translations$receiveOptionsPage$es_ES receiveOptionsPage = _Translations$receiveOptionsPage$es_ES._(_root);
  @override
  late final _Translations$sendPage$es_ES sendPage = _Translations$sendPage$es_ES._(_root);
  @override
  late final _Translations$progressPage$es_ES progressPage = _Translations$progressPage$es_ES._(_root);
  @override
  late final _Translations$webSharePage$es_ES webSharePage = _Translations$webSharePage$es_ES._(_root);
  @override
  late final _Translations$webReceivePage$es_ES webReceivePage = _Translations$webReceivePage$es_ES._(_root);
  @override
  late final _Translations$aboutPage$es_ES aboutPage = _Translations$aboutPage$es_ES._(_root);
  @override
  late final _Translations$donationPage$es_ES donationPage = _Translations$donationPage$es_ES._(_root);
  @override
  late final _Translations$diagnostics$es_ES diagnostics = _Translations$diagnostics$es_ES._(_root);
  @override
  late final _Translations$changelogPage$es_ES changelogPage = _Translations$changelogPage$es_ES._(_root);
  @override
  late final _Translations$whatsNewPage$es_ES whatsNewPage = _Translations$whatsNewPage$es_ES._(_root);
  @override
  late final _Translations$dialogs$es_ES dialogs = _Translations$dialogs$es_ES._(_root);
  @override
  late final _Translations$sanitization$es_ES sanitization = _Translations$sanitization$es_ES._(_root);
  @override
  late final _Translations$tray$es_ES tray = _Translations$tray$es_ES._(_root);
  @override
  late final _Translations$web$es_ES web = _Translations$web$es_ES._(_root);
  @override
  late final _Translations$assetPicker$es_ES assetPicker = _Translations$assetPicker$es_ES._(_root);
}

// Path: safety
class _Translations$safety$es_ES extends Translations$safety$en {
  _Translations$safety$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispositivo sin verificar';
  @override
  String get review => 'Comprueba el origen antes de aceptar';
  @override
  String get manual => 'Abre el archivo desde el gestor de archivos';
  @override
  String get manualHint => 'Kaze ha guardado el archivo, pero no lo abrirá. Comprueba su nombre y origen antes de abrirlo.';
}

// Path: failures
class _Translations$failures$es_ES extends Translations$failures$en {
  _Translations$failures$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'No se ha podido actualizar el historial. Inténtalo de nuevo.';
  @override
  String get deviceName => 'No se ha podido obtener el nombre del dispositivo. Escribe uno o genera uno nuevo.';
  @override
  String get setting => 'No se ha podido guardar este ajuste. Inténtalo de nuevo.';
  @override
  String get pinLimit => 'Antes de volver a enviar, pide al destinatario que compruebe el PIN y reinicie la recepción.';
  @override
  String get clipboardRead => 'No se ha podido leer el portapapeles. Vuelve a copiar el elemento e inténtalo de nuevo.';
  @override
  String get clipboardWrite => 'No se ha podido actualizar el portapapeles';
  @override
  String get clipboardWriteHint => 'El contenido ha llegado a Kaze. Puedes copiarlo desde la transferencia.';
  @override
  String get clipboardRevoked =>
      'La sincronización del portapapeles está desactivada para este dispositivo. Inicia otra transferencia para enviar el contenido de la forma habitual.';
  @override
  String get clipboardMissing => 'Uno de los archivos copiados ya no está disponible. Vuelve a copiarlo.';
  @override
  String get unreachable => 'No se puede conectar con el dispositivo receptor';
  @override
  String get unreachableHint => 'Conecta ambos dispositivos a la misma red. Abre Kaze en el otro dispositivo y activa la recepción.';
  @override
  String get address => 'No se puede conectar con este dispositivo';
  @override
  String get addressHint => 'Comprueba la dirección y el puerto, y asegúrate de que el otro dispositivo esté listo para recibir.';
  @override
  String get localAddress => 'Esta dirección es la de tu dispositivo';
  @override
  String get localAddressHint => 'Introduce la dirección del dispositivo al que quieres conectarte.';
  @override
  String get identity => 'No se ha podido verificar el dispositivo';
  @override
  String get identityHint => 'Confirma los datos del dispositivo con la otra persona y vuelve a seleccionarlo.';
  @override
  String get timeout => 'Se ha agotado el tiempo de conexión';
  @override
  String get timeoutHint => 'Comprueba la conexión en ambos dispositivos e inténtalo de nuevo.';
  @override
  String get interrupted => 'Transferencia interrumpida';
  @override
  String get interruptedHint =>
      'Comprueba qué archivos han llegado. Cuando se restablezca la conexión, el remitente podrá volver a enviar los que falten.';
  @override
  String get busy => 'La transferencia anterior aún está finalizando';
  @override
  String get busyHint => 'Vuelve a intentarlo en unos instantes.';
  @override
  String get expired => 'La solicitud ha caducado';
  @override
  String get expiredHint => 'Pide al remitente que vuelva a enviar los archivos.';
  @override
  String get checksum => 'No se ha podido verificar el archivo';
  @override
  String get checksumHint => 'Los datos recibidos no coinciden con el archivo original. Repite la transferencia.';
  @override
  String get storage => 'No hay suficiente espacio';
  @override
  String get storageHint => 'Libera espacio o elige otra carpeta y pide al remitente que vuelva a enviar los archivos que faltan.';
  @override
  String get save => 'No se ha podido guardar el archivo';
  @override
  String get saveHint => 'Comprueba la carpeta de destino y los permisos de escritura. Después, pide al remitente que lo intente de nuevo.';
  @override
  String get unreadable => 'No se puede leer el archivo';
  @override
  String get unreadableHint => 'Comprueba que el archivo siga disponible y vuelve a seleccionarlo.';
  @override
  String get send => 'No se ha podido completar el envío';
  @override
  String get sendHint => 'Comprueba los archivos seleccionados y el dispositivo receptor e inténtalo de nuevo.';
  @override
  String get receive => 'No se ha podido completar la recepción';
  @override
  String get receiveHint => 'Comprueba la carpeta de destino y la red. Después, pide al remitente que lo intente de nuevo.';
  @override
  String get notSent => 'Sin enviar';
  @override
  String get notReceived => 'Sin recibir';
  @override
  String get unconfirmed => 'No se ha podido confirmar la entrega';
  @override
  String get unconfirmedHint => 'Comprueba si los archivos han llegado al dispositivo receptor antes de volver a enviarlos.';
  @override
  String get startup => 'No se ha podido iniciar Kaze';
  @override
  String get startupHint => 'Cierra Kaze y vuelve a abrirlo.';
  @override
  String get receiver => 'No se ha podido iniciar la recepción. Comprueba los ajustes de red y el puerto e inténtalo de nuevo.';
  @override
  String get folder => 'No se ha podido abrir la carpeta. Comprueba que siga existiendo.';
  @override
  String get gallery => 'No se han podido abrir las fotos. Abre la galería para ver los elementos guardados.';
  @override
  String get destination => 'No se puede guardar en esta carpeta. Elige otra.';
  @override
  String get copy => 'No se ha podido copiar al portapapeles. Inténtalo de nuevo.';
  @override
  String get openLink => 'No se ha podido abrir el enlace. Comprueba la dirección o cópiala en el navegador.';
  @override
  String get logs => 'No se ha podido cargar el historial de conexiones';
  @override
  String get refreshLogs => 'No se ha podido actualizar el historial. Se muestran los registros anteriores.';
  @override
  String get shareLink => 'Comprueba la red y asegúrate de que la recepción esté activada. Después, inténtalo de nuevo.';
  @override
  String get share => 'No se han podido compartir estos elementos. Vuelve a seleccionar los archivos o el dispositivo.';
  @override
  String get favorite => 'No se han podido actualizar los favoritos. Inténtalo de nuevo.';
  @override
  String get nickname => 'No se ha podido guardar el alias. Inténtalo de nuevo.';
  @override
  String get summary => 'Transferencia incompleta';
}

// Path: general
class _Translations$general$es_ES extends Translations$general$en {
  _Translations$general$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Aceptar';
  @override
  String get accepted => 'Aceptado';
  @override
  String get add => 'Añadir';
  @override
  String get advanced => 'Avanzado';
  @override
  String get cancel => 'Cancelar';
  @override
  String get close => 'Cerrar';
  @override
  String get confirm => 'Confirmar';
  @override
  String get continueStr => 'Continuar';
  @override
  String get copy => 'Copiar';
  @override
  String get copiedToClipboard => 'Copiado al portapapeles';
  @override
  String get decline => 'Rechazar';
  @override
  String get done => 'Hecho';
  @override
  String get delete => 'Eliminar';
  @override
  String get edit => 'Editar';
  @override
  String get error => 'Error';
  @override
  String get example => 'Ejemplo';
  @override
  String get files => 'Archivos';
  @override
  String get finished => 'Finalizado';
  @override
  String get hide => 'Ocultar';
  @override
  String get off => 'Desactivado';
  @override
  String get offline => 'Desconectado';
  @override
  String get on => 'Activado';
  @override
  String get online => 'En línea';
  @override
  String get open => 'Abrir';
  @override
  String get queue => 'Cola';
  @override
  String get quickSave => 'Guardado automático';
  @override
  String get quickSaveFromFavorites => 'Guardado automático de favoritos';
  @override
  String get renamed => 'Renombrado';
  @override
  String get reset => 'Deshacer cambios';
  @override
  String get restart => 'Reiniciar';
  @override
  String get settings => 'Ajustes';
  @override
  String get skipped => 'Omitido';
  @override
  String get start => 'Iniciar';
  @override
  String get stop => 'Detener';
  @override
  String get save => 'Guardar';
  @override
  String get unchanged => 'Sin cambios';
  @override
  String get unknown => 'Desconocido';
  @override
  String get noItemInClipboard => 'El portapapeles está vacío.';
}

// Path: receiveTab
class _Translations$receiveTab$es_ES extends Translations$receiveTab$en {
  _Translations$receiveTab$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recibir';
  @override
  late final _Translations$receiveTab$infoBox$es_ES infoBox = _Translations$receiveTab$infoBox$es_ES._(_root);
  @override
  late final _Translations$receiveTab$quickSave$es_ES quickSave = _Translations$receiveTab$quickSave$es_ES._(_root);
  @override
  String get link => 'Recibir mediante enlace';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$es_ES extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoritos';
  @override
  String get other => 'Otros dispositivos';
  @override
  String get missing => 'No encontrado';
  @override
  String offlineGroup({required Object n}) => 'Favoritos no disponibles (${n})';
  @override
  String reconnectFailed({required Object n}) => 'No se pudo conectar con ${n} dispositivos';
  @override
  String get reconnect => 'Reconectar';
  @override
  String get refresh => 'Volver a buscar los favoritos no disponibles';
  @override
  String get remembered => 'El dispositivo volverá a seleccionarse cuando se reconecte';
  @override
  String get connect => 'Conectar';
  @override
  String get save => 'También a favoritos';
  @override
  String get update => 'Actualizar y seleccionar';
  @override
  String get removeFavorite => 'Quitar de favoritos';
  @override
  String get ipRequired => 'Introduce una dirección IP.';
  @override
  String get sticky => 'Al reconectar, Kaze comprueba que sea el mismo dispositivo aunque cambies la dirección.';
  @override
  String get fullAddress => 'Introducir la IP completa';
  @override
  String get shortAddress => 'Usar solo el último octeto';
  @override
  String get editAddress => 'Editar dirección';
  @override
  String get saveAndSelect => 'Guardar y seleccionar';
  @override
  String get check => 'Revisar dispositivo';
  @override
  String get checkHint => 'Comprueba el nombre y la dirección antes de añadir el dispositivo a favoritos.';
  @override
  String get updateHint => 'Este dispositivo ya está en favoritos. Al actualizar la dirección se conserva el alias.';
}

// Path: sendTab
class _Translations$sendTab$es_ES extends Translations$sendTab$en {
  _Translations$sendTab$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'No hay espacio para añadir estos elementos. Libera espacio en el dispositivo e inténtalo de nuevo.';
  @override
  String get readFailed => 'No se han podido leer los elementos seleccionados. Comprueba que sigan disponibles y vuelve a seleccionarlos.';
  @override
  String get mediaFailed => 'No se ha podido abrir la galería. Inténtalo de nuevo o elige un archivo.';
  @override
  late final _Translations$sendTab$mobile$es_ES mobile = _Translations$sendTab$mobile$es_ES._(_root);
  @override
  String get ready => 'Listo para recibir';
  @override
  String get startingReceiver => 'Iniciando la recepción';
  @override
  String get replaceContent => 'Sustituir selección';
  @override
  String get dropToReplace => 'Suelta los archivos para sustituir la selección';
  @override
  String get noDevices => 'No hay dispositivos cerca';
  @override
  String get chooseDevice => 'Elegir dispositivo';
  @override
  String get connectByIp => 'Conectar por IP';
  @override
  String get preparingShare => 'Preparando el contenido compartido';
  @override
  String get connecting => 'Conectando con el dispositivo';
  @override
  String get scanning => 'Buscando dispositivos cercanos…';
  @override
  String get discoveryHint => 'Conecta ambos dispositivos a la misma red y abre Kaze en los dos.';
  @override
  String sendTo({required Object device}) => 'Enviar a ${device}';
  @override
  String get ipSuffix => 'Último octeto';
  @override
  String get dropHere => 'Suelta aquí archivos o carpetas';
  @override
  String get selectFiles => 'Seleccionar archivos';
  @override
  String get receiveHere => 'Recibir aquí el próximo lote';
  @override
  String get currentBatch => 'Última recepción';
  @override
  String get nextBatch => 'El próximo lote se guardará en';
  @override
  String get restoreFolder => 'Usar la carpeta predeterminada';
  @override
  String get invalidFolder => 'Elige una sola carpeta que ya exista para la próxima transferencia.';
  @override
  String get shareFailed => 'No se han podido abrir algunos archivos compartidos. Vuelve a seleccionarlos en Kaze.';
  @override
  String get pickerFailed => 'No se ha podido abrir el selector del sistema. Prueba a compartir los archivos con Kaze desde el gestor de archivos.';
  @override
  String get unreadableSelection => 'No se han podido leer algunos archivos. Vuelve a seleccionarlos.';
  @override
  String get cameraFailed => 'No se ha podido hacer la foto. Inténtalo de nuevo o elige una en Álbumes.';
  @override
  String get transfers => 'Transferencias';
  @override
  String get chooseContent => 'Elige qué enviar';
  @override
  String get transfer => 'Transferencia';
  @override
  String get attribution => 'Kaze se basa en LocalSend. Cedarflake mantiene Kaze de forma independiente.';
  @override
  String get title => 'Enviar';
  @override
  late final _Translations$sendTab$selection$es_ES selection = _Translations$sendTab$selection$es_ES._(_root);
  @override
  late final _Translations$sendTab$picker$es_ES picker = _Translations$sendTab$picker$es_ES._(_root);
  @override
  String get shareIntentInfo => 'También puedes usar la opción "Compartir" de tu dispositivo para seleccionar archivos más fácilmente.';
  @override
  String get nearbyDevices => 'Dispositivos cercanos';
  @override
  String get thisDevice => 'Este dispositivo';
  @override
  String get scan => 'Buscar dispositivos';
  @override
  String get manualSending => 'Enviar manualmente';
  @override
  String get sendMode => 'Modo de envío';
  @override
  late final _Translations$sendTab$sendModes$es_ES sendModes = _Translations$sendTab$sendModes$es_ES._(_root);
  @override
  String get sendModeHelp => 'Explicación';
  @override
  String get help => 'Comprueba que ambos dispositivos estén en la misma red.';
  @override
  String get placeItems => 'Selecciona elementos para compartir.';
}

// Path: settingsTab
class _Translations$settingsTab$es_ES extends Translations$settingsTab$en {
  _Translations$settingsTab$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ajustes';
  @override
  late final _Translations$settingsTab$general$es_ES general = _Translations$settingsTab$general$es_ES._(_root);
  @override
  late final _Translations$settingsTab$receive$es_ES receive = _Translations$settingsTab$receive$es_ES._(_root);
  @override
  late final _Translations$settingsTab$send$es_ES send = _Translations$settingsTab$send$es_ES._(_root);
  @override
  late final _Translations$settingsTab$network$es_ES network = _Translations$settingsTab$network$es_ES._(_root);
  @override
  late final _Translations$settingsTab$other$es_ES other = _Translations$settingsTab$other$es_ES._(_root);
  @override
  String get advancedSettings => 'Ajustes avanzados';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$es_ES extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Solucionar problemas';
  @override
  String get subTitle => 'Compara estos ajustes en ambos dispositivos.';
  @override
  String get solution => 'Solución:';
  @override
  String get fixButton => 'Permitir conexiones entrantes';
  @override
  late final _Translations$troubleshootPage$firewall$es_ES firewall = _Translations$troubleshootPage$firewall$es_ES._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$es_ES noDiscovery = _Translations$troubleshootPage$noDiscovery$es_ES._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$es_ES noConnection = _Translations$troubleshootPage$noConnection$es_ES._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$es_ES extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfaces de red';
  @override
  String get info =>
      'Kaze usa todas las redes disponibles de forma predeterminada. Elige cuáles quieres excluir y reinicia la recepción para aplicar los cambios.';
  @override
  String get preview => 'Vista previa';
  @override
  String get whitelist => 'Lista blanca';
  @override
  String get blacklist => 'Lista negra';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$es_ES extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Completada en parte';
  @override
  String get timedOut => 'Tiempo agotado';
  @override
  String get declined => 'Rechazada';
  @override
  String get withdrawn => 'Retirada';
  @override
  String get canceled => 'Cancelada';
  @override
  String get failed => 'Fallida';
  @override
  String get clipboardFile => 'Archivo del portapapeles';
  @override
  String get clipboardExpired => 'El archivo del portapapeles ha caducado';
  @override
  String get earlier => 'Registros anteriores';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
    n,
    one: '1 elemento',
    other: '${n} elementos',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
    n,
    one: '1 transferencia',
    other: '${n} transferencias',
  );
  @override
  String get title => 'Historial';
  @override
  String get openFolder => 'Abrir carpeta';
  @override
  String get deleteHistory => 'Borrar historial';
  @override
  String get empty => 'Aún no hay transferencias';
  @override
  String get hint => 'Aquí aparecerán los archivos y mensajes que envíes y recibas.';
  @override
  String get disabledHint => 'Activa «Guardar en el historial» en Ajustes para registrar las nuevas transferencias.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$es_ES entryActions = _Translations$receiveHistoryPage$entryActions$es_ES._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$es_ES extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplicaciones (APK)';
  @override
  String get excludeSystemApps => 'Excluir aplicaciones del sistema';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Excluir aplicaciones que no se pueden abrir';
  @override
  String get filters => 'Filtrar aplicaciones';
  @override
  String get noResults => 'No hay aplicaciones que coincidan';
  @override
  String get loadFailed => 'No se han podido cargar las aplicaciones';
  @override
  String apps({required Object n}) => 'Aplicaciones: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$es_ES extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronizar portapapeles';
  @override
  String get clipboardSyncHint =>
      'Si activas la sincronización en ambos dispositivos, lo que envíes desde «Portapapeles» sustituirá el contenido del portapapeles del otro dispositivo. Kaze conserva los archivos durante 24 horas.';
  @override
  String get clipboardNotSaved => 'No se ha podido guardar este ajuste. La sincronización está desactivada.';
  @override
  String get clipboardRevokePending => 'La sincronización está desactivada por ahora. Vuelve a guardar el ajuste antes de reiniciar Kaze.';
  @override
  String get clipboardUnavailable => 'Se necesita una conexión cifrada y verificada.';
  @override
  String get title => 'Detalles del dispositivo';
  @override
  String get nickname => 'Alias';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Solo se verá en este dispositivo. Déjalo en blanco para usar el nombre del dispositivo.';
  @override
  String get favorite => 'Favorito';
  @override
  String get verify => 'Verificar identidad';
  @override
  String get verifyHint => 'Comprueba que los iconos o las huellas digitales coincidan en ambos dispositivos.';
  @override
  late final _Translations$deviceDetailsPage$info$es_ES info = _Translations$deviceDetailsPage$info$es_ES._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$es_ES channels = _Translations$deviceDetailsPage$channels$es_ES._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$es_ES logs = _Translations$deviceDetailsPage$logs$es_ES._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$es_ES extends Translations$verifyPage$en {
  _Translations$verifyPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verificar';
  @override
  String get icons => 'Iconos';
  @override
  String get text => 'Texto';
  @override
  String get question => '¿Se ve igual en el otro dispositivo?';
}

// Path: receivePage
class _Translations$receivePage$es_ES extends Translations$receivePage$en {
  _Translations$receivePage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'No se ha podido confirmar la recepción. Reinicia la recepción de archivos y pide al remitente que lo intente de nuevo.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
    n,
    one: 'quiere enviarte un archivo',
    other: 'quiere enviarte ${n} archivos',
  );
  @override
  String get subTitleMessage => 'te ha enviado un mensaje:';
  @override
  String get subTitleLink => 'te ha enviado un enlace:';
  @override
  String get canceled => 'El remitente ha cancelado la petición.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$es_ES extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'No se recibirá';
  @override
  String selected({required Object selected, required Object total}) => 'Selección: ${selected} de ${total}';
  @override
  String get title => 'Opciones de recepción';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Carpeta de la aplicación';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Desactivado automáticamente porque hay carpetas.';
}

// Path: sendPage
class _Translations$sendPage$es_ES extends Translations$sendPage$en {
  _Translations$sendPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Calculando la suma de comprobación (${curr} / ${n})';
  @override
  String get waiting => 'Esperando al destinatario';
  @override
  String get rejected => 'El destinatario ha rechazado la solicitud.';
  @override
  String get tooManyAttempts => 'Demasiados intentos de introducir el PIN';
  @override
  String get busy => 'El destinatario está atendiendo otra solicitud.';
}

// Path: progressPage
class _Translations$progressPage$es_ES extends Translations$progressPage$en {
  _Translations$progressPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Archivos recibidos';
  @override
  String get sent => 'Archivos enviados';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
    n,
    one: '1 archivo',
    other: '${n} archivos',
  );
  @override
  String get retry => 'Reintentar';
  @override
  String get titleSending => 'Enviando archivos';
  @override
  String get titleReceiving => 'Recibiendo archivos';
  @override
  String get savedToGallery => 'Guardado en Fotos';
  @override
  late final _Translations$progressPage$total$es_ES total = _Translations$progressPage$total$es_ES._(_root);
  @override
  late final _Translations$progressPage$remainingTime$es_ES remainingTime = _Translations$progressPage$remainingTime$es_ES._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$es_ES extends Translations$webSharePage$en {
  _Translations$webSharePage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compartir mediante enlace';
  @override
  String get loading => 'Preparando el enlace de descarga';
  @override
  String get stopping => 'Dejando de compartir el enlace';
  @override
  String get error => 'No se ha podido preparar el enlace de descarga';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
    n,
    one: 'Abre este enlace en el navegador',
    other: 'Abre uno de estos enlaces en el navegador',
  );
  @override
  String get requests => 'Solicitudes';
  @override
  String get noRequests => 'Aún no hay solicitudes.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Aceptar solicitudes automáticamente';
  @override
  String get requirePin => 'Solicitar PIN';
  @override
  String pinHint({required Object pin}) => 'El PIN es «${pin}»';
  @override
  String get encryptionHint => 'Kaze utiliza un certificado autofirmado. El navegador puede pedirte que lo confirmes.';
  @override
  String pendingRequests({required Object n}) => 'Solicitudes pendientes: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$es_ES extends Translations$webReceivePage$en {
  _Translations$webReceivePage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recibir mediante enlace';
}

// Path: aboutPage
class _Translations$aboutPage$es_ES extends Translations$aboutPage$en {
  _Translations$aboutPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Acerca de Kaze';
  @override
  List<String> get description => [
    'Kaze envía archivos, carpetas y texto entre dispositivos de la misma red local. No necesitas una cuenta ni conexión a Internet.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Colaboradores';
  @override
  String get packagers => 'Empaquetadores';
  @override
  String get translators => 'Traductores';
  @override
  String get licenses => 'Licencias de código abierto';
  @override
  String get diagnostics => 'Diagnóstico';
  @override
  String get project => 'Kaze en GitHub';
  @override
  String get credits => 'Créditos de LocalSend';
}

// Path: donationPage
class _Translations$donationPage$es_ES extends Translations$donationPage$en {
  _Translations$donationPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donar';
  @override
  String get info => 'LocalSend es gratuito, de código abierto y sin anuncios. Si te gusta, puedes apoyar su desarrollo con una donación.';
  @override
  String donate({required Object amount}) => 'Donar ${amount}';
  @override
  String get thanks => '¡Muchas gracias!';
  @override
  String get restore => 'Restablecer compra';
}

// Path: diagnostics
class _Translations$diagnostics$es_ES extends Translations$diagnostics$en {
  _Translations$diagnostics$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Modo de depuración';
  @override
  String get portableMode => 'Modo portátil';
  @override
  String get executable => 'Ruta del ejecutable';
  @override
  String get workingDirectory => 'Directorio de trabajo';
  @override
  String get settingsPath => 'Archivo de ajustes';
  @override
  String get arguments => 'Argumentos de inicio';
  @override
  String get discovery => 'Detección de dispositivos';
  @override
  String get httpLogs => 'Registros HTTP';
  @override
  String get copyLogs => 'Copiar todos los registros';
  @override
  String get clearLogs => 'Borrar registros';
  @override
  String get clearSettings => 'Borrar ajustes';
  @override
  String get clearWarning => 'Se borrarán tus preferencias, favoritos, historial e identidad del dispositivo. Después, reinicia Kaze.';
  @override
  String get resetIdentity => 'Restablecer la identidad del dispositivo';
  @override
  String get resetWarning => 'Kaze creará una identidad nueva para este dispositivo. Los demás dispositivos tendrán que volver a verificarla.';
  @override
  String get fingerprint => 'Huella del certificado (SHA-256)';
  @override
  String get certificate => 'Certificado';
  @override
  String get publicKey => 'Clave pública';
}

// Path: changelogPage
class _Translations$changelogPage$es_ES extends Translations$changelogPage$en {
  _Translations$changelogPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'No se ha podido cargar el registro de cambios.';
  @override
  String get translation => 'Traducción';
  @override
  String get mobile => 'Móvil';
  @override
  String get desktop => 'Escritorio';
  @override
  String get breaking => 'Cambio incompatible';
  @override
  String get other => 'Otros cambios';
  @override
  String get fixes => 'Correcciones';
  @override
  String get performance => 'Rendimiento';
  @override
  String get security => 'Seguridad';
  @override
  String get features => 'Nuevas funciones';
  @override
  String get title => 'Registro de cambios';
  @override
  String get preview => 'Versión preliminar de Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Elige una carpeta en el Explorador de archivos para recibir el próximo lote de archivos.',
      'Comparte desde una aplicación de Android o elige archivos en Kaze y envíalos a varios dispositivos.',
      'Kaze conserva la fecha y hora de modificación originales si el origen y el destino lo permiten.',
    ],
    '0.1.0-beta.1': [
      'Los dispositivos favoritos siguen visibles aunque estén sin conexión. Solo reciben archivos los dispositivos seleccionados que estén conectados.',
      'Al conectar por dirección IP, selecciona la estrella para comprobar el dispositivo y añadirlo a favoritos.',
      'En el móvil o la tableta, toca la flecha junto al destinatario para cambiar de dispositivo sin perder la selección de archivos.',
      'Si Kaze no puede abrir algunos archivos compartidos, te avisa y deja los demás listos para enviar.',
    ],
    '0.1.0-alpha.8': [
      'En el móvil, toca el icono del dispositivo en la parte superior para consultar los datos de la red o activar y desactivar la recepción.',
      'En cada dispositivo, abre los detalles del otro y activa «Sincronizar portapapeles». Envía texto o archivos compatibles desde «Portapapeles» y pega el contenido en el otro dispositivo. Copiar algo no lo envía.',
      'En Windows, consulta o anula la carpeta elegida para el próximo lote desde el menú de recepción. La carpeta predeterminada no cambia.',
      'Abre una transferencia en el historial para ver qué archivos han llegado, aunque se haya cancelado o solo se haya recibido parte del lote.',
      'Si una transferencia falla, Kaze explica qué ha ocurrido y qué puedes hacer.',
      'Descarga Kaze CLI para Windows, macOS o Linux por separado y envía archivos, carpetas y texto desde un terminal.',
    ],
    '0.1.0-alpha.7': [
      'En las tabletas con un solo panel, elige archivos y contenido multimedia encima de la lista de dispositivos. Los dispositivos cercanos aparecen debajo cuando se conectan.',
      'En las vistas de dos paneles, toca la fila de un dispositivo para seleccionarlo. Usa la estrella para gestionar favoritos y el botón de información para ver los detalles.',
      'En una tableta con dos paneles, toca «Enviar» sin seleccionar ningún dispositivo para abrir el panel de destinatarios. Elige uno o varios dispositivos o cierra el panel para conservar el borrador.',
      'Al girar la tableta se mantienen los archivos y destinatarios seleccionados, incluso con los favoritos abiertos.',
    ],
    '0.1.0-alpha.6': [
      'En el ordenador, haz clic en «Enviar» para elegir uno o varios dispositivos. Si ya los has seleccionado, el envío empieza enseguida. Kaze recuerda tu elección para el próximo lote.',
      'Haz clic en la fila de un dispositivo para seleccionarlo. La estrella y el botón de información permiten gestionar favoritos y ver detalles sin cambiar la selección.',
      'Los detalles del dispositivo, el historial y los ajustes usan las mismas transiciones y respetan la preferencia de reducir el movimiento.',
      'Consulta el progreso de cada archivo durante la transferencia. Al cerrar los resultados, se conserva lo que aún no hayas enviado.',
      'Abre una transferencia en el historial para ver sus archivos. Las recepciones antiguas sin número de lote se muestran por separado.',
      'En Android puedes guardar los archivos recibidos en la carpeta Descargas del sistema. Las fotos compartidas desde la galería conservan la fecha de modificación si está disponible.',
      'Desde un enlace compartido, descarga los archivos seleccionados o el lote completo en un ZIP.',
      'Elige el APK de Android específico para tu dispositivo para reducir el tamaño de la actualización.',
    ],
    '0.1.0-alpha.5': [
      'Busca el icono de la ardilla listada en el ordenador y en el móvil.',
      'Prueba la nueva paleta de tonos castaños en modo claro u oscuro. Elige Kaze en Ajustes → Color para sustituir los colores del sistema o los personalizados.',
      'La ardilla listada aparece en los iconos temáticos, los ajustes rápidos y las notificaciones de transferencia de Android.',
      'En macOS, el icono del Dock deja de mostrar el resultado anterior al cerrar una transferencia o iniciar otra.',
    ],
    '0.1.0-alpha.4': [
      'Con el móvil en horizontal, los archivos y los dispositivos cercanos se muestran en paralelo. Puedes desplazarte por los archivos sin perder de vista el botón de envío.',
      'Gira la tableta o cambia el tamaño de la vista dividida sin perder la selección de archivos y dispositivos. Las ventanas anchas muestran dos paneles.',
      'Al compartir fotos desde Android, puedes recorrerlas mientras se cargan las miniaturas en segundo plano.',
      'Al cerrar el panel para compartir, ya no aparece por un instante otro dispositivo ni una pantalla vacía de Kaze.',
      'Al revisar los archivos entrantes, los nombres largos ocupan una sola línea.',
    ],
    '0.1.0-alpha.3': [
      'Sigue el progreso en la pantalla de transferencia y abre la carpeta de destino desde la fila del dispositivo.',
      'Revisa archivos, mensajes y enlaces recibidos sin salir de la pantalla de transferencia. Al terminar, recuperas la selección anterior.',
      'Al compartir desde otra aplicación de Android, la aplicación original sigue visible detrás del panel de Kaze.',
      'Encontrarás Kaze en «Enviar a» del Explorador de archivos de Windows.',
    ],
    '0.1.0-alpha.2': [
      'Al cambiar el tamaño de la ventana del ordenador, maximizarla o restaurarla, los dispositivos cercanos y los archivos seleccionados se mantienen en paralelo.',
      'Activa «Recordar tamaño y posición de la ventana» en Ajustes para que Kaze vuelva a abrirse con el último tamaño que tenía sin maximizar.',
    ],
    '0.1.0-alpha.1': [
      'Envía archivos desde el ordenador o elige una carpeta para recibir el próximo lote.',
      'Comparte desde una aplicación del móvil, revisa la selección y elige uno o varios dispositivos.',
      'Se conserva la fecha y hora de modificación originales si el origen y el destino lo permiten.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$es_ES extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novedades de ${version}';
  @override
  late final _Translations$whatsNewPage$changes$es_ES changes = _Translations$whatsNewPage$changes$es_ES._(_root);
}

// Path: dialogs
class _Translations$dialogs$es_ES extends Translations$dialogs$en {
  _Translations$dialogs$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$es_ES addFile = _Translations$dialogs$addFile$es_ES._(_root);
  @override
  late final _Translations$dialogs$openFile$es_ES openFile = _Translations$dialogs$openFile$es_ES._(_root);
  @override
  late final _Translations$dialogs$addressInput$es_ES addressInput = _Translations$dialogs$addressInput$es_ES._(_root);
  @override
  late final _Translations$dialogs$cancelSession$es_ES cancelSession = _Translations$dialogs$cancelSession$es_ES._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$es_ES cannotOpenFile = _Translations$dialogs$cannotOpenFile$es_ES._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$es_ES encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$es_ES._(
    _root,
  );
  @override
  late final _Translations$dialogs$errorDialog$es_ES errorDialog = _Translations$dialogs$errorDialog$es_ES._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$es_ES favoriteDialog = _Translations$dialogs$favoriteDialog$es_ES._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$es_ES favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$es_ES._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$es_ES favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$es_ES._(_root);
  @override
  late final _Translations$dialogs$fileInfo$es_ES fileInfo = _Translations$dialogs$fileInfo$es_ES._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$es_ES fileNameInput = _Translations$dialogs$fileNameInput$es_ES._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$es_ES historyClearDialog = _Translations$dialogs$historyClearDialog$es_ES._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$es_ES localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$es_ES._(
    _root,
  );
  @override
  late final _Translations$dialogs$messageInput$es_ES messageInput = _Translations$dialogs$messageInput$es_ES._(_root);
  @override
  late final _Translations$dialogs$noFiles$es_ES noFiles = _Translations$dialogs$noFiles$es_ES._(_root);
  @override
  late final _Translations$dialogs$noPermission$es_ES noPermission = _Translations$dialogs$noPermission$es_ES._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$es_ES notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$es_ES._(_root);
  @override
  late final _Translations$dialogs$qr$es_ES qr = _Translations$dialogs$qr$es_ES._(_root);
  @override
  late final _Translations$dialogs$quickActions$es_ES quickActions = _Translations$dialogs$quickActions$es_ES._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$es_ES quickSaveNotice = _Translations$dialogs$quickSaveNotice$es_ES._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$es_ES quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$es_ES._(_root);
  @override
  late final _Translations$dialogs$pin$es_ES pin = _Translations$dialogs$pin$es_ES._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$es_ES sendModeHelp = _Translations$dialogs$sendModeHelp$es_ES._(_root);
  @override
  late final _Translations$dialogs$zoom$es_ES zoom = _Translations$dialogs$zoom$es_ES._(_root);
}

// Path: sanitization
class _Translations$sanitization$es_ES extends Translations$sanitization$en {
  _Translations$sanitization$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'El nombre del archivo no puede estar vacío';
  @override
  String get invalid => 'El nombre del archivo contiene caracteres no válidos';
}

// Path: tray
class _Translations$tray$es_ES extends Translations$tray$en {
  _Translations$tray$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Salir de Kaze';
  @override
  String get closeWindows => 'Salir';
}

// Path: web
class _Translations$web$es_ES extends Translations$web$en {
  _Translations$web$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Introducir PIN';
  @override
  String get invalidPin => 'PIN incorrecto';
  @override
  String get tooManyAttempts => 'Demasiados intentos';
  @override
  String get rejected => 'Rechazado';
  @override
  String get files => 'Archivos';
  @override
  String get fileName => 'Nombre del archivo';
  @override
  String get size => 'Tamaño';
}

// Path: assetPicker
class _Translations$assetPicker$es_ES extends Translations$assetPicker$en {
  _Translations$assetPicker$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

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
  String get loadFailed => 'Error de carga';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Vista previa';
  @override
  String get select => 'Seleccionar';
  @override
  String get emptyList => 'Lista vacía';
  @override
  String get unSupportedAssetType => 'Tipo de archivo no compatible.';
  @override
  String get unableToAccessAll => 'No se puede acceder a todos los archivos del dispositivo';
  @override
  String get viewingLimitedAssetsTip => 'Solo se muestran los archivos y álbumes a los que tiene acceso la aplicación.';
  @override
  String get changeAccessibleLimitedAssets => 'Toca para cambiar los archivos accesibles';
  @override
  String get accessAllTip =>
      'La aplicación solo puede acceder a algunos archivos. Para darle acceso a todas las fotos y vídeos, abre los ajustes del sistema.';
  @override
  String get goToSystemSettings => 'Ir a los ajustes del sistema';
  @override
  String get accessLimitedAssets => 'Continuar con acceso limitado';
  @override
  String get accessiblePathName => 'Archivos accesibles';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Imagen';
  @override
  String get sTypeVideoLabel => 'Vídeo';
  @override
  String get sTypeOtherLabel => 'Otros medios';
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
  String get sUnitAssetCountLabel => 'cantidad';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$es_ES extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Puerto:';
  @override
  String get alias => 'Nombre del dispositivo:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$es_ES extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Preguntar siempre';
  @override
  String get favorites => 'Solo favoritos';
  @override
  String get on => 'Todos los dispositivos';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$es_ES extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Elegir contenido';
  @override
  String get contentHint => 'Archivos, carpetas, fotos o texto';
  @override
  String get receiverOff => 'Recepción desactivada';
  @override
  String get stoppingReceiver => 'Desactivando la recepción';
  @override
  String get receiverInUse => 'Puedes cambiar este ajuste cuando terminen las transferencias y dejes de compartir contenido.';
  @override
  String get receiverChanged => 'El estado de la recepción ha cambiado. Compruébalo e inténtalo de nuevo.';
  @override
  String get receiverStopFailed => 'No se ha podido confirmar que la recepción se haya detenido.';
  @override
  String selected({required Object n}) => 'Selección: ${n}';
  @override
  String get clear => 'Vaciar';
  @override
  String get cleared => 'Se ha borrado la selección';
  @override
  String get undo => 'Deshacer';
  @override
  String get newDevice => 'Añadir dispositivo';
  @override
  String get to => 'Enviar a';
  @override
  String several({required Object n}) => 'Enviar a ${n} dispositivos';
  @override
  String get link => 'Enlace';
  @override
  String get browse => 'Explorar archivos';
  @override
  String get browseHint => 'Elige varios archivos con el selector del sistema';
  @override
  String get folder => 'Elegir carpeta';
  @override
  String get folderHint => 'Incluye los archivos de las subcarpetas';
  @override
  String get emptyFolder => 'Esta carpeta no contiene archivos que se puedan enviar.';
  @override
  String get receive => '¿Recibir archivos?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$es_ES extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Listo para enviar';
  @override
  String get empty => 'Aún no has seleccionado nada';
  @override
  String pasteHint({required Object shortcut}) => 'Pulsa ${shortcut} para pegar archivos, imágenes o texto';
  @override
  String get remove => 'Quitar de la selección';
  @override
  String get clear => 'Borrar selección';
  @override
  String get title => 'Selección';
  @override
  String files({required Object files}) => 'Archivos seleccionados: ${files}';
  @override
  String size({required Object size}) => 'Tamaño: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$es_ES extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Cámara';
  @override
  String get albums => 'Álbumes';
  @override
  String get images => 'Imágenes';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Vídeos';
  @override
  String get otherFiles => 'Otros archivos';
  @override
  String get file => 'Archivo';
  @override
  String get folder => 'Carpeta';
  @override
  String get media => 'Medios';
  @override
  String get text => 'Texto';
  @override
  String get app => 'Aplicación';
  @override
  String get clipboard => 'Portapapeles';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$es_ES extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Un destinatario';
  @override
  String get multiple => 'Varios destinatarios';
  @override
  String get link => 'Compartir mediante enlace';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$es_ES extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'General';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$es_ES brightnessOptions =
      _Translations$settingsTab$general$brightnessOptions$es_ES._(_root);
  @override
  String get color => 'Color';
  @override
  late final _Translations$settingsTab$general$colorOptions$es_ES colorOptions = _Translations$settingsTab$general$colorOptions$es_ES._(_root);
  @override
  String get language => 'Idioma';
  @override
  late final _Translations$settingsTab$general$languageOptions$es_ES languageOptions = _Translations$settingsTab$general$languageOptions$es_ES._(
    _root,
  );
  @override
  String get saveWindowPlacement => 'Guardar la posición de la ventana al salir';
  @override
  String get saveWindowPlacementWindows => 'Recordar tamaño y posición de la ventana';
  @override
  String get alwaysOnTop => 'Siempre en primer plano';
  @override
  String get alwaysOnTopUnavailable => 'No compatible con Wayland';
  @override
  String get minimizeToTray => 'Minimizar en la bandeja del sistema o la barra de menús al cerrar';
  @override
  String get launchAtStartup => 'Iniciar al abrir sesión';
  @override
  String get launchMinimized => 'Iniciar oculto al abrir sesión';
  @override
  String get showInContextMenu => 'Mostrar Kaze en el Explorador de archivos';
  @override
  String get contextMenuHint =>
      'Haz clic con el botón derecho en los archivos y elige Enviar a → Kaze. Para recibir en una carpeta, haz clic con el botón derecho en un espacio vacío de esa carpeta.';
  @override
  String get softwareRendering => 'Renderizado por software';
  @override
  String get softwareRenderingDescription =>
      'Úsalo si la ventana se queda en blanco, presenta errores gráficos o se cierra al iniciar. Se aplica tras reiniciar.';
  @override
  String get animations => 'Animaciones';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$es_ES extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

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
  String get autoFinish => 'Finalizar automáticamente';
  @override
  String get destination => 'Guardar en carpeta';
  @override
  String get downloads => 'Descargas';
  @override
  String get saveToGallery => 'Guardar fotos y vídeos en la galería';
  @override
  String get saveToHistory => 'Guardar en el historial';
  @override
  String get verifyChecksums => 'Verificar sumas de comprobación al recibir archivos';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$es_ES extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Enviar';
  @override
  String get shareViaLinkAutoAccept => 'Aceptar solicitudes automáticamente al compartir mediante enlace';
  @override
  String get createChecksums => 'Crear sumas de comprobación al enviar archivos';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$es_ES extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Red';
  @override
  String get needRestart => 'Reinicia la recepción para aplicar los cambios';
  @override
  String get server => 'Recepción de archivos';
  @override
  String get alias => 'Nombre del dispositivo';
  @override
  String get deviceType => 'Tipo de dispositivo';
  @override
  late final _Translations$settingsTab$network$deviceTypes$es_ES deviceTypes = _Translations$settingsTab$network$deviceTypes$es_ES._(_root);
  @override
  String get deviceModel => 'Modelo de dispositivo';
  @override
  String get port => 'Puerto';
  @override
  String get network => 'Red';
  @override
  late final _Translations$settingsTab$network$networkOptions$es_ES networkOptions = _Translations$settingsTab$network$networkOptions$es_ES._(_root);
  @override
  String get discoveryTimeout => 'Tiempo de búsqueda (ms)';
  @override
  String get invalidTimeout => 'Introduce un número entero de milisegundos mayor que cero.';
  @override
  String get useSystemName => 'Usar el nombre del sistema';
  @override
  String get generateRandomAlias => 'Generar nombre de dispositivo';
  @override
  String portWarning({required Object defaultPort}) =>
      'Si cambias el puerto, es posible que otros dispositivos no te detecten. Puerto predeterminado: ${defaultPort}.';
  @override
  String get encryption => 'Cifrado';
  @override
  String get multicastGroup => 'Dirección de multidifusión';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Si cambias la dirección de multidifusión, es posible que otros dispositivos no te detecten. Dirección predeterminada: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$es_ES extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Otros';
  @override
  String get support => 'Apoya a LocalSend';
  @override
  String get donate => 'Donar';
  @override
  String get privacyPolicy => 'Política de privacidad';
  @override
  String get termsOfUse => 'Condiciones de uso';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$es_ES extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'No se ha podido completar la acción. Comprueba tus permisos o revisa manualmente la configuración del cortafuegos.';
  @override
  String confirm({required Object port}) =>
      'Estas reglas permiten conexiones entrantes TCP y UDP en el puerto ${port} en todos los perfiles de red. Windows pedirá permisos de administrador.';
  @override
  String get preview => 'Revisar comandos del cortafuegos';
  @override
  String get symptom => 'Puedo enviar, pero no recibir';
  @override
  String solution({required Object port}) => 'Comprueba que el cortafuegos permita a Kaze recibir conexiones TCP y UDP en el puerto ${port}.';
  @override
  String get openFirewall => 'Abrir la configuración del cortafuegos';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$es_ES extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'No encuentro un dispositivo';
  @override
  String get solution =>
      'Conecta ambos dispositivos a la misma red local. Compara el puerto, la dirección de multidifusión y el cifrado. También puedes conectarte por IP desde la lista de dispositivos.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$es_ES extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ningún dispositivo puede conectarse';
  @override
  String get solution =>
      'Comprueba que la recepción esté activada en ambos dispositivos. Algunas redes de invitados los aíslan. Prueba con una red que les permita comunicarse.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$es_ES extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Abrir archivo';
  @override
  String get showInFolder => 'Mostrar en carpeta';
  @override
  String get info => 'Información';
  @override
  String get deleteFromHistory => 'Borrar del historial';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$es_ES extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nombre';
  @override
  String get version => 'Versión';
  @override
  String protocol({required Object version}) => 'Protocolo v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$es_ES extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detalles de la conexión';
  @override
  String get copy => 'Copiar dirección y puerto';
  @override
  String get encrypted => 'Conexión cifrada';
  @override
  String get unencrypted => 'Conexión sin cifrar';
  @override
  String get mixed => 'Algunas direcciones usan conexiones sin cifrar';
  @override
  String get unavailable => 'No hay ninguna dirección local disponible';
  @override
  String get you => 'Tú';
  @override
  String get outgoing => 'Desde este dispositivo';
  @override
  String get incoming => 'Desde el otro dispositivo';
  @override
  String get unreachable => 'No se ha podido conectar con ninguna dirección';
  @override
  String get works => 'Funciona';
  @override
  String get notTested => 'Sin probar';
  @override
  String get failed => 'Fallido';
  @override
  String get notSeen => 'Sin detectar';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$es_ES extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Historial de conexiones';
  @override
  String get empty => 'Aún no se ha registrado ninguna conexión.';
  @override
  String get refresh => 'Actualizar historial';
  @override
  String get copy => 'Copiar historial de conexiones';
  @override
  String outbound({required Object protocol, required Object host}) => 'Conexión saliente por ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Error al conectar por ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Conexión entrante por ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Anuncio recibido (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$es_ES extends Translations$progressPage$total$en {
  _Translations$progressPage$total$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$es_ES title = _Translations$progressPage$total$title$es_ES._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Archivos: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Tamaño: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Velocidad: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$es_ES extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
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
class _Translations$whatsNewPage$changes$es_ES extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$es_ES v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$es_ES._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$es_ES extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Añadir a la selección';
  @override
  String get content => '¿Qué quieres añadir?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$es_ES extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Abrir archivo';
  @override
  String get content => '¿Quieres abrir el archivo recibido?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$es_ES extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Conectar a un dispositivo';
  @override
  String get hashtag => 'Etiqueta';
  @override
  String get ip => 'Dirección IP';
  @override
  String get recentlyUsed => 'Usados recientemente: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$es_ES extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => '¿Detener la transferencia?';
  @override
  String get content => 'Tendrás que volver a enviar los archivos cuya transferencia no haya terminado.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$es_ES extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No se puede abrir el archivo';
  @override
  String content({required Object file}) => 'Comprueba si se ha movido, renombrado o eliminado «${file}».';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$es_ES extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cifrado desactivado';
  @override
  String get content => 'Con el cifrado desactivado, las transferencias usan HTTP sin cifrar.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$es_ES extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$es_ES extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoritos';
  @override
  String get noFavorites => 'Aún no hay dispositivos favoritos.';
  @override
  String get addFavorite => 'Añadir';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$es_ES extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Quitar de favoritos';
  @override
  String content({required Object name}) => '¿Quieres quitar «${name}» de favoritos?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$es_ES extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Este dispositivo ya está en favoritos. Guarda los cambios para actualizar sus datos.';
  @override
  String get titleAdd => 'Añadir a favoritos';
  @override
  String get titleEdit => 'Editar favorito';
  @override
  String get name => 'Nombre del dispositivo';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'Dirección IP';
  @override
  String get port => 'Puerto';
  @override
  String get invalidPort => 'Introduce un número entero entre 1 y 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$es_ES extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Información del archivo';
  @override
  String get fileName => 'Nombre del archivo:';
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
class _Translations$dialogs$fileNameInput$es_ES extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renombrar archivo';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$es_ES extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Borrar historial';
  @override
  String get content => '¿Realmente quieres borrar todo el historial?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$es_ES extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'No se han podido abrir los ajustes. Comprueba los permisos de Kaze manualmente.';
  @override
  String get title => 'Permitir el acceso a la red local';
  @override
  String get description =>
      'Para encontrar dispositivos cercanos y transferir archivos, permite que Kaze acceda a la red local en los ajustes del sistema.';
  @override
  String get gotoSettings => 'Abrir ajustes';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$es_ES extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Escribir mensaje';
  @override
  String get multiline => 'Varias líneas';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$es_ES extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ningún archivo seleccionado';
  @override
  String get content => 'Selecciona al menos un archivo.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$es_ES extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sin permiso';
  @override
  String get content => 'Acceso denegado. Comprueba los permisos de Kaze en Ajustes.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$es_ES extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No disponible';
  @override
  String get content => 'Esta característica solo está disponible en:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$es_ES extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Código QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$es_ES extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renombrar en lote';
  @override
  String get counter => 'Numeración';
  @override
  String get prefix => 'Prefijo del nombre';
  @override
  String get padZero => 'Añadir ceros a la izquierda';
  @override
  String get sortBeforeCount => 'Ordenar antes por nombre';
  @override
  String get random => 'Aleatorio';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$es_ES extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Cualquier persona de esta red podrá enviarte archivos sin pedirte permiso.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$es_ES extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze aceptará automáticamente los archivos de los dispositivos que tengas en favoritos.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$es_ES extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Quien abra el enlace de descarga necesitará este PIN.';
  @override
  String get receiveHint => 'Quien quiera enviar archivos a este dispositivo necesitará este PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN incorrecto. Inténtalo de nuevo.';
  @override
  String get setTitle => 'Establecer PIN';
  @override
  String get title => 'Introducir PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$es_ES extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modos de envío';
  @override
  String get single => 'Envía el contenido a un dispositivo y borra la selección cuando termine la transferencia.';
  @override
  String get multiple => 'Conserva la selección para enviarla a más dispositivos.';
  @override
  String get link => 'Comparte un enlace para que otra persona de la misma red pueda descargar los archivos seleccionados desde el navegador.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$es_ES extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ampliar enlace';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$es_ES extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Oscuro';
  @override
  String get light => 'Claro';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$es_ES extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalizado';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$es_ES extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Buscar idiomas';
  @override
  String get noResults => 'No hay idiomas que coincidan';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$es_ES extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Móvil';
  @override
  String get desktop => 'Ordenador';
  @override
  String get web => 'Navegador';
  @override
  String get headless => 'Línea de comandos';
  @override
  String get server => 'Servidor';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$es_ES extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Todas';
  @override
  String get filtered => 'Filtradas';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$es_ES extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progreso total (${time})';
  @override
  String get finishedError => 'Finalizado con errores';
  @override
  String get canceledSender => 'Cancelado por el remitente';
  @override
  String get canceledReceiver => 'Cancelado por el destinatario';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$es_ES extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$es_ES._(TranslationsEsEs root) : this._root = root, super.internal(root);

  final TranslationsEsEs _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'El cifrado ya no ralentiza las transferencias. Si lo habías desactivado, se ha vuelto a activar en este dispositivo.',
    'Las solicitudes de tus favoritos se aceptan automáticamente. Esta opción está activada de forma predeterminada y puedes desactivarla en Ajustes.',
    'En Android, las transferencias continúan aunque la aplicación esté en segundo plano o la pantalla esté apagada. En iOS, la aplicación debe seguir en primer plano.',
  ];
}
