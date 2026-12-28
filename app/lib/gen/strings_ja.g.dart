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
class TranslationsJa extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsJa({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ja,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ja>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsJa _root = this; // ignore: unused_field

  @override
  TranslationsJa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ja safety = _Translations$safety$ja._(_root);
  @override
  late final _Translations$failures$ja failures = _Translations$failures$ja._(_root);
  @override
  late final _Translations$general$ja general = _Translations$general$ja._(_root);
  @override
  late final _Translations$receiveTab$ja receiveTab = _Translations$receiveTab$ja._(_root);
  @override
  late final _Translations$favoriteDevices$ja favoriteDevices = _Translations$favoriteDevices$ja._(_root);
  @override
  late final _Translations$sendTab$ja sendTab = _Translations$sendTab$ja._(_root);
  @override
  late final _Translations$settingsTab$ja settingsTab = _Translations$settingsTab$ja._(_root);
  @override
  late final _Translations$troubleshootPage$ja troubleshootPage = _Translations$troubleshootPage$ja._(_root);
  @override
  late final _Translations$networkInterfacesPage$ja networkInterfacesPage = _Translations$networkInterfacesPage$ja._(_root);
  @override
  late final _Translations$receiveHistoryPage$ja receiveHistoryPage = _Translations$receiveHistoryPage$ja._(_root);
  @override
  late final _Translations$apkPickerPage$ja apkPickerPage = _Translations$apkPickerPage$ja._(_root);
  @override
  late final _Translations$deviceDetailsPage$ja deviceDetailsPage = _Translations$deviceDetailsPage$ja._(_root);
  @override
  late final _Translations$verifyPage$ja verifyPage = _Translations$verifyPage$ja._(_root);
  @override
  late final _Translations$receivePage$ja receivePage = _Translations$receivePage$ja._(_root);
  @override
  late final _Translations$receiveOptionsPage$ja receiveOptionsPage = _Translations$receiveOptionsPage$ja._(_root);
  @override
  late final _Translations$sendPage$ja sendPage = _Translations$sendPage$ja._(_root);
  @override
  late final _Translations$progressPage$ja progressPage = _Translations$progressPage$ja._(_root);
  @override
  late final _Translations$webSharePage$ja webSharePage = _Translations$webSharePage$ja._(_root);
  @override
  late final _Translations$webReceivePage$ja webReceivePage = _Translations$webReceivePage$ja._(_root);
  @override
  late final _Translations$aboutPage$ja aboutPage = _Translations$aboutPage$ja._(_root);
  @override
  late final _Translations$donationPage$ja donationPage = _Translations$donationPage$ja._(_root);
  @override
  late final _Translations$diagnostics$ja diagnostics = _Translations$diagnostics$ja._(_root);
  @override
  late final _Translations$changelogPage$ja changelogPage = _Translations$changelogPage$ja._(_root);
  @override
  late final _Translations$whatsNewPage$ja whatsNewPage = _Translations$whatsNewPage$ja._(_root);
  @override
  late final _Translations$dialogs$ja dialogs = _Translations$dialogs$ja._(_root);
  @override
  late final _Translations$sanitization$ja sanitization = _Translations$sanitization$ja._(_root);
  @override
  late final _Translations$tray$ja tray = _Translations$tray$ja._(_root);
  @override
  late final _Translations$web$ja web = _Translations$web$ja._(_root);
  @override
  late final _Translations$assetPicker$ja assetPicker = _Translations$assetPicker$ja._(_root);
}

// Path: safety
class _Translations$safety$ja extends Translations$safety$en {
  _Translations$safety$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => '未確認のデバイス';
  @override
  String get review => '受け取る前に送信元を確認してください';
  @override
  String get manual => 'ファイル管理アプリから開いてください';
  @override
  String get manualHint => 'Kaze はファイルを保存しましたが、自動では開きません。開く前にファイル名と送信元を確認してください。';
}

// Path: failures
class _Translations$failures$ja extends Translations$failures$en {
  _Translations$failures$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => '履歴を更新できませんでした。もう一度お試しください。';
  @override
  String get deviceName => 'デバイス名を取得できませんでした。名前を入力するか、自動生成してください。';
  @override
  String get setting => '設定を保存できませんでした。もう一度お試しください。';
  @override
  String get pinLimit => '受信側で PIN を確認し、受信機能を再起動してもらってから、もう一度送信してください。';
  @override
  String get clipboardRead => 'クリップボードを読み取れませんでした。もう一度コピーしてからお試しください。';
  @override
  String get clipboardWrite => 'クリップボードを更新できませんでした';
  @override
  String get clipboardWriteHint => 'Kaze で受信しました。転送画面からコピーしてください。';
  @override
  String get clipboardRevoked => 'このデバイスとのクリップボード同期はオフです。通常の送信に切り替えるには、新しい転送を開始してください。';
  @override
  String get clipboardMissing => 'コピーしたファイルが見つかりません。もう一度コピーしてください。';
  @override
  String get unreachable => '受信側のデバイスに接続できません';
  @override
  String get unreachableHint => '両方のデバイスを同じネットワークに接続し、相手のデバイスで Kaze を開いて受信をオンにしてください。';
  @override
  String get address => 'このデバイスに接続できません';
  @override
  String get addressHint => 'アドレスとポートが正しいか、相手のデバイスが受信できる状態か確認してください。';
  @override
  String get localAddress => 'この端末のアドレスです';
  @override
  String get localAddressHint => '接続先のデバイスのアドレスを入力してください。';
  @override
  String get identity => 'デバイスを確認できませんでした';
  @override
  String get identityHint => '相手とデバイスの詳細を照らし合わせてから、もう一度デバイスを選択してください。';
  @override
  String get timeout => '接続がタイムアウトしました';
  @override
  String get timeoutHint => '両方のデバイスの接続を確認し、もう一度お試しください。';
  @override
  String get interrupted => '転送が中断されました';
  @override
  String get interruptedHint => '受け取ったファイルを確認してください。再接続後、届かなかったファイルを送信側から再送できます。';
  @override
  String get busy => '前の転送を終了しています';
  @override
  String get busyHint => 'しばらくしてからもう一度お試しください。';
  @override
  String get expired => 'リクエストの有効期限が切れました';
  @override
  String get expiredHint => '送信者にファイルの再送を依頼してください。';
  @override
  String get checksum => 'ファイルの検証に失敗しました';
  @override
  String get checksumHint => '受信したデータが元のファイルと一致しません。もう一度転送してください。';
  @override
  String get storage => '空き容量が不足しています';
  @override
  String get storageHint => '空き容量を増やすか別のフォルダーを選び、届かなかったファイルの再送を依頼してください。';
  @override
  String get save => 'ファイルを保存できませんでした';
  @override
  String get saveHint => '保存先のフォルダーと書き込み権限を確認し、送信者に再送を依頼してください。';
  @override
  String get unreadable => 'ファイルを読み取れません';
  @override
  String get unreadableHint => 'ファイルが移動または削除されていないか確認し、もう一度選択してください。';
  @override
  String get send => '送信を完了できませんでした';
  @override
  String get sendHint => '選択したファイルと受信側のデバイスを確認し、もう一度お試しください。';
  @override
  String get receive => '受信を完了できませんでした';
  @override
  String get receiveHint => '保存先とネットワークを確認し、送信者に再送を依頼してください。';
  @override
  String get notSent => '未送信';
  @override
  String get notReceived => '未受信';
  @override
  String get unconfirmed => '到着を確認できませんでした';
  @override
  String get unconfirmedHint => '再送する前に、受信側にファイルが届いているか確認してください。';
  @override
  String get startup => 'Kaze を起動できませんでした';
  @override
  String get startupHint => 'Kaze を閉じて、もう一度開いてください。';
  @override
  String get receiver => '受信を開始できませんでした。ネットワークとポートの設定を確認し、もう一度お試しください。';
  @override
  String get folder => 'フォルダーを開けませんでした。移動または削除されていないか確認してください。';
  @override
  String get gallery => '写真を開けませんでした。保存した項目はギャラリーアプリで確認できます。';
  @override
  String get destination => 'このフォルダーには保存できません。別のフォルダーを選択してください。';
  @override
  String get copy => 'クリップボードにコピーできませんでした。もう一度お試しください。';
  @override
  String get openLink => 'リンクを開けませんでした。アドレスを確認するか、ブラウザーに貼り付けてください。';
  @override
  String get logs => '接続履歴を読み込めませんでした';
  @override
  String get refreshLogs => '更新できなかったため、前回の履歴を表示しています。';
  @override
  String get shareLink => 'ネットワークに接続され、受信がオンになっていることを確認して、もう一度お試しください。';
  @override
  String get share => '共有できませんでした。ファイルかデバイスを選び直してください。';
  @override
  String get favorite => 'お気に入りを更新できませんでした。もう一度お試しください。';
  @override
  String get nickname => 'ニックネームを保存できませんでした。もう一度お試しください。';
  @override
  String get summary => '転送未完了';
}

// Path: general
class _Translations$general$ja extends Translations$general$en {
  _Translations$general$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get accept => '承諾';
  @override
  String get accepted => '承諾済み';
  @override
  String get add => '追加';
  @override
  String get advanced => '詳細';
  @override
  String get cancel => 'キャンセル';
  @override
  String get close => '閉じる';
  @override
  String get confirm => '確認';
  @override
  String get continueStr => '続行';
  @override
  String get copy => 'コピー';
  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';
  @override
  String get decline => '拒否';
  @override
  String get done => '完了';
  @override
  String get delete => '削除';
  @override
  String get edit => '編集';
  @override
  String get error => 'エラー';
  @override
  String get example => '例';
  @override
  String get files => 'ファイル';
  @override
  String get finished => '完了';
  @override
  String get hide => '非表示';
  @override
  String get off => 'オフ';
  @override
  String get offline => 'オフライン';
  @override
  String get on => 'オン';
  @override
  String get online => 'オンライン';
  @override
  String get open => '開く';
  @override
  String get queue => '順番待ち';
  @override
  String get quickSave => '自動保存';
  @override
  String get quickSaveFromFavorites => 'お気に入りから自動保存';
  @override
  String get renamed => '名前変更済み';
  @override
  String get reset => '変更を元に戻す';
  @override
  String get restart => '再起動';
  @override
  String get settings => '設定';
  @override
  String get skipped => 'スキップ済み';
  @override
  String get start => '開始';
  @override
  String get stop => '停止';
  @override
  String get save => '保存';
  @override
  String get unchanged => '変更なし';
  @override
  String get unknown => '不明';
  @override
  String get noItemInClipboard => 'クリップボードは空です。';
}

// Path: receiveTab
class _Translations$receiveTab$ja extends Translations$receiveTab$en {
  _Translations$receiveTab$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '受信';
  @override
  late final _Translations$receiveTab$infoBox$ja infoBox = _Translations$receiveTab$infoBox$ja._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ja quickSave = _Translations$receiveTab$quickSave$ja._(_root);
  @override
  String get link => 'リンクで受信';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ja extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'お気に入り';
  @override
  String get other => 'その他のデバイス';
  @override
  String get missing => '未検出';
  @override
  String offlineGroup({required Object n}) => '未検出のお気に入り（${n}）';
  @override
  String reconnectFailed({required Object n}) => '${n} 台のデバイスに接続できませんでした';
  @override
  String get reconnect => '再接続';
  @override
  String get refresh => '未検出のお気に入りを再検索';
  @override
  String get remembered => '再接続時にこのデバイスの選択を復元します';
  @override
  String get connect => '接続';
  @override
  String get save => 'お気に入りにも追加';
  @override
  String get update => 'アドレスを更新して選択';
  @override
  String get removeFavorite => 'お気に入りから外す';
  @override
  String get ipRequired => 'IP アドレスを入力してください。';
  @override
  String get sticky => '再接続時に同じデバイスかどうかを確認します。アドレスを変更しても、お気に入りのデバイスは変わりません。';
  @override
  String get fullAddress => 'IP アドレスをすべて入力';
  @override
  String get shortAddress => 'IP アドレスの末尾の数値だけを入力';
  @override
  String get editAddress => 'アドレスを編集';
  @override
  String get saveAndSelect => 'お気に入りに追加して選択';
  @override
  String get check => 'デバイスを確認';
  @override
  String get checkHint => 'お気に入りに追加する前に、デバイス名とアドレスを確認してください。';
  @override
  String get updateHint => 'このデバイスはすでにお気に入りに登録されています。アドレスを更新してもニックネームは変わりません。';
}

// Path: sendTab
class _Translations$sendTab$ja extends Translations$sendTab$en {
  _Translations$sendTab$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => '選択した項目を追加する空き容量がありません。このデバイスの空き容量を増やしてからお試しください。';
  @override
  String get readFailed => '選択した項目を読み取れませんでした。まだ利用できるか確認し、もう一度選択してください。';
  @override
  String get mediaFailed => '写真ライブラリを開けませんでした。もう一度試すか、ファイルを選択してください。';
  @override
  late final _Translations$sendTab$mobile$ja mobile = _Translations$sendTab$mobile$ja._(_root);
  @override
  String get ready => '受信可能';
  @override
  String get startingReceiver => '受信を開始しています';
  @override
  String get replaceContent => '選び直す';
  @override
  String get dropToReplace => 'ドロップして選択内容を置き換え';
  @override
  String get noDevices => '近くにデバイスが見つかりません';
  @override
  String get chooseDevice => '送信先を選択';
  @override
  String get connectByIp => 'IP アドレスで接続';
  @override
  String get preparingShare => '共有する項目を準備しています';
  @override
  String get connecting => 'デバイスに接続しています';
  @override
  String get scanning => '近くのデバイスを検索中…';
  @override
  String get discoveryHint => '同じネットワーク上の相手のデバイスで Kaze を開いてください。';
  @override
  String sendTo({required Object device}) => '${device} に送信';
  @override
  String get ipSuffix => 'IP の末尾';
  @override
  String get dropHere => 'ファイルやフォルダーをここにドロップ';
  @override
  String get selectFiles => 'ファイルを選択';
  @override
  String get receiveHere => '次の転送をここで受信';
  @override
  String get currentBatch => '前回の受信';
  @override
  String get nextBatch => '次の受信ファイルの保存先';
  @override
  String get restoreFolder => '既定の保存先に戻す';
  @override
  String get invalidFolder => '次の転送の保存先として、既存のフォルダーを 1 つ選んでください。';
  @override
  String get shareFailed => '共有されたファイルの一部を開けませんでした。Kaze で選び直してください。';
  @override
  String get pickerFailed => 'ファイル選択画面を開けませんでした。ファイル管理アプリから Kaze に共有してください。';
  @override
  String get unreadableSelection => '一部のファイルを読み取れませんでした。もう一度選択してください。';
  @override
  String get cameraFailed => '撮影できませんでした。もう一度試すか、アルバムから選択してください。';
  @override
  String get transfers => '転送一覧';
  @override
  String get chooseContent => '送信する内容を選択';
  @override
  String get transfer => '転送';
  @override
  String get attribution => 'Kaze は LocalSend を基に、Cedarflake が独自に開発・保守しています。';
  @override
  String get title => '送信';
  @override
  late final _Translations$sendTab$selection$ja selection = _Translations$sendTab$selection$ja._(_root);
  @override
  late final _Translations$sendTab$picker$ja picker = _Translations$sendTab$picker$ja._(_root);
  @override
  String get shareIntentInfo => 'モバイルデバイスの「共有」機能を使うと、より簡単にファイルを選択できます。';
  @override
  String get nearbyDevices => '近くのデバイス';
  @override
  String get thisDevice => 'このデバイス';
  @override
  String get scan => 'デバイスを検索';
  @override
  String get manualSending => '手動送信';
  @override
  String get sendMode => '送信モード';
  @override
  late final _Translations$sendTab$sendModes$ja sendModes = _Translations$sendTab$sendModes$ja._(_root);
  @override
  String get sendModeHelp => '説明';
  @override
  String get help => '両方のデバイスが同じネットワークに接続されているか確認してください。';
  @override
  String get placeItems => 'ドロップして送信待ちに追加';
}

// Path: settingsTab
class _Translations$settingsTab$ja extends Translations$settingsTab$en {
  _Translations$settingsTab$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '設定';
  @override
  late final _Translations$settingsTab$general$ja general = _Translations$settingsTab$general$ja._(_root);
  @override
  late final _Translations$settingsTab$receive$ja receive = _Translations$settingsTab$receive$ja._(_root);
  @override
  late final _Translations$settingsTab$send$ja send = _Translations$settingsTab$send$ja._(_root);
  @override
  late final _Translations$settingsTab$network$ja network = _Translations$settingsTab$network$ja._(_root);
  @override
  late final _Translations$settingsTab$other$ja other = _Translations$settingsTab$other$ja._(_root);
  @override
  String get advancedSettings => '詳細設定';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ja extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'トラブルシューティング';
  @override
  String get subTitle => '両方のデバイスで次の設定を比べてください。';
  @override
  String get solution => '解決方法';
  @override
  String get fixButton => '受信接続を許可';
  @override
  late final _Translations$troubleshootPage$firewall$ja firewall = _Translations$troubleshootPage$firewall$ja._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ja noDiscovery = _Translations$troubleshootPage$noDiscovery$ja._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ja noConnection = _Translations$troubleshootPage$noConnection$ja._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ja extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ネットワークインターフェース';
  @override
  String get info => 'Kaze は既定ですべてのネットワークを使用します。除外するネットワークを選び、受信機能を再起動すると変更が反映されます。';
  @override
  String get preview => 'プレビュー';
  @override
  String get whitelist => '許可リスト';
  @override
  String get blacklist => '除外リスト';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ja extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get partial => '一部完了';
  @override
  String get timedOut => 'タイムアウト';
  @override
  String get declined => '拒否';
  @override
  String get withdrawn => '取り消し';
  @override
  String get canceled => 'キャンセル';
  @override
  String get failed => '失敗';
  @override
  String get clipboardFile => 'クリップボードのファイル';
  @override
  String get clipboardExpired => 'クリップボードのファイルは期限切れです';
  @override
  String get earlier => '以前の履歴';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    n,
    one: '${n} 件',
    other: '${n} 件',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    n,
    one: '転送 ${n} 件',
    other: '転送 ${n} 件',
  );
  @override
  String get title => '履歴';
  @override
  String get openFolder => 'フォルダーを開く';
  @override
  String get deleteHistory => '履歴を削除';
  @override
  String get empty => '転送履歴はまだありません';
  @override
  String get hint => '送受信したファイルやメッセージがここに表示されます。';
  @override
  String get disabledHint => '設定で「履歴に保存」を有効にすると、新しい転送の履歴が残ります。';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ja entryActions = _Translations$receiveHistoryPage$entryActions$ja._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ja extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'アプリ (APK)';
  @override
  String get excludeSystemApps => 'システムアプリを除外';
  @override
  String get excludeAppsWithoutLaunchIntent => '起動できないアプリを除外';
  @override
  String get filters => 'アプリを絞り込む';
  @override
  String get noResults => '一致するアプリがありません';
  @override
  String get loadFailed => 'アプリを読み込めませんでした';
  @override
  String apps({required Object n}) => 'アプリ ${n} 件';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ja extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'クリップボードを同期';
  @override
  String get clipboardSyncHint => '両方でオンにすると、「クリップボード」から送信した内容で相手のクリップボードを置き換えます。ファイルは Kaze に 24 時間保存されます。';
  @override
  String get clipboardNotSaved => '設定を保存できませんでした。同期はオフです。';
  @override
  String get clipboardRevokePending => '同期は一時的にオフです。Kaze を再起動する前に、もう一度保存してください。';
  @override
  String get clipboardUnavailable => '相手を確認できる暗号化接続が必要です。';
  @override
  String get title => 'デバイスの詳細';
  @override
  String get nickname => 'ニックネーム';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname}（${name}）';
  @override
  String get nicknameHint => 'このデバイスでのみ表示されます。空欄にすると元のデバイス名を使用します。';
  @override
  String get favorite => 'お気に入り';
  @override
  String get verify => 'デバイスを確認';
  @override
  String get verifyHint => '両方のデバイスでアイコンまたはフィンガープリントが一致するか確認してください。';
  @override
  late final _Translations$deviceDetailsPage$info$ja info = _Translations$deviceDetailsPage$info$ja._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ja channels = _Translations$deviceDetailsPage$channels$ja._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ja logs = _Translations$deviceDetailsPage$logs$ja._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ja extends Translations$verifyPage$en {
  _Translations$verifyPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '検証';
  @override
  String get icons => 'アイコン';
  @override
  String get text => 'テキスト';
  @override
  String get question => '相手のデバイスの表示と一致していますか？';
}

// Path: receivePage
class _Translations$receivePage$ja extends Translations$receivePage$en {
  _Translations$receivePage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => '受信を確認できませんでした。受信機能を再起動し、送信者に再送を依頼してください。';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    n,
    one: 'がファイルを送信しようとしています。',
    other: 'が ${n} 件のファイルを送信しようとしています。',
  );
  @override
  String get subTitleMessage => 'がメッセージを送信しました:';
  @override
  String get subTitleLink => 'がリンクを送信しました:';
  @override
  String get canceled => '送信者がリクエストをキャンセルしました。';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ja extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => '受信しない';
  @override
  String selected({required Object total, required Object selected}) => '${total} 件中 ${selected} 件を選択';
  @override
  String get title => '受信オプション';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'アプリのフォルダー';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'フォルダーが含まれているため、自動でオフになりました。';
}

// Path: sendPage
class _Translations$sendPage$ja extends Translations$sendPage$en {
  _Translations$sendPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'チェックサムを計算中 (${curr} / ${n})';
  @override
  String get waiting => '受信側の応答を待っています';
  @override
  String get rejected => '受信者がリクエストを拒否しました。';
  @override
  String get tooManyAttempts => 'PIN の試行回数が上限に達しました';
  @override
  String get busy => '受信者は他のリクエストの処理中です。';
}

// Path: progressPage
class _Translations$progressPage$ja extends Translations$progressPage$en {
  _Translations$progressPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'ファイルを受信しました';
  @override
  String get sent => 'ファイルを送信しました';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    n,
    one: 'ファイル ${n} 件',
    other: 'ファイル ${n} 件',
  );
  @override
  String get retry => '再試行';
  @override
  String get titleSending => 'ファイルを送信中';
  @override
  String get titleReceiving => 'ファイルを受信中';
  @override
  String get savedToGallery => '写真に保存しました';
  @override
  late final _Translations$progressPage$total$ja total = _Translations$progressPage$total$ja._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ja remainingTime = _Translations$progressPage$remainingTime$ja._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ja extends Translations$webSharePage$en {
  _Translations$webSharePage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'リンクで共有';
  @override
  String get loading => 'ダウンロードリンクを準備しています';
  @override
  String get stopping => 'リンクでの共有を停止しています';
  @override
  String get error => 'ダウンロードリンクを準備できませんでした';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    n,
    one: 'ブラウザーでこのリンクを開いてください',
    other: 'ブラウザーでいずれかのリンクを開いてください',
  );
  @override
  String get requests => 'リクエスト';
  @override
  String get noRequests => 'リクエストはまだありません。';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => '自動でリクエストを承諾する';
  @override
  String get requirePin => 'PIN を必須にする';
  @override
  String pinHint({required Object pin}) => 'PIN は「${pin}」です';
  @override
  String get encryptionHint => 'Kaze は自己署名証明書を使用します。ブラウザーで確認を求められることがあります。';
  @override
  String pendingRequests({required Object n}) => '承認待ちのリクエスト：${n} 件';
}

// Path: webReceivePage
class _Translations$webReceivePage$ja extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'リンクで受信';
}

// Path: aboutPage
class _Translations$aboutPage$ja extends Translations$aboutPage$en {
  _Translations$aboutPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze について';
  @override
  List<String> get description => [
    'Kaze を使うと、同じローカルネットワーク上のデバイス間でファイル、フォルダー、テキストを送受信できます。アカウントもインターネット接続も不要です。',
  ];
  @override
  String get author => '制作者';
  @override
  String get contributors => '貢献者';
  @override
  String get packagers => 'パッケージ協力者';
  @override
  String get translators => '翻訳者';
  @override
  String get licenses => 'オープンソースライセンス';
  @override
  String get diagnostics => '診断情報';
  @override
  String get project => 'GitHub で Kaze を見る';
  @override
  String get credits => 'LocalSend のクレジット';
}

// Path: donationPage
class _Translations$donationPage$ja extends Translations$donationPage$en {
  _Translations$donationPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '寄付';
  @override
  String get info => 'LocalSendは無料かつオープンソースで、広告を一切含みません。もしアプリを気に入っていただけたら、寄付で開発を支援することができます。';
  @override
  String donate({required Object amount}) => '${amount} 寄付する';
  @override
  String get thanks => 'ありがとうございます！';
  @override
  String get restore => '購入を復元する';
}

// Path: diagnostics
class _Translations$diagnostics$ja extends Translations$diagnostics$en {
  _Translations$diagnostics$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'デバッグモード';
  @override
  String get portableMode => 'ポータブルモード';
  @override
  String get executable => '実行ファイルのパス';
  @override
  String get workingDirectory => '作業ディレクトリ';
  @override
  String get settingsPath => '設定ファイル';
  @override
  String get arguments => '起動引数';
  @override
  String get discovery => 'デバイスの検出';
  @override
  String get httpLogs => 'HTTP ログ';
  @override
  String get copyLogs => 'すべてのログをコピー';
  @override
  String get clearLogs => 'ログを消去';
  @override
  String get clearSettings => '設定を消去';
  @override
  String get clearWarning => '環境設定、お気に入り、履歴、このデバイスの識別情報を消去します。消去後に Kaze を再起動してください。';
  @override
  String get resetIdentity => 'デバイスの識別情報をリセット';
  @override
  String get resetWarning => 'このデバイスの識別情報を新しく作成します。他のデバイスで再度確認が必要になります。';
  @override
  String get fingerprint => '証明書のフィンガープリント（SHA-256）';
  @override
  String get certificate => '証明書';
  @override
  String get publicKey => '公開鍵';
}

// Path: changelogPage
class _Translations$changelogPage$ja extends Translations$changelogPage$en {
  _Translations$changelogPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => '更新履歴を読み込めませんでした。';
  @override
  String get translation => '翻訳';
  @override
  String get mobile => 'モバイル';
  @override
  String get desktop => 'デスクトップ';
  @override
  String get breaking => '互換性のない変更';
  @override
  String get other => 'その他の変更';
  @override
  String get fixes => '不具合の修正';
  @override
  String get performance => 'パフォーマンス';
  @override
  String get security => 'セキュリティ';
  @override
  String get features => '新機能';
  @override
  String get title => '更新履歴';
  @override
  String get preview => 'Kaze プレビュー版';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'エクスプローラーで、次に受信するファイルの保存先を指定できます。',
      'Android アプリから共有するか、Kaze でファイルを選んで、複数のデバイスにまとめて送信できます。',
      '送信元と保存先の両方が対応していれば、Kaze はファイルの元の更新日時を保持します。',
    ],
    '0.1.0-beta.1': [
      'お気に入りのデバイスはオフラインでも表示されます。ファイルは選択したデバイスのうち、オンラインのものにだけ送信されます。',
      'IP アドレスで接続する際に星印を選ぶと、デバイスを確認してお気に入りに追加できます。',
      'スマートフォンやタブレットでは、送信先の名前の横にある矢印をタップすると、ファイルの選択を保ったまま送信先を変更できます。',
      '共有されたファイルの一部を開けない場合は、Kaze がお知らせします。残りのファイルはそのまま送信できます。',
    ],
    '0.1.0-alpha.8': [
      'スマートフォンでは、上部のデバイスアイコンからネットワーク情報の確認や受信のオン・オフができます。',
      '両方のデバイスで相手の詳細を開き、「クリップボードを同期」をオンにします。「クリップボード」からテキストや対応ファイルを送信すると、相手のデバイスで貼り付けられます。コピーしただけでは送信されません。',
      'Windows の受信メニューで、次の保存先を確認したり指定を取り消したりできます。既定の保存先は変わりません。',
      '途中でキャンセルした場合や一部しか届かなかった場合も、履歴で転送を開くと届いたファイルを確認できます。',
      '転送に失敗したとき、何が起きたかと次にできることを Kaze が表示します。',
      'Windows、macOS、Linux 用の単体版 Kaze CLI をダウンロードすると、ターミナルからファイル、フォルダー、テキストを送信できます。',
    ],
    '0.1.0-alpha.7': [
      'タブレットの 1 列表示では、デバイス一覧の上でファイルや写真を選べます。新しく見つかったデバイスはその下に表示されます。',
      '2 列表示では、行をタップしてデバイスを選びます。星印でお気に入りを管理し、情報アイコンで詳細を確認できます。',
      'タブレットの 2 列表示で送信先を選ばずに「送信」をタップすると、1 台以上のデバイスを選べます。選択画面を閉じても送信内容は残ります。',
      'お気に入りを開いたままタブレットを回転させても、選択したファイルと送信先は保持されます。',
    ],
    '0.1.0-alpha.6': [
      'パソコンで「送信」をクリックすると、送信先を複数選べます。選択済みならすぐに送信し、次回も同じ送信先を使用できます。',
      'パソコンでデバイスの行をクリックすると選択できます。星印や情報アイコンをクリックしても選択は変わりません。',
      'デバイスの詳細、履歴、設定の画面切り替えを統一し、システムのアニメーションを減らす設定に対応しました。',
      'ファイルごとに転送の進み具合を確認できます。結果を閉じても、まだ送信していない項目は残ります。',
      '履歴で転送を開くとファイルを確認できます。転送ごとの情報がない古い受信履歴は個別に表示されます。',
      'Android の「ダウンロード」フォルダーに受信ファイルを保存できます。ギャラリーから共有した写真は、可能な限り元の更新日時を保持します。',
      '共有リンクから必要なファイルを選んでダウンロードするか、すべてを ZIP にまとめてダウンロードできます。',
      'デバイスに合った Android APK を選ぶと、更新のダウンロードサイズを抑えられます。',
    ],
    '0.1.0-alpha.5': [
      'パソコンとスマートフォンのアイコンがシマリスになりました。',
      'ライトとダークの両方で栗色のテーマを使えます。「設定」→「色」で「Kaze」を選択してください。',
      'Android のテーマアイコン、クイック設定、転送通知にもシマリスが登場します。',
      'macOS で転送結果を閉じるか、新しい転送を開始すると、Dock アイコンから前回の結果が消えます。',
    ],
    '0.1.0-alpha.4': [
      'スマートフォンを横向きにすると、ファイルと近くのデバイスが並んで表示されます。スクロール中も送信ボタンを押せます。',
      'タブレットの回転や分割画面のサイズ変更後も、ファイルと送信先の選択は保持されます。幅が広い場合は 2 列になります。',
      'Android から共有した写真は、プレビューをバックグラウンドで読み込んでいる間もスクロールできます。',
      '共有画面を閉じるときに、別のデバイスや Kaze の空白画面が一瞬表示される問題を修正しました。',
      '受信ファイルを確認するときに、長いファイル名も 1 行で表示します。',
    ],
    '0.1.0-alpha.3': [
      '転送画面で進捗を確認し、デバイスの行から保存先フォルダーを開けます。',
      '受信したファイル、メッセージ、リンクを転送画面で確認できます。確認後は元の選択に戻ります。',
      'Android の他のアプリから共有すると、Kaze の共有画面の背後に元のアプリが表示されます。',
      'Windows のエクスプローラーの「送る」メニューに Kaze が加わりました。',
    ],
    '0.1.0-alpha.2': [
      'パソコンのウィンドウのサイズを変更、最大化、復元しても、近くのデバイスと選択したファイルは並んで表示されます。',
      '設定で「ウィンドウのサイズと位置を記憶」をオンにすると、Kaze は前回の通常表示のサイズで開きます。',
    ],
    '0.1.0-alpha.1': [
      'パソコンからファイルを送信したり、次に受け取るファイルの保存先を指定したりできます。',
      'スマートフォンのアプリから共有し、内容を確認して 1 台以上の送信先を選べます。',
      '送信元と保存先の両方が対応していれば、元の更新日時を保持します。',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ja extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} の新機能';
  @override
  late final _Translations$whatsNewPage$changes$ja changes = _Translations$whatsNewPage$changes$ja._(_root);
}

// Path: dialogs
class _Translations$dialogs$ja extends Translations$dialogs$en {
  _Translations$dialogs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ja addFile = _Translations$dialogs$addFile$ja._(_root);
  @override
  late final _Translations$dialogs$openFile$ja openFile = _Translations$dialogs$openFile$ja._(_root);
  @override
  late final _Translations$dialogs$addressInput$ja addressInput = _Translations$dialogs$addressInput$ja._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ja cancelSession = _Translations$dialogs$cancelSession$ja._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ja cannotOpenFile = _Translations$dialogs$cannotOpenFile$ja._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ja encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ja._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ja errorDialog = _Translations$dialogs$errorDialog$ja._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ja favoriteDialog = _Translations$dialogs$favoriteDialog$ja._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ja favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ja._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ja favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ja._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ja fileInfo = _Translations$dialogs$fileInfo$ja._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ja fileNameInput = _Translations$dialogs$fileNameInput$ja._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ja historyClearDialog = _Translations$dialogs$historyClearDialog$ja._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ja localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ja._(_root);
  @override
  late final _Translations$dialogs$messageInput$ja messageInput = _Translations$dialogs$messageInput$ja._(_root);
  @override
  late final _Translations$dialogs$noFiles$ja noFiles = _Translations$dialogs$noFiles$ja._(_root);
  @override
  late final _Translations$dialogs$noPermission$ja noPermission = _Translations$dialogs$noPermission$ja._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ja notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ja._(_root);
  @override
  late final _Translations$dialogs$qr$ja qr = _Translations$dialogs$qr$ja._(_root);
  @override
  late final _Translations$dialogs$quickActions$ja quickActions = _Translations$dialogs$quickActions$ja._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ja quickSaveNotice = _Translations$dialogs$quickSaveNotice$ja._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ja quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ja._(_root);
  @override
  late final _Translations$dialogs$pin$ja pin = _Translations$dialogs$pin$ja._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ja sendModeHelp = _Translations$dialogs$sendModeHelp$ja._(_root);
  @override
  late final _Translations$dialogs$zoom$ja zoom = _Translations$dialogs$zoom$ja._(_root);
}

// Path: sanitization
class _Translations$sanitization$ja extends Translations$sanitization$en {
  _Translations$sanitization$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'ファイル名は空にできません';
  @override
  String get invalid => 'ファイル名に無効な文字が含まれています';
}

// Path: tray
class _Translations$tray$ja extends Translations$tray$en {
  _Translations$tray$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze を終了';
  @override
  String get closeWindows => '終了';
}

// Path: web
class _Translations$web$ja extends Translations$web$en {
  _Translations$web$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN を入力';
  @override
  String get invalidPin => 'PIN が正しくありません';
  @override
  String get tooManyAttempts => '試行回数が多すぎます';
  @override
  String get rejected => '拒否済み';
  @override
  String get files => 'ファイル';
  @override
  String get fileName => 'ファイル名';
  @override
  String get size => 'サイズ';
}

// Path: assetPicker
class _Translations$assetPicker$ja extends Translations$assetPicker$en {
  _Translations$assetPicker$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => '確認';
  @override
  String get cancel => 'キャンセル';
  @override
  String get edit => '編集';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => '読み込みに失敗しました';
  @override
  String get original => 'オリジナル';
  @override
  String get preview => 'プレビュー';
  @override
  String get select => '選択';
  @override
  String get emptyList => 'リストが空です';
  @override
  String get unSupportedAssetType => '未対応のファイル形式です。';
  @override
  String get unableToAccessAll => 'デバイス上のすべてのファイルにアクセスできません';
  @override
  String get viewingLimitedAssetsTip => 'アプリからアクセス可能なファイルやアルバムのみを表示します。';
  @override
  String get changeAccessibleLimitedAssets => 'アクセスを許可するファイルを変更';
  @override
  String get accessAllTip => 'このアプリがアクセスできるのは一部のファイルのみです。すべての写真や動画を使用するには、システム設定でアクセスを許可してください。';
  @override
  String get goToSystemSettings => 'システム設定に移動';
  @override
  String get accessLimitedAssets => '限定されたアクセスで続ける';
  @override
  String get accessiblePathName => 'アクセス可能なファイル';
  @override
  String get sTypeAudioLabel => '音声';
  @override
  String get sTypeImageLabel => '画像';
  @override
  String get sTypeVideoLabel => '動画';
  @override
  String get sTypeOtherLabel => 'その他のメディア';
  @override
  String get sActionPlayHint => '再生';
  @override
  String get sActionPreviewHint => 'プレビュー';
  @override
  String get sActionSelectHint => '選択';
  @override
  String get sActionSwitchPathLabel => 'パスを切り替え';
  @override
  String get sActionUseCameraHint => 'カメラを使う';
  @override
  String get sNameDurationLabel => '長さ';
  @override
  String get sUnitAssetCountLabel => '個数';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ja extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'ポート:';
  @override
  String get alias => 'デバイス名：';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ja extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get off => '毎回確認';
  @override
  String get favorites => 'お気に入りのみ';
  @override
  String get on => 'すべてのデバイス';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ja extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => '内容を選択';
  @override
  String get contentHint => 'ファイル、フォルダー、写真、テキスト';
  @override
  String get receiverOff => '受信はオフです';
  @override
  String get stoppingReceiver => '受信を停止しています';
  @override
  String get receiverInUse => '転送や共有が終わると受信設定を変更できます。';
  @override
  String get receiverChanged => '受信状態が変わりました。状態を確認し、もう一度お試しください。';
  @override
  String get receiverStopFailed => '受信を停止できたか確認できません。';
  @override
  String selected({required Object n}) => '${n} 件選択中';
  @override
  String get clear => 'クリア';
  @override
  String get cleared => '選択を解除しました';
  @override
  String get undo => '元に戻す';
  @override
  String get newDevice => 'デバイスを追加';
  @override
  String get to => '送信先';
  @override
  String several({required Object n}) => '${n} 台に送信';
  @override
  String get link => 'リンク';
  @override
  String get browse => 'ファイルを選択';
  @override
  String get browseHint => 'システムのファイル選択画面で複数選択できます';
  @override
  String get folder => 'フォルダーを選択';
  @override
  String get folderHint => 'サブフォルダー内のファイルも含めます';
  @override
  String get emptyFolder => 'このフォルダーに送信できるファイルはありません。';
  @override
  String get receive => 'ファイルを受け取りますか？';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ja extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get pending => '送信待ち';
  @override
  String get empty => 'まだ何も選択していません';
  @override
  String pasteHint({required Object shortcut}) => '${shortcut} でファイル、画像、テキストを貼り付け';
  @override
  String get remove => '選択から外す';
  @override
  String get clear => '選択を解除';
  @override
  String get title => '選択';
  @override
  String files({required Object files}) => '${files} 件選択中';
  @override
  String size({required Object size}) => 'サイズ: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ja extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'カメラ';
  @override
  String get albums => 'アルバム';
  @override
  String get images => '画像';
  @override
  String get audio => '音声';
  @override
  String get videos => '動画';
  @override
  String get otherFiles => 'その他のファイル';
  @override
  String get file => 'ファイル';
  @override
  String get folder => 'フォルダー';
  @override
  String get media => 'メディア';
  @override
  String get text => 'テキスト';
  @override
  String get app => 'アプリ';
  @override
  String get clipboard => 'クリップボード';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ja extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get single => '1 台に送信';
  @override
  String get multiple => '複数のデバイスに送信';
  @override
  String get link => 'リンクで共有';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ja extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '一般';
  @override
  String get brightness => 'テーマ';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ja brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ja._(
    _root,
  );
  @override
  String get color => '色';
  @override
  late final _Translations$settingsTab$general$colorOptions$ja colorOptions = _Translations$settingsTab$general$colorOptions$ja._(_root);
  @override
  String get language => '言語';
  @override
  late final _Translations$settingsTab$general$languageOptions$ja languageOptions = _Translations$settingsTab$general$languageOptions$ja._(_root);
  @override
  String get saveWindowPlacement => '終了時にウィンドウの位置を保存';
  @override
  String get saveWindowPlacementWindows => 'ウィンドウのサイズと位置を記憶';
  @override
  String get alwaysOnTop => '常に最前面に表示';
  @override
  String get alwaysOnTopUnavailable => 'Waylandではサポートされていません';
  @override
  String get minimizeToTray => '閉じるときにシステムトレイまたはメニューバーに格納';
  @override
  String get launchAtStartup => 'ログイン時に自動起動';
  @override
  String get launchMinimized => '自動起動時にウィンドウを表示しない';
  @override
  String get showInContextMenu => 'エクスプローラーのメニューに Kaze を表示';
  @override
  String get contextMenuHint => 'ファイルを右クリックし、「送る」→「Kaze」を選択します。フォルダーの空白部分を右クリックすると、そこを受信先に指定できます。';
  @override
  String get softwareRendering => 'ソフトウェアレンダリング';
  @override
  String get softwareRenderingDescription => 'ウィンドウが真っ白のまま、表示が乱れる、または起動時に閉じる場合に使用します。再起動後に反映されます。';
  @override
  String get animations => 'アニメーション';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ja extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '受信';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => '転送後に自動で閉じる';
  @override
  String get destination => '保存先フォルダー';
  @override
  String get downloads => 'ダウンロード';
  @override
  String get saveToGallery => 'メディアをギャラリーに保存';
  @override
  String get saveToHistory => '履歴に保存';
  @override
  String get verifyChecksums => 'ファイル受信時にチェックサムを検証する';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ja extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '送信';
  @override
  String get shareViaLinkAutoAccept => 'リンク共有のリクエストを自動で承諾';
  @override
  String get createChecksums => 'ファイル送信時にチェックサムを作成する';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ja extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ネットワーク';
  @override
  String get needRestart => '変更を反映するには受信機能を再起動してください';
  @override
  String get server => 'ファイル受信';
  @override
  String get alias => 'デバイス名';
  @override
  String get deviceType => 'デバイスの種類';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ja deviceTypes = _Translations$settingsTab$network$deviceTypes$ja._(_root);
  @override
  String get deviceModel => 'デバイスモデル';
  @override
  String get port => 'ポート';
  @override
  String get network => 'ネットワーク';
  @override
  late final _Translations$settingsTab$network$networkOptions$ja networkOptions = _Translations$settingsTab$network$networkOptions$ja._(_root);
  @override
  String get discoveryTimeout => '検索のタイムアウト（ミリ秒）';
  @override
  String get invalidTimeout => 'ミリ秒単位で 1 以上の整数を入力してください。';
  @override
  String get useSystemName => 'システムの名前を使用';
  @override
  String get generateRandomAlias => 'デバイス名を自動生成';
  @override
  String portWarning({required Object defaultPort}) => 'ポートを変更すると、他のデバイスから見つからない場合があります。既定値は ${defaultPort} です。';
  @override
  String get encryption => '暗号化';
  @override
  String get multicastGroup => 'マルチキャストアドレス';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) => 'アドレスを変更すると、他のデバイスから見つからない場合があります。既定値は ${defaultMulticast} です。';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ja extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'その他';
  @override
  String get support => 'LocalSendを支援';
  @override
  String get donate => '寄付';
  @override
  String get privacyPolicy => 'プライバシーポリシー';
  @override
  String get termsOfUse => '利用規約';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ja extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get failed => '操作を完了できませんでした。権限を確認するか、ファイアウォールの設定を手動で確認してください。';
  @override
  String confirm({required Object port}) => 'すべてのネットワークプロファイルで、ポート ${port} への TCP と UDP の受信接続を許可します。Windows から管理者権限を求められます。';
  @override
  String get preview => 'ファイアウォールのコマンドを確認';
  @override
  String get symptom => '送信はできるが受信できない';
  @override
  String solution({required Object port}) => 'ファイアウォールで、Kaze がポート ${port} で TCP と UDP の接続を受け付けられるか確認してください。';
  @override
  String get openFirewall => 'ファイアウォールの設定を開く';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ja extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'デバイスが見つからない';
  @override
  String get solution => '両方のデバイスを同じローカルネットワークに接続し、ポート、マルチキャストアドレス、暗号化の設定を比べてください。デバイス一覧から IP アドレスを指定して接続することもできます。';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ja extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'どちらからも接続できない';
  @override
  String get solution => '両方のデバイスで受信がオンになっているか確認してください。一部のゲスト用ネットワークでは、デバイス同士で通信できません。相互に通信できるネットワークをお試しください。';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ja extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'ファイルを開く';
  @override
  String get showInFolder => 'フォルダーで表示';
  @override
  String get info => '情報';
  @override
  String get deleteFromHistory => '履歴から削除';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ja extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get name => '名前';
  @override
  String get version => 'バージョン';
  @override
  String protocol({required Object version}) => 'プロトコル v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ja extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '接続の詳細';
  @override
  String get copy => 'アドレスとポートをコピー';
  @override
  String get encrypted => '暗号化された接続';
  @override
  String get unencrypted => '暗号化されていない接続';
  @override
  String get mixed => '一部のアドレスでは暗号化されません';
  @override
  String get unavailable => 'ローカルアドレスがありません';
  @override
  String get you => 'このデバイス';
  @override
  String get outgoing => 'このデバイスから';
  @override
  String get incoming => '相手のデバイスから';
  @override
  String get unreachable => 'どのアドレスにも接続できませんでした';
  @override
  String get works => '正常';
  @override
  String get notTested => '未確認';
  @override
  String get failed => '失敗';
  @override
  String get notSeen => '未検出';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ja extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '接続履歴';
  @override
  String get empty => 'まだ接続の記録はありません。';
  @override
  String get refresh => '履歴を更新';
  @override
  String get copy => '接続履歴をコピー';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} で接続しました（${host}）';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => '${protocol} で接続できませんでした（${host}）：${error}';
  @override
  String inbound({required Object protocol, required Object host}) => '相手が ${protocol} で接続しました（${host}）';
  @override
  String multicastInbound({required Object host}) => 'マルチキャスト通知を受信しました（${host}）';
}

// Path: progressPage.total
class _Translations$progressPage$total$ja extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ja title = _Translations$progressPage$total$title$ja._(_root);
  @override
  String count({required Object curr, required Object n}) => 'ファイル: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'サイズ: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => '速度: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ja extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    m,
    other: '${m}分',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(
    h,
    other: '${h}時間',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ja extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ja v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ja._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ja extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '選択に追加';
  @override
  String get content => '何を追加しますか？';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ja extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ファイルを開く';
  @override
  String get content => '受信したファイルを開きますか？';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ja extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'デバイスに接続';
  @override
  String get hashtag => 'ハッシュタグ';
  @override
  String get ip => 'IPアドレス';
  @override
  String get recentlyUsed => '最近使用したアドレス: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ja extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '転送を停止しますか？';
  @override
  String get content => '転送が終わっていないファイルは、もう一度送信する必要があります。';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ja extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ファイルを開けません';
  @override
  String content({required Object file}) => '「${file}」が移動、名前変更、削除されていないか確認してください。';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ja extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '暗号化は無効です';
  @override
  String get content => '暗号化をオフにすると、暗号化されていない HTTP で転送します。';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ja extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ja extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'お気に入り';
  @override
  String get noFavorites => 'お気に入りのデバイスはまだありません。';
  @override
  String get addFavorite => '追加';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ja extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'お気に入りから外す';
  @override
  String content({required Object name}) => '「${name}」をお気に入りから外しますか？';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ja extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'このデバイスはすでにお気に入りにあります。保存すると登録情報が更新されます。';
  @override
  String get titleAdd => 'お気に入りに追加';
  @override
  String get titleEdit => 'お気に入りを編集';
  @override
  String get name => 'デバイス名';
  @override
  String get auto => '(自動)';
  @override
  String get ip => 'IPアドレス';
  @override
  String get port => 'ポート';
  @override
  String get invalidPort => '1から65535までの整数を入力してください。';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ja extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ファイルの情報';
  @override
  String get fileName => 'ファイル名:';
  @override
  String get path => 'ファイルパス:';
  @override
  String get size => 'サイズ:';
  @override
  String get sender => '送信者:';
  @override
  String get time => '時間:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ja extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ファイル名を変更';
  @override
  String original({required Object original}) => '元の名前: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ja extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '履歴を消去';
  @override
  String get content => '履歴をすべて削除しますか？';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ja extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => '設定を開けませんでした。システム設定から Kaze の権限を確認してください。';
  @override
  String get title => 'ローカルネットワークへのアクセスを許可';
  @override
  String get description => '近くのデバイスを探してファイルを転送するには、システム設定で Kaze にローカルネットワークへのアクセスを許可してください。';
  @override
  String get gotoSettings => '設定を開く';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ja extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'メッセージを入力';
  @override
  String get multiline => '複数行';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ja extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ファイルが選択されていません';
  @override
  String get content => '少なくとも1つのファイルを選択してください。';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ja extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '権限がありません';
  @override
  String get content => 'アクセスが拒否されました。設定で Kaze の権限を確認してください。';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ja extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '利用不可';
  @override
  String get content => 'この機能は次のプラットフォームでのみ利用できます:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ja extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QRコード';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ja extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ファイル名を一括変更';
  @override
  String get counter => '連番';
  @override
  String get prefix => 'ファイル名の先頭に追加';
  @override
  String get padZero => '先頭をゼロで埋める';
  @override
  String get sortBeforeCount => '先に名前順に並べる';
  @override
  String get random => 'ランダム';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ja extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'このネットワーク上の誰でも、確認なしでこのデバイスにファイルを送信できます。';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ja extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze はお気に入りのデバイスからのファイルを自動で受け取ります。',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ja extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'ダウンロードリンクを開くには、この PIN が必要です。';
  @override
  String get receiveHint => 'このデバイスにファイルを送るには、送信側でこの PIN の入力が必要です。';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN が違います。もう一度入力してください。';
  @override
  String get setTitle => 'PIN を設定';
  @override
  String get title => 'PIN を入力';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ja extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => '送信モード';
  @override
  String get single => '1 台に送信し、転送が終わると選択を解除します。';
  @override
  String get multiple => '選択した内容をそのまま残し、別のデバイスにも送信できます。';
  @override
  String get link => 'リンクを共有すると、同じネットワークにいる人がブラウザーから選択したファイルをダウンロードできます。';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ja extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'リンクを拡大表示';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ja extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'システム';
  @override
  String get dark => 'ダーク';
  @override
  String get light => 'ライト';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ja extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'システム';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'カスタム';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ja extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'システム';
  @override
  String get search => '言語を検索';
  @override
  String get noResults => '一致する言語がありません';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ja extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'モバイル';
  @override
  String get desktop => 'パソコン';
  @override
  String get web => 'ブラウザー';
  @override
  String get headless => 'コマンドライン';
  @override
  String get server => 'サーバー';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ja extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'すべて';
  @override
  String get filtered => '一部を除外';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ja extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => '全体の進捗（${time}）';
  @override
  String get finishedError => 'エラーが発生して終了しました';
  @override
  String get canceledSender => '送信者がキャンセルしました';
  @override
  String get canceledReceiver => '受信者がキャンセルしました';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ja extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ja._(TranslationsJa root) : this._root = root, super.internal(root);

  final TranslationsJa _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    '暗号化による転送速度の低下がなくなりました。以前にオフにしていた場合、このデバイスでは再び有効になっています。',
    'お気に入りからのリクエストは自動的に受け入れられるようになりました。これはデフォルトでオンになっており、設定で無効にできます。',
    'Android では、アプリがバックグラウンドにあるときや画面がオフのときでも転送が継続されます。iOS では、引き続きアプリをフォアグラウンドに表示したままにする必要があります。',
  ];
}
