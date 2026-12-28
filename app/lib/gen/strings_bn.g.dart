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
class TranslationsBn extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsBn({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.bn,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <bn>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsBn _root = this; // ignore: unused_field

  @override
  TranslationsBn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsBn(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$bn safety = _Translations$safety$bn._(_root);
  @override
  late final _Translations$failures$bn failures = _Translations$failures$bn._(_root);
  @override
  late final _Translations$general$bn general = _Translations$general$bn._(_root);
  @override
  late final _Translations$receiveTab$bn receiveTab = _Translations$receiveTab$bn._(_root);
  @override
  late final _Translations$favoriteDevices$bn favoriteDevices = _Translations$favoriteDevices$bn._(_root);
  @override
  late final _Translations$sendTab$bn sendTab = _Translations$sendTab$bn._(_root);
  @override
  late final _Translations$settingsTab$bn settingsTab = _Translations$settingsTab$bn._(_root);
  @override
  late final _Translations$troubleshootPage$bn troubleshootPage = _Translations$troubleshootPage$bn._(_root);
  @override
  late final _Translations$networkInterfacesPage$bn networkInterfacesPage = _Translations$networkInterfacesPage$bn._(_root);
  @override
  late final _Translations$receiveHistoryPage$bn receiveHistoryPage = _Translations$receiveHistoryPage$bn._(_root);
  @override
  late final _Translations$apkPickerPage$bn apkPickerPage = _Translations$apkPickerPage$bn._(_root);
  @override
  late final _Translations$deviceDetailsPage$bn deviceDetailsPage = _Translations$deviceDetailsPage$bn._(_root);
  @override
  late final _Translations$verifyPage$bn verifyPage = _Translations$verifyPage$bn._(_root);
  @override
  late final _Translations$receivePage$bn receivePage = _Translations$receivePage$bn._(_root);
  @override
  late final _Translations$receiveOptionsPage$bn receiveOptionsPage = _Translations$receiveOptionsPage$bn._(_root);
  @override
  late final _Translations$sendPage$bn sendPage = _Translations$sendPage$bn._(_root);
  @override
  late final _Translations$progressPage$bn progressPage = _Translations$progressPage$bn._(_root);
  @override
  late final _Translations$webSharePage$bn webSharePage = _Translations$webSharePage$bn._(_root);
  @override
  late final _Translations$webReceivePage$bn webReceivePage = _Translations$webReceivePage$bn._(_root);
  @override
  late final _Translations$aboutPage$bn aboutPage = _Translations$aboutPage$bn._(_root);
  @override
  late final _Translations$donationPage$bn donationPage = _Translations$donationPage$bn._(_root);
  @override
  late final _Translations$diagnostics$bn diagnostics = _Translations$diagnostics$bn._(_root);
  @override
  late final _Translations$changelogPage$bn changelogPage = _Translations$changelogPage$bn._(_root);
  @override
  late final _Translations$whatsNewPage$bn whatsNewPage = _Translations$whatsNewPage$bn._(_root);
  @override
  late final _Translations$aliasGenerator$bn aliasGenerator = _Translations$aliasGenerator$bn._(_root);
  @override
  late final _Translations$dialogs$bn dialogs = _Translations$dialogs$bn._(_root);
  @override
  late final _Translations$sanitization$bn sanitization = _Translations$sanitization$bn._(_root);
  @override
  late final _Translations$tray$bn tray = _Translations$tray$bn._(_root);
  @override
  late final _Translations$web$bn web = _Translations$web$bn._(_root);
  @override
  late final _Translations$assetPicker$bn assetPicker = _Translations$assetPicker$bn._(_root);
}

// Path: safety
class _Translations$safety$bn extends Translations$safety$en {
  _Translations$safety$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'ডিভাইসের পরিচয় যাচাই হয়নি';
  @override
  String get review => 'গ্রহণ করার আগে উৎস যাচাই করুন';
  @override
  String get manual => 'ফাইল ম্যানেজার থেকে খুলুন';
  @override
  String get manualHint => 'Kaze ফাইলটি সংরক্ষণ করেছে, তবে এটি খুলবে না। খোলার আগে ফাইলের নাম ও উৎস যাচাই করুন।';
}

// Path: failures
class _Translations$failures$bn extends Translations$failures$en {
  _Translations$failures$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'ইতিহাস আপডেট করা যায়নি। আবার চেষ্টা করুন।';
  @override
  String get deviceName => 'ডিভাইসের নাম পাওয়া যায়নি। নিজে একটি নাম লিখুন বা নতুন নাম তৈরি করুন।';
  @override
  String get setting => 'এই সেটিং সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';
  @override
  String get pinLimit => 'আবার পাঠানোর আগে প্রাপককে PIN যাচাই করে ফাইল গ্রহণের পরিষেবা নতুন করে চালু করতে বলুন।';
  @override
  String get clipboardRead => 'ক্লিপবোর্ড পড়া যায়নি। আইটেমটি আবার কপি করে চেষ্টা করুন।';
  @override
  String get clipboardWrite => 'ক্লিপবোর্ড আপডেট করা যায়নি';
  @override
  String get clipboardWriteHint => 'Kaze-এ পৌঁছেছে। স্থানান্তরের বিবরণ থেকে কপি করুন।';
  @override
  String get clipboardRevoked => 'এই ডিভাইসের সঙ্গে ক্লিপবোর্ড সিঙ্ক বন্ধ আছে। স্বাভাবিকভাবে পাঠাতে নতুন স্থানান্তর শুরু করুন।';
  @override
  String get clipboardMissing => 'কপি করা একটি ফাইল আর পাওয়া যাচ্ছে না। আবার কপি করুন।';
  @override
  String get unreachable => 'প্রাপকের ডিভাইসে সংযোগ করা যাচ্ছে না';
  @override
  String get unreachableHint => 'দুটি ডিভাইস একই নেটওয়ার্কে যুক্ত করুন। অন্য ডিভাইসে Kaze খুলে ফাইল গ্রহণ চালু করুন।';
  @override
  String get address => 'এই ডিভাইসে সংযোগ করা যাচ্ছে না';
  @override
  String get addressHint => 'ঠিকানা ও পোর্ট যাচাই করুন। অন্য ডিভাইসটি ফাইল গ্রহণের জন্য প্রস্তুত কি না দেখুন।';
  @override
  String get localAddress => 'এটি এই ডিভাইসেরই ঠিকানা';
  @override
  String get localAddressHint => 'যে ডিভাইসে সংযোগ করতে চান তার ঠিকানা লিখুন।';
  @override
  String get identity => 'ডিভাইসটির পরিচয় যাচাই করা যায়নি';
  @override
  String get identityHint => 'অপর পক্ষের সঙ্গে ডিভাইসের তথ্য মিলিয়ে নিয়ে আবার ডিভাইসটি বেছে নিন।';
  @override
  String get timeout => 'সংযোগের সময়সীমা পেরিয়ে গেছে';
  @override
  String get timeoutHint => 'দুই ডিভাইসের সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';
  @override
  String get interrupted => 'স্থানান্তর মাঝপথে থেমে গেছে';
  @override
  String get interruptedHint => 'কোন ফাইলগুলো পৌঁছেছে দেখুন। আবার সংযোগ হলে প্রেরক বাকি ফাইলগুলো পাঠাতে পারবেন।';
  @override
  String get busy => 'আগের স্থানান্তর এখনও শেষ হয়নি';
  @override
  String get busyHint => 'একটু পরে আবার চেষ্টা করুন।';
  @override
  String get expired => 'অনুরোধের মেয়াদ শেষ';
  @override
  String get expiredHint => 'প্রেরককে ফাইলগুলো আবার পাঠাতে বলুন।';
  @override
  String get checksum => 'ফাইল যাচাইয়ে সমস্যা হয়েছে';
  @override
  String get checksumHint => 'প্রাপ্ত তথ্য মূল ফাইলের সঙ্গে মেলেনি। আবার স্থানান্তর করুন।';
  @override
  String get storage => 'পর্যাপ্ত জায়গা নেই';
  @override
  String get storageHint => 'জায়গা খালি করুন বা অন্য ফোল্ডার বেছে নিন। তারপর প্রেরককে বাকি ফাইলগুলো আবার পাঠাতে বলুন।';
  @override
  String get save => 'ফাইলটি সংরক্ষণ করা যায়নি';
  @override
  String get saveHint => 'গন্তব্য ফোল্ডার ও তাতে লেখার অনুমতি যাচাই করে প্রেরককে আবার চেষ্টা করতে বলুন।';
  @override
  String get unreadable => 'ফাইলটি পড়া যাচ্ছে না';
  @override
  String get unreadableHint => 'ফাইলটি এখনও সেখানে আছে কি না দেখে আবার বেছে নিন।';
  @override
  String get send => 'পাঠানো শেষ করা যায়নি';
  @override
  String get sendHint => 'বেছে নেওয়া ফাইল ও প্রাপকের ডিভাইস পরীক্ষা করে আবার চেষ্টা করুন।';
  @override
  String get receive => 'গ্রহণ শেষ করা যায়নি';
  @override
  String get receiveHint => 'গন্তব্য ফোল্ডার ও নেটওয়ার্ক পরীক্ষা করে প্রেরককে আবার চেষ্টা করতে বলুন।';
  @override
  String get notSent => 'পাঠানো হয়নি';
  @override
  String get notReceived => 'পাওয়া যায়নি';
  @override
  String get unconfirmed => 'পৌঁছানোর বিষয়টি নিশ্চিত করা যায়নি';
  @override
  String get unconfirmedHint => 'আবার পাঠানোর আগে প্রাপকের ডিভাইসে ফাইলগুলো পৌঁছেছে কি না দেখুন।';
  @override
  String get startup => 'Kaze চালু হয়নি';
  @override
  String get startupHint => 'Kaze বন্ধ করে আবার খুলুন।';
  @override
  String get receiver => 'ফাইল গ্রহণ চালু করা যায়নি। নেটওয়ার্ক ও পোর্টের সেটিংস পরীক্ষা করে আবার চেষ্টা করুন।';
  @override
  String get folder => 'ফোল্ডারটি খোলা যায়নি। এটি এখনও সেখানে আছে কি না দেখুন।';
  @override
  String get gallery => 'ছবি খোলা যায়নি। সংরক্ষিত ছবি ও ভিডিও দেখতে গ্যালারি অ্যাপ খুলুন।';
  @override
  String get destination => 'এই ফোল্ডারে সংরক্ষণ করা যাবে না। অন্য ফোল্ডার বেছে নিন।';
  @override
  String get copy => 'ক্লিপবোর্ডে কপি করা যায়নি। আবার চেষ্টা করুন।';
  @override
  String get openLink => 'লিঙ্কটি খোলা যায়নি। ঠিকানা যাচাই করুন বা লিঙ্কটি কপি করে ব্রাউজারে খুলুন।';
  @override
  String get logs => 'সংযোগের ইতিহাস লোড করা যায়নি';
  @override
  String get refreshLogs => 'হালনাগাদ করা যায়নি। আগের তথ্য দেখানো হচ্ছে।';
  @override
  String get shareLink => 'নেটওয়ার্ক পরীক্ষা করুন এবং ফাইল গ্রহণ চালু আছে কি না দেখে আবার চেষ্টা করুন।';
  @override
  String get share => 'এই আইটেমগুলো শেয়ার করা যায়নি। ফাইল বা ডিভাইস আবার বেছে নিন।';
  @override
  String get favorite => 'পছন্দের তালিকা আপডেট করা যায়নি। আবার চেষ্টা করুন।';
  @override
  String get nickname => 'ডাকনাম সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';
  @override
  String get summary => 'স্থানান্তর অসম্পূর্ণ';
}

// Path: general
class _Translations$general$bn extends Translations$general$en {
  _Translations$general$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'গ্রহণ করুন';
  @override
  String get accepted => 'গৃহীত';
  @override
  String get add => 'যোগ করুন';
  @override
  String get advanced => 'উন্নত';
  @override
  String get cancel => 'বাতিল করুন';
  @override
  String get close => 'বন্ধ করুন';
  @override
  String get confirm => 'নিশ্চিত করুন';
  @override
  String get continueStr => 'চালিয়ে যান';
  @override
  String get copy => 'কপি করুন';
  @override
  String get copiedToClipboard => 'ক্লিপবোর্ডে কপি করা হয়েছে';
  @override
  String get decline => 'প্রত্যাখ্যান করুন';
  @override
  String get done => 'সম্পন্ন';
  @override
  String get delete => 'মুছুন';
  @override
  String get edit => 'সম্পাদনা করুন';
  @override
  String get error => 'ত্রুটি';
  @override
  String get example => 'উদাহরণ';
  @override
  String get files => 'ফাইল';
  @override
  String get finished => 'শেষ হয়েছে';
  @override
  String get hide => 'লুকান';
  @override
  String get off => 'বন্ধ';
  @override
  String get offline => 'অফলাইন';
  @override
  String get on => 'চালু';
  @override
  String get online => 'অনলাইন';
  @override
  String get open => 'খুলুন';
  @override
  String get queue => 'সারি';
  @override
  String get quickSave => 'স্বয়ংক্রিয়ভাবে সংরক্ষণ করুন';
  @override
  String get quickSaveFromFavorites => 'পছন্দের ডিভাইসের ফাইল স্বয়ংক্রিয়ভাবে সংরক্ষণ করুন';
  @override
  String get renamed => 'নাম পরিবর্তন করা হয়েছে';
  @override
  String get reset => 'পরিবর্তন বাতিল করুন';
  @override
  String get restart => 'পুনরায় চালু করুন';
  @override
  String get settings => 'সেটিংস';
  @override
  String get skipped => 'এড়িয়ে যাওয়া হয়েছে';
  @override
  String get start => 'শুরু করুন';
  @override
  String get stop => 'থামান';
  @override
  String get save => 'সংরক্ষণ করুন';
  @override
  String get unchanged => 'অপরিবর্তিত';
  @override
  String get unknown => 'অজানা';
  @override
  String get noItemInClipboard => 'ক্লিপবোর্ডে কোনো আইটেম নেই।';
}

// Path: receiveTab
class _Translations$receiveTab$bn extends Translations$receiveTab$en {
  _Translations$receiveTab$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'গ্রহণ করুন';
  @override
  late final _Translations$receiveTab$infoBox$bn infoBox = _Translations$receiveTab$infoBox$bn._(_root);
  @override
  late final _Translations$receiveTab$quickSave$bn quickSave = _Translations$receiveTab$quickSave$bn._(_root);
  @override
  String get link => 'লিঙ্কের মাধ্যমে গ্রহণ করুন';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$bn extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'পছন্দের ডিভাইস';
  @override
  String get other => 'অন্যান্য ডিভাইস';
  @override
  String get missing => 'পাওয়া যায়নি';
  @override
  String offlineGroup({required Object n}) => 'পছন্দের অনুপলব্ধ ডিভাইস (${n})';
  @override
  String reconnectFailed({required Object n}) => '${n}টি ডিভাইসে সংযোগ করা যায়নি';
  @override
  String get reconnect => 'আবার সংযোগ করুন';
  @override
  String get refresh => 'পাওয়া যায়নি এমন পছন্দের ডিভাইস আবার খুঁজুন';
  @override
  String get remembered => 'আবার সংযোগ হলে এই ডিভাইসটি নিজে থেকেই নির্বাচিত হবে।';
  @override
  String get connect => 'সংযোগ করুন';
  @override
  String get save => 'পছন্দের তালিকাতেও যোগ করুন';
  @override
  String get update => 'ঠিকানা আপডেট করে বেছে নিন';
  @override
  String get removeFavorite => 'পছন্দের তালিকা থেকে সরান';
  @override
  String get ipRequired => 'IP ঠিকানা লিখুন।';
  @override
  String get sticky => 'আবার সংযোগ করার সময় ডিভাইসের পরিচয় যাচাই করা হয়। ঠিকানা বদলালেও পছন্দের তালিকায় থাকা ডিভাইসটি বদলাবে না।';
  @override
  String get fullAddress => 'পুরো IP ঠিকানা লিখুন';
  @override
  String get shortAddress => 'শুধু IP ঠিকানার শেষ অংশ লিখুন';
  @override
  String get editAddress => 'ঠিকানা বদলান';
  @override
  String get saveAndSelect => 'পছন্দের তালিকায় যোগ করে বেছে নিন';
  @override
  String get check => 'ডিভাইস যাচাই করুন';
  @override
  String get checkHint => 'পছন্দের তালিকায় যোগ করার আগে ডিভাইসের নাম ও ঠিকানা মিলিয়ে নিন।';
  @override
  String get updateHint => 'ডিভাইসটি আগেই পছন্দের তালিকায় যোগ করা হয়েছে। ঠিকানা আপডেট করলেও ডাকনাম বদলাবে না।';
}

// Path: sendTab
class _Translations$sendTab$bn extends Translations$sendTab$en {
  _Translations$sendTab$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'এই আইটেমগুলো যোগ করার মতো জায়গা নেই। ডিভাইসে জায়গা খালি করে আবার চেষ্টা করুন।';
  @override
  String get readFailed => 'বেছে নেওয়া আইটেমগুলো পড়া যায়নি। সেগুলো এখনও আছে কি না দেখে আবার বেছে নিন।';
  @override
  String get mediaFailed => 'ছবির লাইব্রেরি খোলা যায়নি। আবার চেষ্টা করুন বা ফাইল বেছে নিন।';
  @override
  late final _Translations$sendTab$mobile$bn mobile = _Translations$sendTab$mobile$bn._(_root);
  @override
  String get ready => 'ফাইল গ্রহণের জন্য প্রস্তুত';
  @override
  String get startingReceiver => 'ফাইল গ্রহণ চালু হচ্ছে';
  @override
  String get replaceContent => 'নির্বাচন বদলান';
  @override
  String get dropToReplace => 'বর্তমান নির্বাচন বদলাতে এখানে ছাড়ুন';
  @override
  String get noDevices => 'কাছাকাছি কোনো ডিভাইস নেই';
  @override
  String get chooseDevice => 'ডিভাইস বেছে নিন';
  @override
  String get connectByIp => 'IP দিয়ে সংযোগ করুন';
  @override
  String get preparingShare => 'শেয়ার করা আইটেম প্রস্তুত হচ্ছে';
  @override
  String get connecting => 'ডিভাইসে সংযোগ করা হচ্ছে';
  @override
  String get scanning => 'কাছাকাছি ডিভাইস খোঁজা হচ্ছে…';
  @override
  String get discoveryHint => 'দুই ডিভাইসে Kaze খুলুন এবং একই নেটওয়ার্কে যুক্ত করুন।';
  @override
  String sendTo({required Object device}) => '${device}-এ পাঠান';
  @override
  String get ipSuffix => 'IP-র শেষ অংশ';
  @override
  String get dropHere => 'ফাইল বা ফোল্ডার এখানে ছাড়ুন';
  @override
  String get selectFiles => 'ফাইল বেছে নিন';
  @override
  String get receiveHere => 'পরেরবারের ফাইল এখানে গ্রহণ করুন';
  @override
  String get currentBatch => 'শেষবার যা পেয়েছেন';
  @override
  String get nextBatch => 'পরেরবার ফাইল যেখানে রাখা হবে';
  @override
  String get restoreFolder => 'ডিফল্ট ফোল্ডার ব্যবহার করুন';
  @override
  String get invalidFolder => 'পরের স্থানান্তরের জন্য আগে থেকে আছে এমন একটি ফোল্ডার বেছে নিন।';
  @override
  String get shareFailed => 'শেয়ার করা কয়েকটি ফাইল খোলা যায়নি। Kaze-এ আবার বেছে নিন।';
  @override
  String get pickerFailed => 'সিস্টেমের ফাইল নির্বাচক খোলা যায়নি। ফাইল ম্যানেজার থেকে Kaze-এ ফাইল শেয়ার করে দেখুন।';
  @override
  String get unreadableSelection => 'বেছে নেওয়া কয়েকটি ফাইল পড়া যায়নি। আবার বেছে নিন।';
  @override
  String get cameraFailed => 'ছবি তোলা যায়নি। আবার চেষ্টা করুন বা অ্যালবাম থেকে ছবি বেছে নিন।';
  @override
  String get transfers => 'স্থানান্তরসমূহ';
  @override
  String get chooseContent => 'যা পাঠাতে চান বেছে নিন';
  @override
  String get transfer => 'স্থানান্তর';
  @override
  String get attribution => 'Kaze তৈরি হয়েছে LocalSend-এর ভিত্তিতে। Cedarflake স্বাধীনভাবে এর রক্ষণাবেক্ষণ করে।';
  @override
  String get title => 'পাঠান';
  @override
  late final _Translations$sendTab$selection$bn selection = _Translations$sendTab$selection$bn._(_root);
  @override
  late final _Translations$sendTab$picker$bn picker = _Translations$sendTab$picker$bn._(_root);
  @override
  String get shareIntentInfo => 'সহজে ফাইল বেছে নিতে ফোনের “শেয়ার করুন” বিকল্পটিও ব্যবহার করতে পারেন।';
  @override
  String get nearbyDevices => 'কাছাকাছি থাকা ডিভাইস';
  @override
  String get thisDevice => 'এই ডিভাইস';
  @override
  String get scan => 'ডিভাইস খুঁজুন';
  @override
  String get manualSending => 'নিজে ঠিকানা দিয়ে পাঠান';
  @override
  String get sendMode => 'পাঠানোর পদ্ধতি';
  @override
  late final _Translations$sendTab$sendModes$bn sendModes = _Translations$sendTab$sendModes$bn._(_root);
  @override
  String get sendModeHelp => 'ব্যাখ্যা';
  @override
  String get help => 'দুটি ডিভাইস একই নেটওয়ার্কে যুক্ত আছে কি না দেখুন।';
  @override
  String get placeItems => 'শেয়ার করতে আইটেম এখানে ছাড়ুন।';
}

// Path: settingsTab
class _Translations$settingsTab$bn extends Translations$settingsTab$en {
  _Translations$settingsTab$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'সেটিংস';
  @override
  late final _Translations$settingsTab$general$bn general = _Translations$settingsTab$general$bn._(_root);
  @override
  late final _Translations$settingsTab$receive$bn receive = _Translations$settingsTab$receive$bn._(_root);
  @override
  late final _Translations$settingsTab$send$bn send = _Translations$settingsTab$send$bn._(_root);
  @override
  late final _Translations$settingsTab$network$bn network = _Translations$settingsTab$network$bn._(_root);
  @override
  late final _Translations$settingsTab$other$bn other = _Translations$settingsTab$other$bn._(_root);
  @override
  String get advancedSettings => 'উন্নত সেটিংস';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$bn extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'সমস্যা সমাধান';
  @override
  String get subTitle => 'দুই ডিভাইসের এই সেটিংসগুলো মিলিয়ে দেখুন।';
  @override
  String get solution => 'সমাধান:';
  @override
  String get fixButton => 'আগত সংযোগের অনুমতি দিন';
  @override
  late final _Translations$troubleshootPage$firewall$bn firewall = _Translations$troubleshootPage$firewall$bn._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$bn noDiscovery = _Translations$troubleshootPage$noDiscovery$bn._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$bn noConnection = _Translations$troubleshootPage$noConnection$bn._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$bn extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'নেটওয়ার্ক ইন্টারফেস';
  @override
  String get info =>
      'Kaze সাধারণত সব উপলভ্য নেটওয়ার্ক ব্যবহার করে। কোনগুলো বাদ দেবেন বেছে নিন। পরিবর্তন কার্যকর করতে ফাইল গ্রহণের পরিষেবা আবার চালু করুন।';
  @override
  String get preview => 'প্রিভিউ';
  @override
  String get whitelist => 'হোয়াইটলিস্ট';
  @override
  String get blacklist => 'ব্ল্যাকলিস্ট';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$bn extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'আংশিক সম্পন্ন';
  @override
  String get timedOut => 'সময়সীমা পেরিয়েছে';
  @override
  String get declined => 'প্রত্যাখ্যাত';
  @override
  String get withdrawn => 'ফিরিয়ে নেওয়া হয়েছে';
  @override
  String get canceled => 'বাতিল হয়েছে';
  @override
  String get failed => 'ব্যর্থ';
  @override
  String get clipboardFile => 'ক্লিপবোর্ডের ফাইল';
  @override
  String get clipboardExpired => 'ক্লিপবোর্ডের ফাইলের মেয়াদ শেষ';
  @override
  String get earlier => 'পুরোনো রেকর্ড';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    n,
    one: '${n}টি আইটেম',
    other: '${n}টি আইটেম',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    n,
    one: '${n}টি স্থানান্তর',
    other: '${n}টি স্থানান্তর',
  );
  @override
  String get title => 'ইতিহাস';
  @override
  String get openFolder => 'ফোল্ডার খুলুন';
  @override
  String get deleteHistory => 'ইতিহাস মুছুন';
  @override
  String get empty => 'এখনও কোনো স্থানান্তর হয়নি';
  @override
  String get hint => 'পাঠানো ও পাওয়া ফাইল এবং বার্তা এখানে দেখা যাবে।';
  @override
  String get disabledHint => 'নতুন স্থানান্তরের রেকর্ড রাখতে সেটিংসে “ইতিহাসে সংরক্ষণ করুন” চালু করুন।';
  @override
  late final _Translations$receiveHistoryPage$entryActions$bn entryActions = _Translations$receiveHistoryPage$entryActions$bn._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$bn extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'অ্যাপ (APK)';
  @override
  String get excludeSystemApps => 'সিস্টেম অ্যাপ বাদ দিন';
  @override
  String get excludeAppsWithoutLaunchIntent => 'খোলা যায় না এমন অ্যাপ বাদ দিন';
  @override
  String get filters => 'অ্যাপ ফিল্টার করুন';
  @override
  String get noResults => 'কোনো অ্যাপ মেলেনি';
  @override
  String get loadFailed => 'অ্যাপ লোড করা যায়নি';
  @override
  String apps({required Object n}) => '${n}টি অ্যাপ';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$bn extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'ক্লিপবোর্ড সিঙ্ক করুন';
  @override
  String get clipboardSyncHint =>
      'দুই ডিভাইসে সিঙ্ক চালু থাকলে ক্লিপবোর্ড থেকে যা পাঠাবেন তা অন্য ডিভাইসের ক্লিপবোর্ডের আগের বিষয়বস্তু বদলে দেবে। ফাইলগুলো ২৪ ঘণ্টা Kaze-এ থাকবে।';
  @override
  String get clipboardNotSaved => 'সেটিং সংরক্ষণ করা যায়নি। সিঙ্ক বন্ধ আছে।';
  @override
  String get clipboardRevokePending => 'আপাতত সিঙ্ক বন্ধ আছে। Kaze আবার চালু করার আগে সেটিংটি আবার সংরক্ষণের চেষ্টা করুন।';
  @override
  String get clipboardUnavailable => 'যাচাই করা এনক্রিপ্টেড সংযোগ প্রয়োজন।';
  @override
  String get title => 'ডিভাইসের বিবরণ';
  @override
  String get nickname => 'ডাকনাম';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'শুধু এই ডিভাইসে দেখা যাবে। ডিভাইসের নাম ব্যবহার করতে খালি রাখুন।';
  @override
  String get favorite => 'পছন্দের';
  @override
  String get verify => 'ডিভাইসের পরিচয় যাচাই করুন';
  @override
  String get verifyHint => 'দুই ডিভাইসের আইকন বা ফিঙ্গারপ্রিন্ট মিলিয়ে দেখুন।';
  @override
  late final _Translations$deviceDetailsPage$info$bn info = _Translations$deviceDetailsPage$info$bn._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$bn channels = _Translations$deviceDetailsPage$channels$bn._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$bn logs = _Translations$deviceDetailsPage$logs$bn._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$bn extends Translations$verifyPage$en {
  _Translations$verifyPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'যাচাই করুন';
  @override
  String get icons => 'আইকন';
  @override
  String get text => 'টেক্সট';
  @override
  String get question => 'অন্য ডিভাইসে কি একই রকম দেখাচ্ছে?';
}

// Path: receivePage
class _Translations$receivePage$bn extends Translations$receivePage$en {
  _Translations$receivePage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'ফাইল পাওয়ার বিষয়টি নিশ্চিত করা যায়নি। ফাইল গ্রহণের পরিষেবা আবার চালু করে প্রেরককে আবার চেষ্টা করতে বলুন।';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    n,
    one: 'আপনাকে ${n}টি ফাইল পাঠাতে চায়',
    other: 'আপনাকে ${n}টি ফাইল পাঠাতে চায়',
  );
  @override
  String get subTitleMessage => 'আপনাকে একটি বার্তা পাঠিয়েছে:';
  @override
  String get subTitleLink => 'আপনাকে একটি লিঙ্ক পাঠিয়েছে:';
  @override
  String get canceled => 'প্রেরক অনুরোধটি বাতিল করেছেন।';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$bn extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'গ্রহণ করা হবে না';
  @override
  String selected({required Object total, required Object selected}) => '${total}টির মধ্যে ${selected}টি নির্বাচিত';
  @override
  String get title => 'গ্রহণের বিকল্প';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'অ্যাপের ফোল্ডার';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'ফোল্ডার থাকায় নিজে থেকেই বন্ধ হয়েছে।';
}

// Path: sendPage
class _Translations$sendPage$bn extends Translations$sendPage$en {
  _Translations$sendPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'চেকসাম গণনা করা হচ্ছে (${curr} / ${n})';
  @override
  String get waiting => 'প্রাপকের উত্তরের অপেক্ষায়';
  @override
  String get rejected => 'প্রাপক অনুরোধটি প্রত্যাখ্যান করেছেন।';
  @override
  String get tooManyAttempts => 'অনেকবার PIN দেওয়ার চেষ্টা করা হয়েছে';
  @override
  String get busy => 'প্রাপক অন্য একটি অনুরোধ নিয়ে ব্যস্ত।';
}

// Path: progressPage
class _Translations$progressPage$bn extends Translations$progressPage$en {
  _Translations$progressPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ফাইল পাওয়া গেছে';
  @override
  String get sent => 'ফাইল পাঠানো হয়েছে';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    n,
    one: '${n}টি ফাইল',
    other: '${n}টি ফাইল',
  );
  @override
  String get retry => 'আবার চেষ্টা করুন';
  @override
  String get titleSending => 'ফাইল পাঠানো হচ্ছে';
  @override
  String get titleReceiving => 'ফাইল গ্রহণ করা হচ্ছে';
  @override
  String get savedToGallery => 'ছবির গ্যালারিতে সংরক্ষণ করা হয়েছে';
  @override
  late final _Translations$progressPage$total$bn total = _Translations$progressPage$total$bn._(_root);
  @override
  late final _Translations$progressPage$remainingTime$bn remainingTime = _Translations$progressPage$remainingTime$bn._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$bn extends Translations$webSharePage$en {
  _Translations$webSharePage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'লিঙ্কের মাধ্যমে শেয়ার করুন';
  @override
  String get loading => 'ডাউনলোড লিঙ্ক তৈরি হচ্ছে';
  @override
  String get stopping => 'লিঙ্ক শেয়ার করা বন্ধ হচ্ছে';
  @override
  String get error => 'ডাউনলোড লিঙ্ক তৈরি করা যায়নি';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    n,
    one: 'ব্রাউজারে এই লিঙ্কটি খুলুন:',
    other: 'ব্রাউজারে এই লিঙ্কগুলির একটি খুলুন:',
  );
  @override
  String get requests => 'অনুরোধ';
  @override
  String get noRequests => 'এখনও কোনো অনুরোধ আসেনি।';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'অনুরোধ স্বয়ংক্রিয়ভাবে গ্রহণ করুন';
  @override
  String get requirePin => 'PIN প্রয়োজন';
  @override
  String pinHint({required Object pin}) => 'PIN হল “${pin}”';
  @override
  String get encryptionHint => 'Kaze নিজের স্বাক্ষর করা সার্টিফিকেট ব্যবহার করে। ব্রাউজার আপনাকে এটি নিশ্চিত করতে বলতে পারে।';
  @override
  String pendingRequests({required Object n}) => 'অপেক্ষমাণ অনুরোধ: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$bn extends Translations$webReceivePage$en {
  _Translations$webReceivePage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'লিঙ্কের মাধ্যমে গ্রহণ করুন';
}

// Path: aboutPage
class _Translations$aboutPage$bn extends Translations$aboutPage$en {
  _Translations$aboutPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze সম্পর্কে';
  @override
  List<String> get description => [
    'Kaze দিয়ে একই স্থানীয় নেটওয়ার্কে থাকা ডিভাইসগুলোর মধ্যে ফাইল, ফোল্ডার ও টেক্সট পাঠাতে পারেন। অ্যাকাউন্ট বা ইন্টারনেট সংযোগের প্রয়োজন নেই।',
  ];
  @override
  String get author => 'লেখক';
  @override
  String get contributors => 'অবদানকারী';
  @override
  String get packagers => 'প্যাকেজ প্রস্তুতকারক';
  @override
  String get translators => 'অনুবাদক';
  @override
  String get licenses => 'ওপেন সোর্স লাইসেন্স';
  @override
  String get diagnostics => 'সমস্যা নির্ণয়';
  @override
  String get project => 'GitHub-এ Kaze';
  @override
  String get credits => 'LocalSend-কে কৃতজ্ঞতা';
}

// Path: donationPage
class _Translations$donationPage$bn extends Translations$donationPage$en {
  _Translations$donationPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'অনুদান দিন';
  @override
  String get info => 'LocalSend বিনামূল্যের, ওপেন সোর্স এবং বিজ্ঞাপনমুক্ত। অ্যাপটি ভালো লাগলে অনুদান দিয়ে এর উন্নয়নে সহায়তা করতে পারেন।';
  @override
  String donate({required Object amount}) => '${amount} অনুদান দিন';
  @override
  String get thanks => 'আপনাকে অনেক ধন্যবাদ!';
  @override
  String get restore => 'কেনাকাটা ফিরিয়ে আনুন';
}

// Path: diagnostics
class _Translations$diagnostics$bn extends Translations$diagnostics$en {
  _Translations$diagnostics$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'ডিবাগ মোড';
  @override
  String get portableMode => 'পোর্টেবল মোড';
  @override
  String get executable => 'প্রোগ্রাম ফাইলের পথ';
  @override
  String get workingDirectory => 'কাজের ফোল্ডার';
  @override
  String get settingsPath => 'সেটিংস ফাইল';
  @override
  String get arguments => 'চালুর আর্গুমেন্ট';
  @override
  String get discovery => 'ডিভাইস খোঁজা';
  @override
  String get httpLogs => 'HTTP লগ';
  @override
  String get copyLogs => 'সব লগ কপি করুন';
  @override
  String get clearLogs => 'লগ মুছুন';
  @override
  String get clearSettings => 'সেটিংস মুছুন';
  @override
  String get clearWarning => 'আপনার পছন্দের সেটিংস, প্রিয় ডিভাইস, ইতিহাস ও ডিভাইসের পরিচয় মুছে যাবে। পরে Kaze আবার চালু করুন।';
  @override
  String get resetIdentity => 'ডিভাইসের পরিচয় রিসেট করুন';
  @override
  String get resetWarning => 'Kaze এই ডিভাইসের জন্য নতুন পরিচয় তৈরি করবে। অন্য ডিভাইসগুলোতে এটি আবার যাচাই করতে হবে।';
  @override
  String get fingerprint => 'সার্টিফিকেটের ফিঙ্গারপ্রিন্ট (SHA-256)';
  @override
  String get certificate => 'সার্টিফিকেট';
  @override
  String get publicKey => 'পাবলিক কী';
}

// Path: changelogPage
class _Translations$changelogPage$bn extends Translations$changelogPage$en {
  _Translations$changelogPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'পরিবর্তনের তালিকা লোড করা যায়নি।';
  @override
  String get translation => 'অনুবাদ';
  @override
  String get mobile => 'মোবাইল';
  @override
  String get desktop => 'ডেস্কটপ';
  @override
  String get breaking => 'আগের সংস্করণের সঙ্গে অসামঞ্জস্যপূর্ণ পরিবর্তন';
  @override
  String get other => 'অন্যান্য পরিবর্তন';
  @override
  String get fixes => 'ত্রুটি সংশোধন';
  @override
  String get performance => 'কার্যক্ষমতা';
  @override
  String get security => 'নিরাপত্তা';
  @override
  String get features => 'নতুন সুবিধা';
  @override
  String get title => 'পরিবর্তনের তালিকা';
  @override
  String get preview => 'Kaze প্রিভিউ';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'পরেরবার আসা ফাইলগুলো কোথায় রাখবেন তা ফাইল এক্সপ্লোরার থেকে ফোল্ডার বেছে ঠিক করুন।',
      'Android অ্যাপ থেকে শেয়ার করুন বা Kaze-এ ফাইল বেছে একাধিক ডিভাইসে পাঠান।',
      'উৎস ও গন্তব্য দুটিতেই সুবিধাটি থাকলে Kaze ফাইলের শেষ পরিবর্তনের সময় অপরিবর্তিত রাখে।',
    ],
    '0.1.0-beta.1': [
      'প্রিয় ডিভাইস অফলাইনে থাকলেও তালিকায় দেখা যাবে। Kaze শুধু নির্বাচিত ডিভাইসগুলোর মধ্যে যেগুলো অনলাইনে আছে সেগুলোতেই ফাইল পাঠায়।',
      'IP ঠিকানা দিয়ে সংযোগ করার সময় তারকা চিহ্নে চাপ দিয়ে ডিভাইসের তথ্য যাচাই করে সেটিকে প্রিয় তালিকায় যোগ করতে পারবেন।',
      'ফোন বা ট্যাবলেটে প্রাপকের নামের পাশের তিরে চাপ দিয়ে ডিভাইস বদলাতে পারবেন। বেছে নেওয়া ফাইলগুলো নির্বাচিতই থাকবে।',
      'শেয়ার করা কিছু ফাইল খুলতে না পারলে Kaze আপনাকে জানাবে। বাকি ফাইলগুলো পাঠাতে পারবেন।',
    ],
    '0.1.0-alpha.8': [
      'ফোনে নেটওয়ার্কের তথ্য দেখতে বা ফাইল গ্রহণ চালু বা বন্ধ করতে ওপরে ডিভাইসের আইকনে ট্যাপ করুন।',
      'প্রতিটি ডিভাইসে অন্যটির বিবরণ খুলে “ক্লিপবোর্ড সিঙ্ক করুন” চালু করুন। ক্লিপবোর্ড থেকে টেক্সট বা সমর্থিত ফাইল পাঠিয়ে অন্য ডিভাইসে পেস্ট করুন। শুধু কপি করলে কিছুই পাঠানো হয় না।',
      'Windows-এ ফাইল গ্রহণের মেনু থেকে পরেরবারের জন্য বেছে রাখা ফোল্ডার দেখুন বা তার নির্বাচন বাতিল করুন। ডিফল্ট ফোল্ডার বদলাবে না।',
      'ইতিহাসে কোনো স্থানান্তর খুলে দেখুন কোন ফাইলগুলো পৌঁছেছে। স্থানান্তর বাতিল হলেও বা কিছু ফাইল পৌঁছালেও এটি দেখা যাবে।',
      'স্থানান্তর ব্যর্থ হলে Kaze এখন জানায় কী ঘটেছে এবং এরপর আপনি কী করতে পারেন।',
      'টার্মিনাল থেকে ফাইল, ফোল্ডার ও টেক্সট পাঠাতে Windows, macOS বা Linux-এর জন্য আলাদা Kaze CLI ডাউনলোড করুন।',
    ],
    '0.1.0-alpha.7': [
      'ট্যাবলেটে এক কলামের বিন্যাসে ডিভাইসের তালিকার ওপর থেকে ফাইল ও মিডিয়া বেছে নিন। কাছাকাছি ডিভাইস অনলাইনে এলে নিচে দেখা যাবে।',
      'দুই কলামের বিন্যাসে ডিভাইস বেছে নিতে তার সারিতে ট্যাপ করুন। পছন্দের তালিকা বদলাতে তারায় এবং বিবরণ দেখতে তথ্য বোতামে ট্যাপ করুন।',
      'দুই কলাম দেখানো ট্যাবলেটে ডিভাইস বেছে নেওয়ার আগে “পাঠান” চাপলে প্রাপকের তালিকা খুলবে। এক বা একাধিক ডিভাইস বাছুন। তালিকা বন্ধ করলেও খসড়া থাকবে।',
      'পছন্দের তালিকা খোলা থাকলেও ট্যাবলেট ঘোরালে বেছে নেওয়া ফাইল ও প্রাপক আগের মতোই থাকবে।',
    ],
    '0.1.0-alpha.6': [
      'কম্পিউটারে এক বা একাধিক ডিভাইস বাছতে “পাঠান” ক্লিক করুন। আগে থেকেই ডিভাইস বাছা থাকলে সঙ্গে সঙ্গে স্থানান্তর শুরু হবে। Kaze পরেরবারের জন্য আপনার নির্বাচন মনে রাখবে।',
      'কম্পিউটারে ডিভাইস বাছতে তার সারিতে ক্লিক করুন। তারা ও তথ্য বোতাম দিয়ে নির্বাচন না বদলেই পছন্দের তালিকা বদলাতে বা বিবরণ দেখতে পারবেন।',
      'ডিভাইসের বিবরণ, ইতিহাস ও সেটিংস পৃষ্ঠায় যাওয়ার অ্যানিমেশন এখন একই রকম এবং গতি কমানোর সেটিং মেনে চলে।',
      'স্থানান্তরের সময় প্রতিটি ফাইলের অগ্রগতি দেখুন। ফলাফল বন্ধ করলে না পাঠানো আইটেমগুলো বাছা থাকবে।',
      'ফাইল দেখতে ইতিহাসে একটি স্থানান্তর খুলুন। ব্যাচ নম্বরবিহীন পুরোনো রেকর্ড আলাদা দেখা যাবে।',
      'Android-এ পাওয়া ফাইল সিস্টেমের ডাউনলোড ফোল্ডারে রাখুন। গ্যালারি থেকে শেয়ার করা ছবির শেষ পরিবর্তনের সময় পাওয়া গেলে তা বজায় থাকে।',
      'শেয়ার করা লিঙ্ক থেকে বেছে নেওয়া ফাইল বা পুরো ব্যাচটি ZIP হিসেবে ডাউনলোড করুন।',
      'ছোট আকারের আপডেট পেতে আপনার ডিভাইসের সঙ্গে মেলে এমন Android APK বেছে নিন।',
    ],
    '0.1.0-alpha.5': [
      'কম্পিউটার ও ফোনে চিপমাঙ্কের আইকন দেখুন।',
      'হালকা বা গাঢ় থিমে নতুন চেস্টনাট রং ব্যবহার করে দেখুন। সিস্টেম বা কাস্টম রং থেকে বদলাতে সেটিংস → রং-এ Kaze বেছে নিন।',
      'Android-এর থিম অনুযায়ী আইকন, দ্রুত সেটিংস ও স্থানান্তরের বিজ্ঞপ্তিতেও চিপমাঙ্ক দেখা যাবে।',
      'macOS-এ স্থানান্তর বন্ধ করলে বা নতুনটি শুরু করলে Dock আইকন থেকে আগের ফলাফল সরে যায়।',
    ],
    '0.1.0-alpha.4': [
      'ফোন আড়াআড়ি রাখলে ফাইল ও কাছাকাছি ডিভাইস পাশাপাশি দেখা যায়। ফাইলের তালিকা স্ক্রল করলেও পাঠানোর বোতাম নাগালে থাকে।',
      'ট্যাবলেট ঘোরালে বা বিভক্ত পর্দার আকার বদলালে ফাইল ও ডিভাইস নির্বাচিত থাকে। চওড়া উইন্ডোতে দুটি কলাম দেখা যায়।',
      'Android থেকে শেয়ার করা ছবি স্ক্রল করুন। ছোট প্রিভিউগুলো পেছনে লোড হতে থাকবে।',
      'শেয়ার প্যানেল বন্ধ করলে আর মুহূর্তের জন্য অন্য ডিভাইস বা Kaze-এর ফাঁকা পর্দা ভেসে ওঠে না।',
      'আগত ফাইল দেখার সময় লম্বা নামগুলোও এক লাইনে থাকে।',
    ],
    '0.1.0-alpha.3': [
      'স্থানান্তর পৃষ্ঠায় অগ্রগতি দেখুন এবং ডিভাইসের সারি থেকে গন্তব্য ফোল্ডার খুলুন।',
      'একই পৃষ্ঠায় আসা ফাইল, বার্তা ও লিঙ্ক দেখুন। শেষ হলে আগের নির্বাচনে ফিরে যান।',
      'অন্য Android অ্যাপ থেকে শেয়ার করার সময় Kaze প্যানেলের পেছনে সেই অ্যাপ দেখা যায়।',
      'ফাইল এক্সপ্লোরারের **পাঠান** মেনুতে Kaze খুঁজুন।',
    ],
    '0.1.0-alpha.2': [
      'কম্পিউটারের উইন্ডো ছোট-বড় করলে, সর্বোচ্চ আকারে নিলে বা আগের আকারে ফেরালে কাছাকাছি ডিভাইস ও বাছা ফাইল পাশাপাশি থাকে।',
      'সেটিংসে **উইন্ডোর আকার ও অবস্থান মনে রাখুন** চালু করুন। Kaze আবার খুললে উইন্ডোটি তার শেষ স্বাভাবিক আকারে খুলবে।',
    ],
    '0.1.0-alpha.1': [
      'কম্পিউটার থেকে ফাইল পাঠান বা পরেরবার আসা ফাইলগুলোর জন্য ফোল্ডার বেছে নিন।',
      'ফোনের অ্যাপ থেকে শেয়ার করুন, নির্বাচন দেখে নিন এবং এক বা একাধিক ডিভাইস বেছে নিন।',
      'উৎস ও গন্তব্য দুটিতেই সুবিধাটি থাকলে ফাইলের শেষ পরিবর্তনের সময় বজায় থাকে।',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$bn extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version}-এ নতুন কী আছে';
  @override
  late final _Translations$whatsNewPage$changes$bn changes = _Translations$whatsNewPage$changes$bn._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$bn extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'আরাধ্য',
    'সুন্দর',
    'বড়',
    'উজ্জ্বল',
    'পরিষ্কার',
    'চতুর',
    'ঠান্ডা',
    'চতুর',
    'ধূর্ত',
    'নির্ধারিত',
    'অনলস',
    'দক্ষ',
    'অসাধারণ',
    'দ্রুত',
    'ভালো',
    'তাজা',
    'ভাল',
    'চমৎকার',
    'দারুণ',
    'সুদর্শন',
    'গরম',
    'দয়াময়',
    'সুন্দর',
    'রহস্যময়',
    'পরিচ্ছন্ন',
    'সুন্দর',
    'রোগী',
    'সুন্দর',
    'ক্ষমতাশালী',
    'ধনী',
    'গোপন',
    'স্মার্ট',
    'কঠিন',
    'বিশেষ',
    'কৌশলগত',
    'শক্তিশালী',
    'পরিপাটি',
    'জ্ঞানী',
  ];
  @override
  List<String> get fruits => [
    'আপেল',
    'অ্যাভোকাডো',
    'কলা',
    'ব্ল্যাকবেরি',
    'ব্লুবেরি',
    'ব্রকলি',
    'গাজর',
    'চেরি',
    'নারকেল',
    'আঙ্গুর',
    'লেবু',
    'লেটুস',
    'আম',
    'তরমুজ',
    'মাশরুম',
    'পেঁয়াজ',
    'কমলা',
    'পেঁপে',
    'পীচ',
    'নাশপাতি',
    'আনারস',
    'আলু',
    'কুমড়া',
    'রাস্পবেরি',
    'স্ট্রবেরি',
    'টমেটো',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$bn extends Translations$dialogs$en {
  _Translations$dialogs$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$bn addFile = _Translations$dialogs$addFile$bn._(_root);
  @override
  late final _Translations$dialogs$openFile$bn openFile = _Translations$dialogs$openFile$bn._(_root);
  @override
  late final _Translations$dialogs$addressInput$bn addressInput = _Translations$dialogs$addressInput$bn._(_root);
  @override
  late final _Translations$dialogs$cancelSession$bn cancelSession = _Translations$dialogs$cancelSession$bn._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$bn cannotOpenFile = _Translations$dialogs$cannotOpenFile$bn._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$bn encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$bn._(_root);
  @override
  late final _Translations$dialogs$errorDialog$bn errorDialog = _Translations$dialogs$errorDialog$bn._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$bn favoriteDialog = _Translations$dialogs$favoriteDialog$bn._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$bn favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$bn._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$bn favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$bn._(_root);
  @override
  late final _Translations$dialogs$fileInfo$bn fileInfo = _Translations$dialogs$fileInfo$bn._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$bn fileNameInput = _Translations$dialogs$fileNameInput$bn._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$bn historyClearDialog = _Translations$dialogs$historyClearDialog$bn._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$bn localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$bn._(_root);
  @override
  late final _Translations$dialogs$messageInput$bn messageInput = _Translations$dialogs$messageInput$bn._(_root);
  @override
  late final _Translations$dialogs$noFiles$bn noFiles = _Translations$dialogs$noFiles$bn._(_root);
  @override
  late final _Translations$dialogs$noPermission$bn noPermission = _Translations$dialogs$noPermission$bn._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$bn notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$bn._(_root);
  @override
  late final _Translations$dialogs$qr$bn qr = _Translations$dialogs$qr$bn._(_root);
  @override
  late final _Translations$dialogs$quickActions$bn quickActions = _Translations$dialogs$quickActions$bn._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$bn quickSaveNotice = _Translations$dialogs$quickSaveNotice$bn._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$bn quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$bn._(_root);
  @override
  late final _Translations$dialogs$pin$bn pin = _Translations$dialogs$pin$bn._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$bn sendModeHelp = _Translations$dialogs$sendModeHelp$bn._(_root);
  @override
  late final _Translations$dialogs$zoom$bn zoom = _Translations$dialogs$zoom$bn._(_root);
}

// Path: sanitization
class _Translations$sanitization$bn extends Translations$sanitization$en {
  _Translations$sanitization$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ফাইলের নাম খালি রাখা যাবে না';
  @override
  String get invalid => 'ফাইলের নামে অবৈধ অক্ষর আছে';
}

// Path: tray
class _Translations$tray$bn extends Translations$tray$en {
  _Translations$tray$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze থেকে বের হন';
  @override
  String get closeWindows => 'বের হন';
}

// Path: web
class _Translations$web$bn extends Translations$web$en {
  _Translations$web$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN দিন';
  @override
  String get invalidPin => 'ভুল PIN';
  @override
  String get tooManyAttempts => 'অনেকবার চেষ্টা করা হয়েছে';
  @override
  String get rejected => 'প্রত্যাখ্যাত';
  @override
  String get files => 'ফাইল';
  @override
  String get fileName => 'ফাইলের নাম';
  @override
  String get size => 'আকার';
}

// Path: assetPicker
class _Translations$assetPicker$bn extends Translations$assetPicker$en {
  _Translations$assetPicker$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'নিশ্চিত করুন';
  @override
  String get cancel => 'বাতিল করুন';
  @override
  String get edit => 'সম্পাদনা করুন';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'লোড করা যায়নি';
  @override
  String get original => 'মূল';
  @override
  String get preview => 'প্রিভিউ';
  @override
  String get select => 'বেছে নিন';
  @override
  String get emptyList => 'তালিকা খালি';
  @override
  String get unSupportedAssetType => 'এই ধরনের ফাইল সমর্থিত নয়।';
  @override
  String get unableToAccessAll => 'ডিভাইসের সব ফাইলের অ্যাক্সেস পাওয়া যায়নি';
  @override
  String get viewingLimitedAssetsTip => 'অ্যাপের অনুমতি আছে এমন ফাইল ও অ্যালবামই দেখা যাবে।';
  @override
  String get changeAccessibleLimitedAssets => 'অ্যাক্সেসযোগ্য ফাইল আপডেট করতে ট্যাপ করুন';
  @override
  String get accessAllTip => 'অ্যাপটি ডিভাইসের কিছু ফাইল ব্যবহার করতে পারে। সিস্টেম সেটিংস থেকে অ্যাপটিকে সব মিডিয়া ব্যবহারের অনুমতি দিন।';
  @override
  String get goToSystemSettings => 'সিস্টেম সেটিংসে যান';
  @override
  String get accessLimitedAssets => 'সীমিত অ্যাক্সেস দিয়ে চালিয়ে যান';
  @override
  String get accessiblePathName => 'অ্যাক্সেসযোগ্য ফাইল';
  @override
  String get sTypeAudioLabel => 'অডিও';
  @override
  String get sTypeImageLabel => 'ছবি';
  @override
  String get sTypeVideoLabel => 'ভিডিও';
  @override
  String get sTypeOtherLabel => 'অন্যান্য মিডিয়া';
  @override
  String get sActionPlayHint => 'চালান';
  @override
  String get sActionPreviewHint => 'প্রিভিউ';
  @override
  String get sActionSelectHint => 'নির্বাচন করুন';
  @override
  String get sActionSwitchPathLabel => 'পাথ বদলান';
  @override
  String get sActionUseCameraHint => 'ক্যামেরা ব্যবহার করুন';
  @override
  String get sNameDurationLabel => 'সময়কাল';
  @override
  String get sUnitAssetCountLabel => 'সংখ্যা';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$bn extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'পোর্ট:';
  @override
  String get alias => 'ডিভাইসের নাম:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$bn extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'প্রতিবার জিজ্ঞেস করুন';
  @override
  String get favorites => 'শুধু পছন্দের ডিভাইস';
  @override
  String get on => 'সব ডিভাইস';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$bn extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'কী পাঠাবেন বেছে নিন';
  @override
  String get contentHint => 'ফাইল, ফোল্ডার, ছবি বা টেক্সট';
  @override
  String get receiverOff => 'ফাইল গ্রহণ বন্ধ আছে';
  @override
  String get stoppingReceiver => 'ফাইল গ্রহণ বন্ধ হচ্ছে';
  @override
  String get receiverInUse => 'স্থানান্তর ও শেয়ার করা শেষ হলে এটি বদলাতে পারবেন।';
  @override
  String get receiverChanged => 'ফাইল গ্রহণের অবস্থা বদলেছে। যাচাই করে আবার চেষ্টা করুন।';
  @override
  String get receiverStopFailed => 'ফাইল গ্রহণ বন্ধ হয়েছে কি না নিশ্চিত করা যায়নি।';
  @override
  String selected({required Object n}) => '${n}টি নির্বাচিত';
  @override
  String get clear => 'সাফ করুন';
  @override
  String get cleared => 'নির্বাচন বাতিল হয়েছে';
  @override
  String get undo => 'ফিরিয়ে আনুন';
  @override
  String get newDevice => 'ডিভাইস যোগ করুন';
  @override
  String get to => 'প্রাপক';
  @override
  String several({required Object n}) => '${n}টি ডিভাইসে পাঠান';
  @override
  String get link => 'লিঙ্ক';
  @override
  String get browse => 'ফাইল দেখুন';
  @override
  String get browseHint => 'সিস্টেমের ফাইল নির্বাচক থেকে একাধিক ফাইল বেছে নিন';
  @override
  String get folder => 'ফোল্ডার বেছে নিন';
  @override
  String get folderHint => 'ভেতরের ফোল্ডারগুলোর ফাইলও রাখুন';
  @override
  String get emptyFolder => 'এই ফোল্ডারে পাঠানোর মতো ফাইল নেই।';
  @override
  String get receive => 'ফাইল গ্রহণ করবেন?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$bn extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'পাঠানোর জন্য প্রস্তুত';
  @override
  String get empty => 'এখনও কিছু বাছা হয়নি';
  @override
  String pasteHint({required Object shortcut}) => 'ফাইল, ছবি বা টেক্সট পেস্ট করতে ${shortcut} চাপুন';
  @override
  String get remove => 'নির্বাচন থেকে সরান';
  @override
  String get clear => 'নির্বাচন বাতিল করুন';
  @override
  String get title => 'নির্বাচন';
  @override
  String files({required Object files}) => '${files}টি ফাইল নির্বাচিত';
  @override
  String size({required Object size}) => 'আকার: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$bn extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'ক্যামেরা';
  @override
  String get albums => 'অ্যালবাম';
  @override
  String get images => 'ছবি';
  @override
  String get audio => 'অডিও';
  @override
  String get videos => 'ভিডিও';
  @override
  String get otherFiles => 'অন্যান্য ফাইল';
  @override
  String get file => 'ফাইল';
  @override
  String get folder => 'ফোল্ডার';
  @override
  String get media => 'মিডিয়া';
  @override
  String get text => 'টেক্সট';
  @override
  String get app => 'অ্যাপ';
  @override
  String get clipboard => 'ক্লিপবোর্ড';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$bn extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'একজন প্রাপক';
  @override
  String get multiple => 'একাধিক প্রাপক';
  @override
  String get link => 'লিঙ্কের মাধ্যমে শেয়ার করুন';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$bn extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'সাধারণ';
  @override
  String get brightness => 'থিম';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$bn brightnessOptions = _Translations$settingsTab$general$brightnessOptions$bn._(
    _root,
  );
  @override
  String get color => 'রং';
  @override
  late final _Translations$settingsTab$general$colorOptions$bn colorOptions = _Translations$settingsTab$general$colorOptions$bn._(_root);
  @override
  String get language => 'ভাষা';
  @override
  late final _Translations$settingsTab$general$languageOptions$bn languageOptions = _Translations$settingsTab$general$languageOptions$bn._(_root);
  @override
  String get saveWindowPlacement => 'বের হওয়ার সময় উইন্ডোর অবস্থান সংরক্ষণ করুন';
  @override
  String get saveWindowPlacementWindows => 'উইন্ডোর আকার ও অবস্থান মনে রাখুন';
  @override
  String get alwaysOnTop => 'সবসময় উপরে রাখুন';
  @override
  String get alwaysOnTopUnavailable => 'Wayland-এ সমর্থিত নয়';
  @override
  String get minimizeToTray => 'বন্ধ করলে সিস্টেম ট্রে বা মেনু বারে ছোট করে রাখুন';
  @override
  String get launchAtStartup => 'লগইনের পরে নিজে থেকে চালু করুন';
  @override
  String get launchMinimized => 'নিজে থেকে চালু হলে উইন্ডো লুকিয়ে রাখুন';
  @override
  String get showInContextMenu => 'ফাইল এক্সপ্লোরারের মেনুতে Kaze দেখান';
  @override
  String get contextMenuHint => 'ফাইলে ডান-ক্লিক করে পাঠান → Kaze বেছে নিন। কোনো ফোল্ডারে ফাইল নিতে তার ফাঁকা জায়গায় ডান-ক্লিক করুন।';
  @override
  String get softwareRendering => 'সফটওয়্যার রেন্ডারিং';
  @override
  String get softwareRenderingDescription =>
      'উইন্ডো ফাঁকা থাকলে, ঠিকমতো না দেখালে বা চালু হতেই বন্ধ হয়ে গেলে এটি ব্যবহার করুন। আবার চালু করলে কার্যকর হবে।';
  @override
  String get animations => 'অ্যানিমেশন';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$bn extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'গ্রহণ করুন';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'স্বয়ংক্রিয়ভাবে শেষ করুন';
  @override
  String get destination => 'সংরক্ষণের ফোল্ডার';
  @override
  String get downloads => 'ডাউনলোড';
  @override
  String get saveToGallery => 'মিডিয়া গ্যালারিতে সংরক্ষণ করুন';
  @override
  String get saveToHistory => 'ইতিহাসে সংরক্ষণ করুন';
  @override
  String get verifyChecksums => 'ফাইল গ্রহণের সময় চেকসাম যাচাই করুন';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$bn extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'পাঠান';
  @override
  String get shareViaLinkAutoAccept => '“লিঙ্কের মাধ্যমে শেয়ার করুন” মোডে অনুরোধ নিজে থেকেই গ্রহণ করুন';
  @override
  String get createChecksums => 'ফাইল পাঠানোর সময় চেকসাম তৈরি করুন';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$bn extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'নেটওয়ার্ক';
  @override
  String get needRestart => 'পরিবর্তন কার্যকর করতে ফাইল গ্রহণের পরিষেবা আবার চালু করুন';
  @override
  String get server => 'ফাইল গ্রহণের পরিষেবা';
  @override
  String get alias => 'ডিভাইসের নাম';
  @override
  String get deviceType => 'ডিভাইসের ধরন';
  @override
  late final _Translations$settingsTab$network$deviceTypes$bn deviceTypes = _Translations$settingsTab$network$deviceTypes$bn._(_root);
  @override
  String get deviceModel => 'ডিভাইসের মডেল';
  @override
  String get port => 'পোর্ট';
  @override
  String get network => 'নেটওয়ার্ক';
  @override
  late final _Translations$settingsTab$network$networkOptions$bn networkOptions = _Translations$settingsTab$network$networkOptions$bn._(_root);
  @override
  String get discoveryTimeout => 'খোঁজার সময়সীমা (মিলিসেকেন্ড)';
  @override
  String get invalidTimeout => 'মিলিসেকেন্ডে শূন্যের চেয়ে বড় পূর্ণসংখ্যা লিখুন।';
  @override
  String get useSystemName => 'সিস্টেমের নাম ব্যবহার করুন';
  @override
  String get generateRandomAlias => 'ডিভাইসের নাম তৈরি করুন';
  @override
  String portWarning({required Object defaultPort}) =>
      'কাস্টম পোর্ট ব্যবহার করায় অন্য ডিভাইস এই ডিভাইসটি খুঁজে না-ও পেতে পারে। ডিফল্ট পোর্ট ${defaultPort}।';
  @override
  String get encryption => 'এনক্রিপশন';
  @override
  String get multicastGroup => 'মাল্টিকাস্ট ঠিকানা';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'কাস্টম মাল্টিকাস্ট ঠিকানা ব্যবহার করায় অন্য ডিভাইস এই ডিভাইসটি খুঁজে না-ও পেতে পারে। ডিফল্ট ঠিকানা ${defaultMulticast}।';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$bn extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'অন্যান্য';
  @override
  String get support => 'LocalSend-কে সহায়তা করুন';
  @override
  String get donate => 'অনুদান দিন';
  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';
  @override
  String get termsOfUse => 'ব্যবহারের শর্তাবলী';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$bn extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'কাজটি শেষ করা যায়নি। আপনার অনুমতি বা ফায়ারওয়ালের সেটিংস নিজে যাচাই করুন।';
  @override
  String confirm({required Object port}) =>
      'এই নিয়মগুলো সব নেটওয়ার্ক প্রোফাইলে ${port} পোর্টে আগত TCP ও UDP সংযোগের অনুমতি দেবে। Windows প্রশাসকের অনুমতি চাইবে।';
  @override
  String get preview => 'ফায়ারওয়ালের কমান্ডগুলো দেখুন';
  @override
  String get symptom => 'পাঠানো যাচ্ছে, কিন্তু গ্রহণ করা যাচ্ছে না';
  @override
  String solution({required Object port}) => 'ফায়ারওয়াল Kaze-কে ${port} পোর্টে আগত TCP ও UDP সংযোগ গ্রহণের অনুমতি দিচ্ছে কি না দেখুন।';
  @override
  String get openFirewall => 'ফায়ারওয়ালের সেটিংস খুলুন';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$bn extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'ডিভাইস খুঁজে পাওয়া যাচ্ছে না';
  @override
  String get solution =>
      'দুই ডিভাইসকে একই স্থানীয় নেটওয়ার্কে যুক্ত করুন। পোর্ট, মাল্টিকাস্ট ঠিকানা ও এনক্রিপশনের সেটিংস মিলিয়ে দেখুন। ডিভাইসের তালিকা থেকে IP ঠিকানা দিয়েও সংযোগ করতে পারেন।';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$bn extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'কোনো ডিভাইসই সংযোগ করতে পারছে না';
  @override
  String get solution =>
      'দুই ডিভাইসেই ফাইল গ্রহণ চালু আছে কি না দেখুন। কিছু গেস্ট নেটওয়ার্ক ডিভাইসগুলোকে আলাদা রাখে। এমন নেটওয়ার্ক ব্যবহার করুন যেখানে তারা একে অপরের সঙ্গে যোগাযোগ করতে পারে।';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$bn extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'ফাইল খুলুন';
  @override
  String get showInFolder => 'ফোল্ডারে দেখান';
  @override
  String get info => 'তথ্য';
  @override
  String get deleteFromHistory => 'ইতিহাস থেকে মুছুন';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$bn extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'নাম';
  @override
  String get version => 'সংস্করণ';
  @override
  String protocol({required Object version}) => 'প্রোটোকল v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$bn extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'সংযোগের বিবরণ';
  @override
  String get copy => 'ঠিকানা ও পোর্ট কপি করুন';
  @override
  String get encrypted => 'এনক্রিপ্ট করা সংযোগ';
  @override
  String get unencrypted => 'এনক্রিপশনবিহীন সংযোগ';
  @override
  String get mixed => 'কিছু ঠিকানায় এনক্রিপশন নেই';
  @override
  String get unavailable => 'কোনো স্থানীয় ঠিকানা পাওয়া যায়নি';
  @override
  String get you => 'আপনি';
  @override
  String get outgoing => 'এই ডিভাইস থেকে';
  @override
  String get incoming => 'অন্য ডিভাইস থেকে';
  @override
  String get unreachable => 'কোনো ঠিকানায় সংযোগ করা যায়নি';
  @override
  String get works => 'কাজ করছে';
  @override
  String get notTested => 'পরীক্ষা করা হয়নি';
  @override
  String get failed => 'ব্যর্থ';
  @override
  String get notSeen => 'দেখা যায়নি';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$bn extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'সংযোগের ইতিহাস';
  @override
  String get empty => 'এখনও কোনো সংযোগ রেকর্ড করা হয়নি।';
  @override
  String get refresh => 'ইতিহাস রিফ্রেশ করুন';
  @override
  String get copy => 'সংযোগের ইতিহাস কপি করুন';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} (${host}) দিয়ে সংযোগ হয়েছে';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      '${protocol} (${host}) দিয়ে সংযোগ করা যায়নি। ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'অন্য ডিভাইস ${protocol} (${host}) দিয়ে সংযোগ করেছে';
  @override
  String multicastInbound({required Object host}) => 'মাল্টিকাস্ট ঘোষণা পাওয়া গেছে (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$bn extends Translations$progressPage$total$en {
  _Translations$progressPage$total$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$bn title = _Translations$progressPage$total$title$bn._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ফাইল: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'আকার: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'গতি: ${speed}/সেকেন্ড';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$bn extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    m,
    other: '${m} মিনিট',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('bn'))(
    h,
    other: '${h} ঘণ্টা',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$bn extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$bn v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$bn._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$bn extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'নির্বাচনে যোগ করুন';
  @override
  String get content => 'আপনি কী যোগ করতে চান?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$bn extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ফাইল খুলুন';
  @override
  String get content => 'পাওয়া ফাইলটি খুলবেন?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$bn extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ডিভাইসে সংযোগ করুন';
  @override
  String get hashtag => 'হ্যাশট্যাগ';
  @override
  String get ip => 'IP ঠিকানা';
  @override
  String get recentlyUsed => 'সম্প্রতি ব্যবহৃত: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$bn extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'এই স্থানান্তর থামাবেন?';
  @override
  String get content => 'যে ফাইলগুলোর স্থানান্তর শেষ হয়নি সেগুলো আবার পাঠাতে হবে।';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$bn extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ফাইলটি খোলা যাচ্ছে না';
  @override
  String content({required Object file}) => '“${file}” সরানো হয়েছে, নাম বদলানো হয়েছে নাকি মুছে ফেলা হয়েছে দেখুন।';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$bn extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'এনক্রিপশন বন্ধ করা হয়েছে';
  @override
  String get content => 'এনক্রিপশন বন্ধ থাকলে এনক্রিপশনবিহীন HTTP দিয়ে স্থানান্তর হয়।';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$bn extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$bn extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'পছন্দের তালিকা';
  @override
  String get noFavorites => 'এখনও কোনো পছন্দের ডিভাইস নেই।';
  @override
  String get addFavorite => 'যোগ করুন';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$bn extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'পছন্দের তালিকা থেকে সরান';
  @override
  String content({required Object name}) => 'পছন্দের তালিকা থেকে “${name}” সরাবেন?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$bn extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'ডিভাইসটি পছন্দের তালিকায় আছে। তথ্য আপডেট করতে সংরক্ষণ করুন।';
  @override
  String get titleAdd => 'পছন্দের তালিকায় যোগ করুন';
  @override
  String get titleEdit => 'পছন্দের ডিভাইস সম্পাদনা করুন';
  @override
  String get name => 'ডিভাইসের নাম';
  @override
  String get auto => '(স্বয়ংক্রিয়)';
  @override
  String get ip => 'IP ঠিকানা';
  @override
  String get port => 'পোর্ট';
  @override
  String get invalidPort => '1 থেকে 65535-এর মধ্যে একটি পূর্ণসংখ্যা লিখুন।';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$bn extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ফাইলের তথ্য';
  @override
  String get fileName => 'ফাইলের নাম:';
  @override
  String get path => 'পাথ:';
  @override
  String get size => 'আকার:';
  @override
  String get sender => 'প্রেরক:';
  @override
  String get time => 'সময়:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$bn extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ফাইলের নাম বদলান';
  @override
  String original({required Object original}) => 'মূল নাম: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$bn extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ইতিহাস সাফ করুন';
  @override
  String get content => 'পুরো ইতিহাস মুছে ফেলবেন?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$bn extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'সেটিংস খোলা যায়নি। Kaze-এর অনুমতিগুলো নিজে পরীক্ষা করুন।';
  @override
  String get title => 'স্থানীয় নেটওয়ার্ক ব্যবহারের অনুমতি দিন';
  @override
  String get description => 'কাছাকাছি ডিভাইস খুঁজতে ও ফাইল স্থানান্তর করতে সিস্টেম সেটিংসে Kaze-কে স্থানীয় নেটওয়ার্ক ব্যবহারের অনুমতি দিন।';
  @override
  String get gotoSettings => 'সেটিংস খুলুন';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$bn extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'বার্তা লিখুন';
  @override
  String get multiline => 'একাধিক লাইন';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$bn extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'কোনো ফাইল বাছা হয়নি';
  @override
  String get content => 'অন্তত একটি ফাইল বেছে নিন।';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$bn extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'অনুমতি নেই';
  @override
  String get content => 'অ্যাক্সেস পাওয়া যায়নি। সেটিংসে Kaze-এর অনুমতিগুলো যাচাই করুন।';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$bn extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'উপলভ্য নয়';
  @override
  String get content => 'এই সুবিধা শুধু এখানে পাওয়া যায়:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$bn extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR কোড';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$bn extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'একসঙ্গে একাধিক নাম বদলান';
  @override
  String get counter => 'ক্রমিক সংখ্যা';
  @override
  String get prefix => 'নামের শুরুতে যোগ করুন';
  @override
  String get padZero => 'শুরুতে শূন্য যোগ করুন';
  @override
  String get sortBeforeCount => 'আগে নাম অনুযায়ী সাজান';
  @override
  String get random => 'র‍্যান্ডম';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$bn extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'এই নেটওয়ার্কের যে কেউ আপনার অনুমতি না নিয়েই ফাইল পাঠাতে পারবেন।';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$bn extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze পছন্দের তালিকার ডিভাইস থেকে আসা ফাইল স্বয়ংক্রিয়ভাবে গ্রহণ করবে।',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$bn extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ডাউনলোড লিঙ্ক খুলতে এই PIN লাগবে।';
  @override
  String get receiveHint => 'এই ডিভাইসে ফাইল পাঠাতে প্রেরকের এই PIN লাগবে।';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN ভুল হয়েছে। আবার চেষ্টা করুন।';
  @override
  String get setTitle => 'PIN সেট করুন';
  @override
  String get title => 'PIN দিন';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$bn extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'পাঠানোর পদ্ধতি';
  @override
  String get single => 'একটি ডিভাইসে পাঠান। স্থানান্তর শেষ হলে নির্বাচন বাতিল হবে।';
  @override
  String get multiple => 'অন্য ডিভাইসেও পাঠানোর জন্য নির্বাচন বজায় রাখুন।';
  @override
  String get link => 'লিঙ্ক শেয়ার করুন। একই নেটওয়ার্কে থাকা কেউ ব্রাউজার দিয়ে বেছে নেওয়া ফাইলগুলো ডাউনলোড করতে পারবেন।';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$bn extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'লিঙ্ক বড় করে দেখুন';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$bn extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'সিস্টেম';
  @override
  String get dark => 'ডার্ক';
  @override
  String get light => 'লাইট';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$bn extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'সিস্টেম';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'কাস্টম';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$bn extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'সিস্টেম';
  @override
  String get search => 'ভাষা খুঁজুন';
  @override
  String get noResults => 'কোনো ভাষা মেলেনি';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$bn extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'মোবাইল';
  @override
  String get desktop => 'কম্পিউটার';
  @override
  String get web => 'ব্রাউজার';
  @override
  String get headless => 'কমান্ড লাইন';
  @override
  String get server => 'সার্ভার';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$bn extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'সব';
  @override
  String get filtered => 'ফিল্টার করা';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$bn extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'মোট অগ্রগতি (${time})';
  @override
  String get finishedError => 'ত্রুটিসহ শেষ হয়েছে';
  @override
  String get canceledSender => 'প্রেরক বাতিল করেছেন';
  @override
  String get canceledReceiver => 'প্রাপক বাতিল করেছেন';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$bn extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$bn._(TranslationsBn root) : this._root = root, super.internal(root);

  final TranslationsBn _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'এনক্রিপশন আর স্থানান্তরের গতি কমায় না। আপনি আগে বন্ধ করে থাকলে এই ডিভাইসে এটি আবার চালু করা হয়েছে।',
    'পছন্দের ডিভাইস থেকে অনুরোধ এখন স্বয়ংক্রিয়ভাবে গৃহীত হয়। এটি ডিফল্টভাবে চালু থাকে এবং সেটিংসে বন্ধ করা যায়।',
    'Android এ অ্যাপ ব্যাকগ্রাউন্ডে থাকলে বা স্ক্রিন বন্ধ থাকলেও স্থানান্তর চলতে থাকে। iOS এ অ্যাপটিকে এখনও ফোরগ্রাউন্ডে থাকতে হবে।',
  ];
}
