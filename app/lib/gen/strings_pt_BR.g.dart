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
class TranslationsPtBr extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsPtBr({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ptBr,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <pt-BR>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsPtBr _root = this; // ignore: unused_field

  @override
  TranslationsPtBr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPtBr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final Translations$safety$pt_BR safety = Translations$safety$pt_BR.internal(_root);
  @override
  late final Translations$failures$pt_BR failures = Translations$failures$pt_BR.internal(_root);
  @override
  late final Translations$general$pt_BR general = Translations$general$pt_BR.internal(_root);
  @override
  late final Translations$receiveTab$pt_BR receiveTab = Translations$receiveTab$pt_BR.internal(_root);
  @override
  late final Translations$favoriteDevices$pt_BR favoriteDevices = Translations$favoriteDevices$pt_BR.internal(_root);
  @override
  late final Translations$sendTab$pt_BR sendTab = Translations$sendTab$pt_BR.internal(_root);
  @override
  late final Translations$settingsTab$pt_BR settingsTab = Translations$settingsTab$pt_BR.internal(_root);
  @override
  late final Translations$troubleshootPage$pt_BR troubleshootPage = Translations$troubleshootPage$pt_BR.internal(_root);
  @override
  late final Translations$networkInterfacesPage$pt_BR networkInterfacesPage = Translations$networkInterfacesPage$pt_BR.internal(_root);
  @override
  late final Translations$receiveHistoryPage$pt_BR receiveHistoryPage = Translations$receiveHistoryPage$pt_BR.internal(_root);
  @override
  late final Translations$apkPickerPage$pt_BR apkPickerPage = Translations$apkPickerPage$pt_BR.internal(_root);
  @override
  late final Translations$deviceDetailsPage$pt_BR deviceDetailsPage = Translations$deviceDetailsPage$pt_BR.internal(_root);
  @override
  late final Translations$verifyPage$pt_BR verifyPage = Translations$verifyPage$pt_BR.internal(_root);
  @override
  late final Translations$receivePage$pt_BR receivePage = Translations$receivePage$pt_BR.internal(_root);
  @override
  late final Translations$receiveOptionsPage$pt_BR receiveOptionsPage = Translations$receiveOptionsPage$pt_BR.internal(_root);
  @override
  late final Translations$sendPage$pt_BR sendPage = Translations$sendPage$pt_BR.internal(_root);
  @override
  late final Translations$progressPage$pt_BR progressPage = Translations$progressPage$pt_BR.internal(_root);
  @override
  late final Translations$webSharePage$pt_BR webSharePage = Translations$webSharePage$pt_BR.internal(_root);
  @override
  late final Translations$webReceivePage$pt_BR webReceivePage = Translations$webReceivePage$pt_BR.internal(_root);
  @override
  late final Translations$aboutPage$pt_BR aboutPage = Translations$aboutPage$pt_BR.internal(_root);
  @override
  late final Translations$donationPage$pt_BR donationPage = Translations$donationPage$pt_BR.internal(_root);
  @override
  late final Translations$diagnostics$pt_BR diagnostics = Translations$diagnostics$pt_BR.internal(_root);
  @override
  late final Translations$changelogPage$pt_BR changelogPage = Translations$changelogPage$pt_BR.internal(_root);
  @override
  late final Translations$whatsNewPage$pt_BR whatsNewPage = Translations$whatsNewPage$pt_BR.internal(_root);
  @override
  late final Translations$aliasGenerator$pt_BR aliasGenerator = Translations$aliasGenerator$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$pt_BR dialogs = Translations$dialogs$pt_BR.internal(_root);
  @override
  late final Translations$sanitization$pt_BR sanitization = Translations$sanitization$pt_BR.internal(_root);
  @override
  late final Translations$tray$pt_BR tray = Translations$tray$pt_BR.internal(_root);
  @override
  late final Translations$web$pt_BR web = Translations$web$pt_BR.internal(_root);
  @override
  late final Translations$assetPicker$pt_BR assetPicker = Translations$assetPicker$pt_BR.internal(_root);
}

// Path: safety
class Translations$safety$pt_BR extends Translations$safety$en {
  Translations$safety$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Dispositivo não verificado';
  @override
  String get review => 'Confira a origem antes de aceitar';
  @override
  String get manual => 'Abra pelo gerenciador de arquivos';
  @override
  String get manualHint => 'O Kaze salvou o arquivo, mas não vai abri-lo. Confira o nome e a origem antes de abrir.';
}

// Path: failures
class Translations$failures$pt_BR extends Translations$failures$en {
  Translations$failures$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Não foi possível atualizar o histórico. Tente de novo.';
  @override
  String get deviceName => 'Não foi possível obter o nome do dispositivo. Digite um nome ou gere um novo.';
  @override
  String get setting => 'Não foi possível salvar esta configuração. Tente de novo.';
  @override
  String get pinLimit => 'Antes de reenviar, peça ao destinatário que confira o PIN e reinicie o recebimento.';
  @override
  String get clipboardRead => 'Não foi possível ler a área de transferência. Copie o item de novo e tente mais uma vez.';
  @override
  String get clipboardWrite => 'Não foi possível atualizar a área de transferência';
  @override
  String get clipboardWriteHint => 'O Kaze recebeu o conteúdo. Você pode copiá-lo na tela da transferência.';
  @override
  String get clipboardRevoked =>
      'A sincronização da área de transferência está desativada para este dispositivo. Inicie outra transferência para enviar o conteúdo normalmente.';
  @override
  String get clipboardMissing => 'Um dos arquivos copiados não está mais disponível. Copie-o de novo.';
  @override
  String get unreachable => 'Não foi possível conectar ao dispositivo de destino';
  @override
  String get unreachableHint => 'Conecte os dois dispositivos à mesma rede. Abra o Kaze no outro dispositivo e ative o recebimento.';
  @override
  String get address => 'Não foi possível conectar a este dispositivo';
  @override
  String get addressHint => 'Confira o endereço e a porta e veja se o outro dispositivo está pronto para receber.';
  @override
  String get localAddress => 'Este endereço pertence a este dispositivo';
  @override
  String get localAddressHint => 'Digite o endereço do dispositivo ao qual você quer se conectar.';
  @override
  String get identity => 'Não foi possível verificar o dispositivo';
  @override
  String get identityHint => 'Confirme os dados do dispositivo com a outra pessoa e selecione-o de novo.';
  @override
  String get timeout => 'Tempo de conexão esgotado';
  @override
  String get timeoutHint => 'Verifique a conexão nos dois dispositivos e tente de novo.';
  @override
  String get interrupted => 'Transferência interrompida';
  @override
  String get interruptedHint => 'Confira quais arquivos chegaram. Quando a conexão for restabelecida, o remetente poderá reenviar os que faltam.';
  @override
  String get busy => 'A transferência anterior ainda está sendo finalizada';
  @override
  String get busyHint => 'Tente de novo em instantes.';
  @override
  String get expired => 'A solicitação expirou';
  @override
  String get expiredHint => 'Peça ao remetente que reenvie os arquivos.';
  @override
  String get checksum => 'Falha ao verificar o arquivo';
  @override
  String get checksumHint => 'Os dados recebidos não correspondem ao arquivo original. Tente transferir o arquivo de novo.';
  @override
  String get storage => 'Espaço insuficiente';
  @override
  String get storageHint => 'Libere espaço ou escolha outra pasta. Depois, peça ao remetente que reenvie os arquivos que faltam.';
  @override
  String get save => 'Não foi possível salvar o arquivo';
  @override
  String get saveHint => 'Confira a pasta de destino e a permissão de gravação. Depois, peça ao remetente que tente de novo.';
  @override
  String get unreadable => 'Não foi possível ler o arquivo';
  @override
  String get unreadableHint => 'Verifique se o arquivo ainda está disponível e selecione-o de novo.';
  @override
  String get send => 'Não foi possível concluir o envio';
  @override
  String get sendHint => 'Confira os arquivos selecionados e o dispositivo de destino e tente de novo.';
  @override
  String get receive => 'Não foi possível concluir o recebimento';
  @override
  String get receiveHint => 'Verifique a pasta de destino e a rede. Depois, peça ao remetente que tente de novo.';
  @override
  String get notSent => 'Não enviado';
  @override
  String get notReceived => 'Não recebido';
  @override
  String get unconfirmed => 'Não foi possível confirmar a entrega';
  @override
  String get unconfirmedHint => 'Verifique se os arquivos chegaram ao dispositivo de destino antes de reenviá-los.';
  @override
  String get startup => 'Não foi possível iniciar o Kaze';
  @override
  String get startupHint => 'Feche o Kaze e abra-o de novo.';
  @override
  String get receiver => 'Não foi possível iniciar o recebimento. Confira as configurações de rede e de porta e tente de novo.';
  @override
  String get folder => 'Não foi possível abrir a pasta. Confira se ela ainda existe.';
  @override
  String get gallery => 'Não foi possível abrir suas fotos. Abra a galeria para ver os itens salvos.';
  @override
  String get destination => 'Não é possível salvar nesta pasta. Escolha outra.';
  @override
  String get copy => 'Não foi possível copiar para a área de transferência. Tente de novo.';
  @override
  String get openLink => 'Não foi possível abrir o link. Confira o endereço ou copie-o para o navegador.';
  @override
  String get logs => 'Não foi possível carregar o histórico de conexões';
  @override
  String get refreshLogs => 'Não foi possível atualizar o histórico. Os registros anteriores continuam visíveis.';
  @override
  String get shareLink => 'Confira a rede e veja se o recebimento está ativado. Depois, tente de novo.';
  @override
  String get share => 'Não foi possível compartilhar estes itens. Selecione os arquivos ou o dispositivo de novo.';
  @override
  String get favorite => 'Não foi possível atualizar os favoritos. Tente de novo.';
  @override
  String get nickname => 'Não foi possível salvar o apelido. Tente de novo.';
  @override
  String get summary => 'Transferência incompleta';
}

// Path: general
class Translations$general$pt_BR extends Translations$general$en {
  Translations$general$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Aceitar';
  @override
  String get accepted => 'Aceito';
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
  String get decline => 'Recusar';
  @override
  String get done => 'Pronto';
  @override
  String get delete => 'Excluir';
  @override
  String get edit => 'Editar';
  @override
  String get error => 'Erro';
  @override
  String get example => 'Exemplo';
  @override
  String get files => 'Arquivos';
  @override
  String get finished => 'Concluído';
  @override
  String get hide => 'Ocultar';
  @override
  String get off => 'Desativado';
  @override
  String get offline => 'Desconectado';
  @override
  String get on => 'Ativado';
  @override
  String get online => 'Conectado';
  @override
  String get open => 'Abrir';
  @override
  String get queue => 'Fila';
  @override
  String get quickSave => 'Salvamento automático';
  @override
  String get quickSaveFromFavorites => 'Salvamento automático de favoritos';
  @override
  String get renamed => 'Renomeado';
  @override
  String get reset => 'Desfazer alterações';
  @override
  String get restart => 'Reiniciar';
  @override
  String get settings => 'Configurações';
  @override
  String get skipped => 'Ignorado';
  @override
  String get start => 'Iniciar';
  @override
  String get stop => 'Parar';
  @override
  String get save => 'Salvar';
  @override
  String get unchanged => 'Inalterado';
  @override
  String get unknown => 'Desconhecido';
  @override
  String get noItemInClipboard => 'Não há nada na área de transferência.';
}

// Path: receiveTab
class Translations$receiveTab$pt_BR extends Translations$receiveTab$en {
  Translations$receiveTab$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receber';
  @override
  late final Translations$receiveTab$infoBox$pt_BR infoBox = Translations$receiveTab$infoBox$pt_BR.internal(_root);
  @override
  late final Translations$receiveTab$quickSave$pt_BR quickSave = Translations$receiveTab$quickSave$pt_BR.internal(_root);
  @override
  String get link => 'Receber via link';
}

// Path: favoriteDevices
class Translations$favoriteDevices$pt_BR extends Translations$favoriteDevices$en {
  Translations$favoriteDevices$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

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
  String reconnectFailed({required Object n}) => 'Não foi possível conectar a ${n} dispositivos';
  @override
  String get reconnect => 'Reconectar';
  @override
  String get refresh => 'Buscar de novo os favoritos indisponíveis';
  @override
  String get remembered => 'O dispositivo será selecionado de novo quando se reconectar';
  @override
  String get connect => 'Conectar';
  @override
  String get save => 'Favoritar também';
  @override
  String get update => 'Atualizar e selecionar';
  @override
  String get removeFavorite => 'Remover dos favoritos';
  @override
  String get ipRequired => 'Digite um endereço IP.';
  @override
  String get sticky => 'Ao reconectar, o Kaze verifica se é o dispositivo original, mesmo que você mude o endereço.';
  @override
  String get fullAddress => 'Digitar o endereço IP completo';
  @override
  String get shortAddress => 'Usar só o último octeto';
  @override
  String get editAddress => 'Editar endereço';
  @override
  String get saveAndSelect => 'Salvar e selecionar';
  @override
  String get check => 'Conferir dispositivo';
  @override
  String get checkHint => 'Confira o nome e o endereço antes de adicionar o dispositivo aos favoritos.';
  @override
  String get updateHint => 'Este dispositivo já está nos favoritos. Se você atualizar o endereço, o apelido será mantido.';
}

// Path: sendTab
class Translations$sendTab$pt_BR extends Translations$sendTab$en {
  Translations$sendTab$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Não há espaço para adicionar estes itens. Libere espaço no dispositivo e tente de novo.';
  @override
  String get readFailed => 'Não foi possível ler os itens selecionados. Veja se ainda estão disponíveis e selecione-os de novo.';
  @override
  String get mediaFailed => 'Não foi possível abrir a galeria. Tente de novo ou escolha um arquivo.';
  @override
  late final Translations$sendTab$mobile$pt_BR mobile = Translations$sendTab$mobile$pt_BR.internal(_root);
  @override
  String get ready => 'Pronto para receber';
  @override
  String get startingReceiver => 'Iniciando o recebimento';
  @override
  String get replaceContent => 'Substituir seleção';
  @override
  String get dropToReplace => 'Solte para substituir a seleção atual';
  @override
  String get noDevices => 'Nenhum dispositivo por perto';
  @override
  String get chooseDevice => 'Escolher dispositivo';
  @override
  String get connectByIp => 'Conectar por IP';
  @override
  String get preparingShare => 'Preparando os itens compartilhados';
  @override
  String get connecting => 'Conectando ao dispositivo';
  @override
  String get scanning => 'Procurando dispositivos por perto…';
  @override
  String get discoveryHint => 'Conecte os dois dispositivos à mesma rede e abra o Kaze nos dois.';
  @override
  String sendTo({required Object device}) => 'Enviar para ${device}';
  @override
  String get ipSuffix => 'Último octeto';
  @override
  String get dropHere => 'Solte arquivos ou pastas aqui';
  @override
  String get selectFiles => 'Selecionar arquivos';
  @override
  String get receiveHere => 'Receber o próximo lote aqui';
  @override
  String get currentBatch => 'Último recebimento';
  @override
  String get nextBatch => 'O próximo lote será salvo em';
  @override
  String get restoreFolder => 'Usar pasta padrão';
  @override
  String get invalidFolder => 'Escolha uma única pasta que já exista para a próxima transferência.';
  @override
  String get shareFailed => 'Não foi possível abrir alguns arquivos compartilhados. Selecione-os de novo no Kaze.';
  @override
  String get pickerFailed => 'Não foi possível abrir o seletor do sistema. Tente compartilhar os arquivos com o Kaze pelo gerenciador de arquivos.';
  @override
  String get unreadableSelection => 'Não foi possível ler alguns arquivos selecionados. Selecione-os de novo.';
  @override
  String get cameraFailed => 'Não foi possível tirar a foto. Tente de novo ou escolha uma foto em Álbuns.';
  @override
  String get transfers => 'Transferências';
  @override
  String get chooseContent => 'Escolha o que enviar';
  @override
  String get transfer => 'Transferência';
  @override
  String get attribution => 'O Kaze é baseado no LocalSend e mantido de forma independente pela Cedarflake.';
  @override
  String get title => 'Enviar';
  @override
  late final Translations$sendTab$selection$pt_BR selection = Translations$sendTab$selection$pt_BR.internal(_root);
  @override
  late final Translations$sendTab$picker$pt_BR picker = Translations$sendTab$picker$pt_BR.internal(_root);
  @override
  String get shareIntentInfo => 'Você também pode usar a opção “Compartilhar” do celular para selecionar arquivos com mais facilidade.';
  @override
  String get nearbyDevices => 'Dispositivos por perto';
  @override
  String get thisDevice => 'Este dispositivo';
  @override
  String get scan => 'Procurar dispositivos';
  @override
  String get manualSending => 'Envio manual';
  @override
  String get sendMode => 'Modo de envio';
  @override
  late final Translations$sendTab$sendModes$pt_BR sendModes = Translations$sendTab$sendModes$pt_BR.internal(_root);
  @override
  String get sendModeHelp => 'Explicação';
  @override
  String get help => 'Confira se os dois dispositivos estão na mesma rede.';
  @override
  String get placeItems => 'Adicione os itens que você quer compartilhar.';
}

// Path: settingsTab
class Translations$settingsTab$pt_BR extends Translations$settingsTab$en {
  Translations$settingsTab$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Configurações';
  @override
  late final Translations$settingsTab$general$pt_BR general = Translations$settingsTab$general$pt_BR.internal(_root);
  @override
  late final Translations$settingsTab$receive$pt_BR receive = Translations$settingsTab$receive$pt_BR.internal(_root);
  @override
  late final Translations$settingsTab$send$pt_BR send = Translations$settingsTab$send$pt_BR.internal(_root);
  @override
  late final Translations$settingsTab$network$pt_BR network = Translations$settingsTab$network$pt_BR.internal(_root);
  @override
  late final Translations$settingsTab$other$pt_BR other = Translations$settingsTab$other$pt_BR.internal(_root);
  @override
  String get advancedSettings => 'Configurações avançadas';
}

// Path: troubleshootPage
class Translations$troubleshootPage$pt_BR extends Translations$troubleshootPage$en {
  Translations$troubleshootPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Resolução de problemas';
  @override
  String get subTitle => 'Compare estas configurações nos dois dispositivos.';
  @override
  String get solution => 'Solução:';
  @override
  String get fixButton => 'Permitir conexões de entrada';
  @override
  late final Translations$troubleshootPage$firewall$pt_BR firewall = Translations$troubleshootPage$firewall$pt_BR.internal(_root);
  @override
  late final Translations$troubleshootPage$noDiscovery$pt_BR noDiscovery = Translations$troubleshootPage$noDiscovery$pt_BR.internal(_root);
  @override
  late final Translations$troubleshootPage$noConnection$pt_BR noConnection = Translations$troubleshootPage$noConnection$pt_BR.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$pt_BR extends Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfaces de rede';
  @override
  String get info => 'Por padrão, o Kaze usa todas as redes disponíveis. Escolha quais excluir e reinicie o recebimento para aplicar as alterações.';
  @override
  String get preview => 'Pré-visualização';
  @override
  String get whitelist => 'Lista de permissão';
  @override
  String get blacklist => 'Lista de bloqueio';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$pt_BR extends Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Concluída em parte';
  @override
  String get timedOut => 'Tempo esgotado';
  @override
  String get declined => 'Recusada';
  @override
  String get withdrawn => 'Retirada';
  @override
  String get canceled => 'Cancelada';
  @override
  String get failed => 'Falha';
  @override
  String get clipboardFile => 'Arquivo da área de transferência';
  @override
  String get clipboardExpired => 'O arquivo da área de transferência expirou';
  @override
  String get earlier => 'Registros anteriores';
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
  String get deleteHistory => 'Limpar histórico';
  @override
  String get empty => 'Nenhuma transferência até agora';
  @override
  String get hint => 'Os arquivos e as mensagens que você enviar ou receber aparecerão aqui.';
  @override
  String get disabledHint => 'Ative “Salvar no histórico” em Configurações para registrar as próximas transferências.';
  @override
  late final Translations$receiveHistoryPage$entryActions$pt_BR entryActions = Translations$receiveHistoryPage$entryActions$pt_BR.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$pt_BR extends Translations$apkPickerPage$en {
  Translations$apkPickerPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aplicativos (APK)';
  @override
  String get excludeSystemApps => 'Ocultar aplicativos do sistema';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Ocultar aplicativos que não podem ser abertos';
  @override
  String get filters => 'Filtrar aplicativos';
  @override
  String get noResults => 'Nenhum aplicativo encontrado';
  @override
  String get loadFailed => 'Não foi possível carregar os aplicativos';
  @override
  String apps({required Object n}) => 'Aplicativos: ${n}';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$pt_BR extends Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sincronizar área de transferência';
  @override
  String get clipboardSyncHint =>
      'Com a sincronização ativa nos dois dispositivos, o envio por “Área de transferência” substitui o conteúdo da área de transferência do outro dispositivo. O Kaze guarda os arquivos por 24 horas.';
  @override
  String get clipboardNotSaved => 'Não foi possível salvar a configuração. A sincronização está desativada.';
  @override
  String get clipboardRevokePending => 'A sincronização está desativada por enquanto. Tente salvar de novo antes de reiniciar o Kaze.';
  @override
  String get clipboardUnavailable => 'É preciso ter uma conexão criptografada e verificada.';
  @override
  String get title => 'Detalhes do dispositivo';
  @override
  String get nickname => 'Apelido';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Só aparece neste dispositivo. Deixe em branco para usar o nome do dispositivo.';
  @override
  String get favorite => 'Favorito';
  @override
  String get verify => 'Verificar identidade';
  @override
  String get verifyHint => 'Confira se os ícones ou as impressões digitais são iguais nos dois dispositivos.';
  @override
  late final Translations$deviceDetailsPage$info$pt_BR info = Translations$deviceDetailsPage$info$pt_BR.internal(_root);
  @override
  late final Translations$deviceDetailsPage$channels$pt_BR channels = Translations$deviceDetailsPage$channels$pt_BR.internal(_root);
  @override
  late final Translations$deviceDetailsPage$logs$pt_BR logs = Translations$deviceDetailsPage$logs$pt_BR.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$pt_BR extends Translations$verifyPage$en {
  Translations$verifyPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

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
class Translations$receivePage$pt_BR extends Translations$receivePage$en {
  Translations$receivePage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Não foi possível confirmar o recebimento. Reinicie o recebimento de arquivos e peça ao remetente que tente de novo.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: 'quer enviar ${n} arquivo para você',
    other: 'quer enviar ${n} arquivos para você',
  );
  @override
  String get subTitleMessage => 'enviou uma mensagem para você:';
  @override
  String get subTitleLink => 'enviou um link para você:';
  @override
  String get canceled => 'O remetente cancelou a solicitação.';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$pt_BR extends Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Não será recebido';
  @override
  String selected({required Object selected, required Object total}) => 'Seleção: ${selected} de ${total}';
  @override
  String get title => 'Opções de recebimento';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Pasta do aplicativo';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Opção desativada automaticamente porque a seleção inclui pastas.';
}

// Path: sendPage
class Translations$sendPage$pt_BR extends Translations$sendPage$en {
  Translations$sendPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Calculando a soma de verificação (${curr} / ${n})';
  @override
  String get waiting => 'Aguardando o destinatário';
  @override
  String get rejected => 'O destinatário recusou a solicitação.';
  @override
  String get tooManyAttempts => 'Muitas tentativas de inserir o PIN';
  @override
  String get busy => 'O destinatário está ocupado com outra solicitação.';
}

// Path: progressPage
class Translations$progressPage$pt_BR extends Translations$progressPage$en {
  Translations$progressPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Arquivos recebidos';
  @override
  String get sent => 'Arquivos enviados';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: '${n} arquivo',
    other: '${n} arquivos',
  );
  @override
  String get retry => 'Tentar de novo';
  @override
  String get titleSending => 'Enviando arquivos';
  @override
  String get titleReceiving => 'Recebendo arquivos';
  @override
  String get savedToGallery => 'Salvo em Fotos';
  @override
  late final Translations$progressPage$total$pt_BR total = Translations$progressPage$total$pt_BR.internal(_root);
  @override
  late final Translations$progressPage$remainingTime$pt_BR remainingTime = Translations$progressPage$remainingTime$pt_BR.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$pt_BR extends Translations$webSharePage$en {
  Translations$webSharePage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compartilhar via link';
  @override
  String get loading => 'Preparando o link de download';
  @override
  String get stopping => 'Encerrando o compartilhamento por link';
  @override
  String get error => 'Não foi possível preparar o link de download';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(
    n,
    one: 'Abra este link no navegador',
    other: 'Abra um destes links no navegador',
  );
  @override
  String get requests => 'Solicitações';
  @override
  String get noRequests => 'Nenhuma solicitação ainda.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Aceitar solicitações automaticamente';
  @override
  String get requirePin => 'Exigir PIN';
  @override
  String pinHint({required Object pin}) => 'O PIN é “${pin}”';
  @override
  String get encryptionHint => 'O Kaze usa um certificado autoassinado. O navegador pode pedir que você confirme o certificado.';
  @override
  String pendingRequests({required Object n}) => 'Solicitações pendentes: ${n}';
}

// Path: webReceivePage
class Translations$webReceivePage$pt_BR extends Translations$webReceivePage$en {
  Translations$webReceivePage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receber via link';
}

// Path: aboutPage
class Translations$aboutPage$pt_BR extends Translations$aboutPage$en {
  Translations$aboutPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sobre o Kaze';
  @override
  List<String> get description => [
    'O Kaze envia arquivos, pastas e texto entre dispositivos na mesma rede local. Você não precisa de conta nem de conexão com a internet.',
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
class Translations$donationPage$pt_BR extends Translations$donationPage$en {
  Translations$donationPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doar';
  @override
  String get info =>
      'O LocalSend é gratuito, de código aberto e sem anúncios. Se você gosta do aplicativo, pode apoiar o desenvolvimento com uma doação.';
  @override
  String donate({required Object amount}) => 'Doar ${amount}';
  @override
  String get thanks => 'Muito obrigado!';
  @override
  String get restore => 'Restaurar compra';
}

// Path: diagnostics
class Translations$diagnostics$pt_BR extends Translations$diagnostics$en {
  Translations$diagnostics$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Modo de depuração';
  @override
  String get portableMode => 'Modo portátil';
  @override
  String get executable => 'Caminho do executável';
  @override
  String get workingDirectory => 'Diretório de trabalho';
  @override
  String get settingsPath => 'Arquivo de configurações';
  @override
  String get arguments => 'Parâmetros de inicialização';
  @override
  String get discovery => 'Descoberta de dispositivos';
  @override
  String get httpLogs => 'Registros HTTP';
  @override
  String get copyLogs => 'Copiar todos os registros';
  @override
  String get clearLogs => 'Limpar registros';
  @override
  String get clearSettings => 'Limpar configurações';
  @override
  String get clearWarning => 'Suas preferências, favoritos, histórico e a identidade do dispositivo serão apagados. Depois, reinicie o Kaze.';
  @override
  String get resetIdentity => 'Redefinir identidade do dispositivo';
  @override
  String get resetWarning => 'O Kaze criará uma nova identidade para este dispositivo. Os outros dispositivos precisarão verificá-la novamente.';
  @override
  String get fingerprint => 'Impressão digital do certificado (SHA-256)';
  @override
  String get certificate => 'Certificado';
  @override
  String get publicKey => 'Chave pública';
}

// Path: changelogPage
class Translations$changelogPage$pt_BR extends Translations$changelogPage$en {
  Translations$changelogPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Não foi possível carregar o registro de alterações.';
  @override
  String get translation => 'Tradução';
  @override
  String get mobile => 'Celular';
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
  String get features => 'Novos recursos';
  @override
  String get title => 'Registro de alterações';
  @override
  String get preview => 'Prévia do Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Escolha uma pasta no Explorador de Arquivos para receber o próximo lote de arquivos.',
      'Compartilhe de um aplicativo Android ou selecione arquivos no Kaze e envie para vários dispositivos.',
      'O Kaze mantém a data e a hora da última modificação se a origem e o destino permitirem.',
    ],
    '0.1.0-beta.1': [
      'Os dispositivos favoritos continuam visíveis mesmo offline. Só os dispositivos selecionados que estiverem online receberão os arquivos.',
      'Ao se conectar por endereço IP, selecione a estrela para conferir o dispositivo e adicioná-lo aos favoritos.',
      'No celular ou tablet, toque na seta ao lado do destinatário para trocar de dispositivo sem perder a seleção de arquivos.',
      'Se não conseguir abrir alguns arquivos compartilhados, o Kaze avisa e mantém os demais prontos para envio.',
    ],
    '0.1.0-alpha.8': [
      'No celular, toque no ícone do dispositivo na parte superior para ver os dados da rede ou ativar e desativar o recebimento.',
      'Em cada dispositivo, abra os detalhes do outro e ative “Sincronizar área de transferência”. Envie texto ou arquivos compatíveis pela “Área de transferência” e cole no outro dispositivo. Só copiar não envia nada.',
      'No Windows, consulte ou desfaça a escolha da pasta para o próximo lote no menu de recebimento. A pasta padrão não muda.',
      'Abra uma transferência no histórico para ver quais arquivos chegaram, mesmo se ela tiver sido cancelada ou se só parte do lote tiver chegado.',
      'Se uma transferência falhar, o Kaze explica o que aconteceu e o que você pode fazer.',
      'Baixe o Kaze CLI separadamente para Windows, macOS ou Linux e envie arquivos, pastas e texto pelo terminal.',
    ],
    '0.1.0-alpha.7': [
      'Em tablets com um único painel, escolha arquivos e mídias acima da lista de dispositivos. Os dispositivos por perto aparecem abaixo assim que ficam disponíveis.',
      'Na tela com dois painéis, toque na linha de um dispositivo para selecioná-lo. Use a estrela para gerenciar os favoritos e o botão de informações para ver os detalhes.',
      'Em tablets com dois painéis, toque em “Enviar” antes de escolher um dispositivo para abrir o painel de destinatários. Escolha um ou mais dispositivos ou feche o painel para manter o rascunho.',
      'Ao girar o tablet, os arquivos e destinatários selecionados são mantidos, mesmo com os favoritos abertos.',
    ],
    '0.1.0-alpha.6': [
      'No computador, clique em “Enviar” para escolher um ou mais dispositivos. Se já houver dispositivos selecionados, o envio começa na hora. O Kaze lembra a seleção para o próximo lote.',
      'Clique na linha de um dispositivo para selecioná-lo. Use a estrela e o botão de informações para gerenciar os favoritos ou ver os detalhes sem mudar a seleção.',
      'As telas de detalhes do dispositivo, histórico e configurações usam as mesmas transições e respeitam a preferência de reduzir o movimento.',
      'Acompanhe o progresso de cada arquivo durante a transferência. Ao fechar os resultados, os itens ainda não enviados continuam selecionados.',
      'Abra uma transferência no histórico para ver os arquivos. Os registros antigos de recebimento sem número de lote aparecem separadamente.',
      'No Android, salve os arquivos recebidos na pasta Downloads do sistema. As fotos compartilhadas pela galeria mantêm a data de modificação quando disponível.',
      'Use o link compartilhado para baixar os arquivos selecionados ou o lote inteiro em um ZIP.',
      'Escolha o APK do Android específico para o seu dispositivo para baixar uma atualização menor.',
    ],
    '0.1.0-alpha.5': [
      'Procure o ícone do esquilo-listrado no computador e no celular.',
      'Experimente a nova paleta em tons de castanho nos modos claro e escuro. Selecione Kaze em Configurações → Cor para substituir as cores do sistema ou as personalizadas.',
      'No Android, o esquilo-listrado também aparece nos ícones temáticos, nas configurações rápidas e nas notificações de transferência.',
      'No macOS, o ícone do Dock deixa de exibir o resultado anterior quando você fecha uma transferência ou inicia outra.',
    ],
    '0.1.0-alpha.4': [
      'Com o celular na horizontal, os arquivos e os dispositivos por perto ficam lado a lado. Role a lista de arquivos sem perder de vista o botão de envio.',
      'Gire o tablet ou redimensione a tela dividida sem perder a seleção de arquivos e dispositivos. Janelas largas exibem dois painéis.',
      'Ao compartilhar fotos do Android, você pode percorrer a lista enquanto as miniaturas carregam em segundo plano.',
      'Ao fechar o painel de compartilhamento, não aparece mais por um instante outro dispositivo nem uma tela em branco do Kaze.',
      'Os nomes longos ficam em uma única linha ao revisar os arquivos recebidos.',
    ],
    '0.1.0-alpha.3': [
      'Acompanhe o progresso na tela de transferência e abra a pasta de destino na linha do dispositivo.',
      'Confira arquivos, mensagens e links recebidos sem sair da tela de transferência. Ao terminar, você volta à seleção anterior.',
      'Ao compartilhar de outro aplicativo Android, ele continua visível atrás do painel do Kaze.',
      'Encontre o Kaze no menu “Enviar para” do Explorador de Arquivos do Windows.',
    ],
    '0.1.0-alpha.2': [
      'Ao redimensionar, maximizar ou restaurar a janela no computador, os dispositivos por perto e os arquivos selecionados ficam lado a lado.',
      'Ative “Lembrar tamanho e posição da janela” em Configurações para que o Kaze volte a abrir no último tamanho usado com a janela não maximizada.',
    ],
    '0.1.0-alpha.1': [
      'Envie arquivos do computador ou escolha uma pasta para receber o próximo lote.',
      'Compartilhe de um aplicativo do celular, confira a seleção e escolha um ou mais dispositivos.',
      'A data e a hora da última modificação são mantidas quando a origem e o destino permitem.',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$pt_BR extends Translations$whatsNewPage$en {
  Translations$whatsNewPage$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Novidades da versão ${version}';
  @override
  late final Translations$whatsNewPage$changes$pt_BR changes = Translations$whatsNewPage$changes$pt_BR.internal(_root);
}

// Path: aliasGenerator
class Translations$aliasGenerator$pt_BR extends Translations$aliasGenerator$en {
  Translations$aliasGenerator$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Adorável',
    'Elegante',
    'Grande',
    'Brilhante',
    'Legal',
    'Inteligente',
    'Eficiente',
    'Quente',
    'Gentil',
    'Paciente',
    'Forte',
    'Especial',
    'Carente',
    'Cativante',
    'Deslumbrante',
    'Doce',
    'Experiente',
    'Exigente',
    'Fascinante',
    'Fiel',
    'Genial',
    'Formidável',
    'Humilde',
    'Incrível',
    'Interessante',
    'Perspicaz',
    'Reluzente',
    'Vigilante',
  ];
  @override
  List<String> get fruits => [
    'Maçã',
    'Abacate',
    'Banana',
    'Maracujá',
    'Ameixa',
    'Brócolis',
    'Cenoura',
    'Cereja',
    'Jaca',
    'Uva',
    'Limão',
    'Alface',
    'Manga',
    'Melão',
    'Cogumelo',
    'Cebola',
    'Laranja',
    'Mamão',
    'Pêssego',
    'Pera',
    'Abacaxi',
    'Batata',
    'Abóbora',
    'Pitanga',
    'Morango',
    'Tomate',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object fruit, required Object adjective}) => '${fruit} ${adjective}';
}

// Path: dialogs
class Translations$dialogs$pt_BR extends Translations$dialogs$en {
  Translations$dialogs$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$dialogs$addFile$pt_BR addFile = Translations$dialogs$addFile$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$openFile$pt_BR openFile = Translations$dialogs$openFile$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$addressInput$pt_BR addressInput = Translations$dialogs$addressInput$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$cancelSession$pt_BR cancelSession = Translations$dialogs$cancelSession$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$cannotOpenFile$pt_BR cannotOpenFile = Translations$dialogs$cannotOpenFile$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$encryptionDisabledNotice$pt_BR encryptionDisabledNotice =
      Translations$dialogs$encryptionDisabledNotice$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$errorDialog$pt_BR errorDialog = Translations$dialogs$errorDialog$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$favoriteDialog$pt_BR favoriteDialog = Translations$dialogs$favoriteDialog$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$favoriteDeleteDialog$pt_BR favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$favoriteEditDialog$pt_BR favoriteEditDialog = Translations$dialogs$favoriteEditDialog$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$fileInfo$pt_BR fileInfo = Translations$dialogs$fileInfo$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$fileNameInput$pt_BR fileNameInput = Translations$dialogs$fileNameInput$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$historyClearDialog$pt_BR historyClearDialog = Translations$dialogs$historyClearDialog$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$localNetworkUnauthorized$pt_BR localNetworkUnauthorized =
      Translations$dialogs$localNetworkUnauthorized$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$messageInput$pt_BR messageInput = Translations$dialogs$messageInput$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$noFiles$pt_BR noFiles = Translations$dialogs$noFiles$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$noPermission$pt_BR noPermission = Translations$dialogs$noPermission$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$notAvailableOnPlatform$pt_BR notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$pt_BR.internal(
    _root,
  );
  @override
  late final Translations$dialogs$qr$pt_BR qr = Translations$dialogs$qr$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$quickActions$pt_BR quickActions = Translations$dialogs$quickActions$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$quickSaveNotice$pt_BR quickSaveNotice = Translations$dialogs$quickSaveNotice$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$quickSaveFromFavoritesNotice$pt_BR quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$pin$pt_BR pin = Translations$dialogs$pin$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$sendModeHelp$pt_BR sendModeHelp = Translations$dialogs$sendModeHelp$pt_BR.internal(_root);
  @override
  late final Translations$dialogs$zoom$pt_BR zoom = Translations$dialogs$zoom$pt_BR.internal(_root);
}

// Path: sanitization
class Translations$sanitization$pt_BR extends Translations$sanitization$en {
  Translations$sanitization$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'O nome do arquivo não pode estar vazio';
  @override
  String get invalid => 'O nome do arquivo contém caracteres inválidos';
}

// Path: tray
class Translations$tray$pt_BR extends Translations$tray$en {
  Translations$tray$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Sair do Kaze';
  @override
  String get closeWindows => 'Sair';
}

// Path: web
class Translations$web$pt_BR extends Translations$web$en {
  Translations$web$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Digite o PIN';
  @override
  String get invalidPin => 'PIN inválido';
  @override
  String get tooManyAttempts => 'Muitas tentativas';
  @override
  String get rejected => 'Recusado';
  @override
  String get files => 'Arquivos';
  @override
  String get fileName => 'Nome do arquivo';
  @override
  String get size => 'Tamanho';
}

// Path: assetPicker
class Translations$assetPicker$pt_BR extends Translations$assetPicker$en {
  Translations$assetPicker$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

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
  String get unSupportedAssetType => 'Tipo de arquivo incompatível.';
  @override
  String get unableToAccessAll => 'Não é possível acessar todos os arquivos do dispositivo';
  @override
  String get viewingLimitedAssetsTip => 'Só aparecem os arquivos e álbuns que o aplicativo pode acessar.';
  @override
  String get changeAccessibleLimitedAssets => 'Toque para mudar os arquivos disponíveis';
  @override
  String get accessAllTip =>
      'O aplicativo só pode acessar alguns arquivos. Nas configurações do sistema, permita que ele acesse todas as mídias do dispositivo.';
  @override
  String get goToSystemSettings => 'Abrir configurações do sistema';
  @override
  String get accessLimitedAssets => 'Continuar com acesso limitado';
  @override
  String get accessiblePathName => 'Arquivos acessíveis';
  @override
  String get sTypeAudioLabel => 'Áudio';
  @override
  String get sTypeImageLabel => 'Imagem';
  @override
  String get sTypeVideoLabel => 'Vídeo';
  @override
  String get sTypeOtherLabel => 'Outras mídias';
  @override
  String get sActionPlayHint => 'reproduzir';
  @override
  String get sActionPreviewHint => 'pré-visualizar';
  @override
  String get sActionSelectHint => 'selecionar';
  @override
  String get sActionSwitchPathLabel => 'mudar o caminho';
  @override
  String get sActionUseCameraHint => 'usar a câmera';
  @override
  String get sNameDurationLabel => 'duração';
  @override
  String get sUnitAssetCountLabel => 'contagem';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$pt_BR extends Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Porta:';
  @override
  String get alias => 'Nome do dispositivo:';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$pt_BR extends Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Perguntar sempre';
  @override
  String get favorites => 'Só favoritos';
  @override
  String get on => 'Todos os dispositivos';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$pt_BR extends Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Escolher conteúdo';
  @override
  String get contentHint => 'Arquivos, pastas, fotos ou texto';
  @override
  String get receiverOff => 'Recebimento desativado';
  @override
  String get stoppingReceiver => 'Desativando o recebimento';
  @override
  String get receiverInUse => 'Você pode mudar esta opção quando as transferências e o compartilhamento terminarem.';
  @override
  String get receiverChanged => 'O estado do recebimento mudou. Confira e tente de novo.';
  @override
  String get receiverStopFailed => 'Não foi possível confirmar se o recebimento foi desativado.';
  @override
  String selected({required Object n}) => 'Seleção: ${n}';
  @override
  String get clear => 'Limpar';
  @override
  String get cleared => 'Seleção limpa';
  @override
  String get undo => 'Desfazer';
  @override
  String get newDevice => 'Adicionar dispositivo';
  @override
  String get to => 'Enviar para';
  @override
  String several({required Object n}) => 'Enviar para ${n} dispositivos';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Procurar arquivos';
  @override
  String get browseHint => 'Selecione vários arquivos no seletor do sistema';
  @override
  String get folder => 'Escolher pasta';
  @override
  String get folderHint => 'Inclui os arquivos das subpastas';
  @override
  String get emptyFolder => 'Não há arquivos para enviar nesta pasta.';
  @override
  String get receive => 'Receber arquivos?';
}

// Path: sendTab.selection
class Translations$sendTab$selection$pt_BR extends Translations$sendTab$selection$en {
  Translations$sendTab$selection$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Pronto para enviar';
  @override
  String get empty => 'Nenhum item selecionado';
  @override
  String pasteHint({required Object shortcut}) => 'Pressione ${shortcut} para colar arquivos, imagens ou texto';
  @override
  String get remove => 'Remover da seleção';
  @override
  String get clear => 'Limpar seleção';
  @override
  String get title => 'Seleção';
  @override
  String files({required Object files}) => 'Arquivos selecionados: ${files}';
  @override
  String size({required Object size}) => 'Tamanho: ${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$pt_BR extends Translations$sendTab$picker$en {
  Translations$sendTab$picker$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Câmera';
  @override
  String get albums => 'Álbuns';
  @override
  String get images => 'Imagens';
  @override
  String get audio => 'Áudio';
  @override
  String get videos => 'Vídeos';
  @override
  String get otherFiles => 'Outros arquivos';
  @override
  String get file => 'Arquivo';
  @override
  String get folder => 'Pasta';
  @override
  String get media => 'Mídia';
  @override
  String get text => 'Texto';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Área de transferência';
}

// Path: sendTab.sendModes
class Translations$sendTab$sendModes$pt_BR extends Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Um destinatário';
  @override
  String get multiple => 'Vários destinatários';
  @override
  String get link => 'Compartilhar via link';
}

// Path: settingsTab.general
class Translations$settingsTab$general$pt_BR extends Translations$settingsTab$general$en {
  Translations$settingsTab$general$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geral';
  @override
  String get brightness => 'Tema';
  @override
  late final Translations$settingsTab$general$brightnessOptions$pt_BR brightnessOptions =
      Translations$settingsTab$general$brightnessOptions$pt_BR.internal(_root);
  @override
  String get color => 'Cor';
  @override
  late final Translations$settingsTab$general$colorOptions$pt_BR colorOptions = Translations$settingsTab$general$colorOptions$pt_BR.internal(_root);
  @override
  String get language => 'Idioma';
  @override
  late final Translations$settingsTab$general$languageOptions$pt_BR languageOptions = Translations$settingsTab$general$languageOptions$pt_BR.internal(
    _root,
  );
  @override
  String get saveWindowPlacement => 'Salvar a posição da janela ao sair';
  @override
  String get saveWindowPlacementWindows => 'Lembrar tamanho e posição da janela';
  @override
  String get alwaysOnTop => 'Sempre no topo';
  @override
  String get alwaysOnTopUnavailable => 'Não suportado no Wayland';
  @override
  String get minimizeToTray => 'Minimizar para a bandeja do sistema ou barra de menus ao fechar';
  @override
  String get launchAtStartup => 'Iniciar automaticamente após o login';
  @override
  String get launchMinimized => 'Iniciar com a janela oculta';
  @override
  String get showInContextMenu => 'Mostrar o Kaze nos menus do Explorador de Arquivos';
  @override
  String get contextMenuHint =>
      'Clique com o botão direito nos arquivos e escolha Enviar para → Kaze. Para receber em uma pasta, clique com o botão direito em uma área vazia dela.';
  @override
  String get softwareRendering => 'Renderização por software';
  @override
  String get softwareRenderingDescription =>
      'Use se a janela ficar em branco, apresentar falhas ou fechar ao iniciar. Entra em vigor após reiniciar.';
  @override
  String get animations => 'Animações';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$pt_BR extends Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recebimento';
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
  String get downloads => 'Downloads';
  @override
  String get saveToGallery => 'Salvar mídia na galeria';
  @override
  String get saveToHistory => 'Salvar no histórico';
  @override
  String get verifyChecksums => 'Conferir somas de verificação ao receber arquivos';
}

// Path: settingsTab.send
class Translations$settingsTab$send$pt_BR extends Translations$settingsTab$send$en {
  Translations$settingsTab$send$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Envio';
  @override
  String get shareViaLinkAutoAccept => 'Aceitar automaticamente solicitações de download ao compartilhar via link';
  @override
  String get createChecksums => 'Gerar somas de verificação ao enviar arquivos';
}

// Path: settingsTab.network
class Translations$settingsTab$network$pt_BR extends Translations$settingsTab$network$en {
  Translations$settingsTab$network$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rede';
  @override
  String get needRestart => 'Reinicie o recebimento para aplicar as alterações';
  @override
  String get server => 'Recebimento de arquivos';
  @override
  String get alias => 'Nome do dispositivo';
  @override
  String get deviceType => 'Tipo do dispositivo';
  @override
  late final Translations$settingsTab$network$deviceTypes$pt_BR deviceTypes = Translations$settingsTab$network$deviceTypes$pt_BR.internal(_root);
  @override
  String get deviceModel => 'Modelo do dispositivo';
  @override
  String get port => 'Porta';
  @override
  String get network => 'Rede';
  @override
  late final Translations$settingsTab$network$networkOptions$pt_BR networkOptions = Translations$settingsTab$network$networkOptions$pt_BR.internal(
    _root,
  );
  @override
  String get discoveryTimeout => 'Tempo limite de busca (ms)';
  @override
  String get invalidTimeout => 'Digite um número inteiro de milissegundos maior que zero.';
  @override
  String get useSystemName => 'Usar nome do sistema';
  @override
  String get generateRandomAlias => 'Gerar nome do dispositivo';
  @override
  String portWarning({required Object defaultPort}) =>
      'Se você usar uma porta personalizada, outros dispositivos talvez não encontrem este dispositivo. Porta padrão: ${defaultPort}.';
  @override
  String get encryption => 'Criptografia';
  @override
  String get multicastGroup => 'Endereço de multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Se você mudar o endereço de multicast, outros dispositivos talvez não encontrem este dispositivo. Endereço padrão: ${defaultMulticast}.';
}

// Path: settingsTab.other
class Translations$settingsTab$other$pt_BR extends Translations$settingsTab$other$en {
  Translations$settingsTab$other$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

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
  String get termsOfUse => 'Termos de uso';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$pt_BR extends Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Não foi possível concluir a ação. Confira suas permissões ou verifique as configurações do firewall manualmente.';
  @override
  String confirm({required Object port}) =>
      'Estas regras permitem conexões de entrada TCP e UDP na porta ${port} em todos os perfis de rede. O Windows pedirá permissão de administrador.';
  @override
  String get preview => 'Revisar comandos do firewall';
  @override
  String get symptom => 'Consigo enviar, mas não receber';
  @override
  String solution({required Object port}) => 'Verifique se o firewall permite que o Kaze receba conexões TCP e UDP na porta ${port}.';
  @override
  String get openFirewall => 'Abrir configurações do firewall';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$pt_BR extends Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Não encontro um dispositivo';
  @override
  String get solution =>
      'Conecte os dois dispositivos à mesma rede local. Compare a porta, o endereço de multicast e a criptografia. Você também pode se conectar por IP pela lista de dispositivos.';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$pt_BR extends Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Nenhum dispositivo consegue se conectar';
  @override
  String get solution =>
      'Confira se o recebimento está ativado nos dois dispositivos. Algumas redes de convidados isolam os dispositivos. Tente usar uma rede que permita a comunicação entre eles.';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$pt_BR extends Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Abrir arquivo';
  @override
  String get showInFolder => 'Mostrar na pasta';
  @override
  String get info => 'Informações';
  @override
  String get deleteFromHistory => 'Excluir do histórico';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$pt_BR extends Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nome';
  @override
  String get version => 'Versão';
  @override
  String protocol({required Object version}) => 'Protocolo v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$pt_BR extends Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Detalhes da conexão';
  @override
  String get copy => 'Copiar endereço e porta';
  @override
  String get encrypted => 'Conexão criptografada';
  @override
  String get unencrypted => 'Conexão sem criptografia';
  @override
  String get mixed => 'Alguns endereços usam conexões sem criptografia';
  @override
  String get unavailable => 'Nenhum endereço local disponível';
  @override
  String get you => 'Você';
  @override
  String get outgoing => 'Deste dispositivo';
  @override
  String get incoming => 'Do outro dispositivo';
  @override
  String get unreachable => 'Não foi possível conectar a nenhum endereço';
  @override
  String get works => 'Funciona';
  @override
  String get notTested => 'Não testado';
  @override
  String get failed => 'Falhou';
  @override
  String get notSeen => 'Não detectado';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$pt_BR extends Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Histórico de conexões';
  @override
  String get empty => 'Nenhuma conexão registrada até agora.';
  @override
  String get refresh => 'Atualizar histórico';
  @override
  String get copy => 'Copiar histórico de conexões';
  @override
  String outbound({required Object protocol, required Object host}) => 'Conexão de saída via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Falha ao conectar via ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Conexão de entrada via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Anúncio recebido (${host})';
}

// Path: progressPage.total
class Translations$progressPage$total$pt_BR extends Translations$progressPage$total$en {
  Translations$progressPage$total$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$progressPage$total$title$pt_BR title = Translations$progressPage$total$title$pt_BR.internal(_root);
  @override
  String count({required Object curr, required Object n}) => 'Arquivos: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Tamanho: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Velocidade: ${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$pt_BR extends Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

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
class Translations$whatsNewPage$changes$pt_BR extends Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$whatsNewPage$changes$v1_18_0$pt_BR v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$pt_BR.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$pt_BR extends Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Adicionar à seleção';
  @override
  String get content => 'O que você quer adicionar?';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$pt_BR extends Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Abrir arquivo';
  @override
  String get content => 'Você quer abrir o arquivo recebido?';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$pt_BR extends Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Conectar a um dispositivo';
  @override
  String get hashtag => 'Número do dispositivo';
  @override
  String get ip => 'Endereço IP';
  @override
  String get recentlyUsed => 'Usado recentemente: ';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$pt_BR extends Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interromper esta transferência?';
  @override
  String get content => 'Você precisará reenviar os arquivos que ainda não tiverem sido transferidos por completo.';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$pt_BR extends Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Não foi possível abrir o arquivo';
  @override
  String content({required Object file}) => 'Confira se o arquivo “${file}” foi movido, renomeado ou excluído.';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$pt_BR extends Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Criptografia desativada';
  @override
  String get content => 'Com a criptografia desativada, as transferências usam HTTP sem criptografia.';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$pt_BR extends Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$pt_BR extends Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoritos';
  @override
  String get noFavorites => 'Nenhum dispositivo favorito ainda.';
  @override
  String get addFavorite => 'Adicionar';
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$pt_BR extends Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Remover dos favoritos';
  @override
  String content({required Object name}) => 'Remover “${name}” dos favoritos?';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$pt_BR extends Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Este dispositivo já está nos favoritos. Salve para atualizar os dados dele.';
  @override
  String get titleAdd => 'Adicionar aos favoritos';
  @override
  String get titleEdit => 'Editar favorito';
  @override
  String get name => 'Nome do dispositivo';
  @override
  String get auto => '(auto.)';
  @override
  String get ip => 'Endereço IP';
  @override
  String get port => 'Porta';
  @override
  String get invalidPort => 'Digite um número inteiro entre 1 e 65535.';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$pt_BR extends Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informações do arquivo';
  @override
  String get fileName => 'Nome do arquivo:';
  @override
  String get path => 'Caminho:';
  @override
  String get size => 'Tamanho:';
  @override
  String get sender => 'Remetente:';
  @override
  String get time => 'Horário:';
}

// Path: dialogs.fileNameInput
class Translations$dialogs$fileNameInput$pt_BR extends Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renomear arquivo';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$pt_BR extends Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Limpar histórico';
  @override
  String get content => 'Você quer mesmo apagar todo o histórico?';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$pt_BR extends Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Não foi possível abrir as configurações. Verifique as permissões do Kaze manualmente.';
  @override
  String get title => 'Permitir acesso à rede local';
  @override
  String get description =>
      'Para encontrar dispositivos por perto e transferir arquivos, permita que o Kaze acesse a rede local nas configurações do sistema.';
  @override
  String get gotoSettings => 'Abrir configurações';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$pt_BR extends Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Digite a mensagem';
  @override
  String get multiline => 'Várias linhas';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$pt_BR extends Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nenhum arquivo selecionado';
  @override
  String get content => 'Selecione pelo menos um arquivo.';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$pt_BR extends Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sem permissão';
  @override
  String get content => 'Acesso negado. Confira as permissões do Kaze em Configurações.';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$pt_BR extends Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Não disponível';
  @override
  String get content => 'Este recurso só está disponível no:';
}

// Path: dialogs.qr
class Translations$dialogs$qr$pt_BR extends Translations$dialogs$qr$en {
  Translations$dialogs$qr$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Código QR';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$pt_BR extends Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renomear em lote';
  @override
  String get counter => 'Numeração';
  @override
  String get prefix => 'Prefixo do nome';
  @override
  String get padZero => 'Adicionar zeros à esquerda';
  @override
  String get sortBeforeCount => 'Ordenar por nome primeiro';
  @override
  String get random => 'Aleatório';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$pt_BR extends Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Qualquer pessoa nesta rede poderá enviar arquivos para você sem pedir permissão.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$pt_BR extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'O Kaze aceitará automaticamente os arquivos enviados por dispositivos nos seus favoritos.',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$pt_BR extends Translations$dialogs$pin$en {
  Translations$dialogs$pin$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Quem abrir o link de download precisará deste PIN.';
  @override
  String get receiveHint => 'Quem quiser enviar arquivos para este dispositivo precisará deste PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN incorreto. Tente de novo.';
  @override
  String get setTitle => 'Definir PIN';
  @override
  String get title => 'Digite o PIN';
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$pt_BR extends Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modos de envio';
  @override
  String get single => 'Envia para um dispositivo e limpa a seleção quando a transferência termina.';
  @override
  String get multiple => 'Mantém a seleção para você enviar os mesmos itens a outros dispositivos.';
  @override
  String get link => 'Compartilhe um link para que outra pessoa na mesma rede possa baixar os arquivos selecionados pelo navegador.';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$pt_BR extends Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ampliar link';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$pt_BR extends Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get dark => 'Escuro';
  @override
  String get light => 'Claro';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$pt_BR extends Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personalizado';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$pt_BR extends Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Sistema';
  @override
  String get search => 'Buscar idiomas';
  @override
  String get noResults => 'Nenhum idioma encontrado';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$pt_BR extends Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Celular';
  @override
  String get desktop => 'Computador';
  @override
  String get web => 'Navegador';
  @override
  String get headless => 'Linha de comando';
  @override
  String get server => 'Servidor';
}

// Path: settingsTab.network.networkOptions
class Translations$settingsTab$network$networkOptions$pt_BR extends Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Todas';
  @override
  String get filtered => 'Filtradas';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$pt_BR extends Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progresso total (${time})';
  @override
  String get finishedError => 'Concluído com erro';
  @override
  String get canceledSender => 'Cancelado pelo remetente';
  @override
  String get canceledReceiver => 'Cancelado pelo destinatário';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$pt_BR extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$pt_BR.internal(TranslationsPtBr root) : this._root = root, super.internal(root);

  final TranslationsPtBr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'A criptografia não retarda mais as transferências. Ela foi reativada neste dispositivo se você a desativou antes.',
    'Solicitações de favoritos agora são aceitas automaticamente. Isso está ativado por padrão e pode ser desativado nas configurações.',
    'No Android, as transferências continuam enquanto o aplicativo está em segundo plano ou a tela está desligada. No iOS, o aplicativo ainda deve permanecer em primeiro plano.',
  ];
}
