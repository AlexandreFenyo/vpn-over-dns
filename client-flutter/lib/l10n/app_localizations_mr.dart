// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get tabTerminal => 'टर्मिनल';

  @override
  String get tabHosts => 'SSH होस्ट';

  @override
  String get tabTunnels => 'टनेल';

  @override
  String get tabSettings => 'सेटिंग्ज';

  @override
  String get tabLog => 'लॉग';

  @override
  String get quotaReached => 'महिन्याचा कोटा संपला';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get save => 'जतन करा';

  @override
  String get delete => 'हटवा';

  @override
  String get edit => 'संपादित करा';

  @override
  String get paste => 'पेस्ट करा';

  @override
  String get copy => 'कॉपी करा';

  @override
  String get close => 'बंद करा';

  @override
  String get ok => 'ठीक आहे';

  @override
  String get accept => 'स्वीकारा';

  @override
  String get refuse => 'नाकारा';

  @override
  String get replaceKey => 'की बदला';

  @override
  String get none => 'काहीही नाही';

  @override
  String get requiredField => 'आवश्यक';

  @override
  String get portRange => 'पोर्ट 1 ते 65535';

  @override
  String get add => '+ जोडा';

  @override
  String get forget => 'विसरा';

  @override
  String get port => 'पोर्ट';

  @override
  String get legendDown => 'प्राप्ती';

  @override
  String get legendUp => 'पाठवणे';

  @override
  String get stateConnected => 'कनेक्ट झाले';

  @override
  String stateAnonPerConn(int seconds) {
    return 'अनामिक · प्रति कनेक्शन $seconds से';
  }

  @override
  String stateAnonCut(String time) {
    return 'अनामिक · खंडित होईल $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'सत्र $id · $duration';
  }

  @override
  String get stateConnecting => 'कनेक्ट होत आहे…';

  @override
  String get stateProbing => 'रिझॉल्व्हरची तपासणी';

  @override
  String get stateDirect => 'थेट SSH';

  @override
  String get stateDirectSub => 'DNS टनेलशिवाय · रूट केलेले नेटवर्क';

  @override
  String get stateIdle => 'निष्क्रिय';

  @override
  String get stateIdleSub => 'पहिल्या कनेक्शनवर सत्र सुरू होते';

  @override
  String get connect => 'कनेक्ट करा';

  @override
  String get disconnect => 'डिस्कनेक्ट करा';

  @override
  String get directTipIdle =>
      'नेटवर्क इंटरनेटला रूट केलेले असताना: नवीन SSH टर्मिनल DNS मधून न जाता थेट होस्टशी कनेक्ट होतात (खूपच वेगवान). टनेल टॅबमधील टनेल नेहमी DNS मधूनच जातात.';

  @override
  String get directTipBusy =>
      'थेट SSH वर जाण्यासाठी आधी DNS सत्र डिस्कनेक्ट करा';

  @override
  String get directLabel => 'थेट SSH, DNS शिवाय (रूट केलेले नेटवर्क)';

  @override
  String get windowMinute => 'शेवटचा मिनिट';

  @override
  String get windowHour => 'शेवटचा तास';

  @override
  String get windowDay => 'शेवटचा दिवस';

  @override
  String get windowAll => 'सुरू झाल्यापासून';

  @override
  String get metricRtt => 'जाऊन-येऊन वेळ';

  @override
  String get metricLoss => 'हानी';

  @override
  String get metricQps => 'विनंत्या/से';

  @override
  String get metricInFlight => 'प्रवासात';

  @override
  String get metricEncoding => 'एन्कोडिंग';

  @override
  String get metricResolver => 'रिझॉल्व्हर';

  @override
  String get systemLower => 'सिस्टम';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening ऐकत आहेत · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कनेक्शन',
      one: '$n कनेक्शन',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'कोणताही टनेल ऐकत नाही';

  @override
  String get listeningLower => 'ऐकत आहे';

  @override
  String get quotaMonth => 'महिन्याचा ट्रॅफिक';

  @override
  String get quotaNote =>
      'टनेलमधील प्राप्ती + पाठवणे · दर महिन्याच्या 1 तारखेला शून्य केले जाते';

  @override
  String get gaugeUnit => 'KBIT/S · प्राप्ती';

  @override
  String gaugeSemantics(String down, String up) {
    return 'गती: प्राप्ती $down kbit/s, पाठवणे $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'कमाल $rate kbit/s';
  }

  @override
  String get appStopped => 'अ‍ॅप बंद होते';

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
    return '$h तास $m मि';
  }

  @override
  String durM(int m) {
    return '$m मि';
  }

  @override
  String durS(int s) {
    return '$s से';
  }

  @override
  String get encTitle => 'DNS उत्तरांचे एन्कोडिंग';

  @override
  String get encIntro =>
      'सर्व्हरकडून येणारा डेटा DNS उत्तरांमधून प्रवास करतो. तो कोणत्या स्वरूपात असेल ते एन्कोडिंग ठरवते. प्रत्येक कनेक्शनवेळी अ‍ॅप सर्वात कार्यक्षम पासून सर्वात सहनशील पर्यंत प्रयत्न करते आणि तुमचा रिझॉल्व्हर जो अखंड जाऊ देतो तो पहिला पर्याय ठेवते.';

  @override
  String get encRowRaw => 'रॉ बाइट: सर्वात वेगवान';

  @override
  String get encRowB64 => 'base64, रिझॉल्व्हरने न छापता येणारे बाइट बिघडवल्यास';

  @override
  String get encRowAaaa => 'IPv6 पत्ते, TXT उत्तरे फिल्टर होत असल्यास';

  @override
  String get encRowA => 'IPv4 पत्ते: सर्वत्र चालते, सर्वात संथ';

  @override
  String get encType => 'प्रकार';

  @override
  String get encThroughputHead => 'गती. ';

  @override
  String get encThroughputBody =>
      'स्तंभ प्रत्येक उत्तरातील उपयुक्त डेटा दाखवतात. डाउनलोड गती साधारणपणे याच्या प्रमाणात असते: विनंत्यांची संख्या समान असताना txt-raw हे a पेक्षा सुमारे 4,5 पट वेगवान आहे. अपलोड (प्रति विनंती 128 बाइट) एन्कोडिंगवर अवलंबून नाही.';

  @override
  String get enc1232Head => '1232 किंवा 512. ';

  @override
  String get enc1232Body =>
      'तुमच्यापर्यंतचा मार्ग जाऊ देत असलेल्या उत्तराचा आकार: EDNS असल्यास 1232 बाइट, नसल्यास 512 (सुमारे तीनपट कमी गती).';

  @override
  String get encForceHead => 'एन्कोडिंग सक्तीने ठरवणे ';

  @override
  String get encForceBody =>
      '(सेटिंग्ज › प्रगत) “auto” चुकीचा पर्याय निवडत असेल तेव्हाच उपयुक्त. रिझॉल्व्हरसाठी खूपच महत्त्वाकांक्षी एन्कोडिंगमुळे हानी होते किंवा कनेक्शन अजिबात होत नाही.';

  @override
  String get encNoSession =>
      'कोणतेही सत्र उघडे नाही: पुढच्या कनेक्शनवेळी एन्कोडिंग निवडले जाईल.';

  @override
  String get welcome => 'VPN-over-DNS मध्ये स्वागत';

  @override
  String get welcomeSub =>
      'बाकी सर्व काही बंद असताना तुमची TCP कनेक्शन DNS मधून जातात.';

  @override
  String get cardAccount => 'माझ्या खात्यासह';

  @override
  String get cardAccountText =>
      'तुमचे सर्व परवानगी असलेले पोर्ट, कालमर्यादेशिवाय. पोर्टलवर टोकन तयार करा, मग ते येथे पेस्ट करा.';

  @override
  String get cardAnon => 'अनामिक चाचणी';

  @override
  String get cardAnonText =>
      'खात्याशिवाय: फक्त ssh (पोर्ट 22), 2 मिनिटांनंतर सत्र खंडित होते.';

  @override
  String get apiToken => 'API टोकन';

  @override
  String get noTokenYet =>
      'अजून टोकन नाही? Google वापरून https://www.vpnoverdns.com पोर्टलवर लॉग इन करा.';

  @override
  String get openPortal => 'साइन इन करा किंवा खाते तयार करा';

  @override
  String get tokenRefusedTitle => 'टोकन नाकारले';

  @override
  String get tokenRefused =>
      'हे टोकन आता वैध नाही: ते हटवले गेले आहे, किंवा तुमचे खाते हटवले गेले आहे. पोर्टलवर नवीन टोकन तयार करा आणि ते सेटिंग्ज › VPN-over-DNS खाते मध्ये जतन करा, किंवा अनामिक मोडवर जा.';

  @override
  String get anonInfo =>
      'अनामिक चाचणी तुम्ही निवडलेल्या मशीनच्या पोर्ट 22 वर 2 मिनिटांचे सत्र उघडते. मोफत खाते या मर्यादा काढून टाकते.';

  @override
  String get pathTest => 'DNS मार्गाची चाचणी';

  @override
  String get inProgress => 'सुरू आहे…';

  @override
  String testResult(String resolver, int ms) {
    return 'रिझॉल्व्हर $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'उत्तर नाही';

  @override
  String get testingText =>
      'तुमच्या रिझॉल्व्हरमार्फत VPN-over-DNS सर्व्हरला काही विनंत्या…';

  @override
  String get testOkText => 'तुमच्या रिझॉल्व्हरमार्फत सर्व्हर उत्तर देतो.';

  @override
  String get testFailText =>
      'तुमचा रिझॉल्व्हर टनेलच्या विनंत्या पुढे पाठवत नाही: सेटिंग्जमध्ये दुसरा निवडा.';

  @override
  String get continueButton => 'पुढे चला';

  @override
  String get tokenInvalid =>
      'अवैध टोकन: ते vod3_ ने सुरू होते आणि पोर्टलवरून मिळते';

  @override
  String get permanentTunnels => 'कायम टनेल';

  @override
  String get tunnelsIntro =>
      '“सुरू होताना” असलेले टनेल अ‍ॅप सुरू होताच ऐकू लागतात. DNS सत्र फक्त पहिल्या स्थानिक कनेक्शनवर उघडते आणि काही मिनिटे कनेक्शन नसल्यास बंद होते.';

  @override
  String get newTunnelButton => '+ नवीन टनेल';

  @override
  String get noTunnelExample =>
      'टनेल नाही. उदाहरण: स्थानिक पोर्ट 2222 ते mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: तुमचे खाते फक्त $ports पोर्टना परवानगी देते (पोर्ट $port नाकारले जाईल). पोर्ट पोर्टलवर ठरवले जातात.';
  }

  @override
  String get colName => 'नाव';

  @override
  String get colLocal => 'स्थानिक श्रवण';

  @override
  String get colDest => 'गंतव्य';

  @override
  String get colAuto => 'सुरू होताना';

  @override
  String get colState => 'स्थिती';

  @override
  String get colTraffic => 'ट्रॅफिक';

  @override
  String get stoppedLower => 'थांबले';

  @override
  String get portBusy => 'स्थानिक पोर्ट व्यस्त';

  @override
  String get errorLower => 'त्रुटी';

  @override
  String cutSuffix(String time) {
    return ' · खंडित होईल $time';
  }

  @override
  String get deleteTunnelTitle => 'टनेल हटवायचा?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” यापुढे ऐकणार नाही.';
  }

  @override
  String get newTunnelTitle => 'नवीन टनेल';

  @override
  String get editTunnelTitle => 'टनेल संपादित करा';

  @override
  String get tunnelNameHint => 'घरचा SSH';

  @override
  String get bindAddress => 'श्रवण पत्ता';

  @override
  String get localPort => 'स्थानिक पोर्ट';

  @override
  String get bindHelp =>
      '127.0.0.1: फक्त हे मशीन; 0.0.0.0: संपूर्ण स्थानिक नेटवर्क.';

  @override
  String get destination => 'गंतव्य (नाव किंवा पत्ता)';

  @override
  String get listenAtStart => 'अ‍ॅप सुरू होताना ऐका';

  @override
  String get nameDestRequired => 'नाव आणि गंतव्य आवश्यक';

  @override
  String get portsBetween => 'पोर्ट 1 ते 65535 दरम्यान';

  @override
  String get copyForSupport => 'सपोर्टसाठी कॉपी करा';

  @override
  String get logCopied => 'लॉग कॉपी केला';

  @override
  String get searchLabel => 'शोधा';

  @override
  String get searchHint => 'नाव, पत्ता…';

  @override
  String get unnamed => '(नाव नाही)';

  @override
  String get unsavedChanges => 'जतन न केलेले बदल';

  @override
  String get duplicateTip => 'होस्टची प्रत बनवा (नावापुढे #1, #2…)';

  @override
  String get deleteHostTip => 'होस्ट हटवा';

  @override
  String get newHostButton => '+ नवीन होस्ट';

  @override
  String importTip(String path) {
    return '$path मधील होस्ट आयात करते';
  }

  @override
  String importButton(String path) {
    return '$path आयात करा';
  }

  @override
  String emptyHosts(String path) {
    return 'होस्ट जोडा, किंवा तुमचा $path आयात करा.';
  }

  @override
  String get hostBase => 'होस्ट';

  @override
  String get deleteHostTitle => 'होस्ट हटवायचा?';

  @override
  String deleteHostBody(String name) {
    return '“$name” आणि त्याची जतन केलेली गुपिते हटवली जातील.';
  }

  @override
  String importNotFound(String path) {
    return '$path सापडले नाही';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path मधून $n होस्ट आयात केले',
      one: '$path मधून $n होस्ट आयात केला',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'नाही';

  @override
  String get persistAuto => 'ऑटो (tmux, नसल्यास screen, नसल्यास zellij)';

  @override
  String get persistTitle => 'सर्व्हरवरील स्थायी सत्र';

  @override
  String get sessionName => 'सत्राचे नाव';

  @override
  String get persistHelpOff =>
      'स्थायी सत्रात, कनेक्शन तुटले तरी तुमचे प्रोग्राम सर्व्हरवर चालू राहतात आणि सत्र पुन्हा सुरू करता येते: अ‍ॅप आपोआप पुन्हा कनेक्ट होते आणि तुम्हाला तुमची स्क्रीन परत मिळते.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'या होस्टच्या प्रत्येक टर्मिनलचे सर्व्हरवर स्वतःचे सत्र असते: “$name-1”, “$name-2”… (पहिला मोकळा क्रमांक), ते नसल्यास तयार केले जाते (सुरुवातीची कमांड फक्त ते तयार होताना चालते). कनेक्शन तुटल्यास: आपोआप पुन्हा कनेक्ट, 4 मिनिटांत जास्तीत जास्त 8 प्रयत्न. बंद केलेला टर्मिनल त्याचे सत्र सर्व्हरवर ठेवतो: पुढचा टर्मिनल ते पुन्हा शोधतो. $autoNoteसत्र बंद न करता बाहेर पडण्यासाठी: वेगळे करा (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'ऑटो सर्व्हरवर स्थापित केलेले पहिले साधन वापरते; एकही नसल्यास सामान्य शेल.';

  @override
  String fillIn(String fields) {
    return 'भरायचे: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'भरायचे (जतन केलेली सेटिंग्ज): $fields';
  }

  @override
  String get openSavedTip =>
      'जतन केलेल्या सेटिंग्जसह टर्मिनल उघडते; तुमचे बदल फॉर्ममध्येच राहतात';

  @override
  String get openWithoutSave => 'जतन न करता टर्मिनल उघडा';

  @override
  String get openTerminal => 'टर्मिनल उघडा';

  @override
  String get newHostTitle => 'नवीन होस्ट';

  @override
  String get unsavedBanner => '● जतन न केलेले बदल';

  @override
  String get cancelChangesTip =>
      'बदल रद्द करा: फॉर्म जतन केलेल्या सेटिंग्जवर परत जातो';

  @override
  String fillBeforeSave(String fields) {
    return 'जतन करण्यापूर्वी भरायचे: $fields';
  }

  @override
  String get displayName => 'दाखवायचे नाव';

  @override
  String get hostField => 'होस्ट (नाव किंवा IPv4 / IPv6 पत्ता)';

  @override
  String get userField => 'वापरकर्ता';

  @override
  String get authTitle => 'प्रमाणीकरण';

  @override
  String get authInherit => 'डीफॉल्ट';

  @override
  String get authKey => 'SSH की';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir मधील की';
  }

  @override
  String get privateKey => 'खाजगी की';

  @override
  String passphraseLabel(String store) {
    return 'पासफ्रेज ($store मध्ये ठेवला जातो; रिकामा: कीला असल्यास विचारला जातो)';
  }

  @override
  String passwordLabel(String store) {
    return 'पासवर्ड ($store मध्ये ठेवला जातो; रिकामा: प्रत्येक कनेक्शनवेळी विचारला जातो)';
  }

  @override
  String get noPublicKey => 'शेजारी सार्वजनिक की (.pub) नाही';

  @override
  String get copyPublicKey => 'सार्वजनिक की कॉपी करा';

  @override
  String get publicKeyCopied => 'सार्वजनिक की कॉपी केली';

  @override
  String get generateKey => 'नवीन की तयार करा';

  @override
  String inheritText(String value) {
    return 'सेटिंग्जमध्ये ठरवलेले डीफॉल्ट प्रमाणीकरण: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'की $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir मधील मानक की (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, मग id_ecdsa, मग id_rsa वापरून पाहते.';
  }

  @override
  String get fingerprintLabel => 'सर्व्हर फिंगरप्रिंट:';

  @override
  String get fingerprintNone => 'पहिल्या कनेक्शनवेळी जतन केला जातो';

  @override
  String fingerprintSeen(String date) {
    return '· $date रोजी पाहिला';
  }

  @override
  String get forwardsTitle => 'या होस्टचे फॉरवर्डिंग (SSH सत्रात)';

  @override
  String get forwardsNone =>
      'काहीही नाही. स्थानिक (-L): या मशीनचा एक पोर्ट सर्व्हरला दिसणाऱ्या पत्त्याकडे; दूरस्थ (-R): सर्व्हरचा एक पोर्ट या मशीनकडे.';

  @override
  String get startupCommand => 'सुरुवातीची कमांड';

  @override
  String get jumpHost => 'जंप (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (सेकंद, 0: नाही)';

  @override
  String get themeAndFont => 'टर्मिनल थीम आणि फॉन्ट';

  @override
  String get themeNight => 'रात्र';

  @override
  String get themeLight => 'फिकट';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size पॉइंट';
  }

  @override
  String get fwdLocal => 'स्थानिक -L';

  @override
  String get fwdRemote => 'दूरस्थ -R';

  @override
  String get portHint => 'पोर्ट';

  @override
  String get destHostHint => 'गंतव्य होस्ट';

  @override
  String get hostOnlyProblem => 'फक्त होस्ट: पोर्ट उजवीकडील रकान्यात टाका';

  @override
  String get removeForward => 'फॉरवर्डिंग काढा';

  @override
  String get missName => 'दाखवायचे नाव';

  @override
  String get missHost => 'होस्ट';

  @override
  String get missPort => 'वैध पोर्ट';

  @override
  String get missUser => 'वापरकर्ता';

  @override
  String get missKey => 'खाजगी की';

  @override
  String get missForwards => 'फॉरवर्डिंग (पोर्ट 1 ते 65535, गंतव्य होस्ट)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS खाते';

  @override
  String get apiTokenCreated => 'API टोकन (पोर्टलवर तयार केलेले)';

  @override
  String get saveToken => 'टोकन जतन करा';

  @override
  String allowedPorts(String ports) {
    return 'परवानगी असलेले पोर्ट: $ports';
  }

  @override
  String get anonymousMode => 'अनामिक मोड (फक्त ssh, 2 मिनिटांची सत्रे)';

  @override
  String get tokenRemoved => 'टोकन काढले';

  @override
  String tokenSaved(String store) {
    return 'टोकन $store मध्ये जतन केले';
  }

  @override
  String get cardResolver => 'DNS रिझॉल्व्हर';

  @override
  String get resolverNote => 'गतीवर सर्वाधिक परिणाम रिझॉल्व्हरचा होतो.';

  @override
  String get measuring => 'मोजत आहे…';

  @override
  String get measureAll => 'सर्व मोजा';

  @override
  String get enterResolverIp => 'रिझॉल्व्हरचा IP पत्ता टाका, मग Enter दाबा';

  @override
  String get invalidIp => 'अवैध IP पत्ता';

  @override
  String resolverUsed(String ip) {
    return 'रिझॉल्व्हर $ip वापरला जात आहे';
  }

  @override
  String resolverSystem(String addr) {
    return 'सिस्टम ($addr)';
  }

  @override
  String get notFoundLower => 'सापडले नाही';

  @override
  String get resolverCustom => 'कस्टम';

  @override
  String get customHint => 'रिझॉल्व्हरचा IP पत्ता, मग Enter';

  @override
  String get fasterResolver => 'अधिक वेगवान रिझॉल्व्हर';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best सरासरी $ms ms मध्ये उत्तर देतो.\nतुम्ही वापरत असलेला $current, $status.\n\nबदलल्यास सध्याचे सत्र पुन्हा उघडते.';
  }

  @override
  String get notMeasured => 'मोजला गेलेला नाही';

  @override
  String answersIn(int ms) {
    return '$ms ms मध्ये उत्तर देतो';
  }

  @override
  String get answersBadly => 'नीट उत्तर देत नाही';

  @override
  String staySame(String name) {
    return '$name वरच राहा';
  }

  @override
  String switchTo(String name) {
    return '$name वर जा';
  }

  @override
  String systemNamed(String addr) {
    return 'सिस्टम ($addr)';
  }

  @override
  String get noReplyFilter => 'उत्तर नाही (टनेल फिल्टर होत आहे का?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % हरवले';
  }

  @override
  String get cardSshAuth => 'डीफॉल्ट SSH प्रमाणीकरण';

  @override
  String get sshAuthNote =>
      '“डीफॉल्ट” वर ठरवलेले होस्ट हे वापरतात (नवीन होस्टची निवड).';

  @override
  String get cardApplication => 'अ‍ॅप्लिकेशन';

  @override
  String get launchAtLogin =>
      'लॉग इन करताना सुरू करा (लपवलेली विंडो, टनेल ऐकत आहेत)';

  @override
  String get stayMenuBar => 'विंडो बंद केल्यावर मेनू बारमध्ये राहा';

  @override
  String get stayTray => 'विंडो बंद केल्यावर सूचना क्षेत्रात राहा';

  @override
  String get autoReconnect =>
      'कनेक्शन सुरू असताना सत्र तुटल्यास आपोआप पुन्हा कनेक्ट करा';

  @override
  String get notifyOnDrop => 'टनेल किंवा सत्र तुटल्यावर सूचना';

  @override
  String get cardAdvanced => 'प्रगत';

  @override
  String get parallel => 'समांतर';

  @override
  String get maxRate => 'कमाल विनंत्या/से';

  @override
  String get closeAfter => 'इतक्या वेळानंतर सत्र बंद करा (कनेक्शनशिवाय मिनिटे)';

  @override
  String get verboseLog => 'तपशीलवार लॉग';

  @override
  String get advancedNote =>
      'प्रति सेकंद 400 विनंत्यांच्या पलीकडे, सार्वजनिक रिझॉल्व्हर सर्व्हरच्या पत्त्यावर मर्यादा घालतात. एन्कोडिंग लगेच लागू होते (सत्र पुन्हा उघडले जाते); इतर सेटिंग्ज पुढच्या सत्रात.';

  @override
  String get resolverSystemName => 'सिस्टम';

  @override
  String get copiedClipboard => 'क्लिपबोर्डवर कॉपी केले';

  @override
  String get resume => 'पुन्हा सुरू करा';

  @override
  String get reconnectPersistTip => 'पुन्हा कनेक्ट करा आणि सत्र परत मिळवा';

  @override
  String get reconnectTip => 'पुन्हा कनेक्ट करा';

  @override
  String detachedTitle(String name) {
    return 'सत्र “$name” वेगळे केले';
  }

  @override
  String detachedBody(String host) {
    return 'ते $host वर चालू आहे आणि तुम्ही जिथे सोडले तिथून पुन्हा सुरू करता येते.';
  }

  @override
  String get resumeSession => 'सत्र पुन्हा सुरू करा';

  @override
  String get statusConnectingDirect => 'थेट कनेक्ट होत आहे…';

  @override
  String get statusConnectingDns => 'DNS टनेलमार्फत कनेक्ट होत आहे…';

  @override
  String get statusViaDirect => 'थेट SSH, DNS शिवाय';

  @override
  String get statusViaDns => 'DNS टनेलमार्फत';

  @override
  String statusFingerprint(String via) {
    return '$via · फिंगरप्रिंट पडताळला';
  }

  @override
  String statusPersistent(String name) {
    return 'स्थायी सत्र “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'अनामिक कनेक्शन $time मध्ये खंडित होईल';
  }

  @override
  String get statusEnded => 'सत्र संपले';

  @override
  String statusDetached(String name) {
    return 'सत्र “$name” वेगळे केले';
  }

  @override
  String get statusOnServer => 'ते सर्व्हरवर चालू आहे';

  @override
  String get statusFailed => 'कनेक्शन अयशस्वी';

  @override
  String get closeSshTip => 'SSH सत्र बंद करा';

  @override
  String endSessionTitle(String name) {
    return 'सत्र “$name” संपवायचे?';
  }

  @override
  String endSessionBody(String host) {
    return '$host वरील या सत्रात चालणारे प्रोग्राम थांबवले जातील.';
  }

  @override
  String get endSessionNotConnected =>
      'टॅब कनेक्ट केलेला नाही: यासाठी कनेक्शन पुन्हा उघडले जाईल (जतन केलेले नसल्यास पासवर्ड किंवा पासफ्रेज विचारला जाईल). ते अयशस्वी झाले तरी टॅब बंद होईल आणि सत्र सर्व्हरवर राहू शकते.';

  @override
  String get endButton => 'संपवा';

  @override
  String get detachButton => 'वेगळे करा';

  @override
  String get detachTip =>
      'टॅब राहतो; सत्र सर्व्हरवर चालू राहते आणि नंतर पुन्हा सुरू करता येते';

  @override
  String endTip(String name) {
    return 'सर्व्हरवरील सत्र “$name” थांबवते आणि टॅब बंद करते';
  }

  @override
  String get allTerminals => 'सर्व टर्मिनल';

  @override
  String newTerminalTo(String host) {
    return '$host साठी नवीन टर्मिनल';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH होस्टमध्ये भरायचे: $fields';
  }

  @override
  String get newTerminal => 'नवीन टर्मिनल';

  @override
  String hostIncomplete(String host) {
    return '$host (पूर्ण करायचे)';
  }

  @override
  String get noHostMenu => 'होस्ट नाही: “SSH होस्ट” मध्ये जोडा';

  @override
  String get noSession => 'कोणतेही SSH सत्र उघडे नाही';

  @override
  String get chooseHostDirect => 'होस्ट निवडा: DNS टनेलशिवाय थेट SSH कनेक्शन.';

  @override
  String get chooseHostDns => 'होस्ट निवडा: कनेक्शन DNS टनेलमधून जाते.';

  @override
  String get manageHosts => 'होस्ट व्यवस्थापित करा';

  @override
  String get prevTerminals => 'मागील टर्मिनल';

  @override
  String get nextTerminals => 'पुढील टर्मिनल';

  @override
  String get toAdd => 'पूर्ण करायचे';

  @override
  String sayDetachedHost(String name, String host) {
    return 'सत्र “$name” वेगळे केले: ते $host वर चालू आहे आणि पुन्हा सुरू करता येते (पुन्हा सुरू करा बटण).';
  }

  @override
  String sayDetached(String name) {
    return 'सत्र “$name” वेगळे केले: ते सर्व्हरवर चालू आहे आणि पुन्हा सुरू करता येते (पुन्हा सुरू करा बटण).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS टनेलमार्फत $host:$port शी कनेक्ट होत आहे…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH सत्र $seconds सेकंदांत स्थापित झाले';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'स्थायी सत्र “$name” ($tool): कनेक्शन तुटल्यास ते सर्व्हरवर चालू राहते आणि पुन्हा कनेक्ट झाल्यावर पुन्हा सुरू केले जाते.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. सत्र “$name” सर्व्हरवर चालू आहे: पुन्हा सुरू करा ते पुन्हा उघडते ($seconds से साठी), तुमचे टोकन मर्यादा काढून टाकते.';
  }

  @override
  String sayDisconnected(String name) {
    return 'डिस्कनेक्ट झाले. सत्र “$name” सर्व्हरवर चालू आहे आणि पुन्हा सुरू करता येते (पुन्हा सुरू करा बटण).';
  }

  @override
  String get sayConnectionLost => 'कनेक्शन तुटले';

  @override
  String get sayEnded => 'सत्र संपले.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. मर्यादेशिवाय कनेक्शनसाठी सेटिंग्ज › VPN-over-DNS खाते मध्ये तुमचे टोकन टाका आणि “अनामिक मोड” अनचेक करा.';
  }

  @override
  String sayFailed(String error) {
    return 'अयशस्वी: $error';
  }

  @override
  String sayJump(String host) {
    return '$host मार्गे जंप…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port शी थेट कनेक्ट होत आहे (DNS टनेलशिवाय)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'की सापडली नाही: $path';
  }

  @override
  String askPassword(String host) {
    return '$host चा पासवर्ड';
  }

  @override
  String askPassphrase(String path) {
    return 'की $path चा पासफ्रेज';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'की $path वाचता येत नाही: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host ची की बदलली आहे!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host शी पहिले कनेक्शन';
  }

  @override
  String get hostKeyChangedBody =>
      'सादर केलेली की जतन केलेल्या कीपेक्षा वेगळी आहे. हा हल्ला (इंटरसेप्शन) किंवा सर्व्हरचे पुनर्स्थापन असू शकते.';

  @override
  String get hostKeyFirstBody =>
      'स्वीकारण्यापूर्वी सर्व्हरच्या कीचा फिंगरप्रिंट तपासा:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'जतन केलेला: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'स्थानिक फॉरवर्डिंग 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'पोर्ट $port चे दूरस्थ फॉरवर्डिंग सर्व्हरने नाकारले';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'दूरस्थ फॉरवर्डिंग सर्व्हरचा पोर्ट $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type फॉरवर्डिंग $listen शक्य नाही: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries प्रयत्नांनंतर सोडले. सत्र “$name” सर्व्हरवर चालू आहे आणि पुन्हा सुरू करता येते (पुन्हा सुरू करा बटण).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay से मध्ये पुन्हा कनेक्ट होईल (प्रयत्न $n/$total), सत्र सर्व्हरवर चालू राहते आणि पुन्हा सुरू केले जाईल…';
  }

  @override
  String sayEnding(String name) {
    return 'सर्व्हरवरील सत्र “$name” संपवत आहे…';
  }

  @override
  String sayEndingNew(String name) {
    return 'सर्व्हरवरील सत्र “$name” संपवत आहे (नवीन कनेक्शन)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'सर्व्हरवरील सत्र “$name” संपवण्यासाठी कनेक्शन पुन्हा उघडले जाते.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host वरील सत्र “$name” संपवता आले नाही ($error): टॅब बंद केला, पण ते सर्व्हरवर चालू राहू शकते (या होस्टशी पुढच्या कनेक्शनवेळी ते वेगळे केलेले म्हणून पुन्हा दिसेल).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'पुन्हा कनेक्ट करणे रद्द केले. सत्र “$name” सर्व्हरवर चालू आहे आणि पुन्हा सुरू करता येते (पुन्हा सुरू करा बटण).';
  }

  @override
  String sayResuming(String name) {
    return 'सत्र “$name” पुन्हा सुरू होत आहे…';
  }

  @override
  String get errTooManyJumps => 'खूप जंप (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'अनामिक मोडमध्ये, प्रत्येक कनेक्शन उघडल्यानंतर $seconds से नी सर्व्हर ते खंडित करतो';
  }

  @override
  String logServiceError(String error) {
    return 'सेवा: $error';
  }

  @override
  String logStarting(int n) {
    return 'सुरुवात: सुरू होताना $n टनेल';
  }

  @override
  String logCannotStart(String error) {
    return 'सेवा सुरू करता आली नाही: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'सेटिंग्ज नाकारली: $error';
  }

  @override
  String get logDirectOn =>
      'थेट SSH: नवीन SSH कनेक्शन DNS टनेलशिवाय थेट होस्टकडे जातात';

  @override
  String get logDirectOff =>
      'DNS मार्फत SSH: नवीन SSH कनेक्शन DNS टनेलमधून जातात';

  @override
  String get logTransportChanged =>
      'रिझॉल्व्हर किंवा एन्कोडिंग बदलले: सत्र नवीन सेटिंगसह पुन्हा उघडले जाते';

  @override
  String get errLocalPort => 'स्थानिक पोर्ट उघडता आला नाही';

  @override
  String logProbe(String encoding, String size) {
    return 'तपासणी: $encoding $size निवडले';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS सत्र उघडत आहे (रिझॉल्व्हर $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'अनामिक सत्र $id उघडले: फक्त ssh, प्रति कनेक्शन $seconds से';
  }

  @override
  String logOpened(int id, String ports) {
    return 'सत्र $id उघडले, परवानगी असलेले पोर्ट: $ports';
  }

  @override
  String get logClosedForChange =>
      'रिझॉल्व्हर किंवा एन्कोडिंग बदलण्यासाठी सत्र बंद केले: पुन्हा उघडत आहे';

  @override
  String logSessionFailed(String reason) {
    return 'सत्र अयशस्वी: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'सत्र बंद: $reason';
  }

  @override
  String get logAnonEnded =>
      'अनामिक सत्र संपले: कमाल कालावधी गाठला. मर्यादेशिवाय सत्रांसाठी सेटिंग्ज › VPN-over-DNS खाते मध्ये तुमचे टोकन टाका.';

  @override
  String get notifAnonEndedTitle => 'अनामिक सत्र संपले';

  @override
  String get notifAnonEndedBody =>
      'अनामिक सत्राचा कमाल कालावधी गाठला. तुमच्या टोकनसह (सेटिंग्ज › VPN-over-DNS खाते) सत्रांना मर्यादा नसते.';

  @override
  String get notifDnsFailed => 'DNS कनेक्शन शक्य नाही';

  @override
  String get notifDnsClosed => 'DNS सत्र बंद';

  @override
  String get logReconnecting => 'आपोआप पुन्हा कनेक्ट होत आहे…';

  @override
  String logServerMessage(String text) {
    return 'सर्व्हरचा संदेश: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS सर्व्हरचा संदेश';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'टनेल “$name” $bind:$port वर ऐकत आहे → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind वर ऐकता आले नाही: $error';
  }

  @override
  String get notifTunnelDown => 'टनेल उपलब्ध नाही';

  @override
  String logStream(int stream, String target) {
    return 'स्ट्रीम $stream $target शी कनेक्ट झाला';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target शी कनेक्शन सर्व्हरने नाकारले: $reason';
  }

  @override
  String get notifRefused => 'कनेक्शन नाकारले';

  @override
  String logServiceStopped(String error) {
    return 'सेवा थांबली: $error';
  }

  @override
  String keyExists(String path) {
    return '$path आधीच आहे: ठेवले (अधिलिखित केले नाही)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen अयशस्वी: $error';
  }

  @override
  String keyCreated(String path) {
    return 'की तयार केली: $path';
  }

  @override
  String logTray(String error) {
    return 'मेनू बार आयकॉन उपलब्ध नाही: $error';
  }

  @override
  String get trayConnectedAnon => '● कनेक्ट झाले · अनामिक';

  @override
  String trayConnectedSession(String id) {
    return '● कनेक्ट झाले · सत्र $id';
  }

  @override
  String get trayConnecting => '◌ कनेक्ट होत आहे…';

  @override
  String get trayIdle => '○ निष्क्रिय';

  @override
  String trayQuota(String used, String limit) {
    return 'महिन्याचा ट्रॅफिक: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'टनेल नाही';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'विंडो उघडा';

  @override
  String get trayQuit => 'VPN-over-DNS मधून बाहेर पडा';

  @override
  String get storeWindows => 'क्रेडेन्शियल मॅनेजर';

  @override
  String get storeMac => 'कीचेन';

  @override
  String get storeOther => 'सिस्टम कीचेन';

  @override
  String get persistToolsAuto => 'tmux, screen किंवा zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
