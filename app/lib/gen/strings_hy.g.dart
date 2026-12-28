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
class TranslationsHy extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsHy({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.hy,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <hy>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsHy _root = this; // ignore: unused_field

  @override
  TranslationsHy $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHy(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$hy safety = _Translations$safety$hy._(_root);
  @override
  late final _Translations$failures$hy failures = _Translations$failures$hy._(_root);
  @override
  late final _Translations$general$hy general = _Translations$general$hy._(_root);
  @override
  late final _Translations$receiveTab$hy receiveTab = _Translations$receiveTab$hy._(_root);
  @override
  late final _Translations$favoriteDevices$hy favoriteDevices = _Translations$favoriteDevices$hy._(_root);
  @override
  late final _Translations$sendTab$hy sendTab = _Translations$sendTab$hy._(_root);
  @override
  late final _Translations$settingsTab$hy settingsTab = _Translations$settingsTab$hy._(_root);
  @override
  late final _Translations$troubleshootPage$hy troubleshootPage = _Translations$troubleshootPage$hy._(_root);
  @override
  late final _Translations$networkInterfacesPage$hy networkInterfacesPage = _Translations$networkInterfacesPage$hy._(_root);
  @override
  late final _Translations$receiveHistoryPage$hy receiveHistoryPage = _Translations$receiveHistoryPage$hy._(_root);
  @override
  late final _Translations$apkPickerPage$hy apkPickerPage = _Translations$apkPickerPage$hy._(_root);
  @override
  late final _Translations$deviceDetailsPage$hy deviceDetailsPage = _Translations$deviceDetailsPage$hy._(_root);
  @override
  late final _Translations$verifyPage$hy verifyPage = _Translations$verifyPage$hy._(_root);
  @override
  late final _Translations$receivePage$hy receivePage = _Translations$receivePage$hy._(_root);
  @override
  late final _Translations$receiveOptionsPage$hy receiveOptionsPage = _Translations$receiveOptionsPage$hy._(_root);
  @override
  late final _Translations$sendPage$hy sendPage = _Translations$sendPage$hy._(_root);
  @override
  late final _Translations$progressPage$hy progressPage = _Translations$progressPage$hy._(_root);
  @override
  late final _Translations$webSharePage$hy webSharePage = _Translations$webSharePage$hy._(_root);
  @override
  late final _Translations$webReceivePage$hy webReceivePage = _Translations$webReceivePage$hy._(_root);
  @override
  late final _Translations$aboutPage$hy aboutPage = _Translations$aboutPage$hy._(_root);
  @override
  late final _Translations$donationPage$hy donationPage = _Translations$donationPage$hy._(_root);
  @override
  late final _Translations$diagnostics$hy diagnostics = _Translations$diagnostics$hy._(_root);
  @override
  late final _Translations$changelogPage$hy changelogPage = _Translations$changelogPage$hy._(_root);
  @override
  late final _Translations$whatsNewPage$hy whatsNewPage = _Translations$whatsNewPage$hy._(_root);
  @override
  late final _Translations$aliasGenerator$hy aliasGenerator = _Translations$aliasGenerator$hy._(_root);
  @override
  late final _Translations$dialogs$hy dialogs = _Translations$dialogs$hy._(_root);
  @override
  late final _Translations$sanitization$hy sanitization = _Translations$sanitization$hy._(_root);
  @override
  late final _Translations$tray$hy tray = _Translations$tray$hy._(_root);
  @override
  late final _Translations$web$hy web = _Translations$web$hy._(_root);
  @override
  late final _Translations$assetPicker$hy assetPicker = _Translations$assetPicker$hy._(_root);
}

// Path: safety
class _Translations$safety$hy extends Translations$safety$en {
  _Translations$safety$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Չստուգված սարք';
  @override
  String get review => 'Ընդունելուց առաջ ստուգեք աղբյուրը';
  @override
  String get manual => 'Բացեք ֆայլերի կառավարիչով';
  @override
  String get manualHint => 'Kaze-ը պահել է ֆայլը, բայց չի գործարկի այն։ Բացելուց առաջ ստուգեք ֆայլի անունն ու աղբյուրը։';
}

// Path: failures
class _Translations$failures$hy extends Translations$failures$en {
  _Translations$failures$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Չհաջողվեց թարմացնել պատմությունը։ Նորից փորձեք։';
  @override
  String get deviceName => 'Չհաջողվեց ստանալ սարքի անունը։ Մուտքագրեք անուն կամ ստեղծեք պատահական անուն։';
  @override
  String get setting => 'Չհաջողվեց պահել այս կարգավորումը։ Նորից փորձեք։';
  @override
  String get pinLimit => 'Նորից ուղարկելուց առաջ խնդրեք ստացողին ստուգել PIN կոդը և վերագործարկել ֆայլերի ընդունումը։';
  @override
  String get clipboardRead => 'Չհաջողվեց կարդալ փոխանակման բուֆերը։ Կրկին պատճենեք և նորից փորձեք։';
  @override
  String get clipboardWrite => 'Չհաջողվեց թարմացնել փոխանակման բուֆերը';
  @override
  String get clipboardWriteHint => 'Տվյալները ստացվել են Kaze-ում։ Պատճենեք դրանք փոխանցման պատուհանից։';
  @override
  String get clipboardRevoked =>
      'Այս սարքի հետ փոխանակման բուֆերի համաժամացումն անջատված է։ Սովորական եղանակով ուղարկելու համար սկսեք նոր փոխանցում։';
  @override
  String get clipboardMissing => 'Պատճենված ֆայլն այլևս հասանելի չէ։ Կրկին պատճենեք այն։';
  @override
  String get unreachable => 'Չհաջողվեց միանալ ստացողի սարքին';
  @override
  String get unreachableHint => 'Երկու սարքերը միացրեք նույն ցանցին։ Մյուս սարքում բացեք Kaze-ը և միացրեք ֆայլերի ընդունումը։';
  @override
  String get address => 'Չհաջողվեց միանալ այս սարքին';
  @override
  String get addressHint => 'Ստուգեք հասցեն ու միացքը և համոզվեք, որ մյուս սարքը պատրաստ է ֆայլեր ընդունել։';
  @override
  String get localAddress => 'Սա ձեր սարքի հասցեն է';
  @override
  String get localAddressHint => 'Մուտքագրեք այն սարքի հասցեն, որին ուզում եք միանալ։';
  @override
  String get identity => 'Չհաջողվեց ստուգել սարքի ինքնությունը';
  @override
  String get identityHint => 'Մյուս օգտատիրոջ հետ համեմատեք սարքի տվյալները, ապա նորից ընտրեք սարքը։';
  @override
  String get timeout => 'Միացման սպասման ժամանակը սպառվեց';
  @override
  String get timeoutHint => 'Ստուգեք երկու սարքերի կապը և նորից փորձեք։';
  @override
  String get interrupted => 'Փոխանցումն ընդհատվեց';
  @override
  String get interruptedHint => 'Ստուգեք, թե որ ֆայլերն են ստացվել։ Կապը վերականգնվելուց հետո ուղարկողը կարող է նորից ուղարկել պակասող ֆայլերը։';
  @override
  String get busy => 'Նախորդ փոխանցումը դեռ ավարտվում է';
  @override
  String get busyHint => 'Մի փոքր սպասեք և նորից փորձեք։';
  @override
  String get expired => 'Հարցման ժամկետը լրացել է';
  @override
  String get expiredHint => 'Խնդրեք ուղարկողին կրկին ուղարկել ֆայլերը։';
  @override
  String get checksum => 'Ֆայլի ստուգումը ձախողվեց';
  @override
  String get checksumHint => 'Ստացված տվյալները չեն համընկնում սկզբնական ֆայլի հետ։ Կրկնեք փոխանցումը։';
  @override
  String get storage => 'Ազատ տարածքը բավարար չէ';
  @override
  String get storageHint => 'Ազատեք տարածք կամ ընտրեք այլ պանակ, ապա խնդրեք ուղարկողին նորից ուղարկել պակասող ֆայլերը։';
  @override
  String get save => 'Չհաջողվեց պահել ֆայլը';
  @override
  String get saveHint => 'Ստուգեք նպատակային պանակն ու գրելու թույլտվությունը, ապա խնդրեք ուղարկողին նորից փորձել։';
  @override
  String get unreadable => 'Չհաջողվեց կարդալ ֆայլը';
  @override
  String get unreadableHint => 'Համոզվեք, որ ֆայլն իր տեղում է, և նորից ընտրեք այն։';
  @override
  String get send => 'Չհաջողվեց ավարտել ուղարկումը';
  @override
  String get sendHint => 'Ստուգեք ընտրված ֆայլերն ու ստացողի սարքը և նորից փորձեք։';
  @override
  String get receive => 'Չհաջողվեց ավարտել ընդունումը';
  @override
  String get receiveHint => 'Ստուգեք նպատակային պանակն ու ցանցային կապը, ապա խնդրեք ուղարկողին նորից փորձել։';
  @override
  String get notSent => 'Չի ուղարկվել';
  @override
  String get notReceived => 'Չի ստացվել';
  @override
  String get unconfirmed => 'Չհաջողվեց հաստատել առաքումը';
  @override
  String get unconfirmedHint => 'Նորից ուղարկելուց առաջ ստուգեք՝ արդյոք ֆայլերը կան ստացողի սարքում։';
  @override
  String get startup => 'Չհաջողվեց գործարկել Kaze-ը';
  @override
  String get startupHint => 'Փակեք Kaze-ը և նորից բացեք։';
  @override
  String get receiver => 'Չհաջողվեց միացնել ընդունումը։ Ստուգեք ցանցի և միացքի կարգավորումներն ու նորից փորձեք։';
  @override
  String get folder => 'Չհաջողվեց բացել պանակը։ Ստուգեք՝ արդյոք այն իր տեղում է։';
  @override
  String get gallery => 'Չհաջողվեց բացել լուսանկարները։ Պահված ֆայլերը դիտեք պատկերասրահում։';
  @override
  String get destination => 'Այս պանակում հնարավոր չէ ֆայլեր պահել։ Ընտրեք այլ պանակ։';
  @override
  String get copy => 'Չհաջողվեց պատճենել փոխանակման բուֆերում։ Նորից փորձեք։';
  @override
  String get openLink => 'Չհաջողվեց բացել հղումը։ Ստուգեք հասցեն կամ պատճենեք այն դիտարկիչում։';
  @override
  String get logs => 'Չհաջողվեց բեռնել միացումների պատմությունը';
  @override
  String get refreshLogs => 'Չհաջողվեց թարմացնել։ Ցուցադրված են նախորդ գրառումները։';
  @override
  String get shareLink => 'Ստուգեք ցանցը, համոզվեք, որ ընդունումը միացված է, և նորից փորձեք։';
  @override
  String get share => 'Չհաջողվեց կիսվել ընտրված նյութերով։ Նորից ընտրեք ֆայլերը կամ սարքը։';
  @override
  String get favorite => 'Չհաջողվեց թարմացնել սիրվածների ցանկը։ Նորից փորձեք։';
  @override
  String get nickname => 'Չհաջողվեց պահել մականունը։ Նորից փորձեք։';
  @override
  String get summary => 'Փոխանցումը չի ավարտվել';
}

// Path: general
class _Translations$general$hy extends Translations$general$en {
  _Translations$general$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Ընդունել';
  @override
  String get accepted => 'Ընդունված է';
  @override
  String get add => 'Ավելացնել';
  @override
  String get advanced => 'Լրացուցիչ';
  @override
  String get cancel => 'Չեղարկել';
  @override
  String get close => 'Փակել';
  @override
  String get confirm => 'Հաստատել';
  @override
  String get continueStr => 'Շարունակել';
  @override
  String get copy => 'Պատճենել';
  @override
  String get copiedToClipboard => 'Պատճենվեց';
  @override
  String get decline => 'Մերժել';
  @override
  String get done => 'Պատրաստ';
  @override
  String get delete => 'Ջնջել';
  @override
  String get edit => 'Փոփոխել';
  @override
  String get error => 'Սխալ';
  @override
  String get example => 'Օրինակ';
  @override
  String get files => 'Ֆայլեր';
  @override
  String get finished => 'Ավարտված';
  @override
  String get hide => 'Թաքցնել';
  @override
  String get off => 'Անջատված';
  @override
  String get offline => 'Օֆլայն';
  @override
  String get on => 'Միացված';
  @override
  String get online => 'Առցանց';
  @override
  String get open => 'Բացել';
  @override
  String get queue => 'Հերթ';
  @override
  String get quickSave => 'Արագ պահպանում';
  @override
  String get quickSaveFromFavorites => 'Արագ պահպանում սիրված սարքերից';
  @override
  String get renamed => 'Վերանվանվեց';
  @override
  String get reset => 'Չեղարկել փոփոխությունները';
  @override
  String get restart => 'Վերագործարկել';
  @override
  String get settings => 'Կարգավորումներ';
  @override
  String get skipped => 'Բաց թողնված';
  @override
  String get start => 'Սկսել';
  @override
  String get stop => 'Կանգնեցնել';
  @override
  String get save => 'Պահել';
  @override
  String get unchanged => 'Անփոփոխ';
  @override
  String get unknown => 'Անհայտ';
  @override
  String get noItemInClipboard => 'Փոխանակման բուֆերը դատարկ է։';
}

// Path: receiveTab
class _Translations$receiveTab$hy extends Translations$receiveTab$en {
  _Translations$receiveTab$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ստանալ';
  @override
  late final _Translations$receiveTab$infoBox$hy infoBox = _Translations$receiveTab$infoBox$hy._(_root);
  @override
  late final _Translations$receiveTab$quickSave$hy quickSave = _Translations$receiveTab$quickSave$hy._(_root);
  @override
  String get link => 'Ստանալ հղումով';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$hy extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Սիրված սարքեր';
  @override
  String get other => 'Այլ սարքեր';
  @override
  String get missing => 'Չի գտնվել';
  @override
  String offlineGroup({required Object n}) => 'Անհասանելի սիրված սարքեր (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Չհաջողվեց միանալ ${n} սարքի';
  @override
  String get reconnect => 'Կրկին միանալ';
  @override
  String get refresh => 'Կրկին որոնել անհասանելի սիրված սարքերը';
  @override
  String get remembered => 'Նորից միանալիս այս սարքը կրկին կընտրվի։';
  @override
  String get connect => 'Միանալ';
  @override
  String get save => 'Նաև ավելացնել սիրվածներին';
  @override
  String get update => 'Թարմացնել հասցեն և ընտրել';
  @override
  String get removeFavorite => 'Հեռացնել սիրվածներից';
  @override
  String get ipRequired => 'Մուտքագրեք IP հասցեն։';
  @override
  String get sticky => 'Կրկին միանալիս Kaze-ն ստուգում է սարքի ինքնությունը։ Հասցեն փոխելիս սիրված սարքը չի փոխարինվում այլ սարքով։';
  @override
  String get fullAddress => 'Մուտքագրել ամբողջ IP հասցեն';
  @override
  String get shortAddress => 'Մուտքագրել միայն IP հասցեի վերջին մասը';
  @override
  String get editAddress => 'Խմբագրել հասցեն';
  @override
  String get saveAndSelect => 'Ավելացնել սիրվածներին և ընտրել';
  @override
  String get check => 'Ստուգել սարքը';
  @override
  String get checkHint => 'Սիրվածներին ավելացնելուց առաջ ստուգեք սարքի անունն ու հասցեն։';
  @override
  String get updateHint => 'Այս սարքն արդեն սիրվածների ցանկում է։ Հասցեն թարմացնելիս մականունը կպահպանվի։';
}

// Path: sendTab
class _Translations$sendTab$hy extends Translations$sendTab$en {
  _Translations$sendTab$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Ընտրված նյութերն ավելացնելու համար տեղը բավարար չէ։ Այս սարքում տարածք ազատեք և նորից փորձեք։';
  @override
  String get readFailed => 'Չհաջողվեց կարդալ ընտրված նյութերը։ Համոզվեք, որ դրանք հասանելի են, և նորից ընտրեք։';
  @override
  String get mediaFailed => 'Չհաջողվեց բացել պատկերասրահը։ Նորից փորձեք կամ ընտրեք ֆայլ։';
  @override
  late final _Translations$sendTab$mobile$hy mobile = _Translations$sendTab$mobile$hy._(_root);
  @override
  String get ready => 'Պատրաստ է ընդունելու';
  @override
  String get startingReceiver => 'Ընդունումը միացվում է';
  @override
  String get replaceContent => 'Փոխարինել ընտրվածը';
  @override
  String get dropToReplace => 'Բաց թողեք՝ ընթացիկ ընտրությունը փոխարինելու համար';
  @override
  String get noDevices => 'Մոտակայքում սարքեր չկան';
  @override
  String get chooseDevice => 'Ընտրել սարք';
  @override
  String get connectByIp => 'Միանալ IP հասցեով';
  @override
  String get preparingShare => 'Նյութերը պատրաստվում են ուղարկման';
  @override
  String get connecting => 'Միացում սարքին';
  @override
  String get scanning => 'Մոտակա սարքերի որոնում…';
  @override
  String get discoveryHint => 'Երկու սարքերում էլ բացեք Kaze-ը և միացրեք դրանք նույն ցանցին։';
  @override
  String sendTo({required Object device}) => 'Ուղարկել «${device}» սարքին';
  @override
  String get ipSuffix => 'Վերջին օկտետ';
  @override
  String get dropHere => 'Ֆայլերը կամ պանակները քաշեք այստեղ';
  @override
  String get selectFiles => 'Ընտրել ֆայլեր';
  @override
  String get receiveHere => 'Հաջորդ խումբն ընդունել այստեղ';
  @override
  String get currentBatch => 'Վերջին ստացվածը';
  @override
  String get nextBatch => 'Հաջորդ խմբի պահպանման պանակը';
  @override
  String get restoreFolder => 'Օգտագործել լռելյայն պանակը';
  @override
  String get invalidFolder => 'Հաջորդ փոխանցման համար ընտրեք առկա պանակներից մեկը։';
  @override
  String get shareFailed => 'Չհաջողվեց բացել համօգտագործված ֆայլերից մի քանիսը։ Նորից ընտրեք դրանք Kaze-ում։';
  @override
  String get pickerFailed => 'Չհաջողվեց բացել համակարգի ընտրության պատուհանը։ Փորձեք ֆայլերի կառավարիչից ֆայլերն ուղարկել Kaze-ին։';
  @override
  String get unreadableSelection => 'Չհաջողվեց կարդալ ընտրված ֆայլերից մի քանիսը։ Նորից ընտրեք դրանք։';
  @override
  String get cameraFailed => 'Չհաջողվեց լուսանկարել։ Նորից փորձեք կամ լուսանկար ընտրեք «Ալբոմներ» բաժնից։';
  @override
  String get transfers => 'Փոխանցումներ';
  @override
  String get chooseContent => 'Ի՞նչ ուղարկել։';
  @override
  String get transfer => 'Փոխանցում';
  @override
  String get attribution => 'Kaze-ը հիմնված է LocalSend-ի վրա։ Cedarflake-ն այն զարգացնում է ինքնուրույն։';
  @override
  String get title => 'Ուղարկել';
  @override
  late final _Translations$sendTab$selection$hy selection = _Translations$sendTab$selection$hy._(_root);
  @override
  late final _Translations$sendTab$picker$hy picker = _Translations$sendTab$picker$hy._(_root);
  @override
  String get shareIntentInfo => 'Կարող եք նաև օգտագործել ձեր հեռախոսի «Կիսվել» ֆունկցիան՝ ֆայլերն ավելի հեշտությամբ ընտրելու համար։';
  @override
  String get nearbyDevices => 'Մոտակա սարքեր';
  @override
  String get thisDevice => 'Այս սարքը';
  @override
  String get scan => 'Որոնել սարքեր';
  @override
  String get manualSending => 'Ուղարկել ձեռքով';
  @override
  String get sendMode => 'Ուղարկման ռեժիմ';
  @override
  late final _Translations$sendTab$sendModes$hy sendModes = _Translations$sendTab$sendModes$hy._(_root);
  @override
  String get sendModeHelp => 'Բացատրություն';
  @override
  String get help => 'Համոզվեք, որ երկու սարքերը միացված են նույն ցանցին։';
  @override
  String get placeItems => 'Ընտրեք իրերը կիսվելու համար։';
}

// Path: settingsTab
class _Translations$settingsTab$hy extends Translations$settingsTab$en {
  _Translations$settingsTab$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Կարգավորումներ';
  @override
  late final _Translations$settingsTab$general$hy general = _Translations$settingsTab$general$hy._(_root);
  @override
  late final _Translations$settingsTab$receive$hy receive = _Translations$settingsTab$receive$hy._(_root);
  @override
  late final _Translations$settingsTab$send$hy send = _Translations$settingsTab$send$hy._(_root);
  @override
  late final _Translations$settingsTab$network$hy network = _Translations$settingsTab$network$hy._(_root);
  @override
  late final _Translations$settingsTab$other$hy other = _Translations$settingsTab$other$hy._(_root);
  @override
  String get advancedSettings => 'Ընդլայնված կարգավորումներ';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$hy extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Խնդիրների լուծում';
  @override
  String get subTitle => 'Համեմատեք այս կարգավորումները երկու սարքերում։';
  @override
  String get solution => 'Լուծում.';
  @override
  String get fixButton => 'Թույլատրել մուտքային միացումները';
  @override
  late final _Translations$troubleshootPage$firewall$hy firewall = _Translations$troubleshootPage$firewall$hy._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$hy noDiscovery = _Translations$troubleshootPage$noDiscovery$hy._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$hy noConnection = _Translations$troubleshootPage$noConnection$hy._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$hy extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ցանցային ինտերֆեյսներ';
  @override
  String get info =>
      'Լռելյայն Kaze-ն օգտագործում է բոլոր հասանելի ցանցերը։ Ընտրեք, թե որ ցանցերը բացառել, ապա վերագործարկեք ընդունումը՝ փոփոխությունները կիրառելու համար։';
  @override
  String get preview => 'Նախադիտում';
  @override
  String get whitelist => 'Սպիտակ ցուցակ';
  @override
  String get blacklist => 'Սև ցուցակ';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$hy extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Մասամբ ավարտված';
  @override
  String get timedOut => 'Ժամանակը սպառվել է';
  @override
  String get declined => 'Մերժված';
  @override
  String get withdrawn => 'Հետ կանչված';
  @override
  String get canceled => 'Չեղարկված';
  @override
  String get failed => 'Ձախողված';
  @override
  String get clipboardFile => 'Ֆայլ փոխանակման բուֆերից';
  @override
  String get clipboardExpired => 'Բուֆերի ֆայլի պահպանման ժամկետը լրացել է';
  @override
  String get earlier => 'Ավելի վաղ գրառումներ';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    n,
    one: '${n} տարր',
    other: '${n} տարր',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    n,
    one: '${n} փոխանցում',
    other: '${n} փոխանցում',
  );
  @override
  String get title => 'Պատմություն';
  @override
  String get openFolder => 'Բացել պանակը';
  @override
  String get deleteHistory => 'Ջնջել պատմությունը';
  @override
  String get empty => 'Դեռ փոխանցումներ չկան';
  @override
  String get hint => 'Այստեղ կհայտնվեն ուղարկված և ստացված ֆայլերն ու հաղորդագրությունները։';
  @override
  String get disabledHint => 'Նոր փոխանցումները գրանցելու համար կարգավորումներում միացրեք «Պահել պատմությունում» տարբերակը։';
  @override
  late final _Translations$receiveHistoryPage$entryActions$hy entryActions = _Translations$receiveHistoryPage$entryActions$hy._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$hy extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ծրագրեր (APK)';
  @override
  String get excludeSystemApps => 'Բացառել համակարգի ծրագրերը';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Բացառել չբացվող ծրագրերը';
  @override
  String get filters => 'Զտել ծրագրերը';
  @override
  String get noResults => 'Համապատասխան ծրագրեր չկան';
  @override
  String get loadFailed => 'Չհաջողվեց բեռնել ծրագրերի ցանկը';
  @override
  String apps({required Object n}) => '${n} ծրագիր';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$hy extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Փոխանակման բուֆերի համաժամացում';
  @override
  String get clipboardSyncHint =>
      'Եթե համաժամացումը միացված է երկու սարքերում, փոխանակման բուֆերից ուղարկելը փոխարինում է մյուս սարքի բուֆերի պարունակությունը։ Kaze-ը ֆայլերը պահում է 24 ժամ։';
  @override
  String get clipboardNotSaved => 'Չհաջողվեց պահել կարգավորումը։ Համաժամացումն անջատված է։';
  @override
  String get clipboardRevokePending => 'Համաժամացումն առայժմ անջատված է։ Kaze-ը վերագործարկելուց առաջ նորից փորձեք պահել կարգավորումը։';
  @override
  String get clipboardUnavailable => 'Պահանջվում է ստուգված և գաղտնագրված կապ։';
  @override
  String get title => 'Սարքի մանրամասները';
  @override
  String get nickname => 'Մականուն';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Տեսանելի է միայն այս սարքում։ Սարքի անունն օգտագործելու համար դաշտը դատարկ թողեք։';
  @override
  String get favorite => 'Սիրված';
  @override
  String get verify => 'Ստուգել սարքի ինքնությունը';
  @override
  String get verifyHint => 'Ստուգեք՝ արդյոք երկու սարքերի պատկերակները կամ թվային մատնահետքերը համընկնում են։';
  @override
  late final _Translations$deviceDetailsPage$info$hy info = _Translations$deviceDetailsPage$info$hy._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$hy channels = _Translations$deviceDetailsPage$channels$hy._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$hy logs = _Translations$deviceDetailsPage$logs$hy._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$hy extends Translations$verifyPage$en {
  _Translations$verifyPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Հաստատել';
  @override
  String get icons => 'Պատկերակներ';
  @override
  String get text => 'Տեքստ';
  @override
  String get question => 'Նո՞ւյն տեսքն ունի մյուս սարքի վրա։';
}

// Path: receivePage
class _Translations$receivePage$hy extends Translations$receivePage$en {
  _Translations$receivePage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Չհաջողվեց հաստատել ստացումը։ Վերագործարկեք ֆայլերի ընդունումը և խնդրեք ուղարկողին նորից փորձել։';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    n,
    one: 'ցանկանում է ձեզ ${n} ֆայլ ուղարկել',
    other: 'ցանկանում է ձեզ ${n} ֆայլ ուղարկել',
  );
  @override
  String get subTitleMessage => 'ձեզ հաղորդագրություն է ուղարկել՝';
  @override
  String get subTitleLink => 'ուղարկել է ձեզ հղում՝';
  @override
  String get canceled => 'Ուղարկողը չեղարկել է հարցումը։';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$hy extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Չի ընդունվի';
  @override
  String selected({required Object selected, required Object total}) => 'Ընտրված է ${selected}՝ ${total}-ից';
  @override
  String get title => 'Ընդունման ընտրանքներ';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Ծրագրի պանակ';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Ավտոմատ անջատված է, քանի որ կան պանակներ։';
}

// Path: sendPage
class _Translations$sendPage$hy extends Translations$sendPage$en {
  _Translations$sendPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Ստուգիչ գումարի հաշվարկ (${curr} / ${n})';
  @override
  String get waiting => 'Սպասում ենք ստացողին';
  @override
  String get rejected => 'Ստացողը մերժել է հարցումը։';
  @override
  String get tooManyAttempts => 'PIN կոդի մուտքագրման փորձերը չափազանց շատ են';
  @override
  String get busy => 'Ստացողը զբաղված է մեկ այլ հարցումով։';
}

// Path: progressPage
class _Translations$progressPage$hy extends Translations$progressPage$en {
  _Translations$progressPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Ֆայլերը ստացվել են';
  @override
  String get sent => 'Ֆայլերն ուղարկվել են';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    n,
    one: '${n} ֆայլ',
    other: '${n} ֆայլ',
  );
  @override
  String get retry => 'Կրկին փորձել';
  @override
  String get titleSending => 'Ֆայլերի ուղարկում';
  @override
  String get titleReceiving => 'Ֆայլերի ստացում';
  @override
  String get savedToGallery => 'Պահվել է պատկերասրահում';
  @override
  late final _Translations$progressPage$total$hy total = _Translations$progressPage$total$hy._(_root);
  @override
  late final _Translations$progressPage$remainingTime$hy remainingTime = _Translations$progressPage$remainingTime$hy._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$hy extends Translations$webSharePage$en {
  _Translations$webSharePage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Կիսվել հղման միջոցով';
  @override
  String get loading => 'Ներբեռնման հղումը պատրաստվում է';
  @override
  String get stopping => 'Հղումով համօգտագործումը դադարեցվում է';
  @override
  String get error => 'Չհաջողվեց պատրաստել ներբեռնման հղումը';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    n,
    one: 'Բացեք այս հղումը դիտարկիչում',
    other: 'Այս հղումներից մեկը բացեք դիտարկիչում',
  );
  @override
  String get requests => 'Հարցումներ';
  @override
  String get noRequests => 'Դեռևս հարցումներ չկան։';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Ավտոմատ ընդունել հարցումները';
  @override
  String get requirePin => 'Պահանջել PIN կոդ';
  @override
  String pinHint({required Object pin}) => 'PIN կոդը՝ ${pin}';
  @override
  String get encryptionHint => 'Kaze-ն օգտագործում է ինքնաստորագրված վկայական։ Դիտարկիչը կարող է հաստատում խնդրել։';
  @override
  String pendingRequests({required Object n}) => 'Սպասող հարցումներ՝ ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$hy extends Translations$webReceivePage$en {
  _Translations$webReceivePage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ստանալ հղումով';
}

// Path: aboutPage
class _Translations$aboutPage$hy extends Translations$aboutPage$en {
  _Translations$aboutPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze-ի մասին';
  @override
  List<String> get description => [
    'Kaze-ը ֆայլեր, պանակներ և տեքստ է փոխանցում նույն տեղական ցանցում գտնվող սարքերի միջև։ Հաշիվ կամ ինտերնետ կապ պետք չէ։',
  ];
  @override
  String get author => 'Հեղինակ';
  @override
  String get contributors => 'Աջակցողներ';
  @override
  String get packagers => 'Փաթեթավորողներ';
  @override
  String get translators => 'Թարգմանիչներ';
  @override
  String get licenses => 'Բաց կոդով ծրագրերի արտոնագրեր';
  @override
  String get diagnostics => 'Ախտորոշում';
  @override
  String get project => 'Kaze-ը GitHub-ում';
  @override
  String get credits => 'LocalSend-ի հեղինակները';
}

// Path: donationPage
class _Translations$donationPage$hy extends Translations$donationPage$en {
  _Translations$donationPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Նվիրաբերել';
  @override
  String get info => 'LocalSend-ն անվճար է, բաց կոդով և առանց գովազդի։ Եթե հավանում եք ծրագիրը, կարող եք նվիրատվությամբ աջակցել դրա զարգացմանը։';
  @override
  String donate({required Object amount}) => 'Նվիրաբերել ${amount}';
  @override
  String get thanks => 'Շա՜տ շնորհակալ ենք';
  @override
  String get restore => 'Վերականգնել գնումը';
}

// Path: diagnostics
class _Translations$diagnostics$hy extends Translations$diagnostics$en {
  _Translations$diagnostics$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Վրիպազերծման ռեժիմ';
  @override
  String get portableMode => 'Դյուրակիր ռեժիմ';
  @override
  String get executable => 'Գործարկվող ֆայլի ուղին';
  @override
  String get workingDirectory => 'Աշխատանքային պանակ';
  @override
  String get settingsPath => 'Կարգավորումների ֆայլ';
  @override
  String get arguments => 'Գործարկման պարամետրեր';
  @override
  String get discovery => 'Սարքերի հայտնաբերում';
  @override
  String get httpLogs => 'HTTP մատյաններ';
  @override
  String get copyLogs => 'Պատճենել բոլոր մատյանները';
  @override
  String get clearLogs => 'Մաքրել մատյանները';
  @override
  String get clearSettings => 'Մաքրել կարգավորումները';
  @override
  String get clearWarning => 'Նախընտրանքները, ընտրյալները, պատմությունը և սարքի նույնացուցիչը կջնջվեն։ Այնուհետև վերագործարկեք Kaze-ն։';
  @override
  String get resetIdentity => 'Վերակայել սարքի նույնացուցիչը';
  @override
  String get resetWarning => 'Kaze-ն այս սարքի համար նոր նույնացուցիչ կստեղծի։ Մյուս սարքերը պետք է կրկին ստուգեն այն։';
  @override
  String get fingerprint => 'Վկայագրի մատնահետք (SHA-256)';
  @override
  String get certificate => 'Վկայագիր';
  @override
  String get publicKey => 'Հանրային բանալի';
}

// Path: changelogPage
class _Translations$changelogPage$hy extends Translations$changelogPage$en {
  _Translations$changelogPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Չհաջողվեց բեռնել փոփոխությունների պատմությունը։';
  @override
  String get translation => 'Թարգմանություն';
  @override
  String get mobile => 'Շարժական սարքեր';
  @override
  String get desktop => 'Համակարգիչներ';
  @override
  String get breaking => 'Անհամատեղելի փոփոխություն';
  @override
  String get other => 'Այլ փոփոխություններ';
  @override
  String get fixes => 'Սխալների շտկումներ';
  @override
  String get performance => 'Արտադրողականություն';
  @override
  String get security => 'Անվտանգություն';
  @override
  String get features => 'Նոր հնարավորություններ';
  @override
  String get title => 'Փոփոխությունների պատմություն';
  @override
  String get preview => 'Kaze-ի նախնական տարբերակ';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Ֆայլերի կառավարիչում ընտրեք պանակը, որտեղ կստանաք ֆայլերի հաջորդ խումբը։',
      'Կիսվեք ֆայլերով Android ծրագրից կամ ընտրեք դրանք Kaze-ում և ուղարկեք մի քանի սարքի։',
      'Kaze-ը պահպանում է ֆայլի փոփոխման սկզբնական ժամանակը, եթե դա թույլ են տալիս և՛ աղբյուրը, և՛ նպատակային տեղը։',
    ],
    '0.1.0-beta.1': [
      'Նախընտրած սարքերը երևում են նաև անցանց ռեժիմում։ Ֆայլերն ուղարկվում են միայն ընտրված սարքերից նրանց, որոնք առցանց են։',
      'IP հասցեով միանալիս ընտրեք աստղը՝ սարքը ստուգելու և նախընտրածների ցանկում ավելացնելու համար։',
      'Հեռախոսում կամ պլանշետում հպեք ստացողի անվան կողքի սլաքին՝ սարքը փոխելու համար։ Ընտրված ֆայլերը կմնան նշված։',
      'Եթե համօգտագործված ֆայլերից մի քանիսը չեն բացվում, Kaze-ն ձեզ տեղեկացնում է։ Մյուս ֆայլերը պատրաստ են ուղարկման։',
    ],
    '0.1.0-alpha.8': [
      'Հեռախոսում հպեք վերևի սարքի պատկերակին՝ ցանցի տվյալները տեսնելու կամ ընդունումը միացնելու և անջատելու համար։',
      'Յուրաքանչյուր սարքում բացեք մյուսի տվյալներն ու միացրեք «Փոխանակման բուֆերի համաժամացում» տարբերակը։ «Փոխանակման բուֆեր» բաժնից ուղարկեք տեքստ կամ աջակցվող ֆայլեր, ապա տեղադրեք մյուս սարքում։ Միայն պատճենելիս ոչինչ չի ուղարկվում։',
      'Windows-ում ընդունման ընտրացանկից ստուգեք կամ չեղարկեք հաջորդ խմբի համար պանակի ընտրությունը։ Լռելյայն պանակը չի փոխվի։',
      'Պատմության մեջ բացեք փոխանցումը՝ ստացված ֆայլերը տեսնելու համար, նույնիսկ եթե փոխանցումը չեղարկվել է կամ ֆայլերի միայն մի մասն է հասել։',
      'Եթե փոխանցումը ձախողվի, Kaze-ն այժմ կբացատրի, թե ինչ է պատահել և ինչ կարող եք անել։',
      'Ներբեռնեք Kaze CLI-ի առանձին տարբերակը Windows-ի, macOS-ի կամ Linux-ի համար և տերմինալից ուղարկեք ֆայլեր, պանակներ ու տեքստ։',
    ],
    '0.1.0-alpha.7': [
      'Մեկ վահանակով պլանշետներում ֆայլերն ու մեդիան ընտրեք սարքերի ցանկի վերևում։ Մոտակա սարքերը ցանցին միանալուն պես հայտնվում են կոճակների տակ։',
      'Երկու վահանակով տեսքում հպեք սարքի տողին՝ այն ընտրելու համար։ Աստղով կառավարեք սիրվածները, իսկ տեղեկությունների կոճակով դիտեք մանրամասները։',
      'Երկու վահանակով պլանշետում մինչև սարք ընտրելը հպեք «Ուղարկել» կոճակին։ Ընտրեք մեկ կամ մի քանի սարք կամ փակեք ստացողների վահանակը՝ սևագիրը պահպանելու համար։',
      'Պլանշետը պտտելիս ընտրված ֆայլերն ու ստացողները պահպանվում են, նույնիսկ երբ սիրվածների ցանկը բաց է։',
    ],
    '0.1.0-alpha.6': [
      'Համակարգչում սեղմեք «Ուղարկել»՝ մեկ կամ մի քանի սարք ընտրելու համար։ Եթե սարքերն արդեն ընտրված են, փոխանցումն անմիջապես կսկսվի։ Kaze-ը կհիշի ընտրությունը հաջորդ խմբի համար։',
      'Համակարգչում սեղմեք սարքի տողին՝ այն ընտրելու համար։ Աստղով և տեղեկությունների կոճակով կարող եք կառավարել սիրվածներն ու դիտել մանրամասները՝ առանց ընտրությունը փոխելու։',
      'Սարքի մանրամասները, պատմությունն ու կարգավորումներն այժմ ունեն նույն անցումները և հաշվի են առնում շարժումը նվազեցնելու համակարգային կարգավորումը։',
      'Հետևեք յուրաքանչյուր ֆայլի փոխանցման ընթացքին։ Արդյունքները փակելուց հետո չուղարկված ֆայլերը կմնան ընտրված։',
      'Ֆայլերը տեսնելու համար պատմության մեջ բացեք փոխանցումը։ Առանց խմբի համարի ստացման հին գրառումները ցուցադրվում են առանձին։',
      'Android-ում ստացված ֆայլերը կարող եք պահել համակարգի «Ներբեռնումներ» պանակում։ Պատկերասրահից ուղարկված լուսանկարների փոփոխման ժամանակը հնարավորության դեպքում պահպանվում է։',
      'Համօգտագործված հղումով ներբեռնեք ընտրված ֆայլերը կամ ամբողջ խումբը՝ մեկ ZIP արխիվով։',
      'Ընտրեք ձեր Android սարքին համապատասխան APK-ն՝ թարմացման ներբեռնման ծավալը փոքրացնելու համար։',
    ],
    '0.1.0-alpha.5': [
      'Համակարգչում և հեռախոսում փնտրեք շերտավոր սկյուռիկով նոր պատկերակը։',
      'Բաց կամ մուգ ռեժիմում փորձեք շագանակագույն նոր գունապնակը։ «Կարգավորումներ → Գույն» բաժնում համակարգային կամ ձեր ընտրած գույնի փոխարեն ընտրեք Kaze։',
      'Android-ում սկյուռիկը հայտնվել է նաև թեմատիկ պատկերակներում, արագ կարգավորումներում և փոխանցման ծանուցումներում։',
      'macOS-ում արդյունքները փակելիս կամ նոր փոխանցում սկսելիս նախորդ արդյունքն անհետանում է Dock-ի պատկերակից։',
    ],
    '0.1.0-alpha.4': [
      'Հեռախոսի հորիզոնական դիրքում ֆայլերն ու մոտակա սարքերը երևում են կողք կողքի։ Ցանկը ոլորելիս ուղարկելու կոճակը մնում է հասանելի։',
      'Պլանշետը պտտելիս կամ բաժանված էկրանի չափը փոխելիս ֆայլերի ու սարքերի ընտրությունը պահպանվում է։ Լայն պատուհաններում երևում է երկու վահանակ։',
      'Թերթեք Android-ից ուղարկված լուսանկարները, մինչ մանրապատկերները բեռնվում են հետին պլանում։',
      'Համօգտագործման վահանակը փակելիս այլևս մի ակնթարթ չի երևում մեկ այլ սարք կամ Kaze-ի դատարկ էկրանը։',
      'Մուտքային ֆայլերը դիտելիս երկար անունները մնում են մեկ տողում։',
    ],
    '0.1.0-alpha.3': [
      'Հետևեք ընթացքին փոխանցումների էկրանին։ Սեղմեք սարքի տողին՝ նպատակային պանակը բացելու համար։',
      'Նույն էկրանին դիտեք մուտքային ֆայլերը, հաղորդագրություններն ու հղումները։ Ավարտելուց հետո կվերադառնաք նախորդ ընտրությանը։',
      'Android-ի այլ ծրագրից կիսվելիս այդ ծրագիրը մնում է տեսանելի Kaze-ի վահանակի հետևում։',
      'Windows-ի ֆայլերի կառավարիչում Kaze-ը կգտնեք «Ուղարկել» ընտրացանկում։',
    ],
    '0.1.0-alpha.2': [
      'Համակարգչում պատուհանի չափը փոխելիս, առավելագույնի հասցնելիս կամ վերականգնելիս մոտակա սարքերն ու ընտրված ֆայլերը մնում են կողք կողքի։',
      'Կարգավորումներում միացրեք «Հիշել պատուհանի չափն ու դիրքը», որպեսզի Kaze-ը բացվի պատուհանի վերջին սովորական չափով։',
    ],
    '0.1.0-alpha.1': [
      'Ուղարկեք ֆայլեր համակարգչից կամ ընտրեք պանակ՝ ֆայլերի հաջորդ խումբն ընդունելու համար։',
      'Հեռախոսի ծրագրից կիսվեք նյութերով, ստուգեք ընտրությունը և ընտրեք մեկ կամ մի քանի սարք։',
      'Ֆայլերի փոփոխման սկզբնական ժամանակը պահպանվում է, եթե դա թույլ են տալիս և՛ աղբյուրը, և՛ նպատակային տեղը։',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$hy extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Ի՞նչ կա նոր ${version} տարբերակում';
  @override
  late final _Translations$whatsNewPage$changes$hy changes = _Translations$whatsNewPage$changes$hy._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$hy extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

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
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$hy extends Translations$dialogs$en {
  _Translations$dialogs$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$hy addFile = _Translations$dialogs$addFile$hy._(_root);
  @override
  late final _Translations$dialogs$openFile$hy openFile = _Translations$dialogs$openFile$hy._(_root);
  @override
  late final _Translations$dialogs$addressInput$hy addressInput = _Translations$dialogs$addressInput$hy._(_root);
  @override
  late final _Translations$dialogs$cancelSession$hy cancelSession = _Translations$dialogs$cancelSession$hy._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$hy cannotOpenFile = _Translations$dialogs$cannotOpenFile$hy._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$hy encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$hy._(_root);
  @override
  late final _Translations$dialogs$errorDialog$hy errorDialog = _Translations$dialogs$errorDialog$hy._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$hy favoriteDialog = _Translations$dialogs$favoriteDialog$hy._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$hy favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$hy._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$hy favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$hy._(_root);
  @override
  late final _Translations$dialogs$fileInfo$hy fileInfo = _Translations$dialogs$fileInfo$hy._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$hy fileNameInput = _Translations$dialogs$fileNameInput$hy._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$hy historyClearDialog = _Translations$dialogs$historyClearDialog$hy._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$hy localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$hy._(_root);
  @override
  late final _Translations$dialogs$messageInput$hy messageInput = _Translations$dialogs$messageInput$hy._(_root);
  @override
  late final _Translations$dialogs$noFiles$hy noFiles = _Translations$dialogs$noFiles$hy._(_root);
  @override
  late final _Translations$dialogs$noPermission$hy noPermission = _Translations$dialogs$noPermission$hy._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$hy notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$hy._(_root);
  @override
  late final _Translations$dialogs$qr$hy qr = _Translations$dialogs$qr$hy._(_root);
  @override
  late final _Translations$dialogs$quickActions$hy quickActions = _Translations$dialogs$quickActions$hy._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$hy quickSaveNotice = _Translations$dialogs$quickSaveNotice$hy._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$hy quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$hy._(_root);
  @override
  late final _Translations$dialogs$pin$hy pin = _Translations$dialogs$pin$hy._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$hy sendModeHelp = _Translations$dialogs$sendModeHelp$hy._(_root);
  @override
  late final _Translations$dialogs$zoom$hy zoom = _Translations$dialogs$zoom$hy._(_root);
}

// Path: sanitization
class _Translations$sanitization$hy extends Translations$sanitization$en {
  _Translations$sanitization$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Ֆայլի անունը չի կարող դատարկ լինել';
  @override
  String get invalid => 'Ֆայլի անունը պարունակում է անվավեր նիշեր';
}

// Path: tray
class _Translations$tray$hy extends Translations$tray$en {
  _Translations$tray$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Դուրս գալ Kaze-ից';
  @override
  String get closeWindows => 'Դուրս գալ';
}

// Path: web
class _Translations$web$hy extends Translations$web$en {
  _Translations$web$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Մուտքագրեք PIN կոդը';
  @override
  String get invalidPin => 'Անվավեր PIN կոդ';
  @override
  String get tooManyAttempts => 'Չափից շատ փորձեր';
  @override
  String get rejected => 'Մերժված';
  @override
  String get files => 'Ֆայլեր';
  @override
  String get fileName => 'Ֆայլի անունը';
  @override
  String get size => 'Չափը';
}

// Path: assetPicker
class _Translations$assetPicker$hy extends Translations$assetPicker$en {
  _Translations$assetPicker$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Հաստատել';
  @override
  String get cancel => 'Չեղարկել';
  @override
  String get edit => 'Փոփոխել';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Չհաջողվեց բեռնել';
  @override
  String get original => 'Ծագումը';
  @override
  String get preview => 'Նախադիտում';
  @override
  String get select => 'Ընտրել';
  @override
  String get emptyList => 'Դատարկ ցուցակ';
  @override
  String get unSupportedAssetType => 'Չաջակցվող ֆայլի տեսակ';
  @override
  String get unableToAccessAll => 'Չհաջողվեց մուտք ստանալ սարքի բոլոր ֆայլերին';
  @override
  String get viewingLimitedAssetsTip => 'Ծրագիրը կարող է միայն տեսնել այն ֆայլերն ու ալբոմները, որոնց մուտք ունի։';
  @override
  String get changeAccessibleLimitedAssets => 'Սեղմեք՝ հասանելի ֆայլերը թարմացնելու համար';
  @override
  String get accessAllTip =>
      'Ծրագիրը մուտք ունի սարքի միայն որոշ ֆայլերին: Անցեք համակարգի կարգավորումներ և թույլ տվեք ծրագրին մուտք գործել սարքի վրա գտնվող բոլոր մեդիա ֆայլերին:';
  @override
  String get goToSystemSettings => 'Գնալ համակարգի կարգավորումներ';
  @override
  String get accessLimitedAssets => 'Շարունակել սահմանափակ մուտքով';
  @override
  String get accessiblePathName => 'Հասանելի ֆայլեր';
  @override
  String get sTypeAudioLabel => 'Աուդիո';
  @override
  String get sTypeImageLabel => 'Նկար';
  @override
  String get sTypeVideoLabel => 'Վիդեո';
  @override
  String get sTypeOtherLabel => 'Այլ մեդիա';
  @override
  String get sActionPlayHint => 'նվագարկել';
  @override
  String get sActionPreviewHint => 'նախադիտում';
  @override
  String get sActionSelectHint => 'ընտրել';
  @override
  String get sActionSwitchPathLabel => 'փոխել ուղին';
  @override
  String get sActionUseCameraHint => 'օգտագործել տեսախցիկը';
  @override
  String get sNameDurationLabel => 'տևողություն';
  @override
  String get sUnitAssetCountLabel => 'քանակը';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$hy extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Միացք՝';
  @override
  String get alias => 'Սարքի անունը՝';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$hy extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Ամեն անգամ հարցնել';
  @override
  String get favorites => 'Միայն սիրվածները';
  @override
  String get on => 'Բոլոր սարքերը';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$hy extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Ընտրել բովանդակություն';
  @override
  String get contentHint => 'Ֆայլեր, պանակներ, լուսանկարներ կամ տեքստ';
  @override
  String get receiverOff => 'Ընդունումն անջատված է';
  @override
  String get stoppingReceiver => 'Ընդունումը դադարեցվում է';
  @override
  String get receiverInUse => 'Այս կարգավորումը կարող եք փոխել փոխանցման և համօգտագործման ավարտից հետո։';
  @override
  String get receiverChanged => 'Ընդունման վիճակը փոխվել է։ Ստուգեք այն և նորից փորձեք։';
  @override
  String get receiverStopFailed => 'Չհաջողվեց հաստատել, որ ընդունումը դադարեցվել է։';
  @override
  String selected({required Object n}) => 'Ընտրված է՝ ${n}';
  @override
  String get clear => 'Մաքրել';
  @override
  String get cleared => 'Ընտրությունը մաքրվեց';
  @override
  String get undo => 'Հետարկել';
  @override
  String get newDevice => 'Ավելացնել սարք';
  @override
  String get to => 'Ուղարկել';
  @override
  String several({required Object n}) => 'Ուղարկել ${n} սարքի';
  @override
  String get link => 'Հղում';
  @override
  String get browse => 'Դիտել ֆայլերը';
  @override
  String get browseHint => 'Համակարգի ֆայլերի ընտրության պատուհանում ընտրեք մի քանի ֆայլ';
  @override
  String get folder => 'Ընտրել պանակ';
  @override
  String get folderHint => 'Ներառել ենթապանակների ֆայլերը';
  @override
  String get emptyFolder => 'Այս պանակում ուղարկելու ֆայլեր չկան։';
  @override
  String get receive => 'Ընդունե՞լ ֆայլերը։';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$hy extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Պատրաստ է ուղարկման';
  @override
  String get empty => 'Դեռ ոչինչ ընտրված չէ';
  @override
  String pasteHint({required Object shortcut}) => 'Սեղմեք ${shortcut}՝ ֆայլեր, պատկերներ կամ տեքստ տեղադրելու համար';
  @override
  String get remove => 'Հեռացնել ընտրությունից';
  @override
  String get clear => 'Մաքրել ընտրությունը';
  @override
  String get title => 'Ընտրություն';
  @override
  String files({required Object files}) => 'Ընտրված ֆայլեր՝ ${files}';
  @override
  String size({required Object size}) => 'Չափսը՝ ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$hy extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Տեսախցիկ';
  @override
  String get albums => 'Ալբոմներ';
  @override
  String get images => 'Պատկերներ';
  @override
  String get audio => 'Աուդիո';
  @override
  String get videos => 'Տեսանյութեր';
  @override
  String get otherFiles => 'Այլ ֆայլեր';
  @override
  String get file => 'Ֆայլ';
  @override
  String get folder => 'Պանակ';
  @override
  String get media => 'Մեդիա';
  @override
  String get text => 'Տեքստ';
  @override
  String get app => 'Ծրագիր';
  @override
  String get clipboard => 'Փոխանակման բուֆեր';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$hy extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Մեկ ստացող';
  @override
  String get multiple => 'Մի քանի ստացող';
  @override
  String get link => 'Կիսվել հղման միջոցով';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$hy extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ընդհանուր';
  @override
  String get brightness => 'Տեսք';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$hy brightnessOptions = _Translations$settingsTab$general$brightnessOptions$hy._(
    _root,
  );
  @override
  String get color => 'Գույն';
  @override
  late final _Translations$settingsTab$general$colorOptions$hy colorOptions = _Translations$settingsTab$general$colorOptions$hy._(_root);
  @override
  String get language => 'Լեզու';
  @override
  late final _Translations$settingsTab$general$languageOptions$hy languageOptions = _Translations$settingsTab$general$languageOptions$hy._(_root);
  @override
  String get saveWindowPlacement => 'Պահել պատուհանի դիրքը դուրս գալուց հետո';
  @override
  String get saveWindowPlacementWindows => 'Հիշել պատուհանի չափն ու դիրքը';
  @override
  String get alwaysOnTop => 'Միշտ վերևում';
  @override
  String get alwaysOnTopUnavailable => 'Չի աջակցվում Wayland-ում';
  @override
  String get minimizeToTray => 'Փոքրացնել համակարգի տրեյում/տողում փակելու ժամանակ';
  @override
  String get launchAtStartup => 'Ավտոբացում';
  @override
  String get launchMinimized => 'Թաքնված ավտոբացում';
  @override
  String get showInContextMenu => 'Ցուցադրել Kaze-ը ֆայլերի կառավարչի ընտրացանկերում';
  @override
  String get contextMenuHint => 'Աջ սեղմեք ֆայլերի վրա և ընտրեք «Ուղարկել → Kaze»։ Պանակում ֆայլեր ընդունելու համար աջ սեղմեք դրա դատարկ հատվածում։';
  @override
  String get softwareRendering => 'Ծրագրային արտապատկերում';
  @override
  String get softwareRenderingDescription =>
      'Միացրեք, եթե ծրագիրը բացելիս պատուհանը դատարկ է մնում, սխալ է ցուցադրվում կամ փակվում է։ Փոփոխությունը կկիրառվի վերագործարկումից հետո։';
  @override
  String get animations => 'Անիմացիաներ';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$hy extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ստանալ';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Ավտոմատ ավարտ';
  @override
  String get destination => 'Պահել պանակում';
  @override
  String get downloads => 'Ներբեռնումներ';
  @override
  String get saveToGallery => 'Պահել մեդիան պատկերասրահում';
  @override
  String get saveToHistory => 'Պահել պատմությունում';
  @override
  String get verifyChecksums => 'Ստուգել ստուգիչ գումարները ֆայլեր ստանալիս';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$hy extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ուղարկում';
  @override
  String get shareViaLinkAutoAccept => 'Ինքնաշխատ ընդունել հարցումները «Կիսվել հղման միջոցով» ռեժիմում';
  @override
  String get createChecksums => 'Հաշվել ստուգիչ գումարները ֆայլեր ուղարկելիս';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$hy extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ցանց';
  @override
  String get needRestart => 'Փոփոխությունները կիրառելու համար վերագործարկեք ընդունումը';
  @override
  String get server => 'Ֆայլերի ընդունում';
  @override
  String get alias => 'Սարքի անունը';
  @override
  String get deviceType => 'Սարքի տեսակը';
  @override
  late final _Translations$settingsTab$network$deviceTypes$hy deviceTypes = _Translations$settingsTab$network$deviceTypes$hy._(_root);
  @override
  String get deviceModel => 'Սարքի մոդել';
  @override
  String get port => 'Միացք';
  @override
  String get network => 'Ցանց';
  @override
  late final _Translations$settingsTab$network$networkOptions$hy networkOptions = _Translations$settingsTab$network$networkOptions$hy._(_root);
  @override
  String get discoveryTimeout => 'Որոնման սպասման ժամանակը (մվ)';
  @override
  String get invalidTimeout => 'Մուտքագրեք միլիվայրկյանների քանակը դրական ամբողջ թվով։';
  @override
  String get useSystemName => 'Օգտագործել համակարգի անունը';
  @override
  String get generateRandomAlias => 'Ստեղծել սարքի անուն';
  @override
  String portWarning({required Object defaultPort}) =>
      'Ոչ ստանդարտ միացք օգտագործելիս մյուս սարքերը կարող են ձեզ չգտնել։ Լռելյայն միացքը՝ ${defaultPort}։';
  @override
  String get encryption => 'Գաղտնագրում';
  @override
  String get multicastGroup => 'Բազմահեռարձակման հասցե';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Բազմահեռարձակման ոչ ստանդարտ հասցե օգտագործելիս մյուս սարքերը կարող են ձեզ չգտնել։ Լռելյայն հասցեն՝ ${defaultMulticast}։';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$hy extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Այլ';
  @override
  String get support => 'Աջակցել LocalSend-ին';
  @override
  String get donate => 'Նվիրաբերել';
  @override
  String get privacyPolicy => 'Գաղտնիության քաղաքականություն';
  @override
  String get termsOfUse => 'Օգտագործման պայմաններ';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$hy extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Չհաջողվեց կատարել գործողությունը։ Ստուգեք ձեր թույլտվությունները կամ ձեռքով ստուգեք ցանցային էկրանի կարգավորումները։';
  @override
  String confirm({required Object port}) =>
      'Այս կանոնները ցանցային բոլոր պրոֆիլներում թույլ են տալիս մուտքային TCP և UDP միացումները ${port} միացքով։ Windows-ը կպահանջի ադմինիստրատորի թույլտվություն։';
  @override
  String get preview => 'Դիտել ցանցային էկրանի հրամանները';
  @override
  String get symptom => 'Ուղարկել ստացվում է, իսկ ընդունել՝ ոչ';
  @override
  String solution({required Object port}) => 'Ստուգեք՝ արդյոք ցանցային էկրանը թույլ է տալիս Kaze-ին ընդունել TCP և UDP միացումներ ${port} միացքով։';
  @override
  String get openFirewall => 'Բացել ցանցային էկրանի կարգավորումները';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$hy extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Չի հաջողվում գտնել սարքը';
  @override
  String get solution =>
      'Երկու սարքերը միացրեք նույն տեղական ցանցին։ Համեմատեք միացքը, բազմահեռարձակման հասցեն և գաղտնագրման կարգավորումները։ Սարքերի ցանկից կարող եք միանալ նաև IP հասցեով։';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$hy extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Սարքերից ոչ մեկը չի միանում';
  @override
  String get solution =>
      'Համոզվեք, որ ընդունումը միացված է երկու սարքերում։ Հյուրերի համար նախատեսված որոշ ցանցեր մեկուսացնում են սարքերը։ Փորձեք մի ցանց, որը թույլ է տալիս սարքերին կապվել միմյանց հետ։';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$hy extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Բացել ֆայլ';
  @override
  String get showInFolder => 'Ցուցադրել պանակում';
  @override
  String get info => 'Տեղեկություններ';
  @override
  String get deleteFromHistory => 'Ջնջել պատմությունից';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$hy extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Անուն';
  @override
  String get version => 'Տարբերակ';
  @override
  String protocol({required Object version}) => 'v${version} պրոտոկոլ';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$hy extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Միացման տվյալներ';
  @override
  String get copy => 'Պատճենել հասցեն և միացքը';
  @override
  String get encrypted => 'Գաղտնագրված կապ';
  @override
  String get unencrypted => 'Չգաղտնագրված կապ';
  @override
  String get mixed => 'Որոշ հասցեների հետ կապը գաղտնագրված չէ';
  @override
  String get unavailable => 'Հասանելի տեղական հասցե չկա';
  @override
  String get you => 'Դուք';
  @override
  String get outgoing => 'Այս սարքից';
  @override
  String get incoming => 'Մյուս սարքից';
  @override
  String get unreachable => 'Չհաջողվեց միանալ որևէ հասցեով';
  @override
  String get works => 'Աշխատում է';
  @override
  String get notTested => 'Չի ստուգվել';
  @override
  String get failed => 'Ձախողվել է';
  @override
  String get notSeen => 'Չի նկատվել';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$hy extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Միացումների պատմություն';
  @override
  String get empty => 'Դեռ միացումներ չեն գրանցվել։';
  @override
  String get refresh => 'Թարմացնել պատմությունը';
  @override
  String get copy => 'Պատճենել միացումների պատմությունը';
  @override
  String outbound({required Object protocol, required Object host}) => 'Կապ է հաստատվել ${protocol}-ով (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Չհաջողվեց կապ հաստատել ${protocol}-ով (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Կապ է հաստատել մեզ հետ ${protocol}-ով (${host})';
  @override
  String multicastInbound({required Object host}) => 'Ստացվել է հայտարարություն (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$hy extends Translations$progressPage$total$en {
  _Translations$progressPage$total$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$hy title = _Translations$progressPage$total$title$hy._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Ֆայլեր՝ ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Չափսը՝ ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Արագություն՝ ${speed}/վրկ';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$hy extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    m,
    other: '${m} ր',
    one: '${m} ր',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('hy'))(
    h,
    other: '${h} ժ',
    one: '${h} ժ',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$hy extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$hy v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$hy._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$hy extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ավելացնել ընտրությանը';
  @override
  String get content => 'Ի՞նչ եք ուզում ավելացնել։';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$hy extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Բացել ֆայլ';
  @override
  String get content => 'Ցանկանո՞ւմ եք բացել ստացված ֆայլը։';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$hy extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Միանալ սարքին';
  @override
  String get hashtag => 'Հեշթեգ';
  @override
  String get ip => 'IP հասցե';
  @override
  String get recentlyUsed => 'Վերջերս օգտագործված՝ ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$hy extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Դադարեցնե՞լ փոխանցումը։';
  @override
  String get content => 'Ամբողջությամբ չփոխանցված ֆայլերը պետք կլինի նորից ուղարկել։';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$hy extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Չստացվեց բացել ֆայլը';
  @override
  String content({required Object file}) => 'Ստուգեք՝ արդյոք «${file}» ֆայլը տեղափոխվել, վերանվանվել կամ ջնջվել է։';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$hy extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Գաղտնագրումն անջատված է';
  @override
  String get content => 'Երբ գաղտնագրումն անջատված է, տվյալները փոխանցվում են չգաղտնագրված HTTP կապով։';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$hy extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$hy extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Սիրվածներ';
  @override
  String get noFavorites => 'Դեռևս սիրված սարքեր չկան։';
  @override
  String get addFavorite => 'Ավելացնել';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$hy extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Հեռացնել սիրվածներից';
  @override
  String content({required Object name}) => 'Հեռացնե՞լ «${name}»-ը սիրվածներից։';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$hy extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Այս սարքն արդեն սիրվածների ցանկում է։ Պահեք փոփոխությունները՝ դրա տվյալները թարմացնելու համար։';
  @override
  String get titleAdd => 'Ավելացնել սիրվածներին';
  @override
  String get titleEdit => 'Խմբագրել սիրված սարքը';
  @override
  String get name => 'Սարքի անունը';
  @override
  String get auto => '(ավտոմատ)';
  @override
  String get ip => 'IP հասցե';
  @override
  String get port => 'Միացք';
  @override
  String get invalidPort => 'Մուտքագրեք 1-ից 65535 միջակայքի ամբողջ թիվ։';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$hy extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ֆայլի մասին';
  @override
  String get fileName => 'Ֆայլի անունը՝';
  @override
  String get path => 'Ուղի՝';
  @override
  String get size => 'Չափսը՝';
  @override
  String get sender => 'Ուղարկող՝';
  @override
  String get time => 'Ժամանակը՝';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$hy extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Վերանվանել ֆայլը';
  @override
  String original({required Object original}) => 'Օրիգինալը՝ ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$hy extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Մաքրել պատմությունը';
  @override
  String get content => 'Հաստա՞տ ուզում եք ջնջել ամբողջ պատմությունը';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$hy extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Չհաջողվեց բացել կարգավորումները։ Ձեռքով ստուգեք Kaze-ի թույլտվությունները։';
  @override
  String get title => 'Թույլատրել մուտքը տեղական ցանց';
  @override
  String get description =>
      'Մոտակա սարքերը գտնելու և ֆայլեր փոխանցելու համար համակարգի կարգավորումներում Kaze-ին թույլատրեք մուտք գործել տեղական ցանց։';
  @override
  String get gotoSettings => 'Բացել կարգավորումները';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$hy extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Գրեք հաղորդագրությունը';
  @override
  String get multiline => 'Բազմագիծ';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$hy extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ընտրված ֆայլեր չկան';
  @override
  String get content => 'Խնդրում ենք ընտրել առնվազն մեկ ֆայլ։';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$hy extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Թույլտվություն չկա';
  @override
  String get content => 'Մուտքը մերժվել է։ Կարգավորումներում ստուգեք Kaze-ի թույլտվությունները։';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$hy extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Հասանելի չէ';
  @override
  String get content => 'Այս գործառույթը հասանելի է միայն հետևյալ սարքերում՝';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$hy extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR կոդ';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$hy extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Խմբային վերանվանում';
  @override
  String get counter => 'Համարակալում';
  @override
  String get prefix => 'Անվան նախածանց';
  @override
  String get padZero => 'Սկզբում ավելացնել զրոներ';
  @override
  String get sortBeforeCount => 'Նախ դասավորել ըստ անվան';
  @override
  String get random => 'Պատահական';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$hy extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Այս ցանցում ցանկացած ոք կկարողանա ձեզ ֆայլեր ուղարկել առանց ձեր հաստատման։';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$hy extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze-ն ինքնաշխատ կընդունի սիրված սարքերից ուղարկված ֆայլերը։',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$hy extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Ներբեռնման հղումը բացող յուրաքանչյուր ոք պետք է մուտքագրի այս PIN կոդը։';
  @override
  String get receiveHint => 'Այս սարքին ֆայլեր ուղարկելու համար ուղարկողներին պետք կլինի այս PIN կոդը։';
  @override
  String get field => 'PIN կոդ';
  @override
  String get retry => 'PIN կոդը սխալ է։ Նորից փորձեք։';
  @override
  String get setTitle => 'Սահմանել PIN կոդ';
  @override
  String get title => 'Մուտքագրեք PIN կոդը';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$hy extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ուղարկման ռեժիմներ';
  @override
  String get single => 'Ուղարկել մեկ սարքի և փոխանցումն ավարտելուց հետո մաքրել ընտրությունը։';
  @override
  String get multiple => 'Պահել ընտրությունը՝ այլ սարքերի ևս ուղարկելու համար։';
  @override
  String get link => 'Կիսվեք հղումով, որպեսզի նույն ցանցի օգտատերերը կարողանան ընտրված ֆայլերը ներբեռնել դիտարկիչով։';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$hy extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Մեծացնել հղումը';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$hy extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Համակարգ';
  @override
  String get dark => 'Մութ';
  @override
  String get light => 'Լուսավոր';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$hy extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Համակարգ';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Հատուկ';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$hy extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Համակարգ';
  @override
  String get search => 'Որոնել լեզու';
  @override
  String get noResults => 'Համապատասխան լեզուներ չկան';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$hy extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Շարժական սարք';
  @override
  String get desktop => 'Համակարգիչ';
  @override
  String get web => 'Դիտարկիչ';
  @override
  String get headless => 'Հրամանի տող';
  @override
  String get server => 'Սերվեր';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$hy extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Բոլորը';
  @override
  String get filtered => 'Ֆիլտրված';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$hy extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Փոխանցման ընդհանուր ընթացքը (${time})';
  @override
  String get finishedError => 'Ավարտվեց սխալով';
  @override
  String get canceledSender => 'Ուղարկողը չեղարկեց';
  @override
  String get canceledReceiver => 'Ստացողը չեղարկեց';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$hy extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$hy._(TranslationsHy root) : this._root = root, super.internal(root);

  final TranslationsHy _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Գաղտնագրումն այլևս չի դանդաղեցնում փոխանցումները: Այն վերագործարկվել է այս սարքի վրա, եթե դուք այն նախկինում անջատել եք:',
    'Սիրվածներից ստացված հարցումները այժմ ընդունվում են ավտոմատ: Սա միացված է լռելյայնորեն և կարող է անջատվել կարգավորումներում:',
    'Android-ում տվյալների փոխանցումը շարունակվում է, երբ ծրագիրը ֆոնային ռեժիմում է կամ էկրանը անջատված է։ iOS-ում հավելվածը պետք է մնա առաջին պլանում։',
  ];
}
