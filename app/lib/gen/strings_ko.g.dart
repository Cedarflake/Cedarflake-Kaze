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
class TranslationsKo extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsKo({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.ko,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <ko>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsKo _root = this; // ignore: unused_field

  @override
  TranslationsKo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKo(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$ko safety = _Translations$safety$ko._(_root);
  @override
  late final _Translations$failures$ko failures = _Translations$failures$ko._(_root);
  @override
  late final _Translations$general$ko general = _Translations$general$ko._(_root);
  @override
  late final _Translations$receiveTab$ko receiveTab = _Translations$receiveTab$ko._(_root);
  @override
  late final _Translations$favoriteDevices$ko favoriteDevices = _Translations$favoriteDevices$ko._(_root);
  @override
  late final _Translations$sendTab$ko sendTab = _Translations$sendTab$ko._(_root);
  @override
  late final _Translations$settingsTab$ko settingsTab = _Translations$settingsTab$ko._(_root);
  @override
  late final _Translations$troubleshootPage$ko troubleshootPage = _Translations$troubleshootPage$ko._(_root);
  @override
  late final _Translations$networkInterfacesPage$ko networkInterfacesPage = _Translations$networkInterfacesPage$ko._(_root);
  @override
  late final _Translations$receiveHistoryPage$ko receiveHistoryPage = _Translations$receiveHistoryPage$ko._(_root);
  @override
  late final _Translations$apkPickerPage$ko apkPickerPage = _Translations$apkPickerPage$ko._(_root);
  @override
  late final _Translations$deviceDetailsPage$ko deviceDetailsPage = _Translations$deviceDetailsPage$ko._(_root);
  @override
  late final _Translations$verifyPage$ko verifyPage = _Translations$verifyPage$ko._(_root);
  @override
  late final _Translations$receivePage$ko receivePage = _Translations$receivePage$ko._(_root);
  @override
  late final _Translations$receiveOptionsPage$ko receiveOptionsPage = _Translations$receiveOptionsPage$ko._(_root);
  @override
  late final _Translations$sendPage$ko sendPage = _Translations$sendPage$ko._(_root);
  @override
  late final _Translations$progressPage$ko progressPage = _Translations$progressPage$ko._(_root);
  @override
  late final _Translations$webSharePage$ko webSharePage = _Translations$webSharePage$ko._(_root);
  @override
  late final _Translations$webReceivePage$ko webReceivePage = _Translations$webReceivePage$ko._(_root);
  @override
  late final _Translations$aboutPage$ko aboutPage = _Translations$aboutPage$ko._(_root);
  @override
  late final _Translations$donationPage$ko donationPage = _Translations$donationPage$ko._(_root);
  @override
  late final _Translations$diagnostics$ko diagnostics = _Translations$diagnostics$ko._(_root);
  @override
  late final _Translations$changelogPage$ko changelogPage = _Translations$changelogPage$ko._(_root);
  @override
  late final _Translations$whatsNewPage$ko whatsNewPage = _Translations$whatsNewPage$ko._(_root);
  @override
  late final _Translations$dialogs$ko dialogs = _Translations$dialogs$ko._(_root);
  @override
  late final _Translations$sanitization$ko sanitization = _Translations$sanitization$ko._(_root);
  @override
  late final _Translations$tray$ko tray = _Translations$tray$ko._(_root);
  @override
  late final _Translations$web$ko web = _Translations$web$ko._(_root);
  @override
  late final _Translations$assetPicker$ko assetPicker = _Translations$assetPicker$ko._(_root);
}

// Path: safety
class _Translations$safety$ko extends Translations$safety$en {
  _Translations$safety$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => '확인되지 않은 기기';
  @override
  String get review => '수락하기 전에 보낸 곳을 확인하세요';
  @override
  String get manual => '파일 관리자에서 여세요';
  @override
  String get manualHint => 'Kaze에 파일을 저장했지만 자동으로 열지 않습니다. 열기 전에 파일 이름과 보낸 곳을 확인하세요.';
}

// Path: failures
class _Translations$failures$ko extends Translations$failures$en {
  _Translations$failures$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => '전송 기록을 업데이트하지 못했습니다. 다시 시도하세요.';
  @override
  String get deviceName => '기기 이름을 불러오지 못했습니다. 직접 입력하거나 이름을 생성하세요.';
  @override
  String get setting => '설정을 저장하지 못했습니다. 다시 시도하세요.';
  @override
  String get pinLimit => '받는 사람에게 PIN을 확인하고 수신 기능을 다시 시작해 달라고 요청한 후 다시 보내세요.';
  @override
  String get clipboardRead => '클립보드를 읽지 못했습니다. 항목을 다시 복사한 후 시도하세요.';
  @override
  String get clipboardWrite => '클립보드를 업데이트하지 못했습니다';
  @override
  String get clipboardWriteHint => 'Kaze에서 받았습니다. 전송 화면에서 직접 복사하세요.';
  @override
  String get clipboardRevoked => '이 기기와의 클립보드 동기화가 꺼져 있습니다. 일반 전송으로 보내려면 새로 전송을 시작하세요.';
  @override
  String get clipboardMissing => '복사한 파일을 더 이상 사용할 수 없습니다. 다시 복사하세요.';
  @override
  String get unreachable => '받는 기기에 연결할 수 없습니다';
  @override
  String get unreachableHint => '두 기기를 같은 네트워크에 연결하고 상대 기기에서 Kaze를 열어 수신을 켜세요.';
  @override
  String get address => '이 기기에 연결할 수 없습니다';
  @override
  String get addressHint => '주소와 포트가 맞는지, 상대 기기가 받을 준비가 됐는지 확인하세요.';
  @override
  String get localAddress => '이 기기의 주소입니다';
  @override
  String get localAddressHint => '연결할 기기의 주소를 입력하세요.';
  @override
  String get identity => '기기를 확인하지 못했습니다';
  @override
  String get identityHint => '상대방과 기기 세부 정보를 대조한 후 기기를 다시 선택하세요.';
  @override
  String get timeout => '연결 시간 초과';
  @override
  String get timeoutHint => '두 기기의 연결 상태를 확인하고 다시 시도하세요.';
  @override
  String get interrupted => '전송이 중단되었습니다';
  @override
  String get interruptedHint => '어떤 파일이 도착했는지 확인하세요. 다시 연결한 후 보낸 사람이 누락된 파일을 다시 보낼 수 있습니다.';
  @override
  String get busy => '이전 전송을 마치는 중입니다';
  @override
  String get busyHint => '잠시 후 다시 시도하세요.';
  @override
  String get expired => '요청이 만료되었습니다';
  @override
  String get expiredHint => '보낸 사람에게 파일을 다시 보내 달라고 요청하세요.';
  @override
  String get checksum => '파일 확인 실패';
  @override
  String get checksumHint => '받은 데이터가 원본 파일과 다릅니다. 다시 전송하세요.';
  @override
  String get storage => '저장 공간 부족';
  @override
  String get storageHint => '공간을 확보하거나 다른 폴더를 선택한 후 누락된 파일을 다시 보내 달라고 요청하세요.';
  @override
  String get save => '파일을 저장하지 못했습니다';
  @override
  String get saveHint => '저장 폴더와 쓰기 권한을 확인한 후 보낸 사람에게 다시 보내 달라고 요청하세요.';
  @override
  String get unreadable => '파일을 읽을 수 없습니다';
  @override
  String get unreadableHint => '파일이 아직 있는지 확인하고 다시 선택하세요.';
  @override
  String get send => '보내기를 완료하지 못했습니다';
  @override
  String get sendHint => '선택한 파일과 받는 기기를 확인하고 다시 시도하세요.';
  @override
  String get receive => '받기를 완료하지 못했습니다';
  @override
  String get receiveHint => '저장 폴더와 네트워크를 확인한 후 보낸 사람에게 다시 보내 달라고 요청하세요.';
  @override
  String get notSent => '보내지 못함';
  @override
  String get notReceived => '받지 못함';
  @override
  String get unconfirmed => '전달 여부를 확인하지 못했습니다';
  @override
  String get unconfirmedHint => '다시 보내기 전에 받는 기기에 파일이 도착했는지 확인하세요.';
  @override
  String get startup => 'Kaze를 시작할 수 없습니다';
  @override
  String get startupHint => 'Kaze를 닫고 다시 여세요.';
  @override
  String get receiver => '수신을 시작하지 못했습니다. 네트워크와 포트 설정을 확인한 후 다시 시도하세요.';
  @override
  String get folder => '폴더를 열지 못했습니다. 폴더가 아직 있는지 확인하세요.';
  @override
  String get gallery => '사진을 열지 못했습니다. 갤러리 앱에서 저장된 항목을 확인하세요.';
  @override
  String get destination => '이 폴더에 저장할 수 없습니다. 다른 폴더를 선택하세요.';
  @override
  String get copy => '클립보드에 복사하지 못했습니다. 다시 시도하세요.';
  @override
  String get openLink => '링크를 열지 못했습니다. 주소를 확인하거나 브라우저에 붙여넣으세요.';
  @override
  String get logs => '연결 기록을 불러오지 못했습니다';
  @override
  String get refreshLogs => '새로고침하지 못해 이전 기록을 표시합니다.';
  @override
  String get shareLink => '네트워크에 연결되어 있고 수신 기능이 켜져 있는지 확인한 후 다시 시도하세요.';
  @override
  String get share => '항목을 공유하지 못했습니다. 파일이나 기기를 다시 선택하세요.';
  @override
  String get favorite => '즐겨찾기를 업데이트하지 못했습니다. 다시 시도하세요.';
  @override
  String get nickname => '별명을 저장하지 못했습니다. 다시 시도하세요.';
  @override
  String get summary => '전송 미완료';
}

// Path: general
class _Translations$general$ko extends Translations$general$en {
  _Translations$general$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get accept => '수락';
  @override
  String get accepted => '수락됨';
  @override
  String get add => '추가';
  @override
  String get advanced => '고급';
  @override
  String get cancel => '취소';
  @override
  String get close => '닫기';
  @override
  String get confirm => '확인';
  @override
  String get continueStr => '계속';
  @override
  String get copy => '복사';
  @override
  String get copiedToClipboard => '클립보드에 복사했습니다';
  @override
  String get decline => '거부';
  @override
  String get done => '완료';
  @override
  String get delete => '삭제';
  @override
  String get edit => '편집';
  @override
  String get error => '오류';
  @override
  String get example => '예시';
  @override
  String get files => '파일';
  @override
  String get finished => '완료';
  @override
  String get hide => '숨기기';
  @override
  String get off => '꺼짐';
  @override
  String get offline => '오프라인';
  @override
  String get on => '켜짐';
  @override
  String get online => '온라인';
  @override
  String get open => '열기';
  @override
  String get queue => '대기 중';
  @override
  String get quickSave => '자동 저장';
  @override
  String get quickSaveFromFavorites => '즐겨찾는 기기에서 자동 저장';
  @override
  String get renamed => '이름 변경됨';
  @override
  String get reset => '변경 사항 되돌리기';
  @override
  String get restart => '다시 시작';
  @override
  String get settings => '설정';
  @override
  String get skipped => '건너뜀';
  @override
  String get start => '시작';
  @override
  String get stop => '중지';
  @override
  String get save => '저장';
  @override
  String get unchanged => '변경 사항 없음';
  @override
  String get unknown => '알 수 없음';
  @override
  String get noItemInClipboard => '클립보드가 비어 있습니다.';
}

// Path: receiveTab
class _Translations$receiveTab$ko extends Translations$receiveTab$en {
  _Translations$receiveTab$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '받기';
  @override
  late final _Translations$receiveTab$infoBox$ko infoBox = _Translations$receiveTab$infoBox$ko._(_root);
  @override
  late final _Translations$receiveTab$quickSave$ko quickSave = _Translations$receiveTab$quickSave$ko._(_root);
  @override
  String get link => '링크로 받기';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$ko extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get section => '즐겨찾기';
  @override
  String get other => '다른 기기';
  @override
  String get missing => '찾을 수 없음';
  @override
  String offlineGroup({required Object n}) => '찾지 못한 즐겨찾기 기기(${n})';
  @override
  String reconnectFailed({required Object n}) => '기기 ${n}대에 연결하지 못했습니다';
  @override
  String get reconnect => '다시 연결';
  @override
  String get refresh => '찾지 못한 즐겨찾기 기기 다시 검색';
  @override
  String get remembered => '선택한 기기가 다시 연결되면 자동으로 선택됩니다.';
  @override
  String get connect => '연결';
  @override
  String get save => '즐겨찾기에도 추가';
  @override
  String get update => '주소 업데이트 후 선택';
  @override
  String get removeFavorite => '즐겨찾기에서 제외';
  @override
  String get ipRequired => 'IP 주소를 입력하세요.';
  @override
  String get sticky => '다시 연결할 때 같은 기기인지 확인합니다. 주소를 바꿔도 즐겨찾기에 등록한 기기는 바뀌지 않습니다.';
  @override
  String get fullAddress => '전체 IP 주소 입력';
  @override
  String get shortAddress => 'IP 주소 끝부분만 입력';
  @override
  String get editAddress => '주소 수정';
  @override
  String get saveAndSelect => '즐겨찾기에 추가 후 선택';
  @override
  String get check => '기기 확인';
  @override
  String get checkHint => '즐겨찾기에 추가하기 전에 기기 이름과 주소를 확인하세요.';
  @override
  String get updateHint => '이미 즐겨찾기에 추가한 기기입니다. 주소를 업데이트해도 별명은 그대로 유지됩니다.';
}

// Path: sendTab
class _Translations$sendTab$ko extends Translations$sendTab$en {
  _Translations$sendTab$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => '항목을 추가할 공간이 부족합니다. 이 기기에서 공간을 확보한 후 다시 시도하세요.';
  @override
  String get readFailed => '선택한 항목을 읽지 못했습니다. 아직 사용할 수 있는지 확인하고 다시 선택하세요.';
  @override
  String get mediaFailed => '사진 보관함을 열지 못했습니다. 다시 시도하거나 파일을 선택하세요.';
  @override
  late final _Translations$sendTab$mobile$ko mobile = _Translations$sendTab$mobile$ko._(_root);
  @override
  String get ready => '수신 가능';
  @override
  String get startingReceiver => '수신 준비 중';
  @override
  String get replaceContent => '선택 항목 바꾸기';
  @override
  String get dropToReplace => '여기에 놓아 현재 선택 항목 바꾸기';
  @override
  String get noDevices => '근처에 기기가 없습니다';
  @override
  String get chooseDevice => '받는 기기 선택';
  @override
  String get connectByIp => 'IP로 연결';
  @override
  String get preparingShare => '공유 항목 준비 중';
  @override
  String get connecting => '기기에 연결 중';
  @override
  String get scanning => '근처 기기 검색 중…';
  @override
  String get discoveryHint => '같은 네트워크에 연결된 상대 기기에서 Kaze를 여세요.';
  @override
  String sendTo({required Object device}) => '${device}에 보내기';
  @override
  String get ipSuffix => 'IP 주소 끝부분';
  @override
  String get dropHere => '파일이나 폴더를 여기에 놓으세요';
  @override
  String get selectFiles => '파일 선택';
  @override
  String get receiveHere => '다음 파일을 여기에 받기';
  @override
  String get currentBatch => '최근 받은 항목';
  @override
  String get nextBatch => '다음에 받을 파일의 저장 위치';
  @override
  String get restoreFolder => '기본 폴더로 복원';
  @override
  String get invalidFolder => '다음 전송에 사용할 기존 폴더 하나를 선택하세요.';
  @override
  String get shareFailed => '공유한 파일 중 일부를 열지 못했습니다. Kaze에서 다시 선택하세요.';
  @override
  String get pickerFailed => '시스템 파일 선택기를 열지 못했습니다. 파일 관리자에서 Kaze로 공유해 보세요.';
  @override
  String get unreadableSelection => '선택한 파일 중 일부를 읽지 못했습니다. 다시 선택하세요.';
  @override
  String get cameraFailed => '사진을 찍지 못했습니다. 다시 시도하거나 앨범에서 선택하세요.';
  @override
  String get transfers => '전송 목록';
  @override
  String get chooseContent => '보낼 항목 선택';
  @override
  String get transfer => '전송';
  @override
  String get attribution => 'Kaze는 LocalSend를 기반으로 Cedarflake가 독립적으로 개발하고 관리합니다.';
  @override
  String get title => '보내기';
  @override
  late final _Translations$sendTab$selection$ko selection = _Translations$sendTab$selection$ko._(_root);
  @override
  late final _Translations$sendTab$picker$ko picker = _Translations$sendTab$picker$ko._(_root);
  @override
  String get shareIntentInfo => '휴대전화의 공유 기능으로도 파일을 선택할 수 있습니다.';
  @override
  String get nearbyDevices => '근처 기기';
  @override
  String get thisDevice => '이 기기';
  @override
  String get scan => '기기 검색';
  @override
  String get manualSending => '수동 전송';
  @override
  String get sendMode => '전송 모드';
  @override
  late final _Translations$sendTab$sendModes$ko sendModes = _Translations$sendTab$sendModes$ko._(_root);
  @override
  String get sendModeHelp => '설명';
  @override
  String get help => '두 기기가 같은 네트워크에 연결되어 있는지 확인하세요.';
  @override
  String get placeItems => '여기에 놓아 보낼 항목에 추가';
}

// Path: settingsTab
class _Translations$settingsTab$ko extends Translations$settingsTab$en {
  _Translations$settingsTab$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '설정';
  @override
  late final _Translations$settingsTab$general$ko general = _Translations$settingsTab$general$ko._(_root);
  @override
  late final _Translations$settingsTab$receive$ko receive = _Translations$settingsTab$receive$ko._(_root);
  @override
  late final _Translations$settingsTab$send$ko send = _Translations$settingsTab$send$ko._(_root);
  @override
  late final _Translations$settingsTab$network$ko network = _Translations$settingsTab$network$ko._(_root);
  @override
  late final _Translations$settingsTab$other$ko other = _Translations$settingsTab$other$ko._(_root);
  @override
  String get advancedSettings => '고급 설정';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$ko extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '문제 해결';
  @override
  String get subTitle => '두 기기에서 다음 설정을 비교하세요.';
  @override
  String get solution => '해결 방법';
  @override
  String get fixButton => '들어오는 연결 허용';
  @override
  late final _Translations$troubleshootPage$firewall$ko firewall = _Translations$troubleshootPage$firewall$ko._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$ko noDiscovery = _Translations$troubleshootPage$noDiscovery$ko._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$ko noConnection = _Translations$troubleshootPage$noConnection$ko._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$ko extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '네트워크 인터페이스';
  @override
  String get info => 'Kaze는 기본적으로 사용 가능한 모든 네트워크를 사용합니다. 제외할 네트워크를 선택한 후 수신 기능을 다시 시작하면 변경 사항이 적용됩니다.';
  @override
  String get preview => '미리보기';
  @override
  String get whitelist => '허용 목록';
  @override
  String get blacklist => '거부 목록';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$ko extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get partial => '일부 완료';
  @override
  String get timedOut => '시간 초과';
  @override
  String get declined => '거절됨';
  @override
  String get withdrawn => '요청 철회됨';
  @override
  String get canceled => '취소됨';
  @override
  String get failed => '실패';
  @override
  String get clipboardFile => '클립보드 파일';
  @override
  String get clipboardExpired => '클립보드 파일 만료';
  @override
  String get earlier => '이전 기록';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    n,
    one: '항목 ${n}개',
    other: '항목 ${n}개',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    n,
    one: '전송 ${n}건',
    other: '전송 ${n}건',
  );
  @override
  String get title => '전송 기록';
  @override
  String get openFolder => '폴더 열기';
  @override
  String get deleteHistory => '기록 삭제';
  @override
  String get empty => '아직 전송 기록이 없습니다';
  @override
  String get hint => '보내거나 받은 파일과 메시지가 여기에 표시됩니다.';
  @override
  String get disabledHint => '새 전송을 기록하려면 설정에서 ‘전송 기록 저장’을 켜세요.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$ko entryActions = _Translations$receiveHistoryPage$entryActions$ko._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$ko extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '앱 (APK)';
  @override
  String get excludeSystemApps => '시스템 앱 제외';
  @override
  String get excludeAppsWithoutLaunchIntent => '실행할 수 없는 앱 제외';
  @override
  String get filters => '앱 필터';
  @override
  String get noResults => '일치하는 앱이 없습니다';
  @override
  String get loadFailed => '앱을 불러오지 못했습니다';
  @override
  String apps({required Object n}) => '앱 ${n}개';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$ko extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => '클립보드 동기화';
  @override
  String get clipboardSyncHint => '두 기기에서 모두 허용하면 ‘클립보드’로 보낸 내용이 상대 기기의 클립보드를 대체합니다. 파일은 Kaze에 24시간 동안 보관됩니다.';
  @override
  String get clipboardNotSaved => '설정을 저장하지 못했습니다. 동기화는 꺼져 있습니다.';
  @override
  String get clipboardRevokePending => '동기화가 일시적으로 꺼졌습니다. Kaze를 다시 시작하기 전에 저장을 다시 시도하세요.';
  @override
  String get clipboardUnavailable => '기기 신원을 확인할 수 있는 암호화 연결이 필요합니다.';
  @override
  String get title => '기기 세부 정보';
  @override
  String get nickname => '별명';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname}(${name})';
  @override
  String get nicknameHint => '이 기기에만 표시됩니다. 비워 두면 원래 기기 이름을 사용합니다.';
  @override
  String get favorite => '즐겨찾기';
  @override
  String get verify => '기기 신원 확인';
  @override
  String get verifyHint => '두 기기의 아이콘 또는 지문이 일치하는지 확인하세요.';
  @override
  late final _Translations$deviceDetailsPage$info$ko info = _Translations$deviceDetailsPage$info$ko._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$ko channels = _Translations$deviceDetailsPage$channels$ko._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$ko logs = _Translations$deviceDetailsPage$logs$ko._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$ko extends Translations$verifyPage$en {
  _Translations$verifyPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '확인';
  @override
  String get icons => '아이콘';
  @override
  String get text => '텍스트';
  @override
  String get question => '다른 기기에서도 똑같이 보이나요?';
}

// Path: receivePage
class _Translations$receivePage$ko extends Translations$receivePage$en {
  _Translations$receivePage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => '수신을 확인하지 못했습니다. 파일 수신 기능을 다시 시작한 후 보낸 사람에게 다시 보내 달라고 요청하세요.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    n,
    one: '에서 파일을 보내려고 합니다',
    other: '에서 ${n}개의 파일을 보내려고 합니다',
  );
  @override
  String get subTitleMessage => '에서 메시지를 보냈습니다:';
  @override
  String get subTitleLink => '에서 링크를 보냈습니다:';
  @override
  String get canceled => '보내는 사람이 요청을 취소했습니다.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$ko extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => '받지 않음';
  @override
  String selected({required Object total, required Object selected}) => '${total}개 중 ${selected}개 선택';
  @override
  String get title => '받기 옵션';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => '앱 폴더';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => '폴더가 포함되어 자동으로 꺼졌습니다.';
}

// Path: sendPage
class _Translations$sendPage$ko extends Translations$sendPage$en {
  _Translations$sendPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => '체크섬 계산 중 (${curr} / ${n})';
  @override
  String get waiting => '받는 사람의 응답을 기다리는 중';
  @override
  String get rejected => '받는 사람이 요청을 거부했습니다';
  @override
  String get tooManyAttempts => 'PIN 입력 횟수 초과';
  @override
  String get busy => '받는 사람이 다른 요청을 처리하는 중입니다.';
}

// Path: progressPage
class _Translations$progressPage$ko extends Translations$progressPage$en {
  _Translations$progressPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get received => '파일 받기 완료';
  @override
  String get sent => '파일 보내기 완료';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    n,
    one: '파일 ${n}개',
    other: '파일 ${n}개',
  );
  @override
  String get retry => '다시 시도';
  @override
  String get titleSending => '파일 보내는 중';
  @override
  String get titleReceiving => '파일 받는 중';
  @override
  String get savedToGallery => '갤러리에 저장했습니다.';
  @override
  late final _Translations$progressPage$total$ko total = _Translations$progressPage$total$ko._(_root);
  @override
  late final _Translations$progressPage$remainingTime$ko remainingTime = _Translations$progressPage$remainingTime$ko._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$ko extends Translations$webSharePage$en {
  _Translations$webSharePage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '링크로 공유';
  @override
  String get loading => '다운로드 링크 준비 중';
  @override
  String get stopping => '링크 공유 중지 중';
  @override
  String get error => '다운로드 링크를 준비하지 못했습니다';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    n,
    one: '브라우저에서 이 링크를 여세요',
    other: '브라우저에서 다음 링크 중 하나를 여세요',
  );
  @override
  String get requests => '요청';
  @override
  String get noRequests => '아직 요청이 없습니다.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => '요청 자동 수락';
  @override
  String get requirePin => 'PIN 요구';
  @override
  String pinHint({required Object pin}) => 'PIN은 ‘${pin}’입니다';
  @override
  String get encryptionHint => 'Kaze는 자체 서명 인증서를 사용합니다. 브라우저에서 인증서 확인을 요청할 수 있습니다.';
  @override
  String pendingRequests({required Object n}) => '대기 중인 요청 ${n}건';
}

// Path: webReceivePage
class _Translations$webReceivePage$ko extends Translations$webReceivePage$en {
  _Translations$webReceivePage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '링크로 받기';
}

// Path: aboutPage
class _Translations$aboutPage$ko extends Translations$aboutPage$en {
  _Translations$aboutPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kaze 정보';
  @override
  List<String> get description => [
    'Kaze를 사용하면 같은 로컬 네트워크의 기기 간에 파일, 폴더, 텍스트를 주고받을 수 있습니다. 계정이나 인터넷 연결은 필요하지 않습니다.',
  ];
  @override
  String get author => '개발자';
  @override
  String get contributors => '기여자';
  @override
  String get packagers => '패키지 관리자';
  @override
  String get translators => '번역자';
  @override
  String get licenses => '오픈소스 라이선스';
  @override
  String get diagnostics => '진단 정보';
  @override
  String get project => 'GitHub에서 Kaze 보기';
  @override
  String get credits => 'LocalSend 기여자';
}

// Path: donationPage
class _Translations$donationPage$ko extends Translations$donationPage$en {
  _Translations$donationPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '기부';
  @override
  String get info => 'LocalSend는 광고없이 무료로 제공되는 오픈소스 프로젝트입니다. 앱이 마음에 드신다면 후원을 통해 프로젝트 개발을 지원해주세요.';
  @override
  String donate({required Object amount}) => '${amount} 기부하기';
  @override
  String get thanks => '진심으로 감사드립니다!';
  @override
  String get restore => '구매 복원';
}

// Path: diagnostics
class _Translations$diagnostics$ko extends Translations$diagnostics$en {
  _Translations$diagnostics$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => '디버그 모드';
  @override
  String get portableMode => '포터블 모드';
  @override
  String get executable => '실행 파일 경로';
  @override
  String get workingDirectory => '작업 디렉터리';
  @override
  String get settingsPath => '설정 파일';
  @override
  String get arguments => '실행 인수';
  @override
  String get discovery => '기기 검색';
  @override
  String get httpLogs => 'HTTP 로그';
  @override
  String get copyLogs => '모든 로그 복사';
  @override
  String get clearLogs => '로그 지우기';
  @override
  String get clearSettings => '설정 지우기';
  @override
  String get clearWarning => '환경설정, 즐겨찾기, 기록, 이 기기의 식별 정보가 삭제됩니다. 삭제 후 Kaze를 다시 시작하세요.';
  @override
  String get resetIdentity => '기기 식별 정보 재설정';
  @override
  String get resetWarning => 'Kaze가 이 기기의 식별 정보를 새로 만듭니다. 다른 기기에서 이 기기를 다시 인증해야 합니다.';
  @override
  String get fingerprint => '인증서 지문(SHA-256)';
  @override
  String get certificate => '인증서';
  @override
  String get publicKey => '공개 키';
}

// Path: changelogPage
class _Translations$changelogPage$ko extends Translations$changelogPage$en {
  _Translations$changelogPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => '변경 기록을 불러오지 못했습니다.';
  @override
  String get translation => '번역';
  @override
  String get mobile => '모바일';
  @override
  String get desktop => '데스크톱';
  @override
  String get breaking => '호환성 변경';
  @override
  String get other => '기타 변경 사항';
  @override
  String get fixes => '버그 수정';
  @override
  String get performance => '성능 개선';
  @override
  String get security => '보안';
  @override
  String get features => '새 기능';
  @override
  String get title => '변경 기록';
  @override
  String get preview => 'Kaze 미리보기';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      '파일 탐색기에서 다음에 받을 파일을 저장할 폴더를 선택하세요.',
      'Android 앱에서 공유하거나 Kaze에서 파일을 골라 여러 기기에 한꺼번에 보낼 수 있습니다.',
      '보내는 곳과 저장 위치에서 모두 지원하는 경우 Kaze는 파일의 원래 수정 시간을 유지합니다.',
    ],
    '0.1.0-beta.1': [
      '즐겨찾는 기기는 오프라인일 때도 표시됩니다. 선택한 기기 중 온라인인 기기에만 파일을 보냅니다.',
      'IP 주소로 연결할 때 별표를 선택하면 기기를 확인하고 즐겨찾기에 추가할 수 있습니다.',
      '휴대전화나 태블릿에서 받는 기기 이름 옆의 화살표를 누르면 선택한 파일은 그대로 두고 기기를 바꿀 수 있습니다.',
      '공유한 파일 중 열 수 없는 파일이 있으면 Kaze가 알려 줍니다. 나머지 파일은 그대로 보낼 수 있습니다.',
    ],
    '0.1.0-alpha.8': [
      '휴대전화 상단의 기기 아이콘을 눌러 네트워크 정보를 보거나 수신을 켜고 끌 수 있습니다.',
      '양쪽 기기에서 상대 기기의 세부 정보를 열고 ‘클립보드 동기화’를 켜세요. ‘클립보드’로 텍스트나 지원되는 파일을 보내면 상대 기기에서 붙여넣을 수 있습니다. 복사만 하면 전송되지 않습니다.',
      'Windows 수신 메뉴에서 다음에 받을 파일의 저장 폴더를 확인하거나 지정을 취소할 수 있습니다. 기본 폴더는 그대로 유지됩니다.',
      '전송을 취소했거나 일부 파일만 도착한 경우에도 전송 기록을 열어 어떤 파일이 도착했는지 확인할 수 있습니다.',
      '전송에 실패하면 Kaze가 발생한 문제와 해결 방법을 안내합니다.',
      'Windows, macOS 또는 Linux용 독립 실행형 Kaze CLI를 내려받아 터미널에서 파일, 폴더, 텍스트를 보내세요.',
    ],
    '0.1.0-alpha.7': [
      '태블릿의 한 열 보기에서는 기기 목록 위에서 파일과 미디어를 선택합니다. 새로 발견한 기기는 그 아래에 표시됩니다.',
      '두 열 보기에서는 기기 행을 눌러 선택하세요. 별표로 즐겨찾기를 관리하고 정보 버튼으로 세부 정보를 확인할 수 있습니다.',
      '태블릿의 두 열 보기에서 기기를 선택하지 않고 ‘보내기’를 누르면 받는 기기를 한 대 이상 선택할 수 있습니다. 선택 창을 닫아도 보낼 항목은 유지됩니다.',
      '즐겨찾기를 열어 둔 채 태블릿을 회전해도 선택한 파일과 받는 기기가 유지됩니다.',
    ],
    '0.1.0-alpha.6': [
      '컴퓨터에서 ‘보내기’를 클릭하면 받는 기기를 여러 대 선택할 수 있습니다. 선택된 기기가 있으면 즉시 보내고 다음 전송을 위해 선택을 기억합니다.',
      '컴퓨터에서 기기 행을 클릭해 선택할 수 있습니다. 별표나 정보 버튼을 눌러도 선택이 바뀌지 않습니다.',
      '기기 세부 정보, 전송 기록, 설정에 같은 화면 전환 효과를 적용하고 시스템의 동작 줄이기 설정을 따릅니다.',
      '파일별 전송 진행 상황을 확인하세요. 결과를 닫아도 아직 보내지 않은 항목은 그대로 남습니다.',
      '전송 기록에서 전송 건을 열어 파일을 확인할 수 있습니다. 일괄 전송 번호가 없는 이전 수신 기록은 따로 표시됩니다.',
      'Android의 시스템 다운로드 폴더에 받은 파일을 저장할 수 있습니다. 갤러리에서 공유한 사진은 가능한 경우 원래 수정 시간을 유지합니다.',
      '공유 링크에서 원하는 파일만 내려받거나 전체를 ZIP 파일로 내려받을 수 있습니다.',
      '기기에 맞는 Android APK를 선택하면 업데이트 다운로드 용량을 줄일 수 있습니다.',
    ],
    '0.1.0-alpha.5': [
      '컴퓨터와 휴대전화에 새 다람쥐 아이콘이 표시됩니다.',
      '라이트 및 다크 모드에서 밤색 테마를 사용해 보세요. 설정 → 색상에서 Kaze를 선택하면 됩니다.',
      'Android의 테마 아이콘, 빠른 설정, 전송 알림에도 다람쥐 아이콘이 표시됩니다.',
      'macOS에서 전송 결과를 닫거나 새 전송을 시작하면 Dock 아이콘에서 이전 결과가 사라집니다.',
    ],
    '0.1.0-alpha.4': [
      '휴대전화를 가로로 돌리면 파일과 근처 기기가 나란히 표시됩니다. 파일 목록을 스크롤해도 보내기 버튼을 누를 수 있습니다.',
      '태블릿을 회전하거나 분할 화면의 크기를 바꿔도 선택한 파일과 기기가 유지됩니다. 창이 넓으면 두 열로 표시됩니다.',
      'Android에서 공유한 사진의 미리보기가 백그라운드에서 로드되는 동안에도 사진 목록을 스크롤할 수 있습니다.',
      '공유 창을 닫을 때 다른 기기나 빈 Kaze 화면이 잠깐 나타나던 문제를 수정했습니다.',
      '받는 파일을 확인할 때 긴 파일 이름도 한 줄에 표시됩니다.',
    ],
    '0.1.0-alpha.3': [
      '전송 화면에서 진행 상황을 확인하고 기기 행에서 저장 폴더를 열 수 있습니다.',
      '받은 파일, 메시지, 링크를 전송 화면에서 확인할 수 있습니다. 확인을 마치면 이전에 선택한 항목이 다시 표시됩니다.',
      '다른 Android 앱에서 공유하면 Kaze 공유 창 뒤에 원래 앱이 그대로 표시됩니다.',
      'Windows 파일 탐색기의 ‘보내기’ 메뉴에 Kaze가 추가되었습니다.',
    ],
    '0.1.0-alpha.2': [
      '컴퓨터에서 창 크기를 조절하거나 최대화하고 복원해도 근처 기기와 선택한 파일은 나란히 표시됩니다.',
      '설정에서 ‘창 크기와 위치 기억’을 켜면 Kaze가 마지막으로 사용한 일반 창 크기로 다시 열립니다.',
    ],
    '0.1.0-alpha.1': [
      '컴퓨터에서 파일을 보내거나 다음에 받을 파일의 저장 폴더를 지정할 수 있습니다.',
      '휴대전화 앱에서 공유한 항목을 확인하고 받는 기기를 한 대 이상 선택하세요.',
      '보내는 곳과 저장 위치에서 모두 지원하면 파일의 원래 수정 시간을 유지합니다.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$ko extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => '${version} 버전의 새 기능';
  @override
  late final _Translations$whatsNewPage$changes$ko changes = _Translations$whatsNewPage$changes$ko._(_root);
}

// Path: dialogs
class _Translations$dialogs$ko extends Translations$dialogs$en {
  _Translations$dialogs$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$ko addFile = _Translations$dialogs$addFile$ko._(_root);
  @override
  late final _Translations$dialogs$openFile$ko openFile = _Translations$dialogs$openFile$ko._(_root);
  @override
  late final _Translations$dialogs$addressInput$ko addressInput = _Translations$dialogs$addressInput$ko._(_root);
  @override
  late final _Translations$dialogs$cancelSession$ko cancelSession = _Translations$dialogs$cancelSession$ko._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$ko cannotOpenFile = _Translations$dialogs$cannotOpenFile$ko._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$ko encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$ko._(_root);
  @override
  late final _Translations$dialogs$errorDialog$ko errorDialog = _Translations$dialogs$errorDialog$ko._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$ko favoriteDialog = _Translations$dialogs$favoriteDialog$ko._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$ko favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$ko._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$ko favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$ko._(_root);
  @override
  late final _Translations$dialogs$fileInfo$ko fileInfo = _Translations$dialogs$fileInfo$ko._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$ko fileNameInput = _Translations$dialogs$fileNameInput$ko._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$ko historyClearDialog = _Translations$dialogs$historyClearDialog$ko._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$ko localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$ko._(_root);
  @override
  late final _Translations$dialogs$messageInput$ko messageInput = _Translations$dialogs$messageInput$ko._(_root);
  @override
  late final _Translations$dialogs$noFiles$ko noFiles = _Translations$dialogs$noFiles$ko._(_root);
  @override
  late final _Translations$dialogs$noPermission$ko noPermission = _Translations$dialogs$noPermission$ko._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$ko notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$ko._(_root);
  @override
  late final _Translations$dialogs$qr$ko qr = _Translations$dialogs$qr$ko._(_root);
  @override
  late final _Translations$dialogs$quickActions$ko quickActions = _Translations$dialogs$quickActions$ko._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$ko quickSaveNotice = _Translations$dialogs$quickSaveNotice$ko._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$ko quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$ko._(_root);
  @override
  late final _Translations$dialogs$pin$ko pin = _Translations$dialogs$pin$ko._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$ko sendModeHelp = _Translations$dialogs$sendModeHelp$ko._(_root);
  @override
  late final _Translations$dialogs$zoom$ko zoom = _Translations$dialogs$zoom$ko._(_root);
}

// Path: sanitization
class _Translations$sanitization$ko extends Translations$sanitization$en {
  _Translations$sanitization$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get empty => '파일 이름은 비워 둘 수 없습니다';
  @override
  String get invalid => '파일 이름에 잘못된 문자가 포함되어 있습니다';
}

// Path: tray
class _Translations$tray$ko extends Translations$tray$en {
  _Translations$tray$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Kaze 종료';
  @override
  String get closeWindows => '종료';
}

// Path: web
class _Translations$web$ko extends Translations$web$en {
  _Translations$web$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'PIN 입력';
  @override
  String get invalidPin => '잘못된 PIN';
  @override
  String get tooManyAttempts => '시도 횟수 초과';
  @override
  String get rejected => '거부됨';
  @override
  String get files => '파일';
  @override
  String get fileName => '파일 이름';
  @override
  String get size => '크기';
}

// Path: assetPicker
class _Translations$assetPicker$ko extends Translations$assetPicker$en {
  _Translations$assetPicker$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => '확인';
  @override
  String get cancel => '취소';
  @override
  String get edit => '편집';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => '불러오기 실패';
  @override
  String get original => '원본';
  @override
  String get preview => '미리보기';
  @override
  String get select => '선택';
  @override
  String get emptyList => '목록이 비어 있습니다';
  @override
  String get unSupportedAssetType => '지원하지 않는 파일 유형입니다.';
  @override
  String get unableToAccessAll => '기기의 모든 파일에 접근할 수 없습니다.';
  @override
  String get viewingLimitedAssetsTip => '앱에서 접근할 수 있는 파일과 앨범만 볼 수 있습니다.';
  @override
  String get changeAccessibleLimitedAssets => '접근할 수 있는 파일 변경';
  @override
  String get accessAllTip => '앱이 일부 파일에만 접근할 수 있습니다. 기기의 모든 미디어를 사용하려면 시스템 설정에서 전체 접근을 허용하세요.';
  @override
  String get goToSystemSettings => '설정으로 이동';
  @override
  String get accessLimitedAssets => '제한된 접근으로 계속하기';
  @override
  String get accessiblePathName => '접근 가능한 파일';
  @override
  String get sTypeAudioLabel => '오디오';
  @override
  String get sTypeImageLabel => '이미지';
  @override
  String get sTypeVideoLabel => '비디오';
  @override
  String get sTypeOtherLabel => '기타 미디어';
  @override
  String get sActionPlayHint => '재생';
  @override
  String get sActionPreviewHint => '미리보기';
  @override
  String get sActionSelectHint => '선택';
  @override
  String get sActionSwitchPathLabel => '경로 변경';
  @override
  String get sActionUseCameraHint => '카메라 사용';
  @override
  String get sNameDurationLabel => '길이';
  @override
  String get sUnitAssetCountLabel => '개수';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$ko extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => '포트:';
  @override
  String get alias => '기기 이름:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$ko extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get off => '매번 묻기';
  @override
  String get favorites => '즐겨찾는 기기만';
  @override
  String get on => '모든 기기';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$ko extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => '보낼 항목 선택';
  @override
  String get contentHint => '파일, 폴더, 사진 또는 텍스트';
  @override
  String get receiverOff => '수신 꺼짐';
  @override
  String get stoppingReceiver => '수신을 중지하는 중';
  @override
  String get receiverInUse => '전송과 공유가 끝나면 수신 설정을 변경할 수 있습니다.';
  @override
  String get receiverChanged => '수신 상태가 변경되었습니다. 상태를 확인하고 다시 시도하세요.';
  @override
  String get receiverStopFailed => '수신이 중지됐는지 확인할 수 없습니다.';
  @override
  String selected({required Object n}) => '${n}개 선택';
  @override
  String get clear => '지우기';
  @override
  String get cleared => '선택을 해제했습니다';
  @override
  String get undo => '실행 취소';
  @override
  String get newDevice => '기기 추가';
  @override
  String get to => '받는 기기';
  @override
  String several({required Object n}) => '기기 ${n}대에 보내기';
  @override
  String get link => '링크';
  @override
  String get browse => '파일 찾기';
  @override
  String get browseHint => '시스템 파일 선택기에서 여러 파일 선택';
  @override
  String get folder => '폴더 선택';
  @override
  String get folderHint => '하위 폴더의 파일도 포함';
  @override
  String get emptyFolder => '이 폴더에 보낼 파일이 없습니다.';
  @override
  String get receive => '파일을 받으시겠습니까?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$ko extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get pending => '보낼 항목';
  @override
  String get empty => '선택한 항목이 없습니다';
  @override
  String pasteHint({required Object shortcut}) => '${shortcut} 키로 파일, 이미지 또는 텍스트 붙여넣기';
  @override
  String get remove => '선택 항목에서 제외';
  @override
  String get clear => '선택 해제';
  @override
  String get title => '선택';
  @override
  String files({required Object files}) => '${files}개 선택';
  @override
  String size({required Object size}) => '크기: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$ko extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get camera => '카메라';
  @override
  String get albums => '앨범';
  @override
  String get images => '이미지';
  @override
  String get audio => '오디오';
  @override
  String get videos => '동영상';
  @override
  String get otherFiles => '기타 파일';
  @override
  String get file => '파일';
  @override
  String get folder => '폴더';
  @override
  String get media => '미디어';
  @override
  String get text => '텍스트';
  @override
  String get app => '앱';
  @override
  String get clipboard => '클립보드';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$ko extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get single => '기기 한 대에 보내기';
  @override
  String get multiple => '여러 기기에 보내기';
  @override
  String get link => '링크로 공유';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$ko extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '일반';
  @override
  String get brightness => '테마';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$ko brightnessOptions = _Translations$settingsTab$general$brightnessOptions$ko._(
    _root,
  );
  @override
  String get color => '색상';
  @override
  late final _Translations$settingsTab$general$colorOptions$ko colorOptions = _Translations$settingsTab$general$colorOptions$ko._(_root);
  @override
  String get language => '언어';
  @override
  late final _Translations$settingsTab$general$languageOptions$ko languageOptions = _Translations$settingsTab$general$languageOptions$ko._(_root);
  @override
  String get saveWindowPlacement => '종료할 때 창 위치 저장';
  @override
  String get saveWindowPlacementWindows => '창 크기와 위치 기억';
  @override
  String get alwaysOnTop => '항상 위에 표시';
  @override
  String get alwaysOnTopUnavailable => 'Wayland에서는 지원되지 않음';
  @override
  String get minimizeToTray => '창을 닫으면 시스템 트레이 또는 메뉴 막대로 최소화';
  @override
  String get launchAtStartup => '로그인 시 자동으로 시작';
  @override
  String get launchMinimized => '자동 시작 시 창 숨기기';
  @override
  String get showInContextMenu => '파일 탐색기 메뉴에 Kaze 표시';
  @override
  String get contextMenuHint => '파일을 마우스 오른쪽 버튼으로 클릭하고 보내기 → Kaze를 선택하세요. 폴더의 빈 곳을 마우스 오른쪽 버튼으로 클릭하면 그 폴더에 파일을 받을 수 있습니다.';
  @override
  String get softwareRendering => '소프트웨어 렌더링';
  @override
  String get softwareRenderingDescription => '창이 빈 화면으로 남거나, 깨지거나, 시작 시 닫히는 경우 사용하세요. 재시작 후 적용됩니다.';
  @override
  String get animations => '애니메이션';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$ko extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '받기';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => '전송 완료 시 자동으로 닫기';
  @override
  String get destination => '저장 위치';
  @override
  String get downloads => '다운로드';
  @override
  String get saveToGallery => '갤러리에 미디어 저장';
  @override
  String get saveToHistory => '전송 기록 저장';
  @override
  String get verifyChecksums => '파일을 받을 때 체크섬 검증';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$ko extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '보내기';
  @override
  String get shareViaLinkAutoAccept => '링크 공유 요청 자동 수락';
  @override
  String get createChecksums => '파일을 보낼 때 체크섬 생성';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$ko extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '네트워크';
  @override
  String get needRestart => '변경 사항을 적용하려면 수신 기능을 다시 시작하세요';
  @override
  String get server => '파일 수신';
  @override
  String get alias => '기기 이름';
  @override
  String get deviceType => '기기 유형';
  @override
  late final _Translations$settingsTab$network$deviceTypes$ko deviceTypes = _Translations$settingsTab$network$deviceTypes$ko._(_root);
  @override
  String get deviceModel => '기기 모델';
  @override
  String get port => '포트';
  @override
  String get network => '네트워크';
  @override
  late final _Translations$settingsTab$network$networkOptions$ko networkOptions = _Translations$settingsTab$network$networkOptions$ko._(_root);
  @override
  String get discoveryTimeout => '검색 제한 시간(ms)';
  @override
  String get invalidTimeout => '밀리초 단위로 1 이상의 정수를 입력하세요.';
  @override
  String get useSystemName => '시스템 이름 사용';
  @override
  String get generateRandomAlias => '기기 이름 생성';
  @override
  String portWarning({required Object defaultPort}) => '포트를 변경하면 다른 기기에서 이 기기를 찾지 못할 수 있습니다. 기본값은 ${defaultPort}입니다.';
  @override
  String get encryption => '암호화';
  @override
  String get multicastGroup => '멀티캐스트';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) => '멀티캐스트 주소를 변경하면 다른 기기에서 이 기기를 찾지 못할 수 있습니다. 기본값은 ${defaultMulticast}입니다.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$ko extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '기타';
  @override
  String get support => 'LocalSend 후원하기';
  @override
  String get donate => '기부';
  @override
  String get privacyPolicy => '개인정보 처리 방침';
  @override
  String get termsOfUse => '이용 약관';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$ko extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get failed => '작업을 완료하지 못했습니다. 권한을 확인하거나 방화벽 설정을 직접 검토하세요.';
  @override
  String confirm({required Object port}) => '모든 네트워크 프로필에서 ${port} 포트로 들어오는 TCP 및 UDP 연결을 허용합니다. Windows에서 관리자 권한을 요청합니다.';
  @override
  String get preview => '방화벽 명령 검토';
  @override
  String get symptom => '보낼 수 있지만 받을 수 없음';
  @override
  String solution({required Object port}) => '방화벽이 Kaze에서 ${port} 포트로 들어오는 TCP 및 UDP 연결을 받도록 허용하는지 확인하세요.';
  @override
  String get openFirewall => '방화벽 설정 열기';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$ko extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '기기를 찾을 수 없음';
  @override
  String get solution => '두 기기를 같은 로컬 네트워크에 연결한 후 포트, 멀티캐스트 주소, 암호화 설정을 비교하세요. 기기 목록에서 IP 주소로 직접 연결할 수도 있습니다.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$ko extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => '어느 쪽에서도 연결할 수 없음';
  @override
  String get solution => '두 기기 모두 수신이 켜져 있는지 확인하세요. 일부 게스트 네트워크는 기기 간 통신을 차단합니다. 기기 간 통신이 가능한 네트워크를 이용하세요.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$ko extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get open => '파일 열기';
  @override
  String get showInFolder => '폴더에서 보기';
  @override
  String get info => '정보';
  @override
  String get deleteFromHistory => '기록에서 삭제';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$ko extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get name => '이름';
  @override
  String get version => '버전';
  @override
  String protocol({required Object version}) => '프로토콜 v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$ko extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '연결 세부 정보';
  @override
  String get copy => '주소와 포트 복사';
  @override
  String get encrypted => '암호화된 연결';
  @override
  String get unencrypted => '암호화되지 않은 연결';
  @override
  String get mixed => '일부 주소는 암호화되지 않음';
  @override
  String get unavailable => '사용 가능한 로컬 주소가 없습니다';
  @override
  String get you => '이 기기';
  @override
  String get outgoing => '이 기기에서';
  @override
  String get incoming => '상대 기기에서';
  @override
  String get unreachable => '어떤 주소에도 연결하지 못했습니다';
  @override
  String get works => '연결 가능';
  @override
  String get notTested => '테스트 전';
  @override
  String get failed => '실패';
  @override
  String get notSeen => '감지되지 않음';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$ko extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '연결 기록';
  @override
  String get empty => '아직 연결 기록이 없습니다.';
  @override
  String get refresh => '기록 새로고침';
  @override
  String get copy => '연결 기록 복사';
  @override
  String outbound({required Object protocol, required Object host}) => '${protocol} 연결 성공(${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) => '${protocol} 연결 실패(${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => '상대 기기가 ${protocol}로 연결함(${host})';
  @override
  String multicastInbound({required Object host}) => '멀티캐스트 알림 수신(${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$ko extends Translations$progressPage$total$en {
  _Translations$progressPage$total$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$ko title = _Translations$progressPage$total$title$ko._(_root);
  @override
  String count({required Object curr, required Object n}) => '파일: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => '크기: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => '속도: ${speed}/초';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$ko extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    m,
    other: '${m}분',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(
    h,
    other: '${h}시간',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$ko extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$ko v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$ko._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$ko extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '선택 파일 추가';
  @override
  String get content => '어떤 파일을 추가할까요?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$ko extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '파일 열기';
  @override
  String get content => '받은 파일을 여시겠습니까?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$ko extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '기기에 연결';
  @override
  String get hashtag => '해시태그';
  @override
  String get ip => 'IP 주소';
  @override
  String get recentlyUsed => '최근 사용된 주소: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$ko extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '전송을 중지할까요?';
  @override
  String get content => '전송이 끝나지 않은 파일은 다시 보내야 합니다.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$ko extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '열 수 없는 파일';
  @override
  String content({required Object file}) => '‘${file}’ 파일이 이동 또는 삭제되었거나 이름이 바뀌었는지 확인하세요.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$ko extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '암호화 비활성화';
  @override
  String get content => '암호화를 끄면 암호화되지 않은 HTTP로 전송합니다.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$ko extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$ko extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '즐겨찾기';
  @override
  String get noFavorites => '즐겨찾기한 기기가 없습니다.';
  @override
  String get addFavorite => '추가';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$ko extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '즐겨찾기에서 제외';
  @override
  String content({required Object name}) => '즐겨찾기에서 ‘${name}’ 기기를 제외할까요?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$ko extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => '이미 즐겨찾기에 있는 기기입니다. 저장하면 세부 정보가 업데이트됩니다.';
  @override
  String get titleAdd => '즐겨찾기 추가';
  @override
  String get titleEdit => '즐겨찾기 편집';
  @override
  String get name => '기기 이름';
  @override
  String get auto => '(자동)';
  @override
  String get ip => 'IP 주소';
  @override
  String get port => '포트';
  @override
  String get invalidPort => '1에서 65535 사이의 정수를 입력하세요.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$ko extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '파일 정보';
  @override
  String get fileName => '파일 이름:';
  @override
  String get path => '경로:';
  @override
  String get size => '크기:';
  @override
  String get sender => '보낸 사람:';
  @override
  String get time => '시간:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$ko extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '파일 이름 바꾸기';
  @override
  String original({required Object original}) => '기존 이름: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$ko extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '기록 삭제';
  @override
  String get content => '전송 기록을 모두 삭제할까요?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$ko extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => '설정을 열지 못했습니다. 설정에서 Kaze의 권한을 직접 확인하세요.';
  @override
  String get title => '로컬 네트워크 접근 허용';
  @override
  String get description => '근처 기기를 찾고 파일을 전송하려면 시스템 설정에서 Kaze의 로컬 네트워크 접근을 허용하세요.';
  @override
  String get gotoSettings => '설정 열기';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$ko extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '메시지 입력';
  @override
  String get multiline => '여러 줄';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$ko extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '선택된 파일 없음';
  @override
  String get content => '파일을 하나 이상 선택하세요.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$ko extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '권한 없음';
  @override
  String get content => '접근이 거부되었습니다. 설정에서 Kaze의 권한을 확인하세요.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$ko extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '사용 불가';
  @override
  String get content => '해당 기능은 다음 플랫폼에서만 사용할 수 있습니다:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$ko extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR 코드';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$ko extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '파일 이름 일괄 변경';
  @override
  String get counter => '일련번호';
  @override
  String get prefix => '이름 앞에 붙일 문자';
  @override
  String get padZero => '앞에 0 채우기';
  @override
  String get sortBeforeCount => '먼저 이름순으로 정렬';
  @override
  String get random => '무작위';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$ko extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => '이 네트워크의 누구나 승인 없이 이 기기로 파일을 보낼 수 있습니다.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$ko extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze가 즐겨찾기에 있는 기기에서 보낸 파일을 자동으로 받습니다.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$ko extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => '다운로드 링크를 열려면 이 PIN이 필요합니다.';
  @override
  String get receiveHint => '이 기기에 파일을 보내려면 보내는 사람이 이 PIN을 입력해야 합니다.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'PIN이 올바르지 않습니다. 다시 입력하세요.';
  @override
  String get setTitle => 'PIN 설정';
  @override
  String get title => 'PIN 입력';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$ko extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '전송 모드';
  @override
  String get single => '기기 한 대로 보내고 전송이 끝나면 선택을 해제합니다.';
  @override
  String get multiple => '선택한 항목을 그대로 두고 다른 기기에도 보낼 수 있습니다.';
  @override
  String get link => '같은 네트워크에 있는 사람이 브라우저에서 선택한 파일을 내려받을 수 있도록 링크를 공유합니다.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$ko extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get title => '링크 확대';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$ko extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get system => '시스템';
  @override
  String get dark => '다크';
  @override
  String get light => '라이트';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$ko extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get system => '시스템';
  @override
  String get oled => 'OLED';
  @override
  String get custom => '사용자 지정';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$ko extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get system => '시스템';
  @override
  String get search => '언어 검색';
  @override
  String get noResults => '일치하는 언어가 없습니다';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$ko extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => '모바일';
  @override
  String get desktop => '컴퓨터';
  @override
  String get web => '브라우저';
  @override
  String get headless => '명령줄';
  @override
  String get server => '서버';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$ko extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String get all => '전체 허용';
  @override
  String get filtered => '일부 제외';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$ko extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => '전체 진행 상황(${time})';
  @override
  String get finishedError => '오류가 발생해 종료됨';
  @override
  String get canceledSender => '보낸 사람이 취소함';
  @override
  String get canceledReceiver => '받는 사람이 취소함';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$ko extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$ko._(TranslationsKo root) : this._root = root, super.internal(root);

  final TranslationsKo _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    '암호화가 더 이상 전송을 느리게 하지 않습니다. 이 기기에서 이전에 암호화를 끈 경우 다시 암호화를 켰습니다.',
    '이제 즐겨찾기한 기기의 요청을 자동으로 수락합니다. 기본적으로 켜져 있으며 설정에서 끌 수 있습니다.',
    'Android에서는 앱이 백그라운드로 전환되거나 화면이 꺼져도 전송을 계속합니다. iOS에서는 여전히 앱을 연 채로 유지해야 합니다.',
  ];
}
