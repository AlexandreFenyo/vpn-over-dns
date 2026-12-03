// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get tabTerminal => 'ടെർമിനൽ';

  @override
  String get tabHosts => 'SSH ഹോസ്റ്റുകൾ';

  @override
  String get tabTunnels => 'ടണലുകൾ';

  @override
  String get tabSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get tabLog => 'ലോഗ്';

  @override
  String get quotaReached => 'മാസത്തെ ക്വോട്ട തീർന്നു';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get save => 'സംരക്ഷിക്കുക';

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String get edit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get paste => 'ഒട്ടിക്കുക';

  @override
  String get copy => 'പകർത്തുക';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get ok => 'ശരി';

  @override
  String get accept => 'സ്വീകരിക്കുക';

  @override
  String get refuse => 'നിരസിക്കുക';

  @override
  String get replaceKey => 'കീ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get none => 'ഒന്നുമില്ല';

  @override
  String get requiredField => 'നിർബന്ധം';

  @override
  String get portRange => 'പോർട്ട് 1 മുതൽ 65535 വരെ';

  @override
  String get add => '+ ചേർക്കുക';

  @override
  String get forget => 'മറക്കുക';

  @override
  String get port => 'പോർട്ട്';

  @override
  String get legendDown => 'സ്വീകരണം';

  @override
  String get legendUp => 'അയയ്ക്കൽ';

  @override
  String get stateConnected => 'ബന്ധിപ്പിച്ചു';

  @override
  String stateAnonPerConn(int seconds) {
    return 'അജ്ഞാത · ഓരോ കണക്ഷനും $seconds സെ';
  }

  @override
  String stateAnonCut(String time) {
    return 'അജ്ഞാത · വിച്ഛേദനം $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'സെഷൻ $id · $duration';
  }

  @override
  String get stateConnecting => 'ബന്ധിപ്പിക്കുന്നു…';

  @override
  String get stateProbing => 'റിസോൾവർ പരിശോധന';

  @override
  String get stateDirect => 'നേരിട്ടുള്ള SSH';

  @override
  String get stateDirectSub => 'DNS ടണൽ ഇല്ലാതെ · റൂട്ട് ചെയ്ത നെറ്റ്‌വർക്ക്';

  @override
  String get stateIdle => 'നിഷ്ക്രിയം';

  @override
  String get stateIdleSub => 'ആദ്യ കണക്ഷനിൽ സെഷൻ തുറക്കും';

  @override
  String get connect => 'ബന്ധിപ്പിക്കുക';

  @override
  String get disconnect => 'വിച്ഛേദിക്കുക';

  @override
  String get directTipIdle =>
      'നെറ്റ്‌വർക്ക് ഇന്റർനെറ്റിലേക്ക് റൂട്ട് ചെയ്തിരിക്കുമ്പോൾ: പുതിയ SSH ടെർമിനലുകൾ DNS വഴി പോകാതെ ഹോസ്റ്റുകളുമായി നേരിട്ട് ബന്ധിപ്പിക്കുന്നു (വളരെ വേഗത്തിൽ). ടണലുകൾ ടാബിലെ ടണലുകൾ എപ്പോഴും DNS വഴിയാണ് പോകുന്നത്.';

  @override
  String get directTipBusy =>
      'നേരിട്ടുള്ള SSH-ലേക്ക് മാറാൻ ആദ്യം DNS സെഷൻ വിച്ഛേദിക്കുക';

  @override
  String get directLabel =>
      'നേരിട്ടുള്ള SSH, DNS ഇല്ലാതെ (റൂട്ട് ചെയ്ത നെറ്റ്‌വർക്ക്)';

  @override
  String get windowMinute => 'കഴിഞ്ഞ മിനിറ്റ്';

  @override
  String get windowHour => 'കഴിഞ്ഞ മണിക്കൂർ';

  @override
  String get windowDay => 'കഴിഞ്ഞ ദിവസം';

  @override
  String get windowAll => 'ആരംഭിച്ചതു മുതൽ';

  @override
  String get metricRtt => 'പോയി വരാനുള്ള സമയം';

  @override
  String get metricLoss => 'നഷ്ടം';

  @override
  String get metricQps => 'അഭ്യർത്ഥന/സെ';

  @override
  String get metricInFlight => 'യാത്രയിൽ';

  @override
  String get metricEncoding => 'എൻകോഡിംഗ്';

  @override
  String get metricResolver => 'റിസോൾവർ';

  @override
  String get systemLower => 'സിസ്റ്റം';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening ശ്രദ്ധിക്കുന്നു · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കണക്ഷനുകൾ',
      one: '$n കണക്ഷൻ',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'ഒരു ടണലും ശ്രദ്ധിക്കുന്നില്ല';

  @override
  String get listeningLower => 'ശ്രദ്ധിക്കുന്നു';

  @override
  String get quotaMonth => 'മാസത്തെ ട്രാഫിക്';

  @override
  String get quotaNote =>
      'ടണലിലെ സ്വീകരണം + അയയ്ക്കൽ · മാസത്തിലെ 1-ാം തീയതി പൂജ്യത്തിലേക്ക് മാറ്റും';

  @override
  String get gaugeUnit => 'KBIT/S · സ്വീകരണം';

  @override
  String gaugeSemantics(String down, String up) {
    return 'വേഗത: സ്വീകരണം $down kbit/s, അയയ്ക്കൽ $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'ഉയർന്ന നില $rate kbit/s';
  }

  @override
  String get appStopped => 'ആപ്പ് നിലച്ചിരുന്നു';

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
    return '$h മ $m മി';
  }

  @override
  String durM(int m) {
    return '$m മി';
  }

  @override
  String durS(int s) {
    return '$s സെ';
  }

  @override
  String get encTitle => 'DNS മറുപടികളുടെ എൻകോഡിംഗ്';

  @override
  String get encIntro =>
      'സെർവറിൽ നിന്ന് വരുന്ന ഡേറ്റ DNS മറുപടികളിലാണ് സഞ്ചരിക്കുന്നത്. ഏത് രൂപത്തിലെന്ന് എൻകോഡിംഗ് നിശ്ചയിക്കുന്നു. ഓരോ കണക്ഷനിലും ആപ്പ് ഏറ്റവും കാര്യക്ഷമമായതു മുതൽ ഏറ്റവും സഹിഷ്ണുതയുള്ളതുവരെ പരീക്ഷിക്കുകയും, നിങ്ങളുടെ റിസോൾവർ കേടുകൂടാതെ കടത്തിവിടുന്ന ആദ്യത്തേത് നിലനിർത്തുകയും ചെയ്യുന്നു.';

  @override
  String get encRowRaw => 'റോ ബൈറ്റുകൾ: ഏറ്റവും വേഗത';

  @override
  String get encRowB64 =>
      'base64, റിസോൾവർ പ്രിന്റ് ചെയ്യാനാകാത്ത ബൈറ്റുകൾ നശിപ്പിക്കുന്നെങ്കിൽ';

  @override
  String get encRowAaaa =>
      'IPv6 വിലാസങ്ങൾ, TXT മറുപടികൾ ഫിൽട്ടർ ചെയ്യപ്പെടുന്നെങ്കിൽ';

  @override
  String get encRowA =>
      'IPv4 വിലാസങ്ങൾ: എല്ലായിടത്തും പ്രവർത്തിക്കും, ഏറ്റവും വേഗത കുറവ്';

  @override
  String get encType => 'തരം';

  @override
  String get encThroughputHead => 'വേഗത. ';

  @override
  String get encThroughputBody =>
      'കോളങ്ങൾ ഓരോ മറുപടിയിലെയും ഉപയോഗപ്രദമായ ഡേറ്റ കാണിക്കുന്നു. ഡൗൺലോഡ് വേഗത ഇതിന് ഏകദേശം ആനുപാതികമാണ്: ഒരേ എണ്ണം അഭ്യർത്ഥനകളിൽ txt-raw, a-യേക്കാൾ ഏകദേശം 4,5 മടങ്ങ് വേഗതയുള്ളതാണ്. അപ്‌ലോഡ് (ഓരോ അഭ്യർത്ഥനയ്ക്കും 128 ബൈറ്റ്) എൻകോഡിംഗിനെ ആശ്രയിക്കുന്നില്ല.';

  @override
  String get enc1232Head => '1232 അല്ലെങ്കിൽ 512. ';

  @override
  String get enc1232Body =>
      'നിങ്ങളിലേക്കുള്ള പാത കടത്തിവിടുന്ന മറുപടിയുടെ വലുപ്പം: EDNS ഉണ്ടെങ്കിൽ 1232 ബൈറ്റ്, ഇല്ലെങ്കിൽ 512 (വേഗത ഏകദേശം മൂന്നിലൊന്ന്).';

  @override
  String get encForceHead => 'എൻകോഡിംഗ് നിർബന്ധിക്കൽ ';

  @override
  String get encForceBody =>
      '(ക്രമീകരണങ്ങൾ › വിപുലമായത്) “auto” തെറ്റായി തിരഞ്ഞെടുക്കുമ്പോൾ മാത്രമേ ഉപയോഗപ്രദമാകൂ. റിസോൾവറിന് താങ്ങാനാകാത്ത എൻകോഡിംഗ് നഷ്ടങ്ങൾക്കോ കണക്ഷൻ തന്നെ ഇല്ലാതാകുന്നതിനോ കാരണമാകും.';

  @override
  String get encNoSession =>
      'സെഷൻ തുറന്നിട്ടില്ല: അടുത്ത കണക്ഷനിൽ എൻകോഡിംഗ് തിരഞ്ഞെടുക്കും.';

  @override
  String get welcome => 'VPN-over-DNS-ലേക്ക് സ്വാഗതം';

  @override
  String get welcomeSub =>
      'മറ്റെല്ലാം തടയപ്പെട്ടിരിക്കുന്നിടത്ത് നിങ്ങളുടെ TCP കണക്ഷനുകൾ DNS വഴി കടന്നുപോകുന്നു.';

  @override
  String get cardAccount => 'എന്റെ അക്കൗണ്ട് ഉപയോഗിച്ച്';

  @override
  String get cardAccountText =>
      'അനുവദിച്ച എല്ലാ പോർട്ടുകളും, സമയപരിധി ഇല്ലാതെ. പോർട്ടലിൽ ഒരു ടോക്കൺ സൃഷ്ടിച്ച് ഇവിടെ ഒട്ടിക്കുക.';

  @override
  String get cardAnon => 'അജ്ഞാത പരീക്ഷണം';

  @override
  String get cardAnonText =>
      'അക്കൗണ്ട് ഇല്ലാതെ: ssh (പോർട്ട് 22) മാത്രം, 2 മിനിറ്റിനു ശേഷം സെഷൻ വിച്ഛേദിക്കപ്പെടും.';

  @override
  String get apiToken => 'API ടോക്കൺ';

  @override
  String get noTokenYet =>
      'ടോക്കൺ ഇതുവരെ ഇല്ലേ? Google ഉപയോഗിച്ച് https://www.vpnoverdns.com പോർട്ടലിൽ ലോഗിൻ ചെയ്യുക.';

  @override
  String get openPortal => 'സൈൻ ഇൻ ചെയ്യുക അല്ലെങ്കിൽ അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get tokenRefusedTitle => 'ടോക്കൺ നിരസിച്ചു';

  @override
  String get tokenRefused =>
      'ഈ ടോക്കൺ ഇനി സാധുവല്ല: അത് ഇല്ലാതാക്കി, അല്ലെങ്കിൽ നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കി. പോർട്ടലിൽ പുതിയ ടോക്കൺ സൃഷ്ടിച്ച് ക്രമീകരണങ്ങൾ › VPN-over-DNS അക്കൗണ്ട്-ൽ സംരക്ഷിക്കുക, അല്ലെങ്കിൽ അജ്ഞാത മോഡിലേക്ക് മാറുക.';

  @override
  String get anonInfo =>
      'അജ്ഞാത പരീക്ഷണം നിങ്ങൾ തിരഞ്ഞെടുത്ത മെഷീന്റെ പോർട്ട് 22-ലേക്ക് 2 മിനിറ്റ് സെഷൻ തുറക്കുന്നു. സൗജന്യ അക്കൗണ്ട് ഈ പരിധികൾ ഒഴിവാക്കുന്നു.';

  @override
  String get pathTest => 'DNS പാത പരിശോധന';

  @override
  String get inProgress => 'പുരോഗമിക്കുന്നു…';

  @override
  String testResult(String resolver, int ms) {
    return 'റിസോൾവർ $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'മറുപടിയില്ല';

  @override
  String get testingText =>
      'നിങ്ങളുടെ റിസോൾവർ വഴി VPN-over-DNS സെർവറിലേക്ക് കുറച്ച് അഭ്യർത്ഥനകൾ…';

  @override
  String get testOkText => 'നിങ്ങളുടെ റിസോൾവർ വഴി സെർവർ മറുപടി നൽകുന്നു.';

  @override
  String get testFailText =>
      'നിങ്ങളുടെ റിസോൾവർ ടണൽ അഭ്യർത്ഥനകൾ കൈമാറുന്നില്ല: ക്രമീകരണങ്ങളിൽ മറ്റൊന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get continueButton => 'തുടരുക';

  @override
  String get tokenInvalid =>
      'അസാധുവായ ടോക്കൺ: അത് vod3_ കൊണ്ട് തുടങ്ങുകയും പോർട്ടലിൽ നിന്ന് വരികയും ചെയ്യുന്നു';

  @override
  String get permanentTunnels => 'സ്ഥിരം ടണലുകൾ';

  @override
  String get tunnelsIntro =>
      '“ആരംഭിക്കുമ്പോൾ” ടണലുകൾ ആപ്പ് തുടങ്ങുമ്പോൾ തന്നെ ശ്രദ്ധിക്കുന്നു. ആദ്യ ലോക്കൽ കണക്ഷനിൽ മാത്രമേ DNS സെഷൻ തുറക്കൂ, കണക്ഷൻ ഇല്ലാതെ ചില മിനിറ്റുകൾ കഴിഞ്ഞാൽ അടയ്ക്കും.';

  @override
  String get newTunnelButton => '+ പുതിയ ടണൽ';

  @override
  String get noTunnelExample =>
      'ടണൽ ഇല്ല. ഉദാഹരണം: ലോക്കൽ പോർട്ട് 2222 മുതൽ mon-serveur.example.com:22 വരെ.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: നിങ്ങളുടെ അക്കൗണ്ട് $ports പോർട്ടുകൾ മാത്രമേ അനുവദിക്കുന്നുള്ളൂ (പോർട്ട് $port നിരസിക്കപ്പെടും). പോർട്ടുകൾ പോർട്ടലിൽ ക്രമീകരിക്കാം.';
  }

  @override
  String get colName => 'പേര്';

  @override
  String get colLocal => 'ലോക്കൽ ശ്രവണം';

  @override
  String get colDest => 'ലക്ഷ്യസ്ഥാനം';

  @override
  String get colAuto => 'ആരംഭിക്കുമ്പോൾ';

  @override
  String get colState => 'നില';

  @override
  String get colTraffic => 'ട്രാഫിക്';

  @override
  String get stoppedLower => 'നിർത്തി';

  @override
  String get portBusy => 'ലോക്കൽ പോർട്ട് തിരക്കിലാണ്';

  @override
  String get errorLower => 'പിശക്';

  @override
  String cutSuffix(String time) {
    return ' · വിച്ഛേദനം $time';
  }

  @override
  String get deleteTunnelTitle => 'ടണൽ ഇല്ലാതാക്കണോ?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” ഇനി ശ്രദ്ധിക്കില്ല.';
  }

  @override
  String get newTunnelTitle => 'പുതിയ ടണൽ';

  @override
  String get editTunnelTitle => 'ടണൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get tunnelNameHint => 'വീട്ടിലെ SSH';

  @override
  String get bindAddress => 'ശ്രവണ വിലാസം';

  @override
  String get localPort => 'ലോക്കൽ പോർട്ട്';

  @override
  String get bindHelp =>
      '127.0.0.1: ഈ മെഷീൻ മാത്രം; 0.0.0.0: മുഴുവൻ ലോക്കൽ നെറ്റ്‌വർക്കും.';

  @override
  String get destination => 'ലക്ഷ്യസ്ഥാനം (പേര് അല്ലെങ്കിൽ വിലാസം)';

  @override
  String get listenAtStart => 'ആപ്പ് ആരംഭിക്കുമ്പോൾ ശ്രദ്ധിക്കുക';

  @override
  String get nameDestRequired => 'പേരും ലക്ഷ്യസ്ഥാനവും നിർബന്ധം';

  @override
  String get portsBetween => 'പോർട്ടുകൾ 1 മുതൽ 65535 വരെ';

  @override
  String get copyForSupport => 'സപ്പോർട്ടിനായി പകർത്തുക';

  @override
  String get logCopied => 'ലോഗ് പകർത്തി';

  @override
  String get searchLabel => 'തിരയുക';

  @override
  String get searchHint => 'പേര്, വിലാസം…';

  @override
  String get unnamed => '(പേരില്ല)';

  @override
  String get unsavedChanges => 'സംരക്ഷിക്കാത്ത മാറ്റങ്ങൾ';

  @override
  String get duplicateTip => 'ഹോസ്റ്റ് തനിപ്പകർപ്പാക്കുക (പേരിനു ശേഷം #1, #2…)';

  @override
  String get deleteHostTip => 'ഹോസ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String get newHostButton => '+ പുതിയ ഹോസ്റ്റ്';

  @override
  String importTip(String path) {
    return '$path-ലെ ഹോസ്റ്റുകൾ ഇമ്പോർട്ട് ചെയ്യുന്നു';
  }

  @override
  String importButton(String path) {
    return '$path ഇമ്പോർട്ട് ചെയ്യുക';
  }

  @override
  String emptyHosts(String path) {
    return 'ഒരു ഹോസ്റ്റ് ചേർക്കുക, അല്ലെങ്കിൽ നിങ്ങളുടെ $path ഇമ്പോർട്ട് ചെയ്യുക.';
  }

  @override
  String get hostBase => 'ഹോസ്റ്റ്';

  @override
  String get deleteHostTitle => 'ഹോസ്റ്റ് ഇല്ലാതാക്കണോ?';

  @override
  String deleteHostBody(String name) {
    return '“$name” ഉം അതിന്റെ സംരക്ഷിച്ച രഹസ്യങ്ങളും ഇല്ലാതാക്കപ്പെടും.';
  }

  @override
  String importNotFound(String path) {
    return '$path കണ്ടെത്തിയില്ല';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path-ൽ നിന്ന് $n ഹോസ്റ്റുകൾ ഇമ്പോർട്ട് ചെയ്തു',
      one: '$path-ൽ നിന്ന് $n ഹോസ്റ്റ് ഇമ്പോർട്ട് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'ഇല്ല';

  @override
  String get persistAuto =>
      'ഓട്ടോ (tmux, ഇല്ലെങ്കിൽ screen, ഇല്ലെങ്കിൽ zellij)';

  @override
  String get persistTitle => 'സെർവറിലെ സ്ഥിര സെഷൻ';

  @override
  String get sessionName => 'സെഷന്റെ പേര്';

  @override
  String get persistHelpOff =>
      'സ്ഥിര സെഷൻ ഉണ്ടെങ്കിൽ, കണക്ഷൻ നഷ്ടപ്പെട്ടാലും നിങ്ങളുടെ പ്രോഗ്രാമുകൾ സെർവറിൽ തുടരും, സെഷൻ വീണ്ടും തുടരാനുമാകും: ആപ്പ് സ്വയം വീണ്ടും ബന്ധിപ്പിക്കുകയും നിങ്ങളുടെ സ്ക്രീൻ തിരികെ ലഭിക്കുകയും ചെയ്യും.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'ഈ ഹോസ്റ്റിലേക്കുള്ള ഓരോ ടെർമിനലിനും സെർവറിൽ സ്വന്തം സെഷൻ ഉണ്ട്: “$name-1”, “$name-2”… (ആദ്യം ഒഴിഞ്ഞ നമ്പർ), ഇല്ലെങ്കിൽ സൃഷ്ടിക്കുന്നു (ആരംഭ കമാൻഡ് സൃഷ്ടിക്കുമ്പോൾ മാത്രം പ്രവർത്തിക്കും). കണക്ഷൻ നഷ്ടപ്പെട്ടാൽ: യാന്ത്രികമായി വീണ്ടും ബന്ധിപ്പിക്കും, 4 മിനിറ്റിനുള്ളിൽ പരമാവധി 8 ശ്രമങ്ങൾ. അടച്ച ടെർമിനൽ അതിന്റെ സെഷൻ സെർവറിൽ നിലനിർത്തുന്നു: അടുത്ത ടെർമിനൽ അത് വീണ്ടും കണ്ടെത്തും. $autoNoteസെഷൻ അടയ്ക്കാതെ പുറത്തുകടക്കാൻ: വേർപെടുത്തുക (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'ഓട്ടോ സെർവറിൽ ഇൻസ്റ്റാൾ ചെയ്ത ആദ്യത്തെ ടൂൾ എടുക്കുന്നു; ഒന്നുമില്ലെങ്കിൽ സാധാരണ ഷെൽ.';

  @override
  String fillIn(String fields) {
    return 'പൂരിപ്പിക്കേണ്ടവ: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'പൂരിപ്പിക്കേണ്ടവ (സംരക്ഷിച്ച ക്രമീകരണങ്ങൾ): $fields';
  }

  @override
  String get openSavedTip =>
      'സംരക്ഷിച്ച ക്രമീകരണങ്ങളോടെ ടെർമിനൽ തുറക്കുന്നു; നിങ്ങളുടെ മാറ്റങ്ങൾ ഫോമിൽ തന്നെ നിലനിൽക്കും';

  @override
  String get openWithoutSave => 'സംരക്ഷിക്കാതെ ടെർമിനൽ തുറക്കുക';

  @override
  String get openTerminal => 'ടെർമിനൽ തുറക്കുക';

  @override
  String get newHostTitle => 'പുതിയ ഹോസ്റ്റ്';

  @override
  String get unsavedBanner => '● സംരക്ഷിക്കാത്ത മാറ്റങ്ങൾ';

  @override
  String get cancelChangesTip =>
      'മാറ്റങ്ങൾ റദ്ദാക്കുക: ഫോം സംരക്ഷിച്ച ക്രമീകരണങ്ങളിലേക്ക് മടങ്ങും';

  @override
  String fillBeforeSave(String fields) {
    return 'സംരക്ഷിക്കുന്നതിനു മുമ്പ് പൂരിപ്പിക്കേണ്ടവ: $fields';
  }

  @override
  String get displayName => 'പ്രദർശിപ്പിക്കുന്ന പേര്';

  @override
  String get hostField => 'ഹോസ്റ്റ് (പേര് അല്ലെങ്കിൽ IPv4 / IPv6 വിലാസം)';

  @override
  String get userField => 'ഉപയോക്താവ്';

  @override
  String get authTitle => 'പ്രാമാണീകരണം';

  @override
  String get authInherit => 'ഡിഫോൾട്ട്';

  @override
  String get authKey => 'SSH കീ';

  @override
  String get authPassword => 'പാസ്‌വേഡ്';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir-ലെ കീകൾ';
  }

  @override
  String get privateKey => 'സ്വകാര്യ കീ';

  @override
  String passphraseLabel(String store) {
    return 'പാസ്‌ഫ്രേസ് ($store-ൽ സൂക്ഷിക്കുന്നു; ശൂന്യം: കീക്ക് ഉണ്ടെങ്കിൽ ചോദിക്കും)';
  }

  @override
  String passwordLabel(String store) {
    return 'പാസ്‌വേഡ് ($store-ൽ സൂക്ഷിക്കുന്നു; ശൂന്യം: ഓരോ കണക്ഷനിലും ചോദിക്കും)';
  }

  @override
  String get noPublicKey => 'അടുത്തായി പബ്ലിക് കീ (.pub) ഇല്ല';

  @override
  String get copyPublicKey => 'പബ്ലിക് കീ പകർത്തുക';

  @override
  String get publicKeyCopied => 'പബ്ലിക് കീ പകർത്തി';

  @override
  String get generateKey => 'പുതിയ കീ സൃഷ്ടിക്കുക';

  @override
  String inheritText(String value) {
    return 'ക്രമീകരണങ്ങളിൽ സജ്ജമാക്കിയ ഡിഫോൾട്ട് പ്രാമാണീകരണം: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'കീ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir-ലെ സ്റ്റാൻഡേർഡ് കീകൾ (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, പിന്നെ id_ecdsa, പിന്നെ id_rsa പരീക്ഷിക്കുന്നു.';
  }

  @override
  String get fingerprintLabel => 'സെർവർ ഫിംഗർപ്രിന്റ്:';

  @override
  String get fingerprintNone => 'ആദ്യ കണക്ഷനിൽ സംരക്ഷിക്കും';

  @override
  String fingerprintSeen(String date) {
    return '· $date-ന് കണ്ടത്';
  }

  @override
  String get forwardsTitle => 'ഈ ഹോസ്റ്റിന്റെ ഫോർവേഡിംഗുകൾ (SSH സെഷനിൽ)';

  @override
  String get forwardsNone =>
      'ഒന്നുമില്ല. ലോക്കൽ (-L): ഈ മെഷീനിലെ ഒരു പോർട്ട് സെർവറിന് കാണാവുന്ന വിലാസത്തിലേക്ക്; റിമോട്ട് (-R): സെർവറിലെ ഒരു പോർട്ട് ഈ മെഷീനിലേക്ക്.';

  @override
  String get startupCommand => 'ആരംഭ കമാൻഡ്';

  @override
  String get jumpHost => 'ജമ്പ് (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (സെക്കൻഡ്, 0: ഇല്ല)';

  @override
  String get themeAndFont => 'ടെർമിനൽ തീമും ഫോണ്ടും';

  @override
  String get themeNight => 'രാത്രി';

  @override
  String get themeLight => 'ഇളം';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size പോയിന്റ്';
  }

  @override
  String get fwdLocal => 'ലോക്കൽ -L';

  @override
  String get fwdRemote => 'റിമോട്ട് -R';

  @override
  String get portHint => 'പോർട്ട്';

  @override
  String get destHostHint => 'ലക്ഷ്യ ഹോസ്റ്റ്';

  @override
  String get hostOnlyProblem =>
      'ഹോസ്റ്റ് മാത്രം: പോർട്ട് വലതുവശത്തെ ഫീൽഡിൽ നൽകുക';

  @override
  String get removeForward => 'ഫോർവേഡിംഗ് നീക്കം ചെയ്യുക';

  @override
  String get missName => 'പ്രദർശിപ്പിക്കുന്ന പേര്';

  @override
  String get missHost => 'ഹോസ്റ്റ്';

  @override
  String get missPort => 'സാധുവായ പോർട്ട്';

  @override
  String get missUser => 'ഉപയോക്താവ്';

  @override
  String get missKey => 'സ്വകാര്യ കീ';

  @override
  String get missForwards =>
      'ഫോർവേഡിംഗുകൾ (പോർട്ടുകൾ 1 മുതൽ 65535 വരെ, ലക്ഷ്യ ഹോസ്റ്റ്)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS അക്കൗണ്ട്';

  @override
  String get apiTokenCreated => 'API ടോക്കൺ (പോർട്ടലിൽ സൃഷ്ടിച്ചത്)';

  @override
  String get saveToken => 'ടോക്കൺ സംരക്ഷിക്കുക';

  @override
  String allowedPorts(String ports) {
    return 'അനുവദിച്ച പോർട്ടുകൾ: $ports';
  }

  @override
  String get anonymousMode => 'അജ്ഞാത മോഡ് (ssh മാത്രം, 2 മിനിറ്റ് സെഷനുകൾ)';

  @override
  String get tokenRemoved => 'ടോക്കൺ നീക്കം ചെയ്തു';

  @override
  String tokenSaved(String store) {
    return 'ടോക്കൺ $store-ൽ സംരക്ഷിച്ചു';
  }

  @override
  String get cardResolver => 'DNS റിസോൾവർ';

  @override
  String get resolverNote =>
      'വേഗതയെ ഏറ്റവും കൂടുതൽ സ്വാധീനിക്കുന്നത് റിസോൾവറാണ്.';

  @override
  String get measuring => 'അളക്കുന്നു…';

  @override
  String get measureAll => 'എല്ലാം അളക്കുക';

  @override
  String get enterResolverIp => 'റിസോൾവറിന്റെ IP വിലാസം നൽകി Enter അമർത്തുക';

  @override
  String get invalidIp => 'അസാധുവായ IP വിലാസം';

  @override
  String resolverUsed(String ip) {
    return 'റിസോൾവർ $ip ഉപയോഗിക്കുന്നു';
  }

  @override
  String resolverSystem(String addr) {
    return 'സിസ്റ്റം ($addr)';
  }

  @override
  String get notFoundLower => 'കണ്ടെത്തിയില്ല';

  @override
  String get resolverCustom => 'ഇഷ്ടാനുസൃതം';

  @override
  String get customHint => 'റിസോൾവറിന്റെ IP വിലാസം, പിന്നെ Enter';

  @override
  String get fasterResolver => 'വേഗതയേറിയ റിസോൾവർ';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best ശരാശരി $ms ms-ൽ മറുപടി നൽകുന്നു.\nനിങ്ങൾ ഉപയോഗിക്കുന്ന $current, $status.\n\nമാറ്റുമ്പോൾ നിലവിലെ സെഷൻ വീണ്ടും തുറക്കും.';
  }

  @override
  String get notMeasured => 'അളന്നിട്ടില്ല';

  @override
  String answersIn(int ms) {
    return '$ms ms-ൽ മറുപടി നൽകുന്നു';
  }

  @override
  String get answersBadly => 'ശരിയായി മറുപടി നൽകുന്നില്ല';

  @override
  String staySame(String name) {
    return '$name-ൽ തന്നെ തുടരുക';
  }

  @override
  String switchTo(String name) {
    return '$name-ലേക്ക് മാറുക';
  }

  @override
  String systemNamed(String addr) {
    return 'സിസ്റ്റം ($addr)';
  }

  @override
  String get noReplyFilter => 'മറുപടിയില്ല (ടണൽ ഫിൽട്ടർ ചെയ്യുന്നുണ്ടോ?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % നഷ്ടപ്പെട്ടു';
  }

  @override
  String get cardSshAuth => 'ഡിഫോൾട്ട് SSH പ്രാമാണീകരണം';

  @override
  String get sshAuthNote =>
      '“ഡിഫോൾട്ട്” ആയി സജ്ജമാക്കിയ ഹോസ്റ്റുകൾ ഇത് ഉപയോഗിക്കുന്നു (പുതിയ ഹോസ്റ്റുകളുടെ തിരഞ്ഞെടുപ്പ്).';

  @override
  String get cardApplication => 'ആപ്ലിക്കേഷൻ';

  @override
  String get launchAtLogin =>
      'ലോഗിൻ ചെയ്യുമ്പോൾ ആരംഭിക്കുക (മറച്ച വിൻഡോ, ടണലുകൾ ശ്രദ്ധിക്കുന്നു)';

  @override
  String get stayMenuBar => 'വിൻഡോ അടയ്ക്കുമ്പോൾ മെനു ബാറിൽ തുടരുക';

  @override
  String get stayTray => 'വിൻഡോ അടയ്ക്കുമ്പോൾ അറിയിപ്പ് ഏരിയയിൽ തുടരുക';

  @override
  String get autoReconnect =>
      'കണക്ഷൻ ഉള്ളപ്പോൾ സെഷൻ നഷ്ടമായാൽ യാന്ത്രികമായി വീണ്ടും ബന്ധിപ്പിക്കുക';

  @override
  String get notifyOnDrop => 'ഒരു ടണലോ സെഷനോ നഷ്ടമാകുമ്പോൾ അറിയിപ്പ്';

  @override
  String get cardAdvanced => 'വിപുലമായത്';

  @override
  String get parallel => 'സമാന്തരം';

  @override
  String get maxRate => 'പരമാവധി അഭ്യർത്ഥന/സെ';

  @override
  String get closeAfter =>
      'ഇത്രയും കഴിഞ്ഞ് സെഷൻ അടയ്ക്കുക (കണക്ഷനില്ലാത്ത മിനിറ്റുകൾ)';

  @override
  String get verboseLog => 'വിശദമായ ലോഗ്';

  @override
  String get advancedNote =>
      'സെക്കൻഡിൽ 400 അഭ്യർത്ഥനകൾക്കപ്പുറം, പൊതു റിസോൾവറുകൾ സെർവറിന്റെ വിലാസത്തെ നിയന്ത്രിക്കും. എൻകോഡിംഗ് ഉടനടി ബാധകമാകും (സെഷൻ വീണ്ടും തുറക്കും); മറ്റ് ക്രമീകരണങ്ങൾ അടുത്ത സെഷനിൽ.';

  @override
  String get resolverSystemName => 'സിസ്റ്റം';

  @override
  String get copiedClipboard => 'ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String get resume => 'തുടരുക';

  @override
  String get reconnectPersistTip => 'വീണ്ടും ബന്ധിപ്പിച്ച് സെഷൻ തിരികെ നേടുക';

  @override
  String get reconnectTip => 'വീണ്ടും ബന്ധിപ്പിക്കുക';

  @override
  String detachedTitle(String name) {
    return 'സെഷൻ “$name” വേർപെടുത്തി';
  }

  @override
  String detachedBody(String host) {
    return 'ഇത് $host-ൽ തുടരുന്നു, നിങ്ങൾ നിർത്തിയിടത്തുനിന്ന് തന്നെ തുടരാം.';
  }

  @override
  String get resumeSession => 'സെഷൻ തുടരുക';

  @override
  String get statusConnectingDirect => 'നേരിട്ട് ബന്ധിപ്പിക്കുന്നു…';

  @override
  String get statusConnectingDns => 'DNS ടണൽ വഴി ബന്ധിപ്പിക്കുന്നു…';

  @override
  String get statusViaDirect => 'നേരിട്ടുള്ള SSH, DNS ഇല്ലാതെ';

  @override
  String get statusViaDns => 'DNS ടണൽ വഴി';

  @override
  String statusFingerprint(String via) {
    return '$via · ഫിംഗർപ്രിന്റ് പരിശോധിച്ചു';
  }

  @override
  String statusPersistent(String name) {
    return 'സ്ഥിര സെഷൻ “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'അജ്ഞാത കണക്ഷൻ $time-ൽ വിച്ഛേദിക്കും';
  }

  @override
  String get statusEnded => 'സെഷൻ അവസാനിച്ചു';

  @override
  String statusDetached(String name) {
    return 'സെഷൻ “$name” വേർപെടുത്തി';
  }

  @override
  String get statusOnServer => 'ഇത് സെർവറിൽ തുടരുന്നു';

  @override
  String get statusFailed => 'കണക്ഷൻ പരാജയപ്പെട്ടു';

  @override
  String get closeSshTip => 'SSH സെഷൻ അടയ്ക്കുക';

  @override
  String endSessionTitle(String name) {
    return 'സെഷൻ “$name” അവസാനിപ്പിക്കണോ?';
  }

  @override
  String endSessionBody(String host) {
    return '$host-ലെ ഈ സെഷനിൽ പ്രവർത്തിക്കുന്ന പ്രോഗ്രാമുകൾ നിർത്തപ്പെടും.';
  }

  @override
  String get endSessionNotConnected =>
      'ടാബ് ബന്ധിപ്പിച്ചിട്ടില്ല: ഇതിനായി ഒരു കണക്ഷൻ വീണ്ടും തുറക്കും (സംരക്ഷിച്ചിട്ടില്ലെങ്കിൽ പാസ്‌വേഡോ പാസ്‌ഫ്രേസോ ചോദിക്കും). അത് പരാജയപ്പെട്ടാൽ, ടാബ് എന്തായാലും അടയ്ക്കും, സെഷൻ സെർവറിൽ നിലനിന്നേക്കാം.';

  @override
  String get endButton => 'അവസാനിപ്പിക്കുക';

  @override
  String get detachButton => 'വേർപെടുത്തുക';

  @override
  String get detachTip =>
      'ടാബ് നിലനിൽക്കും; സെഷൻ സെർവറിൽ തുടരുകയും പിന്നീട് തുടരാനാകുകയും ചെയ്യും';

  @override
  String endTip(String name) {
    return 'സെർവറിലെ സെഷൻ “$name” നിർത്തി ടാബ് അടയ്ക്കുന്നു';
  }

  @override
  String get allTerminals => 'എല്ലാ ടെർമിനലുകളും';

  @override
  String newTerminalTo(String host) {
    return '$host-ലേക്ക് പുതിയ ടെർമിനൽ';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH ഹോസ്റ്റുകളിൽ പൂരിപ്പിക്കേണ്ടവ: $fields';
  }

  @override
  String get newTerminal => 'പുതിയ ടെർമിനൽ';

  @override
  String hostIncomplete(String host) {
    return '$host (പൂർത്തിയാക്കണം)';
  }

  @override
  String get noHostMenu => 'ഹോസ്റ്റ് ഇല്ല: “SSH ഹോസ്റ്റുകൾ”-ൽ ചേർക്കുക';

  @override
  String get noSession => 'SSH സെഷൻ ഒന്നും തുറന്നിട്ടില്ല';

  @override
  String get chooseHostDirect =>
      'ഒരു ഹോസ്റ്റ് തിരഞ്ഞെടുക്കുക: DNS ടണൽ ഇല്ലാതെ നേരിട്ടുള്ള SSH കണക്ഷൻ.';

  @override
  String get chooseHostDns =>
      'ഒരു ഹോസ്റ്റ് തിരഞ്ഞെടുക്കുക: കണക്ഷൻ DNS ടണൽ വഴി പോകുന്നു.';

  @override
  String get manageHosts => 'ഹോസ്റ്റുകൾ നിയന്ത്രിക്കുക';

  @override
  String get prevTerminals => 'മുൻപത്തെ ടെർമിനലുകൾ';

  @override
  String get nextTerminals => 'അടുത്ത ടെർമിനലുകൾ';

  @override
  String get toAdd => 'പൂർത്തിയാക്കണം';

  @override
  String sayDetachedHost(String name, String host) {
    return 'സെഷൻ “$name” വേർപെടുത്തി: ഇത് $host-ൽ തുടരുന്നു, വീണ്ടും തുടരാം (തുടരുക ബട്ടൺ).';
  }

  @override
  String sayDetached(String name) {
    return 'സെഷൻ “$name” വേർപെടുത്തി: ഇത് സെർവറിൽ തുടരുന്നു, വീണ്ടും തുടരാം (തുടരുക ബട്ടൺ).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS ടണൽ വഴി $host:$port-ലേക്ക് ബന്ധിപ്പിക്കുന്നു…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH സെഷൻ $seconds സെക്കൻഡിൽ സ്ഥാപിച്ചു';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'സ്ഥിര സെഷൻ “$name” ($tool): കണക്ഷൻ നഷ്ടപ്പെട്ടാൽ ഇത് സെർവറിൽ തുടരുകയും വീണ്ടും ബന്ധിപ്പിക്കുമ്പോൾ തുടരുകയും ചെയ്യും.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. സെഷൻ “$name” സെർവറിൽ തുടരുന്നു: തുടരുക അത് വീണ്ടും തുറക്കുന്നു ($seconds സെ-ന്), നിങ്ങളുടെ ടോക്കൺ പരിധി ഒഴിവാക്കുന്നു.';
  }

  @override
  String sayDisconnected(String name) {
    return 'വിച്ഛേദിച്ചു. സെഷൻ “$name” സെർവറിൽ തുടരുന്നു, വീണ്ടും തുടരാം (തുടരുക ബട്ടൺ).';
  }

  @override
  String get sayConnectionLost => 'കണക്ഷൻ നഷ്ടപ്പെട്ടു';

  @override
  String get sayEnded => 'സെഷൻ അവസാനിച്ചു.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. പരിധിയില്ലാത്ത കണക്ഷനുകൾക്കായി, ക്രമീകരണങ്ങൾ › VPN-over-DNS അക്കൗണ്ട് എന്നതിൽ നിങ്ങളുടെ ടോക്കൺ നൽകുകയും “അജ്ഞാത മോഡ്” തിരഞ്ഞെടുപ്പ് മാറ്റുകയും ചെയ്യുക.';
  }

  @override
  String sayFailed(String error) {
    return 'പരാജയം: $error';
  }

  @override
  String sayJump(String host) {
    return '$host വഴി ജമ്പ്…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port-ലേക്ക് നേരിട്ട് ബന്ധിപ്പിക്കുന്നു (DNS ടണൽ ഇല്ലാതെ)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'കീ കണ്ടെത്തിയില്ല: $path';
  }

  @override
  String askPassword(String host) {
    return '$host-ന്റെ പാസ്‌വേഡ്';
  }

  @override
  String askPassphrase(String path) {
    return 'കീ $path-ന്റെ പാസ്‌ഫ്രേസ്';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'കീ $path വായിക്കാനാകുന്നില്ല: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host-ന്റെ കീ മാറിയിരിക്കുന്നു!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host-ലേക്കുള്ള ആദ്യ കണക്ഷൻ';
  }

  @override
  String get hostKeyChangedBody =>
      'അവതരിപ്പിച്ച കീ സംരക്ഷിച്ചതിൽ നിന്ന് വ്യത്യസ്തമാണ്. ഇത് ഒരു ആക്രമണം (തടസ്സപ്പെടുത്തൽ) അല്ലെങ്കിൽ സെർവറിന്റെ പുനഃസ്ഥാപനം ആയിരിക്കാം.';

  @override
  String get hostKeyFirstBody =>
      'സ്വീകരിക്കുന്നതിനു മുമ്പ് സെർവർ കീയുടെ ഫിംഗർപ്രിന്റ് പരിശോധിക്കുക:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'സംരക്ഷിച്ചത്: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'ലോക്കൽ ഫോർവേഡിംഗ് 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'പോർട്ട് $port-ന്റെ റിമോട്ട് ഫോർവേഡിംഗ് സെർവർ നിരസിച്ചു';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'റിമോട്ട് ഫോർവേഡിംഗ് സെർവറിന്റെ പോർട്ട് $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type ഫോർവേഡിംഗ് $listen സാധ്യമായില്ല: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries ശ്രമങ്ങൾക്കു ശേഷം ഉപേക്ഷിച്ചു. സെഷൻ “$name” സെർവറിൽ തുടരുന്നു, വീണ്ടും തുടരാം (തുടരുക ബട്ടൺ).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay സെ-ൽ വീണ്ടും ബന്ധിപ്പിക്കും (ശ്രമം $n/$total), സെഷൻ സെർവറിൽ തുടരുകയും വീണ്ടും തുടരുകയും ചെയ്യും…';
  }

  @override
  String sayEnding(String name) {
    return 'സെർവറിലെ സെഷൻ “$name” അവസാനിപ്പിക്കുന്നു…';
  }

  @override
  String sayEndingNew(String name) {
    return 'സെർവറിലെ സെഷൻ “$name” അവസാനിപ്പിക്കുന്നു (പുതിയ കണക്ഷൻ)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'സെർവറിലെ സെഷൻ “$name” അവസാനിപ്പിക്കാൻ ഒരു കണക്ഷൻ വീണ്ടും തുറക്കുന്നു.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host-ലെ സെഷൻ “$name” അവസാനിപ്പിക്കാനായില്ല ($error): ടാബ് അടച്ചു, എങ്കിലും അത് സെർവറിൽ തുടർന്നേക്കാം (ഈ ഹോസ്റ്റിലേക്കുള്ള അടുത്ത കണക്ഷനിൽ വേർപെടുത്തിയ നിലയിൽ വീണ്ടും പ്രത്യക്ഷപ്പെടും).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'വീണ്ടും ബന്ധിപ്പിക്കൽ റദ്ദാക്കി. സെഷൻ “$name” സെർവറിൽ തുടരുന്നു, വീണ്ടും തുടരാം (തുടരുക ബട്ടൺ).';
  }

  @override
  String sayResuming(String name) {
    return 'സെഷൻ “$name” തുടരുന്നു…';
  }

  @override
  String get errTooManyJumps => 'വളരെയധികം ജമ്പുകൾ (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'അജ്ഞാത മോഡിൽ, ഓരോ കണക്ഷനും തുറന്ന് $seconds സെക്കൻഡിനു ശേഷം സെർവർ വിച്ഛേദിക്കുന്നു';
  }

  @override
  String logServiceError(String error) {
    return 'സേവനം: $error';
  }

  @override
  String logStarting(int n) {
    return 'ആരംഭം: ആരംഭിക്കുമ്പോൾ $n ടണൽ(കൾ)';
  }

  @override
  String logCannotStart(String error) {
    return 'സേവനം ആരംഭിക്കാനായില്ല: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'ക്രമീകരണങ്ങൾ നിരസിച്ചു: $error';
  }

  @override
  String get logDirectOn =>
      'നേരിട്ടുള്ള SSH: പുതിയ SSH കണക്ഷനുകൾ DNS ടണൽ ഇല്ലാതെ നേരിട്ട് ഹോസ്റ്റുകളിലേക്ക് പോകുന്നു';

  @override
  String get logDirectOff =>
      'DNS വഴി SSH: പുതിയ SSH കണക്ഷനുകൾ DNS ടണൽ വഴി പോകുന്നു';

  @override
  String get logTransportChanged =>
      'റിസോൾവറോ എൻകോഡിംഗോ മാറി: പുതിയ ക്രമീകരണത്തോടെ സെഷൻ വീണ്ടും തുറക്കുന്നു';

  @override
  String get errLocalPort => 'ലോക്കൽ പോർട്ട് തുറക്കാനായില്ല';

  @override
  String logProbe(String encoding, String size) {
    return 'പരിശോധന: $encoding $size തിരഞ്ഞെടുത്തു';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS സെഷൻ തുറക്കുന്നു (റിസോൾവർ $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'അജ്ഞാത സെഷൻ $id തുറന്നു: ssh മാത്രം, ഓരോ കണക്ഷനും $seconds സെ';
  }

  @override
  String logOpened(int id, String ports) {
    return 'സെഷൻ $id തുറന്നു, അനുവദിച്ച പോർട്ടുകൾ: $ports';
  }

  @override
  String get logClosedForChange =>
      'റിസോൾവറോ എൻകോഡിംഗോ മാറ്റാൻ സെഷൻ അടച്ചു: വീണ്ടും തുറക്കുന്നു';

  @override
  String logSessionFailed(String reason) {
    return 'സെഷൻ പരാജയപ്പെട്ടു: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'സെഷൻ അടച്ചു: $reason';
  }

  @override
  String get logAnonEnded =>
      'അജ്ഞാത സെഷൻ അവസാനിച്ചു: പരമാവധി ദൈർഘ്യം എത്തി. പരിധിയില്ലാത്ത സെഷനുകൾക്കായി ക്രമീകരണങ്ങൾ › VPN-over-DNS അക്കൗണ്ട് എന്നതിൽ നിങ്ങളുടെ ടോക്കൺ നൽകുക.';

  @override
  String get notifAnonEndedTitle => 'അജ്ഞാത സെഷൻ അവസാനിച്ചു';

  @override
  String get notifAnonEndedBody =>
      'അജ്ഞാത സെഷന്റെ പരമാവധി ദൈർഘ്യം എത്തി. നിങ്ങളുടെ ടോക്കൺ ഉപയോഗിച്ചാൽ (ക്രമീകരണങ്ങൾ › VPN-over-DNS അക്കൗണ്ട്), സെഷനുകൾക്ക് പരിധിയില്ല.';

  @override
  String get notifDnsFailed => 'DNS കണക്ഷൻ സാധ്യമല്ല';

  @override
  String get notifDnsClosed => 'DNS സെഷൻ അടച്ചു';

  @override
  String get logReconnecting => 'യാന്ത്രികമായി വീണ്ടും ബന്ധിപ്പിക്കുന്നു…';

  @override
  String logServerMessage(String text) {
    return 'സെർവർ സന്ദേശം: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS സെർവറിൽ നിന്നുള്ള സന്ദേശം';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'ടണൽ “$name” $bind:$port-ൽ ശ്രദ്ധിക്കുന്നു → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind-ൽ ശ്രദ്ധിക്കാനായില്ല: $error';
  }

  @override
  String get notifTunnelDown => 'ടണൽ ലഭ്യമല്ല';

  @override
  String logStream(int stream, String target) {
    return 'സ്ട്രീം $stream $target-ലേക്ക് ബന്ധിപ്പിച്ചു';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target-ലേക്കുള്ള കണക്ഷൻ സെർവർ നിരസിച്ചു: $reason';
  }

  @override
  String get notifRefused => 'കണക്ഷൻ നിരസിച്ചു';

  @override
  String logServiceStopped(String error) {
    return 'സേവനം നിലച്ചു: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ഇതിനകം ഉണ്ട്: നിലനിർത്തി (തിരുത്തിയെഴുതിയില്ല)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen പരാജയപ്പെട്ടു: $error';
  }

  @override
  String keyCreated(String path) {
    return 'കീ സൃഷ്ടിച്ചു: $path';
  }

  @override
  String logTray(String error) {
    return 'മെനു ബാർ ഐക്കൺ ലഭ്യമല്ല: $error';
  }

  @override
  String get trayConnectedAnon => '● ബന്ധിപ്പിച്ചു · അജ്ഞാത';

  @override
  String trayConnectedSession(String id) {
    return '● ബന്ധിപ്പിച്ചു · സെഷൻ $id';
  }

  @override
  String get trayConnecting => '◌ ബന്ധിപ്പിക്കുന്നു…';

  @override
  String get trayIdle => '○ നിഷ്ക്രിയം';

  @override
  String trayQuota(String used, String limit) {
    return 'മാസത്തെ ട്രാഫിക്: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'ടണൽ ഇല്ല';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'വിൻഡോ തുറക്കുക';

  @override
  String get trayQuit => 'VPN-over-DNS-ൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get storeWindows => 'ക്രെഡൻഷ്യൽ മാനേജർ';

  @override
  String get storeMac => 'കീചെയിൻ';

  @override
  String get storeOther => 'സിസ്റ്റം കീചെയിൻ';

  @override
  String get persistToolsAuto => 'tmux, screen അല്ലെങ്കിൽ zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
