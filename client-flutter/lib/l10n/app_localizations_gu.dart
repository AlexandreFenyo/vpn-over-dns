// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get tabTerminal => 'ટર્મિનલ';

  @override
  String get tabHosts => 'SSH હોસ્ટ';

  @override
  String get tabTunnels => 'ટનલ';

  @override
  String get tabSettings => 'સેટિંગ્સ';

  @override
  String get tabLog => 'લૉગ';

  @override
  String get quotaReached => 'આ મહિનાનો ક્વોટા પૂરો થયો';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get save => 'સાચવો';

  @override
  String get delete => 'કાઢી નાખો';

  @override
  String get edit => 'સંપાદિત કરો';

  @override
  String get paste => 'પેસ્ટ કરો';

  @override
  String get copy => 'કૉપિ કરો';

  @override
  String get close => 'બંધ કરો';

  @override
  String get ok => 'ઠીક છે';

  @override
  String get accept => 'સ્વીકારો';

  @override
  String get refuse => 'નકારો';

  @override
  String get replaceKey => 'કી બદલો';

  @override
  String get none => 'કોઈ નહીં';

  @override
  String get requiredField => 'જરૂરી';

  @override
  String get portRange => 'પોર્ટ 1 થી 65535';

  @override
  String get add => '+ ઉમેરો';

  @override
  String get forget => 'ભૂલી જાઓ';

  @override
  String get port => 'પોર્ટ';

  @override
  String get legendDown => 'પ્રાપ્ત';

  @override
  String get legendUp => 'મોકલેલ';

  @override
  String get stateConnected => 'જોડાયેલ';

  @override
  String stateAnonPerConn(int seconds) {
    return 'અનામી · દર કનેક્શન દીઠ $seconds s';
  }

  @override
  String stateAnonCut(String time) {
    return 'અનામી · કપાશે $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'સેશન $id · $duration';
  }

  @override
  String get stateConnecting => 'જોડાઈ રહ્યું છે…';

  @override
  String get stateProbing => 'રિઝોલ્વરની તપાસ';

  @override
  String get stateDirect => 'સીધું SSH';

  @override
  String get stateDirectSub => 'DNS ટનલ વિના · રાઉટેડ નેટવર્ક';

  @override
  String get stateIdle => 'નિષ્ક્રિય';

  @override
  String get stateIdleSub => 'પહેલા કનેક્શન પર સેશન ખુલશે';

  @override
  String get connect => 'જોડો';

  @override
  String get disconnect => 'ડિસ્કનેક્ટ કરો';

  @override
  String get directTipIdle =>
      'જ્યારે નેટવર્ક ઇન્ટરનેટ સુધી રાઉટ થયેલું હોય: નવા SSH ટર્મિનલ DNS માંથી પસાર થયા વિના સીધા હોસ્ટ સાથે જોડાય છે (ઘણું ઝડપી). ટનલ ટૅબના ટનલ હંમેશાં DNS દ્વારા જ જાય છે.';

  @override
  String get directTipBusy =>
      'સીધા SSH પર જવા માટે પહેલા DNS સેશન ડિસ્કનેક્ટ કરો';

  @override
  String get directLabel => 'સીધું SSH, DNS વિના (રાઉટેડ નેટવર્ક)';

  @override
  String get windowMinute => 'છેલ્લી મિનિટ';

  @override
  String get windowHour => 'છેલ્લો કલાક';

  @override
  String get windowDay => 'છેલ્લો દિવસ';

  @override
  String get windowAll => 'શરૂ થયા પછીથી';

  @override
  String get metricRtt => 'જવા-આવવાનો સમય';

  @override
  String get metricLoss => 'નુકસાન';

  @override
  String get metricQps => 'વિનંતી/સે';

  @override
  String get metricInFlight => 'માર્ગમાં';

  @override
  String get metricEncoding => 'એન્કોડિંગ';

  @override
  String get metricResolver => 'રિઝોલ્વર';

  @override
  String get systemLower => 'સિસ્ટમ';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening સાંભળી રહ્યા છે · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n કનેક્શન',
      one: '$n કનેક્શન',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'કોઈ ટનલ સાંભળતો નથી';

  @override
  String get listeningLower => 'સાંભળી રહ્યું છે';

  @override
  String get quotaMonth => 'આ મહિનાનો ટ્રાફિક';

  @override
  String get quotaNote => 'ટનલમાં પ્રાપ્ત + મોકલેલ · દર મહિનાની 1 તારીખે શૂન્ય';

  @override
  String get gaugeUnit => 'KBIT/S · પ્રાપ્ત';

  @override
  String gaugeSemantics(String down, String up) {
    return 'ગતિ: $down kbit/s પ્રાપ્ત, $up kbit/s મોકલેલ';
  }

  @override
  String peakRate(String rate) {
    return 'ટોચ $rate kbit/s';
  }

  @override
  String get appStopped => 'ઍપ બંધ હતી';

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
    return '$h ક $m મિ';
  }

  @override
  String durM(int m) {
    return '$m મિ';
  }

  @override
  String durS(int s) {
    return '$s સે';
  }

  @override
  String get encTitle => 'DNS જવાબોનું એન્કોડિંગ';

  @override
  String get encIntro =>
      'સર્વરથી આવતો ડેટા DNS જવાબોમાં પ્રવાસ કરે છે. એન્કોડિંગ કહે છે કે કયા સ્વરૂપમાં. દરેક કનેક્શન પર ઍપ સૌથી કાર્યક્ષમથી સૌથી સહનશીલ સુધી અજમાવે છે અને તમારું રિઝોલ્વર જેને અખંડ પસાર થવા દે તે પહેલું રાખે છે.';

  @override
  String get encRowRaw => 'કાચા બાઇટ: સૌથી ઝડપી';

  @override
  String get encRowB64 => 'base64, જો રિઝોલ્વર છપાય નહીં તેવા બાઇટ બગાડે';

  @override
  String get encRowAaaa => 'IPv6 સરનામાં, જો TXT જવાબો ફિલ્ટર થતા હોય';

  @override
  String get encRowA => 'IPv4 સરનામાં: બધે ચાલે, સૌથી ધીમું';

  @override
  String get encType => 'પ્રકાર';

  @override
  String get encThroughputHead => 'ગતિ. ';

  @override
  String get encThroughputBody =>
      'સ્તંભો દરેક જવાબ દીઠ ઉપયોગી ડેટા આપે છે. ડાઉનલોડ ગતિ લગભગ તેના પ્રમાણમાં હોય છે: સમાન સંખ્યાની વિનંતીઓ પર txt-raw, a કરતાં લગભગ 4,5 ગણું ઝડપી છે. અપલોડ દિશા (દર વિનંતી 128 બાઇટ) એન્કોડિંગ પર આધાર રાખતી નથી.';

  @override
  String get enc1232Head => '1232 અથવા 512. ';

  @override
  String get enc1232Body =>
      'જવાબનું જે કદ તમારા સુધીનો માર્ગ પસાર થવા દે છે: EDNS સાથે 1232 બાઇટ, નહીંતર 512 (લગભગ ત્રણ ગણી ઓછી ગતિ).';

  @override
  String get encForceHead => 'એન્કોડિંગ ફરજિયાત કરવું ';

  @override
  String get encForceBody =>
      '(સેટિંગ્સ › ઉન્નત) ત્યારે જ ઉપયોગી છે જ્યારે “auto” ખોટું પસંદ કરે. રિઝોલ્વર માટે બહુ મહત્ત્વાકાંક્ષી એન્કોડિંગથી નુકસાન થાય છે, અથવા કનેક્શન જ થતું નથી.';

  @override
  String get encNoSession =>
      'કોઈ સેશન ખુલ્લું નથી: એન્કોડિંગ આગામી કનેક્શન પર પસંદ થશે.';

  @override
  String get welcome => 'VPN-over-DNS માં આપનું સ્વાગત છે';

  @override
  String get welcomeSub =>
      'તમારા TCP કનેક્શન DNS દ્વારા જાય છે, જ્યાં બાકી બધું અવરોધિત છે.';

  @override
  String get cardAccount => 'મારા ખાતા સાથે';

  @override
  String get cardAccountText =>
      'તમારા બધા માન્ય પોર્ટ, સમયમર્યાદા વિના. પોર્ટલ પર ટોકન બનાવો, પછી અહીં પેસ્ટ કરો.';

  @override
  String get cardAnon => 'અનામી અજમાયશ';

  @override
  String get cardAnonText =>
      'ખાતા વિના: ફક્ત ssh (પોર્ટ 22), સેશન 2 મિનિટ પછી કપાઈ જાય છે.';

  @override
  String get apiToken => 'API ટોકન';

  @override
  String get noTokenYet =>
      'હજી ટોકન નથી? Google સાથે પોર્ટલ https://www.vpnoverdns.com પર લૉગ ઇન કરો.';

  @override
  String get openPortal => 'સાઇન ઇન કરો અથવા એકાઉન્ટ બનાવો';

  @override
  String get tokenRefusedTitle => 'ટોકન નકારાયું';

  @override
  String get tokenRefused =>
      'આ ટોકન હવે માન્ય નથી: તે કાઢી નાખવામાં આવ્યું છે, અથવા તમારું ખાતું કાઢી નાખવામાં આવ્યું છે. પોર્ટલ પર નવું ટોકન બનાવો અને તેને સેટિંગ્સ › VPN-over-DNS ખાતું માં સાચવો, અથવા અનામી મોડ પર જાઓ.';

  @override
  String get anonInfo =>
      'અનામી અજમાયશ તમારી પસંદગીના મશીનના પોર્ટ 22 સુધી 2 મિનિટનું સેશન ખોલે છે. મફત ખાતું આ મર્યાદાઓ દૂર કરે છે.';

  @override
  String get pathTest => 'DNS માર્ગની ચકાસણી';

  @override
  String get inProgress => 'ચાલુ છે…';

  @override
  String testResult(String resolver, int ms) {
    return 'રિઝોલ્વર $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'જવાબ નથી';

  @override
  String get testingText =>
      'તમારા રિઝોલ્વર દ્વારા VPN-over-DNS સર્વર પર થોડી વિનંતીઓ…';

  @override
  String get testOkText => 'સર્વર તમારા રિઝોલ્વર દ્વારા જવાબ આપે છે.';

  @override
  String get testFailText =>
      'તમારું રિઝોલ્વર ટનલની વિનંતીઓ આગળ મોકલતું નથી: સેટિંગ્સમાં બીજું પસંદ કરો.';

  @override
  String get continueButton => 'ચાલુ રાખો';

  @override
  String get tokenInvalid =>
      'અમાન્ય ટોકન: તે vod3_ થી શરૂ થાય છે અને પોર્ટલ પરથી મળે છે';

  @override
  String get permanentTunnels => 'કાયમી ટનલ';

  @override
  String get tunnelsIntro =>
      '“શરૂઆતમાં” વાળા ટનલ ઍપ શરૂ થતાં જ સાંભળવા લાગે છે. DNS સેશન ફક્ત પહેલા સ્થાનિક કનેક્શન પર ખુલે છે, પછી થોડી મિનિટ કનેક્શન ન હોય તો બંધ થઈ જાય છે.';

  @override
  String get newTunnelButton => '+ નવો ટનલ';

  @override
  String get noTunnelExample =>
      'કોઈ ટનલ નથી. ઉદાહરણ: સ્થાનિક પોર્ટ 2222 થી mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: તમારું ખાતું ફક્ત પોર્ટ $ports ને મંજૂરી આપે છે (પોર્ટ $port નકારાશે). પોર્ટ પોર્ટલ પર ગોઠવાય છે.';
  }

  @override
  String get colName => 'નામ';

  @override
  String get colLocal => 'સ્થાનિક સાંભળવું';

  @override
  String get colDest => 'ગંતવ્ય';

  @override
  String get colAuto => 'શરૂઆતમાં';

  @override
  String get colState => 'સ્થિતિ';

  @override
  String get colTraffic => 'ટ્રાફિક';

  @override
  String get stoppedLower => 'બંધ';

  @override
  String get portBusy => 'સ્થાનિક પોર્ટ વ્યસ્ત';

  @override
  String get errorLower => 'ભૂલ';

  @override
  String cutSuffix(String time) {
    return ' · કપાશે $time';
  }

  @override
  String get deleteTunnelTitle => 'ટનલ કાઢી નાખવો?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” હવે સાંભળશે નહીં.';
  }

  @override
  String get newTunnelTitle => 'નવો ટનલ';

  @override
  String get editTunnelTitle => 'ટનલ સંપાદિત કરો';

  @override
  String get tunnelNameHint => 'ઘરનું SSH';

  @override
  String get bindAddress => 'સાંભળવાનું સરનામું';

  @override
  String get localPort => 'સ્થાનિક પોર્ટ';

  @override
  String get bindHelp =>
      '127.0.0.1: ફક્ત આ મશીન; 0.0.0.0: આખું સ્થાનિક નેટવર્ક.';

  @override
  String get destination => 'ગંતવ્ય (નામ અથવા સરનામું)';

  @override
  String get listenAtStart => 'ઍપ શરૂ થતાં સાંભળો';

  @override
  String get nameDestRequired => 'નામ અને ગંતવ્ય જરૂરી છે';

  @override
  String get portsBetween => 'પોર્ટ 1 અને 65535 વચ્ચે';

  @override
  String get copyForSupport => 'સપોર્ટ માટે કૉપિ કરો';

  @override
  String get logCopied => 'લૉગ કૉપિ થયો';

  @override
  String get searchLabel => 'શોધો';

  @override
  String get searchHint => 'નામ, સરનામું…';

  @override
  String get unnamed => '(નામ વિના)';

  @override
  String get unsavedChanges => 'સાચવ્યા વિનાના ફેરફારો';

  @override
  String get duplicateTip => 'હોસ્ટની નકલ બનાવો (નામ પછી #1, #2…)';

  @override
  String get deleteHostTip => 'હોસ્ટ કાઢી નાખો';

  @override
  String get newHostButton => '+ નવો હોસ્ટ';

  @override
  String importTip(String path) {
    return '$path માંથી હોસ્ટ આયાત કરે છે';
  }

  @override
  String importButton(String path) {
    return '$path આયાત કરો';
  }

  @override
  String emptyHosts(String path) {
    return 'એક હોસ્ટ ઉમેરો, અથવા તમારું $path આયાત કરો.';
  }

  @override
  String get hostBase => 'હોસ્ટ';

  @override
  String get deleteHostTitle => 'હોસ્ટ કાઢી નાખવો?';

  @override
  String deleteHostBody(String name) {
    return '“$name” અને તેના સાચવેલા ગુપ્ત ડેટા કાઢી નાખવામાં આવશે.';
  }

  @override
  String importNotFound(String path) {
    return '$path મળ્યું નથી';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path માંથી $n હોસ્ટ આયાત થયા',
      one: '$path માંથી $n હોસ્ટ આયાત થયો',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'ના';

  @override
  String get persistAuto => 'Auto (tmux, નહીંતર screen, નહીંતર zellij)';

  @override
  String get persistTitle => 'સર્વર પર સ્થાયી સેશન';

  @override
  String get sessionName => 'સેશનનું નામ';

  @override
  String get persistHelpOff =>
      'સ્થાયી સેશન સાથે, કનેક્શન તૂટે ત્યારે પણ તમારા પ્રોગ્રામ સર્વર પર ચાલતા રહે છે અને સેશન ફરી શરૂ કરી શકાય છે: ઍપ પોતે ફરી જોડાય છે અને તમને તમારી સ્ક્રીન પાછી મળે છે.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'આ હોસ્ટનું દરેક ટર્મિનલ સર્વર પર પોતાનું સેશન ધરાવે છે: “$name-1”, “$name-2”… (પહેલો ખાલી નંબર), ન હોય તો બનાવાય છે (શરૂઆતનો આદેશ ફક્ત તે બને ત્યારે ચાલે છે). કનેક્શન તૂટે ત્યારે: આપમેળે ફરી જોડાણ, 4 મિનિટમાં વધુમાં વધુ 8 પ્રયાસ. બંધ કરેલું ટર્મિનલ તેનું સેશન સર્વર પર છોડી દે છે: આગલું ટર્મિનલ તેને ફરી શોધી લે છે. $autoNoteસેશન બંધ કર્યા વિના બહાર નીકળવા માટે: ડિટેચ કરો (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto સર્વર પર ઇન્સ્ટૉલ કરેલું પહેલું સાધન લે છે; કોઈ ન હોય તો સામાન્ય શેલ.';

  @override
  String fillIn(String fields) {
    return 'ભરવાનું બાકી: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'ભરવાનું બાકી (સાચવેલી સેટિંગ્સ): $fields';
  }

  @override
  String get openSavedTip =>
      'સાચવેલી સેટિંગ્સ સાથે ટર્મિનલ ખોલે છે; તમારા ફેરફારો ફોર્મમાં જ રહે છે';

  @override
  String get openWithoutSave => 'સાચવ્યા વિના ટર્મિનલ ખોલો';

  @override
  String get openTerminal => 'ટર્મિનલ ખોલો';

  @override
  String get newHostTitle => 'નવો હોસ્ટ';

  @override
  String get unsavedBanner => '● સાચવ્યા વિનાના ફેરફારો';

  @override
  String get cancelChangesTip =>
      'ફેરફારો રદ કરો: ફોર્મ સાચવેલી સેટિંગ્સ પર પાછું જાય છે';

  @override
  String fillBeforeSave(String fields) {
    return 'સાચવતા પહેલા ભરો: $fields';
  }

  @override
  String get displayName => 'દર્શાવાતું નામ';

  @override
  String get hostField => 'હોસ્ટ (નામ અથવા IPv4 / IPv6 સરનામું)';

  @override
  String get userField => 'વપરાશકર્તા';

  @override
  String get authTitle => 'પ્રમાણીકરણ';

  @override
  String get authInherit => 'ડિફૉલ્ટ';

  @override
  String get authKey => 'SSH કી';

  @override
  String get authPassword => 'પાસવર્ડ';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir ની કી';
  }

  @override
  String get privateKey => 'ખાનગી કી';

  @override
  String passphraseLabel(String store) {
    return 'પાસફ્રેઝ ($store માં રાખવામાં આવે છે; ખાલી: કી માં હોય તો પૂછાય છે)';
  }

  @override
  String passwordLabel(String store) {
    return 'પાસવર્ડ ($store માં રાખવામાં આવે છે; ખાલી: દરેક કનેક્શન પર પૂછાય છે)';
  }

  @override
  String get noPublicKey => 'બાજુમાં કોઈ સાર્વજનિક કી (.pub) નથી';

  @override
  String get copyPublicKey => 'સાર્વજનિક કી કૉપિ કરો';

  @override
  String get publicKeyCopied => 'સાર્વજનિક કી કૉપિ થઈ';

  @override
  String get generateKey => 'નવી કી બનાવો';

  @override
  String inheritText(String value) {
    return 'ડિફૉલ્ટ પ્રમાણીકરણ, સેટિંગ્સમાં નક્કી કરેલું: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'કી $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir ની સ્ટાન્ડર્ડ કી (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, પછી id_ecdsa, પછી id_rsa અજમાવે છે.';
  }

  @override
  String get fingerprintLabel => 'સર્વરની ફિંગરપ્રિન્ટ:';

  @override
  String get fingerprintNone => 'પહેલા કનેક્શન પર સાચવાશે';

  @override
  String fingerprintSeen(String date) {
    return '· $date એ જોઈ';
  }

  @override
  String get forwardsTitle => 'આ હોસ્ટનું ફોરવર્ડિંગ (SSH સેશનમાં)';

  @override
  String get forwardsNone =>
      'કોઈ નહીં. સ્થાનિક (-L): આ મશીનનો એક પોર્ટ સર્વરને દેખાતા સરનામા સુધી; દૂરસ્થ (-R): સર્વરનો એક પોર્ટ આ મશીન સુધી.';

  @override
  String get startupCommand => 'શરૂઆતનો આદેશ';

  @override
  String get jumpHost => 'જમ્પ હોસ્ટ (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (સેકન્ડ, 0: કોઈ નહીં)';

  @override
  String get themeAndFont => 'ટર્મિનલની થીમ અને ફૉન્ટ';

  @override
  String get themeNight => 'રાત્રિ';

  @override
  String get themeLight => 'આછી';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size પૉઇન્ટ';
  }

  @override
  String get fwdLocal => 'સ્થાનિક -L';

  @override
  String get fwdRemote => 'દૂરસ્થ -R';

  @override
  String get portHint => 'પોર્ટ';

  @override
  String get destHostHint => 'ગંતવ્ય હોસ્ટ';

  @override
  String get hostOnlyProblem => 'ફક્ત હોસ્ટ: પોર્ટ જમણી બાજુના ખાનામાં જાય છે';

  @override
  String get removeForward => 'ફોરવર્ડિંગ કાઢી નાખો';

  @override
  String get missName => 'દર્શાવાતું નામ';

  @override
  String get missHost => 'હોસ્ટ';

  @override
  String get missPort => 'માન્ય પોર્ટ';

  @override
  String get missUser => 'વપરાશકર્તા';

  @override
  String get missKey => 'ખાનગી કી';

  @override
  String get missForwards => 'ફોરવર્ડિંગ (પોર્ટ 1 થી 65535, ગંતવ્ય હોસ્ટ)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS ખાતું';

  @override
  String get apiTokenCreated => 'API ટોકન (પોર્ટલ પર બનાવેલ)';

  @override
  String get saveToken => 'ટોકન સાચવો';

  @override
  String allowedPorts(String ports) {
    return 'માન્ય પોર્ટ: $ports';
  }

  @override
  String get anonymousMode => 'અનામી મોડ (ફક્ત ssh, 2 મિનિટના સેશન)';

  @override
  String get tokenRemoved => 'ટોકન કાઢી નાખ્યો';

  @override
  String tokenSaved(String store) {
    return 'ટોકન $store માં સાચવાયો';
  }

  @override
  String get cardResolver => 'DNS રિઝોલ્વર';

  @override
  String get resolverNote => 'ગતિ પર સૌથી વધુ અસર રિઝોલ્વરની પડે છે.';

  @override
  String get measuring => 'માપી રહ્યું છે…';

  @override
  String get measureAll => 'બધું માપો';

  @override
  String get enterResolverIp => 'રિઝોલ્વરનું IP સરનામું લખો, પછી Enter દબાવો';

  @override
  String get invalidIp => 'અમાન્ય IP સરનામું';

  @override
  String resolverUsed(String ip) {
    return 'રિઝોલ્વર $ip વપરાય છે';
  }

  @override
  String resolverSystem(String addr) {
    return 'સિસ્ટમ ($addr)';
  }

  @override
  String get notFoundLower => 'મળ્યું નથી';

  @override
  String get resolverCustom => 'કસ્ટમ';

  @override
  String get customHint => 'રિઝોલ્વરનું IP સરનામું, પછી Enter';

  @override
  String get fasterResolver => 'વધુ ઝડપી રિઝોલ્વર';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best સરેરાશ $ms ms માં જવાબ આપે છે.\nજે તમે વાપરો છો તે $current $status.\n\nબદલવાથી ચાલુ સેશન ફરી ખુલશે.';
  }

  @override
  String get notMeasured => 'માપવામાં આવ્યું નથી';

  @override
  String answersIn(int ms) {
    return '$ms ms માં જવાબ આપે છે';
  }

  @override
  String get answersBadly => 'બરાબર જવાબ આપતું નથી';

  @override
  String staySame(String name) {
    return '$name પર જ રહો';
  }

  @override
  String switchTo(String name) {
    return '$name પર જાઓ';
  }

  @override
  String systemNamed(String addr) {
    return 'સિસ્ટમ ($addr)';
  }

  @override
  String get noReplyFilter => 'જવાબ નથી (ટનલ ફિલ્ટર થાય છે?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % ગુમ થયા';
  }

  @override
  String get cardSshAuth => 'ડિફૉલ્ટ SSH પ્રમાણીકરણ';

  @override
  String get sshAuthNote =>
      '“ડિફૉલ્ટ” પર ગોઠવેલા હોસ્ટ તેનો ઉપયોગ કરે છે (નવા હોસ્ટની પસંદગી).';

  @override
  String get cardApplication => 'ઍપ્લિકેશન';

  @override
  String get launchAtLogin =>
      'લૉગ ઇન વખતે શરૂ કરો (વિન્ડો છુપાયેલી, ટનલ સાંભળતા)';

  @override
  String get stayMenuBar => 'વિન્ડો બંધ કરતા મેનૂ બારમાં રહો';

  @override
  String get stayTray => 'વિન્ડો બંધ કરતા સૂચના વિસ્તારમાં રહો';

  @override
  String get autoReconnect => 'કનેક્શન દરમિયાન સેશન તૂટે તો આપમેળે ફરી જોડાઓ';

  @override
  String get notifyOnDrop => 'ટનલ અથવા સેશન તૂટે ત્યારે સૂચના';

  @override
  String get cardAdvanced => 'ઉન્નત';

  @override
  String get parallel => 'સમાંતર';

  @override
  String get maxRate => 'મહત્તમ વિનંતી/સે';

  @override
  String get closeAfter => 'આટલા પછી સેશન બંધ કરો (કનેક્શન વિનાની મિનિટ)';

  @override
  String get verboseLog => 'વિગતવાર લૉગ';

  @override
  String get advancedNote =>
      'પ્રતિ સેકન્ડ 400 વિનંતીથી વધુ પર, જાહેર રિઝોલ્વર સર્વરના સરનામાની ગતિ મર્યાદિત કરે છે. એન્કોડિંગ તરત લાગુ પડે છે (સેશન ફરી ખુલે છે); બાકીની સેટિંગ્સ આગામી સેશનથી.';

  @override
  String get resolverSystemName => 'સિસ્ટમ';

  @override
  String get copiedClipboard => 'ક્લિપબોર્ડ પર કૉપિ થયું';

  @override
  String get resume => 'ફરી શરૂ કરો';

  @override
  String get reconnectPersistTip => 'ફરી જોડાઓ અને સેશન પાછું મેળવો';

  @override
  String get reconnectTip => 'ફરી જોડાઓ';

  @override
  String detachedTitle(String name) {
    return 'સેશન “$name” અલગ કર્યું';
  }

  @override
  String detachedBody(String host) {
    return 'તે $host પર ચાલુ રહે છે અને તમે જ્યાં છોડ્યું હતું ત્યાંથી ફરી શરૂ કરી શકાય છે.';
  }

  @override
  String get resumeSession => 'સેશન ફરી શરૂ કરો';

  @override
  String get statusConnectingDirect => 'સીધું કનેક્શન…';

  @override
  String get statusConnectingDns => 'DNS ટનલ દ્વારા જોડાઈ રહ્યું છે…';

  @override
  String get statusViaDirect => 'સીધું SSH, DNS વિના';

  @override
  String get statusViaDns => 'DNS ટનલ દ્વારા';

  @override
  String statusFingerprint(String via) {
    return '$via · ફિંગરપ્રિન્ટ ચકાસાઈ';
  }

  @override
  String statusPersistent(String name) {
    return 'સ્થાયી સેશન “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'અનામી કનેક્શન $time માં કપાશે';
  }

  @override
  String get statusEnded => 'સેશન પૂરું';

  @override
  String statusDetached(String name) {
    return 'સેશન “$name” અલગ કર્યું';
  }

  @override
  String get statusOnServer => 'તે સર્વર પર ચાલુ રહે છે';

  @override
  String get statusFailed => 'કનેક્શન નિષ્ફળ';

  @override
  String get closeSshTip => 'SSH સેશન બંધ કરો';

  @override
  String endSessionTitle(String name) {
    return 'સેશન “$name” પૂરું કરવું?';
  }

  @override
  String endSessionBody(String host) {
    return '$host પર આ સેશનમાં ચાલતા પ્રોગ્રામ બંધ કરવામાં આવશે.';
  }

  @override
  String get endSessionNotConnected =>
      'ટૅબ જોડાયેલું નથી: આ માટે એક કનેક્શન ફરી ખોલવામાં આવશે (સાચવેલા ન હોય તો પાસવર્ડ અથવા પાસફ્રેઝ પૂછાશે). નિષ્ફળ જાય તો પણ ટૅબ બંધ થાય છે અને સેશન સર્વર પર રહી શકે છે.';

  @override
  String get endButton => 'પૂરું કરો';

  @override
  String get detachButton => 'અલગ કરો';

  @override
  String get detachTip =>
      'ટૅબ રહે છે; સેશન સર્વર પર ચાલુ રહે છે અને ફરી શરૂ કરી શકાશે';

  @override
  String endTip(String name) {
    return 'સર્વર પર સેશન “$name” બંધ કરે છે અને ટૅબ બંધ કરે છે';
  }

  @override
  String get allTerminals => 'બધા ટર્મિનલ';

  @override
  String newTerminalTo(String host) {
    return '$host માટે નવું ટર્મિનલ';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH હોસ્ટમાં ભરો: $fields';
  }

  @override
  String get newTerminal => 'નવું ટર્મિનલ';

  @override
  String hostIncomplete(String host) {
    return '$host (પૂરું કરવાનું બાકી)';
  }

  @override
  String get noHostMenu => 'કોઈ હોસ્ટ નથી: “SSH હોસ્ટ” માં ઉમેરો';

  @override
  String get noSession => 'કોઈ SSH સેશન ખુલ્લું નથી';

  @override
  String get chooseHostDirect =>
      'એક હોસ્ટ પસંદ કરો: સીધું SSH કનેક્શન, DNS ટનલ વિના.';

  @override
  String get chooseHostDns =>
      'એક હોસ્ટ પસંદ કરો: કનેક્શન DNS ટનલ દ્વારા જાય છે.';

  @override
  String get manageHosts => 'હોસ્ટ મેનેજ કરો';

  @override
  String get prevTerminals => 'પાછલા ટર્મિનલ';

  @override
  String get nextTerminals => 'આગલા ટર્મિનલ';

  @override
  String get toAdd => 'પૂરું કરવાનું બાકી';

  @override
  String sayDetachedHost(String name, String host) {
    return 'સેશન “$name” અલગ કર્યું: તે $host પર ચાલુ રહે છે અને ફરી શરૂ કરી શકાશે (ફરી શરૂ કરો બટન).';
  }

  @override
  String sayDetached(String name) {
    return 'સેશન “$name” અલગ કર્યું: તે સર્વર પર ચાલુ રહે છે અને ફરી શરૂ કરી શકાશે (ફરી શરૂ કરો બટન).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS ટનલ દ્વારા $host:$port સાથે જોડાઈ રહ્યું છે…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH સેશન $seconds s માં સ્થાપિત થયું';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'સ્થાયી સેશન “$name” ($tool): કનેક્શન તૂટે તો તે સર્વર પર ચાલુ રહે છે અને ફરી જોડાતા ફરી શરૂ થશે.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. સેશન “$name” સર્વર પર ચાલુ રહે છે: ફરી શરૂ કરો તેને ફરી ખોલે છે ($seconds s માટે), તમારો ટોકન મર્યાદા દૂર કરે છે.';
  }

  @override
  String sayDisconnected(String name) {
    return 'ડિસ્કનેક્ટ થયું. સેશન “$name” સર્વર પર ચાલુ રહે છે અને ફરી શરૂ કરી શકાશે (ફરી શરૂ કરો બટન).';
  }

  @override
  String get sayConnectionLost => 'કનેક્શન તૂટ્યું';

  @override
  String get sayEnded => 'સેશન પૂરું.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. અમર્યાદિત કનેક્શન માટે સેટિંગ્સ › VPN-over-DNS ખાતામાં તમારો ટોકન દાખલ કરો અને “અનામી મોડ” નું ચિહ્ન કાઢો.';
  }

  @override
  String sayFailed(String error) {
    return 'નિષ્ફળ: $error';
  }

  @override
  String sayJump(String host) {
    return '$host દ્વારા જમ્પ…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port સાથે સીધું કનેક્શન (DNS ટનલ વિના)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'કી મળી નથી: $path';
  }

  @override
  String askPassword(String host) {
    return '$host નો પાસવર્ડ';
  }

  @override
  String askPassphrase(String path) {
    return 'કી $path નો પાસફ્રેઝ';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'કી $path વાંચી શકાતી નથી: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host ની કી બદલાઈ ગઈ છે!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host સાથે પહેલું કનેક્શન';
  }

  @override
  String get hostKeyChangedBody =>
      'રજૂ કરેલી કી સાચવેલી કી કરતાં અલગ છે. આ હુમલો (વચ્ચે અટકાવવું) અથવા સર્વરનું ફરી ઇન્સ્ટૉલેશન હોઈ શકે.';

  @override
  String get hostKeyFirstBody =>
      'સ્વીકારતા પહેલા સર્વરની કીની ફિંગરપ્રિન્ટ ચકાસો:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'સાચવેલી: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'સ્થાનિક ફોરવર્ડિંગ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'પોર્ટ $port નું દૂરસ્થ ફોરવર્ડિંગ સર્વરે નકાર્યું';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'દૂરસ્થ ફોરવર્ડિંગ: સર્વરનો પોર્ટ $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'ફોરવર્ડિંગ $type $listen શક્ય નથી: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries પ્રયાસો પછી છોડી દીધું. સેશન “$name” સર્વર પર ચાલુ રહે છે અને ફરી શરૂ કરી શકાશે (ફરી શરૂ કરો બટન).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay s માં ફરી જોડાણ (પ્રયાસ $n/$total), સેશન સર્વર પર ચાલુ રહે છે અને ફરી શરૂ થશે…';
  }

  @override
  String sayEnding(String name) {
    return 'સર્વર પર સેશન “$name” પૂરું કરી રહ્યું છે…';
  }

  @override
  String sayEndingNew(String name) {
    return 'સર્વર પર સેશન “$name” પૂરું કરી રહ્યું છે (નવું કનેક્શન)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'સર્વર પર સેશન “$name” પૂરું કરવા માટે એક કનેક્શન ફરી ખોલવામાં આવે છે.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host પર સેશન “$name” પૂરું કરી શકાયું નથી ($error): ટૅબ બંધ છે, પણ તે સર્વર પર ચાલુ રહી શકે છે (આ હોસ્ટ સાથેના આગલા કનેક્શન પર તે અલગ કરેલા તરીકે ફરી દેખાશે).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'ફરી જોડાણ રદ. સેશન “$name” સર્વર પર ચાલુ રહે છે અને ફરી શરૂ કરી શકાશે (ફરી શરૂ કરો બટન).';
  }

  @override
  String sayResuming(String name) {
    return 'સેશન “$name” ફરી શરૂ થઈ રહ્યું છે…';
  }

  @override
  String get errTooManyJumps => 'બહુ વધારે જમ્પ (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'અનામી મોડમાં, સર્વર દરેક કનેક્શનને ખુલ્યાના $seconds s પછી કાપી નાખે છે';
  }

  @override
  String logServiceError(String error) {
    return 'સેવા: $error';
  }

  @override
  String logStarting(int n) {
    return 'શરૂઆત: શરૂઆતમાં $n ટનલ';
  }

  @override
  String logCannotStart(String error) {
    return 'સેવા શરૂ કરી શકાઈ નથી: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'સેટિંગ્સ નકારાઈ: $error';
  }

  @override
  String get logDirectOn =>
      'સીધું SSH: નવા SSH કનેક્શન DNS ટનલ વિના સીધા હોસ્ટ પર જાય છે';

  @override
  String get logDirectOff =>
      'DNS દ્વારા SSH: નવા SSH કનેક્શન DNS ટનલ દ્વારા જાય છે';

  @override
  String get logTransportChanged =>
      'રિઝોલ્વર અથવા એન્કોડિંગ બદલાયું: નવી સેટિંગ્સ સાથે સેશન ફરી ખુલે છે';

  @override
  String get errLocalPort => 'સ્થાનિક પોર્ટ ખોલી શકાયો નથી';

  @override
  String logProbe(String encoding, String size) {
    return 'તપાસ: $encoding $size પસંદ થયું';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS સેશન ખુલી રહ્યું છે (રિઝોલ્વર $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'અનામી સેશન $id ખુલ્યું: ફક્ત ssh, કનેક્શન દીઠ $seconds s';
  }

  @override
  String logOpened(int id, String ports) {
    return 'સેશન $id ખુલ્યું, માન્ય પોર્ટ: $ports';
  }

  @override
  String get logClosedForChange =>
      'રિઝોલ્વર અથવા એન્કોડિંગ બદલવા માટે સેશન બંધ કર્યું: ફરી ખુલી રહ્યું છે';

  @override
  String logSessionFailed(String reason) {
    return 'સેશન નિષ્ફળ: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'સેશન બંધ: $reason';
  }

  @override
  String get logAnonEnded =>
      'અનામી સેશન પૂરું: મહત્તમ સમય પહોંચાયો. અમર્યાદિત સેશન માટે સેટિંગ્સ › VPN-over-DNS ખાતામાં તમારો ટોકન દાખલ કરો.';

  @override
  String get notifAnonEndedTitle => 'અનામી સેશન પૂરું';

  @override
  String get notifAnonEndedBody =>
      'અનામી સેશનનો મહત્તમ સમય પહોંચાયો. તમારા ટોકન (સેટિંગ્સ › VPN-over-DNS ખાતું) સાથે સેશનની કોઈ મર્યાદા નથી.';

  @override
  String get notifDnsFailed => 'DNS કનેક્શન શક્ય નથી';

  @override
  String get notifDnsClosed => 'DNS સેશન બંધ થયું';

  @override
  String get logReconnecting => 'આપમેળે ફરી જોડાઈ રહ્યું છે…';

  @override
  String logServerMessage(String text) {
    return 'સર્વરનો સંદેશ: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS સર્વરનો સંદેશ';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'ટનલ “$name” $bind:$port પર સાંભળી રહ્યો છે → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind પર સાંભળવું શક્ય નથી: $error';
  }

  @override
  String get notifTunnelDown => 'ટનલ ઉપલબ્ધ નથી';

  @override
  String logStream(int stream, String target) {
    return 'સ્ટ્રીમ $stream $target સાથે જોડાયો';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target સાથેનું કનેક્શન સર્વરે નકાર્યું: $reason';
  }

  @override
  String get notifRefused => 'કનેક્શન નકારાયું';

  @override
  String logServiceStopped(String error) {
    return 'સેવા બંધ થઈ: $error';
  }

  @override
  String keyExists(String path) {
    return '$path પહેલેથી છે: રાખી (ફરી લખાઈ નથી)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen નિષ્ફળ ગયું: $error';
  }

  @override
  String keyCreated(String path) {
    return 'કી બની: $path';
  }

  @override
  String logTray(String error) {
    return 'મેનૂ બારનું આઇકન ઉપલબ્ધ નથી: $error';
  }

  @override
  String get trayConnectedAnon => '● જોડાયેલ · અનામી';

  @override
  String trayConnectedSession(String id) {
    return '● જોડાયેલ · સેશન $id';
  }

  @override
  String get trayConnecting => '◌ જોડાઈ રહ્યું છે…';

  @override
  String get trayIdle => '○ નિષ્ક્રિય';

  @override
  String trayQuota(String used, String limit) {
    return 'આ મહિનાનો ટ્રાફિક: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'કોઈ ટનલ નથી';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · પોર્ટ $port — $state';
  }

  @override
  String get trayOpenWindow => 'વિન્ડો ખોલો';

  @override
  String get trayQuit => 'VPN-over-DNS બંધ કરો';

  @override
  String get storeWindows => 'ક્રેડેન્શિયલ મેનેજર';

  @override
  String get storeMac => 'કીચેન';

  @override
  String get storeOther => 'સિસ્ટમ કીરિંગ';

  @override
  String get persistToolsAuto => 'tmux, screen અથવા zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
