// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get tabTerminal => 'ଟର୍ମିନାଲ୍';

  @override
  String get tabHosts => 'SSH ହୋଷ୍ଟ';

  @override
  String get tabTunnels => 'ଟନେଲ୍';

  @override
  String get tabSettings => 'ସେଟିଂସ୍';

  @override
  String get tabLog => 'ଲଗ୍';

  @override
  String get quotaReached => 'ମାସିକ କୋଟା ଶେଷ ହୋଇଛି';

  @override
  String get cancel => 'ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get save => 'ସଞ୍ଚୟ କରନ୍ତୁ';

  @override
  String get delete => 'ଲିଭାନ୍ତୁ';

  @override
  String get edit => 'ସମ୍ପାଦନ କରନ୍ତୁ';

  @override
  String get paste => 'ପେଷ୍ଟ କରନ୍ତୁ';

  @override
  String get copy => 'କପି କରନ୍ତୁ';

  @override
  String get close => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get ok => 'ଠିକ୍ ଅଛି';

  @override
  String get accept => 'ଗ୍ରହଣ କରନ୍ତୁ';

  @override
  String get refuse => 'ପ୍ରତ୍ୟାଖ୍ୟାନ କରନ୍ତୁ';

  @override
  String get replaceKey => 'କୀ ବଦଳାନ୍ତୁ';

  @override
  String get none => 'କିଛି ନାହିଁ';

  @override
  String get requiredField => 'ଆବଶ୍ୟକ';

  @override
  String get portRange => '1 ରୁ 65535 ପର୍ଯ୍ୟନ୍ତ ପୋର୍ଟ';

  @override
  String get add => '+ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get forget => 'ଭୁଲିଯାଆନ୍ତୁ';

  @override
  String get port => 'ପୋର୍ଟ';

  @override
  String get legendDown => 'ଗ୍ରହଣ';

  @override
  String get legendUp => 'ପ୍ରେରଣ';

  @override
  String get stateConnected => 'ସଂଯୁକ୍ତ';

  @override
  String stateAnonPerConn(int seconds) {
    return 'ଅଜ୍ଞାତ · ପ୍ରତି ସଂଯୋଗ ପାଇଁ $seconds ସେ';
  }

  @override
  String stateAnonCut(String time) {
    return 'ଅଜ୍ଞାତ · $time ପରେ କଟିଯିବ';
  }

  @override
  String stateSession(String id, String duration) {
    return 'ସେସନ୍ $id · $duration';
  }

  @override
  String get stateConnecting => 'ସଂଯୋଗ ହେଉଛି…';

  @override
  String get stateProbing => 'ରିଜଲଭର୍ ପରୀକ୍ଷା ହେଉଛି';

  @override
  String get stateDirect => 'ସିଧା SSH';

  @override
  String get stateDirectSub => 'DNS ଟନେଲ୍ ବିନା · ରୁଟ୍ ହୋଇଥିବା ନେଟୱର୍କ';

  @override
  String get stateIdle => 'ଷ୍ଟାଣ୍ଡବାଏ';

  @override
  String get stateIdleSub => 'ପ୍ରଥମ ସଂଯୋଗରେ ସେସନ୍ ଖୋଲିବ';

  @override
  String get connect => 'ସଂଯୋଗ କରନ୍ତୁ';

  @override
  String get disconnect => 'ସଂଯୋଗ ବିଚ୍ଛିନ୍ନ କରନ୍ତୁ';

  @override
  String get directTipIdle =>
      'ନେଟୱର୍କ ଇଣ୍ଟରନେଟକୁ ସିଧା ରୁଟ୍ ହେଉଥିଲେ: ନୂଆ SSH ଟର୍ମିନାଲ୍ DNS ବିନା ସିଧାସଳଖ ହୋଷ୍ଟ ସହ ସଂଯୁକ୍ତ ହୁଏ (ବହୁତ ଦ୍ରୁତ)। ଟନେଲ୍ ଟ୍ୟାବ୍‌ର ଟନେଲ୍ ସବୁବେଳେ DNS ଦେଇ ଯାଏ।';

  @override
  String get directTipBusy =>
      'ସିଧା SSHକୁ ଯିବା ପାଇଁ ପ୍ରଥମେ DNS ସେସନ୍ ବିଚ୍ଛିନ୍ନ କରନ୍ତୁ';

  @override
  String get directLabel => 'ସିଧା SSH, DNS ବିନା (ରୁଟ୍ ହୋଇଥିବା ନେଟୱର୍କ)';

  @override
  String get windowMinute => 'ଗତ ମିନିଟ୍';

  @override
  String get windowHour => 'ଗତ ଘଣ୍ଟା';

  @override
  String get windowDay => 'ଗତ ଦିନ';

  @override
  String get windowAll => 'ଆରମ୍ଭ ଠାରୁ';

  @override
  String get metricRtt => 'ଆସା-ଯିବା';

  @override
  String get metricLoss => 'କ୍ଷତି';

  @override
  String get metricQps => 'ଅନୁରୋଧ/ସେ';

  @override
  String get metricInFlight => 'ରାସ୍ତାରେ';

  @override
  String get metricEncoding => 'ଏନ୍‌କୋଡିଂ';

  @override
  String get metricResolver => 'ରିଜଲଭର୍';

  @override
  String get systemLower => 'ସିଷ୍ଟମ୍';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening ଶୁଣୁଛି · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ସଂଯୋଗ',
      one: '$n ସଂଯୋଗ',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'କୌଣସି ଟନେଲ୍ ଶୁଣୁନାହିଁ';

  @override
  String get listeningLower => 'ଶୁଣୁଛି';

  @override
  String get quotaMonth => 'ମାସର ଟ୍ରାଫିକ୍';

  @override
  String get quotaNote =>
      'ଟନେଲ୍‌ରେ ଗ୍ରହଣ + ପ୍ରେରଣ · ପ୍ରତି ମାସ 1 ତାରିଖରେ ଶୂନ୍ୟକୁ ରିସେଟ୍ ହୁଏ';

  @override
  String get gaugeUnit => 'KBIT/S · ଗ୍ରହଣ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'ଗତି: ଗ୍ରହଣ $down kbit/s, ପ୍ରେରଣ $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'ସର୍ବାଧିକ $rate kbit/s';
  }

  @override
  String get appStopped => 'ଆପ୍ଲିକେସନ୍ ବନ୍ଦ ଅଛି';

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
    return '$h ଘ $m ମି';
  }

  @override
  String durM(int m) {
    return '$m ମି';
  }

  @override
  String durS(int s) {
    return '$s ସେ';
  }

  @override
  String get encTitle => 'DNS ଉତ୍ତରର ଏନ୍‌କୋଡିଂ';

  @override
  String get encIntro =>
      'ସର୍ଭରରୁ ଆସୁଥିବା ଡାଟା DNS ଉତ୍ତରରେ ଯାତ୍ରା କରେ। ଏନ୍‌କୋଡିଂ ତାହା କେଉଁ ରୂପରେ ହେବ ତାହା ଠିକ୍ କରେ। ପ୍ରତ୍ୟେକ ସଂଯୋଗରେ ଆପ୍ଲିକେସନ୍ ସବୁଠାରୁ କାର୍ଯ୍ୟକ୍ଷମ ଠାରୁ ସବୁଠାରୁ ସହନଶୀଳ ପର୍ଯ୍ୟନ୍ତ ଚେଷ୍ଟା କରେ ଏବଂ ଆପଣଙ୍କ ରିଜଲଭର୍ ଅକ୍ଷତ ଭାବେ ଛାଡ଼ୁଥିବା ପ୍ରଥମଟିକୁ ରଖେ।';

  @override
  String get encRowRaw => 'କଞ୍ଚା ବାଇଟ୍: ସବୁଠାରୁ ଦ୍ରୁତ';

  @override
  String get encRowB64 =>
      'base64, ଯଦି ରିଜଲଭର୍ ଛାପାଯାଇ ନପାରୁଥିବା ବାଇଟ୍ ନଷ୍ଟ କରେ';

  @override
  String get encRowAaaa => 'IPv6 ଠିକଣା, ଯଦି TXT ଉତ୍ତର ଫିଲ୍ଟର୍ ହୁଏ';

  @override
  String get encRowA => 'IPv4 ଠିକଣା: ସବୁଠାରେ ଚାଲେ, ସବୁଠାରୁ ମନ୍ଥର';

  @override
  String get encType => 'ପ୍ରକାର';

  @override
  String get encThroughputHead => 'ଗତି। ';

  @override
  String get encThroughputBody =>
      'ସ୍ତମ୍ଭଗୁଡ଼ିକ ପ୍ରତି ଉତ୍ତରରେ ଉପଯୋଗୀ ଡାଟା ଦେଖାଏ। ଡାଉନଲୋଡ୍ ଗତି ସେଗୁଡ଼ିକର ପ୍ରାୟ ଆନୁପାତିକ: ସମାନ ଅନୁରୋଧ ସଂଖ୍ୟାରେ, txt-raw ହେଉଛି a ଠାରୁ ପ୍ରାୟ 4,5 ଗୁଣ ଦ୍ରୁତ। ଅପଲୋଡ୍ ଦିଗ (ପ୍ରତି ଅନୁରୋଧ 128 ବାଇଟ୍) ଏନ୍‌କୋଡିଂ ଉପରେ ନିର୍ଭର କରେ ନାହିଁ।';

  @override
  String get enc1232Head => '1232 କିମ୍ବା 512। ';

  @override
  String get enc1232Body =>
      'ଆପଣଙ୍କ ପର୍ଯ୍ୟନ୍ତ ବାଟ ଯେତିକି ଉତ୍ତର ଆକାର ଛାଡ଼େ: EDNS ସହ 1232 ବାଇଟ୍, ନଚେତ୍ 512 (ପ୍ରାୟ ତିନି ଗୁଣ କମ୍ ଗତି)।';

  @override
  String get encForceHead => 'ଏନ୍‌କୋଡିଂ ବାଧ୍ୟ କରିବା ';

  @override
  String get encForceBody =>
      '(ସେଟିଂସ୍ › ଉନ୍ନତ) କେବଳ “auto” ଭୁଲ ବାଛିଲେ ଉପଯୋଗୀ। ରିଜଲଭର୍ ପାଇଁ ଅତ୍ୟଧିକ ଆଶାପୂର୍ଣ୍ଣ ଏନ୍‌କୋଡିଂ କ୍ଷତି ଘଟାଏ, କିମ୍ବା ଆଦୌ ସଂଯୋଗ ହୁଏ ନାହିଁ।';

  @override
  String get encNoSession =>
      'କୌଣସି ସେସନ୍ ଖୋଲା ନାହିଁ: ଏନ୍‌କୋଡିଂ ପରବର୍ତ୍ତୀ ସଂଯୋଗରେ ବଛାଯିବ।';

  @override
  String get welcome => 'VPN-over-DNS କୁ ସ୍ୱାଗତ';

  @override
  String get welcomeSub =>
      'ଅନ୍ୟ ସବୁ ଅବରୋଧିତ ଥିବା ସ୍ଥାନରେ ଆପଣଙ୍କ TCP ସଂଯୋଗ DNS ଦେଇ ଯାଏ।';

  @override
  String get cardAccount => 'ମୋ ଆକାଉଣ୍ଟ ସହ';

  @override
  String get cardAccountText =>
      'ଆପଣଙ୍କର ସମସ୍ତ ଅନୁମତିପ୍ରାପ୍ତ ପୋର୍ଟ, ସମୟ ସୀମା ବିନା। ପୋର୍ଟାଲରେ ଏକ ଟୋକେନ୍ ତିଆରି କରନ୍ତୁ, ତା’ପରେ ଏଠାରେ ପେଷ୍ଟ କରନ୍ତୁ।';

  @override
  String get cardAnon => 'ଅଜ୍ଞାତ ଟ୍ରାଏଲ୍';

  @override
  String get cardAnonText =>
      'ଆକାଉଣ୍ଟ ବିନା: କେବଳ ssh (ପୋର୍ଟ 22), 2 ମିନିଟ୍ ପରେ ସେସନ୍ କଟିଯାଏ।';

  @override
  String get apiToken => 'API ଟୋକେନ୍';

  @override
  String get noTokenYet =>
      'ଏପର୍ଯ୍ୟନ୍ତ ଟୋକେନ୍ ନାହିଁ? Google ସହ https://www.vpnoverdns.com ପୋର୍ଟାଲରେ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ।';

  @override
  String get openPortal => 'ସାଇନ୍ ଇନ୍ କରନ୍ତୁ କିମ୍ବା ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get tokenRefusedTitle => 'ଟୋକେନ୍ ପ୍ରତ୍ୟାଖ୍ୟାତ';

  @override
  String get tokenRefused =>
      'ଏହି ଟୋକେନ୍ ଆଉ ବୈଧ ନୁହେଁ: ଏହାକୁ ବିଲୋପ କରାଯାଇଛି, କିମ୍ବା ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ବିଲୋପ କରାଯାଇଛି। ପୋର୍ଟାଲରେ ଏକ ନୂଆ ଟୋକେନ୍ ତିଆରି କରି ସେଟିଂସ୍ › VPN-over-DNS ଆକାଉଣ୍ଟ ରେ ସେଭ୍ କରନ୍ତୁ, କିମ୍ବା ଅଜ୍ଞାତ ମୋଡ୍‌କୁ ଯାଆନ୍ତୁ।';

  @override
  String get anonInfo =>
      'ଅଜ୍ଞାତ ଟ୍ରାଏଲ୍ ଆପଣ ବାଛିଥିବା ମେସିନ୍‌ର ପୋର୍ଟ 22କୁ 2 ମିନିଟ୍‌ର ଏକ ସେସନ୍ ଖୋଲେ। ଏକ ମାଗଣା ଆକାଉଣ୍ଟ ଏହି ସୀମା ହଟାଇଦିଏ।';

  @override
  String get pathTest => 'DNS ପଥ ପରୀକ୍ଷା';

  @override
  String get inProgress => 'ଚାଲିଛି…';

  @override
  String testResult(String resolver, int ms) {
    return 'ରିଜଲଭର୍ $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ଉତ୍ତର ନାହିଁ';

  @override
  String get testingText =>
      'ଆପଣଙ୍କ ରିଜଲଭର୍ ଦେଇ VPN-over-DNS ସର୍ଭରକୁ କିଛି ଅନୁରୋଧ…';

  @override
  String get testOkText => 'ସର୍ଭର ଆପଣଙ୍କ ରିଜଲଭର୍ ଦେଇ ଉତ୍ତର ଦେଉଛି।';

  @override
  String get testFailText =>
      'ଆପଣଙ୍କ ରିଜଲଭର୍ ଟନେଲ୍ ଅନୁରୋଧ ଫରୱାର୍ଡ କରୁନାହିଁ: ସେଟିଂସ୍‌ରେ ଅନ୍ୟଟିଏ ବାଛନ୍ତୁ।';

  @override
  String get continueButton => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get tokenInvalid =>
      'ଟୋକେନ୍ ଅବୈଧ: ଏହା vod3_ ରୁ ଆରମ୍ଭ ହୁଏ ଏବଂ ପୋର୍ଟାଲରୁ ଆସେ';

  @override
  String get permanentTunnels => 'ସ୍ଥାୟୀ ଟନେଲ୍';

  @override
  String get tunnelsIntro =>
      '“ଆରମ୍ଭରେ” ଟନେଲ୍ ଆପ୍ଲିକେସନ୍ ଆରମ୍ଭ ହେବା କ୍ଷଣି ଶୁଣିବା ଆରମ୍ଭ କରେ। DNS ସେସନ୍ କେବଳ ପ୍ରଥମ ସ୍ଥାନୀୟ ସଂଯୋଗରେ ଖୋଲେ, ଏବଂ କିଛି ମିନିଟ୍ ସଂଯୋଗ ବିନା ରହିଲେ ବନ୍ଦ ହୁଏ।';

  @override
  String get newTunnelButton => '+ ନୂଆ ଟନେଲ୍';

  @override
  String get noTunnelExample =>
      'କୌଣସି ଟନେଲ୍ ନାହିଁ। ଉଦାହରଣ: ସ୍ଥାନୀୟ ପୋର୍ଟ 2222 ରୁ mon-serveur.example.com:22।';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: ଆପଣଙ୍କ ଆକାଉଣ୍ଟ କେବଳ $ports ପୋର୍ଟକୁ ଅନୁମତି ଦିଏ (ପୋର୍ଟ $port ପ୍ରତ୍ୟାଖ୍ୟାନ ହେବ)। ପୋର୍ଟ ପୋର୍ଟାଲରେ ସେଟ୍ ହୁଏ।';
  }

  @override
  String get colName => 'ନାମ';

  @override
  String get colLocal => 'ସ୍ଥାନୀୟ ଶ୍ରବଣ';

  @override
  String get colDest => 'ଗନ୍ତବ୍ୟ';

  @override
  String get colAuto => 'ଆରମ୍ଭରେ';

  @override
  String get colState => 'ଅବସ୍ଥା';

  @override
  String get colTraffic => 'ଟ୍ରାଫିକ୍';

  @override
  String get stoppedLower => 'ବନ୍ଦ';

  @override
  String get portBusy => 'ସ୍ଥାନୀୟ ପୋର୍ଟ ବ୍ୟସ୍ତ';

  @override
  String get errorLower => 'ତ୍ରୁଟି';

  @override
  String cutSuffix(String time) {
    return ' · $time ପରେ କଟିଯିବ';
  }

  @override
  String get deleteTunnelTitle => 'ଟନେଲ୍ ଲିଭାଇବେ?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” ଆଉ ଶୁଣିବ ନାହିଁ।';
  }

  @override
  String get newTunnelTitle => 'ନୂଆ ଟନେଲ୍';

  @override
  String get editTunnelTitle => 'ଟନେଲ୍ ସମ୍ପାଦନ କରନ୍ତୁ';

  @override
  String get tunnelNameHint => 'ଘର SSH';

  @override
  String get bindAddress => 'ଶ୍ରବଣ ଠିକଣା';

  @override
  String get localPort => 'ସ୍ଥାନୀୟ ପୋର୍ଟ';

  @override
  String get bindHelp =>
      '127.0.0.1: କେବଳ ଏହି ମେସିନ୍; 0.0.0.0: ସମଗ୍ର ସ୍ଥାନୀୟ ନେଟୱର୍କ।';

  @override
  String get destination => 'ଗନ୍ତବ୍ୟ (ନାମ କିମ୍ବା ଠିକଣା)';

  @override
  String get listenAtStart => 'ଆପ୍ଲିକେସନ୍ ଆରମ୍ଭରେ ଶୁଣନ୍ତୁ';

  @override
  String get nameDestRequired => 'ନାମ ଏବଂ ଗନ୍ତବ୍ୟ ଆବଶ୍ୟକ';

  @override
  String get portsBetween => '1 ଏବଂ 65535 ମଧ୍ୟରେ ପୋର୍ଟ';

  @override
  String get copyForSupport => 'ସହାୟତା ପାଇଁ କପି କରନ୍ତୁ';

  @override
  String get logCopied => 'ଲଗ୍ କପି ହେଲା';

  @override
  String get searchLabel => 'ଖୋଜନ୍ତୁ';

  @override
  String get searchHint => 'ନାମ, ଠିକଣା…';

  @override
  String get unnamed => '(ନାମହୀନ)';

  @override
  String get unsavedChanges => 'ସଞ୍ଚୟ ହୋଇନଥିବା ପରିବର୍ତ୍ତନ';

  @override
  String get duplicateTip => 'ହୋଷ୍ଟର ନକଲ କରନ୍ତୁ (ନାମ ପରେ #1, #2…)';

  @override
  String get deleteHostTip => 'ହୋଷ୍ଟ ଲିଭାନ୍ତୁ';

  @override
  String get newHostButton => '+ ନୂଆ ହୋଷ୍ଟ';

  @override
  String importTip(String path) {
    return '$path ରୁ ହୋଷ୍ଟ ଆମଦାନି କରେ';
  }

  @override
  String importButton(String path) {
    return '$path ଆମଦାନି କରନ୍ତୁ';
  }

  @override
  String emptyHosts(String path) {
    return 'ଏକ ହୋଷ୍ଟ ଯୋଡ଼ନ୍ତୁ, କିମ୍ବା ଆପଣଙ୍କ $path ଆମଦାନି କରନ୍ତୁ।';
  }

  @override
  String get hostBase => 'ହୋଷ୍ଟ';

  @override
  String get deleteHostTitle => 'ହୋଷ୍ଟ ଲିଭାଇବେ?';

  @override
  String deleteHostBody(String name) {
    return '“$name” ଏବଂ ଏହାର ସଞ୍ଚିତ ଗୋପନୀୟ ତଥ୍ୟ ଲିଭାଯିବ।';
  }

  @override
  String importNotFound(String path) {
    return '$path ମିଳିଲା ନାହିଁ';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path ରୁ $n ହୋଷ୍ଟ ଆମଦାନି ହେଲା',
      one: '$path ରୁ $n ହୋଷ୍ଟ ଆମଦାନି ହେଲା',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'ନା';

  @override
  String get persistAuto => 'ସ୍ୱୟଂଚାଳିତ (tmux, ନଚେତ୍ screen, ନଚେତ୍ zellij)';

  @override
  String get persistTitle => 'ସର୍ଭରରେ ସ୍ଥାୟୀ ସେସନ୍';

  @override
  String get sessionName => 'ସେସନ୍‌ର ନାମ';

  @override
  String get persistHelpOff =>
      'ସ୍ଥାୟୀ ସେସନ୍ ସହ, ସଂଯୋଗ ହଜିଗଲେ ମଧ୍ୟ ଆପଣଙ୍କ ପ୍ରୋଗ୍ରାମ୍ ସର୍ଭରରେ ଚାଲୁରହେ, ଏବଂ ସେସନ୍ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରେ: ଆପ୍ଲିକେସନ୍ ନିଜେ ପୁନଃସଂଯୋଗ ହୁଏ ଏବଂ ଆପଣ ନିଜ ସ୍କ୍ରିନ୍ ଫେରି ପାଆନ୍ତି।';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'ଏହି ହୋଷ୍ଟକୁ ଥିବା ପ୍ରତ୍ୟେକ ଟର୍ମିନାଲ୍‌ର ସର୍ଭରରେ ନିଜର ସେସନ୍ ଥାଏ: “$name-1”, “$name-2”… (ପ୍ରଥମ ଖାଲି ସଂଖ୍ୟା), ନଥିଲେ ତିଆରି ହୁଏ (ଆରମ୍ଭ କମାଣ୍ଡ କେବଳ ତିଆରି ସମୟରେ ଚାଲେ)। ସଂଯୋଗ ହଜିଲେ: ସ୍ୱୟଂଚାଳିତ ପୁନଃସଂଯୋଗ, 4 ମିନିଟ୍‌ରେ ସର୍ବାଧିକ 8 ଥର ଚେଷ୍ଟା। ବନ୍ଦ ହୋଇଥିବା ଟର୍ମିନାଲ୍ ନିଜ ସେସନ୍‌କୁ ସର୍ଭରରେ ଛାଡ଼ିଯାଏ: ପରବର୍ତ୍ତୀ ଟର୍ମିନାଲ୍ ତାହା ଖୋଜି ପାଏ। $autoNoteସେସନ୍ ବନ୍ଦ ନକରି ବାହାରିବା ପାଇଁ: ଡିଟାଚ୍ କରନ୍ତୁ (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d)।';
  }

  @override
  String get persistAutoNote =>
      'ସ୍ୱୟଂଚାଳିତ ସର୍ଭରରେ ସ୍ଥାପିତ ପ୍ରଥମ ଉପକରଣ ନିଏ; କିଛି ନଥିଲେ, ସାଧାରଣ ଶେଲ୍।';

  @override
  String fillIn(String fields) {
    return 'ପୂରଣ କରିବାକୁ: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'ପୂରଣ କରିବାକୁ (ସଞ୍ଚିତ ସେଟିଂସ୍): $fields';
  }

  @override
  String get openSavedTip =>
      'ସଞ୍ଚିତ ସେଟିଂସ୍ ସହ ଟର୍ମିନାଲ୍ ଖୋଲେ; ଆପଣଙ୍କ ପରିବର୍ତ୍ତନ ଫର୍ମରେ ରହେ';

  @override
  String get openWithoutSave => 'ସଞ୍ଚୟ ନକରି ଟର୍ମିନାଲ୍ ଖୋଲନ୍ତୁ';

  @override
  String get openTerminal => 'ଟର୍ମିନାଲ୍ ଖୋଲନ୍ତୁ';

  @override
  String get newHostTitle => 'ନୂଆ ହୋଷ୍ଟ';

  @override
  String get unsavedBanner => '● ସଞ୍ଚୟ ହୋଇନଥିବା ପରିବର୍ତ୍ତନ';

  @override
  String get cancelChangesTip =>
      'ପରିବର୍ତ୍ତନ ବାତିଲ୍ କରନ୍ତୁ: ଫର୍ମ ସଞ୍ଚିତ ସେଟିଂସ୍‌କୁ ଫେରେ';

  @override
  String fillBeforeSave(String fields) {
    return 'ସଞ୍ଚୟ ପୂର୍ବରୁ ପୂରଣ କରିବାକୁ: $fields';
  }

  @override
  String get displayName => 'ପ୍ରଦର୍ଶିତ ନାମ';

  @override
  String get hostField => 'ହୋଷ୍ଟ (ନାମ କିମ୍ବା IPv4 / IPv6 ଠିକଣା)';

  @override
  String get userField => 'ବ୍ୟବହାରକାରୀ';

  @override
  String get authTitle => 'ପ୍ରମାଣୀକରଣ';

  @override
  String get authInherit => 'ଡିଫଲ୍ଟ';

  @override
  String get authKey => 'SSH କୀ';

  @override
  String get authPassword => 'ପାସୱାର୍ଡ';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir ର କୀ';
  }

  @override
  String get privateKey => 'ବ୍ୟକ୍ତିଗତ କୀ';

  @override
  String passphraseLabel(String store) {
    return 'ପାସଫ୍ରେଜ୍ ($storeରେ ରଖାଯାଏ; ଖାଲି: କୀରେ ଥିଲେ ପଚରାଯିବ)';
  }

  @override
  String passwordLabel(String store) {
    return 'ପାସୱାର୍ଡ ($storeରେ ରଖାଯାଏ; ଖାଲି: ପ୍ରତ୍ୟେକ ସଂଯୋଗରେ ପଚରାଯିବ)';
  }

  @override
  String get noPublicKey => 'ପାଖରେ ସାର୍ବଜନୀନ କୀ (.pub) ନାହିଁ';

  @override
  String get copyPublicKey => 'ସାର୍ବଜନୀନ କୀ କପି କରନ୍ତୁ';

  @override
  String get publicKeyCopied => 'ସାର୍ବଜନୀନ କୀ କପି ହେଲା';

  @override
  String get generateKey => 'ନୂଆ କୀ ତିଆରି କରନ୍ତୁ';

  @override
  String inheritText(String value) {
    return 'ସେଟିଂସ୍‌ରେ ଠିକ୍ ହୋଇଥିବା ଡିଫଲ୍ଟ ପ୍ରମାଣୀକରଣ: $value।';
  }

  @override
  String defaultAuthKey(String path) {
    return 'କୀ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir ର ମାନକ କୀ (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, ତା’ପରେ id_ecdsa, ତା’ପରେ id_rsa ଚେଷ୍ଟା କରେ।';
  }

  @override
  String get fingerprintLabel => 'ସର୍ଭର ଫିଙ୍ଗରପ୍ରିଣ୍ଟ:';

  @override
  String get fingerprintNone => 'ପ୍ରଥମ ସଂଯୋଗରେ ରେକର୍ଡ ହୁଏ';

  @override
  String fingerprintSeen(String date) {
    return '· $date ରେ ଦେଖାଗଲା';
  }

  @override
  String get forwardsTitle => 'ଏହି ହୋଷ୍ଟର ଫରୱାର୍ଡିଂ (SSH ସେସନ୍‌ରେ)';

  @override
  String get forwardsNone =>
      'କିଛି ନାହିଁ। ସ୍ଥାନୀୟ (-L): ଏହି ମେସିନ୍‌ର ଏକ ପୋର୍ଟ ଠାରୁ ସର୍ଭରକୁ ଦେଖାଯାଉଥିବା ଏକ ଠିକଣା ପର୍ଯ୍ୟନ୍ତ; ଦୂରବର୍ତ୍ତୀ (-R): ସର୍ଭରର ଏକ ପୋର୍ଟ ଠାରୁ ଏହି ମେସିନ୍ ପର୍ଯ୍ୟନ୍ତ।';

  @override
  String get startupCommand => 'ଆରମ୍ଭ କମାଣ୍ଡ';

  @override
  String get jumpHost => 'ଜମ୍ପ୍ ହୋଷ୍ଟ (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (ସେକେଣ୍ଡ, 0: ନାହିଁ)';

  @override
  String get themeAndFont => 'ଟର୍ମିନାଲ୍ ଥିମ୍ ଓ ଫଣ୍ଟ';

  @override
  String get themeNight => 'ରାତି';

  @override
  String get themeLight => 'ହାଲୁକା';

  @override
  String themeOption(String theme, int size) {
    return '$theme · ଆକାର $size pt';
  }

  @override
  String get fwdLocal => 'ସ୍ଥାନୀୟ -L';

  @override
  String get fwdRemote => 'ଦୂରବର୍ତ୍ତୀ -R';

  @override
  String get portHint => 'ପୋର୍ଟ';

  @override
  String get destHostHint => 'ଗନ୍ତବ୍ୟ ହୋଷ୍ଟ';

  @override
  String get hostOnlyProblem => 'କେବଳ ହୋଷ୍ଟ: ପୋର୍ଟ ଡାହାଣ ଘରେ ଲେଖନ୍ତୁ';

  @override
  String get removeForward => 'ଫରୱାର୍ଡିଂ ହଟାନ୍ତୁ';

  @override
  String get missName => 'ପ୍ରଦର୍ଶିତ ନାମ';

  @override
  String get missHost => 'ହୋଷ୍ଟ';

  @override
  String get missPort => 'ଏକ ବୈଧ ପୋର୍ଟ';

  @override
  String get missUser => 'ବ୍ୟବହାରକାରୀ';

  @override
  String get missKey => 'ବ୍ୟକ୍ତିଗତ କୀ';

  @override
  String get missForwards => 'ଫରୱାର୍ଡିଂ (1 ରୁ 65535 ପୋର୍ଟ, ଗନ୍ତବ୍ୟ ହୋଷ୍ଟ)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS ଆକାଉଣ୍ଟ';

  @override
  String get apiTokenCreated => 'API ଟୋକେନ୍ (ପୋର୍ଟାଲରେ ତିଆରି)';

  @override
  String get saveToken => 'ଟୋକେନ୍ ସଞ୍ଚୟ କରନ୍ତୁ';

  @override
  String allowedPorts(String ports) {
    return 'ଅନୁମତିପ୍ରାପ୍ତ ପୋର୍ଟ: $ports';
  }

  @override
  String get anonymousMode => 'ଅଜ୍ଞାତ ମୋଡ୍ (କେବଳ ssh, 2 ମିନିଟ୍‌ର ସେସନ୍)';

  @override
  String get tokenRemoved => 'ଟୋକେନ୍ ହଟାଗଲା';

  @override
  String tokenSaved(String store) {
    return 'ଟୋକେନ୍ $storeରେ ସଞ୍ଚୟ ହେଲା';
  }

  @override
  String get cardResolver => 'DNS ରିଜଲଭର୍';

  @override
  String get resolverNote => 'ଗତି ଉପରେ ରିଜଲଭର୍‌ର ପ୍ରଭାବ ସର୍ବାଧିକ।';

  @override
  String get measuring => 'ମାପ ହେଉଛି…';

  @override
  String get measureAll => 'ସବୁ ମାପନ୍ତୁ';

  @override
  String get enterResolverIp =>
      'ରିଜଲଭର୍‌ର IP ଠିକଣା ଲେଖନ୍ତୁ, ତା’ପରେ Enter ଦବାନ୍ତୁ';

  @override
  String get invalidIp => 'IP ଠିକଣା ଅବୈଧ';

  @override
  String resolverUsed(String ip) {
    return 'ରିଜଲଭର୍ $ip ବ୍ୟବହାର ହେଉଛି';
  }

  @override
  String resolverSystem(String addr) {
    return 'ସିଷ୍ଟମ୍ ($addr)';
  }

  @override
  String get notFoundLower => 'ମିଳିଲା ନାହିଁ';

  @override
  String get resolverCustom => 'କଷ୍ଟମ୍';

  @override
  String get customHint => 'ରିଜଲଭର୍‌ର IP ଠିକଣା, ତା’ପରେ Enter';

  @override
  String get fasterResolver => 'ଏକ ଅଧିକ ଦ୍ରୁତ ରିଜଲଭର୍';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best ହାରାହାରି $ms ms ରେ ଉତ୍ତର ଦିଏ।\nଆପଣ ବ୍ୟବହାର କରୁଥିବା, $current, $status।\n\nବଦଳାଇଲେ ଚାଲିଥିବା ସେସନ୍ ପୁନଃଖୋଲିବ।';
  }

  @override
  String get notMeasured => 'ମାପାଯାଇ ନାହିଁ';

  @override
  String answersIn(int ms) {
    return '$ms ms ରେ ଉତ୍ତର ଦିଏ';
  }

  @override
  String get answersBadly => 'ଠିକ୍ ଭାବେ ଉତ୍ତର ଦିଏ ନାହିଁ';

  @override
  String staySame(String name) {
    return '$name ରେ ରୁହନ୍ତୁ';
  }

  @override
  String switchTo(String name) {
    return '$name କୁ ବଦଳାନ୍ତୁ';
  }

  @override
  String systemNamed(String addr) {
    return 'ସିଷ୍ଟମ୍ ($addr)';
  }

  @override
  String get noReplyFilter => 'ଉତ୍ତର ନାହିଁ (ଟନେଲ୍ ଫିଲ୍ଟର୍ ହେଉଛି କି?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % କ୍ଷତି';
  }

  @override
  String get cardSshAuth => 'ଡିଫଲ୍ଟ SSH ପ୍ରମାଣୀକରଣ';

  @override
  String get sshAuthNote =>
      '“ଡିଫଲ୍ଟ”ରେ ସେଟ୍ ହୋଇଥିବା ହୋଷ୍ଟ ଦ୍ୱାରା ବ୍ୟବହୃତ (ନୂଆ ହୋଷ୍ଟର ପସନ୍ଦ)।';

  @override
  String get cardApplication => 'ଆପ୍ଲିକେସନ୍';

  @override
  String get launchAtLogin =>
      'ଲଗଇନ୍ ସମୟରେ ଆରମ୍ଭ କରନ୍ତୁ (ୱିଣ୍ଡୋ ଲୁକ୍କାୟିତ, ଟନେଲ୍ ଶୁଣୁଛି)';

  @override
  String get stayMenuBar => 'ୱିଣ୍ଡୋ ବନ୍ଦ ହେଲେ ମେନୁ ବାରରେ ରୁହନ୍ତୁ';

  @override
  String get stayTray => 'ୱିଣ୍ଡୋ ବନ୍ଦ ହେଲେ ବିଜ୍ଞପ୍ତି କ୍ଷେତ୍ରରେ ରୁହନ୍ତୁ';

  @override
  String get autoReconnect =>
      'ସଂଯୋଗ ସମୟରେ ସେସନ୍ ଛିଣ୍ଡିଗଲେ ସ୍ୱୟଂଚାଳିତ ପୁନଃସଂଯୋଗ';

  @override
  String get notifyOnDrop => 'ଟନେଲ୍ କିମ୍ବା ସେସନ୍ ଛିଣ୍ଡିଲେ ବିଜ୍ଞପ୍ତି';

  @override
  String get cardAdvanced => 'ଉନ୍ନତ';

  @override
  String get parallel => 'ସମାନ୍ତରାଳ';

  @override
  String get maxRate => 'ସର୍ବାଧିକ ଅନୁରୋଧ/ସେ';

  @override
  String get closeAfter => 'ସେସନ୍ ବନ୍ଦ କରନ୍ତୁ (ସଂଯୋଗ ବିନା ମିନିଟ୍ ପରେ)';

  @override
  String get verboseLog => 'ବିସ୍ତୃତ ଲଗ୍';

  @override
  String get advancedNote =>
      'ପ୍ରତି ସେକେଣ୍ଡରେ 400 ଅନୁରୋଧ ଉପରେ, ସାର୍ବଜନୀନ ରିଜଲଭର୍ ସର୍ଭରର ଠିକଣାକୁ ସୀମିତ କରନ୍ତି। ଏନ୍‌କୋଡିଂ ତୁରନ୍ତ ଲାଗୁ ହୁଏ (ସେସନ୍ ପୁନଃଖୋଲେ); ଅନ୍ୟ ସେଟିଂସ୍ ପରବର୍ତ୍ତୀ ସେସନ୍‌ରେ ଲାଗୁ ହୁଏ।';

  @override
  String get resolverSystemName => 'ସିଷ୍ଟମ୍';

  @override
  String get copiedClipboard => 'କ୍ଲିପବୋର୍ଡକୁ କପି ହେଲା';

  @override
  String get resume => 'ପୁନଃଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get reconnectPersistTip => 'ପୁନଃସଂଯୋଗ କରି ସେସନ୍ ଫେରି ପାଆନ୍ତୁ';

  @override
  String get reconnectTip => 'ପୁନଃସଂଯୋଗ କରନ୍ତୁ';

  @override
  String detachedTitle(String name) {
    return 'ସେସନ୍ “$name” ଡିଟାଚ୍ ହୋଇଛି';
  }

  @override
  String detachedBody(String host) {
    return 'ଏହା $host ରେ ଚାଲୁଛି ଏବଂ ଆପଣ ଛାଡ଼ିଥିବା ସ୍ଥାନରୁ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ।';
  }

  @override
  String get resumeSession => 'ସେସନ୍ ପୁନଃଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get statusConnectingDirect => 'ସିଧା ସଂଯୋଗ ହେଉଛି…';

  @override
  String get statusConnectingDns => 'DNS ଟନେଲ୍ ଦେଇ ସଂଯୋଗ ହେଉଛି…';

  @override
  String get statusViaDirect => 'ସିଧା SSH, DNS ବିନା';

  @override
  String get statusViaDns => 'DNS ଟନେଲ୍ ଦେଇ';

  @override
  String statusFingerprint(String via) {
    return '$via · ଫିଙ୍ଗରପ୍ରିଣ୍ଟ ଯାଞ୍ଚ ହୋଇଛି';
  }

  @override
  String statusPersistent(String name) {
    return 'ସ୍ଥାୟୀ ସେସନ୍ “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'ଅଜ୍ଞାତ ସଂଯୋଗ $time ପରେ କଟିଯିବ';
  }

  @override
  String get statusEnded => 'ସେସନ୍ ସମାପ୍ତ';

  @override
  String statusDetached(String name) {
    return 'ସେସନ୍ “$name” ଡିଟାଚ୍ ହୋଇଛି';
  }

  @override
  String get statusOnServer => 'ଏହା ସର୍ଭରରେ ଚାଲୁଛି';

  @override
  String get statusFailed => 'ସଂଯୋଗ ବିଫଳ ହେଲା';

  @override
  String get closeSshTip => 'SSH ସେସନ୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String endSessionTitle(String name) {
    return 'ସେସନ୍ “$name” ସମାପ୍ତ କରିବେ?';
  }

  @override
  String endSessionBody(String host) {
    return '$host ରେ ଏହି ସେସନ୍‌ରେ ଚାଲୁଥିବା ପ୍ରୋଗ୍ରାମ୍ ବନ୍ଦ ହେବ।';
  }

  @override
  String get endSessionNotConnected =>
      'ଟ୍ୟାବ୍ ସଂଯୁକ୍ତ ନାହିଁ: ଏଥି ପାଇଁ ଏକ ସଂଯୋଗ ପୁନଃଖୋଲାଯିବ (ସଞ୍ଚୟ ନହୋଇଥିଲେ ପାସୱାର୍ଡ କିମ୍ବା ପାସଫ୍ରେଜ୍ ପଚରାଯିବ)। ବିଫଳ ହେଲେ, ଟ୍ୟାବ୍ ତଥାପି ବନ୍ଦ ହେବ ଏବଂ ସେସନ୍ ସର୍ଭରରେ ରହିଯାଇପାରେ।';

  @override
  String get endButton => 'ସମାପ୍ତ କରନ୍ତୁ';

  @override
  String get detachButton => 'ଡିଟାଚ୍ କରନ୍ତୁ';

  @override
  String get detachTip =>
      'ଟ୍ୟାବ୍ ରହେ; ସେସନ୍ ସର୍ଭରରେ ଚାଲୁରହେ ଏବଂ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ';

  @override
  String endTip(String name) {
    return 'ସର୍ଭରରେ ସେସନ୍ “$name” ବନ୍ଦ କରି ଟ୍ୟାବ୍ ବନ୍ଦ କରେ';
  }

  @override
  String get allTerminals => 'ସମସ୍ତ ଟର୍ମିନାଲ୍';

  @override
  String newTerminalTo(String host) {
    return '$host କୁ ନୂଆ ଟର୍ମିନାଲ୍';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH ହୋଷ୍ଟରେ ପୂରଣ କରିବାକୁ: $fields';
  }

  @override
  String get newTerminal => 'ନୂଆ ଟର୍ମିନାଲ୍';

  @override
  String hostIncomplete(String host) {
    return '$host (ସମ୍ପୂର୍ଣ୍ଣ କରିବାକୁ)';
  }

  @override
  String get noHostMenu => 'କୌଣସି ହୋଷ୍ଟ ନାହିଁ: “SSH ହୋଷ୍ଟ”ରେ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get noSession => 'କୌଣସି SSH ସେସନ୍ ଖୋଲା ନାହିଁ';

  @override
  String get chooseHostDirect =>
      'ଏକ ହୋଷ୍ଟ ବାଛନ୍ତୁ: DNS ଟନେଲ୍ ବିନା ସିଧା SSH ସଂଯୋଗ।';

  @override
  String get chooseHostDns => 'ଏକ ହୋଷ୍ଟ ବାଛନ୍ତୁ: ସଂଯୋଗ DNS ଟନେଲ୍ ଦେଇ ଯାଏ।';

  @override
  String get manageHosts => 'ହୋଷ୍ଟ ପରିଚାଳନା କରନ୍ତୁ';

  @override
  String get prevTerminals => 'ପୂର୍ବ ଟର୍ମିନାଲ୍';

  @override
  String get nextTerminals => 'ପରବର୍ତ୍ତୀ ଟର୍ମିନାଲ୍';

  @override
  String get toAdd => 'ସମ୍ପୂର୍ଣ୍ଣ କରିବାକୁ';

  @override
  String sayDetachedHost(String name, String host) {
    return 'ସେସନ୍ “$name” ଡିଟାଚ୍ ହୋଇଛି: ଏହା $host ରେ ଚାଲୁଛି ଏବଂ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ (ପୁନଃଆରମ୍ଭ କରନ୍ତୁ ବଟନ୍)।';
  }

  @override
  String sayDetached(String name) {
    return 'ସେସନ୍ “$name” ଡିଟାଚ୍ ହୋଇଛି: ଏହା ସର୍ଭରରେ ଚାଲୁଛି ଏବଂ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ (ପୁନଃଆରମ୍ଭ କରନ୍ତୁ ବଟନ୍)।';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS ଟନେଲ୍ ଦେଇ $host:$port ସହ ସଂଯୋଗ ହେଉଛି…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH ସେସନ୍ $seconds ସେ ରେ ସ୍ଥାପିତ ହେଲା';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'ସ୍ଥାୟୀ ସେସନ୍ “$name” ($tool): ସଂଯୋଗ ହଜିଗଲେ, ଏହା ସର୍ଭରରେ ଚାଲୁରହେ ଏବଂ ପୁନଃସଂଯୋଗରେ ପୁନଃଆରମ୍ଭ ହେବ।';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit। ସେସନ୍ “$name” ସର୍ଭରରେ ଚାଲୁଛି: ପୁନଃଆରମ୍ଭ କରନ୍ତୁ ଏହାକୁ ପୁନଃଖୋଲେ ($seconds ସେ ପାଇଁ), ଆପଣଙ୍କ ଟୋକେନ୍ ସୀମା ହଟାଇଦିଏ।';
  }

  @override
  String sayDisconnected(String name) {
    return 'ସଂଯୋଗ ବିଚ୍ଛିନ୍ନ ହେଲା। ସେସନ୍ “$name” ସର୍ଭରରେ ଚାଲୁଛି ଏବଂ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ (ପୁନଃଆରମ୍ଭ କରନ୍ତୁ ବଟନ୍)।';
  }

  @override
  String get sayConnectionLost => 'ସଂଯୋଗ ହଜିଗଲା';

  @override
  String get sayEnded => 'ସେସନ୍ ସମାପ୍ତ।';

  @override
  String sayAnonLimit(String limit) {
    return '$limit। ସୀମାହୀନ ସଂଯୋଗ ପାଇଁ, ସେଟିଂସ୍ › VPN-over-DNS ଆକାଉଣ୍ଟରେ ଆପଣଙ୍କ ଟୋକେନ୍ ଦିଅନ୍ତୁ ଏବଂ “ଅଜ୍ଞାତ ମୋଡ୍” ଅଚୟନ କରନ୍ତୁ।';
  }

  @override
  String sayFailed(String error) {
    return 'ବିଫଳ: $error';
  }

  @override
  String sayJump(String host) {
    return '$host ଦେଇ ଜମ୍ପ୍…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port ସହ ସିଧା ସଂଯୋଗ ହେଉଛି (DNS ଟନେଲ୍ ବିନା)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'କୀ ମିଳିଲା ନାହିଁ: $path';
  }

  @override
  String askPassword(String host) {
    return '$host ର ପାସୱାର୍ଡ';
  }

  @override
  String askPassphrase(String path) {
    return 'କୀ $path ର ପାସଫ୍ରେଜ୍';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'କୀ $path ପଢ଼ି ହେଉନାହିଁ: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host ର କୀ ବଦଳିଯାଇଛି!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host ସହ ପ୍ରଥମ ସଂଯୋଗ';
  }

  @override
  String get hostKeyChangedBody =>
      'ପ୍ରଦାନ କରାଯାଇଥିବା କୀ ସଞ୍ଚିତ କୀ ଠାରୁ ଭିନ୍ନ। ଏହା ଏକ ଆକ୍ରମଣ (ଅନ୍ତରାୟଣ) କିମ୍ବା ସର୍ଭରର ପୁନଃସ୍ଥାପନ ହୋଇପାରେ।';

  @override
  String get hostKeyFirstBody =>
      'ଗ୍ରହଣ କରିବା ପୂର୍ବରୁ ସର୍ଭର କୀର ଫିଙ୍ଗରପ୍ରିଣ୍ଟ ଯାଞ୍ଚ କରନ୍ତୁ:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'ସଞ୍ଚିତ: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'ସ୍ଥାନୀୟ ଫରୱାର୍ଡିଂ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'ପୋର୍ଟ $port ର ଦୂରବର୍ତ୍ତୀ ଫରୱାର୍ଡିଂ ସର୍ଭର ଦ୍ୱାରା ପ୍ରତ୍ୟାଖ୍ୟାତ';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'ସର୍ଭରର ପୋର୍ଟ $listen ର ଦୂରବର୍ତ୍ତୀ ଫରୱାର୍ଡିଂ → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'ଫରୱାର୍ଡିଂ $type $listen ସମ୍ଭବ ନୁହେଁ: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries ଥର ଚେଷ୍ଟା ପରେ ଛାଡ଼ିଦେଲା। ସେସନ୍ “$name” ସର୍ଭରରେ ଚାଲୁଛି ଏବଂ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ (ପୁନଃଆରମ୍ଭ କରନ୍ତୁ ବଟନ୍)।';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay ସେ ପରେ ପୁନଃସଂଯୋଗ (ଚେଷ୍ଟା $n/$total), ସେସନ୍ ସର୍ଭରରେ ଚାଲୁଛି ଏବଂ ପୁନଃଆରମ୍ଭ ହେବ…';
  }

  @override
  String sayEnding(String name) {
    return 'ସର୍ଭରରେ ସେସନ୍ “$name” ସମାପ୍ତ ହେଉଛି…';
  }

  @override
  String sayEndingNew(String name) {
    return 'ସର୍ଭରରେ ସେସନ୍ “$name” ସମାପ୍ତ ହେଉଛି (ନୂଆ ସଂଯୋଗ)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'ସର୍ଭରରେ ସେସନ୍ “$name” ସମାପ୍ତ କରିବା ପାଇଁ, ଏକ ସଂଯୋଗ ପୁନଃଖୋଲାଯାଇଛି।';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host ରେ ସେସନ୍ “$name” ସମାପ୍ତ କରାଯାଇପାରିଲା ନାହିଁ ($error): ଟ୍ୟାବ୍ ବନ୍ଦ ହୋଇଛି, କିନ୍ତୁ ଏହା ସର୍ଭରରେ ଚାଲିପାରେ (ଏହି ହୋଷ୍ଟ ସହ ପରବର୍ତ୍ତୀ ସଂଯୋଗରେ ଏହା ଡିଟାଚ୍ ହୋଇ ପୁଣି ଦେଖାଯିବ)।';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'ପୁନଃସଂଯୋଗ ବାତିଲ୍ ହେଲା। ସେସନ୍ “$name” ସର୍ଭରରେ ଚାଲୁଛି ଏବଂ ପୁନଃଆରମ୍ଭ କରାଯାଇପାରିବ (ପୁନଃଆରମ୍ଭ କରନ୍ତୁ ବଟନ୍)।';
  }

  @override
  String sayResuming(String name) {
    return 'ସେସନ୍ “$name” ପୁନଃଆରମ୍ଭ ହେଉଛି…';
  }

  @override
  String get errTooManyJumps => 'ଅତ୍ୟଧିକ ଜମ୍ପ୍ (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'ଅଜ୍ଞାତ ମୋଡ୍‌ରେ, ସର୍ଭର ପ୍ରତ୍ୟେକ ସଂଯୋଗକୁ ଖୋଲିବାର $seconds ସେ ପରେ କାଟିଦିଏ';
  }

  @override
  String logServiceError(String error) {
    return 'ସେବା: $error';
  }

  @override
  String logStarting(int n) {
    return 'ଆରମ୍ଭ: ଆରମ୍ଭରେ $n ଟନେଲ୍';
  }

  @override
  String logCannotStart(String error) {
    return 'ସେବା ଆରମ୍ଭ କରାଯାଇପାରିଲା ନାହିଁ: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'ସେଟିଂସ୍ ପ୍ରତ୍ୟାଖ୍ୟାତ: $error';
  }

  @override
  String get logDirectOn =>
      'ସିଧା SSH: ନୂଆ SSH ସଂଯୋଗ DNS ଟନେଲ୍ ବିନା ସିଧା ହୋଷ୍ଟକୁ ଯାଏ';

  @override
  String get logDirectOff => 'DNS ଦେଇ SSH: ନୂଆ SSH ସଂଯୋଗ DNS ଟନେଲ୍ ଦେଇ ଯାଏ';

  @override
  String get logTransportChanged =>
      'ରିଜଲଭର୍ କିମ୍ବା ଏନ୍‌କୋଡିଂ ବଦଳିଛି: ସେସନ୍ ନୂଆ ସେଟିଂ ସହ ପୁନଃଖୋଲାଗଲା';

  @override
  String get errLocalPort => 'ସ୍ଥାନୀୟ ପୋର୍ଟ ଖୋଲାଯାଇପାରିଲା ନାହିଁ';

  @override
  String logProbe(String encoding, String size) {
    return 'ପରୀକ୍ଷା: $encoding $size ବଛାଗଲା';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS ସେସନ୍ ଖୋଲୁଛି (ରିଜଲଭର୍ $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'ଅଜ୍ଞାତ ସେସନ୍ $id ଖୋଲିଲା: କେବଳ ssh, ପ୍ରତି ସଂଯୋଗ $seconds ସେ';
  }

  @override
  String logOpened(int id, String ports) {
    return 'ସେସନ୍ $id ଖୋଲିଲା, ଅନୁମତିପ୍ରାପ୍ତ ପୋର୍ଟ: $ports';
  }

  @override
  String get logClosedForChange =>
      'ରିଜଲଭର୍ କିମ୍ବା ଏନ୍‌କୋଡିଂ ବଦଳାଇବା ପାଇଁ ସେସନ୍ ବନ୍ଦ ହେଲା: ପୁନଃଖୋଲୁଛି';

  @override
  String logSessionFailed(String reason) {
    return 'ସେସନ୍ ବିଫଳ: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'ସେସନ୍ ବନ୍ଦ ହେଲା: $reason';
  }

  @override
  String get logAnonEnded =>
      'ଅଜ୍ଞାତ ସେସନ୍ ସମାପ୍ତ: ସର୍ବାଧିକ ଅବଧି ପହଞ୍ଚିଲା। ସୀମାହୀନ ସେସନ୍ ପାଇଁ ସେଟିଂସ୍ › VPN-over-DNS ଆକାଉଣ୍ଟରେ ଆପଣଙ୍କ ଟୋକେନ୍ ଦିଅନ୍ତୁ।';

  @override
  String get notifAnonEndedTitle => 'ଅଜ୍ଞାତ ସେସନ୍ ସମାପ୍ତ';

  @override
  String get notifAnonEndedBody =>
      'ଅଜ୍ଞାତ ସେସନ୍‌ର ସର୍ବାଧିକ ଅବଧି ପହଞ୍ଚିଲା। ଆପଣଙ୍କ ଟୋକେନ୍ ସହ (ସେଟିଂସ୍ › VPN-over-DNS ଆକାଉଣ୍ଟ), ସେସନ୍‌ର କୌଣସି ସୀମା ନାହିଁ।';

  @override
  String get notifDnsFailed => 'DNS ସଂଯୋଗ ସମ୍ଭବ ନୁହେଁ';

  @override
  String get notifDnsClosed => 'DNS ସେସନ୍ ବନ୍ଦ ହେଲା';

  @override
  String get logReconnecting => 'ସ୍ୱୟଂଚାଳିତ ପୁନଃସଂଯୋଗ…';

  @override
  String logServerMessage(String text) {
    return 'ସର୍ଭରର ବାର୍ତ୍ତା: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS ସର୍ଭରର ବାର୍ତ୍ତା';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'ଟନେଲ୍ “$name” $bind:$port → $target ରେ ଶୁଣୁଛି';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind ରେ ଶୁଣିବା ସମ୍ଭବ ନୁହେଁ: $error';
  }

  @override
  String get notifTunnelDown => 'ଟନେଲ୍ ଉପଲବ୍ଧ ନାହିଁ';

  @override
  String logStream(int stream, String target) {
    return 'ଷ୍ଟ୍ରିମ୍ $stream $target ସହ ସଂଯୁକ୍ତ';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target ସହ ସଂଯୋଗ ସର୍ଭର ଦ୍ୱାରା ପ୍ରତ୍ୟାଖ୍ୟାତ: $reason';
  }

  @override
  String get notifRefused => 'ସଂଯୋଗ ପ୍ରତ୍ୟାଖ୍ୟାତ';

  @override
  String logServiceStopped(String error) {
    return 'ସେବା ବନ୍ଦ ହେଲା: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ପୂର୍ବରୁ ଅଛି: ରଖାଗଲା (ଓଭରରାଇଟ୍ ହେଲା ନାହିଁ)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ବିଫଳ ହେଲା: $error';
  }

  @override
  String keyCreated(String path) {
    return 'କୀ ତିଆରି ହେଲା: $path';
  }

  @override
  String logTray(String error) {
    return 'ମେନୁ ବାର୍ ଆଇକନ୍ ଉପଲବ୍ଧ ନାହିଁ: $error';
  }

  @override
  String get trayConnectedAnon => '● ସଂଯୁକ୍ତ · ଅଜ୍ଞାତ';

  @override
  String trayConnectedSession(String id) {
    return '● ସଂଯୁକ୍ତ · ସେସନ୍ $id';
  }

  @override
  String get trayConnecting => '◌ ସଂଯୋଗ ହେଉଛି…';

  @override
  String get trayIdle => '○ ଷ୍ଟାଣ୍ଡବାଏ';

  @override
  String trayQuota(String used, String limit) {
    return 'ମାସର ଟ୍ରାଫିକ୍: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'କୌଣସି ଟନେଲ୍ ନାହିଁ';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · ପୋର୍ଟ :$port — $state';
  }

  @override
  String get trayOpenWindow => 'ୱିଣ୍ଡୋ ଖୋଲନ୍ତୁ';

  @override
  String get trayQuit => 'VPN-over-DNS ରୁ ବାହାରନ୍ତୁ';

  @override
  String get storeWindows => 'କ୍ରେଡେନ୍ସିଆଲ୍ ମ୍ୟାନେଜର୍';

  @override
  String get storeMac => 'କୀଚେନ୍';

  @override
  String get storeOther => 'ସିଷ୍ଟମ୍ କୀଚେନ୍';

  @override
  String get persistToolsAuto => 'tmux, screen କିମ୍ବା zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
