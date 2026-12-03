// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get tabTerminal => 'டெர்மினல்';

  @override
  String get tabHosts => 'SSH ஹோஸ்ட்கள்';

  @override
  String get tabTunnels => 'டன்னல்கள்';

  @override
  String get tabSettings => 'அமைப்புகள்';

  @override
  String get tabLog => 'பதிவு';

  @override
  String get quotaReached => 'மாத ஒதுக்கீடு முடிந்தது';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get save => 'சேமி';

  @override
  String get delete => 'நீக்கு';

  @override
  String get edit => 'திருத்து';

  @override
  String get paste => 'ஒட்டு';

  @override
  String get copy => 'நகலெடு';

  @override
  String get close => 'மூடு';

  @override
  String get ok => 'சரி';

  @override
  String get accept => 'ஏற்றுக்கொள்';

  @override
  String get refuse => 'மறு';

  @override
  String get replaceKey => 'விசையை மாற்று';

  @override
  String get none => 'எதுவும் இல்லை';

  @override
  String get requiredField => 'கட்டாயம்';

  @override
  String get portRange => 'போர்ட் 1 முதல் 65535 வரை';

  @override
  String get add => '+ சேர்';

  @override
  String get forget => 'மற';

  @override
  String get port => 'போர்ட்';

  @override
  String get legendDown => 'பெறுதல்';

  @override
  String get legendUp => 'அனுப்புதல்';

  @override
  String get stateConnected => 'இணைக்கப்பட்டது';

  @override
  String stateAnonPerConn(int seconds) {
    return 'அநாமதேயம் · ஒவ்வொரு இணைப்புக்கும் $seconds வி';
  }

  @override
  String stateAnonCut(String time) {
    return 'அநாமதேயம் · துண்டிப்பு $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'அமர்வு $id · $duration';
  }

  @override
  String get stateConnecting => 'இணைக்கிறது…';

  @override
  String get stateProbing => 'ரிசால்வர் சோதனை';

  @override
  String get stateDirect => 'நேரடி SSH';

  @override
  String get stateDirectSub =>
      'DNS டன்னல் இல்லாமல் · ரூட் செய்யப்பட்ட நெட்வொர்க்';

  @override
  String get stateIdle => 'செயலற்றது';

  @override
  String get stateIdleSub => 'முதல் இணைப்பில் அமர்வு திறக்கப்படும்';

  @override
  String get connect => 'இணை';

  @override
  String get disconnect => 'துண்டி';

  @override
  String get directTipIdle =>
      'நெட்வொர்க் இணையத்துக்கு ரூட் செய்யப்பட்டிருக்கும்போது: புதிய SSH டெர்மினல்கள் DNS வழியாகச் செல்லாமல் ஹோஸ்ட்களுடன் நேரடியாக இணைகின்றன (மிக வேகமாக). டன்னல்கள் தாவலில் உள்ள டன்னல்கள் எப்போதும் DNS வழியாகவே செல்கின்றன.';

  @override
  String get directTipBusy =>
      'நேரடி SSH-க்கு மாற முதலில் DNS அமர்வைத் துண்டிக்கவும்';

  @override
  String get directLabel =>
      'நேரடி SSH, DNS இல்லாமல் (ரூட் செய்யப்பட்ட நெட்வொர்க்)';

  @override
  String get windowMinute => 'கடந்த நிமிடம்';

  @override
  String get windowHour => 'கடந்த மணி';

  @override
  String get windowDay => 'கடந்த நாள்';

  @override
  String get windowAll => 'தொடங்கியதிலிருந்து';

  @override
  String get metricRtt => 'சென்று திரும்பும் நேரம்';

  @override
  String get metricLoss => 'இழப்புகள்';

  @override
  String get metricQps => 'கோரிக்கைகள்/வி';

  @override
  String get metricInFlight => 'பயணத்தில்';

  @override
  String get metricEncoding => 'என்கோடிங்';

  @override
  String get metricResolver => 'ரிசால்வர்';

  @override
  String get systemLower => 'சிஸ்டம்';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening கேட்கின்றன · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n இணைப்புகள்',
      one: '$n இணைப்பு',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'எந்த டன்னலும் கேட்கவில்லை';

  @override
  String get listeningLower => 'கேட்கிறது';

  @override
  String get quotaMonth => 'மாத டிராஃபிக்';

  @override
  String get quotaNote =>
      'டன்னலில் பெறுதல் + அனுப்புதல் · மாதத்தின் 1ஆம் தேதி பூஜ்ஜியமாக்கப்படும்';

  @override
  String get gaugeUnit => 'KBIT/S · பெறுதல்';

  @override
  String gaugeSemantics(String down, String up) {
    return 'வேகம்: பெறுதல் $down kbit/s, அனுப்புதல் $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'உச்சம் $rate kbit/s';
  }

  @override
  String get appStopped => 'செயலி நின்றிருந்தது';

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
    return '$h மணி $m நிமி';
  }

  @override
  String durM(int m) {
    return '$m நிமி';
  }

  @override
  String durS(int s) {
    return '$s வி';
  }

  @override
  String get encTitle => 'DNS பதில்களின் என்கோடிங்';

  @override
  String get encIntro =>
      'சர்வரிலிருந்து வரும் தரவு DNS பதில்களில் பயணிக்கிறது. அது எந்த வடிவில் இருக்க வேண்டும் என்பதை என்கோடிங் தீர்மானிக்கிறது. ஒவ்வொரு இணைப்பிலும் செயலி மிகத் திறமையானதிலிருந்து மிகச் சகிப்புத்தன்மை கொண்டது வரை முயன்று, உங்கள் ரிசால்வர் சிதைக்காமல் அனுமதிக்கும் முதலாவதை வைத்துக்கொள்கிறது.';

  @override
  String get encRowRaw => 'மூல பைட்டுகள்: மிக வேகமானது';

  @override
  String get encRowB64 =>
      'base64, அச்சிட முடியாத பைட்டுகளை ரிசால்வர் சிதைத்தால்';

  @override
  String get encRowAaaa => 'IPv6 முகவரிகள், TXT பதில்கள் வடிகட்டப்பட்டால்';

  @override
  String get encRowA => 'IPv4 முகவரிகள்: எங்கும் வேலை செய்யும், மிக மெதுவானது';

  @override
  String get encType => 'வகை';

  @override
  String get encThroughputHead => 'வேகம். ';

  @override
  String get encThroughputBody =>
      'நெடுவரிசைகள் ஒவ்வொரு பதிலிலும் உள்ள பயனுள்ள தரவைக் காட்டுகின்றன. பதிவிறக்க வேகம் இதற்கு ஏறத்தாழ விகிதாசாரமானது: ஒரே எண்ணிக்கையிலான கோரிக்கைகளில் txt-raw, a-ஐ விட சுமார் 4,5 மடங்கு வேகமானது. பதிவேற்றம் (ஒரு கோரிக்கைக்கு 128 பைட்டுகள்) என்கோடிங்கைச் சார்ந்தது அல்ல.';

  @override
  String get enc1232Head => '1232 அல்லது 512. ';

  @override
  String get enc1232Body =>
      'உங்கள் வரையிலான பாதை அனுமதிக்கும் பதிலின் அளவு: EDNS இருந்தால் 1232 பைட்டுகள், இல்லையெனில் 512 (வேகம் சுமார் மூன்றில் ஒரு பங்கு).';

  @override
  String get encForceHead => 'என்கோடிங்கைக் கட்டாயப்படுத்துதல் ';

  @override
  String get encForceBody =>
      '(அமைப்புகள் › மேம்பட்டவை) “auto” தவறாகத் தேர்ந்தெடுக்கும்போது மட்டுமே பயனுள்ளது. ரிசால்வருக்கு மிகையான என்கோடிங் இழப்புகளையோ இணைப்பே இல்லாமல் போவதையோ ஏற்படுத்தும்.';

  @override
  String get encNoSession =>
      'அமர்வு எதுவும் திறக்கப்படவில்லை: அடுத்த இணைப்பில் என்கோடிங் தேர்ந்தெடுக்கப்படும்.';

  @override
  String get welcome => 'VPN-over-DNS-க்கு வரவேற்கிறோம்';

  @override
  String get welcomeSub =>
      'மற்றவை தடுக்கப்பட்ட இடத்தில் உங்கள் TCP இணைப்புகள் DNS வழியாகச் செல்கின்றன.';

  @override
  String get cardAccount => 'எனது கணக்குடன்';

  @override
  String get cardAccountText =>
      'அனுமதிக்கப்பட்ட உங்கள் எல்லா போர்ட்டுகளும், கால வரம்பு இல்லாமல். போர்ட்டலில் ஒரு டோக்கனை உருவாக்கி, இங்கே ஒட்டவும்.';

  @override
  String get cardAnon => 'அநாமதேய சோதனை';

  @override
  String get cardAnonText =>
      'கணக்கு இல்லாமல்: ssh (போர்ட் 22) மட்டும், 2 நிமிடங்களுக்குப் பிறகு அமர்வு துண்டிக்கப்படும்.';

  @override
  String get apiToken => 'API டோக்கன்';

  @override
  String get noTokenYet =>
      'இன்னும் டோக்கன் இல்லையா? Google மூலம் https://www.vpnoverdns.com போர்ட்டலில் உள்நுழையவும்.';

  @override
  String get openPortal => 'உள்நுழைக அல்லது கணக்கை உருவாக்குக';

  @override
  String get tokenRefusedTitle => 'டோக்கன் மறுக்கப்பட்டது';

  @override
  String get tokenRefused =>
      'இந்த டோக்கன் இனி செல்லாது: அது நீக்கப்பட்டது, அல்லது உங்கள் கணக்கு நீக்கப்பட்டது. போர்ட்டலில் புதிய டோக்கனை உருவாக்கி அமைப்புகள் › VPN-over-DNS கணக்கு இல் சேமிக்கவும், அல்லது அநாமதேய பயன்முறைக்கு மாறவும்.';

  @override
  String get anonInfo =>
      'அநாமதேய சோதனை, நீங்கள் தேர்ந்தெடுக்கும் கணினியின் போர்ட் 22-க்கு 2 நிமிட அமர்வைத் திறக்கிறது. இலவசக் கணக்கு இந்த வரம்புகளை நீக்குகிறது.';

  @override
  String get pathTest => 'DNS பாதை சோதனை';

  @override
  String get inProgress => 'நடைபெறுகிறது…';

  @override
  String testResult(String resolver, int ms) {
    return 'ரிசால்வர் $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'பதில் இல்லை';

  @override
  String get testingText =>
      'உங்கள் ரிசால்வர் வழியாக VPN-over-DNS சர்வருக்குச் சில கோரிக்கைகள்…';

  @override
  String get testOkText => 'உங்கள் ரிசால்வர் வழியாக சர்வர் பதிலளிக்கிறது.';

  @override
  String get testFailText =>
      'உங்கள் ரிசால்வர் டன்னல் கோரிக்கைகளை அனுப்புவதில்லை: அமைப்புகளில் வேறொன்றைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get continueButton => 'தொடரவும்';

  @override
  String get tokenInvalid =>
      'செல்லாத டோக்கன்: அது vod3_ உடன் தொடங்கி போர்ட்டலில் இருந்து வரும்';

  @override
  String get permanentTunnels => 'நிரந்தர டன்னல்கள்';

  @override
  String get tunnelsIntro =>
      '“தொடக்கத்தில்” டன்னல்கள் செயலி தொடங்கியவுடனே கேட்கத் தொடங்கும். DNS அமர்வு முதல் உள்ளூர் இணைப்பில் மட்டுமே திறக்கப்பட்டு, சில நிமிடங்கள் இணைப்பு இல்லையெனில் மூடப்படும்.';

  @override
  String get newTunnelButton => '+ புதிய டன்னல்';

  @override
  String get noTunnelExample =>
      'டன்னல் இல்லை. எடுத்துக்காட்டு: உள்ளூர் போர்ட் 2222 இலிருந்து mon-serveur.example.com:22 வரை.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: உங்கள் கணக்கு $ports போர்ட்டுகளை மட்டுமே அனுமதிக்கிறது (போர்ட் $port மறுக்கப்படும்). போர்ட்டுகள் போர்ட்டலில் அமைக்கப்படுகின்றன.';
  }

  @override
  String get colName => 'பெயர்';

  @override
  String get colLocal => 'உள்ளூர் கேட்பு';

  @override
  String get colDest => 'சேருமிடம்';

  @override
  String get colAuto => 'தொடக்கத்தில்';

  @override
  String get colState => 'நிலை';

  @override
  String get colTraffic => 'டிராஃபிக்';

  @override
  String get stoppedLower => 'நின்றது';

  @override
  String get portBusy => 'உள்ளூர் போர்ட் பயன்பாட்டில் உள்ளது';

  @override
  String get errorLower => 'பிழை';

  @override
  String cutSuffix(String time) {
    return ' · துண்டிப்பு $time';
  }

  @override
  String get deleteTunnelTitle => 'டன்னலை நீக்கவா?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” இனி கேட்காது.';
  }

  @override
  String get newTunnelTitle => 'புதிய டன்னல்';

  @override
  String get editTunnelTitle => 'டன்னலைத் திருத்து';

  @override
  String get tunnelNameHint => 'வீட்டு SSH';

  @override
  String get bindAddress => 'கேட்கும் முகவரி';

  @override
  String get localPort => 'உள்ளூர் போர்ட்';

  @override
  String get bindHelp =>
      '127.0.0.1: இந்தக் கணினி மட்டும்; 0.0.0.0: முழு உள்ளூர் நெட்வொர்க்.';

  @override
  String get destination => 'சேருமிடம் (பெயர் அல்லது முகவரி)';

  @override
  String get listenAtStart => 'செயலி தொடங்கும்போது கேள்';

  @override
  String get nameDestRequired => 'பெயரும் சேருமிடமும் கட்டாயம்';

  @override
  String get portsBetween => 'போர்ட்டுகள் 1 முதல் 65535 வரை';

  @override
  String get copyForSupport => 'ஆதரவுக்காக நகலெடு';

  @override
  String get logCopied => 'பதிவு நகலெடுக்கப்பட்டது';

  @override
  String get searchLabel => 'தேடு';

  @override
  String get searchHint => 'பெயர், முகவரி…';

  @override
  String get unnamed => '(பெயரில்லை)';

  @override
  String get unsavedChanges => 'சேமிக்கப்படாத மாற்றங்கள்';

  @override
  String get duplicateTip => 'ஹோஸ்ட்டை நகலாக்கு (பெயருக்குப் பின் #1, #2…)';

  @override
  String get deleteHostTip => 'ஹோஸ்ட்டை நீக்கு';

  @override
  String get newHostButton => '+ புதிய ஹோஸ்ட்';

  @override
  String importTip(String path) {
    return '$path இல் உள்ள ஹோஸ்ட்களை இறக்குமதி செய்கிறது';
  }

  @override
  String importButton(String path) {
    return '$path ஐ இறக்குமதி செய்';
  }

  @override
  String emptyHosts(String path) {
    return 'ஒரு ஹோஸ்ட்டைச் சேர்க்கவும், அல்லது உங்கள் $path ஐ இறக்குமதி செய்யவும்.';
  }

  @override
  String get hostBase => 'ஹோஸ்ட்';

  @override
  String get deleteHostTitle => 'ஹோஸ்ட்டை நீக்கவா?';

  @override
  String deleteHostBody(String name) {
    return '“$name” மற்றும் அதன் சேமிக்கப்பட்ட ரகசியங்கள் நீக்கப்படும்.';
  }

  @override
  String importNotFound(String path) {
    return '$path கிடைக்கவில்லை';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path இலிருந்து $n ஹோஸ்ட்கள் இறக்குமதி செய்யப்பட்டன',
      one: '$path இலிருந்து $n ஹோஸ்ட் இறக்குமதி செய்யப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'இல்லை';

  @override
  String get persistAuto =>
      'தானியங்கு (tmux, இல்லையெனில் screen, இல்லையெனில் zellij)';

  @override
  String get persistTitle => 'சர்வரில் நிலையான அமர்வு';

  @override
  String get sessionName => 'அமர்வின் பெயர்';

  @override
  String get persistHelpOff =>
      'நிலையான அமர்வுடன், இணைப்பு துண்டிக்கப்பட்டாலும் உங்கள் நிரல்கள் சர்வரில் தொடர்ந்து இயங்கும், அமர்வையும் மீண்டும் தொடரலாம்: செயலி தானாக மீண்டும் இணைந்து உங்கள் திரையை மீட்டுத் தரும்.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'இந்த ஹோஸ்ட்டுக்கான ஒவ்வொரு டெர்மினலுக்கும் சர்வரில் தனி அமர்வு உண்டு: “$name-1”, “$name-2”… (முதல் காலி எண்), இல்லையெனில் உருவாக்கப்படும் (தொடக்கக் கட்டளை உருவாக்கப்படும்போது மட்டுமே இயங்கும்). இணைப்பு துண்டிக்கப்பட்டால்: தானாக மீண்டும் இணைத்தல், 4 நிமிடங்களில் அதிகபட்சம் 8 முயற்சிகள். மூடப்பட்ட டெர்மினல் தன் அமர்வை சர்வரில் விட்டுச்செல்லும்: அடுத்த டெர்மினல் அதை மீண்டும் கண்டறியும். $autoNoteஅமர்வை மூடாமல் வெளியேற: பிரிக்கவும் (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'தானியங்கு என்பது சர்வரில் நிறுவப்பட்ட முதல் கருவியைத் தேர்ந்தெடுக்கும்; எதுவும் இல்லையெனில் சாதாரண ஷெல்.';

  @override
  String fillIn(String fields) {
    return 'நிரப்ப வேண்டியவை: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'நிரப்ப வேண்டியவை (சேமித்த அமைப்புகள்): $fields';
  }

  @override
  String get openSavedTip =>
      'சேமித்த அமைப்புகளுடன் டெர்மினலைத் திறக்கிறது; உங்கள் மாற்றங்கள் படிவத்திலேயே இருக்கும்';

  @override
  String get openWithoutSave => 'சேமிக்காமல் டெர்மினலைத் திற';

  @override
  String get openTerminal => 'டெர்மினலைத் திற';

  @override
  String get newHostTitle => 'புதிய ஹோஸ்ட்';

  @override
  String get unsavedBanner => '● சேமிக்கப்படாத மாற்றங்கள்';

  @override
  String get cancelChangesTip =>
      'மாற்றங்களை ரத்துசெய்: படிவம் சேமித்த அமைப்புகளுக்குத் திரும்பும்';

  @override
  String fillBeforeSave(String fields) {
    return 'சேமிக்கும் முன் நிரப்ப வேண்டியவை: $fields';
  }

  @override
  String get displayName => 'காட்டப்படும் பெயர்';

  @override
  String get hostField => 'ஹோஸ்ட் (பெயர் அல்லது IPv4 / IPv6 முகவரி)';

  @override
  String get userField => 'பயனர்';

  @override
  String get authTitle => 'அங்கீகாரம்';

  @override
  String get authInherit => 'இயல்புநிலை';

  @override
  String get authKey => 'SSH விசை';

  @override
  String get authPassword => 'கடவுச்சொல்';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir இல் உள்ள விசைகள்';
  }

  @override
  String get privateKey => 'தனிப்பட்ட விசை';

  @override
  String passphraseLabel(String store) {
    return 'கடவுச்சொற்றொடர் ($store இல் வைக்கப்படும்; வெறுமை: விசைக்கு இருந்தால் கேட்கப்படும்)';
  }

  @override
  String passwordLabel(String store) {
    return 'கடவுச்சொல் ($store இல் வைக்கப்படும்; வெறுமை: ஒவ்வொரு இணைப்பிலும் கேட்கப்படும்)';
  }

  @override
  String get noPublicKey => 'அருகில் பொது விசை (.pub) இல்லை';

  @override
  String get copyPublicKey => 'பொது விசையை நகலெடு';

  @override
  String get publicKeyCopied => 'பொது விசை நகலெடுக்கப்பட்டது';

  @override
  String get generateKey => 'புதிய விசையை உருவாக்கு';

  @override
  String inheritText(String value) {
    return 'அமைப்புகளில் அமைக்கப்பட்ட இயல்புநிலை அங்கீகாரம்: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'விசை $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir இல் உள்ள நிலையான விசைகள் (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, பிறகு id_ecdsa, பிறகு id_rsa ஆகியவற்றை முயல்கிறது.';
  }

  @override
  String get fingerprintLabel => 'சர்வர் கைரேகை:';

  @override
  String get fingerprintNone => 'முதல் இணைப்பில் சேமிக்கப்படும்';

  @override
  String fingerprintSeen(String date) {
    return '· $date அன்று பார்க்கப்பட்டது';
  }

  @override
  String get forwardsTitle =>
      'இந்த ஹோஸ்ட்டின் ஃபார்வர்டிங்குகள் (SSH அமர்வில்)';

  @override
  String get forwardsNone =>
      'எதுவும் இல்லை. உள்ளூர் (-L): இந்தக் கணினியின் ஒரு போர்ட் சர்வருக்குத் தெரியும் முகவரிக்கு; தொலைநிலை (-R): சர்வரின் ஒரு போர்ட் இந்தக் கணினிக்கு.';

  @override
  String get startupCommand => 'தொடக்கக் கட்டளை';

  @override
  String get jumpHost => 'ஜம்ப் (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (விநாடிகள், 0: இல்லை)';

  @override
  String get themeAndFont => 'டெர்மினல் தீம் மற்றும் எழுத்துரு';

  @override
  String get themeNight => 'இரவு';

  @override
  String get themeLight => 'ஒளிர்';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size புள்ளி';
  }

  @override
  String get fwdLocal => 'உள்ளூர் -L';

  @override
  String get fwdRemote => 'தொலைநிலை -R';

  @override
  String get portHint => 'போர்ட்';

  @override
  String get destHostHint => 'சேருமிட ஹோஸ்ட்';

  @override
  String get hostOnlyProblem =>
      'ஹோஸ்ட் மட்டும்: போர்ட்டை வலப்புறப் புலத்தில் இடவும்';

  @override
  String get removeForward => 'ஃபார்வர்டிங்கை அகற்று';

  @override
  String get missName => 'காட்டப்படும் பெயர்';

  @override
  String get missHost => 'ஹோஸ்ட்';

  @override
  String get missPort => 'செல்லுபடியாகும் போர்ட்';

  @override
  String get missUser => 'பயனர்';

  @override
  String get missKey => 'தனிப்பட்ட விசை';

  @override
  String get missForwards =>
      'ஃபார்வர்டிங்குகள் (போர்ட்டுகள் 1 முதல் 65535 வரை, சேருமிட ஹோஸ்ட்)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS கணக்கு';

  @override
  String get apiTokenCreated => 'API டோக்கன் (போர்ட்டலில் உருவாக்கப்பட்டது)';

  @override
  String get saveToken => 'டோக்கனைச் சேமி';

  @override
  String allowedPorts(String ports) {
    return 'அனுமதிக்கப்பட்ட போர்ட்டுகள்: $ports';
  }

  @override
  String get anonymousMode => 'அநாமதேய முறை (ssh மட்டும், 2 நிமிட அமர்வுகள்)';

  @override
  String get tokenRemoved => 'டோக்கன் அகற்றப்பட்டது';

  @override
  String tokenSaved(String store) {
    return 'டோக்கன் $store இல் சேமிக்கப்பட்டது';
  }

  @override
  String get cardResolver => 'DNS ரிசால்வர்';

  @override
  String get resolverNote => 'வேகத்தை அதிகம் பாதிப்பது ரிசால்வர்தான்.';

  @override
  String get measuring => 'அளக்கிறது…';

  @override
  String get measureAll => 'அனைத்தையும் அளவிடு';

  @override
  String get enterResolverIp =>
      'ரிசால்வரின் IP முகவரியை உள்ளிட்டு, Enter அழுத்தவும்';

  @override
  String get invalidIp => 'செல்லாத IP முகவரி';

  @override
  String resolverUsed(String ip) {
    return 'ரிசால்வர் $ip பயன்படுத்தப்படுகிறது';
  }

  @override
  String resolverSystem(String addr) {
    return 'சிஸ்டம் ($addr)';
  }

  @override
  String get notFoundLower => 'கிடைக்கவில்லை';

  @override
  String get resolverCustom => 'தனிப்பயன்';

  @override
  String get customHint => 'ரிசால்வரின் IP முகவரி, பிறகு Enter';

  @override
  String get fasterResolver => 'வேகமான ரிசால்வர்';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best சராசரியாக $ms ms இல் பதிலளிக்கிறது.\nநீங்கள் பயன்படுத்தும் $current, $status.\n\nமாற்றினால் தற்போதைய அமர்வு மீண்டும் திறக்கப்படும்.';
  }

  @override
  String get notMeasured => 'அளக்கப்படவில்லை';

  @override
  String answersIn(int ms) {
    return '$ms ms இல் பதிலளிக்கிறது';
  }

  @override
  String get answersBadly => 'சரியாகப் பதிலளிக்கவில்லை';

  @override
  String staySame(String name) {
    return '$name இலேயே இரு';
  }

  @override
  String switchTo(String name) {
    return '$name க்கு மாறு';
  }

  @override
  String systemNamed(String addr) {
    return 'சிஸ்டம் ($addr)';
  }

  @override
  String get noReplyFilter => 'பதில் இல்லை (டன்னல் வடிகட்டப்படுகிறதா?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % இழக்கப்பட்டது';
  }

  @override
  String get cardSshAuth => 'இயல்புநிலை SSH அங்கீகாரம்';

  @override
  String get sshAuthNote =>
      '“இயல்புநிலை” என அமைக்கப்பட்ட ஹோஸ்ட்கள் இதைப் பயன்படுத்தும் (புதிய ஹோஸ்ட்களின் தேர்வு).';

  @override
  String get cardApplication => 'செயலி';

  @override
  String get launchAtLogin =>
      'உள்நுழையும்போது தொடங்கு (மறைந்த சாளரம், டன்னல்கள் கேட்கின்றன)';

  @override
  String get stayMenuBar => 'சாளரத்தை மூடும்போது மெனு பட்டியில் இரு';

  @override
  String get stayTray => 'சாளரத்தை மூடும்போது அறிவிப்புப் பகுதியில் இரு';

  @override
  String get autoReconnect =>
      'இணைப்பின்போது அமர்வு துண்டிக்கப்பட்டால் தானாக மீண்டும் இணை';

  @override
  String get notifyOnDrop =>
      'டன்னல் அல்லது அமர்வு துண்டிக்கப்படும்போது அறிவிப்பு';

  @override
  String get cardAdvanced => 'மேம்பட்டவை';

  @override
  String get parallel => 'இணையாக';

  @override
  String get maxRate => 'அதிகபட்ச கோரிக்கைகள்/வி';

  @override
  String get closeAfter =>
      'இதற்குப் பிறகு அமர்வை மூடு (இணைப்பு இல்லாத நிமிடங்கள்)';

  @override
  String get verboseLog => 'விரிவான பதிவு';

  @override
  String get advancedNote =>
      'வினாடிக்கு 400 கோரிக்கைகளுக்கு மேல், பொது ரிசால்வர்கள் சர்வரின் முகவரியைக் கட்டுப்படுத்தும். என்கோடிங் உடனே பொருந்தும் (அமர்வு மீண்டும் திறக்கப்படும்); மற்ற அமைப்புகள் அடுத்த அமர்வில்.';

  @override
  String get resolverSystemName => 'சிஸ்டம்';

  @override
  String get copiedClipboard => 'கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get resume => 'தொடரவும்';

  @override
  String get reconnectPersistTip => 'மீண்டும் இணைத்து அமர்வை மீட்டெடு';

  @override
  String get reconnectTip => 'மீண்டும் இணை';

  @override
  String detachedTitle(String name) {
    return 'அமர்வு “$name” பிரிக்கப்பட்டது';
  }

  @override
  String detachedBody(String host) {
    return 'இது $host இல் தொடர்கிறது; நீங்கள் விட்ட இடத்திலிருந்தே தொடரலாம்.';
  }

  @override
  String get resumeSession => 'அமர்வைத் தொடரவும்';

  @override
  String get statusConnectingDirect => 'நேரடியாக இணைக்கிறது…';

  @override
  String get statusConnectingDns => 'DNS டன்னல் வழியாக இணைக்கிறது…';

  @override
  String get statusViaDirect => 'நேரடி SSH, DNS இல்லாமல்';

  @override
  String get statusViaDns => 'DNS டன்னல் வழியாக';

  @override
  String statusFingerprint(String via) {
    return '$via · கைரேகை சரிபார்க்கப்பட்டது';
  }

  @override
  String statusPersistent(String name) {
    return 'நிலையான அமர்வு “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'அநாமதேய இணைப்பு $time இல் துண்டிக்கப்படும்';
  }

  @override
  String get statusEnded => 'அமர்வு முடிந்தது';

  @override
  String statusDetached(String name) {
    return 'அமர்வு “$name” பிரிக்கப்பட்டது';
  }

  @override
  String get statusOnServer => 'இது சர்வரில் தொடர்கிறது';

  @override
  String get statusFailed => 'இணைப்பு தோல்வி';

  @override
  String get closeSshTip => 'SSH அமர்வை மூடு';

  @override
  String endSessionTitle(String name) {
    return 'அமர்வு “$name” ஐ முடிக்கவா?';
  }

  @override
  String endSessionBody(String host) {
    return '$host இல் இந்த அமர்வில் இயங்கும் நிரல்கள் நிறுத்தப்படும்.';
  }

  @override
  String get endSessionNotConnected =>
      'தாவல் இணைக்கப்படவில்லை: இதற்காக ஒரு இணைப்பு மீண்டும் திறக்கப்படும் (சேமிக்கப்படவில்லை எனில் கடவுச்சொல் அல்லது கடவுச்சொற்றொடர் கேட்கப்படும்). அது தோல்வியடைந்தால், தாவல் எப்படியும் மூடப்படும்; அமர்வு சர்வரில் இருக்கக்கூடும்.';

  @override
  String get endButton => 'முடி';

  @override
  String get detachButton => 'பிரிக்கவும்';

  @override
  String get detachTip =>
      'தாவல் இருக்கும்; அமர்வு சர்வரில் தொடரும், பின்னர் தொடரலாம்';

  @override
  String endTip(String name) {
    return 'சர்வரில் அமர்வு “$name” ஐ நிறுத்தி தாவலை மூடுகிறது';
  }

  @override
  String get allTerminals => 'அனைத்து டெர்மினல்களும்';

  @override
  String newTerminalTo(String host) {
    return '$host க்கு புதிய டெர்மினல்';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH ஹோஸ்ட்களில் நிரப்ப வேண்டியவை: $fields';
  }

  @override
  String get newTerminal => 'புதிய டெர்மினல்';

  @override
  String hostIncomplete(String host) {
    return '$host (நிறைவு செய்ய வேண்டும்)';
  }

  @override
  String get noHostMenu => 'ஹோஸ்ட் இல்லை: “SSH ஹோஸ்ட்கள்” இல் சேர்க்கவும்';

  @override
  String get noSession => 'எந்த SSH அமர்வும் திறக்கப்படவில்லை';

  @override
  String get chooseHostDirect =>
      'ஹோஸ்ட்டைத் தேர்ந்தெடுக்கவும்: DNS டன்னல் இல்லாமல் நேரடி SSH இணைப்பு.';

  @override
  String get chooseHostDns =>
      'ஹோஸ்ட்டைத் தேர்ந்தெடுக்கவும்: இணைப்பு DNS டன்னல் வழியாகச் செல்லும்.';

  @override
  String get manageHosts => 'ஹோஸ்ட்களை நிர்வகி';

  @override
  String get prevTerminals => 'முந்தைய டெர்மினல்கள்';

  @override
  String get nextTerminals => 'அடுத்த டெர்மினல்கள்';

  @override
  String get toAdd => 'நிறைவு செய்ய வேண்டும்';

  @override
  String sayDetachedHost(String name, String host) {
    return 'அமர்வு “$name” பிரிக்கப்பட்டது: இது $host இல் தொடர்கிறது, மீண்டும் தொடரலாம் (தொடரவும் பொத்தான்).';
  }

  @override
  String sayDetached(String name) {
    return 'அமர்வு “$name” பிரிக்கப்பட்டது: இது சர்வரில் தொடர்கிறது, மீண்டும் தொடரலாம் (தொடரவும் பொத்தான்).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS டன்னல் வழியாக $host:$port உடன் இணைக்கிறது…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH அமர்வு $seconds வினாடிகளில் நிறுவப்பட்டது';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'நிலையான அமர்வு “$name” ($tool): இணைப்பு துண்டிக்கப்பட்டால் இது சர்வரில் தொடரும், மீண்டும் இணையும்போது தொடரப்படும்.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. அமர்வு “$name” சர்வரில் தொடர்கிறது: தொடரவும் அதை மீண்டும் திறக்கும் ($seconds வி க்கு), உங்கள் டோக்கன் வரம்பை நீக்கும்.';
  }

  @override
  String sayDisconnected(String name) {
    return 'துண்டிக்கப்பட்டது. அமர்வு “$name” சர்வரில் தொடர்கிறது, மீண்டும் தொடரலாம் (தொடரவும் பொத்தான்).';
  }

  @override
  String get sayConnectionLost => 'இணைப்பு துண்டிக்கப்பட்டது';

  @override
  String get sayEnded => 'அமர்வு முடிந்தது.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. வரம்பற்ற இணைப்புகளுக்கு, அமைப்புகள் › VPN-over-DNS கணக்கு இல் உங்கள் டோக்கனை உள்ளிட்டு “அநாமதேய முறை” தேர்வை நீக்கவும்.';
  }

  @override
  String sayFailed(String error) {
    return 'தோல்வி: $error';
  }

  @override
  String sayJump(String host) {
    return '$host வழியாக ஜம்ப்…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port உடன் நேரடியாக இணைக்கிறது (DNS டன்னல் இல்லாமல்)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'விசை கிடைக்கவில்லை: $path';
  }

  @override
  String askPassword(String host) {
    return '$host இன் கடவுச்சொல்';
  }

  @override
  String askPassphrase(String path) {
    return 'விசை $path இன் கடவுச்சொற்றொடர்';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'விசை $path படிக்க இயலவில்லை: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host இன் விசை மாறிவிட்டது!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host உடன் முதல் இணைப்பு';
  }

  @override
  String get hostKeyChangedBody =>
      'காட்டப்பட்ட விசை சேமிக்கப்பட்டதிலிருந்து வேறுபடுகிறது. இது ஒரு தாக்குதலாக (இடைமறிப்பு) அல்லது சர்வர் மறுநிறுவலாக இருக்கலாம்.';

  @override
  String get hostKeyFirstBody =>
      'ஏற்றுக்கொள்ளும் முன் சர்வர் விசையின் கைரேகையைச் சரிபார்க்கவும்:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'சேமிக்கப்பட்டது: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'உள்ளூர் ஃபார்வர்டிங் 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'போர்ட் $port இன் தொலைநிலை ஃபார்வர்டிங்கை சர்வர் மறுத்தது';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'தொலைநிலை ஃபார்வர்டிங் சர்வரின் போர்ட் $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type ஃபார்வர்டிங் $listen இயலவில்லை: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries முயற்சிகளுக்குப் பிறகு கைவிடப்பட்டது. அமர்வு “$name” சர்வரில் தொடர்கிறது, மீண்டும் தொடரலாம் (தொடரவும் பொத்தான்).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay வி இல் மீண்டும் இணைக்கப்படும் (முயற்சி $n/$total), அமர்வு சர்வரில் தொடர்கிறது, மீண்டும் தொடரப்படும்…';
  }

  @override
  String sayEnding(String name) {
    return 'சர்வரில் அமர்வு “$name” ஐ முடிக்கிறது…';
  }

  @override
  String sayEndingNew(String name) {
    return 'சர்வரில் அமர்வு “$name” ஐ முடிக்கிறது (புதிய இணைப்பு)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'சர்வரில் அமர்வு “$name” ஐ முடிக்க, ஒரு இணைப்பு மீண்டும் திறக்கப்படுகிறது.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host இல் அமர்வு “$name” ஐ முடிக்க இயலவில்லை ($error): தாவல் மூடப்பட்டது, ஆனால் அது சர்வரில் தொடரக்கூடும் (இந்த ஹோஸ்ட்டுடன் அடுத்த இணைப்பில் பிரிக்கப்பட்டதாக மீண்டும் தோன்றும்).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'மீண்டும் இணைத்தல் ரத்துசெய்யப்பட்டது. அமர்வு “$name” சர்வரில் தொடர்கிறது, மீண்டும் தொடரலாம் (தொடரவும் பொத்தான்).';
  }

  @override
  String sayResuming(String name) {
    return 'அமர்வு “$name” தொடரப்படுகிறது…';
  }

  @override
  String get errTooManyJumps => 'அதிக ஜம்ப்கள் (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'அநாமதேய முறையில், ஒவ்வொரு இணைப்பும் திறந்த $seconds வினாடிகளுக்குப் பிறகு சர்வரால் துண்டிக்கப்படும்';
  }

  @override
  String logServiceError(String error) {
    return 'சேவை: $error';
  }

  @override
  String logStarting(int n) {
    return 'தொடக்கம்: தொடக்கத்தில் $n டன்னல்(கள்)';
  }

  @override
  String logCannotStart(String error) {
    return 'சேவையைத் தொடங்க இயலவில்லை: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'அமைப்புகள் மறுக்கப்பட்டன: $error';
  }

  @override
  String get logDirectOn =>
      'நேரடி SSH: புதிய SSH இணைப்புகள் DNS டன்னல் இல்லாமல் நேரடியாக ஹோஸ்ட்களுக்குச் செல்கின்றன';

  @override
  String get logDirectOff =>
      'DNS வழியாக SSH: புதிய SSH இணைப்புகள் DNS டன்னல் வழியாகச் செல்கின்றன';

  @override
  String get logTransportChanged =>
      'ரிசால்வர் அல்லது என்கோடிங் மாறியது: புதிய அமைப்புடன் அமர்வு மீண்டும் திறக்கப்படுகிறது';

  @override
  String get errLocalPort => 'உள்ளூர் போர்ட்டைத் திறக்க இயலவில்லை';

  @override
  String logProbe(String encoding, String size) {
    return 'சோதனை: $encoding $size தேர்ந்தெடுக்கப்பட்டது';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS அமர்வைத் திறக்கிறது (ரிசால்வர் $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'அநாமதேய அமர்வு $id திறக்கப்பட்டது: ssh மட்டும், ஒவ்வொரு இணைப்புக்கும் $seconds வி';
  }

  @override
  String logOpened(int id, String ports) {
    return 'அமர்வு $id திறக்கப்பட்டது, அனுமதிக்கப்பட்ட போர்ட்டுகள்: $ports';
  }

  @override
  String get logClosedForChange =>
      'ரிசால்வர் அல்லது என்கோடிங்கை மாற்ற அமர்வு மூடப்பட்டது: மீண்டும் திறக்கிறது';

  @override
  String logSessionFailed(String reason) {
    return 'அமர்வு தோல்வி: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'அமர்வு மூடப்பட்டது: $reason';
  }

  @override
  String get logAnonEnded =>
      'அநாமதேய அமர்வு முடிந்தது: அதிகபட்ச கால அளவு எட்டப்பட்டது. வரம்பற்ற அமர்வுகளுக்கு அமைப்புகள் › VPN-over-DNS கணக்கு இல் உங்கள் டோக்கனை உள்ளிடவும்.';

  @override
  String get notifAnonEndedTitle => 'அநாமதேய அமர்வு முடிந்தது';

  @override
  String get notifAnonEndedBody =>
      'அநாமதேய அமர்வின் அதிகபட்ச கால அளவு எட்டப்பட்டது. உங்கள் டோக்கனுடன் (அமைப்புகள் › VPN-over-DNS கணக்கு) அமர்வுகளுக்கு வரம்பு இல்லை.';

  @override
  String get notifDnsFailed => 'DNS இணைப்பு இயலவில்லை';

  @override
  String get notifDnsClosed => 'DNS அமர்வு மூடப்பட்டது';

  @override
  String get logReconnecting => 'தானாக மீண்டும் இணைக்கிறது…';

  @override
  String logServerMessage(String text) {
    return 'சர்வர் செய்தி: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS சர்வரின் செய்தி';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'டன்னல் “$name” $bind:$port இல் கேட்கிறது → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind இல் கேட்க இயலவில்லை: $error';
  }

  @override
  String get notifTunnelDown => 'டன்னல் கிடைக்கவில்லை';

  @override
  String logStream(int stream, String target) {
    return 'ஸ்ட்ரீம் $stream $target உடன் இணைக்கப்பட்டது';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target உடனான இணைப்பை சர்வர் மறுத்தது: $reason';
  }

  @override
  String get notifRefused => 'இணைப்பு மறுக்கப்பட்டது';

  @override
  String logServiceStopped(String error) {
    return 'சேவை நின்றது: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ஏற்கெனவே உள்ளது: வைக்கப்பட்டது (மேலெழுதப்படவில்லை)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen தோல்வி: $error';
  }

  @override
  String keyCreated(String path) {
    return 'விசை உருவாக்கப்பட்டது: $path';
  }

  @override
  String logTray(String error) {
    return 'மெனு பட்டி ஐகான் கிடைக்கவில்லை: $error';
  }

  @override
  String get trayConnectedAnon => '● இணைக்கப்பட்டது · அநாமதேயம்';

  @override
  String trayConnectedSession(String id) {
    return '● இணைக்கப்பட்டது · அமர்வு $id';
  }

  @override
  String get trayConnecting => '◌ இணைக்கிறது…';

  @override
  String get trayIdle => '○ செயலற்றது';

  @override
  String trayQuota(String used, String limit) {
    return 'மாத டிராஃபிக்: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'டன்னல் இல்லை';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'சாளரத்தைத் திற';

  @override
  String get trayQuit => 'VPN-over-DNS இலிருந்து வெளியேறு';

  @override
  String get storeWindows => 'நற்சான்று மேலாளர்';

  @override
  String get storeMac => 'கீசெயின்';

  @override
  String get storeOther => 'சிஸ்டம் கீசெயின்';

  @override
  String get persistToolsAuto => 'tmux, screen அல்லது zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
