// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get tabTerminal => 'टर्मिनल';

  @override
  String get tabHosts => 'SSH होस्ट';

  @override
  String get tabTunnels => 'टनल';

  @override
  String get tabSettings => 'सेटिंग';

  @override
  String get tabLog => 'लॉग';

  @override
  String get quotaReached => 'इस महीने का कोटा पूरा हो गया';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get edit => 'संपादित करें';

  @override
  String get paste => 'चिपकाएँ';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get close => 'बंद करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get accept => 'स्वीकार करें';

  @override
  String get refuse => 'अस्वीकार करें';

  @override
  String get replaceKey => 'कुंजी बदलें';

  @override
  String get none => 'कोई नहीं';

  @override
  String get requiredField => 'आवश्यक';

  @override
  String get portRange => 'पोर्ट 1 से 65535 तक';

  @override
  String get add => '+ जोड़ें';

  @override
  String get forget => 'भूल जाएँ';

  @override
  String get port => 'पोर्ट';

  @override
  String get legendDown => 'प्राप्त';

  @override
  String get legendUp => 'भेजा गया';

  @override
  String get stateConnected => 'कनेक्टेड';

  @override
  String stateAnonPerConn(int seconds) {
    return 'अनाम · प्रति कनेक्शन $seconds s';
  }

  @override
  String stateAnonCut(String time) {
    return 'अनाम · कटने में $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'सेशन $id · $duration';
  }

  @override
  String get stateConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get stateProbing => 'रिज़ॉल्वर की जाँच';

  @override
  String get stateDirect => 'सीधा SSH';

  @override
  String get stateDirectSub => 'DNS टनल के बिना · रूटेड नेटवर्क';

  @override
  String get stateIdle => 'निष्क्रिय';

  @override
  String get stateIdleSub => 'पहले कनेक्शन पर सेशन खुलेगा';

  @override
  String get connect => 'कनेक्ट करें';

  @override
  String get disconnect => 'डिस्कनेक्ट करें';

  @override
  String get directTipIdle =>
      'जब नेटवर्क इंटरनेट तक रूट किया गया हो: नए SSH टर्मिनल DNS से गुज़रे बिना सीधे होस्ट से कनेक्ट होते हैं (बहुत तेज़)। टनल टैब के टनल हमेशा DNS से ही जाते हैं।';

  @override
  String get directTipBusy =>
      'सीधे SSH पर जाने के लिए पहले DNS सेशन डिस्कनेक्ट करें';

  @override
  String get directLabel => 'सीधा SSH, DNS के बिना (रूटेड नेटवर्क)';

  @override
  String get windowMinute => 'पिछला मिनट';

  @override
  String get windowHour => 'पिछला घंटा';

  @override
  String get windowDay => 'पिछला दिन';

  @override
  String get windowAll => 'लॉन्च होने से अब तक';

  @override
  String get metricRtt => 'आना-जाना';

  @override
  String get metricLoss => 'हानि';

  @override
  String get metricQps => 'अनुरोध/से';

  @override
  String get metricInFlight => 'रास्ते में';

  @override
  String get metricEncoding => 'एन्कोडिंग';

  @override
  String get metricResolver => 'रिज़ॉल्वर';

  @override
  String get systemLower => 'सिस्टम';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening सुन रहे हैं · $connections';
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
  String get noTunnelListening => 'कोई टनल नहीं सुन रहा';

  @override
  String get listeningLower => 'सुन रहा है';

  @override
  String get quotaMonth => 'इस महीने का ट्रैफ़िक';

  @override
  String get quotaNote =>
      'टनल में प्राप्त + भेजा गया · हर महीने की 1 तारीख़ को शून्य';

  @override
  String get gaugeUnit => 'KBIT/S · प्राप्त';

  @override
  String gaugeSemantics(String down, String up) {
    return 'गति: $down kbit/s प्राप्त, $up kbit/s भेजा गया';
  }

  @override
  String peakRate(String rate) {
    return 'शिखर $rate kbit/s';
  }

  @override
  String get appStopped => 'ऐप बंद था';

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
    return '$h घं $m मि';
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
  String get encTitle => 'DNS उत्तरों का एन्कोडिंग';

  @override
  String get encIntro =>
      'सर्वर से आने वाला डेटा DNS उत्तरों में यात्रा करता है। एन्कोडिंग बताता है कि किस रूप में। हर कनेक्शन पर ऐप सबसे कुशल से सबसे सहनशील तक आज़माता है और पहला वही रखता है जिसे आपका रिज़ॉल्वर बिना बदले गुज़रने देता है।';

  @override
  String get encRowRaw => 'कच्चे बाइट: सबसे तेज़';

  @override
  String get encRowB64 => 'base64, अगर रिज़ॉल्वर न छपने योग्य बाइट बिगाड़ता है';

  @override
  String get encRowAaaa => 'IPv6 पते, अगर TXT उत्तर फ़िल्टर किए जाते हैं';

  @override
  String get encRowA => 'IPv4 पते: हर जगह चलता है, सबसे धीमा';

  @override
  String get encType => 'प्रकार';

  @override
  String get encThroughputHead => 'गति। ';

  @override
  String get encThroughputBody =>
      'कॉलम प्रति उत्तर उपयोगी डेटा देते हैं। डाउनलोड गति लगभग उन्हीं के अनुपात में होती है: अनुरोधों की समान संख्या पर txt-raw, a से लगभग 4,5 गुना तेज़ है। अपलोड दिशा (प्रति अनुरोध 128 बाइट) एन्कोडिंग पर निर्भर नहीं करती।';

  @override
  String get enc1232Head => '1232 या 512। ';

  @override
  String get enc1232Body =>
      'उत्तर का वह आकार जिसे आप तक का रास्ता गुज़रने देता है: EDNS के साथ 1232 बाइट, वरना 512 (लगभग तीन गुना कम गति)।';

  @override
  String get encForceHead => 'एन्कोडिंग थोपना ';

  @override
  String get encForceBody =>
      '(सेटिंग › उन्नत) तभी काम का है जब “auto” गलत चुनता है। रिज़ॉल्वर के लिए बहुत महत्वाकांक्षी एन्कोडिंग से हानि होती है, या कनेक्शन बिल्कुल नहीं बनता।';

  @override
  String get encNoSession =>
      'कोई सेशन खुला नहीं है: एन्कोडिंग अगले कनेक्शन पर चुना जाएगा।';

  @override
  String get welcome => 'VPN-over-DNS में आपका स्वागत है';

  @override
  String get welcomeSub =>
      'आपके TCP कनेक्शन DNS से गुज़रते हैं, जहाँ बाकी सब अवरुद्ध है।';

  @override
  String get cardAccount => 'मेरे खाते के साथ';

  @override
  String get cardAccountText =>
      'आपके सभी अनुमत पोर्ट, अवधि की सीमा के बिना। पोर्टल पर एक टोकन बनाएँ, फिर उसे यहाँ चिपकाएँ।';

  @override
  String get cardAnon => 'अनाम परीक्षण';

  @override
  String get cardAnonText =>
      'खाते के बिना: केवल ssh (पोर्ट 22), सेशन 2 मिनट बाद कट जाता है।';

  @override
  String get apiToken => 'API टोकन';

  @override
  String get noTokenYet =>
      'अभी तक टोकन नहीं है? Google से पोर्टल https://www.vpnoverdns.com पर लॉग इन करें।';

  @override
  String get openPortal => 'साइन इन करें या खाता बनाएँ';

  @override
  String get tokenRefusedTitle => 'टोकन अस्वीकृत';

  @override
  String get tokenRefused =>
      'यह टोकन अब मान्य नहीं है: इसे हटा दिया गया है, या आपका खाता हटा दिया गया है। पोर्टल पर नया टोकन बनाएँ और उसे सेटिंग › VPN-over-DNS खाता में सहेजें, या अनाम मोड पर जाएँ।';

  @override
  String get anonInfo =>
      'अनाम परीक्षण आपकी चुनी हुई मशीन के पोर्ट 22 तक 2 मिनट का सेशन खोलता है। मुफ़्त खाता इन सीमाओं को हटा देता है।';

  @override
  String get pathTest => 'DNS रास्ते की जाँच';

  @override
  String get inProgress => 'जारी है…';

  @override
  String testResult(String resolver, int ms) {
    return 'रिज़ॉल्वर $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'कोई उत्तर नहीं';

  @override
  String get testingText =>
      'आपके रिज़ॉल्वर के ज़रिए VPN-over-DNS सर्वर को कुछ अनुरोध…';

  @override
  String get testOkText => 'सर्वर आपके रिज़ॉल्वर के ज़रिए उत्तर देता है।';

  @override
  String get testFailText =>
      'आपका रिज़ॉल्वर टनल के अनुरोध आगे नहीं भेजता: सेटिंग में कोई दूसरा चुनें।';

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get tokenInvalid =>
      'अमान्य टोकन: वह vod3_ से शुरू होता है और पोर्टल से मिलता है';

  @override
  String get permanentTunnels => 'स्थायी टनल';

  @override
  String get tunnelsIntro =>
      '“शुरू होने पर” वाले टनल ऐप लॉन्च होते ही सुनने लगते हैं। DNS सेशन पहले स्थानीय कनेक्शन पर ही खुलता है, फिर कुछ मिनट बिना कनेक्शन के बाद बंद हो जाता है।';

  @override
  String get newTunnelButton => '+ नया टनल';

  @override
  String get noTunnelExample =>
      'कोई टनल नहीं। उदाहरण: स्थानीय पोर्ट 2222 से mon-serveur.example.com:22 तक।';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: आपका खाता केवल पोर्ट $ports की अनुमति देता है (पोर्ट $port अस्वीकार होगा)। पोर्ट पोर्टल पर सेट होते हैं।';
  }

  @override
  String get colName => 'नाम';

  @override
  String get colLocal => 'स्थानीय श्रवण';

  @override
  String get colDest => 'गंतव्य';

  @override
  String get colAuto => 'शुरू होने पर';

  @override
  String get colState => 'स्थिति';

  @override
  String get colTraffic => 'ट्रैफ़िक';

  @override
  String get stoppedLower => 'रुका हुआ';

  @override
  String get portBusy => 'स्थानीय पोर्ट व्यस्त';

  @override
  String get errorLower => 'त्रुटि';

  @override
  String cutSuffix(String time) {
    return ' · कटने में $time';
  }

  @override
  String get deleteTunnelTitle => 'टनल हटाएँ?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” अब नहीं सुनेगा।';
  }

  @override
  String get newTunnelTitle => 'नया टनल';

  @override
  String get editTunnelTitle => 'टनल संपादित करें';

  @override
  String get tunnelNameHint => 'घर का SSH';

  @override
  String get bindAddress => 'श्रवण पता';

  @override
  String get localPort => 'स्थानीय पोर्ट';

  @override
  String get bindHelp =>
      '127.0.0.1: केवल यह मशीन; 0.0.0.0: पूरा स्थानीय नेटवर्क।';

  @override
  String get destination => 'गंतव्य (नाम या पता)';

  @override
  String get listenAtStart => 'ऐप शुरू होने पर सुनें';

  @override
  String get nameDestRequired => 'नाम और गंतव्य आवश्यक हैं';

  @override
  String get portsBetween => 'पोर्ट 1 से 65535 के बीच';

  @override
  String get copyForSupport => 'सहायता के लिए कॉपी करें';

  @override
  String get logCopied => 'लॉग कॉपी हो गया';

  @override
  String get searchLabel => 'खोजें';

  @override
  String get searchHint => 'नाम, पता…';

  @override
  String get unnamed => '(बिना नाम)';

  @override
  String get unsavedChanges => 'बदलाव सहेजे नहीं गए';

  @override
  String get duplicateTip => 'होस्ट की प्रति बनाएँ (नाम के बाद #1, #2…)';

  @override
  String get deleteHostTip => 'होस्ट हटाएँ';

  @override
  String get newHostButton => '+ नया होस्ट';

  @override
  String importTip(String path) {
    return '$path से होस्ट आयात करता है';
  }

  @override
  String importButton(String path) {
    return '$path आयात करें';
  }

  @override
  String emptyHosts(String path) {
    return 'एक होस्ट जोड़ें, या अपना $path आयात करें।';
  }

  @override
  String get hostBase => 'होस्ट';

  @override
  String get deleteHostTitle => 'होस्ट हटाएँ?';

  @override
  String deleteHostBody(String name) {
    return '“$name” और उसके सहेजे गए गोपनीय डेटा हटा दिए जाएँगे।';
  }

  @override
  String importNotFound(String path) {
    return '$path नहीं मिला';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path से $n होस्ट आयात हुए',
      one: '$path से $n होस्ट आयात हुआ',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'नहीं';

  @override
  String get persistAuto => 'Auto (tmux, नहीं तो screen, नहीं तो zellij)';

  @override
  String get persistTitle => 'सर्वर पर स्थायी सेशन';

  @override
  String get sessionName => 'सेशन का नाम';

  @override
  String get persistHelpOff =>
      'स्थायी सेशन के साथ, कनेक्शन टूटने पर भी आपके प्रोग्राम सर्वर पर चलते रहते हैं और सेशन फिर शुरू किया जा सकता है: ऐप अपने आप दोबारा कनेक्ट होता है और आपको अपनी स्क्रीन वैसी ही मिलती है।';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'इस होस्ट का हर टर्मिनल सर्वर पर अपना अलग सेशन रखता है: “$name-1”, “$name-2”… (पहला खाली नंबर), जो न हो तो बनाया जाता है (शुरुआती कमांड केवल उसके बनने पर चलती है)। कनेक्शन टूटने पर: अपने आप दोबारा कनेक्ट, 4 मिनट में अधिकतम 8 प्रयास। बंद किया गया टर्मिनल अपना सेशन सर्वर पर छोड़ देता है: अगला टर्मिनल उसे फिर पा लेता है। $autoNoteसेशन बंद किए बिना बाहर निकलने के लिए: डिटैच करें (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d)।';
  }

  @override
  String get persistAutoNote =>
      'Auto सर्वर पर स्थापित पहला टूल लेता है; कोई न हो तो सामान्य शेल।';

  @override
  String fillIn(String fields) {
    return 'भरना बाकी: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'भरना बाकी (सहेजी गई सेटिंग): $fields';
  }

  @override
  String get openSavedTip =>
      'सहेजी गई सेटिंग के साथ टर्मिनल खोलता है; आपके बदलाव फ़ॉर्म में ही रहते हैं';

  @override
  String get openWithoutSave => 'बिना सहेजे टर्मिनल खोलें';

  @override
  String get openTerminal => 'टर्मिनल खोलें';

  @override
  String get newHostTitle => 'नया होस्ट';

  @override
  String get unsavedBanner => '● बदलाव सहेजे नहीं गए';

  @override
  String get cancelChangesTip =>
      'बदलाव रद्द करें: फ़ॉर्म सहेजी गई सेटिंग पर लौट आता है';

  @override
  String fillBeforeSave(String fields) {
    return 'सहेजने से पहले भरें: $fields';
  }

  @override
  String get displayName => 'दिखाया जाने वाला नाम';

  @override
  String get hostField => 'होस्ट (नाम या IPv4 / IPv6 पता)';

  @override
  String get userField => 'उपयोगकर्ता';

  @override
  String get authTitle => 'प्रमाणीकरण';

  @override
  String get authInherit => 'डिफ़ॉल्ट';

  @override
  String get authKey => 'SSH कुंजी';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir की कुंजियाँ';
  }

  @override
  String get privateKey => 'निजी कुंजी';

  @override
  String passphraseLabel(String store) {
    return 'पासफ़्रेज़ ($store में रखा जाता है; खाली: कुंजी में हो तो पूछा जाता है)';
  }

  @override
  String passwordLabel(String store) {
    return 'पासवर्ड ($store में रखा जाता है; खाली: हर कनेक्शन पर पूछा जाता है)';
  }

  @override
  String get noPublicKey => 'बगल में कोई सार्वजनिक कुंजी (.pub) नहीं';

  @override
  String get copyPublicKey => 'सार्वजनिक कुंजी कॉपी करें';

  @override
  String get publicKeyCopied => 'सार्वजनिक कुंजी कॉपी हो गई';

  @override
  String get generateKey => 'नई कुंजी बनाएँ';

  @override
  String inheritText(String value) {
    return 'डिफ़ॉल्ट प्रमाणीकरण, सेटिंग में तय: $value।';
  }

  @override
  String defaultAuthKey(String path) {
    return 'कुंजी $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir की मानक कुंजियाँ (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, फिर id_ecdsa, फिर id_rsa आज़माता है।';
  }

  @override
  String get fingerprintLabel => 'सर्वर का फ़िंगरप्रिंट:';

  @override
  String get fingerprintNone => 'पहले कनेक्शन पर सहेजा जाएगा';

  @override
  String fingerprintSeen(String date) {
    return '· $date को देखा गया';
  }

  @override
  String get forwardsTitle => 'इस होस्ट की फ़ॉरवर्डिंग (SSH सेशन में)';

  @override
  String get forwardsNone =>
      'कोई नहीं। स्थानीय (-L): इस मशीन का एक पोर्ट सर्वर को दिखने वाले पते तक; दूरस्थ (-R): सर्वर का एक पोर्ट इस मशीन तक।';

  @override
  String get startupCommand => 'शुरुआती कमांड';

  @override
  String get jumpHost => 'जंप होस्ट (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (सेकंड, 0: कोई नहीं)';

  @override
  String get themeAndFont => 'टर्मिनल की थीम और फ़ॉन्ट';

  @override
  String get themeNight => 'रात';

  @override
  String get themeLight => 'हल्की';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size पॉइंट';
  }

  @override
  String get fwdLocal => 'स्थानीय -L';

  @override
  String get fwdRemote => 'दूरस्थ -R';

  @override
  String get portHint => 'पोर्ट';

  @override
  String get destHostHint => 'गंतव्य होस्ट';

  @override
  String get hostOnlyProblem =>
      'केवल होस्ट: पोर्ट दाईं ओर के फ़ील्ड में जाता है';

  @override
  String get removeForward => 'फ़ॉरवर्डिंग हटाएँ';

  @override
  String get missName => 'दिखाया जाने वाला नाम';

  @override
  String get missHost => 'होस्ट';

  @override
  String get missPort => 'मान्य पोर्ट';

  @override
  String get missUser => 'उपयोगकर्ता';

  @override
  String get missKey => 'निजी कुंजी';

  @override
  String get missForwards => 'फ़ॉरवर्डिंग (पोर्ट 1 से 65535, गंतव्य होस्ट)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS खाता';

  @override
  String get apiTokenCreated => 'API टोकन (पोर्टल पर बनाया गया)';

  @override
  String get saveToken => 'टोकन सहेजें';

  @override
  String allowedPorts(String ports) {
    return 'अनुमत पोर्ट: $ports';
  }

  @override
  String get anonymousMode => 'अनाम मोड (केवल ssh, 2 मिनट के सेशन)';

  @override
  String get tokenRemoved => 'टोकन हटाया गया';

  @override
  String tokenSaved(String store) {
    return 'टोकन $store में सहेजा गया';
  }

  @override
  String get cardResolver => 'DNS रिज़ॉल्वर';

  @override
  String get resolverNote => 'गति पर सबसे ज़्यादा असर रिज़ॉल्वर का पड़ता है।';

  @override
  String get measuring => 'माप रहा है…';

  @override
  String get measureAll => 'सब मापें';

  @override
  String get enterResolverIp => 'रिज़ॉल्वर का IP पता लिखें, फिर Enter दबाएँ';

  @override
  String get invalidIp => 'अमान्य IP पता';

  @override
  String resolverUsed(String ip) {
    return 'रिज़ॉल्वर $ip उपयोग में';
  }

  @override
  String resolverSystem(String addr) {
    return 'सिस्टम ($addr)';
  }

  @override
  String get notFoundLower => 'नहीं मिला';

  @override
  String get resolverCustom => 'कस्टम';

  @override
  String get customHint => 'रिज़ॉल्वर का IP पता, फिर Enter';

  @override
  String get fasterResolver => 'एक तेज़ रिज़ॉल्वर';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best औसतन $ms ms में उत्तर देता है।\nजो आप उपयोग कर रहे हैं, वह $current $status।\n\nबदलने पर चालू सेशन फिर से खुलेगा।';
  }

  @override
  String get notMeasured => 'मापा नहीं गया है';

  @override
  String answersIn(int ms) {
    return '$ms ms में उत्तर देता है';
  }

  @override
  String get answersBadly => 'ठीक से उत्तर नहीं देता';

  @override
  String staySame(String name) {
    return '$name पर बने रहें';
  }

  @override
  String switchTo(String name) {
    return '$name पर जाएँ';
  }

  @override
  String systemNamed(String addr) {
    return 'सिस्टम ($addr)';
  }

  @override
  String get noReplyFilter => 'कोई उत्तर नहीं (टनल फ़िल्टर हो रहा है?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % खोए';
  }

  @override
  String get cardSshAuth => 'डिफ़ॉल्ट SSH प्रमाणीकरण';

  @override
  String get sshAuthNote =>
      '“डिफ़ॉल्ट” पर सेट होस्ट इसका उपयोग करते हैं (नए होस्ट का विकल्प)।';

  @override
  String get cardApplication => 'ऐप्लिकेशन';

  @override
  String get launchAtLogin => 'लॉग इन पर शुरू करें (विंडो छिपी, टनल सुनते हुए)';

  @override
  String get stayMenuBar => 'विंडो बंद करने पर मेन्यू बार में बने रहें';

  @override
  String get stayTray => 'विंडो बंद करने पर सूचना क्षेत्र में बने रहें';

  @override
  String get autoReconnect =>
      'कनेक्शन के दौरान सेशन टूटे तो अपने आप दोबारा कनेक्ट करें';

  @override
  String get notifyOnDrop => 'टनल या सेशन टूटने पर सूचना';

  @override
  String get cardAdvanced => 'उन्नत';

  @override
  String get parallel => 'समानांतर';

  @override
  String get maxRate => 'अधिकतम अनुरोध/से';

  @override
  String get closeAfter => 'इसके बाद सेशन बंद करें (बिना कनेक्शन के मिनट)';

  @override
  String get verboseLog => 'विस्तृत लॉग';

  @override
  String get advancedNote =>
      'प्रति सेकंड 400 अनुरोधों से ऊपर सार्वजनिक रिज़ॉल्वर सर्वर के पते की गति सीमित कर देते हैं। एन्कोडिंग तुरंत लागू होता है (सेशन फिर खुलता है); बाकी सेटिंग अगले सेशन से।';

  @override
  String get resolverSystemName => 'सिस्टम';

  @override
  String get copiedClipboard => 'क्लिपबोर्ड पर कॉपी हो गया';

  @override
  String get resume => 'फिर शुरू करें';

  @override
  String get reconnectPersistTip => 'दोबारा कनेक्ट करें और सेशन फिर पाएँ';

  @override
  String get reconnectTip => 'दोबारा कनेक्ट करें';

  @override
  String detachedTitle(String name) {
    return 'सेशन “$name” अलग किया गया';
  }

  @override
  String detachedBody(String host) {
    return 'यह $host पर चलता रहता है और जहाँ आपने छोड़ा था वहीं से फिर शुरू किया जा सकता है।';
  }

  @override
  String get resumeSession => 'सेशन फिर शुरू करें';

  @override
  String get statusConnectingDirect => 'सीधा कनेक्शन हो रहा है…';

  @override
  String get statusConnectingDns => 'DNS टनल से कनेक्ट हो रहा है…';

  @override
  String get statusViaDirect => 'सीधा SSH, DNS के बिना';

  @override
  String get statusViaDns => 'DNS टनल के ज़रिए';

  @override
  String statusFingerprint(String via) {
    return '$via · फ़िंगरप्रिंट सत्यापित';
  }

  @override
  String statusPersistent(String name) {
    return 'स्थायी सेशन “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'अनाम कनेक्शन $time में कट जाएगा';
  }

  @override
  String get statusEnded => 'सेशन समाप्त';

  @override
  String statusDetached(String name) {
    return 'सेशन “$name” अलग किया गया';
  }

  @override
  String get statusOnServer => 'यह सर्वर पर चलता रहता है';

  @override
  String get statusFailed => 'कनेक्शन विफल';

  @override
  String get closeSshTip => 'SSH सेशन बंद करें';

  @override
  String endSessionTitle(String name) {
    return 'सेशन “$name” समाप्त करें?';
  }

  @override
  String endSessionBody(String host) {
    return '$host पर इस सेशन में चल रहे प्रोग्राम रोक दिए जाएँगे।';
  }

  @override
  String get endSessionNotConnected =>
      'टैब कनेक्टेड नहीं है: इसके लिए एक कनेक्शन फिर खोला जाएगा (अगर सहेजे नहीं हैं तो पासवर्ड या पासफ़्रेज़ पूछा जाएगा)। यह विफल हो तो भी टैब बंद हो जाता है और सेशन सर्वर पर रह सकता है।';

  @override
  String get endButton => 'समाप्त करें';

  @override
  String get detachButton => 'अलग करें';

  @override
  String get detachTip =>
      'टैब रहता है; सेशन सर्वर पर चलता रहता है और फिर शुरू किया जा सकेगा';

  @override
  String endTip(String name) {
    return 'सर्वर पर सेशन “$name” रोकता है और टैब बंद करता है';
  }

  @override
  String get allTerminals => 'सभी टर्मिनल';

  @override
  String newTerminalTo(String host) {
    return '$host के लिए नया टर्मिनल';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH होस्ट में भरें: $fields';
  }

  @override
  String get newTerminal => 'नया टर्मिनल';

  @override
  String hostIncomplete(String host) {
    return '$host (पूरा करना बाकी)';
  }

  @override
  String get noHostMenu => 'कोई होस्ट नहीं: “SSH होस्ट” में जोड़ें';

  @override
  String get noSession => 'कोई SSH सेशन खुला नहीं';

  @override
  String get chooseHostDirect =>
      'एक होस्ट चुनें: सीधा SSH कनेक्शन, DNS टनल के बिना।';

  @override
  String get chooseHostDns => 'एक होस्ट चुनें: कनेक्शन DNS टनल से जाता है।';

  @override
  String get manageHosts => 'होस्ट प्रबंधित करें';

  @override
  String get prevTerminals => 'पिछले टर्मिनल';

  @override
  String get nextTerminals => 'अगले टर्मिनल';

  @override
  String get toAdd => 'पूरा करना बाकी';

  @override
  String sayDetachedHost(String name, String host) {
    return 'सेशन “$name” अलग किया गया: यह $host पर चलता रहता है और फिर शुरू किया जा सकेगा (फिर शुरू करें बटन)।';
  }

  @override
  String sayDetached(String name) {
    return 'सेशन “$name” अलग किया गया: यह सर्वर पर चलता रहता है और फिर शुरू किया जा सकेगा (फिर शुरू करें बटन)।';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS टनल से $host:$port से कनेक्ट हो रहा है…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH सेशन $seconds s में स्थापित हुआ';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'स्थायी सेशन “$name” ($tool): कनेक्शन टूटे तो यह सर्वर पर चलता रहता है और दोबारा कनेक्ट होने पर फिर शुरू होगा।';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit। सेशन “$name” सर्वर पर चलता रहता है: फिर शुरू करें उसे दोबारा खोलता है ($seconds s के लिए), आपका टोकन सीमा हटा देता है।';
  }

  @override
  String sayDisconnected(String name) {
    return 'डिस्कनेक्ट हुआ। सेशन “$name” सर्वर पर चलता रहता है और फिर शुरू किया जा सकेगा (फिर शुरू करें बटन)।';
  }

  @override
  String get sayConnectionLost => 'कनेक्शन टूट गया';

  @override
  String get sayEnded => 'सेशन समाप्त।';

  @override
  String sayAnonLimit(String limit) {
    return '$limit। असीमित कनेक्शन के लिए सेटिंग › VPN-over-DNS खाता में अपना टोकन डालें और “अनाम मोड” का चयन हटाएँ।';
  }

  @override
  String sayFailed(String error) {
    return 'विफल: $error';
  }

  @override
  String sayJump(String host) {
    return '$host के ज़रिए जंप…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port से सीधा कनेक्शन (DNS टनल के बिना)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'कुंजी नहीं मिली: $path';
  }

  @override
  String askPassword(String host) {
    return '$host का पासवर्ड';
  }

  @override
  String askPassphrase(String path) {
    return 'कुंजी $path का पासफ़्रेज़';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'कुंजी $path पढ़ी नहीं जा सकती: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host की कुंजी बदल गई है!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host से पहला कनेक्शन';
  }

  @override
  String get hostKeyChangedBody =>
      'प्रस्तुत कुंजी सहेजी गई कुंजी से अलग है। यह हमला (बीच में रोकना) या सर्वर का दोबारा इंस्टॉल हो सकता है।';

  @override
  String get hostKeyFirstBody =>
      'स्वीकार करने से पहले सर्वर की कुंजी का फ़िंगरप्रिंट जाँचें:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'सहेजा गया: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'स्थानीय फ़ॉरवर्डिंग 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'पोर्ट $port की दूरस्थ फ़ॉरवर्डिंग सर्वर ने अस्वीकार की';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'दूरस्थ फ़ॉरवर्डिंग: सर्वर का पोर्ट $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'फ़ॉरवर्डिंग $type $listen संभव नहीं: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries प्रयासों के बाद छोड़ दिया। सेशन “$name” सर्वर पर चलता रहता है और फिर शुरू किया जा सकेगा (फिर शुरू करें बटन)।';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay s में दोबारा कनेक्ट होगा (प्रयास $n/$total), सेशन सर्वर पर चलता रहता है और फिर शुरू होगा…';
  }

  @override
  String sayEnding(String name) {
    return 'सर्वर पर सेशन “$name” समाप्त किया जा रहा है…';
  }

  @override
  String sayEndingNew(String name) {
    return 'सर्वर पर सेशन “$name” समाप्त किया जा रहा है (नया कनेक्शन)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'सर्वर पर सेशन “$name” समाप्त करने के लिए एक कनेक्शन फिर खोला जाता है।';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host पर सेशन “$name” समाप्त नहीं किया जा सका ($error): टैब बंद है, पर वह सर्वर पर चलता रह सकता है (इस होस्ट से अगले कनेक्शन पर वह अलग किए गए रूप में फिर दिखेगा)।';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'दोबारा कनेक्ट करना रद्द। सेशन “$name” सर्वर पर चलता रहता है और फिर शुरू किया जा सकेगा (फिर शुरू करें बटन)।';
  }

  @override
  String sayResuming(String name) {
    return 'सेशन “$name” फिर शुरू हो रहा है…';
  }

  @override
  String get errTooManyJumps => 'बहुत ज़्यादा जंप (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'अनाम मोड में, सर्वर हर कनेक्शन को खुलने के $seconds s बाद काट देता है';
  }

  @override
  String logServiceError(String error) {
    return 'सेवा: $error';
  }

  @override
  String logStarting(int n) {
    return 'शुरुआत: शुरू होने पर $n टनल';
  }

  @override
  String logCannotStart(String error) {
    return 'सेवा शुरू नहीं की जा सकी: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'सेटिंग अस्वीकृत: $error';
  }

  @override
  String get logDirectOn =>
      'सीधा SSH: नए SSH कनेक्शन DNS टनल के बिना सीधे होस्ट तक जाते हैं';

  @override
  String get logDirectOff => 'DNS से SSH: नए SSH कनेक्शन DNS टनल से जाते हैं';

  @override
  String get logTransportChanged =>
      'रिज़ॉल्वर या एन्कोडिंग बदला: सेशन नई सेटिंग के साथ फिर खुलता है';

  @override
  String get errLocalPort => 'स्थानीय पोर्ट खोला नहीं जा सका';

  @override
  String logProbe(String encoding, String size) {
    return 'जाँच: $encoding $size चुना गया';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS सेशन खुल रहा है (रिज़ॉल्वर $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'अनाम सेशन $id खुला: केवल ssh, प्रति कनेक्शन $seconds s';
  }

  @override
  String logOpened(int id, String ports) {
    return 'सेशन $id खुला, अनुमत पोर्ट: $ports';
  }

  @override
  String get logClosedForChange =>
      'रिज़ॉल्वर या एन्कोडिंग बदलने के लिए सेशन बंद किया गया: फिर खुल रहा है';

  @override
  String logSessionFailed(String reason) {
    return 'सेशन विफल: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'सेशन बंद: $reason';
  }

  @override
  String get logAnonEnded =>
      'अनाम सेशन समाप्त: अधिकतम अवधि पूरी हुई। असीमित सेशन के लिए सेटिंग › VPN-over-DNS खाता में अपना टोकन डालें।';

  @override
  String get notifAnonEndedTitle => 'अनाम सेशन समाप्त';

  @override
  String get notifAnonEndedBody =>
      'अनाम सेशन की अधिकतम अवधि पूरी हुई। आपके टोकन (सेटिंग › VPN-over-DNS खाता) के साथ सेशन की कोई सीमा नहीं।';

  @override
  String get notifDnsFailed => 'DNS कनेक्शन संभव नहीं';

  @override
  String get notifDnsClosed => 'DNS सेशन बंद हुआ';

  @override
  String get logReconnecting => 'अपने आप दोबारा कनेक्ट हो रहा है…';

  @override
  String logServerMessage(String text) {
    return 'सर्वर का संदेश: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS सर्वर का संदेश';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'टनल “$name” $bind:$port पर सुन रहा है → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind पर सुनना संभव नहीं: $error';
  }

  @override
  String get notifTunnelDown => 'टनल उपलब्ध नहीं';

  @override
  String logStream(int stream, String target) {
    return 'स्ट्रीम $stream $target से जुड़ी';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target से कनेक्शन सर्वर ने अस्वीकार किया: $reason';
  }

  @override
  String get notifRefused => 'कनेक्शन अस्वीकृत';

  @override
  String logServiceStopped(String error) {
    return 'सेवा रुकी: $error';
  }

  @override
  String keyExists(String path) {
    return '$path पहले से मौजूद है: रखी गई (अधिलेखित नहीं)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen विफल रहा: $error';
  }

  @override
  String keyCreated(String path) {
    return 'कुंजी बनी: $path';
  }

  @override
  String logTray(String error) {
    return 'मेन्यू बार आइकन उपलब्ध नहीं: $error';
  }

  @override
  String get trayConnectedAnon => '● कनेक्टेड · अनाम';

  @override
  String trayConnectedSession(String id) {
    return '● कनेक्टेड · सेशन $id';
  }

  @override
  String get trayConnecting => '◌ कनेक्ट हो रहा है…';

  @override
  String get trayIdle => '○ निष्क्रिय';

  @override
  String trayQuota(String used, String limit) {
    return 'इस महीने का ट्रैफ़िक: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'कोई टनल नहीं';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · पोर्ट $port — $state';
  }

  @override
  String get trayOpenWindow => 'विंडो खोलें';

  @override
  String get trayQuit => 'VPN-over-DNS बंद करें';

  @override
  String get storeWindows => 'क्रेडेंशियल मैनेजर';

  @override
  String get storeMac => 'कीचेन';

  @override
  String get storeOther => 'सिस्टम कीरिंग';

  @override
  String get persistToolsAuto => 'tmux, screen या zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
