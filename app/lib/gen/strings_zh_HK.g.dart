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
class TranslationsZhHk extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsZhHk({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.zhHk,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <zh-HK>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsZhHk _root = this; // ignore: unused_field

  @override
  TranslationsZhHk $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhHk(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final Translations$safety$zh_HK safety = Translations$safety$zh_HK.internal(_root);
  @override
  late final Translations$failures$zh_HK failures = Translations$failures$zh_HK.internal(_root);
  @override
  late final Translations$general$zh_HK general = Translations$general$zh_HK.internal(_root);
  @override
  late final Translations$receiveTab$zh_HK receiveTab = Translations$receiveTab$zh_HK.internal(_root);
  @override
  late final Translations$favoriteDevices$zh_HK favoriteDevices = Translations$favoriteDevices$zh_HK.internal(_root);
  @override
  late final Translations$sendTab$zh_HK sendTab = Translations$sendTab$zh_HK.internal(_root);
  @override
  late final Translations$settingsTab$zh_HK settingsTab = Translations$settingsTab$zh_HK.internal(_root);
  @override
  late final Translations$troubleshootPage$zh_HK troubleshootPage = Translations$troubleshootPage$zh_HK.internal(_root);
  @override
  late final Translations$networkInterfacesPage$zh_HK networkInterfacesPage = Translations$networkInterfacesPage$zh_HK.internal(_root);
  @override
  late final Translations$receiveHistoryPage$zh_HK receiveHistoryPage = Translations$receiveHistoryPage$zh_HK.internal(_root);
  @override
  late final Translations$apkPickerPage$zh_HK apkPickerPage = Translations$apkPickerPage$zh_HK.internal(_root);
  @override
  late final Translations$deviceDetailsPage$zh_HK deviceDetailsPage = Translations$deviceDetailsPage$zh_HK.internal(_root);
  @override
  late final Translations$verifyPage$zh_HK verifyPage = Translations$verifyPage$zh_HK.internal(_root);
  @override
  late final Translations$receivePage$zh_HK receivePage = Translations$receivePage$zh_HK.internal(_root);
  @override
  late final Translations$receiveOptionsPage$zh_HK receiveOptionsPage = Translations$receiveOptionsPage$zh_HK.internal(_root);
  @override
  late final Translations$sendPage$zh_HK sendPage = Translations$sendPage$zh_HK.internal(_root);
  @override
  late final Translations$progressPage$zh_HK progressPage = Translations$progressPage$zh_HK.internal(_root);
  @override
  late final Translations$webSharePage$zh_HK webSharePage = Translations$webSharePage$zh_HK.internal(_root);
  @override
  late final Translations$webReceivePage$zh_HK webReceivePage = Translations$webReceivePage$zh_HK.internal(_root);
  @override
  late final Translations$aboutPage$zh_HK aboutPage = Translations$aboutPage$zh_HK.internal(_root);
  @override
  late final Translations$donationPage$zh_HK donationPage = Translations$donationPage$zh_HK.internal(_root);
  @override
  late final Translations$diagnostics$zh_HK diagnostics = Translations$diagnostics$zh_HK.internal(_root);
  @override
  late final Translations$changelogPage$zh_HK changelogPage = Translations$changelogPage$zh_HK.internal(_root);
  @override
  late final Translations$whatsNewPage$zh_HK whatsNewPage = Translations$whatsNewPage$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$zh_HK dialogs = Translations$dialogs$zh_HK.internal(_root);
  @override
  late final Translations$sanitization$zh_HK sanitization = Translations$sanitization$zh_HK.internal(_root);
  @override
  late final Translations$tray$zh_HK tray = Translations$tray$zh_HK.internal(_root);
  @override
  late final Translations$web$zh_HK web = Translations$web$zh_HK.internal(_root);
  @override
  late final Translations$assetPicker$zh_HK assetPicker = Translations$assetPicker$zh_HK.internal(_root);
}

// Path: safety
class Translations$safety$zh_HK extends Translations$safety$en {
  Translations$safety$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => '未驗證身分';
  @override
  String get review => '請確認來源後再接收';
  @override
  String get manual => '請從檔案管理員開啟';
  @override
  String get manualHint => '檔案已儲存。開啟前，請核對檔案名稱及來源。';
}

// Path: failures
class Translations$failures$zh_HK extends Translations$failures$en {
  Translations$failures$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => '更新唔到歷史記錄，請再試一次。';
  @override
  String get deviceName => '攞唔到系統名稱。請輸入或者隨機產生裝置名稱。';
  @override
  String get setting => '儲存唔到呢項設定，請再試一次。';
  @override
  String get pinLimit => '請對方核對 PIN 同重新啟動接收服務，再傳送一次。';
  @override
  String get clipboardRead => '讀取唔到剪貼簿，請重新複製再試。';
  @override
  String get clipboardWrite => '未能更新剪貼簿';
  @override
  String get clipboardWriteHint => '已收到內容，可在 Kaze 手動複製。';
  @override
  String get clipboardRevoked => '已關閉與此裝置的剪貼簿同步。請重新選擇內容並傳送。';
  @override
  String get clipboardMissing => '複製的檔案已失效，請重新複製。';
  @override
  String get unreachable => '連接唔到接收裝置';
  @override
  String get unreachableHint => '請確認兩部裝置連上同一個網絡，並喺接收裝置開啟 Kaze 同接收功能。';
  @override
  String get address => '連接唔到呢部裝置';
  @override
  String get addressHint => '請檢查地址同連接埠，並確認對方已開啟接收功能。';
  @override
  String get localAddress => '呢個地址指向本機';
  @override
  String get localAddressHint => '請輸入另一部裝置嘅地址。';
  @override
  String get identity => '無法確認裝置身份';
  @override
  String get identityHint => '請同對方核對裝置資料，再重新揀選裝置。';
  @override
  String get timeout => '連線逾時';
  @override
  String get timeoutHint => '請檢查兩部裝置嘅網絡連線再試。';
  @override
  String get interrupted => '傳輸中斷';
  @override
  String get interruptedHint => '請先核對已收到嘅檔案，重新連線後由傳送方補發未收到嘅檔案。';
  @override
  String get busy => '上次傳輸仲未結束';
  @override
  String get busyHint => '請稍後再試。';
  @override
  String get expired => '接收要求已過期';
  @override
  String get expiredHint => '請對方重新傳送。';
  @override
  String get checksum => '檔案驗證失敗';
  @override
  String get checksumHint => '收到嘅內容同原本嘅檔案唔同，請重新傳輸。';
  @override
  String get storage => '儲存空間不足';
  @override
  String get storageHint => '請騰出儲存空間或改用另一個資料夾，再請對方補傳缺少嘅檔案。';
  @override
  String get save => '儲存唔到檔案';
  @override
  String get saveHint => '請檢查儲存資料夾同寫入權限，再請對方重新傳送。';
  @override
  String get unreadable => '讀取唔到檔案';
  @override
  String get unreadableHint => '請確認檔案仍然喺原位，再重新揀選。';
  @override
  String get send => '未完成傳送';
  @override
  String get sendHint => '請檢查準備傳送嘅內容同接收裝置再試。';
  @override
  String get receive => '未完成接收';
  @override
  String get receiveHint => '請檢查儲存資料夾同網絡連線，再請對方重新傳送。';
  @override
  String get notSent => '未傳送';
  @override
  String get notReceived => '未接收';
  @override
  String get unconfirmed => '無法確認接收結果';
  @override
  String get unconfirmedHint => '請先查看接收裝置上嘅檔案，再決定要唔要重新傳送。';
  @override
  String get startup => '啟動唔到 Kaze';
  @override
  String get startupHint => '請關閉 Kaze 再重新開啟。';
  @override
  String get receiver => '啟動唔到接收服務。請檢查網絡同連接埠設定再試。';
  @override
  String get folder => '開唔到資料夾。請確認資料夾仍然喺原位。';
  @override
  String get gallery => '開唔到相簿。請喺系統相簿查看已儲存嘅內容。';
  @override
  String get destination => '用唔到呢個儲存位置，請重新揀選資料夾。';
  @override
  String get copy => '複製失敗，請再試。';
  @override
  String get openLink => '開唔到連結，請檢查網址或者複製到瀏覽器開啟。';
  @override
  String get logs => '載入唔到連線紀錄';
  @override
  String get refreshLogs => '未能重新整理，仍然顯示上次嘅紀錄。';
  @override
  String get shareLink => '請檢查網絡連線，確認接收服務可以使用再試。';
  @override
  String get share => '傳送唔到分享嘅內容，請重新揀選檔案或者裝置。';
  @override
  String get favorite => '更新唔到收藏，請再試。';
  @override
  String get nickname => '儲存唔到備註名稱，請再試。';
  @override
  String get summary => '傳輸未完成';
}

// Path: general
class Translations$general$zh_HK extends Translations$general$en {
  Translations$general$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get accept => '接受';
  @override
  String get accepted => '已接受';
  @override
  String get add => '新增';
  @override
  String get advanced => '更多資訊';
  @override
  String get cancel => '取消';
  @override
  String get close => '關閉';
  @override
  String get confirm => '確認';
  @override
  String get continueStr => '繼續';
  @override
  String get copy => '複製';
  @override
  String get copiedToClipboard => '已複製到剪貼簿';
  @override
  String get decline => '拒絕';
  @override
  String get done => '完成';
  @override
  String get delete => '刪除';
  @override
  String get edit => '編輯';
  @override
  String get error => '錯誤';
  @override
  String get example => '範例';
  @override
  String get files => '檔案';
  @override
  String get finished => '搞掂';
  @override
  String get hide => '隱藏';
  @override
  String get off => '閂';
  @override
  String get offline => '離線';
  @override
  String get on => '開';
  @override
  String get online => '線上';
  @override
  String get open => '開啟';
  @override
  String get queue => '佇列';
  @override
  String get quickSave => '自動儲存';
  @override
  String get quickSaveFromFavorites => '自動儲存來自已收藏裝置的檔案';
  @override
  String get renamed => '改咗名';
  @override
  String get reset => '重設';
  @override
  String get restart => '重新啟動';
  @override
  String get settings => '設定';
  @override
  String get skipped => '已跳過';
  @override
  String get start => '開始';
  @override
  String get stop => '停止';
  @override
  String get save => '儲存';
  @override
  String get unchanged => '冇改過';
  @override
  String get unknown => '未知';
  @override
  String get noItemInClipboard => '剪貼簿冇嘢。';
}

// Path: receiveTab
class Translations$receiveTab$zh_HK extends Translations$receiveTab$en {
  Translations$receiveTab$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.settingsTab.receive.title;
  @override
  late final Translations$receiveTab$infoBox$zh_HK infoBox = Translations$receiveTab$infoBox$zh_HK.internal(_root);
  @override
  late final Translations$receiveTab$quickSave$zh_HK quickSave = Translations$receiveTab$quickSave$zh_HK.internal(_root);
  @override
  String get link => '透過連結接收';
}

// Path: favoriteDevices
class Translations$favoriteDevices$zh_HK extends Translations$favoriteDevices$en {
  Translations$favoriteDevices$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get section => '已收藏裝置';
  @override
  String get other => '其他裝置';
  @override
  String get missing => '未搵到';
  @override
  String offlineGroup({required Object n}) => '未搵到嘅收藏裝置（${n}）';
  @override
  String reconnectFailed({required Object n}) => '連接唔到 ${n} 部裝置';
  @override
  String get reconnect => '重新連接';
  @override
  String get refresh => '重新搜尋未搵到嘅收藏裝置';
  @override
  String get remembered => '已記住你嘅選擇，重新連接後會自動揀返呢部裝置。';
  @override
  String get connect => '連接';
  @override
  String get save => '同時收藏';
  @override
  String get update => '更新地址並揀選';
  @override
  String get removeFavorite => '取消收藏';
  @override
  String get ipRequired => '請輸入 IP 地址。';
  @override
  String get sticky => '重新連接時會核對係咪同一部裝置。更改地址唔會換走已收藏嘅裝置。';
  @override
  String get fullAddress => '輸入完整 IP 地址';
  @override
  String get shortAddress => '只輸入 IP 地址最後一段';
  @override
  String get editAddress => '更改地址';
  @override
  String get saveAndSelect => '收藏並揀選';
  @override
  String get check => '核對裝置';
  @override
  String get checkHint => '收藏呢部裝置前，請先核對名稱同地址。';
  @override
  String get updateHint => '你已經收藏咗呢部裝置。更新連接地址後，會保留原本嘅備註名稱。';
}

// Path: sendTab
class Translations$sendTab$zh_HK extends Translations$sendTab$en {
  Translations$sendTab$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => '空間唔夠，加入唔到所選內容。請騰出本機儲存空間，再試一次。';
  @override
  String get readFailed => '讀取唔到所選內容。請確認內容仲喺度，再揀一次。';
  @override
  String get mediaFailed => '開唔到相簿。請再試一次，或改用檔案選擇器。';
  @override
  late final Translations$sendTab$mobile$zh_HK mobile = Translations$sendTab$mobile$zh_HK.internal(_root);
  @override
  String get ready => '可以接收檔案';
  @override
  String get startingReceiver => '正在準備接收';
  @override
  String get replaceContent => '取代內容';
  @override
  String get dropToReplace => '放手就會取代準備傳送嘅內容';
  @override
  String get noDevices => '暫時未搵到附近裝置';
  @override
  String get chooseDevice => '揀選接收裝置';
  @override
  String get connectByIp => '透過 IP 位址連接';
  @override
  String get preparingShare => '正在準備分享內容';
  @override
  String get connecting => '正在連接裝置';
  @override
  String get scanning => '正在搜尋附近的裝置';
  @override
  String get discoveryHint => '請喺同一區域網絡嘅其他裝置開啟 Kaze。';
  @override
  String sendTo({required Object device}) => '傳送至 ${device}';
  @override
  String get ipSuffix => 'IP 末段';
  @override
  String get dropHere => '將檔案或資料夾拖到呢度';
  @override
  String get selectFiles => '揀選檔案';
  @override
  String get receiveHere => '喺度接收下一批檔案';
  @override
  String get currentBatch => '今次接收';
  @override
  String get nextBatch => '下一批檔案會儲存到';
  @override
  String get restoreFolder => '還原預設資料夾';
  @override
  String get invalidFolder => '請揀一個現有資料夾接收下一批檔案。';
  @override
  String get shareFailed => '部分分享嘅檔案開唔到，請喺 Kaze 重新揀選。';
  @override
  String get pickerFailed => '開唔到系統選擇器，請喺檔案管理員分享畀 Kaze。';
  @override
  String get unreadableSelection => '部分所選檔案讀唔到，請重新揀選。';
  @override
  String get cameraFailed => '影相失敗，請再試或者喺相簿揀相。';
  @override
  String get transfers => '傳輸工作';
  @override
  String get chooseContent => '揀選要傳送嘅內容';
  @override
  String get transfer => '傳輸';
  @override
  String get attribution => 'Kaze 建基於 LocalSend，由 Cedarflake 獨立維護。';
  @override
  String get title => _root.settingsTab.send.title;
  @override
  late final Translations$sendTab$selection$zh_HK selection = Translations$sendTab$selection$zh_HK.internal(_root);
  @override
  late final Translations$sendTab$picker$zh_HK picker = Translations$sendTab$picker$zh_HK.internal(_root);
  @override
  String get shareIntentInfo => '用你裝置嘅「分享」功能以更方便揀選檔案。';
  @override
  String get nearbyDevices => '附近裝置';
  @override
  String get thisDevice => '此裝置';
  @override
  String get scan => '掃描裝置';
  @override
  String get manualSending => '手動傳送';
  @override
  String get sendMode => '傳送模式';
  @override
  late final Translations$sendTab$sendModes$zh_HK sendModes = Translations$sendTab$sendModes$zh_HK.internal(_root);
  @override
  String get sendModeHelp => '説明';
  @override
  String get help => '請確認兩部裝置連接同一個區域網絡。';
  @override
  String get placeItems => '將要分享嘅檔案拉過嚟呢度。';
}

// Path: settingsTab
class Translations$settingsTab$zh_HK extends Translations$settingsTab$en {
  Translations$settingsTab$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.settings;
  @override
  late final Translations$settingsTab$general$zh_HK general = Translations$settingsTab$general$zh_HK.internal(_root);
  @override
  late final Translations$settingsTab$receive$zh_HK receive = Translations$settingsTab$receive$zh_HK.internal(_root);
  @override
  late final Translations$settingsTab$send$zh_HK send = Translations$settingsTab$send$zh_HK.internal(_root);
  @override
  late final Translations$settingsTab$network$zh_HK network = Translations$settingsTab$network$zh_HK.internal(_root);
  @override
  late final Translations$settingsTab$other$zh_HK other = Translations$settingsTab$other$zh_HK.internal(_root);
  @override
  String get advancedSettings => '進階設定';
}

// Path: troubleshootPage
class Translations$troubleshootPage$zh_HK extends Translations$troubleshootPage$en {
  Translations$troubleshootPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '疑難排解';
  @override
  String get subTitle => '請核對兩部裝置嘅網絡設定。';
  @override
  String get solution => '解決辦法：';
  @override
  String get fixButton => '允許傳入連線';
  @override
  late final Translations$troubleshootPage$firewall$zh_HK firewall = Translations$troubleshootPage$firewall$zh_HK.internal(_root);
  @override
  late final Translations$troubleshootPage$noDiscovery$zh_HK noDiscovery = Translations$troubleshootPage$noDiscovery$zh_HK.internal(_root);
  @override
  late final Translations$troubleshootPage$noConnection$zh_HK noConnection = Translations$troubleshootPage$noConnection$zh_HK.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$zh_HK extends Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '網絡介面';
  @override
  String get info => 'Kaze 預設會使用所有可用嘅網絡。揀好要排除嘅網絡後，請重新啟動接收服務。';
  @override
  String get preview => '預覽';
  @override
  String get whitelist => '白名單';
  @override
  String get blacklist => '黑名單';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$zh_HK extends Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get partial => '部分完成';
  @override
  String get timedOut => '已逾時';
  @override
  String get declined => '已拒絕';
  @override
  String get withdrawn => '已撤回';
  @override
  String get canceled => '已取消';
  @override
  String get failed => '失敗';
  @override
  String get clipboardFile => '剪貼簿檔案';
  @override
  String get clipboardExpired => '剪貼簿檔案已過期';
  @override
  String get earlier => '舊版紀錄';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '1 項',
    other: '${n} 項',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '1 次',
    other: '${n} 次',
  );
  @override
  String get title => '歷史記錄';
  @override
  String get openFolder => '開啟資料夾';
  @override
  String get deleteHistory => '清除記錄';
  @override
  String get empty => '尚未有傳輸記錄';
  @override
  String get hint => '傳送及接收的檔案和訊息會顯示在這裡';
  @override
  String get disabledHint => '在設定開啟「儲存到歷史記錄」，即可保留之後的傳輸記錄。';
  @override
  late final Translations$receiveHistoryPage$entryActions$zh_HK entryActions = Translations$receiveHistoryPage$entryActions$zh_HK.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$zh_HK extends Translations$apkPickerPage$en {
  Translations$apkPickerPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '應用程式（APK）';
  @override
  String get excludeSystemApps => '排除系統應用程式';
  @override
  String get excludeAppsWithoutLaunchIntent => '排除唔開得嘅應用程式';
  @override
  String get filters => '篩選應用程式';
  @override
  String get noResults => '搵唔到符合條件嘅應用程式';
  @override
  String get loadFailed => '載入唔到應用程式列表';
  @override
  String apps({required Object n}) => '${n} 個應用程式';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$zh_HK extends Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => '同步剪貼簿';
  @override
  String get clipboardSyncHint => '雙方開啟後，揀「貼上」傳送會取代對方剪貼簿嘅內容。檔案會喺 Kaze 保留 24 小時。';
  @override
  String get clipboardNotSaved => '未能儲存設定，剪貼簿同步仍然關閉。';
  @override
  String get clipboardRevokePending => '已暫停同步。請重試儲存，否則重新啟動 Kaze 後會恢復同步。';
  @override
  String get clipboardUnavailable => '需要使用可驗證身分的加密連線。';
  @override
  String get title => '裝置資料';
  @override
  String get nickname => '備註名稱';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname}（${name}）';
  @override
  String get nicknameHint => '只在本機顯示，留空則使用對方的裝置名稱。';
  @override
  String get favorite => '收藏';
  @override
  String get verify => '核對裝置身分';
  @override
  String get verifyHint => '核對兩部裝置嘅圖示或指紋係咪一致。';
  @override
  late final Translations$deviceDetailsPage$info$zh_HK info = Translations$deviceDetailsPage$info$zh_HK.internal(_root);
  @override
  late final Translations$deviceDetailsPage$channels$zh_HK channels = Translations$deviceDetailsPage$channels$zh_HK.internal(_root);
  @override
  late final Translations$deviceDetailsPage$logs$zh_HK logs = Translations$deviceDetailsPage$logs$zh_HK.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$zh_HK extends Translations$verifyPage$en {
  Translations$verifyPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '驗證';
  @override
  String get icons => '圖示';
  @override
  String get text => '文字';
  @override
  String get question => '另一部裝置睇落係咪一樣？';
}

// Path: receivePage
class Translations$receivePage$zh_HK extends Translations$receivePage$en {
  Translations$receivePage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => '確認唔到接收。請重新啟動接收服務，再請對方傳多次。';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '想傳送 1 個檔案畀你',
    other: '想傳送 ${n} 個檔案畀你',
  );
  @override
  String get subTitleMessage => '傳送咗一則訊息畀你';
  @override
  String get subTitleLink => '傳送咗一條連結畀你';
  @override
  String get canceled => '對方取消咗個請求。';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$zh_HK extends Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => '唔接收';
  @override
  String selected({required Object selected, required Object total}) => '已選 ${selected} / ${total}';
  @override
  String get title => '接收選項';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => '應用程式資料夾';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => '有資料夾存在，所以自動閂咗。';
}

// Path: sendPage
class Translations$sendPage$zh_HK extends Translations$sendPage$en {
  Translations$sendPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => '正在計算校驗碼（${curr} / ${n}）';
  @override
  String get waiting => '等候對方接收';
  @override
  String get rejected => '對方拒絕咗個請求。';
  @override
  String get tooManyAttempts => '嘗試輸入 PIN 嘅次數過多';
  @override
  String get busy => '對方忙緊另一個請求。';
}

// Path: progressPage
class Translations$progressPage$zh_HK extends Translations$progressPage$en {
  Translations$progressPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get received => '已接收';
  @override
  String get sent => '已傳送';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    other: '${n} 個檔案',
  );
  @override
  String get retry => '重試';
  @override
  String get titleSending => '正在傳送檔案';
  @override
  String get titleReceiving => '正在接收檔案';
  @override
  String get savedToGallery => '已儲存到相簿';
  @override
  late final Translations$progressPage$total$zh_HK total = Translations$progressPage$total$zh_HK.internal(_root);
  @override
  late final Translations$progressPage$remainingTime$zh_HK remainingTime = Translations$progressPage$remainingTime$zh_HK.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$zh_HK extends Translations$webSharePage$en {
  Translations$webSharePage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.sendTab.sendModes.link;
  @override
  String get loading => '正在準備下載連結';
  @override
  String get stopping => '正在停止分享';
  @override
  String get error => '無法準備下載連結';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '喺瀏覽器開啟以下連結',
    other: '喺瀏覽器開啟以下任何一個連結',
  );
  @override
  String get requests => '請求';
  @override
  String get noRequests => '未有任何請求。';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => '自動接受請求';
  @override
  String get requirePin => '需要密碼';
  @override
  String pinHint({required Object pin}) => '密碼為「${pin}」';
  @override
  String get encryptionHint => 'Kaze 使用自簽憑證，瀏覽器可能會要求你確認。';
  @override
  String pendingRequests({required Object n}) => '仲有 ${n} 個請求未處理';
}

// Path: webReceivePage
class Translations$webReceivePage$zh_HK extends Translations$webReceivePage$en {
  Translations$webReceivePage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '透過連結接收';
}

// Path: aboutPage
class Translations$aboutPage$zh_HK extends Translations$aboutPage$en {
  Translations$aboutPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '關於 Kaze';
  @override
  List<String> get description => [
    '用 Kaze 喺同一區域網絡內嘅裝置之間互傳檔案、資料夾同文字，毋須帳戶或互聯網連線。',
  ];
  @override
  String get author => '作者';
  @override
  String get contributors => '貢獻者';
  @override
  String get packagers => '封裝人員';
  @override
  String get translators => '翻譯人員';
  @override
  String get licenses => '開放源碼授權';
  @override
  String get diagnostics => '診斷';
  @override
  String get project => 'Kaze 專案首頁';
  @override
  String get credits => 'LocalSend 鳴謝';
}

// Path: donationPage
class Translations$donationPage$zh_HK extends Translations$donationPage$en {
  Translations$donationPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.settingsTab.other.donate;
  @override
  String get info => 'LocalSend 係免費、開放源碼嘅應用程式。你可以捐款支持佢嘅開發。';
  @override
  String donate({required Object amount}) => '捐 ${amount}';
  @override
  String get thanks => '多謝支持！';
  @override
  String get restore => '還原應用程式內購買項目';
}

// Path: diagnostics
class Translations$diagnostics$zh_HK extends Translations$diagnostics$en {
  Translations$diagnostics$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => '偵錯模式';
  @override
  String get portableMode => '可攜模式';
  @override
  String get executable => '程式路徑';
  @override
  String get workingDirectory => '工作目錄';
  @override
  String get settingsPath => '設定檔';
  @override
  String get arguments => '啟動參數';
  @override
  String get discovery => '搜尋裝置';
  @override
  String get httpLogs => 'HTTP 記錄';
  @override
  String get copyLogs => '複製全部記錄';
  @override
  String get clearLogs => '清空記錄';
  @override
  String get clearSettings => '清除設定';
  @override
  String get clearWarning => '偏好設定、收藏、歷史記錄同本機身分都會清除。之後請重新啟動 Kaze。';
  @override
  String get resetIdentity => '重設裝置身分';
  @override
  String get resetWarning => 'Kaze 會為呢部裝置建立新身分，其他裝置需要重新驗證佢。';
  @override
  String get fingerprint => '憑證指紋（SHA-256）';
  @override
  String get certificate => '憑證';
  @override
  String get publicKey => '公鑰';
}

// Path: changelogPage
class Translations$changelogPage$zh_HK extends Translations$changelogPage$en {
  Translations$changelogPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => '載入唔到更新記錄。';
  @override
  String get translation => '翻譯';
  @override
  String get mobile => '流動版';
  @override
  String get desktop => '桌面版';
  @override
  String get breaking => '不相容嘅變更';
  @override
  String get other => '其他變更';
  @override
  String get fixes => '問題修正';
  @override
  String get performance => '效能改善';
  @override
  String get security => '安全性';
  @override
  String get features => '新功能';
  @override
  String get title => '更新記錄';
  @override
  String get preview => 'Kaze 預覽版';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      '喺 Windows 檔案總管指定下一批檔案嘅儲存位置。',
      '用 Android 分享選單，或者喺 Kaze 揀選內容，一次過傳送畀多部裝置。',
      '如果來源同儲存位置都支援，會保留檔案原本嘅修改時間。',
    ],
    '0.1.0-beta.1': [
      '收藏的裝置離線後仍會顯示。只有已選取且在線上的裝置會收到檔案。',
      '透過 IP 位址連線時，點一下星號即可核對並收藏裝置。',
      '在手機或平板電腦上，點一下接收裝置名稱旁的箭嘴即可切換裝置，已選取的檔案會保留。',
      '如果部分分享的檔案無法開啟，Kaze 會顯示提示，其餘檔案仍可傳送。',
    ],
    '0.1.0-alpha.8': [
      '撳手機頂部嘅裝置圖示，就可以睇網絡資料，開啟或關閉接收功能。',
      '喺兩部裝置分別打開對方嘅詳細資料，開啟「同步剪貼簿」。由「剪貼簿」傳送文字或支援嘅檔案之後，就可以喺另一部裝置貼上。淨係複製唔會自動傳送。',
      '喺 Windows 撳接收狀態，就可以查看或取消為下一批檔案指定嘅資料夾。預設儲存位置唔會改變。',
      '喺歷史記錄打開一次傳輸，即使中途取消或者只傳送咗一部分，都可以睇到邊啲檔案已經送到。',
      '傳輸失敗時，Kaze 會講解原因同埋下一步可以點做。',
      'Windows、macOS 同 Linux 而家有獨立嘅 Kaze 命令列工具，可以喺終端機傳送檔案、資料夾同文字。',
    ],
    '0.1.0-alpha.7': [
      '平板用單欄版面時，檔案同相簿選項喺裝置列表上面。新搵到嘅裝置會喺下面出現。',
      '用雙欄版面時，撳一下裝置就可以揀選。撳星號管理收藏，撳資訊圖示睇詳細資料。',
      '雙欄平板未揀裝置嗰陣，撳「傳送」就可以揀一部或多部接收裝置。收起面板會保留草稿。',
      '旋轉平板時，揀咗嘅檔案同接收裝置都會保留，就算收藏夾仲開住都一樣。',
    ],
    '0.1.0-alpha.6': [
      '喺電腦撳「傳送」可以揀一部或多部裝置。已經揀好就會直接傳送，下一批會記住上次嘅選擇。',
      '喺電腦撳一下裝置就可以揀選。撳星號或者睇詳細資料唔會改變選擇。',
      '裝置詳細資料、歷史記錄同設定用相同嘅轉場動畫，亦會跟隨系統嘅減少動態效果設定。',
      '傳輸時可以睇每個檔案嘅進度。閂咗結果之後，未傳送嘅內容會保留。',
      '喺歷史記錄打開一批傳輸就可以睇檔案。冇批次資料嘅舊記錄會分開列出。',
      'Android 可以將收到嘅檔案儲存到系統下載資料夾。由相簿分享相片時會盡量保留原本嘅修改時間。',
      '用分享連結可以下載揀咗嘅檔案，亦可以將成批檔案打包成 ZIP 下載。',
      '下載適合裝置嘅 Android 安裝檔，更新時可以慳啲數據。',
    ],
    '0.1.0-alpha.5': [
      '電腦同手機上都可以見到新嘅花栗鼠圖示。',
      '淺色同深色模式都可以用栗色主題。喺「設定 → 顏色」揀 Kaze 就可以切換。',
      'Android 嘅主題圖示、快速設定同傳輸通知亦換上咗花栗鼠。',
      '喺 macOS 閂咗傳輸結果或者開始新傳輸時，Dock 圖示會清除上次嘅狀態。',
    ],
    '0.1.0-alpha.4': [
      '手機橫放時，檔案同附近裝置會並排顯示。捲動檔案列表時都撳到傳送掣。',
      '旋轉平板或者調整分割畫面大小之後，揀咗嘅檔案同裝置會保留。較闊嘅視窗會顯示雙欄。',
      '由 Android 分享多張相片時，可以一邊睇相，一邊喺背景載入縮圖。',
      '收起分享面板時，唔會再短暫顯示其他裝置或者空白首頁。',
      '查看收到嘅檔案時，長檔名會保持喺同一行。',
    ],
    '0.1.0-alpha.3': [
      '喺傳輸頁面睇進度，撳一下裝置就可以打開儲存資料夾。',
      '直接喺傳輸頁面睇收到嘅檔案、訊息同連結。處理完會返到之前嘅選擇。',
      '由其他 Android 應用程式分享時，原本嘅應用程式仍會顯示喺 Kaze 面板後面。',
      '喺 Windows 檔案總管嘅「傳送到」選單可以搵到 Kaze。',
    ],
    '0.1.0-alpha.2': [
      '調整、放大到最大或者還原桌面視窗時，附近裝置同揀咗嘅檔案會保持並排顯示。',
      '開啟「記住視窗大小同位置」後，Kaze 會以上次一般視窗嘅大小重新開啟。',
    ],
    '0.1.0-alpha.1': [
      '由電腦傳送檔案，或者為下一批接收嘅檔案指定資料夾。',
      '由手機應用程式分享內容，核對揀咗嘅項目，再揀一部或多部裝置。',
      '如果來源同儲存位置都支援，會保留檔案原本嘅修改時間。',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$zh_HK extends Translations$whatsNewPage$en {
  Translations$whatsNewPage$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} 更新內容';
  @override
  late final Translations$whatsNewPage$changes$zh_HK changes = Translations$whatsNewPage$changes$zh_HK.internal(_root);
}

// Path: dialogs
class Translations$dialogs$zh_HK extends Translations$dialogs$en {
  Translations$dialogs$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$dialogs$addFile$zh_HK addFile = Translations$dialogs$addFile$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$openFile$zh_HK openFile = Translations$dialogs$openFile$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$addressInput$zh_HK addressInput = Translations$dialogs$addressInput$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$cancelSession$zh_HK cancelSession = Translations$dialogs$cancelSession$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$cannotOpenFile$zh_HK cannotOpenFile = Translations$dialogs$cannotOpenFile$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$encryptionDisabledNotice$zh_HK encryptionDisabledNotice =
      Translations$dialogs$encryptionDisabledNotice$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$errorDialog$zh_HK errorDialog = Translations$dialogs$errorDialog$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$favoriteDialog$zh_HK favoriteDialog = Translations$dialogs$favoriteDialog$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$favoriteDeleteDialog$zh_HK favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$favoriteEditDialog$zh_HK favoriteEditDialog = Translations$dialogs$favoriteEditDialog$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$fileInfo$zh_HK fileInfo = Translations$dialogs$fileInfo$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$fileNameInput$zh_HK fileNameInput = Translations$dialogs$fileNameInput$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$historyClearDialog$zh_HK historyClearDialog = Translations$dialogs$historyClearDialog$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$localNetworkUnauthorized$zh_HK localNetworkUnauthorized =
      Translations$dialogs$localNetworkUnauthorized$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$messageInput$zh_HK messageInput = Translations$dialogs$messageInput$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$noFiles$zh_HK noFiles = Translations$dialogs$noFiles$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$noPermission$zh_HK noPermission = Translations$dialogs$noPermission$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$notAvailableOnPlatform$zh_HK notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$zh_HK.internal(
    _root,
  );
  @override
  late final Translations$dialogs$qr$zh_HK qr = Translations$dialogs$qr$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$quickActions$zh_HK quickActions = Translations$dialogs$quickActions$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$quickSaveNotice$zh_HK quickSaveNotice = Translations$dialogs$quickSaveNotice$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$quickSaveFromFavoritesNotice$zh_HK quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$pin$zh_HK pin = Translations$dialogs$pin$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$sendModeHelp$zh_HK sendModeHelp = Translations$dialogs$sendModeHelp$zh_HK.internal(_root);
  @override
  late final Translations$dialogs$zoom$zh_HK zoom = Translations$dialogs$zoom$zh_HK.internal(_root);
}

// Path: sanitization
class Translations$sanitization$zh_HK extends Translations$sanitization$en {
  Translations$sanitization$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get empty => '檔案名稱唔可以係吉嘅。';
  @override
  String get invalid => '檔案名稱唔可以包括唔用得嘅字元。';
}

// Path: tray
class Translations$tray$zh_HK extends Translations$tray$en {
  Translations$tray$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => '退出 Kaze';
  @override
  String get closeWindows => '離開';
}

// Path: web
class Translations$web$zh_HK extends Translations$web$en {
  Translations$web$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => '輸入密碼';
  @override
  String get invalidPin => '密碼無效';
  @override
  String get tooManyAttempts => '嘗試次數過多，請稍後再試';
  @override
  String get rejected => '已遭對方拒絕';
  @override
  String get files => _root.general.files;
  @override
  String get fileName => '檔案名稱';
  @override
  String get size => '大細';
}

// Path: assetPicker
class Translations$assetPicker$zh_HK extends Translations$assetPicker$en {
  Translations$assetPicker$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => _root.general.confirm;
  @override
  String get cancel => _root.general.cancel;
  @override
  String get edit => _root.general.edit;
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => '載入失敗';
  @override
  String get original => '原始檔案';
  @override
  String get preview => '預覽';
  @override
  String get select => '揀選';
  @override
  String get emptyList => '列表冇嘢';
  @override
  String get unSupportedAssetType => '檔案類型唔支援。';
  @override
  String get unableToAccessAll => '無法存取裝置入面所有檔案';
  @override
  String get viewingLimitedAssetsTip => '目前只會顯示 Kaze 獲准存取嘅檔案同相簿。';
  @override
  String get changeAccessibleLimitedAssets => '撳呢度更新可存取檔案';
  @override
  String get accessAllTip => 'Kaze 目前只可存取部分檔案。你可以喺系統設定允許存取所有相片同影片。';
  @override
  String get goToSystemSettings => '開啟系統設定';
  @override
  String get accessLimitedAssets => '喺限制存取嘅情況下繼續';
  @override
  String get accessiblePathName => '可存取檔案';
  @override
  String get sTypeAudioLabel => '音樂';
  @override
  String get sTypeImageLabel => '相片';
  @override
  String get sTypeVideoLabel => '影片';
  @override
  String get sTypeOtherLabel => '其他媒體';
  @override
  String get sActionPlayHint => '播放';
  @override
  String get sActionPreviewHint => _root.assetPicker.preview;
  @override
  String get sActionSelectHint => _root.assetPicker.select;
  @override
  String get sActionSwitchPathLabel => '更改路徑';
  @override
  String get sActionUseCameraHint => '影相';
  @override
  String get sNameDurationLabel => '持續時間';
  @override
  String get sUnitAssetCountLabel => '數量';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$zh_HK extends Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP：';
  @override
  String get port => '連接埠：';
  @override
  String get alias => '名：';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$zh_HK extends Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get off => '每次詢問';
  @override
  String get favorites => '只限已收藏裝置';
  @override
  String get on => '所有裝置';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$zh_HK extends Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => '選擇內容';
  @override
  String get contentHint => '檔案、資料夾、相片或文字';
  @override
  String get receiverOff => '已關閉接收';
  @override
  String get stoppingReceiver => '正在關閉接收';
  @override
  String get receiverInUse => '傳送或分享結束後就可以更改接收狀態。';
  @override
  String get receiverChanged => '接收狀態有變，請確認後再試。';
  @override
  String get receiverStopFailed => '未能確認接收是否已關閉。';
  @override
  String selected({required Object n}) => '已選 ${n} 項';
  @override
  String get clear => '清除';
  @override
  String get cleared => '已清除待傳送清單';
  @override
  String get undo => '復原';
  @override
  String get newDevice => '新增裝置';
  @override
  String get to => '傳送至';
  @override
  String several({required Object n}) => '傳送至 ${n} 部裝置';
  @override
  String get link => '連結';
  @override
  String get browse => '瀏覽檔案';
  @override
  String get browseHint => '喺系統檔案管理員揀選多個檔案';
  @override
  String get folder => '選擇資料夾';
  @override
  String get folderHint => '包括子資料夾內嘅檔案';
  @override
  String get emptyFolder => '呢個資料夾入面冇可以傳送嘅檔案。';
  @override
  String get receive => '接收檔案？';
}

// Path: sendTab.selection
class Translations$sendTab$selection$zh_HK extends Translations$sendTab$selection$en {
  Translations$sendTab$selection$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get pending => '待傳送';
  @override
  String get empty => '尚未選取要傳送的內容';
  @override
  String pasteHint({required Object shortcut}) => '按 ${shortcut} 貼上檔案、圖片或文字';
  @override
  String get remove => '從待傳送清單移除';
  @override
  String get clear => '清除選擇';
  @override
  String get title => '揀選';
  @override
  String files({required Object files}) => '已選擇 ${files} 個檔案';
  @override
  String size({required Object size}) => '大細：${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$zh_HK extends Translations$sendTab$picker$en {
  Translations$sendTab$picker$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get camera => '相機';
  @override
  String get albums => '相簿';
  @override
  String get images => '圖片';
  @override
  String get audio => '音訊';
  @override
  String get videos => '影片';
  @override
  String get otherFiles => '其他檔案';
  @override
  String get file => '檔案';
  @override
  String get folder => '資料夾';
  @override
  String get media => '媒體';
  @override
  String get text => '文字';
  @override
  String get app => '應用程式';
  @override
  String get clipboard => '貼上';
}

// Path: sendTab.sendModes
class Translations$sendTab$sendModes$zh_HK extends Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get single => '單一接收者';
  @override
  String get multiple => '多個接收者';
  @override
  String get link => '透過連結分享';
}

// Path: settingsTab.general
class Translations$settingsTab$general$zh_HK extends Translations$settingsTab$general$en {
  Translations$settingsTab$general$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '一般';
  @override
  String get brightness => '亮度';
  @override
  late final Translations$settingsTab$general$brightnessOptions$zh_HK brightnessOptions =
      Translations$settingsTab$general$brightnessOptions$zh_HK.internal(_root);
  @override
  String get color => '色彩';
  @override
  late final Translations$settingsTab$general$colorOptions$zh_HK colorOptions = Translations$settingsTab$general$colorOptions$zh_HK.internal(_root);
  @override
  String get language => '語言';
  @override
  late final Translations$settingsTab$general$languageOptions$zh_HK languageOptions = Translations$settingsTab$general$languageOptions$zh_HK.internal(
    _root,
  );
  @override
  String get saveWindowPlacement => '退出嗰陣記低視窗位置';
  @override
  String get saveWindowPlacementWindows => '記住視窗大小同位置';
  @override
  String get alwaysOnTop => '視窗置頂';
  @override
  String get alwaysOnTopUnavailable => 'Wayland 唔支援';
  @override
  String get minimizeToTray => '關閉嗰陣縮細做通知圖示';
  @override
  String get launchAtStartup => '開機自動啟動';
  @override
  String get launchMinimized => '自動啟動成通知圖示';
  @override
  String get showInContextMenu => '喺檔案總管右鍵選單顯示 Kaze';
  @override
  String get contextMenuHint => '右擊檔案或資料夾，選擇「傳送到 → Kaze」。右擊資料夾空白處可指定接收位置。';
  @override
  String get softwareRendering => '軟件渲染';
  @override
  String get softwareRenderingDescription => '如果視窗一直空白、顯示唔正常或者一開就閂咗，就開呢個選項。重新啟動之後先生效。';
  @override
  String get animations => '動畫';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$zh_HK extends Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '接收';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => '完成後自動關閉傳輸畫面';
  @override
  String get destination => '儲存位置';
  @override
  String get downloads => '下載資料夾';
  @override
  String get saveToGallery => '儲存到相簿';
  @override
  String get saveToHistory => '儲存到歷史記錄';
  @override
  String get verifyChecksums => '接收檔案時驗證校驗碼';
}

// Path: settingsTab.send
class Translations$settingsTab$send$zh_HK extends Translations$settingsTab$send$en {
  Translations$settingsTab$send$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '傳送';
  @override
  String get shareViaLinkAutoAccept => '透過連結分享時自動接受下載要求';
  @override
  String get createChecksums => '傳送檔案時建立校驗碼';
}

// Path: settingsTab.network
class Translations$settingsTab$network$zh_HK extends Translations$settingsTab$network$en {
  Translations$settingsTab$network$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '網絡';
  @override
  String get needRestart => '重新啟動接收服務後生效';
  @override
  String get server => '接收服務';
  @override
  String get alias => '裝置名稱';
  @override
  String get deviceType => '裝置類型';
  @override
  late final Translations$settingsTab$network$deviceTypes$zh_HK deviceTypes = Translations$settingsTab$network$deviceTypes$zh_HK.internal(_root);
  @override
  String get deviceModel => '裝置型號';
  @override
  String get port => '連接埠';
  @override
  String get network => '網絡';
  @override
  late final Translations$settingsTab$network$networkOptions$zh_HK networkOptions = Translations$settingsTab$network$networkOptions$zh_HK.internal(
    _root,
  );
  @override
  String get discoveryTimeout => '搜尋逾時（毫秒）';
  @override
  String get invalidTimeout => '請輸入大於 0 嘅整數，單位係毫秒。';
  @override
  String get useSystemName => '用系統名稱';
  @override
  String get generateRandomAlias => '產生裝置名稱';
  @override
  String portWarning({required Object defaultPort}) => '更改連接埠後，其他裝置可能搵唔到你。預設連接埠為 ${defaultPort}。';
  @override
  String get encryption => '加密傳送';
  @override
  String get multicastGroup => '多播 IP 地址';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) => '用自訂多播地址嘅話其他裝置有機會偵測唔到你。（預設：${defaultMulticast}）';
}

// Path: settingsTab.other
class Translations$settingsTab$other$zh_HK extends Translations$settingsTab$other$en {
  Translations$settingsTab$other$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '其他';
  @override
  String get support => '支援 LocalSend';
  @override
  String get donate => '捐款';
  @override
  String get privacyPolicy => '私隱權政策';
  @override
  String get termsOfUse => '服務條款';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$zh_HK extends Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get failed => '未能完成操作。請檢查系統權限，或手動查看防火牆設定。';
  @override
  String confirm({required Object port}) => '呢啲規則會允許連接埠 ${port} 嘅 TCP 同 UDP 傳入連線，亦會影響其他網絡。Windows 會要求管理員權限。';
  @override
  String get preview => '查看防火牆指令';
  @override
  String get symptom => '傳送到，但接收唔到';
  @override
  String solution({required Object port}) => '請檢查防火牆有冇允許 Kaze 喺連接埠 ${port} 接收 TCP 同 UDP 連線。';
  @override
  String get openFirewall => '開啟防火牆設定';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$zh_HK extends Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '搵唔到對方裝置';
  @override
  String get solution => '確認兩部裝置連上同一個區域網絡，再核對連接埠、多播地址同加密設定。亦可以返去裝置列表，用 IP 地址連線。';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$zh_HK extends Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '兩部裝置都連唔到線';
  @override
  String get solution => '確認兩部裝置都開咗接收。部分訪客網絡會隔離裝置，請改用允許裝置互相連線嘅網絡。';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$zh_HK extends Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.dialogs.openFile.title;
  @override
  String get showInFolder => '喺檔案瀏覽器顯示';
  @override
  String get info => '資訊';
  @override
  String get deleteFromHistory => '刪走呢筆記錄';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$zh_HK extends Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get name => '名稱';
  @override
  String get version => '版本';
  @override
  String protocol({required Object version}) => '通訊協定 v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$zh_HK extends Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '連線詳情';
  @override
  String get copy => '複製位址同連接埠';
  @override
  String get encrypted => '加密連線';
  @override
  String get unencrypted => '連線未加密';
  @override
  String get mixed => '部分位址未加密';
  @override
  String get unavailable => '暫時冇區域網絡位址';
  @override
  String get you => '你';
  @override
  String get outgoing => '本機發起';
  @override
  String get incoming => '對方發起';
  @override
  String get unreachable => '暫時連接唔到呢部裝置';
  @override
  String get works => '正常';
  @override
  String get notTested => '未測試';
  @override
  String get failed => '失敗';
  @override
  String get notSeen => '未見過';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$zh_HK extends Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '連線記錄';
  @override
  String get empty => '暫時冇連線記錄。';
  @override
  String get refresh => '重新整理記錄';
  @override
  String get copy => '複製連線記錄';
  @override
  String outbound({required Object protocol, required Object host}) => '經 ${protocol}（${host}）連到對方';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => '經 ${protocol}（${host}）連唔到：${error}';
  @override
  String inbound({required Object protocol, required Object host}) => '對方經 ${protocol}（${host}）連到你';
  @override
  String multicastInbound({required Object host}) => '收到多播廣播（${host}）';
}

// Path: progressPage.total
class Translations$progressPage$total$zh_HK extends Translations$progressPage$total$en {
  Translations$progressPage$total$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$progressPage$total$title$zh_HK title = Translations$progressPage$total$title$zh_HK.internal(_root);
  @override
  String count({required Object curr, required Object n}) => '檔案：${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => '大細：${curr} / ${n}';
  @override
  String speed({required Object speed}) => '速度：${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$zh_HK extends Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    m,
    other: '${m} 分鐘',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    h,
    other: '${h} 個鐘頭',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class Translations$whatsNewPage$changes$zh_HK extends Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$whatsNewPage$changes$v1_18_0$zh_HK v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$zh_HK.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$zh_HK extends Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '將檔案加至選擇';
  @override
  String get content => '想加入咩檔案？';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$zh_HK extends Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '開啟檔案';
  @override
  String get content => '你係咪要開啟接收咗嘅檔案？';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$zh_HK extends Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '連接裝置';
  @override
  String get hashtag => '標籤';
  @override
  String get ip => 'IP 地址';
  @override
  String get recentlyUsed => '輸入記錄：';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$zh_HK extends Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '停止傳輸？';
  @override
  String get content => '未傳完嘅檔案需要重新傳送。';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$zh_HK extends Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '無法開啟檔案';
  @override
  String content({required Object file}) => '請檢查「${file}」係咪已經移動、改名或刪除。';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$zh_HK extends Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '加密已停用';
  @override
  String get content => '閂咗之後，傳輸會用未加密嘅 HTTP 連線。';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$zh_HK extends Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$zh_HK extends Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '收藏';
  @override
  String get noFavorites => '未收藏任何裝置。';
  @override
  String get addFavorite => _root.general.add;
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$zh_HK extends Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '取消收藏裝置';
  @override
  String content({required Object name}) => '你係咪要取消收藏裝置「${name}」？';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$zh_HK extends Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => '呢部裝置已經收藏咗。儲存後會更新現有嘅裝置資料。';
  @override
  String get titleAdd => '新增至收藏';
  @override
  String get titleEdit => '編輯收藏';
  @override
  String get name => '名';
  @override
  String get auto => '（自動）';
  @override
  String get ip => 'IP 地址';
  @override
  String get port => '連接埠';
  @override
  String get invalidPort => '請輸入 1 至 65535 之間嘅整數。';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$zh_HK extends Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '檔案資訊';
  @override
  String get fileName => '檔案名稱：';
  @override
  String get path => '路徑：';
  @override
  String get size => '大小：';
  @override
  String get sender => '傳送者：';
  @override
  String get time => '時間：';
}

// Path: dialogs.fileNameInput
class Translations$dialogs$fileNameInput$zh_HK extends Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '修改檔名';
  @override
  String original({required Object original}) => '原名：${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$zh_HK extends Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '清除歷史記錄';
  @override
  String get content => '你係咪真係要剷走全部歷史記錄？';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$zh_HK extends Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => '開唔到設定。請手動檢查 Kaze 嘅權限。';
  @override
  String get title => '允許存取區域網絡';
  @override
  String get description => 'Kaze 需要存取區域網絡先可以搵到附近裝置同收發檔案。請喺系統設定允許存取。';
  @override
  String get gotoSettings => '開啟設定';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$zh_HK extends Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '輸入訊息';
  @override
  String get multiline => '多行';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$zh_HK extends Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '冇揀選檔案';
  @override
  String get content => '最少需要揀選一個檔案。';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$zh_HK extends Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '權限閂咗';
  @override
  String get content => '存取受限，請喺系統設定檢查 Kaze 嘅權限。';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$zh_HK extends Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '無法使用';
  @override
  String get content => '此功能只適用於：';
}

// Path: dialogs.qr
class Translations$dialogs$qr$zh_HK extends Translations$dialogs$qr$en {
  Translations$dialogs$qr$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '二維碼';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$zh_HK extends Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '批次改名';
  @override
  String get counter => '按序號';
  @override
  String get prefix => '檔名前綴';
  @override
  String get padZero => '序號前補零';
  @override
  String get sortBeforeCount => '先按檔名排序';
  @override
  String get random => '隨機';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$zh_HK extends Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => '同一網絡嘅任何人都可以直接傳檔案畀你，毋須確認。';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$zh_HK extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    '自動接受已收藏裝置嘅檔案傳輸要求。',
    '只喺信任嘅網絡使用自動儲存。如要逐次確認，請揀「每次詢問」。',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$zh_HK extends Translations$dialogs$pin$en {
  Translations$dialogs$pin$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => '打開下載連結時需要輸入呢個 PIN。';
  @override
  String get receiveHint => '其他裝置傳送檔案到本機時，需要輸入呢個 PIN。';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN 唔啱，請再輸入';
  @override
  String get setTitle => '設定 PIN';
  @override
  String get title => _root.web.enterPin;
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$zh_HK extends Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.sendTab.sendMode;
  @override
  String get single => '傳送至一部裝置，完成後清除選取項目。';
  @override
  String get multiple => '保留已選內容，方便再傳送畀其他裝置。';
  @override
  String get link => '分享連結後，同一區域網絡嘅人可以用瀏覽器下載已選檔案。';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$zh_HK extends Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get title => '放大連結';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$zh_HK extends Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get system => '跟機';
  @override
  String get dark => '暗色';
  @override
  String get light => '亮色';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$zh_HK extends Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get system => '跟機';
  @override
  String get oled => 'OLED';
  @override
  String get custom => '自訂';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$zh_HK extends Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get system => '跟機';
  @override
  String get search => '搜尋語言';
  @override
  String get noResults => '搵唔到符合嘅語言';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$zh_HK extends Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => '流動裝置';
  @override
  String get desktop => '電腦';
  @override
  String get web => '瀏覽器';
  @override
  String get headless => '命令列';
  @override
  String get server => '伺服器';
}

// Path: settingsTab.network.networkOptions
class Translations$settingsTab$network$networkOptions$zh_HK extends Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String get all => '全部';
  @override
  String get filtered => '已篩選';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$zh_HK extends Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => '進度：${time}';
  @override
  String get finishedError => '傳輸出錯';
  @override
  String get canceledSender => '傳送者取消咗';
  @override
  String get canceledReceiver => '接收者取消咗';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$zh_HK extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$zh_HK.internal(TranslationsZhHk root) : this._root = root, super.internal(root);

  final TranslationsZhHk _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    '加密唔再拖慢傳輸。如果你之前喺呢部裝置閂咗加密，而家會自動重新開返。',
    '而家已收藏裝置嘅請求會自動接受。呢個功能預設開啟，可以喺設定入面閂咗佢。',
    'Android 而家就算個 app 喺背景運行或者熄咗畫面，傳輸都會繼續。iOS 就仲係要保持個 app 喺前景。',
  ];
}
