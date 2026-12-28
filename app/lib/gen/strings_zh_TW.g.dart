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
class TranslationsZhTw extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsZhTw({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.zhTw,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <zh-TW>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsZhTw _root = this; // ignore: unused_field

  @override
  TranslationsZhTw $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhTw(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final Translations$safety$zh_TW safety = Translations$safety$zh_TW.internal(_root);
  @override
  late final Translations$failures$zh_TW failures = Translations$failures$zh_TW.internal(_root);
  @override
  late final Translations$general$zh_TW general = Translations$general$zh_TW.internal(_root);
  @override
  late final Translations$receiveTab$zh_TW receiveTab = Translations$receiveTab$zh_TW.internal(_root);
  @override
  late final Translations$favoriteDevices$zh_TW favoriteDevices = Translations$favoriteDevices$zh_TW.internal(_root);
  @override
  late final Translations$sendTab$zh_TW sendTab = Translations$sendTab$zh_TW.internal(_root);
  @override
  late final Translations$settingsTab$zh_TW settingsTab = Translations$settingsTab$zh_TW.internal(_root);
  @override
  late final Translations$troubleshootPage$zh_TW troubleshootPage = Translations$troubleshootPage$zh_TW.internal(_root);
  @override
  late final Translations$networkInterfacesPage$zh_TW networkInterfacesPage = Translations$networkInterfacesPage$zh_TW.internal(_root);
  @override
  late final Translations$receiveHistoryPage$zh_TW receiveHistoryPage = Translations$receiveHistoryPage$zh_TW.internal(_root);
  @override
  late final Translations$apkPickerPage$zh_TW apkPickerPage = Translations$apkPickerPage$zh_TW.internal(_root);
  @override
  late final Translations$deviceDetailsPage$zh_TW deviceDetailsPage = Translations$deviceDetailsPage$zh_TW.internal(_root);
  @override
  late final Translations$verifyPage$zh_TW verifyPage = Translations$verifyPage$zh_TW.internal(_root);
  @override
  late final Translations$receivePage$zh_TW receivePage = Translations$receivePage$zh_TW.internal(_root);
  @override
  late final Translations$receiveOptionsPage$zh_TW receiveOptionsPage = Translations$receiveOptionsPage$zh_TW.internal(_root);
  @override
  late final Translations$sendPage$zh_TW sendPage = Translations$sendPage$zh_TW.internal(_root);
  @override
  late final Translations$progressPage$zh_TW progressPage = Translations$progressPage$zh_TW.internal(_root);
  @override
  late final Translations$webSharePage$zh_TW webSharePage = Translations$webSharePage$zh_TW.internal(_root);
  @override
  late final Translations$webReceivePage$zh_TW webReceivePage = Translations$webReceivePage$zh_TW.internal(_root);
  @override
  late final Translations$aboutPage$zh_TW aboutPage = Translations$aboutPage$zh_TW.internal(_root);
  @override
  late final Translations$donationPage$zh_TW donationPage = Translations$donationPage$zh_TW.internal(_root);
  @override
  late final Translations$diagnostics$zh_TW diagnostics = Translations$diagnostics$zh_TW.internal(_root);
  @override
  late final Translations$changelogPage$zh_TW changelogPage = Translations$changelogPage$zh_TW.internal(_root);
  @override
  late final Translations$whatsNewPage$zh_TW whatsNewPage = Translations$whatsNewPage$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$zh_TW dialogs = Translations$dialogs$zh_TW.internal(_root);
  @override
  late final Translations$sanitization$zh_TW sanitization = Translations$sanitization$zh_TW.internal(_root);
  @override
  late final Translations$tray$zh_TW tray = Translations$tray$zh_TW.internal(_root);
  @override
  late final Translations$web$zh_TW web = Translations$web$zh_TW.internal(_root);
  @override
  late final Translations$assetPicker$zh_TW assetPicker = Translations$assetPicker$zh_TW.internal(_root);
}

// Path: safety
class Translations$safety$zh_TW extends Translations$safety$en {
  Translations$safety$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => '身分未驗證';
  @override
  String get review => '請確認來源後再接收';
  @override
  String get manual => '請從檔案管理員開啟';
  @override
  String get manualHint => '檔案已儲存。開啟前，請確認檔名和來源。';
}

// Path: failures
class Translations$failures$zh_TW extends Translations$failures$en {
  Translations$failures$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => '無法更新歷史記錄，請再試一次。';
  @override
  String get deviceName => '無法取得系統名稱，請輸入或隨機產生裝置名稱。';
  @override
  String get setting => '無法儲存這項設定，請再試一次。';
  @override
  String get pinLimit => '請對方核對 PIN 並重新啟動接收服務，再重新傳送。';
  @override
  String get clipboardRead => '無法讀取剪貼簿，請重新複製後再試一次。';
  @override
  String get clipboardWrite => '無法更新剪貼簿';
  @override
  String get clipboardWriteHint => '已收到內容，可在 Kaze 手動複製。';
  @override
  String get clipboardRevoked => '已關閉與這台裝置的剪貼簿同步。請重新選擇內容並傳送。';
  @override
  String get clipboardMissing => '複製的檔案已失效，請重新複製。';
  @override
  String get unreachable => '無法連線到接收裝置';
  @override
  String get unreachableHint => '請確認兩台裝置連到同一個網路，並在接收裝置上開啟 Kaze 和接收功能。';
  @override
  String get address => '無法連線到這台裝置';
  @override
  String get addressHint => '請檢查位址和連接埠，並確認對方已開啟接收功能。';
  @override
  String get localAddress => '這個位址指向本機';
  @override
  String get localAddressHint => '請輸入另一台裝置的位址。';
  @override
  String get identity => '無法確認裝置身分';
  @override
  String get identityHint => '請與對方核對裝置資訊，再重新選取裝置。';
  @override
  String get timeout => '連線逾時';
  @override
  String get timeoutHint => '請檢查兩台裝置的網路連線後再試一次。';
  @override
  String get interrupted => '傳輸中斷';
  @override
  String get interruptedHint => '請先確認已收到的檔案，重新連線後由傳送端補傳缺少的檔案。';
  @override
  String get busy => '上一次傳輸尚未結束';
  @override
  String get busyHint => '請稍後再試。';
  @override
  String get expired => '接收要求已過期';
  @override
  String get expiredHint => '請對方重新傳送。';
  @override
  String get checksum => '檔案驗證失敗';
  @override
  String get checksumHint => '收到的內容與原始檔案不符，請重新傳輸。';
  @override
  String get storage => '儲存空間不足';
  @override
  String get storageHint => '請釋出儲存空間或改用其他資料夾，再請對方補傳缺少的檔案。';
  @override
  String get save => '無法儲存檔案';
  @override
  String get saveHint => '請檢查儲存資料夾和寫入權限，再請對方重新傳送。';
  @override
  String get unreadable => '無法讀取檔案';
  @override
  String get unreadableHint => '請確認檔案仍在原來的位置，再重新選取。';
  @override
  String get send => '傳送未完成';
  @override
  String get sendHint => '請檢查待傳送的內容和接收裝置後再試一次。';
  @override
  String get receive => '接收未完成';
  @override
  String get receiveHint => '請檢查儲存資料夾和網路連線，再請對方重新傳送。';
  @override
  String get notSent => '未傳送';
  @override
  String get notReceived => '未接收';
  @override
  String get unconfirmed => '無法確認接收結果';
  @override
  String get unconfirmedHint => '請先查看接收裝置上的檔案，再決定是否重新傳送。';
  @override
  String get startup => '無法啟動 Kaze';
  @override
  String get startupHint => '請關閉 Kaze 後重新開啟。';
  @override
  String get receiver => '無法啟動接收服務。請檢查網路和連接埠設定後再試一次。';
  @override
  String get folder => '無法開啟資料夾。請確認資料夾仍在原來的位置。';
  @override
  String get gallery => '無法開啟相簿。請在系統相簿查看已儲存的內容。';
  @override
  String get destination => '無法使用這個儲存位置，請重新選擇資料夾。';
  @override
  String get copy => '複製失敗，請再試一次。';
  @override
  String get openLink => '無法開啟連結，請檢查網址或複製到瀏覽器中開啟。';
  @override
  String get logs => '無法載入連線紀錄';
  @override
  String get refreshLogs => '無法重新整理，仍顯示上次的紀錄。';
  @override
  String get shareLink => '請檢查網路連線，確認接收服務正常運作後再試一次。';
  @override
  String get share => '無法傳送分享內容，請重新選取檔案或裝置。';
  @override
  String get favorite => '無法更新收藏，請再試一次。';
  @override
  String get nickname => '無法儲存備註名稱，請再試一次。';
  @override
  String get summary => '傳輸未完成';
}

// Path: general
class Translations$general$zh_TW extends Translations$general$en {
  Translations$general$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get accept => '接受';
  @override
  String get accepted => '已接受';
  @override
  String get add => '新增';
  @override
  String get advanced => '進階';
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
  String get finished => '已完成';
  @override
  String get hide => '隱藏';
  @override
  String get off => '關閉';
  @override
  String get offline => '離線';
  @override
  String get on => '開啟';
  @override
  String get online => '線上';
  @override
  String get open => '開啟';
  @override
  String get queue => '佇列';
  @override
  String get quickSave => '自動儲存';
  @override
  String get quickSaveFromFavorites => '自動儲存來自「最愛」裝置的檔案';
  @override
  String get renamed => '已重新命名';
  @override
  String get reset => '復原變更';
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
  String get unchanged => '未變更';
  @override
  String get unknown => '未知';
  @override
  String get noItemInClipboard => '剪貼簿中沒有內容。';
}

// Path: receiveTab
class Translations$receiveTab$zh_TW extends Translations$receiveTab$en {
  Translations$receiveTab$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '接收';
  @override
  late final Translations$receiveTab$infoBox$zh_TW infoBox = Translations$receiveTab$infoBox$zh_TW.internal(_root);
  @override
  late final Translations$receiveTab$quickSave$zh_TW quickSave = Translations$receiveTab$quickSave$zh_TW.internal(_root);
  @override
  String get link => '透過連結接收';
}

// Path: favoriteDevices
class Translations$favoriteDevices$zh_TW extends Translations$favoriteDevices$en {
  Translations$favoriteDevices$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get section => '最愛裝置';
  @override
  String get other => '其他裝置';
  @override
  String get missing => '找不到裝置';
  @override
  String offlineGroup({required Object n}) => '找不到的最愛裝置（${n}）';
  @override
  String reconnectFailed({required Object n}) => '無法連線到 ${n} 台裝置';
  @override
  String get reconnect => '重新連線';
  @override
  String get refresh => '重新搜尋找不到的最愛裝置';
  @override
  String get remembered => '已記住選取項目，重新連線後會自動選取此裝置。';
  @override
  String get connect => '連線';
  @override
  String get save => '同時加入最愛';
  @override
  String get update => '更新位址並選取';
  @override
  String get removeFavorite => '從最愛移除';
  @override
  String get ipRequired => '請輸入 IP 位址。';
  @override
  String get sticky => '重新連線時會確認是否為同一部裝置。變更位址不會替換最愛中的裝置。';
  @override
  String get fullAddress => '輸入完整 IP 位址';
  @override
  String get shortAddress => '只輸入 IP 位址的最後一段';
  @override
  String get editAddress => '編輯位址';
  @override
  String get saveAndSelect => '加入最愛並選取';
  @override
  String get check => '確認裝置';
  @override
  String get checkHint => '加入最愛前，請先確認裝置名稱和位址。';
  @override
  String get updateHint => '這部裝置已加入最愛。更新連線位址後，原本的備註名稱會保留。';
}

// Path: sendTab
class Translations$sendTab$zh_TW extends Translations$sendTab$en {
  Translations$sendTab$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => '空間不足，無法加入所選內容。請釋出本機儲存空間後再試。';
  @override
  String get readFailed => '無法讀取所選內容，請確認內容仍可用後重新選取。';
  @override
  String get mediaFailed => '無法開啟相簿，請再試一次或改選檔案。';
  @override
  late final Translations$sendTab$mobile$zh_TW mobile = Translations$sendTab$mobile$zh_TW.internal(_root);
  @override
  String get ready => '可接收檔案';
  @override
  String get startingReceiver => '正在準備接收';
  @override
  String get replaceContent => '取代內容';
  @override
  String get dropToReplace => '放開即可取代待傳送的內容';
  @override
  String get noDevices => '尚未找到附近的裝置';
  @override
  String get chooseDevice => '選擇接收裝置';
  @override
  String get connectByIp => '透過 IP 位址連線';
  @override
  String get preparingShare => '正在準備分享內容';
  @override
  String get connecting => '正在連線至裝置';
  @override
  String get scanning => '正在搜尋附近的裝置';
  @override
  String get discoveryHint => '請在同一區域網路的其他裝置上開啟 Kaze。';
  @override
  String sendTo({required Object device}) => '傳送至 ${device}';
  @override
  String get ipSuffix => 'IP 末段';
  @override
  String get dropHere => '將檔案或資料夾拖曳至此';
  @override
  String get selectFiles => '選擇檔案';
  @override
  String get receiveHere => '在此接收下一批檔案';
  @override
  String get currentBatch => '本次接收';
  @override
  String get nextBatch => '下一批檔案將儲存至';
  @override
  String get restoreFolder => '還原預設資料夾';
  @override
  String get invalidFolder => '請選擇一個現有資料夾來接收下一批檔案。';
  @override
  String get shareFailed => '部分分享的檔案無法開啟，請在 Kaze 中重新選擇。';
  @override
  String get pickerFailed => '無法開啟系統選擇器，請從檔案管理員分享給 Kaze。';
  @override
  String get unreadableSelection => '無法讀取部分所選檔案，請重新選取。';
  @override
  String get cameraFailed => '拍照失敗，請重試或從相簿選擇。';
  @override
  String get transfers => '傳輸工作';
  @override
  String get chooseContent => '選擇要傳送的內容';
  @override
  String get transfer => '傳輸';
  @override
  String get attribution => 'Kaze 以 LocalSend 為基礎開發，由 Cedarflake 獨立維護。';
  @override
  String get title => '傳送';
  @override
  late final Translations$sendTab$selection$zh_TW selection = Translations$sendTab$selection$zh_TW.internal(_root);
  @override
  late final Translations$sendTab$picker$zh_TW picker = Translations$sendTab$picker$zh_TW.internal(_root);
  @override
  String get shareIntentInfo => '您也可以使用您的行動裝置中的「分享」功能更簡單地選取檔案。';
  @override
  String get nearbyDevices => '附近的裝置';
  @override
  String get thisDevice => '此裝置';
  @override
  String get scan => '尋找裝置';
  @override
  String get manualSending => '手動傳送';
  @override
  String get sendMode => '傳送模式';
  @override
  late final Translations$sendTab$sendModes$zh_TW sendModes = Translations$sendTab$sendModes$zh_TW.internal(_root);
  @override
  String get sendModeHelp => '說明';
  @override
  String get help => '請確認兩台裝置連上同一個區域網路。';
  @override
  String get placeItems => '列出要分享的項目。';
}

// Path: settingsTab
class Translations$settingsTab$zh_TW extends Translations$settingsTab$en {
  Translations$settingsTab$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '設定';
  @override
  late final Translations$settingsTab$general$zh_TW general = Translations$settingsTab$general$zh_TW.internal(_root);
  @override
  late final Translations$settingsTab$receive$zh_TW receive = Translations$settingsTab$receive$zh_TW.internal(_root);
  @override
  late final Translations$settingsTab$send$zh_TW send = Translations$settingsTab$send$zh_TW.internal(_root);
  @override
  late final Translations$settingsTab$network$zh_TW network = Translations$settingsTab$network$zh_TW.internal(_root);
  @override
  late final Translations$settingsTab$other$zh_TW other = Translations$settingsTab$other$zh_TW.internal(_root);
  @override
  String get advancedSettings => '進階設定';
}

// Path: troubleshootPage
class Translations$troubleshootPage$zh_TW extends Translations$troubleshootPage$en {
  Translations$troubleshootPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '疑難排解';
  @override
  String get subTitle => '請核對兩台裝置的網路設定。';
  @override
  String get solution => '解決方案：';
  @override
  String get fixButton => '允許連入連線';
  @override
  late final Translations$troubleshootPage$firewall$zh_TW firewall = Translations$troubleshootPage$firewall$zh_TW.internal(_root);
  @override
  late final Translations$troubleshootPage$noDiscovery$zh_TW noDiscovery = Translations$troubleshootPage$noDiscovery$zh_TW.internal(_root);
  @override
  late final Translations$troubleshootPage$noConnection$zh_TW noConnection = Translations$troubleshootPage$noConnection$zh_TW.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$zh_TW extends Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '網路介面';
  @override
  String get info => 'Kaze 預設使用所有可用的網路。選取要排除的網路後，請重新啟動接收服務。';
  @override
  String get preview => '預覽';
  @override
  String get whitelist => '允許清單';
  @override
  String get blacklist => '禁止清單';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$zh_TW extends Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get partial => '部分完成';
  @override
  String get timedOut => '已逾時';
  @override
  String get declined => '已拒絕';
  @override
  String get withdrawn => '已收回';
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
  String get deleteHistory => '刪除歷史記錄';
  @override
  String get empty => '尚無傳輸記錄';
  @override
  String get hint => '傳送和接收的檔案、訊息會顯示在這裡';
  @override
  String get disabledHint => '在設定中開啟「儲存到歷史記錄」，即可保留後續的傳輸記錄。';
  @override
  late final Translations$receiveHistoryPage$entryActions$zh_TW entryActions = Translations$receiveHistoryPage$entryActions$zh_TW.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$zh_TW extends Translations$apkPickerPage$en {
  Translations$apkPickerPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '應用程式 (APK)';
  @override
  String get excludeSystemApps => '排除系統應用程式';
  @override
  String get excludeAppsWithoutLaunchIntent => '排除不可啟動的應用程式';
  @override
  String get filters => '篩選應用程式';
  @override
  String get noResults => '沒有符合條件的應用程式';
  @override
  String get loadFailed => '無法載入應用程式清單';
  @override
  String apps({required Object n}) => '${n} 個應用程式';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$zh_TW extends Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => '同步剪貼簿';
  @override
  String get clipboardSyncHint => '雙方都開啟後，選「貼上」傳送會取代對方的剪貼簿內容。檔案會在 Kaze 保留 24 小時。';
  @override
  String get clipboardNotSaved => '無法儲存設定，剪貼簿同步仍為關閉狀態。';
  @override
  String get clipboardRevokePending => '已暫停同步。請重試儲存，否則重新啟動 Kaze 後會恢復同步。';
  @override
  String get clipboardUnavailable => '需要使用可驗證身分的加密連線。';
  @override
  String get title => '裝置詳情';
  @override
  String get nickname => '備註名稱';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname}（${name}）';
  @override
  String get nicknameHint => '只在本機顯示，留空則使用對方的裝置名稱。';
  @override
  String get favorite => '最愛';
  @override
  String get verify => '核對裝置身分';
  @override
  String get verifyHint => '比對兩台裝置上的圖示或指紋是否一致。';
  @override
  late final Translations$deviceDetailsPage$info$zh_TW info = Translations$deviceDetailsPage$info$zh_TW.internal(_root);
  @override
  late final Translations$deviceDetailsPage$channels$zh_TW channels = Translations$deviceDetailsPage$channels$zh_TW.internal(_root);
  @override
  late final Translations$deviceDetailsPage$logs$zh_TW logs = Translations$deviceDetailsPage$logs$zh_TW.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$zh_TW extends Translations$verifyPage$en {
  Translations$verifyPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '驗證';
  @override
  String get icons => '圖示';
  @override
  String get text => '文字';
  @override
  String get question => '在另一台裝置上顯示的內容相同嗎？';
}

// Path: receivePage
class Translations$receivePage$zh_TW extends Translations$receivePage$en {
  Translations$receivePage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => '無法確認接收。請重新啟動接收服務，再請對方重新傳送。';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '要傳送一個檔案給您',
    other: '要傳送 ${n} 個檔案給您',
  );
  @override
  String get subTitleMessage => '已傳送一則訊息給您：';
  @override
  String get subTitleLink => '已傳送一個連結給您：';
  @override
  String get canceled => '傳送者已取消要求。';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$zh_TW extends Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => '不接收';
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
  String get saveToGalleryOff => '因內容存在資料夾而自動關閉。';
}

// Path: sendPage
class Translations$sendPage$zh_TW extends Translations$sendPage$en {
  Translations$sendPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => '正在計算核對和（${curr} / ${n}）';
  @override
  String get waiting => '等待對方接收';
  @override
  String get rejected => '接收者拒絕了要求。';
  @override
  String get tooManyAttempts => 'PIN 嘗試次數過多';
  @override
  String get busy => '接收者正忙於處理另一個要求。';
}

// Path: progressPage
class Translations$progressPage$zh_TW extends Translations$progressPage$en {
  Translations$progressPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
  String get savedToGallery => '已儲存至相簿';
  @override
  late final Translations$progressPage$total$zh_TW total = Translations$progressPage$total$zh_TW.internal(_root);
  @override
  late final Translations$progressPage$remainingTime$zh_TW remainingTime = Translations$progressPage$remainingTime$zh_TW.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$zh_TW extends Translations$webSharePage$en {
  Translations$webSharePage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '透過連結分享';
  @override
  String get loading => '正在準備下載連結';
  @override
  String get stopping => '正在停止分享';
  @override
  String get error => '無法準備下載連結';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '在瀏覽器開啟此連結',
    other: '在瀏覽器中開啟其中一個連結',
  );
  @override
  String get requests => '要求';
  @override
  String get noRequests => '目前沒有任何要求。';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => '自動接受請求';
  @override
  String get requirePin => '需要 PIN 碼';
  @override
  String pinHint({required Object pin}) => 'PIN 碼是「${pin}」';
  @override
  String get encryptionHint => 'Kaze 使用自簽憑證，瀏覽器可能會要求你確認。';
  @override
  String pendingRequests({required Object n}) => '待處理的要求：${n}';
}

// Path: webReceivePage
class Translations$webReceivePage$zh_TW extends Translations$webReceivePage$en {
  Translations$webReceivePage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '透過連結接收';
}

// Path: aboutPage
class Translations$aboutPage$zh_TW extends Translations$aboutPage$en {
  Translations$aboutPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '關於 Kaze';
  @override
  List<String> get description => [
    '使用 Kaze 在同一區域網路內的裝置之間互傳檔案、資料夾和文字。無需帳號，也無需連上網際網路。',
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
  String get licenses => '開放原始碼授權';
  @override
  String get diagnostics => '診斷';
  @override
  String get project => 'Kaze 專案首頁';
  @override
  String get credits => 'LocalSend 致謝';
}

// Path: donationPage
class Translations$donationPage$zh_TW extends Translations$donationPage$en {
  Translations$donationPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '贊助';
  @override
  String get info => 'LocalSend 是免費、開源且沒有任何廣告的。如果您喜歡此應用程式，可以透過捐贈來支持開發。';
  @override
  String donate({required Object amount}) => '贊助 ${amount}';
  @override
  String get thanks => '非常感謝您！';
  @override
  String get restore => '復原購買';
}

// Path: diagnostics
class Translations$diagnostics$zh_TW extends Translations$diagnostics$en {
  Translations$diagnostics$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
  String get copyLogs => '複製所有記錄';
  @override
  String get clearLogs => '清空記錄';
  @override
  String get clearSettings => '清除設定';
  @override
  String get clearWarning => '將清除偏好設定、我的最愛、歷史記錄和本機身分。清除後請重新啟動 Kaze。';
  @override
  String get resetIdentity => '重設裝置身分';
  @override
  String get resetWarning => 'Kaze 將為這台裝置建立新身分，其他裝置需要重新驗證它。';
  @override
  String get fingerprint => '憑證指紋（SHA-256）';
  @override
  String get certificate => '憑證';
  @override
  String get publicKey => '公開金鑰';
}

// Path: changelogPage
class Translations$changelogPage$zh_TW extends Translations$changelogPage$en {
  Translations$changelogPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => '無法載入變更記錄。';
  @override
  String get translation => '翻譯';
  @override
  String get mobile => '行動版';
  @override
  String get desktop => '桌面版';
  @override
  String get breaking => '不相容的變更';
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
  String get title => '變更記錄';
  @override
  String get preview => 'Kaze 預覽版';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      '在 Windows 檔案總管指定下一批檔案的儲存位置。',
      '透過 Android 分享選單，或在 Kaze 裡選取內容，一次傳送至多台裝置。',
      '當來源和儲存位置都支援時，保留檔案原本的修改時間。',
    ],
    '0.1.0-beta.1': [
      '收藏的裝置離線後仍會顯示。只有已勾選且在線上的裝置會收到檔案。',
      '透過 IP 位址連線時，點選星號即可核對裝置並加入收藏。',
      '在手機或平板上，點選接收裝置名稱旁的箭頭即可切換裝置，已選取的檔案會保留。',
      '如果部分分享的檔案無法開啟，Kaze 會顯示提示，其餘檔案仍可傳送。',
    ],
    '0.1.0-alpha.8': [
      '點一下手機頂端的裝置圖示，就能查看網路資訊，開啟或關閉接收功能。',
      '在兩台裝置上分別開啟對方的詳細資料，啟用「同步剪貼簿」。從「剪貼簿」傳送文字或支援的檔案後，就能在另一台裝置上貼上。只複製不會自動傳送。',
      '在 Windows 上點選接收狀態，即可查看或取消為下一批檔案指定的資料夾。預設儲存位置不會變更。',
      '從歷史記錄開啟一筆傳輸，即使中途取消或只完成一部分，也能查看哪些檔案已送達。',
      '傳輸失敗時，Kaze 會說明原因，並提示下一步可以怎麼做。',
      'Windows、macOS 和 Linux 現已提供獨立的 Kaze 命令列工具，可從終端機傳送檔案、資料夾和文字。',
    ],
    '0.1.0-alpha.7': [
      '平板使用單欄版面時，檔案和相簿選項位於裝置清單上方。新發現的裝置會出現在下方。',
      '使用雙欄版面時，點一下裝置即可選取。點星號管理我的最愛，點資訊圖示查看詳細資料。',
      '雙欄平板尚未選取裝置時，點「傳送」即可選擇一台或多台接收裝置。收起面板會保留草稿。',
      '旋轉平板時，選取的檔案和接收裝置都會保留，即使「我的最愛」還開著。',
    ],
    '0.1.0-alpha.6': [
      '在電腦上按「傳送」可選擇一台或多台裝置。已選取裝置時會直接傳送，下一批會記住上次的選擇。',
      '在電腦上按一下裝置就能選取。按星號或檢視詳細資料不會改變選取狀態。',
      '裝置詳細資料、歷史記錄和設定使用相同的轉場動畫，並遵循系統的減少動態效果設定。',
      '傳輸時可查看每個檔案的進度。關閉結果後，尚未送出的內容會保留。',
      '在歷史記錄中開啟一批傳輸即可檢視檔案。沒有批次資訊的舊記錄會分開列出。',
      'Android 可以將收到的檔案儲存至系統下載資料夾。從相簿分享照片時會盡量保留原修改時間。',
      '透過分享連結可下載選取的檔案，也能將整批檔案打包成 ZIP 下載。',
      '下載適合裝置的 Android 安裝檔，可減少更新時的下載量。',
    ],
    '0.1.0-alpha.5': [
      '電腦和手機上都能看到新的花栗鼠圖示。',
      '淺色和深色模式都能使用栗色主題。在「設定 → 色彩」中選擇 Kaze 即可切換。',
      'Android 的主題圖示、快速設定和傳輸通知也換上了花栗鼠。',
      '在 macOS 上關閉傳輸結果或開始新傳輸時，Dock 圖示會清除上次的狀態。',
    ],
    '0.1.0-alpha.4': [
      '手機橫放時，檔案和附近裝置會並排顯示。捲動檔案清單時也能按下傳送按鈕。',
      '平板旋轉或調整分割畫面大小後，選取的檔案和裝置會保留。較寬的視窗會顯示雙欄。',
      '從 Android 分享多張照片時，可一邊瀏覽，一邊在背景載入縮圖。',
      '收起分享面板時，不再短暫顯示其他裝置或空白首頁。',
      '查看收到的檔案時，長檔名保持在同一行。',
    ],
    '0.1.0-alpha.3': [
      '在傳輸頁面查看進度，點一下裝置就能開啟儲存資料夾。',
      '直接在傳輸頁面查看收到的檔案、訊息和連結。處理完後會回到先前的選擇。',
      '從其他 Android 應用程式分享時，原本的應用程式仍會顯示在 Kaze 面板後方。',
      '可從 Windows 檔案總管的「傳送到」選單找到 Kaze。',
    ],
    '0.1.0-alpha.2': [
      '調整、最大化或還原桌面視窗時，附近裝置和選取的檔案保持並排顯示。',
      '開啟「記住視窗大小和位置」後，Kaze 會以上次一般視窗的大小重新開啟。',
    ],
    '0.1.0-alpha.1': [
      '從電腦傳送檔案，或為下一批接收的檔案指定資料夾。',
      '從手機應用程式分享內容，檢查選取的項目，再選擇一台或多台裝置。',
      '來源和儲存位置都支援時，保留檔案原本的修改時間。',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$zh_TW extends Translations$whatsNewPage$en {
  Translations$whatsNewPage$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} 更新內容';
  @override
  late final Translations$whatsNewPage$changes$zh_TW changes = Translations$whatsNewPage$changes$zh_TW.internal(_root);
}

// Path: dialogs
class Translations$dialogs$zh_TW extends Translations$dialogs$en {
  Translations$dialogs$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$dialogs$addFile$zh_TW addFile = Translations$dialogs$addFile$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$openFile$zh_TW openFile = Translations$dialogs$openFile$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$addressInput$zh_TW addressInput = Translations$dialogs$addressInput$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$cancelSession$zh_TW cancelSession = Translations$dialogs$cancelSession$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$cannotOpenFile$zh_TW cannotOpenFile = Translations$dialogs$cannotOpenFile$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$encryptionDisabledNotice$zh_TW encryptionDisabledNotice =
      Translations$dialogs$encryptionDisabledNotice$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$errorDialog$zh_TW errorDialog = Translations$dialogs$errorDialog$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$favoriteDialog$zh_TW favoriteDialog = Translations$dialogs$favoriteDialog$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$favoriteDeleteDialog$zh_TW favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$favoriteEditDialog$zh_TW favoriteEditDialog = Translations$dialogs$favoriteEditDialog$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$fileInfo$zh_TW fileInfo = Translations$dialogs$fileInfo$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$fileNameInput$zh_TW fileNameInput = Translations$dialogs$fileNameInput$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$historyClearDialog$zh_TW historyClearDialog = Translations$dialogs$historyClearDialog$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$localNetworkUnauthorized$zh_TW localNetworkUnauthorized =
      Translations$dialogs$localNetworkUnauthorized$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$messageInput$zh_TW messageInput = Translations$dialogs$messageInput$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$noFiles$zh_TW noFiles = Translations$dialogs$noFiles$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$noPermission$zh_TW noPermission = Translations$dialogs$noPermission$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$notAvailableOnPlatform$zh_TW notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$zh_TW.internal(
    _root,
  );
  @override
  late final Translations$dialogs$qr$zh_TW qr = Translations$dialogs$qr$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$quickActions$zh_TW quickActions = Translations$dialogs$quickActions$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$quickSaveNotice$zh_TW quickSaveNotice = Translations$dialogs$quickSaveNotice$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$quickSaveFromFavoritesNotice$zh_TW quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$pin$zh_TW pin = Translations$dialogs$pin$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$sendModeHelp$zh_TW sendModeHelp = Translations$dialogs$sendModeHelp$zh_TW.internal(_root);
  @override
  late final Translations$dialogs$zoom$zh_TW zoom = Translations$dialogs$zoom$zh_TW.internal(_root);
}

// Path: sanitization
class Translations$sanitization$zh_TW extends Translations$sanitization$en {
  Translations$sanitization$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get empty => '檔案名稱不能為空';
  @override
  String get invalid => '檔案名稱包含無效字元';
}

// Path: tray
class Translations$tray$zh_TW extends Translations$tray$en {
  Translations$tray$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => '退出 Kaze';
  @override
  String get closeWindows => '離開';
}

// Path: web
class Translations$web$zh_TW extends Translations$web$en {
  Translations$web$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => '輸入 PIN 碼';
  @override
  String get invalidPin => 'PIN 碼無效';
  @override
  String get tooManyAttempts => '嘗試次數過多，請稍後再試';
  @override
  String get rejected => '遭到拒絕';
  @override
  String get files => '檔案';
  @override
  String get fileName => '檔案名稱';
  @override
  String get size => '大小';
}

// Path: assetPicker
class Translations$assetPicker$zh_TW extends Translations$assetPicker$en {
  Translations$assetPicker$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => '確認';
  @override
  String get cancel => '取消';
  @override
  String get edit => '編輯';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => '載入失敗';
  @override
  String get original => '原始檔案';
  @override
  String get preview => '預覽';
  @override
  String get select => '選取';
  @override
  String get emptyList => '空白清單';
  @override
  String get unSupportedAssetType => '不支援的檔案類型。';
  @override
  String get unableToAccessAll => '無法存取此裝置上的所有檔案';
  @override
  String get viewingLimitedAssetsTip => '僅檢視此應用程式可存取的檔案和相簿。';
  @override
  String get changeAccessibleLimitedAssets => '按一下以更新可存取的檔案';
  @override
  String get accessAllTip => '應用程式僅可存取此裝置的部分檔案，前往系統設定並允許應用程式存取此裝置上的所有媒體。';
  @override
  String get goToSystemSettings => '前往系統設定';
  @override
  String get accessLimitedAssets => '以受限制的存取繼續';
  @override
  String get accessiblePathName => '可存取的檔案';
  @override
  String get sTypeAudioLabel => '音樂';
  @override
  String get sTypeImageLabel => '圖片';
  @override
  String get sTypeVideoLabel => '影片';
  @override
  String get sTypeOtherLabel => '其他媒體';
  @override
  String get sActionPlayHint => '播放';
  @override
  String get sActionPreviewHint => '預覽';
  @override
  String get sActionSelectHint => '選取';
  @override
  String get sActionSwitchPathLabel => '變更路徑';
  @override
  String get sActionUseCameraHint => '使用相機';
  @override
  String get sNameDurationLabel => '持續時間';
  @override
  String get sUnitAssetCountLabel => '計數';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$zh_TW extends Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP：';
  @override
  String get port => '通訊埠：';
  @override
  String get alias => '裝置名稱：';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$zh_TW extends Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get off => '每次詢問';
  @override
  String get favorites => '僅限最愛裝置';
  @override
  String get on => '所有裝置';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$zh_TW extends Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
  String get receiverInUse => '傳輸或分享結束後即可變更接收狀態。';
  @override
  String get receiverChanged => '接收狀態已變更，請確認後再試。';
  @override
  String get receiverStopFailed => '無法確認是否已關閉接收。';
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
  String get browseHint => '在系統檔案管理員選取多個檔案';
  @override
  String get folder => '選擇資料夾';
  @override
  String get folderHint => '包含子資料夾中的檔案';
  @override
  String get emptyFolder => '這個資料夾裡沒有可傳送的檔案。';
  @override
  String get receive => '接收檔案？';
}

// Path: sendTab.selection
class Translations$sendTab$selection$zh_TW extends Translations$sendTab$selection$en {
  Translations$sendTab$selection$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
  String get clear => '清除選取';
  @override
  String get title => '選取';
  @override
  String files({required Object files}) => '已選擇 ${files} 個檔案';
  @override
  String size({required Object size}) => '大小：${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$zh_TW extends Translations$sendTab$picker$en {
  Translations$sendTab$picker$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
class Translations$sendTab$sendModes$zh_TW extends Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get single => '單一接收者';
  @override
  String get multiple => '多重接收者';
  @override
  String get link => '透過連結分享';
}

// Path: settingsTab.general
class Translations$settingsTab$general$zh_TW extends Translations$settingsTab$general$en {
  Translations$settingsTab$general$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '一般';
  @override
  String get brightness => '主題';
  @override
  late final Translations$settingsTab$general$brightnessOptions$zh_TW brightnessOptions =
      Translations$settingsTab$general$brightnessOptions$zh_TW.internal(_root);
  @override
  String get color => '色彩';
  @override
  late final Translations$settingsTab$general$colorOptions$zh_TW colorOptions = Translations$settingsTab$general$colorOptions$zh_TW.internal(_root);
  @override
  String get language => '語言';
  @override
  late final Translations$settingsTab$general$languageOptions$zh_TW languageOptions = Translations$settingsTab$general$languageOptions$zh_TW.internal(
    _root,
  );
  @override
  String get saveWindowPlacement => '退出時儲存視窗位置';
  @override
  String get saveWindowPlacementWindows => '記住視窗大小和位置';
  @override
  String get alwaysOnTop => '視窗置頂';
  @override
  String get alwaysOnTopUnavailable => 'Wayland 不支援';
  @override
  String get minimizeToTray => '關閉時最小化至系統匣';
  @override
  String get launchAtStartup => '登入後自動啟動';
  @override
  String get launchMinimized => '自動啟動至系統匣';
  @override
  String get showInContextMenu => '在檔案總管右鍵選單顯示 Kaze';
  @override
  String get contextMenuHint => '在檔案或資料夾上按右鍵，選擇「傳送到 → Kaze」。在資料夾空白處按右鍵可指定接收位置。';
  @override
  String get softwareRendering => '軟體渲染';
  @override
  String get softwareRenderingDescription => '若視窗持續空白、顯示異常或啟動時關閉，請啟用此項。重新啟動後生效。';
  @override
  String get animations => '動畫';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$zh_TW extends Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
  String get autoFinish => '自動完成傳送任務';
  @override
  String get destination => '儲存目錄';
  @override
  String get downloads => '下載資料夾';
  @override
  String get saveToGallery => '儲存媒體至相簿';
  @override
  String get saveToHistory => '儲存至歷史記錄';
  @override
  String get verifyChecksums => '接收檔案時驗證校驗碼';
}

// Path: settingsTab.send
class Translations$settingsTab$send$zh_TW extends Translations$settingsTab$send$en {
  Translations$settingsTab$send$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '傳送';
  @override
  String get shareViaLinkAutoAccept => '透過連結分享：自動同意接收要求';
  @override
  String get createChecksums => '傳送檔案時建立校驗碼';
}

// Path: settingsTab.network
class Translations$settingsTab$network$zh_TW extends Translations$settingsTab$network$en {
  Translations$settingsTab$network$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '網路';
  @override
  String get needRestart => '重新啟動接收服務後生效';
  @override
  String get server => '接收服務';
  @override
  String get alias => '裝置名稱';
  @override
  String get deviceType => '裝置類型';
  @override
  late final Translations$settingsTab$network$deviceTypes$zh_TW deviceTypes = Translations$settingsTab$network$deviceTypes$zh_TW.internal(_root);
  @override
  String get deviceModel => '裝置型號';
  @override
  String get port => '通訊埠';
  @override
  String get network => '網路';
  @override
  late final Translations$settingsTab$network$networkOptions$zh_TW networkOptions = Translations$settingsTab$network$networkOptions$zh_TW.internal(
    _root,
  );
  @override
  String get discoveryTimeout => '搜尋逾時（毫秒）';
  @override
  String get invalidTimeout => '請輸入大於 0 的整數，單位為毫秒。';
  @override
  String get useSystemName => '使用系統名稱';
  @override
  String get generateRandomAlias => '產生裝置名稱';
  @override
  String portWarning({required Object defaultPort}) => '您使用了自訂通訊埠，因此其他裝置可能無法偵測到您。（預設值：${defaultPort}）';
  @override
  String get encryption => '加密';
  @override
  String get multicastGroup => '多點傳送位址';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) => '您使用了自訂多點傳送位址，因此其他裝置可能無法偵測到您。（預設值：${defaultMulticast}）';
}

// Path: settingsTab.other
class Translations$settingsTab$other$zh_TW extends Translations$settingsTab$other$en {
  Translations$settingsTab$other$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '其他';
  @override
  String get support => '支持 LocalSend';
  @override
  String get donate => '贊助';
  @override
  String get privacyPolicy => '隱私權政策';
  @override
  String get termsOfUse => '使用條款';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$zh_TW extends Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get failed => '無法完成操作。請檢查系統權限或手動查看防火牆設定。';
  @override
  String confirm({required Object port}) => '這些規則會允許通訊埠 ${port} 的 TCP 和 UDP 連入連線，也會影響其他網路。Windows 會要求系統管理員權限。';
  @override
  String get preview => '查看防火牆指令';
  @override
  String get symptom => '可以傳送，無法接收';
  @override
  String solution({required Object port}) => '請檢查防火牆是否允許 Kaze 透過通訊埠 ${port} 接收 TCP 和 UDP 連線。';
  @override
  String get openFirewall => '開啟防火牆設定';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$zh_TW extends Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '找不到對方裝置';
  @override
  String get solution => '確認兩台裝置位於同一個區域網路，並核對通訊埠、多點傳送位址和加密設定。也可以回到裝置清單，透過 IP 位址連線。';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$zh_TW extends Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '雙方都無法連線';
  @override
  String get solution => '確認兩台裝置都已開啟接收。部分訪客網路會隔離裝置，請改用允許裝置互相連線的網路。';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$zh_TW extends Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get open => '開啟檔案';
  @override
  String get showInFolder => '在資料夾中顯示';
  @override
  String get info => '資訊';
  @override
  String get deleteFromHistory => '從歷史記錄刪除';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$zh_TW extends Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get name => '名稱';
  @override
  String get version => '版本';
  @override
  String protocol({required Object version}) => '協定 v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$zh_TW extends Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '連線詳情';
  @override
  String get copy => '複製位址和通訊埠';
  @override
  String get encrypted => '加密連線';
  @override
  String get unencrypted => '連線未加密';
  @override
  String get mixed => '部分位址未加密';
  @override
  String get unavailable => '目前沒有區域網路位址';
  @override
  String get you => '您';
  @override
  String get outgoing => '本機發起';
  @override
  String get incoming => '對方發起';
  @override
  String get unreachable => '暫時無法連線至此裝置';
  @override
  String get works => '正常';
  @override
  String get notTested => '未測試';
  @override
  String get failed => '失敗';
  @override
  String get notSeen => '未偵測到';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$zh_TW extends Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '連線記錄';
  @override
  String get empty => '尚無連線記錄。';
  @override
  String get refresh => '重新整理記錄';
  @override
  String get copy => '複製連線記錄';
  @override
  String outbound({required Object protocol, required Object host}) => '已透過 ${protocol}（${host}）連線';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => '無法透過 ${protocol}（${host}）連線：${error}';
  @override
  String inbound({required Object protocol, required Object host}) => '對方已透過 ${protocol}（${host}）連線至本機';
  @override
  String multicastInbound({required Object host}) => '已收到多點傳送公告（${host}）';
}

// Path: progressPage.total
class Translations$progressPage$total$zh_TW extends Translations$progressPage$total$en {
  Translations$progressPage$total$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$progressPage$total$title$zh_TW title = Translations$progressPage$total$title$zh_TW.internal(_root);
  @override
  String count({required Object curr, required Object n}) => '檔案：${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => '大小：${curr} / ${n}';
  @override
  String speed({required Object speed}) => '速度：${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$zh_TW extends Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    m,
    other: '${m}分鐘',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    h,
    other: '${h}小時',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class Translations$whatsNewPage$changes$zh_TW extends Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$whatsNewPage$changes$v1_18_0$zh_TW v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$zh_TW.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$zh_TW extends Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '新增檔案';
  @override
  String get content => '您想要新增什麼檔案？';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$zh_TW extends Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '開啟檔案';
  @override
  String get content => '您想開啟接收到的檔案嗎？';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$zh_TW extends Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '連線至裝置';
  @override
  String get hashtag => '雜湊標記';
  @override
  String get ip => 'IP 位址';
  @override
  String get recentlyUsed => '最近使用： ';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$zh_TW extends Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '停止傳輸？';
  @override
  String get content => '尚未傳完的檔案需要重新傳送。';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$zh_TW extends Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '無法開啟檔案';
  @override
  String content({required Object file}) => '請檢查「${file}」是否已移動、重新命名或刪除。';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$zh_TW extends Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '加密已停用';
  @override
  String get content => '關閉後，傳輸將使用未加密的 HTTP 連線。';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$zh_TW extends Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$zh_TW extends Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '最愛';
  @override
  String get noFavorites => '還沒有最愛的裝置。';
  @override
  String get addFavorite => '新增';
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$zh_TW extends Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '從最愛移除';
  @override
  String content({required Object name}) => '要將「${name}」從最愛移除嗎？';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$zh_TW extends Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => '這台裝置已加入我的最愛。儲存後會更新原有的裝置資訊。';
  @override
  String get titleAdd => '新增至最愛';
  @override
  String get titleEdit => '編輯最愛';
  @override
  String get name => '裝置名稱';
  @override
  String get auto => '(自動)';
  @override
  String get ip => 'IP 位址';
  @override
  String get port => '連接埠';
  @override
  String get invalidPort => '請輸入 1 到 65535 之間的整數。';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$zh_TW extends Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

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
class Translations$dialogs$fileNameInput$zh_TW extends Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '修改檔名';
  @override
  String original({required Object original}) => '原始檔案名稱：${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$zh_TW extends Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '清除歷史記錄';
  @override
  String get content => '您真的要刪除整個歷史記錄嗎?';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$zh_TW extends Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => '無法開啟設定，請手動檢查 Kaze 的權限。';
  @override
  String get title => '允許存取區域網路';
  @override
  String get description => 'Kaze 需要存取區域網路才能找到附近裝置、收發檔案。請在系統設定中允許存取。';
  @override
  String get gotoSettings => '開啟設定';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$zh_TW extends Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '輸入訊息';
  @override
  String get multiline => '多行';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$zh_TW extends Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '未選取檔案';
  @override
  String get content => '請至少選取一個檔案。';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$zh_TW extends Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '沒有權限';
  @override
  String get content => '存取受限，請在系統設定中檢查 Kaze 的權限。';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$zh_TW extends Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '無法使用';
  @override
  String get content => '此功能僅適用於：';
}

// Path: dialogs.qr
class Translations$dialogs$qr$zh_TW extends Translations$dialogs$qr$en {
  Translations$dialogs$qr$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR 圖碼';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$zh_TW extends Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '批次重新命名';
  @override
  String get counter => '依序編號';
  @override
  String get prefix => '檔名前綴';
  @override
  String get padZero => '序號前補零';
  @override
  String get sortBeforeCount => '先依檔名排序';
  @override
  String get random => '隨機';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$zh_TW extends Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => '同一網路中的任何人都能直接傳送檔案給你，無須確認。';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$zh_TW extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    '自動接受來自您最愛清單中裝置傳送的檔案。',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$zh_TW extends Translations$dialogs$pin$en {
  Translations$dialogs$pin$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => '開啟下載連結時需要輸入這個 PIN。';
  @override
  String get receiveHint => '其他裝置傳送檔案到本機時，必須輸入這個 PIN。';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN 不正確，請重新輸入';
  @override
  String get setTitle => '設定 PIN';
  @override
  String get title => _root.web.enterPin;
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$zh_TW extends Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '傳送模式';
  @override
  String get single => '傳送至一台裝置，完成後清除選取項目。';
  @override
  String get multiple => '保留已選內容，方便繼續傳送至其他裝置。';
  @override
  String get link => '分享連結後，同一區域網路中的使用者可以透過瀏覽器下載所選檔案。';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$zh_TW extends Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get title => '放大連結';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$zh_TW extends Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get system => '系統';
  @override
  String get dark => '深色';
  @override
  String get light => '淺色';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$zh_TW extends Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get system => '系統';
  @override
  String get oled => 'OLED';
  @override
  String get custom => '自訂';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$zh_TW extends Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get system => '系統';
  @override
  String get search => '搜尋語言';
  @override
  String get noResults => '找不到符合的語言';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$zh_TW extends Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => '行動裝置';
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
class Translations$settingsTab$network$networkOptions$zh_TW extends Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String get all => '全部';
  @override
  String get filtered => '已篩選';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$zh_TW extends Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => '整體進度 (${time})';
  @override
  String get finishedError => '已完成，但發生錯誤';
  @override
  String get canceledSender => '傳送者已取消';
  @override
  String get canceledReceiver => '接收者已取消';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$zh_TW extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$zh_TW.internal(TranslationsZhTw root) : this._root = root, super.internal(root);

  final TranslationsZhTw _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    '加密不再會拖慢傳輸速度。如果您之前將此裝置上的加密關閉，現在已重新啟用。',
    '來自「最愛」的請求現在會自動接受。此功能預設為開啟，並可在設定中停用。',
    '在 Android 上，當應用程式在背景執行或螢幕關閉時，傳輸仍會繼續。在 iOS 上，應用程式必須保持在前景。',
  ];
}
