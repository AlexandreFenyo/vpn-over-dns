// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get tabTerminal => '터미널';

  @override
  String get tabHosts => 'SSH 호스트';

  @override
  String get tabTunnels => '터널';

  @override
  String get tabSettings => '설정';

  @override
  String get tabLog => '로그';

  @override
  String get quotaReached => '이번 달 할당량 도달';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get delete => '삭제';

  @override
  String get edit => '편집';

  @override
  String get paste => '붙여넣기';

  @override
  String get copy => '복사';

  @override
  String get close => '닫기';

  @override
  String get ok => '확인';

  @override
  String get accept => '허용';

  @override
  String get refuse => '거부';

  @override
  String get replaceKey => '키 교체';

  @override
  String get none => '없음';

  @override
  String get requiredField => '필수';

  @override
  String get portRange => '포트 1~65535';

  @override
  String get add => '+ 추가';

  @override
  String get forget => '삭제';

  @override
  String get port => '포트';

  @override
  String get legendDown => '수신';

  @override
  String get legendUp => '송신';

  @override
  String get stateConnected => '연결됨';

  @override
  String stateAnonPerConn(int seconds) {
    return '익명 · 연결당 $seconds초';
  }

  @override
  String stateAnonCut(String time) {
    return '익명 · 차단까지 $time';
  }

  @override
  String stateSession(String id, String duration) {
    return '세션 $id · $duration';
  }

  @override
  String get stateConnecting => '연결 중…';

  @override
  String get stateProbing => '리졸버 확인 중';

  @override
  String get stateDirect => '직접 SSH';

  @override
  String get stateDirectSub => 'DNS 터널 없음 · 라우팅된 네트워크';

  @override
  String get stateIdle => '대기 중';

  @override
  String get stateIdleSub => '첫 연결 시 세션이 열립니다';

  @override
  String get connect => '연결';

  @override
  String get disconnect => '연결 해제';

  @override
  String get directTipIdle =>
      '네트워크가 인터넷으로 라우팅되는 경우: 새 SSH 터미널이 DNS를 거치지 않고 호스트에 직접 연결됩니다(훨씬 빠름). 터널 탭의 터널은 항상 DNS를 거칩니다.';

  @override
  String get directTipBusy => '직접 SSH로 전환하려면 먼저 DNS 세션의 연결을 해제하세요';

  @override
  String get directLabel => '직접 SSH, DNS 없음(라우팅된 네트워크)';

  @override
  String get windowMinute => '최근 1분';

  @override
  String get windowHour => '최근 1시간';

  @override
  String get windowDay => '최근 1일';

  @override
  String get windowAll => '실행 이후';

  @override
  String get metricRtt => '왕복 시간';

  @override
  String get metricLoss => '손실';

  @override
  String get metricQps => '요청/초';

  @override
  String get metricInFlight => '처리 중';

  @override
  String get metricEncoding => '인코딩';

  @override
  String get metricResolver => '리졸버';

  @override
  String get systemLower => '시스템';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening 대기 중 · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '연결 $n개',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => '대기 중인 터널 없음';

  @override
  String get listeningLower => '대기 중';

  @override
  String get quotaMonth => '이번 달 트래픽';

  @override
  String get quotaNote => '터널 내 수신 + 송신 · 매월 1일에 초기화';

  @override
  String get gaugeUnit => 'KBIT/S · 수신';

  @override
  String gaugeSemantics(String down, String up) {
    return '속도: 수신 $down kbit/s, 송신 $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return '최고 $rate kbit/s';
  }

  @override
  String get appStopped => '앱 중지됨';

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
    return '$h시간 $m분';
  }

  @override
  String durM(int m) {
    return '$m분';
  }

  @override
  String durS(int s) {
    return '$s초';
  }

  @override
  String get encTitle => 'DNS 응답 인코딩';

  @override
  String get encIntro =>
      '서버에서 내려오는 데이터는 DNS 응답에 담겨 전달됩니다. 인코딩은 그 형태를 정합니다. 연결할 때마다 앱은 가장 효율적인 방식부터 가장 관대한 방식까지 차례로 시도하고, 리졸버가 그대로 통과시키는 첫 번째 방식을 사용합니다.';

  @override
  String get encRowRaw => '원시 바이트: 가장 빠름';

  @override
  String get encRowB64 => 'base64: 리졸버가 출력 불가능한 바이트를 손상시키는 경우';

  @override
  String get encRowAaaa => 'IPv6 주소: TXT 응답이 필터링되는 경우';

  @override
  String get encRowA => 'IPv4 주소: 어디서나 통과, 가장 느림';

  @override
  String get encType => '유형';

  @override
  String get encThroughputHead => '처리량. ';

  @override
  String get encThroughputBody =>
      '각 열은 응답당 유효 데이터량입니다. 다운로드 처리량은 이 값에 거의 비례하며, 요청 수가 같다면 txt-raw가 a보다 약 4.5배 빠릅니다. 업로드(요청당 128바이트)는 인코딩과 무관합니다.';

  @override
  String get enc1232Head => '1232 또는 512. ';

  @override
  String get enc1232Body =>
      '사용자까지의 경로가 통과시키는 응답 크기입니다. EDNS가 있으면 1232바이트, 없으면 512바이트(처리량은 약 3분의 1).';

  @override
  String get encForceHead => '인코딩 고정 ';

  @override
  String get encForceBody =>
      '(설정 › 고급)은 「auto」가 잘못 선택할 때만 유용합니다. 리졸버에 비해 지나치게 욕심 낸 인코딩은 손실을 일으키거나 연결이 전혀 되지 않게 합니다.';

  @override
  String get encNoSession => '열린 세션 없음: 인코딩은 다음 연결 시 선택됩니다.';

  @override
  String get welcome => 'VPN-over-DNS에 오신 것을 환영합니다';

  @override
  String get welcomeSub => '다른 통신이 차단된 곳에서도 TCP 연결이 DNS를 통해 전달됩니다.';

  @override
  String get cardAccount => '내 계정으로';

  @override
  String get cardAccountText =>
      '허용된 모든 포트를 시간 제한 없이 사용합니다. 포털에서 토큰을 만든 다음 여기에 붙여넣으세요.';

  @override
  String get cardAnon => '익명 체험';

  @override
  String get cardAnonText => '계정 없이: ssh(포트 22)만 가능하며, 세션은 2분 후 끊어집니다.';

  @override
  String get apiToken => 'API 토큰';

  @override
  String get noTokenYet =>
      '아직 토큰이 없나요? Google 계정으로 포털 https://www.vpnoverdns.com 에 로그인하세요.';

  @override
  String get openPortal => '로그인 또는 계정 만들기';

  @override
  String get tokenRefusedTitle => '토큰 거부됨';

  @override
  String get tokenRefused =>
      '이 토큰은 더 이상 유효하지 않습니다. 토큰이 삭제되었거나 계정이 삭제되었습니다. 포털에서 새 토큰을 만들어 설정 › VPN-over-DNS 계정에 저장하거나 익명 모드로 전환하세요.';

  @override
  String get anonInfo =>
      '익명 체험은 원하는 컴퓨터의 포트 22로 2분간 세션을 엽니다. 무료 계정을 만들면 이 제한이 해제됩니다.';

  @override
  String get pathTest => 'DNS 경로 테스트';

  @override
  String get inProgress => '진행 중…';

  @override
  String testResult(String resolver, int ms) {
    return '리졸버 $resolver · $ms ms';
  }

  @override
  String get noAnswer => '응답 없음';

  @override
  String get testingText => '리졸버를 거쳐 VPN-over-DNS 서버에 몇 개의 요청을 보내는 중…';

  @override
  String get testOkText => '리졸버를 거쳐 서버가 응답합니다.';

  @override
  String get testFailText => '리졸버가 터널 요청을 중계하지 않습니다. 설정에서 다른 리졸버를 선택하세요.';

  @override
  String get continueButton => '계속';

  @override
  String get tokenInvalid => '잘못된 토큰: 토큰은 vod3_로 시작하며 포털에서 발급됩니다';

  @override
  String get permanentTunnels => '상시 터널';

  @override
  String get tunnelsIntro =>
      '「시작 시」 터널은 앱이 실행되자마자 대기합니다. DNS 세션은 첫 로컬 연결 때에만 열리고, 연결 없이 몇 분이 지나면 닫힙니다.';

  @override
  String get newTunnelButton => '+ 새 터널';

  @override
  String get noTunnelExample =>
      '터널이 없습니다. 예: 로컬 포트 2222 → mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '「$name」: 계정에서는 포트 $ports만 허용됩니다(포트 $port은(는) 거부됩니다). 포트는 포털에서 설정합니다.';
  }

  @override
  String get colName => '이름';

  @override
  String get colLocal => '로컬 대기';

  @override
  String get colDest => '대상';

  @override
  String get colAuto => '시작 시';

  @override
  String get colState => '상태';

  @override
  String get colTraffic => '트래픽';

  @override
  String get stoppedLower => '중지됨';

  @override
  String get portBusy => '로컬 포트 사용 중';

  @override
  String get errorLower => '오류';

  @override
  String cutSuffix(String time) {
    return ' · 차단까지 $time';
  }

  @override
  String get deleteTunnelTitle => '터널을 삭제할까요?';

  @override
  String deleteTunnelBody(String name) {
    return '「$name」은(는) 더 이상 대기하지 않습니다.';
  }

  @override
  String get newTunnelTitle => '새 터널';

  @override
  String get editTunnelTitle => '터널 편집';

  @override
  String get tunnelNameHint => '집 SSH';

  @override
  String get bindAddress => '대기 주소';

  @override
  String get localPort => '로컬 포트';

  @override
  String get bindHelp => '127.0.0.1: 이 컴퓨터만, 0.0.0.0: 로컬 네트워크 전체.';

  @override
  String get destination => '대상(이름 또는 주소)';

  @override
  String get listenAtStart => '앱 시작 시 대기';

  @override
  String get nameDestRequired => '이름과 대상은 필수입니다';

  @override
  String get portsBetween => '포트는 1~65535';

  @override
  String get copyForSupport => '지원용으로 복사';

  @override
  String get logCopied => '로그를 복사했습니다';

  @override
  String get searchLabel => '검색';

  @override
  String get searchHint => '이름, 주소…';

  @override
  String get unnamed => '(이름 없음)';

  @override
  String get unsavedChanges => '저장되지 않은 변경 사항';

  @override
  String get duplicateTip => '호스트 복제(이름 뒤에 #1, #2…)';

  @override
  String get deleteHostTip => '호스트 삭제';

  @override
  String get newHostButton => '+ 새 호스트';

  @override
  String importTip(String path) {
    return '$path의 호스트 가져오기';
  }

  @override
  String importButton(String path) {
    return '$path 가져오기';
  }

  @override
  String emptyHosts(String path) {
    return '호스트를 추가하거나 $path을(를) 가져오세요.';
  }

  @override
  String get hostBase => '호스트';

  @override
  String get deleteHostTitle => '호스트를 삭제할까요?';

  @override
  String deleteHostBody(String name) {
    return '「$name」과(와) 저장된 비밀 정보가 삭제됩니다.';
  }

  @override
  String importNotFound(String path) {
    return '$path을(를) 찾을 수 없습니다';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path에서 호스트 $n개를 가져왔습니다',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => '아니요';

  @override
  String get persistAuto => '자동(tmux, 없으면 screen, 없으면 zellij)';

  @override
  String get persistTitle => '서버의 지속 세션';

  @override
  String get sessionName => '세션 이름';

  @override
  String get persistHelpOff =>
      '지속 세션을 사용하면 연결이 끊겨도 프로그램이 서버에서 계속 실행되고, 세션을 다시 이어갈 수 있습니다. 앱이 자동으로 다시 연결되어 화면이 그대로 복원됩니다.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return '이 호스트로 연결하는 각 터미널은 서버에 자체 세션 「$name-1」, 「$name-2」…(비어 있는 가장 작은 번호)를 갖습니다. 없으면 새로 만들어집니다(시작 시 명령은 생성될 때만 실행). 연결이 끊기면 자동으로 다시 연결합니다(4분 동안 최대 8회). 터미널을 닫아도 세션은 서버에 남아 있고, 다음 터미널이 그것을 다시 찾습니다. $autoNote세션을 닫지 않고 나가려면 분리하세요(tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      '자동은 서버에 설치된 첫 번째 도구를 사용하며, 하나도 없으면 일반 셸을 사용합니다.';

  @override
  String fillIn(String fields) {
    return '입력 필요: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return '입력 필요(저장된 설정): $fields';
  }

  @override
  String get openSavedTip => '저장된 설정으로 터미널을 엽니다. 양식의 변경 사항은 그대로 유지됩니다';

  @override
  String get openWithoutSave => '저장하지 않고 터미널 열기';

  @override
  String get openTerminal => '터미널 열기';

  @override
  String get newHostTitle => '새 호스트';

  @override
  String get unsavedBanner => '● 저장되지 않은 변경 사항';

  @override
  String get cancelChangesTip => '변경 취소: 양식이 저장된 설정으로 돌아갑니다';

  @override
  String fillBeforeSave(String fields) {
    return '저장하기 전에 입력 필요: $fields';
  }

  @override
  String get displayName => '표시 이름';

  @override
  String get hostField => '호스트(이름 또는 IPv4 / IPv6 주소)';

  @override
  String get userField => '사용자';

  @override
  String get authTitle => '인증';

  @override
  String get authInherit => '기본값';

  @override
  String get authKey => 'SSH 키';

  @override
  String get authPassword => '암호';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir의 키';
  }

  @override
  String get privateKey => '개인 키';

  @override
  String passphraseLabel(String store) {
    return '암호 문구($store에 보관, 비어 있으면 키에 설정된 경우 물어봄)';
  }

  @override
  String passwordLabel(String store) {
    return '암호($store에 보관, 비어 있으면 연결할 때마다 물어봄)';
  }

  @override
  String get noPublicKey => '옆에 공개 키(.pub)가 없습니다';

  @override
  String get copyPublicKey => '공개 키 복사';

  @override
  String get publicKeyCopied => '공개 키를 복사했습니다';

  @override
  String get generateKey => '새 키 생성';

  @override
  String inheritText(String value) {
    return '설정에서 지정한 기본 인증: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return '키 $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir의 표준 키(id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, id_ecdsa, id_rsa 순으로 시도합니다.';
  }

  @override
  String get fingerprintLabel => '서버 지문:';

  @override
  String get fingerprintNone => '첫 연결 시 저장됨';

  @override
  String fingerprintSeen(String date) {
    return '· $date에 확인';
  }

  @override
  String get forwardsTitle => '이 호스트의 포워딩(SSH 세션 내)';

  @override
  String get forwardsNone =>
      '없음. 로컬(-L): 이 컴퓨터의 포트에서 서버에서 보이는 주소로, 원격(-R): 서버의 포트에서 이 컴퓨터로.';

  @override
  String get startupCommand => '시작 시 명령';

  @override
  String get jumpHost => '점프 호스트(ProxyJump)';

  @override
  String get keepalive => 'Keepalive(초, 0: 사용 안 함)';

  @override
  String get themeAndFont => '터미널 테마 및 글꼴';

  @override
  String get themeNight => '다크';

  @override
  String get themeLight => '라이트';

  @override
  String themeOption(String theme, int size) {
    return '$theme ($size pt)';
  }

  @override
  String get fwdLocal => '로컬 -L';

  @override
  String get fwdRemote => '원격 -R';

  @override
  String get portHint => '포트';

  @override
  String get destHostHint => '대상 호스트';

  @override
  String get hostOnlyProblem => '호스트만 입력: 포트는 오른쪽 입력란에';

  @override
  String get removeForward => '포워딩 삭제';

  @override
  String get missName => '표시 이름';

  @override
  String get missHost => '호스트';

  @override
  String get missPort => '올바른 포트';

  @override
  String get missUser => '사용자';

  @override
  String get missKey => '개인 키';

  @override
  String get missForwards => '포워딩(포트 1~65535, 대상 호스트)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS 계정';

  @override
  String get apiTokenCreated => 'API 토큰(포털에서 생성)';

  @override
  String get saveToken => '토큰 저장';

  @override
  String allowedPorts(String ports) {
    return '허용된 포트: $ports';
  }

  @override
  String get anonymousMode => '익명 모드(ssh만, 2분 세션)';

  @override
  String get tokenRemoved => '토큰을 삭제했습니다';

  @override
  String tokenSaved(String store) {
    return '토큰을 $store에 저장했습니다';
  }

  @override
  String get cardResolver => 'DNS 리졸버';

  @override
  String get resolverNote => '처리량에 가장 큰 영향을 주는 것은 리졸버입니다.';

  @override
  String get measuring => '측정 중…';

  @override
  String get measureAll => '모두 측정';

  @override
  String get enterResolverIp => '리졸버의 IP 주소를 입력한 다음 Enter를 누르세요';

  @override
  String get invalidIp => '잘못된 IP 주소';

  @override
  String resolverUsed(String ip) {
    return '리졸버 $ip 사용 중';
  }

  @override
  String resolverSystem(String addr) {
    return '시스템($addr)';
  }

  @override
  String get notFoundLower => '찾을 수 없음';

  @override
  String get resolverCustom => '사용자 지정';

  @override
  String get customHint => '리졸버 IP 주소 입력 후 Enter';

  @override
  String get fasterResolver => '더 빠른 리졸버';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best의 평균 응답 시간은 $ms ms입니다.\n현재 사용 중인 $current은(는) $status.\n\n변경하면 열려 있는 세션이 다시 열립니다.';
  }

  @override
  String get notMeasured => '측정되지 않았습니다';

  @override
  String answersIn(int ms) {
    return '$ms ms 만에 응답합니다';
  }

  @override
  String get answersBadly => '올바르게 응답하지 않습니다';

  @override
  String staySame(String name) {
    return '$name 유지';
  }

  @override
  String switchTo(String name) {
    return '$name(으)로 전환';
  }

  @override
  String systemNamed(String addr) {
    return '시스템($addr)';
  }

  @override
  String get noReplyFilter => '응답 없음(터널이 필터링됨?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % 손실';
  }

  @override
  String get cardSshAuth => '기본 SSH 인증';

  @override
  String get sshAuthNote => '「기본값」으로 설정된 호스트에서 사용됩니다(새 호스트의 기본 선택).';

  @override
  String get cardApplication => '앱';

  @override
  String get launchAtLogin => '로그인 시 실행(창 숨김, 터널 대기)';

  @override
  String get stayMenuBar => '창을 닫아도 메뉴 막대에 유지';

  @override
  String get stayTray => '창을 닫아도 알림 영역에 유지';

  @override
  String get autoReconnect => '연결 중 세션이 끊기면 자동으로 다시 연결';

  @override
  String get notifyOnDrop => '터널 또는 세션이 끊기면 알림';

  @override
  String get cardAdvanced => '고급';

  @override
  String get parallel => '병렬 수';

  @override
  String get maxRate => '최대 요청/초';

  @override
  String get closeAfter => '세션 닫기까지(연결 없는 시간, 분)';

  @override
  String get verboseLog => '상세 로그';

  @override
  String get advancedNote =>
      '초당 400건을 넘는 요청에는 공용 리졸버가 서버 주소를 제한합니다. 인코딩은 즉시 적용되고(세션이 다시 열림), 다른 설정은 다음 세션부터 적용됩니다.';

  @override
  String get resolverSystemName => '시스템';

  @override
  String get copiedClipboard => '클립보드에 복사했습니다';

  @override
  String get resume => '재개';

  @override
  String get reconnectPersistTip => '다시 연결하고 세션 복원';

  @override
  String get reconnectTip => '다시 연결';

  @override
  String detachedTitle(String name) {
    return '세션 「$name」 분리됨';
  }

  @override
  String detachedBody(String host) {
    return '$host에서 계속 실행 중이며, 중단한 지점부터 다시 이어갈 수 있습니다.';
  }

  @override
  String get resumeSession => '세션 재개';

  @override
  String get statusConnectingDirect => '직접 연결 중…';

  @override
  String get statusConnectingDns => 'DNS 터널로 연결 중…';

  @override
  String get statusViaDirect => '직접 SSH, DNS 없음';

  @override
  String get statusViaDns => 'DNS 터널 경유';

  @override
  String statusFingerprint(String via) {
    return '$via · 지문 확인됨';
  }

  @override
  String statusPersistent(String name) {
    return '지속 세션 「$name」';
  }

  @override
  String statusAnonCut(String time) {
    return '익명 연결이 $time 후 끊김';
  }

  @override
  String get statusEnded => '세션 종료됨';

  @override
  String statusDetached(String name) {
    return '세션 「$name」 분리됨';
  }

  @override
  String get statusOnServer => '서버에서 계속 실행 중';

  @override
  String get statusFailed => '연결 실패';

  @override
  String get closeSshTip => 'SSH 세션 닫기';

  @override
  String endSessionTitle(String name) {
    return '세션 「$name」을(를) 종료할까요?';
  }

  @override
  String endSessionBody(String host) {
    return '$host의 이 세션에서 실행 중인 프로그램이 중지됩니다.';
  }

  @override
  String get endSessionNotConnected =>
      '탭이 연결되어 있지 않습니다. 이를 위해 연결이 다시 열립니다(저장되지 않았다면 암호 또는 암호 문구를 물어봅니다). 실패해도 탭은 닫히며, 세션은 서버에 남아 있을 수 있습니다.';

  @override
  String get endButton => '종료';

  @override
  String get detachButton => '분리';

  @override
  String get detachTip => '탭은 남고, 세션은 서버에서 계속 실행되며 나중에 다시 이어갈 수 있습니다';

  @override
  String endTip(String name) {
    return '서버의 세션 「$name」을(를) 중지하고 탭을 닫습니다';
  }

  @override
  String get allTerminals => '모든 터미널';

  @override
  String newTerminalTo(String host) {
    return '$host로 새 터미널';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH 호스트에서 입력 필요: $fields';
  }

  @override
  String get newTerminal => '새 터미널';

  @override
  String hostIncomplete(String host) {
    return '$host(입력 필요)';
  }

  @override
  String get noHostMenu => '호스트가 없습니다. 「SSH 호스트」에서 추가하세요';

  @override
  String get noSession => '열려 있는 SSH 세션 없음';

  @override
  String get chooseHostDirect => '호스트를 선택하세요: DNS 터널 없이 SSH로 직접 연결합니다.';

  @override
  String get chooseHostDns => '호스트를 선택하세요: 연결은 DNS 터널을 거칩니다.';

  @override
  String get manageHosts => '호스트 관리';

  @override
  String get prevTerminals => '이전 터미널';

  @override
  String get nextTerminals => '다음 터미널';

  @override
  String get toAdd => '입력 필요';

  @override
  String sayDetachedHost(String name, String host) {
    return '세션 「$name」이(가) 분리되었습니다. $host에서 계속 실행 중이며 다시 이어갈 수 있습니다(재개 버튼).';
  }

  @override
  String sayDetached(String name) {
    return '세션 「$name」이(가) 분리되었습니다. 서버에서 계속 실행 중이며 다시 이어갈 수 있습니다(재개 버튼).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS 터널로 $host:$port에 연결 중…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH 세션이 $seconds초 만에 설정되었습니다';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '지속 세션 「$name」($tool): 연결이 끊겨도 서버에서 계속 실행되며, 다시 연결하면 이어집니다.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. 세션 「$name」은(는) 서버에서 계속 실행 중입니다. 재개를 누르면 다시 열립니다($seconds초 동안). 토큰을 사용하면 제한이 해제됩니다.';
  }

  @override
  String sayDisconnected(String name) {
    return '연결이 해제되었습니다. 세션 「$name」은(는) 서버에서 계속 실행 중이며 다시 이어갈 수 있습니다(재개 버튼).';
  }

  @override
  String get sayConnectionLost => '연결이 끊김';

  @override
  String get sayEnded => '세션이 종료되었습니다.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. 제한 없이 연결하려면 설정 › VPN-over-DNS 계정에 토큰을 입력하고 「익명 모드」 선택을 해제하세요.';
  }

  @override
  String sayFailed(String error) {
    return '실패: $error';
  }

  @override
  String sayJump(String host) {
    return '$host을(를) 통해 점프 중…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port에 직접 연결 중(DNS 터널 없음)…';
  }

  @override
  String sayKeyMissing(String path) {
    return '키를 찾을 수 없음: $path';
  }

  @override
  String askPassword(String host) {
    return '$host의 암호';
  }

  @override
  String askPassphrase(String path) {
    return '키 $path의 암호 문구';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return '키 $path을(를) 읽을 수 없음: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host의 키가 변경되었습니다!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host에 처음 연결';
  }

  @override
  String get hostKeyChangedBody =>
      '제시된 키가 저장된 키와 다릅니다. 공격(가로채기)이거나 서버를 다시 설치했을 수 있습니다.';

  @override
  String get hostKeyFirstBody => '허용하기 전에 서버 키의 지문을 확인하세요:';

  @override
  String hostKeyStored(String fingerprint) {
    return '저장됨: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return '로컬 포워딩 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return '포트 $port의 원격 포워딩이 서버에서 거부되었습니다';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return '원격 포워딩 서버 포트 $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type $listen 포워딩 실패: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries회 시도 후 포기했습니다. 세션 「$name」은(는) 서버에서 계속 실행 중이며 다시 이어갈 수 있습니다(재개 버튼).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay초 후 다시 연결합니다($n/$total번째 시도). 세션은 서버에서 계속 실행 중이며 이어집니다…';
  }

  @override
  String sayEnding(String name) {
    return '서버의 세션 「$name」을(를) 종료하는 중…';
  }

  @override
  String sayEndingNew(String name) {
    return '서버의 세션 「$name」을(를) 종료하는 중(새 연결)…';
  }

  @override
  String askWhyEnd(String name) {
    return '서버의 세션 「$name」을(를) 종료하기 위해 연결을 다시 엽니다.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host의 세션 「$name」을(를) 종료하지 못했습니다($error). 탭은 닫혔지만 세션은 서버에서 계속 실행 중일 수 있습니다(이 호스트에 다음에 연결하면 분리된 상태로 다시 나타납니다).';
  }

  @override
  String sayRetryCancelled(String name) {
    return '다시 연결이 취소되었습니다. 세션 「$name」은(는) 서버에서 계속 실행 중이며 다시 이어갈 수 있습니다(재개 버튼).';
  }

  @override
  String sayResuming(String name) {
    return '세션 「$name」을(를) 재개하는 중…';
  }

  @override
  String get errTooManyJumps => '점프가 너무 많음(ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return '익명 모드에서는 각 연결이 열린 지 $seconds초 후 서버에 의해 끊깁니다';
  }

  @override
  String logServiceError(String error) {
    return '서비스: $error';
  }

  @override
  String logStarting(int n) {
    return '시작: 시작 시 터널 $n개';
  }

  @override
  String logCannotStart(String error) {
    return '서비스를 시작할 수 없음: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return '설정이 거부됨: $error';
  }

  @override
  String get logDirectOn => '직접 SSH: 새 SSH 연결이 DNS 터널 없이 호스트에 직접 연결됩니다';

  @override
  String get logDirectOff => 'DNS 경유 SSH: 새 SSH 연결이 DNS 터널을 거칩니다';

  @override
  String get logTransportChanged => '리졸버 또는 인코딩이 변경됨: 새 설정으로 세션을 다시 엽니다';

  @override
  String get errLocalPort => '로컬 포트를 열 수 없습니다';

  @override
  String logProbe(String encoding, String size) {
    return '확인: $encoding $size 선택됨';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS 세션을 여는 중(리졸버 $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return '익명 세션 $id 열림: ssh만, 연결당 $seconds초';
  }

  @override
  String logOpened(int id, String ports) {
    return '세션 $id 열림, 허용된 포트: $ports';
  }

  @override
  String get logClosedForChange => '리졸버 또는 인코딩을 변경하기 위해 세션을 닫음: 다시 엽니다';

  @override
  String logSessionFailed(String reason) {
    return '세션 실패: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return '세션 닫힘: $reason';
  }

  @override
  String get logAnonEnded =>
      '익명 세션 종료: 최대 시간에 도달했습니다. 제한 없는 세션을 사용하려면 설정 › VPN-over-DNS 계정에 토큰을 입력하세요.';

  @override
  String get notifAnonEndedTitle => '익명 세션 종료';

  @override
  String get notifAnonEndedBody =>
      '익명 세션의 최대 시간에 도달했습니다. 토큰(설정 › VPN-over-DNS 계정)을 사용하면 세션에 제한이 없습니다.';

  @override
  String get notifDnsFailed => 'DNS 연결 불가';

  @override
  String get notifDnsClosed => 'DNS 세션 닫힘';

  @override
  String get logReconnecting => '자동으로 다시 연결 중…';

  @override
  String logServerMessage(String text) {
    return '서버 메시지: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS 서버 메시지';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return '터널 「$name」이(가) $bind:$port에서 대기 중 → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind에서 대기할 수 없음: $error';
  }

  @override
  String get notifTunnelDown => '터널을 사용할 수 없음';

  @override
  String logStream(int stream, String target) {
    return '스트림 $stream이(가) $target에 연결됨';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target에 대한 연결이 서버에서 거부됨: $reason';
  }

  @override
  String get notifRefused => '연결 거부됨';

  @override
  String logServiceStopped(String error) {
    return '서비스 중지됨: $error';
  }

  @override
  String keyExists(String path) {
    return '$path이(가) 이미 있습니다: 유지됨(덮어쓰지 않음)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen 실패: $error';
  }

  @override
  String keyCreated(String path) {
    return '키 생성됨: $path';
  }

  @override
  String logTray(String error) {
    return '메뉴 막대 아이콘을 사용할 수 없음: $error';
  }

  @override
  String get trayConnectedAnon => '● 연결됨 · 익명';

  @override
  String trayConnectedSession(String id) {
    return '● 연결됨 · 세션 $id';
  }

  @override
  String get trayConnecting => '◌ 연결 중…';

  @override
  String get trayIdle => '○ 대기 중';

  @override
  String trayQuota(String used, String limit) {
    return '이번 달 트래픽: $used / $limit';
  }

  @override
  String get trayNoTunnel => '터널 없음';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name(:$port) — $state';
  }

  @override
  String get trayOpenWindow => '창 열기';

  @override
  String get trayQuit => 'VPN-over-DNS 종료';

  @override
  String get storeWindows => '자격 증명 관리자';

  @override
  String get storeMac => '키체인';

  @override
  String get storeOther => '시스템 키링';

  @override
  String get persistToolsAuto => 'tmux, screen 또는 zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
