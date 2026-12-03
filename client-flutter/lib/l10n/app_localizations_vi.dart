// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Máy chủ SSH';

  @override
  String get tabTunnels => 'Đường hầm';

  @override
  String get tabSettings => 'Cài đặt';

  @override
  String get tabLog => 'Nhật ký';

  @override
  String get quotaReached => 'đã hết hạn mức tháng';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String get delete => 'Xóa';

  @override
  String get edit => 'Sửa';

  @override
  String get paste => 'Dán';

  @override
  String get copy => 'Sao chép';

  @override
  String get close => 'Đóng';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Chấp nhận';

  @override
  String get refuse => 'Từ chối';

  @override
  String get replaceKey => 'Thay khóa';

  @override
  String get none => 'Không có';

  @override
  String get requiredField => 'Bắt buộc';

  @override
  String get portRange => 'Cổng từ 1 đến 65535';

  @override
  String get add => '+ Thêm';

  @override
  String get forget => 'Quên';

  @override
  String get port => 'Cổng';

  @override
  String get legendDown => 'nhận';

  @override
  String get legendUp => 'gửi';

  @override
  String get stateConnected => 'Đã kết nối';

  @override
  String stateAnonPerConn(int seconds) {
    return 'ẩn danh · $seconds giây mỗi kết nối';
  }

  @override
  String stateAnonCut(String time) {
    return 'ẩn danh · ngắt sau $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'phiên $id · $duration';
  }

  @override
  String get stateConnecting => 'Đang kết nối…';

  @override
  String get stateProbing => 'đang dò trình phân giải';

  @override
  String get stateDirect => 'SSH trực tiếp';

  @override
  String get stateDirectSub => 'không có đường hầm DNS · mạng có định tuyến';

  @override
  String get stateIdle => 'Đang chờ';

  @override
  String get stateIdleSub => 'phiên được mở khi có kết nối đầu tiên';

  @override
  String get connect => 'Kết nối';

  @override
  String get disconnect => 'Ngắt kết nối';

  @override
  String get directTipIdle =>
      'Khi mạng được định tuyến ra Internet: các terminal SSH mới kết nối thẳng tới máy chủ, không qua DNS (nhanh hơn nhiều). Các đường hầm trong thẻ Đường hầm luôn đi qua DNS.';

  @override
  String get directTipBusy =>
      'Hãy ngắt phiên DNS trước để chuyển sang SSH trực tiếp';

  @override
  String get directLabel => 'SSH trực tiếp, không qua DNS (mạng có định tuyến)';

  @override
  String get windowMinute => 'Phút vừa qua';

  @override
  String get windowHour => 'Giờ vừa qua';

  @override
  String get windowDay => 'Ngày vừa qua';

  @override
  String get windowAll => 'Từ khi khởi chạy';

  @override
  String get metricRtt => 'Độ trễ khứ hồi';

  @override
  String get metricLoss => 'Mất gói';

  @override
  String get metricQps => 'Yêu cầu/giây';

  @override
  String get metricInFlight => 'Đang chờ';

  @override
  String get metricEncoding => 'Mã hóa';

  @override
  String get metricResolver => 'Trình phân giải';

  @override
  String get systemLower => 'hệ thống';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening đang lắng nghe · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kết nối',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Không có đường hầm nào đang lắng nghe';

  @override
  String get listeningLower => 'đang lắng nghe';

  @override
  String get quotaMonth => 'Lưu lượng trong tháng';

  @override
  String get quotaNote =>
      'nhận + gửi qua đường hầm · đặt lại về 0 vào ngày 1 hằng tháng';

  @override
  String get gaugeUnit => 'KBIT/S · NHẬN';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Tốc độ: $down kbit/s nhận, $up kbit/s gửi';
  }

  @override
  String peakRate(String rate) {
    return 'đỉnh $rate kbit/s';
  }

  @override
  String get appStopped => 'ứng dụng đã dừng';

  @override
  String bytesB(String v) {
    return '$v B';
  }

  @override
  String bytesK(String v) {
    return '$v KB';
  }

  @override
  String bytesM(String v) {
    return '$v MB';
  }

  @override
  String bytesG(String v) {
    return '$v GB';
  }

  @override
  String durHM(int h, int m) {
    return '$h giờ $m phút';
  }

  @override
  String durM(int m) {
    return '$m phút';
  }

  @override
  String durS(int s) {
    return '$s giây';
  }

  @override
  String get encTitle => 'Mã hóa phản hồi DNS';

  @override
  String get encIntro =>
      'Dữ liệu từ máy chủ gửi xuống được truyền trong các phản hồi DNS. Kiểu mã hóa cho biết dữ liệu có dạng nào. Mỗi lần kết nối, ứng dụng thử từ kiểu hiệu quả nhất đến kiểu dễ chấp nhận nhất và giữ kiểu đầu tiên mà trình phân giải của bạn cho đi qua nguyên vẹn.';

  @override
  String get encRowRaw => 'byte thô: nhanh nhất';

  @override
  String get encRowB64 =>
      'base64, nếu trình phân giải làm hỏng các byte không in được';

  @override
  String get encRowAaaa => 'địa chỉ IPv6, nếu phản hồi TXT bị lọc';

  @override
  String get encRowA => 'địa chỉ IPv4: đi qua được mọi nơi, chậm nhất';

  @override
  String get encType => 'Loại';

  @override
  String get encThroughputHead => 'Tốc độ. ';

  @override
  String get encThroughputBody =>
      'Các cột cho biết dữ liệu hữu ích trong mỗi phản hồi. Tốc độ tải xuống gần như tỷ lệ thuận với chúng: với cùng số yêu cầu, txt-raw nhanh hơn a khoảng 4,5 lần. Chiều tải lên (128 byte mỗi yêu cầu) không phụ thuộc vào kiểu mã hóa.';

  @override
  String get enc1232Head => '1232 hoặc 512. ';

  @override
  String get enc1232Body =>
      'Kích thước phản hồi mà đường truyền tới bạn cho phép: 1232 byte với EDNS, nếu không là 512 (tốc độ thấp hơn khoảng ba lần).';

  @override
  String get encForceHead => 'Ép dùng một kiểu mã hóa ';

  @override
  String get encForceBody =>
      '(Cài đặt › Nâng cao) chỉ hữu ích khi “auto” chọn sai. Kiểu mã hóa quá tham vọng so với trình phân giải sẽ gây mất gói, hoặc không kết nối được.';

  @override
  String get encNoSession =>
      'Chưa có phiên nào mở: kiểu mã hóa sẽ được chọn ở lần kết nối tới.';

  @override
  String get welcome => 'Chào mừng đến với VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Các kết nối TCP của bạn đi qua DNS, nơi mọi thứ khác bị chặn.';

  @override
  String get cardAccount => 'Với tài khoản của tôi';

  @override
  String get cardAccountText =>
      'Mọi cổng được phép, không giới hạn thời gian. Hãy tạo mã thông báo trên cổng thông tin rồi dán vào đây.';

  @override
  String get cardAnon => 'Dùng thử ẩn danh';

  @override
  String get cardAnonText =>
      'Không cần tài khoản: chỉ ssh (cổng 22), phiên bị ngắt sau 2 phút.';

  @override
  String get apiToken => 'Mã thông báo API';

  @override
  String get noTokenYet =>
      'Chưa có mã thông báo? Hãy đăng nhập cổng thông tin https://www.vpnoverdns.com bằng Google.';

  @override
  String get openPortal => 'Đăng nhập hoặc tạo tài khoản';

  @override
  String get tokenRefusedTitle => 'Mã thông báo bị từ chối';

  @override
  String get tokenRefused =>
      'Mã thông báo này không còn hợp lệ: nó đã bị xóa, hoặc tài khoản của bạn đã bị xóa. Hãy tạo mã thông báo mới trên cổng thông tin và lưu vào Cài đặt › Tài khoản VPN-over-DNS, hoặc chuyển sang chế độ ẩn danh.';

  @override
  String get anonInfo =>
      'Dùng thử ẩn danh mở một phiên 2 phút tới cổng 22 của máy bạn chọn. Tài khoản miễn phí sẽ bỏ các giới hạn này.';

  @override
  String get pathTest => 'Kiểm tra đường truyền DNS';

  @override
  String get inProgress => 'đang thực hiện…';

  @override
  String testResult(String resolver, int ms) {
    return 'trình phân giải $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'không có phản hồi';

  @override
  String get testingText =>
      'Gửi vài yêu cầu tới máy chủ VPN-over-DNS qua trình phân giải của bạn…';

  @override
  String get testOkText => 'Máy chủ phản hồi qua trình phân giải của bạn.';

  @override
  String get testFailText =>
      'Trình phân giải của bạn không chuyển tiếp các yêu cầu của đường hầm: hãy chọn trình khác trong phần cài đặt.';

  @override
  String get continueButton => 'Tiếp tục';

  @override
  String get tokenInvalid =>
      'Mã thông báo không hợp lệ: nó bắt đầu bằng vod3_ và lấy từ cổng thông tin';

  @override
  String get permanentTunnels => 'Đường hầm thường trực';

  @override
  String get tunnelsIntro =>
      'Các đường hầm “khi khởi động” lắng nghe ngay khi ứng dụng chạy. Phiên DNS chỉ được mở ở kết nối cục bộ đầu tiên, rồi đóng lại sau vài phút không có kết nối.';

  @override
  String get newTunnelButton => '+ Đường hầm mới';

  @override
  String get noTunnelExample =>
      'Chưa có đường hầm nào. Ví dụ: cổng cục bộ 2222 tới mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: tài khoản của bạn chỉ cho phép các cổng $ports (cổng $port sẽ bị từ chối). Các cổng được đặt trên cổng thông tin.';
  }

  @override
  String get colName => 'Tên';

  @override
  String get colLocal => 'Lắng nghe cục bộ';

  @override
  String get colDest => 'Đích';

  @override
  String get colAuto => 'Khi khởi động';

  @override
  String get colState => 'Trạng thái';

  @override
  String get colTraffic => 'Lưu lượng';

  @override
  String get stoppedLower => 'đã dừng';

  @override
  String get portBusy => 'cổng cục bộ đang bận';

  @override
  String get errorLower => 'lỗi';

  @override
  String cutSuffix(String time) {
    return ' · ngắt sau $time';
  }

  @override
  String get deleteTunnelTitle => 'Xóa đường hầm?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” sẽ không còn lắng nghe.';
  }

  @override
  String get newTunnelTitle => 'Đường hầm mới';

  @override
  String get editTunnelTitle => 'Sửa đường hầm';

  @override
  String get tunnelNameHint => 'SSH ở nhà';

  @override
  String get bindAddress => 'Địa chỉ lắng nghe';

  @override
  String get localPort => 'Cổng cục bộ';

  @override
  String get bindHelp =>
      '127.0.0.1: chỉ máy này; 0.0.0.0: toàn bộ mạng cục bộ.';

  @override
  String get destination => 'Đích (tên hoặc địa chỉ)';

  @override
  String get listenAtStart => 'Lắng nghe khi ứng dụng khởi động';

  @override
  String get nameDestRequired => 'Cần có tên và đích';

  @override
  String get portsBetween => 'Cổng từ 1 đến 65535';

  @override
  String get copyForSupport => 'Sao chép để gửi hỗ trợ';

  @override
  String get logCopied => 'Đã sao chép nhật ký';

  @override
  String get searchLabel => 'Tìm kiếm';

  @override
  String get searchHint => 'tên, địa chỉ…';

  @override
  String get unnamed => '(chưa đặt tên)';

  @override
  String get unsavedChanges => 'Thay đổi chưa lưu';

  @override
  String get duplicateTip => 'Nhân bản máy chủ (tên kèm #1, #2…)';

  @override
  String get deleteHostTip => 'Xóa máy chủ';

  @override
  String get newHostButton => '+ Máy chủ mới';

  @override
  String importTip(String path) {
    return 'Nhập các máy chủ từ $path';
  }

  @override
  String importButton(String path) {
    return 'Nhập $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Hãy thêm một máy chủ, hoặc nhập $path của bạn.';
  }

  @override
  String get hostBase => 'Máy chủ';

  @override
  String get deleteHostTitle => 'Xóa máy chủ?';

  @override
  String deleteHostBody(String name) {
    return '“$name” và các bí mật đã lưu của nó sẽ bị xóa.';
  }

  @override
  String importNotFound(String path) {
    return 'Không tìm thấy $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Đã nhập $n máy chủ từ $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Không';

  @override
  String get persistAuto =>
      'Tự động (tmux, nếu không thì screen, nếu không thì zellij)';

  @override
  String get persistTitle => 'Phiên bền vững trên máy chủ';

  @override
  String get sessionName => 'Tên phiên';

  @override
  String get persistHelpOff =>
      'Với phiên bền vững, các chương trình của bạn vẫn chạy trên máy chủ khi mất kết nối và có thể tiếp tục phiên: ứng dụng tự kết nối lại và bạn thấy lại màn hình của mình.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Mỗi terminal tới máy chủ này có phiên riêng trên máy chủ: “$name-1”, “$name-2”… (số trống đầu tiên), được tạo nếu chưa có (lệnh khi khởi động chỉ chạy khi tạo phiên). Mất kết nối: tự động kết nối lại, tối đa 8 lần thử trong 4 phút. Đóng terminal thì phiên vẫn còn trên máy chủ: terminal tiếp theo sẽ tìm lại nó. $autoNoteĐể thoát mà không đóng phiên: hãy tách ra (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Tự động sẽ lấy công cụ đầu tiên được cài trên máy chủ; nếu không có công cụ nào, dùng shell thông thường.';

  @override
  String fillIn(String fields) {
    return 'Cần điền: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Cần điền (cài đặt đã lưu): $fields';
  }

  @override
  String get openSavedTip =>
      'Mở terminal với các cài đặt đã lưu; các thay đổi của bạn vẫn ở trong biểu mẫu';

  @override
  String get openWithoutSave => 'Mở terminal mà không lưu';

  @override
  String get openTerminal => 'Mở terminal';

  @override
  String get newHostTitle => 'Máy chủ mới';

  @override
  String get unsavedBanner => '● Thay đổi chưa lưu';

  @override
  String get cancelChangesTip =>
      'Hủy các thay đổi: biểu mẫu trở về cài đặt đã lưu';

  @override
  String fillBeforeSave(String fields) {
    return 'Cần điền trước khi lưu: $fields';
  }

  @override
  String get displayName => 'Tên hiển thị';

  @override
  String get hostField => 'Máy chủ (tên hoặc địa chỉ IPv4 / IPv6)';

  @override
  String get userField => 'Người dùng';

  @override
  String get authTitle => 'Xác thực';

  @override
  String get authInherit => 'Mặc định';

  @override
  String get authKey => 'Khóa SSH';

  @override
  String get authPassword => 'Mật khẩu';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Các khóa trong $dir';
  }

  @override
  String get privateKey => 'Khóa riêng tư';

  @override
  String passphraseLabel(String store) {
    return 'Cụm mật khẩu (lưu trong $store; để trống: sẽ hỏi nếu khóa có cụm mật khẩu)';
  }

  @override
  String passwordLabel(String store) {
    return 'Mật khẩu (lưu trong $store; để trống: hỏi mỗi lần kết nối)';
  }

  @override
  String get noPublicKey => 'không có khóa công khai (.pub) bên cạnh';

  @override
  String get copyPublicKey => 'Sao chép khóa công khai';

  @override
  String get publicKeyCopied => 'Đã sao chép khóa công khai';

  @override
  String get generateKey => 'Tạo khóa mới';

  @override
  String inheritText(String value) {
    return 'Xác thực mặc định, đặt trong Cài đặt: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'khóa $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'các khóa tiêu chuẩn trong $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Thử $path, id_ecdsa rồi id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Dấu vân tay của máy chủ:';

  @override
  String get fingerprintNone => 'được lưu ở lần kết nối đầu tiên';

  @override
  String fingerprintSeen(String date) {
    return '· thấy ngày $date';
  }

  @override
  String get forwardsTitle => 'Chuyển tiếp của máy chủ này (trong phiên SSH)';

  @override
  String get forwardsNone =>
      'Không có. Cục bộ (-L): một cổng của máy này tới một địa chỉ mà máy chủ nhìn thấy; từ xa (-R): một cổng của máy chủ tới máy này.';

  @override
  String get startupCommand => 'Lệnh khi khởi động';

  @override
  String get jumpHost => 'Máy chủ trung gian (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (giây, 0: tắt)';

  @override
  String get themeAndFont => 'Giao diện và phông chữ của terminal';

  @override
  String get themeNight => 'Tối';

  @override
  String get themeLight => 'Sáng';

  @override
  String themeOption(String theme, int size) {
    return '$theme · cỡ $size pt';
  }

  @override
  String get fwdLocal => 'Cục bộ -L';

  @override
  String get fwdRemote => 'Từ xa -R';

  @override
  String get portHint => 'cổng';

  @override
  String get destHostHint => 'máy chủ đích';

  @override
  String get hostOnlyProblem => 'Chỉ nhập máy chủ: cổng điền vào ô bên phải';

  @override
  String get removeForward => 'Xóa chuyển tiếp';

  @override
  String get missName => 'tên hiển thị';

  @override
  String get missHost => 'máy chủ';

  @override
  String get missPort => 'một cổng hợp lệ';

  @override
  String get missUser => 'người dùng';

  @override
  String get missKey => 'khóa riêng tư';

  @override
  String get missForwards =>
      'các chuyển tiếp (cổng từ 1 đến 65535, máy chủ đích)';

  @override
  String get cardAccountTitle => 'Tài khoản VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Mã thông báo API (tạo trên cổng thông tin)';

  @override
  String get saveToken => 'Lưu mã thông báo';

  @override
  String allowedPorts(String ports) {
    return 'Cổng được phép: $ports';
  }

  @override
  String get anonymousMode => 'Chế độ ẩn danh (chỉ ssh, phiên 2 phút)';

  @override
  String get tokenRemoved => 'Đã xóa mã thông báo';

  @override
  String tokenSaved(String store) {
    return 'Đã lưu mã thông báo vào $store';
  }

  @override
  String get cardResolver => 'Trình phân giải DNS';

  @override
  String get resolverNote => 'Trình phân giải ảnh hưởng nhiều nhất đến tốc độ.';

  @override
  String get measuring => 'Đang đo…';

  @override
  String get measureAll => 'Đo tất cả';

  @override
  String get enterResolverIp =>
      'Nhập địa chỉ IP của trình phân giải rồi nhấn Enter';

  @override
  String get invalidIp => 'Địa chỉ IP không hợp lệ';

  @override
  String resolverUsed(String ip) {
    return 'Đang dùng trình phân giải $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Hệ thống ($addr)';
  }

  @override
  String get notFoundLower => 'không tìm thấy';

  @override
  String get resolverCustom => 'Tùy chỉnh';

  @override
  String get customHint => 'địa chỉ IP của trình phân giải, rồi Enter';

  @override
  String get fasterResolver => 'Một trình phân giải nhanh hơn';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best phản hồi trung bình trong $ms ms.\nTrình bạn đang dùng, $current, $status.\n\nViệc thay đổi sẽ mở lại phiên hiện tại.';
  }

  @override
  String get notMeasured => 'chưa được đo';

  @override
  String answersIn(int ms) {
    return 'phản hồi trong $ms ms';
  }

  @override
  String get answersBadly => 'phản hồi không đúng';

  @override
  String staySame(String name) {
    return 'Giữ $name';
  }

  @override
  String switchTo(String name) {
    return 'Chuyển sang $name';
  }

  @override
  String systemNamed(String addr) {
    return 'hệ thống ($addr)';
  }

  @override
  String get noReplyFilter => 'không có phản hồi (đường hầm bị lọc?)';

  @override
  String lossSuffix(int loss) {
    return ' · mất $loss %';
  }

  @override
  String get cardSshAuth => 'Xác thực SSH mặc định';

  @override
  String get sshAuthNote =>
      'Được dùng bởi các máy chủ đặt ở “Mặc định” (lựa chọn của máy chủ mới).';

  @override
  String get cardApplication => 'Ứng dụng';

  @override
  String get launchAtLogin =>
      'Khởi chạy khi đăng nhập (cửa sổ ẩn, các đường hầm lắng nghe)';

  @override
  String get stayMenuBar => 'Giữ trong thanh menu khi đóng cửa sổ';

  @override
  String get stayTray => 'Giữ trong khay hệ thống khi đóng cửa sổ';

  @override
  String get autoReconnect =>
      'Tự động kết nối lại nếu phiên bị rớt khi đang có kết nối';

  @override
  String get notifyOnDrop => 'Thông báo khi một đường hầm hoặc phiên bị rớt';

  @override
  String get cardAdvanced => 'Nâng cao';

  @override
  String get parallel => 'Song song';

  @override
  String get maxRate => 'Số yêu cầu/giây tối đa';

  @override
  String get closeAfter => 'Đóng phiên sau (phút không có kết nối)';

  @override
  String get verboseLog => 'Nhật ký chi tiết';

  @override
  String get advancedNote =>
      'Trên 400 yêu cầu mỗi giây, các trình phân giải công cộng sẽ hạn chế địa chỉ của máy chủ. Kiểu mã hóa có hiệu lực ngay (phiên được mở lại); các cài đặt khác có hiệu lực ở phiên sau.';

  @override
  String get resolverSystemName => 'Hệ thống';

  @override
  String get copiedClipboard => 'Đã sao chép vào bảng nhớ tạm';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get reconnectPersistTip => 'Kết nối lại và tìm lại phiên';

  @override
  String get reconnectTip => 'Kết nối lại';

  @override
  String detachedTitle(String name) {
    return 'Phiên “$name” đã tách';
  }

  @override
  String detachedBody(String host) {
    return 'Phiên vẫn chạy trên $host và có thể tiếp tục ở chỗ bạn đã dừng.';
  }

  @override
  String get resumeSession => 'Tiếp tục phiên';

  @override
  String get statusConnectingDirect => 'đang kết nối trực tiếp…';

  @override
  String get statusConnectingDns => 'đang kết nối qua đường hầm DNS…';

  @override
  String get statusViaDirect => 'SSH trực tiếp, không qua DNS';

  @override
  String get statusViaDns => 'qua đường hầm DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · đã xác minh dấu vân tay';
  }

  @override
  String statusPersistent(String name) {
    return 'phiên bền vững “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'kết nối ẩn danh bị ngắt sau $time';
  }

  @override
  String get statusEnded => 'phiên đã kết thúc';

  @override
  String statusDetached(String name) {
    return 'phiên “$name” đã tách';
  }

  @override
  String get statusOnServer => 'vẫn chạy trên máy chủ';

  @override
  String get statusFailed => 'kết nối thất bại';

  @override
  String get closeSshTip => 'Đóng phiên SSH';

  @override
  String endSessionTitle(String name) {
    return 'Kết thúc phiên “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'Các chương trình đang chạy trong phiên này trên $host sẽ bị dừng.';
  }

  @override
  String get endSessionNotConnected =>
      'Thẻ này chưa kết nối: một kết nối sẽ được mở lại để làm việc này (hỏi mật khẩu hoặc cụm mật khẩu nếu chưa lưu). Nếu thất bại, thẻ vẫn bị đóng và phiên có thể còn lại trên máy chủ.';

  @override
  String get endButton => 'Kết thúc';

  @override
  String get detachButton => 'Tách ra';

  @override
  String get detachTip =>
      'Thẻ vẫn còn; phiên tiếp tục chạy trên máy chủ và có thể được tiếp tục sau';

  @override
  String endTip(String name) {
    return 'Dừng phiên “$name” trên máy chủ và đóng thẻ';
  }

  @override
  String get allTerminals => 'Tất cả terminal';

  @override
  String newTerminalTo(String host) {
    return 'Terminal mới tới $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Cần điền trong Máy chủ SSH: $fields';
  }

  @override
  String get newTerminal => 'Terminal mới';

  @override
  String hostIncomplete(String host) {
    return '$host (cần hoàn thiện)';
  }

  @override
  String get noHostMenu => 'Chưa có máy chủ: hãy thêm trong “Máy chủ SSH”';

  @override
  String get noSession => 'Chưa mở phiên SSH nào';

  @override
  String get chooseHostDirect =>
      'Hãy chọn một máy chủ: kết nối SSH trực tiếp, không qua đường hầm DNS.';

  @override
  String get chooseHostDns =>
      'Hãy chọn một máy chủ: kết nối đi qua đường hầm DNS.';

  @override
  String get manageHosts => 'Quản lý máy chủ';

  @override
  String get prevTerminals => 'Các terminal trước';

  @override
  String get nextTerminals => 'Các terminal sau';

  @override
  String get toAdd => 'cần hoàn thiện';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Phiên “$name” đã tách: phiên vẫn chạy trên $host và có thể được tiếp tục (nút Tiếp tục).';
  }

  @override
  String sayDetached(String name) {
    return 'Phiên “$name” đã tách: phiên vẫn chạy trên máy chủ và có thể được tiếp tục (nút Tiếp tục).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Đang kết nối tới $host:$port qua đường hầm DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Đã thiết lập phiên SSH trong $seconds giây';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Phiên bền vững “$name” ($tool): nếu mất kết nối, phiên vẫn chạy trên máy chủ và sẽ được tiếp tục khi kết nối lại.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Phiên “$name” vẫn chạy trên máy chủ: Tiếp tục sẽ mở lại (trong $seconds giây), mã thông báo của bạn sẽ bỏ giới hạn.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Đã ngắt kết nối. Phiên “$name” vẫn chạy trên máy chủ và có thể được tiếp tục (nút Tiếp tục).';
  }

  @override
  String get sayConnectionLost => 'Mất kết nối';

  @override
  String get sayEnded => 'Phiên đã kết thúc.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Để kết nối không giới hạn, hãy nhập mã thông báo của bạn trong Cài đặt › Tài khoản VPN-over-DNS và bỏ chọn “Chế độ ẩn danh”.';
  }

  @override
  String sayFailed(String error) {
    return 'Thất bại: $error';
  }

  @override
  String sayJump(String host) {
    return 'Chuyển tiếp qua $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Đang kết nối trực tiếp tới $host:$port (không qua đường hầm DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Không tìm thấy khóa: $path';
  }

  @override
  String askPassword(String host) {
    return 'Mật khẩu của $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Cụm mật khẩu của khóa $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Không đọc được khóa $path: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Khóa của $host đã thay đổi!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Kết nối lần đầu tới $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Khóa được đưa ra khác với khóa đã lưu. Có thể đây là một cuộc tấn công (nghe lén) hoặc máy chủ đã được cài đặt lại.';

  @override
  String get hostKeyFirstBody =>
      'Hãy kiểm tra dấu vân tay của khóa máy chủ trước khi chấp nhận:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Đã lưu: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Chuyển tiếp cục bộ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Máy chủ đã từ chối chuyển tiếp từ xa cổng $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Chuyển tiếp từ xa cổng $listen của máy chủ → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Không thể chuyển tiếp $type $listen: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: bỏ cuộc sau $tries lần thử. Phiên “$name” vẫn chạy trên máy chủ và có thể được tiếp tục (nút Tiếp tục).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: kết nối lại sau $delay giây (lần thử $n/$total), phiên vẫn chạy trên máy chủ và sẽ được tiếp tục…';
  }

  @override
  String sayEnding(String name) {
    return 'Đang kết thúc phiên “$name” trên máy chủ…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Đang kết thúc phiên “$name” trên máy chủ (kết nối mới)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Để kết thúc phiên “$name” trên máy chủ, một kết nối được mở lại.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Không thể kết thúc phiên “$name” trên $host ($error): thẻ đã đóng, nhưng phiên có thể vẫn chạy trên máy chủ (nó sẽ xuất hiện lại ở trạng thái đã tách ở lần kết nối tới máy chủ này).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Đã hủy kết nối lại. Phiên “$name” vẫn chạy trên máy chủ và có thể được tiếp tục (nút Tiếp tục).';
  }

  @override
  String sayResuming(String name) {
    return 'Đang tiếp tục phiên “$name”…';
  }

  @override
  String get errTooManyJumps => 'quá nhiều máy chủ trung gian (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Ở chế độ ẩn danh, máy chủ ngắt mỗi kết nối $seconds giây sau khi mở';
  }

  @override
  String logServiceError(String error) {
    return 'Dịch vụ: $error';
  }

  @override
  String logStarting(int n) {
    return 'Khởi động: $n đường hầm khi khởi động';
  }

  @override
  String logCannotStart(String error) {
    return 'Không thể khởi động dịch vụ: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Cài đặt bị từ chối: $error';
  }

  @override
  String get logDirectOn =>
      'SSH trực tiếp: các kết nối SSH mới đi thẳng tới máy chủ, không qua đường hầm DNS';

  @override
  String get logDirectOff =>
      'SSH qua DNS: các kết nối SSH mới đi qua đường hầm DNS';

  @override
  String get logTransportChanged =>
      'Đã đổi trình phân giải hoặc kiểu mã hóa: phiên được mở lại với cài đặt mới';

  @override
  String get errLocalPort => 'không thể mở cổng cục bộ';

  @override
  String logProbe(String encoding, String size) {
    return 'Dò: chọn $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Đang mở phiên DNS (trình phân giải $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Đã mở phiên ẩn danh $id: chỉ ssh, $seconds giây mỗi kết nối';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Đã mở phiên $id, cổng được phép: $ports';
  }

  @override
  String get logClosedForChange =>
      'Phiên đã đóng để đổi trình phân giải hoặc kiểu mã hóa: đang mở lại';

  @override
  String logSessionFailed(String reason) {
    return 'Phiên thất bại: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Phiên đã đóng: $reason';
  }

  @override
  String get logAnonEnded =>
      'Phiên ẩn danh đã kết thúc: đạt thời lượng tối đa. Hãy nhập mã thông báo của bạn trong Cài đặt › Tài khoản VPN-over-DNS để dùng phiên không giới hạn.';

  @override
  String get notifAnonEndedTitle => 'Phiên ẩn danh đã kết thúc';

  @override
  String get notifAnonEndedBody =>
      'Đã đạt thời lượng tối đa của phiên ẩn danh. Với mã thông báo của bạn (Cài đặt › Tài khoản VPN-over-DNS), các phiên không bị giới hạn.';

  @override
  String get notifDnsFailed => 'Không thể kết nối DNS';

  @override
  String get notifDnsClosed => 'Phiên DNS đã đóng';

  @override
  String get logReconnecting => 'Đang tự động kết nối lại…';

  @override
  String logServerMessage(String text) {
    return 'Tin nhắn từ máy chủ: $text';
  }

  @override
  String get notifServerMessage => 'Tin nhắn từ máy chủ VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Đường hầm “$name” đang lắng nghe tại $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Không thể lắng nghe tại $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Đường hầm không khả dụng';

  @override
  String logStream(int stream, String target) {
    return 'Luồng $stream đã kết nối tới $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Máy chủ đã từ chối kết nối tới $target: $reason';
  }

  @override
  String get notifRefused => 'Kết nối bị từ chối';

  @override
  String logServiceStopped(String error) {
    return 'Dịch vụ đã dừng: $error';
  }

  @override
  String keyExists(String path) {
    return '$path đã tồn tại: giữ nguyên (không ghi đè)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen thất bại: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Đã tạo khóa: $path';
  }

  @override
  String logTray(String error) {
    return 'Biểu tượng thanh menu không khả dụng: $error';
  }

  @override
  String get trayConnectedAnon => '● Đã kết nối · ẩn danh';

  @override
  String trayConnectedSession(String id) {
    return '● Đã kết nối · phiên $id';
  }

  @override
  String get trayConnecting => '◌ Đang kết nối…';

  @override
  String get trayIdle => '○ Đang chờ';

  @override
  String trayQuota(String used, String limit) {
    return 'Lưu lượng trong tháng: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Không có đường hầm';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · cổng :$port — $state';
  }

  @override
  String get trayOpenWindow => 'Mở cửa sổ';

  @override
  String get trayQuit => 'Thoát VPN-over-DNS';

  @override
  String get storeWindows => 'Trình quản lý thông tin xác thực';

  @override
  String get storeMac => 'Chuỗi khóa';

  @override
  String get storeOther => 'chuỗi khóa của hệ thống';

  @override
  String get persistToolsAuto => 'tmux, screen hoặc zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
