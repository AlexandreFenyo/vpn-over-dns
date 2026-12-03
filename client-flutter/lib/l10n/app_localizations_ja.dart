// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get tabTerminal => 'ターミナル';

  @override
  String get tabHosts => 'SSHホスト';

  @override
  String get tabTunnels => 'トンネル';

  @override
  String get tabSettings => '設定';

  @override
  String get tabLog => 'ログ';

  @override
  String get quotaReached => '今月のクオータに到達';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get edit => '編集';

  @override
  String get paste => 'ペースト';

  @override
  String get copy => 'コピー';

  @override
  String get close => '閉じる';

  @override
  String get ok => 'OK';

  @override
  String get accept => '許可';

  @override
  String get refuse => '拒否';

  @override
  String get replaceKey => '鍵を置き換える';

  @override
  String get none => 'なし';

  @override
  String get requiredField => '必須';

  @override
  String get portRange => 'ポートは1～65535';

  @override
  String get add => '+ 追加';

  @override
  String get forget => '削除';

  @override
  String get port => 'ポート';

  @override
  String get legendDown => '受信';

  @override
  String get legendUp => '送信';

  @override
  String get stateConnected => '接続済み';

  @override
  String stateAnonPerConn(int seconds) {
    return '匿名 · 接続ごとに$seconds秒';
  }

  @override
  String stateAnonCut(String time) {
    return '匿名 · 切断まで$time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'セッション $id · $duration';
  }

  @override
  String get stateConnecting => '接続中…';

  @override
  String get stateProbing => 'リゾルバを調査中';

  @override
  String get stateDirect => '直接SSH';

  @override
  String get stateDirectSub => 'DNSトンネルなし · ルーティングされたネットワーク';

  @override
  String get stateIdle => '待機中';

  @override
  String get stateIdleSub => '最初の接続時にセッションを開始';

  @override
  String get connect => '接続';

  @override
  String get disconnect => '切断';

  @override
  String get directTipIdle =>
      'ネットワークがインターネットにルーティングされている場合：新しいSSHターミナルはDNSを経由せずホストに直接接続します（はるかに高速）。「トンネル」タブのトンネルは常にDNSを経由します。';

  @override
  String get directTipBusy => '直接SSHに切り替えるには、先にDNSセッションを切断してください';

  @override
  String get directLabel => '直接SSH、DNSなし（ルーティングされたネットワーク）';

  @override
  String get windowMinute => '直近1分';

  @override
  String get windowHour => '直近1時間';

  @override
  String get windowDay => '直近1日';

  @override
  String get windowAll => '起動以降';

  @override
  String get metricRtt => '往復時間';

  @override
  String get metricLoss => '損失';

  @override
  String get metricQps => 'リクエスト/秒';

  @override
  String get metricInFlight => '処理中';

  @override
  String get metricEncoding => 'エンコーディング';

  @override
  String get metricResolver => 'リゾルバ';

  @override
  String get systemLower => 'システム';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening 待機中 · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 件の接続',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => '待機中のトンネルはありません';

  @override
  String get listeningLower => '待機中';

  @override
  String get quotaMonth => '今月のトラフィック';

  @override
  String get quotaNote => 'トンネル内の受信＋送信 · 毎月1日にリセット';

  @override
  String get gaugeUnit => 'KBIT/S · 受信';

  @override
  String gaugeSemantics(String down, String up) {
    return '速度：受信 $down kbit/s、送信 $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'ピーク $rate kbit/s';
  }

  @override
  String get appStopped => 'アプリ停止中';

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
    return '$h時間$m分';
  }

  @override
  String durM(int m) {
    return '$m分';
  }

  @override
  String durS(int s) {
    return '$s秒';
  }

  @override
  String get encTitle => 'DNS応答のエンコーディング';

  @override
  String get encIntro =>
      'サーバから下ってくるデータはDNS応答で運ばれます。エンコーディングはその形式を決めるものです。接続のたびに、アプリは最も効率的なものから最も寛容なものへと順に試し、お使いのリゾルバがそのまま通した最初のものを採用します。';

  @override
  String get encRowRaw => '生のバイト：最速';

  @override
  String get encRowB64 => 'base64：リゾルバが表示できないバイトを壊す場合';

  @override
  String get encRowAaaa => 'IPv6アドレス：TXT応答がフィルタされる場合';

  @override
  String get encRowA => 'IPv4アドレス：どこでも通る、最も低速';

  @override
  String get encType => 'タイプ';

  @override
  String get encThroughputHead => 'スループット。 ';

  @override
  String get encThroughputBody =>
      '各列は1応答あたりの有効データ量です。下りのスループットはほぼそれに比例し、リクエスト数が同じなら txt-raw は a の約4.5倍高速です。上り（1リクエストあたり128バイト）はエンコーディングに依存しません。';

  @override
  String get enc1232Head => '1232 または 512。 ';

  @override
  String get enc1232Body =>
      'お使いの経路が通す応答サイズです。EDNSありなら1232バイト、なければ512バイト（スループットは約3分の1）。';

  @override
  String get encForceHead => 'エンコーディングを固定する ';

  @override
  String get encForceBody =>
      '（設定 › 詳細）のは、「auto」の選択が適切でない場合のみ有用です。リゾルバに対して欲張りすぎるエンコーディングは、損失を招くか、まったく接続できなくなります。';

  @override
  String get encNoSession => 'セッションが開いていません：エンコーディングは次回の接続時に選択されます。';

  @override
  String get welcome => 'VPN-over-DNSへようこそ';

  @override
  String get welcomeSub => '他の通信がブロックされていても、TCP接続はDNSを通ります。';

  @override
  String get cardAccount => '自分のアカウントで';

  @override
  String get cardAccountText =>
      '許可されたすべてのポートを、時間制限なしで利用できます。ポータルでトークンを作成し、ここに貼り付けてください。';

  @override
  String get cardAnon => '匿名お試し';

  @override
  String get cardAnonText => 'アカウントなし：ssh（ポート22）のみ、セッションは2分で切断されます。';

  @override
  String get apiToken => 'APIトークン';

  @override
  String get noTokenYet =>
      'トークンをお持ちでない場合は、Googleでポータル https://www.vpnoverdns.com にログインしてください。';

  @override
  String get openPortal => 'ログインまたはアカウント作成';

  @override
  String get tokenRefusedTitle => 'トークンが拒否されました';

  @override
  String get tokenRefused =>
      'このトークンは無効になりました。削除されたか、アカウントが削除されています。ポータルで新しいトークンを作成して「設定 › VPN-over-DNSアカウント」に保存するか、匿名モードに切り替えてください。';

  @override
  String get anonInfo =>
      '匿名お試しでは、任意のマシンのポート22に2分間のセッションを開きます。無料アカウントを作成すると、これらの制限がなくなります。';

  @override
  String get pathTest => 'DNS経路のテスト';

  @override
  String get inProgress => '実行中…';

  @override
  String testResult(String resolver, int ms) {
    return 'リゾルバ $resolver · $ms ms';
  }

  @override
  String get noAnswer => '応答なし';

  @override
  String get testingText => 'お使いのリゾルバ経由で、VPN-over-DNSサーバにいくつかリクエストを送信しています…';

  @override
  String get testOkText => 'お使いのリゾルバ経由でサーバが応答しました。';

  @override
  String get testFailText => 'お使いのリゾルバはトンネルのリクエストを中継しません。設定で別のリゾルバを選んでください。';

  @override
  String get continueButton => '続ける';

  @override
  String get tokenInvalid => '無効なトークン：トークンは vod3_ で始まり、ポータルで発行されます';

  @override
  String get permanentTunnels => '常時トンネル';

  @override
  String get tunnelsIntro =>
      '「起動時」のトンネルは、アプリの起動直後から待機します。DNSセッションは最初のローカル接続時にのみ開かれ、接続がないまま数分たつと閉じられます。';

  @override
  String get newTunnelButton => '+ 新規トンネル';

  @override
  String get noTunnelExample =>
      'トンネルがありません。例：ローカルポート2222 → mon-serveur.example.com:22。';

  @override
  String portsRefused(String name, String ports, int port) {
    return '「$name」：お使いのアカウントで許可されているのはポート $ports のみです（ポート $port は拒否されます）。ポートはポータルで設定します。';
  }

  @override
  String get colName => '名前';

  @override
  String get colLocal => 'ローカル待機';

  @override
  String get colDest => '宛先';

  @override
  String get colAuto => '起動時';

  @override
  String get colState => '状態';

  @override
  String get colTraffic => 'トラフィック';

  @override
  String get stoppedLower => '停止中';

  @override
  String get portBusy => 'ローカルポート使用中';

  @override
  String get errorLower => 'エラー';

  @override
  String cutSuffix(String time) {
    return ' · 切断まで$time';
  }

  @override
  String get deleteTunnelTitle => 'トンネルを削除しますか？';

  @override
  String deleteTunnelBody(String name) {
    return '「$name」は待機しなくなります。';
  }

  @override
  String get newTunnelTitle => '新規トンネル';

  @override
  String get editTunnelTitle => 'トンネルを編集';

  @override
  String get tunnelNameHint => '自宅のSSH';

  @override
  String get bindAddress => '待機アドレス';

  @override
  String get localPort => 'ローカルポート';

  @override
  String get bindHelp => '127.0.0.1：このマシンのみ、0.0.0.0：ローカルネットワーク全体。';

  @override
  String get destination => '宛先（名前またはアドレス）';

  @override
  String get listenAtStart => 'アプリの起動時に待機する';

  @override
  String get nameDestRequired => '名前と宛先は必須です';

  @override
  String get portsBetween => 'ポートは1～65535';

  @override
  String get copyForSupport => 'サポート用にコピー';

  @override
  String get logCopied => 'ログをコピーしました';

  @override
  String get searchLabel => '検索';

  @override
  String get searchHint => '名前、アドレス…';

  @override
  String get unnamed => '（名前なし）';

  @override
  String get unsavedChanges => '未保存の変更';

  @override
  String get duplicateTip => 'ホストを複製（名前の後ろに #1、#2…）';

  @override
  String get deleteHostTip => 'ホストを削除';

  @override
  String get newHostButton => '+ 新規ホスト';

  @override
  String importTip(String path) {
    return '$path のホストをインポート';
  }

  @override
  String importButton(String path) {
    return '$path をインポート';
  }

  @override
  String emptyHosts(String path) {
    return 'ホストを追加するか、$path をインポートしてください。';
  }

  @override
  String get hostBase => 'ホスト';

  @override
  String get deleteHostTitle => 'ホストを削除しますか？';

  @override
  String deleteHostBody(String name) {
    return '「$name」と保存されているシークレットが削除されます。';
  }

  @override
  String importNotFound(String path) {
    return '$path が見つかりません';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path から $n 件のホストをインポートしました',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'しない';

  @override
  String get persistAuto => '自動（tmux、なければ screen、なければ zellij）';

  @override
  String get persistTitle => 'サーバ上の永続セッション';

  @override
  String get sessionName => 'セッション名';

  @override
  String get persistHelpOff =>
      '永続セッションを使うと、接続が切れてもプログラムはサーバ上で動き続け、セッションを再開できます。アプリが自動的に再接続し、画面がそのまま戻ります。';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'このホストへの各ターミナルには、サーバ上に専用のセッション「$name-1」「$name-2」…（空いている最小の番号）が作られます。存在しなければ作成されます（起動時コマンドは作成時にのみ実行）。接続が切れると自動的に再接続します（4分間で最大8回）。ターミナルを閉じてもセッションはサーバに残り、次のターミナルがそれを見つけます。$autoNoteセッションを閉じずに終了するにはデタッチします（tmux：Ctrl-b d、screen：Ctrl-a d、zellij：Ctrl-o d）。';
  }

  @override
  String get persistAutoNote =>
      '自動の場合、サーバにインストールされている最初のツールを使い、どれもなければ通常のシェルを使います。';

  @override
  String fillIn(String fields) {
    return '入力が必要：$fields';
  }

  @override
  String fillInSaved(String fields) {
    return '入力が必要（保存済みの設定）：$fields';
  }

  @override
  String get openSavedTip => '保存済みの設定でターミナルを開きます。フォームの変更内容はそのまま残ります';

  @override
  String get openWithoutSave => '保存せずにターミナルを開く';

  @override
  String get openTerminal => 'ターミナルを開く';

  @override
  String get newHostTitle => '新規ホスト';

  @override
  String get unsavedBanner => '● 未保存の変更';

  @override
  String get cancelChangesTip => '変更を取り消す：フォームが保存済みの設定に戻ります';

  @override
  String fillBeforeSave(String fields) {
    return '保存前に入力が必要：$fields';
  }

  @override
  String get displayName => '表示名';

  @override
  String get hostField => 'ホスト（名前またはIPv4 / IPv6アドレス）';

  @override
  String get userField => 'ユーザ';

  @override
  String get authTitle => '認証';

  @override
  String get authInherit => 'デフォルト';

  @override
  String get authKey => 'SSH鍵';

  @override
  String get authPassword => 'パスワード';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir の鍵';
  }

  @override
  String get privateKey => '秘密鍵';

  @override
  String passphraseLabel(String store) {
    return 'パスフレーズ（$storeに保存。空欄：鍵に設定されている場合は入力を求める）';
  }

  @override
  String passwordLabel(String store) {
    return 'パスワード（$storeに保存。空欄：接続のたびに入力を求める）';
  }

  @override
  String get noPublicKey => '隣に公開鍵（.pub）がありません';

  @override
  String get copyPublicKey => '公開鍵をコピー';

  @override
  String get publicKeyCopied => '公開鍵をコピーしました';

  @override
  String get generateKey => '新しい鍵を生成';

  @override
  String inheritText(String value) {
    return '設定で指定されたデフォルトの認証：$value。';
  }

  @override
  String defaultAuthKey(String path) {
    return '鍵 $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir の標準の鍵（id_ed25519、id_ecdsa、id_rsa）';
  }

  @override
  String triesKeys(String path) {
    return '$path、id_ecdsa、id_rsa の順に試します。';
  }

  @override
  String get fingerprintLabel => 'サーバのフィンガープリント：';

  @override
  String get fingerprintNone => '最初の接続時に保存されます';

  @override
  String fingerprintSeen(String date) {
    return '· $date に確認';
  }

  @override
  String get forwardsTitle => 'このホストの転送（SSHセッション内）';

  @override
  String get forwardsNone =>
      'なし。ローカル（-L）：このマシンのポートからサーバ側から見えるアドレスへ。リモート（-R）：サーバのポートからこのマシンへ。';

  @override
  String get startupCommand => '起動時コマンド';

  @override
  String get jumpHost => '踏み台（ProxyJump）';

  @override
  String get keepalive => 'Keepalive（秒、0：なし）';

  @override
  String get themeAndFont => 'ターミナルのテーマとフォント';

  @override
  String get themeNight => 'ダーク';

  @override
  String get themeLight => 'ライト';

  @override
  String themeOption(String theme, int size) {
    return '$theme（$size pt）';
  }

  @override
  String get fwdLocal => 'ローカル -L';

  @override
  String get fwdRemote => 'リモート -R';

  @override
  String get portHint => 'ポート';

  @override
  String get destHostHint => '宛先ホスト';

  @override
  String get hostOnlyProblem => 'ホストのみを入力：ポートは右のフィールドへ';

  @override
  String get removeForward => '転送を削除';

  @override
  String get missName => '表示名';

  @override
  String get missHost => 'ホスト';

  @override
  String get missPort => '有効なポート';

  @override
  String get missUser => 'ユーザ';

  @override
  String get missKey => '秘密鍵';

  @override
  String get missForwards => '転送（ポートは1～65535、宛先ホスト）';

  @override
  String get cardAccountTitle => 'VPN-over-DNSアカウント';

  @override
  String get apiTokenCreated => 'APIトークン（ポータルで作成）';

  @override
  String get saveToken => 'トークンを保存';

  @override
  String allowedPorts(String ports) {
    return '許可されたポート：$ports';
  }

  @override
  String get anonymousMode => '匿名モード（sshのみ、2分間のセッション）';

  @override
  String get tokenRemoved => 'トークンを削除しました';

  @override
  String tokenSaved(String store) {
    return 'トークンを$storeに保存しました';
  }

  @override
  String get cardResolver => 'DNSリゾルバ';

  @override
  String get resolverNote => 'スループットに最も影響するのはリゾルバです。';

  @override
  String get measuring => '測定中…';

  @override
  String get measureAll => 'すべて測定';

  @override
  String get enterResolverIp => 'リゾルバのIPアドレスを入力して Enter を押してください';

  @override
  String get invalidIp => '無効なIPアドレス';

  @override
  String resolverUsed(String ip) {
    return 'リゾルバ $ip を使用中';
  }

  @override
  String resolverSystem(String addr) {
    return 'システム（$addr）';
  }

  @override
  String get notFoundLower => '見つかりません';

  @override
  String get resolverCustom => 'カスタム';

  @override
  String get customHint => 'リゾルバのIPアドレス、そして Enter';

  @override
  String get fasterResolver => 'より高速なリゾルバ';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best の平均応答時間は $ms ms です。\n現在使用中の $current は、$status。\n\n変更すると、開いているセッションが再接続されます。';
  }

  @override
  String get notMeasured => '測定されていません';

  @override
  String answersIn(int ms) {
    return '$ms ms で応答しています';
  }

  @override
  String get answersBadly => '正しく応答していません';

  @override
  String staySame(String name) {
    return '$name のままにする';
  }

  @override
  String switchTo(String name) {
    return '$name に切り替える';
  }

  @override
  String systemNamed(String addr) {
    return 'システム（$addr）';
  }

  @override
  String get noReplyFilter => '応答なし（トンネルがフィルタされている？）';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % 損失';
  }

  @override
  String get cardSshAuth => 'SSHのデフォルト認証';

  @override
  String get sshAuthNote => '「デフォルト」に設定されたホストで使用されます（新規ホストの初期値）。';

  @override
  String get cardApplication => 'アプリ';

  @override
  String get launchAtLogin => 'ログイン時に起動（ウィンドウは非表示、トンネルは待機）';

  @override
  String get stayMenuBar => 'ウィンドウを閉じてもメニューバーに残る';

  @override
  String get stayTray => 'ウィンドウを閉じても通知領域に残る';

  @override
  String get autoReconnect => '接続中にセッションが切れたら自動的に再接続';

  @override
  String get notifyOnDrop => 'トンネルまたはセッションが切れたときに通知';

  @override
  String get cardAdvanced => '詳細';

  @override
  String get parallel => '並列数';

  @override
  String get maxRate => '最大リクエスト/秒';

  @override
  String get closeAfter => 'セッションを閉じるまで（接続なしの分数）';

  @override
  String get verboseLog => '詳細ログ';

  @override
  String get advancedNote =>
      '1秒あたり400リクエストを超えると、パブリックリゾルバはサーバのアドレスを制限します。エンコーディングは即座に適用され（セッションが再接続されます）、その他の設定は次のセッションから適用されます。';

  @override
  String get resolverSystemName => 'システム';

  @override
  String get copiedClipboard => 'クリップボードにコピーしました';

  @override
  String get resume => '再開';

  @override
  String get reconnectPersistTip => '再接続してセッションを復元';

  @override
  String get reconnectTip => '再接続';

  @override
  String detachedTitle(String name) {
    return 'セッション「$name」はデタッチされています';
  }

  @override
  String detachedBody(String host) {
    return '$host 上で動き続けており、中断したところから再開できます。';
  }

  @override
  String get resumeSession => 'セッションを再開';

  @override
  String get statusConnectingDirect => '直接接続中…';

  @override
  String get statusConnectingDns => 'DNSトンネル経由で接続中…';

  @override
  String get statusViaDirect => '直接SSH、DNSなし';

  @override
  String get statusViaDns => 'DNSトンネル経由';

  @override
  String statusFingerprint(String via) {
    return '$via · フィンガープリント確認済み';
  }

  @override
  String statusPersistent(String name) {
    return '永続セッション「$name」';
  }

  @override
  String statusAnonCut(String time) {
    return '匿名接続は$time後に切断';
  }

  @override
  String get statusEnded => 'セッション終了';

  @override
  String statusDetached(String name) {
    return 'セッション「$name」はデタッチ済み';
  }

  @override
  String get statusOnServer => 'サーバ上で動き続けています';

  @override
  String get statusFailed => '接続に失敗しました';

  @override
  String get closeSshTip => 'SSHセッションを閉じる';

  @override
  String endSessionTitle(String name) {
    return 'セッション「$name」を終了しますか？';
  }

  @override
  String endSessionBody(String host) {
    return '$host 上のこのセッションで動いているプログラムは停止されます。';
  }

  @override
  String get endSessionNotConnected =>
      'タブは接続されていません。そのために接続が再度開かれます（保存されていない場合はパスワードまたはパスフレーズを入力します）。失敗した場合でもタブは閉じられ、セッションはサーバに残ることがあります。';

  @override
  String get endButton => '終了';

  @override
  String get detachButton => 'デタッチ';

  @override
  String get detachTip => 'タブは残り、セッションはサーバ上で動き続け、後で再開できます';

  @override
  String endTip(String name) {
    return 'サーバ上のセッション「$name」を停止し、タブを閉じます';
  }

  @override
  String get allTerminals => 'すべてのターミナル';

  @override
  String newTerminalTo(String host) {
    return '$host への新規ターミナル';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSHホストで入力が必要：$fields';
  }

  @override
  String get newTerminal => '新規ターミナル';

  @override
  String hostIncomplete(String host) {
    return '$host（要入力）';
  }

  @override
  String get noHostMenu => 'ホストがありません。「SSHホスト」で追加してください';

  @override
  String get noSession => '開いているSSHセッションはありません';

  @override
  String get chooseHostDirect => 'ホストを選んでください：DNSトンネルを使わず、SSHで直接接続します。';

  @override
  String get chooseHostDns => 'ホストを選んでください：接続はDNSトンネルを経由します。';

  @override
  String get manageHosts => 'ホストを管理';

  @override
  String get prevTerminals => '前のターミナル';

  @override
  String get nextTerminals => '次のターミナル';

  @override
  String get toAdd => '要入力';

  @override
  String sayDetachedHost(String name, String host) {
    return 'セッション「$name」はデタッチされました。$host 上で動き続けており、再開できます（「再開」ボタン）。';
  }

  @override
  String sayDetached(String name) {
    return 'セッション「$name」はデタッチされました。サーバ上で動き続けており、再開できます（「再開」ボタン）。';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNSトンネル経由で $host:$port に接続中…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSHセッションを$seconds秒で確立しました';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '永続セッション「$name」（$tool）：接続が切れてもサーバ上で動き続け、再接続時に再開されます。';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit。セッション「$name」はサーバ上で動き続けています。「再開」で再び開けます（$seconds秒間）。トークンを設定すると制限がなくなります。';
  }

  @override
  String sayDisconnected(String name) {
    return '切断されました。セッション「$name」はサーバ上で動き続けており、再開できます（「再開」ボタン）。';
  }

  @override
  String get sayConnectionLost => '接続が切れました';

  @override
  String get sayEnded => 'セッションが終了しました。';

  @override
  String sayAnonLimit(String limit) {
    return '$limit。制限なしで接続するには、設定 › VPN-over-DNSアカウントでトークンを入力し、「匿名モード」のチェックを外してください。';
  }

  @override
  String sayFailed(String error) {
    return '失敗：$error';
  }

  @override
  String sayJump(String host) {
    return '$host 経由で踏み台接続中…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port に直接接続中（DNSトンネルなし）…';
  }

  @override
  String sayKeyMissing(String path) {
    return '鍵が見つかりません：$path';
  }

  @override
  String askPassword(String host) {
    return '$host のパスワード';
  }

  @override
  String askPassphrase(String path) {
    return '鍵 $path のパスフレーズ';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return '鍵 $path を読み込めません：$error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host の鍵が変更されました！';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host への初回接続';
  }

  @override
  String get hostKeyChangedBody =>
      '提示された鍵が保存されている鍵と異なります。攻撃（傍受）か、サーバの再インストールの可能性があります。';

  @override
  String get hostKeyFirstBody => '許可する前に、サーバの鍵のフィンガープリントを確認してください：';

  @override
  String hostKeyStored(String fingerprint) {
    return '保存済み：$fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'ローカル転送 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'ポート $port のリモート転送がサーバに拒否されました';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'リモート転送 サーバのポート $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type $listen の転送に失敗しました：$error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why：$tries回試行して中止しました。セッション「$name」はサーバ上で動き続けており、再開できます（「再開」ボタン）。';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why：$delay秒後に再接続します（$n/$total回目）。セッションはサーバ上で動き続けており、再開されます…';
  }

  @override
  String sayEnding(String name) {
    return 'サーバ上のセッション「$name」を終了中…';
  }

  @override
  String sayEndingNew(String name) {
    return 'サーバ上のセッション「$name」を終了中（新規接続）…';
  }

  @override
  String askWhyEnd(String name) {
    return 'サーバ上のセッション「$name」を終了するため、接続を再度開きます。';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host 上のセッション「$name」を終了できませんでした（$error）。タブは閉じられましたが、セッションはサーバ上で動き続けている可能性があります（このホストへの次回接続時にデタッチ状態で再表示されます）。';
  }

  @override
  String sayRetryCancelled(String name) {
    return '再接続を取り消しました。セッション「$name」はサーバ上で動き続けており、再開できます（「再開」ボタン）。';
  }

  @override
  String sayResuming(String name) {
    return 'セッション「$name」を再開中…';
  }

  @override
  String get errTooManyJumps => '踏み台が多すぎます（ProxyJump）';

  @override
  String anonymousLimit(int seconds) {
    return '匿名モードでは、各接続はサーバによって開始から$seconds秒後に切断されます';
  }

  @override
  String logServiceError(String error) {
    return 'サービス：$error';
  }

  @override
  String logStarting(int n) {
    return '起動：起動時のトンネル $n 件';
  }

  @override
  String logCannotStart(String error) {
    return 'サービスを開始できません：$error';
  }

  @override
  String logSettingsRefused(String error) {
    return '設定が拒否されました：$error';
  }

  @override
  String get logDirectOn => '直接SSH：新しいSSH接続はDNSトンネルを使わずホストに直接接続します';

  @override
  String get logDirectOff => 'DNS経由SSH：新しいSSH接続はDNSトンネルを経由します';

  @override
  String get logTransportChanged =>
      'リゾルバまたはエンコーディングが変更されました：新しい設定でセッションを再接続します';

  @override
  String get errLocalPort => 'ローカルポートを開けませんでした';

  @override
  String logProbe(String encoding, String size) {
    return '調査：$encoding $size を採用';
  }

  @override
  String logOpening(String resolver) {
    return 'DNSセッションを開いています（リゾルバ $resolver）…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return '匿名セッション $id を開きました：sshのみ、接続ごとに$seconds秒';
  }

  @override
  String logOpened(int id, String ports) {
    return 'セッション $id を開きました、許可されたポート：$ports';
  }

  @override
  String get logClosedForChange => 'リゾルバまたはエンコーディングを変更するためセッションを閉じました：再接続します';

  @override
  String logSessionFailed(String reason) {
    return 'セッションの失敗：$reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'セッションを閉じました：$reason';
  }

  @override
  String get logAnonEnded =>
      '匿名セッションが終了しました：最大時間に達しました。制限のないセッションには、設定 › VPN-over-DNSアカウントでトークンを入力してください。';

  @override
  String get notifAnonEndedTitle => '匿名セッションが終了しました';

  @override
  String get notifAnonEndedBody =>
      '匿名セッションの最大時間に達しました。トークン（設定 › VPN-over-DNSアカウント）を使うと、セッションに制限はありません。';

  @override
  String get notifDnsFailed => 'DNS接続に失敗しました';

  @override
  String get notifDnsClosed => 'DNSセッションが閉じられました';

  @override
  String get logReconnecting => '自動再接続中…';

  @override
  String logServerMessage(String text) {
    return 'サーバからのメッセージ：$text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNSサーバからのメッセージ';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'トンネル「$name」が $bind:$port で待機中 → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind で待機できません：$error';
  }

  @override
  String get notifTunnelDown => 'トンネルが利用できません';

  @override
  String logStream(int stream, String target) {
    return 'ストリーム $stream が $target に接続しました';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target への接続がサーバに拒否されました：$reason';
  }

  @override
  String get notifRefused => '接続が拒否されました';

  @override
  String logServiceStopped(String error) {
    return 'サービスが停止しました：$error';
  }

  @override
  String keyExists(String path) {
    return '$path は既に存在します：保持しました（上書きしません）';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen が失敗しました：$error';
  }

  @override
  String keyCreated(String path) {
    return '鍵を作成しました：$path';
  }

  @override
  String logTray(String error) {
    return 'メニューバーのアイコンを利用できません：$error';
  }

  @override
  String get trayConnectedAnon => '● 接続済み · 匿名';

  @override
  String trayConnectedSession(String id) {
    return '● 接続済み · セッション $id';
  }

  @override
  String get trayConnecting => '◌ 接続中…';

  @override
  String get trayIdle => '○ 待機中';

  @override
  String trayQuota(String used, String limit) {
    return '今月のトラフィック：$used / $limit';
  }

  @override
  String get trayNoTunnel => 'トンネルなし';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name（:$port）— $state';
  }

  @override
  String get trayOpenWindow => 'ウィンドウを開く';

  @override
  String get trayQuit => 'VPN-over-DNSを終了';

  @override
  String get storeWindows => '資格情報マネージャー';

  @override
  String get storeMac => 'キーチェーン';

  @override
  String get storeOther => 'システムのキーリング';

  @override
  String get persistToolsAuto => 'tmux、screen または zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
