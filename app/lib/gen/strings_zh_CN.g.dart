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
class TranslationsZhCn extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsZhCn({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.zhCn,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <zh-CN>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsZhCn _root = this; // ignore: unused_field

  @override
  TranslationsZhCn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhCn(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final Translations$safety$zh_CN safety = Translations$safety$zh_CN.internal(_root);
  @override
  late final Translations$failures$zh_CN failures = Translations$failures$zh_CN.internal(_root);
  @override
  late final Translations$general$zh_CN general = Translations$general$zh_CN.internal(_root);
  @override
  late final Translations$receiveTab$zh_CN receiveTab = Translations$receiveTab$zh_CN.internal(_root);
  @override
  late final Translations$favoriteDevices$zh_CN favoriteDevices = Translations$favoriteDevices$zh_CN.internal(_root);
  @override
  late final Translations$sendTab$zh_CN sendTab = Translations$sendTab$zh_CN.internal(_root);
  @override
  late final Translations$settingsTab$zh_CN settingsTab = Translations$settingsTab$zh_CN.internal(_root);
  @override
  late final Translations$troubleshootPage$zh_CN troubleshootPage = Translations$troubleshootPage$zh_CN.internal(_root);
  @override
  late final Translations$networkInterfacesPage$zh_CN networkInterfacesPage = Translations$networkInterfacesPage$zh_CN.internal(_root);
  @override
  late final Translations$receiveHistoryPage$zh_CN receiveHistoryPage = Translations$receiveHistoryPage$zh_CN.internal(_root);
  @override
  late final Translations$apkPickerPage$zh_CN apkPickerPage = Translations$apkPickerPage$zh_CN.internal(_root);
  @override
  late final Translations$deviceDetailsPage$zh_CN deviceDetailsPage = Translations$deviceDetailsPage$zh_CN.internal(_root);
  @override
  late final Translations$verifyPage$zh_CN verifyPage = Translations$verifyPage$zh_CN.internal(_root);
  @override
  late final Translations$receivePage$zh_CN receivePage = Translations$receivePage$zh_CN.internal(_root);
  @override
  late final Translations$receiveOptionsPage$zh_CN receiveOptionsPage = Translations$receiveOptionsPage$zh_CN.internal(_root);
  @override
  late final Translations$sendPage$zh_CN sendPage = Translations$sendPage$zh_CN.internal(_root);
  @override
  late final Translations$progressPage$zh_CN progressPage = Translations$progressPage$zh_CN.internal(_root);
  @override
  late final Translations$webSharePage$zh_CN webSharePage = Translations$webSharePage$zh_CN.internal(_root);
  @override
  late final Translations$webReceivePage$zh_CN webReceivePage = Translations$webReceivePage$zh_CN.internal(_root);
  @override
  late final Translations$aboutPage$zh_CN aboutPage = Translations$aboutPage$zh_CN.internal(_root);
  @override
  late final Translations$donationPage$zh_CN donationPage = Translations$donationPage$zh_CN.internal(_root);
  @override
  late final Translations$diagnostics$zh_CN diagnostics = Translations$diagnostics$zh_CN.internal(_root);
  @override
  late final Translations$changelogPage$zh_CN changelogPage = Translations$changelogPage$zh_CN.internal(_root);
  @override
  late final Translations$whatsNewPage$zh_CN whatsNewPage = Translations$whatsNewPage$zh_CN.internal(_root);
  @override
  late final Translations$aliasGenerator$zh_CN aliasGenerator = Translations$aliasGenerator$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$zh_CN dialogs = Translations$dialogs$zh_CN.internal(_root);
  @override
  late final Translations$sanitization$zh_CN sanitization = Translations$sanitization$zh_CN.internal(_root);
  @override
  late final Translations$tray$zh_CN tray = Translations$tray$zh_CN.internal(_root);
  @override
  late final Translations$web$zh_CN web = Translations$web$zh_CN.internal(_root);
  @override
  late final Translations$assetPicker$zh_CN assetPicker = Translations$assetPicker$zh_CN.internal(_root);
}

// Path: safety
class Translations$safety$zh_CN extends Translations$safety$en {
  Translations$safety$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => '身份未验证';
  @override
  String get review => '请确认来源后再接收';
  @override
  String get manual => '请从文件管理器打开';
  @override
  String get manualHint => '文件已保存。打开前，请核对文件名和来源。';
}

// Path: failures
class Translations$failures$zh_CN extends Translations$failures$en {
  Translations$failures$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => '未能更新历史记录，请重试。';
  @override
  String get deviceName => '无法获取系统名称，请输入或随机生成设备名称。';
  @override
  String get setting => '未能保存这项设置，请重试。';
  @override
  String get pinLimit => '请让对方核对 PIN 并重启接收服务，然后重新发送。';
  @override
  String get clipboardRead => '无法读取剪贴板，请重新复制后再试。';
  @override
  String get clipboardWrite => '未能更新剪贴板';
  @override
  String get clipboardWriteHint => '内容已收到，可在 Kaze 中手动复制。';
  @override
  String get clipboardRevoked => '已关闭与这台设备的剪贴板同步。请重新选择内容并发送。';
  @override
  String get clipboardMissing => '复制的文件已失效，请重新复制。';
  @override
  String get unreachable => '无法连接到接收设备';
  @override
  String get unreachableHint => '请确认两台设备在同一网络，并在接收设备上打开 Kaze、开启接收。';
  @override
  String get address => '无法连接到这台设备';
  @override
  String get addressHint => '请检查地址和端口，并确认对方已开启接收。';
  @override
  String get localAddress => '这个地址指向本机';
  @override
  String get localAddressHint => '请输入另一台设备的地址。';
  @override
  String get identity => '无法确认设备身份';
  @override
  String get identityHint => '请和对方核对设备信息，再重新选择设备。';
  @override
  String get timeout => '连接超时';
  @override
  String get timeoutHint => '请检查两台设备的网络连接后重试。';
  @override
  String get interrupted => '传输中断';
  @override
  String get interruptedHint => '请先核对已收到的文件，重新连接后由发送方补发缺少的文件。';
  @override
  String get busy => '上一次传输还未结束';
  @override
  String get busyHint => '请稍后再试。';
  @override
  String get expired => '接收请求已过期';
  @override
  String get expiredHint => '请让对方重新发送。';
  @override
  String get checksum => '文件校验未通过';
  @override
  String get checksumHint => '收到的内容与原文件不一致，请重新传输。';
  @override
  String get storage => '存储空间不足';
  @override
  String get storageHint => '请清理存储空间或更换保存目录，再让对方补发缺少的文件。';
  @override
  String get save => '无法保存文件';
  @override
  String get saveHint => '请检查保存目录和写入权限，再让对方重新发送。';
  @override
  String get unreadable => '无法读取文件';
  @override
  String get unreadableHint => '请确认文件仍在原位置，并重新选择。';
  @override
  String get send => '发送未完成';
  @override
  String get sendHint => '请检查待发送的内容和接收设备后重试。';
  @override
  String get receive => '接收未完成';
  @override
  String get receiveHint => '请检查保存目录和网络连接，再让对方重新发送。';
  @override
  String get notSent => '未发送';
  @override
  String get notReceived => '未接收';
  @override
  String get unconfirmed => '无法确认接收结果';
  @override
  String get unconfirmedHint => '请先查看接收设备上的文件，再决定是否重发。';
  @override
  String get startup => '无法启动 Kaze';
  @override
  String get startupHint => '请关闭 Kaze 后重新打开。';
  @override
  String get receiver => '无法启动接收服务。请检查网络和端口设置后重试。';
  @override
  String get folder => '无法打开文件夹。请确认文件夹仍在原位置。';
  @override
  String get gallery => '无法打开相册。请在系统相册中查看已保存的内容。';
  @override
  String get destination => '无法使用这个保存目录，请重新选择文件夹。';
  @override
  String get copy => '未能复制，请重试。';
  @override
  String get openLink => '无法打开链接，请检查网址或复制到浏览器中打开。';
  @override
  String get logs => '无法加载连接记录';
  @override
  String get refreshLogs => '刷新失败，仍显示上次的记录。';
  @override
  String get shareLink => '请检查网络连接，确认接收服务可用后重试。';
  @override
  String get share => '无法发送分享的内容，请重新选择文件或设备。';
  @override
  String get favorite => '未能更新收藏，请重试。';
  @override
  String get nickname => '未能保存备注名，请重试。';
  @override
  String get summary => '传输未完成';
}

// Path: general
class Translations$general$zh_CN extends Translations$general$en {
  Translations$general$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get accept => '接受';
  @override
  String get accepted => '已接受';
  @override
  String get add => '添加';
  @override
  String get advanced => '高级';
  @override
  String get cancel => '取消';
  @override
  String get close => '关闭';
  @override
  String get confirm => '确认';
  @override
  String get continueStr => '继续';
  @override
  String get copy => '复制';
  @override
  String get copiedToClipboard => '已复制到剪贴板';
  @override
  String get decline => '拒绝';
  @override
  String get done => '完成';
  @override
  String get delete => '删除';
  @override
  String get edit => '编辑';
  @override
  String get error => '错误';
  @override
  String get example => '示例';
  @override
  String get files => '文件';
  @override
  String get finished => '已完成';
  @override
  String get hide => '隐藏';
  @override
  String get off => '关';
  @override
  String get offline => '离线';
  @override
  String get on => '开';
  @override
  String get online => '在线';
  @override
  String get open => '打开';
  @override
  String get queue => '队列';
  @override
  String get quickSave => '自动保存';
  @override
  String get quickSaveFromFavorites => '自动保存来自收藏设备的文件';
  @override
  String get renamed => '重命名成功';
  @override
  String get reset => '重置';
  @override
  String get restart => '重启';
  @override
  String get settings => '设置';
  @override
  String get skipped => '已跳过';
  @override
  String get start => '开始';
  @override
  String get stop => '停止';
  @override
  String get save => '保存';
  @override
  String get unchanged => '未更改';
  @override
  String get unknown => '未知';
  @override
  String get noItemInClipboard => '剪贴板为空';
}

// Path: receiveTab
class Translations$receiveTab$zh_CN extends Translations$receiveTab$en {
  Translations$receiveTab$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '接收';
  @override
  late final Translations$receiveTab$infoBox$zh_CN infoBox = Translations$receiveTab$infoBox$zh_CN.internal(_root);
  @override
  late final Translations$receiveTab$quickSave$zh_CN quickSave = Translations$receiveTab$quickSave$zh_CN.internal(_root);
  @override
  String get link => '通过链接接收';
}

// Path: favoriteDevices
class Translations$favoriteDevices$zh_CN extends Translations$favoriteDevices$en {
  Translations$favoriteDevices$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get section => '收藏设备';
  @override
  String get other => '其他设备';
  @override
  String get missing => '未发现';
  @override
  String offlineGroup({required Object n}) => '未发现的收藏设备（${n}）';
  @override
  String reconnectFailed({required Object n}) => '未能连接到 ${n} 台设备';
  @override
  String get reconnect => '重新连接';
  @override
  String get refresh => '刷新未发现的收藏设备';
  @override
  String get remembered => '已记住选择，重新连接后恢复';
  @override
  String get connect => '连接';
  @override
  String get save => '同时收藏';
  @override
  String get update => '更新地址并选择';
  @override
  String get removeFavorite => '取消收藏';
  @override
  String get ipRequired => '请输入 IP 地址。';
  @override
  String get sticky => '重连时会核对设备身份。更改地址不会替换收藏的设备。';
  @override
  String get fullAddress => '输入完整 IP 地址';
  @override
  String get shortAddress => '只输入 IP 末段';
  @override
  String get editAddress => '修改地址';
  @override
  String get saveAndSelect => '收藏并选择';
  @override
  String get check => '核对设备';
  @override
  String get checkHint => '请核对名称和地址，再收藏这台设备。';
  @override
  String get updateHint => '这台设备已收藏。更新连接地址会保留原来的备注名。';
}

// Path: sendTab
class Translations$sendTab$zh_CN extends Translations$sendTab$en {
  Translations$sendTab$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => '空间不足，无法添加所选内容。请清理本机存储空间后重试。';
  @override
  String get readFailed => '无法读取所选内容，请确认内容仍可用后重新选择。';
  @override
  String get mediaFailed => '无法打开相册，请重试或从文件中选择。';
  @override
  late final Translations$sendTab$mobile$zh_CN mobile = Translations$sendTab$mobile$zh_CN.internal(_root);
  @override
  String get ready => '可接收文件';
  @override
  String get startingReceiver => '正在准备接收';
  @override
  String get replaceContent => '替换内容';
  @override
  String get dropToReplace => '松开将替换待发送的内容';
  @override
  String get noDevices => '暂未发现附近设备';
  @override
  String get chooseDevice => '选择接收设备';
  @override
  String get connectByIp => '通过 IP 地址连接';
  @override
  String get preparingShare => '正在准备分享内容';
  @override
  String get connecting => '正在连接设备';
  @override
  String get scanning => '正在查找附近的设备';
  @override
  String get discoveryHint => '请在同一局域网的其他设备上打开 Kaze。';
  @override
  String sendTo({required Object device}) => '发送到 ${device}';
  @override
  String get ipSuffix => 'IP 末段';
  @override
  String get dropHere => '拖入文件或文件夹';
  @override
  String get selectFiles => '选择文件';
  @override
  String get receiveHere => '在此接收下一批文件';
  @override
  String get currentBatch => '本次接收';
  @override
  String get nextBatch => '下一批文件将保存到';
  @override
  String get restoreFolder => '恢复默认目录';
  @override
  String get invalidFolder => '请选择一个现有文件夹来接收下一批文件。';
  @override
  String get shareFailed => '有些分享的文件打不开，请在 Kaze 中重新选择。';
  @override
  String get pickerFailed => '无法打开系统选择器，请从文件管理器分享给 Kaze。';
  @override
  String get unreadableSelection => '部分所选文件无法读取，请重新选择。';
  @override
  String get cameraFailed => '拍照失败，请重试或从相册选择。';
  @override
  String get transfers => '传输任务';
  @override
  String get chooseContent => '选择要发送的内容';
  @override
  String get transfer => '传输';
  @override
  String get attribution => 'Kaze 基于 LocalSend 开发，由 Cedarflake 独立维护。';
  @override
  String get title => '发送';
  @override
  late final Translations$sendTab$selection$zh_CN selection = Translations$sendTab$selection$zh_CN.internal(_root);
  @override
  late final Translations$sendTab$picker$zh_CN picker = Translations$sendTab$picker$zh_CN.internal(_root);
  @override
  String get shareIntentInfo => '你也可以通过移动设备中的“分享”功能更简单地发送文件。';
  @override
  String get nearbyDevices => '附近的设备';
  @override
  String get thisDevice => '这台设备';
  @override
  String get scan => '扫描设备';
  @override
  String get manualSending => '手动发送';
  @override
  String get sendMode => '发送模式';
  @override
  late final Translations$sendTab$sendModes$zh_CN sendModes = Translations$sendTab$sendModes$zh_CN.internal(_root);
  @override
  String get sendModeHelp => '提示';
  @override
  String get help => '请确认两台设备连接了同一个局域网。';
  @override
  String get placeItems => '松开即可添加到待发送列表';
}

// Path: settingsTab
class Translations$settingsTab$zh_CN extends Translations$settingsTab$en {
  Translations$settingsTab$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '设置';
  @override
  late final Translations$settingsTab$general$zh_CN general = Translations$settingsTab$general$zh_CN.internal(_root);
  @override
  late final Translations$settingsTab$receive$zh_CN receive = Translations$settingsTab$receive$zh_CN.internal(_root);
  @override
  late final Translations$settingsTab$send$zh_CN send = Translations$settingsTab$send$zh_CN.internal(_root);
  @override
  late final Translations$settingsTab$network$zh_CN network = Translations$settingsTab$network$zh_CN.internal(_root);
  @override
  late final Translations$settingsTab$other$zh_CN other = Translations$settingsTab$other$zh_CN.internal(_root);
  @override
  String get advancedSettings => '高级设置';
}

// Path: troubleshootPage
class Translations$troubleshootPage$zh_CN extends Translations$troubleshootPage$en {
  Translations$troubleshootPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '故障排除';
  @override
  String get subTitle => '请核对两台设备上的网络设置。';
  @override
  String get solution => '解决方案：';
  @override
  String get fixButton => '允许传入连接';
  @override
  late final Translations$troubleshootPage$firewall$zh_CN firewall = Translations$troubleshootPage$firewall$zh_CN.internal(_root);
  @override
  late final Translations$troubleshootPage$noDiscovery$zh_CN noDiscovery = Translations$troubleshootPage$noDiscovery$zh_CN.internal(_root);
  @override
  late final Translations$troubleshootPage$noConnection$zh_CN noConnection = Translations$troubleshootPage$noConnection$zh_CN.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$zh_CN extends Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '网络接口';
  @override
  String get info => 'Kaze 默认使用所有可用网络。选择要排除的网络后，重启接收服务即可生效。';
  @override
  String get preview => '预览';
  @override
  String get whitelist => '白名单';
  @override
  String get blacklist => '黑名单';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$zh_CN extends Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get partial => '部分完成';
  @override
  String get timedOut => '已超时';
  @override
  String get declined => '已拒绝';
  @override
  String get withdrawn => '已撤回';
  @override
  String get canceled => '已取消';
  @override
  String get failed => '失败';
  @override
  String get clipboardFile => '剪贴板文件';
  @override
  String get clipboardExpired => '剪贴板文件已过期';
  @override
  String get earlier => '旧版记录';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '1 项',
    other: '${n} 项',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '1 次',
    other: '${n} 次',
  );
  @override
  String get title => '历史';
  @override
  String get openFolder => '打开目录';
  @override
  String get deleteHistory => '删除历史记录';
  @override
  String get empty => '还没有传输记录';
  @override
  String get hint => '发送和接收的文件、消息将显示在这里';
  @override
  String get disabledHint => '在设置中开启“保存到历史记录”，即可保留后续的传输记录。';
  @override
  late final Translations$receiveHistoryPage$entryActions$zh_CN entryActions = Translations$receiveHistoryPage$entryActions$zh_CN.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$zh_CN extends Translations$apkPickerPage$en {
  Translations$apkPickerPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '应用（APK）';
  @override
  String get excludeSystemApps => '排除系统应用';
  @override
  String get excludeAppsWithoutLaunchIntent => '排除无法启动的应用';
  @override
  String get filters => '筛选应用';
  @override
  String get noResults => '没有符合条件的应用';
  @override
  String get loadFailed => '无法加载应用列表';
  @override
  String apps({required Object n}) => '${n} 个应用';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$zh_CN extends Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => '同步剪贴板';
  @override
  String get clipboardSyncHint => '双方都开启后，选「剪贴板」发送会替换对方的剪贴板。文件在 Kaze 中保留 24 小时。';
  @override
  String get clipboardNotSaved => '未能保存设置，剪贴板同步仍为关闭状态。';
  @override
  String get clipboardRevokePending => '已暂停同步。请重试保存，否则重启 Kaze 后会恢复同步。';
  @override
  String get clipboardUnavailable => '需要使用可验证身份的加密连接。';
  @override
  String get title => '设备详情';
  @override
  String get nickname => '备注名';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname}（${name}）';
  @override
  String get nicknameHint => '仅在本机显示，留空使用对方的设备名称。';
  @override
  String get favorite => '收藏';
  @override
  String get verify => '核对设备身份';
  @override
  String get verifyHint => '对照两台设备上的图标或指纹是否一致。';
  @override
  late final Translations$deviceDetailsPage$info$zh_CN info = Translations$deviceDetailsPage$info$zh_CN.internal(_root);
  @override
  late final Translations$deviceDetailsPage$channels$zh_CN channels = Translations$deviceDetailsPage$channels$zh_CN.internal(_root);
  @override
  late final Translations$deviceDetailsPage$logs$zh_CN logs = Translations$deviceDetailsPage$logs$zh_CN.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$zh_CN extends Translations$verifyPage$en {
  Translations$verifyPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '验证';
  @override
  String get icons => '图标';
  @override
  String get text => '文本';
  @override
  String get question => '在另一台设备上显示的内容相同吗？';
}

// Path: receivePage
class Translations$receivePage$zh_CN extends Translations$receivePage$en {
  Translations$receivePage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => '无法确认接收。请重启接收服务后让对方重发。';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '想要发送给你一个文件',
    other: '想要发送给你 ${n} 个文件',
  );
  @override
  String get subTitleMessage => '发送给你了一条消息：';
  @override
  String get subTitleLink => '发送给你了一个链接：';
  @override
  String get canceled => '发送者取消了请求。';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$zh_CN extends Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => '不接收';
  @override
  String selected({required Object selected, required Object total}) => '已选 ${selected} / ${total}';
  @override
  String get title => '接收选项';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => '应用文件夹';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => '由于分享内容中存在文件夹，已自动关闭。';
}

// Path: sendPage
class Translations$sendPage$zh_CN extends Translations$sendPage$en {
  Translations$sendPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => '正在计算校验和（${curr} / ${n}）';
  @override
  String get waiting => '等待对方接收';
  @override
  String get rejected => '对方拒绝了请求。';
  @override
  String get tooManyAttempts => 'PIN 尝试次数过多';
  @override
  String get busy => '对方正在处理另一个请求。';
}

// Path: progressPage
class Translations$progressPage$zh_CN extends Translations$progressPage$en {
  Translations$progressPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get received => '已接收';
  @override
  String get sent => '已发送';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    other: '${n} 个文件',
  );
  @override
  String get retry => '重试';
  @override
  String get titleSending => '正在发送文件';
  @override
  String get titleReceiving => '正在接收文件';
  @override
  String get savedToGallery => '已保存到相册';
  @override
  late final Translations$progressPage$total$zh_CN total = Translations$progressPage$total$zh_CN.internal(_root);
  @override
  late final Translations$progressPage$remainingTime$zh_CN remainingTime = Translations$progressPage$remainingTime$zh_CN.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$zh_CN extends Translations$webSharePage$en {
  Translations$webSharePage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '通过链接分享';
  @override
  String get loading => '正在准备下载链接';
  @override
  String get stopping => '正在停止分享';
  @override
  String get error => '无法准备下载链接';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    n,
    one: '在浏览器中打开链接',
    other: '在浏览器中打开其中一个链接',
  );
  @override
  String get requests => '请求';
  @override
  String get noRequests => '尚无请求。';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => '自动接受请求';
  @override
  String get requirePin => '需要 PIN 码';
  @override
  String pinHint({required Object pin}) => 'PIN 为 “${pin}”';
  @override
  String get encryptionHint => 'Kaze 使用自签名证书，浏览器可能会要求你确认。';
  @override
  String pendingRequests({required Object n}) => '待处理请求：${n}';
}

// Path: webReceivePage
class Translations$webReceivePage$zh_CN extends Translations$webReceivePage$en {
  Translations$webReceivePage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '通过链接接收';
}

// Path: aboutPage
class Translations$aboutPage$zh_CN extends Translations$aboutPage$en {
  Translations$aboutPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '关于 Kaze';
  @override
  List<String> get description => [
    '用 Kaze 在同一局域网内的设备之间传送文件、文件夹和文字。无需账号，也无需连接互联网。',
  ];
  @override
  String get author => '作者';
  @override
  String get contributors => '贡献者';
  @override
  String get packagers => '打包者';
  @override
  String get translators => '翻译者';
  @override
  String get licenses => '开源许可';
  @override
  String get diagnostics => '诊断';
  @override
  String get project => 'Kaze 项目主页';
  @override
  String get credits => 'LocalSend 致谢';
}

// Path: donationPage
class Translations$donationPage$zh_CN extends Translations$donationPage$en {
  Translations$donationPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '捐赠';
  @override
  String get info => 'LocalSend 免费、开源、无广告。如果您喜欢这款应用程序，可以捐款支持开发。';
  @override
  String donate({required Object amount}) => '捐款 ${amount}';
  @override
  String get thanks => '非常感谢您的支持！';
  @override
  String get restore => '恢复购买';
}

// Path: diagnostics
class Translations$diagnostics$zh_CN extends Translations$diagnostics$en {
  Translations$diagnostics$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => '调试模式';
  @override
  String get portableMode => '便携模式';
  @override
  String get executable => '程序路径';
  @override
  String get workingDirectory => '工作目录';
  @override
  String get settingsPath => '设置文件';
  @override
  String get arguments => '启动参数';
  @override
  String get discovery => '设备发现';
  @override
  String get httpLogs => 'HTTP 日志';
  @override
  String get copyLogs => '复制全部日志';
  @override
  String get clearLogs => '清空日志';
  @override
  String get clearSettings => '清除设置';
  @override
  String get clearWarning => '这会清除偏好设置、收藏、历史记录和本机身份。清除后请重启 Kaze。';
  @override
  String get resetIdentity => '重置设备身份';
  @override
  String get resetWarning => 'Kaze 会为本机生成新身份，其他设备需要重新验证这台设备。';
  @override
  String get fingerprint => '证书指纹（SHA-256）';
  @override
  String get certificate => '证书';
  @override
  String get publicKey => '公钥';
}

// Path: changelogPage
class Translations$changelogPage$zh_CN extends Translations$changelogPage$en {
  Translations$changelogPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => '无法加载更新日志。';
  @override
  String get translation => '翻译';
  @override
  String get mobile => '移动端';
  @override
  String get desktop => '桌面端';
  @override
  String get breaking => '不兼容的改动';
  @override
  String get other => '其他改动';
  @override
  String get fixes => '问题修复';
  @override
  String get performance => '性能优化';
  @override
  String get security => '安全性';
  @override
  String get features => '新功能';
  @override
  String get title => '更新日志';
  @override
  String get preview => 'Kaze 预览版';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      '在 Windows 文件资源管理器中为下一批文件指定保存位置。',
      '从 Android 的分享菜单发送，或在 Kaze 里选择内容，一次发给多台设备。',
      '当来源和保存位置都支持时，保留文件原来的修改时间。',
    ],
    '0.1.0-beta.1': [
      '收藏的设备离线后仍会显示。发送时，只有已勾选且在线的设备会收到文件。',
      '通过 IP 地址连接时，点亮星标就能核对并收藏设备。',
      '在手机或平板上，点接收设备名旁的箭头即可切换设备，已选文件会保留。',
      '分享的文件中有些打不开时，Kaze 会提示你，其余文件仍可发送。',
    ],
    '0.1.0-alpha.8': [
      '点手机顶部的设备图标，即可查看网络信息，开启或关闭接收。',
      '在两台设备上分别打开对方的详情，开启「同步剪贴板」。从「剪贴板」发送文字或支持的文件后，就能在另一台设备上粘贴。只复制不会自动发送。',
      '在 Windows 上，点接收状态可以查看或取消为下一批文件指定的文件夹。默认保存目录保持不变。',
      '在「历史」里点开一次传输，即使中途取消或只完成了一部分，也能看到哪些文件已送达。',
      '传输失败时，Kaze 会说明原因，并提示下一步可以怎么做。',
      'Windows、macOS 和 Linux 现已提供独立的 Kaze 命令行工具，可以从终端发送文件、文件夹和文字。',
    ],
    '0.1.0-alpha.7': [
      '平板用单栏布局时，文件和相册入口在设备列表上方。新发现的设备会出现在下方。',
      '在双栏布局中，点设备行即可选中设备。点星标管理收藏，点信息图标查看详情。',
      '双栏平板还没选设备时，点「发送」就能选择一台或多台接收设备。收起托盘会保留草稿。',
      '旋转平板时，已选文件和接收设备都会保留，即使收藏夹还开着。',
    ],
    '0.1.0-alpha.6': [
      '在电脑上点「发送」可以选择一台或多台设备。已有选择时直接发送，下一批会记住上次的选择。',
      '在电脑上点设备行就能选中设备。点星标或查看详情不会改变选择。',
      '设备详情、历史记录和设置使用相同的切换动画，并跟随系统的减弱动态效果设置。',
      '传输时可以查看每个文件的进度。关闭结果后，尚未发出的内容会保留。',
      '在历史记录中打开一批传输即可查看文件。没有批次信息的旧记录单独列出。',
      'Android 可以把收到的文件保存到系统下载目录。从相册分享照片时会尽量保留原修改时间。',
      '通过分享链接可以下载选中的文件，也可以把整批文件打包成 ZIP 下载。',
      '下载与设备匹配的 Android 安装包，更新时更省流量。',
    ],
    '0.1.0-alpha.5': [
      '电脑和手机上都能看到新的花栗鼠图标。',
      '浅色和深色模式都能使用栗色主题。在「设置 → 颜色」中选择 Kaze 即可切换。',
      'Android 的主题图标、快捷设置和传输通知也换上了花栗鼠。',
      '在 macOS 上关闭传输结果或开始新传输时，程序坞图标会清除上次的状态。',
    ],
    '0.1.0-alpha.4': [
      '手机横屏时，文件和附近设备并排显示。滚动文件列表时也能点到发送按钮。',
      '平板旋转或调整分屏大小后，已选文件和设备会保留。宽窗口会显示双栏。',
      '从 Android 分享多张照片时，可以一边浏览，一边在后台加载缩略图。',
      '收起分享托盘时，不再短暂显示其他设备或空白首页。',
      '查看收到的文件时，长文件名保持在同一行。',
    ],
    '0.1.0-alpha.3': [
      '在传输页查看进度，点设备行就能打开保存目录。',
      '在传输页查看收到的文件、消息和链接。处理完后会回到之前的选择。',
      '从其他 Android 应用分享时，原应用仍显示在 Kaze 托盘后方。',
      'Windows 文件资源管理器的「发送到」菜单中可以找到 Kaze。',
    ],
    '0.1.0-alpha.2': [
      '调整、最大化或还原桌面窗口时，附近设备和已选文件始终并排显示。',
      '打开「记住窗口大小和位置」后，Kaze 会按上次常规窗口的大小重新打开。',
    ],
    '0.1.0-alpha.1': [
      '从电脑发送文件，或为下一批接收的文件指定文件夹。',
      '从手机应用分享内容，检查选中的项目，再选择一台或多台设备。',
      '当来源和保存位置都支持时，保留文件原来的修改时间。',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$zh_CN extends Translations$whatsNewPage$en {
  Translations$whatsNewPage$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} 更新内容';
  @override
  late final Translations$whatsNewPage$changes$zh_CN changes = Translations$whatsNewPage$changes$zh_CN.internal(_root);
}

// Path: aliasGenerator
class Translations$aliasGenerator$zh_CN extends Translations$aliasGenerator$en {
  Translations$aliasGenerator$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    '迷人',
    '美丽',
    '巨大',
    '明亮',
    '干净',
    '聪明',
    '帅气',
    '可爱',
    '狡猾',
    '坚定',
    '有活力',
    '高效',
    '极好',
    '快速',
    '不错',
    '新鲜',
    '好',
    '华丽',
    '伟大',
    '英俊',
    '炽热',
    '善良',
    '诚实',
    '神秘',
    '整洁',
    '开心',
    '耐心',
    '漂亮',
    '强大',
    '富有',
    '秘密',
    '聪明',
    '稳固',
    '特别',
    '战略性',
    '强大',
    '整洁',
    '智慧',
  ];
  @override
  List<String> get fruits => [
    '苹果',
    '鳄梨',
    '香蕉',
    '黑莓',
    '蓝莓',
    '西兰花',
    '胡萝卜',
    '樱桃',
    '椰子',
    '葡萄',
    '柠檬',
    '莴苣',
    '芒果',
    '甜瓜',
    '蘑菇',
    '洋葱',
    '橙子',
    '木瓜',
    '桃子',
    '梨',
    '菠萝',
    '土豆',
    '南瓜',
    '覆盆子',
    '草莓',
    '番茄',
  ];
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective}的${fruit}';
}

// Path: dialogs
class Translations$dialogs$zh_CN extends Translations$dialogs$en {
  Translations$dialogs$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$dialogs$addFile$zh_CN addFile = Translations$dialogs$addFile$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$openFile$zh_CN openFile = Translations$dialogs$openFile$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$addressInput$zh_CN addressInput = Translations$dialogs$addressInput$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$cancelSession$zh_CN cancelSession = Translations$dialogs$cancelSession$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$cannotOpenFile$zh_CN cannotOpenFile = Translations$dialogs$cannotOpenFile$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$encryptionDisabledNotice$zh_CN encryptionDisabledNotice =
      Translations$dialogs$encryptionDisabledNotice$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$errorDialog$zh_CN errorDialog = Translations$dialogs$errorDialog$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$favoriteDialog$zh_CN favoriteDialog = Translations$dialogs$favoriteDialog$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$favoriteDeleteDialog$zh_CN favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$favoriteEditDialog$zh_CN favoriteEditDialog = Translations$dialogs$favoriteEditDialog$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$fileInfo$zh_CN fileInfo = Translations$dialogs$fileInfo$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$fileNameInput$zh_CN fileNameInput = Translations$dialogs$fileNameInput$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$historyClearDialog$zh_CN historyClearDialog = Translations$dialogs$historyClearDialog$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$localNetworkUnauthorized$zh_CN localNetworkUnauthorized =
      Translations$dialogs$localNetworkUnauthorized$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$messageInput$zh_CN messageInput = Translations$dialogs$messageInput$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$noFiles$zh_CN noFiles = Translations$dialogs$noFiles$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$noPermission$zh_CN noPermission = Translations$dialogs$noPermission$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$notAvailableOnPlatform$zh_CN notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$zh_CN.internal(
    _root,
  );
  @override
  late final Translations$dialogs$qr$zh_CN qr = Translations$dialogs$qr$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$quickActions$zh_CN quickActions = Translations$dialogs$quickActions$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$quickSaveNotice$zh_CN quickSaveNotice = Translations$dialogs$quickSaveNotice$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$quickSaveFromFavoritesNotice$zh_CN quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$pin$zh_CN pin = Translations$dialogs$pin$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$sendModeHelp$zh_CN sendModeHelp = Translations$dialogs$sendModeHelp$zh_CN.internal(_root);
  @override
  late final Translations$dialogs$zoom$zh_CN zoom = Translations$dialogs$zoom$zh_CN.internal(_root);
}

// Path: sanitization
class Translations$sanitization$zh_CN extends Translations$sanitization$en {
  Translations$sanitization$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get empty => '文件名不能为空';
  @override
  String get invalid => '文件名包含无效字符';
}

// Path: tray
class Translations$tray$zh_CN extends Translations$tray$en {
  Translations$tray$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => '退出 Kaze';
  @override
  String get closeWindows => '退出';
}

// Path: web
class Translations$web$zh_CN extends Translations$web$en {
  Translations$web$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => '输入 PIN';
  @override
  String get invalidPin => 'PIN 无效';
  @override
  String get tooManyAttempts => '尝试次数过多';
  @override
  String get rejected => '已拒绝';
  @override
  String get files => '文件';
  @override
  String get fileName => '文件名';
  @override
  String get size => '大小';
}

// Path: assetPicker
class Translations$assetPicker$zh_CN extends Translations$assetPicker$en {
  Translations$assetPicker$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => '确认';
  @override
  String get cancel => '取消';
  @override
  String get edit => '编辑';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => '加载失败';
  @override
  String get original => '原文件';
  @override
  String get preview => '预览';
  @override
  String get select => '选择';
  @override
  String get emptyList => '列表为空';
  @override
  String get unSupportedAssetType => '不支持该文件格式';
  @override
  String get unableToAccessAll => '无法访问设备上的所有文件';
  @override
  String get viewingLimitedAssetsTip => '应用程序仅能查看您允许的文件和相册。';
  @override
  String get changeAccessibleLimitedAssets => '点击以更改可访问文件范围';
  @override
  String get accessAllTip => '应用程序只能访问设备上的部分文件，请转到系统设置并允许该应用访问设备上的所有媒体文件。';
  @override
  String get goToSystemSettings => '转到系统设置';
  @override
  String get accessLimitedAssets => '继续受限访问';
  @override
  String get accessiblePathName => '可访问的文件';
  @override
  String get sTypeAudioLabel => '音频';
  @override
  String get sTypeImageLabel => '图片';
  @override
  String get sTypeVideoLabel => '视频';
  @override
  String get sTypeOtherLabel => '其他媒体文件';
  @override
  String get sActionPlayHint => '播放';
  @override
  String get sActionPreviewHint => '预览';
  @override
  String get sActionSelectHint => '选择';
  @override
  String get sActionSwitchPathLabel => '更改路径';
  @override
  String get sActionUseCameraHint => '使用摄像头';
  @override
  String get sNameDurationLabel => '时长';
  @override
  String get sUnitAssetCountLabel => '计数';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$zh_CN extends Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP：';
  @override
  String get port => '端口：';
  @override
  String get alias => '设备名称：';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$zh_CN extends Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get off => '每次询问';
  @override
  String get favorites => '仅收藏设备';
  @override
  String get on => '所有设备';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$zh_CN extends Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => '选择内容';
  @override
  String get contentHint => '文件、文件夹、照片或文字';
  @override
  String get receiverOff => '已关闭接收';
  @override
  String get stoppingReceiver => '正在关闭接收';
  @override
  String get receiverInUse => '传输或分享结束后即可更改接收状态。';
  @override
  String get receiverChanged => '接收状态已变化，请确认后重试。';
  @override
  String get receiverStopFailed => '无法确认接收是否已关闭。';
  @override
  String selected({required Object n}) => '已选 ${n} 项';
  @override
  String get clear => '清空';
  @override
  String get cleared => '已清空待发送列表';
  @override
  String get undo => '撤销';
  @override
  String get newDevice => '添加设备';
  @override
  String get to => '发送到';
  @override
  String several({required Object n}) => '发送给 ${n} 台设备';
  @override
  String get link => '链接';
  @override
  String get browse => '浏览文件';
  @override
  String get browseHint => '在系统文件管理器中选择多个文件';
  @override
  String get folder => '选择文件夹';
  @override
  String get folderHint => '包含子文件夹中的文件';
  @override
  String get emptyFolder => '这个文件夹里没有可发送的文件。';
  @override
  String get receive => '接收文件？';
}

// Path: sendTab.selection
class Translations$sendTab$selection$zh_CN extends Translations$sendTab$selection$en {
  Translations$sendTab$selection$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get pending => '待发送';
  @override
  String get empty => '还没有待发送的内容';
  @override
  String pasteHint({required Object shortcut}) => '按 ${shortcut} 粘贴文件、图片或文本';
  @override
  String get remove => '移出待发送列表';
  @override
  String get clear => '清空选择';
  @override
  String get title => '选择';
  @override
  String files({required Object files}) => '已选 ${files} 个文件';
  @override
  String size({required Object size}) => '大小：${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$zh_CN extends Translations$sendTab$picker$en {
  Translations$sendTab$picker$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get camera => '相机';
  @override
  String get albums => '相册';
  @override
  String get images => '图片';
  @override
  String get audio => '音频';
  @override
  String get videos => '视频';
  @override
  String get otherFiles => '其他文件';
  @override
  String get file => '文件';
  @override
  String get folder => '文件夹';
  @override
  String get media => '媒体';
  @override
  String get text => '文本';
  @override
  String get app => '应用';
  @override
  String get clipboard => '剪贴板';
}

// Path: sendTab.sendModes
class Translations$sendTab$sendModes$zh_CN extends Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get single => '一个接收者';
  @override
  String get multiple => '多个接收者';
  @override
  String get link => '通过链接分享';
}

// Path: settingsTab.general
class Translations$settingsTab$general$zh_CN extends Translations$settingsTab$general$en {
  Translations$settingsTab$general$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '通用';
  @override
  String get brightness => '主题';
  @override
  late final Translations$settingsTab$general$brightnessOptions$zh_CN brightnessOptions =
      Translations$settingsTab$general$brightnessOptions$zh_CN.internal(_root);
  @override
  String get color => '颜色';
  @override
  late final Translations$settingsTab$general$colorOptions$zh_CN colorOptions = Translations$settingsTab$general$colorOptions$zh_CN.internal(_root);
  @override
  String get language => '语言';
  @override
  late final Translations$settingsTab$general$languageOptions$zh_CN languageOptions = Translations$settingsTab$general$languageOptions$zh_CN.internal(
    _root,
  );
  @override
  String get saveWindowPlacement => '退出时保存窗口位置';
  @override
  String get saveWindowPlacementWindows => '记住窗口大小和位置';
  @override
  String get alwaysOnTop => '窗口置顶';
  @override
  String get alwaysOnTopUnavailable => 'Wayland 下不支持';
  @override
  String get minimizeToTray => '关闭时最小化到系统托盘';
  @override
  String get launchAtStartup => '登录系统后自动启动程序';
  @override
  String get launchMinimized => '自动启动时隐藏窗口';
  @override
  String get showInContextMenu => '在资源管理器右键菜单中显示 Kaze';
  @override
  String get contextMenuHint => '右键文件或文件夹，选择「发送到 → Kaze」。在文件夹空白处右键可指定接收位置。';
  @override
  String get softwareRendering => '软件渲染';
  @override
  String get softwareRenderingDescription => '如果窗口一直空白、显示异常或启动时闪退，请启用此项。重启后生效。';
  @override
  String get animations => '动画效果';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$zh_CN extends Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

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
  String get autoFinish => '自动完成传输任务';
  @override
  String get destination => '保存目录';
  @override
  String get downloads => '下载文件夹';
  @override
  String get saveToGallery => '保存到相册';
  @override
  String get saveToHistory => '保存到历史记录';
  @override
  String get verifyChecksums => '接收文件时验证校验和';
}

// Path: settingsTab.send
class Translations$settingsTab$send$zh_CN extends Translations$settingsTab$send$en {
  Translations$settingsTab$send$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '发送';
  @override
  String get shareViaLinkAutoAccept => '通过链接分享：自动同意接收请求';
  @override
  String get createChecksums => '发送文件时创建校验和';
}

// Path: settingsTab.network
class Translations$settingsTab$network$zh_CN extends Translations$settingsTab$network$en {
  Translations$settingsTab$network$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '网络';
  @override
  String get needRestart => '重启接收服务后生效';
  @override
  String get server => '接收服务';
  @override
  String get alias => '设备名称';
  @override
  String get deviceType => '设备类型';
  @override
  late final Translations$settingsTab$network$deviceTypes$zh_CN deviceTypes = Translations$settingsTab$network$deviceTypes$zh_CN.internal(_root);
  @override
  String get deviceModel => '设备型号';
  @override
  String get port => '端口';
  @override
  String get network => '网络';
  @override
  late final Translations$settingsTab$network$networkOptions$zh_CN networkOptions = Translations$settingsTab$network$networkOptions$zh_CN.internal(
    _root,
  );
  @override
  String get discoveryTimeout => '搜索超时（毫秒）';
  @override
  String get invalidTimeout => '请输入大于 0 的整数，单位为毫秒。';
  @override
  String get useSystemName => '使用系统名称';
  @override
  String get generateRandomAlias => '生成设备名称';
  @override
  String portWarning({required Object defaultPort}) => '由于正在使用自定义端口，你可能不会被其他设备检测到。（默认端口：${defaultPort}）';
  @override
  String get encryption => '加密';
  @override
  String get multicastGroup => '多播';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) => '由于正在使用自定义多播地址，你可能不会被其他设备检测到。（默认地址：${defaultMulticast}）';
}

// Path: settingsTab.other
class Translations$settingsTab$other$zh_CN extends Translations$settingsTab$other$en {
  Translations$settingsTab$other$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '其他';
  @override
  String get support => '支持 LocalSend';
  @override
  String get donate => '捐赠';
  @override
  String get privacyPolicy => '隐私政策';
  @override
  String get termsOfUse => '使用条款';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$zh_CN extends Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get failed => '操作未完成。请检查系统权限或手动查看防火墙设置。';
  @override
  String confirm({required Object port}) => '这些规则会允许端口 ${port} 的 TCP 和 UDP 传入连接，也会影响其他网络。Windows 会请求管理员权限。';
  @override
  String get preview => '查看防火墙命令';
  @override
  String get symptom => '可以发送，无法接收';
  @override
  String solution({required Object port}) => '请检查防火墙是否允许 Kaze 通过端口 ${port} 接收 TCP 和 UDP 连接。';
  @override
  String get openFirewall => '打开防火墙设置';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$zh_CN extends Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '找不到对方设备';
  @override
  String get solution => '确认双方在同一局域网，并核对端口、多播地址和加密设置。也可以返回设备列表，通过 IP 地址连接。';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$zh_CN extends Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '双方都无法连接';
  @override
  String get solution => '确认两台设备都已开启接收。部分访客网络会隔离设备，请换用允许设备互相连接的网络。';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$zh_CN extends Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get open => '打开文件';
  @override
  String get showInFolder => '在文件管理器中显示';
  @override
  String get info => '信息';
  @override
  String get deleteFromHistory => '从历史记录中删除';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$zh_CN extends Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get name => '名称';
  @override
  String get version => '版本';
  @override
  String protocol({required Object version}) => '协议 v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$zh_CN extends Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '连接详情';
  @override
  String get copy => '复制地址和端口';
  @override
  String get encrypted => '加密连接';
  @override
  String get unencrypted => '连接未加密';
  @override
  String get mixed => '部分地址未加密';
  @override
  String get unavailable => '暂无局域网地址';
  @override
  String get you => '你';
  @override
  String get outgoing => '本机发起';
  @override
  String get incoming => '对方发起';
  @override
  String get unreachable => '暂时无法连接到这台设备';
  @override
  String get works => '正常';
  @override
  String get notTested => '未测试';
  @override
  String get failed => '失败';
  @override
  String get notSeen => '未收到';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$zh_CN extends Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '连接记录';
  @override
  String get empty => '暂无连接记录。';
  @override
  String get refresh => '刷新记录';
  @override
  String get copy => '复制连接记录';
  @override
  String outbound({required Object protocol, required Object host}) => '已通过 ${protocol}（${host}）连接';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => '无法通过 ${protocol}（${host}）连接：${error}';
  @override
  String inbound({required Object protocol, required Object host}) => '对方已通过 ${protocol}（${host}）连接到本机';
  @override
  String multicastInbound({required Object host}) => '收到多播通告（${host}）';
}

// Path: progressPage.total
class Translations$progressPage$total$zh_CN extends Translations$progressPage$total$en {
  Translations$progressPage$total$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$progressPage$total$title$zh_CN title = Translations$progressPage$total$title$zh_CN.internal(_root);
  @override
  String count({required Object curr, required Object n}) => '文件：${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => '大小：${curr} / ${n}';
  @override
  String speed({required Object speed}) => '速度：${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$zh_CN extends Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    m,
    other: '${m}分钟',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(
    h,
    other: '${h}小时',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class Translations$whatsNewPage$changes$zh_CN extends Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  late final Translations$whatsNewPage$changes$v1_18_0$zh_CN v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$zh_CN.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$zh_CN extends Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '添加文件';
  @override
  String get content => '你想添加什么文件？';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$zh_CN extends Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '打开文件';
  @override
  String get content => '您是否要打开接收的文件？';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$zh_CN extends Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '连接设备';
  @override
  String get hashtag => '标签';
  @override
  String get ip => 'IP 地址';
  @override
  String get recentlyUsed => '最近使用： ';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$zh_CN extends Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '停止传输？';
  @override
  String get content => '还没传完的文件需要重新发送。';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$zh_CN extends Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '无法打开文件';
  @override
  String content({required Object file}) => '请检查“${file}”是否已移动、重命名或删除。';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$zh_CN extends Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '加密已关闭';
  @override
  String get content => '关闭后，传输将使用未加密的 HTTP 连接。';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$zh_CN extends Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$zh_CN extends Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '收藏夹';
  @override
  String get noFavorites => '还没有收藏的设备。';
  @override
  String get addFavorite => '新建';
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$zh_CN extends Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '取消收藏';
  @override
  String content({required Object name}) => '要取消收藏「${name}」吗？';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$zh_CN extends Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => '这台设备已收藏。保存后将更新已有的设备信息。';
  @override
  String get titleAdd => '添加到收藏夹';
  @override
  String get titleEdit => '编辑收藏';
  @override
  String get name => '名称';
  @override
  String get auto => '(自动)';
  @override
  String get ip => 'IP 地址';
  @override
  String get port => '端口';
  @override
  String get invalidPort => '请输入 1 到 65535 之间的整数。';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$zh_CN extends Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '文件信息';
  @override
  String get fileName => '文件名：';
  @override
  String get path => '路径：';
  @override
  String get size => '大小：';
  @override
  String get sender => '发送者：';
  @override
  String get time => '时间：';
}

// Path: dialogs.fileNameInput
class Translations$dialogs$fileNameInput$zh_CN extends Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '修改文件名';
  @override
  String original({required Object original}) => '原名：${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$zh_CN extends Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '清空历史记录';
  @override
  String get content => '确定要清空全部历史记录吗？';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$zh_CN extends Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => '未能打开设置，请手动检查 Kaze 的权限。';
  @override
  String get title => '允许访问局域网';
  @override
  String get description => 'Kaze 需要访问局域网才能发现附近设备、收发文件。请在系统设置中允许访问。';
  @override
  String get gotoSettings => '打开设置';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$zh_CN extends Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '输入消息';
  @override
  String get multiline => '多行';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$zh_CN extends Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '未选择文件';
  @override
  String get content => '请至少选择一个文件。';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$zh_CN extends Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '没有权限';
  @override
  String get content => '访问受限，请在系统设置中检查 Kaze 的权限。';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$zh_CN extends Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '不可用';
  @override
  String get content => '此功能只在以下平台可用：';
}

// Path: dialogs.qr
class Translations$dialogs$qr$zh_CN extends Translations$dialogs$qr$en {
  Translations$dialogs$qr$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '二维码';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$zh_CN extends Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '批量改名';
  @override
  String get counter => '按序号';
  @override
  String get prefix => '文件名前缀';
  @override
  String get padZero => '序号前补零';
  @override
  String get sortBeforeCount => '先按文件名排序';
  @override
  String get random => '随机';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$zh_CN extends Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => '同一网络中的任何人都能直接发来文件，无需确认。';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$zh_CN extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze 会自动接收来自收藏设备的文件。',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$zh_CN extends Translations$dialogs$pin$en {
  Translations$dialogs$pin$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => '打开下载链接时需要输入这个 PIN。';
  @override
  String get receiveHint => '其他设备向本机发送文件时，需要输入这个 PIN。';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN 不正确，请重新输入';
  @override
  String get setTitle => '设置 PIN';
  @override
  String get title => '输入 PIN';
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$zh_CN extends Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '发送模式';
  @override
  String get single => '发送给一台设备，传输完成后清空选择。';
  @override
  String get multiple => '保留已选内容，方便继续发给其他设备。';
  @override
  String get link => '分享链接后，同一局域网内的人可以用浏览器下载所选文件。';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$zh_CN extends Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get title => '放大链接';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$zh_CN extends Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get system => '跟随系统';
  @override
  String get dark => '深色';
  @override
  String get light => '浅色';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$zh_CN extends Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get system => '跟随系统';
  @override
  String get oled => 'OLED';
  @override
  String get custom => '自定义';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$zh_CN extends Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get system => '跟随系统';
  @override
  String get search => '搜索语言';
  @override
  String get noResults => '没有找到匹配的语言';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$zh_CN extends Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => '移动设备';
  @override
  String get desktop => '电脑';
  @override
  String get web => '浏览器';
  @override
  String get headless => '命令行';
  @override
  String get server => '服务器';
}

// Path: settingsTab.network.networkOptions
class Translations$settingsTab$network$networkOptions$zh_CN extends Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String get all => '所有';
  @override
  String get filtered => '已过滤';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$zh_CN extends Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => '总进度 (${time})';
  @override
  String get finishedError => '已完成，但发生错误';
  @override
  String get canceledSender => '发送者已取消';
  @override
  String get canceledReceiver => '接收者已取消';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$zh_CN extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$zh_CN.internal(TranslationsZhCn root) : this._root = root, super.internal(root);

  final TranslationsZhCn _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    '加密不再减缓传输速度。如果您之前将其关闭，则现在已在此设备上重新启用。',
    '来自收藏夹的请求现在会被自动接受。这项功能是默认打开的，可以在设置中禁用。',
    '在Android上，当应用处于后台或屏幕关闭时，传输仍会继续。在iOS上，应用仍必须保持在前台。',
  ];
}
