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
class TranslationsPtPt extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsPtPt({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ptPt,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <pt-PT>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsPtPt _root = this; // ignore: unused_field

  @override
  TranslationsPtPt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPtPt(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final Translations$safety$pt_PT safety = Translations$safety$pt_PT.internal(_root);
  @override
  late final Translations$failures$pt_PT failures = Translations$failures$pt_PT.internal(_root);
  @override
  late final Translations$general$pt_PT general = Translations$general$pt_PT.internal(_root);
  @override
  late final Translations$receiveTab$pt_PT receiveTab = Translations$receiveTab$pt_PT.internal(_root);
  @override
  late final Translations$favoriteDevices$pt_PT favoriteDevices = Translations$favoriteDevices$pt_PT.internal(_root);
  @override
  late final Translations$sendTab$pt_PT sendTab = Translations$sendTab$pt_PT.internal(_root);
  @override
  late final Translations$settingsTab$pt_PT settingsTab = Translations$settingsTab$pt_PT.internal(_root);
  @override
  late final Translations$troubleshootPage$pt_PT troubleshootPage = Translations$troubleshootPage$pt_PT.internal(_root);
  @override
  late final Translations$networkInterfacesPage$pt_PT networkInterfacesPage = Translations$networkInterfacesPage$pt_PT.internal(_root);
  @override
  late final Translations$receiveHistoryPage$pt_PT receiveHistoryPage = Translations$receiveHistoryPage$pt_PT.internal(_root);
  @override
  late final Translations$apkPickerPage$pt_PT apkPickerPage = Translations$apkPickerPage$pt_PT.internal(_root);
  @override
  late final Translations$deviceDetailsPage$pt_PT deviceDetailsPage = Translations$deviceDetailsPage$pt_PT.internal(_root);
  @override
  late final Translations$verifyPage$pt_PT verifyPage = Translations$verifyPage$pt_PT.internal(_root);
  @override
  late final Translations$receivePage$pt_PT receivePage = Translations$receivePage$pt_PT.internal(_root);
  @override
  late final Translations$receiveOptionsPage$pt_PT receiveOptionsPage = Translations$receiveOptionsPage$pt_PT.internal(_root);
  @override
  late final Translations$sendPage$pt_PT sendPage = Translations$sendPage$pt_PT.internal(_root);
  @override
  late final Translations$progressPage$pt_PT progressPage = Translations$progressPage$pt_PT.internal(_root);
  @override
  late final Translations$webSharePage$pt_PT webSharePage = Translations$webSharePage$pt_PT.internal(_root);
  @override
  late final Translations$webReceivePage$pt_PT webReceivePage = Translations$webReceivePage$pt_PT.internal(_root);
  @override
  late final Translations$aboutPage$pt_PT aboutPage = Translations$aboutPage$pt_PT.internal(_root);
  @override
  late final Translations$donationPage$pt_PT donationPage = Translations$donationPage$pt_PT.internal(_root);
  @override
  late final Translations$diagnostics$pt_PT diagnostics = Translations$diagnostics$pt_PT.internal(_root);
  @override
  late final Translations$changelogPage$pt_PT changelogPage = Translations$changelogPage$pt_PT.internal(_root);
  @override
  late final Translations$whatsNewPage$pt_PT whatsNewPage = Translations$whatsNewPage$pt_PT.internal(_root);
  @override
  late final Translations$aliasGenerator$pt_PT aliasGenerator = Translations$aliasGenerator$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$pt_PT dialogs = Translations$dialogs$pt_PT.internal(_root);
  @override
  late final Translations$sanitization$pt_PT sanitization = Translations$sanitization$pt_PT.internal(_root);
  @override
  late final Translations$tray$pt_PT tray = Translations$tray$pt_PT.internal(_root);
  @override
  late final Translations$web$pt_PT web = Translations$web$pt_PT.internal(_root);
  @override
  late final Translations$assetPicker$pt_PT assetPicker = Translations$assetPicker$pt_PT.internal(_root);
}

// Path: safety
class Translations$safety$pt_PT extends Translations$safety$en {
  Translations$safety$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispositivo não verificado';
  @override
  String get review => 'Verifique a origem antes de aceitar';
  @override
  String get manual => 'Abra no gestor de ficheiros';
  @override
  String get manualHint => 'O Kaze guardou o ficheiro, mas não o vai abrir. Confirme o nome e a origem antes de o abrir.';
}

// Path: failures
class Translations$failures$pt_PT extends Translations$failures$en {
  Translations$failures$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Não foi possível atualizar o histórico. Tente novamente.';
  @override
  String get deviceName => 'Não foi possível obter o nome do dispositivo. Introduza um nome ou gere um novo.';
  @override
  String get setting => 'Não foi possível guardar esta definição. Tente novamente.';
  @override
  String get pinLimit => 'Antes de voltar a enviar, peça ao destinatário que confirme o PIN e reinicie a receção.';
  @override
  String get clipboardRead => 'Não foi possível ler a área de transferência. Volte a copiar o item e tente novamente.';
  @override
  String get clipboardWrite => 'Não foi possível atualizar a área de transferência';
  @override
  String get clipboardWriteHint => 'O Kaze recebeu o conteúdo. Pode copiá-lo a partir da transferência.';
  @override
  String get clipboardRevoked =>
      'A sincronização da área de transferência está desativada para este dispositivo. Inicie uma nova transferência para enviar o conteúdo da forma habitual.';
  @override
  String get clipboardMissing => 'Um dos ficheiros copiados já não está disponível. Volte a copiá-lo.';
  @override
  String get unreachable => 'Não foi possível estabelecer ligação ao dispositivo de destino';
  @override
  String get unreachableHint => 'Ligue os dois dispositivos à mesma rede. Abra o Kaze no outro dispositivo e ative a receção.';
  @override
  String get address => 'Não foi possível estabelecer ligação a este dispositivo';
  @override
  String get addressHint => 'Verifique o endereço e a porta e confirme que o outro dispositivo está pronto a receber.';
  @override
  String get localAddress => 'Este endereço pertence ao seu dispositivo';
  @override
  String get localAddressHint => 'Introduza o endereço do dispositivo ao qual se pretende ligar.';
  @override
  String get identity => 'Não foi possível verificar o dispositivo';
  @override
  String get identityHint => 'Confirme os dados do dispositivo com a outra pessoa e volte a selecioná-lo.';
  @override
  String get timeout => 'A ligação excedeu o tempo limite';
  @override
  String get timeoutHint => 'Verifique a ligação dos dois dispositivos e tente novamente.';
  @override
  String get interrupted => 'Transferência interrompida';
  @override
  String get interruptedHint =>
      'Verifique que ficheiros chegaram. Quando a ligação for restabelecida, o remetente poderá voltar a enviar os ficheiros em falta.';
  @override
  String get busy => 'A transferência anterior ainda está a terminar';
  @override
  String get busyHint => 'Tente novamente dentro de instantes.';
  @override
  String get expired => 'O pedido expirou';
  @override
  String get expiredHint => 'Peça ao remetente que volte a enviar os ficheiros.';
  @override
  String get checksum => 'Falhou a verificação do ficheiro';
  @override
  String get checksumHint => 'Os dados recebidos não correspondem ao ficheiro original. Repita a transferência.';
  @override
  String get storage => 'Espaço insuficiente';
  @override
  String get storageHint => 'Liberte espaço ou escolha outra pasta e peça ao remetente que volte a enviar os ficheiros em falta.';
  @override
  String get save => 'Não foi possível guardar o ficheiro';
  @override
  String get saveHint => 'Verifique a pasta de destino e as permissões de escrita. Depois, peça ao remetente que tente novamente.';
  @override
  String get unreadable => 'Não é possível ler o ficheiro';
  @override
  String get unreadableHint => 'Confirme que o ficheiro continua disponível e volte a selecioná-lo.';
  @override
  String get send => 'Não foi possível concluir o envio';
  @override
  String get sendHint => 'Verifique os ficheiros selecionados e o dispositivo de destino e tente novamente.';
  @override
  String get receive => 'Não foi possível concluir a receção';
  @override
  String get receiveHint => 'Verifique a pasta de destino e a rede. Depois, peça ao remetente que tente novamente.';
  @override
  String get notSent => 'Não enviado';
  @override
  String get notReceived => 'Não recebido';
  @override
  String get unconfirmed => 'Não foi possível confirmar a entrega';
  @override
  String get unconfirmedHint => 'Confirme se os ficheiros chegaram ao dispositivo de destino antes de os voltar a enviar.';
  @override
  String get startup => 'Não foi possível iniciar o Kaze';
  @override
  String get startupHint => 'Feche o Kaze e volte a abri-lo.';
  @override
  String get receiver => 'Não foi possível iniciar a receção. Verifique as definições de rede e a porta e tente novamente.';
  @override
  String get folder => 'Não foi possível abrir a pasta. Verifique se ainda existe.';
  @override
  String get gallery => 'Não foi possível abrir as fotografias. Abra a galeria para ver os itens guardados.';
  @override
  String get destination => 'Não é possível guardar nesta pasta. Escolha outra.';
  @override
  String get copy => 'Não foi possível copiar para a área de transferência. Tente novamente.';
  @override
  String get openLink => 'Não foi possível abrir a ligação. Verifique o endereço ou copie-o para o navegador.';
  @override
  String get logs => 'Não foi possível carregar o histórico de ligações';
  @override
  String get refreshLogs => 'Não foi possível atualizar o histórico. São apresentados os registos anteriores.';
  @override
  String get shareLink => 'Verifique a rede e confirme que a receção está ativa. Depois, tente novamente.';
  @override
  String get share => 'Não foi possível partilhar estes itens. Volte a selecionar os ficheiros ou o dispositivo.';
  @override
  String get favorite => 'Não foi possível atualizar os favoritos. Tente novamente.';
  @override
  String get nickname => 'Não foi possível guardar o nome local. Tente novamente.';
  @override
  String get summary => 'Transferência incompleta';
}

// Path: general
class Translations$general$pt_PT extends Translations$general$en {
  Translations$general$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Aceitar';
  @override
  String get accepted => 'Aceite';
  @override
  String get add => 'Adicionar';
  @override
  String get advanced => 'Avançado';
  @override
  String get cancel => 'Cancelar';
  @override
  String get close => 'Fechar';
  @override
  String get confirm => 'Confirmar';
  @override
  String get continueStr => 'Continuar';
  @override
  String get copy => 'Copiar';
  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';
  @override
  String get decline => 'Rejeitar';
  @override
  String get done => 'Concluído';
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
  String get finished => 'Terminado';
  @override
  String get hide => 'Ocultar';
  @override
  String get off => 'Desativado';
  @override
  String get offline => 'Desligado';
  @override
  String get on => 'Ativado';
  @override
  String get online => 'Ligado';
  @override
  String get open => 'Abrir';
  @override
  String get queue => 'Fila';
  @override
  String get quickSave => 'Guardar automaticamente';
  @override
  String get quickSaveFromFavorites => 'Guardar automaticamente dos favoritos';
  @override
  String get renamed => 'Nome alterado';
  @override
  String get reset => 'Anular alterações';
  @override
  String get restart => 'Reiniciar';
  @override
  String get settings => 'Definições';
  @override
  String get skipped => 'Ignorado';
  @override
  String get start => 'Iniciar';
  @override
  String get stop => 'Parar';
  @override
  String get save => 'Guardar';
  @override
  String get unchanged => 'Inalterado';
  @override
  String get unknown => 'Desconhecido';
  @override
  String get noItemInClipboard => 'A área de transferência está vazia.';
}

// Path: receiveTab
class Translations$receiveTab$pt_PT extends Translations$receiveTab$en {
  Translations$receiveTab$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receber';
  @override
  late final Translations$receiveTab$infoBox$pt_PT infoBox = Translations$receiveTab$infoBox$pt_PT.internal(_root);
  @override
  late final Translations$receiveTab$quickSave$pt_PT quickSave = Translations$receiveTab$quickSave$pt_PT.internal(_root);
  @override
  String get link => 'Receber por ligação';
}

// Path: favoriteDevices
class Translations$favoriteDevices$pt_PT extends Translations$favoriteDevices$en {
  Translations$favoriteDevices$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoritos';
  @override
  String get other => 'Outros dispositivos';
  @override
  String get missing => 'Não encontrado';
  @override
  String offlineGroup({required Object n}) => 'Favoritos indisponíveis (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Não foi possível ligar a ${n} dispositivos';
  @override
  String get reconnect => 'Voltar a ligar';
  @override
  String get refresh => 'Procurar de novo os favoritos indisponíveis';
  @override
  String get remembered => 'O dispositivo volta a ser selecionado assim que a ligação for restabelecida';
  @override
  String get connect => 'Ligar';
  @override
  String get save => 'Também nos favoritos';
  @override
  String get update => 'Atualizar e selecionar';
  @override
  String get removeFavorite => 'Remover dos favoritos';
  @override
  String get ipRequired => 'Introduza um endereço IP.';
  @override
  String get sticky => 'Ao restabelecer a ligação, o Kaze confirma a identidade do dispositivo, mesmo que altere o endereço.';
  @override
  String get fullAddress => 'Introduzir o endereço IP completo';
  @override
  String get shortAddress => 'Usar apenas o último octeto';
  @override
  String get editAddress => 'Editar endereço';
  @override
  String get saveAndSelect => 'Guardar e selecionar';
  @override
  String get check => 'Verificar dispositivo';
  @override
  String get checkHint => 'Confirme o nome e o endereço do dispositivo antes de o adicionar aos favoritos.';
  @override
  String get updateHint => 'Este dispositivo já está nos favoritos. Ao atualizar o endereço, o nome local mantém-se.';
}

// Path: sendTab
class Translations$sendTab$pt_PT extends Translations$sendTab$en {
  Translations$sendTab$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Não há espaço para adicionar estes itens. Liberte espaço no dispositivo e tente novamente.';
  @override
  String get readFailed => 'Não foi possível ler os itens selecionados. Verifique se continuam disponíveis e volte a selecioná-los.';
  @override
  String get mediaFailed => 'Não foi possível abrir a fototeca. Tente novamente ou escolha um ficheiro.';
  @override
  late final Translations$sendTab$mobile$pt_PT mobile = Translations$sendTab$mobile$pt_PT.internal(_root);
  @override
  String get ready => 'Pronto a receber';
  @override
  String get startingReceiver => 'A iniciar a receção';
  @override
  String get replaceContent => 'Substituir seleção';
  @override
  String get dropToReplace => 'Largue para substituir a seleção atual';
  @override
  String get noDevices => 'Não há dispositivos próximos';
  @override
  String get chooseDevice => 'Escolher dispositivo';
  @override
  String get connectByIp => 'Ligar por IP';
  @override
  String get preparingShare => 'A preparar o conteúdo partilhado';
  @override
  String get connecting => 'A estabelecer ligação ao dispositivo';
  @override
  String get scanning => 'A procurar dispositivos próximos…';
  @override
  String get discoveryHint => 'Ligue os dois dispositivos à mesma rede e abra o Kaze em ambos.';
  @override
  String sendTo({required Object device}) => 'Enviar para ${device}';
  @override
  String get ipSuffix => 'Último octeto';
  @override
  String get dropHere => 'Largue aqui ficheiros ou pastas';
  @override
  String get selectFiles => 'Selecionar ficheiros';
  @override
  String get receiveHere => 'Receber aqui o próximo lote';
  @override
  String get currentBatch => 'Última receção';
  @override
  String get nextBatch => 'O próximo lote será guardado em';
  @override
  String get restoreFolder => 'Usar a pasta predefinida';
  @override
  String get invalidFolder => 'Selecione uma única pasta existente para a próxima transferência.';
  @override
  String get shareFailed => 'Não foi possível abrir alguns dos ficheiros partilhados. Volte a selecioná-los no Kaze.';
  @override
  String get pickerFailed =>
      'Não foi possível abrir o seletor do sistema. Experimente partilhar os ficheiros com o Kaze a partir do gestor de ficheiros.';
  @override
  String get unreadableSelection => 'Não foi possível ler alguns dos ficheiros selecionados. Volte a selecioná-los.';
  @override
  String get cameraFailed => 'Não foi possível tirar a fotografia. Tente novamente ou escolha uma em Álbuns.';
  @override
  String get transfers => 'Transferências';
  @override
  String get chooseContent => 'Escolha o que enviar';
  @override
  String get transfer => 'Transferência';
  @override
  String get attribution => 'O Kaze baseia-se no LocalSend e é mantido de forma independente pela Cedarflake.';
  @override
  String get title => 'Enviar';
  @override
  late final Translations$sendTab$selection$pt_PT selection = Translations$sendTab$selection$pt_PT.internal(_root);
  @override
  late final Translations$sendTab$picker$pt_PT picker = Translations$sendTab$picker$pt_PT.internal(_root);
  @override
  String get shareIntentInfo => 'Também pode usar a opção «Partilhar» do telemóvel para selecionar ficheiros mais facilmente.';
  @override
  String get nearbyDevices => 'Dispositivos próximos';
  @override
  String get thisDevice => 'Este dispositivo';
  @override
  String get scan => 'Procurar dispositivos';
  @override
  String get manualSending => 'Envio manual';
  @override
  String get sendMode => 'Modo de envio';
  @override
  late final Translations$sendTab$sendModes$pt_PT sendModes = Translations$sendTab$sendModes$pt_PT.internal(_root);
  @override
  String get sendModeHelp => 'Explicação';
  @override
  String get help => 'Verifique se os dois dispositivos estão ligados à mesma rede.';
  @override
  String get placeItems => 'Adicione os itens a partilhar.';
}

// Path: settingsTab
class Translations$settingsTab$pt_PT extends Translations$settingsTab$en {
  Translations$settingsTab$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Definições';
  @override
  late final Translations$settingsTab$general$pt_PT general = Translations$settingsTab$general$pt_PT.internal(_root);
  @override
  late final Translations$settingsTab$receive$pt_PT receive = Translations$settingsTab$receive$pt_PT.internal(_root);
  @override
  late final Translations$settingsTab$send$pt_PT send = Translations$settingsTab$send$pt_PT.internal(_root);
  @override
  late final Translations$settingsTab$network$pt_PT network = Translations$settingsTab$network$pt_PT.internal(_root);
  @override
  late final Translations$settingsTab$other$pt_PT other = Translations$settingsTab$other$pt_PT.internal(_root);
  @override
  String get advancedSettings => 'Definições avançadas';
}

// Path: troubleshootPage
class Translations$troubleshootPage$pt_PT extends Translations$troubleshootPage$en {
  Translations$troubleshootPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Diagnosticar problemas';
  @override
  String get subTitle => 'Compare estas definições nos dois dispositivos.';
  @override
  String get solution => 'Solução:';
  @override
  String get fixButton => 'Permitir ligações de entrada';
  @override
  late final Translations$troubleshootPage$firewall$pt_PT firewall = Translations$troubleshootPage$firewall$pt_PT.internal(_root);
  @override
  late final Translations$troubleshootPage$noDiscovery$pt_PT noDiscovery = Translations$troubleshootPage$noDiscovery$pt_PT.internal(_root);
  @override
  late final Translations$troubleshootPage$noConnection$pt_PT noConnection = Translations$troubleshootPage$noConnection$pt_PT.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$pt_PT extends Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfaces de rede';
  @override
  String get info =>
      'Por predefinição, o Kaze usa todas as redes disponíveis. Escolha as que pretende excluir e reinicie a receção para aplicar as alterações.';
  @override
  String get preview => 'Pré-visualização';
  @override
  String get whitelist => 'Redes permitidas';
  @override
  String get blacklist => 'Redes bloqueadas';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$pt_PT extends Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Parcialmente concluída';
  @override
  String get timedOut => 'Tempo esgotado';
  @override
  String get declined => 'Recusada';
  @override
  String get withdrawn => 'Retirada';
  @override
  String get canceled => 'Cancelada';
  @override
  String get failed => 'Falhou';
  @override
  String get clipboardFile => 'Ficheiro da área de transferência';
  @override
  String get clipboardExpired => 'O ficheiro da área de transferência expirou';
  @override
  String get earlier => 'Registos anteriores';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: '${n} item',
    other: '${n} itens',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: '${n} transferência',
    other: '${n} transferências',
  );
  @override
  String get title => 'Histórico';
  @override
  String get openFolder => 'Abrir pasta';
  @override
  String get deleteHistory => 'Eliminar histórico';
  @override
  String get empty => 'Ainda não há transferências';
  @override
  String get hint => 'Os ficheiros e as mensagens que enviar e receber serão apresentados aqui.';
  @override
  String get disabledHint => 'Ative «Guardar no histórico» nas Definições para registar as próximas transferências.';
  @override
  late final Translations$receiveHistoryPage$entryActions$pt_PT entryActions = Translations$receiveHistoryPage$entryActions$pt_PT.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$pt_PT extends Translations$apkPickerPage$en {
  Translations$apkPickerPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplicações (APK)';
  @override
  String get excludeSystemApps => 'Ocultar aplicações do sistema';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Ocultar aplicações que não podem ser abertas';
  @override
  String get filters => 'Filtrar aplicações';
  @override
  String get noResults => 'Não foram encontradas aplicações';
  @override
  String get loadFailed => 'Não foi possível carregar as aplicações';
  @override
  String apps({required Object n}) => 'Aplicações: ${n}';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$pt_PT extends Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronizar área de transferência';
  @override
  String get clipboardSyncHint =>
      'Com a sincronização ativa em ambos os dispositivos, o envio a partir da «Área de transferência» substitui o conteúdo da área de transferência do outro dispositivo. O Kaze guarda os ficheiros durante 24 horas.';
  @override
  String get clipboardNotSaved => 'Não foi possível guardar a definição. A sincronização está desativada.';
  @override
  String get clipboardRevokePending => 'A sincronização está desativada por agora. Tente guardar novamente antes de reiniciar o Kaze.';
  @override
  String get clipboardUnavailable => 'É necessária uma ligação encriptada e verificada.';
  @override
  String get title => 'Detalhes do dispositivo';
  @override
  String get nickname => 'Nome local';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Só é visível neste dispositivo. Deixe em branco para usar o nome do dispositivo.';
  @override
  String get favorite => 'Favorito';
  @override
  String get verify => 'Verificar identidade';
  @override
  String get verifyHint => 'Confirme se os ícones ou as impressões digitais são iguais nos dois dispositivos.';
  @override
  late final Translations$deviceDetailsPage$info$pt_PT info = Translations$deviceDetailsPage$info$pt_PT.internal(_root);
  @override
  late final Translations$deviceDetailsPage$channels$pt_PT channels = Translations$deviceDetailsPage$channels$pt_PT.internal(_root);
  @override
  late final Translations$deviceDetailsPage$logs$pt_PT logs = Translations$deviceDetailsPage$logs$pt_PT.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$pt_PT extends Translations$verifyPage$en {
  Translations$verifyPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verificar';
  @override
  String get icons => 'Ícones';
  @override
  String get text => 'Texto';
  @override
  String get question => 'Está igual no outro dispositivo?';
}

// Path: receivePage
class Translations$receivePage$pt_PT extends Translations$receivePage$en {
  Translations$receivePage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Não foi possível confirmar a receção. Reinicie a receção de ficheiros e peça ao remetente que tente novamente.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: 'quer enviar-lhe ${n} ficheiro',
    other: 'quer enviar-lhe ${n} ficheiros',
  );
  @override
  String get subTitleMessage => 'enviou-lhe uma mensagem:';
  @override
  String get subTitleLink => 'enviou-lhe uma ligação:';
  @override
  String get canceled => 'O remetente cancelou o pedido.';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$pt_PT extends Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Não será recebido';
  @override
  String selected({required Object selected, required Object total}) => 'Seleção: ${selected} de ${total}';
  @override
  String get title => 'Opções de receção';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Pasta da aplicação';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Opção desativada automaticamente porque a seleção inclui pastas.';
}

// Path: sendPage
class Translations$sendPage$pt_PT extends Translations$sendPage$en {
  Translations$sendPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'A calcular a soma de verificação (${curr} / ${n})';
  @override
  String get waiting => 'A aguardar o destinatário';
  @override
  String get rejected => 'O destinatário rejeitou o pedido.';
  @override
  String get tooManyAttempts => 'Demasiadas tentativas de introdução do PIN';
  @override
  String get busy => 'O destinatário está ocupado com outro pedido de transferência.';
}

// Path: progressPage
class Translations$progressPage$pt_PT extends Translations$progressPage$en {
  Translations$progressPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Ficheiros recebidos';
  @override
  String get sent => 'Ficheiros enviados';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: '${n} ficheiro',
    other: '${n} ficheiros',
  );
  @override
  String get retry => 'Tentar novamente';
  @override
  String get titleSending => 'A enviar ficheiros';
  @override
  String get titleReceiving => 'A receber ficheiros';
  @override
  String get savedToGallery => 'Guardado em Fotografias';
  @override
  late final Translations$progressPage$total$pt_PT total = Translations$progressPage$total$pt_PT.internal(_root);
  @override
  late final Translations$progressPage$remainingTime$pt_PT remainingTime = Translations$progressPage$remainingTime$pt_PT.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$pt_PT extends Translations$webSharePage$en {
  Translations$webSharePage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Partilhar por ligação';
  @override
  String get loading => 'A preparar a ligação de transferência';
  @override
  String get stopping => 'A terminar a partilha por ligação';
  @override
  String get error => 'Não foi possível preparar a ligação de transferência';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: 'Abra esta ligação no navegador',
    other: 'Abra uma destas ligações no navegador',
  );
  @override
  String get requests => 'Pedidos';
  @override
  String get noRequests => 'Ainda não há pedidos.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Aceitar pedidos automaticamente';
  @override
  String get requirePin => 'Exigir PIN';
  @override
  String pinHint({required Object pin}) => 'O PIN é «${pin}»';
  @override
  String get encryptionHint => 'O Kaze usa um certificado autoassinado. O navegador poderá pedir-lhe que o confirme.';
  @override
  String pendingRequests({required Object n}) => 'Pedidos pendentes: ${n}';
}

// Path: webReceivePage
class Translations$webReceivePage$pt_PT extends Translations$webReceivePage$en {
  Translations$webReceivePage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receber por ligação';
}

// Path: aboutPage
class Translations$aboutPage$pt_PT extends Translations$aboutPage$en {
  Translations$aboutPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Acerca do Kaze';
  @override
  List<String> get description => [
    'O Kaze envia ficheiros, pastas e texto entre dispositivos na mesma rede local. Não precisa de uma conta nem de ligação à Internet.',
  ];
  @override
  String get author => 'Autor';
  @override
  String get contributors => 'Colaboradores';
  @override
  String get packagers => 'Empacotadores';
  @override
  String get translators => 'Tradutores';
  @override
  String get licenses => 'Licenças de código aberto';
  @override
  String get diagnostics => 'Diagnóstico';
  @override
  String get project => 'Kaze no GitHub';
  @override
  String get credits => 'Créditos do LocalSend';
}

// Path: donationPage
class Translations$donationPage$pt_PT extends Translations$donationPage$en {
  Translations$donationPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doar';
  @override
  String get info =>
      'O LocalSend é um software gratuito, de código aberto e sem qualquer anúncio. Se gosta da aplicação, considere apoiar o desenvolvimento com um donativo.';
  @override
  String donate({required Object amount}) => 'Doar ${amount}';
  @override
  String get thanks => 'Muito obrigado!';
  @override
  String get restore => 'Restaurar compra';
}

// Path: diagnostics
class Translations$diagnostics$pt_PT extends Translations$diagnostics$en {
  Translations$diagnostics$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Modo de depuração';
  @override
  String get portableMode => 'Modo portátil';
  @override
  String get executable => 'Caminho do executável';
  @override
  String get workingDirectory => 'Pasta de trabalho';
  @override
  String get settingsPath => 'Ficheiro de definições';
  @override
  String get arguments => 'Parâmetros de arranque';
  @override
  String get discovery => 'Deteção de dispositivos';
  @override
  String get httpLogs => 'Registos HTTP';
  @override
  String get copyLogs => 'Copiar todos os registos';
  @override
  String get clearLogs => 'Limpar registos';
  @override
  String get clearSettings => 'Limpar definições';
  @override
  String get clearWarning =>
      'As preferências, os favoritos, o histórico e a identidade do dispositivo serão eliminados. Em seguida, reinicie o Kaze.';
  @override
  String get resetIdentity => 'Repor identidade do dispositivo';
  @override
  String get resetWarning => 'O Kaze vai criar uma nova identidade para este dispositivo. Os outros dispositivos terão de a verificar novamente.';
  @override
  String get fingerprint => 'Impressão digital do certificado (SHA-256)';
  @override
  String get certificate => 'Certificado';
  @override
  String get publicKey => 'Chave pública';
}

// Path: changelogPage
class Translations$changelogPage$pt_PT extends Translations$changelogPage$en {
  Translations$changelogPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Não foi possível carregar o histórico de alterações.';
  @override
  String get translation => 'Tradução';
  @override
  String get mobile => 'Telemóvel';
  @override
  String get desktop => 'Computador';
  @override
  String get breaking => 'Alteração incompatível';
  @override
  String get other => 'Outras alterações';
  @override
  String get fixes => 'Correções de erros';
  @override
  String get performance => 'Desempenho';
  @override
  String get security => 'Segurança';
  @override
  String get features => 'Novas funcionalidades';
  @override
  String get title => 'Histórico de alterações';
  @override
  String get preview => 'Versão de pré-visualização do Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Escolha uma pasta no Explorador de Ficheiros para receber o próximo lote de ficheiros.',
      'Partilhe a partir de uma aplicação Android ou escolha ficheiros no Kaze e envie-os para vários dispositivos.',
      'O Kaze mantém a data e a hora da última modificação se a origem e o destino o permitirem.',
    ],
    '0.1.0-beta.1': [
      'Os dispositivos favoritos continuam visíveis mesmo quando estão offline. Só os dispositivos selecionados que estiverem online recebem os ficheiros.',
      'Ao estabelecer uma ligação por endereço IP, selecione a estrela para verificar o dispositivo e adicioná-lo aos favoritos.',
      'No telemóvel ou tablet, toque na seta junto ao destinatário para mudar de dispositivo sem perder a seleção de ficheiros.',
      'Se não conseguir abrir alguns ficheiros partilhados, o Kaze avisa e mantém os restantes prontos a enviar.',
    ],
    '0.1.0-alpha.8': [
      'No telemóvel, toque no ícone do dispositivo na parte superior para consultar os detalhes da rede ou ativar e desativar a receção.',
      'Em cada dispositivo, abra os detalhes do outro e ative «Sincronizar área de transferência». Envie texto ou ficheiros compatíveis a partir da «Área de transferência» e cole o conteúdo no outro dispositivo. Copiar, por si só, não envia nada.',
      'No Windows, consulte ou anule a escolha da pasta para o próximo lote no menu de receção. A pasta predefinida mantém-se.',
      'Abra uma transferência no histórico para ver que ficheiros chegaram, mesmo que tenha sido cancelada ou só tenha chegado parte do lote.',
      'Se uma transferência falhar, o Kaze explica o que aconteceu e o que pode fazer a seguir.',
      'Descarregue o Kaze CLI em separado para Windows, macOS ou Linux e envie ficheiros, pastas e texto a partir do terminal.',
    ],
    '0.1.0-alpha.7': [
      'Nos tablets com um só painel, escolha ficheiros e conteúdos multimédia acima da lista de dispositivos. Os dispositivos próximos surgem abaixo à medida que ficam disponíveis.',
      'Na vista com dois painéis, toque na linha de um dispositivo para o selecionar. Use a estrela para gerir os favoritos e o botão de informação para consultar os detalhes.',
      'Num tablet com dois painéis, toque em «Enviar» antes de selecionar um dispositivo para abrir o painel de destinatários. Escolha um ou mais dispositivos ou feche o painel para manter o rascunho.',
      'Se rodar o tablet, os ficheiros e os destinatários selecionados mantêm-se, mesmo com os favoritos abertos.',
    ],
    '0.1.0-alpha.6': [
      'No computador, clique em «Enviar» para escolher um ou mais dispositivos. Se já tiver selecionado os dispositivos, o envio começa de imediato. O Kaze memoriza a seleção para o próximo lote.',
      'Clique na linha de um dispositivo para o selecionar. A estrela e o botão de informação permitem gerir os favoritos e consultar os detalhes sem alterar a seleção.',
      'Os detalhes do dispositivo, o histórico e as definições usam as mesmas transições e respeitam a preferência de redução do movimento.',
      'Acompanhe o progresso da transferência de cada ficheiro. Ao fechar os resultados, mantém a seleção que ainda não enviou.',
      'Abra uma transferência no histórico para ver os ficheiros. Os registos de receção antigos sem número de lote são apresentados em separado.',
      'No Android, guarde os ficheiros recebidos na pasta Transferências do sistema. As fotografias partilhadas a partir da galeria mantêm a data de modificação, se disponível.',
      'Descarregue os ficheiros selecionados ou o lote completo num ZIP através de uma ligação partilhada.',
      'Escolha o APK do Android adequado ao seu dispositivo para reduzir o tamanho da atualização.',
    ],
    '0.1.0-alpha.5': [
      'Procure o ícone do esquilo-riscado no computador e no telemóvel.',
      'Experimente a nova paleta de tons castanhos nos modos claro e escuro. Selecione Kaze em Definições → Cor para substituir as cores do sistema ou as personalizadas.',
      'No Android, o esquilo-riscado também aparece nos ícones temáticos, nas definições rápidas e nas notificações de transferência.',
      'No macOS, o ícone da Dock deixa de mostrar o resultado anterior ao fechar uma transferência ou iniciar outra.',
    ],
    '0.1.0-alpha.4': [
      'Com o telemóvel na horizontal, os ficheiros e os dispositivos próximos ficam lado a lado. Percorra a lista de ficheiros sem perder de vista o botão de envio.',
      'Rode o tablet ou redimensione a vista dividida sem perder a seleção de ficheiros e dispositivos. As janelas largas mostram dois painéis.',
      'Ao partilhar fotografias a partir do Android, pode percorrê-las enquanto as miniaturas são carregadas em segundo plano.',
      'Ao fechar o painel de partilha, já não aparece por instantes outro dispositivo nem um ecrã em branco do Kaze.',
      'Os nomes compridos ocupam apenas uma linha ao rever os ficheiros recebidos.',
    ],
    '0.1.0-alpha.3': [
      'Acompanhe o progresso no ecrã de transferência e abra a pasta de destino a partir da linha do dispositivo.',
      'Consulte os ficheiros, as mensagens e as ligações recebidas sem sair do ecrã de transferência. Quando terminar, regressa à seleção anterior.',
      'Quando partilha a partir de outra aplicação Android, a aplicação original continua visível por trás do painel do Kaze.',
      'Encontre o Kaze no menu «Enviar para» do Explorador de Ficheiros do Windows.',
    ],
    '0.1.0-alpha.2': [
      'Ao redimensionar, maximizar ou restaurar a janela do computador, os dispositivos próximos e os ficheiros selecionados mantêm-se lado a lado.',
      'Ative «Memorizar o tamanho e a posição da janela» nas Definições para que o Kaze volte a abrir com o último tamanho que a janela tinha sem estar maximizada.',
    ],
    '0.1.0-alpha.1': [
      'Envie ficheiros do computador ou escolha uma pasta para receber o próximo lote.',
      'Partilhe a partir de uma aplicação do telemóvel, reveja a seleção e escolha um ou mais dispositivos.',
      'A data e a hora da última modificação são preservadas quando a origem e o destino o permitem.',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$pt_PT extends Translations$whatsNewPage$en {
  Translations$whatsNewPage$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novidades da versão ${version}';
  @override
  late final Translations$whatsNewPage$changes$pt_PT changes = Translations$whatsNewPage$changes$pt_PT.internal(_root);
}

// Path: aliasGenerator
class Translations$aliasGenerator$pt_PT extends Translations$aliasGenerator$en {
  Translations$aliasGenerator$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Adorável',
    'Lindo',
    'Grande',
    'Brilhante',
    'Limpo',
    'Inteligente',
    'Fixe',
    'Giro',
    'Astuto',
    'Determinado',
    'Enérgico',
    'Eficiente',
    'Fantástico',
    'Rápido',
    'Ótimo',
    'Fresco',
    'Bom',
    'Deslumbrante',
    'Bonito',
    'Gentil',
    'Adorável',
    'Místico',
    'Simpático',
    'Paciente',
    'Poderoso',
    'Rico',
    'Secreto',
    'Inteligente',
    'Sólido',
    'Especial',
    'Estratégico',
    'Forte',
    'Interessante',
    'Perspicaz',
    'Reluzente',
    'Vigilante',
    'Arrumado',
    'Sábio',
  ];
  @override
  List<String> get fruits => [
    'Maçã',
    'Abacate',
    'Banana',
    'Mirtilo',
    'Maracujá',
    'Ameixa',
    'Amora',
    'Brócolos',
    'Cenoura',
    'Cereja',
    'Côco',
    'Uva',
    'Limão',
    'Alface',
    'Manga',
    'Melão',
    'Cogumelo',
    'Cebola',
    'Laranja',
    'Papaia',
    'Mamão',
    'Pêssego',
    'Pêra',
    'Ananás',
    'Abacaxi',
    'Batata',
    'Abóbora',
    'Morango',
    'Tomate',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class Translations$dialogs$pt_PT extends Translations$dialogs$en {
  Translations$dialogs$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$dialogs$addFile$pt_PT addFile = Translations$dialogs$addFile$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$openFile$pt_PT openFile = Translations$dialogs$openFile$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$addressInput$pt_PT addressInput = Translations$dialogs$addressInput$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$cancelSession$pt_PT cancelSession = Translations$dialogs$cancelSession$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$cannotOpenFile$pt_PT cannotOpenFile = Translations$dialogs$cannotOpenFile$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$encryptionDisabledNotice$pt_PT encryptionDisabledNotice =
      Translations$dialogs$encryptionDisabledNotice$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$errorDialog$pt_PT errorDialog = Translations$dialogs$errorDialog$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$favoriteDialog$pt_PT favoriteDialog = Translations$dialogs$favoriteDialog$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$favoriteDeleteDialog$pt_PT favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$favoriteEditDialog$pt_PT favoriteEditDialog = Translations$dialogs$favoriteEditDialog$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$fileInfo$pt_PT fileInfo = Translations$dialogs$fileInfo$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$fileNameInput$pt_PT fileNameInput = Translations$dialogs$fileNameInput$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$historyClearDialog$pt_PT historyClearDialog = Translations$dialogs$historyClearDialog$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$localNetworkUnauthorized$pt_PT localNetworkUnauthorized =
      Translations$dialogs$localNetworkUnauthorized$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$messageInput$pt_PT messageInput = Translations$dialogs$messageInput$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$noFiles$pt_PT noFiles = Translations$dialogs$noFiles$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$noPermission$pt_PT noPermission = Translations$dialogs$noPermission$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$notAvailableOnPlatform$pt_PT notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$pt_PT.internal(
    _root,
  );
  @override
  late final Translations$dialogs$qr$pt_PT qr = Translations$dialogs$qr$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$quickActions$pt_PT quickActions = Translations$dialogs$quickActions$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$quickSaveNotice$pt_PT quickSaveNotice = Translations$dialogs$quickSaveNotice$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$quickSaveFromFavoritesNotice$pt_PT quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$pin$pt_PT pin = Translations$dialogs$pin$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$sendModeHelp$pt_PT sendModeHelp = Translations$dialogs$sendModeHelp$pt_PT.internal(_root);
  @override
  late final Translations$dialogs$zoom$pt_PT zoom = Translations$dialogs$zoom$pt_PT.internal(_root);
}

// Path: sanitization
class Translations$sanitization$pt_PT extends Translations$sanitization$en {
  Translations$sanitization$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'O nome do ficheiro não pode estar em branco';
  @override
  String get invalid => 'O nome do ficheiro contém caracteres inválidos';
}

// Path: tray
class Translations$tray$pt_PT extends Translations$tray$en {
  Translations$tray$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Sair do Kaze';
  @override
  String get closeWindows => 'Sair';
}

// Path: web
class Translations$web$pt_PT extends Translations$web$en {
  Translations$web$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Introduza o PIN';
  @override
  String get invalidPin => 'PIN inválido';
  @override
  String get tooManyAttempts => 'Demasiadas tentativas';
  @override
  String get rejected => 'Recusado';
  @override
  String get files => 'Ficheiros';
  @override
  String get fileName => 'Nome do ficheiro';
  @override
  String get size => 'Tamanho';
}

// Path: assetPicker
class Translations$assetPicker$pt_PT extends Translations$assetPicker$en {
  Translations$assetPicker$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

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
  String get loadFailed => 'Falha ao carregar';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Pré-visualização';
  @override
  String get select => 'Selecionar';
  @override
  String get emptyList => 'Lista vazia';
  @override
  String get unSupportedAssetType => 'Este tipo de ficheiro não é suportado.';
  @override
  String get unableToAccessAll => 'Não é possível aceder a todos os ficheiros do dispositivo';
  @override
  String get viewingLimitedAssetsTip => 'Só são apresentados os ficheiros e álbuns a que a aplicação tem acesso.';
  @override
  String get changeAccessibleLimitedAssets => 'Toque para alterar os ficheiros acessíveis';
  @override
  String get accessAllTip =>
      'A aplicação só tem acesso a alguns ficheiros. Nas definições do sistema, permita que a aplicação aceda a todos os ficheiros multimédia do dispositivo.';
  @override
  String get goToSystemSettings => 'Ir para as definições do sistema';
  @override
  String get accessLimitedAssets => 'Continuar com acesso limitado';
  @override
  String get accessiblePathName => 'Ficheiros acessíveis';
  @override
  String get sTypeAudioLabel => 'Áudio';
  @override
  String get sTypeImageLabel => 'Imagem';
  @override
  String get sTypeVideoLabel => 'Vídeo';
  @override
  String get sTypeOtherLabel => 'Outros conteúdos multimédia';
  @override
  String get sActionPlayHint => 'reproduzir';
  @override
  String get sActionPreviewHint => 'pré-visualizar';
  @override
  String get sActionSelectHint => 'selecionar';
  @override
  String get sActionSwitchPathLabel => 'mudar a localização';
  @override
  String get sActionUseCameraHint => 'usar a câmara';
  @override
  String get sNameDurationLabel => 'duração';
  @override
  String get sUnitAssetCountLabel => 'total';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$pt_PT extends Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Porta:';
  @override
  String get alias => 'Nome do dispositivo:';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$pt_PT extends Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Perguntar sempre';
  @override
  String get favorites => 'Apenas favoritos';
  @override
  String get on => 'Todos os dispositivos';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$pt_PT extends Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Escolher conteúdo';
  @override
  String get contentHint => 'Ficheiros, pastas, fotografias ou texto';
  @override
  String get receiverOff => 'Receção desativada';
  @override
  String get stoppingReceiver => 'A desativar a receção';
  @override
  String get receiverInUse => 'Pode alterar esta definição quando terminarem as transferências e a partilha.';
  @override
  String get receiverChanged => 'O estado da receção mudou. Verifique-o e tente novamente.';
  @override
  String get receiverStopFailed => 'Não foi possível confirmar se a receção foi desativada.';
  @override
  String selected({required Object n}) => 'Seleção: ${n}';
  @override
  String get clear => 'Limpar';
  @override
  String get cleared => 'Seleção limpa';
  @override
  String get undo => 'Anular';
  @override
  String get newDevice => 'Adicionar dispositivo';
  @override
  String get to => 'Enviar para';
  @override
  String several({required Object n}) => 'Enviar para ${n} dispositivos';
  @override
  String get link => 'Ligação';
  @override
  String get browse => 'Procurar ficheiros';
  @override
  String get browseHint => 'Escolha vários ficheiros com o seletor do sistema';
  @override
  String get folder => 'Escolher pasta';
  @override
  String get folderHint => 'Inclui os ficheiros das subpastas';
  @override
  String get emptyFolder => 'Esta pasta não tem ficheiros para enviar.';
  @override
  String get receive => 'Receber ficheiros?';
}

// Path: sendTab.selection
class Translations$sendTab$selection$pt_PT extends Translations$sendTab$selection$en {
  Translations$sendTab$selection$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Pronto a enviar';
  @override
  String get empty => 'Ainda não selecionou nada';
  @override
  String pasteHint({required Object shortcut}) => 'Prima ${shortcut} para colar ficheiros, imagens ou texto';
  @override
  String get remove => 'Remover da seleção';
  @override
  String get clear => 'Limpar seleção';
  @override
  String get title => 'Seleção';
  @override
  String files({required Object files}) => 'Ficheiros selecionados: ${files}';
  @override
  String size({required Object size}) => 'Tamanho: ${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$pt_PT extends Translations$sendTab$picker$en {
  Translations$sendTab$picker$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Câmara';
  @override
  String get albums => 'Álbuns';
  @override
  String get images => 'Imagens';
  @override
  String get audio => 'Áudio';
  @override
  String get videos => 'Vídeos';
  @override
  String get otherFiles => 'Outros ficheiros';
  @override
  String get file => 'Ficheiro';
  @override
  String get folder => 'Pasta';
  @override
  String get media => 'Multimédia';
  @override
  String get text => 'Texto';
  @override
  String get app => 'Aplicação';
  @override
  String get clipboard => 'Área de transferência';
}

// Path: sendTab.sendModes
class Translations$sendTab$sendModes$pt_PT extends Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Um destinatário';
  @override
  String get multiple => 'Vários destinatários';
  @override
  String get link => 'Partilhar por ligação';
}

// Path: settingsTab.general
class Translations$settingsTab$general$pt_PT extends Translations$settingsTab$general$en {
  Translations$settingsTab$general$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geral';
  @override
  String get brightness => 'Tema';
  @override
  late final Translations$settingsTab$general$brightnessOptions$pt_PT brightnessOptions =
      Translations$settingsTab$general$brightnessOptions$pt_PT.internal(_root);
  @override
  String get color => 'Cor';
  @override
  late final Translations$settingsTab$general$colorOptions$pt_PT colorOptions = Translations$settingsTab$general$colorOptions$pt_PT.internal(_root);
  @override
  String get language => 'Idioma';
  @override
  late final Translations$settingsTab$general$languageOptions$pt_PT languageOptions = Translations$settingsTab$general$languageOptions$pt_PT.internal(
    _root,
  );
  @override
  String get saveWindowPlacement => 'Guardar a posição da janela ao sair';
  @override
  String get saveWindowPlacementWindows => 'Memorizar o tamanho e a posição da janela';
  @override
  String get alwaysOnTop => 'Sempre em primeiro plano';
  @override
  String get alwaysOnTopUnavailable => 'Não suportado no Wayland';
  @override
  String get minimizeToTray => 'Minimizar para a área de notificação ou para a barra de menus ao fechar';
  @override
  String get launchAtStartup => 'Abrir automaticamente após iniciar sessão';
  @override
  String get launchMinimized => 'Iniciar com a janela oculta';
  @override
  String get showInContextMenu => 'Mostrar o Kaze nos menus do Explorador de Ficheiros';
  @override
  String get contextMenuHint =>
      'Clique com o botão direito nos ficheiros e escolha Enviar para → Kaze. Para receber numa pasta, clique com o botão direito num espaço vazio dessa pasta.';
  @override
  String get softwareRendering => 'Renderização por software';
  @override
  String get softwareRenderingDescription =>
      'Utilize se a janela ficar em branco, apresentar falhas ou fechar ao iniciar. Tem efeito após reiniciar.';
  @override
  String get animations => 'Animações';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$pt_PT extends Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receção';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Concluir automaticamente';
  @override
  String get destination => 'Pasta de destino';
  @override
  String get downloads => 'Transferências';
  @override
  String get saveToGallery => 'Guardar ficheiros multimédia na galeria';
  @override
  String get saveToHistory => 'Guardar no histórico';
  @override
  String get verifyChecksums => 'Conferir as somas de verificação ao receber ficheiros';
}

// Path: settingsTab.send
class Translations$settingsTab$send$pt_PT extends Translations$settingsTab$send$en {
  Translations$settingsTab$send$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Envio';
  @override
  String get shareViaLinkAutoAccept => 'Aceitar pedidos automaticamente ao partilhar por ligação';
  @override
  String get createChecksums => 'Criar somas de verificação ao enviar ficheiros';
}

// Path: settingsTab.network
class Translations$settingsTab$network$pt_PT extends Translations$settingsTab$network$en {
  Translations$settingsTab$network$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rede';
  @override
  String get needRestart => 'Reinicie a receção para aplicar as alterações';
  @override
  String get server => 'Receção de ficheiros';
  @override
  String get alias => 'Nome do dispositivo';
  @override
  String get deviceType => 'Tipo de dispositivo';
  @override
  late final Translations$settingsTab$network$deviceTypes$pt_PT deviceTypes = Translations$settingsTab$network$deviceTypes$pt_PT.internal(_root);
  @override
  String get deviceModel => 'Modelo do dispositivo';
  @override
  String get port => 'Porta';
  @override
  String get network => 'Rede';
  @override
  late final Translations$settingsTab$network$networkOptions$pt_PT networkOptions = Translations$settingsTab$network$networkOptions$pt_PT.internal(
    _root,
  );
  @override
  String get discoveryTimeout => 'Tempo limite de deteção (ms)';
  @override
  String get invalidTimeout => 'Introduza um número inteiro positivo de milissegundos.';
  @override
  String get useSystemName => 'Usar nome do sistema';
  @override
  String get generateRandomAlias => 'Gerar nome do dispositivo';
  @override
  String portWarning({required Object defaultPort}) =>
      'Se alterar a porta, os outros dispositivos poderão não detetar este dispositivo. Porta predefinida: ${defaultPort}.';
  @override
  String get encryption => 'Encriptação';
  @override
  String get multicastGroup => 'Endereço de multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Se alterar o endereço de multicast, os outros dispositivos poderão não detetar este dispositivo. Endereço predefinido: ${defaultMulticast}.';
}

// Path: settingsTab.other
class Translations$settingsTab$other$pt_PT extends Translations$settingsTab$other$en {
  Translations$settingsTab$other$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Outros';
  @override
  String get support => 'Apoiar o LocalSend';
  @override
  String get donate => 'Doar';
  @override
  String get privacyPolicy => 'Política de privacidade';
  @override
  String get termsOfUse => 'Termos de utilização';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$pt_PT extends Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Não foi possível concluir a ação. Verifique as suas permissões ou reveja manualmente as definições da firewall.';
  @override
  String confirm({required Object port}) =>
      'Estas regras permitem ligações de entrada TCP e UDP na porta ${port} em todos os perfis de rede. O Windows pedirá permissões de administrador.';
  @override
  String get preview => 'Rever comandos da firewall';
  @override
  String get symptom => 'Consigo enviar, mas não receber';
  @override
  String solution({required Object port}) => 'Verifique se a firewall permite ao Kaze receber ligações TCP e UDP na porta ${port}.';
  @override
  String get openFirewall => 'Abrir definições da firewall';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$pt_PT extends Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Não encontro um dispositivo';
  @override
  String get solution =>
      'Ligue os dois dispositivos à mesma rede local. Compare a porta, o endereço de multicast e as definições de encriptação. Também pode ligar-se por IP a partir da lista de dispositivos.';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$pt_PT extends Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nenhum dos dispositivos consegue estabelecer ligação';
  @override
  String get solution =>
      'Confirme que a receção está ativa nos dois dispositivos. Algumas redes de convidados isolam os dispositivos. Experimente uma rede que permita a comunicação entre eles.';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$pt_PT extends Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Abrir ficheiro';
  @override
  String get showInFolder => 'Mostrar na pasta';
  @override
  String get info => 'Informação';
  @override
  String get deleteFromHistory => 'Remover do histórico';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$pt_PT extends Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nome';
  @override
  String get version => 'Versão';
  @override
  String protocol({required Object version}) => 'Protocolo v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$pt_PT extends Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detalhes da ligação';
  @override
  String get copy => 'Copiar endereço e porta';
  @override
  String get encrypted => 'Ligação encriptada';
  @override
  String get unencrypted => 'Ligação sem encriptação';
  @override
  String get mixed => 'Alguns endereços usam ligações sem encriptação';
  @override
  String get unavailable => 'Não há nenhum endereço local disponível';
  @override
  String get you => 'Este dispositivo';
  @override
  String get outgoing => 'Deste dispositivo';
  @override
  String get incoming => 'Do outro dispositivo';
  @override
  String get unreachable => 'Não foi possível estabelecer ligação a nenhum endereço';
  @override
  String get works => 'Funciona';
  @override
  String get notTested => 'Não testado';
  @override
  String get failed => 'Falhou';
  @override
  String get notSeen => 'Não detetado';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$pt_PT extends Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Histórico de ligações';
  @override
  String get empty => 'Ainda não há ligações registadas.';
  @override
  String get refresh => 'Atualizar histórico';
  @override
  String get copy => 'Copiar histórico de ligações';
  @override
  String outbound({required Object protocol, required Object host}) => 'Ligação de saída por ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Falha ao ligar por ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Ligação de entrada por ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Anúncio recebido (${host})';
}

// Path: progressPage.total
class Translations$progressPage$total$pt_PT extends Translations$progressPage$total$en {
  Translations$progressPage$total$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$progressPage$total$title$pt_PT title = Translations$progressPage$total$title$pt_PT.internal(_root);
  @override
  String count({required Object curr, required Object n}) => 'Ficheiros: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Tamanho: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Velocidade: ${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$pt_PT extends Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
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
class Translations$whatsNewPage$changes$pt_PT extends Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$whatsNewPage$changes$v1_18_0$pt_PT v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$pt_PT.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$pt_PT extends Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Adicionar à seleção';
  @override
  String get content => 'O que quer adicionar?';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$pt_PT extends Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Abrir ficheiro';
  @override
  String get content => 'Quer abrir o ficheiro recebido?';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$pt_PT extends Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ligar a um dispositivo';
  @override
  String get hashtag => 'Número do dispositivo';
  @override
  String get ip => 'Endereço IP';
  @override
  String get recentlyUsed => 'Utilizados recentemente: ';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$pt_PT extends Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Parar esta transferência?';
  @override
  String get content => 'Terá de voltar a enviar os ficheiros cuja transferência não tenha terminado.';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$pt_PT extends Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Não foi possível abrir o ficheiro';
  @override
  String content({required Object file}) => 'Verifique se o ficheiro «${file}» foi movido ou eliminado ou se o nome foi alterado.';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$pt_PT extends Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Encriptação desativada';
  @override
  String get content => 'Com a encriptação desativada, as transferências são feitas por HTTP sem encriptação.';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$pt_PT extends Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$pt_PT extends Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoritos';
  @override
  String get noFavorites => 'Ainda não tem dispositivos favoritos.';
  @override
  String get addFavorite => 'Adicionar';
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$pt_PT extends Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Remover dos favoritos';
  @override
  String content({required Object name}) => 'Remover «${name}» dos favoritos?';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$pt_PT extends Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Este dispositivo já está nos favoritos. Guarde as alterações para atualizar os respetivos dados.';
  @override
  String get titleAdd => 'Adicionar aos favoritos';
  @override
  String get titleEdit => 'Editar favorito';
  @override
  String get name => 'Nome do dispositivo';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'Endereço IP';
  @override
  String get port => 'Porta';
  @override
  String get invalidPort => 'Introduza um número inteiro entre 1 e 65535.';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$pt_PT extends Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informação do ficheiro';
  @override
  String get fileName => 'Nome do ficheiro:';
  @override
  String get path => 'Localização:';
  @override
  String get size => 'Tamanho:';
  @override
  String get sender => 'Remetente:';
  @override
  String get time => 'Hora:';
}

// Path: dialogs.fileNameInput
class Translations$dialogs$fileNameInput$pt_PT extends Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mudar o nome do ficheiro';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$pt_PT extends Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Limpar histórico';
  @override
  String get content => 'Eliminar todo o histórico?';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$pt_PT extends Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Não foi possível abrir as definições. Verifique manualmente as permissões do Kaze.';
  @override
  String get title => 'Permitir o acesso à rede local';
  @override
  String get description =>
      'Para encontrar dispositivos próximos e transferir ficheiros, permita o acesso do Kaze à rede local nas definições do sistema.';
  @override
  String get gotoSettings => 'Abrir definições';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$pt_PT extends Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Escreva uma mensagem';
  @override
  String get multiline => 'Várias linhas';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$pt_PT extends Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nenhum ficheiro selecionado';
  @override
  String get content => 'Selecione pelo menos um ficheiro.';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$pt_PT extends Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sem permissão';
  @override
  String get content => 'Acesso negado. Verifique as permissões do Kaze nas Definições.';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$pt_PT extends Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Indisponível';
  @override
  String get content => 'Esta funcionalidade só está disponível no:';
}

// Path: dialogs.qr
class Translations$dialogs$qr$pt_PT extends Translations$dialogs$qr$en {
  Translations$dialogs$qr$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Código QR';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$pt_PT extends Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mudar nomes em lote';
  @override
  String get counter => 'Numeração';
  @override
  String get prefix => 'Prefixo do nome';
  @override
  String get padZero => 'Adicionar zeros à esquerda';
  @override
  String get sortBeforeCount => 'Ordenar primeiro por nome';
  @override
  String get random => 'Aleatório';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$pt_PT extends Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Qualquer pessoa nesta rede poderá enviar-lhe ficheiros sem pedir autorização.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$pt_PT extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'O Kaze aceitará automaticamente os ficheiros de dispositivos nos seus favoritos.',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$pt_PT extends Translations$dialogs$pin$en {
  Translations$dialogs$pin$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Quem abrir a ligação de transferência precisará deste PIN.';
  @override
  String get receiveHint => 'Quem quiser enviar ficheiros para este dispositivo precisará deste PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN incorreto. Tente novamente.';
  @override
  String get setTitle => 'Definir PIN';
  @override
  String get title => 'Introduza o PIN';
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$pt_PT extends Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modos de envio';
  @override
  String get single => 'Envia o conteúdo para um dispositivo e limpa a seleção quando a transferência termina.';
  @override
  String get multiple => 'Mantém a seleção para que possa enviá-la para outros dispositivos.';
  @override
  String get link => 'Partilhe uma ligação para que outra pessoa na mesma rede possa descarregar os ficheiros selecionados no navegador.';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$pt_PT extends Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ampliar ligação';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$pt_PT extends Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Escuro';
  @override
  String get light => 'Claro';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$pt_PT extends Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalizado';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$pt_PT extends Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Procurar idiomas';
  @override
  String get noResults => 'Não foram encontrados idiomas';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$pt_PT extends Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Telemóvel';
  @override
  String get desktop => 'Computador';
  @override
  String get web => 'Navegador';
  @override
  String get headless => 'Linha de comandos';
  @override
  String get server => 'Servidor';
}

// Path: settingsTab.network.networkOptions
class Translations$settingsTab$network$networkOptions$pt_PT extends Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Todas';
  @override
  String get filtered => 'Filtradas';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$pt_PT extends Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progresso total (${time})';
  @override
  String get finishedError => 'Terminado com erro';
  @override
  String get canceledSender => 'Cancelado pelo remetente';
  @override
  String get canceledReceiver => 'Cancelado pelo destinatário';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$pt_PT extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$pt_PT.internal(TranslationsPtPt root) : this._root = root, super.internal(root);

  final TranslationsPtPt _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'A encriptação já não torna as transferências mais lentas. Foi reativada neste dispositivo se a tinha desativado anteriormente.',
    'Os pedidos dos favoritos são agora aceites automaticamente. Esta opção está ativada por predefinição e pode ser desativada nas definições.',
    'No Android, as transferências continuam enquanto a aplicação está em segundo plano ou o ecrã está desligado. No iOS, a aplicação ainda tem de permanecer em primeiro plano.',
  ];
}
