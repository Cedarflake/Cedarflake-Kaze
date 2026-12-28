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
class TranslationsNe extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsNe({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ne,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ne>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsNe _root = this; // ignore: unused_field

  @override
  TranslationsNe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNe(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ne safety = _Translations$safety$ne._(_root);
  @override
  late final _Translations$failures$ne failures = _Translations$failures$ne._(_root);
  @override
  late final _Translations$general$ne general = _Translations$general$ne._(_root);
  @override
  late final _Translations$receiveTab$ne receiveTab = _Translations$receiveTab$ne._(_root);
  @override
  late final _Translations$favoriteDevices$ne favoriteDevices = _Translations$favoriteDevices$ne._(_root);
  @override
  late final _Translations$sendTab$ne sendTab = _Translations$sendTab$ne._(_root);
  @override
  late final _Translations$settingsTab$ne settingsTab = _Translations$settingsTab$ne._(_root);
  @override
  late final _Translations$troubleshootPage$ne troubleshootPage = _Translations$troubleshootPage$ne._(_root);
  @override
  late final _Translations$networkInterfacesPage$ne networkInterfacesPage = _Translations$networkInterfacesPage$ne._(_root);
  @override
  late final _Translations$receiveHistoryPage$ne receiveHistoryPage = _Translations$receiveHistoryPage$ne._(_root);
  @override
  late final _Translations$apkPickerPage$ne apkPickerPage = _Translations$apkPickerPage$ne._(_root);
  @override
  late final _Translations$deviceDetailsPage$ne deviceDetailsPage = _Translations$deviceDetailsPage$ne._(_root);
  @override
  late final _Translations$verifyPage$ne verifyPage = _Translations$verifyPage$ne._(_root);
  @override
  late final _Translations$receivePage$ne receivePage = _Translations$receivePage$ne._(_root);
  @override
  late final _Translations$receiveOptionsPage$ne receiveOptionsPage = _Translations$receiveOptionsPage$ne._(_root);
  @override
  late final _Translations$sendPage$ne sendPage = _Translations$sendPage$ne._(_root);
  @override
  late final _Translations$progressPage$ne progressPage = _Translations$progressPage$ne._(_root);
  @override
  late final _Translations$webSharePage$ne webSharePage = _Translations$webSharePage$ne._(_root);
  @override
  late final _Translations$webReceivePage$ne webReceivePage = _Translations$webReceivePage$ne._(_root);
  @override
  late final _Translations$aboutPage$ne aboutPage = _Translations$aboutPage$ne._(_root);
  @override
  late final _Translations$donationPage$ne donationPage = _Translations$donationPage$ne._(_root);
  @override
  late final _Translations$diagnostics$ne diagnostics = _Translations$diagnostics$ne._(_root);
  @override
  late final _Translations$changelogPage$ne changelogPage = _Translations$changelogPage$ne._(_root);
  @override
  late final _Translations$whatsNewPage$ne whatsNewPage = _Translations$whatsNewPage$ne._(_root);
  @override
  late final _Translations$aliasGenerator$ne aliasGenerator = _Translations$aliasGenerator$ne._(_root);
  @override
  late final _Translations$dialogs$ne dialogs = _Translations$dialogs$ne._(_root);
  @override
  late final _Translations$sanitization$ne sanitization = _Translations$sanitization$ne._(_root);
  @override
  late final _Translations$tray$ne tray = _Translations$tray$ne._(_root);
  @override
  late final _Translations$web$ne web = _Translations$web$ne._(_root);
  @override
  late final _Translations$assetPicker$ne assetPicker = _Translations$assetPicker$ne._(_root);
}

// Path: safety
class _Translations$safety$ne extends Translations$safety$en {
  _Translations$safety$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'पहिचान पुष्टि नभएको उपकरण';
  @override
  String get review => 'स्वीकार गर्नुअघि स्रोत जाँच्नुहोस्';
  @override
  String get manual => 'फाइल म्यानेजरबाट खोल्नुहोस्';
  @override
  String get manualHint => 'Kaze ले यो फाइल सुरक्षित गरेको छ तर खोल्दैन। खोल्नुअघि फाइलको नाम र स्रोत जाँच्नुहोस्।';
}

// Path: failures
class _Translations$failures$ne extends Translations$failures$en {
  _Translations$failures$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'इतिहास अद्यावधिक गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';
  @override
  String get deviceName => 'उपकरणको नाम पाउन सकिएन। आफैँ नाम लेख्नुहोस् वा नयाँ नाम सिर्जना गर्नुहोस्।';
  @override
  String get setting => 'यो सेटिङ सुरक्षित गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';
  @override
  String get pinLimit => 'फेरि पठाउनुअघि प्राप्तकर्तालाई PIN जाँचेर फाइल लिने सेवा पुनः सुरु गर्न भन्नुहोस्।';
  @override
  String get clipboardRead => 'क्लिपबोर्ड पढ्न सकिएन। फेरि प्रतिलिपि गरेर प्रयास गर्नुहोस्।';
  @override
  String get clipboardWrite => 'क्लिपबोर्ड अद्यावधिक गर्न सकिएन';
  @override
  String get clipboardWriteHint => 'Kaze मा सामग्री आइपुगेको छ। स्थानान्तरणबाटै प्रतिलिपि गर्नुहोस्।';
  @override
  String get clipboardRevoked => 'यो उपकरणसँग क्लिपबोर्ड सिङ्क बन्द छ। सामान्य रूपमा पठाउन नयाँ स्थानान्तरण सुरु गर्नुहोस्।';
  @override
  String get clipboardMissing => 'प्रतिलिपि गरिएको फाइल अब उपलब्ध छैन। फेरि प्रतिलिपि गर्नुहोस्।';
  @override
  String get unreachable => 'फाइल लिने उपकरणसँग जोडिन सकिएन';
  @override
  String get unreachableHint => 'दुवै उपकरण एउटै नेटवर्कमा जोड्नुहोस्। अर्को उपकरणमा Kaze खोलेर फाइल लिने सेवा चालु गर्नुहोस्।';
  @override
  String get address => 'यो उपकरणसँग जोडिन सकिएन';
  @override
  String get addressHint => 'ठेगाना र पोर्ट जाँच्नुहोस्। अर्को उपकरण फाइल लिन तयार छ कि छैन हेर्नुहोस्।';
  @override
  String get localAddress => 'यो ठेगाना यही उपकरणको हो';
  @override
  String get localAddressHint => 'जुन उपकरणसँग जोडिन चाहनुहुन्छ त्यसको ठेगाना लेख्नुहोस्।';
  @override
  String get identity => 'उपकरणको पहिचान पुष्टि गर्न सकिएन';
  @override
  String get identityHint => 'अर्को व्यक्तिसँग उपकरणको विवरण रुजु गरेर फेरि उपकरण छान्नुहोस्।';
  @override
  String get timeout => 'जडानको समय सकियो';
  @override
  String get timeoutHint => 'दुवै उपकरणको जडान जाँचेर फेरि प्रयास गर्नुहोस्।';
  @override
  String get interrupted => 'स्थानान्तरण बीचमै रोकियो';
  @override
  String get interruptedHint => 'कुन फाइल आइपुगे हेर्नुहोस्। फेरि जडान भएपछि प्रेषकले बाँकी फाइलहरू पठाउन सक्नुहुन्छ।';
  @override
  String get busy => 'अघिल्लो स्थानान्तरण अझै सकिएको छैन';
  @override
  String get busyHint => 'केही बेरपछि फेरि प्रयास गर्नुहोस्।';
  @override
  String get expired => 'अनुरोधको म्याद सकियो';
  @override
  String get expiredHint => 'प्रेषकलाई फेरि फाइलहरू पठाउन भन्नुहोस्।';
  @override
  String get checksum => 'फाइलको प्रमाणीकरण असफल भयो';
  @override
  String get checksumHint => 'प्राप्त डाटा मूल फाइलसँग मिलेन। फेरि स्थानान्तरण गर्नुहोस्।';
  @override
  String get storage => 'पर्याप्त खाली ठाउँ छैन';
  @override
  String get storageHint => 'ठाउँ खाली गर्नुहोस् वा अर्को फोल्डर छान्नुहोस्। त्यसपछि प्रेषकलाई बाँकी फाइलहरू फेरि पठाउन भन्नुहोस्।';
  @override
  String get save => 'फाइल सुरक्षित गर्न सकिएन';
  @override
  String get saveHint => 'फाइल राख्ने फोल्डर र त्यसमा लेख्ने अनुमति जाँचेर प्रेषकलाई फेरि प्रयास गर्न भन्नुहोस्।';
  @override
  String get unreadable => 'फाइल पढ्न सकिएन';
  @override
  String get unreadableHint => 'फाइल त्यहीँ छ कि छैन जाँचेर फेरि छान्नुहोस्।';
  @override
  String get send => 'पठाउने काम पूरा भएन';
  @override
  String get sendHint => 'छानेका फाइल र प्राप्त गर्ने उपकरण जाँचेर फेरि प्रयास गर्नुहोस्।';
  @override
  String get receive => 'प्राप्त गर्ने काम पूरा भएन';
  @override
  String get receiveHint => 'फाइल राख्ने फोल्डर र नेटवर्क जाँचेर प्रेषकलाई फेरि प्रयास गर्न भन्नुहोस्।';
  @override
  String get notSent => 'पठाइएन';
  @override
  String get notReceived => 'प्राप्त भएन';
  @override
  String get unconfirmed => 'फाइल पुगेको पुष्टि गर्न सकिएन';
  @override
  String get unconfirmedHint => 'फेरि पठाउनुअघि अर्को उपकरणमा फाइल पुगेको छ कि छैन हेर्नुहोस्।';
  @override
  String get startup => 'Kaze सुरु हुन सकेन';
  @override
  String get startupHint => 'Kaze बन्द गरेर फेरि खोल्नुहोस्।';
  @override
  String get receiver => 'फाइल लिने सेवा सुरु गर्न सकिएन। नेटवर्क र पोर्टका सेटिङ जाँचेर फेरि प्रयास गर्नुहोस्।';
  @override
  String get folder => 'फोल्डर खोल्न सकिएन। त्यो अझै त्यहीँ छ कि छैन जाँच्नुहोस्।';
  @override
  String get gallery => 'फोटोहरू खोल्न सकिएन। सुरक्षित गरिएका सामग्री हेर्न ग्यालरी एप खोल्नुहोस्।';
  @override
  String get destination => 'यो फोल्डरमा सुरक्षित गर्न मिल्दैन। अर्को फोल्डर छान्नुहोस्।';
  @override
  String get copy => 'क्लिपबोर्डमा प्रतिलिपि गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';
  @override
  String get openLink => 'लिङ्क खोल्न सकिएन। ठेगाना जाँच्नुहोस् वा लिङ्क प्रतिलिपि गरेर ब्राउजरमा खोल्नुहोस्।';
  @override
  String get logs => 'जडानको इतिहास लोड गर्न सकिएन';
  @override
  String get refreshLogs => 'ताजा जानकारी ल्याउन सकिएन। अघिल्ला विवरण देखाइँदै छन्।';
  @override
  String get shareLink => 'नेटवर्क जाँच्नुहोस् र फाइल लिने सेवा चालु छ भनी पक्का गरेर फेरि प्रयास गर्नुहोस्।';
  @override
  String get share => 'यी सामग्री सेयर गर्न सकिएन। फाइल वा उपकरण फेरि छान्नुहोस्।';
  @override
  String get favorite => 'मनपर्ने सूची अद्यावधिक गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';
  @override
  String get nickname => 'उपनाम सुरक्षित गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';
  @override
  String get summary => 'स्थानान्तरण अधुरो छ';
}

// Path: general
class _Translations$general$ne extends Translations$general$en {
  _Translations$general$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'स्वीकार गर्नुहोस्';
  @override
  String get accepted => 'स्वीकृत';
  @override
  String get add => 'थप्नुहोस्';
  @override
  String get advanced => 'उन्नत';
  @override
  String get cancel => 'रद्द गर्नुहोस्';
  @override
  String get close => 'बन्द गर्नुहोस्';
  @override
  String get confirm => 'पुष्टि गर्नुहोस्';
  @override
  String get continueStr => 'जारी राख्नुहोस्';
  @override
  String get copy => 'प्रतिलिपि गर्नुहोस्';
  @override
  String get copiedToClipboard => 'क्लिपबोर्डमा प्रतिलिपि गरियो';
  @override
  String get decline => 'अस्वीकार गर्नुहोस्';
  @override
  String get done => 'सकियो';
  @override
  String get delete => 'मेट्नुहोस्';
  @override
  String get edit => 'सम्पादन गर्नुहोस्';
  @override
  String get error => 'त्रुटि';
  @override
  String get example => 'उदाहरण';
  @override
  String get files => 'फाइलहरू';
  @override
  String get finished => 'समाप्त भयो';
  @override
  String get hide => 'लुकाउनुहोस्';
  @override
  String get off => 'बन्द';
  @override
  String get offline => 'अफलाइन';
  @override
  String get on => 'चालु';
  @override
  String get online => 'अनलाइन';
  @override
  String get open => 'खोल्नुहोस्';
  @override
  String get queue => 'लाम';
  @override
  String get quickSave => 'स्वतः सुरक्षित गर्नुहोस्';
  @override
  String get quickSaveFromFavorites => 'मनपर्ने उपकरणका फाइल स्वतः सुरक्षित गर्नुहोस्';
  @override
  String get renamed => 'नाम फेरियो';
  @override
  String get reset => 'परिवर्तन उल्टाउनुहोस्';
  @override
  String get restart => 'फेरि सुरु गर्नुहोस्';
  @override
  String get settings => 'सेटिङहरू';
  @override
  String get skipped => 'छोडियो';
  @override
  String get start => 'सुरु गर्नुहोस्';
  @override
  String get stop => 'रोक्नुहोस्';
  @override
  String get save => 'सुरक्षित गर्नुहोस्';
  @override
  String get unchanged => 'अपरिवर्तित';
  @override
  String get unknown => 'अज्ञात';
  @override
  String get noItemInClipboard => 'क्लिपबोर्ड खाली छ।';
}

// Path: receiveTab
class _Translations$receiveTab$ne extends Translations$receiveTab$en {
  _Translations$receiveTab$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'प्राप्त गर्नुहोस्';
  @override
  late final _Translations$receiveTab$infoBox$ne infoBox = _Translations$receiveTab$infoBox$ne._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ne quickSave = _Translations$receiveTab$quickSave$ne._(_root);
  @override
  String get link => 'लिङ्कमार्फत प्राप्त गर्नुहोस्';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ne extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'मनपर्ने उपकरणहरू';
  @override
  String get other => 'अन्य उपकरणहरू';
  @override
  String get missing => 'भेटिएन';
  @override
  String offlineGroup({required Object n}) => 'नभेटिएका मनपर्ने उपकरणहरू (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} वटा उपकरणमा जडान गर्न सकिएन';
  @override
  String get reconnect => 'फेरि जोड्नुहोस्';
  @override
  String get refresh => 'नभेटिएका मनपर्ने उपकरणहरू फेरि खोज्नुहोस्';
  @override
  String get remembered => 'फेरि जोडिएपछि यो उपकरण स्वतः चयन हुनेछ।';
  @override
  String get connect => 'जोड्नुहोस्';
  @override
  String get save => 'मनपर्नेमा पनि थप्नुहोस्';
  @override
  String get update => 'ठेगाना अद्यावधिक गरी छान्नुहोस्';
  @override
  String get removeFavorite => 'मनपर्नेहरूबाट हटाउनुहोस्';
  @override
  String get ipRequired => 'IP ठेगाना प्रविष्ट गर्नुहोस्।';
  @override
  String get sticky => 'फेरि जोड्दा उपकरणको पहिचान जाँचिन्छ। ठेगाना फेर्दा मनपर्ने सूचीमा रहेको उपकरण फेरिँदैन।';
  @override
  String get fullAddress => 'पूरा IP ठेगाना प्रविष्ट गर्नुहोस्';
  @override
  String get shortAddress => 'IP ठेगानाको अन्तिम खण्ड मात्र प्रविष्ट गर्नुहोस्';
  @override
  String get editAddress => 'ठेगाना फेर्नुहोस्';
  @override
  String get saveAndSelect => 'मनपर्नेमा थपेर छान्नुहोस्';
  @override
  String get check => 'उपकरण जाँच्नुहोस्';
  @override
  String get checkHint => 'मनपर्नेमा थप्नुअघि उपकरणको नाम र ठेगाना जाँच्नुहोस्।';
  @override
  String get updateHint => 'यो उपकरण मनपर्ने सूचीमा छ। ठेगाना अद्यावधिक गर्दा यसको उपनाम फेरिँदैन।';
}

// Path: sendTab
class _Translations$sendTab$ne extends Translations$sendTab$en {
  _Translations$sendTab$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'यी सामग्री थप्न पर्याप्त ठाउँ छैन। यो उपकरणमा ठाउँ खाली गरेर फेरि प्रयास गर्नुहोस्।';
  @override
  String get readFailed => 'छानेका सामग्री पढ्न सकिएन। तिनीहरू अझै उपलब्ध छन् कि छैनन् जाँचेर फेरि छान्नुहोस्।';
  @override
  String get mediaFailed => 'फोटो पुस्तकालय खोल्न सकिएन। फेरि प्रयास गर्नुहोस् वा फाइल छान्नुहोस्।';
  @override
  late final _Translations$sendTab$mobile$ne mobile = _Translations$sendTab$mobile$ne._(_root);
  @override
  String get ready => 'फाइल लिन तयार';
  @override
  String get startingReceiver => 'फाइल लिने सेवा सुरु हुँदै छ';
  @override
  String get replaceContent => 'चयन बदल्नुहोस्';
  @override
  String get dropToReplace => 'अहिलेको चयन बदल्न यहाँ छोड्नुहोस्';
  @override
  String get noDevices => 'नजिकै कुनै उपकरण भेटिएन';
  @override
  String get chooseDevice => 'उपकरण छान्नुहोस्';
  @override
  String get connectByIp => 'IP मार्फत जोड्नुहोस्';
  @override
  String get preparingShare => 'सेयर गरिएका सामग्री तयार हुँदै छन्';
  @override
  String get connecting => 'उपकरणसँग जोडिँदै छ';
  @override
  String get scanning => 'नजिकैका उपकरण खोजिँदै छन्…';
  @override
  String get discoveryHint => 'दुवै उपकरणमा Kaze खोल्नुहोस् र तिनलाई एउटै नेटवर्कमा जोड्नुहोस्।';
  @override
  String sendTo({required Object device}) => '${device} मा पठाउनुहोस्';
  @override
  String get ipSuffix => 'IP को अन्तिम खण्ड';
  @override
  String get dropHere => 'फाइल वा फोल्डर यहाँ छोड्नुहोस्';
  @override
  String get selectFiles => 'फाइल छान्नुहोस्';
  @override
  String get receiveHere => 'अब आउने फाइलहरू यहाँ लिनुहोस्';
  @override
  String get currentBatch => 'पछिल्लो पटक प्राप्त';
  @override
  String get nextBatch => 'अब आउने फाइलहरू यहाँ सुरक्षित हुनेछन्';
  @override
  String get restoreFolder => 'पूर्वनिर्धारित फोल्डर प्रयोग गर्नुहोस्';
  @override
  String get invalidFolder => 'अर्को स्थानान्तरणका लागि पहिले नै रहेको एउटा फोल्डर छान्नुहोस्।';
  @override
  String get shareFailed => 'सेयर गरिएका केही फाइल खोल्न सकिएन। Kaze मा फेरि छान्नुहोस्।';
  @override
  String get pickerFailed => 'प्रणालीको फाइल छनोट उपकरण खोल्न सकिएन। फाइल म्यानेजरबाट Kaze मा फाइल सेयर गरेर हेर्नुहोस्।';
  @override
  String get unreadableSelection => 'छानेका केही फाइल पढ्न सकिएन। फेरि छान्नुहोस्।';
  @override
  String get cameraFailed => 'फोटो खिच्न सकिएन। फेरि प्रयास गर्नुहोस् वा एल्बमबाट छान्नुहोस्।';
  @override
  String get transfers => 'स्थानान्तरणहरू';
  @override
  String get chooseContent => 'के पठाउने हो छान्नुहोस्';
  @override
  String get transfer => 'स्थानान्तरण';
  @override
  String get attribution => 'Kaze, LocalSend मा आधारित छ। Cedarflake ले यसको मर्मतसम्भार स्वतन्त्र रूपमा गर्छ।';
  @override
  String get title => 'पठाउनुहोस्';
  @override
  late final _Translations$sendTab$selection$ne selection = _Translations$sendTab$selection$ne._(_root);
  @override
  late final _Translations$sendTab$picker$ne picker = _Translations$sendTab$picker$ne._(_root);
  @override
  String get shareIntentInfo => 'फाइल सजिलै छान्न फोनको “सेयर गर्नुहोस्” विकल्प पनि प्रयोग गर्न सक्नुहुन्छ।';
  @override
  String get nearbyDevices => 'नजिकैका उपकरणहरू';
  @override
  String get thisDevice => 'यो उपकरण';
  @override
  String get scan => 'उपकरणहरू खोज्नुहोस्';
  @override
  String get manualSending => 'आफैँ पठाउनुहोस्';
  @override
  String get sendMode => 'पठाउने मोड';
  @override
  late final _Translations$sendTab$sendModes$ne sendModes = _Translations$sendTab$sendModes$ne._(_root);
  @override
  String get sendModeHelp => 'जानकारी';
  @override
  String get help => 'दुवै उपकरण एउटै नेटवर्कमा जोडिएका छन् कि छैनन् जाँच्नुहोस्।';
  @override
  String get placeItems => 'सेयर गर्न सामग्री यहाँ छोड्नुहोस्।';
}

// Path: settingsTab
class _Translations$settingsTab$ne extends Translations$settingsTab$en {
  _Translations$settingsTab$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'सेटिङहरू';
  @override
  late final _Translations$settingsTab$general$ne general = _Translations$settingsTab$general$ne._(_root);
  @override
  late final _Translations$settingsTab$receive$ne receive = _Translations$settingsTab$receive$ne._(_root);
  @override
  late final _Translations$settingsTab$send$ne send = _Translations$settingsTab$send$ne._(_root);
  @override
  late final _Translations$settingsTab$network$ne network = _Translations$settingsTab$network$ne._(_root);
  @override
  late final _Translations$settingsTab$other$ne other = _Translations$settingsTab$other$ne._(_root);
  @override
  String get advancedSettings => 'उन्नत सेटिङहरू';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ne extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'समस्या समाधान';
  @override
  String get subTitle => 'दुवै उपकरणमा यी सेटिङहरू तुलना गर्नुहोस्।';
  @override
  String get solution => 'समाधान:';
  @override
  String get fixButton => 'आउने जडानहरूलाई अनुमति दिनुहोस्';
  @override
  late final _Translations$troubleshootPage$firewall$ne firewall = _Translations$troubleshootPage$firewall$ne._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ne noDiscovery = _Translations$troubleshootPage$noDiscovery$ne._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ne noConnection = _Translations$troubleshootPage$noConnection$ne._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ne extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'नेटवर्क इन्टरफेसहरू';
  @override
  String get info =>
      'Kaze ले सामान्यतया सबै उपलब्ध नेटवर्क प्रयोग गर्छ। नचाहिने नेटवर्क छान्नुहोस् अनि परिवर्तन लागू गर्न फाइल लिने सेवा फेरि सुरु गर्नुहोस्।';
  @override
  String get preview => 'पूर्वावलोकन';
  @override
  String get whitelist => 'श्वेतसूची';
  @override
  String get blacklist => 'कालोसूची';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ne extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'आंशिक रूपमा पूरा भयो';
  @override
  String get timedOut => 'समय सकियो';
  @override
  String get declined => 'अस्वीकार गरियो';
  @override
  String get withdrawn => 'फिर्ता लिइयो';
  @override
  String get canceled => 'रद्द गरियो';
  @override
  String get failed => 'असफल भयो';
  @override
  String get clipboardFile => 'क्लिपबोर्डको फाइल';
  @override
  String get clipboardExpired => 'क्लिपबोर्डको फाइलको म्याद सकियो';
  @override
  String get earlier => 'पुराना विवरण';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    n,
    one: '${n} वस्तु',
    other: '${n} वस्तु',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    n,
    one: '${n} स्थानान्तरण',
    other: '${n} स्थानान्तरण',
  );
  @override
  String get title => 'इतिहास';
  @override
  String get openFolder => 'फोल्डर खोल्नुहोस्';
  @override
  String get deleteHistory => 'इतिहास मेटाउनुहोस्';
  @override
  String get empty => 'अहिलेसम्म स्थानान्तरण भएको छैन';
  @override
  String get hint => 'पठाइएका र प्राप्त भएका फाइल तथा सन्देशहरू यहाँ देखिनेछन्।';
  @override
  String get disabledHint => 'नयाँ स्थानान्तरणको विवरण राख्न सेटिङहरूमा “इतिहासमा सुरक्षित गर्नुहोस्” चालु गर्नुहोस्।';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ne entryActions = _Translations$receiveHistoryPage$entryActions$ne._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ne extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'एपहरू (APK)';
  @override
  String get excludeSystemApps => 'प्रणाली एपहरू समावेश नगर्नुहोस्';
  @override
  String get excludeAppsWithoutLaunchIntent => 'खोल्न नमिल्ने एप नदेखाउनुहोस्';
  @override
  String get filters => 'एप फिल्टर गर्नुहोस्';
  @override
  String get noResults => 'मिल्दो एप भेटिएन';
  @override
  String get loadFailed => 'एपहरू लोड गर्न सकिएन';
  @override
  String apps({required Object n}) => '${n} वटा एप';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ne extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'क्लिपबोर्ड सिङ्क गर्नुहोस्';
  @override
  String get clipboardSyncHint =>
      'दुवै उपकरणमा सिङ्क चालु हुँदा क्लिपबोर्डबाट पठाएको सामग्रीले अर्को उपकरणको क्लिपबोर्डको सामग्री बदल्छ। फाइलहरू Kaze मा २४ घण्टासम्म रहन्छन्।';
  @override
  String get clipboardNotSaved => 'यो सेटिङ सुरक्षित गर्न सकिएन। सिङ्क बन्द छ।';
  @override
  String get clipboardRevokePending => 'अहिले सिङ्क बन्द छ। Kaze फेरि सुरु गर्नुअघि सेटिङ सुरक्षित गर्ने प्रयास फेरि गर्नुहोस्।';
  @override
  String get clipboardUnavailable => 'प्रमाणित र इन्क्रिप्ट गरिएको जडान चाहिन्छ।';
  @override
  String get title => 'उपकरणको विवरण';
  @override
  String get nickname => 'उपनाम';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'यो उपकरणमा मात्र देखिन्छ। उपकरणको नाम प्रयोग गर्न खाली छोड्नुहोस्।';
  @override
  String get favorite => 'मनपर्ने';
  @override
  String get verify => 'उपकरणको पहिचान पुष्टि गर्नुहोस्';
  @override
  String get verifyHint => 'दुवै उपकरणका आइकन वा फिङ्गरप्रिन्ट मिल्छन् कि मिल्दैनन् हेर्नुहोस्।';
  @override
  late final _Translations$deviceDetailsPage$info$ne info = _Translations$deviceDetailsPage$info$ne._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ne channels = _Translations$deviceDetailsPage$channels$ne._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ne logs = _Translations$deviceDetailsPage$logs$ne._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ne extends Translations$verifyPage$en {
  _Translations$verifyPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'प्रमाणित गर्नुहोस्';
  @override
  String get icons => 'आइकनहरू';
  @override
  String get text => 'पाठ';
  @override
  String get question => 'अर्को उपकरणमा पनि उस्तै देखिन्छ?';
}

// Path: receivePage
class _Translations$receivePage$ne extends Translations$receivePage$en {
  _Translations$receivePage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'प्राप्त भएको पुष्टि गर्न सकिएन। फाइल लिने सेवा फेरि सुरु गरेर प्रेषकलाई पुनः प्रयास गर्न भन्नुहोस्।';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    n,
    one: 'तपाईंलाई ${n} वटा फाइल पठाउन चाहन्छ',
    other: 'तपाईंलाई ${n} वटा फाइल पठाउन चाहन्छ',
  );
  @override
  String get subTitleMessage => 'तपाईंलाई सन्देश पठाएको छ:';
  @override
  String get subTitleLink => 'तपाईंलाई लिङ्क पठाएको छ:';
  @override
  String get canceled => 'प्रेषकले अनुरोध रद्द गरेको छ।';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ne extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'प्राप्त नगर्ने';
  @override
  String selected({required Object total, required Object selected}) => '${total} मध्ये ${selected} छानिए';
  @override
  String get title => 'प्राप्त गर्ने विकल्प';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'एपको फोल्डर';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'फोल्डरहरू भएकाले स्वतः बन्द भयो।';
}

// Path: sendPage
class _Translations$sendPage$ne extends Translations$sendPage$en {
  _Translations$sendPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'चेकसम गणना गर्दै (${curr} / ${n})';
  @override
  String get waiting => 'प्राप्तकर्ताको जवाफ पर्खिँदै';
  @override
  String get rejected => 'प्राप्तकर्ताले अनुरोध अस्वीकार गरेको छ।';
  @override
  String get tooManyAttempts => 'धेरै पटक PIN हालियो';
  @override
  String get busy => 'प्राप्तकर्ता अर्को अनुरोधमा व्यस्त छ।';
}

// Path: progressPage
class _Translations$progressPage$ne extends Translations$progressPage$en {
  _Translations$progressPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'फाइलहरू प्राप्त भए';
  @override
  String get sent => 'फाइलहरू पठाइए';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    n,
    one: '${n} फाइल',
    other: '${n} फाइल',
  );
  @override
  String get retry => 'फेरि प्रयास गर्नुहोस्';
  @override
  String get titleSending => 'फाइलहरू पठाउँदै';
  @override
  String get titleReceiving => 'फाइलहरू प्राप्त गर्दै';
  @override
  String get savedToGallery => 'फोटोहरूमा सुरक्षित गरियो';
  @override
  late final _Translations$progressPage$total$ne total = _Translations$progressPage$total$ne._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ne remainingTime = _Translations$progressPage$remainingTime$ne._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ne extends Translations$webSharePage$en {
  _Translations$webSharePage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'लिङ्कमार्फत सेयर गर्नुहोस्';
  @override
  String get loading => 'डाउनलोड लिङ्क तयार हुँदै छ';
  @override
  String get stopping => 'लिङ्कमार्फत सेयर गर्ने काम रोकिँदै छ';
  @override
  String get error => 'डाउनलोड लिङ्क तयार गर्न सकिएन';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    n,
    one: 'यो लिङ्क आफ्नो ब्राउजरमा खोल्नुहोस्:',
    other: 'आफ्नो ब्राउजरमा यी मध्ये एउटा लिङ्क खोल्नुहोस्:',
  );
  @override
  String get requests => 'अनुरोध';
  @override
  String get noRequests => 'अहिलेसम्म कुनै अनुरोध छैन।';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'स्वचालित रूपमा अनुरोधहरू स्वीकार गर्नुहोस्';
  @override
  String get requirePin => 'PIN चाहिन्छ';
  @override
  String pinHint({required Object pin}) => 'PIN “${pin}” हो';
  @override
  String get encryptionHint => 'Kaze ले आफैँले हस्ताक्षर गरेको प्रमाणपत्र प्रयोग गर्छ। ब्राउजरले तपाईंलाई यसको पुष्टि गर्न भन्न सक्छ।';
  @override
  String pendingRequests({required Object n}) => 'बाँकी अनुरोधहरू: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ne extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'लिङ्कमार्फत प्राप्त गर्नुहोस्';
}

// Path: aboutPage
class _Translations$aboutPage$ne extends Translations$aboutPage$en {
  _Translations$aboutPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze बारे';
  @override
  List<String> get description => [
    'Kaze ले एउटै स्थानीय नेटवर्कका उपकरणहरूबीच फाइल, फोल्डर र पाठ पठाउँछ। खाता वा इन्टरनेट जडान चाहिँदैन।',
  ];
  @override
  String get author => 'लेखक';
  @override
  String get contributors => 'योगदानकर्ताहरू';
  @override
  String get packagers => 'प्याकेजरहरू';
  @override
  String get translators => 'अनुवादकहरू';
  @override
  String get licenses => 'खुला स्रोतका इजाजतपत्र';
  @override
  String get diagnostics => 'समस्या पहिचान';
  @override
  String get project => 'GitHub मा Kaze';
  @override
  String get credits => 'LocalSend लाई श्रेय';
}

// Path: donationPage
class _Translations$donationPage$ne extends Translations$donationPage$en {
  _Translations$donationPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'दान गर्नुहोस्';
  @override
  String get info =>
      'LocalSend नि:शुल्क, खुला स्रोत र कुनै पनि विज्ञापन बिनाको एप हो। यदि तपाईंलाई एप मनपर्छ भने, तपाईंले दान दिएर विकासलाई समर्थन गर्न सक्नुहुन्छ।';
  @override
  String donate({required Object amount}) => '${amount} दान गर्नुहोस्';
  @override
  String get thanks => 'धेरै धन्यवाद!';
  @override
  String get restore => 'खरिद पुनर्स्थापित गर्नुहोस्';
}

// Path: diagnostics
class _Translations$diagnostics$ne extends Translations$diagnostics$en {
  _Translations$diagnostics$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'डिबग मोड';
  @override
  String get portableMode => 'पोर्टेबल मोड';
  @override
  String get executable => 'प्रोग्राम फाइलको पथ';
  @override
  String get workingDirectory => 'कार्य फोल्डर';
  @override
  String get settingsPath => 'सेटिङ फाइल';
  @override
  String get arguments => 'सुरु गर्दाका आर्गुमेन्टहरू';
  @override
  String get discovery => 'डिभाइस खोजी';
  @override
  String get httpLogs => 'HTTP लगहरू';
  @override
  String get copyLogs => 'सबै लगहरू कपी गर्नुहोस्';
  @override
  String get clearLogs => 'लगहरू मेटाउनुहोस्';
  @override
  String get clearSettings => 'सेटिङहरू मेटाउनुहोस्';
  @override
  String get clearWarning => 'तपाईंका सेटिङ, मनपर्ने डिभाइस, इतिहास र डिभाइसको पहिचान मेटिनेछन्। त्यसपछि Kaze फेरि सुरु गर्नुहोस्।';
  @override
  String get resetIdentity => 'डिभाइसको पहिचान रिसेट गर्नुहोस्';
  @override
  String get resetWarning => 'Kaze ले यो डिभाइसका लागि नयाँ पहिचान बनाउनेछ। अन्य डिभाइसमा यसलाई फेरि प्रमाणित गर्नुपर्नेछ।';
  @override
  String get fingerprint => 'प्रमाणपत्रको फिङ्गरप्रिन्ट (SHA-256)';
  @override
  String get certificate => 'प्रमाणपत्र';
  @override
  String get publicKey => 'सार्वजनिक कुञ्जी';
}

// Path: changelogPage
class _Translations$changelogPage$ne extends Translations$changelogPage$en {
  _Translations$changelogPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'परिवर्तनहरूको सूची लोड गर्न सकिएन।';
  @override
  String get translation => 'अनुवाद';
  @override
  String get mobile => 'मोबाइल';
  @override
  String get desktop => 'डेस्कटप';
  @override
  String get breaking => 'पुरानो संस्करणसँग नमिल्ने परिवर्तन';
  @override
  String get other => 'अन्य परिवर्तन';
  @override
  String get fixes => 'त्रुटि सुधार';
  @override
  String get performance => 'कार्यसम्पादन';
  @override
  String get security => 'सुरक्षा';
  @override
  String get features => 'नयाँ सुविधाहरू';
  @override
  String get title => 'परिवर्तनहरूको सूची';
  @override
  String get preview => 'Kaze पूर्वावलोकन';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'अब आउने फाइलहरू लिन फाइल एक्सप्लोररमा फोल्डर छान्नुहोस्।',
      'Android एपबाट सेयर गर्नुहोस् वा Kaze मा फाइल छानेर धेरै उपकरणमा पठाउनुहोस्।',
      'स्रोत र गन्तव्य दुवैले समर्थन गरेमा Kaze ले फाइल अन्तिम पटक परिवर्तन भएको मूल समय कायम राख्छ।',
    ],
    '0.1.0-beta.1': [
      'मनपर्ने डिभाइसहरू अफलाइन हुँदा पनि देखिन्छन्। Kaze ले छानिएका डिभाइसहरूमध्ये अनलाइन भएकामा मात्र फाइल पठाउँछ।',
      'IP ठेगानामार्फत जडान गर्दा ताराको चिह्नमा थिचेर डिभाइसको विवरण जाँच्नुहोस् र त्यसलाई मनपर्ने सूचीमा थप्नुहोस्।',
      'फोन वा ट्याब्लेटमा प्राप्तकर्ताको नाम छेउको तीरमा थिचेर डिभाइस बदल्न सक्नुहुन्छ। फाइलहरू फेरि छान्नुपर्दैन।',
      'सेयर गरिएका केही फाइल खोल्न नसकेमा Kaze ले तपाईंलाई जानकारी दिन्छ। बाँकी फाइल पठाउन सक्नुहुन्छ।',
    ],
    '0.1.0-alpha.8': [
      'फोनमा नेटवर्कको विवरण हेर्न वा फाइल लिने सेवा चालु वा बन्द गर्न माथिको उपकरण आइकन थिच्नुहोस्।',
      'दुवै उपकरणमा एकअर्काको विवरण खोलेर “क्लिपबोर्ड सिङ्क गर्नुहोस्” चालु गर्नुहोस्। क्लिपबोर्डबाट पाठ वा समर्थित फाइल पठाएर अर्को उपकरणमा पेस्ट गर्नुहोस्। प्रतिलिपि मात्र गर्दा केही पठाइँदैन।',
      'Windows मा फाइल लिने सेवाको मेनुबाट अब आउने फाइलका लागि छानिएको फोल्डर हेर्न वा त्यसको चयन रद्द गर्न सक्नुहुन्छ। पूर्वनिर्धारित फोल्डर बदलिँदैन।',
      'इतिहासमा स्थानान्तरण खोलेर कुन फाइल पुगे हेर्नुहोस्। स्थानान्तरण रद्द भएको वा केही फाइल मात्र पुगेको भए पनि विवरण देखिन्छ।',
      'स्थानान्तरण असफल हुँदा Kaze ले अब के भयो र तपाईंले के गर्न सक्नुहुन्छ भनेर बताउँछ।',
      'टर्मिनलबाट फाइल, फोल्डर र पाठ पठाउन Windows, macOS वा Linux का लागि छुट्टै Kaze CLI डाउनलोड गर्नुहोस्।',
    ],
    '0.1.0-alpha.7': [
      'एउटै खण्ड भएको ट्याब्लेटमा उपकरण सूचीमाथि फाइल र मिडिया छान्नुहोस्। नजिकैका उपकरण अनलाइन हुँदा तल देखिन्छन्।',
      'दुई खण्ड भएको दृश्यमा उपकरण छान्न त्यसको पङ्क्ति थिच्नुहोस्। मनपर्ने सूची मिलाउन तारा र विवरण हेर्न जानकारी बटन थिच्नुहोस्।',
      'दुई खण्ड भएको ट्याब्लेटमा उपकरण छान्नुअघि “पठाउनुहोस्” थिच्दा प्राप्तकर्ताको सूची खुल्छ। एक वा धेरै उपकरण छान्नुहोस्। सूची बन्द गर्दा मस्यौदा रहिरहन्छ।',
      'मनपर्ने सूची खुला हुँदा पनि ट्याब्लेट घुमाउँदा छानिएका फाइल र प्राप्तकर्ता कायम रहन्छन्।',
    ],
    '0.1.0-alpha.6': [
      'कम्प्युटरमा एक वा धेरै उपकरण छान्न “पठाउनुहोस्” क्लिक गर्नुहोस्। उपकरण छानिसकेको भए तुरुन्तै स्थानान्तरण सुरु हुन्छ। Kaze ले अर्को पटकका लागि चयन याद राख्छ।',
      'कम्प्युटरमा उपकरण छान्न त्यसको पङ्क्तिमा क्लिक गर्नुहोस्। तारा र जानकारी बटनबाट चयन नबदली मनपर्ने सूची मिलाउन वा विवरण हेर्न सकिन्छ।',
      'उपकरणको विवरण, इतिहास र सेटिङहरूमा अब पृष्ठ फेर्दा एउटै एनिमेसन प्रयोग हुन्छ। गति कम गर्ने सेटिङ पनि लागू हुन्छ।',
      'स्थानान्तरण हुँदा हरेक फाइलको प्रगति हेर्नुहोस्। नतिजा बन्द गर्दा नपठाइएका सामग्री छानिएकै रहन्छन्।',
      'फाइल हेर्न इतिहासबाट स्थानान्तरण खोल्नुहोस्। समूह नम्बर नभएका पुराना विवरण छुट्टै देखिन्छन्।',
      'Android मा प्राप्त फाइल प्रणालीको डाउनलोड फोल्डरमा राख्नुहोस्। ग्यालरीबाट सेयर गरिएका फोटोको अन्तिम परिवर्तन समय उपलब्ध भएमा कायम रहन्छ।',
      'सेयर गरिएको लिङ्कबाट छानिएका फाइल वा पूरै समूहलाई ZIP का रूपमा डाउनलोड गर्नुहोस्।',
      'सानो अपडेट डाउनलोड गर्न आफ्नो उपकरणसँग मिल्ने Android APK छान्नुहोस्।',
    ],
    '0.1.0-alpha.5': [
      'कम्प्युटर र फोनमा चिपमङ्कको आइकन हेर्नुहोस्।',
      'उज्यालो वा अँध्यारो मोडमा नयाँ कटुस रङ प्रयोग गरेर हेर्नुहोस्। प्रणाली वा आफ्नै रङबाट बदल्न सेटिङहरू → रङमा Kaze छान्नुहोस्।',
      'Android का थिमअनुसारका आइकन, द्रुत सेटिङ र स्थानान्तरण सूचनामा चिपमङ्क देखिन्छ।',
      'macOS मा स्थानान्तरण बन्द गर्दा वा नयाँ सुरु गर्दा Dock आइकनबाट अघिल्लो नतिजा हट्छ।',
    ],
    '0.1.0-alpha.4': [
      'फोन तेर्सो राख्दा फाइल र नजिकैका उपकरण सँगसँगै देखिन्छन्। फाइलको सूची स्क्रोल गर्दा पनि पठाउने बटन देखिरहन्छ।',
      'ट्याब्लेट घुमाउँदा वा विभाजित दृश्यको आकार बदल्दा छानिएका फाइल र उपकरण कायम रहन्छन्। फराकिला विन्डोमा दुई खण्ड देखिन्छन्।',
      'Android बाट सेयर गरिएका फोटो स्क्रोल गर्नुहोस्। साना पूर्वावलोकन पृष्ठभूमिमा लोड भइरहन्छन्।',
      'सेयर प्यानल बन्द गर्दा अब क्षणभरका लागि अर्को उपकरण वा Kaze को खाली स्क्रिन देखिँदैन।',
      'आउने फाइल हेर्दा लामा नाम पनि एउटै हरफमा देखिन्छन्।',
    ],
    '0.1.0-alpha.3': [
      'स्थानान्तरण पृष्ठमा प्रगति हेर्नुहोस् र उपकरणको पङ्क्तिबाट फाइल राखिएको फोल्डर खोल्नुहोस्।',
      'सोही पृष्ठमा आउने फाइल, सन्देश र लिङ्क हेर्नुहोस्। काम सकिएपछि पहिलेको चयनमा फर्कनुहोस्।',
      'अर्को Android एपबाट सेयर गर्दा Kaze प्यानलपछाडि त्यही एप देखिरहन्छ।',
      'फाइल एक्सप्लोररको **पठाउनुहोस्** मेनुमा Kaze भेट्नुहोस्।',
    ],
    '0.1.0-alpha.2': [
      'कम्प्युटरको विन्डो सानो वा ठूलो बनाउँदा वा पहिलेको आकारमा फर्काउँदा नजिकैका उपकरण र छानिएका फाइल सँगसँगै रहन्छन्।',
      'सेटिङहरूमा **विन्डोको आकार र स्थान याद राख्नुहोस्** चालु गर्नुहोस्। Kaze फेरि खोल्दा विन्डो पछिल्लो सामान्य आकारमा खुल्छ।',
    ],
    '0.1.0-alpha.1': [
      'कम्प्युटरबाट फाइल पठाउनुहोस् वा अब आउने फाइलका लागि फोल्डर छान्नुहोस्।',
      'फोनको एपबाट सेयर गर्नुहोस्, चयन जाँच्नुहोस् र एक वा धेरै उपकरण छान्नुहोस्।',
      'स्रोत र गन्तव्य दुवैले समर्थन गरेमा फाइल अन्तिम पटक परिवर्तन भएको मूल समय कायम रहन्छ।',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ne extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} मा नयाँ के छ';
  @override
  late final _Translations$whatsNewPage$changes$ne changes = _Translations$whatsNewPage$changes$ne._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ne extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'मनमोहक',
    'सुन्दर',
    'ठूलो',
    'उज्यालो',
    'सफा',
    'चलाख',
    'कूल',
    'प्यारो',
    'चतुर',
    'निर्धारित',
    'ऊर्जावान',
    'कुशल',
    'शानदार',
    'छिटो',
    'राम्रो',
    'ताजा',
    'राम्रो',
    'भव्य',
    'महान',
    'सुन्दर',
    'तातो',
    'दयालु',
    'प्यारो',
    'रहस्यवादी',
    'सफा',
    'राम्रो',
    'बिरामी',
    'सुन्दर',
    'शक्तिशाली',
    'धनी',
    'गोप्य',
    'स्मार्ट',
    'ठोस',
    'विशेष',
    'रणनीतिक',
    'बलियो',
    'व्यवस्थित',
    'बुद्धिमान्',
  ];
  @override
  List<String> get fruits => [
    'स्याऊ',
    'एभोकाडो',
    'केरा',
    'ब्ल्याकबेरी',
    'ब्लूबेरी',
    'ब्रोकाउली',
    'गाजर',
    'चेरी',
    'नरिवल',
    'अंगूर',
    'कागती',
    'सलाद',
    'आँप',
    'खरबुजा',
    'च्याउ',
    'प्याज',
    'सुन्तला',
    'पपीता',
    'पीच',
    'नाशपाती',
    'अनानास',
    'आलु',
    'कद्दू',
    'रास्पबेरी',
    'स्ट्रबेरी',
    'टमाटर',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$ne extends Translations$dialogs$en {
  _Translations$dialogs$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ne addFile = _Translations$dialogs$addFile$ne._(_root);
  @override
  late final _Translations$dialogs$openFile$ne openFile = _Translations$dialogs$openFile$ne._(_root);
  @override
  late final _Translations$dialogs$addressInput$ne addressInput = _Translations$dialogs$addressInput$ne._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ne cancelSession = _Translations$dialogs$cancelSession$ne._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ne cannotOpenFile = _Translations$dialogs$cannotOpenFile$ne._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ne encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ne._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ne errorDialog = _Translations$dialogs$errorDialog$ne._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ne favoriteDialog = _Translations$dialogs$favoriteDialog$ne._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ne favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ne._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ne favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ne._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ne fileInfo = _Translations$dialogs$fileInfo$ne._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ne fileNameInput = _Translations$dialogs$fileNameInput$ne._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ne historyClearDialog = _Translations$dialogs$historyClearDialog$ne._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ne localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ne._(_root);
  @override
  late final _Translations$dialogs$messageInput$ne messageInput = _Translations$dialogs$messageInput$ne._(_root);
  @override
  late final _Translations$dialogs$noFiles$ne noFiles = _Translations$dialogs$noFiles$ne._(_root);
  @override
  late final _Translations$dialogs$noPermission$ne noPermission = _Translations$dialogs$noPermission$ne._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ne notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ne._(_root);
  @override
  late final _Translations$dialogs$qr$ne qr = _Translations$dialogs$qr$ne._(_root);
  @override
  late final _Translations$dialogs$quickActions$ne quickActions = _Translations$dialogs$quickActions$ne._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ne quickSaveNotice = _Translations$dialogs$quickSaveNotice$ne._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ne quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ne._(_root);
  @override
  late final _Translations$dialogs$pin$ne pin = _Translations$dialogs$pin$ne._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ne sendModeHelp = _Translations$dialogs$sendModeHelp$ne._(_root);
  @override
  late final _Translations$dialogs$zoom$ne zoom = _Translations$dialogs$zoom$ne._(_root);
}

// Path: sanitization
class _Translations$sanitization$ne extends Translations$sanitization$en {
  _Translations$sanitization$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'फाइलको नाम खाली हुन सक्दैन';
  @override
  String get invalid => 'फाइलको नाममा अवैध वर्णहरू छन्';
}

// Path: tray
class _Translations$tray$ne extends Translations$tray$en {
  _Translations$tray$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze बन्द गर्नुहोस्';
  @override
  String get closeWindows => 'बाहिर निस्कनुहोस्';
}

// Path: web
class _Translations$web$ne extends Translations$web$en {
  _Translations$web$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN लेख्नुहोस्';
  @override
  String get invalidPin => 'अमान्य PIN';
  @override
  String get tooManyAttempts => 'धेरै प्रयासहरू';
  @override
  String get rejected => 'अस्वीकृत';
  @override
  String get files => 'फाइलहरू';
  @override
  String get fileName => 'फाइलको नाम';
  @override
  String get size => 'आकार';
}

// Path: assetPicker
class _Translations$assetPicker$ne extends Translations$assetPicker$en {
  _Translations$assetPicker$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'पुष्टि गर्नुहोस्';
  @override
  String get cancel => 'रद्द गर्नुहोस्';
  @override
  String get edit => 'सम्पादन गर्नुहोस्';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'लोड गर्न मिलेन';
  @override
  String get original => 'मूल';
  @override
  String get preview => 'पूर्वावलोकन गर्नुहोस्';
  @override
  String get select => 'छान्नुहोस्';
  @override
  String get emptyList => 'खाली सूची';
  @override
  String get unSupportedAssetType => 'यो प्रकारको फाइल समर्थित छैन।';
  @override
  String get unableToAccessAll => 'उपकरणका सबै फाइलमा पहुँच पाइएन';
  @override
  String get viewingLimitedAssetsTip => 'एपले पहुँच पाएका फाइल र एल्बम मात्र देखिन्छन्।';
  @override
  String get changeAccessibleLimitedAssets => 'पहुँच दिन चाहेका फाइल बदल्न थिच्नुहोस्';
  @override
  String get accessAllTip => 'एपसँग केही फाइलमा मात्र पहुँच छ। प्रणालीका सेटिङमा गएर एपलाई उपकरणका सबै मिडिया प्रयोग गर्ने अनुमति दिनुहोस्।';
  @override
  String get goToSystemSettings => 'प्रणालीका सेटिङमा जानुहोस्';
  @override
  String get accessLimitedAssets => 'सीमित पहुँचसहित जारी राख्नुहोस्';
  @override
  String get accessiblePathName => 'पहुँच भएका फाइलहरू';
  @override
  String get sTypeAudioLabel => 'अडियो';
  @override
  String get sTypeImageLabel => 'तस्वीर';
  @override
  String get sTypeVideoLabel => 'भिडियो';
  @override
  String get sTypeOtherLabel => 'अन्य मिडिया';
  @override
  String get sActionPlayHint => 'प्ले गर्नुहोस्';
  @override
  String get sActionPreviewHint => 'अग्रिम पूर्वावलोकन गर्नुहोस्';
  @override
  String get sActionSelectHint => 'छान्नुहोस्';
  @override
  String get sActionSwitchPathLabel => 'पथ परिवर्तन गर्नुहोस्';
  @override
  String get sActionUseCameraHint => 'क्यामेरा प्रयोग गर्नुहोस्';
  @override
  String get sNameDurationLabel => 'समय अवधि';
  @override
  String get sUnitAssetCountLabel => 'गणना';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ne extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'पोर्ट:';
  @override
  String get alias => 'उपकरणको नाम:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ne extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'हरेक पटक सोध्नुहोस्';
  @override
  String get favorites => 'मनपर्ने उपकरण मात्र';
  @override
  String get on => 'सबै उपकरण';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ne extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'सामग्री छान्नुहोस्';
  @override
  String get contentHint => 'फाइल, फोल्डर, फोटो वा पाठ';
  @override
  String get receiverOff => 'फाइल लिने सेवा बन्द छ';
  @override
  String get stoppingReceiver => 'फाइल लिने सेवा बन्द हुँदै छ';
  @override
  String get receiverInUse => 'स्थानान्तरण र सेयर गर्ने काम सकिएपछि यो बदल्न सक्नुहुन्छ।';
  @override
  String get receiverChanged => 'फाइल लिने सेवाको स्थिति बदलिएको छ। जाँचेर फेरि प्रयास गर्नुहोस्।';
  @override
  String get receiverStopFailed => 'फाइल लिने सेवा बन्द भएको पुष्टि गर्न सकिएन।';
  @override
  String selected({required Object n}) => '${n} वटा छानिए';
  @override
  String get clear => 'खाली गर्नुहोस्';
  @override
  String get cleared => 'चयन हटाइयो';
  @override
  String get undo => 'उल्टाउनुहोस्';
  @override
  String get newDevice => 'उपकरण थप्नुहोस्';
  @override
  String get to => 'प्राप्तकर्ता';
  @override
  String several({required Object n}) => '${n} वटा उपकरणमा पठाउनुहोस्';
  @override
  String get link => 'लिङ्क';
  @override
  String get browse => 'फाइलहरू हेर्नुहोस्';
  @override
  String get browseHint => 'प्रणालीको फाइल छनोट उपकरणबाट एकभन्दा बढी फाइल छान्नुहोस्';
  @override
  String get folder => 'फोल्डर छान्नुहोस्';
  @override
  String get folderHint => 'भित्री फोल्डरका फाइल पनि समावेश गर्नुहोस्';
  @override
  String get emptyFolder => 'यो फोल्डरमा पठाउन मिल्ने फाइल छैन।';
  @override
  String get receive => 'फाइलहरू लिने?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ne extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'पठाउन तयार';
  @override
  String get empty => 'अहिलेसम्म केही छानिएको छैन';
  @override
  String pasteHint({required Object shortcut}) => 'फाइल, तस्बिर वा पाठ पेस्ट गर्न ${shortcut} थिच्नुहोस्';
  @override
  String get remove => 'चयनबाट हटाउनुहोस्';
  @override
  String get clear => 'चयन खाली गर्नुहोस्';
  @override
  String get title => 'चयन';
  @override
  String files({required Object files}) => '${files} वटा फाइल छानिए';
  @override
  String size({required Object size}) => 'आकार: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ne extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'क्यामेरा';
  @override
  String get albums => 'एल्बम';
  @override
  String get images => 'तस्बिर';
  @override
  String get audio => 'अडियो';
  @override
  String get videos => 'भिडियो';
  @override
  String get otherFiles => 'अन्य फाइल';
  @override
  String get file => 'फाइल';
  @override
  String get folder => 'फोल्डर';
  @override
  String get media => 'मिडिया';
  @override
  String get text => 'पाठ';
  @override
  String get app => 'एप';
  @override
  String get clipboard => 'क्लिपबोर्ड';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ne extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'एक जना प्राप्तकर्ता';
  @override
  String get multiple => 'धेरै प्राप्तकर्ता';
  @override
  String get link => 'लिङ्कमार्फत सेयर गर्नुहोस्';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ne extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'सामान्य';
  @override
  String get brightness => 'थिम';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ne brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ne._(
    _root,
  );
  @override
  String get color => 'रङ';
  @override
  late final _Translations$settingsTab$general$colorOptions$ne colorOptions = _Translations$settingsTab$general$colorOptions$ne._(_root);
  @override
  String get language => 'भाषा';
  @override
  late final _Translations$settingsTab$general$languageOptions$ne languageOptions = _Translations$settingsTab$general$languageOptions$ne._(_root);
  @override
  String get saveWindowPlacement => 'बाहिर निस्कँदा विन्डोको स्थान याद राख्नुहोस्';
  @override
  String get saveWindowPlacementWindows => 'विन्डोको आकार र स्थान याद राख्नुहोस्';
  @override
  String get alwaysOnTop => 'सधैं माथि राख्नुहोस्';
  @override
  String get alwaysOnTopUnavailable => 'Wayland मा समर्थित छैन';
  @override
  String get minimizeToTray => 'बन्द गर्दा प्रणाली ट्रे वा मेनु बारमा सानो बनाउनुहोस्';
  @override
  String get launchAtStartup => 'लगइन गरेपछि स्वतः सुरु गर्नुहोस्';
  @override
  String get launchMinimized => 'स्वतः सुरु हुँदा विन्डो लुकाउनुहोस्';
  @override
  String get showInContextMenu => 'फाइल एक्सप्लोररका मेनुमा Kaze देखाउनुहोस्';
  @override
  String get contextMenuHint => 'फाइलमा दायाँ क्लिक गरेर पठाउनुहोस् → Kaze छान्नुहोस्। फोल्डरमै फाइल लिन त्यहाँको खाली ठाउँमा दायाँ क्लिक गर्नुहोस्।';
  @override
  String get softwareRendering => 'सफ्टवेयर रेन्डरिङ';
  @override
  String get softwareRenderingDescription => 'विन्डो खाली रहेमा, गडबड भएमा वा सुरु हुँदा बन्द भएमा प्रयोग गर्नुहोस्। पुनः सुरु गरेपछि लागू हुन्छ।';
  @override
  String get animations => 'एनिमेसनहरू';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ne extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'प्राप्त गर्नुहोस्';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'स्वतः पूरा गर्नुहोस्';
  @override
  String get destination => 'फाइल राख्ने फोल्डर';
  @override
  String get downloads => 'डाउनलोडहरू';
  @override
  String get saveToGallery => 'मिडिया ग्यालरीमा सुरक्षित गर्नुहोस्';
  @override
  String get saveToHistory => 'इतिहासमा सुरक्षित गर्नुहोस्';
  @override
  String get verifyChecksums => 'फाइलहरू प्राप्त गर्दा चेकसम प्रमाणित गर्नुहोस्';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ne extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'पठाउनुहोस्';
  @override
  String get shareViaLinkAutoAccept => '“लिङ्कमार्फत सेयर गर्नुहोस्” मोडमा अनुरोधहरू स्वतः स्वीकार गर्नुहोस्';
  @override
  String get createChecksums => 'फाइलहरू पठाउँदा चेकसम सिर्जना गर्नुहोस्';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ne extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'नेटवर्क';
  @override
  String get needRestart => 'परिवर्तन लागू गर्न फाइल लिने सेवा फेरि सुरु गर्नुहोस्';
  @override
  String get server => 'फाइल लिने सेवा';
  @override
  String get alias => 'उपकरणको नाम';
  @override
  String get deviceType => 'उपकरणको प्रकार';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ne deviceTypes = _Translations$settingsTab$network$deviceTypes$ne._(_root);
  @override
  String get deviceModel => 'उपकरणको मोडेल';
  @override
  String get port => 'पोर्ट';
  @override
  String get network => 'नेटवर्क';
  @override
  late final _Translations$settingsTab$network$networkOptions$ne networkOptions = _Translations$settingsTab$network$networkOptions$ne._(_root);
  @override
  String get discoveryTimeout => 'खोजको समय सीमा (मिलिसेकेन्ड)';
  @override
  String get invalidTimeout => 'मिलिसेकेन्डमा शून्यभन्दा ठूलो पूर्ण सङ्ख्या लेख्नुहोस्।';
  @override
  String get useSystemName => 'प्रणालीको नाम प्रयोग गर्नुहोस्';
  @override
  String get generateRandomAlias => 'उपकरणको नाम सिर्जना गर्नुहोस्';
  @override
  String portWarning({required Object defaultPort}) =>
      'आफूले छानेको पोर्ट प्रयोग गर्दा अरू उपकरणले यो उपकरण नभेट्न सक्छन्। पूर्वनिर्धारित पोर्ट ${defaultPort} हो।';
  @override
  String get encryption => 'इन्क्रिप्सन';
  @override
  String get multicastGroup => 'मल्टिकास्ट ठेगाना';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'आफूले छानेको मल्टिकास्ट ठेगाना प्रयोग गर्दा अरू उपकरणले यो उपकरण नभेट्न सक्छन्। पूर्वनिर्धारित ठेगाना ${defaultMulticast} हो।';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ne extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'अन्य';
  @override
  String get support => 'LocalSend लाई समर्थन गर्नुहोस्';
  @override
  String get donate => 'दान गर्नुहोस्';
  @override
  String get privacyPolicy => 'गोपनीयता नीति';
  @override
  String get termsOfUse => 'प्रयोगका सर्तहरू';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ne extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'काम पूरा गर्न सकिएन। आफ्ना अनुमतिहरू वा फायरवालका सेटिङहरू जाँच्नुहोस्।';
  @override
  String confirm({required Object port}) =>
      'यी नियमले सबै नेटवर्क प्रोफाइलमा पोर्ट ${port} मा आउने TCP र UDP जडानलाई अनुमति दिन्छन्। Windows ले प्रशासकको अनुमति माग्नेछ।';
  @override
  String get preview => 'फायरवालका आदेशहरू हेर्नुहोस्';
  @override
  String get symptom => 'पठाउन सकिन्छ तर प्राप्त गर्न सकिँदैन';
  @override
  String solution({required Object port}) => 'फायरवालले Kaze लाई पोर्ट ${port} मा आउने TCP र UDP जडान स्वीकार गर्न दिन्छ कि दिँदैन जाँच्नुहोस्।';
  @override
  String get openFirewall => 'फायरवालका सेटिङ खोल्नुहोस्';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ne extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'उपकरण भेटिएन';
  @override
  String get solution =>
      'दुवै उपकरण एउटै स्थानीय नेटवर्कमा जोड्नुहोस्। पोर्ट, मल्टिकास्ट ठेगाना र इन्क्रिप्सन सेटिङ तुलना गर्नुहोस्। उपकरणको सूचीबाट IP ठेगाना प्रयोग गरेर पनि जोडिन सक्नुहुन्छ।';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ne extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'कुनै पनि उपकरण जोडिन सकेन';
  @override
  String get solution =>
      'दुवै उपकरणमा फाइल लिने सेवा चालु छ कि छैन जाँच्नुहोस्। केही अतिथि नेटवर्कले उपकरणहरूलाई छुट्टै राख्छन्। तिनलाई आपसमा जोडिन दिने नेटवर्क प्रयोग गर्नुहोस्।';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ne extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'फाइल खोल्नुहोस्';
  @override
  String get showInFolder => 'फोल्डरमा देखाउनुहोस्';
  @override
  String get info => 'जानकारी';
  @override
  String get deleteFromHistory => 'इतिहासबाट मेटाउनुहोस्';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ne extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'नाम';
  @override
  String get version => 'संस्करण';
  @override
  String protocol({required Object version}) => 'प्रोटोकल v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ne extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'जडानको विवरण';
  @override
  String get copy => 'ठेगाना र पोर्ट प्रतिलिपि गर्नुहोस्';
  @override
  String get encrypted => 'इन्क्रिप्ट गरिएको जडान';
  @override
  String get unencrypted => 'इन्क्रिप्ट नगरिएको जडान';
  @override
  String get mixed => 'केही ठेगानामा इन्क्रिप्सन छैन';
  @override
  String get unavailable => 'स्थानीय ठेगाना उपलब्ध छैन';
  @override
  String get you => 'तपाईं';
  @override
  String get outgoing => 'यो उपकरणबाट';
  @override
  String get incoming => 'अर्को उपकरणबाट';
  @override
  String get unreachable => 'कुनै पनि ठेगानामा जोडिन सकिएन';
  @override
  String get works => 'काम गर्छ';
  @override
  String get notTested => 'परीक्षण गरिएको छैन';
  @override
  String get failed => 'असफल';
  @override
  String get notSeen => 'देखिएको छैन';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ne extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'जडानको इतिहास';
  @override
  String get empty => 'अहिलेसम्म कुनै जडान रेकर्ड भएको छैन।';
  @override
  String get refresh => 'इतिहास ताजा गर्नुहोस्';
  @override
  String get copy => 'जडानको इतिहास प्रतिलिपि गर्नुहोस्';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) मार्फत जोडियो';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) मार्फत जोडिन सकिएन। ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'अर्को उपकरण ${protocol} (${host}) मार्फत जोडियो';
  @override
  String multicastInbound({required Object host}) => 'मल्टिकास्ट सूचना प्राप्त भयो (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ne extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ne title = _Translations$progressPage$total$title$ne._(_root);
  @override
  String count({required Object curr, required Object n}) => 'फाइलहरू: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'आकार: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'गति: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ne extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    m,
    other: '${m} मिनेट',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ne'))(
    h,
    other: '${h} घण्टा',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ne extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ne v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ne._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ne extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'चयनमा थप्नुहोस्';
  @override
  String get content => 'तपाईं के थप्न चाहनुहुन्छ?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ne extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फाइल खोल्नुहोस्';
  @override
  String get content => 'के तपाईं प्राप्त फाइल खोल्न चाहनुहुन्छ?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ne extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'उपकरणसँग जोड्नुहोस्';
  @override
  String get hashtag => 'ह्यासट्याग';
  @override
  String get ip => 'IP ठेगाना';
  @override
  String get recentlyUsed => 'हालसालै प्रयोग गरिएको: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ne extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'यो स्थानान्तरण रोक्ने?';
  @override
  String get content => 'स्थानान्तरण पूरा नभएका फाइलहरू फेरि पठाउनुपर्छ।';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ne extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फाइल खोल्न सकिएन';
  @override
  String content({required Object file}) => '“${file}” सारिएको, नाम फेरिएको वा मेटिएको छ कि छैन जाँच्नुहोस्।';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ne extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'इन्क्रिप्सन बन्द छ';
  @override
  String get content => 'इन्क्रिप्सन बन्द हुँदा फाइलहरू इन्क्रिप्ट नगरिएको HTTP मार्फत पठाइन्छन्।';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ne extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ne extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'मनपर्नेहरू';
  @override
  String get noFavorites => 'अहिलेसम्म कुनै पनि मनपर्ने उपकरणहरू छैनन्।';
  @override
  String get addFavorite => 'थप्नुहोस्';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ne extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'मनपर्नेहरूबाट हटाउनुहोस्';
  @override
  String content({required Object name}) => '“${name}” लाई मनपर्ने सूचीबाट हटाउने?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ne extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'यो उपकरण मनपर्ने सूचीमा छ। विवरण अद्यावधिक गर्न सुरक्षित गर्नुहोस्।';
  @override
  String get titleAdd => 'मनपर्नेमा थप्नुहोस्';
  @override
  String get titleEdit => 'मनपर्ने उपकरण सम्पादन गर्नुहोस्';
  @override
  String get name => 'उपकरणको नाम';
  @override
  String get auto => '(स्वचालित)';
  @override
  String get ip => 'IP ठेगाना';
  @override
  String get port => 'पोर्ट';
  @override
  String get invalidPort => '1 देखि 65535 बीचको पूर्ण संख्या प्रविष्ट गर्नुहोस्।';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ne extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फाइलको जानकारी';
  @override
  String get fileName => 'फाइलको नाम:';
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
class _Translations$dialogs$fileNameInput$ne extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'फाइलको नाम फेर्नुहोस्';
  @override
  String original({required Object original}) => 'मूल: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ne extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'इतिहास खाली गर्नुहोस्';
  @override
  String get content => 'के तपाईं साँच्चै सम्पूर्ण इतिहास मेटाउन चाहनुहुन्छ?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ne extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'सेटिङहरू खोल्न सकिएन। Kaze का अनुमतिहरू आफैँ जाँच्नुहोस्।';
  @override
  String get title => 'स्थानीय नेटवर्कको पहुँच दिनुहोस्';
  @override
  String get description => 'नजिकैका उपकरण खोज्न र फाइल स्थानान्तरण गर्न प्रणालीका सेटिङहरूमा Kaze लाई स्थानीय नेटवर्क प्रयोग गर्ने अनुमति दिनुहोस्।';
  @override
  String get gotoSettings => 'सेटिङहरू खोल्नुहोस्';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ne extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'सन्देश टाइप गर्नुहोस्';
  @override
  String get multiline => 'बहुरेखा';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ne extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'कुनै फाइल चयन गरिएको छैन';
  @override
  String get content => 'कृपया कम्तिमा एउटा फाइल चयन गर्नुहोस्।';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ne extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'अनुमति छैन';
  @override
  String get content => 'पहुँच अस्वीकार भयो। सेटिङहरूमा Kaze का अनुमतिहरू जाँच्नुहोस्।';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ne extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'उपलब्ध छैन';
  @override
  String get content => 'यो सुविधा निम्नमा मात्र उपलब्ध छ:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ne extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR कोड';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ne extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'एकै पटक धेरै नाम फेर्नुहोस्';
  @override
  String get counter => 'क्रम सङ्ख्या';
  @override
  String get prefix => 'नामको सुरुमा थप्ने पाठ';
  @override
  String get padZero => 'सुरुमा शून्य थप्नुहोस्';
  @override
  String get sortBeforeCount => 'पहिले नामअनुसार मिलाउनुहोस्';
  @override
  String get random => 'अनियमित';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ne extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'यो नेटवर्कमा भएका जोसुकैले तपाईंलाई नसोधी फाइल पठाउन सक्छन्।';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ne extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze ले मनपर्ने सूचीमा रहेका उपकरणबाट आएका फाइल स्वतः स्वीकार गर्छ।',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ne extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'डाउनलोड लिङ्क खोल्न यो PIN चाहिन्छ।';
  @override
  String get receiveHint => 'यो उपकरणमा फाइल पठाउन प्रेषकलाई यो PIN चाहिन्छ।';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN मिलेन। फेरि प्रयास गर्नुहोस्।';
  @override
  String get setTitle => 'PIN सेट गर्नुहोस्';
  @override
  String get title => 'PIN लेख्नुहोस्';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ne extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'पठाउने मोडहरू';
  @override
  String get single => 'एउटा उपकरणमा पठाउनुहोस्। स्थानान्तरण सकिएपछि चयन हट्नेछ।';
  @override
  String get multiple => 'अरू उपकरणमा पनि पठाउन सकियोस् भनेर चयन कायम राख्नुहोस्।';
  @override
  String get link => 'लिङ्क सेयर गर्नुहोस् ताकि एउटै नेटवर्कमा भएका व्यक्तिले ब्राउजरबाट छानिएका फाइल डाउनलोड गर्न सकून्।';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ne extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'लिङ्क ठूलो बनाउनुहोस्';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ne extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'प्रणाली';
  @override
  String get dark => 'अँध्यारो';
  @override
  String get light => 'उज्यालो';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ne extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'प्रणाली';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'अनुकूलित';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ne extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'प्रणाली';
  @override
  String get search => 'भाषा खोज्नुहोस्';
  @override
  String get noResults => 'मिल्दो भाषा भेटिएन';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ne extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'मोबाइल';
  @override
  String get desktop => 'कम्प्युटर';
  @override
  String get web => 'ब्राउजर';
  @override
  String get headless => 'कमाण्ड लाइन';
  @override
  String get server => 'सर्भर';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ne extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'सबै';
  @override
  String get filtered => 'फिल्टर गरिएको';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ne extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'कुल प्रगति (${time})';
  @override
  String get finishedError => 'त्रुटिसहित सकियो';
  @override
  String get canceledSender => 'प्रेषकले रद्द गर्नुभयो';
  @override
  String get canceledReceiver => 'प्राप्तकर्ताले रद्द गर्नुभयो';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ne extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ne._(TranslationsNe root) : this._root = root, super.internal(root);

  final TranslationsNe _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'इन्क्रिप्सनले अब स्थानान्तरण सुस्त बनाउँदैन। तपाईंले पहिले बन्द गर्नुभएको भए यो डिभाइसमा फेरि सक्षम गरिएको छ।',
    'मनपर्नेहरूबाट अनुरोधहरू अब स्वतः स्वीकार गरिन्छन्। यो पूर्वनिर्धारित रूपमा सक्षम छ र सेटिङमा गएर बन्द गर्न सकिन्छ।',
    'Android मा, एप पृष्ठभूमिमा हुँदा वा स्क्रिन बन्द हुँदा पनि स्थानान्तरण जारी रहन्छ। iOS मा, एप अझै अग्रभूमिमा रहनुपर्छ।',
  ];
}
