// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get tabTerminal => '终端';

  @override
  String get tabHosts => 'SSH 主机';

  @override
  String get tabTunnels => '隧道';

  @override
  String get tabSettings => '设置';

  @override
  String get tabLog => '日志';

  @override
  String get quotaReached => '本月配额已用完';

  @override
  String get cancel => '取消';

  @override
  String get save => '存储';

  @override
  String get delete => '删除';

  @override
  String get edit => '编辑';

  @override
  String get paste => '粘贴';

  @override
  String get copy => '拷贝';

  @override
  String get close => '关闭';

  @override
  String get ok => '好';

  @override
  String get accept => '接受';

  @override
  String get refuse => '拒绝';

  @override
  String get replaceKey => '替换密钥';

  @override
  String get none => '无';

  @override
  String get requiredField => '必填';

  @override
  String get portRange => '端口范围 1 至 65535';

  @override
  String get add => '+ 添加';

  @override
  String get forget => '忘记';

  @override
  String get port => '端口';

  @override
  String get legendDown => '接收';

  @override
  String get legendUp => '发送';

  @override
  String get stateConnected => '已连接';

  @override
  String stateAnonPerConn(int seconds) {
    return '匿名 · 每个连接 $seconds 秒';
  }

  @override
  String stateAnonCut(String time) {
    return '匿名 · $time后断开';
  }

  @override
  String stateSession(String id, String duration) {
    return '会话 $id · $duration';
  }

  @override
  String get stateConnecting => '正在连接…';

  @override
  String get stateProbing => '正在探测解析器';

  @override
  String get stateDirect => '直连 SSH';

  @override
  String get stateDirectSub => '无 DNS 隧道 · 已路由网络';

  @override
  String get stateIdle => '空闲';

  @override
  String get stateIdleSub => '首次连接时打开会话';

  @override
  String get connect => '连接';

  @override
  String get disconnect => '断开连接';

  @override
  String get directTipIdle =>
      '当网络可路由到互联网时：新的 SSH 终端直接连接主机，不经过 DNS（快得多）。“隧道”标签页中的隧道始终经过 DNS。';

  @override
  String get directTipBusy => '请先断开 DNS 会话，再切换到直连 SSH';

  @override
  String get directLabel => '直连 SSH，不经 DNS（已路由网络）';

  @override
  String get windowMinute => '最近一分钟';

  @override
  String get windowHour => '最近一小时';

  @override
  String get windowDay => '最近一天';

  @override
  String get windowAll => '自启动以来';

  @override
  String get metricRtt => '往返时间';

  @override
  String get metricLoss => '丢包';

  @override
  String get metricQps => '请求/秒';

  @override
  String get metricInFlight => '进行中';

  @override
  String get metricEncoding => '编码';

  @override
  String get metricResolver => '解析器';

  @override
  String get systemLower => '系统';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening 个在监听 · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个连接',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => '没有正在监听的隧道';

  @override
  String get listeningLower => '监听中';

  @override
  String get quotaMonth => '本月流量';

  @override
  String get quotaNote => '隧道内接收 + 发送 · 每月 1 日清零';

  @override
  String get gaugeUnit => 'KBIT/S · 接收';

  @override
  String gaugeSemantics(String down, String up) {
    return '速率：接收 $down kbit/s，发送 $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return '峰值 $rate kbit/s';
  }

  @override
  String get appStopped => '应用已停止';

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
    return '$h 小时 $m 分钟';
  }

  @override
  String durM(int m) {
    return '$m 分钟';
  }

  @override
  String durS(int s) {
    return '$s 秒';
  }

  @override
  String get encTitle => 'DNS 响应的编码';

  @override
  String get encIntro =>
      '从服务器下行的数据通过 DNS 响应传输。编码决定了数据的形式。每次连接时，应用会从最高效到最宽容依次尝试，并保留第一个能被您的解析器原样放行的编码。';

  @override
  String get encRowRaw => '原始字节：最快';

  @override
  String get encRowB64 => 'base64，适用于解析器破坏不可打印字节的情况';

  @override
  String get encRowAaaa => 'IPv6 地址，适用于 TXT 响应被过滤的情况';

  @override
  String get encRowA => 'IPv4 地址：通行无阻，最慢';

  @override
  String get encType => '类型';

  @override
  String get encThroughputHead => '吞吐量。 ';

  @override
  String get encThroughputBody =>
      '各列给出每个响应的有效数据量。下行吞吐量与之大致成正比：请求数相同时，txt-raw 比 a 快约 4.5 倍。上行（每个请求 128 字节）与编码无关。';

  @override
  String get enc1232Head => '1232 或 512。 ';

  @override
  String get enc1232Body =>
      '您到服务器的路径所允许的响应大小：支持 EDNS 时为 1232 字节，否则为 512 字节（吞吐量约为三分之一）。';

  @override
  String get encForceHead => '强制指定编码 ';

  @override
  String get encForceBody =>
      '（设置 › 高级）仅在“auto”选择不当时才有用。对解析器来说过于激进的编码会导致丢包，甚至完全无法连接。';

  @override
  String get encNoSession => '没有打开的会话：将在下次连接时选择编码。';

  @override
  String get welcome => '欢迎使用 VPN-over-DNS';

  @override
  String get welcomeSub => '在其他通信都被封锁的地方，您的 TCP 连接仍可通过 DNS 传输。';

  @override
  String get cardAccount => '使用我的账户';

  @override
  String get cardAccountText => '所有授权端口，不限时长。请在门户网站创建令牌，然后粘贴到此处。';

  @override
  String get cardAnon => '匿名试用';

  @override
  String get cardAnonText => '无需账户：仅限 ssh（端口 22），会话 2 分钟后断开。';

  @override
  String get apiToken => 'API 令牌';

  @override
  String get noTokenYet =>
      '还没有令牌？请使用 Google 登录门户网站 https://www.vpnoverdns.com。';

  @override
  String get openPortal => '登录或创建账户';

  @override
  String get tokenRefusedTitle => '令牌被拒绝';

  @override
  String get tokenRefused =>
      '此令牌已失效：它已被删除，或您的账户已被删除。请在门户网站上创建新令牌并保存到“设置 › VPN-over-DNS 账户”，或切换到匿名模式。';

  @override
  String get anonInfo => '匿名试用会打开一个 2 分钟的会话，连接到您所选机器的端口 22。免费账户可解除这些限制。';

  @override
  String get pathTest => 'DNS 路径测试';

  @override
  String get inProgress => '进行中…';

  @override
  String testResult(String resolver, int ms) {
    return '解析器 $resolver · $ms ms';
  }

  @override
  String get noAnswer => '无响应';

  @override
  String get testingText => '正在通过您的解析器向 VPN-over-DNS 服务器发送几个请求…';

  @override
  String get testOkText => '服务器通过您的解析器正常响应。';

  @override
  String get testFailText => '您的解析器不转发隧道请求：请在设置中选择另一个。';

  @override
  String get continueButton => '继续';

  @override
  String get tokenInvalid => '令牌无效：令牌以 vod3_ 开头，由门户网站签发';

  @override
  String get permanentTunnels => '常驻隧道';

  @override
  String get tunnelsIntro =>
      '“启动时”隧道在应用启动后立即开始监听。DNS 会话仅在首次本地连接时打开，在若干分钟无连接后关闭。';

  @override
  String get newTunnelButton => '+ 新建隧道';

  @override
  String get noTunnelExample =>
      '没有隧道。示例：本地端口 2222 到 mon-serveur.example.com:22。';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”：您的账户仅允许端口 $ports（端口 $port 将被拒绝）。端口在门户网站上设置。';
  }

  @override
  String get colName => '名称';

  @override
  String get colLocal => '本地监听';

  @override
  String get colDest => '目标';

  @override
  String get colAuto => '启动时';

  @override
  String get colState => '状态';

  @override
  String get colTraffic => '流量';

  @override
  String get stoppedLower => '已停止';

  @override
  String get portBusy => '本地端口被占用';

  @override
  String get errorLower => '错误';

  @override
  String cutSuffix(String time) {
    return ' · $time后断开';
  }

  @override
  String get deleteTunnelTitle => '删除此隧道？';

  @override
  String deleteTunnelBody(String name) {
    return '“$name”将不再监听。';
  }

  @override
  String get newTunnelTitle => '新建隧道';

  @override
  String get editTunnelTitle => '编辑隧道';

  @override
  String get tunnelNameHint => '家里的 SSH';

  @override
  String get bindAddress => '监听地址';

  @override
  String get localPort => '本地端口';

  @override
  String get bindHelp => '127.0.0.1：仅本机；0.0.0.0：整个本地网络。';

  @override
  String get destination => '目标（名称或地址）';

  @override
  String get listenAtStart => '应用启动时开始监听';

  @override
  String get nameDestRequired => '名称和目标为必填项';

  @override
  String get portsBetween => '端口范围 1 至 65535';

  @override
  String get copyForSupport => '拷贝以供技术支持';

  @override
  String get logCopied => '日志已拷贝';

  @override
  String get searchLabel => '搜索';

  @override
  String get searchHint => '名称、地址…';

  @override
  String get unnamed => '（未命名）';

  @override
  String get unsavedChanges => '未存储的更改';

  @override
  String get duplicateTip => '复制主机（名称后加 #1、#2…）';

  @override
  String get deleteHostTip => '删除主机';

  @override
  String get newHostButton => '+ 新建主机';

  @override
  String importTip(String path) {
    return '导入 $path 中的主机';
  }

  @override
  String importButton(String path) {
    return '导入 $path';
  }

  @override
  String emptyHosts(String path) {
    return '请添加主机，或导入您的 $path。';
  }

  @override
  String get hostBase => '主机';

  @override
  String get deleteHostTitle => '删除此主机？';

  @override
  String deleteHostBody(String name) {
    return '“$name”及其已存储的机密信息将被删除。';
  }

  @override
  String importNotFound(String path) {
    return '找不到 $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已从 $path 导入 $n 台主机',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => '否';

  @override
  String get persistAuto => '自动（tmux，否则 screen，否则 zellij）';

  @override
  String get persistTitle => '服务器上的持久会话';

  @override
  String get sessionName => '会话名称';

  @override
  String get persistHelpOff =>
      '使用持久会话时，连接中断后您的程序仍会在服务器上继续运行，且会话可以恢复：应用会自动重新连接，您的屏幕内容原样保留。';

  @override
  String persistHelpOn(String name, String autoNote) {
    return '连接到此主机的每个终端在服务器上都有自己的会话：“$name-1”、“$name-2”…（取第一个空闲编号），不存在时自动创建（启动命令仅在创建时运行）。连接中断时自动重连，4 分钟内最多尝试 8 次。关闭终端后，其会话仍保留在服务器上，下一个终端会重新找到它。$autoNote要在不关闭会话的情况下退出，请分离（tmux：Ctrl-b d，screen：Ctrl-a d，zellij：Ctrl-o d）。';
  }

  @override
  String get persistAutoNote => '“自动”会使用服务器上安装的第一个工具；若一个都没有，则使用普通 shell。';

  @override
  String fillIn(String fields) {
    return '待填写：$fields';
  }

  @override
  String fillInSaved(String fields) {
    return '待填写（已存储的设置）：$fields';
  }

  @override
  String get openSavedTip => '使用已存储的设置打开终端；表单中的修改会保留';

  @override
  String get openWithoutSave => '不存储直接打开终端';

  @override
  String get openTerminal => '打开终端';

  @override
  String get newHostTitle => '新建主机';

  @override
  String get unsavedBanner => '● 未存储的更改';

  @override
  String get cancelChangesTip => '撤销更改：表单恢复为已存储的设置';

  @override
  String fillBeforeSave(String fields) {
    return '存储前需填写：$fields';
  }

  @override
  String get displayName => '显示名称';

  @override
  String get hostField => '主机（名称或 IPv4 / IPv6 地址）';

  @override
  String get userField => '用户';

  @override
  String get authTitle => '身份验证';

  @override
  String get authInherit => '默认';

  @override
  String get authKey => 'SSH 密钥';

  @override
  String get authPassword => '密码';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir 中的密钥';
  }

  @override
  String get privateKey => '私钥';

  @override
  String passphraseLabel(String store) {
    return '密码短语（保存在$store中；留空：若密钥设有密码短语则每次询问）';
  }

  @override
  String passwordLabel(String store) {
    return '密码（保存在$store中；留空：每次连接时询问）';
  }

  @override
  String get noPublicKey => '旁边没有公钥（.pub）';

  @override
  String get copyPublicKey => '拷贝公钥';

  @override
  String get publicKeyCopied => '公钥已拷贝';

  @override
  String get generateKey => '生成新密钥';

  @override
  String inheritText(String value) {
    return '默认身份验证，在“设置”中指定：$value。';
  }

  @override
  String defaultAuthKey(String path) {
    return '密钥 $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir 中的标准密钥（id_ed25519、id_ecdsa、id_rsa）';
  }

  @override
  String triesKeys(String path) {
    return '依次尝试 $path、id_ecdsa、id_rsa。';
  }

  @override
  String get fingerprintLabel => '服务器指纹：';

  @override
  String get fingerprintNone => '首次连接时存储';

  @override
  String fingerprintSeen(String date) {
    return '· 于 $date 见到';
  }

  @override
  String get forwardsTitle => '此主机的转发（在 SSH 会话中）';

  @override
  String get forwardsNone =>
      '无。本地（-L）：本机的一个端口转到服务器可见的某个地址；远程（-R）：服务器的一个端口转到本机。';

  @override
  String get startupCommand => '启动命令';

  @override
  String get jumpHost => '跳板机（ProxyJump）';

  @override
  String get keepalive => 'Keepalive（秒，0：不启用）';

  @override
  String get themeAndFont => '终端主题和字体';

  @override
  String get themeNight => '夜间';

  @override
  String get themeLight => '浅色';

  @override
  String themeOption(String theme, int size) {
    return '$theme（$size pt）';
  }

  @override
  String get fwdLocal => '本地 -L';

  @override
  String get fwdRemote => '远程 -R';

  @override
  String get portHint => '端口';

  @override
  String get destHostHint => '目标主机';

  @override
  String get hostOnlyProblem => '只填主机：端口填在右侧的字段中';

  @override
  String get removeForward => '删除转发';

  @override
  String get missName => '显示名称';

  @override
  String get missHost => '主机';

  @override
  String get missPort => '有效的端口';

  @override
  String get missUser => '用户';

  @override
  String get missKey => '私钥';

  @override
  String get missForwards => '转发（端口 1 至 65535，目标主机）';

  @override
  String get cardAccountTitle => 'VPN-over-DNS 账户';

  @override
  String get apiTokenCreated => 'API 令牌（在门户网站创建）';

  @override
  String get saveToken => '存储令牌';

  @override
  String allowedPorts(String ports) {
    return '允许的端口：$ports';
  }

  @override
  String get anonymousMode => '匿名模式（仅 ssh，会话 2 分钟）';

  @override
  String get tokenRemoved => '令牌已删除';

  @override
  String tokenSaved(String store) {
    return '令牌已保存到$store';
  }

  @override
  String get cardResolver => 'DNS 解析器';

  @override
  String get resolverNote => '解析器对吞吐量的影响最大。';

  @override
  String get measuring => '正在测量…';

  @override
  String get measureAll => '全部测量';

  @override
  String get enterResolverIp => '请输入解析器的 IP 地址，然后按回车键';

  @override
  String get invalidIp => 'IP 地址无效';

  @override
  String resolverUsed(String ip) {
    return '正在使用解析器 $ip';
  }

  @override
  String resolverSystem(String addr) {
    return '系统（$addr）';
  }

  @override
  String get notFoundLower => '未找到';

  @override
  String get resolverCustom => '自定义';

  @override
  String get customHint => '解析器 IP 地址，然后按回车键';

  @override
  String get fasterResolver => '更快的解析器';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best 的平均响应时间为 $ms ms。\n您正在使用的 $current$status。\n\n更改后会重新打开当前会话。';
  }

  @override
  String get notMeasured => '尚未测量';

  @override
  String answersIn(int ms) {
    return '响应时间为 $ms ms';
  }

  @override
  String get answersBadly => '响应不正常';

  @override
  String staySame(String name) {
    return '继续使用 $name';
  }

  @override
  String switchTo(String name) {
    return '切换到 $name';
  }

  @override
  String systemNamed(String addr) {
    return '系统（$addr）';
  }

  @override
  String get noReplyFilter => '无响应（隧道被过滤？）';

  @override
  String lossSuffix(int loss) {
    return ' · 丢包 $loss %';
  }

  @override
  String get cardSshAuth => '默认 SSH 身份验证';

  @override
  String get sshAuthNote => '供设为“默认”的主机使用（新主机的默认选择）。';

  @override
  String get cardApplication => '应用';

  @override
  String get launchAtLogin => '登录时启动（窗口隐藏，隧道开始监听）';

  @override
  String get stayMenuBar => '关闭窗口后仍保留在菜单栏中';

  @override
  String get stayTray => '关闭窗口后仍保留在通知区域中';

  @override
  String get autoReconnect => '连接过程中会话中断时自动重新连接';

  @override
  String get notifyOnDrop => '隧道或会话中断时通知';

  @override
  String get cardAdvanced => '高级';

  @override
  String get parallel => '并行数';

  @override
  String get maxRate => '最大请求/秒';

  @override
  String get closeAfter => '无连接多少分钟后关闭会话';

  @override
  String get verboseLog => '详细日志';

  @override
  String get advancedNote =>
      '超过每秒 400 个请求时，公共解析器会限制服务器的地址。编码立即生效（会话将重新打开）；其他设置在下次会话时生效。';

  @override
  String get resolverSystemName => '系统';

  @override
  String get copiedClipboard => '已拷贝到剪贴板';

  @override
  String get resume => '恢复';

  @override
  String get reconnectPersistTip => '重新连接并找回会话';

  @override
  String get reconnectTip => '重新连接';

  @override
  String detachedTitle(String name) {
    return '会话“$name”已分离';
  }

  @override
  String detachedBody(String host) {
    return '它仍在 $host 上运行，可以从您离开的地方恢复。';
  }

  @override
  String get resumeSession => '恢复会话';

  @override
  String get statusConnectingDirect => '正在直接连接…';

  @override
  String get statusConnectingDns => '正在通过 DNS 隧道连接…';

  @override
  String get statusViaDirect => '直连 SSH，不经 DNS';

  @override
  String get statusViaDns => '通过 DNS 隧道';

  @override
  String statusFingerprint(String via) {
    return '$via · 指纹已验证';
  }

  @override
  String statusPersistent(String name) {
    return '持久会话“$name”';
  }

  @override
  String statusAnonCut(String time) {
    return '匿名连接将在 $time 后断开';
  }

  @override
  String get statusEnded => '会话已结束';

  @override
  String statusDetached(String name) {
    return '会话“$name”已分离';
  }

  @override
  String get statusOnServer => '它仍在服务器上运行';

  @override
  String get statusFailed => '连接失败';

  @override
  String get closeSshTip => '关闭 SSH 会话';

  @override
  String endSessionTitle(String name) {
    return '结束会话“$name”？';
  }

  @override
  String endSessionBody(String host) {
    return '此会话在 $host 上运行的程序将被停止。';
  }

  @override
  String get endSessionNotConnected =>
      '此标签页未连接：为此将重新打开一个连接（若未保存，会询问密码或密码短语）。若失败，标签页仍会关闭，会话可能仍留在服务器上。';

  @override
  String get endButton => '结束';

  @override
  String get detachButton => '分离';

  @override
  String get detachTip => '标签页保留；会话在服务器上继续运行，之后可以恢复';

  @override
  String endTip(String name) {
    return '停止服务器上的会话“$name”并关闭标签页';
  }

  @override
  String get allTerminals => '所有终端';

  @override
  String newTerminalTo(String host) {
    return '连接到 $host 的新终端';
  }

  @override
  String fillInHosts(String fields) {
    return '请在“SSH 主机”中填写：$fields';
  }

  @override
  String get newTerminal => '新建终端';

  @override
  String hostIncomplete(String host) {
    return '$host（待补充）';
  }

  @override
  String get noHostMenu => '没有主机：请在“SSH 主机”中添加';

  @override
  String get noSession => '没有打开的 SSH 会话';

  @override
  String get chooseHostDirect => '请选择主机：直接 SSH 连接，不经 DNS 隧道。';

  @override
  String get chooseHostDns => '请选择主机：连接将经过 DNS 隧道。';

  @override
  String get manageHosts => '管理主机';

  @override
  String get prevTerminals => '上一组终端';

  @override
  String get nextTerminals => '下一组终端';

  @override
  String get toAdd => '待补充';

  @override
  String sayDetachedHost(String name, String host) {
    return '会话“$name”已分离：它仍在 $host 上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayDetached(String name) {
    return '会话“$name”已分离：它仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return '正在通过 DNS 隧道连接 $host:$port…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH 会话已在 $seconds 秒内建立';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '持久会话“$name”（$tool）：若连接中断，它会在服务器上继续运行，并在重新连接时恢复。';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit。会话“$name”仍在服务器上运行：点“恢复”可重新打开（$seconds 秒），使用令牌可取消限制。';
  }

  @override
  String sayDisconnected(String name) {
    return '已断开连接。会话“$name”仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String get sayConnectionLost => '连接中断';

  @override
  String get sayEnded => '会话已结束。';

  @override
  String sayAnonLimit(String limit) {
    return '$limit。若要不受限制地连接，请在“设置 › VPN-over-DNS 账户”中填入您的令牌，并取消勾选“匿名模式”。';
  }

  @override
  String sayFailed(String error) {
    return '失败：$error';
  }

  @override
  String sayJump(String host) {
    return '经 $host 跳转…';
  }

  @override
  String sayDirect(String host, int port) {
    return '正在直接连接 $host:$port（不经 DNS 隧道）…';
  }

  @override
  String sayKeyMissing(String path) {
    return '找不到密钥：$path';
  }

  @override
  String askPassword(String host) {
    return '$host 的密码';
  }

  @override
  String askPassphrase(String path) {
    return '密钥 $path 的密码短语';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return '无法读取密钥 $path：$error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host 的密钥已更改！';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '首次连接 $host';
  }

  @override
  String get hostKeyChangedBody =>
      '服务器出示的密钥与已存储的不同。这可能是攻击（中间人拦截），也可能是服务器重装了系统。';

  @override
  String get hostKeyFirstBody => '接受之前，请核对服务器密钥的指纹：';

  @override
  String hostKeyStored(String fingerprint) {
    return '已存储：$fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return '本地转发 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return '服务器拒绝了端口 $port 的远程转发';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return '远程转发 服务器端口 $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '无法建立$type转发 $listen：$error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why：尝试 $tries 次后放弃。会话“$name”仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why：将在 $delay 秒后重新连接（第 $n/$total 次尝试），会话仍在服务器上运行，并将恢复…';
  }

  @override
  String sayEnding(String name) {
    return '正在结束服务器上的会话“$name”…';
  }

  @override
  String sayEndingNew(String name) {
    return '正在结束服务器上的会话“$name”（新连接）…';
  }

  @override
  String askWhyEnd(String name) {
    return '为了结束服务器上的会话“$name”，将重新打开一个连接。';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '无法结束 $host 上的会话“$name”（$error）：标签页已关闭，但会话可能仍在服务器上运行（下次连接此主机时，它会以分离状态重新出现）。';
  }

  @override
  String sayRetryCancelled(String name) {
    return '已取消重新连接。会话“$name”仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayResuming(String name) {
    return '正在恢复会话“$name”…';
  }

  @override
  String get errTooManyJumps => '跳转次数过多（ProxyJump）';

  @override
  String anonymousLimit(int seconds) {
    return '在匿名模式下，每个连接在打开 $seconds 秒后会被服务器断开';
  }

  @override
  String logServiceError(String error) {
    return '服务：$error';
  }

  @override
  String logStarting(int n) {
    return '启动：$n 个启动时隧道';
  }

  @override
  String logCannotStart(String error) {
    return '无法启动服务：$error';
  }

  @override
  String logSettingsRefused(String error) {
    return '设置被拒绝：$error';
  }

  @override
  String get logDirectOn => '直连 SSH：新的 SSH 连接直接连到主机，不经 DNS 隧道';

  @override
  String get logDirectOff => '通过 DNS 的 SSH：新的 SSH 连接经过 DNS 隧道';

  @override
  String get logTransportChanged => '解析器或编码已更改：将用新设置重新打开会话';

  @override
  String get errLocalPort => '无法打开本地端口';

  @override
  String logProbe(String encoding, String size) {
    return '探测：选用 $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return '正在打开 DNS 会话（解析器 $resolver）…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return '匿名会话 $id 已打开：仅 ssh，每个连接 $seconds 秒';
  }

  @override
  String logOpened(int id, String ports) {
    return '会话 $id 已打开，允许的端口：$ports';
  }

  @override
  String get logClosedForChange => '为更换解析器或编码，会话已关闭：正在重新打开';

  @override
  String logSessionFailed(String reason) {
    return '会话失败：$reason';
  }

  @override
  String logSessionClosed(String reason) {
    return '会话已关闭：$reason';
  }

  @override
  String get logAnonEnded =>
      '匿名会话已结束：已达到最长时间。请在“设置 › VPN-over-DNS 账户”中填入令牌，以获得不受限制的会话。';

  @override
  String get notifAnonEndedTitle => '匿名会话已结束';

  @override
  String get notifAnonEndedBody =>
      '已达到匿名会话的最长时间。使用您的令牌（设置 › VPN-over-DNS 账户），会话不受限制。';

  @override
  String get notifDnsFailed => '无法建立 DNS 连接';

  @override
  String get notifDnsClosed => 'DNS 会话已关闭';

  @override
  String get logReconnecting => '正在自动重新连接…';

  @override
  String logServerMessage(String text) {
    return '服务器消息：$text';
  }

  @override
  String get notifServerMessage => '来自 VPN-over-DNS 服务器的消息';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return '隧道“$name”正在 $bind:$port 上监听 → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '无法在 $bind 上监听：$error';
  }

  @override
  String get notifTunnelDown => '隧道不可用';

  @override
  String logStream(int stream, String target) {
    return '流 $stream 已连接到 $target';
  }

  @override
  String logRefused(String target, String reason) {
    return '服务器拒绝了到 $target 的连接：$reason';
  }

  @override
  String get notifRefused => '连接被拒绝';

  @override
  String logServiceStopped(String error) {
    return '服务已停止：$error';
  }

  @override
  String keyExists(String path) {
    return '$path 已存在：已保留（未覆盖）';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen 失败：$error';
  }

  @override
  String keyCreated(String path) {
    return '已创建密钥：$path';
  }

  @override
  String logTray(String error) {
    return '菜单栏图标不可用：$error';
  }

  @override
  String get trayConnectedAnon => '● 已连接 · 匿名';

  @override
  String trayConnectedSession(String id) {
    return '● 已连接 · 会话 $id';
  }

  @override
  String get trayConnecting => '◌ 正在连接…';

  @override
  String get trayIdle => '○ 空闲';

  @override
  String trayQuota(String used, String limit) {
    return '本月流量：$used / $limit';
  }

  @override
  String get trayNoTunnel => '没有隧道';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name（:$port）— $state';
  }

  @override
  String get trayOpenWindow => '打开窗口';

  @override
  String get trayQuit => '退出 VPN-over-DNS';

  @override
  String get storeWindows => '凭据管理器';

  @override
  String get storeMac => '钥匙串';

  @override
  String get storeOther => '系统密钥环';

  @override
  String get persistToolsAuto => 'tmux、screen 或 zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get tabTerminal => '终端';

  @override
  String get tabHosts => 'SSH 主机';

  @override
  String get tabTunnels => '隧道';

  @override
  String get tabSettings => '设置';

  @override
  String get tabLog => '日志';

  @override
  String get quotaReached => '本月配额已用完';

  @override
  String get cancel => '取消';

  @override
  String get save => '存储';

  @override
  String get delete => '删除';

  @override
  String get edit => '编辑';

  @override
  String get paste => '粘贴';

  @override
  String get copy => '拷贝';

  @override
  String get close => '关闭';

  @override
  String get ok => '好';

  @override
  String get accept => '接受';

  @override
  String get refuse => '拒绝';

  @override
  String get replaceKey => '替换密钥';

  @override
  String get none => '无';

  @override
  String get requiredField => '必填';

  @override
  String get portRange => '端口范围 1 至 65535';

  @override
  String get add => '+ 添加';

  @override
  String get forget => '忘记';

  @override
  String get port => '端口';

  @override
  String get legendDown => '接收';

  @override
  String get legendUp => '发送';

  @override
  String get stateConnected => '已连接';

  @override
  String stateAnonPerConn(int seconds) {
    return '匿名 · 每个连接 $seconds 秒';
  }

  @override
  String stateAnonCut(String time) {
    return '匿名 · $time后断开';
  }

  @override
  String stateSession(String id, String duration) {
    return '会话 $id · $duration';
  }

  @override
  String get stateConnecting => '正在连接…';

  @override
  String get stateProbing => '正在探测解析器';

  @override
  String get stateDirect => '直连 SSH';

  @override
  String get stateDirectSub => '无 DNS 隧道 · 已路由网络';

  @override
  String get stateIdle => '空闲';

  @override
  String get stateIdleSub => '首次连接时打开会话';

  @override
  String get connect => '连接';

  @override
  String get disconnect => '断开连接';

  @override
  String get directTipIdle =>
      '当网络可路由到互联网时：新的 SSH 终端直接连接主机，不经过 DNS（快得多）。“隧道”标签页中的隧道始终经过 DNS。';

  @override
  String get directTipBusy => '请先断开 DNS 会话，再切换到直连 SSH';

  @override
  String get directLabel => '直连 SSH，不经 DNS（已路由网络）';

  @override
  String get windowMinute => '最近一分钟';

  @override
  String get windowHour => '最近一小时';

  @override
  String get windowDay => '最近一天';

  @override
  String get windowAll => '自启动以来';

  @override
  String get metricRtt => '往返时间';

  @override
  String get metricLoss => '丢包';

  @override
  String get metricQps => '请求/秒';

  @override
  String get metricInFlight => '进行中';

  @override
  String get metricEncoding => '编码';

  @override
  String get metricResolver => '解析器';

  @override
  String get systemLower => '系统';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening 个在监听 · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个连接',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => '没有正在监听的隧道';

  @override
  String get listeningLower => '监听中';

  @override
  String get quotaMonth => '本月流量';

  @override
  String get quotaNote => '隧道内接收 + 发送 · 每月 1 日清零';

  @override
  String get gaugeUnit => 'KBIT/S · 接收';

  @override
  String gaugeSemantics(String down, String up) {
    return '速率：接收 $down kbit/s，发送 $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return '峰值 $rate kbit/s';
  }

  @override
  String get appStopped => '应用已停止';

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
    return '$h 小时 $m 分钟';
  }

  @override
  String durM(int m) {
    return '$m 分钟';
  }

  @override
  String durS(int s) {
    return '$s 秒';
  }

  @override
  String get encTitle => 'DNS 响应的编码';

  @override
  String get encIntro =>
      '从服务器下行的数据通过 DNS 响应传输。编码决定了数据的形式。每次连接时，应用会从最高效到最宽容依次尝试，并保留第一个能被您的解析器原样放行的编码。';

  @override
  String get encRowRaw => '原始字节：最快';

  @override
  String get encRowB64 => 'base64，适用于解析器破坏不可打印字节的情况';

  @override
  String get encRowAaaa => 'IPv6 地址，适用于 TXT 响应被过滤的情况';

  @override
  String get encRowA => 'IPv4 地址：通行无阻，最慢';

  @override
  String get encType => '类型';

  @override
  String get encThroughputHead => '吞吐量。 ';

  @override
  String get encThroughputBody =>
      '各列给出每个响应的有效数据量。下行吞吐量与之大致成正比：请求数相同时，txt-raw 比 a 快约 4.5 倍。上行（每个请求 128 字节）与编码无关。';

  @override
  String get enc1232Head => '1232 或 512。 ';

  @override
  String get enc1232Body =>
      '您到服务器的路径所允许的响应大小：支持 EDNS 时为 1232 字节，否则为 512 字节（吞吐量约为三分之一）。';

  @override
  String get encForceHead => '强制指定编码 ';

  @override
  String get encForceBody =>
      '（设置 › 高级）仅在“auto”选择不当时才有用。对解析器来说过于激进的编码会导致丢包，甚至完全无法连接。';

  @override
  String get encNoSession => '没有打开的会话：将在下次连接时选择编码。';

  @override
  String get welcome => '欢迎使用 VPN-over-DNS';

  @override
  String get welcomeSub => '在其他通信都被封锁的地方，您的 TCP 连接仍可通过 DNS 传输。';

  @override
  String get cardAccount => '使用我的账户';

  @override
  String get cardAccountText => '所有授权端口，不限时长。请在门户网站创建令牌，然后粘贴到此处。';

  @override
  String get cardAnon => '匿名试用';

  @override
  String get cardAnonText => '无需账户：仅限 ssh（端口 22），会话 2 分钟后断开。';

  @override
  String get apiToken => 'API 令牌';

  @override
  String get noTokenYet =>
      '还没有令牌？请使用 Google 登录门户网站 https://www.vpnoverdns.com。';

  @override
  String get openPortal => '登录或创建账户';

  @override
  String get tokenRefusedTitle => '令牌被拒绝';

  @override
  String get tokenRefused =>
      '此令牌已失效：它已被删除，或您的账户已被删除。请在门户网站上创建新令牌并保存到“设置 › VPN-over-DNS 账户”，或切换到匿名模式。';

  @override
  String get anonInfo => '匿名试用会打开一个 2 分钟的会话，连接到您所选机器的端口 22。免费账户可解除这些限制。';

  @override
  String get pathTest => 'DNS 路径测试';

  @override
  String get inProgress => '进行中…';

  @override
  String testResult(String resolver, int ms) {
    return '解析器 $resolver · $ms ms';
  }

  @override
  String get noAnswer => '无响应';

  @override
  String get testingText => '正在通过您的解析器向 VPN-over-DNS 服务器发送几个请求…';

  @override
  String get testOkText => '服务器通过您的解析器正常响应。';

  @override
  String get testFailText => '您的解析器不转发隧道请求：请在设置中选择另一个。';

  @override
  String get continueButton => '继续';

  @override
  String get tokenInvalid => '令牌无效：令牌以 vod3_ 开头，由门户网站签发';

  @override
  String get permanentTunnels => '常驻隧道';

  @override
  String get tunnelsIntro =>
      '“启动时”隧道在应用启动后立即开始监听。DNS 会话仅在首次本地连接时打开，在若干分钟无连接后关闭。';

  @override
  String get newTunnelButton => '+ 新建隧道';

  @override
  String get noTunnelExample =>
      '没有隧道。示例：本地端口 2222 到 mon-serveur.example.com:22。';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”：您的账户仅允许端口 $ports（端口 $port 将被拒绝）。端口在门户网站上设置。';
  }

  @override
  String get colName => '名称';

  @override
  String get colLocal => '本地监听';

  @override
  String get colDest => '目标';

  @override
  String get colAuto => '启动时';

  @override
  String get colState => '状态';

  @override
  String get colTraffic => '流量';

  @override
  String get stoppedLower => '已停止';

  @override
  String get portBusy => '本地端口被占用';

  @override
  String get errorLower => '错误';

  @override
  String cutSuffix(String time) {
    return ' · $time后断开';
  }

  @override
  String get deleteTunnelTitle => '删除此隧道？';

  @override
  String deleteTunnelBody(String name) {
    return '“$name”将不再监听。';
  }

  @override
  String get newTunnelTitle => '新建隧道';

  @override
  String get editTunnelTitle => '编辑隧道';

  @override
  String get tunnelNameHint => '家里的 SSH';

  @override
  String get bindAddress => '监听地址';

  @override
  String get localPort => '本地端口';

  @override
  String get bindHelp => '127.0.0.1：仅本机；0.0.0.0：整个本地网络。';

  @override
  String get destination => '目标（名称或地址）';

  @override
  String get listenAtStart => '应用启动时开始监听';

  @override
  String get nameDestRequired => '名称和目标为必填项';

  @override
  String get portsBetween => '端口范围 1 至 65535';

  @override
  String get copyForSupport => '拷贝以供技术支持';

  @override
  String get logCopied => '日志已拷贝';

  @override
  String get searchLabel => '搜索';

  @override
  String get searchHint => '名称、地址…';

  @override
  String get unnamed => '（未命名）';

  @override
  String get unsavedChanges => '未存储的更改';

  @override
  String get duplicateTip => '复制主机（名称后加 #1、#2…）';

  @override
  String get deleteHostTip => '删除主机';

  @override
  String get newHostButton => '+ 新建主机';

  @override
  String importTip(String path) {
    return '导入 $path 中的主机';
  }

  @override
  String importButton(String path) {
    return '导入 $path';
  }

  @override
  String emptyHosts(String path) {
    return '请添加主机，或导入您的 $path。';
  }

  @override
  String get hostBase => '主机';

  @override
  String get deleteHostTitle => '删除此主机？';

  @override
  String deleteHostBody(String name) {
    return '“$name”及其已存储的机密信息将被删除。';
  }

  @override
  String importNotFound(String path) {
    return '找不到 $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已从 $path 导入 $n 台主机',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => '否';

  @override
  String get persistAuto => '自动（tmux，否则 screen，否则 zellij）';

  @override
  String get persistTitle => '服务器上的持久会话';

  @override
  String get sessionName => '会话名称';

  @override
  String get persistHelpOff =>
      '使用持久会话时，连接中断后您的程序仍会在服务器上继续运行，且会话可以恢复：应用会自动重新连接，您的屏幕内容原样保留。';

  @override
  String persistHelpOn(String name, String autoNote) {
    return '连接到此主机的每个终端在服务器上都有自己的会话：“$name-1”、“$name-2”…（取第一个空闲编号），不存在时自动创建（启动命令仅在创建时运行）。连接中断时自动重连，4 分钟内最多尝试 8 次。关闭终端后，其会话仍保留在服务器上，下一个终端会重新找到它。$autoNote要在不关闭会话的情况下退出，请分离（tmux：Ctrl-b d，screen：Ctrl-a d，zellij：Ctrl-o d）。';
  }

  @override
  String get persistAutoNote => '“自动”会使用服务器上安装的第一个工具；若一个都没有，则使用普通 shell。';

  @override
  String fillIn(String fields) {
    return '待填写：$fields';
  }

  @override
  String fillInSaved(String fields) {
    return '待填写（已存储的设置）：$fields';
  }

  @override
  String get openSavedTip => '使用已存储的设置打开终端；表单中的修改会保留';

  @override
  String get openWithoutSave => '不存储直接打开终端';

  @override
  String get openTerminal => '打开终端';

  @override
  String get newHostTitle => '新建主机';

  @override
  String get unsavedBanner => '● 未存储的更改';

  @override
  String get cancelChangesTip => '撤销更改：表单恢复为已存储的设置';

  @override
  String fillBeforeSave(String fields) {
    return '存储前需填写：$fields';
  }

  @override
  String get displayName => '显示名称';

  @override
  String get hostField => '主机（名称或 IPv4 / IPv6 地址）';

  @override
  String get userField => '用户';

  @override
  String get authTitle => '身份验证';

  @override
  String get authInherit => '默认';

  @override
  String get authKey => 'SSH 密钥';

  @override
  String get authPassword => '密码';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir 中的密钥';
  }

  @override
  String get privateKey => '私钥';

  @override
  String passphraseLabel(String store) {
    return '密码短语（保存在$store中；留空：若密钥设有密码短语则每次询问）';
  }

  @override
  String passwordLabel(String store) {
    return '密码（保存在$store中；留空：每次连接时询问）';
  }

  @override
  String get noPublicKey => '旁边没有公钥（.pub）';

  @override
  String get copyPublicKey => '拷贝公钥';

  @override
  String get publicKeyCopied => '公钥已拷贝';

  @override
  String get generateKey => '生成新密钥';

  @override
  String inheritText(String value) {
    return '默认身份验证，在“设置”中指定：$value。';
  }

  @override
  String defaultAuthKey(String path) {
    return '密钥 $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir 中的标准密钥（id_ed25519、id_ecdsa、id_rsa）';
  }

  @override
  String triesKeys(String path) {
    return '依次尝试 $path、id_ecdsa、id_rsa。';
  }

  @override
  String get fingerprintLabel => '服务器指纹：';

  @override
  String get fingerprintNone => '首次连接时存储';

  @override
  String fingerprintSeen(String date) {
    return '· 于 $date 见到';
  }

  @override
  String get forwardsTitle => '此主机的转发（在 SSH 会话中）';

  @override
  String get forwardsNone =>
      '无。本地（-L）：本机的一个端口转到服务器可见的某个地址；远程（-R）：服务器的一个端口转到本机。';

  @override
  String get startupCommand => '启动命令';

  @override
  String get jumpHost => '跳板机（ProxyJump）';

  @override
  String get keepalive => 'Keepalive（秒，0：不启用）';

  @override
  String get themeAndFont => '终端主题和字体';

  @override
  String get themeNight => '夜间';

  @override
  String get themeLight => '浅色';

  @override
  String themeOption(String theme, int size) {
    return '$theme（$size pt）';
  }

  @override
  String get fwdLocal => '本地 -L';

  @override
  String get fwdRemote => '远程 -R';

  @override
  String get portHint => '端口';

  @override
  String get destHostHint => '目标主机';

  @override
  String get hostOnlyProblem => '只填主机：端口填在右侧的字段中';

  @override
  String get removeForward => '删除转发';

  @override
  String get missName => '显示名称';

  @override
  String get missHost => '主机';

  @override
  String get missPort => '有效的端口';

  @override
  String get missUser => '用户';

  @override
  String get missKey => '私钥';

  @override
  String get missForwards => '转发（端口 1 至 65535，目标主机）';

  @override
  String get cardAccountTitle => 'VPN-over-DNS 账户';

  @override
  String get apiTokenCreated => 'API 令牌（在门户网站创建）';

  @override
  String get saveToken => '存储令牌';

  @override
  String allowedPorts(String ports) {
    return '允许的端口：$ports';
  }

  @override
  String get anonymousMode => '匿名模式（仅 ssh，会话 2 分钟）';

  @override
  String get tokenRemoved => '令牌已删除';

  @override
  String tokenSaved(String store) {
    return '令牌已保存到$store';
  }

  @override
  String get cardResolver => 'DNS 解析器';

  @override
  String get resolverNote => '解析器对吞吐量的影响最大。';

  @override
  String get measuring => '正在测量…';

  @override
  String get measureAll => '全部测量';

  @override
  String get enterResolverIp => '请输入解析器的 IP 地址，然后按回车键';

  @override
  String get invalidIp => 'IP 地址无效';

  @override
  String resolverUsed(String ip) {
    return '正在使用解析器 $ip';
  }

  @override
  String resolverSystem(String addr) {
    return '系统（$addr）';
  }

  @override
  String get notFoundLower => '未找到';

  @override
  String get resolverCustom => '自定义';

  @override
  String get customHint => '解析器 IP 地址，然后按回车键';

  @override
  String get fasterResolver => '更快的解析器';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best 的平均响应时间为 $ms ms。\n您正在使用的 $current$status。\n\n更改后会重新打开当前会话。';
  }

  @override
  String get notMeasured => '尚未测量';

  @override
  String answersIn(int ms) {
    return '响应时间为 $ms ms';
  }

  @override
  String get answersBadly => '响应不正常';

  @override
  String staySame(String name) {
    return '继续使用 $name';
  }

  @override
  String switchTo(String name) {
    return '切换到 $name';
  }

  @override
  String systemNamed(String addr) {
    return '系统（$addr）';
  }

  @override
  String get noReplyFilter => '无响应（隧道被过滤？）';

  @override
  String lossSuffix(int loss) {
    return ' · 丢包 $loss %';
  }

  @override
  String get cardSshAuth => '默认 SSH 身份验证';

  @override
  String get sshAuthNote => '供设为“默认”的主机使用（新主机的默认选择）。';

  @override
  String get cardApplication => '应用';

  @override
  String get launchAtLogin => '登录时启动（窗口隐藏，隧道开始监听）';

  @override
  String get stayMenuBar => '关闭窗口后仍保留在菜单栏中';

  @override
  String get stayTray => '关闭窗口后仍保留在通知区域中';

  @override
  String get autoReconnect => '连接过程中会话中断时自动重新连接';

  @override
  String get notifyOnDrop => '隧道或会话中断时通知';

  @override
  String get cardAdvanced => '高级';

  @override
  String get parallel => '并行数';

  @override
  String get maxRate => '最大请求/秒';

  @override
  String get closeAfter => '无连接多少分钟后关闭会话';

  @override
  String get verboseLog => '详细日志';

  @override
  String get advancedNote =>
      '超过每秒 400 个请求时，公共解析器会限制服务器的地址。编码立即生效（会话将重新打开）；其他设置在下次会话时生效。';

  @override
  String get resolverSystemName => '系统';

  @override
  String get copiedClipboard => '已拷贝到剪贴板';

  @override
  String get resume => '恢复';

  @override
  String get reconnectPersistTip => '重新连接并找回会话';

  @override
  String get reconnectTip => '重新连接';

  @override
  String detachedTitle(String name) {
    return '会话“$name”已分离';
  }

  @override
  String detachedBody(String host) {
    return '它仍在 $host 上运行，可以从您离开的地方恢复。';
  }

  @override
  String get resumeSession => '恢复会话';

  @override
  String get statusConnectingDirect => '正在直接连接…';

  @override
  String get statusConnectingDns => '正在通过 DNS 隧道连接…';

  @override
  String get statusViaDirect => '直连 SSH，不经 DNS';

  @override
  String get statusViaDns => '通过 DNS 隧道';

  @override
  String statusFingerprint(String via) {
    return '$via · 指纹已验证';
  }

  @override
  String statusPersistent(String name) {
    return '持久会话“$name”';
  }

  @override
  String statusAnonCut(String time) {
    return '匿名连接将在 $time 后断开';
  }

  @override
  String get statusEnded => '会话已结束';

  @override
  String statusDetached(String name) {
    return '会话“$name”已分离';
  }

  @override
  String get statusOnServer => '它仍在服务器上运行';

  @override
  String get statusFailed => '连接失败';

  @override
  String get closeSshTip => '关闭 SSH 会话';

  @override
  String endSessionTitle(String name) {
    return '结束会话“$name”？';
  }

  @override
  String endSessionBody(String host) {
    return '此会话在 $host 上运行的程序将被停止。';
  }

  @override
  String get endSessionNotConnected =>
      '此标签页未连接：为此将重新打开一个连接（若未保存，会询问密码或密码短语）。若失败，标签页仍会关闭，会话可能仍留在服务器上。';

  @override
  String get endButton => '结束';

  @override
  String get detachButton => '分离';

  @override
  String get detachTip => '标签页保留；会话在服务器上继续运行，之后可以恢复';

  @override
  String endTip(String name) {
    return '停止服务器上的会话“$name”并关闭标签页';
  }

  @override
  String get allTerminals => '所有终端';

  @override
  String newTerminalTo(String host) {
    return '连接到 $host 的新终端';
  }

  @override
  String fillInHosts(String fields) {
    return '请在“SSH 主机”中填写：$fields';
  }

  @override
  String get newTerminal => '新建终端';

  @override
  String hostIncomplete(String host) {
    return '$host（待补充）';
  }

  @override
  String get noHostMenu => '没有主机：请在“SSH 主机”中添加';

  @override
  String get noSession => '没有打开的 SSH 会话';

  @override
  String get chooseHostDirect => '请选择主机：直接 SSH 连接，不经 DNS 隧道。';

  @override
  String get chooseHostDns => '请选择主机：连接将经过 DNS 隧道。';

  @override
  String get manageHosts => '管理主机';

  @override
  String get prevTerminals => '上一组终端';

  @override
  String get nextTerminals => '下一组终端';

  @override
  String get toAdd => '待补充';

  @override
  String sayDetachedHost(String name, String host) {
    return '会话“$name”已分离：它仍在 $host 上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayDetached(String name) {
    return '会话“$name”已分离：它仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return '正在通过 DNS 隧道连接 $host:$port…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH 会话已在 $seconds 秒内建立';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '持久会话“$name”（$tool）：若连接中断，它会在服务器上继续运行，并在重新连接时恢复。';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit。会话“$name”仍在服务器上运行：点“恢复”可重新打开（$seconds 秒），使用令牌可取消限制。';
  }

  @override
  String sayDisconnected(String name) {
    return '已断开连接。会话“$name”仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String get sayConnectionLost => '连接中断';

  @override
  String get sayEnded => '会话已结束。';

  @override
  String sayAnonLimit(String limit) {
    return '$limit。若要不受限制地连接，请在“设置 › VPN-over-DNS 账户”中填入您的令牌，并取消勾选“匿名模式”。';
  }

  @override
  String sayFailed(String error) {
    return '失败：$error';
  }

  @override
  String sayJump(String host) {
    return '经 $host 跳转…';
  }

  @override
  String sayDirect(String host, int port) {
    return '正在直接连接 $host:$port（不经 DNS 隧道）…';
  }

  @override
  String sayKeyMissing(String path) {
    return '找不到密钥：$path';
  }

  @override
  String askPassword(String host) {
    return '$host 的密码';
  }

  @override
  String askPassphrase(String path) {
    return '密钥 $path 的密码短语';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return '无法读取密钥 $path：$error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host 的密钥已更改！';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '首次连接 $host';
  }

  @override
  String get hostKeyChangedBody =>
      '服务器出示的密钥与已存储的不同。这可能是攻击（中间人拦截），也可能是服务器重装了系统。';

  @override
  String get hostKeyFirstBody => '接受之前，请核对服务器密钥的指纹：';

  @override
  String hostKeyStored(String fingerprint) {
    return '已存储：$fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return '本地转发 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return '服务器拒绝了端口 $port 的远程转发';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return '远程转发 服务器端口 $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '无法建立$type转发 $listen：$error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why：尝试 $tries 次后放弃。会话“$name”仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why：将在 $delay 秒后重新连接（第 $n/$total 次尝试），会话仍在服务器上运行，并将恢复…';
  }

  @override
  String sayEnding(String name) {
    return '正在结束服务器上的会话“$name”…';
  }

  @override
  String sayEndingNew(String name) {
    return '正在结束服务器上的会话“$name”（新连接）…';
  }

  @override
  String askWhyEnd(String name) {
    return '为了结束服务器上的会话“$name”，将重新打开一个连接。';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '无法结束 $host 上的会话“$name”（$error）：标签页已关闭，但会话可能仍在服务器上运行（下次连接此主机时，它会以分离状态重新出现）。';
  }

  @override
  String sayRetryCancelled(String name) {
    return '已取消重新连接。会话“$name”仍在服务器上运行，可以恢复（“恢复”按钮）。';
  }

  @override
  String sayResuming(String name) {
    return '正在恢复会话“$name”…';
  }

  @override
  String get errTooManyJumps => '跳转次数过多（ProxyJump）';

  @override
  String anonymousLimit(int seconds) {
    return '在匿名模式下，每个连接在打开 $seconds 秒后会被服务器断开';
  }

  @override
  String logServiceError(String error) {
    return '服务：$error';
  }

  @override
  String logStarting(int n) {
    return '启动：$n 个启动时隧道';
  }

  @override
  String logCannotStart(String error) {
    return '无法启动服务：$error';
  }

  @override
  String logSettingsRefused(String error) {
    return '设置被拒绝：$error';
  }

  @override
  String get logDirectOn => '直连 SSH：新的 SSH 连接直接连到主机，不经 DNS 隧道';

  @override
  String get logDirectOff => '通过 DNS 的 SSH：新的 SSH 连接经过 DNS 隧道';

  @override
  String get logTransportChanged => '解析器或编码已更改：将用新设置重新打开会话';

  @override
  String get errLocalPort => '无法打开本地端口';

  @override
  String logProbe(String encoding, String size) {
    return '探测：选用 $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return '正在打开 DNS 会话（解析器 $resolver）…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return '匿名会话 $id 已打开：仅 ssh，每个连接 $seconds 秒';
  }

  @override
  String logOpened(int id, String ports) {
    return '会话 $id 已打开，允许的端口：$ports';
  }

  @override
  String get logClosedForChange => '为更换解析器或编码，会话已关闭：正在重新打开';

  @override
  String logSessionFailed(String reason) {
    return '会话失败：$reason';
  }

  @override
  String logSessionClosed(String reason) {
    return '会话已关闭：$reason';
  }

  @override
  String get logAnonEnded =>
      '匿名会话已结束：已达到最长时间。请在“设置 › VPN-over-DNS 账户”中填入令牌，以获得不受限制的会话。';

  @override
  String get notifAnonEndedTitle => '匿名会话已结束';

  @override
  String get notifAnonEndedBody =>
      '已达到匿名会话的最长时间。使用您的令牌（设置 › VPN-over-DNS 账户），会话不受限制。';

  @override
  String get notifDnsFailed => '无法建立 DNS 连接';

  @override
  String get notifDnsClosed => 'DNS 会话已关闭';

  @override
  String get logReconnecting => '正在自动重新连接…';

  @override
  String logServerMessage(String text) {
    return '服务器消息：$text';
  }

  @override
  String get notifServerMessage => '来自 VPN-over-DNS 服务器的消息';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return '隧道“$name”正在 $bind:$port 上监听 → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '无法在 $bind 上监听：$error';
  }

  @override
  String get notifTunnelDown => '隧道不可用';

  @override
  String logStream(int stream, String target) {
    return '流 $stream 已连接到 $target';
  }

  @override
  String logRefused(String target, String reason) {
    return '服务器拒绝了到 $target 的连接：$reason';
  }

  @override
  String get notifRefused => '连接被拒绝';

  @override
  String logServiceStopped(String error) {
    return '服务已停止：$error';
  }

  @override
  String keyExists(String path) {
    return '$path 已存在：已保留（未覆盖）';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen 失败：$error';
  }

  @override
  String keyCreated(String path) {
    return '已创建密钥：$path';
  }

  @override
  String logTray(String error) {
    return '菜单栏图标不可用：$error';
  }

  @override
  String get trayConnectedAnon => '● 已连接 · 匿名';

  @override
  String trayConnectedSession(String id) {
    return '● 已连接 · 会话 $id';
  }

  @override
  String get trayConnecting => '◌ 正在连接…';

  @override
  String get trayIdle => '○ 空闲';

  @override
  String trayQuota(String used, String limit) {
    return '本月流量：$used / $limit';
  }

  @override
  String get trayNoTunnel => '没有隧道';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name（:$port）— $state';
  }

  @override
  String get trayOpenWindow => '打开窗口';

  @override
  String get trayQuit => '退出 VPN-over-DNS';

  @override
  String get storeWindows => '凭据管理器';

  @override
  String get storeMac => '钥匙串';

  @override
  String get storeOther => '系统密钥环';

  @override
  String get persistToolsAuto => 'tmux、screen 或 zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get tabTerminal => '終端機';

  @override
  String get tabHosts => 'SSH 主機';

  @override
  String get tabTunnels => '通道';

  @override
  String get tabSettings => '設定';

  @override
  String get tabLog => '記錄';

  @override
  String get quotaReached => '本月配額已用完';

  @override
  String get cancel => '取消';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get edit => '編輯';

  @override
  String get paste => '貼上';

  @override
  String get copy => '拷貝';

  @override
  String get close => '關閉';

  @override
  String get ok => '好';

  @override
  String get accept => '接受';

  @override
  String get refuse => '拒絕';

  @override
  String get replaceKey => '取代金鑰';

  @override
  String get none => '無';

  @override
  String get requiredField => '必填';

  @override
  String get portRange => '連接埠範圍 1 至 65535';

  @override
  String get add => '+ 加入';

  @override
  String get forget => '忘記';

  @override
  String get port => '連接埠';

  @override
  String get legendDown => '接收';

  @override
  String get legendUp => '傳送';

  @override
  String get stateConnected => '已連線';

  @override
  String stateAnonPerConn(int seconds) {
    return '匿名 · 每個連線 $seconds 秒';
  }

  @override
  String stateAnonCut(String time) {
    return '匿名 · $time後中斷';
  }

  @override
  String stateSession(String id, String duration) {
    return '工作階段 $id · $duration';
  }

  @override
  String get stateConnecting => '連線中…';

  @override
  String get stateProbing => '正在偵測解析器';

  @override
  String get stateDirect => '直接 SSH';

  @override
  String get stateDirectSub => '無 DNS 通道 · 已路由網路';

  @override
  String get stateIdle => '閒置';

  @override
  String get stateIdleSub => '首次連線時開啟工作階段';

  @override
  String get connect => '連線';

  @override
  String get disconnect => '中斷連線';

  @override
  String get directTipIdle =>
      '當網路可路由至網際網路時：新的 SSH 終端機會直接連線到主機，不經過 DNS（快得多）。「通道」標籤頁中的通道一律經過 DNS。';

  @override
  String get directTipBusy => '請先中斷 DNS 工作階段，再切換為直接 SSH';

  @override
  String get directLabel => '直接 SSH，不經 DNS（已路由網路）';

  @override
  String get windowMinute => '最近一分鐘';

  @override
  String get windowHour => '最近一小時';

  @override
  String get windowDay => '最近一天';

  @override
  String get windowAll => '自啟動以來';

  @override
  String get metricRtt => '往返時間';

  @override
  String get metricLoss => '封包遺失';

  @override
  String get metricQps => '要求/秒';

  @override
  String get metricInFlight => '處理中';

  @override
  String get metricEncoding => '編碼';

  @override
  String get metricResolver => '解析器';

  @override
  String get systemLower => '系統';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening 個在監聽 · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個連線',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => '沒有正在監聽的通道';

  @override
  String get listeningLower => '監聽中';

  @override
  String get quotaMonth => '本月流量';

  @override
  String get quotaNote => '通道內接收 + 傳送 · 每月 1 日歸零';

  @override
  String get gaugeUnit => 'KBIT/S · 接收';

  @override
  String gaugeSemantics(String down, String up) {
    return '速率：接收 $down kbit/s，傳送 $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return '尖峰 $rate kbit/s';
  }

  @override
  String get appStopped => 'App 已停止';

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
    return '$h 小時 $m 分鐘';
  }

  @override
  String durM(int m) {
    return '$m 分鐘';
  }

  @override
  String durS(int s) {
    return '$s 秒';
  }

  @override
  String get encTitle => 'DNS 回應的編碼';

  @override
  String get encIntro =>
      '從伺服器下行的資料透過 DNS 回應傳送。編碼決定了資料的形式。每次連線時，App 會從最有效率到最寬容依序嘗試，並保留第一個能被您的解析器原封不動放行的編碼。';

  @override
  String get encRowRaw => '原始位元組：最快';

  @override
  String get encRowB64 => 'base64，適用於解析器破壞不可列印位元組的情況';

  @override
  String get encRowAaaa => 'IPv6 位址，適用於 TXT 回應被過濾的情況';

  @override
  String get encRowA => 'IPv4 位址：暢行無阻，最慢';

  @override
  String get encType => '類型';

  @override
  String get encThroughputHead => '傳輸量。 ';

  @override
  String get encThroughputBody =>
      '各欄顯示每個回應的有效資料量。下行傳輸量與其大致成正比：要求數相同時，txt-raw 比 a 快約 4.5 倍。上行（每個要求 128 位元組）與編碼無關。';

  @override
  String get enc1232Head => '1232 或 512。 ';

  @override
  String get enc1232Body =>
      '您到伺服器的路徑所允許的回應大小：支援 EDNS 時為 1232 位元組，否則為 512 位元組（傳輸量約為三分之一）。';

  @override
  String get encForceHead => '強制指定編碼 ';

  @override
  String get encForceBody =>
      '（設定 › 進階）僅在「auto」選擇不當時才有用。對解析器來說過於激進的編碼會造成封包遺失，甚至完全無法連線。';

  @override
  String get encNoSession => '沒有開啟的工作階段：將於下次連線時選擇編碼。';

  @override
  String get welcome => '歡迎使用 VPN-over-DNS';

  @override
  String get welcomeSub => '在其他通訊都被封鎖的地方，您的 TCP 連線仍可透過 DNS 傳送。';

  @override
  String get cardAccount => '使用我的帳號';

  @override
  String get cardAccountText => '所有授權的連接埠，不限時間。請在入口網站建立權杖，然後貼到此處。';

  @override
  String get cardAnon => '匿名試用';

  @override
  String get cardAnonText => '不需帳號：僅限 ssh（連接埠 22），工作階段 2 分鐘後中斷。';

  @override
  String get apiToken => 'API 權杖';

  @override
  String get noTokenYet =>
      '還沒有權杖嗎？請使用 Google 登入入口網站 https://www.vpnoverdns.com。';

  @override
  String get openPortal => '登入或建立帳戶';

  @override
  String get tokenRefusedTitle => '權杖遭拒';

  @override
  String get tokenRefused =>
      '此權杖已失效：它已被刪除，或您的帳號已被刪除。請在入口網站建立新權杖並儲存到「設定 › VPN-over-DNS 帳號」，或切換到匿名模式。';

  @override
  String get anonInfo => '匿名試用會開啟一個 2 分鐘的工作階段，連線到您所選機器的連接埠 22。免費帳號可解除這些限制。';

  @override
  String get pathTest => 'DNS 路徑測試';

  @override
  String get inProgress => '進行中…';

  @override
  String testResult(String resolver, int ms) {
    return '解析器 $resolver · $ms ms';
  }

  @override
  String get noAnswer => '無回應';

  @override
  String get testingText => '正在透過您的解析器向 VPN-over-DNS 伺服器傳送幾個要求…';

  @override
  String get testOkText => '伺服器透過您的解析器正常回應。';

  @override
  String get testFailText => '您的解析器不轉送通道要求：請在設定中選擇另一個。';

  @override
  String get continueButton => '繼續';

  @override
  String get tokenInvalid => '權杖無效：權杖以 vod3_ 開頭，由入口網站核發';

  @override
  String get permanentTunnels => '常駐通道';

  @override
  String get tunnelsIntro =>
      '「啟動時」通道在 App 啟動後立即開始監聽。DNS 工作階段僅在首次本機連線時開啟，在數分鐘無連線後關閉。';

  @override
  String get newTunnelButton => '+ 新增通道';

  @override
  String get noTunnelExample =>
      '沒有通道。範例：本機連接埠 2222 到 mon-serveur.example.com:22。';

  @override
  String portsRefused(String name, String ports, int port) {
    return '「$name」：您的帳號僅允許連接埠 $ports（連接埠 $port 將被拒絕）。連接埠在入口網站上設定。';
  }

  @override
  String get colName => '名稱';

  @override
  String get colLocal => '本機監聽';

  @override
  String get colDest => '目的地';

  @override
  String get colAuto => '啟動時';

  @override
  String get colState => '狀態';

  @override
  String get colTraffic => '流量';

  @override
  String get stoppedLower => '已停止';

  @override
  String get portBusy => '本機連接埠已被占用';

  @override
  String get errorLower => '錯誤';

  @override
  String cutSuffix(String time) {
    return ' · $time後中斷';
  }

  @override
  String get deleteTunnelTitle => '刪除此通道？';

  @override
  String deleteTunnelBody(String name) {
    return '「$name」將不再監聽。';
  }

  @override
  String get newTunnelTitle => '新增通道';

  @override
  String get editTunnelTitle => '編輯通道';

  @override
  String get tunnelNameHint => '家裡的 SSH';

  @override
  String get bindAddress => '監聽位址';

  @override
  String get localPort => '本機連接埠';

  @override
  String get bindHelp => '127.0.0.1：僅限本機；0.0.0.0：整個區域網路。';

  @override
  String get destination => '目的地（名稱或位址）';

  @override
  String get listenAtStart => 'App 啟動時開始監聽';

  @override
  String get nameDestRequired => '名稱與目的地為必填';

  @override
  String get portsBetween => '連接埠範圍 1 至 65535';

  @override
  String get copyForSupport => '拷貝以供技術支援';

  @override
  String get logCopied => '記錄已拷貝';

  @override
  String get searchLabel => '搜尋';

  @override
  String get searchHint => '名稱、位址…';

  @override
  String get unnamed => '（未命名）';

  @override
  String get unsavedChanges => '尚未儲存的更動';

  @override
  String get duplicateTip => '複製主機（名稱後加 #1、#2…）';

  @override
  String get deleteHostTip => '刪除主機';

  @override
  String get newHostButton => '+ 新增主機';

  @override
  String importTip(String path) {
    return '匯入 $path 中的主機';
  }

  @override
  String importButton(String path) {
    return '匯入 $path';
  }

  @override
  String emptyHosts(String path) {
    return '請加入主機，或匯入您的 $path。';
  }

  @override
  String get hostBase => '主機';

  @override
  String get deleteHostTitle => '刪除此主機？';

  @override
  String deleteHostBody(String name) {
    return '「$name」及其已儲存的機密資訊將被刪除。';
  }

  @override
  String importNotFound(String path) {
    return '找不到 $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已從 $path 匯入 $n 台主機',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => '否';

  @override
  String get persistAuto => '自動（tmux，否則 screen，否則 zellij）';

  @override
  String get persistTitle => '伺服器上的持續性工作階段';

  @override
  String get sessionName => '工作階段名稱';

  @override
  String get persistHelpOff =>
      '使用持續性工作階段時，連線中斷後您的程式仍會在伺服器上繼續執行，且工作階段可以恢復：App 會自動重新連線，您的畫面內容原樣保留。';

  @override
  String persistHelpOn(String name, String autoNote) {
    return '連線到此主機的每個終端機在伺服器上都有自己的工作階段：「$name-1」、「$name-2」…（取第一個可用的編號），不存在時自動建立（啟動指令僅在建立時執行）。連線中斷時自動重新連線，4 分鐘內最多嘗試 8 次。關閉終端機後，其工作階段仍保留在伺服器上，下一個終端機會重新找到它。$autoNote若要在不關閉工作階段的情況下離開，請分離（tmux：Ctrl-b d，screen：Ctrl-a d，zellij：Ctrl-o d）。';
  }

  @override
  String get persistAutoNote => '「自動」會使用伺服器上安裝的第一個工具；若一個都沒有，則使用一般 shell。';

  @override
  String fillIn(String fields) {
    return '待填寫：$fields';
  }

  @override
  String fillInSaved(String fields) {
    return '待填寫（已儲存的設定）：$fields';
  }

  @override
  String get openSavedTip => '使用已儲存的設定開啟終端機；表單中的修改會保留';

  @override
  String get openWithoutSave => '不儲存直接開啟終端機';

  @override
  String get openTerminal => '開啟終端機';

  @override
  String get newHostTitle => '新增主機';

  @override
  String get unsavedBanner => '● 尚未儲存的更動';

  @override
  String get cancelChangesTip => '還原更動：表單恢復為已儲存的設定';

  @override
  String fillBeforeSave(String fields) {
    return '儲存前需填寫：$fields';
  }

  @override
  String get displayName => '顯示名稱';

  @override
  String get hostField => '主機（名稱或 IPv4 / IPv6 位址）';

  @override
  String get userField => '使用者';

  @override
  String get authTitle => '驗證';

  @override
  String get authInherit => '預設';

  @override
  String get authKey => 'SSH 金鑰';

  @override
  String get authPassword => '密碼';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir 中的金鑰';
  }

  @override
  String get privateKey => '私密金鑰';

  @override
  String passphraseLabel(String store) {
    return '密碼短語（保存在$store中；留空：若金鑰設有密碼短語則每次詢問）';
  }

  @override
  String passwordLabel(String store) {
    return '密碼（保存在$store中；留空：每次連線時詢問）';
  }

  @override
  String get noPublicKey => '旁邊沒有公開金鑰（.pub）';

  @override
  String get copyPublicKey => '拷貝公開金鑰';

  @override
  String get publicKeyCopied => '公開金鑰已拷貝';

  @override
  String get generateKey => '產生新金鑰';

  @override
  String inheritText(String value) {
    return '預設驗證，於「設定」中指定：$value。';
  }

  @override
  String defaultAuthKey(String path) {
    return '金鑰 $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir 中的標準金鑰（id_ed25519、id_ecdsa、id_rsa）';
  }

  @override
  String triesKeys(String path) {
    return '依序嘗試 $path、id_ecdsa、id_rsa。';
  }

  @override
  String get fingerprintLabel => '伺服器指紋：';

  @override
  String get fingerprintNone => '首次連線時儲存';

  @override
  String fingerprintSeen(String date) {
    return '· 於 $date 看到';
  }

  @override
  String get forwardsTitle => '此主機的轉送（在 SSH 工作階段中）';

  @override
  String get forwardsNone =>
      '無。本機（-L）：本機的一個連接埠轉到伺服器可見的某個位址；遠端（-R）：伺服器的一個連接埠轉到本機。';

  @override
  String get startupCommand => '啟動指令';

  @override
  String get jumpHost => '跳板機（ProxyJump）';

  @override
  String get keepalive => 'Keepalive（秒，0：不啟用）';

  @override
  String get themeAndFont => '終端機主題與字體';

  @override
  String get themeNight => '夜間';

  @override
  String get themeLight => '淺色';

  @override
  String themeOption(String theme, int size) {
    return '$theme（$size pt）';
  }

  @override
  String get fwdLocal => '本機 -L';

  @override
  String get fwdRemote => '遠端 -R';

  @override
  String get portHint => '連接埠';

  @override
  String get destHostHint => '目的地主機';

  @override
  String get hostOnlyProblem => '只填主機：連接埠填在右側的欄位中';

  @override
  String get removeForward => '刪除轉送';

  @override
  String get missName => '顯示名稱';

  @override
  String get missHost => '主機';

  @override
  String get missPort => '有效的連接埠';

  @override
  String get missUser => '使用者';

  @override
  String get missKey => '私密金鑰';

  @override
  String get missForwards => '轉送（連接埠 1 至 65535，目的地主機）';

  @override
  String get cardAccountTitle => 'VPN-over-DNS 帳號';

  @override
  String get apiTokenCreated => 'API 權杖（在入口網站建立）';

  @override
  String get saveToken => '儲存權杖';

  @override
  String allowedPorts(String ports) {
    return '允許的連接埠：$ports';
  }

  @override
  String get anonymousMode => '匿名模式（僅 ssh，工作階段 2 分鐘）';

  @override
  String get tokenRemoved => '權杖已刪除';

  @override
  String tokenSaved(String store) {
    return '權杖已儲存到$store';
  }

  @override
  String get cardResolver => 'DNS 解析器';

  @override
  String get resolverNote => '解析器對傳輸量的影響最大。';

  @override
  String get measuring => '測量中…';

  @override
  String get measureAll => '全部測量';

  @override
  String get enterResolverIp => '請輸入解析器的 IP 位址，然後按下 Return 鍵';

  @override
  String get invalidIp => 'IP 位址無效';

  @override
  String resolverUsed(String ip) {
    return '正在使用解析器 $ip';
  }

  @override
  String resolverSystem(String addr) {
    return '系統（$addr）';
  }

  @override
  String get notFoundLower => '找不到';

  @override
  String get resolverCustom => '自訂';

  @override
  String get customHint => '解析器 IP 位址，然後按下 Return 鍵';

  @override
  String get fasterResolver => '更快的解析器';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best 的平均回應時間為 $ms ms。\n您正在使用的 $current$status。\n\n更改後會重新開啟目前的工作階段。';
  }

  @override
  String get notMeasured => '尚未測量';

  @override
  String answersIn(int ms) {
    return '回應時間為 $ms ms';
  }

  @override
  String get answersBadly => '回應不正常';

  @override
  String staySame(String name) {
    return '繼續使用 $name';
  }

  @override
  String switchTo(String name) {
    return '切換到 $name';
  }

  @override
  String systemNamed(String addr) {
    return '系統（$addr）';
  }

  @override
  String get noReplyFilter => '無回應（通道被過濾？）';

  @override
  String lossSuffix(int loss) {
    return ' · 遺失 $loss %';
  }

  @override
  String get cardSshAuth => '預設 SSH 驗證';

  @override
  String get sshAuthNote => '供設為「預設」的主機使用（新主機的預設選擇）。';

  @override
  String get cardApplication => 'App';

  @override
  String get launchAtLogin => '登入時啟動（視窗隱藏，通道開始監聽）';

  @override
  String get stayMenuBar => '關閉視窗後仍保留在選單列中';

  @override
  String get stayTray => '關閉視窗後仍保留在通知區域中';

  @override
  String get autoReconnect => '連線過程中工作階段中斷時自動重新連線';

  @override
  String get notifyOnDrop => '通道或工作階段中斷時通知';

  @override
  String get cardAdvanced => '進階';

  @override
  String get parallel => '平行數';

  @override
  String get maxRate => '最大要求/秒';

  @override
  String get closeAfter => '無連線多少分鐘後關閉工作階段';

  @override
  String get verboseLog => '詳細記錄';

  @override
  String get advancedNote =>
      '超過每秒 400 個要求時，公用解析器會限制伺服器的位址。編碼立即生效（工作階段將重新開啟）；其他設定在下次工作階段時生效。';

  @override
  String get resolverSystemName => '系統';

  @override
  String get copiedClipboard => '已拷貝到剪貼簿';

  @override
  String get resume => '恢復';

  @override
  String get reconnectPersistTip => '重新連線並找回工作階段';

  @override
  String get reconnectTip => '重新連線';

  @override
  String detachedTitle(String name) {
    return '工作階段「$name」已分離';
  }

  @override
  String detachedBody(String host) {
    return '它仍在 $host 上執行，可以從您離開的地方恢復。';
  }

  @override
  String get resumeSession => '恢復工作階段';

  @override
  String get statusConnectingDirect => '正在直接連線…';

  @override
  String get statusConnectingDns => '正在透過 DNS 通道連線…';

  @override
  String get statusViaDirect => '直接 SSH，不經 DNS';

  @override
  String get statusViaDns => '透過 DNS 通道';

  @override
  String statusFingerprint(String via) {
    return '$via · 指紋已驗證';
  }

  @override
  String statusPersistent(String name) {
    return '持續性工作階段「$name」';
  }

  @override
  String statusAnonCut(String time) {
    return '匿名連線將在 $time 後中斷';
  }

  @override
  String get statusEnded => '工作階段已結束';

  @override
  String statusDetached(String name) {
    return '工作階段「$name」已分離';
  }

  @override
  String get statusOnServer => '它仍在伺服器上執行';

  @override
  String get statusFailed => '連線失敗';

  @override
  String get closeSshTip => '關閉 SSH 工作階段';

  @override
  String endSessionTitle(String name) {
    return '結束工作階段「$name」？';
  }

  @override
  String endSessionBody(String host) {
    return '此工作階段在 $host 上執行的程式將被停止。';
  }

  @override
  String get endSessionNotConnected =>
      '此標籤頁未連線：為此將重新開啟一個連線（若未儲存，會詢問密碼或密碼短語）。若失敗，標籤頁仍會關閉，工作階段可能仍留在伺服器上。';

  @override
  String get endButton => '結束';

  @override
  String get detachButton => '分離';

  @override
  String get detachTip => '標籤頁保留；工作階段在伺服器上繼續執行，之後可以恢復';

  @override
  String endTip(String name) {
    return '停止伺服器上的工作階段「$name」並關閉標籤頁';
  }

  @override
  String get allTerminals => '所有終端機';

  @override
  String newTerminalTo(String host) {
    return '連線到 $host 的新終端機';
  }

  @override
  String fillInHosts(String fields) {
    return '請在「SSH 主機」中填寫：$fields';
  }

  @override
  String get newTerminal => '新增終端機';

  @override
  String hostIncomplete(String host) {
    return '$host（待補充）';
  }

  @override
  String get noHostMenu => '沒有主機：請在「SSH 主機」中加入';

  @override
  String get noSession => '沒有開啟的 SSH 工作階段';

  @override
  String get chooseHostDirect => '請選擇主機：直接 SSH 連線，不經 DNS 通道。';

  @override
  String get chooseHostDns => '請選擇主機：連線將經過 DNS 通道。';

  @override
  String get manageHosts => '管理主機';

  @override
  String get prevTerminals => '上一組終端機';

  @override
  String get nextTerminals => '下一組終端機';

  @override
  String get toAdd => '待補充';

  @override
  String sayDetachedHost(String name, String host) {
    return '工作階段「$name」已分離：它仍在 $host 上執行，可以恢復（「恢復」按鈕）。';
  }

  @override
  String sayDetached(String name) {
    return '工作階段「$name」已分離：它仍在伺服器上執行，可以恢復（「恢復」按鈕）。';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return '正在透過 DNS 通道連線到 $host:$port…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH 工作階段已在 $seconds 秒內建立';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '持續性工作階段「$name」（$tool）：若連線中斷，它會在伺服器上繼續執行，並在重新連線時恢復。';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit。工作階段「$name」仍在伺服器上執行：按「恢復」可重新開啟（$seconds 秒），使用權杖可取消限制。';
  }

  @override
  String sayDisconnected(String name) {
    return '已中斷連線。工作階段「$name」仍在伺服器上執行，可以恢復（「恢復」按鈕）。';
  }

  @override
  String get sayConnectionLost => '連線中斷';

  @override
  String get sayEnded => '工作階段已結束。';

  @override
  String sayAnonLimit(String limit) {
    return '$limit。若要不受限制地連線，請在「設定 › VPN-over-DNS 帳號」中填入您的權杖，並取消勾選「匿名模式」。';
  }

  @override
  String sayFailed(String error) {
    return '失敗：$error';
  }

  @override
  String sayJump(String host) {
    return '經由 $host 跳轉…';
  }

  @override
  String sayDirect(String host, int port) {
    return '正在直接連線到 $host:$port（不經 DNS 通道）…';
  }

  @override
  String sayKeyMissing(String path) {
    return '找不到金鑰：$path';
  }

  @override
  String askPassword(String host) {
    return '$host 的密碼';
  }

  @override
  String askPassphrase(String path) {
    return '金鑰 $path 的密碼短語';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return '無法讀取金鑰 $path：$error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host 的金鑰已更改！';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '首次連線到 $host';
  }

  @override
  String get hostKeyChangedBody =>
      '伺服器出示的金鑰與已儲存的不同。這可能是攻擊（中間人攔截），也可能是伺服器重新安裝了系統。';

  @override
  String get hostKeyFirstBody => '接受之前，請核對伺服器金鑰的指紋：';

  @override
  String hostKeyStored(String fingerprint) {
    return '已儲存：$fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return '本機轉送 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return '伺服器拒絕了連接埠 $port 的遠端轉送';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return '遠端轉送 伺服器連接埠 $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '無法建立$type轉送 $listen：$error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why：嘗試 $tries 次後放棄。工作階段「$name」仍在伺服器上執行，可以恢復（「恢復」按鈕）。';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why：將在 $delay 秒後重新連線（第 $n/$total 次嘗試），工作階段仍在伺服器上執行，並將恢復…';
  }

  @override
  String sayEnding(String name) {
    return '正在結束伺服器上的工作階段「$name」…';
  }

  @override
  String sayEndingNew(String name) {
    return '正在結束伺服器上的工作階段「$name」（新連線）…';
  }

  @override
  String askWhyEnd(String name) {
    return '為了結束伺服器上的工作階段「$name」，將重新開啟一個連線。';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '無法結束 $host 上的工作階段「$name」（$error）：標籤頁已關閉，但工作階段可能仍在伺服器上執行（下次連線到此主機時，它會以分離狀態重新出現）。';
  }

  @override
  String sayRetryCancelled(String name) {
    return '已取消重新連線。工作階段「$name」仍在伺服器上執行，可以恢復（「恢復」按鈕）。';
  }

  @override
  String sayResuming(String name) {
    return '正在恢復工作階段「$name」…';
  }

  @override
  String get errTooManyJumps => '跳轉次數過多（ProxyJump）';

  @override
  String anonymousLimit(int seconds) {
    return '在匿名模式下，每個連線在開啟 $seconds 秒後會被伺服器中斷';
  }

  @override
  String logServiceError(String error) {
    return '服務：$error';
  }

  @override
  String logStarting(int n) {
    return '啟動：$n 個啟動時通道';
  }

  @override
  String logCannotStart(String error) {
    return '無法啟動服務：$error';
  }

  @override
  String logSettingsRefused(String error) {
    return '設定被拒絕：$error';
  }

  @override
  String get logDirectOn => '直接 SSH：新的 SSH 連線直接連到主機，不經 DNS 通道';

  @override
  String get logDirectOff => '透過 DNS 的 SSH：新的 SSH 連線經過 DNS 通道';

  @override
  String get logTransportChanged => '解析器或編碼已更改：將以新設定重新開啟工作階段';

  @override
  String get errLocalPort => '無法開啟本機連接埠';

  @override
  String logProbe(String encoding, String size) {
    return '偵測：選用 $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return '正在開啟 DNS 工作階段（解析器 $resolver）…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return '匿名工作階段 $id 已開啟：僅 ssh，每個連線 $seconds 秒';
  }

  @override
  String logOpened(int id, String ports) {
    return '工作階段 $id 已開啟，允許的連接埠：$ports';
  }

  @override
  String get logClosedForChange => '為更換解析器或編碼，工作階段已關閉：正在重新開啟';

  @override
  String logSessionFailed(String reason) {
    return '工作階段失敗：$reason';
  }

  @override
  String logSessionClosed(String reason) {
    return '工作階段已關閉：$reason';
  }

  @override
  String get logAnonEnded =>
      '匿名工作階段已結束：已達到最長時間。請在「設定 › VPN-over-DNS 帳號」中填入權杖，以取得不受限制的工作階段。';

  @override
  String get notifAnonEndedTitle => '匿名工作階段已結束';

  @override
  String get notifAnonEndedBody =>
      '已達到匿名工作階段的最長時間。使用您的權杖（設定 › VPN-over-DNS 帳號），工作階段不受限制。';

  @override
  String get notifDnsFailed => '無法建立 DNS 連線';

  @override
  String get notifDnsClosed => 'DNS 工作階段已關閉';

  @override
  String get logReconnecting => '正在自動重新連線…';

  @override
  String logServerMessage(String text) {
    return '伺服器訊息：$text';
  }

  @override
  String get notifServerMessage => '來自 VPN-over-DNS 伺服器的訊息';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return '通道「$name」正在 $bind:$port 上監聽 → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '無法在 $bind 上監聽：$error';
  }

  @override
  String get notifTunnelDown => '通道無法使用';

  @override
  String logStream(int stream, String target) {
    return '串流 $stream 已連線到 $target';
  }

  @override
  String logRefused(String target, String reason) {
    return '伺服器拒絕了到 $target 的連線：$reason';
  }

  @override
  String get notifRefused => '連線被拒絕';

  @override
  String logServiceStopped(String error) {
    return '服務已停止：$error';
  }

  @override
  String keyExists(String path) {
    return '$path 已存在：已保留（未覆寫）';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen 失敗：$error';
  }

  @override
  String keyCreated(String path) {
    return '已建立金鑰：$path';
  }

  @override
  String logTray(String error) {
    return '選單列圖像無法使用：$error';
  }

  @override
  String get trayConnectedAnon => '● 已連線 · 匿名';

  @override
  String trayConnectedSession(String id) {
    return '● 已連線 · 工作階段 $id';
  }

  @override
  String get trayConnecting => '◌ 連線中…';

  @override
  String get trayIdle => '○ 閒置';

  @override
  String trayQuota(String used, String limit) {
    return '本月流量：$used / $limit';
  }

  @override
  String get trayNoTunnel => '沒有通道';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name（:$port）— $state';
  }

  @override
  String get trayOpenWindow => '開啟視窗';

  @override
  String get trayQuit => '結束 VPN-over-DNS';

  @override
  String get storeWindows => '認證管理員';

  @override
  String get storeMac => '鑰匙圈';

  @override
  String get storeOther => '系統金鑰圈';

  @override
  String get persistToolsAuto => 'tmux、screen 或 zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
