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
class TranslationsMl extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsMl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ml,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ml>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsMl _root = this; // ignore: unused_field

  @override
  TranslationsMl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ml safety = _Translations$safety$ml._(_root);
  @override
  late final _Translations$failures$ml failures = _Translations$failures$ml._(_root);
  @override
  late final _Translations$general$ml general = _Translations$general$ml._(_root);
  @override
  late final _Translations$receiveTab$ml receiveTab = _Translations$receiveTab$ml._(_root);
  @override
  late final _Translations$favoriteDevices$ml favoriteDevices = _Translations$favoriteDevices$ml._(_root);
  @override
  late final _Translations$sendTab$ml sendTab = _Translations$sendTab$ml._(_root);
  @override
  late final _Translations$settingsTab$ml settingsTab = _Translations$settingsTab$ml._(_root);
  @override
  late final _Translations$troubleshootPage$ml troubleshootPage = _Translations$troubleshootPage$ml._(_root);
  @override
  late final _Translations$networkInterfacesPage$ml networkInterfacesPage = _Translations$networkInterfacesPage$ml._(_root);
  @override
  late final _Translations$receiveHistoryPage$ml receiveHistoryPage = _Translations$receiveHistoryPage$ml._(_root);
  @override
  late final _Translations$apkPickerPage$ml apkPickerPage = _Translations$apkPickerPage$ml._(_root);
  @override
  late final _Translations$deviceDetailsPage$ml deviceDetailsPage = _Translations$deviceDetailsPage$ml._(_root);
  @override
  late final _Translations$verifyPage$ml verifyPage = _Translations$verifyPage$ml._(_root);
  @override
  late final _Translations$receivePage$ml receivePage = _Translations$receivePage$ml._(_root);
  @override
  late final _Translations$receiveOptionsPage$ml receiveOptionsPage = _Translations$receiveOptionsPage$ml._(_root);
  @override
  late final _Translations$sendPage$ml sendPage = _Translations$sendPage$ml._(_root);
  @override
  late final _Translations$progressPage$ml progressPage = _Translations$progressPage$ml._(_root);
  @override
  late final _Translations$webSharePage$ml webSharePage = _Translations$webSharePage$ml._(_root);
  @override
  late final _Translations$webReceivePage$ml webReceivePage = _Translations$webReceivePage$ml._(_root);
  @override
  late final _Translations$aboutPage$ml aboutPage = _Translations$aboutPage$ml._(_root);
  @override
  late final _Translations$donationPage$ml donationPage = _Translations$donationPage$ml._(_root);
  @override
  late final _Translations$diagnostics$ml diagnostics = _Translations$diagnostics$ml._(_root);
  @override
  late final _Translations$changelogPage$ml changelogPage = _Translations$changelogPage$ml._(_root);
  @override
  late final _Translations$whatsNewPage$ml whatsNewPage = _Translations$whatsNewPage$ml._(_root);
  @override
  late final _Translations$dialogs$ml dialogs = _Translations$dialogs$ml._(_root);
  @override
  late final _Translations$sanitization$ml sanitization = _Translations$sanitization$ml._(_root);
  @override
  late final _Translations$tray$ml tray = _Translations$tray$ml._(_root);
  @override
  late final _Translations$web$ml web = _Translations$web$ml._(_root);
  @override
  late final _Translations$assetPicker$ml assetPicker = _Translations$assetPicker$ml._(_root);
}

// Path: safety
class _Translations$safety$ml extends Translations$safety$en {
  _Translations$safety$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'തിരിച്ചറിയൽ സ്ഥിരീകരിക്കാത്ത ഉപകരണം';
  @override
  String get review => 'സ്വീകരിക്കുന്നതിന് മുമ്പ് ഉറവിടം പരിശോധിക്കുക';
  @override
  String get manual => 'ഫയൽ മാനേജറിൽ നിന്ന് തുറക്കുക';
  @override
  String get manualHint => 'Kaze ഈ ഫയൽ സംരക്ഷിച്ചിട്ടുണ്ട്, പക്ഷേ തുറക്കില്ല. തുറക്കുന്നതിന് മുമ്പ് ഫയലിന്റെ പേരും ഉറവിടവും പരിശോധിക്കുക.';
}

// Path: failures
class _Translations$failures$ml extends Translations$failures$en {
  _Translations$failures$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'ചരിത്രം പുതുക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get deviceName => 'ഉപകരണത്തിന്റെ പേര് ലഭിച്ചില്ല. ഒരു പേര് നൽകുക അല്ലെങ്കിൽ പുതിയത് സൃഷ്ടിക്കുക.';
  @override
  String get setting => 'ഈ ക്രമീകരണം സംരക്ഷിക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get pinLimit => 'വീണ്ടും അയയ്ക്കുന്നതിന് മുമ്പ് PIN പരിശോധിച്ച് ഫയൽ സ്വീകരിക്കൽ പുനരാരംഭിക്കാൻ സ്വീകർത്താവിനോട് പറയുക.';
  @override
  String get clipboardRead => 'ക്ലിപ്പ്ബോർഡ് വായിക്കാനായില്ല. ഇനം വീണ്ടും പകർത്തിയ ശേഷം ശ്രമിക്കുക.';
  @override
  String get clipboardWrite => 'ക്ലിപ്പ്ബോർഡ് പുതുക്കാനായില്ല';
  @override
  String get clipboardWriteHint => 'ഉള്ളടക്കം Kaze-ൽ ലഭിച്ചു. കൈമാറ്റത്തിന്റെ വിശദാംശങ്ങളിൽ നിന്ന് പകർത്തുക.';
  @override
  String get clipboardRevoked => 'ഈ ഉപകരണവുമായുള്ള ക്ലിപ്പ്ബോർഡ് സമന്വയം ഓഫാണ്. പതിവുപോലെ അയയ്ക്കാൻ പുതിയ കൈമാറ്റം ആരംഭിക്കുക.';
  @override
  String get clipboardMissing => 'പകർത്തിയ ഒരു ഫയൽ ഇപ്പോൾ ലഭ്യമല്ല. വീണ്ടും പകർത്തുക.';
  @override
  String get unreachable => 'സ്വീകരിക്കുന്ന ഉപകരണവുമായി ബന്ധപ്പെടാനാകുന്നില്ല';
  @override
  String get unreachableHint => 'രണ്ട് ഉപകരണങ്ങളും ഒരേ നെറ്റ്‌വർക്കിൽ ബന്ധിപ്പിക്കുക. മറ്റേ ഉപകരണത്തിൽ Kaze തുറന്ന് ഫയൽ സ്വീകരിക്കൽ ഓണാക്കുക.';
  @override
  String get address => 'ഈ ഉപകരണവുമായി ബന്ധപ്പെടാനാകുന്നില്ല';
  @override
  String get addressHint => 'വിലാസവും പോർട്ടും പരിശോധിക്കുക. മറ്റേ ഉപകരണം ഫയലുകൾ സ്വീകരിക്കാൻ തയ്യാറാണെന്ന് ഉറപ്പാക്കുക.';
  @override
  String get localAddress => 'ഇത് ഈ ഉപകരണത്തിന്റെ തന്നെ വിലാസമാണ്';
  @override
  String get localAddressHint => 'ബന്ധിപ്പിക്കേണ്ട ഉപകരണത്തിന്റെ വിലാസം നൽകുക.';
  @override
  String get identity => 'ഉപകരണത്തിന്റെ തിരിച്ചറിയൽ സ്ഥിരീകരിക്കാനായില്ല';
  @override
  String get identityHint => 'മറ്റേയാളുമായി ഉപകരണത്തിന്റെ വിവരങ്ങൾ ഒത്തുനോക്കി ഉപകരണം വീണ്ടും തിരഞ്ഞെടുക്കുക.';
  @override
  String get timeout => 'ബന്ധപ്പെടാനുള്ള സമയം കഴിഞ്ഞു';
  @override
  String get timeoutHint => 'രണ്ട് ഉപകരണങ്ങളിലെയും കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get interrupted => 'കൈമാറ്റം തടസ്സപ്പെട്ടു';
  @override
  String get interruptedHint => 'ഏതൊക്കെ ഫയലുകൾ ലഭിച്ചെന്ന് നോക്കുക. വീണ്ടും ബന്ധിപ്പിച്ച ശേഷം അയച്ചയാൾക്ക് ബാക്കി ഫയലുകൾ അയയ്ക്കാം.';
  @override
  String get busy => 'മുമ്പത്തെ കൈമാറ്റം അവസാനിച്ചുകൊണ്ടിരിക്കുന്നു';
  @override
  String get busyHint => 'അൽപ്പസമയം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get expired => 'അഭ്യർത്ഥനയുടെ കാലാവധി കഴിഞ്ഞു';
  @override
  String get expiredHint => 'ഫയലുകൾ വീണ്ടും അയയ്ക്കാൻ അയച്ചയാളോട് പറയുക.';
  @override
  String get checksum => 'ഫയൽ പരിശോധന പരാജയപ്പെട്ടു';
  @override
  String get checksumHint => 'ലഭിച്ച ഡാറ്റ യഥാർഥ ഫയലുമായി പൊരുത്തപ്പെടുന്നില്ല. വീണ്ടും കൈമാറുക.';
  @override
  String get storage => 'മതിയായ സംഭരണസ്ഥലമില്ല';
  @override
  String get storageHint => 'ഇടം ഒഴിവാക്കുക അല്ലെങ്കിൽ മറ്റൊരു ഫോൾഡർ തിരഞ്ഞെടുക്കുക. തുടർന്ന് ലഭിക്കാത്ത ഫയലുകൾ വീണ്ടും അയയ്ക്കാൻ അയച്ചയാളോട് പറയുക.';
  @override
  String get save => 'ഫയൽ സംരക്ഷിക്കാനായില്ല';
  @override
  String get saveHint => 'ഫയൽ സംരക്ഷിക്കുന്ന ഫോൾഡറും അതിൽ എഴുതാനുള്ള അനുമതിയും പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കാൻ അയച്ചയാളോട് പറയുക.';
  @override
  String get unreadable => 'ഫയൽ വായിക്കാനാകുന്നില്ല';
  @override
  String get unreadableHint => 'ഫയൽ ഇപ്പോഴും അവിടെയുണ്ടെന്ന് ഉറപ്പാക്കി വീണ്ടും തിരഞ്ഞെടുക്കുക.';
  @override
  String get send => 'അയച്ചുതീർക്കാനായില്ല';
  @override
  String get sendHint => 'തിരഞ്ഞെടുത്ത ഫയലുകളും സ്വീകരിക്കുന്ന ഉപകരണവും പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get receive => 'മുഴുവൻ സ്വീകരിക്കാനായില്ല';
  @override
  String get receiveHint => 'സംരക്ഷിക്കുന്ന ഫോൾഡറും നെറ്റ്‌വർക്കും പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കാൻ അയച്ചയാളോട് പറയുക.';
  @override
  String get notSent => 'അയച്ചിട്ടില്ല';
  @override
  String get notReceived => 'ലഭിച്ചിട്ടില്ല';
  @override
  String get unconfirmed => 'ലഭിച്ചതായി സ്ഥിരീകരിക്കാനായില്ല';
  @override
  String get unconfirmedHint => 'വീണ്ടും അയയ്ക്കുന്നതിന് മുമ്പ് മറ്റേ ഉപകരണത്തിൽ ഫയലുകൾ ലഭിച്ചിട്ടുണ്ടോ എന്ന് നോക്കുക.';
  @override
  String get startup => 'Kaze ആരംഭിക്കാനായില്ല';
  @override
  String get startupHint => 'Kaze അടച്ച് വീണ്ടും തുറക്കുക.';
  @override
  String get receiver => 'ഫയൽ സ്വീകരിക്കൽ ആരംഭിക്കാനായില്ല. നെറ്റ്‌വർക്ക്, പോർട്ട് ക്രമീകരണങ്ങൾ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get folder => 'ഫോൾഡർ തുറക്കാനായില്ല. അത് ഇപ്പോഴും അവിടെയുണ്ടോ എന്ന് പരിശോധിക്കുക.';
  @override
  String get gallery => 'ഫോട്ടോകൾ തുറക്കാനായില്ല. സംരക്ഷിച്ചവ കാണാൻ ഗാലറി ആപ്പ് തുറക്കുക.';
  @override
  String get destination => 'ഈ ഫോൾഡറിൽ സംരക്ഷിക്കാനാവില്ല. മറ്റൊന്ന് തിരഞ്ഞെടുക്കുക.';
  @override
  String get copy => 'ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്താനായില്ല. വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get openLink => 'ലിങ്ക് തുറക്കാനായില്ല. വിലാസം പരിശോധിക്കുക അല്ലെങ്കിൽ അത് പകർത്തി ബ്രൗസറിൽ തുറക്കുക.';
  @override
  String get logs => 'കണക്ഷൻ ചരിത്രം ലോഡ് ചെയ്യാനായില്ല';
  @override
  String get refreshLogs => 'പുതുക്കാനായില്ല. മുമ്പത്തെ രേഖകൾ കാണിക്കുന്നു.';
  @override
  String get shareLink => 'നെറ്റ്‌വർക്ക് പരിശോധിച്ച് ഫയൽ സ്വീകരിക്കൽ ഓണാണെന്ന് ഉറപ്പാക്കി വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get share => 'ഈ ഇനങ്ങൾ പങ്കിടാനായില്ല. ഫയലുകളോ ഉപകരണമോ വീണ്ടും തിരഞ്ഞെടുക്കുക.';
  @override
  String get favorite => 'പ്രിയപ്പെട്ടവയുടെ പട്ടിക പുതുക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get nickname => 'വിളിപ്പേര് സംരക്ഷിക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get summary => 'കൈമാറ്റം പൂർത്തിയായില്ല';
}

// Path: general
class _Translations$general$ml extends Translations$general$en {
  _Translations$general$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'സ്വീകരിക്കുക';
  @override
  String get accepted => 'സ്വീകരിച്ചു';
  @override
  String get add => 'ചേർക്കുക';
  @override
  String get advanced => 'അഡ്വാൻസ്ഡ്';
  @override
  String get cancel => 'റദ്ദാക്കുക';
  @override
  String get close => 'അടയ്ക്കുക';
  @override
  String get confirm => 'സ്ഥിരീകരിക്കുക';
  @override
  String get continueStr => 'തുടരുക';
  @override
  String get copy => 'പകർത്തുക';
  @override
  String get copiedToClipboard => 'ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';
  @override
  String get decline => 'നിരസിക്കുക';
  @override
  String get done => 'പൂർത്തിയായി';
  @override
  String get delete => 'നീക്കം ചെയ്യുക';
  @override
  String get edit => 'തിരുത്തുക';
  @override
  String get error => 'പിശക്';
  @override
  String get example => 'ഉദാഹരണം';
  @override
  String get files => 'ഫയലുകൾ';
  @override
  String get finished => 'പൂർത്തിയാക്കി';
  @override
  String get hide => 'മറയ്ക്കുക';
  @override
  String get off => 'ഓഫ്';
  @override
  String get offline => 'ഓഫ്‌ലൈൻ';
  @override
  String get on => 'ഓൺ';
  @override
  String get online => 'ഓൺലൈൻ';
  @override
  String get open => 'തുറക്കുക';
  @override
  String get queue => 'ക്യൂ';
  @override
  String get quickSave => 'സ്വയം സംരക്ഷിക്കുക';
  @override
  String get quickSaveFromFavorites => 'പ്രിയപ്പെട്ട ഉപകരണങ്ങളിൽ നിന്നുള്ള ഫയലുകൾ സ്വയം സംരക്ഷിക്കുക';
  @override
  String get renamed => 'പേര് മാറ്റി';
  @override
  String get reset => 'മാറ്റങ്ങൾ പഴയപടിയാക്കുക';
  @override
  String get restart => 'വീണ്ടും തുടങ്ങുക';
  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';
  @override
  String get skipped => 'ഒഴിവാക്കി';
  @override
  String get start => 'ആരംഭിക്കുക';
  @override
  String get stop => 'നിർത്തുക';
  @override
  String get save => 'സംരക്ഷിക്കുക';
  @override
  String get unchanged => 'മാറ്റമില്ല';
  @override
  String get unknown => 'അജ്ഞാതം';
  @override
  String get noItemInClipboard => 'ക്ലിപ്പ്ബോർഡ് ശൂന്യമാണ്.';
}

// Path: receiveTab
class _Translations$receiveTab$ml extends Translations$receiveTab$en {
  _Translations$receiveTab$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'സ്വീകരിക്കുക';
  @override
  late final _Translations$receiveTab$infoBox$ml infoBox = _Translations$receiveTab$infoBox$ml._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ml quickSave = _Translations$receiveTab$quickSave$ml._(_root);
  @override
  String get link => 'ലിങ്ക് വഴി സ്വീകരിക്കുക';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ml extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'പ്രിയപ്പെട്ട ഉപകരണങ്ങൾ';
  @override
  String get other => 'മറ്റ് ഉപകരണങ്ങൾ';
  @override
  String get missing => 'കണ്ടെത്തിയില്ല';
  @override
  String offlineGroup({required Object n}) => 'കണ്ടെത്താത്ത പ്രിയപ്പെട്ടവ (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n} ഉപകരണങ്ങളിലേക്ക് ബന്ധിപ്പിക്കാനായില്ല';
  @override
  String get reconnect => 'വീണ്ടും ബന്ധിപ്പിക്കുക';
  @override
  String get refresh => 'കണ്ടെത്താത്ത പ്രിയപ്പെട്ട ഉപകരണങ്ങൾ വീണ്ടും തിരയുക';
  @override
  String get remembered => 'വീണ്ടും ബന്ധിപ്പിക്കുമ്പോൾ ഈ ഉപകരണം തനിയെ തിരഞ്ഞെടുക്കപ്പെടും.';
  @override
  String get connect => 'ബന്ധിപ്പിക്കുക';
  @override
  String get save => 'പ്രിയപ്പെട്ടവയിലും ചേർക്കുക';
  @override
  String get update => 'വിലാസം പുതുക്കി തിരഞ്ഞെടുക്കുക';
  @override
  String get removeFavorite => 'പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കുക';
  @override
  String get ipRequired => 'IP വിലാസം നൽകുക.';
  @override
  String get sticky => 'വീണ്ടും ബന്ധിപ്പിക്കുമ്പോൾ അതേ ഉപകരണമാണോ എന്ന് പരിശോധിക്കും. വിലാസം മാറ്റിയാലും പ്രിയപ്പെട്ടവയിലെ ഉപകരണം മാറില്ല.';
  @override
  String get fullAddress => 'പൂർണ്ണ IP വിലാസം നൽകുക';
  @override
  String get shortAddress => 'IP വിലാസത്തിന്റെ അവസാന ഭാഗം മാത്രം നൽകുക';
  @override
  String get editAddress => 'വിലാസം തിരുത്തുക';
  @override
  String get saveAndSelect => 'പ്രിയപ്പെട്ടവയിൽ ചേർത്ത് തിരഞ്ഞെടുക്കുക';
  @override
  String get check => 'ഉപകരണം പരിശോധിക്കുക';
  @override
  String get checkHint => 'പ്രിയപ്പെട്ടവയിൽ ചേർക്കുന്നതിന് മുമ്പ് ഉപകരണത്തിന്റെ പേരും വിലാസവും പരിശോധിക്കുക.';
  @override
  String get updateHint => 'ഈ ഉപകരണം പ്രിയപ്പെട്ടവയിൽ ഉണ്ട്. വിലാസം പുതുക്കിയാലും വിളിപ്പേര് മാറില്ല.';
}

// Path: sendTab
class _Translations$sendTab$ml extends Translations$sendTab$en {
  _Translations$sendTab$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'ഈ ഇനങ്ങൾ ചേർക്കാൻ മതിയായ ഇടമില്ല. ഉപകരണത്തിൽ ഇടം ഒഴിവാക്കി വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get readFailed => 'തിരഞ്ഞെടുത്ത ഇനങ്ങൾ വായിക്കാനായില്ല. അവ ഇപ്പോഴും ലഭ്യമാണെന്ന് ഉറപ്പാക്കി വീണ്ടും തിരഞ്ഞെടുക്കുക.';
  @override
  String get mediaFailed => 'ഫോട്ടോ ശേഖരം തുറക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക അല്ലെങ്കിൽ ഒരു ഫയൽ തിരഞ്ഞെടുക്കുക.';
  @override
  late final _Translations$sendTab$mobile$ml mobile = _Translations$sendTab$mobile$ml._(_root);
  @override
  String get ready => 'സ്വീകരിക്കാൻ തയ്യാർ';
  @override
  String get startingReceiver => 'സ്വീകരിക്കൽ ആരംഭിക്കുന്നു';
  @override
  String get replaceContent => 'തിരഞ്ഞെടുപ്പ് മാറ്റുക';
  @override
  String get dropToReplace => 'നിലവിലെ തിരഞ്ഞെടുപ്പ് മാറ്റാൻ ഇവിടെ ഇടുക';
  @override
  String get noDevices => 'അടുത്ത് ഉപകരണങ്ങളില്ല';
  @override
  String get chooseDevice => 'ഉപകരണം തിരഞ്ഞെടുക്കുക';
  @override
  String get connectByIp => 'IP വഴി ബന്ധിപ്പിക്കുക';
  @override
  String get preparingShare => 'പങ്കിട്ട ഇനങ്ങൾ തയ്യാറാക്കുന്നു';
  @override
  String get connecting => 'ഉപകരണവുമായി ബന്ധിപ്പിക്കുന്നു';
  @override
  String get scanning => 'അടുത്തുള്ള ഉപകരണങ്ങൾ തിരയുന്നു…';
  @override
  String get discoveryHint => 'രണ്ട് ഉപകരണങ്ങളിലും Kaze തുറന്ന് ഒരേ നെറ്റ്‌വർക്കിൽ ബന്ധിപ്പിക്കുക.';
  @override
  String sendTo({required Object device}) => '${device} എന്നതിലേക്ക് അയയ്ക്കുക';
  @override
  String get ipSuffix => 'IP വിലാസത്തിന്റെ അവസാന ഭാഗം';
  @override
  String get dropHere => 'ഫയലുകളോ ഫോൾഡറുകളോ ഇവിടെ ഇടുക';
  @override
  String get selectFiles => 'ഫയലുകൾ തിരഞ്ഞെടുക്കുക';
  @override
  String get receiveHere => 'അടുത്ത ബാച്ച് ഇവിടെ സ്വീകരിക്കുക';
  @override
  String get currentBatch => 'ഒടുവിൽ ലഭിച്ചത്';
  @override
  String get nextBatch => 'അടുത്ത ബാച്ച് സംരക്ഷിക്കുന്ന സ്ഥലം';
  @override
  String get restoreFolder => 'ഡിഫോൾട്ട് ഫോൾഡർ ഉപയോഗിക്കുക';
  @override
  String get invalidFolder => 'അടുത്ത കൈമാറ്റത്തിനായി നിലവിലുള്ള ഒരു ഫോൾഡർ തിരഞ്ഞെടുക്കുക.';
  @override
  String get shareFailed => 'പങ്കിട്ട ചില ഫയലുകൾ തുറക്കാനായില്ല. Kaze-ൽ വീണ്ടും തിരഞ്ഞെടുക്കുക.';
  @override
  String get pickerFailed => 'സിസ്റ്റത്തിലെ ഫയൽ പിക്കർ തുറക്കാനായില്ല. ഫയൽ മാനേജറിൽ നിന്ന് Kaze-ലേക്ക് ഫയലുകൾ പങ്കിട്ടുനോക്കുക.';
  @override
  String get unreadableSelection => 'തിരഞ്ഞെടുത്ത ചില ഫയലുകൾ വായിക്കാനായില്ല. വീണ്ടും തിരഞ്ഞെടുക്കുക.';
  @override
  String get cameraFailed => 'ഫോട്ടോ എടുക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക അല്ലെങ്കിൽ ആൽബത്തിൽ നിന്ന് തിരഞ്ഞെടുക്കുക.';
  @override
  String get transfers => 'കൈമാറ്റങ്ങൾ';
  @override
  String get chooseContent => 'എന്ത് അയയ്ക്കണമെന്ന് തിരഞ്ഞെടുക്കുക';
  @override
  String get transfer => 'കൈമാറ്റം';
  @override
  String get attribution => 'LocalSend അടിസ്ഥാനമാക്കി വികസിപ്പിച്ച Kaze സ്വതന്ത്രമായി പരിപാലിക്കുന്നത് Cedarflake ആണ്.';
  @override
  String get title => 'അയയ്ക്കുക';
  @override
  late final _Translations$sendTab$selection$ml selection = _Translations$sendTab$selection$ml._(_root);
  @override
  late final _Translations$sendTab$picker$ml picker = _Translations$sendTab$picker$ml._(_root);
  @override
  String get shareIntentInfo => 'ഫയലുകൾ എളുപ്പത്തിൽ തിരഞ്ഞെടുക്കാൻ ഫോണിലെ “പങ്കിടുക” എന്ന ഓപ്ഷനും ഉപയോഗിക്കാം.';
  @override
  String get nearbyDevices => 'അടുത്തുള്ള ഉപകരണങ്ങൾ';
  @override
  String get thisDevice => 'ഈ ഉപകരണം';
  @override
  String get scan => 'ഉപകരണങ്ങൾ തിരയുക';
  @override
  String get manualSending => 'വിലാസം നൽകി അയയ്ക്കുക';
  @override
  String get sendMode => 'അയയ്ക്കുന്ന രീതി';
  @override
  late final _Translations$sendTab$sendModes$ml sendModes = _Translations$sendTab$sendModes$ml._(_root);
  @override
  String get sendModeHelp => 'വിശദീകരണം';
  @override
  String get help => 'രണ്ട് ഉപകരണങ്ങളും ഒരേ നെറ്റ്‌വർക്കിലാണെന്ന് ഉറപ്പാക്കുക.';
  @override
  String get placeItems => 'പങ്കിടേണ്ട ഇനങ്ങൾ ഇവിടെ ഇടുക.';
}

// Path: settingsTab
class _Translations$settingsTab$ml extends Translations$settingsTab$en {
  _Translations$settingsTab$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ക്രമീകരണങ്ങൾ';
  @override
  late final _Translations$settingsTab$general$ml general = _Translations$settingsTab$general$ml._(_root);
  @override
  late final _Translations$settingsTab$receive$ml receive = _Translations$settingsTab$receive$ml._(_root);
  @override
  late final _Translations$settingsTab$send$ml send = _Translations$settingsTab$send$ml._(_root);
  @override
  late final _Translations$settingsTab$network$ml network = _Translations$settingsTab$network$ml._(_root);
  @override
  late final _Translations$settingsTab$other$ml other = _Translations$settingsTab$other$ml._(_root);
  @override
  String get advancedSettings => 'അഡ്വാൻസ്‌ഡ് ക്രമീകരണങ്ങൾ';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ml extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'പ്രശ്നപരിഹാരം';
  @override
  String get subTitle => 'രണ്ട് ഉപകരണങ്ങളിലെയും ഈ ക്രമീകരണങ്ങൾ താരതമ്യം ചെയ്യുക.';
  @override
  String get solution => 'പരിഹാരം:';
  @override
  String get fixButton => 'ഇൻകമിങ് കണക്ഷനുകൾ അനുവദിക്കുക';
  @override
  late final _Translations$troubleshootPage$firewall$ml firewall = _Translations$troubleshootPage$firewall$ml._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ml noDiscovery = _Translations$troubleshootPage$noDiscovery$ml._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ml noConnection = _Translations$troubleshootPage$noConnection$ml._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ml extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'നെറ്റ്‌വർക്ക് ഇന്റർഫേസുകൾ';
  @override
  String get info =>
      'സാധാരണയായി Kaze ലഭ്യമായ എല്ലാ നെറ്റ്‌വർക്കുകളും ഉപയോഗിക്കും. ഒഴിവാക്കേണ്ടവ തിരഞ്ഞെടുത്ത് മാറ്റങ്ങൾ പ്രയോഗിക്കാൻ ഫയൽ സ്വീകരിക്കൽ സേവനം പുനരാരംഭിക്കുക.';
  @override
  String get preview => 'പ്രിവ്യൂ';
  @override
  String get whitelist => 'വൈറ്റ്‌ലിസ്റ്റ്';
  @override
  String get blacklist => 'ബ്ലാക്ക്‌ലിസ്റ്റ്';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ml extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'ഭാഗികമായി പൂർത്തിയായി';
  @override
  String get timedOut => 'സമയം കഴിഞ്ഞു';
  @override
  String get declined => 'നിരസിച്ചു';
  @override
  String get withdrawn => 'പിൻവലിച്ചു';
  @override
  String get canceled => 'റദ്ദാക്കി';
  @override
  String get failed => 'പരാജയപ്പെട്ടു';
  @override
  String get clipboardFile => 'ക്ലിപ്പ്ബോർഡിലെ ഫയൽ';
  @override
  String get clipboardExpired => 'ക്ലിപ്പ്ബോർഡിലെ ഫയലിന്റെ കാലാവധി കഴിഞ്ഞു';
  @override
  String get earlier => 'പഴയ രേഖകൾ';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    n,
    one: '${n} ഇനം',
    other: '${n} ഇനങ്ങൾ',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    n,
    one: '${n} കൈമാറ്റം',
    other: '${n} കൈമാറ്റങ്ങൾ',
  );
  @override
  String get title => 'ചരിത്രം';
  @override
  String get openFolder => 'ഫോൾഡർ തുറക്കുക';
  @override
  String get deleteHistory => 'ചരിത്രം മായ്ക്കുക';
  @override
  String get empty => 'ഇതുവരെ കൈമാറ്റങ്ങളില്ല';
  @override
  String get hint => 'അയച്ചതും ലഭിച്ചതുമായ ഫയലുകളും സന്ദേശങ്ങളും ഇവിടെ കാണാം.';
  @override
  String get disabledHint => 'പുതിയ കൈമാറ്റങ്ങൾ രേഖപ്പെടുത്താൻ ക്രമീകരണങ്ങളിൽ “ചരിത്രത്തിൽ സംരക്ഷിക്കുക” ഓണാക്കുക.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ml entryActions = _Translations$receiveHistoryPage$entryActions$ml._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ml extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ആപ്പുകൾ (APK)';
  @override
  String get excludeSystemApps => 'സിസ്റ്റം ആപ്പുകൾ ഒഴിവാക്കുക';
  @override
  String get excludeAppsWithoutLaunchIntent => 'തുറക്കാനാകാത്ത ആപ്പുകൾ ഒഴിവാക്കുക';
  @override
  String get filters => 'ആപ്പുകൾ ഫിൽട്ടർ ചെയ്യുക';
  @override
  String get noResults => 'പൊരുത്തപ്പെടുന്ന ആപ്പുകളില്ല';
  @override
  String get loadFailed => 'ആപ്പുകൾ ലോഡ് ചെയ്യാനായില്ല';
  @override
  String apps({required Object n}) => '${n} ആപ്പുകൾ';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ml extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'ക്ലിപ്പ്ബോർഡ് സമന്വയിപ്പിക്കുക';
  @override
  String get clipboardSyncHint =>
      'രണ്ട് ഉപകരണങ്ങളിലും സമന്വയം ഓണായാൽ ക്ലിപ്പ്ബോർഡിൽ നിന്ന് അയയ്ക്കുന്ന ഉള്ളടക്കം മറ്റേ ഉപകരണത്തിലെ ക്ലിപ്പ്ബോർഡിലുള്ളതിന് പകരം വരും. ഫയലുകൾ Kaze-ൽ 24 മണിക്കൂർ ലഭ്യമായിരിക്കും.';
  @override
  String get clipboardNotSaved => 'ഈ ക്രമീകരണം സംരക്ഷിക്കാനായില്ല. സമന്വയം ഓഫാണ്.';
  @override
  String get clipboardRevokePending => 'ഇപ്പോൾ സമന്വയം ഓഫാണ്. Kaze പുനരാരംഭിക്കുന്നതിന് മുമ്പ് ക്രമീകരണം വീണ്ടും സംരക്ഷിക്കാൻ ശ്രമിക്കുക.';
  @override
  String get clipboardUnavailable => 'പരിശോധിച്ചുറപ്പിച്ച, എൻക്രിപ്റ്റ് ചെയ്ത കണക്ഷൻ ആവശ്യമാണ്.';
  @override
  String get title => 'ഉപകരണ വിശദാംശങ്ങൾ';
  @override
  String get nickname => 'വിളിപ്പേര്';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'ഈ ഉപകരണത്തിൽ മാത്രം കാണാം. ഉപകരണത്തിന്റെ പേര് ഉപയോഗിക്കാൻ ശൂന്യമായി വിടുക.';
  @override
  String get favorite => 'പ്രിയപ്പെട്ടത്';
  @override
  String get verify => 'ഉപകരണത്തിന്റെ തിരിച്ചറിയൽ പരിശോധിക്കുക';
  @override
  String get verifyHint => 'രണ്ട് ഉപകരണങ്ങളിലെയും ഐക്കണുകളോ ഫിംഗർപ്രിന്റുകളോ ഒത്തുനോക്കുക.';
  @override
  late final _Translations$deviceDetailsPage$info$ml info = _Translations$deviceDetailsPage$info$ml._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ml channels = _Translations$deviceDetailsPage$channels$ml._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ml logs = _Translations$deviceDetailsPage$logs$ml._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ml extends Translations$verifyPage$en {
  _Translations$verifyPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'പരിശോധിക്കുക';
  @override
  String get icons => 'ഐക്കണുകൾ';
  @override
  String get text => 'ടെക്സ്റ്റ്';
  @override
  String get question => 'മറ്റേ ഉപകരണത്തിലും ഇതുപോലെ തന്നെയാണോ കാണുന്നത്?';
}

// Path: receivePage
class _Translations$receivePage$ml extends Translations$receivePage$en {
  _Translations$receivePage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'ലഭിച്ചതായി സ്ഥിരീകരിക്കാനായില്ല. ഫയൽ സ്വീകരിക്കൽ സേവനം പുനരാരംഭിച്ച് വീണ്ടും ശ്രമിക്കാൻ അയച്ചയാളോട് പറയുക.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    n,
    one: 'നിങ്ങൾക്ക് ${n} ഫയൽ അയയ്ക്കാൻ ആഗ്രഹിക്കുന്നു',
    other: 'നിങ്ങൾക്ക് ${n} ഫയലുകൾ അയയ്ക്കാൻ ആഗ്രഹിക്കുന്നു',
  );
  @override
  String get subTitleMessage => 'നിങ്ങൾക്ക് ഒരു സന്ദേശം അയച്ചു:';
  @override
  String get subTitleLink => 'നിങ്ങൾക്ക് ഒരു ലിങ്ക് അയച്ചു:';
  @override
  String get canceled => 'അയച്ചയാൾ അഭ്യർത്ഥന റദ്ദാക്കി.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ml extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'സ്വീകരിക്കില്ല';
  @override
  String selected({required Object total, required Object selected}) => '${total} എണ്ണത്തിൽ ${selected} തിരഞ്ഞെടുത്തു';
  @override
  String get title => 'സ്വീകരിക്കൽ ഓപ്ഷനുകൾ';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'ആപ്പിന്റെ ഫോൾഡർ';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'ഫോൾഡറുകൾ ഉള്ളതിനാൽ സ്വയം ഓഫായി.';
}

// Path: sendPage
class _Translations$sendPage$ml extends Translations$sendPage$en {
  _Translations$sendPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'ചെക്ക്സം കണക്കാക്കുന്നു (${curr} / ${n})';
  @override
  String get waiting => 'സ്വീകർത്താവിന്റെ മറുപടിക്കായി കാത്തിരിക്കുന്നു';
  @override
  String get rejected => 'സ്വീകർത്താവ് അഭ്യർത്ഥന നിരസിച്ചു.';
  @override
  String get tooManyAttempts => 'വളരെയധികം തവണ PIN നൽകി';
  @override
  String get busy => 'സ്വീകർത്താവ് മറ്റൊരു അഭ്യർത്ഥന കൈകാര്യം ചെയ്യുകയാണ്.';
}

// Path: progressPage
class _Translations$progressPage$ml extends Translations$progressPage$en {
  _Translations$progressPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ഫയലുകൾ ലഭിച്ചു';
  @override
  String get sent => 'ഫയലുകൾ അയച്ചു';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    n,
    one: '${n} ഫയൽ',
    other: '${n} ഫയലുകൾ',
  );
  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';
  @override
  String get titleSending => 'ഫയലുകൾ അയയ്ക്കുന്നു';
  @override
  String get titleReceiving => 'ഫയലുകൾ സ്വീകരിക്കുന്നു';
  @override
  String get savedToGallery => 'ഫോട്ടോകളിൽ സംരക്ഷിച്ചു';
  @override
  late final _Translations$progressPage$total$ml total = _Translations$progressPage$total$ml._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ml remainingTime = _Translations$progressPage$remainingTime$ml._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ml extends Translations$webSharePage$en {
  _Translations$webSharePage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ലിങ്ക് വഴി പങ്കിടുക';
  @override
  String get loading => 'ഡൗൺലോഡ് ലിങ്ക് തയ്യാറാക്കുന്നു';
  @override
  String get stopping => 'ലിങ്ക് വഴിയുള്ള പങ്കിടൽ നിർത്തുന്നു';
  @override
  String get error => 'ഡൗൺലോഡ് ലിങ്ക് തയ്യാറാക്കാനായില്ല';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    n,
    one: 'ഈ ലിങ്ക് ബ്രൗസറിൽ തുറക്കുക',
    other: 'ഈ ലിങ്കുകളിലൊന്ന് ബ്രൗസറിൽ തുറക്കുക',
  );
  @override
  String get requests => 'അഭ്യർത്ഥനകൾ';
  @override
  String get noRequests => 'ഇതുവരെ അഭ്യർത്ഥനകളില്ല.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'അഭ്യർത്ഥനകൾ സ്വയം സ്വീകരിക്കുക';
  @override
  String get requirePin => 'PIN വേണം';
  @override
  String pinHint({required Object pin}) => 'PIN “${pin}” ആണ്';
  @override
  String get encryptionHint => 'Kaze സ്വയം ഒപ്പിട്ട സർട്ടിഫിക്കറ്റാണ് ഉപയോഗിക്കുന്നത്. ഇത് സ്ഥിരീകരിക്കാൻ ബ്രൗസർ ആവശ്യപ്പെട്ടേക്കാം.';
  @override
  String pendingRequests({required Object n}) => 'തീർപ്പാക്കാനുള്ള അഭ്യർത്ഥനകൾ: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$ml extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ലിങ്ക് വഴി സ്വീകരിക്കുക';
}

// Path: aboutPage
class _Translations$aboutPage$ml extends Translations$aboutPage$en {
  _Translations$aboutPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze-നെക്കുറിച്ച്';
  @override
  List<String> get description => [
    'ഒരേ ലോക്കൽ നെറ്റ്‌വർക്കിലെ ഉപകരണങ്ങൾക്കിടയിൽ ഫയലുകളും ഫോൾഡറുകളും ടെക്സ്റ്റും അയയ്ക്കാൻ Kaze ഉപയോഗിക്കാം. അക്കൗണ്ടോ ഇന്റർനെറ്റ് കണക്ഷനോ ആവശ്യമില്ല.',
  ];
  @override
  String get author => 'ലേഖകൻ';
  @override
  String get contributors => 'സംഭാവന ചെയ്യുന്നവർ';
  @override
  String get packagers => 'സംയോജിപ്പിക്കുന്നവർ';
  @override
  String get translators => 'പരിഭാഷകർ';
  @override
  String get licenses => 'ഓപ്പൺ സോഴ്‌സ് ലൈസൻസുകൾ';
  @override
  String get diagnostics => 'പ്രശ്നനിർണയം';
  @override
  String get project => 'GitHub-ൽ Kaze';
  @override
  String get credits => 'LocalSend-ന് നന്ദി';
}

// Path: donationPage
class _Translations$donationPage$ml extends Translations$donationPage$en {
  _Translations$donationPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'സംഭാവന ചെയ്യുക';
  @override
  String get info =>
      'LocalSend സൗജന്യവും പരസ്യങ്ങളില്ലാത്തതുമായ ഓപ്പൺ സോഴ്‌സ് ആപ്പാണ്. ആപ്പ് ഇഷ്ടമായെങ്കിൽ സംഭാവന നൽകി അതിന്റെ വികസനത്തെ സഹായിക്കാം.';
  @override
  String donate({required Object amount}) => '${amount} സംഭാവന ചെയ്യുക';
  @override
  String get thanks => 'ഒരുപാട് നന്ദിയുണ്ട്!';
  @override
  String get restore => 'വാങ്ങിയത് വീണ്ടെടുക്കുക';
}

// Path: diagnostics
class _Translations$diagnostics$ml extends Translations$diagnostics$en {
  _Translations$diagnostics$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'ഡീബഗ് മോഡ്';
  @override
  String get portableMode => 'പോർട്ടബിൾ മോഡ്';
  @override
  String get executable => 'പ്രോഗ്രാം ഫയലിന്റെ പാത';
  @override
  String get workingDirectory => 'പ്രവർത്തന ഫോൾഡർ';
  @override
  String get settingsPath => 'ക്രമീകരണ ഫയൽ';
  @override
  String get arguments => 'തുടക്കത്തിലെ ആർഗ്യുമെന്റുകൾ';
  @override
  String get discovery => 'ഉപകരണങ്ങൾ കണ്ടെത്തൽ';
  @override
  String get httpLogs => 'HTTP ലോഗുകൾ';
  @override
  String get copyLogs => 'എല്ലാ ലോഗുകളും പകർത്തുക';
  @override
  String get clearLogs => 'ലോഗുകൾ മായ്ക്കുക';
  @override
  String get clearSettings => 'ക്രമീകരണങ്ങൾ മായ്ക്കുക';
  @override
  String get clearWarning =>
      'ക്രമീകരണങ്ങൾ, പ്രിയപ്പെട്ട ഉപകരണങ്ങൾ, ചരിത്രം, ഉപകരണത്തിന്റെ തിരിച്ചറിയൽ വിവരങ്ങൾ എന്നിവ നീക്കം ചെയ്യും. ശേഷം Kaze വീണ്ടും ആരംഭിക്കുക.';
  @override
  String get resetIdentity => 'ഉപകരണത്തിന്റെ ഐഡന്റിറ്റി പുനഃസജ്ജമാക്കുക';
  @override
  String get resetWarning => 'Kaze ഈ ഉപകരണത്തിനായി പുതിയ ഐഡന്റിറ്റി സൃഷ്ടിക്കും. മറ്റ് ഉപകരണങ്ങളിൽ ഇത് വീണ്ടും പരിശോധിക്കേണ്ടിവരും.';
  @override
  String get fingerprint => 'സർട്ടിഫിക്കറ്റ് ഫിംഗർപ്രിന്റ് (SHA-256)';
  @override
  String get certificate => 'സർട്ടിഫിക്കറ്റ്';
  @override
  String get publicKey => 'പൊതു കീ';
}

// Path: changelogPage
class _Translations$changelogPage$ml extends Translations$changelogPage$en {
  _Translations$changelogPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'മാറ്റങ്ങളുടെ പട്ടിക ലോഡ് ചെയ്യാനായില്ല.';
  @override
  String get translation => 'പരിഭാഷ';
  @override
  String get mobile => 'മൊബൈൽ';
  @override
  String get desktop => 'ഡെസ്ക്ടോപ്പ്';
  @override
  String get breaking => 'പഴയ പതിപ്പുമായി പൊരുത്തപ്പെടാത്ത മാറ്റം';
  @override
  String get other => 'മറ്റ് മാറ്റങ്ങൾ';
  @override
  String get fixes => 'പിശക് പരിഹാരങ്ങൾ';
  @override
  String get performance => 'പ്രകടനം';
  @override
  String get security => 'സുരക്ഷ';
  @override
  String get features => 'പുതിയ സവിശേഷതകൾ';
  @override
  String get title => 'മാറ്റങ്ങളുടെ പട്ടിക';
  @override
  String get preview => 'Kaze പ്രിവ്യൂ';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'അടുത്ത ബാച്ച് ഫയലുകൾ സ്വീകരിക്കാൻ ഫയൽ എക്സ്പ്ലോററിൽ ഒരു ഫോൾഡർ തിരഞ്ഞെടുക്കുക.',
      'Android ആപ്പിൽ നിന്ന് പങ്കിടുക അല്ലെങ്കിൽ Kaze-ൽ ഫയലുകൾ തിരഞ്ഞെടുത്ത് ഒന്നിലധികം ഉപകരണങ്ങളിലേക്ക് അയയ്ക്കുക.',
      'ഉറവിടവും ലക്ഷ്യസ്ഥാനവും പിന്തുണയ്ക്കുന്നുണ്ടെങ്കിൽ ഫയൽ അവസാനം തിരുത്തിയ യഥാർഥ സമയം Kaze നിലനിർത്തും.',
    ],
    '0.1.0-beta.1': [
      'ഓഫ്‌ലൈനായാലും പ്രിയപ്പെട്ട ഉപകരണങ്ങൾ പട്ടികയിൽ കാണാം. തിരഞ്ഞെടുത്തവയിൽ ഓൺലൈനിലുള്ള ഉപകരണങ്ങളിലേക്ക് മാത്രമേ Kaze ഫയലുകൾ അയയ്‌ക്കൂ.',
      'IP വിലാസം വഴി ബന്ധിപ്പിക്കുമ്പോൾ നക്ഷത്രത്തിൽ തൊട്ട് ഉപകരണത്തിന്റെ വിവരങ്ങൾ പരിശോധിച്ച് പ്രിയപ്പെട്ടവയിൽ ചേർക്കാം.',
      'ഫോണിലോ ടാബ്‌ലെറ്റിലോ സ്വീകർത്താവിന്റെ പേരിനടുത്തുള്ള അമ്പടയാളത്തിൽ തൊട്ട് ഉപകരണം മാറ്റാം. തിരഞ്ഞെടുത്ത ഫയലുകൾ അതേപടി തുടരും.',
      'പങ്കിട്ട ചില ഫയലുകൾ തുറക്കാൻ കഴിയുന്നില്ലെങ്കിൽ Kaze നിങ്ങളെ അറിയിക്കും. ബാക്കിയുള്ളവ അയയ്‌ക്കാം.',
    ],
    '0.1.0-alpha.8': [
      'ഫോണിൽ നെറ്റ്‌വർക്ക് വിവരങ്ങൾ കാണാനോ സ്വീകരിക്കൽ ഓണാക്കാനോ ഓഫാക്കാനോ മുകളിലെ ഉപകരണ ഐക്കണിൽ ടാപ്പ് ചെയ്യുക.',
      'ഓരോ ഉപകരണത്തിലും മറ്റേ ഉപകരണത്തിന്റെ വിവരങ്ങൾ തുറന്ന് “ക്ലിപ്പ്ബോർഡ് സമന്വയിപ്പിക്കുക” ഓണാക്കുക. ക്ലിപ്പ്ബോർഡിൽ നിന്ന് ടെക്സ്റ്റോ പിന്തുണയ്ക്കുന്ന ഫയലുകളോ അയച്ച ശേഷം മറ്റേ ഉപകരണത്തിൽ പേസ്റ്റ് ചെയ്യുക. പകർത്തിയതുകൊണ്ട് മാത്രം ഒന്നും അയയ്ക്കില്ല.',
      'Windows-ൽ സ്വീകരിക്കൽ മെനുവിൽ നിന്ന് അടുത്ത ബാച്ചിനായി തിരഞ്ഞെടുത്ത ഫോൾഡർ കാണുകയോ തിരഞ്ഞെടുപ്പ് റദ്ദാക്കുകയോ ചെയ്യാം. ഡിഫോൾട്ട് ഫോൾഡർ മാറില്ല.',
      'ഏതൊക്കെ ഫയലുകൾ ലഭിച്ചെന്ന് കാണാൻ ചരിത്രത്തിൽ കൈമാറ്റം തുറക്കുക. കൈമാറ്റം റദ്ദാക്കിയാലും ചില ഫയലുകൾ മാത്രം ലഭിച്ചാലും ഈ വിവരങ്ങൾ കാണാം.',
      'കൈമാറ്റം പരാജയപ്പെട്ടാൽ എന്താണ് സംഭവിച്ചതെന്നും ഇനി എന്ത് ചെയ്യാമെന്നും Kaze ഇപ്പോൾ വിശദീകരിക്കും.',
      'ടെർമിനലിൽ നിന്ന് ഫയലുകളും ഫോൾഡറുകളും ടെക്സ്റ്റും അയയ്ക്കാൻ Windows, macOS അല്ലെങ്കിൽ Linux-നുള്ള പ്രത്യേക Kaze CLI ഡൗൺലോഡ് ചെയ്യുക.',
    ],
    '0.1.0-alpha.7': [
      'ഒറ്റ പാളിയുള്ള ടാബ്‌ലെറ്റുകളിൽ ഉപകരണപ്പട്ടികയ്ക്ക് മുകളിൽ നിന്ന് ഫയലുകളും മീഡിയയും തിരഞ്ഞെടുക്കുക. അടുത്തുള്ള ഉപകരണങ്ങൾ ഓൺലൈനാകുമ്പോൾ താഴെ കാണാം.',
      'രണ്ട് പാളികളുള്ള കാഴ്ചയിൽ ഉപകരണം തിരഞ്ഞെടുക്കാൻ അതിന്റെ വരിയിൽ ടാപ്പ് ചെയ്യുക. പ്രിയപ്പെട്ടവയിൽ മാറ്റം വരുത്താൻ നക്ഷത്രവും വിശദാംശങ്ങൾ കാണാൻ വിവര ബട്ടണും ഉപയോഗിക്കുക.',
      'രണ്ട് പാളികളുള്ള ടാബ്‌ലെറ്റിൽ ഉപകരണം തിരഞ്ഞെടുക്കുന്നതിന് മുമ്പ് “അയയ്ക്കുക” ടാപ്പ് ചെയ്താൽ സ്വീകർത്താക്കളുടെ പട്ടിക തുറക്കും. ഒന്നോ അതിലധികമോ ഉപകരണങ്ങൾ തിരഞ്ഞെടുക്കുക. പട്ടിക അടച്ചാലും ഡ്രാഫ്റ്റ് നിലനിൽക്കും.',
      'പ്രിയപ്പെട്ടവയുടെ പട്ടിക തുറന്നിരിക്കുമ്പോൾ പോലും ടാബ്‌ലെറ്റ് തിരിക്കുന്നതിലൂടെ തിരഞ്ഞെടുത്ത ഫയലുകളും സ്വീകർത്താക്കളും നഷ്ടമാകില്ല.',
    ],
    '0.1.0-alpha.6': [
      'കമ്പ്യൂട്ടറിൽ ഒന്നോ അതിലധികമോ ഉപകരണങ്ങൾ തിരഞ്ഞെടുക്കാൻ “അയയ്ക്കുക” ക്ലിക്ക് ചെയ്യുക. നേരത്തേ തിരഞ്ഞെടുത്തിട്ടുണ്ടെങ്കിൽ കൈമാറ്റം ഉടൻ തുടങ്ങും. അടുത്ത ബാച്ചിനും Kaze നിങ്ങളുടെ തിരഞ്ഞെടുപ്പ് ഓർത്തുവയ്ക്കും.',
      'കമ്പ്യൂട്ടറിൽ ഉപകരണം തിരഞ്ഞെടുക്കാൻ അതിന്റെ വരിയിൽ ക്ലിക്ക് ചെയ്യുക. നക്ഷത്രവും വിവര ബട്ടണും ഉപയോഗിച്ച് തിരഞ്ഞെടുപ്പ് മാറ്റാതെ പ്രിയപ്പെട്ടവ തിരുത്തുകയോ വിശദാംശങ്ങൾ കാണുകയോ ചെയ്യാം.',
      'ഉപകരണ വിവരങ്ങൾ, ചരിത്രം, ക്രമീകരണങ്ങൾ എന്നീ പേജുകളിലേക്ക് മാറുമ്പോൾ ഒരേ അനിമേഷനാണ് ഇപ്പോൾ ഉപയോഗിക്കുന്നത്. ചലനം കുറയ്ക്കാനുള്ള ക്രമീകരണവും പാലിക്കും.',
      'കൈമാറ്റം നടക്കുമ്പോൾ ഓരോ ഫയലിന്റെയും പുരോഗതി കാണാം. ഫലങ്ങൾ അടച്ചാലും അയയ്ക്കാത്ത ഇനങ്ങൾ തിരഞ്ഞെടുത്ത നിലയിൽ തുടരും.',
      'ഫയലുകൾ കാണാൻ ചരിത്രത്തിൽ കൈമാറ്റം തുറക്കുക. ബാച്ച് നമ്പറില്ലാത്ത പഴയ രേഖകൾ പ്രത്യേകം കാണാം.',
      'Android-ൽ ലഭിക്കുന്ന ഫയലുകൾ സിസ്റ്റത്തിലെ ഡൗൺലോഡുകൾ ഫോൾഡറിൽ സംരക്ഷിക്കുക. ഗാലറിയിൽ നിന്ന് പങ്കിട്ട ഫോട്ടോകൾ അവസാനം തിരുത്തിയ സമയം ലഭ്യമാണെങ്കിൽ അത് നിലനിർത്തും.',
      'പങ്കിട്ട ലിങ്കിൽ നിന്ന് തിരഞ്ഞെടുത്ത ഫയലുകളോ ബാച്ച് മുഴുവൻ ZIP ഫയലായോ ഡൗൺലോഡ് ചെയ്യാം.',
      'കുറഞ്ഞ വലുപ്പമുള്ള അപ്ഡേറ്റ് ഡൗൺലോഡ് ചെയ്യാൻ ഉപകരണത്തിന് അനുയോജ്യമായ Android APK തിരഞ്ഞെടുക്കുക.',
    ],
    '0.1.0-alpha.5': [
      'കമ്പ്യൂട്ടറിലും ഫോണിലും വരയണ്ണാന്റെ ഐക്കൺ നോക്കുക.',
      'ഇളം തീമിലും ഇരുണ്ട തീമിലും പുതിയ ചെസ്റ്റ്നട്ട് നിറങ്ങൾ പരീക്ഷിക്കുക. സിസ്റ്റം നിറങ്ങളോ സ്വന്തം നിറങ്ങളോ മാറ്റാൻ ക്രമീകരണങ്ങൾ → നിറം എന്നതിൽ Kaze തിരഞ്ഞെടുക്കുക.',
      'Android-ലെ തീം ഐക്കണുകൾ, ദ്രുത ക്രമീകരണങ്ങൾ, കൈമാറ്റ അറിയിപ്പുകൾ എന്നിവയിലും വരയണ്ണാനെ കാണാം.',
      'macOS-ൽ കൈമാറ്റം അടയ്ക്കുകയോ പുതിയതൊന്ന് തുടങ്ങുകയോ ചെയ്യുമ്പോൾ Dock ഐക്കണിൽ നിന്ന് പഴയ ഫലം നീങ്ങും.',
    ],
    '0.1.0-alpha.4': [
      'ഫോൺ തിരശ്ചീനമായി പിടിക്കുമ്പോൾ ഫയലുകളും അടുത്തുള്ള ഉപകരണങ്ങളും അടുത്തടുത്ത് കാണാം. ഫയലുകൾ സ്ക്രോൾ ചെയ്യുമ്പോഴും അയയ്ക്കാനുള്ള ബട്ടൺ കാണാം.',
      'ടാബ്‌ലെറ്റ് തിരിക്കുമ്പോഴും വിഭജിച്ച സ്ക്രീനിന്റെ വലുപ്പം മാറ്റുമ്പോഴും തിരഞ്ഞെടുത്ത ഫയലുകളും ഉപകരണങ്ങളും നിലനിൽക്കും. വീതിയുള്ള വിൻഡോകളിൽ രണ്ട് പാളികൾ കാണാം.',
      'Android-ൽ നിന്ന് പങ്കിട്ട ഫോട്ടോകൾ സ്ക്രോൾ ചെയ്യാം. ചെറിയ പ്രിവ്യൂകൾ പശ്ചാത്തലത്തിൽ ലോഡ് ചെയ്യും.',
      'പങ്കിടൽ പാനൽ അടയ്ക്കുമ്പോൾ ഇനി മറ്റൊരു ഉപകരണമോ Kaze-ന്റെ ശൂന്യമായ സ്ക്രീനോ മിന്നിമറയില്ല.',
      'വരുന്ന ഫയലുകൾ പരിശോധിക്കുമ്പോൾ നീളമുള്ള പേരുകളും ഒറ്റ വരിയിൽ കാണാം.',
    ],
    '0.1.0-alpha.3': [
      'കൈമാറ്റ പേജിൽ പുരോഗതി കാണാം. ഉപകരണത്തിന്റെ വരിയിൽ നിന്ന് ഫയലുകൾ സംരക്ഷിക്കുന്ന ഫോൾഡർ തുറക്കാം.',
      'വരുന്ന ഫയലുകളും സന്ദേശങ്ങളും ലിങ്കുകളും അതേ പേജിൽ പരിശോധിക്കാം. പൂർത്തിയായ ശേഷം മുമ്പത്തെ തിരഞ്ഞെടുപ്പിലേക്ക് മടങ്ങാം.',
      'മറ്റൊരു Android ആപ്പിൽ നിന്ന് പങ്കിടുമ്പോൾ Kaze പാനലിന് പിന്നിൽ ആ ആപ്പ് കാണാം.',
      'ഫയൽ എക്സ്പ്ലോററിലെ **അയയ്ക്കുക** മെനുവിൽ Kaze കണ്ടെത്താം.',
    ],
    '0.1.0-alpha.2': [
      'കമ്പ്യൂട്ടറിലെ വിൻഡോയുടെ വലുപ്പം മാറ്റുമ്പോഴും പരമാവധി വലുതാക്കുമ്പോഴും പഴയപടിയാക്കുമ്പോഴും അടുത്തുള്ള ഉപകരണങ്ങളും തിരഞ്ഞെടുത്ത ഫയലുകളും അടുത്തടുത്ത് കാണാം.',
      'ക്രമീകരണങ്ങളിൽ **വിൻഡോയുടെ വലുപ്പവും സ്ഥാനവും ഓർത്തുവയ്ക്കുക** ഓണാക്കുക. Kaze വീണ്ടും തുറക്കുമ്പോൾ വിൻഡോ അവസാനം ഉണ്ടായിരുന്ന സാധാരണ വലുപ്പത്തിൽ തുറക്കും.',
    ],
    '0.1.0-alpha.1': [
      'കമ്പ്യൂട്ടറിൽ നിന്ന് ഫയലുകൾ അയയ്ക്കുക അല്ലെങ്കിൽ അടുത്ത ബാച്ച് സ്വീകരിക്കാൻ ഫോൾഡർ തിരഞ്ഞെടുക്കുക.',
      'ഫോണിലെ ആപ്പിൽ നിന്ന് പങ്കിടുക. തിരഞ്ഞെടുപ്പ് പരിശോധിച്ച് ഒന്നോ അതിലധികമോ ഉപകരണങ്ങൾ തിരഞ്ഞെടുക്കുക.',
      'ഉറവിടവും ലക്ഷ്യസ്ഥാനവും പിന്തുണയ്ക്കുന്നുണ്ടെങ്കിൽ അവസാനം തിരുത്തിയ യഥാർഥ സമയം നിലനിർത്തും.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ml extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version}-ലെ പുതിയ കാര്യങ്ങൾ';
  @override
  late final _Translations$whatsNewPage$changes$ml changes = _Translations$whatsNewPage$changes$ml._(_root);
}

// Path: dialogs
class _Translations$dialogs$ml extends Translations$dialogs$en {
  _Translations$dialogs$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ml addFile = _Translations$dialogs$addFile$ml._(_root);
  @override
  late final _Translations$dialogs$openFile$ml openFile = _Translations$dialogs$openFile$ml._(_root);
  @override
  late final _Translations$dialogs$addressInput$ml addressInput = _Translations$dialogs$addressInput$ml._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ml cancelSession = _Translations$dialogs$cancelSession$ml._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ml cannotOpenFile = _Translations$dialogs$cannotOpenFile$ml._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ml encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ml._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ml errorDialog = _Translations$dialogs$errorDialog$ml._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ml favoriteDialog = _Translations$dialogs$favoriteDialog$ml._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ml favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ml._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ml favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ml._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ml fileInfo = _Translations$dialogs$fileInfo$ml._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ml fileNameInput = _Translations$dialogs$fileNameInput$ml._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ml historyClearDialog = _Translations$dialogs$historyClearDialog$ml._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ml localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ml._(_root);
  @override
  late final _Translations$dialogs$messageInput$ml messageInput = _Translations$dialogs$messageInput$ml._(_root);
  @override
  late final _Translations$dialogs$noFiles$ml noFiles = _Translations$dialogs$noFiles$ml._(_root);
  @override
  late final _Translations$dialogs$noPermission$ml noPermission = _Translations$dialogs$noPermission$ml._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ml notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ml._(_root);
  @override
  late final _Translations$dialogs$qr$ml qr = _Translations$dialogs$qr$ml._(_root);
  @override
  late final _Translations$dialogs$quickActions$ml quickActions = _Translations$dialogs$quickActions$ml._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ml quickSaveNotice = _Translations$dialogs$quickSaveNotice$ml._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ml quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ml._(_root);
  @override
  late final _Translations$dialogs$pin$ml pin = _Translations$dialogs$pin$ml._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ml sendModeHelp = _Translations$dialogs$sendModeHelp$ml._(_root);
  @override
  late final _Translations$dialogs$zoom$ml zoom = _Translations$dialogs$zoom$ml._(_root);
}

// Path: sanitization
class _Translations$sanitization$ml extends Translations$sanitization$en {
  _Translations$sanitization$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ഫയലിന്റെ പേര് ആവശ്യമാണ്';
  @override
  String get invalid => 'ഫയലിന്റെ പേരിൽ അംഗീകാരമില്ലാത്ത അക്ഷരങ്ങൾ ഉണ്ട്';
}

// Path: tray
class _Translations$tray$ml extends Translations$tray$en {
  _Translations$tray$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze-ൽ നിന്ന് പുറത്തുകടക്കുക';
  @override
  String get closeWindows => 'പുറത്തുകടക്കുക';
}

// Path: web
class _Translations$web$ml extends Translations$web$en {
  _Translations$web$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN നൽകുക';
  @override
  String get invalidPin => 'അസാധുവായ PIN';
  @override
  String get tooManyAttempts => 'വളരെയധികം തവണ ശ്രമിച്ചു';
  @override
  String get rejected => 'നിരസിച്ചു';
  @override
  String get files => 'ഫയലുകൾ';
  @override
  String get fileName => 'ഫയലിന്റെ പേര്';
  @override
  String get size => 'വലുപ്പം';
}

// Path: assetPicker
class _Translations$assetPicker$ml extends Translations$assetPicker$en {
  _Translations$assetPicker$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'സ്ഥിരീകരിക്കുക';
  @override
  String get cancel => 'റദ്ദാക്കുക';
  @override
  String get edit => 'തിരുത്തുക';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'ലോഡ് ചെയ്യാനായില്ല';
  @override
  String get original => 'അസൽ';
  @override
  String get preview => 'പ്രിവ്യൂ';
  @override
  String get select => 'തിരഞ്ഞെടുക്കുക';
  @override
  String get emptyList => 'പട്ടിക ശൂന്യമാണ്';
  @override
  String get unSupportedAssetType => 'ഈ ഫയൽ തരം പിന്തുണയ്ക്കുന്നില്ല.';
  @override
  String get unableToAccessAll => 'ഉപകരണത്തിലെ എല്ലാ ഫയലുകളും ലഭ്യമല്ല';
  @override
  String get viewingLimitedAssetsTip => 'ആപ്പിന് അനുമതിയുള്ള ഫയലുകളും ആൽബങ്ങളും മാത്രം കാണാം.';
  @override
  String get changeAccessibleLimitedAssets => 'ലഭ്യമായ ഫയലുകൾ മാറ്റാൻ ടാപ്പ് ചെയ്യുക';
  @override
  String get accessAllTip =>
      'ആപ്പിന് ചില ഫയലുകൾ മാത്രമേ ലഭ്യമാകൂ. സിസ്റ്റം ക്രമീകരണങ്ങളിൽ ഉപകരണത്തിലെ എല്ലാ മീഡിയയും ഉപയോഗിക്കാൻ ആപ്പിന് അനുമതി നൽകുക.';
  @override
  String get goToSystemSettings => 'സിസ്റ്റം ക്രമീകരണങ്ങളിലേക്ക് പോകുക';
  @override
  String get accessLimitedAssets => 'പരിമിതമായ അനുമതിയോടെ തുടരുക';
  @override
  String get accessiblePathName => 'ലഭ്യമായ ഫയലുകൾ';
  @override
  String get sTypeAudioLabel => 'ഓഡിയോ';
  @override
  String get sTypeImageLabel => 'ചിത്രം';
  @override
  String get sTypeVideoLabel => 'വീഡിയോ';
  @override
  String get sTypeOtherLabel => 'മറ്റ് മീഡിയ';
  @override
  String get sActionPlayHint => 'പ്ലേ ചെയ്യുക';
  @override
  String get sActionPreviewHint => 'പ്രിവ്യൂ';
  @override
  String get sActionSelectHint => 'തിരഞ്ഞെടുക്കുക';
  @override
  String get sActionSwitchPathLabel => 'പാത മാറ്റുക';
  @override
  String get sActionUseCameraHint => 'ക്യാമറ ഉപയോഗിക്കുക';
  @override
  String get sNameDurationLabel => 'ദൈർഘ്യം';
  @override
  String get sUnitAssetCountLabel => 'എണ്ണം';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ml extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'പോർട്ട്:';
  @override
  String get alias => 'ഉപകരണത്തിന്റെ പേര്:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ml extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'ഓരോ തവണയും ചോദിക്കുക';
  @override
  String get favorites => 'പ്രിയപ്പെട്ട ഉപകരണങ്ങൾ മാത്രം';
  @override
  String get on => 'എല്ലാ ഉപകരണങ്ങളും';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ml extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'ഉള്ളടക്കം തിരഞ്ഞെടുക്കുക';
  @override
  String get contentHint => 'ഫയലുകൾ, ഫോൾഡറുകൾ, ഫോട്ടോകൾ അല്ലെങ്കിൽ ടെക്സ്റ്റ്';
  @override
  String get receiverOff => 'സ്വീകരിക്കൽ ഓഫാണ്';
  @override
  String get stoppingReceiver => 'സ്വീകരിക്കൽ നിർത്തുന്നു';
  @override
  String get receiverInUse => 'കൈമാറ്റവും പങ്കിടലും പൂർത്തിയായ ശേഷം ഇത് മാറ്റാം.';
  @override
  String get receiverChanged => 'സ്വീകരിക്കൽ നില മാറിയിട്ടുണ്ട്. പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get receiverStopFailed => 'സ്വീകരിക്കൽ നിർത്തിയെന്ന് സ്ഥിരീകരിക്കാനായില്ല.';
  @override
  String selected({required Object n}) => 'തിരഞ്ഞെടുത്തത്: ${n}';
  @override
  String get clear => 'മായ്ക്കുക';
  @override
  String get cleared => 'തിരഞ്ഞെടുപ്പ് നീക്കി';
  @override
  String get undo => 'പഴയപടിയാക്കുക';
  @override
  String get newDevice => 'ഉപകരണം ചേർക്കുക';
  @override
  String get to => 'സ്വീകർത്താവ്';
  @override
  String several({required Object n}) => '${n} ഉപകരണങ്ങളിലേക്ക് അയയ്ക്കുക';
  @override
  String get link => 'ലിങ്ക്';
  @override
  String get browse => 'ഫയലുകൾ കാണുക';
  @override
  String get browseHint => 'സിസ്റ്റത്തിലെ ഫയൽ പിക്കറിൽ ഒന്നിലധികം ഫയലുകൾ തിരഞ്ഞെടുക്കുക';
  @override
  String get folder => 'ഫോൾഡർ തിരഞ്ഞെടുക്കുക';
  @override
  String get folderHint => 'ഉപഫോൾഡറുകളിലെ ഫയലുകളും ഉൾപ്പെടുത്തുക';
  @override
  String get emptyFolder => 'ഈ ഫോൾഡറിൽ അയയ്ക്കാൻ ഫയലുകളില്ല.';
  @override
  String get receive => 'ഫയലുകൾ സ്വീകരിക്കണോ?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ml extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'അയയ്ക്കാൻ തയ്യാർ';
  @override
  String get empty => 'ഒന്നും തിരഞ്ഞെടുത്തിട്ടില്ല';
  @override
  String pasteHint({required Object shortcut}) => 'ഫയലുകൾ, ചിത്രങ്ങൾ അല്ലെങ്കിൽ ടെക്സ്റ്റ് പേസ്റ്റ് ചെയ്യാൻ ${shortcut} അമർത്തുക';
  @override
  String get remove => 'തിരഞ്ഞെടുപ്പിൽ നിന്ന് നീക്കുക';
  @override
  String get clear => 'തിരഞ്ഞെടുപ്പ് മായ്ക്കുക';
  @override
  String get title => 'തിരഞ്ഞെടുപ്പ്';
  @override
  String files({required Object files}) => 'തിരഞ്ഞെടുത്ത ഫയലുകൾ: ${files}';
  @override
  String size({required Object size}) => 'വലുപ്പം: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ml extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'ക്യാമറ';
  @override
  String get albums => 'ആൽബങ്ങൾ';
  @override
  String get images => 'ചിത്രങ്ങൾ';
  @override
  String get audio => 'ഓഡിയോ';
  @override
  String get videos => 'വീഡിയോകൾ';
  @override
  String get otherFiles => 'മറ്റ് ഫയലുകൾ';
  @override
  String get file => 'ഫയൽ';
  @override
  String get folder => 'ഫോൾഡർ';
  @override
  String get media => 'മീഡിയ';
  @override
  String get text => 'ടെക്സ്റ്റ്';
  @override
  String get app => 'ആപ്പ്';
  @override
  String get clipboard => 'ക്ലിപ്പ്ബോർഡ്';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ml extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'ഒരു സ്വീകർത്താവ്';
  @override
  String get multiple => 'ഒന്നിലധികം സ്വീകർത്താക്കൾ';
  @override
  String get link => 'ലിങ്ക് വഴി പങ്കിടുക';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ml extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'പൊതുവായത്';
  @override
  String get brightness => 'തീം';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ml brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ml._(
    _root,
  );
  @override
  String get color => 'നിറം';
  @override
  late final _Translations$settingsTab$general$colorOptions$ml colorOptions = _Translations$settingsTab$general$colorOptions$ml._(_root);
  @override
  String get language => 'ഭാഷ';
  @override
  late final _Translations$settingsTab$general$languageOptions$ml languageOptions = _Translations$settingsTab$general$languageOptions$ml._(_root);
  @override
  String get saveWindowPlacement => 'പുറത്തുകടക്കുമ്പോൾ വിൻഡോയുടെ സ്ഥാനം സംരക്ഷിക്കുക';
  @override
  String get saveWindowPlacementWindows => 'വിൻഡോയുടെ വലുപ്പവും സ്ഥാനവും ഓർത്തുവയ്ക്കുക';
  @override
  String get alwaysOnTop => 'എപ്പോഴും മുകളിൽ';
  @override
  String get alwaysOnTopUnavailable => 'Wayland-ൽ പിന്തുണയില്ല';
  @override
  String get minimizeToTray => 'അടയ്ക്കുമ്പോൾ സിസ്റ്റം ട്രേയിലേക്കോ മെനു ബാറിലേക്കോ ചുരുക്കുക';
  @override
  String get launchAtStartup => 'ലോഗിൻ ചെയ്ത ശേഷം സ്വയം ആരംഭിക്കുക';
  @override
  String get launchMinimized => 'സ്വയം ആരംഭിക്കുമ്പോൾ വിൻഡോ മറയ്ക്കുക';
  @override
  String get showInContextMenu => 'ഫയൽ എക്സ്പ്ലോററിലെ മെനുകളിൽ Kaze കാണിക്കുക';
  @override
  String get contextMenuHint =>
      'ഫയലുകളിൽ റൈറ്റ് ക്ലിക്ക് ചെയ്ത് അയയ്ക്കുക → Kaze തിരഞ്ഞെടുക്കുക. ഒരു ഫോൾഡറിൽ ഫയലുകൾ സ്വീകരിക്കാൻ അതിലെ ഒഴിഞ്ഞ സ്ഥലത്ത് റൈറ്റ് ക്ലിക്ക് ചെയ്യുക.';
  @override
  String get softwareRendering => 'സോഫ്റ്റ്‌വെയർ റെൻഡറിംഗ്';
  @override
  String get softwareRenderingDescription =>
      'വിൻഡോ ശൂന്യമായി തുടരുകയോ ശരിയായി കാണാതിരിക്കുകയോ തുടങ്ങിയ ഉടൻ അടയുകയോ ചെയ്താൽ ഇത് ഉപയോഗിക്കുക. വീണ്ടും ആരംഭിക്കുമ്പോൾ പ്രാബല്യത്തിൽ വരും.';
  @override
  String get animations => 'അനിമേഷനുകൾ';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ml extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'സ്വീകരിക്കുക';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'സ്വയം പൂർത്തിയാക്കുക';
  @override
  String get destination => 'സംരക്ഷിക്കേണ്ട ഫോൾഡർ';
  @override
  String get downloads => 'ഡൗൺലോഡുകൾ';
  @override
  String get saveToGallery => 'മീഡിയ ഗാലറിയിൽ സംരക്ഷിക്കുക';
  @override
  String get saveToHistory => 'ചരിത്രത്തിൽ സംരക്ഷിക്കുക';
  @override
  String get verifyChecksums => 'ഫയലുകൾ സ്വീകരിക്കുമ്പോൾ ചെക്ക്സം പരിശോധിക്കുക';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ml extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'അയയ്ക്കുക';
  @override
  String get shareViaLinkAutoAccept => '“ലിങ്ക് വഴി പങ്കിടുക” രീതിയിൽ അഭ്യർത്ഥനകൾ സ്വയം സ്വീകരിക്കുക';
  @override
  String get createChecksums => 'ഫയലുകൾ അയയ്ക്കുമ്പോൾ ചെക്ക്സം സൃഷ്ടിക്കുക';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ml extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'നെറ്റ്‌വർക്ക്';
  @override
  String get needRestart => 'മാറ്റങ്ങൾ പ്രയോഗിക്കാൻ ഫയൽ സ്വീകരിക്കൽ സേവനം പുനരാരംഭിക്കുക';
  @override
  String get server => 'ഫയൽ സ്വീകരിക്കൽ സേവനം';
  @override
  String get alias => 'ഉപകരണത്തിന്റെ പേര്';
  @override
  String get deviceType => 'ഉപകരണത്തിന്റെ തരം';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ml deviceTypes = _Translations$settingsTab$network$deviceTypes$ml._(_root);
  @override
  String get deviceModel => 'ഉപകരണത്തിന്റെ മോഡൽ';
  @override
  String get port => 'പോർട്ട്';
  @override
  String get network => 'നെറ്റ്‌വർക്ക്';
  @override
  late final _Translations$settingsTab$network$networkOptions$ml networkOptions = _Translations$settingsTab$network$networkOptions$ml._(_root);
  @override
  String get discoveryTimeout => 'തിരയാനുള്ള സമയപരിധി (മില്ലിസെക്കൻഡ്)';
  @override
  String get invalidTimeout => 'പൂജ്യത്തേക്കാൾ വലിയ പൂർണസംഖ്യ മില്ലിസെക്കൻഡിൽ നൽകുക.';
  @override
  String get useSystemName => 'ഈ സിസ്റ്റത്തിന്റെ പേര് ഉപയോഗിക്കുക';
  @override
  String get generateRandomAlias => 'ഉപകരണത്തിന് പേര് സൃഷ്ടിക്കുക';
  @override
  String portWarning({required Object defaultPort}) =>
      'മറ്റൊരു പോർട്ട് ഉപയോഗിക്കുന്നതിനാൽ മറ്റ് ഉപകരണങ്ങൾക്ക് ഈ ഉപകരണം കണ്ടെത്താൻ കഴിഞ്ഞേക്കില്ല. ഡിഫോൾട്ട് പോർട്ട് ${defaultPort} ആണ്.';
  @override
  String get encryption => 'എൻക്രിപ്ഷൻ';
  @override
  String get multicastGroup => 'മൾട്ടികാസ്റ്റ് വിലാസം';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'മറ്റൊരു മൾട്ടികാസ്റ്റ് വിലാസം ഉപയോഗിക്കുന്നതിനാൽ മറ്റ് ഉപകരണങ്ങൾക്ക് ഈ ഉപകരണം കണ്ടെത്താൻ കഴിഞ്ഞേക്കില്ല. ഡിഫോൾട്ട് വിലാസം ${defaultMulticast} ആണ്.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ml extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'മറ്റുള്ളവ';
  @override
  String get support => 'LocalSend-നെ പിന്തുണയ്ക്കുക';
  @override
  String get donate => 'സംഭാവന ചെയ്യുക';
  @override
  String get privacyPolicy => 'സ്വകാര്യത നയം';
  @override
  String get termsOfUse => 'ഉപയോഗ നിബന്ധനകൾ';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ml extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'ഈ പ്രവർത്തനം പൂർത്തിയാക്കാനായില്ല. അനുമതികളോ ഫയർവാൾ ക്രമീകരണങ്ങളോ സ്വയം പരിശോധിക്കുക.';
  @override
  String confirm({required Object port}) =>
      'എല്ലാ നെറ്റ്‌വർക്ക് പ്രൊഫൈലുകളിലും ${port} പോർട്ടിലേക്കുള്ള TCP, UDP കണക്ഷനുകൾ ഈ നിയമങ്ങൾ അനുവദിക്കും. Windows അഡ്മിനിസ്ട്രേറ്ററുടെ അനുമതി ചോദിക്കും.';
  @override
  String get preview => 'ഫയർവാൾ കമാൻഡുകൾ പരിശോധിക്കുക';
  @override
  String get symptom => 'അയയ്ക്കാം, പക്ഷേ സ്വീകരിക്കാനാകുന്നില്ല';
  @override
  String solution({required Object port}) =>
      '${port} പോർട്ടിലേക്കുള്ള TCP, UDP കണക്ഷനുകൾ സ്വീകരിക്കാൻ ഫയർവാൾ Kaze-നെ അനുവദിക്കുന്നുണ്ടോ എന്ന് നോക്കുക.';
  @override
  String get openFirewall => 'ഫയർവാൾ ക്രമീകരണങ്ങൾ തുറക്കുക';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ml extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ഉപകരണം കണ്ടെത്താനാകുന്നില്ല';
  @override
  String get solution =>
      'രണ്ട് ഉപകരണങ്ങളും ഒരേ ലോക്കൽ നെറ്റ്‌വർക്കിൽ ബന്ധിപ്പിക്കുക. പോർട്ട്, മൾട്ടികാസ്റ്റ് വിലാസം, എൻക്രിപ്ഷൻ ക്രമീകരണങ്ങൾ എന്നിവ താരതമ്യം ചെയ്യുക. ഉപകരണങ്ങളുടെ പട്ടികയിൽ നിന്ന് IP വിലാസം വഴിയും ബന്ധിപ്പിക്കാം.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ml extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'രണ്ട് ഉപകരണങ്ങൾക്കും ബന്ധപ്പെടാനാകുന്നില്ല';
  @override
  String get solution =>
      'രണ്ട് ഉപകരണങ്ങളിലും സ്വീകരിക്കൽ ഓണാണെന്ന് ഉറപ്പാക്കുക. ചില അതിഥി നെറ്റ്‌വർക്കുകൾ ഉപകരണങ്ങളെ വേർതിരിക്കും. പരസ്പരം ബന്ധപ്പെടാൻ അനുവദിക്കുന്ന നെറ്റ്‌വർക്ക് പരീക്ഷിക്കുക.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ml extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'ഫയൽ തുറക്കുക';
  @override
  String get showInFolder => 'ഫോൾഡറിൽ കാണിക്കുക';
  @override
  String get info => 'വിവരങ്ങൾ';
  @override
  String get deleteFromHistory => 'ചരിത്രത്തിൽ നിന്ന് നീക്കുക';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ml extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'പേര്';
  @override
  String get version => 'പതിപ്പ്';
  @override
  String protocol({required Object version}) => 'പ്രോട്ടോക്കോൾ v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ml extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'കണക്ഷൻ വിവരങ്ങൾ';
  @override
  String get copy => 'വിലാസവും പോർട്ടും പകർത്തുക';
  @override
  String get encrypted => 'എൻക്രിപ്റ്റ് ചെയ്ത കണക്ഷൻ';
  @override
  String get unencrypted => 'എൻക്രിപ്ഷൻ ഇല്ലാത്ത കണക്ഷൻ';
  @override
  String get mixed => 'ചില വിലാസങ്ങളിൽ എൻക്രിപ്ഷൻ ഇല്ല';
  @override
  String get unavailable => 'ലോക്കൽ വിലാസം ലഭ്യമല്ല';
  @override
  String get you => 'നിങ്ങൾ';
  @override
  String get outgoing => 'ഈ ഉപകരണത്തിൽ നിന്ന്';
  @override
  String get incoming => 'മറ്റേ ഉപകരണത്തിൽ നിന്ന്';
  @override
  String get unreachable => 'ഒരു വിലാസത്തിലേക്കും ബന്ധപ്പെടാനായില്ല';
  @override
  String get works => 'പ്രവർത്തിക്കുന്നു';
  @override
  String get notTested => 'പരിശോധിച്ചിട്ടില്ല';
  @override
  String get failed => 'പരാജയപ്പെട്ടു';
  @override
  String get notSeen => 'കണ്ടിട്ടില്ല';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ml extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'കണക്ഷൻ ചരിത്രം';
  @override
  String get empty => 'ഇതുവരെ കണക്ഷനുകളൊന്നും രേഖപ്പെടുത്തിയിട്ടില്ല.';
  @override
  String get refresh => 'ചരിത്രം പുതുക്കുക';
  @override
  String get copy => 'കണക്ഷൻ ചരിത്രം പകർത്തുക';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) വഴി ബന്ധിപ്പിച്ചു';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) വഴി ബന്ധിപ്പിക്കാനായില്ല. ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'മറ്റേ ഉപകരണം ${protocol} (${host}) വഴി ബന്ധപ്പെട്ടു';
  @override
  String multicastInbound({required Object host}) => 'മൾട്ടികാസ്റ്റ് അറിയിപ്പ് ലഭിച്ചു (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ml extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ml title = _Translations$progressPage$total$title$ml._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ഫയലുകൾ: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'വലുപ്പം: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'വേഗത: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ml extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    m,
    other: '${m} മിനിറ്റ്',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ml'))(
    h,
    other: '${h} മണിക്കൂർ',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ml extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ml v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ml._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ml extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'തിരഞ്ഞെടുപ്പിലേക്ക് ചേർക്കുക';
  @override
  String get content => 'എന്താണ് ചേർക്കേണ്ടത്?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ml extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഫയൽ തുറക്കുക';
  @override
  String get content => 'ലഭിച്ച ഫയൽ നിങ്ങൾക്കു തുറക്കണമോ?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ml extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഉപകരണവുമായി ബന്ധിപ്പിക്കുക';
  @override
  String get hashtag => 'ഹാഷ്ടാഗ്';
  @override
  String get ip => 'IP വിലാസം';
  @override
  String get recentlyUsed => 'അടുത്തിടെ ഉപയോഗിച്ചത്: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ml extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഈ കൈമാറ്റം നിർത്തണോ?';
  @override
  String get content => 'കൈമാറ്റം പൂർത്തിയാകാത്ത ഫയലുകൾ വീണ്ടും അയയ്ക്കേണ്ടിവരും.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ml extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഫയൽ തുറക്കാൻ കഴിയുന്നില്ല';
  @override
  String content({required Object file}) => '“${file}” മറ്റൊരിടത്തേക്ക് നീക്കിയോ പേര് മാറ്റിയോ നീക്കം ചെയ്തോ എന്ന് പരിശോധിക്കുക.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ml extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'എൻക്രിപ്ഷൻ ഓഫാണ്';
  @override
  String get content => 'എൻക്രിപ്ഷൻ ഓഫായിരിക്കുമ്പോൾ എൻക്രിപ്റ്റ് ചെയ്യാത്ത HTTP വഴിയാണ് കൈമാറ്റം നടക്കുന്നത്.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ml extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ml extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'പ്രിയപ്പെട്ടവ';
  @override
  String get noFavorites => 'ഇതുവരെ പ്രിയപ്പെട്ട ഉപകരണങ്ങളില്ല.';
  @override
  String get addFavorite => 'ചേർക്കുക';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ml extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കുക';
  @override
  String content({required Object name}) => '“${name}” പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കണോ?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ml extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'ഈ ഉപകരണം ഇതിനകം പ്രിയപ്പെട്ടവയിലുണ്ട്. വിവരങ്ങൾ പുതുക്കാൻ സംരക്ഷിക്കുക.';
  @override
  String get titleAdd => 'പ്രിയപ്പെട്ടവയിൽ ചേർക്കുക';
  @override
  String get titleEdit => 'പ്രിയപ്പെട്ട ഉപകരണം തിരുത്തുക';
  @override
  String get name => 'ഉപകരണത്തിന്റെ പേര്';
  @override
  String get auto => '(സ്വയം)';
  @override
  String get ip => 'IP വിലാസം';
  @override
  String get port => 'പോർട്ട്';
  @override
  String get invalidPort => '1-നും 65535-നും ഇടയിലുള്ള ഒരു പൂർണ്ണസംഖ്യ നൽകുക.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ml extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഫയൽ വിവരങ്ങൾ';
  @override
  String get fileName => 'ഫയലിന്റെ പേര്:';
  @override
  String get path => 'പാത:';
  @override
  String get size => 'വലുപ്പം:';
  @override
  String get sender => 'അയച്ചയാൾ:';
  @override
  String get time => 'സമയം:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ml extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഫയലിന്റെ പേര് മാറ്റുക';
  @override
  String original({required Object original}) => 'പഴയ പേര്: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ml extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ചരിത്രം മായ്ക്കുക';
  @override
  String get content => 'ചരിത്രം മുഴുവൻ മായ്ക്കണോ?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ml extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'ക്രമീകരണങ്ങൾ തുറക്കാനായില്ല. Kaze-നുള്ള അനുമതികൾ നേരിട്ട് പരിശോധിക്കുക.';
  @override
  String get title => 'ലോക്കൽ നെറ്റ്‌വർക്ക് ഉപയോഗിക്കാൻ അനുവദിക്കുക';
  @override
  String get description =>
      'അടുത്തുള്ള ഉപകരണങ്ങൾ കണ്ടെത്താനും ഫയലുകൾ കൈമാറാനും സിസ്റ്റം ക്രമീകരണങ്ങളിൽ Kaze-ന് ലോക്കൽ നെറ്റ്‌വർക്ക് ഉപയോഗിക്കാൻ അനുമതി നൽകുക.';
  @override
  String get gotoSettings => 'ക്രമീകരണങ്ങൾ തുറക്കുക';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ml extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'സന്ദേശം ടൈപ്പ് ചെയ്യുക';
  @override
  String get multiline => 'ഒന്നിലധികം വരികൾ';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ml extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഫയലുകളൊന്നും തിരഞ്ഞെടുത്തില്ല';
  @override
  String get content => 'ദയവായി ഒരു ഫയൽ എങ്കിലും തിരഞ്ഞെടുക്കുക.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ml extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'അനുമതിയില്ല';
  @override
  String get content => 'പ്രവേശനം നിരസിച്ചു. ക്രമീകരണങ്ങളിൽ Kaze-നുള്ള അനുമതികൾ പരിശോധിക്കുക.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ml extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ലഭ്യമല്ല';
  @override
  String get content => 'ഈ ഫീച്ചർ ലഭ്യമായത് ഇവിടെ മാത്രം:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ml extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR കോഡ്';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ml extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ഒന്നിലധികം പേരുകൾ ഒരുമിച്ച് മാറ്റുക';
  @override
  String get counter => 'ക്രമനമ്പറുകൾ';
  @override
  String get prefix => 'പേരിന്റെ തുടക്കത്തിൽ ചേർക്കേണ്ടത്';
  @override
  String get padZero => 'തുടക്കത്തിൽ പൂജ്യങ്ങൾ ചേർക്കുക';
  @override
  String get sortBeforeCount => 'ആദ്യം പേര് അനുസരിച്ച് ക്രമീകരിക്കുക';
  @override
  String get random => 'ക്രമരഹിതം';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ml extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'ഈ നെറ്റ്‌വർക്കിലെ ആർക്കും നിങ്ങളോട് ചോദിക്കാതെ ഫയലുകൾ അയയ്ക്കാം.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ml extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'പ്രിയപ്പെട്ടവയുടെ പട്ടികയിലുള്ള ഉപകരണങ്ങളിൽ നിന്നുള്ള ഫയലുകൾ Kaze സ്വയം സ്വീകരിക്കും.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ml extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ഡൗൺലോഡ് ലിങ്ക് തുറക്കാൻ ഈ PIN ആവശ്യമാണ്.';
  @override
  String get receiveHint => 'ഈ ഉപകരണത്തിലേക്ക് ഫയലുകൾ അയയ്ക്കാൻ അയയ്ക്കുന്നയാൾക്ക് ഈ PIN ആവശ്യമാണ്.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN തെറ്റാണ്. വീണ്ടും ശ്രമിക്കുക.';
  @override
  String get setTitle => 'PIN സജ്ജമാക്കുക';
  @override
  String get title => 'PIN നൽകുക';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ml extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'അയയ്ക്കുന്ന രീതികൾ';
  @override
  String get single => 'ഒരു ഉപകരണത്തിലേക്ക് അയയ്ക്കുക. കൈമാറ്റം പൂർത്തിയാകുമ്പോൾ തിരഞ്ഞെടുപ്പ് മായും.';
  @override
  String get multiple => 'മറ്റ് ഉപകരണങ്ങളിലേക്കും അയയ്ക്കാൻ തിരഞ്ഞെടുപ്പ് നിലനിർത്തുക.';
  @override
  String get link => 'ഒരേ നെറ്റ്‌വർക്കിലുള്ളവർക്ക് ബ്രൗസറിൽ നിന്ന് തിരഞ്ഞെടുത്ത ഫയലുകൾ ഡൗൺലോഡ് ചെയ്യാൻ ലിങ്ക് പങ്കിടുക.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ml extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ലിങ്ക് വലുതാക്കുക';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ml extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'സിസ്റ്റം';
  @override
  String get dark => 'ഇരുണ്ട';
  @override
  String get light => 'വെളിച്ചമുള്ള';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ml extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'സിസ്റ്റം';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'ഇഷ്ടാനുസൃതം';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ml extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'സിസ്റ്റം';
  @override
  String get search => 'ഭാഷകൾ തിരയുക';
  @override
  String get noResults => 'പൊരുത്തപ്പെടുന്ന ഭാഷകളില്ല';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ml extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'മൊബൈൽ';
  @override
  String get desktop => 'കമ്പ്യൂട്ടർ';
  @override
  String get web => 'ബ്രൗസർ';
  @override
  String get headless => 'കമാൻഡ് ലൈൻ';
  @override
  String get server => 'സെർവർ';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ml extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'മുഴുവൻ';
  @override
  String get filtered => 'ഫിൽട്ടർ ചെയ്തത്';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ml extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'മൊത്തം പുരോഗതി (${time})';
  @override
  String get finishedError => 'പിശകോടെ പൂർത്തിയായി';
  @override
  String get canceledSender => 'അയച്ചയാൾ റദ്ദാക്കി';
  @override
  String get canceledReceiver => 'സ്വീകർത്താവ് റദ്ദാക്കി';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ml extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ml._(TranslationsMl root) : this._root = root, super.internal(root);

  final TranslationsMl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'എൻക്രിപ്ഷൻ ഇനി കൈമാറ്റങ്ങളെ മന്ദഗതിയിലാക്കില്ല. നിങ്ങൾ മുമ്പ് അത് ഓഫാക്കിയിരുന്നെങ്കിൽ ഈ ഉപകരണത്തിൽ അത് വീണ്ടും പ്രവർത്തനക്ഷമമാക്കിയിട്ടുണ്ട്.',
    'പ്രിയപ്പെട്ടവയിൽ നിന്നുള്ള അഭ്യർത്ഥനകൾ ഇപ്പോൾ സ്വയമേവ സ്വീകരിക്കുന്നു. ഇത് സ്ഥിരസ്ഥിതിയിൽ പ്രവർത്തനക്ഷമമാണ്, ക്രമീകരണങ്ങളിൽ പ്രവർത്തനരഹിതമാക്കാം.',
    'Android-ൽ, ആപ്പ് പശ്ചാത്തലത്തിലായിരിക്കുമ്പോഴോ സ്ക്രീൻ ഓഫായിരിക്കുമ്പോഴോ കൈമാറ്റങ്ങൾ തുടരുന്നു. iOS-ൽ, ആപ്പ് ഇപ്പോഴും ഫോർഗ്രൗണ്ടിൽ തുടരണം.',
  ];
}
