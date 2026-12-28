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
class TranslationsGa extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsGa({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ga,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ga>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsGa _root = this; // ignore: unused_field

  @override
  TranslationsGa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsGa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ga safety = _Translations$safety$ga._(_root);
  @override
  late final _Translations$failures$ga failures = _Translations$failures$ga._(_root);
  @override
  late final _Translations$general$ga general = _Translations$general$ga._(_root);
  @override
  late final _Translations$receiveTab$ga receiveTab = _Translations$receiveTab$ga._(_root);
  @override
  late final _Translations$favoriteDevices$ga favoriteDevices = _Translations$favoriteDevices$ga._(_root);
  @override
  late final _Translations$sendTab$ga sendTab = _Translations$sendTab$ga._(_root);
  @override
  late final _Translations$settingsTab$ga settingsTab = _Translations$settingsTab$ga._(_root);
  @override
  late final _Translations$troubleshootPage$ga troubleshootPage = _Translations$troubleshootPage$ga._(_root);
  @override
  late final _Translations$networkInterfacesPage$ga networkInterfacesPage = _Translations$networkInterfacesPage$ga._(_root);
  @override
  late final _Translations$receiveHistoryPage$ga receiveHistoryPage = _Translations$receiveHistoryPage$ga._(_root);
  @override
  late final _Translations$apkPickerPage$ga apkPickerPage = _Translations$apkPickerPage$ga._(_root);
  @override
  late final _Translations$deviceDetailsPage$ga deviceDetailsPage = _Translations$deviceDetailsPage$ga._(_root);
  @override
  late final _Translations$verifyPage$ga verifyPage = _Translations$verifyPage$ga._(_root);
  @override
  late final _Translations$receivePage$ga receivePage = _Translations$receivePage$ga._(_root);
  @override
  late final _Translations$receiveOptionsPage$ga receiveOptionsPage = _Translations$receiveOptionsPage$ga._(_root);
  @override
  late final _Translations$sendPage$ga sendPage = _Translations$sendPage$ga._(_root);
  @override
  late final _Translations$progressPage$ga progressPage = _Translations$progressPage$ga._(_root);
  @override
  late final _Translations$webSharePage$ga webSharePage = _Translations$webSharePage$ga._(_root);
  @override
  late final _Translations$webReceivePage$ga webReceivePage = _Translations$webReceivePage$ga._(_root);
  @override
  late final _Translations$aboutPage$ga aboutPage = _Translations$aboutPage$ga._(_root);
  @override
  late final _Translations$donationPage$ga donationPage = _Translations$donationPage$ga._(_root);
  @override
  late final _Translations$diagnostics$ga diagnostics = _Translations$diagnostics$ga._(_root);
  @override
  late final _Translations$changelogPage$ga changelogPage = _Translations$changelogPage$ga._(_root);
  @override
  late final _Translations$whatsNewPage$ga whatsNewPage = _Translations$whatsNewPage$ga._(_root);
  @override
  late final _Translations$aliasGenerator$ga aliasGenerator = _Translations$aliasGenerator$ga._(_root);
  @override
  late final _Translations$dialogs$ga dialogs = _Translations$dialogs$ga._(_root);
  @override
  late final _Translations$sanitization$ga sanitization = _Translations$sanitization$ga._(_root);
  @override
  late final _Translations$tray$ga tray = _Translations$tray$ga._(_root);
  @override
  late final _Translations$web$ga web = _Translations$web$ga._(_root);
  @override
  late final _Translations$assetPicker$ga assetPicker = _Translations$assetPicker$ga._(_root);
}

// Path: safety
class _Translations$safety$ga extends Translations$safety$en {
  _Translations$safety$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Gléas gan fíorú';
  @override
  String get review => 'Seiceáil an fhoinse sula nglacann tú leis';
  @override
  String get manual => 'Oscail sa bhainisteoir comhad é';
  @override
  String get manualHint => 'Shábháil Kaze an comhad ach ní osclóidh sé é. Seiceáil ainm agus foinse an chomhaid sula n-osclaíonn tú é.';
}

// Path: failures
class _Translations$failures$ga extends Translations$failures$en {
  _Translations$failures$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Níorbh fhéidir an stair a nuashonrú. Bain triail eile as.';
  @override
  String get deviceName => 'Níorbh fhéidir ainm an ghléis a fháil. Cuir ainm isteach nó gin ceann.';
  @override
  String get setting => 'Níorbh fhéidir an socrú seo a shábháil. Bain triail eile as.';
  @override
  String get pinLimit => 'Iarr ar an bhfaighteoir an UAP a sheiceáil agus glacadh comhad a atosú sula seolann tú arís.';
  @override
  String get clipboardRead => 'Níorbh fhéidir an ghearrthaisce a léamh. Cóipeáil an mhír arís agus bain triail eile as.';
  @override
  String get clipboardWrite => 'Níorbh fhéidir an ghearrthaisce a nuashonrú';
  @override
  String get clipboardWriteHint => 'Fuarthas an t-ábhar in Kaze. Cóipeáil ó scáileán an aistrithe é.';
  @override
  String get clipboardRevoked => 'Tá sioncronú na gearrthaisce múchta don ghléas seo. Tosaigh aistriú nua chun seoladh mar is gnách.';
  @override
  String get clipboardMissing => 'Níl ceann de na comhaid a chóipeáil tú ar fáil a thuilleadh. Cóipeáil arís é.';
  @override
  String get unreachable => 'Ní féidir ceangal le gléas an fhaighteora';
  @override
  String get unreachableHint => 'Ceangail an dá ghléas leis an líonra céanna. Oscail Kaze ar an ngléas eile agus cuir glacadh comhad ar siúl.';
  @override
  String get address => 'Ní féidir ceangal leis an ngléas seo';
  @override
  String get addressHint => 'Seiceáil an seoladh agus an port. Cinntigh go bhfuil an gléas eile réidh le comhaid a fháil.';
  @override
  String get localAddress => 'Is leis an ngléas seo an seoladh';
  @override
  String get localAddressHint => 'Cuir isteach seoladh an ghléis ar mhaith leat ceangal leis.';
  @override
  String get identity => 'Níorbh fhéidir an gléas seo a fhíorú';
  @override
  String get identityHint => 'Cuir sonraí an ghléis i gcomparáid le sonraí an duine eile agus roghnaigh an gléas arís.';
  @override
  String get timeout => 'Chuaigh an ceangal thar am';
  @override
  String get timeoutHint => 'Seiceáil an ceangal ar an dá ghléas agus bain triail eile as.';
  @override
  String get interrupted => 'Briseadh an t-aistriú';
  @override
  String get interruptedHint =>
      'Seiceáil cé na comhaid a tháinig. Nuair a bheidh an ceangal ar ais, is féidir leis an seoltóir na comhaid atá ar iarraidh a sheoladh arís.';
  @override
  String get busy => 'Tá an t-aistriú deireanach ag críochnú';
  @override
  String get busyHint => 'Bain triail eile as ar ball.';
  @override
  String get expired => 'Chuaigh an t-iarratas in éag';
  @override
  String get expiredHint => 'Iarr ar an seoltóir na comhaid a sheoladh arís.';
  @override
  String get checksum => 'Theip ar fhíorú an chomhaid';
  @override
  String get checksumHint => 'Ní hionann na sonraí a fuarthas agus an comhad bunaidh. Bain triail eile as an aistriú.';
  @override
  String get storage => 'Níl go leor spáis ann';
  @override
  String get storageHint => 'Cuir spás ar fáil nó roghnaigh fillteán eile. Ansin iarr ar an seoltóir na comhaid atá ar iarraidh a sheoladh arís.';
  @override
  String get save => 'Níorbh fhéidir an comhad a shábháil';
  @override
  String get saveHint => 'Seiceáil an spriocfhillteán agus na ceadanna scríofa, ansin iarr ar an seoltóir triail eile a bhaint as.';
  @override
  String get unreadable => 'Ní féidir an comhad a léamh';
  @override
  String get unreadableHint => 'Seiceáil go bhfuil an comhad ann fós agus roghnaigh arís é.';
  @override
  String get send => 'Níor críochnaíodh an seoladh';
  @override
  String get sendHint => 'Seiceáil na comhaid roghnaithe agus gléas an fhaighteora. Bain triail eile as ansin.';
  @override
  String get receive => 'Níor críochnaíodh glacadh na gcomhad';
  @override
  String get receiveHint => 'Seiceáil an spriocfhillteán agus an líonra, ansin iarr ar an seoltóir triail eile a bhaint as.';
  @override
  String get notSent => 'Níor seoladh';
  @override
  String get notReceived => 'Ní bhfuarthas';
  @override
  String get unconfirmed => 'Níorbh fhéidir seachadadh a dheimhniú';
  @override
  String get unconfirmedHint => 'Seiceáil ar ghléas an fhaighteora ar tháinig na comhaid sula seolann tú arís iad.';
  @override
  String get startup => 'Níorbh fhéidir Kaze a thosú';
  @override
  String get startupHint => 'Dún Kaze agus oscail arís é.';
  @override
  String get receiver => 'Níorbh fhéidir glacadh comhad a thosú. Seiceáil socruithe an líonra agus an phoirt agus bain triail eile as.';
  @override
  String get folder => 'Níorbh fhéidir an fillteán a oscailt. Seiceáil go bhfuil sé ann fós.';
  @override
  String get gallery => 'Níorbh fhéidir do ghrianghraif a oscailt. Oscail aip an ghailearaí chun na míreanna sábháilte a fheiceáil.';
  @override
  String get destination => 'Ní féidir sábháil san fhillteán seo. Roghnaigh ceann eile.';
  @override
  String get copy => 'Níorbh fhéidir cóipeáil chuig an ngearrthaisce. Bain triail eile as.';
  @override
  String get openLink => 'Níorbh fhéidir an nasc a oscailt. Seiceáil an seoladh nó greamaigh i do bhrabhsálaí é.';
  @override
  String get logs => 'Níorbh fhéidir stair na nasc a lódáil';
  @override
  String get refreshLogs => 'Theip ar an athnuachan. Tá na taifid roimhe seo fós ar taispeáint.';
  @override
  String get shareLink => 'Seiceáil an líonra agus cinntigh go bhfuil glacadh comhad ar siúl. Bain triail eile as ansin.';
  @override
  String get share => 'Níorbh fhéidir na míreanna seo a roinnt. Roghnaigh na comhaid nó an gléas arís.';
  @override
  String get favorite => 'Níorbh fhéidir na ceanáin a nuashonrú. Bain triail eile as.';
  @override
  String get nickname => 'Níorbh fhéidir an leasainm a shábháil. Bain triail eile as.';
  @override
  String get summary => 'Aistriú neamhiomlán';
}

// Path: general
class _Translations$general$ga extends Translations$general$en {
  _Translations$general$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Glac';
  @override
  String get accepted => 'Glactha';
  @override
  String get add => 'Cuir leis';
  @override
  String get advanced => 'Casta';
  @override
  String get cancel => 'Cealaigh';
  @override
  String get close => 'Dún';
  @override
  String get confirm => 'Deimhnigh';
  @override
  String get continueStr => 'Lean ar aghaidh';
  @override
  String get copy => 'Cóipeáil';
  @override
  String get copiedToClipboard => 'Cóipeáilte chuig an ngearrthaisce';
  @override
  String get decline => 'Diúltaigh';
  @override
  String get done => 'Déanta';
  @override
  String get delete => 'Scrios';
  @override
  String get edit => 'Cuir in eagar';
  @override
  String get error => 'Earráid';
  @override
  String get example => 'Sampla';
  @override
  String get files => 'Comhaid';
  @override
  String get finished => 'Críochnaithe';
  @override
  String get hide => 'Folaigh';
  @override
  String get off => 'As';
  @override
  String get offline => 'As líne';
  @override
  String get on => 'Ar';
  @override
  String get online => 'Ar líne';
  @override
  String get open => 'Oscail';
  @override
  String get queue => 'Scuaine';
  @override
  String get quickSave => 'Sábháil uathoibríoch';
  @override
  String get quickSaveFromFavorites => 'Sábháil go huathoibríoch ó cheanáin';
  @override
  String get renamed => 'Athainmnithe';
  @override
  String get reset => 'Cealaigh na hathruithe';
  @override
  String get restart => 'Atosaigh';
  @override
  String get settings => 'Socruithe';
  @override
  String get skipped => 'Scipeáilte';
  @override
  String get start => 'Tosaigh';
  @override
  String get stop => 'Stad';
  @override
  String get save => 'Sábháil';
  @override
  String get unchanged => 'Gan athrú';
  @override
  String get unknown => 'Anaithnid';
  @override
  String get noItemInClipboard => 'Tá an ghearrthaisce folamh.';
}

// Path: receiveTab
class _Translations$receiveTab$ga extends Translations$receiveTab$en {
  _Translations$receiveTab$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faigh';
  @override
  late final _Translations$receiveTab$infoBox$ga infoBox = _Translations$receiveTab$infoBox$ga._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ga quickSave = _Translations$receiveTab$quickSave$ga._(_root);
  @override
  String get link => 'Faigh trí nasc';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ga extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Ceanáin';
  @override
  String get other => 'Gléasanna eile';
  @override
  String get missing => 'Níor aimsíodh é';
  @override
  String offlineGroup({required Object n}) => 'Ceanáin nach bhfuil ar fáil (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Theip ar an gceangal le gléasanna (${n})';
  @override
  String get reconnect => 'Athcheangail';
  @override
  String get refresh => 'Cuardaigh arís na ceanáin nach bhfuil ar fáil';
  @override
  String get remembered => 'Roghnófar an gléas arís nuair a athcheanglóidh sé';
  @override
  String get connect => 'Ceangail';
  @override
  String get save => 'Cuir leis na ceanáin freisin';
  @override
  String get update => 'Nuashonraigh agus roghnaigh';
  @override
  String get removeFavorite => 'Bain de na ceanáin';
  @override
  String get ipRequired => 'Iontráil seoladh IP.';
  @override
  String get sticky => 'Nuair a athcheanglaíonn tú, seiceálann Kaze gurb é an gléas céanna é, fiú má tá an seoladh athraithe.';
  @override
  String get fullAddress => 'Iontráil an seoladh IP iomlán';
  @override
  String get shortAddress => 'Iontráil an uimhir dheireanach amháin';
  @override
  String get editAddress => 'Cuir an seoladh in eagar';
  @override
  String get saveAndSelect => 'Sábháil agus roghnaigh';
  @override
  String get check => 'Seiceáil an gléas';
  @override
  String get checkHint => 'Seiceáil an t-ainm agus an seoladh sula gcuirfidh tú an gléas leis na ceanáin.';
  @override
  String get updateHint => 'Tá an gléas seo sna ceanáin cheana. Coinneofar an leasainm nuair a nuashonróidh tú an seoladh.';
}

// Path: sendTab
class _Translations$sendTab$ga extends Translations$sendTab$en {
  _Translations$sendTab$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Níl dóthain spáis ann chun na míreanna seo a chur leis. Cuir spás ar fáil ar an ngléas agus bain triail eile as.';
  @override
  String get readFailed => 'Níorbh fhéidir na míreanna roghnaithe a léamh. Seiceáil go bhfuil siad ar fáil fós agus roghnaigh arís iad.';
  @override
  String get mediaFailed => 'Níorbh fhéidir an leabharlann grianghraf a oscailt. Bain triail eile as nó roghnaigh comhad.';
  @override
  late final _Translations$sendTab$mobile$ga mobile = _Translations$sendTab$mobile$ga._(_root);
  @override
  String get ready => 'Réidh le glacadh';
  @override
  String get startingReceiver => 'Glacadh comhad á thosú';
  @override
  String get replaceContent => 'Athraigh an roghnú';
  @override
  String get dropToReplace => 'Scaoil anseo in áit an roghnúcháin reatha';
  @override
  String get noDevices => 'Níor aimsíodh gléasanna in aice láimhe';
  @override
  String get chooseDevice => 'Roghnaigh gléas';
  @override
  String get connectByIp => 'Ceangail le IP';
  @override
  String get preparingShare => 'Míreanna comhroinnte á n-ullmhú';
  @override
  String get connecting => 'Ag ceangal leis an ngléas';
  @override
  String get scanning => 'Gléasanna in aice láimhe á lorg…';
  @override
  String get discoveryHint => 'Ceangail an dá ghléas leis an líonra céanna agus oscail Kaze ar an ngléas eile.';
  @override
  String sendTo({required Object device}) => 'Seol chuig ${device}';
  @override
  String get ipSuffix => 'An t-ochtán deireanach';
  @override
  String get dropHere => 'Scaoil comhaid nó fillteáin anseo';
  @override
  String get selectFiles => 'Roghnaigh comhaid';
  @override
  String get receiveHere => 'Faigh an chéad bhaisc eile anseo';
  @override
  String get currentBatch => 'An méid is déanaí a fuarthas';
  @override
  String get nextBatch => 'Sábhálfar an chéad bhaisc eile anseo';
  @override
  String get restoreFolder => 'Úsáid an fillteán réamhshocraithe';
  @override
  String get invalidFolder => 'Roghnaigh fillteán amháin atá ann cheana don chéad aistriú eile.';
  @override
  String get shareFailed => 'Níorbh fhéidir cuid de na comhaid chomhroinnte a oscailt. Roghnaigh arís in Kaze iad.';
  @override
  String get pickerFailed => 'Níorbh fhéidir roghnóir an chórais a oscailt. Bain triail as na comhaid a roinnt le Kaze ón mbainisteoir comhad.';
  @override
  String get unreadableSelection => 'Níorbh fhéidir cuid de na comhaid a léamh. Roghnaigh arís iad.';
  @override
  String get cameraFailed => 'Níorbh fhéidir grianghraf a thógáil. Bain triail eile as nó roghnaigh ceann ó Albaim.';
  @override
  String get transfers => 'Aistrithe';
  @override
  String get chooseContent => 'Roghnaigh a bhfuil le seoladh';
  @override
  String get transfer => 'Aistriú';
  @override
  String get attribution => 'Tá Kaze bunaithe ar LocalSend. Déanann Cedarflake cothabháil neamhspleách air.';
  @override
  String get title => 'Seol';
  @override
  late final _Translations$sendTab$selection$ga selection = _Translations$sendTab$selection$ga._(_root);
  @override
  late final _Translations$sendTab$picker$ga picker = _Translations$sendTab$picker$ga._(_root);
  @override
  String get shareIntentInfo => 'Is féidir comhaid a roghnú le “Comhroinn” ar do ghuthán freisin.';
  @override
  String get nearbyDevices => 'Gléasanna in aice láimhe';
  @override
  String get thisDevice => 'An gléas seo';
  @override
  String get scan => 'Cuardaigh gléasanna';
  @override
  String get manualSending => 'Seoladh de láimh';
  @override
  String get sendMode => 'Mód seolta';
  @override
  late final _Translations$sendTab$sendModes$ga sendModes = _Translations$sendTab$sendModes$ga._(_root);
  @override
  String get sendModeHelp => 'Míniú';
  @override
  String get help => 'Cinntigh go bhfuil an dá ghléas ar an líonra céanna.';
  @override
  String get placeItems => 'Scaoil na míreanna atá le roinnt anseo.';
}

// Path: settingsTab
class _Translations$settingsTab$ga extends Translations$settingsTab$en {
  _Translations$settingsTab$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Socruithe';
  @override
  late final _Translations$settingsTab$general$ga general = _Translations$settingsTab$general$ga._(_root);
  @override
  late final _Translations$settingsTab$receive$ga receive = _Translations$settingsTab$receive$ga._(_root);
  @override
  late final _Translations$settingsTab$send$ga send = _Translations$settingsTab$send$ga._(_root);
  @override
  late final _Translations$settingsTab$network$ga network = _Translations$settingsTab$network$ga._(_root);
  @override
  late final _Translations$settingsTab$other$ga other = _Translations$settingsTab$other$ga._(_root);
  @override
  String get advancedSettings => 'Socruithe ardleibhéil';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ga extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fabhtcheartú';
  @override
  String get subTitle => 'Cuir na socruithe seo ar an dá ghléas i gcomparáid lena chéile.';
  @override
  String get solution => 'Réiteach';
  @override
  String get fixButton => 'Ceadaigh ceangail isteach';
  @override
  late final _Translations$troubleshootPage$firewall$ga firewall = _Translations$troubleshootPage$firewall$ga._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ga noDiscovery = _Translations$troubleshootPage$noDiscovery$ga._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ga noConnection = _Translations$troubleshootPage$noConnection$ga._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ga extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Comhéadain líonra';
  @override
  String get info =>
      'Úsáideann Kaze gach líonra atá ar fáil de réir réamhshocraithe. Roghnaigh na líonraí le fágáil ar lár, ansin atosaigh glacadh comhad chun na hathruithe a chur i bhfeidhm.';
  @override
  String get preview => 'Réamhamharc';
  @override
  String get whitelist => 'Líonraí ceadaithe';
  @override
  String get blacklist => 'Líonraí bactha';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ga extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Críochnaithe i bpáirt';
  @override
  String get timedOut => 'Thar am';
  @override
  String get declined => 'Diúltaithe';
  @override
  String get withdrawn => 'Tarraingthe siar';
  @override
  String get canceled => 'Cealaithe';
  @override
  String get failed => 'Teipthe';
  @override
  String get clipboardFile => 'Comhad ón ngearrthaisce';
  @override
  String get clipboardExpired => 'Comhad ón ngearrthaisce imithe in éag';
  @override
  String get earlier => 'Taifid níos sine';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    n,
    one: '${n} mhír',
    two: '${n} mhír',
    few: '${n} mhír',
    many: '${n} mír',
    other: '${n} mír',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    n,
    one: '${n} aistriú',
    two: '${n} aistriú',
    few: '${n} aistriú',
    many: '${n} n-aistriú',
    other: '${n} aistriú',
  );
  @override
  String get title => 'Stair';
  @override
  String get openFolder => 'Oscail fillteán';
  @override
  String get deleteHistory => 'Glan an stair';
  @override
  String get empty => 'Gan aon aistrithe fós';
  @override
  String get hint => 'Feicfidh tú anseo na comhaid agus na teachtaireachtaí a sheolann tú agus a fhaigheann tú.';
  @override
  String get disabledHint => 'Cuir “Sábháil sa stair” ar siúl sna socruithe chun taifead a choinneáil d’aistrithe nua.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ga entryActions = _Translations$receiveHistoryPage$entryActions$ga._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ga extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aipeanna (APK)';
  @override
  String get excludeSystemApps => 'Fág aipeanna córais ar lár';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Fág aipeanna nach féidir a thosú ar lár';
  @override
  String get filters => 'Scag aipeanna';
  @override
  String get noResults => 'Níor aimsíodh aon aip a oireann don chuardach';
  @override
  String get loadFailed => 'Níorbh fhéidir na haipeanna a lódáil';
  @override
  String apps({required Object n}) => 'Aipeanna: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ga extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sioncronaigh an ghearrthaisce';
  @override
  String get clipboardSyncHint =>
      'Má cheadaíonn an dá ghléas é, cuirtear an t-ábhar a sheolann tú ó “Gearrthaisce” in áit ábhar ghearrthaisce an ghléis eile. Coinníonn Kaze na comhaid ar feadh 24 uair an chloig.';
  @override
  String get clipboardNotSaved => 'Níorbh fhéidir an socrú a shábháil. Tá sioncronú múchta.';
  @override
  String get clipboardRevokePending => 'Tá sioncronú múchta faoi láthair. Déan iarracht an socrú a shábháil arís sula n-atosaíonn tú Kaze.';
  @override
  String get clipboardUnavailable => 'Teastaíonn ceangal criptithe a bhfuil a chéannacht fíoraithe.';
  @override
  String get title => 'Sonraí an ghléis';
  @override
  String get nickname => 'Leasainm';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Ní fheictear é ach ar an ngléas seo. Fág bán é chun ainm an ghléis a úsáid.';
  @override
  String get favorite => 'Ceanán';
  @override
  String get verify => 'Fíoraigh an gléas';
  @override
  String get verifyHint => 'Seiceáil go bhfuil na deilbhíní nó na méarloirg mar an gcéanna ar an dá ghléas.';
  @override
  late final _Translations$deviceDetailsPage$info$ga info = _Translations$deviceDetailsPage$info$ga._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ga channels = _Translations$deviceDetailsPage$channels$ga._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ga logs = _Translations$deviceDetailsPage$logs$ga._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ga extends Translations$verifyPage$en {
  _Translations$verifyPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fíoraigh';
  @override
  String get icons => 'Deilbhíní';
  @override
  String get text => 'Téacs';
  @override
  String get question => 'An bhfuil sé mar an gcéanna ar an ngléas eile?';
}

// Path: receivePage
class _Translations$receivePage$ga extends Translations$receivePage$en {
  _Translations$receivePage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Níorbh fhéidir a dheimhniú go bhfuarthas na comhaid. Atosaigh glacadh comhad agus iarr ar an seoltóir triail eile a bhaint as.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    n,
    one: 'ag iarraidh ${n} chomhad a sheoladh chugat',
    two: 'ag iarraidh ${n} chomhad a sheoladh chugat',
    few: 'ag iarraidh ${n} chomhad a sheoladh chugat',
    many: 'ag iarraidh ${n} gcomhad a sheoladh chugat',
    other: 'ag iarraidh ${n} comhad a sheoladh chugat',
  );
  @override
  String get subTitleMessage => 'seoladh teachtaireacht chugat:';
  @override
  String get subTitleLink => 'seoladh nasc chugat:';
  @override
  String get canceled => 'Tá an t-iarratas curtha ar ceal ag an seoltóir.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ga extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Ná faigh';
  @override
  String selected({required Object selected, required Object total}) => '${selected} as ${total} roghnaithe';
  @override
  String get title => 'Roghanna glactha';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Fillteán na haipe';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Múchadh go huathoibríoch é toisc go bhfuil fillteáin san áireamh.';
}

// Path: sendPage
class _Translations$sendPage$ga extends Translations$sendPage$en {
  _Translations$sendPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Suim sheiceála á ríomh (${curr} / ${n})';
  @override
  String get waiting => 'Ag fanacht leis an bhfaighteoir';
  @override
  String get rejected => 'Dhiúltaigh an faighteoir don iarratas.';
  @override
  String get tooManyAttempts => 'An iomarca iarrachtaí ar an UAP';
  @override
  String get busy => 'Tá an faighteoir gnóthach le hiarratas eile.';
}

// Path: progressPage
class _Translations$progressPage$ga extends Translations$progressPage$en {
  _Translations$progressPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Comhaid faighte';
  @override
  String get sent => 'Comhaid seolta';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    n,
    one: '${n} chomhad',
    two: '${n} chomhad',
    few: '${n} chomhad',
    many: '${n} gcomhad',
    other: '${n} comhad',
  );
  @override
  String get retry => 'Bain triail eile as';
  @override
  String get titleSending => 'Ag seoladh comhad';
  @override
  String get titleReceiving => 'Ag fáil comhad';
  @override
  String get savedToGallery => 'Sábháilte i nGrianghraif';
  @override
  late final _Translations$progressPage$total$ga total = _Translations$progressPage$total$ga._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ga remainingTime = _Translations$progressPage$remainingTime$ga._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ga extends Translations$webSharePage$en {
  _Translations$webSharePage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Comhroinn trí nasc';
  @override
  String get loading => 'Nasc íoslódála á ullmhú';
  @override
  String get stopping => 'Comhroinnt trí nasc á stopadh';
  @override
  String get error => 'Níorbh fhéidir an nasc íoslódála a ullmhú';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    n,
    one: 'Oscail an nasc seo i do bhrabhsálaí',
    two: 'Oscail ceann den dá nasc seo i do bhrabhsálaí',
    few: 'Oscail ceann de na naisc seo i do bhrabhsálaí',
    many: 'Oscail ceann de na naisc seo i do bhrabhsálaí',
    other: 'Oscail ceann de na naisc seo i do bhrabhsálaí',
  );
  @override
  String get requests => 'Iarratais';
  @override
  String get noRequests => 'Níl aon iarratais ann fós.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Glac le hiarratais go huathoibríoch';
  @override
  String get requirePin => 'Éiligh UAP';
  @override
  String pinHint({required Object pin}) => 'Is é “${pin}” an UAP';
  @override
  String get encryptionHint => 'Úsáideann Kaze deimhniú féinsínithe. Seans go n-iarrfaidh do bhrabhsálaí ort é a dheimhniú.';
  @override
  String pendingRequests({required Object n}) => 'Iarratais ar feitheamh: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ga extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faigh trí nasc';
}

// Path: aboutPage
class _Translations$aboutPage$ga extends Translations$aboutPage$en {
  _Translations$aboutPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Maidir le Kaze';
  @override
  List<String> get description => [
    'Le Kaze is féidir comhaid, fillteáin agus téacs a sheoladh idir gléasanna ar an líonra áitiúil céanna. Níl cuntas ná ceangal idirlín ag teastáil.',
  ];
  @override
  String get author => 'Údar';
  @override
  String get contributors => 'Rannpháirtithe';
  @override
  String get packagers => 'Pacálaithe';
  @override
  String get translators => 'Aistritheoirí';
  @override
  String get licenses => 'Ceadúnais foinse oscailte';
  @override
  String get diagnostics => 'Diagnóisic';
  @override
  String get project => 'Kaze ar GitHub';
  @override
  String get credits => 'Creidiúintí LocalSend';
}

// Path: donationPage
class _Translations$donationPage$ga extends Translations$donationPage$en {
  _Translations$donationPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tabhair síntiús';
  @override
  String get info =>
      'Tá LocalSend saor in aisce, foinse oscailte agus gan aon fhógraí. Más maith leat an aip, is féidir leat tacú leis an bhforbairt le síntiús.';
  @override
  String donate({required Object amount}) => 'Tabhair síntiús ${amount}';
  @override
  String get thanks => 'Go raibh míle maith agat!';
  @override
  String get restore => 'Athchóirigh an ceannachán';
}

// Path: diagnostics
class _Translations$diagnostics$ga extends Translations$diagnostics$en {
  _Translations$diagnostics$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Mód dífhabhtaithe';
  @override
  String get portableMode => 'Mód iniompartha';
  @override
  String get executable => 'Conair an chomhaid inrite';
  @override
  String get workingDirectory => 'Comhadlann oibre';
  @override
  String get settingsPath => 'Comhad socruithe';
  @override
  String get arguments => 'Argóintí tosaithe';
  @override
  String get discovery => 'Aimsiú gléasanna';
  @override
  String get httpLogs => 'Logaí HTTP';
  @override
  String get copyLogs => 'Cóipeáil gach loga';
  @override
  String get clearLogs => 'Glan na logaí';
  @override
  String get clearSettings => 'Glan na socruithe';
  @override
  String get clearWarning => 'Scriosfar do shainroghanna, do rogha gléasanna, do stair agus aitheantas an ghléis. Atosaigh Kaze ina dhiaidh sin.';
  @override
  String get resetIdentity => 'Athshocraigh aitheantas an ghléis';
  @override
  String get resetWarning => 'Cruthóidh Kaze aitheantas nua don ghléas seo. Beidh ar na gléasanna eile é a fhíorú arís.';
  @override
  String get fingerprint => 'Méarlorg an teastais (SHA-256)';
  @override
  String get certificate => 'Teastas';
  @override
  String get publicKey => 'Eochair phoiblí';
}

// Path: changelogPage
class _Translations$changelogPage$ga extends Translations$changelogPage$en {
  _Translations$changelogPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Níorbh fhéidir loga na n-athruithe a lódáil.';
  @override
  String get translation => 'Aistriúchán';
  @override
  String get mobile => 'Gléasanna soghluaiste';
  @override
  String get desktop => 'Ríomhairí';
  @override
  String get breaking => 'Athrú nach bhfuil comhoiriúnach le leaganacha roimhe seo';
  @override
  String get other => 'Athruithe eile';
  @override
  String get fixes => 'Ceartúcháin';
  @override
  String get performance => 'Feidhmíocht';
  @override
  String get security => 'Slándáil';
  @override
  String get features => 'Gnéithe nua';
  @override
  String get title => 'Loga na n-athruithe';
  @override
  String get preview => 'Réamhamharc ar Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Roghnaigh fillteán i dTaiscéalaí na gComhad don chéad bhaisc comhad eile a gheobhaidh tú.',
      'Comhroinn ó aip Android nó roghnaigh comhaid in Kaze agus seol chuig roinnt gléasanna iad.',
      'Coinníonn Kaze am an athraithe bhunaidh ar an gcomhad má thacaíonn an fhoinse agus an ceann scríbe leis.',
    ],
    '0.1.0-beta.1': [
      'Bíonn na gléasanna is ansa leat le feiceáil fiú agus iad as líne. Ní fhaigheann ach na gléasanna roghnaithe atá ar líne na comhaid.',
      'Agus tú ag ceangal le seoladh IP, roghnaigh an réalta chun an gléas a sheiceáil agus a chur le do rogha gléasanna.',
      'Ar fhón nó ar tháibléad, tapáil an tsaighead in aice leis an bhfaighteoir chun gléas a athrú gan do rogha comhad a chailleadh.',
      'Mura féidir le Kaze cuid de na comhaid chomhroinnte a oscailt, cuirfidh sé ar an eolas thú. Beidh an chuid eile réidh le seoladh.',
    ],
    '0.1.0-alpha.8': [
      'Ar do ghuthán, tapáil deilbhín an ghléis ag barr an scáileáin chun sonraí an líonra a fheiceáil nó glacadh comhad a chur ar siúl nó a mhúchadh.',
      'Ar an dá ghléas, oscail sonraí an ghléis eile agus cuir “Sioncronaigh an ghearrthaisce” ar siúl. Seol téacs nó comhaid a dtacaítear leo ó “Gearrthaisce”, ansin greamaigh ar an ngléas eile iad. Ní sheoltar rud ar bith nuair nach ndéanann tú ach é a chóipeáil.',
      'Ar Windows, is féidir an fillteán don chéad bhaisc eile a sheiceáil nó an rogha a chealú sa roghchlár glactha. Ní athraíonn an fillteán réamhshocraithe.',
      'Oscail aistriú sa stair le fáil amach cé na comhaid a tháinig, fiú má cealaíodh an t-aistriú nó mura bhfuarthas ach cuid den bhaisc.',
      'Má theipeann ar aistriú, míníonn Kaze cad a tharla agus cad is féidir leat a dhéanamh ina dhiaidh sin.',
      'Íoslódáil Kaze CLI mar uirlis neamhspleách do Windows, macOS nó Linux chun comhaid, fillteáin agus téacs a sheoladh ón teirminéal.',
    ],
    '0.1.0-alpha.7': [
      'Ar tháibléad le pána amháin, roghnaigh comhaid agus meáin os cionn liosta na ngléasanna. Feictear na gléasanna in aice láimhe faoi na rialtáin a luaithe a aimsítear iad.',
      'I leagan amach dhá phána, tapáil ró an ghléis chun é a roghnú. Úsáid an réalta le haghaidh ceanán agus an cnaipe eolais chun na sonraí a fheiceáil.',
      'Ar tháibléad le dhá phána, tapáil “Seol” gan gléas a roghnú chun painéal na bhfaighteoirí a oscailt. Roghnaigh gléas amháin nó níos mó, nó dún an painéal chun an dréacht a choinneáil.',
      'Coinnítear na comhaid agus na faighteoirí a roghnaigh tú nuair a chasann tú an táibléad, fiú agus na ceanáin ar oscailt.',
    ],
    '0.1.0-alpha.6': [
      'Cliceáil “Seol” ar do ríomhaire chun gléas amháin nó níos mó a roghnú. Tosaíonn an t-aistriú láithreach má tá gléasanna roghnaithe agat cheana. Cuimhníonn Kaze ar do rogha don chéad bhaisc eile.',
      'Cliceáil ró an ghléis ar an ríomhaire chun é a roghnú. Ní athraíonn an roghnú nuair a úsáideann tú an réalta nó an cnaipe eolais.',
      'Úsáidtear na trasdulta céanna i sonraí an ghléis, sa stair agus sna socruithe. Cloítear le socrú an chórais chun gluaiseacht a laghdú.',
      'Lean dul chun cinn gach comhaid. Nuair a dhúnann tú na torthaí, fanann na míreanna nár seoladh fós roghnaithe.',
      'Oscail aistriú sa stair chun na comhaid a bhaineann leis a fheiceáil. Taispeántar taifid níos sine nach bhfuil uimhir bhaisce acu ar leithligh.',
      'Ar Android, is féidir comhaid a fhaightear a shábháil i bhfillteán Íoslódálacha an chórais. Coinnítear am athraithe na ngrianghraf ón ngailearaí nuair atá sé ar fáil.',
      'Íoslódáil comhaid roghnaithe nó an bhaisc iomlán mar chomhad ZIP ó nasc comhroinnte.',
      'Roghnaigh an APK Android a oireann do do ghléas chun nuashonrú níos lú a íoslódáil.',
    ],
    '0.1.0-alpha.5': [
      'Feicfidh tú deilbhín nua an iora stríocaigh ar do ríomhaire agus ar do ghuthán.',
      'Bain triail as an bpailéad donnrua sa mhód geal nó dorcha. Roghnaigh Kaze faoi Socruithe → Dath.',
      'Feictear an t-iora freisin i ndeilbhíní téamacha, sna mearsocruithe agus i bhfógraí aistrithe Android.',
      'Ar macOS, glantar an toradh roimhe seo ó dheilbhín an Duga nuair a dhúnann tú na torthaí nó a thosaíonn tú aistriú nua.',
    ],
    '0.1.0-alpha.4': [
      'Nuair atá an guthán ar a thaobh, feictear comhaid agus gléasanna in aice láimhe taobh le taobh. Fanann an cnaipe seolta inrochtana agus tú ag scrollú.',
      'Cas an táibléad nó athraigh méid an amhairc scoilte gan na comhaid ná na gléasanna roghnaithe a chailleadh. Bíonn dhá phána i bhfuinneoga leathana.',
      'Scrollaigh trí ghrianghraif a roinntear ó Android fad a lódáiltear na mionsamhlacha sa chúlra.',
      'Nuair a dhúnann tú an painéal comhroinnte, ní fheictear gléas eile ná scáileán baile folamh Kaze ar feadh meandair a thuilleadh.',
      'Fanann ainmneacha fada comhad ar líne amháin nuair a sheiceálann tú na comhaid atá ag teacht isteach.',
    ],
    '0.1.0-alpha.3': [
      'Lean dul chun cinn an aistrithe ar an scáileán aistrithe agus oscail an spriocfhillteán ó ró an ghléis.',
      'Féach ar chomhaid, teachtaireachtaí agus naisc a fuarthas gan an scáileán aistrithe a fhágáil. Fillfidh tú ar an roghnú a bhí agat nuair a bheidh tú réidh.',
      'Nuair a chomhroinneann tú ó aip eile ar Android, fanann an aip sin le feiceáil taobh thiar de phainéal Kaze.',
      'Tá Kaze sa roghchlár “Seol chuig” i dTaiscéalaí na gComhad ar Windows.',
    ],
    '0.1.0-alpha.2': [
      'Athraigh méid na fuinneoige, uasmhéadaigh í nó cuir ar ais í. Fanann na gléasanna in aice láimhe agus na comhaid roghnaithe taobh le taobh.',
      'Cuir “Cuimhnigh ar mhéid agus suíomh na fuinneoige” ar siúl sna socruithe chun Kaze a oscailt arís ag an ngnáthmhéid deireanach.',
    ],
    '0.1.0-alpha.1': [
      'Seol comhaid ón ríomhaire nó roghnaigh fillteán don chéad bhaisc eile a gheobhaidh tú.',
      'Comhroinn ó aip ar do ghuthán, seiceáil na míreanna a roghnaigh tú agus roghnaigh gléas amháin nó níos mó.',
      'Coinnítear am an athraithe bhunaidh má thacaíonn an fhoinse agus an ceann scríbe leis.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ga extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Cad atá nua i leagan ${version}';
  @override
  late final _Translations$whatsNewPage$changes$ga changes = _Translations$whatsNewPage$changes$ga._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ga extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Glóireach',
    'Álainn',
    'Mór',
    'Geal',
    'Glan',
    'Cliste',
    'Fionnuar',
    'Gleoite',
    'Cliste',
    'Díograiseach',
    'Fuinniúil',
    'Éifeachtach',
    'Iontach',
    'Gasta',
    'Breá',
    'Úr',
    'Maith',
    'Taibhseach',
    'Iontach',
    'Dathúil',
    'Te',
    'Cineálta',
    'Álainn',
    'Mistic',
    'Neata',
    'Deas',
    'Foighneach',
    'Deas',
    'Cumhachtach',
    'Saibhir',
    'Rúnda',
    'Cliste',
    'Soladach',
    'Speisialta',
    'Straitéiseach',
    'Láidir',
    'Slachtmhar',
    'Ciallmhar',
  ];
  @override
  List<String> get fruits => [
    'Úll',
    'Abhcáid',
    'Banana',
    'Sméar Dubh',
    'Fraochán Gorm',
    'Brocailí',
    'Cairéad',
    'Silíní',
    'Cnó Cócó',
    'Fíonchaor',
    'Líomóid',
    'Leitís',
    'Mangó',
    'Mealbhacán',
    'Beacán',
    'Oinniún',
    'Oráiste',
    'Paipéir',
    'Péitseog',
    'Piorra',
    'Anann',
    'Práta',
    'Pumpkin',
    'Sú craobh',
    'Sútha talún',
    'Tráta',
  ];

  /// I roinnt teangacha, ní mór an aidiacht a bheith sa dara háit.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$ga extends Translations$dialogs$en {
  _Translations$dialogs$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ga addFile = _Translations$dialogs$addFile$ga._(_root);
  @override
  late final _Translations$dialogs$openFile$ga openFile = _Translations$dialogs$openFile$ga._(_root);
  @override
  late final _Translations$dialogs$addressInput$ga addressInput = _Translations$dialogs$addressInput$ga._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ga cancelSession = _Translations$dialogs$cancelSession$ga._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ga cannotOpenFile = _Translations$dialogs$cannotOpenFile$ga._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ga encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ga._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ga errorDialog = _Translations$dialogs$errorDialog$ga._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ga favoriteDialog = _Translations$dialogs$favoriteDialog$ga._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ga favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ga._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ga favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ga._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ga fileInfo = _Translations$dialogs$fileInfo$ga._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ga fileNameInput = _Translations$dialogs$fileNameInput$ga._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ga historyClearDialog = _Translations$dialogs$historyClearDialog$ga._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ga localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ga._(_root);
  @override
  late final _Translations$dialogs$messageInput$ga messageInput = _Translations$dialogs$messageInput$ga._(_root);
  @override
  late final _Translations$dialogs$noFiles$ga noFiles = _Translations$dialogs$noFiles$ga._(_root);
  @override
  late final _Translations$dialogs$noPermission$ga noPermission = _Translations$dialogs$noPermission$ga._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ga notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ga._(_root);
  @override
  late final _Translations$dialogs$qr$ga qr = _Translations$dialogs$qr$ga._(_root);
  @override
  late final _Translations$dialogs$quickActions$ga quickActions = _Translations$dialogs$quickActions$ga._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ga quickSaveNotice = _Translations$dialogs$quickSaveNotice$ga._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ga quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ga._(_root);
  @override
  late final _Translations$dialogs$pin$ga pin = _Translations$dialogs$pin$ga._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ga sendModeHelp = _Translations$dialogs$sendModeHelp$ga._(_root);
  @override
  late final _Translations$dialogs$zoom$ga zoom = _Translations$dialogs$zoom$ga._(_root);
}

// Path: sanitization
class _Translations$sanitization$ga extends Translations$sanitization$en {
  _Translations$sanitization$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Ní féidir ainm comhaid a fhágáil folamh';
  @override
  String get invalid => 'Tá carachtair neamhbhailí san ainm comhaid';
}

// Path: tray
class _Translations$tray$ga extends Translations$tray$en {
  _Translations$tray$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Scoir de Kaze';
  @override
  String get closeWindows => 'Scoir';
}

// Path: web
class _Translations$web$ga extends Translations$web$en {
  _Translations$web$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Cuir isteach an UAP';
  @override
  String get invalidPin => 'UAP neamhbhailí';
  @override
  String get tooManyAttempts => 'An iomarca iarrachtaí';
  @override
  String get rejected => 'Diúltaithe';
  @override
  String get files => 'Comhaid';
  @override
  String get fileName => 'Ainm comhaid';
  @override
  String get size => 'Méid';
}

// Path: assetPicker
class _Translations$assetPicker$ga extends Translations$assetPicker$en {
  _Translations$assetPicker$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Deimhnigh';
  @override
  String get cancel => 'Cealaigh';
  @override
  String get edit => 'Cuir in eagar';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Theip ar an luchtú';
  @override
  String get original => 'Bunleagan';
  @override
  String get preview => 'Réamhamharc';
  @override
  String get select => 'Roghnaigh';
  @override
  String get emptyList => 'Liosta folamh';
  @override
  String get unSupportedAssetType => 'Cineál comhaid gan tacaíocht.';
  @override
  String get unableToAccessAll => 'Ní féidir rochtain a fháil ar gach comhad ar an ngléas';
  @override
  String get viewingLimitedAssetsTip => 'Ní thaispeántar ach na comhaid agus na halbaim a bhfuil teacht ag an aip orthu.';
  @override
  String get changeAccessibleLimitedAssets => 'Athraigh na comhaid atá ar fáil don aip';
  @override
  String get accessAllTip =>
      'Ní féidir leis an aip rochtain a fháil ach ar roinnt comhad ar an ngléas. Téigh chuig socruithe an chórais agus lig don aip rochtain a fháil ar na meáin go léir ar an ngléas.';
  @override
  String get goToSystemSettings => 'Téigh chuig socruithe an chórais';
  @override
  String get accessLimitedAssets => 'Lean ar aghaidh le rochtain theoranta';
  @override
  String get accessiblePathName => 'Comhaid inrochtana';
  @override
  String get sTypeAudioLabel => 'Fuaim';
  @override
  String get sTypeImageLabel => 'Íomhá';
  @override
  String get sTypeVideoLabel => 'Físeán';
  @override
  String get sTypeOtherLabel => 'Meáin eile';
  @override
  String get sActionPlayHint => 'seinn';
  @override
  String get sActionPreviewHint => 'réamhamharc';
  @override
  String get sActionSelectHint => 'roghnaigh';
  @override
  String get sActionSwitchPathLabel => 'athraigh cosán';
  @override
  String get sActionUseCameraHint => 'bain úsáid as an gceamara';
  @override
  String get sNameDurationLabel => 'fad';
  @override
  String get sUnitAssetCountLabel => 'comhaireamh';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ga extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Ainm an ghléis:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ga extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Fiafraigh gach uair';
  @override
  String get favorites => 'Ceanáin amháin';
  @override
  String get on => 'Gach gléas';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ga extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Roghnaigh ábhar';
  @override
  String get contentHint => 'Comhaid, fillteáin, grianghraif nó téacs';
  @override
  String get receiverOff => 'Glacadh comhad múchta';
  @override
  String get stoppingReceiver => 'Glacadh comhad á stopadh';
  @override
  String get receiverInUse => 'Is féidir é seo a athrú nuair a bheidh an t-aistriú agus an chomhroinnt críochnaithe.';
  @override
  String get receiverChanged => 'Tá stádas glactha na gcomhad athraithe. Seiceáil é agus bain triail eile as.';
  @override
  String get receiverStopFailed => 'Níorbh fhéidir a dheimhniú go bhfuil glacadh comhad stoptha.';
  @override
  String selected({required Object n}) => 'Roghnaithe: ${n}';
  @override
  String get clear => 'Glan';
  @override
  String get cleared => 'Glanadh an roghnú';
  @override
  String get undo => 'Cealaigh';
  @override
  String get newDevice => 'Cuir gléas leis';
  @override
  String get to => 'Seol chuig';
  @override
  String several({required Object n}) => 'Seol chuig na gléasanna (${n})';
  @override
  String get link => 'Nasc';
  @override
  String get browse => 'Brabhsáil comhaid';
  @override
  String get browseHint => 'Roghnaigh roinnt comhad le roghnóir comhad an chórais';
  @override
  String get folder => 'Roghnaigh fillteán';
  @override
  String get folderHint => 'Cuir comhaid sna fofhillteáin san áireamh';
  @override
  String get emptyFolder => 'Níl aon chomhaid le seoladh san fhillteán seo.';
  @override
  String get receive => 'Glac leis na comhaid?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ga extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Le seoladh';
  @override
  String get empty => 'Níl aon rud roghnaithe fós';
  @override
  String pasteHint({required Object shortcut}) => 'Brúigh ${shortcut} chun comhaid, íomhánna nó téacs a ghreamú';
  @override
  String get remove => 'Bain den roghnú';
  @override
  String get clear => 'Glan an roghnú';
  @override
  String get title => 'Roghnú';
  @override
  String files({required Object files}) => 'Roghnaithe: ${files}';
  @override
  String size({required Object size}) => 'Méid: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ga extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Ceamara';
  @override
  String get albums => 'Albaim';
  @override
  String get images => 'Íomhánna';
  @override
  String get audio => 'Fuaim';
  @override
  String get videos => 'Físeáin';
  @override
  String get otherFiles => 'Comhaid eile';
  @override
  String get file => 'Comhad';
  @override
  String get folder => 'Fillteán';
  @override
  String get media => 'Meáin';
  @override
  String get text => 'Téacs';
  @override
  String get app => 'Aip';
  @override
  String get clipboard => 'Gearrthaisce';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ga extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Faighteoir aonair';
  @override
  String get multiple => 'Faighteoirí iolracha';
  @override
  String get link => 'Comhroinn trí nasc';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ga extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ginearálta';
  @override
  String get brightness => 'Téama';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ga brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ga._(
    _root,
  );
  @override
  String get color => 'Dath';
  @override
  late final _Translations$settingsTab$general$colorOptions$ga colorOptions = _Translations$settingsTab$general$colorOptions$ga._(_root);
  @override
  String get language => 'Teanga';
  @override
  late final _Translations$settingsTab$general$languageOptions$ga languageOptions = _Translations$settingsTab$general$languageOptions$ga._(_root);
  @override
  String get saveWindowPlacement => 'Sábháil suíomh na fuinneoige ar scor';
  @override
  String get saveWindowPlacementWindows => 'Cuimhnigh ar mhéid agus suíomh na fuinneoige';
  @override
  String get alwaysOnTop => 'I gcónaí ar barr';
  @override
  String get alwaysOnTopUnavailable => 'Ní thacaítear leis ar Wayland';
  @override
  String get minimizeToTray => 'Íoslaghdaigh chuig tráidire an chórais nó an barra roghchláir ar dhúnadh';
  @override
  String get launchAtStartup => 'Tosaigh go huathoibríoch tar éis logáil isteach';
  @override
  String get launchMinimized => 'Tosaigh i bhfolach ar logáil isteach';
  @override
  String get showInContextMenu => 'Taispeáin Kaze i roghchláir Thaiscéalaí na gComhad';
  @override
  String get contextMenuHint =>
      'Deaschliceáil ar na comhaid agus roghnaigh Seol chuig → Kaze. Deaschliceáil ar spás folamh i bhfillteán chun comhaid a fháil ann.';
  @override
  String get softwareRendering => 'Rindreáil bogearraí';
  @override
  String get softwareRenderingDescription =>
      'Úsáid é seo má fhanann an fhuinneog bán, má bhíonn fabhtanna inti nó má dhúnann sí ag an tús. Tagann sé i bhfeidhm tar éis atosaithe.';
  @override
  String get animations => 'Beochana';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ga extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faigh';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Dún ag deireadh an aistrithe';
  @override
  String get destination => 'Sábháil i bhfillteán';
  @override
  String get downloads => 'Íoslódálacha';
  @override
  String get saveToGallery => 'Sábháil meáin sa ghailearaí';
  @override
  String get saveToHistory => 'Sábháil sa stair';
  @override
  String get verifyChecksums => 'Fíoraigh suimeanna seiceála agus comhaid á bhfáil';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ga extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seol';
  @override
  String get shareViaLinkAutoAccept => 'Glac go huathoibríoch le hiarratais faoi “Comhroinn trí nasc”';
  @override
  String get createChecksums => 'Cruthaigh suimeanna seiceála agus comhaid á seoladh';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ga extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Líonra';
  @override
  String get needRestart => 'Atosaigh glacadh comhad leis na hathruithe a chur i bhfeidhm';
  @override
  String get server => 'Glacadh comhad';
  @override
  String get alias => 'Ainm an ghléis';
  @override
  String get deviceType => 'Cineál gléis';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ga deviceTypes = _Translations$settingsTab$network$deviceTypes$ga._(_root);
  @override
  String get deviceModel => 'Múnla gléis';
  @override
  String get port => 'Port';
  @override
  String get network => 'Líonra';
  @override
  late final _Translations$settingsTab$network$networkOptions$ga networkOptions = _Translations$settingsTab$network$networkOptions$ga._(_root);
  @override
  String get discoveryTimeout => 'Teorainn ama cuardaigh (ms)';
  @override
  String get invalidTimeout => 'Cuir isteach slánuimhir dheimhneach i milleasoicindí.';
  @override
  String get useSystemName => 'Úsáid ainm an chórais';
  @override
  String get generateRandomAlias => 'Gin ainm gléis';
  @override
  String portWarning({required Object defaultPort}) =>
      'Seans nach n-aimseoidh gléasanna eile an gléas seo má athraíonn tú an port. Port réamhshocraithe: ${defaultPort}.';
  @override
  String get encryption => 'Criptiú';
  @override
  String get multicastGroup => 'Seoladh ilchraolta';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Seans nach n-aimseoidh gléasanna eile an gléas seo má athraíonn tú an seoladh ilchraolta. Seoladh réamhshocraithe: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ga extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Eile';
  @override
  String get support => 'Tacaigh le LocalSend';
  @override
  String get donate => 'Tabhair Síntiús';
  @override
  String get privacyPolicy => 'Polasaí Príobháideachais';
  @override
  String get termsOfUse => 'Téarmaí Úsáide';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ga extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Níorbh fhéidir an gníomh seo a chur i gcrích. Seiceáil do cheadanna nó scrúdaigh socruithe an bhalla dóiteáin de láimh.';
  @override
  String confirm({required Object port}) =>
      'Ceadaíonn na rialacha seo ceangail TCP agus UDP isteach ar phort ${port} ar gach próifíl líonra. Iarrfaidh Windows cead riarthóra.';
  @override
  String get preview => 'Féach ar orduithe an bhalla dóiteáin';
  @override
  String get symptom => 'Is féidir liom comhaid a sheoladh ach ní féidir liom iad a fháil';
  @override
  String solution({required Object port}) => 'Seiceáil go gceadaíonn an balla dóiteáin do Kaze ceangail TCP agus UDP a fháil ar phort ${port}.';
  @override
  String get openFirewall => 'Oscail socruithe an bhalla dóiteáin';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ga extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ní féidir liom gléas a aimsiú';
  @override
  String get solution =>
      'Ceangail an dá ghléas leis an líonra áitiúil céanna. Cuir an port, an seoladh ilchraolta agus na socruithe criptithe i gcomparáid lena chéile. Is féidir ceangal le seoladh IP ó liosta na ngléasanna freisin.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ga extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Ní féidir le ceachtar gléas ceangal a dhéanamh';
  @override
  String get solution =>
      'Cinntigh go bhfuil glacadh comhad ar siúl ar an dá ghléas. Scarann roinnt líonraí aíonna na gléasanna óna chéile. Bain triail as líonra a ligeann dóibh cumarsáid a dhéanamh.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ga extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Oscail comhad';
  @override
  String get showInFolder => 'Taispeáin sa bhfillteán';
  @override
  String get info => 'Eolas';
  @override
  String get deleteFromHistory => 'Bain den stair';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ga extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ainm';
  @override
  String get version => 'Leagan';
  @override
  String protocol({required Object version}) => 'Prótacal v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ga extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sonraí an cheangail';
  @override
  String get copy => 'Cóipeáil an seoladh agus an port';
  @override
  String get encrypted => 'Ceangal criptithe';
  @override
  String get unencrypted => 'Ceangal gan chriptiú';
  @override
  String get mixed => 'Tá roinnt seoltaí gan chriptiú';
  @override
  String get unavailable => 'Níl seoladh áitiúil ar fáil';
  @override
  String get you => 'Tusa';
  @override
  String get outgoing => 'Ón ngléas seo';
  @override
  String get incoming => 'Ón ngléas eile';
  @override
  String get unreachable => 'Níorbh fhéidir ceangal le seoladh ar bith';
  @override
  String get works => 'Ag feidhmiú';
  @override
  String get notTested => 'Gan tástáil';
  @override
  String get failed => 'Theip air';
  @override
  String get notSeen => 'Gan aimsiú';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ga extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Stair na nasc';
  @override
  String get empty => 'Níl ceangal ar bith taifeadta fós.';
  @override
  String get refresh => 'Athnuaigh an stair';
  @override
  String get copy => 'Cóipeáil stair na nasc';
  @override
  String outbound({required Object protocol, required Object host}) => 'Ceangal déanta trí ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Theip ar cheangal trí ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Ceangal isteach trí ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Fuarthas fógra ilchraolta (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ga extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ga title = _Translations$progressPage$total$title$ga._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Comhaid: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Méid: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Luas: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ga extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    m,
    other: '${m} nóim',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
    h,
    other: '${h} u',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ga extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ga v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ga._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ga extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cuir leis an roghnú';
  @override
  String get content => 'Cad ba mhaith leat a chur leis?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ga extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oscail comhad';
  @override
  String get content => 'Ar mhaith leat an comhad a fuarthas a oscailt?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ga extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ceangail le gléas';
  @override
  String get hashtag => 'Haischlib';
  @override
  String get ip => 'Seoladh IP';
  @override
  String get recentlyUsed => 'Úsáidte le déanaí: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ga extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Stop an t-aistriú seo?';
  @override
  String get content => 'Beidh ort na comhaid nár aistríodh go hiomlán a sheoladh arís.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ga extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ní féidir an comhad a oscailt';
  @override
  String content({required Object file}) => 'Seiceáil ar aistríodh, ar athainmníodh nó ar scriosadh “${file}”.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ga extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Criptiú díchumasaithe';
  @override
  String get content => 'Nuair a bhíonn criptiú múchta, seoltar na comhaid thar HTTP gan chriptiú.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ga extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ga extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ceanáin';
  @override
  String get noFavorites => 'Níl gléas ar bith sna ceanáin fós.';
  @override
  String get addFavorite => 'Cuir leis';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ga extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bain de na ceanáin';
  @override
  String content({required Object name}) => 'Bain “${name}” de na ceanáin?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ga extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Tá an gléas seo sna ceanáin cheana féin. Sábháil chun a chuid sonraí a nuashonrú.';
  @override
  String get titleAdd => 'Cuir leis na ceanáin';
  @override
  String get titleEdit => 'Cuir ceanán in eagar';
  @override
  String get name => 'Ainm an ghléis';
  @override
  String get auto => '(uathoibríoch)';
  @override
  String get ip => 'Seoladh IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Iontráil slánuimhir idir 1 agus 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ga extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Eolas faoin gcomhad';
  @override
  String get fileName => 'Ainm comhaid:';
  @override
  String get path => 'Cosán:';
  @override
  String get size => 'Méid:';
  @override
  String get sender => 'Seoltóir:';
  @override
  String get time => 'Am:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ga extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Athainmnigh comhad';
  @override
  String original({required Object original}) => 'Bunaidh: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ga extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Glan an stair';
  @override
  String get content => 'Scrios an stair ar fad?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ga extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Níorbh fhéidir na socruithe a oscailt. Seiceáil ceadanna Kaze de láimh.';
  @override
  String get title => 'Ceadaigh rochtain ar an líonra áitiúil';
  @override
  String get description =>
      'Chun gléasanna in aice láimhe a aimsiú agus comhaid a aistriú, tabhair rochtain ar an líonra áitiúil do Kaze i socruithe an chórais.';
  @override
  String get gotoSettings => 'Oscail na socruithe';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ga extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Clóscríobh teachtaireacht';
  @override
  String get multiline => 'Il-líne';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ga extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Níl aon chomhaid roghnaithe';
  @override
  String get content => 'Roghnaigh comhad amháin ar a laghad.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ga extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gan cead';
  @override
  String get content => 'Diúltaíodh don rochtain. Seiceáil ceadanna Kaze sna socruithe.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ga extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Níl sé ar fáil';
  @override
  String get content => 'Níl an ghné seo ar fáil ach ar:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ga extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cód QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ga extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Athainmnigh i mbaisc';
  @override
  String get counter => 'Uimhriú';
  @override
  String get prefix => 'Réimír ainm comhaid';
  @override
  String get padZero => 'Cuir nialais chun tosaigh';
  @override
  String get sortBeforeCount => 'Sórtáil de réir ainm ar dtús';
  @override
  String get random => 'Randamach';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ga extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Beidh aon duine ar an líonra seo in ann comhaid a sheoladh chugat gan chead a iarraidh ort roimh ré.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ga extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Glacfaidh Kaze go huathoibríoch le comhaid ó ghléasanna sna ceanáin.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ga extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Beidh an UAP seo de dhíth ar gach duine a osclaíonn an nasc íoslódála.';
  @override
  String get receiveHint => 'Beidh an UAP seo de dhíth ar sheoltóirí chun comhaid a sheoladh chuig an ngléas seo.';
  @override
  String get field => 'UAP';
  @override
  String get retry => 'UAP mícheart. Bain triail eile as.';
  @override
  String get setTitle => 'Socraigh UAP';
  @override
  String get title => 'Cuir isteach an UAP';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ga extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modhanna seolta';
  @override
  String get single => 'Seol chuig gléas amháin agus glan an roghnú nuair a bheidh an t-aistriú críochnaithe.';
  @override
  String get multiple => 'Coinnigh an roghnú chun na míreanna a sheoladh chuig gléasanna eile.';
  @override
  String get link => 'Roinn nasc le duine ar an líonra céanna ionas gur féidir leis na comhaid roghnaithe a íoslódáil i mbrabhsálaí.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ga extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Méadaigh an nasc';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ga extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Córas';
  @override
  String get dark => 'Dorcha';
  @override
  String get light => 'Geal';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ga extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Córas';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Saincheaptha';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ga extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Córas';
  @override
  String get search => 'Cuardaigh teangacha';
  @override
  String get noResults => 'Níor aimsíodh teanga oiriúnach';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ga extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Gléas soghluaiste';
  @override
  String get desktop => 'Ríomhaire';
  @override
  String get web => 'Brabhsálaí';
  @override
  String get headless => 'Líne na n-orduithe';
  @override
  String get server => 'Freastalaí';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ga extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Gach líonra';
  @override
  String get filtered => 'Scagtha';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ga extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Dul chun cinn iomlán (${time})';
  @override
  String get finishedError => 'Críochnaithe le hearráid';
  @override
  String get canceledSender => 'Cealaithe ag an seoltóir';
  @override
  String get canceledReceiver => 'Cealaithe ag an bhfaighteoir';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ga extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ga._(TranslationsGa root) : this._root = root, super.internal(root);

  final TranslationsGa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Ní mhoillíonn criptiú aistrithe a thuilleadh. Athchumasaíodh é ar an ngléas seo má mhúch tú roimhe seo é.',
    'Glactar le hiarratais ó cheanáin go huathoibríoch anois. Tá sé seo casta air de réir réamhshocraithe agus is féidir é a dhíchumasú sna socruithe.',
    'Ar Android, leanann aistrithe ar aghaidh agus an aip sa chúlra nó an scáileán múchta. Ar iOS, ní mór don aip fanacht sa tulra fós.',
  ];
}
