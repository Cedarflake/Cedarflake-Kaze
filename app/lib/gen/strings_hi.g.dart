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
class TranslationsHi extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsHi({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.hi,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <hi>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsHi _root = this; // ignore: unused_field

  @override
  TranslationsHi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHi(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$hi safety = _Translations$safety$hi._(_root);
  @override
  late final _Translations$failures$hi failures = _Translations$failures$hi._(_root);
  @override
  late final _Translations$general$hi general = _Translations$general$hi._(_root);
  @override
  late final _Translations$receiveTab$hi receiveTab = _Translations$receiveTab$hi._(_root);
  @override
  late final _Translations$favoriteDevices$hi favoriteDevices = _Translations$favoriteDevices$hi._(_root);
  @override
  late final _Translations$sendTab$hi sendTab = _Translations$sendTab$hi._(_root);
  @override
  late final _Translations$settingsTab$hi settingsTab = _Translations$settingsTab$hi._(_root);
  @override
  late final _Translations$troubleshootPage$hi troubleshootPage = _Translations$troubleshootPage$hi._(_root);
  @override
  late final _Translations$networkInterfacesPage$hi networkInterfacesPage = _Translations$networkInterfacesPage$hi._(_root);
  @override
  late final _Translations$receiveHistoryPage$hi receiveHistoryPage = _Translations$receiveHistoryPage$hi._(_root);
  @override
  late final _Translations$apkPickerPage$hi apkPickerPage = _Translations$apkPickerPage$hi._(_root);
  @override
  late final _Translations$deviceDetailsPage$hi deviceDetailsPage = _Translations$deviceDetailsPage$hi._(_root);
  @override
  late final _Translations$verifyPage$hi verifyPage = _Translations$verifyPage$hi._(_root);
  @override
  late final _Translations$receivePage$hi receivePage = _Translations$receivePage$hi._(_root);
  @override
  late final _Translations$receiveOptionsPage$hi receiveOptionsPage = _Translations$receiveOptionsPage$hi._(_root);
  @override
  late final _Translations$sendPage$hi sendPage = _Translations$sendPage$hi._(_root);
  @override
  late final _Translations$progressPage$hi progressPage = _Translations$progressPage$hi._(_root);
  @override
  late final _Translations$webSharePage$hi webSharePage = _Translations$webSharePage$hi._(_root);
  @override
  late final _Translations$webReceivePage$hi webReceivePage = _Translations$webReceivePage$hi._(_root);
  @override
  late final _Translations$aboutPage$hi aboutPage = _Translations$aboutPage$hi._(_root);
  @override
  late final _Translations$donationPage$hi donationPage = _Translations$donationPage$hi._(_root);
  @override
  late final _Translations$diagnostics$hi diagnostics = _Translations$diagnostics$hi._(_root);
  @override
  late final _Translations$changelogPage$hi changelogPage = _Translations$changelogPage$hi._(_root);
  @override
  late final _Translations$whatsNewPage$hi whatsNewPage = _Translations$whatsNewPage$hi._(_root);
  @override
  late final _Translations$aliasGenerator$hi aliasGenerator = _Translations$aliasGenerator$hi._(_root);
  @override
  late final _Translations$dialogs$hi dialogs = _Translations$dialogs$hi._(_root);
  @override
  late final _Translations$sanitization$hi sanitization = _Translations$sanitization$hi._(_root);
  @override
  late final _Translations$tray$hi tray = _Translations$tray$hi._(_root);
  @override
  late final _Translations$web$hi web = _Translations$web$hi._(_root);
  @override
  late final _Translations$assetPicker$hi assetPicker = _Translations$assetPicker$hi._(_root);
}

// Path: safety
class _Translations$safety$hi extends Translations$safety$en {
  _Translations$safety$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'डिवाइस की पहचान सत्यापित नहीं है';
  @override
  String get review => 'स्वीकार करने से पहले स्रोत जाँचें';
  @override
  String get manual => 'फ़ाइल मैनेजर से खोलें';
  @override
  String get manualHint => 'Kaze ने फ़ाइल सहेज ली है, लेकिन इसे नहीं खोलेगा। खोलने से पहले फ़ाइल का नाम और स्रोत जाँचें।';
}

// Path: failures
class _Translations$failures$hi extends Translations$failures$en {
  _Translations$failures$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'इतिहास अपडेट नहीं हो सका। फिर कोशिश करें।';
  @override
  String get deviceName => 'डिवाइस का नाम नहीं मिला। नाम दर्ज करें या नया नाम जनरेट करें।';
  @override
  String get setting => 'यह सेटिंग सहेजी नहीं जा सकी। फिर कोशिश करें।';
  @override
  String get pinLimit => 'दोबारा भेजने से पहले प्राप्तकर्ता से PIN जाँचने और फ़ाइलें पाने की सेवा फिर से शुरू करने को कहें।';
  @override
  String get clipboardRead => 'क्लिपबोर्ड पढ़ा नहीं जा सका। आइटम दोबारा कॉपी करके फिर कोशिश करें।';
  @override
  String get clipboardWrite => 'क्लिपबोर्ड अपडेट नहीं हो सका';
  @override
  String get clipboardWriteHint => 'सामग्री Kaze में मिल गई है। इसे ट्रांसफ़र से कॉपी करें।';
  @override
  String get clipboardRevoked => 'इस डिवाइस के लिए क्लिपबोर्ड सिंक बंद है। सामान्य तरीके से भेजने के लिए नया ट्रांसफ़र शुरू करें।';
  @override
  String get clipboardMissing => 'कॉपी की गई फ़ाइल अब उपलब्ध नहीं है। इसे फिर से कॉपी करें।';
  @override
  String get unreachable => 'फ़ाइलें पाने वाले डिवाइस से कनेक्ट नहीं हो पा रहा है';
  @override
  String get unreachableHint => 'दोनों डिवाइस एक ही नेटवर्क से जोड़ें। दूसरे डिवाइस पर Kaze खोलें और फ़ाइलें पाना चालू करें।';
  @override
  String get address => 'इस डिवाइस से कनेक्ट नहीं हो पा रहा है';
  @override
  String get addressHint => 'पता और पोर्ट जाँचें। पक्का करें कि दूसरा डिवाइस फ़ाइलें पाने के लिए तैयार है।';
  @override
  String get localAddress => 'यह पता इसी डिवाइस का है';
  @override
  String get localAddressHint => 'जिस डिवाइस से जुड़ना है, उसका पता दर्ज करें।';
  @override
  String get identity => 'डिवाइस की पहचान सत्यापित नहीं हो सकी';
  @override
  String get identityHint => 'दूसरे व्यक्ति से डिवाइस की जानकारी का मिलान करें, फिर डिवाइस दोबारा चुनें।';
  @override
  String get timeout => 'कनेक्शन का समय खत्म हो गया';
  @override
  String get timeoutHint => 'दोनों डिवाइस का कनेक्शन जाँचें और फिर कोशिश करें।';
  @override
  String get interrupted => 'ट्रांसफ़र बीच में रुक गया';
  @override
  String get interruptedHint => 'देखें कि कौन सी फ़ाइलें मिली हैं। दोबारा कनेक्ट होने पर भेजने वाला बाकी फ़ाइलें फिर से भेज सकता है।';
  @override
  String get busy => 'पिछला ट्रांसफ़र अभी खत्म हो रहा है';
  @override
  String get busyHint => 'कुछ देर बाद फिर कोशिश करें।';
  @override
  String get expired => 'अनुरोध की समय सीमा खत्म हो गई';
  @override
  String get expiredHint => 'भेजने वाले से फ़ाइलें दोबारा भेजने को कहें।';
  @override
  String get checksum => 'फ़ाइल का सत्यापन नहीं हो सका';
  @override
  String get checksumHint => 'मिला हुआ डेटा मूल फ़ाइल से मेल नहीं खाता। दोबारा ट्रांसफ़र करें।';
  @override
  String get storage => 'स्टोरेज में जगह कम है';
  @override
  String get storageHint => 'जगह खाली करें या दूसरा फ़ोल्डर चुनें, फिर भेजने वाले से बाकी फ़ाइलें दोबारा भेजने को कहें।';
  @override
  String get save => 'फ़ाइल सहेजी नहीं जा सकी';
  @override
  String get saveHint => 'फ़ोल्डर और उसमें फ़ाइलें सहेजने की अनुमति जाँचें, फिर भेजने वाले से दोबारा कोशिश करने को कहें।';
  @override
  String get unreadable => 'फ़ाइल पढ़ी नहीं जा रही है';
  @override
  String get unreadableHint => 'जाँचें कि फ़ाइल अब भी उसी जगह है और उसे फिर से चुनें।';
  @override
  String get send => 'भेजने का काम पूरा नहीं हुआ';
  @override
  String get sendHint => 'चुनी गई फ़ाइलें और उन्हें पाने वाला डिवाइस जाँचें, फिर कोशिश करें।';
  @override
  String get receive => 'फ़ाइलें पाने का काम पूरा नहीं हुआ';
  @override
  String get receiveHint => 'फ़ाइलें सहेजने का फ़ोल्डर और नेटवर्क जाँचें, फिर भेजने वाले से दोबारा कोशिश करने को कहें।';
  @override
  String get notSent => 'भेजा नहीं गया';
  @override
  String get notReceived => 'नहीं मिला';
  @override
  String get unconfirmed => 'फ़ाइलें पहुँचने की पुष्टि नहीं हो सकी';
  @override
  String get unconfirmedHint => 'दोबारा भेजने से पहले दूसरे डिवाइस पर देखें कि फ़ाइलें मिली हैं या नहीं।';
  @override
  String get startup => 'Kaze शुरू नहीं हो सका';
  @override
  String get startupHint => 'Kaze बंद करके फिर खोलें।';
  @override
  String get receiver => 'फ़ाइलें पाने की सेवा शुरू नहीं हो सकी। नेटवर्क और पोर्ट की सेटिंग्स जाँचें और फिर कोशिश करें।';
  @override
  String get folder => 'फ़ोल्डर नहीं खुल सका। जाँचें कि वह अब भी उसी जगह है।';
  @override
  String get gallery => 'फ़ोटो नहीं खुल सकीं। सहेजे गए आइटम देखने के लिए गैलरी ऐप खोलें।';
  @override
  String get destination => 'इस फ़ोल्डर में सहेज नहीं सकते। कोई और फ़ोल्डर चुनें।';
  @override
  String get copy => 'क्लिपबोर्ड पर कॉपी नहीं हो सका। फिर कोशिश करें।';
  @override
  String get openLink => 'लिंक नहीं खुल सका। पता जाँचें या इसे कॉपी करके ब्राउज़र में खोलें।';
  @override
  String get logs => 'कनेक्शन का इतिहास लोड नहीं हो सका';
  @override
  String get refreshLogs => 'रीफ़्रेश नहीं हो सका। पिछली जानकारी दिखाई जा रही है।';
  @override
  String get shareLink => 'नेटवर्क जाँचें और पक्का करें कि फ़ाइलें पाना चालू है। फिर कोशिश करें।';
  @override
  String get share => 'ये आइटम शेयर नहीं हो सके। फ़ाइलें या डिवाइस दोबारा चुनें।';
  @override
  String get favorite => 'पसंदीदा डिवाइस की सूची अपडेट नहीं हो सकी। फिर कोशिश करें।';
  @override
  String get nickname => 'उपनाम सहेजा नहीं जा सका। फिर कोशिश करें।';
  @override
  String get summary => 'ट्रांसफ़र अधूरा है';
}

// Path: general
class _Translations$general$hi extends Translations$general$en {
  _Translations$general$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'स्वीकार करें';
  @override
  String get accepted => 'स्वीकृत';
  @override
  String get add => 'जोड़ें';
  @override
  String get advanced => 'उन्नत';
  @override
  String get cancel => 'रद्द करें';
  @override
  String get close => 'बंद करें';
  @override
  String get confirm => 'पुष्टि करें';
  @override
  String get continueStr => 'जारी रखें';
  @override
  String get copy => 'कॉपी करें';
  @override
  String get copiedToClipboard => 'क्लिपबोर्ड पर कॉपी किया गया';
  @override
  String get decline => 'अस्वीकार करें';
  @override
  String get done => 'हो गया';
  @override
  String get delete => 'हटाएँ';
  @override
  String get edit => 'संपादित करें';
  @override
  String get error => 'त्रुटि';
  @override
  String get example => 'उदाहरण';
  @override
  String get files => 'फ़ाइलें';
  @override
  String get finished => 'पूरा हुआ';
  @override
  String get hide => 'छिपाएँ';
  @override
  String get off => 'बंद';
  @override
  String get offline => 'ऑफ़लाइन';
  @override
  String get on => 'चालू';
  @override
  String get online => 'ऑनलाइन';
  @override
  String get open => 'खोलें';
  @override
  String get queue => 'कतार';
  @override
  String get quickSave => 'अपने आप सहेजें';
  @override
  String get quickSaveFromFavorites => 'पसंदीदा डिवाइस की फ़ाइलें अपने आप सहेजें';
  @override
  String get renamed => 'नाम बदला गया';
  @override
  String get reset => 'बदलाव पूर्ववत करें';
  @override
  String get restart => 'फिर शुरू करें';
  @override
  String get settings => 'सेटिंग्स';
  @override
  String get skipped => 'छोड़ा गया';
  @override
  String get start => 'शुरू करें';
  @override
  String get stop => 'रोकें';
  @override
  String get save => 'सहेजें';
  @override
  String get unchanged => 'अपरिवर्तित';
  @override
  String get unknown => 'अज्ञात';
  @override
  String get noItemInClipboard => 'क्लिपबोर्ड खाली है।';
}

// Path: receiveTab
class _Translations$receiveTab$hi extends Translations$receiveTab$en {
  _Translations$receiveTab$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'पाएँ';
  @override
  late final _Translations$receiveTab$infoBox$hi infoBox = _Translations$receiveTab$infoBox$hi._(_root);
  @override
  late final _Translations$receiveTab$quickSave$hi quickSave = _Translations$receiveTab$quickSave$hi._(_root);
  @override
  String get link => 'लिंक से पाएँ';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$hi extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'पसंदीदा डिवाइस';
  @override
  String get other => 'अन्य डिवाइस';
  @override
  String get missing => 'नहीं मिला';
  @override
  String offlineGroup({required Object n}) => 'अनुपलब्ध पसंदीदा डिवाइस (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} डिवाइस से कनेक्ट नहीं हो सका';
  @override
  String get reconnect => 'फिर से कनेक्ट करें';
  @override
  String get refresh => 'जो पसंदीदा डिवाइस नहीं मिले, उन्हें फिर से खोजें';
  @override
  String get remembered => 'दोबारा कनेक्ट होने पर यह डिवाइस अपने आप चुन लिया जाएगा।';
  @override
  String get connect => 'कनेक्ट करें';
  @override
  String get save => 'पसंदीदा में भी जोड़ें';
  @override
  String get update => 'पता अपडेट करके चुनें';
  @override
  String get removeFavorite => 'पसंदीदा से हटाएँ';
  @override
  String get ipRequired => 'IP पता दर्ज करें।';
  @override
  String get sticky => 'दोबारा कनेक्ट करते समय डिवाइस की पहचान जाँची जाती है। पता बदलने से पसंदीदा सूची का डिवाइस नहीं बदलेगा।';
  @override
  String get fullAddress => 'पूरा IP पता दर्ज करें';
  @override
  String get shortAddress => 'IP पते का सिर्फ़ आखिरी भाग दर्ज करें';
  @override
  String get editAddress => 'पता बदलें';
  @override
  String get saveAndSelect => 'पसंदीदा में जोड़कर चुनें';
  @override
  String get check => 'डिवाइस जाँचें';
  @override
  String get checkHint => 'पसंदीदा में जोड़ने से पहले डिवाइस का नाम और पता जाँच लें।';
  @override
  String get updateHint => 'यह डिवाइस पहले से पसंदीदा सूची में है। पता अपडेट करने पर इसका उपनाम नहीं बदलेगा।';
}

// Path: sendTab
class _Translations$sendTab$hi extends Translations$sendTab$en {
  _Translations$sendTab$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'इन आइटम को जोड़ने के लिए जगह कम है। इस डिवाइस पर जगह खाली करके फिर कोशिश करें।';
  @override
  String get readFailed => 'चुने गए आइटम पढ़े नहीं जा सके। जाँचें कि वे अब भी उपलब्ध हैं और उन्हें फिर से चुनें।';
  @override
  String get mediaFailed => 'फ़ोटो लाइब्रेरी नहीं खुल सकी। फिर कोशिश करें या कोई फ़ाइल चुनें।';
  @override
  late final _Translations$sendTab$mobile$hi mobile = _Translations$sendTab$mobile$hi._(_root);
  @override
  String get ready => 'फ़ाइलें पाने के लिए तैयार';
  @override
  String get startingReceiver => 'फ़ाइलें पाने की सेवा शुरू हो रही है';
  @override
  String get replaceContent => 'चयन बदलें';
  @override
  String get dropToReplace => 'मौजूदा चयन बदलने के लिए यहाँ छोड़ें';
  @override
  String get noDevices => 'आस-पास कोई डिवाइस नहीं मिला';
  @override
  String get chooseDevice => 'डिवाइस चुनें';
  @override
  String get connectByIp => 'IP से कनेक्ट करें';
  @override
  String get preparingShare => 'शेयर किए गए आइटम तैयार हो रहे हैं';
  @override
  String get connecting => 'डिवाइस से कनेक्ट हो रहा है';
  @override
  String get scanning => 'आस-पास के डिवाइस खोजे जा रहे हैं…';
  @override
  String get discoveryHint => 'दोनों डिवाइस पर Kaze खोलें और उन्हें एक ही नेटवर्क से जोड़ें।';
  @override
  String sendTo({required Object device}) => '${device} पर भेजें';
  @override
  String get ipSuffix => 'IP का आखिरी भाग';
  @override
  String get dropHere => 'फ़ाइलें या फ़ोल्डर यहाँ छोड़ें';
  @override
  String get selectFiles => 'फ़ाइलें चुनें';
  @override
  String get receiveHere => 'अगली बार फ़ाइलें यहाँ पाएँ';
  @override
  String get currentBatch => 'पिछली बार मिला';
  @override
  String get nextBatch => 'अगली फ़ाइलें यहाँ सहेजी जाएँगी';
  @override
  String get restoreFolder => 'डिफ़ॉल्ट फ़ोल्डर इस्तेमाल करें';
  @override
  String get invalidFolder => 'अगले ट्रांसफ़र के लिए कोई एक मौजूदा फ़ोल्डर चुनें।';
  @override
  String get shareFailed => 'शेयर की गई कुछ फ़ाइलें नहीं खुल सकीं। उन्हें Kaze में फिर से चुनें।';
  @override
  String get pickerFailed => 'सिस्टम का फ़ाइल पिकर नहीं खुल सका। फ़ाइल मैनेजर से फ़ाइलें Kaze पर शेयर करके देखें।';
  @override
  String get unreadableSelection => 'चुनी गई कुछ फ़ाइलें पढ़ी नहीं जा सकीं। उन्हें फिर से चुनें।';
  @override
  String get cameraFailed => 'फ़ोटो नहीं ली जा सकी। फिर कोशिश करें या ऐल्बम से कोई फ़ोटो चुनें।';
  @override
  String get transfers => 'ट्रांसफ़र';
  @override
  String get chooseContent => 'चुनें कि क्या भेजना है';
  @override
  String get transfer => 'ट्रांसफ़र';
  @override
  String get attribution => 'Kaze, LocalSend पर आधारित है। Cedarflake स्वतंत्र रूप से इसका रखरखाव करता है।';
  @override
  String get title => 'भेजें';
  @override
  late final _Translations$sendTab$selection$hi selection = _Translations$sendTab$selection$hi._(_root);
  @override
  late final _Translations$sendTab$picker$hi picker = _Translations$sendTab$picker$hi._(_root);
  @override
  String get shareIntentInfo => 'आप फ़ोन पर “शेयर करें” विकल्प से भी आसानी से फ़ाइलें चुन सकते हैं।';
  @override
  String get nearbyDevices => 'आस-पास के डिवाइस';
  @override
  String get thisDevice => 'यह डिवाइस';
  @override
  String get scan => 'डिवाइस खोजें';
  @override
  String get manualSending => 'मैन्युअल रूप से भेजें';
  @override
  String get sendMode => 'भेजने का मोड';
  @override
  late final _Translations$sendTab$sendModes$hi sendModes = _Translations$sendTab$sendModes$hi._(_root);
  @override
  String get sendModeHelp => 'जानकारी';
  @override
  String get help => 'जाँचें कि दोनों डिवाइस एक ही नेटवर्क से जुड़े हैं।';
  @override
  String get placeItems => 'शेयर करने के लिए आइटम यहाँ छोड़ें।';
}

// Path: settingsTab
class _Translations$settingsTab$hi extends Translations$settingsTab$en {
  _Translations$settingsTab$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'सेटिंग्स';
  @override
  late final _Translations$settingsTab$general$hi general = _Translations$settingsTab$general$hi._(_root);
  @override
  late final _Translations$settingsTab$receive$hi receive = _Translations$settingsTab$receive$hi._(_root);
  @override
  late final _Translations$settingsTab$send$hi send = _Translations$settingsTab$send$hi._(_root);
  @override
  late final _Translations$settingsTab$network$hi network = _Translations$settingsTab$network$hi._(_root);
  @override
  late final _Translations$settingsTab$other$hi other = _Translations$settingsTab$other$hi._(_root);
  @override
  String get advancedSettings => 'उन्नत सेटिंग्स';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$hi extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'समस्या निवारण';
  @override
  String get subTitle => 'दोनों डिवाइस पर इन सेटिंग्स का मिलान करें।';
  @override
  String get solution => 'समाधान:';
  @override
  String get fixButton => 'आने वाले कनेक्शन की अनुमति दें';
  @override
  late final _Translations$troubleshootPage$firewall$hi firewall = _Translations$troubleshootPage$firewall$hi._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$hi noDiscovery = _Translations$troubleshootPage$noDiscovery$hi._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$hi noConnection = _Translations$troubleshootPage$noConnection$hi._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$hi extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'नेटवर्क इंटरफ़ेस';
  @override
  String get info =>
      'Kaze डिफ़ॉल्ट रूप से सभी उपलब्ध नेटवर्क इस्तेमाल करता है। जिन नेटवर्क को हटाना है उन्हें चुनें, फिर बदलाव लागू करने के लिए फ़ाइलें पाने की सेवा फिर से शुरू करें।';
  @override
  String get preview => 'पूर्वावलोकन';
  @override
  String get whitelist => 'अनुमत सूची';
  @override
  String get blacklist => 'ब्लॉक की गई सूची';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$hi extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'कुछ हिस्सा पूरा हुआ';
  @override
  String get timedOut => 'समय खत्म हुआ';
  @override
  String get declined => 'अस्वीकार किया गया';
  @override
  String get withdrawn => 'वापस लिया गया';
  @override
  String get canceled => 'रद्द किया गया';
  @override
  String get failed => 'विफल';
  @override
  String get clipboardFile => 'क्लिपबोर्ड की फ़ाइल';
  @override
  String get clipboardExpired => 'क्लिपबोर्ड की फ़ाइल की समय सीमा खत्म हो गई';
  @override
  String get earlier => 'पुराने रिकॉर्ड';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    n,
    one: '${n} आइटम',
    other: '${n} आइटम',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    n,
    one: '${n} ट्रांसफ़र',
    other: '${n} ट्रांसफ़र',
  );
  @override
  String get title => 'इतिहास';
  @override
  String get openFolder => 'फ़ोल्डर खोलें';
  @override
  String get deleteHistory => 'इतिहास हटाएँ';
  @override
  String get empty => 'अभी कोई ट्रांसफ़र नहीं हुआ';
  @override
  String get hint => 'भेजी और मिली फ़ाइलें और संदेश यहाँ दिखेंगे।';
  @override
  String get disabledHint => 'नए ट्रांसफ़र का रिकॉर्ड रखने के लिए सेटिंग्स में “इतिहास में सहेजें” चालू करें।';
  @override
  late final _Translations$receiveHistoryPage$entryActions$hi entryActions = _Translations$receiveHistoryPage$entryActions$hi._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$hi extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ऐप्स (APK)';
  @override
  String get excludeSystemApps => 'सिस्टम ऐप्स को बाहर रखें';
  @override
  String get excludeAppsWithoutLaunchIntent => 'जो ऐप नहीं खुल सकते उन्हें बाहर रखें';
  @override
  String get filters => 'ऐप फ़िल्टर करें';
  @override
  String get noResults => 'कोई ऐप नहीं मिला';
  @override
  String get loadFailed => 'ऐप लोड नहीं हो सके';
  @override
  String apps({required Object n}) => '${n} ऐप्स';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$hi extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'क्लिपबोर्ड सिंक करें';
  @override
  String get clipboardSyncHint =>
      'दोनों डिवाइस पर सिंक चालू होने पर क्लिपबोर्ड से भेजी गई सामग्री दूसरे डिवाइस के क्लिपबोर्ड की पुरानी सामग्री बदल देती है। फ़ाइलें 24 घंटे तक Kaze में रहती हैं।';
  @override
  String get clipboardNotSaved => 'सेटिंग सहेजी नहीं जा सकी। सिंक बंद है।';
  @override
  String get clipboardRevokePending => 'अभी सिंक बंद है। Kaze दोबारा शुरू करने से पहले सेटिंग फिर से सहेजें।';
  @override
  String get clipboardUnavailable => 'सत्यापित और एन्क्रिप्ट किया हुआ कनेक्शन चाहिए।';
  @override
  String get title => 'डिवाइस की जानकारी';
  @override
  String get nickname => 'उपनाम';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'सिर्फ़ इसी डिवाइस पर दिखेगा। डिवाइस का नाम इस्तेमाल करने के लिए खाली छोड़ें।';
  @override
  String get favorite => 'पसंदीदा';
  @override
  String get verify => 'डिवाइस की पहचान सत्यापित करें';
  @override
  String get verifyHint => 'दोनों डिवाइस पर आइकन या फ़िंगरप्रिंट का मिलान करें।';
  @override
  late final _Translations$deviceDetailsPage$info$hi info = _Translations$deviceDetailsPage$info$hi._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$hi channels = _Translations$deviceDetailsPage$channels$hi._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$hi logs = _Translations$deviceDetailsPage$logs$hi._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$hi extends Translations$verifyPage$en {
  _Translations$verifyPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'सत्यापित करें';
  @override
  String get icons => 'आइकन';
  @override
  String get text => 'टेक्स्ट';
  @override
  String get question => 'क्या यह दूसरे डिवाइस पर एक जैसा दिखता है?';
}

// Path: receivePage
class _Translations$receivePage$hi extends Translations$receivePage$en {
  _Translations$receivePage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'फ़ाइलें मिलने की पुष्टि नहीं हो सकी। फ़ाइलें पाने की सेवा फिर से शुरू करें और भेजने वाले से दोबारा कोशिश करने को कहें।';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    n,
    one: 'आपको ${n} फ़ाइल भेजना चाहता है',
    other: 'आपको ${n} फ़ाइलें भेजना चाहता है',
  );
  @override
  String get subTitleMessage => 'ने आपको एक संदेश भेजा:';
  @override
  String get subTitleLink => 'ने आपको एक लिंक भेजा:';
  @override
  String get canceled => 'प्रेषक ने अनुरोध रद्द कर दिया है।';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$hi extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'नहीं लेंगे';
  @override
  String selected({required Object total, required Object selected}) => '${total} में से ${selected} चुने गए';
  @override
  String get title => 'फ़ाइलें पाने के विकल्प';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'ऐप का फ़ोल्डर';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'फ़ोल्डर शामिल होने की वजह से अपने आप बंद हो गया।';
}

// Path: sendPage
class _Translations$sendPage$hi extends Translations$sendPage$en {
  _Translations$sendPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'चेकसम की गणना की जा रही है (${curr} / ${n})';
  @override
  String get waiting => 'प्राप्तकर्ता के जवाब का इंतज़ार है';
  @override
  String get rejected => 'प्राप्तकर्ता ने अनुरोध अस्वीकार कर दिया।';
  @override
  String get tooManyAttempts => 'PIN डालने की बहुत ज़्यादा कोशिशें हुईं';
  @override
  String get busy => 'प्राप्तकर्ता किसी अन्य अनुरोध में व्यस्त है।';
}

// Path: progressPage
class _Translations$progressPage$hi extends Translations$progressPage$en {
  _Translations$progressPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'फ़ाइलें मिलीं';
  @override
  String get sent => 'फ़ाइलें भेजी गईं';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    n,
    one: '${n} फ़ाइल',
    other: '${n} फ़ाइलें',
  );
  @override
  String get retry => 'फिर कोशिश करें';
  @override
  String get titleSending => 'फ़ाइलें भेजी जा रही हैं';
  @override
  String get titleReceiving => 'फ़ाइलें मिल रही हैं';
  @override
  String get savedToGallery => 'गैलरी में सहेजा गया';
  @override
  late final _Translations$progressPage$total$hi total = _Translations$progressPage$total$hi._(_root);
  @override
  late final _Translations$progressPage$remainingTime$hi remainingTime = _Translations$progressPage$remainingTime$hi._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$hi extends Translations$webSharePage$en {
  _Translations$webSharePage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'लिंक से शेयर करें';
  @override
  String get loading => 'डाउनलोड लिंक तैयार हो रहा है';
  @override
  String get stopping => 'लिंक शेयर करना बंद हो रहा है';
  @override
  String get error => 'डाउनलोड लिंक तैयार नहीं हो सका';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    n,
    one: 'अपने ब्राउज़र में इस लिंक को खोलें:',
    other: 'अपने ब्राउज़र में इन लिंक में से एक को खोलें:',
  );
  @override
  String get requests => 'अनुरोध';
  @override
  String get noRequests => 'अभी तक कोई अनुरोध नहीं।';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'अनुरोधों को स्वचालित रूप से स्वीकार करें';
  @override
  String get requirePin => 'PIN ज़रूरी है';
  @override
  String pinHint({required Object pin}) => 'PIN “${pin}” है';
  @override
  String get encryptionHint => 'Kaze खुद के हस्ताक्षर वाले सर्टिफ़िकेट का इस्तेमाल करता है। ब्राउज़र आपसे इसकी पुष्टि करने को कह सकता है।';
  @override
  String pendingRequests({required Object n}) => 'लंबित अनुरोध: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$hi extends Translations$webReceivePage$en {
  _Translations$webReceivePage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'लिंक से पाएँ';
}

// Path: aboutPage
class _Translations$aboutPage$hi extends Translations$aboutPage$en {
  _Translations$aboutPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze के बारे में';
  @override
  List<String> get description => [
    'Kaze से एक ही लोकल नेटवर्क पर डिवाइस के बीच फ़ाइलें, फ़ोल्डर और टेक्स्ट भेजें। खाते या इंटरनेट कनेक्शन की ज़रूरत नहीं है।',
  ];
  @override
  String get author => 'लेखक';
  @override
  String get contributors => 'योगदानकर्ता';
  @override
  String get packagers => 'पैकेजर्स';
  @override
  String get translators => 'अनुवादक';
  @override
  String get licenses => 'ओपन सोर्स लाइसेंस';
  @override
  String get diagnostics => 'समस्या की जाँच';
  @override
  String get project => 'GitHub पर Kaze';
  @override
  String get credits => 'LocalSend को श्रेय';
}

// Path: donationPage
class _Translations$donationPage$hi extends Translations$donationPage$en {
  _Translations$donationPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'दान करें';
  @override
  String get info =>
      'LocalSend मुफ़्त और ओपन सोर्स है। इसमें कोई विज्ञापन नहीं है। अगर आपको यह ऐप पसंद है तो आप दान देकर इसके विकास में मदद कर सकते हैं।';
  @override
  String donate({required Object amount}) => '${amount} दान करें';
  @override
  String get thanks => 'आपका हार्दिक धन्यवाद!';
  @override
  String get restore => 'खरीदारी पुनर्स्थापित करें';
}

// Path: diagnostics
class _Translations$diagnostics$hi extends Translations$diagnostics$en {
  _Translations$diagnostics$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'डीबग मोड';
  @override
  String get portableMode => 'पोर्टेबल मोड';
  @override
  String get executable => 'प्रोग्राम फ़ाइल का पाथ';
  @override
  String get workingDirectory => 'काम करने का फ़ोल्डर';
  @override
  String get settingsPath => 'सेटिंग फ़ाइल';
  @override
  String get arguments => 'स्टार्टअप आर्ग्युमेंट';
  @override
  String get discovery => 'डिवाइस की खोज';
  @override
  String get httpLogs => 'HTTP लॉग';
  @override
  String get copyLogs => 'सभी लॉग कॉपी करें';
  @override
  String get clearLogs => 'लॉग मिटाएँ';
  @override
  String get clearSettings => 'सेटिंग मिटाएँ';
  @override
  String get clearWarning => 'आपकी सेटिंग, पसंदीदा डिवाइस, इतिहास और डिवाइस की पहचान मिट जाएगी। इसके बाद Kaze फिर से शुरू करें।';
  @override
  String get resetIdentity => 'डिवाइस की पहचान रीसेट करें';
  @override
  String get resetWarning => 'Kaze इस डिवाइस के लिए नई पहचान बनाएगा। दूसरे डिवाइस पर इसकी फिर से पुष्टि करनी होगी।';
  @override
  String get fingerprint => 'सर्टिफ़िकेट का फ़िंगरप्रिंट (SHA-256)';
  @override
  String get certificate => 'सर्टिफ़िकेट';
  @override
  String get publicKey => 'सार्वजनिक कुंजी';
}

// Path: changelogPage
class _Translations$changelogPage$hi extends Translations$changelogPage$en {
  _Translations$changelogPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'बदलावों की सूची लोड नहीं हो सकी।';
  @override
  String get translation => 'अनुवाद';
  @override
  String get mobile => 'मोबाइल';
  @override
  String get desktop => 'डेस्कटॉप';
  @override
  String get breaking => 'पिछले संस्करण से असंगत बदलाव';
  @override
  String get other => 'अन्य बदलाव';
  @override
  String get fixes => 'बग फ़िक्स';
  @override
  String get performance => 'परफ़ॉर्मेंस';
  @override
  String get security => 'सुरक्षा';
  @override
  String get features => 'नई सुविधाएँ';
  @override
  String get title => 'बदलावों की सूची';
  @override
  String get preview => 'Kaze का प्रीव्यू';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'अगली बार आने वाली फ़ाइलें कहाँ सहेजनी हैं, इसके लिए फ़ाइल एक्सप्लोरर में फ़ोल्डर चुनें।',
      'किसी Android ऐप से शेयर करें या Kaze में फ़ाइलें चुनकर कई डिवाइस पर भेजें।',
      'स्रोत और सहेजने की जगह, दोनों पर सुविधा उपलब्ध होने पर Kaze फ़ाइल में आखिरी बदलाव का मूल समय बनाए रखता है।',
    ],
    '0.1.0-beta.1': [
      'पसंदीदा डिवाइस ऑफ़लाइन होने पर भी दिखाई देते हैं। Kaze चुने गए डिवाइसों में से सिर्फ़ ऑनलाइन डिवाइसों पर फ़ाइलें भेजता है।',
      'IP पते से कनेक्ट करते समय तारे पर टैप करके डिवाइस की जानकारी जाँचें और उसे पसंदीदा में जोड़ें।',
      'फ़ोन या टैबलेट पर पाने वाले डिवाइस के नाम के पास वाले तीर पर टैप करके डिवाइस बदलें। चुनी हुई फ़ाइलें वैसी ही रहेंगी।',
      'शेयर की गई कुछ फ़ाइलें न खुलने पर Kaze आपको बताता है। आप बाकी फ़ाइलें भेज सकते हैं।',
    ],
    '0.1.0-alpha.8': [
      'फ़ोन पर नेटवर्क की जानकारी देखने या फ़ाइलें पाना चालू या बंद करने के लिए ऊपर डिवाइस के आइकन पर टैप करें।',
      'दोनों डिवाइस पर एक-दूसरे की जानकारी खोलकर “क्लिपबोर्ड सिंक करें” चालू करें। क्लिपबोर्ड से टेक्स्ट या समर्थित फ़ाइलें भेजें और दूसरे डिवाइस पर पेस्ट करें। सिर्फ़ कॉपी करने से कुछ नहीं भेजा जाता।',
      'Windows पर फ़ाइलें पाने की सेवा के मेन्यू से अगली बार के लिए चुना गया फ़ोल्डर देखें या उसका चयन रद्द करें। डिफ़ॉल्ट फ़ोल्डर नहीं बदलेगा।',
      'इतिहास में ट्रांसफ़र खोलकर देखें कि कौन सी फ़ाइलें पहुँची हैं। ये तब भी दिखेंगी जब ट्रांसफ़र रद्द हो गया हो या कुछ ही फ़ाइलें मिली हों।',
      'ट्रांसफ़र विफल होने पर अब Kaze बताता है कि क्या हुआ और आप आगे क्या कर सकते हैं।',
      'टर्मिनल से फ़ाइलें, फ़ोल्डर और टेक्स्ट भेजने के लिए Windows, macOS या Linux का अलग Kaze CLI डाउनलोड करें।',
    ],
    '0.1.0-alpha.7': [
      'एक पैनल वाले टैबलेट पर डिवाइस की सूची के ऊपर फ़ाइलें और मीडिया चुनें। आस-पास के डिवाइस ऑनलाइन होते ही नीचे दिखेंगे।',
      'दो पैनल वाले लेआउट में डिवाइस चुनने के लिए उसकी पंक्ति पर टैप करें। पसंदीदा में बदलाव के लिए तारे और जानकारी देखने के लिए सूचना बटन का इस्तेमाल करें।',
      'दो पैनल वाले टैबलेट पर डिवाइस चुनने से पहले “भेजें” पर टैप करके प्राप्तकर्ताओं की सूची खोलें। एक या कई डिवाइस चुनें या सूची बंद कर दें। आपका ड्राफ़्ट बना रहेगा।',
      'टैबलेट घुमाने पर चुनी गई फ़ाइलें और प्राप्तकर्ता बने रहते हैं, भले ही पसंदीदा की सूची खुली हो।',
    ],
    '0.1.0-alpha.6': [
      'कंप्यूटर पर एक या कई डिवाइस चुनने के लिए “भेजें” पर क्लिक करें। डिवाइस पहले से चुने हैं तो ट्रांसफ़र तुरंत शुरू होगा। Kaze अगली बार के लिए आपका चयन याद रखेगा।',
      'कंप्यूटर पर डिवाइस चुनने के लिए उसकी पंक्ति पर क्लिक करें। तारे और सूचना बटन से आप चयन बदले बिना पसंदीदा में बदलाव कर सकते हैं या जानकारी देख सकते हैं।',
      'डिवाइस की जानकारी, इतिहास और सेटिंग्स खोलने पर अब एक जैसे ऐनिमेशन दिखते हैं और कम गति की सेटिंग लागू होती है।',
      'ट्रांसफ़र के दौरान हर फ़ाइल की प्रगति देखें। नतीजे बंद करने पर जो नहीं भेजा गया है वह चुना रहेगा।',
      'फ़ाइलें देखने के लिए इतिहास में ट्रांसफ़र खोलें। बैच नंबर के बिना पुराने रिकॉर्ड अलग दिखेंगे।',
      'Android पर मिली फ़ाइलें सिस्टम के डाउनलोड फ़ोल्डर में सहेजें। गैलरी से शेयर की गई फ़ोटो के आखिरी बदलाव का समय उपलब्ध होने पर बनाए रखा जाता है।',
      'शेयर किए गए लिंक से चुनी गई फ़ाइलें या पूरा बैच ZIP में डाउनलोड करें।',
      'कम डेटा में अपडेट पाने के लिए अपने डिवाइस का Android APK चुनें।',
    ],
    '0.1.0-alpha.5': [
      'कंप्यूटर और फ़ोन पर चिपमंक का आइकन देखें।',
      'हल्के या गहरे मोड में नया चेस्टनट रंग आज़माएँ। सिस्टम या कस्टम रंगों से बदलने के लिए सेटिंग्स → रंग में Kaze चुनें।',
      'Android के थीम वाले आइकन, क्विक सेटिंग्स और ट्रांसफ़र की सूचनाओं में भी चिपमंक दिखेगा।',
      'macOS पर ट्रांसफ़र बंद करने या नया ट्रांसफ़र शुरू करने पर Dock आइकन से पिछला नतीजा हट जाता है।',
    ],
    '0.1.0-alpha.4': [
      'फ़ोन को आड़ा रखने पर फ़ाइलें और आस-पास के डिवाइस साथ दिखते हैं। फ़ाइलें स्क्रॉल करते समय भी भेजने का बटन दिखता है।',
      'टैबलेट घुमाने या बँटी हुई स्क्रीन का आकार बदलने पर फ़ाइलें और डिवाइस चुने रहते हैं। चौड़ी विंडो में दो पैनल दिखते हैं।',
      'Android से शेयर की गई फ़ोटो स्क्रॉल करें। छोटे प्रीव्यू बैकग्राउंड में लोड होते रहेंगे।',
      'शेयर पैनल बंद करते समय अब किसी दूसरे डिवाइस या Kaze की खाली स्क्रीन की झलक नहीं दिखती।',
      'आने वाली फ़ाइलें देखते समय लंबे नाम भी एक ही लाइन में दिखते हैं।',
    ],
    '0.1.0-alpha.3': [
      'ट्रांसफ़र पेज पर प्रगति देखें और डिवाइस की पंक्ति से वह फ़ोल्डर खोलें जहाँ फ़ाइलें सहेजी गई हैं।',
      'ट्रांसफ़र पेज पर ही आने वाली फ़ाइलें, संदेश और लिंक देखें। काम पूरा होने पर आप अपने पिछले चयन पर लौटेंगे।',
      'किसी दूसरे Android ऐप से शेयर करते समय वह ऐप Kaze के पैनल के पीछे दिखता रहता है।',
      'फ़ाइल एक्सप्लोरर में **भेजें** मेन्यू के तहत Kaze देखें।',
    ],
    '0.1.0-alpha.2': [
      'कंप्यूटर की विंडो का आकार बदलें, उसे बड़ा करें या पहले जैसा करें। आस-पास के डिवाइस और चुनी गई फ़ाइलें साथ दिखती रहेंगी।',
      'सेटिंग्स में **विंडो का आकार और स्थिति याद रखें** चालू करें। Kaze अगली बार विंडो के पिछले सामान्य आकार में खुलेगा।',
    ],
    '0.1.0-alpha.1': [
      'कंप्यूटर से फ़ाइलें भेजें या अगली बार आने वाली फ़ाइलों के लिए फ़ोल्डर चुनें।',
      'फ़ोन के किसी ऐप से शेयर करें, चयन जाँचें और एक या कई डिवाइस चुनें।',
      'स्रोत और सहेजने की जगह, दोनों पर सुविधा उपलब्ध होने पर फ़ाइल में आखिरी बदलाव का मूल समय बना रहता है।',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$hi extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} में नया क्या है';
  @override
  late final _Translations$whatsNewPage$changes$hi changes = _Translations$whatsNewPage$changes$hi._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$hi extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'प्यारा',
    'सुंदर',
    'बड़ा',
    'उज्ज्वल',
    'स्वच्छ',
    'चतुर',
    'शांत',
    'प्यारा',
    'चालाक',
    'दृढ़निश्चयी',
    'ऊर्जावान',
    'कुशल',
    'शानदार',
    'तेज',
    'अच्छा',
    'ताजा',
    'अच्छा',
    'गजब का',
    'महान',
    'सुडौल',
    'गर्म',
    'दयालु',
    'सुंदर',
    'रहस्यमय',
    'साफ-सुथरा',
    'अच्छा',
    'धैर्यवान',
    'सुंदर',
    'शक्तिशाली',
    'धनी',
    'गुप्त',
    'स्मार्ट',
    'ठोस',
    'विशेष',
    'रणनीतिक',
    'मजबूत',
    'साफ-सुथरा',
    'बुद्धिमान',
  ];
  @override
  List<String> get fruits => [
    'सेब',
    'एवोकाडो',
    'केला',
    'ब्लैकबेरी',
    'ब्लूबेरी',
    'ब्रोकली',
    'गाजर',
    'चेरी',
    'नारियल',
    'अंगूर',
    'नींबू',
    'सलाद पत्ता',
    'आम',
    'खरबूजा',
    'मशरूम',
    'प्याज',
    'संतरा',
    'पपीता',
    'आड़ू',
    'नाशपाती',
    'अनानास',
    'आलू',
    'कद्दू',
    'रसभरी',
    'स्ट्रॉबेरी',
    'टमाटर',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$hi extends Translations$dialogs$en {
  _Translations$dialogs$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$hi addFile = _Translations$dialogs$addFile$hi._(_root);
  @override
  late final _Translations$dialogs$openFile$hi openFile = _Translations$dialogs$openFile$hi._(_root);
  @override
  late final _Translations$dialogs$addressInput$hi addressInput = _Translations$dialogs$addressInput$hi._(_root);
  @override
  late final _Translations$dialogs$cancelSession$hi cancelSession = _Translations$dialogs$cancelSession$hi._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$hi cannotOpenFile = _Translations$dialogs$cannotOpenFile$hi._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$hi encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$hi._(_root);
  @override
  late final _Translations$dialogs$errorDialog$hi errorDialog = _Translations$dialogs$errorDialog$hi._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$hi favoriteDialog = _Translations$dialogs$favoriteDialog$hi._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$hi favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$hi._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$hi favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$hi._(_root);
  @override
  late final _Translations$dialogs$fileInfo$hi fileInfo = _Translations$dialogs$fileInfo$hi._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$hi fileNameInput = _Translations$dialogs$fileNameInput$hi._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$hi historyClearDialog = _Translations$dialogs$historyClearDialog$hi._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$hi localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$hi._(_root);
  @override
  late final _Translations$dialogs$messageInput$hi messageInput = _Translations$dialogs$messageInput$hi._(_root);
  @override
  late final _Translations$dialogs$noFiles$hi noFiles = _Translations$dialogs$noFiles$hi._(_root);
  @override
  late final _Translations$dialogs$noPermission$hi noPermission = _Translations$dialogs$noPermission$hi._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$hi notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$hi._(_root);
  @override
  late final _Translations$dialogs$qr$hi qr = _Translations$dialogs$qr$hi._(_root);
  @override
  late final _Translations$dialogs$quickActions$hi quickActions = _Translations$dialogs$quickActions$hi._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$hi quickSaveNotice = _Translations$dialogs$quickSaveNotice$hi._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$hi quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$hi._(_root);
  @override
  late final _Translations$dialogs$pin$hi pin = _Translations$dialogs$pin$hi._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$hi sendModeHelp = _Translations$dialogs$sendModeHelp$hi._(_root);
  @override
  late final _Translations$dialogs$zoom$hi zoom = _Translations$dialogs$zoom$hi._(_root);
}

// Path: sanitization
class _Translations$sanitization$hi extends Translations$sanitization$en {
  _Translations$sanitization$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'फ़ाइल नाम खाली नहीं हो सकता';
  @override
  String get invalid => 'फ़ाइल नाम में अमान्य वर्ण हैं';
}

// Path: tray
class _Translations$tray$hi extends Translations$tray$en {
  _Translations$tray$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze बंद करें';
  @override
  String get closeWindows => 'बाहर निकलें';
}

// Path: web
class _Translations$web$hi extends Translations$web$en {
  _Translations$web$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN दर्ज करें';
  @override
  String get invalidPin => 'अमान्य PIN';
  @override
  String get tooManyAttempts => 'बहुत अधिक प्रयास';
  @override
  String get rejected => 'अस्वीकृत';
  @override
  String get files => 'फ़ाइलें';
  @override
  String get fileName => 'फ़ाइल नाम';
  @override
  String get size => 'आकार';
}

// Path: assetPicker
class _Translations$assetPicker$hi extends Translations$assetPicker$en {
  _Translations$assetPicker$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'पुष्ट करें';
  @override
  String get cancel => 'रद्द करें';
  @override
  String get edit => 'संपादित करें';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'लोड नहीं हो सका';
  @override
  String get original => 'मूल';
  @override
  String get preview => 'पूर्वावलोकन';
  @override
  String get select => 'चुनें';
  @override
  String get emptyList => 'खाली सूची';
  @override
  String get unSupportedAssetType => 'असमर्थित फ़ाइल प्रकार।';
  @override
  String get unableToAccessAll => 'डिवाइस की सभी फ़ाइलों का ऐक्सेस नहीं मिला';
  @override
  String get viewingLimitedAssetsTip => 'सिर्फ़ वे फ़ाइलें और ऐल्बम दिखेंगे जिनका ऐक्सेस ऐप को मिला है।';
  @override
  String get changeAccessibleLimitedAssets => 'उपलब्ध फ़ाइलें बदलने के लिए टैप करें';
  @override
  String get accessAllTip => 'ऐप को कुछ ही फ़ाइलों का ऐक्सेस है। सिस्टम सेटिंग्स में ऐप को डिवाइस पर मौजूद सभी मीडिया का ऐक्सेस दें।';
  @override
  String get goToSystemSettings => 'सिस्टम सेटिंग्स पर जाएं';
  @override
  String get accessLimitedAssets => 'सीमित पहुंच के साथ जारी रखें';
  @override
  String get accessiblePathName => 'पहुंच योग्य फ़ाइलें';
  @override
  String get sTypeAudioLabel => 'ऑडियो';
  @override
  String get sTypeImageLabel => 'फोटो';
  @override
  String get sTypeVideoLabel => 'वीडियो';
  @override
  String get sTypeOtherLabel => 'अन्य मीडिया';
  @override
  String get sActionPlayHint => 'चलाएँ';
  @override
  String get sActionPreviewHint => 'पूर्वावलोकन';
  @override
  String get sActionSelectHint => 'चुनें';
  @override
  String get sActionSwitchPathLabel => 'फ़ोल्डर बदलें';
  @override
  String get sActionUseCameraHint => 'कैमरा का उपयोग करें';
  @override
  String get sNameDurationLabel => 'अवधि';
  @override
  String get sUnitAssetCountLabel => 'गणना';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$hi extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'पोर्ट:';
  @override
  String get alias => 'डिवाइस का नाम:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$hi extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'हर बार पूछें';
  @override
  String get favorites => 'सिर्फ़ पसंदीदा डिवाइस';
  @override
  String get on => 'सभी डिवाइस';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$hi extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'सामग्री चुनें';
  @override
  String get contentHint => 'फ़ाइलें, फ़ोल्डर, फ़ोटो या टेक्स्ट';
  @override
  String get receiverOff => 'फ़ाइलें पाना बंद है';
  @override
  String get stoppingReceiver => 'फ़ाइलें पाने की सेवा बंद हो रही है';
  @override
  String get receiverInUse => 'ट्रांसफ़र और शेयरिंग खत्म होने के बाद आप इसे बदल सकेंगे।';
  @override
  String get receiverChanged => 'फ़ाइलें पाने की स्थिति बदल गई है। जाँचकर फिर कोशिश करें।';
  @override
  String get receiverStopFailed => 'फ़ाइलें पाने की सेवा बंद हुई या नहीं, इसकी पुष्टि नहीं हो सकी।';
  @override
  String selected({required Object n}) => '${n} चुने गए';
  @override
  String get clear => 'साफ़ करें';
  @override
  String get cleared => 'चयन हटा दिया गया';
  @override
  String get undo => 'पूर्ववत करें';
  @override
  String get newDevice => 'डिवाइस जोड़ें';
  @override
  String get to => 'इन्हें भेजें';
  @override
  String several({required Object n}) => '${n} डिवाइस पर भेजें';
  @override
  String get link => 'लिंक';
  @override
  String get browse => 'फ़ाइलें ब्राउज़ करें';
  @override
  String get browseHint => 'सिस्टम के फ़ाइल पिकर में कई फ़ाइलें चुनें';
  @override
  String get folder => 'फ़ोल्डर चुनें';
  @override
  String get folderHint => 'सबफ़ोल्डर की फ़ाइलें भी शामिल करें';
  @override
  String get emptyFolder => 'इस फ़ोल्डर में भेजने के लिए कोई फ़ाइल नहीं है।';
  @override
  String get receive => 'फ़ाइलें पाएँ?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$hi extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'भेजने के लिए तैयार';
  @override
  String get empty => 'अभी कुछ नहीं चुना है';
  @override
  String pasteHint({required Object shortcut}) => 'फ़ाइलें, इमेज या टेक्स्ट पेस्ट करने के लिए ${shortcut} दबाएँ';
  @override
  String get remove => 'चयन से हटाएँ';
  @override
  String get clear => 'चयन हटाएँ';
  @override
  String get title => 'चयन';
  @override
  String files({required Object files}) => '${files} फ़ाइलें चुनी गईं';
  @override
  String size({required Object size}) => 'साइज़: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$hi extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'कैमरा';
  @override
  String get albums => 'ऐल्बम';
  @override
  String get images => 'इमेज';
  @override
  String get audio => 'ऑडियो';
  @override
  String get videos => 'वीडियो';
  @override
  String get otherFiles => 'अन्य फ़ाइलें';
  @override
  String get file => 'फ़ाइल';
  @override
  String get folder => 'फ़ोल्डर';
  @override
  String get media => 'मीडिया';
  @override
  String get text => 'टेक्स्ट';
  @override
  String get app => 'ऐप';
  @override
  String get clipboard => 'क्लिपबोर्ड';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$hi extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'एक प्राप्तकर्ता';
  @override
  String get multiple => 'कई प्राप्तकर्ता';
  @override
  String get link => 'लिंक से शेयर करें';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$hi extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'सामान्य';
  @override
  String get brightness => 'थीम';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$hi brightnessOptions = _Translations$settingsTab$general$brightnessOptions$hi._(
    _root,
  );
  @override
  String get color => 'रंग';
  @override
  late final _Translations$settingsTab$general$colorOptions$hi colorOptions = _Translations$settingsTab$general$colorOptions$hi._(_root);
  @override
  String get language => 'भाषा';
  @override
  late final _Translations$settingsTab$general$languageOptions$hi languageOptions = _Translations$settingsTab$general$languageOptions$hi._(_root);
  @override
  String get saveWindowPlacement => 'बाहर निकलते समय विंडो की स्थिति सहेजें';
  @override
  String get saveWindowPlacementWindows => 'विंडो का आकार और स्थिति याद रखें';
  @override
  String get alwaysOnTop => 'हमेशा ऊपर रखें';
  @override
  String get alwaysOnTopUnavailable => 'Wayland पर उपलब्ध नहीं है';
  @override
  String get minimizeToTray => 'बंद करने पर सिस्टम ट्रे या मेन्यू बार में छोटा करें';
  @override
  String get launchAtStartup => 'लॉग इन के बाद अपने आप शुरू करें';
  @override
  String get launchMinimized => 'अपने आप शुरू होने पर विंडो छिपाएँ';
  @override
  String get showInContextMenu => 'फ़ाइल एक्सप्लोरर के मेन्यू में Kaze दिखाएँ';
  @override
  String get contextMenuHint =>
      'फ़ाइलों पर राइट-क्लिक करके भेजें → Kaze चुनें। किसी फ़ोल्डर में फ़ाइलें पाने के लिए उसकी खाली जगह पर राइट-क्लिक करें।';
  @override
  String get softwareRendering => 'सॉफ़्टवेयर रेंडरिंग';
  @override
  String get softwareRenderingDescription =>
      'अगर विंडो खाली रहती है, ठीक से नहीं दिखती या शुरू होते ही बंद हो जाती है, तो इसे चालू करें। दोबारा शुरू करने पर बदलाव लागू होगा।';
  @override
  String get animations => 'एनिमेशन';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$hi extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'पाएँ';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'ट्रांसफ़र अपने आप पूरा करें';
  @override
  String get destination => 'सहेजने का फ़ोल्डर';
  @override
  String get downloads => 'डाउनलोड';
  @override
  String get saveToGallery => 'मीडिया को गैलरी में सहेजें';
  @override
  String get saveToHistory => 'इतिहास में सहेजें';
  @override
  String get verifyChecksums => 'फ़ाइलें प्राप्त करते समय चेकसम सत्यापित करें';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$hi extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'भेजें';
  @override
  String get shareViaLinkAutoAccept => '“लिंक से शेयर करें” में अनुरोध अपने आप स्वीकार करें';
  @override
  String get createChecksums => 'फ़ाइलें भेजते समय चेकसम बनाएँ';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$hi extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'नेटवर्क';
  @override
  String get needRestart => 'बदलाव लागू करने के लिए फ़ाइलें पाने की सेवा फिर शुरू करें';
  @override
  String get server => 'फ़ाइलें पाने की सेवा';
  @override
  String get alias => 'डिवाइस का नाम';
  @override
  String get deviceType => 'डिवाइस का प्रकार';
  @override
  late final _Translations$settingsTab$network$deviceTypes$hi deviceTypes = _Translations$settingsTab$network$deviceTypes$hi._(_root);
  @override
  String get deviceModel => 'डिवाइस का मॉडल';
  @override
  String get port => 'पोर्ट';
  @override
  String get network => 'नेटवर्क';
  @override
  late final _Translations$settingsTab$network$networkOptions$hi networkOptions = _Translations$settingsTab$network$networkOptions$hi._(_root);
  @override
  String get discoveryTimeout => 'खोज की समय सीमा (मिलीसेकंड)';
  @override
  String get invalidTimeout => 'मिलीसेकंड में शून्य से बड़ी पूर्ण संख्या दर्ज करें।';
  @override
  String get useSystemName => 'सिस्टम का नाम इस्तेमाल करें';
  @override
  String get generateRandomAlias => 'डिवाइस का नाम जनरेट करें';
  @override
  String portWarning({required Object defaultPort}) =>
      'कस्टम पोर्ट की वजह से दूसरे डिवाइस शायद इस डिवाइस को न खोज पाएँ। डिफ़ॉल्ट पोर्ट ${defaultPort} है।';
  @override
  String get encryption => 'एन्क्रिप्शन';
  @override
  String get multicastGroup => 'मल्टीकास्ट पता';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'कस्टम मल्टीकास्ट पते की वजह से दूसरे डिवाइस शायद इस डिवाइस को न खोज पाएँ। डिफ़ॉल्ट पता ${defaultMulticast} है।';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$hi extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'अन्य';
  @override
  String get support => 'LocalSend का समर्थन करें';
  @override
  String get donate => 'दान करें';
  @override
  String get privacyPolicy => 'गोपनीयता नीति';
  @override
  String get termsOfUse => 'उपयोग की शर्तें';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$hi extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'कार्रवाई पूरी नहीं हो सकी। अपनी अनुमतियाँ या फ़ायरवॉल की सेटिंग्स जाँचें।';
  @override
  String confirm({required Object port}) =>
      'इन नियमों से सभी नेटवर्क प्रोफ़ाइल में पोर्ट ${port} पर आने वाले TCP और UDP कनेक्शन की अनुमति मिलेगी। Windows एडमिन की अनुमति माँगेगा।';
  @override
  String get preview => 'फ़ायरवॉल के कमांड देखें';
  @override
  String get symptom => 'भेज सकते हैं, लेकिन फ़ाइलें मिल नहीं रही हैं';
  @override
  String solution({required Object port}) => 'जाँचें कि फ़ायरवॉल Kaze को पोर्ट ${port} पर आने वाले TCP और UDP कनेक्शन स्वीकार करने देता है या नहीं।';
  @override
  String get openFirewall => 'फ़ायरवॉल की सेटिंग्स खोलें';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$hi extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'डिवाइस नहीं मिल रहा है';
  @override
  String get solution =>
      'दोनों डिवाइस को एक ही लोकल नेटवर्क से जोड़ें। पोर्ट, मल्टीकास्ट पते और एन्क्रिप्शन की सेटिंग्स का मिलान करें। डिवाइस की सूची से IP पते के ज़रिए भी कनेक्ट कर सकते हैं।';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$hi extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'कोई भी डिवाइस कनेक्ट नहीं हो पा रहा है';
  @override
  String get solution =>
      'दोनों डिवाइस पर फ़ाइलें पाना चालू रखें। कुछ गेस्ट नेटवर्क डिवाइस को अलग रखते हैं। ऐसा नेटवर्क आज़माएँ जिस पर डिवाइस एक-दूसरे से जुड़ सकें।';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$hi extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'फ़ाइल खोलें';
  @override
  String get showInFolder => 'फ़ोल्डर में दिखाएँ';
  @override
  String get info => 'जानकारी';
  @override
  String get deleteFromHistory => 'इतिहास से हटाएँ';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$hi extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'नाम';
  @override
  String get version => 'संस्करण';
  @override
  String protocol({required Object version}) => 'प्रोटोकॉल v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$hi extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'कनेक्शन की जानकारी';
  @override
  String get copy => 'पता और पोर्ट कॉपी करें';
  @override
  String get encrypted => 'एन्क्रिप्ट किया हुआ कनेक्शन';
  @override
  String get unencrypted => 'बिना एन्क्रिप्शन का कनेक्शन';
  @override
  String get mixed => 'कुछ पते एन्क्रिप्ट नहीं हैं';
  @override
  String get unavailable => 'कोई लोकल पता उपलब्ध नहीं है';
  @override
  String get you => 'आप';
  @override
  String get outgoing => 'इस डिवाइस से';
  @override
  String get incoming => 'दूसरे डिवाइस से';
  @override
  String get unreachable => 'किसी भी पते से कनेक्ट नहीं हो सका';
  @override
  String get works => 'काम करता है';
  @override
  String get notTested => 'परीक्षण नहीं किया गया';
  @override
  String get failed => 'विफल';
  @override
  String get notSeen => 'नहीं मिला';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$hi extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'कनेक्शन का इतिहास';
  @override
  String get empty => 'अभी तक कोई कनेक्शन दर्ज नहीं हुआ है।';
  @override
  String get refresh => 'इतिहास रीफ़्रेश करें';
  @override
  String get copy => 'कनेक्शन का इतिहास कॉपी करें';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) से कनेक्ट हुआ';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) से कनेक्ट नहीं हो सका। ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'दूसरा डिवाइस ${protocol} (${host}) से जुड़ा';
  @override
  String multicastInbound({required Object host}) => 'मल्टीकास्ट सूचना मिली (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$hi extends Translations$progressPage$total$en {
  _Translations$progressPage$total$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$hi title = _Translations$progressPage$total$title$hi._(_root);
  @override
  String count({required Object curr, required Object n}) => 'फ़ाइलें: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'आकार: ${curr}/${n}';
  @override
  String speed({required Object speed}) => 'गति: ${speed}/सेकंड';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$hi extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    m,
    other: '${m} मि॰',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hi'))(
    h,
    other: '${h} घं॰',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$hi extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$hi v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$hi._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$hi extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'चयन में जोड़ें';
  @override
  String get content => 'आप क्या जोड़ना चाहते हैं?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$hi extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फ़ाइल खोलें';
  @override
  String get content => 'क्या आप प्राप्त फ़ाइल खोलना चाहते हैं?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$hi extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'डिवाइस से कनेक्ट करें';
  @override
  String get hashtag => 'हैशटैग';
  @override
  String get ip => 'IP पता';
  @override
  String get recentlyUsed => 'हाल ही में उपयोग किया गया: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$hi extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'यह ट्रांसफ़र रोकें?';
  @override
  String get content => 'जिन फ़ाइलों का ट्रांसफ़र अधूरा है, उन्हें फिर से भेजना होगा।';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$hi extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फ़ाइल नहीं खुल रही है';
  @override
  String content({required Object file}) => 'जाँचें कि “${file}” को कहीं और ले जाया गया है, उसका नाम बदला गया है या उसे हटा दिया गया है।';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$hi extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'एन्क्रिप्शन बंद है';
  @override
  String get content => 'एन्क्रिप्शन बंद होने पर ट्रांसफ़र बिना एन्क्रिप्शन वाले HTTP से होते हैं।';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$hi extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$hi extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'पसंदीदा';
  @override
  String get noFavorites => 'अभी तक कोई पसंदीदा डिवाइस नहीं है।';
  @override
  String get addFavorite => 'जोड़ें';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$hi extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'पसंदीदा से हटाएँ';
  @override
  String content({required Object name}) => '“${name}” को पसंदीदा से हटाएँ?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$hi extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'यह डिवाइस पहले से पसंदीदा में है। इसकी जानकारी अपडेट करने के लिए सहेजें।';
  @override
  String get titleAdd => 'पसंदीदा में जोड़ें';
  @override
  String get titleEdit => 'पसंदीदा डिवाइस में बदलाव करें';
  @override
  String get name => 'डिवाइस का नाम';
  @override
  String get auto => '(अपने आप)';
  @override
  String get ip => 'IP पता';
  @override
  String get port => 'पोर्ट';
  @override
  String get invalidPort => '1 और 65535 के बीच एक पूर्ण संख्या दर्ज करें।';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$hi extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फ़ाइल की जानकारी';
  @override
  String get fileName => 'फ़ाइल का नाम:';
  @override
  String get path => 'पथ:';
  @override
  String get size => 'आकार:';
  @override
  String get sender => 'प्रेषक:';
  @override
  String get time => 'समय:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$hi extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फ़ाइल का नाम बदलें';
  @override
  String original({required Object original}) => 'मूल: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$hi extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'इतिहास साफ करें';
  @override
  String get content => 'क्या आप वास्तव में पूरे इतिहास को हटाना चाहते हैं?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$hi extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'सेटिंग्स नहीं खुल सकीं। Kaze की अनुमतियाँ खुद जाँचें।';
  @override
  String get title => 'लोकल नेटवर्क इस्तेमाल करने की अनुमति दें';
  @override
  String get description =>
      'आस-पास के डिवाइस खोजने और फ़ाइलें ट्रांसफ़र करने के लिए सिस्टम सेटिंग्स में Kaze को लोकल नेटवर्क इस्तेमाल करने की अनुमति दें।';
  @override
  String get gotoSettings => 'सेटिंग्स खोलें';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$hi extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'संदेश टाइप करें';
  @override
  String get multiline => 'मल्टीलाइन';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$hi extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'कोई फ़ाइल चयनित नहीं';
  @override
  String get content => 'कृपया कम से कम एक फ़ाइल का चयन करें।';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$hi extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'अनुमति नहीं';
  @override
  String get content => 'ऐक्सेस नहीं मिला। सेटिंग्स में Kaze की अनुमतियाँ जाँचें।';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$hi extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'उपलब्ध नहीं';
  @override
  String get content => 'यह सुविधा केवल यहां उपलब्ध है:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$hi extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR कोड';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$hi extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'एक साथ कई नाम बदलें';
  @override
  String get counter => 'क्रम संख्या';
  @override
  String get prefix => 'नाम के आगे जोड़ें';
  @override
  String get padZero => 'शुरू में शून्य जोड़ें';
  @override
  String get sortBeforeCount => 'पहले नाम के हिसाब से क्रम में लगाएँ';
  @override
  String get random => 'यादृच्छिक';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$hi extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'इस नेटवर्क पर कोई भी बिना पूछे आपको फ़ाइलें भेज सकता है।';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$hi extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze आपके पसंदीदा डिवाइस से आने वाली फ़ाइलें अपने आप स्वीकार कर लेगा।',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$hi extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'डाउनलोड लिंक खोलने वाले हर व्यक्ति को यह PIN डालना होगा।';
  @override
  String get receiveHint => 'इस डिवाइस पर फ़ाइलें भेजने के लिए भेजने वाले को यह PIN डालना होगा।';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'गलत PIN है। फिर कोशिश करें।';
  @override
  String get setTitle => 'PIN सेट करें';
  @override
  String get title => 'PIN दर्ज करें';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$hi extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'भेजने के मोड';
  @override
  String get single => 'एक डिवाइस पर भेजें। ट्रांसफ़र पूरा होने पर चयन हट जाएगा।';
  @override
  String get multiple => 'चयन बना रहेगा ताकि आप वही सामग्री दूसरे डिवाइस पर भी भेज सकें।';
  @override
  String get link => 'लिंक शेयर करें ताकि एक ही नेटवर्क पर मौजूद लोग ब्राउज़र में चुनी गई फ़ाइलें डाउनलोड कर सकें।';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$hi extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'लिंक बड़ा करें';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$hi extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'सिस्टम';
  @override
  String get dark => 'डार्क';
  @override
  String get light => 'लाइट';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$hi extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'सिस्टम';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'कस्टम';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$hi extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'सिस्टम';
  @override
  String get search => 'भाषा खोजें';
  @override
  String get noResults => 'कोई भाषा नहीं मिली';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$hi extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'मोबाइल';
  @override
  String get desktop => 'कंप्यूटर';
  @override
  String get web => 'ब्राउज़र';
  @override
  String get headless => 'कमांड लाइन';
  @override
  String get server => 'सर्वर';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$hi extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'सब';
  @override
  String get filtered => 'फ़िल्टर किए गए';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$hi extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'कुल प्रगति (${time})';
  @override
  String get finishedError => 'त्रुटि के साथ समाप्त हुआ';
  @override
  String get canceledSender => 'प्रेषक द्वारा रद्द किया गया';
  @override
  String get canceledReceiver => 'प्राप्तकर्ता द्वारा रद्द किया गया';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$hi extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$hi._(TranslationsHi root) : this._root = root, super.internal(root);

  final TranslationsHi _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'एनक्रिप्शन से अब ट्रांसफ़र धीमा नहीं होता है। अगर आपने इसे पहले बंद किया था, तो इस डिवाइस पर इसे फिर से चालू कर दिया गया है।',
    'पसंदीदा से आने वाले अनुरोध अब स्वचालित रूप से स्वीकार कर लिए जाते हैं। यह सुविधा डिफ़ॉल्ट रूप से चालू है और इसे सेटिंग्स में बंद किया जा सकता है।',
    'एंड्रोइड पर, ऐप के बैकग्राउंड में होने या स्क्रीन बंद होने पर भी ट्रांसफ़र जारी रहते हैं। आईओएस पर, ऐप का फ़ोरग्राउंड में ही रहना ज़रूरी है।',
  ];
}
