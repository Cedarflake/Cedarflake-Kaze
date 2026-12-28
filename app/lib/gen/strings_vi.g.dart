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
class TranslationsVi extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsVi({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.vi,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <vi>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsVi _root = this; // ignore: unused_field

  @override
  TranslationsVi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsVi(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$vi safety = _Translations$safety$vi._(_root);
  @override
  late final _Translations$failures$vi failures = _Translations$failures$vi._(_root);
  @override
  late final _Translations$general$vi general = _Translations$general$vi._(_root);
  @override
  late final _Translations$receiveTab$vi receiveTab = _Translations$receiveTab$vi._(_root);
  @override
  late final _Translations$favoriteDevices$vi favoriteDevices = _Translations$favoriteDevices$vi._(_root);
  @override
  late final _Translations$sendTab$vi sendTab = _Translations$sendTab$vi._(_root);
  @override
  late final _Translations$settingsTab$vi settingsTab = _Translations$settingsTab$vi._(_root);
  @override
  late final _Translations$troubleshootPage$vi troubleshootPage = _Translations$troubleshootPage$vi._(_root);
  @override
  late final _Translations$networkInterfacesPage$vi networkInterfacesPage = _Translations$networkInterfacesPage$vi._(_root);
  @override
  late final _Translations$receiveHistoryPage$vi receiveHistoryPage = _Translations$receiveHistoryPage$vi._(_root);
  @override
  late final _Translations$apkPickerPage$vi apkPickerPage = _Translations$apkPickerPage$vi._(_root);
  @override
  late final _Translations$deviceDetailsPage$vi deviceDetailsPage = _Translations$deviceDetailsPage$vi._(_root);
  @override
  late final _Translations$verifyPage$vi verifyPage = _Translations$verifyPage$vi._(_root);
  @override
  late final _Translations$receivePage$vi receivePage = _Translations$receivePage$vi._(_root);
  @override
  late final _Translations$receiveOptionsPage$vi receiveOptionsPage = _Translations$receiveOptionsPage$vi._(_root);
  @override
  late final _Translations$sendPage$vi sendPage = _Translations$sendPage$vi._(_root);
  @override
  late final _Translations$progressPage$vi progressPage = _Translations$progressPage$vi._(_root);
  @override
  late final _Translations$webSharePage$vi webSharePage = _Translations$webSharePage$vi._(_root);
  @override
  late final _Translations$webReceivePage$vi webReceivePage = _Translations$webReceivePage$vi._(_root);
  @override
  late final _Translations$aboutPage$vi aboutPage = _Translations$aboutPage$vi._(_root);
  @override
  late final _Translations$donationPage$vi donationPage = _Translations$donationPage$vi._(_root);
  @override
  late final _Translations$diagnostics$vi diagnostics = _Translations$diagnostics$vi._(_root);
  @override
  late final _Translations$changelogPage$vi changelogPage = _Translations$changelogPage$vi._(_root);
  @override
  late final _Translations$whatsNewPage$vi whatsNewPage = _Translations$whatsNewPage$vi._(_root);
  @override
  late final _Translations$dialogs$vi dialogs = _Translations$dialogs$vi._(_root);
  @override
  late final _Translations$sanitization$vi sanitization = _Translations$sanitization$vi._(_root);
  @override
  late final _Translations$tray$vi tray = _Translations$tray$vi._(_root);
  @override
  late final _Translations$web$vi web = _Translations$web$vi._(_root);
  @override
  late final _Translations$assetPicker$vi assetPicker = _Translations$assetPicker$vi._(_root);
}

// Path: safety
class _Translations$safety$vi extends Translations$safety$en {
  _Translations$safety$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Thiết bị chưa được xác minh';
  @override
  String get review => 'Kiểm tra nguồn gửi trước khi nhận';
  @override
  String get manual => 'Mở bằng trình quản lý tập tin';
  @override
  String get manualHint => 'Kaze đã lưu tập tin này nhưng sẽ không tự mở. Hãy kiểm tra tên và nguồn gửi trước khi mở.';
}

// Path: failures
class _Translations$failures$vi extends Translations$failures$en {
  _Translations$failures$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Không cập nhật được lịch sử. Hãy thử lại.';
  @override
  String get deviceName => 'Không lấy được tên thiết bị. Hãy nhập tên hoặc tạo tên ngẫu nhiên.';
  @override
  String get setting => 'Không lưu được cài đặt này. Hãy thử lại.';
  @override
  String get pinLimit => 'Nhờ người nhận kiểm tra mã PIN và khởi động lại dịch vụ nhận tập tin trước khi bạn gửi lại.';
  @override
  String get clipboardRead => 'Không đọc được bộ nhớ tạm. Hãy sao chép lại rồi thử lại.';
  @override
  String get clipboardWrite => 'Không cập nhật được bộ nhớ tạm';
  @override
  String get clipboardWriteHint => 'Kaze đã nhận nội dung. Bạn có thể sao chép ngay trong lượt truyền.';
  @override
  String get clipboardRevoked => 'Đã tắt đồng bộ bộ nhớ tạm với thiết bị này. Hãy bắt đầu lượt truyền mới để gửi như bình thường.';
  @override
  String get clipboardMissing => 'Tập tin đã sao chép không còn khả dụng. Hãy sao chép lại.';
  @override
  String get unreachable => 'Không kết nối được với thiết bị nhận';
  @override
  String get unreachableHint => 'Kết nối cả hai thiết bị vào cùng một mạng. Mở Kaze trên thiết bị kia và bật chế độ nhận.';
  @override
  String get address => 'Không kết nối được với thiết bị này';
  @override
  String get addressHint => 'Kiểm tra địa chỉ và cổng, đồng thời đảm bảo thiết bị kia đã sẵn sàng nhận.';
  @override
  String get localAddress => 'Địa chỉ này thuộc về thiết bị bạn đang dùng';
  @override
  String get localAddressHint => 'Hãy nhập địa chỉ của thiết bị bạn muốn kết nối.';
  @override
  String get identity => 'Không xác minh được thiết bị';
  @override
  String get identityHint => 'Đối chiếu thông tin thiết bị với người bên kia rồi chọn lại thiết bị.';
  @override
  String get timeout => 'Đã hết thời gian chờ kết nối';
  @override
  String get timeoutHint => 'Kiểm tra kết nối mạng trên cả hai thiết bị rồi thử lại.';
  @override
  String get interrupted => 'Quá trình truyền bị gián đoạn';
  @override
  String get interruptedHint => 'Kiểm tra những tập tin đã nhận. Sau khi kết nối lại, người gửi có thể gửi lại những tập tin còn thiếu.';
  @override
  String get busy => 'Lượt truyền trước chưa kết thúc';
  @override
  String get busyHint => 'Vui lòng thử lại sau giây lát.';
  @override
  String get expired => 'Yêu cầu đã hết hạn';
  @override
  String get expiredHint => 'Hãy đề nghị bên gửi chuyển lại tập tin.';
  @override
  String get checksum => 'Xác minh tập tin thất bại';
  @override
  String get checksumHint => 'Dữ liệu nhận được không khớp với tập tin gốc. Hãy truyền lại.';
  @override
  String get storage => 'Không đủ dung lượng lưu trữ';
  @override
  String get storageHint => 'Giải phóng dung lượng hoặc chọn thư mục khác, sau đó đề nghị bên gửi chuyển lại những tập tin còn thiếu.';
  @override
  String get save => 'Không lưu được tập tin';
  @override
  String get saveHint => 'Kiểm tra thư mục đích và quyền ghi rồi nhờ người gửi thử lại.';
  @override
  String get unreadable => 'Không đọc được tập tin';
  @override
  String get unreadableHint => 'Kiểm tra xem tập tin có còn ở vị trí cũ không rồi chọn lại.';
  @override
  String get send => 'Gửi chưa xong';
  @override
  String get sendHint => 'Kiểm tra các tập tin đã chọn và thiết bị nhận rồi thử lại.';
  @override
  String get receive => 'Nhận chưa xong';
  @override
  String get receiveHint => 'Kiểm tra thư mục đích và mạng rồi nhờ người gửi thử lại.';
  @override
  String get notSent => 'Chưa gửi';
  @override
  String get notReceived => 'Chưa nhận';
  @override
  String get unconfirmed => 'Không xác nhận được kết quả nhận';
  @override
  String get unconfirmedHint => 'Kiểm tra tập tin trên thiết bị nhận trước khi gửi lại.';
  @override
  String get startup => 'Không khởi động được Kaze';
  @override
  String get startupHint => 'Đóng Kaze rồi mở lại.';
  @override
  String get receiver => 'Không bật được chế độ nhận. Kiểm tra cài đặt mạng và cổng rồi thử lại.';
  @override
  String get folder => 'Không mở được thư mục. Kiểm tra xem thư mục có còn ở vị trí cũ không.';
  @override
  String get gallery => 'Không mở được thư viện ảnh. Hãy mở ứng dụng thư viện ảnh của thiết bị để xem nội dung đã lưu.';
  @override
  String get destination => 'Không lưu được vào thư mục này. Hãy chọn thư mục khác.';
  @override
  String get copy => 'Không sao chép được vào bộ nhớ tạm. Hãy thử lại.';
  @override
  String get openLink => 'Không mở được liên kết. Kiểm tra địa chỉ hoặc sao chép liên kết vào trình duyệt.';
  @override
  String get logs => 'Không tải được lịch sử kết nối';
  @override
  String get refreshLogs => 'Không làm mới được. Vẫn đang hiển thị các bản ghi trước đó.';
  @override
  String get shareLink => 'Kiểm tra mạng và đảm bảo đã bật chế độ nhận rồi thử lại.';
  @override
  String get share => 'Không chia sẻ được các mục này. Hãy chọn lại tập tin hoặc thiết bị.';
  @override
  String get favorite => 'Không cập nhật được mục yêu thích. Hãy thử lại.';
  @override
  String get nickname => 'Không lưu được biệt danh. Hãy thử lại.';
  @override
  String get summary => 'Quá trình truyền chưa hoàn tất';
}

// Path: general
class _Translations$general$vi extends Translations$general$en {
  _Translations$general$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Đồng ý';
  @override
  String get accepted => 'Đã đồng ý';
  @override
  String get add => 'Thêm';
  @override
  String get advanced => 'Nâng cao';
  @override
  String get cancel => 'Hủy';
  @override
  String get close => 'Đóng';
  @override
  String get confirm => 'Xác nhận';
  @override
  String get continueStr => 'Tiếp tục';
  @override
  String get copy => 'Sao chép';
  @override
  String get copiedToClipboard => 'Đã sao chép vào bộ nhớ tạm';
  @override
  String get decline => 'Từ chối';
  @override
  String get done => 'Hoàn thành';
  @override
  String get delete => 'Xoá';
  @override
  String get edit => 'Sửa';
  @override
  String get error => 'Lỗi';
  @override
  String get example => 'Ví dụ';
  @override
  String get files => 'Tập tin';
  @override
  String get finished => 'Đã xong';
  @override
  String get hide => 'Ẩn';
  @override
  String get off => 'Tắt';
  @override
  String get offline => 'Ngoại tuyến';
  @override
  String get on => 'Bật';
  @override
  String get online => 'Trực tuyến';
  @override
  String get open => 'Mở';
  @override
  String get queue => 'Hàng chờ';
  @override
  String get quickSave => 'Tự động lưu';
  @override
  String get quickSaveFromFavorites => 'Tự động lưu từ thiết bị yêu thích';
  @override
  String get renamed => 'Đã đổi tên';
  @override
  String get reset => 'Hoàn tác thay đổi';
  @override
  String get restart => 'Khởi động lại';
  @override
  String get settings => 'Cài đặt';
  @override
  String get skipped => 'Đã bỏ qua';
  @override
  String get start => 'Bắt đầu';
  @override
  String get stop => 'Dừng';
  @override
  String get save => 'Lưu';
  @override
  String get unchanged => 'Chưa thay đổi';
  @override
  String get unknown => 'Không rõ';
  @override
  String get noItemInClipboard => 'Không có gì trong bộ nhớ tạm.';
}

// Path: receiveTab
class _Translations$receiveTab$vi extends Translations$receiveTab$en {
  _Translations$receiveTab$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nhận';
  @override
  late final _Translations$receiveTab$infoBox$vi infoBox = _Translations$receiveTab$infoBox$vi._(_root);
  @override
  late final _Translations$receiveTab$quickSave$vi quickSave = _Translations$receiveTab$quickSave$vi._(_root);
  @override
  String get link => 'Nhận qua liên kết';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$vi extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Yêu thích';
  @override
  String get other => 'Thiết bị khác';
  @override
  String get missing => 'Không tìm thấy';
  @override
  String offlineGroup({required Object n}) => 'Thiết bị yêu thích chưa tìm thấy (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Không thể kết nối với ${n} thiết bị';
  @override
  String get reconnect => 'Kết nối lại';
  @override
  String get refresh => 'Tìm lại các thiết bị yêu thích chưa tìm thấy';
  @override
  String get remembered => 'Thiết bị sẽ được chọn lại khi kết nối được khôi phục';
  @override
  String get connect => 'Kết nối';
  @override
  String get save => 'Cũng thêm vào yêu thích';
  @override
  String get update => 'Cập nhật và chọn';
  @override
  String get removeFavorite => 'Bỏ khỏi mục yêu thích';
  @override
  String get ipRequired => 'Nhập địa chỉ IP.';
  @override
  String get sticky => 'Khi kết nối lại, Kaze vẫn kiểm tra danh tính thiết bị gốc dù bạn đã đổi địa chỉ.';
  @override
  String get fullAddress => 'Nhập đầy đủ địa chỉ IP';
  @override
  String get shortAddress => 'Chỉ nhập nhóm số cuối của IP';
  @override
  String get editAddress => 'Sửa địa chỉ';
  @override
  String get saveAndSelect => 'Lưu và chọn';
  @override
  String get check => 'Kiểm tra thiết bị';
  @override
  String get checkHint => 'Kiểm tra tên và địa chỉ thiết bị trước khi thêm vào mục yêu thích.';
  @override
  String get updateHint => 'Thiết bị này đã có trong mục yêu thích. Khi bạn cập nhật địa chỉ, biệt danh sẽ được giữ nguyên.';
}

// Path: sendTab
class _Translations$sendTab$vi extends Translations$sendTab$en {
  _Translations$sendTab$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Không đủ dung lượng để thêm các mục này. Hãy giải phóng dung lượng trên thiết bị rồi thử lại.';
  @override
  String get readFailed => 'Không đọc được các mục đã chọn. Kiểm tra xem chúng còn khả dụng không rồi chọn lại.';
  @override
  String get mediaFailed => 'Không mở được thư viện ảnh. Hãy thử lại hoặc chọn tập tin.';
  @override
  late final _Translations$sendTab$mobile$vi mobile = _Translations$sendTab$mobile$vi._(_root);
  @override
  String get ready => 'Sẵn sàng nhận';
  @override
  String get startingReceiver => 'Đang chuẩn bị nhận';
  @override
  String get replaceContent => 'Chọn nội dung khác';
  @override
  String get dropToReplace => 'Thả để thay thế nội dung đã chọn';
  @override
  String get noDevices => 'Không có thiết bị lân cận';
  @override
  String get chooseDevice => 'Chọn thiết bị';
  @override
  String get connectByIp => 'Kết nối qua IP';
  @override
  String get preparingShare => 'Đang chuẩn bị nội dung chia sẻ';
  @override
  String get connecting => 'Đang kết nối với thiết bị';
  @override
  String get scanning => 'Đang tìm thiết bị lân cận…';
  @override
  String get discoveryHint => 'Mở Kaze trên cả hai thiết bị và kết nối vào cùng một mạng.';
  @override
  String sendTo({required Object device}) => 'Gửi đến ${device}';
  @override
  String get ipSuffix => 'Nhóm số cuối của IP';
  @override
  String get dropHere => 'Thả tập tin hoặc thư mục vào đây';
  @override
  String get selectFiles => 'Chọn tập tin';
  @override
  String get receiveHere => 'Nhận đợt tiếp theo tại đây';
  @override
  String get currentBatch => 'Vừa nhận';
  @override
  String get nextBatch => 'Đợt tiếp theo sẽ được lưu vào';
  @override
  String get restoreFolder => 'Dùng thư mục mặc định';
  @override
  String get invalidFolder => 'Chọn một thư mục có sẵn cho lượt truyền tiếp theo.';
  @override
  String get shareFailed => 'Không mở được một số tập tin được chia sẻ. Hãy chọn lại trong Kaze.';
  @override
  String get pickerFailed => 'Không mở được trình chọn tập tin của hệ thống. Hãy thử chia sẻ tập tin đến Kaze từ trình quản lý tập tin.';
  @override
  String get unreadableSelection => 'Không đọc được một số tập tin đã chọn. Hãy chọn lại.';
  @override
  String get cameraFailed => 'Không chụp được ảnh. Hãy thử lại hoặc chọn ảnh từ album.';
  @override
  String get transfers => 'Các lượt truyền';
  @override
  String get chooseContent => 'Chọn nội dung để gửi';
  @override
  String get transfer => 'Truyền';
  @override
  String get attribution => 'Kaze được phát triển dựa trên LocalSend và do Cedarflake bảo trì độc lập.';
  @override
  String get title => 'Gửi';
  @override
  late final _Translations$sendTab$selection$vi selection = _Translations$sendTab$selection$vi._(_root);
  @override
  late final _Translations$sendTab$picker$vi picker = _Translations$sendTab$picker$vi._(_root);
  @override
  String get shareIntentInfo => 'Bạn cũng có thể dùng tính năng “Chia sẻ” trên điện thoại để chọn tập tin dễ hơn.';
  @override
  String get nearbyDevices => 'Thiết bị lân cận';
  @override
  String get thisDevice => 'Thiết bị này';
  @override
  String get scan => 'Tìm kiếm thiết bị';
  @override
  String get manualSending => 'Gửi thủ công';
  @override
  String get sendMode => 'Chế độ gửi';
  @override
  late final _Translations$sendTab$sendModes$vi sendModes = _Translations$sendTab$sendModes$vi._(_root);
  @override
  String get sendModeHelp => 'Giải thích';
  @override
  String get help => 'Đảm bảo cả hai thiết bị kết nối với cùng một mạng.';
  @override
  String get placeItems => 'Thả các mục để chia sẻ.';
}

// Path: settingsTab
class _Translations$settingsTab$vi extends Translations$settingsTab$en {
  _Translations$settingsTab$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cài đặt';
  @override
  late final _Translations$settingsTab$general$vi general = _Translations$settingsTab$general$vi._(_root);
  @override
  late final _Translations$settingsTab$receive$vi receive = _Translations$settingsTab$receive$vi._(_root);
  @override
  late final _Translations$settingsTab$send$vi send = _Translations$settingsTab$send$vi._(_root);
  @override
  late final _Translations$settingsTab$network$vi network = _Translations$settingsTab$network$vi._(_root);
  @override
  late final _Translations$settingsTab$other$vi other = _Translations$settingsTab$other$vi._(_root);
  @override
  String get advancedSettings => 'Cài đặt nâng cao';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$vi extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Khắc phục sự cố';
  @override
  String get subTitle => 'Đối chiếu các cài đặt này trên cả hai thiết bị.';
  @override
  String get solution => 'Giải pháp:';
  @override
  String get fixButton => 'Cho phép kết nối đến';
  @override
  late final _Translations$troubleshootPage$firewall$vi firewall = _Translations$troubleshootPage$firewall$vi._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$vi noDiscovery = _Translations$troubleshootPage$noDiscovery$vi._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$vi noConnection = _Translations$troubleshootPage$noConnection$vi._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$vi extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Giao diện mạng';
  @override
  String get info => 'Theo mặc định, Kaze sử dụng tất cả các mạng có sẵn. Chọn mạng cần loại trừ rồi khởi động lại dịch vụ nhận để áp dụng thay đổi.';
  @override
  String get preview => 'Xem trước';
  @override
  String get whitelist => 'Cho phép';
  @override
  String get blacklist => 'Chặn';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$vi extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Hoàn tất một phần';
  @override
  String get timedOut => 'Đã hết thời gian chờ';
  @override
  String get declined => 'Đã từ chối';
  @override
  String get withdrawn => 'Đã thu hồi';
  @override
  String get canceled => 'Đã hủy';
  @override
  String get failed => 'Thất bại';
  @override
  String get clipboardFile => 'Tập tin trong bộ nhớ tạm';
  @override
  String get clipboardExpired => 'Tập tin trong bộ nhớ tạm đã hết hạn';
  @override
  String get earlier => 'Bản ghi cũ';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    n,
    one: '1 mục',
    other: '${n} mục',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    n,
    one: '1 lượt truyền',
    other: '${n} lượt truyền',
  );
  @override
  String get title => 'Lịch sử';
  @override
  String get openFolder => 'Mở thư mục';
  @override
  String get deleteHistory => 'Xoá lịch sử';
  @override
  String get empty => 'Chưa có lượt truyền nào';
  @override
  String get hint => 'Tập tin và tin nhắn đã gửi hoặc nhận sẽ xuất hiện ở đây.';
  @override
  String get disabledHint => 'Bật “Lưu vào lịch sử” trong Cài đặt để ghi lại các lượt truyền mới.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$vi entryActions = _Translations$receiveHistoryPage$entryActions$vi._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$vi extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ứng dụng (APK)';
  @override
  String get excludeSystemApps => 'Loại trừ ứng dụng hệ thống';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Loại trừ các ứng dụng không thể khởi chạy';
  @override
  String get filters => 'Lọc ứng dụng';
  @override
  String get noResults => 'Không có ứng dụng phù hợp';
  @override
  String get loadFailed => 'Không tải được danh sách ứng dụng';
  @override
  String apps({required Object n}) => '${n} ứng dụng';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$vi extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Đồng bộ bộ nhớ tạm';
  @override
  String get clipboardSyncHint =>
      'Khi cả hai thiết bị đều bật đồng bộ, nội dung gửi từ “Bộ nhớ tạm” sẽ thay thế nội dung trong bộ nhớ tạm của thiết bị kia. Kaze giữ tập tin trong 24 giờ.';
  @override
  String get clipboardNotSaved => 'Không lưu được cài đặt này. Tính năng đồng bộ vẫn tắt.';
  @override
  String get clipboardRevokePending => 'Đã tạm dừng đồng bộ. Hãy thử lưu lại trước khi khởi động lại Kaze.';
  @override
  String get clipboardUnavailable => 'Cần kết nối đã mã hóa và xác minh.';
  @override
  String get title => 'Chi tiết thiết bị';
  @override
  String get nickname => 'Biệt danh';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Chỉ hiển thị trên thiết bị này. Để trống để dùng tên thiết bị.';
  @override
  String get favorite => 'Yêu thích';
  @override
  String get verify => 'Xác minh danh tính thiết bị';
  @override
  String get verifyHint => 'Kiểm tra xem biểu tượng hoặc dấu vân tay trên hai thiết bị có khớp với nhau không.';
  @override
  late final _Translations$deviceDetailsPage$info$vi info = _Translations$deviceDetailsPage$info$vi._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$vi channels = _Translations$deviceDetailsPage$channels$vi._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$vi logs = _Translations$deviceDetailsPage$logs$vi._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$vi extends Translations$verifyPage$en {
  _Translations$verifyPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xác minh';
  @override
  String get icons => 'Biểu tượng';
  @override
  String get text => 'Văn bản';
  @override
  String get question => 'Nội dung trên thiết bị kia có giống như vậy không?';
}

// Path: receivePage
class _Translations$receivePage$vi extends Translations$receivePage$en {
  _Translations$receivePage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Không xác nhận được việc nhận tập tin. Hãy khởi động lại dịch vụ nhận rồi nhờ người gửi thử lại.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    n,
    one: 'muốn gửi cho bạn một tập tin',
    other: 'muốn gửi cho bạn ${n} tập tin',
  );
  @override
  String get subTitleMessage => 'đã gửi cho bạn một tin nhắn:';
  @override
  String get subTitleLink => 'đã gửi cho bạn một liên kết:';
  @override
  String get canceled => 'Người gửi đã hủy yêu cầu.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$vi extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Không nhận';
  @override
  String selected({required Object selected, required Object total}) => 'Đã chọn ${selected} trên ${total}';
  @override
  String get title => 'Tùy chọn nhận';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Thư mục ứng dụng';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Đã tự động tắt vì nội dung gửi có thư mục.';
}

// Path: sendPage
class _Translations$sendPage$vi extends Translations$sendPage$en {
  _Translations$sendPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Đang tính mã kiểm tra (${curr} / ${n})';
  @override
  String get waiting => 'Đang chờ người nhận';
  @override
  String get rejected => 'Người nhận đã từ chối yêu cầu.';
  @override
  String get tooManyAttempts => 'Đã thử mã PIN quá nhiều lần';
  @override
  String get busy => 'Người nhận đang bận xử lý một yêu cầu khác.';
}

// Path: progressPage
class _Translations$progressPage$vi extends Translations$progressPage$en {
  _Translations$progressPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Tập tin đã nhận';
  @override
  String get sent => 'Tập tin đã gửi';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    n,
    one: '1 tập tin',
    other: '${n} tập tin',
  );
  @override
  String get retry => 'Thử lại';
  @override
  String get titleSending => 'Đang gửi tập tin';
  @override
  String get titleReceiving => 'Đang nhận tập tin';
  @override
  String get savedToGallery => 'Đã lưu vào Ảnh';
  @override
  late final _Translations$progressPage$total$vi total = _Translations$progressPage$total$vi._(_root);
  @override
  late final _Translations$progressPage$remainingTime$vi remainingTime = _Translations$progressPage$remainingTime$vi._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$vi extends Translations$webSharePage$en {
  _Translations$webSharePage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Chia sẻ qua liên kết';
  @override
  String get loading => 'Đang chuẩn bị liên kết tải xuống';
  @override
  String get stopping => 'Đang dừng chia sẻ qua liên kết';
  @override
  String get error => 'Không tạo được liên kết tải xuống';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    n,
    one: 'Mở liên kết trong trình duyệt:',
    other: 'Mở một trong các liên kết với trình duyệt:',
  );
  @override
  String get requests => 'Yêu cầu';
  @override
  String get noRequests => 'Hiện không có yêu cầu nào.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Tự động chấp nhận yêu cầu';
  @override
  String get requirePin => 'Yêu cầu mã PIN';
  @override
  String pinHint({required Object pin}) => 'Mã PIN là "${pin}"';
  @override
  String get encryptionHint => 'Kaze dùng chứng chỉ tự ký. Trình duyệt có thể yêu cầu bạn xác nhận.';
  @override
  String pendingRequests({required Object n}) => 'Yêu cầu đang chờ: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$vi extends Translations$webReceivePage$en {
  _Translations$webReceivePage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nhận qua liên kết';
}

// Path: aboutPage
class _Translations$aboutPage$vi extends Translations$aboutPage$en {
  _Translations$aboutPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Giới thiệu về Kaze';
  @override
  List<String> get description => [
    'Kaze gửi tập tin, thư mục và văn bản giữa các thiết bị trong cùng một mạng nội bộ. Bạn không cần tài khoản hay kết nối Internet.',
  ];
  @override
  String get author => 'Tác giả';
  @override
  String get contributors => 'Người đóng góp';
  @override
  String get packagers => 'Người đóng gói';
  @override
  String get translators => 'Người dịch';
  @override
  String get licenses => 'Giấy phép nguồn mở';
  @override
  String get diagnostics => 'Chẩn đoán';
  @override
  String get project => 'Kaze trên GitHub';
  @override
  String get credits => 'Ghi nhận đóng góp của LocalSend';
}

// Path: donationPage
class _Translations$donationPage$vi extends Translations$donationPage$en {
  _Translations$donationPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ủng hộ';
  @override
  String get info =>
      'LocalSend là ứng dụng miễn phí, mã nguồn mở, không chứa quảng cáo. Nếu bạn yêu thích ứng dụng này, bạn có thể hỗ trợ việc phát triển bằng việc ủng hộ.';
  @override
  String donate({required Object amount}) => 'Ủng hộ ${amount}';
  @override
  String get thanks => 'Xin chân thành cảm ơn!';
  @override
  String get restore => 'Khôi phục giao dịch mua';
}

// Path: diagnostics
class _Translations$diagnostics$vi extends Translations$diagnostics$en {
  _Translations$diagnostics$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Chế độ gỡ lỗi';
  @override
  String get portableMode => 'Chế độ di động';
  @override
  String get executable => 'Đường dẫn tệp thực thi';
  @override
  String get workingDirectory => 'Thư mục làm việc';
  @override
  String get settingsPath => 'Tệp cài đặt';
  @override
  String get arguments => 'Tham số khởi động';
  @override
  String get discovery => 'Tìm thiết bị';
  @override
  String get httpLogs => 'Nhật ký HTTP';
  @override
  String get copyLogs => 'Sao chép toàn bộ nhật ký';
  @override
  String get clearLogs => 'Xóa nhật ký';
  @override
  String get clearSettings => 'Xóa cài đặt';
  @override
  String get clearWarning => 'Các tùy chọn, thiết bị yêu thích, lịch sử và danh tính thiết bị sẽ bị xóa. Sau đó, hãy khởi động lại Kaze.';
  @override
  String get resetIdentity => 'Đặt lại danh tính thiết bị';
  @override
  String get resetWarning => 'Kaze sẽ tạo danh tính mới cho thiết bị này. Các thiết bị khác sẽ cần xác minh lại.';
  @override
  String get fingerprint => 'Dấu vân tay chứng chỉ (SHA-256)';
  @override
  String get certificate => 'Chứng chỉ';
  @override
  String get publicKey => 'Khóa công khai';
}

// Path: changelogPage
class _Translations$changelogPage$vi extends Translations$changelogPage$en {
  _Translations$changelogPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Không tải được lịch sử thay đổi.';
  @override
  String get translation => 'Bản dịch';
  @override
  String get mobile => 'Di động';
  @override
  String get desktop => 'Máy tính';
  @override
  String get breaking => 'Thay đổi không tương thích ngược';
  @override
  String get other => 'Thay đổi khác';
  @override
  String get fixes => 'Sửa lỗi';
  @override
  String get performance => 'Hiệu năng';
  @override
  String get security => 'Bảo mật';
  @override
  String get features => 'Tính năng mới';
  @override
  String get title => 'Lịch sử thay đổi';
  @override
  String get preview => 'Bản xem trước Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Chọn một thư mục trong File Explorer để nhận đợt tập tin tiếp theo.',
      'Chia sẻ từ một ứng dụng Android hoặc chọn tập tin trong Kaze rồi gửi đến nhiều thiết bị.',
      'Kaze giữ nguyên thời gian sửa đổi ban đầu nếu cả nơi gửi và nơi lưu đều hỗ trợ.',
    ],
    '0.1.0-beta.1': [
      'Thiết bị yêu thích vẫn hiển thị khi ngoại tuyến. Trong số các thiết bị đã chọn, chỉ những thiết bị đang trực tuyến mới nhận được tệp.',
      'Khi kết nối bằng địa chỉ IP, hãy chọn biểu tượng ngôi sao để kiểm tra thiết bị và thêm vào mục yêu thích.',
      'Trên điện thoại hoặc máy tính bảng, nhấn vào mũi tên bên cạnh người nhận để đổi thiết bị mà vẫn giữ các tệp đã chọn.',
      'Nếu không mở được một số tệp được chia sẻ, Kaze sẽ thông báo cho bạn. Các tệp còn lại vẫn sẵn sàng để gửi.',
    ],
    '0.1.0-alpha.8': [
      'Trên điện thoại, nhấn biểu tượng thiết bị ở phía trên để xem thông tin mạng hoặc bật, tắt chế độ nhận.',
      'Trên mỗi thiết bị, mở phần chi tiết của thiết bị kia và bật “Đồng bộ bộ nhớ tạm”. Gửi văn bản hoặc tập tin được hỗ trợ từ “Bộ nhớ tạm”, sau đó dán trên thiết bị kia. Chỉ sao chép thì sẽ không có nội dung nào được gửi đi.',
      'Trên Windows, mở menu nhận để kiểm tra hoặc hủy lựa chọn thư mục cho đợt tập tin tiếp theo. Thư mục mặc định vẫn giữ nguyên.',
      'Mở một lượt truyền trong Lịch sử để xem những tập tin đã nhận, kể cả khi lượt truyền bị hủy hoặc chỉ nhận được một phần.',
      'Khi truyền không thành công, Kaze cho biết chuyện gì đã xảy ra và bạn có thể làm gì tiếp theo.',
      'Tải bản Kaze CLI độc lập cho Windows, macOS hoặc Linux để gửi tập tin, thư mục và văn bản từ cửa sổ dòng lệnh.',
    ],
    '0.1.0-alpha.7': [
      'Trên máy tính bảng có bố cục một ngăn, bạn có thể chọn tập tin và nội dung đa phương tiện ở phía trên danh sách thiết bị. Thiết bị lân cận sẽ hiện bên dưới các nút này khi kết nối mạng.',
      'Trong bố cục hai ngăn, nhấn vào hàng của thiết bị để chọn. Dùng biểu tượng ngôi sao để quản lý mục yêu thích và nút thông tin để xem chi tiết.',
      'Trên máy tính bảng có hai ngăn, nhấn “Gửi” khi chưa chọn thiết bị để mở bảng người nhận. Chọn một hay nhiều thiết bị hoặc đóng bảng để giữ bản nháp.',
      'Khi bạn xoay máy tính bảng, tập tin và người nhận đã chọn vẫn được giữ nguyên, ngay cả khi mục Yêu thích đang mở.',
    ],
    '0.1.0-alpha.6': [
      'Trên máy tính, nhấp “Gửi” để chọn một hay nhiều thiết bị. Nếu đã chọn thiết bị, lượt truyền sẽ bắt đầu ngay. Kaze ghi nhớ lựa chọn của bạn cho lần gửi tiếp theo.',
      'Nhấp vào hàng của thiết bị trên máy tính để chọn. Bạn có thể dùng nút ngôi sao và nút thông tin để quản lý mục yêu thích hoặc xem chi tiết mà không làm thay đổi lựa chọn.',
      'Các trang chi tiết thiết bị, lịch sử và cài đặt sử dụng cùng hiệu ứng chuyển trang và tuân theo cài đặt giảm chuyển động.',
      'Theo dõi tiến độ truyền từng tập tin. Khi đóng kết quả, những mục chưa gửi vẫn được chọn.',
      'Mở một lượt truyền trong Lịch sử để xem các tập tin. Những bản ghi cũ không có mã đợt truyền được hiển thị riêng.',
      'Trên Android, bạn có thể lưu tập tin đã nhận vào thư mục Tải xuống của hệ thống. Ảnh chia sẻ từ thư viện giữ nguyên thời gian sửa đổi nếu có.',
      'Dùng liên kết chia sẻ để tải xuống các tập tin đã chọn hoặc tải cả đợt dưới dạng tập tin ZIP.',
      'Chọn bản APK Android phù hợp với thiết bị để giảm dung lượng tải xuống khi cập nhật.',
    ],
    '0.1.0-alpha.5': [
      'Tìm biểu tượng sóc chuột trên máy tính và điện thoại.',
      'Thử bảng màu hạt dẻ mới ở chế độ sáng hoặc tối. Vào Cài đặt → Màu sắc và chọn Kaze để chuyển từ màu hệ thống hoặc màu tùy chỉnh.',
      'Trên Android, sóc chuột cũng xuất hiện trong biểu tượng theo chủ đề, phần Cài đặt nhanh và thông báo truyền tập tin.',
      'Trên macOS, biểu tượng trên thanh Dock xóa trạng thái cũ khi bạn đóng kết quả hoặc bắt đầu lượt truyền mới.',
    ],
    '0.1.0-alpha.4': [
      'Khi cầm ngang điện thoại, bạn có thể xem tập tin và thiết bị lân cận cạnh nhau. Nút gửi luôn hiển thị khi bạn cuộn danh sách tập tin.',
      'Xoay máy tính bảng hoặc đổi kích thước màn hình chia đôi mà vẫn giữ các tập tin và thiết bị đã chọn. Cửa sổ rộng hiển thị hai ngăn.',
      'Cuộn qua ảnh chia sẻ từ Android trong khi ảnh thu nhỏ được tải ở chế độ nền.',
      'Khi đóng bảng chia sẻ, bạn sẽ không còn thấy thiết bị khác hoặc màn hình Kaze trống thoáng hiện.',
      'Tên tập tin dài vẫn nằm trên một dòng khi bạn xem các tập tin gửi đến.',
    ],
    '0.1.0-alpha.3': [
      'Theo dõi tiến độ trên trang truyền và mở thư mục đích ngay từ hàng của thiết bị.',
      'Xem tập tin, tin nhắn và liên kết gửi đến ngay trên trang truyền. Khi xem xong, bạn sẽ trở lại lựa chọn trước đó.',
      'Khi chia sẻ từ ứng dụng Android khác, bạn vẫn thấy ứng dụng đó phía sau bảng chia sẻ của Kaze.',
      'Tìm Kaze trong menu “Gửi đến” của File Explorer.',
    ],
    '0.1.0-alpha.2': [
      'Thiết bị lân cận và tập tin đã chọn luôn nằm cạnh nhau khi bạn đổi kích thước, phóng to hoặc khôi phục cửa sổ trên máy tính.',
      'Bật “Ghi nhớ kích thước và vị trí cửa sổ” trong Cài đặt để mở lại Kaze với kích thước cửa sổ bình thường gần nhất.',
    ],
    '0.1.0-alpha.1': [
      'Gửi tập tin từ máy tính hoặc chọn thư mục để nhận đợt tập tin tiếp theo.',
      'Chia sẻ từ ứng dụng trên điện thoại, xem lại nội dung đã chọn rồi chọn một hoặc nhiều thiết bị.',
      'Kaze giữ nguyên thời gian sửa đổi ban đầu nếu cả nơi gửi và nơi lưu đều hỗ trợ.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$vi extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Có gì mới trong ${version}';
  @override
  late final _Translations$whatsNewPage$changes$vi changes = _Translations$whatsNewPage$changes$vi._(_root);
}

// Path: dialogs
class _Translations$dialogs$vi extends Translations$dialogs$en {
  _Translations$dialogs$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$vi addFile = _Translations$dialogs$addFile$vi._(_root);
  @override
  late final _Translations$dialogs$openFile$vi openFile = _Translations$dialogs$openFile$vi._(_root);
  @override
  late final _Translations$dialogs$addressInput$vi addressInput = _Translations$dialogs$addressInput$vi._(_root);
  @override
  late final _Translations$dialogs$cancelSession$vi cancelSession = _Translations$dialogs$cancelSession$vi._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$vi cannotOpenFile = _Translations$dialogs$cannotOpenFile$vi._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$vi encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$vi._(_root);
  @override
  late final _Translations$dialogs$errorDialog$vi errorDialog = _Translations$dialogs$errorDialog$vi._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$vi favoriteDialog = _Translations$dialogs$favoriteDialog$vi._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$vi favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$vi._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$vi favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$vi._(_root);
  @override
  late final _Translations$dialogs$fileInfo$vi fileInfo = _Translations$dialogs$fileInfo$vi._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$vi fileNameInput = _Translations$dialogs$fileNameInput$vi._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$vi historyClearDialog = _Translations$dialogs$historyClearDialog$vi._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$vi localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$vi._(_root);
  @override
  late final _Translations$dialogs$messageInput$vi messageInput = _Translations$dialogs$messageInput$vi._(_root);
  @override
  late final _Translations$dialogs$noFiles$vi noFiles = _Translations$dialogs$noFiles$vi._(_root);
  @override
  late final _Translations$dialogs$noPermission$vi noPermission = _Translations$dialogs$noPermission$vi._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$vi notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$vi._(_root);
  @override
  late final _Translations$dialogs$qr$vi qr = _Translations$dialogs$qr$vi._(_root);
  @override
  late final _Translations$dialogs$quickActions$vi quickActions = _Translations$dialogs$quickActions$vi._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$vi quickSaveNotice = _Translations$dialogs$quickSaveNotice$vi._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$vi quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$vi._(_root);
  @override
  late final _Translations$dialogs$pin$vi pin = _Translations$dialogs$pin$vi._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$vi sendModeHelp = _Translations$dialogs$sendModeHelp$vi._(_root);
  @override
  late final _Translations$dialogs$zoom$vi zoom = _Translations$dialogs$zoom$vi._(_root);
}

// Path: sanitization
class _Translations$sanitization$vi extends Translations$sanitization$en {
  _Translations$sanitization$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Tên tập tin không được để trống';
  @override
  String get invalid => 'Tên tập tin chứa ký tự không hợp lệ';
}

// Path: tray
class _Translations$tray$vi extends Translations$tray$en {
  _Translations$tray$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Thoát Kaze';
  @override
  String get closeWindows => 'Thoát';
}

// Path: web
class _Translations$web$vi extends Translations$web$en {
  _Translations$web$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Nhập mã PIN';
  @override
  String get invalidPin => 'Sai mã PIN';
  @override
  String get tooManyAttempts => 'Đã thử quá nhiều lần';
  @override
  String get rejected => 'Đã từ chối';
  @override
  String get files => 'Tập tin';
  @override
  String get fileName => 'Tên tập tin';
  @override
  String get size => 'Kích thước';
}

// Path: assetPicker
class _Translations$assetPicker$vi extends Translations$assetPicker$en {
  _Translations$assetPicker$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Xác nhận';
  @override
  String get cancel => 'Hủy';
  @override
  String get edit => 'Sửa';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Không tải được';
  @override
  String get original => 'Gốc';
  @override
  String get preview => 'Xem trước';
  @override
  String get select => 'Chọn';
  @override
  String get emptyList => 'Danh sách trống';
  @override
  String get unSupportedAssetType => 'Định dạng tập tin không được hỗ trợ.';
  @override
  String get unableToAccessAll => 'Không thể truy cập tới tất cả tập tin trong thiết bị';
  @override
  String get viewingLimitedAssetsTip => 'Chỉ hiển thị các tập tin và album mà ứng dụng có thể truy cập.';
  @override
  String get changeAccessibleLimitedAssets => 'Nhấn để thay đổi các tập tin có thể truy cập';
  @override
  String get accessAllTip =>
      'Ứng dụng chỉ có thể truy cập một số tập tin trên thiết bị. Hãy mở cài đặt hệ thống và cho phép ứng dụng truy cập tất cả nội dung đa phương tiện trên thiết bị.';
  @override
  String get goToSystemSettings => 'Truy cập cài đặt hệ thống';
  @override
  String get accessLimitedAssets => 'Tiếp tục với truy cập bị giới hạn';
  @override
  String get accessiblePathName => 'Các tập tin có thể truy cập';
  @override
  String get sTypeAudioLabel => 'Âm thanh';
  @override
  String get sTypeImageLabel => 'Ảnh';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Nội dung đa phương tiện khác';
  @override
  String get sActionPlayHint => 'phát';
  @override
  String get sActionPreviewHint => 'xem trước';
  @override
  String get sActionSelectHint => 'chọn';
  @override
  String get sActionSwitchPathLabel => 'đổi đường dẫn';
  @override
  String get sActionUseCameraHint => 'dùng camera';
  @override
  String get sNameDurationLabel => 'thời lượng';
  @override
  String get sUnitAssetCountLabel => 'đếm';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$vi extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Cổng:';
  @override
  String get alias => 'Tên thiết bị:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$vi extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Luôn hỏi';
  @override
  String get favorites => 'Chỉ thiết bị yêu thích';
  @override
  String get on => 'Tất cả thiết bị';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$vi extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Chọn nội dung';
  @override
  String get contentHint => 'Tập tin, thư mục, ảnh hoặc văn bản';
  @override
  String get receiverOff => 'Đã tắt chế độ nhận';
  @override
  String get stoppingReceiver => 'Đang tắt chế độ nhận';
  @override
  String get receiverInUse => 'Bạn có thể thay đổi cài đặt này sau khi truyền và chia sẻ xong.';
  @override
  String get receiverChanged => 'Trạng thái nhận đã thay đổi. Hãy kiểm tra rồi thử lại.';
  @override
  String get receiverStopFailed => 'Không xác nhận được chế độ nhận đã tắt hay chưa.';
  @override
  String selected({required Object n}) => 'Đã chọn ${n} mục';
  @override
  String get clear => 'Bỏ chọn';
  @override
  String get cleared => 'Đã bỏ chọn tất cả';
  @override
  String get undo => 'Hoàn tác';
  @override
  String get newDevice => 'Thêm thiết bị';
  @override
  String get to => 'Gửi đến';
  @override
  String several({required Object n}) => 'Gửi đến ${n} thiết bị';
  @override
  String get link => 'Liên kết';
  @override
  String get browse => 'Duyệt tập tin';
  @override
  String get browseHint => 'Chọn nhiều tập tin bằng trình chọn tập tin của hệ thống';
  @override
  String get folder => 'Chọn thư mục';
  @override
  String get folderHint => 'Bao gồm tập tin trong các thư mục con';
  @override
  String get emptyFolder => 'Thư mục này không có tập tin nào để gửi.';
  @override
  String get receive => 'Nhận tập tin?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$vi extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Sẵn sàng gửi';
  @override
  String get empty => 'Chưa chọn nội dung nào';
  @override
  String pasteHint({required Object shortcut}) => 'Nhấn ${shortcut} để dán tập tin, hình ảnh hoặc văn bản';
  @override
  String get remove => 'Bỏ khỏi danh sách đã chọn';
  @override
  String get clear => 'Bỏ chọn tất cả';
  @override
  String get title => 'Lựa chọn';
  @override
  String files({required Object files}) => 'Đã chọn ${files} tập tin';
  @override
  String size({required Object size}) => 'Kích thước: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$vi extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Máy ảnh';
  @override
  String get albums => 'Album';
  @override
  String get images => 'Hình ảnh';
  @override
  String get audio => 'Âm thanh';
  @override
  String get videos => 'Video';
  @override
  String get otherFiles => 'Tập tin khác';
  @override
  String get file => 'Tập tin';
  @override
  String get folder => 'Thư mục';
  @override
  String get media => 'Đa phương tiện';
  @override
  String get text => 'Văn bản';
  @override
  String get app => 'Ứng dụng';
  @override
  String get clipboard => 'Bộ nhớ tạm';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$vi extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Một người nhận';
  @override
  String get multiple => 'Nhiều người nhận';
  @override
  String get link => 'Chia sẻ qua liên kết';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$vi extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Chung';
  @override
  String get brightness => 'Chủ đề';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$vi brightnessOptions = _Translations$settingsTab$general$brightnessOptions$vi._(
    _root,
  );
  @override
  String get color => 'Màu sắc';
  @override
  late final _Translations$settingsTab$general$colorOptions$vi colorOptions = _Translations$settingsTab$general$colorOptions$vi._(_root);
  @override
  String get language => 'Ngôn ngữ';
  @override
  late final _Translations$settingsTab$general$languageOptions$vi languageOptions = _Translations$settingsTab$general$languageOptions$vi._(_root);
  @override
  String get saveWindowPlacement => 'Lưu vị trí cửa sổ khi thoát';
  @override
  String get saveWindowPlacementWindows => 'Ghi nhớ kích thước và vị trí cửa sổ';
  @override
  String get alwaysOnTop => 'Luôn ở trên cùng';
  @override
  String get alwaysOnTopUnavailable => 'Không hỗ trợ trên Wayland';
  @override
  String get minimizeToTray => 'Thu nhỏ xuống khay hệ thống hoặc thanh menu khi đóng';
  @override
  String get launchAtStartup => 'Tự khởi động sau khi đăng nhập';
  @override
  String get launchMinimized => 'Ẩn cửa sổ khi tự khởi động';
  @override
  String get showInContextMenu => 'Hiển thị Kaze trong menu của File Explorer';
  @override
  String get contextMenuHint =>
      'Nhấp chuột phải vào tập tin rồi chọn Gửi đến → Kaze. Nhấp chuột phải vào vùng trống trong thư mục để nhận tập tin tại đó.';
  @override
  String get softwareRendering => 'Kết xuất bằng phần mềm';
  @override
  String get softwareRenderingDescription => 'Dùng nếu cửa sổ bị trắng, lỗi hiển thị hoặc tự đóng khi khởi động. Có hiệu lực sau khi khởi động lại.';
  @override
  String get animations => 'Hoạt ảnh';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$vi extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nhận';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Tự động hoàn thành';
  @override
  String get destination => 'Lưu vào thư mục';
  @override
  String get downloads => 'Tải xuống';
  @override
  String get saveToGallery => 'Lưu nội dung đa phương tiện vào thư viện';
  @override
  String get saveToHistory => 'Lưu vào lịch sử';
  @override
  String get verifyChecksums => 'Xác minh mã kiểm tra khi nhận tập tin';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$vi extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gửi';
  @override
  String get shareViaLinkAutoAccept => 'Tự động chấp nhận yêu cầu khi chia sẻ qua liên kết';
  @override
  String get createChecksums => 'Tạo mã kiểm tra khi gửi tập tin';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$vi extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mạng';
  @override
  String get needRestart => 'Khởi động lại dịch vụ nhận để áp dụng thay đổi';
  @override
  String get server => 'Dịch vụ nhận tập tin';
  @override
  String get alias => 'Tên thiết bị';
  @override
  String get deviceType => 'Loại thiết bị';
  @override
  late final _Translations$settingsTab$network$deviceTypes$vi deviceTypes = _Translations$settingsTab$network$deviceTypes$vi._(_root);
  @override
  String get deviceModel => 'Mẫu thiết bị';
  @override
  String get port => 'Cổng';
  @override
  String get network => 'Mạng';
  @override
  late final _Translations$settingsTab$network$networkOptions$vi networkOptions = _Translations$settingsTab$network$networkOptions$vi._(_root);
  @override
  String get discoveryTimeout => 'Thời gian chờ tìm thiết bị (ms)';
  @override
  String get invalidTimeout => 'Nhập số mili giây là số nguyên lớn hơn 0.';
  @override
  String get useSystemName => 'Dùng tên hệ thống';
  @override
  String get generateRandomAlias => 'Tạo tên thiết bị';
  @override
  String portWarning({required Object defaultPort}) =>
      'Nếu dùng cổng tùy chỉnh, các thiết bị khác có thể không tìm thấy bạn. Cổng mặc định: ${defaultPort}';
  @override
  String get encryption => 'Mã hoá';
  @override
  String get multicastGroup => 'Địa chỉ multicast';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Nếu dùng địa chỉ multicast tùy chỉnh, các thiết bị khác có thể không tìm thấy bạn. Địa chỉ mặc định: ${defaultMulticast}';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$vi extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Khác';
  @override
  String get support => 'Hỗ trợ LocalSend';
  @override
  String get donate => 'Ủng hộ';
  @override
  String get privacyPolicy => 'Chính sách bảo mật';
  @override
  String get termsOfUse => 'Điều khoản sử dụng';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$vi extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Không hoàn tất được thao tác. Hãy kiểm tra quyền của bạn hoặc tự kiểm tra cài đặt tường lửa.';
  @override
  String confirm({required Object port}) =>
      'Các quy tắc này cho phép kết nối TCP và UDP đến cổng ${port} trên mọi cấu hình mạng. Windows sẽ yêu cầu quyền quản trị viên.';
  @override
  String get preview => 'Xem các lệnh cấu hình tường lửa';
  @override
  String get symptom => 'Gửi được nhưng không nhận được';
  @override
  String solution({required Object port}) => 'Kiểm tra xem tường lửa có cho phép Kaze nhận kết nối TCP và UDP qua cổng ${port} không.';
  @override
  String get openFirewall => 'Mở cài đặt tường lửa';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$vi extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Không tìm thấy thiết bị';
  @override
  String get solution =>
      'Kết nối hai thiết bị vào cùng một mạng nội bộ. Đối chiếu cổng, địa chỉ multicast và cài đặt mã hóa. Bạn cũng có thể kết nối bằng địa chỉ IP từ danh sách thiết bị.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$vi extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Cả hai thiết bị đều không kết nối được';
  @override
  String get solution =>
      'Đảm bảo cả hai thiết bị đã bật chế độ nhận. Một số mạng khách cách ly các thiết bị. Hãy thử dùng mạng cho phép các thiết bị liên lạc với nhau.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$vi extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Mở tập tin';
  @override
  String get showInFolder => 'Hiển thị trong thư mục';
  @override
  String get info => 'Thông tin';
  @override
  String get deleteFromHistory => 'Xoá khỏi lịch sử';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$vi extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tên';
  @override
  String get version => 'Phiên bản';
  @override
  String protocol({required Object version}) => 'Giao thức v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$vi extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Chi tiết kết nối';
  @override
  String get copy => 'Sao chép địa chỉ và cổng';
  @override
  String get encrypted => 'Kết nối được mã hóa';
  @override
  String get unencrypted => 'Kết nối không được mã hóa';
  @override
  String get mixed => 'Một số địa chỉ không dùng mã hóa';
  @override
  String get unavailable => 'Không có địa chỉ mạng nội bộ';
  @override
  String get you => 'Bạn';
  @override
  String get outgoing => 'Từ thiết bị này';
  @override
  String get incoming => 'Từ thiết bị kia';
  @override
  String get unreachable => 'Không kết nối được với địa chỉ nào';
  @override
  String get works => 'Hoạt động';
  @override
  String get notTested => 'Chưa thử';
  @override
  String get failed => 'Thất bại';
  @override
  String get notSeen => 'Chưa thấy';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$vi extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lịch sử kết nối';
  @override
  String get empty => 'Chưa ghi nhận kết nối nào.';
  @override
  String get refresh => 'Làm mới lịch sử';
  @override
  String get copy => 'Sao chép lịch sử kết nối';
  @override
  String outbound({required Object protocol, required Object host}) => 'Đã kết nối qua ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Không thể kết nối qua ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Thiết bị kia đã kết nối qua ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Đã nhận thông báo multicast (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$vi extends Translations$progressPage$total$en {
  _Translations$progressPage$total$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$vi title = _Translations$progressPage$total$title$vi._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Tập tin: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Kích thước: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Tốc độ: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$vi extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    m,
    other: '${m} phút',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
    h,
    other: '${h} giờ',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$vi extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$vi v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$vi._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$vi extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Thêm vào lựa chọn';
  @override
  String get content => 'Bạn muốn thêm mục nào?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$vi extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mở tập tin';
  @override
  String get content => 'Bạn có muốn mở tập tin vừa nhận được không?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$vi extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kết nối với thiết bị';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'Địa chỉ IP';
  @override
  String get recentlyUsed => 'Sử dụng gần đây: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$vi extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dừng lượt truyền này?';
  @override
  String get content => 'Bạn sẽ cần gửi lại những tập tin chưa truyền xong.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$vi extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Không thể mở tập tin';
  @override
  String content({required Object file}) => 'Kiểm tra xem “${file}” có bị di chuyển, đổi tên hoặc xóa không.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$vi extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mã hoá đã tắt';
  @override
  String get content => 'Khi tắt mã hóa, dữ liệu được truyền qua HTTP không mã hóa.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$vi extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$vi extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Yêu thích';
  @override
  String get noFavorites => 'Hiện không có thiết bị yêu thích.';
  @override
  String get addFavorite => 'Thêm';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$vi extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bỏ khỏi mục yêu thích';
  @override
  String content({required Object name}) => 'Bỏ “${name}” khỏi mục yêu thích?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$vi extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Thiết bị này đã có trong mục yêu thích. Nhấn Lưu để cập nhật thông tin.';
  @override
  String get titleAdd => 'Thêm vào yêu thích';
  @override
  String get titleEdit => 'Chỉnh sửa thiết bị yêu thích';
  @override
  String get name => 'Tên thiết bị';
  @override
  String get auto => '(tự động)';
  @override
  String get ip => 'Địa chỉ IP';
  @override
  String get port => 'Cổng';
  @override
  String get invalidPort => 'Nhập số nguyên từ 1 đến 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$vi extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Thông tin tập tin';
  @override
  String get fileName => 'Tên tập tin:';
  @override
  String get path => 'Đường dẫn:';
  @override
  String get size => 'Kích thước:';
  @override
  String get sender => 'Người gửi:';
  @override
  String get time => 'Thời gian:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$vi extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Đổi tên tập tin';
  @override
  String original({required Object original}) => 'Ban đầu: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$vi extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Xoá lịch sử';
  @override
  String get content => 'Bạn có chắc chắn muốn xoá toàn bộ lịch sử?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$vi extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Không mở được cài đặt. Hãy kiểm tra quyền của Kaze theo cách thủ công.';
  @override
  String get title => 'Cho phép truy cập mạng nội bộ';
  @override
  String get description => 'Trong cài đặt hệ thống, hãy cho phép Kaze truy cập mạng nội bộ để tìm thiết bị lân cận và truyền tập tin.';
  @override
  String get gotoSettings => 'Mở cài đặt';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$vi extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nhập tin nhắn';
  @override
  String get multiline => 'Nhiều dòng';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$vi extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Không có tập tin nào được chọn';
  @override
  String get content => 'Vui lòng chọn ít nhất một tập tin.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$vi extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Không có quyền truy cập';
  @override
  String get content => 'Quyền truy cập bị từ chối. Hãy kiểm tra quyền của Kaze trong Cài đặt.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$vi extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Không khả dụng';
  @override
  String get content => 'Tính năng chỉ có trên:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$vi extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mã QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$vi extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Đổi tên hàng loạt';
  @override
  String get counter => 'Số thứ tự';
  @override
  String get prefix => 'Tiền tố tên tập tin';
  @override
  String get padZero => 'Thêm số 0 ở đầu';
  @override
  String get sortBeforeCount => 'Sắp xếp theo tên trước';
  @override
  String get random => 'Ngẫu nhiên';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$vi extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Bất kỳ ai trên mạng này cũng có thể gửi tập tin cho bạn mà không cần hỏi trước.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$vi extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze sẽ tự động nhận tập tin từ các thiết bị trong mục yêu thích.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$vi extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Bất kỳ ai mở liên kết tải xuống đều cần mã PIN này.';
  @override
  String get receiveHint => 'Người gửi cần mã PIN này để gửi tập tin đến thiết bị này.';
  @override
  String get field => 'Mã PIN';
  @override
  String get retry => 'Mã PIN không đúng. Hãy thử lại.';
  @override
  String get setTitle => 'Đặt mã PIN';
  @override
  String get title => 'Nhập mã PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$vi extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Chế độ gửi';
  @override
  String get single => 'Gửi đến một thiết bị và bỏ chọn tất cả khi truyền xong.';
  @override
  String get multiple => 'Giữ nguyên các mục đã chọn để tiếp tục gửi đến thiết bị khác.';
  @override
  String get link => 'Chia sẻ liên kết để người cùng mạng có thể tải tập tin đã chọn xuống bằng trình duyệt.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$vi extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Phóng to liên kết';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$vi extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Hệ thống';
  @override
  String get dark => 'Tối';
  @override
  String get light => 'Sáng';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$vi extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Hệ thống';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Tùy chỉnh';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$vi extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Hệ thống';
  @override
  String get search => 'Tìm ngôn ngữ';
  @override
  String get noResults => 'Không có ngôn ngữ phù hợp';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$vi extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Thiết bị di động';
  @override
  String get desktop => 'Máy tính';
  @override
  String get web => 'Trình duyệt';
  @override
  String get headless => 'Dòng lệnh';
  @override
  String get server => 'Máy chủ';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$vi extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Tất cả';
  @override
  String get filtered => 'Đã lọc';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$vi extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Tổng tiến độ (${time})';
  @override
  String get finishedError => 'Hoàn tất nhưng có lỗi';
  @override
  String get canceledSender => 'Người gửi đã hủy';
  @override
  String get canceledReceiver => 'Người nhận đã hủy';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$vi extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$vi._(TranslationsVi root) : this._root = root, super.internal(root);

  final TranslationsVi _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Mã hóa không còn làm chậm quá trình truyền tệp. Nó đã được bật lại trên thiết bị này nếu trước đây bạn đã tắt.',
    'Yêu cầu từ các thiết bị yêu thích giờ được chấp nhận tự động. Tính năng này được bật mặc định và có thể tắt trong cài đặt.',
    'Trên Android, quá trình truyền tệp tiếp tục khi ứng dụng ở chế độ nền hoặc màn hình tắt. Trên iOS, ứng dụng vẫn phải ở trên nền trước.',
  ];
}
