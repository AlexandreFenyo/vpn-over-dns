// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get tabTerminal => 'టెర్మినల్';

  @override
  String get tabHosts => 'SSH హోస్ట్‌లు';

  @override
  String get tabTunnels => 'టన్నెల్స్';

  @override
  String get tabSettings => 'సెట్టింగ్‌లు';

  @override
  String get tabLog => 'లాగ్';

  @override
  String get quotaReached => 'ఈ నెల కోటా పూర్తయింది';

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get save => 'సేవ్ చేయి';

  @override
  String get delete => 'తొలగించు';

  @override
  String get edit => 'సవరించు';

  @override
  String get paste => 'అతికించు';

  @override
  String get copy => 'కాపీ చేయి';

  @override
  String get close => 'మూసివేయి';

  @override
  String get ok => 'సరే';

  @override
  String get accept => 'అంగీకరించు';

  @override
  String get refuse => 'తిరస్కరించు';

  @override
  String get replaceKey => 'కీని భర్తీ చేయి';

  @override
  String get none => 'ఏదీ లేదు';

  @override
  String get requiredField => 'తప్పనిసరి';

  @override
  String get portRange => '1 నుండి 65535 వరకు పోర్ట్';

  @override
  String get add => '+ జోడించు';

  @override
  String get forget => 'మరచిపో';

  @override
  String get port => 'పోర్ట్';

  @override
  String get legendDown => 'స్వీకరణ';

  @override
  String get legendUp => 'పంపడం';

  @override
  String get stateConnected => 'కనెక్ట్ అయింది';

  @override
  String stateAnonPerConn(int seconds) {
    return 'అజ్ఞాతం · కనెక్షన్‌కు $seconds సె';
  }

  @override
  String stateAnonCut(String time) {
    return 'అజ్ఞాతం · $timeలో కట్ అవుతుంది';
  }

  @override
  String stateSession(String id, String duration) {
    return 'సెషన్ $id · $duration';
  }

  @override
  String get stateConnecting => 'కనెక్ట్ అవుతోంది…';

  @override
  String get stateProbing => 'రిజాల్వర్‌ను పరీక్షిస్తోంది';

  @override
  String get stateDirect => 'నేరుగా SSH';

  @override
  String get stateDirectSub => 'DNS టన్నెల్ లేకుండా · రూటెడ్ నెట్‌వర్క్';

  @override
  String get stateIdle => 'స్టాండ్‌బై';

  @override
  String get stateIdleSub => 'మొదటి కనెక్షన్ వద్ద సెషన్ తెరుచుకుంటుంది';

  @override
  String get connect => 'కనెక్ట్ చేయి';

  @override
  String get disconnect => 'డిస్‌కనెక్ట్ చేయి';

  @override
  String get directTipIdle =>
      'నెట్‌వర్క్ నేరుగా ఇంటర్నెట్‌కు రూట్ అయినప్పుడు: కొత్త SSH టెర్మినల్స్ DNS ద్వారా వెళ్లకుండా నేరుగా హోస్ట్‌లకు కనెక్ట్ అవుతాయి (చాలా వేగంగా). టన్నెల్స్ ట్యాబ్‌లోని టన్నెల్స్ ఎల్లప్పుడూ DNS ద్వారానే వెళ్తాయి.';

  @override
  String get directTipBusy =>
      'నేరుగా SSHకు మారడానికి ముందు DNS సెషన్‌ను డిస్‌కనెక్ట్ చేయండి';

  @override
  String get directLabel => 'నేరుగా SSH, DNS లేకుండా (రూటెడ్ నెట్‌వర్క్)';

  @override
  String get windowMinute => 'గత నిమిషం';

  @override
  String get windowHour => 'గత గంట';

  @override
  String get windowDay => 'గత రోజు';

  @override
  String get windowAll => 'ప్రారంభం నుండి';

  @override
  String get metricRtt => 'రౌండ్-ట్రిప్';

  @override
  String get metricLoss => 'నష్టాలు';

  @override
  String get metricQps => 'అభ్యర్థనలు/సె';

  @override
  String get metricInFlight => 'ప్రయాణంలో';

  @override
  String get metricEncoding => 'ఎన్‌కోడింగ్';

  @override
  String get metricResolver => 'రిజాల్వర్';

  @override
  String get systemLower => 'సిస్టమ్';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening వింటున్నాయి · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కనెక్షన్‌లు',
      one: '$n కనెక్షన్',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'వింటున్న టన్నెల్ ఏదీ లేదు';

  @override
  String get listeningLower => 'వింటోంది';

  @override
  String get quotaMonth => 'ఈ నెల ట్రాఫిక్';

  @override
  String get quotaNote =>
      'టన్నెల్‌లో స్వీకరణ + పంపడం · ప్రతి నెల 1న సున్నాకు రీసెట్ అవుతుంది';

  @override
  String get gaugeUnit => 'KBIT/S · స్వీకరణ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'వేగం: స్వీకరణ $down kbit/s, పంపడం $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'గరిష్ఠం $rate kbit/s';
  }

  @override
  String get appStopped => 'అప్లికేషన్ ఆగిపోయింది';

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
    return '$h గం $m నిమి';
  }

  @override
  String durM(int m) {
    return '$m నిమి';
  }

  @override
  String durS(int s) {
    return '$s సె';
  }

  @override
  String get encTitle => 'DNS ప్రతిస్పందనల ఎన్‌కోడింగ్';

  @override
  String get encIntro =>
      'సర్వర్ నుండి వచ్చే డేటా DNS ప్రతిస్పందనల్లో ప్రయాణిస్తుంది. ఎన్‌కోడింగ్ అది ఏ రూపంలో ఉండాలో నిర్ణయిస్తుంది. ప్రతి కనెక్షన్ వద్ద అప్లికేషన్ అత్యంత సమర్థవంతమైనదాని నుండి అత్యంత సహనశీలమైనదాని వరకు ప్రయత్నించి, మీ రిజాల్వర్ చెక్కుచెదరకుండా పంపే మొదటిదాన్ని ఉంచుకుంటుంది.';

  @override
  String get encRowRaw => 'ముడి బైట్‌లు: అత్యంత వేగవంతం';

  @override
  String get encRowB64 => 'base64, రిజాల్వర్ ముద్రించలేని బైట్‌లను పాడుచేస్తే';

  @override
  String get encRowAaaa => 'IPv6 చిరునామాలు, TXT ప్రతిస్పందనలను ఫిల్టర్ చేస్తే';

  @override
  String get encRowA =>
      'IPv4 చిరునామాలు: ఎక్కడైనా పనిచేస్తుంది, అత్యంత నెమ్మది';

  @override
  String get encType => 'రకం';

  @override
  String get encThroughputHead => 'వేగం. ';

  @override
  String get encThroughputBody =>
      'నిలువు వరుసలు ప్రతి ప్రతిస్పందనలోని ఉపయోగకరమైన డేటాను చూపిస్తాయి. డౌన్‌లోడ్ వేగం వాటికి దాదాపు అనులోమానుపాతంలో ఉంటుంది: అభ్యర్థనల సంఖ్య సమానమైతే, txt-raw అనేది a కంటే సుమారు 4,5 రెట్లు వేగంగా ఉంటుంది. అప్‌లోడ్ దిశ (ఒక్కో అభ్యర్థనకు 128 బైట్‌లు) ఎన్‌కోడింగ్‌పై ఆధారపడదు.';

  @override
  String get enc1232Head => '1232 లేదా 512. ';

  @override
  String get enc1232Body =>
      'మీ వరకు ఉన్న మార్గం అనుమతించే ప్రతిస్పందన పరిమాణం: EDNSతో 1232 బైట్‌లు, లేకపోతే 512 (వేగం సుమారు మూడో వంతు).';

  @override
  String get encForceHead => 'ఎన్‌కోడింగ్‌ను బలవంతంగా ఎంచుకోవడం ';

  @override
  String get encForceBody =>
      '(సెట్టింగ్‌లు › అధునాతన) “auto” తప్పుగా ఎంచుకుంటేనే ఉపయోగపడుతుంది. రిజాల్వర్‌కు మించిన ఎన్‌కోడింగ్ వల్ల నష్టాలు కలుగుతాయి, లేదా అసలు కనెక్షన్ ఉండదు.';

  @override
  String get encNoSession =>
      'సెషన్ తెరిచి లేదు: తదుపరి కనెక్షన్ వద్ద ఎన్‌కోడింగ్‌ను ఎంచుకుంటారు.';

  @override
  String get welcome => 'VPN-over-DNSకు స్వాగతం';

  @override
  String get welcomeSub =>
      'మిగతా మార్గాలు నిరోధించబడిన చోట మీ TCP కనెక్షన్‌లు DNS ద్వారా వెళ్తాయి.';

  @override
  String get cardAccount => 'నా ఖాతాతో';

  @override
  String get cardAccountText =>
      'అనుమతించిన మీ అన్ని పోర్ట్‌లు, సమయ పరిమితి లేకుండా. పోర్టల్‌లో టోకెన్‌ను సృష్టించి, ఇక్కడ అతికించండి.';

  @override
  String get cardAnon => 'అజ్ఞాత ట్రయల్';

  @override
  String get cardAnonText =>
      'ఖాతా లేకుండా: ssh (పోర్ట్ 22) మాత్రమే, 2 నిమిషాల తర్వాత సెషన్ కట్ అవుతుంది.';

  @override
  String get apiToken => 'API టోకెన్';

  @override
  String get noTokenYet =>
      'ఇంకా టోకెన్ లేదా? Googleతో https://www.vpnoverdns.com పోర్టల్‌కు సైన్ ఇన్ చేయండి.';

  @override
  String get openPortal => 'సైన్ ఇన్ చేయండి లేదా ఖాతాను సృష్టించండి';

  @override
  String get tokenRefusedTitle => 'టోకెన్ తిరస్కరించబడింది';

  @override
  String get tokenRefused =>
      'ఈ టోకెన్ ఇకపై చెల్లదు: అది తొలగించబడింది, లేదా మీ ఖాతా తొలగించబడింది. పోర్టల్‌లో కొత్త టోకెన్‌ను సృష్టించి సెట్టింగ్‌లు › VPN-over-DNS ఖాతాలో సేవ్ చేయండి, లేదా అనామక మోడ్‌కు మారండి.';

  @override
  String get anonInfo =>
      'అజ్ఞాత ట్రయల్ మీరు ఎంచుకున్న మెషీన్ పోర్ట్ 22కు 2 నిమిషాల సెషన్‌ను తెరుస్తుంది. ఉచిత ఖాతా ఈ పరిమితులను తొలగిస్తుంది.';

  @override
  String get pathTest => 'DNS మార్గ పరీక్ష';

  @override
  String get inProgress => 'కొనసాగుతోంది…';

  @override
  String testResult(String resolver, int ms) {
    return 'రిజాల్వర్ $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ప్రతిస్పందన లేదు';

  @override
  String get testingText =>
      'మీ రిజాల్వర్ ద్వారా VPN-over-DNS సర్వర్‌కు కొన్ని అభ్యర్థనలు…';

  @override
  String get testOkText => 'సర్వర్ మీ రిజాల్వర్ ద్వారా ప్రతిస్పందిస్తోంది.';

  @override
  String get testFailText =>
      'మీ రిజాల్వర్ టన్నెల్ అభ్యర్థనలను ఫార్వర్డ్ చేయడం లేదు: సెట్టింగ్‌లలో మరొకదాన్ని ఎంచుకోండి.';

  @override
  String get continueButton => 'కొనసాగించు';

  @override
  String get tokenInvalid =>
      'టోకెన్ చెల్లదు: అది vod3_తో మొదలై పోర్టల్ నుండి వస్తుంది';

  @override
  String get permanentTunnels => 'శాశ్వత టన్నెల్స్';

  @override
  String get tunnelsIntro =>
      '“ప్రారంభంలో” టన్నెల్స్ అప్లికేషన్ ప్రారంభమైన వెంటనే వినడం మొదలుపెడతాయి. DNS సెషన్ మొదటి స్థానిక కనెక్షన్ వద్ద మాత్రమే తెరుచుకుంటుంది, కనెక్షన్ లేకుండా కొన్ని నిమిషాల తర్వాత మూసుకుంటుంది.';

  @override
  String get newTunnelButton => '+ కొత్త టన్నెల్';

  @override
  String get noTunnelExample =>
      'టన్నెల్ లేదు. ఉదాహరణ: స్థానిక పోర్ట్ 2222 నుండి mon-serveur.example.com:22కు.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: మీ ఖాతా $ports పోర్ట్‌లను మాత్రమే అనుమతిస్తుంది (పోర్ట్ $port తిరస్కరించబడుతుంది). పోర్ట్‌లను పోర్టల్‌లో సెట్ చేస్తారు.';
  }

  @override
  String get colName => 'పేరు';

  @override
  String get colLocal => 'స్థానికంగా వినడం';

  @override
  String get colDest => 'గమ్యం';

  @override
  String get colAuto => 'ప్రారంభంలో';

  @override
  String get colState => 'స్థితి';

  @override
  String get colTraffic => 'ట్రాఫిక్';

  @override
  String get stoppedLower => 'ఆగిపోయింది';

  @override
  String get portBusy => 'స్థానిక పోర్ట్ వాడుకలో ఉంది';

  @override
  String get errorLower => 'లోపం';

  @override
  String cutSuffix(String time) {
    return ' · $timeలో కట్ అవుతుంది';
  }

  @override
  String get deleteTunnelTitle => 'టన్నెల్‌ను తొలగించాలా?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” ఇక వినదు.';
  }

  @override
  String get newTunnelTitle => 'కొత్త టన్నెల్';

  @override
  String get editTunnelTitle => 'టన్నెల్‌ను సవరించు';

  @override
  String get tunnelNameHint => 'ఇంటి SSH';

  @override
  String get bindAddress => 'వినే చిరునామా';

  @override
  String get localPort => 'స్థానిక పోర్ట్';

  @override
  String get bindHelp =>
      '127.0.0.1: ఈ మెషీన్ మాత్రమే; 0.0.0.0: మొత్తం స్థానిక నెట్‌వర్క్.';

  @override
  String get destination => 'గమ్యం (పేరు లేదా చిరునామా)';

  @override
  String get listenAtStart => 'అప్లికేషన్ ప్రారంభమైనప్పుడు వినాలి';

  @override
  String get nameDestRequired => 'పేరు, గమ్యం తప్పనిసరి';

  @override
  String get portsBetween => '1 నుండి 65535 మధ్య పోర్ట్‌లు';

  @override
  String get copyForSupport => 'సపోర్ట్ కోసం కాపీ చేయి';

  @override
  String get logCopied => 'లాగ్ కాపీ అయింది';

  @override
  String get searchLabel => 'వెతుకు';

  @override
  String get searchHint => 'పేరు, చిరునామా…';

  @override
  String get unnamed => '(పేరు లేదు)';

  @override
  String get unsavedChanges => 'సేవ్ చేయని మార్పులు';

  @override
  String get duplicateTip => 'హోస్ట్‌ను నకలు చేయి (పేరు తర్వాత #1, #2…)';

  @override
  String get deleteHostTip => 'హోస్ట్‌ను తొలగించు';

  @override
  String get newHostButton => '+ కొత్త హోస్ట్';

  @override
  String importTip(String path) {
    return '$path నుండి హోస్ట్‌లను దిగుమతి చేస్తుంది';
  }

  @override
  String importButton(String path) {
    return '$path దిగుమతి చేయి';
  }

  @override
  String emptyHosts(String path) {
    return 'హోస్ట్‌ను జోడించండి, లేదా మీ $pathను దిగుమతి చేయండి.';
  }

  @override
  String get hostBase => 'హోస్ట్';

  @override
  String get deleteHostTitle => 'హోస్ట్‌ను తొలగించాలా?';

  @override
  String deleteHostBody(String name) {
    return '“$name” మరియు దాని సేవ్ చేసిన రహస్యాలు తొలగించబడతాయి.';
  }

  @override
  String importNotFound(String path) {
    return '$path కనుగొనబడలేదు';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path నుండి $n హోస్ట్‌లు దిగుమతి అయ్యాయి',
      one: '$path నుండి $n హోస్ట్ దిగుమతి అయింది',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'కాదు';

  @override
  String get persistAuto => 'ఆటో (tmux, లేకపోతే screen, లేకపోతే zellij)';

  @override
  String get persistTitle => 'సర్వర్‌లో శాశ్వత సెషన్';

  @override
  String get sessionName => 'సెషన్ పేరు';

  @override
  String get persistHelpOff =>
      'శాశ్వత సెషన్‌తో, కనెక్షన్ తెగిపోయినా మీ ప్రోగ్రామ్‌లు సర్వర్‌లో కొనసాగుతాయి, సెషన్‌ను తిరిగి కొనసాగించవచ్చు: అప్లికేషన్ తనంతట తానే మళ్లీ కనెక్ట్ అవుతుంది, మీ స్క్రీన్ మీకు తిరిగి కనిపిస్తుంది.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'ఈ హోస్ట్‌కు ఉన్న ప్రతి టెర్మినల్‌కు సర్వర్‌లో దాని స్వంత సెషన్ ఉంటుంది: “$name-1”, “$name-2”… (మొదటి ఖాళీ సంఖ్య), అది లేకపోతే సృష్టించబడుతుంది (ప్రారంభ కమాండ్ సృష్టి సమయంలో మాత్రమే నడుస్తుంది). కనెక్షన్ తెగితే: ఆటోమేటిక్ రీకనెక్షన్, 4 నిమిషాల్లో గరిష్ఠంగా 8 ప్రయత్నాలు. మూసివేసిన టెర్మినల్ తన సెషన్‌ను సర్వర్‌లో వదిలివేస్తుంది: తదుపరి టెర్మినల్ దాన్ని కనుగొంటుంది. $autoNoteసెషన్‌ను మూసివేయకుండా బయటకు రావడానికి: డిటాచ్ చేయండి (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'ఆటో సర్వర్‌లో ఇన్‌స్టాల్ అయిన మొదటి సాధనాన్ని తీసుకుంటుంది; ఏదీ లేకపోతే సాధారణ షెల్‌ను.';

  @override
  String fillIn(String fields) {
    return 'నింపాలి: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'నింపాలి (సేవ్ చేసిన సెట్టింగ్‌లు): $fields';
  }

  @override
  String get openSavedTip =>
      'సేవ్ చేసిన సెట్టింగ్‌లతో టెర్మినల్‌ను తెరుస్తుంది; మీ మార్పులు ఫారమ్‌లోనే ఉంటాయి';

  @override
  String get openWithoutSave => 'సేవ్ చేయకుండా టెర్మినల్ తెరువు';

  @override
  String get openTerminal => 'టెర్మినల్ తెరువు';

  @override
  String get newHostTitle => 'కొత్త హోస్ట్';

  @override
  String get unsavedBanner => '● సేవ్ చేయని మార్పులు';

  @override
  String get cancelChangesTip =>
      'మార్పులను రద్దు చేయి: ఫారమ్ సేవ్ చేసిన సెట్టింగ్‌లకు తిరిగి వెళ్తుంది';

  @override
  String fillBeforeSave(String fields) {
    return 'సేవ్ చేసే ముందు నింపాలి: $fields';
  }

  @override
  String get displayName => 'ప్రదర్శన పేరు';

  @override
  String get hostField => 'హోస్ట్ (పేరు లేదా IPv4 / IPv6 చిరునామా)';

  @override
  String get userField => 'వినియోగదారు';

  @override
  String get authTitle => 'ప్రమాణీకరణ';

  @override
  String get authInherit => 'డిఫాల్ట్';

  @override
  String get authKey => 'SSH కీ';

  @override
  String get authPassword => 'పాస్‌వర్డ్';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir లోని కీలు';
  }

  @override
  String get privateKey => 'ప్రైవేట్ కీ';

  @override
  String passphraseLabel(String store) {
    return 'పాస్‌ఫ్రేజ్ ($storeలో ఉంచబడుతుంది; ఖాళీ: కీకి ఉంటే అడుగుతుంది)';
  }

  @override
  String passwordLabel(String store) {
    return 'పాస్‌వర్డ్ ($storeలో ఉంచబడుతుంది; ఖాళీ: ప్రతి కనెక్షన్‌కు అడుగుతుంది)';
  }

  @override
  String get noPublicKey => 'పక్కన పబ్లిక్ కీ (.pub) లేదు';

  @override
  String get copyPublicKey => 'పబ్లిక్ కీని కాపీ చేయి';

  @override
  String get publicKeyCopied => 'పబ్లిక్ కీ కాపీ అయింది';

  @override
  String get generateKey => 'కొత్త కీని రూపొందించు';

  @override
  String inheritText(String value) {
    return 'సెట్టింగ్‌లలో నిర్ణయించిన డిఫాల్ట్ ప్రమాణీకరణ: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'కీ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir లోని ప్రామాణిక కీలు (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, తర్వాత id_ecdsa, ఆ తర్వాత id_rsa ప్రయత్నిస్తుంది.';
  }

  @override
  String get fingerprintLabel => 'సర్వర్ ఫింగర్‌ప్రింట్:';

  @override
  String get fingerprintNone => 'మొదటి కనెక్షన్ వద్ద నమోదు అవుతుంది';

  @override
  String fingerprintSeen(String date) {
    return '· $date న చూడబడింది';
  }

  @override
  String get forwardsTitle => 'ఈ హోస్ట్ ఫార్వార్డింగ్‌లు (SSH సెషన్‌లో)';

  @override
  String get forwardsNone =>
      'ఏదీ లేదు. స్థానిక (-L): ఈ మెషీన్‌లోని పోర్ట్ నుండి సర్వర్‌కు కనిపించే చిరునామాకు; రిమోట్ (-R): సర్వర్‌లోని పోర్ట్ నుండి ఈ మెషీన్‌కు.';

  @override
  String get startupCommand => 'ప్రారంభ కమాండ్';

  @override
  String get jumpHost => 'జంప్ హోస్ట్ (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (సెకన్లు, 0: లేదు)';

  @override
  String get themeAndFont => 'టెర్మినల్ థీమ్ మరియు ఫాంట్';

  @override
  String get themeNight => 'రాత్రి';

  @override
  String get themeLight => 'లైట్';

  @override
  String themeOption(String theme, int size) {
    return '$theme · పరిమాణం $size pt';
  }

  @override
  String get fwdLocal => 'స్థానిక -L';

  @override
  String get fwdRemote => 'రిమోట్ -R';

  @override
  String get portHint => 'పోర్ట్';

  @override
  String get destHostHint => 'గమ్య హోస్ట్';

  @override
  String get hostOnlyProblem =>
      'హోస్ట్ మాత్రమే: పోర్ట్‌ను కుడివైపు ఖాళీలో రాయండి';

  @override
  String get removeForward => 'ఫార్వార్డింగ్‌ను తొలగించు';

  @override
  String get missName => 'ప్రదర్శన పేరు';

  @override
  String get missHost => 'హోస్ట్';

  @override
  String get missPort => 'చెల్లుబాటు అయ్యే పోర్ట్';

  @override
  String get missUser => 'వినియోగదారు';

  @override
  String get missKey => 'ప్రైవేట్ కీ';

  @override
  String get missForwards =>
      'ఫార్వార్డింగ్‌లు (1 నుండి 65535 వరకు పోర్ట్‌లు, గమ్య హోస్ట్)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS ఖాతా';

  @override
  String get apiTokenCreated => 'API టోకెన్ (పోర్టల్‌లో సృష్టించబడింది)';

  @override
  String get saveToken => 'టోకెన్‌ను సేవ్ చేయి';

  @override
  String allowedPorts(String ports) {
    return 'అనుమతించిన పోర్ట్‌లు: $ports';
  }

  @override
  String get anonymousMode => 'అజ్ఞాత మోడ్ (ssh మాత్రమే, 2 నిమిషాల సెషన్‌లు)';

  @override
  String get tokenRemoved => 'టోకెన్ తొలగించబడింది';

  @override
  String tokenSaved(String store) {
    return 'టోకెన్ $storeలో సేవ్ అయింది';
  }

  @override
  String get cardResolver => 'DNS రిజాల్వర్';

  @override
  String get resolverNote => 'వేగంపై ఎక్కువ ప్రభావం రిజాల్వర్‌దే.';

  @override
  String get measuring => 'కొలుస్తోంది…';

  @override
  String get measureAll => 'అన్నీ కొలువు';

  @override
  String get enterResolverIp =>
      'రిజాల్వర్ IP చిరునామాను నమోదు చేసి, Enter నొక్కండి';

  @override
  String get invalidIp => 'IP చిరునామా చెల్లదు';

  @override
  String resolverUsed(String ip) {
    return 'రిజాల్వర్ $ip వాడుతున్నారు';
  }

  @override
  String resolverSystem(String addr) {
    return 'సిస్టమ్ ($addr)';
  }

  @override
  String get notFoundLower => 'కనుగొనబడలేదు';

  @override
  String get resolverCustom => 'అనుకూలం';

  @override
  String get customHint => 'రిజాల్వర్ IP చిరునామా, తర్వాత Enter';

  @override
  String get fasterResolver => 'మరింత వేగవంతమైన రిజాల్వర్';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best సగటున $ms ms లో ప్రతిస్పందిస్తుంది.\nమీరు వాడుతున్నది, $current, $status.\n\nమార్చడం వల్ల ప్రస్తుత సెషన్ మళ్లీ తెరుచుకుంటుంది.';
  }

  @override
  String get notMeasured => 'కొలవబడలేదు';

  @override
  String answersIn(int ms) {
    return '$ms ms లో ప్రతిస్పందిస్తుంది';
  }

  @override
  String get answersBadly => 'సరిగ్గా ప్రతిస్పందించడం లేదు';

  @override
  String staySame(String name) {
    return '$name పైనే ఉండు';
  }

  @override
  String switchTo(String name) {
    return '$nameకు మారు';
  }

  @override
  String systemNamed(String addr) {
    return 'సిస్టమ్ ($addr)';
  }

  @override
  String get noReplyFilter =>
      'ప్రతిస్పందన లేదు (టన్నెల్‌ను ఫిల్టర్ చేస్తున్నారా?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % నష్టం';
  }

  @override
  String get cardSshAuth => 'డిఫాల్ట్ SSH ప్రమాణీకరణ';

  @override
  String get sshAuthNote =>
      '“డిఫాల్ట్”కు సెట్ చేసిన హోస్ట్‌లు వాడతాయి (కొత్త హోస్ట్‌ల ఎంపిక).';

  @override
  String get cardApplication => 'అప్లికేషన్';

  @override
  String get launchAtLogin =>
      'లాగిన్ వద్ద ప్రారంభించు (విండో దాచబడి, టన్నెల్స్ వింటూ)';

  @override
  String get stayMenuBar => 'విండో మూసివేసినప్పుడు మెనూ బార్‌లో ఉండు';

  @override
  String get stayTray => 'విండో మూసివేసినప్పుడు నోటిఫికేషన్ ప్రాంతంలో ఉండు';

  @override
  String get autoReconnect =>
      'కనెక్షన్ సమయంలో సెషన్ తెగిపోతే ఆటోమేటిక్‌గా మళ్లీ కనెక్ట్ అవ్వు';

  @override
  String get notifyOnDrop => 'టన్నెల్ లేదా సెషన్ తెగిపోతే నోటిఫికేషన్';

  @override
  String get cardAdvanced => 'అధునాతన';

  @override
  String get parallel => 'సమాంతరంగా';

  @override
  String get maxRate => 'గరిష్ఠ అభ్యర్థనలు/సె';

  @override
  String get closeAfter => 'సెషన్‌ను మూసివేయి (కనెక్షన్ లేని నిమిషాల తర్వాత)';

  @override
  String get verboseLog => 'వివరణాత్మక లాగ్';

  @override
  String get advancedNote =>
      'సెకనుకు 400 అభ్యర్థనలు దాటితే, పబ్లిక్ రిజాల్వర్లు సర్వర్ చిరునామాను నియంత్రిస్తాయి. ఎన్‌కోడింగ్ వెంటనే వర్తిస్తుంది (సెషన్ మళ్లీ తెరుచుకుంటుంది); ఇతర సెట్టింగ్‌లు తదుపరి సెషన్‌లో వర్తిస్తాయి.';

  @override
  String get resolverSystemName => 'సిస్టమ్';

  @override
  String get copiedClipboard => 'క్లిప్‌బోర్డ్‌కు కాపీ అయింది';

  @override
  String get resume => 'కొనసాగించు';

  @override
  String get reconnectPersistTip => 'మళ్లీ కనెక్ట్ అయి సెషన్‌ను తిరిగి పొందు';

  @override
  String get reconnectTip => 'మళ్లీ కనెక్ట్ అవ్వు';

  @override
  String detachedTitle(String name) {
    return 'సెషన్ “$name” డిటాచ్ అయింది';
  }

  @override
  String detachedBody(String host) {
    return 'ఇది $hostలో కొనసాగుతోంది, మీరు వదిలిన చోటి నుండి తిరిగి కొనసాగించవచ్చు.';
  }

  @override
  String get resumeSession => 'సెషన్‌ను కొనసాగించు';

  @override
  String get statusConnectingDirect => 'నేరుగా కనెక్ట్ అవుతోంది…';

  @override
  String get statusConnectingDns => 'DNS టన్నెల్ ద్వారా కనెక్ట్ అవుతోంది…';

  @override
  String get statusViaDirect => 'నేరుగా SSH, DNS లేకుండా';

  @override
  String get statusViaDns => 'DNS టన్నెల్ ద్వారా';

  @override
  String statusFingerprint(String via) {
    return '$via · ఫింగర్‌ప్రింట్ ధృవీకరించబడింది';
  }

  @override
  String statusPersistent(String name) {
    return 'శాశ్వత సెషన్ “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'అజ్ఞాత కనెక్షన్ $timeలో కట్ అవుతుంది';
  }

  @override
  String get statusEnded => 'సెషన్ ముగిసింది';

  @override
  String statusDetached(String name) {
    return 'సెషన్ “$name” డిటాచ్ అయింది';
  }

  @override
  String get statusOnServer => 'ఇది సర్వర్‌లో కొనసాగుతోంది';

  @override
  String get statusFailed => 'కనెక్షన్ విఫలమైంది';

  @override
  String get closeSshTip => 'SSH సెషన్‌ను మూసివేయి';

  @override
  String endSessionTitle(String name) {
    return 'సెషన్ “$name”ను ముగించాలా?';
  }

  @override
  String endSessionBody(String host) {
    return '$hostలో ఈ సెషన్‌లో నడుస్తున్న ప్రోగ్రామ్‌లు ఆపివేయబడతాయి.';
  }

  @override
  String get endSessionNotConnected =>
      'ట్యాబ్ కనెక్ట్ కాలేదు: దీని కోసం కనెక్షన్ మళ్లీ తెరవబడుతుంది (పాస్‌వర్డ్ లేదా పాస్‌ఫ్రేజ్ సేవ్ చేయకపోతే అడుగుతుంది). విఫలమైతే, ట్యాబ్ ఎలాగైనా మూసివేయబడుతుంది, సెషన్ సర్వర్‌లో ఉండిపోవచ్చు.';

  @override
  String get endButton => 'ముగించు';

  @override
  String get detachButton => 'డిటాచ్ చేయి';

  @override
  String get detachTip =>
      'ట్యాబ్ ఉంటుంది; సెషన్ సర్వర్‌లో కొనసాగుతుంది, తిరిగి కొనసాగించవచ్చు';

  @override
  String endTip(String name) {
    return 'సర్వర్‌లో సెషన్ “$name”ను ఆపి, ట్యాబ్‌ను మూసివేస్తుంది';
  }

  @override
  String get allTerminals => 'అన్ని టెర్మినల్స్';

  @override
  String newTerminalTo(String host) {
    return '$hostకు కొత్త టెర్మినల్';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH హోస్ట్‌లలో నింపాలి: $fields';
  }

  @override
  String get newTerminal => 'కొత్త టెర్మినల్';

  @override
  String hostIncomplete(String host) {
    return '$host (పూర్తి చేయాలి)';
  }

  @override
  String get noHostMenu => 'హోస్ట్ లేదు: “SSH హోస్ట్‌లు”లో జోడించండి';

  @override
  String get noSession => 'SSH సెషన్ తెరిచి లేదు';

  @override
  String get chooseHostDirect =>
      'హోస్ట్‌ను ఎంచుకోండి: DNS టన్నెల్ లేకుండా నేరుగా SSH కనెక్షన్.';

  @override
  String get chooseHostDns =>
      'హోస్ట్‌ను ఎంచుకోండి: కనెక్షన్ DNS టన్నెల్ ద్వారా వెళ్తుంది.';

  @override
  String get manageHosts => 'హోస్ట్‌లను నిర్వహించు';

  @override
  String get prevTerminals => 'మునుపటి టెర్మినల్స్';

  @override
  String get nextTerminals => 'తదుపరి టెర్మినల్స్';

  @override
  String get toAdd => 'పూర్తి చేయాలి';

  @override
  String sayDetachedHost(String name, String host) {
    return 'సెషన్ “$name” డిటాచ్ అయింది: ఇది $hostలో కొనసాగుతోంది, తిరిగి కొనసాగించవచ్చు (కొనసాగించు బటన్).';
  }

  @override
  String sayDetached(String name) {
    return 'సెషన్ “$name” డిటాచ్ అయింది: ఇది సర్వర్‌లో కొనసాగుతోంది, తిరిగి కొనసాగించవచ్చు (కొనసాగించు బటన్).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS టన్నెల్ ద్వారా $host:$portకు కనెక్ట్ అవుతోంది…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH సెషన్ $seconds సెలో ఏర్పడింది';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'శాశ్వత సెషన్ “$name” ($tool): కనెక్షన్ తెగితే, అది సర్వర్‌లో కొనసాగుతుంది, మళ్లీ కనెక్ట్ అయినప్పుడు తిరిగి కొనసాగుతుంది.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. సెషన్ “$name” సర్వర్‌లో కొనసాగుతోంది: కొనసాగించు దాన్ని మళ్లీ తెరుస్తుంది ($seconds సెకన్ల కోసం), మీ టోకెన్ పరిమితిని తొలగిస్తుంది.';
  }

  @override
  String sayDisconnected(String name) {
    return 'డిస్‌కనెక్ట్ అయింది. సెషన్ “$name” సర్వర్‌లో కొనసాగుతోంది, తిరిగి కొనసాగించవచ్చు (కొనసాగించు బటన్).';
  }

  @override
  String get sayConnectionLost => 'కనెక్షన్ తెగిపోయింది';

  @override
  String get sayEnded => 'సెషన్ ముగిసింది.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. పరిమితి లేని కనెక్షన్‌ల కోసం, సెట్టింగ్‌లు › VPN-over-DNS ఖాతాలో మీ టోకెన్‌ను నమోదు చేసి, “అజ్ఞాత మోడ్” ఎంపికను తీసివేయండి.';
  }

  @override
  String sayFailed(String error) {
    return 'విఫలమైంది: $error';
  }

  @override
  String sayJump(String host) {
    return '$host ద్వారా జంప్…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$portకు నేరుగా కనెక్ట్ అవుతోంది (DNS టన్నెల్ లేకుండా)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'కీ కనుగొనబడలేదు: $path';
  }

  @override
  String askPassword(String host) {
    return '$host పాస్‌వర్డ్';
  }

  @override
  String askPassphrase(String path) {
    return 'కీ $path పాస్‌ఫ్రేజ్';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'కీ $path చదవలేము: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host కీ మారింది!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$hostకు మొదటి కనెక్షన్';
  }

  @override
  String get hostKeyChangedBody =>
      'అందించిన కీ నమోదు చేసినదానికి భిన్నంగా ఉంది. ఇది దాడి (అడ్డగింత) కావచ్చు లేదా సర్వర్ తిరిగి ఇన్‌స్టాల్ చేయబడి ఉండవచ్చు.';

  @override
  String get hostKeyFirstBody =>
      'అంగీకరించే ముందు సర్వర్ కీ ఫింగర్‌ప్రింట్‌ను తనిఖీ చేయండి:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'నమోదైనది: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'స్థానిక ఫార్వార్డింగ్ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'పోర్ట్ $port రిమోట్ ఫార్వార్డింగ్‌ను సర్వర్ తిరస్కరించింది';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'సర్వర్ పోర్ట్ $listen రిమోట్ ఫార్వార్డింగ్ → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'ఫార్వార్డింగ్ $type $listen సాధ్యం కాలేదు: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries ప్రయత్నాల తర్వాత విరమించింది. సెషన్ “$name” సర్వర్‌లో కొనసాగుతోంది, తిరిగి కొనసాగించవచ్చు (కొనసాగించు బటన్).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay సెలో మళ్లీ కనెక్ట్ అవుతుంది (ప్రయత్నం $n/$total), సెషన్ సర్వర్‌లో కొనసాగుతోంది, తిరిగి కొనసాగుతుంది…';
  }

  @override
  String sayEnding(String name) {
    return 'సర్వర్‌లో సెషన్ “$name”ను ముగిస్తోంది…';
  }

  @override
  String sayEndingNew(String name) {
    return 'సర్వర్‌లో సెషన్ “$name”ను ముగిస్తోంది (కొత్త కనెక్షన్)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'సర్వర్‌లో సెషన్ “$name”ను ముగించడానికి, కనెక్షన్ మళ్లీ తెరవబడింది.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$hostలో సెషన్ “$name”ను ముగించలేకపోయింది ($error): ట్యాబ్ మూసివేయబడింది, కానీ అది సర్వర్‌లో కొనసాగుతూ ఉండవచ్చు (ఈ హోస్ట్‌కు తదుపరి కనెక్షన్ వద్ద డిటాచ్ అయినదిగా మళ్లీ కనిపిస్తుంది).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'రీకనెక్షన్ రద్దు చేయబడింది. సెషన్ “$name” సర్వర్‌లో కొనసాగుతోంది, తిరిగి కొనసాగించవచ్చు (కొనసాగించు బటన్).';
  }

  @override
  String sayResuming(String name) {
    return 'సెషన్ “$name”ను కొనసాగిస్తోంది…';
  }

  @override
  String get errTooManyJumps => 'చాలా ఎక్కువ జంప్‌లు (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'అజ్ఞాత మోడ్‌లో, సర్వర్ ప్రతి కనెక్షన్‌ను తెరిచిన $seconds సె తర్వాత కట్ చేస్తుంది';
  }

  @override
  String logServiceError(String error) {
    return 'సేవ: $error';
  }

  @override
  String logStarting(int n) {
    return 'ప్రారంభం: ప్రారంభంలో $n టన్నెల్(లు)';
  }

  @override
  String logCannotStart(String error) {
    return 'సేవను ప్రారంభించలేకపోయింది: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'సెట్టింగ్‌లు తిరస్కరించబడ్డాయి: $error';
  }

  @override
  String get logDirectOn =>
      'నేరుగా SSH: కొత్త SSH కనెక్షన్‌లు DNS టన్నెల్ లేకుండా నేరుగా హోస్ట్‌లకు వెళ్తాయి';

  @override
  String get logDirectOff =>
      'DNS ద్వారా SSH: కొత్త SSH కనెక్షన్‌లు DNS టన్నెల్ ద్వారా వెళ్తాయి';

  @override
  String get logTransportChanged =>
      'రిజాల్వర్ లేదా ఎన్‌కోడింగ్ మారింది: సెషన్ కొత్త సెట్టింగ్‌తో మళ్లీ తెరవబడింది';

  @override
  String get errLocalPort => 'స్థానిక పోర్ట్‌ను తెరవలేకపోయింది';

  @override
  String logProbe(String encoding, String size) {
    return 'పరీక్ష: $encoding $size ఎంచుకోబడింది';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS సెషన్‌ను తెరుస్తోంది (రిజాల్వర్ $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'అజ్ఞాత సెషన్ $id తెరవబడింది: ssh మాత్రమే, కనెక్షన్‌కు $seconds సె';
  }

  @override
  String logOpened(int id, String ports) {
    return 'సెషన్ $id తెరవబడింది, అనుమతించిన పోర్ట్‌లు: $ports';
  }

  @override
  String get logClosedForChange =>
      'రిజాల్వర్ లేదా ఎన్‌కోడింగ్ మార్చడానికి సెషన్ మూసివేయబడింది: మళ్లీ తెరుస్తోంది';

  @override
  String logSessionFailed(String reason) {
    return 'సెషన్ విఫలమైంది: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'సెషన్ మూసివేయబడింది: $reason';
  }

  @override
  String get logAnonEnded =>
      'అజ్ఞాత సెషన్ ముగిసింది: గరిష్ఠ వ్యవధి చేరుకుంది. పరిమితి లేని సెషన్‌ల కోసం సెట్టింగ్‌లు › VPN-over-DNS ఖాతాలో మీ టోకెన్‌ను నమోదు చేయండి.';

  @override
  String get notifAnonEndedTitle => 'అజ్ఞాత సెషన్ ముగిసింది';

  @override
  String get notifAnonEndedBody =>
      'అజ్ఞాత సెషన్ గరిష్ఠ వ్యవధి చేరుకుంది. మీ టోకెన్‌తో (సెట్టింగ్‌లు › VPN-over-DNS ఖాతా), సెషన్‌లకు పరిమితి ఉండదు.';

  @override
  String get notifDnsFailed => 'DNS కనెక్షన్ సాధ్యం కాలేదు';

  @override
  String get notifDnsClosed => 'DNS సెషన్ మూసివేయబడింది';

  @override
  String get logReconnecting => 'ఆటోమేటిక్ రీకనెక్షన్…';

  @override
  String logServerMessage(String text) {
    return 'సర్వర్ సందేశం: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS సర్వర్ సందేశం';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'టన్నెల్ “$name” $bind:$port → $target పై వింటోంది';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind పై వినడం సాధ్యం కాలేదు: $error';
  }

  @override
  String get notifTunnelDown => 'టన్నెల్ అందుబాటులో లేదు';

  @override
  String logStream(int stream, String target) {
    return 'స్ట్రీమ్ $stream $targetకు కనెక్ట్ అయింది';
  }

  @override
  String logRefused(String target, String reason) {
    return '$targetకు కనెక్షన్‌ను సర్వర్ తిరస్కరించింది: $reason';
  }

  @override
  String get notifRefused => 'కనెక్షన్ తిరస్కరించబడింది';

  @override
  String logServiceStopped(String error) {
    return 'సేవ ఆగిపోయింది: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ఇప్పటికే ఉంది: అలాగే ఉంచబడింది (ఓవర్‌రైట్ చేయలేదు)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen విఫలమైంది: $error';
  }

  @override
  String keyCreated(String path) {
    return 'కీ సృష్టించబడింది: $path';
  }

  @override
  String logTray(String error) {
    return 'మెనూ బార్ చిహ్నం అందుబాటులో లేదు: $error';
  }

  @override
  String get trayConnectedAnon => '● కనెక్ట్ అయింది · అజ్ఞాతం';

  @override
  String trayConnectedSession(String id) {
    return '● కనెక్ట్ అయింది · సెషన్ $id';
  }

  @override
  String get trayConnecting => '◌ కనెక్ట్ అవుతోంది…';

  @override
  String get trayIdle => '○ స్టాండ్‌బై';

  @override
  String trayQuota(String used, String limit) {
    return 'ఈ నెల ట్రాఫిక్: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'టన్నెల్ లేదు';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · పోర్ట్ :$port — $state';
  }

  @override
  String get trayOpenWindow => 'విండోను తెరువు';

  @override
  String get trayQuit => 'VPN-over-DNS నుండి నిష్క్రమించు';

  @override
  String get storeWindows => 'క్రెడెన్షియల్ మేనేజర్';

  @override
  String get storeMac => 'కీచైన్';

  @override
  String get storeOther => 'సిస్టమ్ కీచైన్';

  @override
  String get persistToolsAuto => 'tmux, screen లేదా zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
