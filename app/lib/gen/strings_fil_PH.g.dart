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
class TranslationsFilPh extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsFilPh({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.filPh,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <fil-PH>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsFilPh _root = this; // ignore: unused_field

  @override
  TranslationsFilPh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFilPh(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$fil_PH safety = _Translations$safety$fil_PH._(_root);
  @override
  late final _Translations$failures$fil_PH failures = _Translations$failures$fil_PH._(_root);
  @override
  late final _Translations$general$fil_PH general = _Translations$general$fil_PH._(_root);
  @override
  late final _Translations$receiveTab$fil_PH receiveTab = _Translations$receiveTab$fil_PH._(_root);
  @override
  late final _Translations$favoriteDevices$fil_PH favoriteDevices = _Translations$favoriteDevices$fil_PH._(_root);
  @override
  late final _Translations$sendTab$fil_PH sendTab = _Translations$sendTab$fil_PH._(_root);
  @override
  late final _Translations$settingsTab$fil_PH settingsTab = _Translations$settingsTab$fil_PH._(_root);
  @override
  late final _Translations$troubleshootPage$fil_PH troubleshootPage = _Translations$troubleshootPage$fil_PH._(_root);
  @override
  late final _Translations$networkInterfacesPage$fil_PH networkInterfacesPage = _Translations$networkInterfacesPage$fil_PH._(_root);
  @override
  late final _Translations$receiveHistoryPage$fil_PH receiveHistoryPage = _Translations$receiveHistoryPage$fil_PH._(_root);
  @override
  late final _Translations$apkPickerPage$fil_PH apkPickerPage = _Translations$apkPickerPage$fil_PH._(_root);
  @override
  late final _Translations$deviceDetailsPage$fil_PH deviceDetailsPage = _Translations$deviceDetailsPage$fil_PH._(_root);
  @override
  late final _Translations$verifyPage$fil_PH verifyPage = _Translations$verifyPage$fil_PH._(_root);
  @override
  late final _Translations$receivePage$fil_PH receivePage = _Translations$receivePage$fil_PH._(_root);
  @override
  late final _Translations$receiveOptionsPage$fil_PH receiveOptionsPage = _Translations$receiveOptionsPage$fil_PH._(_root);
  @override
  late final _Translations$sendPage$fil_PH sendPage = _Translations$sendPage$fil_PH._(_root);
  @override
  late final _Translations$progressPage$fil_PH progressPage = _Translations$progressPage$fil_PH._(_root);
  @override
  late final _Translations$webSharePage$fil_PH webSharePage = _Translations$webSharePage$fil_PH._(_root);
  @override
  late final _Translations$webReceivePage$fil_PH webReceivePage = _Translations$webReceivePage$fil_PH._(_root);
  @override
  late final _Translations$aboutPage$fil_PH aboutPage = _Translations$aboutPage$fil_PH._(_root);
  @override
  late final _Translations$donationPage$fil_PH donationPage = _Translations$donationPage$fil_PH._(_root);
  @override
  late final _Translations$diagnostics$fil_PH diagnostics = _Translations$diagnostics$fil_PH._(_root);
  @override
  late final _Translations$changelogPage$fil_PH changelogPage = _Translations$changelogPage$fil_PH._(_root);
  @override
  late final _Translations$whatsNewPage$fil_PH whatsNewPage = _Translations$whatsNewPage$fil_PH._(_root);
  @override
  late final _Translations$aliasGenerator$fil_PH aliasGenerator = _Translations$aliasGenerator$fil_PH._(_root);
  @override
  late final _Translations$dialogs$fil_PH dialogs = _Translations$dialogs$fil_PH._(_root);
  @override
  late final _Translations$sanitization$fil_PH sanitization = _Translations$sanitization$fil_PH._(_root);
  @override
  late final _Translations$tray$fil_PH tray = _Translations$tray$fil_PH._(_root);
  @override
  late final _Translations$web$fil_PH web = _Translations$web$fil_PH._(_root);
  @override
  late final _Translations$assetPicker$fil_PH assetPicker = _Translations$assetPicker$fil_PH._(_root);
}

// Path: safety
class _Translations$safety$fil_PH extends Translations$safety$en {
  _Translations$safety$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Hindi pa na-verify ang device';
  @override
  String get review => 'Suriin ang pinagmulan bago tanggapin';
  @override
  String get manual => 'Buksan mula sa file manager';
  @override
  String get manualHint => 'Na-save na ng Kaze ang file pero hindi ito awtomatikong bubuksan. Suriin ang pangalan at pinagmulan nito bago buksan.';
}

// Path: failures
class _Translations$failures$fil_PH extends Translations$failures$en {
  _Translations$failures$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Hindi na-update ang kasaysayan. Subukan ulit.';
  @override
  String get deviceName => 'Hindi makuha ang pangalan ng device. Maglagay ng pangalan o magpagawa nito sa Kaze.';
  @override
  String get setting => 'Hindi na-save ang setting na ito. Subukan ulit.';
  @override
  String get pinLimit => 'Bago magpadala ulit, hilingin sa tatanggap na tingnan ang PIN at i-restart ang pagtanggap.';
  @override
  String get clipboardRead => 'Hindi mabasa ang clipboard. Kopyahin ulit ang item at subukang muli.';
  @override
  String get clipboardWrite => 'Hindi na-update ang clipboard';
  @override
  String get clipboardWriteHint => 'Natanggap na sa Kaze. Kopyahin ang item mula sa paglilipat.';
  @override
  String get clipboardRevoked =>
      'Naka-off ang pag-sync ng clipboard para sa device na ito. Magsimula ng bagong paglilipat para magpadala gaya ng dati.';
  @override
  String get clipboardMissing => 'Hindi na available ang kinopyang file. Kopyahin ito ulit.';
  @override
  String get unreachable => 'Hindi makakonekta sa tatanggap na device';
  @override
  String get unreachableHint => 'Ikonekta ang dalawang device sa iisang network. Buksan ang Kaze sa kabilang device at i-on ang pagtanggap.';
  @override
  String get address => 'Hindi makakonekta sa device na ito';
  @override
  String get addressHint => 'Suriin ang address at port, at tiyaking handang tumanggap ang kabilang device.';
  @override
  String get localAddress => 'Sa device na ito ang address na inilagay mo';
  @override
  String get localAddressHint => 'Ilagay ang address ng device na gusto mong konektahan.';
  @override
  String get identity => 'Hindi ma-verify ang device';
  @override
  String get identityHint => 'Ihambing ang mga detalye ng device sa kausap mo, saka piliin ulit ang device.';
  @override
  String get timeout => 'Lumampas sa oras ang pagkonekta';
  @override
  String get timeoutHint => 'Suriin ang koneksyon ng dalawang device at subukan ulit.';
  @override
  String get interrupted => 'Naputol ang paglilipat';
  @override
  String get interruptedHint =>
      'Tingnan kung aling mga file ang natanggap. Kapag nakakonekta na ulit, puwedeng ipadala muli ng nagpadala ang mga kulang.';
  @override
  String get busy => 'Tinatapos pa ang nakaraang paglilipat';
  @override
  String get busyHint => 'Subukan ulit pagkaraan ng ilang sandali.';
  @override
  String get expired => 'Nag-expire ang kahilingan';
  @override
  String get expiredHint => 'Hilingin sa nagpadala na ipadala ulit ang mga file.';
  @override
  String get checksum => 'Hindi na-verify ang file';
  @override
  String get checksumHint => 'Hindi tugma ang natanggap na data sa orihinal na file. Ulitin ang paglilipat.';
  @override
  String get storage => 'Kulang ang espasyo sa storage';
  @override
  String get storageHint => 'Magbakante ng espasyo o pumili ng ibang folder, saka hilingin sa nagpadala na ipadala ulit ang mga kulang.';
  @override
  String get save => 'Hindi na-save ang file';
  @override
  String get saveHint => 'Tingnan kung may pahintulot kang mag-save sa napiling folder, saka hilingin sa nagpadala na subukan ulit.';
  @override
  String get unreadable => 'Hindi mabasa ang file';
  @override
  String get unreadableHint => 'Tiyaking nasa dati pa rin nitong lokasyon ang file, saka ito piliin ulit.';
  @override
  String get send => 'Hindi natapos ang pagpapadala';
  @override
  String get sendHint => 'Suriin ang mga napiling file at ang tatanggap na device, saka subukan ulit.';
  @override
  String get receive => 'Hindi natapos ang pagtanggap';
  @override
  String get receiveHint => 'Suriin ang napiling folder at ang network, saka hilingin sa nagpadala na subukan ulit.';
  @override
  String get notSent => 'Hindi naipadala';
  @override
  String get notReceived => 'Hindi natanggap';
  @override
  String get unconfirmed => 'Hindi makumpirma ang pagtanggap';
  @override
  String get unconfirmedHint => 'Tingnan muna sa tatanggap na device kung naroon na ang mga file bago ipadala ulit.';
  @override
  String get startup => 'Hindi masimulan ang Kaze';
  @override
  String get startupHint => 'Isara ang Kaze at buksan ulit.';
  @override
  String get receiver => 'Hindi masimulan ang pagtanggap. Suriin ang mga setting ng network at port, saka subukan ulit.';
  @override
  String get folder => 'Hindi mabuksan ang folder. Tiyaking nasa dati pa rin nitong lokasyon ang folder.';
  @override
  String get gallery => 'Hindi mabuksan ang mga larawan. Buksan ang gallery app para makita ang mga na-save.';
  @override
  String get destination => 'Hindi makapag-save sa folder na ito. Pumili ng iba.';
  @override
  String get copy => 'Hindi makopya sa clipboard. Subukan ulit.';
  @override
  String get openLink => 'Hindi mabuksan ang link. Suriin ang address o kopyahin ito sa browser.';
  @override
  String get logs => 'Hindi ma-load ang kasaysayan ng koneksyon';
  @override
  String get refreshLogs => 'Hindi ma-refresh. Mga dating tala pa rin ang ipinapakita.';
  @override
  String get shareLink => 'Suriin ang network at tiyaking naka-on ang pagtanggap, saka subukan ulit.';
  @override
  String get share => 'Hindi maibahagi ang mga item na ito. Piliin ulit ang mga file o device.';
  @override
  String get favorite => 'Hindi na-update ang mga paborito. Subukan ulit.';
  @override
  String get nickname => 'Hindi na-save ang palayaw. Subukan ulit.';
  @override
  String get summary => 'Hindi kumpleto ang paglilipat';
}

// Path: general
class _Translations$general$fil_PH extends Translations$general$en {
  _Translations$general$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Tanggapin';
  @override
  String get accepted => 'Tinanggap';
  @override
  String get add => 'Magdagdag';
  @override
  String get advanced => 'Mga karagdagang opsyon';
  @override
  String get cancel => 'Kanselahin';
  @override
  String get close => 'Isara';
  @override
  String get confirm => 'Kumpirmahin';
  @override
  String get continueStr => 'Magpatuloy';
  @override
  String get copy => 'Kopyahin';
  @override
  String get copiedToClipboard => 'Nakopya sa clipboard';
  @override
  String get decline => 'Tanggihan';
  @override
  String get done => 'Tapos';
  @override
  String get delete => 'Tanggalin';
  @override
  String get edit => 'Baguhin';
  @override
  String get error => 'May error';
  @override
  String get example => 'Halimbawa';
  @override
  String get files => 'Mga file';
  @override
  String get finished => 'Tapos na';
  @override
  String get hide => 'Itago';
  @override
  String get off => 'Naka-off';
  @override
  String get offline => 'Hindi nakakonekta';
  @override
  String get on => 'Naka-on';
  @override
  String get online => 'Nakakonekta';
  @override
  String get open => 'Buksan';
  @override
  String get queue => 'Pila';
  @override
  String get quickSave => 'Awtomatikong i-save';
  @override
  String get quickSaveFromFavorites => 'Awtomatikong i-save mula sa mga paborito';
  @override
  String get renamed => 'Napalitan ang pangalan';
  @override
  String get reset => 'I-undo ang mga pagbabago';
  @override
  String get restart => 'I-restart';
  @override
  String get settings => 'Mga setting';
  @override
  String get skipped => 'Nilaktawan';
  @override
  String get start => 'Simulan';
  @override
  String get stop => 'Ihinto';
  @override
  String get save => 'I-save';
  @override
  String get unchanged => 'Walang pagbabago';
  @override
  String get unknown => 'Hindi kilala';
  @override
  String get noItemInClipboard => 'Walang laman ang clipboard.';
}

// Path: receiveTab
class _Translations$receiveTab$fil_PH extends Translations$receiveTab$en {
  _Translations$receiveTab$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tumanggap';
  @override
  late final _Translations$receiveTab$infoBox$fil_PH infoBox = _Translations$receiveTab$infoBox$fil_PH._(_root);
  @override
  late final _Translations$receiveTab$quickSave$fil_PH quickSave = _Translations$receiveTab$quickSave$fil_PH._(_root);
  @override
  String get link => 'Tumanggap gamit ang link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$fil_PH extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Mga paborito';
  @override
  String get other => 'Iba pang device';
  @override
  String get missing => 'Hindi nakita';
  @override
  String offlineGroup({required Object n}) => 'Mga paboritong hindi mahanap (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Hindi makakonekta sa ${n} device';
  @override
  String get reconnect => 'Kumonekta ulit';
  @override
  String get refresh => 'Hanapin muli ang mga paboritong hindi mahanap';
  @override
  String get remembered => 'Pipiliin ulit ang device kapag nakakonekta na ito';
  @override
  String get connect => 'Kumonekta';
  @override
  String get save => 'Idagdag din sa mga paborito';
  @override
  String get update => 'I-update at piliin';
  @override
  String get removeFavorite => 'Alisin sa mga paborito';
  @override
  String get ipRequired => 'Maglagay ng IP address.';
  @override
  String get sticky => 'Kapag kumonekta ulit, tinitiyak ng Kaze na ito pa rin ang dating device kahit palitan mo ang address.';
  @override
  String get fullAddress => 'Ilagay ang buong IP address';
  @override
  String get shortAddress => 'Gamitin lang ang huling bahagi ng IP';
  @override
  String get editAddress => 'Baguhin ang address';
  @override
  String get saveAndSelect => 'I-save at piliin';
  @override
  String get check => 'Suriin ang device';
  @override
  String get checkHint => 'Tingnan kung tama ang pangalan at address bago idagdag ang device sa mga paborito.';
  @override
  String get updateHint => 'Nasa mga paborito na ang device na ito. Mananatili ang palayaw nito kapag binago mo ang address.';
}

// Path: sendTab
class _Translations$sendTab$fil_PH extends Translations$sendTab$en {
  _Translations$sendTab$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Kulang ang espasyo para idagdag ang mga item na ito. Magbakante ng espasyo sa device at subukan ulit.';
  @override
  String get readFailed => 'Hindi mabasa ang mga napili. Tiyaking available pa ang mga ito, saka piliin ulit.';
  @override
  String get mediaFailed => 'Hindi mabuksan ang mga larawan. Subukan ulit o pumili ng file.';
  @override
  late final _Translations$sendTab$mobile$fil_PH mobile = _Translations$sendTab$mobile$fil_PH._(_root);
  @override
  String get ready => 'Handang tumanggap';
  @override
  String get startingReceiver => 'Inihahanda ang pagtanggap';
  @override
  String get replaceContent => 'Palitan ang napili';
  @override
  String get dropToReplace => 'Bitawan para palitan ang mga napili';
  @override
  String get noDevices => 'Walang device sa malapit';
  @override
  String get chooseDevice => 'Pumili ng device';
  @override
  String get connectByIp => 'Kumonekta gamit ang IP';
  @override
  String get preparingShare => 'Inihahanda ang mga ibinahagi';
  @override
  String get connecting => 'Kumokonekta sa device';
  @override
  String get scanning => 'Naghahanap ng mga device sa malapit…';
  @override
  String get discoveryHint => 'Buksan ang Kaze sa dalawang device at ikonekta ang mga ito sa iisang network.';
  @override
  String sendTo({required Object device}) => 'Ipadala sa ${device}';
  @override
  String get ipSuffix => 'Huling bahagi ng IP';
  @override
  String get dropHere => 'Bitawan dito ang mga file o folder';
  @override
  String get selectFiles => 'Pumili ng mga file';
  @override
  String get receiveHere => 'Dito tanggapin ang susunod na pangkat ng mga file';
  @override
  String get currentBatch => 'Huling natanggap';
  @override
  String get nextBatch => 'Dito ise-save ang susunod na pangkat ng mga file';
  @override
  String get restoreFolder => 'Gamitin ang default na folder';
  @override
  String get invalidFolder => 'Pumili ng isang kasalukuyang folder para sa susunod na paglilipat.';
  @override
  String get shareFailed => 'Hindi mabuksan ang ilan sa mga ibinahaging file. Piliin ulit ang mga ito sa Kaze.';
  @override
  String get pickerFailed => 'Hindi mabuksan ang tagapili ng file ng system. Subukang ibahagi ang mga file sa Kaze mula sa file manager.';
  @override
  String get unreadableSelection => 'Hindi mabasa ang ilan sa mga napiling file. Piliin ulit ang mga ito.';
  @override
  String get cameraFailed => 'Hindi makakuha ng larawan. Subukan ulit o pumili mula sa mga album.';
  @override
  String get transfers => 'Mga paglilipat';
  @override
  String get chooseContent => 'Piliin ang ipapadala';
  @override
  String get transfer => 'Paglilipat';
  @override
  String get attribution => 'Nakabatay ang Kaze sa LocalSend. Hiwalay itong pinangangasiwaan ng Cedarflake.';
  @override
  String get title => 'Magpadala';
  @override
  late final _Translations$sendTab$selection$fil_PH selection = _Translations$sendTab$selection$fil_PH._(_root);
  @override
  late final _Translations$sendTab$picker$fil_PH picker = _Translations$sendTab$picker$fil_PH._(_root);
  @override
  String get shareIntentInfo => 'Puwede mo ring gamitin ang “Ibahagi” sa telepono para mas madaling pumili ng mga file.';
  @override
  String get nearbyDevices => 'Mga device sa malapit';
  @override
  String get thisDevice => 'Ang device na ito';
  @override
  String get scan => 'Maghanap ng mga device';
  @override
  String get manualSending => 'Mano-manong pagpapadala';
  @override
  String get sendMode => 'Paraan ng pagpapadala';
  @override
  late final _Translations$sendTab$sendModes$fil_PH sendModes = _Translations$sendTab$sendModes$fil_PH._(_root);
  @override
  String get sendModeHelp => 'Paliwanag';
  @override
  String get help => 'Tiyaking nakakonekta sa iisang network ang dalawang device.';
  @override
  String get placeItems => 'Bitawan ang mga item para ibahagi.';
}

// Path: settingsTab
class _Translations$settingsTab$fil_PH extends Translations$settingsTab$en {
  _Translations$settingsTab$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mga setting';
  @override
  late final _Translations$settingsTab$general$fil_PH general = _Translations$settingsTab$general$fil_PH._(_root);
  @override
  late final _Translations$settingsTab$receive$fil_PH receive = _Translations$settingsTab$receive$fil_PH._(_root);
  @override
  late final _Translations$settingsTab$send$fil_PH send = _Translations$settingsTab$send$fil_PH._(_root);
  @override
  late final _Translations$settingsTab$network$fil_PH network = _Translations$settingsTab$network$fil_PH._(_root);
  @override
  late final _Translations$settingsTab$other$fil_PH other = _Translations$settingsTab$other$fil_PH._(_root);
  @override
  String get advancedSettings => 'Mga karagdagang setting';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$fil_PH extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Paglutas ng problema';
  @override
  String get subTitle => 'Ihambing ang mga setting na ito sa dalawang device.';
  @override
  String get solution => 'Solusyon:';
  @override
  String get fixButton => 'Payagan ang mga papasok na koneksyon';
  @override
  late final _Translations$troubleshootPage$firewall$fil_PH firewall = _Translations$troubleshootPage$firewall$fil_PH._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$fil_PH noDiscovery = _Translations$troubleshootPage$noDiscovery$fil_PH._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$fil_PH noConnection = _Translations$troubleshootPage$noConnection$fil_PH._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$fil_PH extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mga interface ng network';
  @override
  String get info =>
      'Ginagamit ng Kaze ang lahat ng available na network bilang default. Piliin ang mga network na ibubukod, saka i-restart ang pagtanggap para magkabisa ang mga pagbabago.';
  @override
  String get preview => 'Silipin';
  @override
  String get whitelist => 'Listahan ng pinapayagan';
  @override
  String get blacklist => 'Listahan ng bina-block';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$fil_PH extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Bahagyang natapos';
  @override
  String get timedOut => 'Lumampas sa oras';
  @override
  String get declined => 'Tinanggihan';
  @override
  String get withdrawn => 'Binawi';
  @override
  String get canceled => 'Kinansela';
  @override
  String get failed => 'Nabigo';
  @override
  String get clipboardFile => 'File mula sa clipboard';
  @override
  String get clipboardExpired => 'Nag-expire ang file sa clipboard';
  @override
  String get earlier => 'Mga dating tala';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    n,
    one: '${n} item',
    other: '${n} na item',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    n,
    one: '${n} paglilipat',
    other: '${n} na paglilipat',
  );
  @override
  String get title => 'Kasaysayan';
  @override
  String get openFolder => 'Buksan ang folder';
  @override
  String get deleteHistory => 'Burahin ang kasaysayan';
  @override
  String get empty => 'Wala pang paglilipat';
  @override
  String get hint => 'Lalabas dito ang mga ipinadala at natanggap na file at mensahe.';
  @override
  String get disabledHint => 'I-on ang “I-save sa kasaysayan” sa Mga setting para maitala ang mga susunod na paglilipat.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$fil_PH entryActions = _Translations$receiveHistoryPage$entryActions$fil_PH._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$fil_PH extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mga app (APK)';
  @override
  String get excludeSystemApps => 'Ibukod ang mga system app';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Ibukod ang mga app na hindi mabubuksan';
  @override
  String get filters => 'I-filter ang mga app';
  @override
  String get noResults => 'Walang tumugmang app';
  @override
  String get loadFailed => 'Hindi ma-load ang mga app';
  @override
  String apps({required Object n}) => '${n} app';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$fil_PH extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'I-sync ang clipboard';
  @override
  String get clipboardSyncHint =>
      'Kapag naka-on ang pag-sync sa dalawang device, papalitan ng ipinadala mula sa “Clipboard” ang laman ng clipboard ng kabilang device. Mananatili ang mga file sa Kaze nang 24 na oras.';
  @override
  String get clipboardNotSaved => 'Hindi na-save ang setting. Naka-off pa rin ang pag-sync.';
  @override
  String get clipboardRevokePending => 'Pansamantalang naka-off ang pag-sync. Subukang i-save ulit bago i-restart ang Kaze.';
  @override
  String get clipboardUnavailable => 'Kailangan ng na-verify at naka-encrypt na koneksyon.';
  @override
  String get title => 'Mga detalye ng device';
  @override
  String get nickname => 'Palayaw';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Sa device na ito lang makikita. Iwang blangko para gamitin ang pangalan ng device.';
  @override
  String get favorite => 'Paborito';
  @override
  String get verify => 'I-verify ang pagkakakilanlan ng device';
  @override
  String get verifyHint => 'Tiyaking magkapareho ang mga icon o fingerprint sa dalawang device.';
  @override
  late final _Translations$deviceDetailsPage$info$fil_PH info = _Translations$deviceDetailsPage$info$fil_PH._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$fil_PH channels = _Translations$deviceDetailsPage$channels$fil_PH._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$fil_PH logs = _Translations$deviceDetailsPage$logs$fil_PH._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$fil_PH extends Translations$verifyPage$en {
  _Translations$verifyPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'I-verify';
  @override
  String get icons => 'Mga Icon';
  @override
  String get text => 'Teksto';
  @override
  String get question => 'Pareho ba ang hitsura nito sa kabilang device?';
}

// Path: receivePage
class _Translations$receivePage$fil_PH extends Translations$receivePage$en {
  _Translations$receivePage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Hindi makumpirma ang pagtanggap. I-restart ang pagtanggap ng file at hilingin sa nagpadala na subukan ulit.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    n,
    one: 'ay gustong magpadala sa iyo ng ${n} file',
    other: 'ay gustong magpadala sa iyo ng ${n} na file',
  );
  @override
  String get subTitleMessage => 'ay nagpadala sa iyo ng mensahe:';
  @override
  String get subTitleLink => 'ay nagpadala sa iyo ng link:';
  @override
  String get canceled => 'Kinansela ng nagpadala ang kahilingan.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$fil_PH extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Huwag tanggapin';
  @override
  String selected({required Object selected, required Object total}) => '${selected} sa ${total} ang napili';
  @override
  String get title => 'Mga opsyon sa pagtanggap';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Folder ng app';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Awtomatikong na-off dahil may kasamang mga folder.';
}

// Path: sendPage
class _Translations$sendPage$fil_PH extends Translations$sendPage$en {
  _Translations$sendPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Kinakalkula ang checksum (${curr} / ${n})';
  @override
  String get waiting => 'Hinihintay ang tatanggap';
  @override
  String get rejected => 'Tinanggihan ng tatanggap ang kahilingan.';
  @override
  String get tooManyAttempts => 'Masyado nang maraming pagsubok ng PIN';
  @override
  String get busy => 'May iba pang kahilingang inaasikaso ang tatanggap.';
}

// Path: progressPage
class _Translations$progressPage$fil_PH extends Translations$progressPage$en {
  _Translations$progressPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Mga natanggap na file';
  @override
  String get sent => 'Mga naipadalang file';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    n,
    one: '${n} file',
    other: '${n} na file',
  );
  @override
  String get retry => 'Subukan ulit';
  @override
  String get titleSending => 'Nagpapadala ng mga file';
  @override
  String get titleReceiving => 'Tumatanggap ng mga file';
  @override
  String get savedToGallery => 'Naka-save sa Photos';
  @override
  late final _Translations$progressPage$total$fil_PH total = _Translations$progressPage$total$fil_PH._(_root);
  @override
  late final _Translations$progressPage$remainingTime$fil_PH remainingTime = _Translations$progressPage$remainingTime$fil_PH._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$fil_PH extends Translations$webSharePage$en {
  _Translations$webSharePage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ibahagi gamit ang link';
  @override
  String get loading => 'Inihahanda ang link sa pag-download';
  @override
  String get stopping => 'Inihihinto ang pagbabahagi ng link';
  @override
  String get error => 'Hindi maihanda ang link sa pag-download';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    n,
    one: 'Buksan ang link na ito sa browser:',
    other: 'Buksan ang isa sa mga link na ito sa browser:',
  );
  @override
  String get requests => 'Mga kahilingan';
  @override
  String get noRequests => 'Wala pang kahilingan.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Awtomatikong tanggapin ang mga kahilingan';
  @override
  String get requirePin => 'Humingi ng PIN';
  @override
  String pinHint({required Object pin}) => 'Ang PIN ay “${pin}”';
  @override
  String get encryptionHint => 'Ang Kaze mismo ang lumagda sa sertipiko nito. Maaaring humingi ang browser ng kumpirmasyon.';
  @override
  String pendingRequests({required Object n}) => 'Mga naghihintay na kahilingan: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$fil_PH extends Translations$webReceivePage$en {
  _Translations$webReceivePage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tumanggap gamit ang link';
}

// Path: aboutPage
class _Translations$aboutPage$fil_PH extends Translations$aboutPage$en {
  _Translations$aboutPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tungkol sa Kaze';
  @override
  List<String> get description => [
    'Nagpapadala ang Kaze ng mga file, folder at teksto sa pagitan ng mga device sa iisang lokal na network. Hindi kailangan ng account o koneksyon sa internet.',
  ];
  @override
  String get author => 'May-akda';
  @override
  String get contributors => 'Mga nag-ambag';
  @override
  String get packagers => 'Mga naghanda ng package';
  @override
  String get translators => 'Mga tagasalin';
  @override
  String get licenses => 'Mga lisensya ng open source';
  @override
  String get diagnostics => 'Pagsusuri ng problema';
  @override
  String get project => 'Kaze sa GitHub';
  @override
  String get credits => 'Pagkilala sa LocalSend';
}

// Path: donationPage
class _Translations$donationPage$fil_PH extends Translations$donationPage$en {
  _Translations$donationPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mag-donate';
  @override
  String get info =>
      'Ang LocalSend ay libre, open-source, at walang anumang mga ad. Kung iyong nagustuhan ang app, maaari mong suportahan ang development sa pamamagitan ng donasyon.';
  @override
  String donate({required Object amount}) => 'Mag-donate ng ${amount}';
  @override
  String get thanks => 'Maraming salamat!';
  @override
  String get restore => 'Ibalik ang binili';
}

// Path: diagnostics
class _Translations$diagnostics$fil_PH extends Translations$diagnostics$en {
  _Translations$diagnostics$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Debug mode';
  @override
  String get portableMode => 'Portable mode';
  @override
  String get executable => 'Path ng executable';
  @override
  String get workingDirectory => 'Kasalukuyang folder';
  @override
  String get settingsPath => 'File ng mga setting';
  @override
  String get arguments => 'Mga argumento sa pagsisimula';
  @override
  String get discovery => 'Pagtuklas ng device';
  @override
  String get httpLogs => 'Mga HTTP log';
  @override
  String get copyLogs => 'Kopyahin ang lahat ng log';
  @override
  String get clearLogs => 'I-clear ang mga log';
  @override
  String get clearSettings => 'I-clear ang mga setting';
  @override
  String get clearWarning =>
      'Mabubura ang iyong mga setting, paboritong device, history at pagkakakilanlan ng device. Pagkatapos, i-restart ang Kaze.';
  @override
  String get resetIdentity => 'I-reset ang pagkakakilanlan ng device';
  @override
  String get resetWarning => 'Gagawa ang Kaze ng bagong pagkakakilanlan para sa device na ito. Kailangang i-verify itong muli sa iba pang device.';
  @override
  String get fingerprint => 'Fingerprint ng certificate (SHA-256)';
  @override
  String get certificate => 'Certificate';
  @override
  String get publicKey => 'Pampublikong key';
}

// Path: changelogPage
class _Translations$changelogPage$fil_PH extends Translations$changelogPage$en {
  _Translations$changelogPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Hindi ma-load ang tala ng mga pagbabago.';
  @override
  String get translation => 'Pagsasalin';
  @override
  String get mobile => 'Telepono at tablet';
  @override
  String get desktop => 'Kompyuter';
  @override
  String get breaking => 'Pagbabagong hindi tugma sa dating bersyon';
  @override
  String get other => 'Iba pang pagbabago';
  @override
  String get fixes => 'Mga inayos na problema';
  @override
  String get performance => 'Pagganap';
  @override
  String get security => 'Seguridad';
  @override
  String get features => 'Mga bagong tampok';
  @override
  String get title => 'Tala ng mga pagbabago';
  @override
  String get preview => 'Paunang bersyon ng Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Pumili ng folder sa File Explorer para sa susunod na pangkat ng mga file na tatanggapin.',
      'Magbahagi mula sa isang Android app o pumili ng mga file sa Kaze, saka ipadala sa ilang device.',
      'Pinapanatili ng Kaze ang orihinal na oras ng pagbabago ng file kung sinusuportahan ito ng pinagmulan at patutunguhan.',
    ],
    '0.1.0-beta.1': [
      'Makikita pa rin ang mga paboritong device kahit offline. Sa mga napiling device, ang mga online lang ang makakatanggap ng mga file.',
      'Kapag kumokonekta gamit ang IP address, piliin ang bituin para suriin ang device at idagdag ito sa mga paborito.',
      'Sa telepono o tablet, i-tap ang arrow sa tabi ng tatanggap para magpalit ng device. Mananatiling napili ang mga file mo.',
      'Aabisuhan ka ng Kaze kung may mga ibinahaging file na hindi mabuksan. Handa pa ring ipadala ang iba.',
    ],
    '0.1.0-alpha.8': [
      'Sa telepono, i-tap ang icon ng device sa itaas para makita ang mga detalye ng network o i-on o i-off ang pagtanggap.',
      'Sa bawat device, buksan ang mga detalye ng kabilang device at i-on ang “I-sync ang clipboard”. Magpadala ng teksto o mga suportadong file mula sa “Clipboard”, saka i-paste ang mga ito sa kabilang device. Walang maipapadala kung kokopyahin mo lang.',
      'Sa Windows, buksan ang menu ng tagatanggap para tingnan o kanselahin ang napiling folder para sa susunod na pangkat ng mga file. Hindi magbabago ang default na folder.',
      'Buksan ang isang paglilipat sa Kasaysayan para makita kung aling mga file ang natanggap, kahit nakansela ang paglilipat o ilan lang ang dumating.',
      'Kapag hindi nagtagumpay ang paglilipat, ipinapaliwanag na ng Kaze ang nangyari at ang puwede mong gawin.',
      'I-download ang hiwalay na Kaze CLI para sa Windows, macOS o Linux para magpadala ng mga file, folder at teksto mula sa terminal.',
    ],
    '0.1.0-alpha.7': [
      'Sa tablet na may isang panel, pumili ng mga file at media sa itaas ng listahan ng mga device. Lalabas ang mga kalapit na device sa ibaba ng mga kontrol kapag nakakonekta na.',
      'Kapag may dalawang panel, i-tap ang hilera ng device para piliin ito. Gamitin ang bituin para pamahalaan ang mga paborito at ang button ng impormasyon para makita ang mga detalye.',
      'Sa tablet na may dalawang panel, i-tap ang “Magpadala” bago pumili ng device para buksan ang listahan ng mga tatanggap. Pumili ng isa o higit pang device, o isara ang listahan para mapanatili ang draft.',
      'Mananatiling napili ang mga file at tatanggap kapag inikot mo ang tablet, kahit nakabukas ang Mga paborito.',
    ],
    '0.1.0-alpha.6': [
      'I-click ang “Magpadala” sa kompyuter para pumili ng isa o higit pang device. Kung may napili na, magsisimula agad ang paglilipat. Tatandaan ng Kaze ang pagpili mo para sa susunod na pagpapadala.',
      'I-click ang hilera ng device sa kompyuter para piliin ito. Gamitin ang bituin at button ng impormasyon para pamahalaan ang mga paborito o tumingin ng mga detalye nang hindi binabago ang mga napili.',
      'Pareho na ang animation sa pagbukas ng mga detalye ng device, kasaysayan at mga setting. Sinusunod din ang setting para bawasan ang galaw.',
      'Subaybayan ang paglipat ng bawat file. Kapag isinara mo ang mga resulta, mananatiling napili ang mga hindi pa naipapadala.',
      'Buksan ang isang paglilipat sa Kasaysayan para makita ang mga file nito. Hiwalay na ipinapakita ang mga dating tala na walang numero ng pangkat.',
      'Sa Android, i-save ang mga natanggap na file sa folder na Mga download ng system. Pinapanatili ang oras ng huling pagbabago ng mga larawang ibinahagi mula sa gallery kung available ito.',
      'Gamit ang ibinahaging link, i-download ang mga napiling file o ang buong pangkat bilang isang ZIP.',
      'Piliin ang Android APK para sa device mo para mas maliit ang ida-download na update.',
    ],
    '0.1.0-alpha.5': [
      'Hanapin ang icon ng chipmunk sa kompyuter at telepono.',
      'Subukan ang mga bagong kulay na hango sa kastanyas sa maliwanag o madilim na tema. Piliin ang Kaze sa Mga setting → Kulay para lumipat mula sa kulay ng system o sa pasadyang kulay.',
      'Makikita rin ang chipmunk sa mga icon na sumusunod sa tema, Mga Mabilisang Setting at mga notification ng paglilipat sa Android.',
      'Sa macOS, mawawala ang dating resulta sa icon sa Dock kapag isinara mo ang resulta ng paglilipat o nagsimula ka ng panibago.',
    ],
    '0.1.0-alpha.4': [
      'Kapag nakatagilid ang telepono, magkatabi ang mga file at device sa malapit. Kita pa rin ang button sa pagpapadala habang nag-i-scroll sa mga file.',
      'Ikutin ang tablet o baguhin ang laki ng hati ng screen nang hindi nawawala ang mga napiling file at device. Dalawang panel ang makikita sa malalapad na window.',
      'Mag-scroll sa mga larawang ibinahagi mula sa Android habang nilo-load sa background ang maliliit na preview.',
      'Kapag isinara ang panel ng pagbabahagi, hindi na sisilip sandali ang ibang device o ang blangkong screen ng Kaze.',
      'Nasa isang linya pa rin ang mahahabang pangalan kapag sinusuri ang mga papasok na file.',
    ],
    '0.1.0-alpha.3': [
      'Subaybayan ang progreso sa pahina ng paglilipat at buksan ang patutunguhang folder mula sa hilera ng device.',
      'Suriin ang mga papasok na file, mensahe at link sa pahina ng paglilipat. Pagkatapos, babalik ka sa mga dati mong pinili.',
      'Kapag nagbahagi mula sa ibang Android app, makikita pa rin ang pinagmulang app sa likod ng panel ng Kaze.',
      'Hanapin ang Kaze sa menu na “Ipadala sa” sa File Explorer.',
    ],
    '0.1.0-alpha.2': [
      'Mananatiling magkatabi ang mga device sa malapit at ang mga napiling file kapag binago ang laki, pinalaki nang todo o ibinalik sa dating laki ang window sa kompyuter.',
      'I-on ang “Tandaan ang laki at posisyon ng window” sa Mga setting para muling buksan ang Kaze sa huling karaniwang laki ng window.',
    ],
    '0.1.0-alpha.1': [
      'Magpadala ng mga file mula sa kompyuter o pumili ng folder para sa susunod na pangkat ng mga file na tatanggapin.',
      'Magbahagi mula sa isang app sa telepono, suriin ang mga napili, saka pumili ng isa o higit pang device.',
      'Pinapanatili ng Kaze ang orihinal na oras ng pagbabago ng file kung sinusuportahan ito ng pinagmulan at patutunguhan.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$fil_PH extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Ano ang bago sa ${version}';
  @override
  late final _Translations$whatsNewPage$changes$fil_PH changes = _Translations$whatsNewPage$changes$fil_PH._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$fil_PH extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Adorable',
    'Beautiful',
    'Big',
    'Bright',
    'Clean',
    'Clever',
    'Cool',
    'Cute',
    'Cunning',
    'Determined',
    'Energetic',
    'Efficient',
    'Fantastic',
    'Fast',
    'Fine',
    'Fresh',
    'Good',
    'Gorgeous',
    'Great',
    'Handsome',
    'Hot',
    'Kind',
    'Lovely',
    'Mystic',
    'Neat',
    'Nice',
    'Patient',
    'Pretty',
    'Powerful',
    'Rich',
    'Secret',
    'Smart',
    'Solid',
    'Special',
    'Strategic',
    'Strong',
    'Tidy',
    'Wise',
  ];
  @override
  List<String> get fruits => [
    'Apple',
    'Avocado',
    'Banana',
    'Blackberry',
    'Blueberry',
    'Broccoli',
    'Carrot',
    'Cherry',
    'Coconut',
    'Grape',
    'Lemon',
    'Lettuce',
    'Mango',
    'Melon',
    'Mushroom',
    'Onion',
    'Orange',
    'Papaya',
    'Peach',
    'Pear',
    'Pineapple',
    'Potato',
    'Pumpkin',
    'Raspberry',
    'Strawberry',
    'Tomato',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$fil_PH extends Translations$dialogs$en {
  _Translations$dialogs$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$fil_PH addFile = _Translations$dialogs$addFile$fil_PH._(_root);
  @override
  late final _Translations$dialogs$openFile$fil_PH openFile = _Translations$dialogs$openFile$fil_PH._(_root);
  @override
  late final _Translations$dialogs$addressInput$fil_PH addressInput = _Translations$dialogs$addressInput$fil_PH._(_root);
  @override
  late final _Translations$dialogs$cancelSession$fil_PH cancelSession = _Translations$dialogs$cancelSession$fil_PH._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$fil_PH cannotOpenFile = _Translations$dialogs$cannotOpenFile$fil_PH._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$fil_PH encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$fil_PH._(
    _root,
  );
  @override
  late final _Translations$dialogs$errorDialog$fil_PH errorDialog = _Translations$dialogs$errorDialog$fil_PH._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$fil_PH favoriteDialog = _Translations$dialogs$favoriteDialog$fil_PH._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$fil_PH favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$fil_PH._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$fil_PH favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$fil_PH._(_root);
  @override
  late final _Translations$dialogs$fileInfo$fil_PH fileInfo = _Translations$dialogs$fileInfo$fil_PH._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$fil_PH fileNameInput = _Translations$dialogs$fileNameInput$fil_PH._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$fil_PH historyClearDialog = _Translations$dialogs$historyClearDialog$fil_PH._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$fil_PH localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$fil_PH._(
    _root,
  );
  @override
  late final _Translations$dialogs$messageInput$fil_PH messageInput = _Translations$dialogs$messageInput$fil_PH._(_root);
  @override
  late final _Translations$dialogs$noFiles$fil_PH noFiles = _Translations$dialogs$noFiles$fil_PH._(_root);
  @override
  late final _Translations$dialogs$noPermission$fil_PH noPermission = _Translations$dialogs$noPermission$fil_PH._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$fil_PH notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$fil_PH._(
    _root,
  );
  @override
  late final _Translations$dialogs$qr$fil_PH qr = _Translations$dialogs$qr$fil_PH._(_root);
  @override
  late final _Translations$dialogs$quickActions$fil_PH quickActions = _Translations$dialogs$quickActions$fil_PH._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$fil_PH quickSaveNotice = _Translations$dialogs$quickSaveNotice$fil_PH._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$fil_PH quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$fil_PH._(_root);
  @override
  late final _Translations$dialogs$pin$fil_PH pin = _Translations$dialogs$pin$fil_PH._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$fil_PH sendModeHelp = _Translations$dialogs$sendModeHelp$fil_PH._(_root);
  @override
  late final _Translations$dialogs$zoom$fil_PH zoom = _Translations$dialogs$zoom$fil_PH._(_root);
}

// Path: sanitization
class _Translations$sanitization$fil_PH extends Translations$sanitization$en {
  _Translations$sanitization$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Hindi puwedeng walang pangalan ang file';
  @override
  String get invalid => 'May hindi pinapayagang character sa pangalan ng file';
}

// Path: tray
class _Translations$tray$fil_PH extends Translations$tray$en {
  _Translations$tray$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Lumabas sa Kaze';
  @override
  String get closeWindows => 'Lumabas';
}

// Path: web
class _Translations$web$fil_PH extends Translations$web$en {
  _Translations$web$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Ilagay ang PIN';
  @override
  String get invalidPin => 'Hindi wasto ang PIN';
  @override
  String get tooManyAttempts => 'Masyado nang maraming pagsubok';
  @override
  String get rejected => 'Tinanggihan';
  @override
  String get files => 'Mga file';
  @override
  String get fileName => 'Pangalan ng file';
  @override
  String get size => 'Laki';
}

// Path: assetPicker
class _Translations$assetPicker$fil_PH extends Translations$assetPicker$en {
  _Translations$assetPicker$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Kumpirmahin';
  @override
  String get cancel => 'Kanselahin';
  @override
  String get edit => 'Baguhin';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Hindi ma-load';
  @override
  String get original => 'Orihinal';
  @override
  String get preview => 'Silipin';
  @override
  String get select => 'Piliin';
  @override
  String get emptyList => 'Walang laman ang listahan';
  @override
  String get unSupportedAssetType => 'Hindi suportado ang ganitong uri ng file.';
  @override
  String get unableToAccessAll => 'Hindi ma-access ang lahat ng file sa device';
  @override
  String get viewingLimitedAssetsTip => 'Ang mga file at album lang na puwedeng ma-access ng app ang makikita.';
  @override
  String get changeAccessibleLimitedAssets => 'I-tap para palitan ang mga file na maa-access';
  @override
  String get accessAllTip =>
      'Ilang file lang ang maa-access ng app. Sa mga setting ng system, payagan ang app na ma-access ang lahat ng media sa device.';
  @override
  String get goToSystemSettings => 'Pumunta sa mga setting ng system';
  @override
  String get accessLimitedAssets => 'Magpatuloy nang may limitadong access';
  @override
  String get accessiblePathName => 'Mga file na maa-access';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Larawan';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Iba pang media';
  @override
  String get sActionPlayHint => 'i-play';
  @override
  String get sActionPreviewHint => 'silipin';
  @override
  String get sActionSelectHint => 'piliin';
  @override
  String get sActionSwitchPathLabel => 'baguhin ang lokasyon';
  @override
  String get sActionUseCameraHint => 'gamitin ang camera';
  @override
  String get sNameDurationLabel => 'tagal';
  @override
  String get sUnitAssetCountLabel => 'bilang';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$fil_PH extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Pangalan ng device:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$fil_PH extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Magtanong sa bawat pagkakataon';
  @override
  String get favorites => 'Mga paborito lang';
  @override
  String get on => 'Lahat ng device';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$fil_PH extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Pumili ng nilalaman';
  @override
  String get contentHint => 'Mga file, folder, larawan o teksto';
  @override
  String get receiverOff => 'Naka-off ang pagtanggap';
  @override
  String get stoppingReceiver => 'Inihihinto ang pagtanggap';
  @override
  String get receiverInUse => 'Puwede mo itong baguhin kapag tapos na ang paglilipat at pagbabahagi.';
  @override
  String get receiverChanged => 'Nagbago ang katayuan ng pagtanggap. Suriin ito at subukan ulit.';
  @override
  String get receiverStopFailed => 'Hindi makumpirma kung nahinto na ang pagtanggap.';
  @override
  String selected({required Object n}) => '${n} ang napili';
  @override
  String get clear => 'Alisin lahat';
  @override
  String get cleared => 'Inalis ang mga napili';
  @override
  String get undo => 'I-undo';
  @override
  String get newDevice => 'Magdagdag ng device';
  @override
  String get to => 'Ipadala sa';
  @override
  String several({required Object n}) => 'Ipadala sa ${n} device';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Maghanap ng mga file';
  @override
  String get browseHint => 'Pumili ng ilang file gamit ang tagapili ng file ng system';
  @override
  String get folder => 'Pumili ng folder';
  @override
  String get folderHint => 'Isama ang mga file sa mga subfolder';
  @override
  String get emptyFolder => 'Walang maipapadalang file sa folder na ito.';
  @override
  String get receive => 'Tanggapin ang mga file?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$fil_PH extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Handang ipadala';
  @override
  String get empty => 'Wala pang napili';
  @override
  String pasteHint({required Object shortcut}) => 'Pindutin ang ${shortcut} para mag-paste ng mga file, larawan o teksto';
  @override
  String get remove => 'Alisin sa mga napili';
  @override
  String get clear => 'Alisin ang lahat ng napili';
  @override
  String get title => 'Mga napili';
  @override
  String files({required Object files}) => '${files} file ang napili';
  @override
  String size({required Object size}) => 'Laki: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$fil_PH extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Camera';
  @override
  String get albums => 'Mga album';
  @override
  String get images => 'Mga larawan';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Mga video';
  @override
  String get otherFiles => 'Iba pang file';
  @override
  String get file => 'File';
  @override
  String get folder => 'Folder';
  @override
  String get media => 'Media';
  @override
  String get text => 'Teksto';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Clipboard';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$fil_PH extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Isang tatanggap';
  @override
  String get multiple => 'Maraming tatanggap';
  @override
  String get link => 'Ibahagi gamit ang link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$fil_PH extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pangkalahatan';
  @override
  String get brightness => 'Tema';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$fil_PH brightnessOptions =
      _Translations$settingsTab$general$brightnessOptions$fil_PH._(_root);
  @override
  String get color => 'Kulay';
  @override
  late final _Translations$settingsTab$general$colorOptions$fil_PH colorOptions = _Translations$settingsTab$general$colorOptions$fil_PH._(_root);
  @override
  String get language => 'Wika';
  @override
  late final _Translations$settingsTab$general$languageOptions$fil_PH languageOptions = _Translations$settingsTab$general$languageOptions$fil_PH._(
    _root,
  );
  @override
  String get saveWindowPlacement => 'I-save ang posisyon ng window paglabas';
  @override
  String get saveWindowPlacementWindows => 'Tandaan ang laki at posisyon ng window';
  @override
  String get alwaysOnTop => 'Laging nasa itaas';
  @override
  String get alwaysOnTopUnavailable => 'Hindi suportado sa Wayland';
  @override
  String get minimizeToTray => 'I-minimize sa system tray o menu bar kapag isinara';
  @override
  String get launchAtStartup => 'Awtomatikong simulan pagka-log in';
  @override
  String get launchMinimized => 'Itago ang window kapag awtomatikong nagsimula';
  @override
  String get showInContextMenu => 'Ipakita ang Kaze sa mga menu ng File Explorer';
  @override
  String get contextMenuHint =>
      'I-right-click ang mga file at piliin ang Ipadala sa → Kaze. Para tumanggap sa isang folder, i-right-click ang bakanteng bahagi sa loob nito.';
  @override
  String get softwareRendering => 'Pag-render gamit ang software';
  @override
  String get softwareRenderingDescription =>
      'Gamitin kung blangko ang window, may problema sa display o kusang nagsasara ang app pagbukas. Magkakabisa pagkatapos mag-restart.';
  @override
  String get animations => 'Mga animation';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$fil_PH extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tumanggap';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Awtomatikong tapusin';
  @override
  String get destination => 'I-save sa folder';
  @override
  String get downloads => 'Mga download';
  @override
  String get saveToGallery => 'I-save ang media sa gallery';
  @override
  String get saveToHistory => 'I-save sa kasaysayan';
  @override
  String get verifyChecksums => 'I-verify ang mga checksum kapag tumatanggap ng mga file';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$fil_PH extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Magpadala';
  @override
  String get shareViaLinkAutoAccept => 'Awtomatikong tanggapin ang mga kahilingan kapag nagbabahagi gamit ang link';
  @override
  String get createChecksums => 'Gumawa ng mga checksum kapag nagpapadala ng mga file';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$fil_PH extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Network';
  @override
  String get needRestart => 'I-restart ang pagtanggap para magkabisa ang mga pagbabago';
  @override
  String get server => 'Tagatanggap ng file';
  @override
  String get alias => 'Pangalan ng device';
  @override
  String get deviceType => 'Uri ng device';
  @override
  late final _Translations$settingsTab$network$deviceTypes$fil_PH deviceTypes = _Translations$settingsTab$network$deviceTypes$fil_PH._(_root);
  @override
  String get deviceModel => 'Modelo ng device';
  @override
  String get port => 'Port';
  @override
  String get network => 'Network';
  @override
  late final _Translations$settingsTab$network$networkOptions$fil_PH networkOptions = _Translations$settingsTab$network$networkOptions$fil_PH._(
    _root,
  );
  @override
  String get discoveryTimeout => 'Limitasyon sa oras ng paghahanap (ms)';
  @override
  String get invalidTimeout => 'Maglagay ng buong bilang ng millisecond na higit sa 0.';
  @override
  String get useSystemName => 'Gamitin ang pangalan ng system';
  @override
  String get generateRandomAlias => 'Gumawa ng pangalan ng device';
  @override
  String portWarning({required Object defaultPort}) =>
      'Maaaring hindi ka makita ng ibang device kung pasadya ang port. Default na port: ${defaultPort}';
  @override
  String get encryption => 'Pag-encrypt';
  @override
  String get multicastGroup => 'Address ng multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Maaaring hindi ka makita ng ibang device kung pasadya ang address ng multicast. Default na address: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$fil_PH extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Iba Pa';
  @override
  String get support => 'Suportahan ang LocalSend';
  @override
  String get donate => 'Mag-donate';
  @override
  String get privacyPolicy => 'Patakaran sa Privacy';
  @override
  String get termsOfUse => 'Mga Tuntunin sa Paggamit';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$fil_PH extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Hindi natapos ang pagkilos na ito. Suriin ang iyong mga pahintulot o tingnan mismo ang mga setting ng firewall.';
  @override
  String confirm({required Object port}) =>
      'Papayagan ng mga tuntuning ito ang mga papasok na koneksyong TCP at UDP sa port ${port} sa lahat ng profile ng network. Hihingi ang Windows ng pahintulot ng administrator.';
  @override
  String get preview => 'Suriin ang mga utos sa firewall';
  @override
  String get symptom => 'Nakapagpapadala pero hindi nakatatanggap';
  @override
  String solution({required Object port}) =>
      'Tingnan kung pinapayagan ng firewall ang Kaze na tumanggap ng mga koneksyong TCP at UDP sa port ${port}.';
  @override
  String get openFirewall => 'Buksan ang mga setting ng firewall';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$fil_PH extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Hindi mahanap ang device';
  @override
  String get solution =>
      'Ikonekta ang dalawang device sa iisang lokal na network. Ihambing ang port, address ng multicast at mga setting ng pag-encrypt. Puwede ka ring kumonekta gamit ang IP address mula sa listahan ng mga device.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$fil_PH extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Hindi makakonekta ang alinmang device';
  @override
  String get solution =>
      'Tiyaking naka-on ang pagtanggap sa dalawang device. Pinaghihiwalay ng ilang guest network ang mga device. Sumubok ng network na nagpapahintulot sa mga device na mag-ugnayan.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$fil_PH extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Buksan ang file';
  @override
  String get showInFolder => 'Ipakita sa folder';
  @override
  String get info => 'Impormasyon';
  @override
  String get deleteFromHistory => 'Alisin sa kasaysayan';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$fil_PH extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Pangalan';
  @override
  String get version => 'Bersyon';
  @override
  String protocol({required Object version}) => 'Protokol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$fil_PH extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mga detalye ng koneksyon';
  @override
  String get copy => 'Kopyahin ang address at port';
  @override
  String get encrypted => 'Naka-encrypt ang koneksyon';
  @override
  String get unencrypted => 'Hindi naka-encrypt ang koneksyon';
  @override
  String get mixed => 'Hindi naka-encrypt ang ilang address';
  @override
  String get unavailable => 'Walang available na lokal na address';
  @override
  String get you => 'Ikaw';
  @override
  String get outgoing => 'Mula sa device na ito';
  @override
  String get incoming => 'Mula sa kabilang device';
  @override
  String get unreachable => 'Walang makonektahang address';
  @override
  String get works => 'Gumagana';
  @override
  String get notTested => 'Hindi pa nasubukan';
  @override
  String get failed => 'Nabigo';
  @override
  String get notSeen => 'Hindi pa nakita';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$fil_PH extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kasaysayan ng koneksyon';
  @override
  String get empty => 'Wala pang naitalang koneksyon.';
  @override
  String get refresh => 'I-refresh ang kasaysayan';
  @override
  String get copy => 'Kopyahin ang kasaysayan ng koneksyon';
  @override
  String outbound({required Object protocol, required Object host}) => 'Nakakonekta gamit ang ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Hindi makakonekta gamit ang ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Kumonekta rito gamit ang ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Nakatanggap ng abiso sa multicast (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$fil_PH extends Translations$progressPage$total$en {
  _Translations$progressPage$total$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$fil_PH title = _Translations$progressPage$total$title$fil_PH._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Mga file: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Laki: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Bilis: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$fil_PH extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fil'))(
    h,
    other: '${h} oras',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$fil_PH extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$fil_PH v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$fil_PH._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$fil_PH extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Idagdag sa mga napili';
  @override
  String get content => 'Ano ang gusto mong idagdag?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$fil_PH extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Buksan ang file';
  @override
  String get content => 'Gusto mo bang buksan ang natanggap na file?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$fil_PH extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kumonekta sa device';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP address';
  @override
  String get recentlyUsed => 'Huling ginamit:';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$fil_PH extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ihinto ang paglilipat na ito?';
  @override
  String get content => 'Kailangang ipadala ulit ang mga file na hindi pa tapos ilipat.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$fil_PH extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hindi mabuksan ang file';
  @override
  String content({required Object file}) => 'Tingnan kung inilipat, pinalitan ng pangalan o binura ang “${file}”.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$fil_PH extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Naka-off ang pag-encrypt';
  @override
  String get content => 'Kapag naka-off ang pag-encrypt, dumadaan ang mga paglilipat sa HTTP na walang encryption.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$fil_PH extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$fil_PH extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mga paborito';
  @override
  String get noFavorites => 'Wala pang paboritong device.';
  @override
  String get addFavorite => 'Magdagdag';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$fil_PH extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Alisin sa mga paborito';
  @override
  String content({required Object name}) => 'Alisin ang “${name}” sa mga paborito?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$fil_PH extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Nasa mga paborito na ang device na ito. I-save para ma-update ang mga detalye nito.';
  @override
  String get titleAdd => 'Idagdag sa mga paborito';
  @override
  String get titleEdit => 'Baguhin ang paborito';
  @override
  String get name => 'Pangalan ng device';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'IP address';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Maglagay ng buong numero mula 1 hanggang 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$fil_PH extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Impormasyon sa file';
  @override
  String get fileName => 'Pangalan ng file:';
  @override
  String get path => 'Lokasyon:';
  @override
  String get size => 'Laki:';
  @override
  String get sender => 'Nagpadala:';
  @override
  String get time => 'Oras:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$fil_PH extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Palitan ang pangalan ng file';
  @override
  String original({required Object original}) => 'Orihinal: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$fil_PH extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Burahin ang kasaysayan';
  @override
  String get content => 'Burahin ang buong kasaysayan?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$fil_PH extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Hindi mabuksan ang mga setting. Suriin mismo ang mga pahintulot ng Kaze.';
  @override
  String get title => 'Payagan ang access sa lokal na network';
  @override
  String get description =>
      'Sa mga setting ng system, payagang gamitin ng Kaze ang lokal na network para makahanap ng mga device sa malapit at makapaglipat ng mga file.';
  @override
  String get gotoSettings => 'Buksan ang mga setting';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$fil_PH extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mag-type ng mensahe';
  @override
  String get multiline => 'Maraming linya';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$fil_PH extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Walang napiling file';
  @override
  String get content => 'Pumili ng kahit isang file.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$fil_PH extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Walang pahintulot';
  @override
  String get content => 'Tinanggihan ang access. Suriin ang mga pahintulot ng Kaze sa Mga setting.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$fil_PH extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hindi available';
  @override
  String get content => 'Ang feature na ito ay available lamang sa:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$fil_PH extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR Code';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$fil_PH extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Palitan ang mga pangalan nang sabay-sabay';
  @override
  String get counter => 'Mga numero';
  @override
  String get prefix => 'Idadagdag sa unahan ng pangalan';
  @override
  String get padZero => 'Magdagdag ng mga zero sa unahan';
  @override
  String get sortBeforeCount => 'Pagbukud-bukurin muna ayon sa pangalan';
  @override
  String get random => 'Walang takdang ayos';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$fil_PH extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Makakapagpadala sa iyo ng mga file ang sinuman sa network na ito nang hindi muna humihingi ng pahintulot.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$fil_PH extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Awtomatikong tatanggap ang Kaze ng mga file mula sa mga paborito mong device.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$fil_PH extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Kailangan ng PIN na ito para mabuksan ang link sa pag-download.';
  @override
  String get receiveHint => 'Kailangang ilagay ng magpapadala ang PIN na ito para makapagpadala ng mga file sa device na ito.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Mali ang PIN. Subukan ulit.';
  @override
  String get setTitle => 'Magtakda ng PIN';
  @override
  String get title => 'Ilagay ang PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$fil_PH extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mga paraan ng pagpapadala';
  @override
  String get single => 'Magpadala sa isang device at alisin ang mga napili pagkatapos ng paglilipat.';
  @override
  String get multiple => 'Panatilihin ang mga napili para maipadala rin sa iba pang device.';
  @override
  String get link => 'Magbahagi ng link para ma-download ng iba sa parehong network ang mga napiling file gamit ang browser.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$fil_PH extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Palakihin ang link';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$fil_PH extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Ayon sa system';
  @override
  String get dark => 'Madilim';
  @override
  String get light => 'Maliwanag';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$fil_PH extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Ayon sa system';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Pasadya';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$fil_PH extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Ayon sa system';
  @override
  String get search => 'Maghanap ng wika';
  @override
  String get noResults => 'Walang tumugmang wika';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$fil_PH extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Telepono o tablet';
  @override
  String get desktop => 'Kompyuter';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Linya ng utos';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$fil_PH extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Lahat';
  @override
  String get filtered => 'Na-filter';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$fil_PH extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Kabuuang progreso (${time})';
  @override
  String get finishedError => 'Natapos nang may error';
  @override
  String get canceledSender => 'Kinansela ng nagpadala';
  @override
  String get canceledReceiver => 'Kinansela ng tatanggap';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$fil_PH extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$fil_PH._(TranslationsFilPh root) : this._root = root, super.internal(root);

  final TranslationsFilPh _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Hindi na pinapabagal ng encryption ang mga paglilipat. Muling na-enable ito sa device na ito kung na-off mo ito dati.',
    'Awtomatiko nang tinatanggap ang mga kahilingan mula sa mga paborito. Naka-on ito bilang default at maaaring i-disable sa mga setting.',
    'Sa Android, nagpapatuloy ang mga paglilipat habang nasa background ang app o naka-off ang screen. Sa iOS, kailangan pa ring manatili sa foreground ang app.',
  ];
}
