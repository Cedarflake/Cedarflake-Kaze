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
class TranslationsTa extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTa({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ta,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ta>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsTa _root = this; // ignore: unused_field

  @override
  TranslationsTa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ta safety = _Translations$safety$ta._(_root);
  @override
  late final _Translations$failures$ta failures = _Translations$failures$ta._(_root);
  @override
  late final _Translations$general$ta general = _Translations$general$ta._(_root);
  @override
  late final _Translations$receiveTab$ta receiveTab = _Translations$receiveTab$ta._(_root);
  @override
  late final _Translations$favoriteDevices$ta favoriteDevices = _Translations$favoriteDevices$ta._(_root);
  @override
  late final _Translations$sendTab$ta sendTab = _Translations$sendTab$ta._(_root);
  @override
  late final _Translations$settingsTab$ta settingsTab = _Translations$settingsTab$ta._(_root);
  @override
  late final _Translations$troubleshootPage$ta troubleshootPage = _Translations$troubleshootPage$ta._(_root);
  @override
  late final _Translations$networkInterfacesPage$ta networkInterfacesPage = _Translations$networkInterfacesPage$ta._(_root);
  @override
  late final _Translations$receiveHistoryPage$ta receiveHistoryPage = _Translations$receiveHistoryPage$ta._(_root);
  @override
  late final _Translations$apkPickerPage$ta apkPickerPage = _Translations$apkPickerPage$ta._(_root);
  @override
  late final _Translations$deviceDetailsPage$ta deviceDetailsPage = _Translations$deviceDetailsPage$ta._(_root);
  @override
  late final _Translations$verifyPage$ta verifyPage = _Translations$verifyPage$ta._(_root);
  @override
  late final _Translations$receivePage$ta receivePage = _Translations$receivePage$ta._(_root);
  @override
  late final _Translations$receiveOptionsPage$ta receiveOptionsPage = _Translations$receiveOptionsPage$ta._(_root);
  @override
  late final _Translations$sendPage$ta sendPage = _Translations$sendPage$ta._(_root);
  @override
  late final _Translations$progressPage$ta progressPage = _Translations$progressPage$ta._(_root);
  @override
  late final _Translations$webSharePage$ta webSharePage = _Translations$webSharePage$ta._(_root);
  @override
  late final _Translations$webReceivePage$ta webReceivePage = _Translations$webReceivePage$ta._(_root);
  @override
  late final _Translations$aboutPage$ta aboutPage = _Translations$aboutPage$ta._(_root);
  @override
  late final _Translations$donationPage$ta donationPage = _Translations$donationPage$ta._(_root);
  @override
  late final _Translations$diagnostics$ta diagnostics = _Translations$diagnostics$ta._(_root);
  @override
  late final _Translations$changelogPage$ta changelogPage = _Translations$changelogPage$ta._(_root);
  @override
  late final _Translations$whatsNewPage$ta whatsNewPage = _Translations$whatsNewPage$ta._(_root);
  @override
  late final _Translations$aliasGenerator$ta aliasGenerator = _Translations$aliasGenerator$ta._(_root);
  @override
  late final _Translations$dialogs$ta dialogs = _Translations$dialogs$ta._(_root);
  @override
  late final _Translations$sanitization$ta sanitization = _Translations$sanitization$ta._(_root);
  @override
  late final _Translations$tray$ta tray = _Translations$tray$ta._(_root);
  @override
  late final _Translations$web$ta web = _Translations$web$ta._(_root);
  @override
  late final _Translations$assetPicker$ta assetPicker = _Translations$assetPicker$ta._(_root);
}

// Path: safety
class _Translations$safety$ta extends Translations$safety$en {
  _Translations$safety$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'அடையாளம் சரிபார்க்கப்படாத சாதனம்';
  @override
  String get review => 'ஏற்கும் முன் எங்கிருந்து வந்தது எனச் சரிபார்க்கவும்';
  @override
  String get manual => 'கோப்பு மேலாளரிலிருந்து திறக்கவும்';
  @override
  String get manualHint =>
      'Kaze இந்தக் கோப்பைச் சேமித்துள்ளது, ஆனால் அதைத் திறக்காது. திறக்கும் முன் கோப்பின் பெயரையும் அது எங்கிருந்து வந்தது என்பதையும் சரிபார்க்கவும்.';
}

// Path: failures
class _Translations$failures$ta extends Translations$failures$en {
  _Translations$failures$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'வரலாற்றைப் புதுப்பிக்க முடியவில்லை. மீண்டும் முயலவும்.';
  @override
  String get deviceName => 'சாதனத்தின் பெயரைப் பெற முடியவில்லை. பெயரை உள்ளிடவும் அல்லது புதிதாக உருவாக்கவும்.';
  @override
  String get setting => 'இந்த அமைப்பைச் சேமிக்க முடியவில்லை. மீண்டும் முயலவும்.';
  @override
  String get pinLimit => 'மீண்டும் அனுப்பும் முன் PIN எண்ணைச் சரிபார்த்துக் கோப்புப் பெறும் சேவையை மீண்டும் தொடங்குமாறு பெறுநரிடம் கூறவும்.';
  @override
  String get clipboardRead => 'கிளிப்போர்டைப் படிக்க முடியவில்லை. உருப்படியை மீண்டும் நகலெடுத்து முயலவும்.';
  @override
  String get clipboardWrite => 'கிளிப்போர்டைப் புதுப்பிக்க முடியவில்லை';
  @override
  String get clipboardWriteHint => 'Kaze-இல் உள்ளடக்கம் கிடைத்துள்ளது. பரிமாற்ற விவரங்களிலிருந்து நகலெடுக்கவும்.';
  @override
  String get clipboardRevoked =>
      'இந்தச் சாதனத்துடன் கிளிப்போர்டு ஒத்திசைவு முடக்கப்பட்டுள்ளது. வழக்கமான முறையில் அனுப்பப் புதிய பரிமாற்றத்தைத் தொடங்கவும்.';
  @override
  String get clipboardMissing => 'நகலெடுத்த கோப்பு ஒன்று இப்போது கிடைக்கவில்லை. அதை மீண்டும் நகலெடுக்கவும்.';
  @override
  String get unreachable => 'பெறுநரின் சாதனத்துடன் இணைய முடியவில்லை';
  @override
  String get unreachableHint => 'இரு சாதனங்களையும் ஒரே நெட்வொர்க்கில் இணைக்கவும். மற்ற சாதனத்தில் Kaze-ஐத் திறந்து கோப்புப் பெறும் வசதியை இயக்கவும்.';
  @override
  String get address => 'இந்தச் சாதனத்துடன் இணைய முடியவில்லை';
  @override
  String get addressHint => 'முகவரியையும் போர்ட்டையும் சரிபார்க்கவும். மற்ற சாதனம் கோப்புகளைப் பெறத் தயாராக உள்ளதா எனப் பார்க்கவும்.';
  @override
  String get localAddress => 'இது இந்தச் சாதனத்தின் முகவரி';
  @override
  String get localAddressHint => 'எந்தச் சாதனத்துடன் இணைய விரும்புகிறீர்களோ அதன் முகவரியை உள்ளிடவும்.';
  @override
  String get identity => 'சாதனத்தின் அடையாளத்தைச் சரிபார்க்க முடியவில்லை';
  @override
  String get identityHint => 'மற்றவருடன் சாதன விவரங்களை ஒப்பிட்டு மீண்டும் சாதனத்தைத் தேர்ந்தெடுக்கவும்.';
  @override
  String get timeout => 'இணைப்புக்கான நேரம் முடிந்தது';
  @override
  String get timeoutHint => 'இரு சாதனங்களிலும் இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';
  @override
  String get interrupted => 'பரிமாற்றம் இடையில் நின்றது';
  @override
  String get interruptedHint => 'எந்தக் கோப்புகள் வந்துள்ளன எனப் பார்க்கவும். மீண்டும் இணைந்ததும் அனுப்புநர் மீதிக் கோப்புகளை அனுப்பலாம்.';
  @override
  String get busy => 'முந்தைய பரிமாற்றம் இன்னும் முடியவில்லை';
  @override
  String get busyHint => 'சிறிது நேரம் கழித்து மீண்டும் முயலவும்.';
  @override
  String get expired => 'கோரிக்கை காலாவதியானது';
  @override
  String get expiredHint => 'கோப்புகளை மீண்டும் அனுப்புமாறு அனுப்புநரிடம் கூறவும்.';
  @override
  String get checksum => 'கோப்புச் சரிபார்ப்பு தோல்வியடைந்தது';
  @override
  String get checksumHint => 'பெறப்பட்ட தரவு அசல் கோப்புடன் பொருந்தவில்லை. பரிமாற்றத்தை மீண்டும் முயலவும்.';
  @override
  String get storage => 'போதிய சேமிப்பிடம் இல்லை';
  @override
  String get storageHint =>
      'இடத்தைக் காலி செய்யவும் அல்லது வேறு கோப்புறையைத் தேர்ந்தெடுக்கவும். பிறகு மீதிக் கோப்புகளை மீண்டும் அனுப்புமாறு அனுப்புநரிடம் கூறவும்.';
  @override
  String get save => 'கோப்பைச் சேமிக்க முடியவில்லை';
  @override
  String get saveHint => 'சேமிக்கும் கோப்புறையையும் அதில் எழுதும் அனுமதியையும் சரிபார்த்து மீண்டும் முயலுமாறு அனுப்புநரிடம் கூறவும்.';
  @override
  String get unreadable => 'கோப்பைப் படிக்க முடியவில்லை';
  @override
  String get unreadableHint => 'கோப்பு இன்னும் அதே இடத்தில் உள்ளதா எனப் பார்த்து மீண்டும் தேர்ந்தெடுக்கவும்.';
  @override
  String get send => 'அனுப்பி முடிக்க முடியவில்லை';
  @override
  String get sendHint => 'தேர்ந்தெடுத்த கோப்புகளையும் பெறுநரின் சாதனத்தையும் சரிபார்த்து மீண்டும் முயலவும்.';
  @override
  String get receive => 'முழுமையாகப் பெற முடியவில்லை';
  @override
  String get receiveHint => 'சேமிக்கும் கோப்புறையையும் நெட்வொர்க்கையும் சரிபார்த்து மீண்டும் முயலுமாறு அனுப்புநரிடம் கூறவும்.';
  @override
  String get notSent => 'அனுப்பப்படவில்லை';
  @override
  String get notReceived => 'பெறப்படவில்லை';
  @override
  String get unconfirmed => 'வந்து சேர்ந்ததை உறுதிப்படுத்த முடியவில்லை';
  @override
  String get unconfirmedHint => 'மீண்டும் அனுப்பும் முன் பெறுநரின் சாதனத்தில் கோப்புகள் வந்துள்ளனவா எனப் பார்க்கவும்.';
  @override
  String get startup => 'Kaze-ஐத் தொடங்க முடியவில்லை';
  @override
  String get startupHint => 'Kaze-ஐ மூடி மீண்டும் திறக்கவும்.';
  @override
  String get receiver => 'கோப்புப் பெறும் சேவையைத் தொடங்க முடியவில்லை. நெட்வொர்க் மற்றும் போர்ட் அமைப்புகளைச் சரிபார்த்து மீண்டும் முயலவும்.';
  @override
  String get folder => 'கோப்புறையைத் திறக்க முடியவில்லை. அது இன்னும் அதே இடத்தில் உள்ளதா எனப் பார்க்கவும்.';
  @override
  String get gallery => 'புகைப்படங்களைத் திறக்க முடியவில்லை. சேமித்தவற்றைக் காண கேலரி செயலியைத் திறக்கவும்.';
  @override
  String get destination => 'இந்தக் கோப்புறையில் சேமிக்க முடியாது. வேறொன்றைத் தேர்ந்தெடுக்கவும்.';
  @override
  String get copy => 'கிளிப்போர்டுக்கு நகலெடுக்க முடியவில்லை. மீண்டும் முயலவும்.';
  @override
  String get openLink => 'இணைப்பைத் திறக்க முடியவில்லை. முகவரியைச் சரிபார்க்கவும் அல்லது நகலெடுத்து உலாவியில் திறக்கவும்.';
  @override
  String get logs => 'இணைப்பு வரலாற்றை ஏற்ற முடியவில்லை';
  @override
  String get refreshLogs => 'புதுப்பிக்க முடியவில்லை. முந்தைய பதிவுகள் காட்டப்படுகின்றன.';
  @override
  String get shareLink => 'நெட்வொர்க்கைச் சரிபார்த்து கோப்புப் பெறும் வசதி இயக்கப்பட்டுள்ளதா எனப் பார்த்து மீண்டும் முயலவும்.';
  @override
  String get share => 'இந்த உருப்படிகளைப் பகிர முடியவில்லை. கோப்புகளை அல்லது சாதனத்தை மீண்டும் தேர்ந்தெடுக்கவும்.';
  @override
  String get favorite => 'பிடித்தவை பட்டியலைப் புதுப்பிக்க முடியவில்லை. மீண்டும் முயலவும்.';
  @override
  String get nickname => 'புனைப்பெயரைச் சேமிக்க முடியவில்லை. மீண்டும் முயலவும்.';
  @override
  String get summary => 'பரிமாற்றம் முடியவில்லை';
}

// Path: general
class _Translations$general$ta extends Translations$general$en {
  _Translations$general$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'ஏற்றுக்கொள்';
  @override
  String get accepted => 'ஏற்றுக்கொள்ளப்பட்டது';
  @override
  String get add => 'சேர்';
  @override
  String get advanced => 'மேம்பட்ட';
  @override
  String get cancel => 'ரத்து செய்';
  @override
  String get close => 'மூடு';
  @override
  String get confirm => 'உறுதிசெய்';
  @override
  String get continueStr => 'தொடர்';
  @override
  String get copy => 'நகலெடு';
  @override
  String get copiedToClipboard => 'கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';
  @override
  String get decline => 'நிராகரி';
  @override
  String get done => 'முடிந்தது';
  @override
  String get delete => 'நீக்கு';
  @override
  String get edit => 'திருத்து';
  @override
  String get error => 'பிழை';
  @override
  String get example => 'உதாரணம்';
  @override
  String get files => 'கோப்புகள்';
  @override
  String get finished => 'முடிந்தது';
  @override
  String get hide => 'மறை';
  @override
  String get off => 'முடக்கம்';
  @override
  String get offline => 'ஆஃப்லைன்';
  @override
  String get on => 'இயக்கம்';
  @override
  String get online => 'ஆன்லைன்';
  @override
  String get open => 'திற';
  @override
  String get queue => 'வரிசை';
  @override
  String get quickSave => 'தானாகச் சேமி';
  @override
  String get quickSaveFromFavorites => 'பிடித்த சாதனங்களின் கோப்புகளைத் தானாகச் சேமி';
  @override
  String get renamed => 'மறுபெயரிடப்பட்டது';
  @override
  String get reset => 'மாற்றங்களைச் செயல்தவிர்';
  @override
  String get restart => 'மீண்டும் தொடங்கு';
  @override
  String get settings => 'அமைப்புகள்';
  @override
  String get skipped => 'தவிர்க்கப்பட்டது';
  @override
  String get start => 'தொடங்கு';
  @override
  String get stop => 'நிறுத்து';
  @override
  String get save => 'சேமி';
  @override
  String get unchanged => 'மாற்றமில்லை';
  @override
  String get unknown => 'தெரியவில்லை';
  @override
  String get noItemInClipboard => 'கிளிப்போர்டில் உருப்படிகள் இல்லை.';
}

// Path: receiveTab
class _Translations$receiveTab$ta extends Translations$receiveTab$en {
  _Translations$receiveTab$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'பெறு';
  @override
  late final _Translations$receiveTab$infoBox$ta infoBox = _Translations$receiveTab$infoBox$ta._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ta quickSave = _Translations$receiveTab$quickSave$ta._(_root);
  @override
  String get link => 'இணைப்பு வழியாகப் பெறு';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ta extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'பிடித்த சாதனங்கள்';
  @override
  String get other => 'பிற சாதனங்கள்';
  @override
  String get missing => 'கிடைக்கவில்லை';
  @override
  String offlineGroup({required Object n}) => 'கிடைக்காத பிடித்த சாதனங்கள் (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} சாதனங்களுடன் இணைக்க முடியவில்லை';
  @override
  String get reconnect => 'மீண்டும் இணை';
  @override
  String get refresh => 'கிடைக்காத பிடித்த சாதனங்களை மீண்டும் தேடு';
  @override
  String get remembered => 'மீண்டும் இணைக்கும்போது இந்தச் சாதனம் தானாகவே தேர்ந்தெடுக்கப்படும்.';
  @override
  String get connect => 'இணை';
  @override
  String get save => 'பிடித்தவையிலும் சேர்';
  @override
  String get update => 'முகவரியைப் புதுப்பித்துத் தேர்ந்தெடு';
  @override
  String get removeFavorite => 'பிடித்தவையிலிருந்து அகற்று';
  @override
  String get ipRequired => 'IP முகவரியை உள்ளிடவும்.';
  @override
  String get sticky => 'மீண்டும் இணைக்கும்போது அதே சாதனம்தானா எனச் சரிபார்க்கப்படும். முகவரியை மாற்றினாலும் பிடித்தவையில் உள்ள சாதனம் மாறாது.';
  @override
  String get fullAddress => 'முழு IP முகவரியை உள்ளிடு';
  @override
  String get shortAddress => 'IP முகவரியின் கடைசிப் பகுதியை மட்டும் உள்ளிடு';
  @override
  String get editAddress => 'முகவரியைத் திருத்து';
  @override
  String get saveAndSelect => 'பிடித்தவையில் சேர்த்துத் தேர்ந்தெடு';
  @override
  String get check => 'சாதனத்தைச் சரிபார்';
  @override
  String get checkHint => 'பிடித்தவையில் சேர்க்கும் முன் சாதனத்தின் பெயரையும் முகவரியையும் சரிபார்க்கவும்.';
  @override
  String get updateHint => 'இந்தச் சாதனம் ஏற்கெனவே பிடித்தவையில் உள்ளது. முகவரியைப் புதுப்பித்தாலும் புனைப்பெயர் மாறாது.';
}

// Path: sendTab
class _Translations$sendTab$ta extends Translations$sendTab$en {
  _Translations$sendTab$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'இவற்றைச் சேர்க்கப் போதிய இடமில்லை. சாதனத்தில் இடத்தைக் காலி செய்து மீண்டும் முயலவும்.';
  @override
  String get readFailed => 'தேர்ந்தெடுத்தவற்றைப் படிக்க முடியவில்லை. அவை இன்னும் உள்ளனவா எனப் பார்த்து மீண்டும் தேர்ந்தெடுக்கவும்.';
  @override
  String get mediaFailed => 'புகைப்படத் தொகுப்பைத் திறக்க முடியவில்லை. மீண்டும் முயலவும் அல்லது கோப்பைத் தேர்ந்தெடுக்கவும்.';
  @override
  late final _Translations$sendTab$mobile$ta mobile = _Translations$sendTab$mobile$ta._(_root);
  @override
  String get ready => 'பெறத் தயார்';
  @override
  String get startingReceiver => 'பெறுதல் தொடங்குகிறது';
  @override
  String get replaceContent => 'தேர்வை மாற்று';
  @override
  String get dropToReplace => 'தற்போதைய தேர்வை மாற்ற இங்கே விடவும்';
  @override
  String get noDevices => 'அருகில் சாதனங்கள் இல்லை';
  @override
  String get chooseDevice => 'சாதனத்தைத் தேர்ந்தெடு';
  @override
  String get connectByIp => 'IP முகவரி மூலம் இணை';
  @override
  String get preparingShare => 'பகிர்ந்தவை தயாராகின்றன';
  @override
  String get connecting => 'சாதனத்துடன் இணைகிறது';
  @override
  String get scanning => 'அருகிலுள்ள சாதனங்களைத் தேடுகிறது…';
  @override
  String get discoveryHint => 'இரு சாதனங்களிலும் Kaze-ஐத் திறந்து ஒரே நெட்வொர்க்கில் இணைக்கவும்.';
  @override
  String sendTo({required Object device}) => '${device} சாதனத்துக்கு அனுப்பு';
  @override
  String get ipSuffix => 'IP முகவரியின் கடைசிப் பகுதி';
  @override
  String get dropHere => 'கோப்புகள் அல்லது கோப்புறைகளை இங்கே விடவும்';
  @override
  String get selectFiles => 'கோப்புகளைத் தேர்ந்தெடு';
  @override
  String get receiveHere => 'அடுத்த தொகுப்பை இங்கே பெறு';
  @override
  String get currentBatch => 'கடைசியாகப் பெற்றவை';
  @override
  String get nextBatch => 'அடுத்த தொகுப்பு சேமிக்கப்படும் இடம்';
  @override
  String get restoreFolder => 'இயல்புநிலைக் கோப்புறையைப் பயன்படுத்து';
  @override
  String get invalidFolder => 'அடுத்த பரிமாற்றத்திற்கு ஏற்கெனவே உள்ள ஒரு கோப்புறையைத் தேர்ந்தெடுக்கவும்.';
  @override
  String get shareFailed => 'பகிர்ந்த சில கோப்புகளைத் திறக்க முடியவில்லை. Kaze-இல் மீண்டும் தேர்ந்தெடுக்கவும்.';
  @override
  String get pickerFailed =>
      'சாதனத்தின் கோப்புத் தேர்வியைத் திறக்க முடியவில்லை. கோப்பு மேலாளரிலிருந்து Kaze-க்குக் கோப்புகளைப் பகிர்ந்து பார்க்கவும்.';
  @override
  String get unreadableSelection => 'தேர்ந்தெடுத்த சில கோப்புகளைப் படிக்க முடியவில்லை. மீண்டும் தேர்ந்தெடுக்கவும்.';
  @override
  String get cameraFailed => 'புகைப்படம் எடுக்க முடியவில்லை. மீண்டும் முயலவும் அல்லது ஆல்பத்திலிருந்து தேர்ந்தெடுக்கவும்.';
  @override
  String get transfers => 'பரிமாற்றங்கள்';
  @override
  String get chooseContent => 'அனுப்ப வேண்டியதைத் தேர்ந்தெடு';
  @override
  String get transfer => 'பரிமாற்றம்';
  @override
  String get attribution => 'LocalSend அடிப்படையில் உருவாக்கப்பட்ட Kaze-ஐ Cedarflake தனியாகப் பராமரிக்கிறது.';
  @override
  String get title => 'அனுப்பு';
  @override
  late final _Translations$sendTab$selection$ta selection = _Translations$sendTab$selection$ta._(_root);
  @override
  late final _Translations$sendTab$picker$ta picker = _Translations$sendTab$picker$ta._(_root);
  @override
  String get shareIntentInfo => 'எளிதாகக் கோப்புகளைத் தேர்ந்தெடுக்க உங்கள் மொபைலின் “பகிர்” வசதியையும் பயன்படுத்தலாம்.';
  @override
  String get nearbyDevices => 'அருகிலுள்ள சாதனங்கள்';
  @override
  String get thisDevice => 'இந்த சாதனம்';
  @override
  String get scan => 'சாதனங்களைத் தேடு';
  @override
  String get manualSending => 'கைமுறையாக அனுப்பு';
  @override
  String get sendMode => 'அனுப்பும் முறை';
  @override
  late final _Translations$sendTab$sendModes$ta sendModes = _Translations$sendTab$sendModes$ta._(_root);
  @override
  String get sendModeHelp => 'விளக்கம்';
  @override
  String get help => 'இரு சாதனங்களும் ஒரே நெட்வொர்க்கில் உள்ளனவா எனப் பார்க்கவும்.';
  @override
  String get placeItems => 'பகிர வேண்டியவற்றை இங்கே விடவும்.';
}

// Path: settingsTab
class _Translations$settingsTab$ta extends Translations$settingsTab$en {
  _Translations$settingsTab$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'அமைப்புகள்';
  @override
  late final _Translations$settingsTab$general$ta general = _Translations$settingsTab$general$ta._(_root);
  @override
  late final _Translations$settingsTab$receive$ta receive = _Translations$settingsTab$receive$ta._(_root);
  @override
  late final _Translations$settingsTab$send$ta send = _Translations$settingsTab$send$ta._(_root);
  @override
  late final _Translations$settingsTab$network$ta network = _Translations$settingsTab$network$ta._(_root);
  @override
  late final _Translations$settingsTab$other$ta other = _Translations$settingsTab$other$ta._(_root);
  @override
  String get advancedSettings => 'மேம்பட்ட அமைப்புகள்';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ta extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'சிக்கலைத் தீர்க்க';
  @override
  String get subTitle => 'இரு சாதனங்களிலும் இந்த அமைப்புகளை ஒப்பிடவும்.';
  @override
  String get solution => 'தீர்வு:';
  @override
  String get fixButton => 'உள்வரும் இணைப்புகளை அனுமதி';
  @override
  late final _Translations$troubleshootPage$firewall$ta firewall = _Translations$troubleshootPage$firewall$ta._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ta noDiscovery = _Translations$troubleshootPage$noDiscovery$ta._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ta noConnection = _Translations$troubleshootPage$noConnection$ta._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ta extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'நெட்வொர்க் இடைமுகங்கள்';
  @override
  String get info =>
      'இயல்பாக Kaze கிடைக்கும் அனைத்து நெட்வொர்க்குகளையும் பயன்படுத்தும். தவிர்க்க வேண்டியவற்றைத் தேர்ந்தெடுத்து மாற்றங்களைப் பயன்படுத்தக் கோப்புப் பெறும் சேவையை மீண்டும் தொடங்கவும்.';
  @override
  String get preview => 'முன்னோட்டம்';
  @override
  String get whitelist => 'அனுமதிப் பட்டியல்';
  @override
  String get blacklist => 'தடுப்புப்பட்டியல்';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ta extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'ஓரளவு முடிந்தது';
  @override
  String get timedOut => 'நேரம் முடிந்தது';
  @override
  String get declined => 'நிராகரிக்கப்பட்டது';
  @override
  String get withdrawn => 'திரும்பப் பெறப்பட்டது';
  @override
  String get canceled => 'ரத்து செய்யப்பட்டது';
  @override
  String get failed => 'தோல்வியடைந்தது';
  @override
  String get clipboardFile => 'கிளிப்போர்டு கோப்பு';
  @override
  String get clipboardExpired => 'கிளிப்போர்டு கோப்பு காலாவதியானது';
  @override
  String get earlier => 'பழைய பதிவுகள்';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    n,
    one: '${n} உருப்படி',
    other: '${n} உருப்படிகள்',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    n,
    one: '${n} பரிமாற்றம்',
    other: '${n} பரிமாற்றங்கள்',
  );
  @override
  String get title => 'வரலாறு';
  @override
  String get openFolder => 'கோப்புறையைத் திற';
  @override
  String get deleteHistory => 'வரலாற்றை நீக்கு';
  @override
  String get empty => 'இன்னும் பரிமாற்றங்கள் இல்லை';
  @override
  String get hint => 'அனுப்பிய மற்றும் பெற்ற கோப்புகளும் செய்திகளும் இங்கே தோன்றும்.';
  @override
  String get disabledHint => 'புதிய பரிமாற்றங்களைப் பதிவு செய்ய அமைப்புகளில் “வரலாற்றில் சேமி” என்பதை இயக்கவும்.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ta entryActions = _Translations$receiveHistoryPage$entryActions$ta._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ta extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'செயலிகள் (APK)';
  @override
  String get excludeSystemApps => 'கணினிச் செயலிகளைத் தவிர்';
  @override
  String get excludeAppsWithoutLaunchIntent => 'தொடங்க முடியாத செயலிகளைத் தவிர்';
  @override
  String get filters => 'செயலிகளை வடிகட்டு';
  @override
  String get noResults => 'பொருந்தும் செயலிகள் இல்லை';
  @override
  String get loadFailed => 'செயலிகளை ஏற்ற முடியவில்லை';
  @override
  String apps({required Object n}) => '${n} செயலிகள்';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ta extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'கிளிப்போர்டை ஒத்திசை';
  @override
  String get clipboardSyncHint =>
      'இரு சாதனங்களிலும் ஒத்திசைவு இயக்கப்பட்டிருந்தால் கிளிப்போர்டிலிருந்து அனுப்பும் உள்ளடக்கம் மற்ற சாதனத்தின் கிளிப்போர்டில் உள்ளதை மாற்றும். கோப்புகள் Kaze-இல் 24 மணிநேரம் இருக்கும்.';
  @override
  String get clipboardNotSaved => 'இந்த அமைப்பைச் சேமிக்க முடியவில்லை. ஒத்திசைவு முடக்கப்பட்டுள்ளது.';
  @override
  String get clipboardRevokePending => 'தற்போது ஒத்திசைவு முடக்கப்பட்டுள்ளது. Kaze-ஐ மீண்டும் தொடங்கும் முன் அமைப்பை மீண்டும் சேமிக்க முயலவும்.';
  @override
  String get clipboardUnavailable => 'சரிபார்க்கப்பட்ட, குறியாக்கம் செய்யப்பட்ட இணைப்பு தேவை.';
  @override
  String get title => 'சாதன விவரங்கள்';
  @override
  String get nickname => 'புனைப்பெயர்';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'இந்தச் சாதனத்தில் மட்டுமே தெரியும். சாதனப் பெயரைப் பயன்படுத்தக் காலியாக விடவும்.';
  @override
  String get favorite => 'பிடித்தவை';
  @override
  String get verify => 'சாதனத்தின் அடையாளத்தைச் சரிபார்';
  @override
  String get verifyHint => 'இரு சாதனங்களிலும் ஐகான்கள் அல்லது கைரேகைகள் பொருந்துகின்றனவா எனப் பார்க்கவும்.';
  @override
  late final _Translations$deviceDetailsPage$info$ta info = _Translations$deviceDetailsPage$info$ta._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ta channels = _Translations$deviceDetailsPage$channels$ta._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ta logs = _Translations$deviceDetailsPage$logs$ta._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ta extends Translations$verifyPage$en {
  _Translations$verifyPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'சரிபார்';
  @override
  String get icons => 'ஐகான்கள்';
  @override
  String get text => 'உரை';
  @override
  String get question => 'மற்ற சாதனத்தில் இது ஒரே மாதிரி தெரிகிறதா?';
}

// Path: receivePage
class _Translations$receivePage$ta extends Translations$receivePage$en {
  _Translations$receivePage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'பெற்றதை உறுதிப்படுத்த முடியவில்லை. கோப்புப் பெறும் சேவையை மீண்டும் தொடங்கி, மறுபடியும் முயலுமாறு அனுப்புநரிடம் கூறவும்.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    n,
    one: 'உங்களுக்கு ${n} கோப்பை அனுப்ப விரும்புகிறார்',
    other: 'உங்களுக்கு ${n} கோப்புகளை அனுப்ப விரும்புகிறார்',
  );
  @override
  String get subTitleMessage => 'உங்களுக்கு ஒரு செய்தியை அனுப்பினார்:';
  @override
  String get subTitleLink => 'உங்களுக்கு ஒரு இணைப்பை அனுப்பினார்:';
  @override
  String get canceled => 'அனுப்புபவர் கோரிக்கையை ரத்து செய்துள்ளார்.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ta extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'பெற வேண்டாம்';
  @override
  String selected({required Object total, required Object selected}) => '${total} இல் ${selected} தேர்ந்தெடுக்கப்பட்டன';
  @override
  String get title => 'பெறுவதற்கான விருப்பங்கள்';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'செயலியின் கோப்புறை';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'கோப்புறைகள் இருப்பதால் தானாகவே முடக்கப்பட்டது.';
}

// Path: sendPage
class _Translations$sendPage$ta extends Translations$sendPage$en {
  _Translations$sendPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'சரிபார்ப்புத் தொகை கணக்கிடப்படுகிறது (${curr} / ${n})';
  @override
  String get waiting => 'பெறுநரின் பதிலுக்காகக் காத்திருக்கிறது';
  @override
  String get rejected => 'பெறுநர் கோரிக்கையை நிராகரித்துள்ளார்.';
  @override
  String get tooManyAttempts => 'PIN உள்ளிடும் முயற்சிகள் அதிகமாகிவிட்டன';
  @override
  String get busy => 'பெறுநர் மற்றொரு கோரிக்கையைக் கையாள்கிறார்.';
}

// Path: progressPage
class _Translations$progressPage$ta extends Translations$progressPage$en {
  _Translations$progressPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'கோப்புகள் கிடைத்தன';
  @override
  String get sent => 'கோப்புகள் அனுப்பப்பட்டன';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    n,
    one: '${n} கோப்பு',
    other: '${n} கோப்புகள்',
  );
  @override
  String get retry => 'மீண்டும் முயல்';
  @override
  String get titleSending => 'கோப்புகள் அனுப்பப்படுகின்றன';
  @override
  String get titleReceiving => 'கோப்புகள் பெறப்படுகின்றன';
  @override
  String get savedToGallery => 'புகைப்படங்களில் சேமிக்கப்பட்டது';
  @override
  late final _Translations$progressPage$total$ta total = _Translations$progressPage$total$ta._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ta remainingTime = _Translations$progressPage$remainingTime$ta._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ta extends Translations$webSharePage$en {
  _Translations$webSharePage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'இணைப்பு வழியாகப் பகிர்';
  @override
  String get loading => 'பதிவிறக்க இணைப்பு தயாராகிறது';
  @override
  String get stopping => 'இணைப்பு வழிப் பகிர்வு நிறுத்தப்படுகிறது';
  @override
  String get error => 'பதிவிறக்க இணைப்பைத் தயாரிக்க முடியவில்லை';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    n,
    one: 'இந்த இணைப்பை உலாவியில் திறக்கவும்',
    other: 'இந்த இணைப்புகளில் ஒன்றை உலாவியில் திறக்கவும்',
  );
  @override
  String get requests => 'கோரிக்கைகள்';
  @override
  String get noRequests => 'இன்னும் கோரிக்கைகள் இல்லை.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'கோரிக்கைகளைத் தானாக ஏற்றுக்கொள்';
  @override
  String get requirePin => 'PIN தேவை';
  @override
  String pinHint({required Object pin}) => 'PIN "${pin}" ஆகும்';
  @override
  String get encryptionHint => 'Kaze தானே கையொப்பமிட்ட சான்றிதழைப் பயன்படுத்துகிறது. இதை உறுதிசெய்யுமாறு உலாவி கேட்கலாம்.';
  @override
  String pendingRequests({required Object n}) => 'நிலுவைக் கோரிக்கைகள்: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ta extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'இணைப்பு வழியாகப் பெறு';
}

// Path: aboutPage
class _Translations$aboutPage$ta extends Translations$aboutPage$en {
  _Translations$aboutPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze பற்றி';
  @override
  List<String> get description => [
    'ஒரே உள்ளூர் நெட்வொர்க்கில் உள்ள சாதனங்களுக்கு இடையே கோப்புகள், கோப்புறைகள் மற்றும் உரையை Kaze மூலம் அனுப்பலாம். கணக்கோ இணைய இணைப்போ தேவையில்லை.',
  ];
  @override
  String get author => 'ஆசிரியர்';
  @override
  String get contributors => 'பங்களிப்பாளர்கள்';
  @override
  String get packagers => 'தொகுப்பை உருவாக்கியவர்கள்';
  @override
  String get translators => 'மொழிபெயர்ப்பாளர்கள்';
  @override
  String get licenses => 'திறந்த மூல உரிமங்கள்';
  @override
  String get diagnostics => 'பிழை கண்டறிதல்';
  @override
  String get project => 'GitHub-இல் Kaze';
  @override
  String get credits => 'LocalSend-க்கு நன்றி';
}

// Path: donationPage
class _Translations$donationPage$ta extends Translations$donationPage$en {
  _Translations$donationPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'நன்கொடை வழங்கு';
  @override
  String get info =>
      'LocalSend இலவசமாகக் கிடைக்கும், விளம்பரங்கள் இல்லாத திறந்த மூலச் செயலி. செயலி பிடித்திருந்தால் அதன் மேம்பாட்டுக்கு நன்கொடை வழங்கலாம்.';
  @override
  String donate({required Object amount}) => '${amount} நன்கொடை வழங்கு';
  @override
  String get thanks => 'மிகவும் நன்றி!';
  @override
  String get restore => 'வாங்கியதை மீட்டமை';
}

// Path: diagnostics
class _Translations$diagnostics$ta extends Translations$diagnostics$en {
  _Translations$diagnostics$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'பிழைத்திருத்தப் பயன்முறை';
  @override
  String get portableMode => 'கையடக்கப் பயன்முறை';
  @override
  String get executable => 'நிரல் கோப்பின் பாதை';
  @override
  String get workingDirectory => 'பணிக் கோப்புறை';
  @override
  String get settingsPath => 'அமைப்புகள் கோப்பு';
  @override
  String get arguments => 'தொடக்க அளவுருக்கள்';
  @override
  String get discovery => 'சாதனங்களைக் கண்டறிதல்';
  @override
  String get httpLogs => 'HTTP பதிவுகள்';
  @override
  String get copyLogs => 'எல்லாப் பதிவுகளையும் நகலெடு';
  @override
  String get clearLogs => 'பதிவுகளை அழி';
  @override
  String get clearSettings => 'அமைப்புகளை அழி';
  @override
  String get clearWarning => 'உங்கள் அமைப்புகள், பிடித்த சாதனங்கள், வரலாறு மற்றும் சாதன அடையாளம் நீக்கப்படும். பிறகு Kaze-ஐ மீண்டும் தொடங்கவும்.';
  @override
  String get resetIdentity => 'சாதன அடையாளத்தை மீட்டமை';
  @override
  String get resetWarning => 'இந்தச் சாதனத்திற்குப் புதிய அடையாளத்தை Kaze உருவாக்கும். மற்ற சாதனங்களில் அதை மீண்டும் சரிபார்க்க வேண்டும்.';
  @override
  String get fingerprint => 'சான்றிதழ் கைரேகை (SHA-256)';
  @override
  String get certificate => 'சான்றிதழ்';
  @override
  String get publicKey => 'பொது விசை';
}

// Path: changelogPage
class _Translations$changelogPage$ta extends Translations$changelogPage$en {
  _Translations$changelogPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'மாற்றப் பதிவை ஏற்ற முடியவில்லை.';
  @override
  String get translation => 'மொழிபெயர்ப்பு';
  @override
  String get mobile => 'மொபைல்';
  @override
  String get desktop => 'டெஸ்க்டாப்';
  @override
  String get breaking => 'முந்தைய பதிப்புடன் பொருந்தாத மாற்றம்';
  @override
  String get other => 'பிற மாற்றங்கள்';
  @override
  String get fixes => 'பிழைத் திருத்தங்கள்';
  @override
  String get performance => 'செயல்திறன்';
  @override
  String get security => 'பாதுகாப்பு';
  @override
  String get features => 'புதிய அம்சங்கள்';
  @override
  String get title => 'மாற்றப் பதிவு';
  @override
  String get preview => 'Kaze முன்னோட்டம்';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'அடுத்த தொகுப்புக் கோப்புகளைப் பெற கோப்பு எக்ஸ்ப்ளோரரில் ஒரு கோப்புறையைத் தேர்ந்தெடுக்கவும்.',
      'Android செயலியிலிருந்து பகிரவும் அல்லது Kaze-இல் கோப்புகளைத் தேர்ந்தெடுத்துப் பல சாதனங்களுக்கு அனுப்பவும்.',
      'அனுப்பும் இடமும் சேமிக்கும் இடமும் ஆதரித்தால், கோப்பு கடைசியாக மாற்றப்பட்ட அசல் நேரத்தை Kaze அப்படியே வைத்திருக்கும்.',
    ],
    '0.1.0-beta.1': [
      'பிடித்த சாதனங்கள் இணைப்பில் இல்லாதபோதும் பட்டியலில் தெரியும். நீங்கள் தேர்ந்தெடுத்த சாதனங்களில் இணைப்பில் உள்ளவற்றுக்கு மட்டுமே Kaze கோப்புகளை அனுப்பும்.',
      'IP முகவரி மூலம் இணைக்கும்போது நட்சத்திரத்தைத் தட்டி, சாதன விவரங்களைச் சரிபார்த்து, பிடித்தவற்றில் சேர்க்கலாம்.',
      'ஃபோன் அல்லது டேப்லெட்டில் பெறுநரின் பெயருக்கு அருகிலுள்ள அம்புக்குறியைத் தட்டிச் சாதனத்தை மாற்றலாம். கோப்புகளை மீண்டும் தேர்ந்தெடுக்க வேண்டியதில்லை.',
      'பகிர்ந்த சில கோப்புகளைத் திறக்க முடியாவிட்டால் Kaze உங்களுக்குத் தெரிவிக்கும். மீதமுள்ள கோப்புகளை அனுப்பலாம்.',
    ],
    '0.1.0-alpha.8': [
      'மொபைலில் நெட்வொர்க் விவரங்களைப் பார்க்க அல்லது பெறுதலை இயக்கவோ முடக்கவோ மேலே உள்ள சாதன ஐகானைத் தட்டவும்.',
      'ஒவ்வொரு சாதனத்திலும் மற்ற சாதனத்தின் விவரங்களைத் திறந்து “கிளிப்போர்டை ஒத்திசை” என்பதை இயக்கவும். கிளிப்போர்டிலிருந்து உரையையோ ஆதரிக்கப்படும் கோப்புகளையோ அனுப்பி மற்ற சாதனத்தில் ஒட்டவும். நகலெடுப்பதால் மட்டும் எதுவும் அனுப்பப்படாது.',
      'Windows-இல் பெறுதல் மெனுவிலிருந்து அடுத்த தொகுப்புக்குத் தேர்ந்தெடுத்த கோப்புறையைப் பார்க்கலாம் அல்லது அதன் தேர்வை ரத்து செய்யலாம். இயல்புநிலைக் கோப்புறை மாறாது.',
      'எந்தக் கோப்புகள் வந்து சேர்ந்தன எனப் பார்க்க வரலாற்றில் பரிமாற்றத்தைத் திறக்கவும். பரிமாற்றம் ரத்தானாலும் சில கோப்புகள் மட்டுமே வந்தாலும் விவரங்கள் தெரியும்.',
      'பரிமாற்றம் தோல்வியடைந்தால் என்ன நடந்தது, அடுத்து என்ன செய்யலாம் என்று Kaze இப்போது விளக்குகிறது.',
      'முனையத்திலிருந்து கோப்புகள், கோப்புறைகள் மற்றும் உரையை அனுப்ப Windows, macOS அல்லது Linux-க்கான தனி Kaze CLI கருவியைப் பதிவிறக்கவும்.',
    ],
    '0.1.0-alpha.7': [
      'ஒற்றைப் பலகை கொண்ட டேப்லெட்டில் சாதனப் பட்டியலுக்கு மேலே கோப்புகளையும் மீடியாவையும் தேர்ந்தெடுக்கவும். அருகிலுள்ள சாதனங்கள் இணையும்போது கீழே தோன்றும்.',
      'இரு பலகை அமைப்பில் சாதனத்தைத் தேர்ந்தெடுக்க அதன் வரியைத் தட்டவும். பிடித்தவைகளை நிர்வகிக்க நட்சத்திரத்தையும் விவரங்களைப் பார்க்கத் தகவல் பொத்தானையும் பயன்படுத்தவும்.',
      'இரு பலகைகள் கொண்ட டேப்லெட்டில் சாதனத்தைத் தேர்ந்தெடுக்கும் முன் “அனுப்பு” என்பதைத் தட்டினால் பெறுநர் பட்டியல் திறக்கும். ஒன்று அல்லது பல சாதனங்களைத் தேர்ந்தெடுக்கலாம். பட்டியலை மூடினாலும் வரைவு இருக்கும்.',
      'பிடித்தவை பட்டியல் திறந்திருந்தாலும் டேப்லெட்டைச் சுழற்றும்போது தேர்ந்தெடுத்த கோப்புகளும் பெறுநர்களும் மாறாது.',
    ],
    '0.1.0-alpha.6': [
      'கணினியில் ஒன்று அல்லது பல சாதனங்களைத் தேர்ந்தெடுக்க “அனுப்பு” என்பதைக் கிளிக் செய்யவும். ஏற்கெனவே சாதனங்களைத் தேர்ந்தெடுத்திருந்தால் பரிமாற்றம் உடனே தொடங்கும். அடுத்த தொகுப்புக்கும் உங்கள் தேர்வை Kaze நினைவில் வைத்திருக்கும்.',
      'கணினியில் சாதனத்தைத் தேர்ந்தெடுக்க அதன் வரியைக் கிளிக் செய்யவும். நட்சத்திரம் மற்றும் தகவல் பொத்தான்கள் மூலம் தேர்வை மாற்றாமல் பிடித்தவைகளை நிர்வகிக்கலாம் அல்லது விவரங்களைப் பார்க்கலாம்.',
      'சாதன விவரங்கள், வரலாறு மற்றும் அமைப்புகள் பக்கங்களில் இப்போது ஒரே மாதிரியான மாற்ற அசைவுகள் உள்ளன. அசைவைக் குறைக்கும் அமைப்பும் பின்பற்றப்படுகிறது.',
      'பரிமாற்றத்தின்போது ஒவ்வொரு கோப்பின் முன்னேற்றத்தையும் பார்க்கலாம். முடிவுகளை மூடினாலும் அனுப்பாதவை தேர்வில் இருக்கும்.',
      'கோப்புகளைப் பார்க்க வரலாற்றில் பரிமாற்றத்தைத் திறக்கவும். தொகுப்பு எண் இல்லாத பழைய பதிவுகள் தனியாகத் தெரியும்.',
      'Android-இல் பெற்ற கோப்புகளைச் சாதனத்தின் பதிவிறக்கங்கள் கோப்புறையில் சேமிக்கலாம். கேலரியிலிருந்து பகிர்ந்த புகைப்படங்கள் கடைசியாக மாற்றப்பட்ட நேரம் கிடைத்தால் அது மாறாது.',
      'பகிரப்பட்ட இணைப்பிலிருந்து தேர்ந்தெடுத்த கோப்புகளை அல்லது முழுத் தொகுப்பையும் ZIP கோப்பாகப் பதிவிறக்கலாம்.',
      'சிறிய புதுப்பிப்பைப் பதிவிறக்க உங்கள் சாதனத்துக்குப் பொருந்தும் Android APK-ஐத் தேர்ந்தெடுக்கவும்.',
    ],
    '0.1.0-alpha.5': [
      'கணினியிலும் மொபைலிலும் வரி அணில் ஐகானைப் பாருங்கள்.',
      'வெளிர் அல்லது இருண்ட தீமில் புதிய செஸ்ட்நட் நிறங்களை முயன்று பாருங்கள். சாதனத்தின் நிறங்கள் அல்லது தனிப்பயன் நிறங்களிலிருந்து மாற அமைப்புகள் → நிறம் என்பதில் Kaze-ஐத் தேர்ந்தெடுக்கவும்.',
      'Android-இன் தீம் ஐகான்கள், விரைவு அமைப்புகள் மற்றும் பரிமாற்ற அறிவிப்புகளிலும் வரி அணில் தெரியும்.',
      'macOS-இல் பரிமாற்றத்தை மூடும்போது அல்லது புதியதைத் தொடங்கும்போது Dock ஐகானிலிருந்து முந்தைய முடிவு மறையும்.',
    ],
    '0.1.0-alpha.4': [
      'மொபைலைக் கிடைமட்டமாக வைத்தால் கோப்புகளும் அருகிலுள்ள சாதனங்களும் பக்கத்தில் தெரியும். கோப்புகளை உருட்டிப் பார்க்கும்போதும் அனுப்பும் பொத்தான் தெரியும்.',
      'டேப்லெட்டைச் சுழற்றினாலும் பிரிக்கப்பட்ட திரையின் அளவை மாற்றினாலும் தேர்ந்தெடுத்த கோப்புகளும் சாதனங்களும் மாறாது. அகலமான சாளரங்களில் இரண்டு பலகைகள் தெரியும்.',
      'Android-இலிருந்து பகிர்ந்த புகைப்படங்களை உருட்டிப் பாருங்கள். சிறிய முன்னோட்டங்கள் பின்னணியில் ஏற்றப்படும்.',
      'பகிர்வுப் பலகையை மூடும்போது வேறு சாதனமோ காலியான Kaze திரையோ இனி ஒரு கணம்கூடத் தோன்றாது.',
      'வரும் கோப்புகளைப் பார்க்கும்போது நீண்ட பெயர்களும் ஒரே வரியில் தெரியும்.',
    ],
    '0.1.0-alpha.3': [
      'பரிமாற்றப் பக்கத்தில் முன்னேற்றத்தைப் பார்க்கலாம். சாதன வரியிலிருந்து சேமிக்கும் கோப்புறையைத் திறக்கலாம்.',
      'அதே பக்கத்தில் வரும் கோப்புகள், செய்திகள் மற்றும் இணைப்புகளைப் பார்க்கலாம். முடிந்ததும் முந்தைய தேர்வுக்குத் திரும்பலாம்.',
      'மற்றொரு Android செயலியிலிருந்து பகிரும்போது அந்தச் செயலி Kaze பலகைக்குப் பின்னால் தெரியும்.',
      'கோப்பு எக்ஸ்ப்ளோரரின் **அனுப்பு** மெனுவில் Kaze-ஐக் காணலாம்.',
    ],
    '0.1.0-alpha.2': [
      'கணினிச் சாளரத்தின் அளவை மாற்றும்போதும் பெரிதாக்கும்போதும் பழைய அளவுக்குத் திருப்பும்போதும் அருகிலுள்ள சாதனங்களும் தேர்ந்தெடுத்த கோப்புகளும் அருகருகே இருக்கும்.',
      'அமைப்புகளில் **சாளரத்தின் அளவையும் இருப்பிடத்தையும் நினைவில் வை** என்பதை இயக்கவும். மறுபடி திறக்கும்போது Kaze சாளரம் கடைசியாக இருந்த இயல்பான அளவில் திறக்கும்.',
    ],
    '0.1.0-alpha.1': [
      'கணினியிலிருந்து கோப்புகளை அனுப்பவும் அல்லது அடுத்த தொகுப்பைப் பெற ஒரு கோப்புறையைத் தேர்ந்தெடுக்கவும்.',
      'மொபைல் செயலியிலிருந்து பகிரவும். தேர்வைச் சரிபார்த்து ஒன்று அல்லது பல சாதனங்களைத் தேர்ந்தெடுக்கவும்.',
      'அனுப்பும் இடமும் சேமிக்கும் இடமும் ஆதரித்தால், கோப்பு கடைசியாக மாற்றப்பட்ட அசல் நேரம் அப்படியே இருக்கும்.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ta extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} பதிப்பில் புதிதாக என்ன?';
  @override
  late final _Translations$whatsNewPage$changes$ta changes = _Translations$whatsNewPage$changes$ta._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$ta extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'அருமையான',
    'அழகான',
    'பெரிய',
    'பிரகாசமான',
    'சுத்தமான',
    'திறமையான',
    'குளிர்ச்சி',
    'அழகான',
    'வில்லங்கமான',
    'உறுதியான',
    'ஆற்றல் மிக்க',
    'திறமையான',
    'அபாரமான',
    'வேகமான',
    'நன்றாக',
    'புதிய',
    'நல்ல',
    'கண்கவர்',
    'சிறந்த',
    'அழகான',
    'சூடான',
    'கருணைமிக்க',
    'செல்வாக்கான',
    'மர்மமான',
    'ஒழுங்கான',
    'நன்றான',
    'பொறுமையான',
    'அழகான',
    'சக்திவாய்ந்த',
    'செல்வந்தர்',
    'ரகசியமான',
    'சாமர்த்தியமான',
    'உறுதியான',
    'சிறப்பான',
    'உத்தேசமான',
    'வலுவான',
    'சுத்தமாக',
    'புத்திசாலி',
  ];
  @override
  List<String> get fruits => [
    'ஆப்பிள்',
    'அவகேடோ',
    'வாழை',
    'கருப்பு திராட்சை',
    'நீல திராட்சை',
    'ப்ரோக்கோலி',
    'கேரட்',
    'செர்ரி',
    'தேங்காய்',
    'திராட்சை',
    'எலுமிச்சை',
    'லெட்டுஸ்',
    'மாம்பழம்',
    'மெலன்',
    'மஷ்ரூம்',
    'வெங்காயம்',
    'ஆரஞ்சு',
    'பப்பாளி',
    'பீச்',
    'பேரிக்காய்',
    'அன்னாசி',
    'உருளைக்கிழங்கு',
    'மடிக்கோயா',
    'ராஸ்பெர்ரி',
    'ஸ்ட்ராபெர்ரி',
    'தக்காளி',
  ];

  /// சில மொழிகளில், பெயர்ச்சொல் இறுதியில் வர வேண்டும்.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$ta extends Translations$dialogs$en {
  _Translations$dialogs$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ta addFile = _Translations$dialogs$addFile$ta._(_root);
  @override
  late final _Translations$dialogs$openFile$ta openFile = _Translations$dialogs$openFile$ta._(_root);
  @override
  late final _Translations$dialogs$addressInput$ta addressInput = _Translations$dialogs$addressInput$ta._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ta cancelSession = _Translations$dialogs$cancelSession$ta._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ta cannotOpenFile = _Translations$dialogs$cannotOpenFile$ta._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ta encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ta._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ta errorDialog = _Translations$dialogs$errorDialog$ta._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ta favoriteDialog = _Translations$dialogs$favoriteDialog$ta._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ta favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ta._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ta favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ta._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ta fileInfo = _Translations$dialogs$fileInfo$ta._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ta fileNameInput = _Translations$dialogs$fileNameInput$ta._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ta historyClearDialog = _Translations$dialogs$historyClearDialog$ta._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ta localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ta._(_root);
  @override
  late final _Translations$dialogs$messageInput$ta messageInput = _Translations$dialogs$messageInput$ta._(_root);
  @override
  late final _Translations$dialogs$noFiles$ta noFiles = _Translations$dialogs$noFiles$ta._(_root);
  @override
  late final _Translations$dialogs$noPermission$ta noPermission = _Translations$dialogs$noPermission$ta._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ta notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ta._(_root);
  @override
  late final _Translations$dialogs$qr$ta qr = _Translations$dialogs$qr$ta._(_root);
  @override
  late final _Translations$dialogs$quickActions$ta quickActions = _Translations$dialogs$quickActions$ta._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ta quickSaveNotice = _Translations$dialogs$quickSaveNotice$ta._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ta quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ta._(_root);
  @override
  late final _Translations$dialogs$pin$ta pin = _Translations$dialogs$pin$ta._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ta sendModeHelp = _Translations$dialogs$sendModeHelp$ta._(_root);
  @override
  late final _Translations$dialogs$zoom$ta zoom = _Translations$dialogs$zoom$ta._(_root);
}

// Path: sanitization
class _Translations$sanitization$ta extends Translations$sanitization$en {
  _Translations$sanitization$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'கோப்பின் பெயர் காலியாக இருக்க முடியாது';
  @override
  String get invalid => 'கோப்பின் பெயரில் தவறான எழுத்துக்கள் உள்ளன';
}

// Path: tray
class _Translations$tray$ta extends Translations$tray$en {
  _Translations$tray$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze-இலிருந்து வெளியேறு';
  @override
  String get closeWindows => 'வெளியேறு';
}

// Path: web
class _Translations$web$ta extends Translations$web$en {
  _Translations$web$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN எண்ணை உள்ளிடு';
  @override
  String get invalidPin => 'தவறான PIN';
  @override
  String get tooManyAttempts => 'மிக அதிகமான முயற்சிகள்';
  @override
  String get rejected => 'நிராகரிக்கப்பட்டது';
  @override
  String get files => 'கோப்புகள்';
  @override
  String get fileName => 'கோப்பின் பெயர்';
  @override
  String get size => 'அளவு';
}

// Path: assetPicker
class _Translations$assetPicker$ta extends Translations$assetPicker$en {
  _Translations$assetPicker$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'உறுதிசெய்';
  @override
  String get cancel => 'ரத்து செய்';
  @override
  String get edit => 'தொகு';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'ஏற்றுதல் தோல்வியடைந்தது';
  @override
  String get original => 'அசல்';
  @override
  String get preview => 'முன்னோட்டம்';
  @override
  String get select => 'தேர்வு செய்';
  @override
  String get emptyList => 'காலி பட்டியல்';
  @override
  String get unSupportedAssetType => 'ஆதரிக்கப்படாத கோப்பு வகை.';
  @override
  String get unableToAccessAll => 'சாதனத்தின் எல்லாக் கோப்புகளையும் அணுக முடியவில்லை';
  @override
  String get viewingLimitedAssetsTip => 'செயலி அணுகக்கூடிய கோப்புகளையும் ஆல்பங்களையும் மட்டுமே பார்க்கலாம்.';
  @override
  String get changeAccessibleLimitedAssets => 'அணுகக்கூடிய கோப்புகளை மாற்றத் தட்டவும்';
  @override
  String get accessAllTip =>
      'செயலியால் சில கோப்புகளை மட்டுமே அணுக முடியும். சாதன அமைப்புகளுக்குச் சென்று அனைத்து மீடியாவையும் அணுகச் செயலிக்கு அனுமதி அளிக்கவும்.';
  @override
  String get goToSystemSettings => 'சாதன அமைப்புகளுக்குச் செல்';
  @override
  String get accessLimitedAssets => 'வரையறுக்கப்பட்ட அணுகலுடன் தொடரவும்';
  @override
  String get accessiblePathName => 'அணுகக்கூடிய கோப்புகள்';
  @override
  String get sTypeAudioLabel => 'ஒலி';
  @override
  String get sTypeImageLabel => 'படம்';
  @override
  String get sTypeVideoLabel => 'வீடியோ';
  @override
  String get sTypeOtherLabel => 'மற்ற ஊடகம்';
  @override
  String get sActionPlayHint => 'இயக்கு';
  @override
  String get sActionPreviewHint => 'முன்னோட்டம்';
  @override
  String get sActionSelectHint => 'தேர்வு செய்';
  @override
  String get sActionSwitchPathLabel => 'பாதையை மாற்று';
  @override
  String get sActionUseCameraHint => 'கேமராவைப் பயன்படுத்து';
  @override
  String get sNameDurationLabel => 'நேர அளவு';
  @override
  String get sUnitAssetCountLabel => 'எண்ணிக்கை';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ta extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP முகவரி:';
  @override
  String get port => 'போர்ட்:';
  @override
  String get alias => 'சாதனத்தின் பெயர்:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ta extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'ஒவ்வொரு முறையும் கேள்';
  @override
  String get favorites => 'பிடித்த சாதனங்கள் மட்டும்';
  @override
  String get on => 'எல்லா சாதனங்களும்';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ta extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'உள்ளடக்கத்தைத் தேர்ந்தெடு';
  @override
  String get contentHint => 'கோப்புகள், கோப்புறைகள், புகைப்படங்கள் அல்லது உரை';
  @override
  String get receiverOff => 'பெறுதல் முடக்கப்பட்டுள்ளது';
  @override
  String get stoppingReceiver => 'பெறுதல் நிறுத்தப்படுகிறது';
  @override
  String get receiverInUse => 'பரிமாற்றமும் பகிர்வும் முடிந்ததும் இதை மாற்றலாம்.';
  @override
  String get receiverChanged => 'பெறுதல் நிலை மாறிவிட்டது. சரிபார்த்து மீண்டும் முயலவும்.';
  @override
  String get receiverStopFailed => 'பெறுதல் நிறுத்தப்பட்டதை உறுதிப்படுத்த முடியவில்லை.';
  @override
  String selected({required Object n}) => 'தேர்ந்தவை: ${n}';
  @override
  String get clear => 'அழி';
  @override
  String get cleared => 'தேர்வு நீக்கப்பட்டது';
  @override
  String get undo => 'செயல்தவிர்';
  @override
  String get newDevice => 'சாதனத்தைச் சேர்';
  @override
  String get to => 'பெறுநர்';
  @override
  String several({required Object n}) => '${n} சாதனங்களுக்கு அனுப்பு';
  @override
  String get link => 'இணைப்பு';
  @override
  String get browse => 'கோப்புகளை உலாவு';
  @override
  String get browseHint => 'சாதனத்தின் கோப்புத் தேர்வியில் பல கோப்புகளைத் தேர்ந்தெடுக்கலாம்';
  @override
  String get folder => 'கோப்புறையைத் தேர்ந்தெடு';
  @override
  String get folderHint => 'துணைக் கோப்புறைகளின் கோப்புகளையும் சேர்';
  @override
  String get emptyFolder => 'இந்தக் கோப்புறையில் அனுப்பக் கோப்புகள் இல்லை.';
  @override
  String get receive => 'கோப்புகளைப் பெறவா?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ta extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'அனுப்பத் தயார்';
  @override
  String get empty => 'இன்னும் எதையும் தேர்ந்தெடுக்கவில்லை';
  @override
  String pasteHint({required Object shortcut}) => 'கோப்புகள், படங்கள் அல்லது உரையை ஒட்ட ${shortcut} அழுத்தவும்';
  @override
  String get remove => 'தேர்விலிருந்து அகற்று';
  @override
  String get clear => 'தேர்வை நீக்கு';
  @override
  String get title => 'தேர்வு';
  @override
  String files({required Object files}) => 'தேர்ந்தெடுத்த கோப்புகள்: ${files}';
  @override
  String size({required Object size}) => 'அளவு: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ta extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'கேமரா';
  @override
  String get albums => 'ஆல்பங்கள்';
  @override
  String get images => 'படங்கள்';
  @override
  String get audio => 'ஆடியோ';
  @override
  String get videos => 'வீடியோக்கள்';
  @override
  String get otherFiles => 'பிற கோப்புகள்';
  @override
  String get file => 'கோப்பு';
  @override
  String get folder => 'கோப்புறை';
  @override
  String get media => 'மீடியா';
  @override
  String get text => 'உரை';
  @override
  String get app => 'செயலி';
  @override
  String get clipboard => 'கிளிப்போர்டு';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ta extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'ஒரு பெறுநர்';
  @override
  String get multiple => 'பல பெறுநர்கள்';
  @override
  String get link => 'இணைப்பு வழியாகப் பகிர்';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ta extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'பொது';
  @override
  String get brightness => 'தீம்';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ta brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ta._(
    _root,
  );
  @override
  String get color => 'நிறம்';
  @override
  late final _Translations$settingsTab$general$colorOptions$ta colorOptions = _Translations$settingsTab$general$colorOptions$ta._(_root);
  @override
  String get language => 'மொழி';
  @override
  late final _Translations$settingsTab$general$languageOptions$ta languageOptions = _Translations$settingsTab$general$languageOptions$ta._(_root);
  @override
  String get saveWindowPlacement => 'வெளியேறும்போது சாளரத்தின் இருப்பிடத்தைச் சேமி';
  @override
  String get saveWindowPlacementWindows => 'சாளரத்தின் அளவையும் இருப்பிடத்தையும் நினைவில் வை';
  @override
  String get alwaysOnTop => 'எப்போதும் மேலே';
  @override
  String get alwaysOnTopUnavailable => 'Wayland-இல் ஆதரிக்கப்படவில்லை';
  @override
  String get minimizeToTray => 'மூடும்போது சிஸ்டம் ட்ரே அல்லது மெனு பட்டிக்குச் சுருக்கு';
  @override
  String get launchAtStartup => 'உள்நுழைந்த பிறகு தானாகத் தொடங்கு';
  @override
  String get launchMinimized => 'தானாகத் தொடங்கும்போது சாளரத்தை மறை';
  @override
  String get showInContextMenu => 'கோப்பு எக்ஸ்ப்ளோரர் மெனுக்களில் Kaze-ஐக் காட்டு';
  @override
  String get contextMenuHint =>
      'கோப்புகளில் வலது கிளிக் செய்து அனுப்பு → Kaze என்பதைத் தேர்ந்தெடுக்கவும். கோப்புறையிலேயே பெற, அதில் காலியாக உள்ள இடத்தில் வலது கிளிக் செய்யவும்.';
  @override
  String get softwareRendering => 'மென்பொருள் ரெண்டரிங்';
  @override
  String get softwareRenderingDescription =>
      'சாளரம் வெறுமையாக இருந்தால், குறைபாடுடன் தோன்றினால் அல்லது தொடக்கத்திலேயே மூடினால் பயன்படுத்தவும். மறுதொடக்கத்திற்குப் பிறகு நடைமுறைக்கு வரும்.';
  @override
  String get animations => 'அனிமேஷன்கள்';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ta extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'பெறு';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'தானாக முடி';
  @override
  String get destination => 'சேமிக்கும் கோப்புறை';
  @override
  String get downloads => 'பதிவிறக்கங்கள்';
  @override
  String get saveToGallery => 'மீடியாவை கேலரியில் சேமி';
  @override
  String get saveToHistory => 'வரலாற்றில் சேமி';
  @override
  String get verifyChecksums => 'கோப்புகளைப் பெறும்போது சரிபார்ப்புத் தொகையைச் சரிபார்';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ta extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'அனுப்பு';
  @override
  String get shareViaLinkAutoAccept => '“இணைப்பு வழியாகப் பகிர்” முறையில் கோரிக்கைகளைத் தானாக ஏற்றுக்கொள்';
  @override
  String get createChecksums => 'கோப்புகளை அனுப்பும்போது சரிபார்ப்புத் தொகையை உருவாக்கு';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ta extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'நெட்வொர்க்';
  @override
  String get needRestart => 'மாற்றங்களைப் பயன்படுத்தக் கோப்புப் பெறும் சேவையை மீண்டும் தொடங்கவும்';
  @override
  String get server => 'கோப்புப் பெறும் சேவை';
  @override
  String get alias => 'சாதனத்தின் பெயர்';
  @override
  String get deviceType => 'சாதன வகை';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ta deviceTypes = _Translations$settingsTab$network$deviceTypes$ta._(_root);
  @override
  String get deviceModel => 'சாதன மாதிரி';
  @override
  String get port => 'போர்ட்';
  @override
  String get network => 'நெட்வொர்க்';
  @override
  late final _Translations$settingsTab$network$networkOptions$ta networkOptions = _Translations$settingsTab$network$networkOptions$ta._(_root);
  @override
  String get discoveryTimeout => 'தேடலுக்கான நேர வரம்பு (மில்லிவிநாடிகள்)';
  @override
  String get invalidTimeout => 'பூஜ்ஜியத்தை விடப் பெரிய முழு எண்ணை மில்லிவிநாடிகளில் உள்ளிடவும்.';
  @override
  String get useSystemName => 'சாதனத்தின் இயல்புப் பெயரைப் பயன்படுத்து';
  @override
  String get generateRandomAlias => 'சாதனப் பெயரை உருவாக்கு';
  @override
  String portWarning({required Object defaultPort}) =>
      'நீங்கள் தனிப்பயன் போர்ட்டைப் பயன்படுத்துவதால், பிற சாதனங்களால் உங்களைக் கண்டறிய முடியாமல் போகலாம். (இயல்புநிலை: ${defaultPort})';
  @override
  String get encryption => 'குறியாக்கம்';
  @override
  String get multicastGroup => 'மல்டிகாஸ்ட் முகவரி';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'நீங்கள் தனிப்பயன் மல்டிகாஸ்ட் முகவரியைப் பயன்படுத்துவதால் பிற சாதனங்களால் உங்களைக் கண்டறிய முடியாமல் போகலாம். (இயல்புநிலை: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ta extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'மற்றவை';
  @override
  String get support => 'LocalSend-ஐ ஆதரி';
  @override
  String get donate => 'நன்கொடை வழங்கு';
  @override
  String get privacyPolicy => 'தனியுரிமைக் கொள்கை';
  @override
  String get termsOfUse => 'பயன்பாட்டு விதிமுறைகள்';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ta extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'இந்தச் செயலை முடிக்க முடியவில்லை. உங்கள் அனுமதிகள் அல்லது ஃபயர்வால் அமைப்புகளைச் சரிபார்க்கவும்.';
  @override
  String confirm({required Object port}) =>
      'இந்த விதிகள் எல்லா நெட்வொர்க் சுயவிவரங்களிலும் ${port} போர்ட்டுக்கு வரும் TCP மற்றும் UDP இணைப்புகளை அனுமதிக்கும். Windows நிர்வாகி அனுமதி கேட்கும்.';
  @override
  String get preview => 'ஃபயர்வால் கட்டளைகளைப் பார்';
  @override
  String get symptom => 'அனுப்ப முடிகிறது, பெற முடியவில்லை';
  @override
  String solution({required Object port}) =>
      '${port} போர்ட்டுக்கு வரும் TCP மற்றும் UDP இணைப்புகளை Kaze ஏற்க ஃபயர்வால் அனுமதிக்கிறதா எனப் பார்க்கவும்.';
  @override
  String get openFirewall => 'ஃபயர்வால் அமைப்புகளைத் திற';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ta extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'சாதனத்தைக் கண்டறிய முடியவில்லை';
  @override
  String get solution =>
      'இரு சாதனங்களையும் ஒரே உள்ளூர் நெட்வொர்க்கில் இணைக்கவும். போர்ட், மல்டிகாஸ்ட் முகவரி மற்றும் குறியாக்க அமைப்புகளை ஒப்பிடவும். சாதனப் பட்டியலிலிருந்து IP முகவரி மூலமும் இணையலாம்.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ta extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'இரு சாதனங்களாலும் இணைய முடியவில்லை';
  @override
  String get solution =>
      'இரு சாதனங்களிலும் பெறுதல் இயக்கப்பட்டுள்ளதா எனச் சரிபார்க்கவும். சில விருந்தினர் நெட்வொர்க்குகள் சாதனங்களைத் தனிமைப்படுத்தும். அவை ஒன்றுடன் ஒன்று தொடர்புகொள்ள அனுமதிக்கும் நெட்வொர்க்கை முயன்று பார்க்கவும்.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ta extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'கோப்பைத் திற';
  @override
  String get showInFolder => 'கோப்புறையில் காட்டு';
  @override
  String get info => 'தகவல்';
  @override
  String get deleteFromHistory => 'வரலாற்றிலிருந்து நீக்கு';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ta extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'பெயர்';
  @override
  String get version => 'பதிப்பு';
  @override
  String protocol({required Object version}) => 'நெறிமுறை v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ta extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'இணைப்பு விவரங்கள்';
  @override
  String get copy => 'முகவரியையும் போர்ட்டையும் நகலெடு';
  @override
  String get encrypted => 'குறியாக்கம் செய்யப்பட்ட இணைப்பு';
  @override
  String get unencrypted => 'குறியாக்கம் செய்யாத இணைப்பு';
  @override
  String get mixed => 'சில முகவரிகளில் குறியாக்கம் இல்லை';
  @override
  String get unavailable => 'உள்ளூர் முகவரி கிடைக்கவில்லை';
  @override
  String get you => 'நீங்கள்';
  @override
  String get outgoing => 'இந்தச் சாதனத்திலிருந்து';
  @override
  String get incoming => 'மற்ற சாதனத்திலிருந்து';
  @override
  String get unreachable => 'எந்த முகவரியிலும் இணைய முடியவில்லை';
  @override
  String get works => 'இயங்குகிறது';
  @override
  String get notTested => 'சோதிக்கப்படவில்லை';
  @override
  String get failed => 'தோல்வியடைந்தது';
  @override
  String get notSeen => 'காணப்படவில்லை';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ta extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'இணைப்பு வரலாறு';
  @override
  String get empty => 'இன்னும் இணைப்புகள் பதிவாகவில்லை.';
  @override
  String get refresh => 'வரலாற்றைப் புதுப்பி';
  @override
  String get copy => 'இணைப்பு வரலாற்றை நகலெடு';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) மூலம் இணைந்தது';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) மூலம் இணைய முடியவில்லை. ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'மற்ற சாதனம் ${protocol} (${host}) மூலம் இணைந்தது';
  @override
  String multicastInbound({required Object host}) => 'மல்டிகாஸ்ட் அறிவிப்பு வந்தது (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ta extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ta title = _Translations$progressPage$total$title$ta._(_root);
  @override
  String count({required Object curr, required Object n}) => 'கோப்புகள்: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'அளவு: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'வேகம்: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ta extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    m,
    other: '${m} நிமி',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ta'))(
    h,
    other: '${h} மணி',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ta extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ta v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ta._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ta extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'தேர்வில் சேர்';
  @override
  String get content => 'நீங்கள் என்ன சேர்க்க விரும்புகிறீர்கள்?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ta extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'கோப்பைத் திற';
  @override
  String get content => 'பெற்ற கோப்பைத் திறக்கவா?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ta extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'சாதனத்துடன் இணை';
  @override
  String get hashtag => 'ஹாஷ்டேக்';
  @override
  String get ip => 'IP முகவரி';
  @override
  String get recentlyUsed => 'சமீபத்தில் பயன்படுத்தப்பட்டது: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ta extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'இந்தப் பரிமாற்றத்தை நிறுத்தவா?';
  @override
  String get content => 'பரிமாற்றம் முடியாத கோப்புகளை மீண்டும் அனுப்ப வேண்டும்.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ta extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'கோப்பைத் திறக்க முடியவில்லை';
  @override
  String content({required Object file}) => '“${file}” நகர்த்தப்பட்டதா, பெயர் மாற்றப்பட்டதா அல்லது நீக்கப்பட்டதா எனப் பார்க்கவும்.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ta extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'குறியாக்கம் முடக்கப்பட்டுள்ளது';
  @override
  String get content => 'குறியாக்கம் முடக்கப்பட்டால் பரிமாற்றங்கள் குறியாக்கமில்லாத HTTP வழியாக நடைபெறும்.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ta extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ta extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'பிடித்தவை';
  @override
  String get noFavorites => 'இன்னும் பிடித்த சாதனங்கள் இல்லை.';
  @override
  String get addFavorite => 'சேர்';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ta extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'பிடித்தவையிலிருந்து அகற்று';
  @override
  String content({required Object name}) => '“${name}” சாதனத்தைப் பிடித்தவையிலிருந்து அகற்றவா?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ta extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'இந்தச் சாதனம் ஏற்கெனவே பிடித்தவை பட்டியலில் உள்ளது. விவரங்களைப் புதுப்பிக்கச் சேமிக்கவும்.';
  @override
  String get titleAdd => 'பிடித்தவையில் சேர்';
  @override
  String get titleEdit => 'பிடித்த சாதனத்தைத் திருத்து';
  @override
  String get name => 'சாதனத்தின் பெயர்';
  @override
  String get auto => '(தானாக)';
  @override
  String get ip => 'IP முகவரி';
  @override
  String get port => 'போர்ட்';
  @override
  String get invalidPort => '1 முதல் 65535 வரையிலான முழு எண்ணை உள்ளிடவும்.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ta extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'கோப்பு தகவல்';
  @override
  String get fileName => 'கோப்பின் பெயர்:';
  @override
  String get path => 'பாதை:';
  @override
  String get size => 'அளவு:';
  @override
  String get sender => 'அனுப்புநர்:';
  @override
  String get time => 'நேரம்:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ta extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'கோப்பின் பெயரை மாற்று';
  @override
  String original({required Object original}) => 'அசல் பெயர்: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ta extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'வரலாற்றை அழி';
  @override
  String get content => 'வரலாற்றை முழுவதுமாக நீக்கவா?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ta extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'அமைப்புகளைத் திறக்க முடியவில்லை. Kaze-க்கான அனுமதிகளை நேரடியாகச் சரிபார்க்கவும்.';
  @override
  String get title => 'உள்ளூர் நெட்வொர்க் அணுகலை அனுமதி';
  @override
  String get description =>
      'அருகிலுள்ள சாதனங்களைக் கண்டறிந்து கோப்புகளைப் பரிமாற, சாதன அமைப்புகளில் Kaze-க்கு உள்ளூர் நெட்வொர்க்கை அணுக அனுமதி அளிக்கவும்.';
  @override
  String get gotoSettings => 'அமைப்புகளைத் திற';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ta extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'செய்தியைத் தட்டச்சு செய்';
  @override
  String get multiline => 'பல வரிகள்';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ta extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'கோப்புகள் தேர்ந்தெடுக்கப்படவில்லை';
  @override
  String get content => 'குறைந்தது ஒரு கோப்பை தேர்ந்தெடுக்கவும்.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ta extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'அனுமதி இல்லை';
  @override
  String get content => 'அணுகல் மறுக்கப்பட்டது. அமைப்புகளில் Kaze-க்கான அனுமதிகளைச் சரிபார்க்கவும்.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ta extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'கிடைக்கவில்லை';
  @override
  String get content => 'இந்த அம்சம் பின்வருவனவற்றில் மட்டுமே கிடைக்கும்:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ta extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR குறியீடு';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ta extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ஒரே நேரத்தில் பல பெயர்களை மாற்று';
  @override
  String get counter => 'வரிசை எண்கள்';
  @override
  String get prefix => 'பெயரின் முன்னொட்டு';
  @override
  String get padZero => 'தொடக்கத்தில் பூஜ்ஜியங்களைச் சேர்';
  @override
  String get sortBeforeCount => 'முதலில் பெயரின்படி வரிசைப்படுத்து';
  @override
  String get random => 'சீரற்ற';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ta extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'இந்த நெட்வொர்க்கில் உள்ள எவரும் உங்களிடம் கேட்காமலேயே கோப்புகளை அனுப்பலாம்.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ta extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'பிடித்தவை பட்டியலில் உள்ள சாதனங்களிலிருந்து வரும் கோப்புகளை Kaze தானாக ஏற்றுக்கொள்ளும்.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ta extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'பதிவிறக்க இணைப்பைத் திறக்க இந்த PIN தேவைப்படும்.';
  @override
  String get receiveHint => 'இந்தச் சாதனத்துக்குக் கோப்புகளை அனுப்ப அனுப்புநருக்கு இந்த PIN தேவைப்படும்.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'தவறான PIN. மீண்டும் முயலவும்.';
  @override
  String get setTitle => 'PIN அமை';
  @override
  String get title => 'PIN எண்ணை உள்ளிடு';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ta extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'அனுப்பும் முறைகள்';
  @override
  String get single => 'ஒரு சாதனத்துக்கு அனுப்பவும். பரிமாற்றம் முடிந்ததும் தேர்வு நீக்கப்படும்.';
  @override
  String get multiple => 'மேலும் சில சாதனங்களுக்கு அனுப்பத் தேர்வை அப்படியே வைத்திருக்கவும்.';
  @override
  String get link => 'இணைப்பைப் பகிர்ந்தால் ஒரே நெட்வொர்க்கில் உள்ளவர்கள் தேர்ந்தெடுத்த கோப்புகளை உலாவியில் பதிவிறக்கலாம்.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ta extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'இணைப்பைப் பெரிதாக்கு';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ta extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'சாதனத்தின் தீம்';
  @override
  String get dark => 'இருண்டது';
  @override
  String get light => 'வெளிர்ந்தது';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ta extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'சாதனத்தின் நிறம்';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'தனிப்பயன்';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ta extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'சாதனத்தின் மொழி';
  @override
  String get search => 'மொழிகளைத் தேடு';
  @override
  String get noResults => 'பொருந்தும் மொழிகள் இல்லை';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ta extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'மொபைல்';
  @override
  String get desktop => 'கணினி';
  @override
  String get web => 'உலாவி';
  @override
  String get headless => 'கட்டளை வரி';
  @override
  String get server => 'சேவையகம்';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ta extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'அனைத்தும்';
  @override
  String get filtered => 'வடிகட்டப்பட்டது';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ta extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'மொத்த முன்னேற்றம் (${time})';
  @override
  String get finishedError => 'பிழையுடன் முடிந்தது';
  @override
  String get canceledSender => 'அனுப்புநரால் ரத்து செய்யப்பட்டது';
  @override
  String get canceledReceiver => 'பெறுநரால் ரத்து செய்யப்பட்டது';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ta extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ta._(TranslationsTa root) : this._root = root, super.internal(root);

  final TranslationsTa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'மறைகுறியாக்கம் இனி பரிமாற்றங்களை மெதுவாக்காது. நீங்கள் முன்பு அதை அணைத்திருந்தால், இந்தச் சாதனத்தில் அது மீண்டும் இயக்கப்பட்டுள்ளது.',
    'பிடித்தவைகளில் இருந்து வரும் கோரிக்கைகள் இப்போது தானாகவே ஏற்கப்படுகின்றன. இது இயல்பாக இயக்கத்தில் உள்ளது; அமைப்புகளில் முடக்கலாம்.',
    'Android இல், செயலி பின்னணியில் இருந்தாலும் அல்லது திரை அணைந்திருந்தாலும் பரிமாற்றங்கள் தொடரும். iOS இல், செயலி இன்னும் முன்னணியில் இருக்க வேண்டும்.',
  ];
}
