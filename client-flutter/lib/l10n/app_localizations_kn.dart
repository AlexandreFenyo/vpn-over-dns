// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get tabTerminal => 'ಟರ್ಮಿನಲ್';

  @override
  String get tabHosts => 'SSH ಹೋಸ್ಟ್‌ಗಳು';

  @override
  String get tabTunnels => 'ಟನಲ್‌ಗಳು';

  @override
  String get tabSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get tabLog => 'ಲಾಗ್';

  @override
  String get quotaReached => 'ತಿಂಗಳ ಕೋಟಾ ಮುಗಿದಿದೆ';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String get edit => 'ಸಂಪಾದಿಸಿ';

  @override
  String get paste => 'ಅಂಟಿಸಿ';

  @override
  String get copy => 'ನಕಲಿಸಿ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get ok => 'ಸರಿ';

  @override
  String get accept => 'ಒಪ್ಪಿಕೊಳ್ಳಿ';

  @override
  String get refuse => 'ತಿರಸ್ಕರಿಸಿ';

  @override
  String get replaceKey => 'ಕೀಲಿಯನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get none => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get requiredField => 'ಕಡ್ಡಾಯ';

  @override
  String get portRange => 'ಪೋರ್ಟ್ 1 ರಿಂದ 65535';

  @override
  String get add => '+ ಸೇರಿಸಿ';

  @override
  String get forget => 'ಮರೆತುಬಿಡಿ';

  @override
  String get port => 'ಪೋರ್ಟ್';

  @override
  String get legendDown => 'ಸ್ವೀಕಾರ';

  @override
  String get legendUp => 'ಕಳುಹಿಸುವಿಕೆ';

  @override
  String get stateConnected => 'ಸಂಪರ್ಕಗೊಂಡಿದೆ';

  @override
  String stateAnonPerConn(int seconds) {
    return 'ಅನಾಮಧೇಯ · ಪ್ರತಿ ಸಂಪರ್ಕಕ್ಕೆ $seconds ಸೆ';
  }

  @override
  String stateAnonCut(String time) {
    return 'ಅನಾಮಧೇಯ · ಕಡಿತ $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'ಸೆಷನ್ $id · $duration';
  }

  @override
  String get stateConnecting => 'ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get stateProbing => 'ರೆಸಲ್ವರ್ ಪರೀಕ್ಷೆ';

  @override
  String get stateDirect => 'ನೇರ SSH';

  @override
  String get stateDirectSub => 'DNS ಟನಲ್ ಇಲ್ಲದೆ · ರೂಟ್ ಆದ ನೆಟ್‌ವರ್ಕ್';

  @override
  String get stateIdle => 'ನಿಷ್ಕ್ರಿಯ';

  @override
  String get stateIdleSub => 'ಮೊದಲ ಸಂಪರ್ಕದಲ್ಲಿ ಸೆಷನ್ ತೆರೆಯಲಾಗುತ್ತದೆ';

  @override
  String get connect => 'ಸಂಪರ್ಕಿಸಿ';

  @override
  String get disconnect => 'ಸಂಪರ್ಕ ಕಡಿತಗೊಳಿಸಿ';

  @override
  String get directTipIdle =>
      'ನೆಟ್‌ವರ್ಕ್ ಇಂಟರ್ನೆಟ್‌ಗೆ ರೂಟ್ ಆಗಿದ್ದಾಗ: ಹೊಸ SSH ಟರ್ಮಿನಲ್‌ಗಳು DNS ಮೂಲಕ ಹೋಗದೆ ನೇರವಾಗಿ ಹೋಸ್ಟ್‌ಗಳಿಗೆ ಸಂಪರ್ಕಿಸುತ್ತವೆ (ತುಂಬಾ ವೇಗ). ಟನಲ್‌ಗಳ ಟ್ಯಾಬ್‌ನ ಟನಲ್‌ಗಳು ಯಾವಾಗಲೂ DNS ಮೂಲಕವೇ ಹೋಗುತ್ತವೆ.';

  @override
  String get directTipBusy =>
      'ನೇರ SSH ಗೆ ಬದಲಾಯಿಸಲು ಮೊದಲು DNS ಸೆಷನ್‌ನ ಸಂಪರ್ಕ ಕಡಿತಗೊಳಿಸಿ';

  @override
  String get directLabel => 'ನೇರ SSH, DNS ಇಲ್ಲದೆ (ರೂಟ್ ಆದ ನೆಟ್‌ವರ್ಕ್)';

  @override
  String get windowMinute => 'ಕಳೆದ ನಿಮಿಷ';

  @override
  String get windowHour => 'ಕಳೆದ ಗಂಟೆ';

  @override
  String get windowDay => 'ಕಳೆದ ದಿನ';

  @override
  String get windowAll => 'ಪ್ರಾರಂಭದಿಂದ';

  @override
  String get metricRtt => 'ಹೋಗಿ-ಬರುವ ಸಮಯ';

  @override
  String get metricLoss => 'ನಷ್ಟ';

  @override
  String get metricQps => 'ವಿನಂತಿ/ಸೆ';

  @override
  String get metricInFlight => 'ಸಾಗಣೆಯಲ್ಲಿ';

  @override
  String get metricEncoding => 'ಎನ್‌ಕೋಡಿಂಗ್';

  @override
  String get metricResolver => 'ರೆಸಲ್ವರ್';

  @override
  String get systemLower => 'ಸಿಸ್ಟಂ';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening ಆಲಿಸುತ್ತಿವೆ · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಸಂಪರ್ಕಗಳು',
      one: '$n ಸಂಪರ್ಕ',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'ಯಾವ ಟನಲ್ ಕೂಡ ಆಲಿಸುತ್ತಿಲ್ಲ';

  @override
  String get listeningLower => 'ಆಲಿಸುತ್ತಿದೆ';

  @override
  String get quotaMonth => 'ತಿಂಗಳ ಟ್ರಾಫಿಕ್';

  @override
  String get quotaNote =>
      'ಟನಲ್‌ನಲ್ಲಿ ಸ್ವೀಕಾರ + ಕಳುಹಿಸುವಿಕೆ · ಪ್ರತಿ ತಿಂಗಳ 1ನೇ ತಾರೀಖು ಶೂನ್ಯಕ್ಕೆ ಮರುಹೊಂದಿಕೆ';

  @override
  String get gaugeUnit => 'KBIT/S · ಸ್ವೀಕಾರ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'ವೇಗ: ಸ್ವೀಕಾರ $down kbit/s, ಕಳುಹಿಸುವಿಕೆ $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'ಗರಿಷ್ಠ $rate kbit/s';
  }

  @override
  String get appStopped => 'ಅಪ್ಲಿಕೇಶನ್ ನಿಂತಿದೆ';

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
    return '$h ಗಂ $m ನಿಮಿ';
  }

  @override
  String durM(int m) {
    return '$m ನಿಮಿ';
  }

  @override
  String durS(int s) {
    return '$s ಸೆ';
  }

  @override
  String get encTitle => 'DNS ಉತ್ತರಗಳ ಎನ್‌ಕೋಡಿಂಗ್';

  @override
  String get encIntro =>
      'ಸರ್ವರ್‌ನಿಂದ ಬರುವ ಡೇಟಾ DNS ಉತ್ತರಗಳಲ್ಲಿ ಪ್ರಯಾಣಿಸುತ್ತದೆ. ಎನ್‌ಕೋಡಿಂಗ್ ಅದು ಯಾವ ರೂಪದಲ್ಲಿರಬೇಕೆಂದು ಹೇಳುತ್ತದೆ. ಪ್ರತಿ ಸಂಪರ್ಕದಲ್ಲಿ ಅಪ್ಲಿಕೇಶನ್ ಅತ್ಯಂತ ದಕ್ಷವಾದದ್ದರಿಂದ ಅತ್ಯಂತ ಸಹಿಷ್ಣುವಾದದ್ದರವರೆಗೆ ಪ್ರಯತ್ನಿಸಿ, ನಿಮ್ಮ ರೆಸಲ್ವರ್ ಹಾಗೆಯೇ ಹಾದುಹೋಗಲು ಬಿಡುವ ಮೊದಲನೆಯದನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ.';

  @override
  String get encRowRaw => 'ಕಚ್ಚಾ ಬೈಟ್‌ಗಳು: ಅತ್ಯಂತ ವೇಗ';

  @override
  String get encRowB64 =>
      'base64, ರೆಸಲ್ವರ್ ಮುದ್ರಿಸಲಾಗದ ಬೈಟ್‌ಗಳನ್ನು ಹಾಳುಮಾಡಿದರೆ';

  @override
  String get encRowAaaa => 'IPv6 ವಿಳಾಸಗಳು, TXT ಉತ್ತರಗಳನ್ನು ಫಿಲ್ಟರ್ ಮಾಡಿದರೆ';

  @override
  String get encRowA => 'IPv4 ವಿಳಾಸಗಳು: ಎಲ್ಲೆಡೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ, ಅತ್ಯಂತ ನಿಧಾನ';

  @override
  String get encType => 'ಪ್ರಕಾರ';

  @override
  String get encThroughputHead => 'ವೇಗ. ';

  @override
  String get encThroughputBody =>
      'ಕಾಲಂಗಳು ಪ್ರತಿ ಉತ್ತರದ ಉಪಯುಕ್ತ ಡೇಟಾವನ್ನು ತೋರಿಸುತ್ತವೆ. ಡೌನ್‌ಲೋಡ್ ವೇಗವು ಇದಕ್ಕೆ ಸರಿಸುಮಾರು ಅನುಪಾತದಲ್ಲಿರುತ್ತದೆ: ಅದೇ ವಿನಂತಿ ಸಂಖ್ಯೆಯಲ್ಲಿ txt-raw, a ಗಿಂತ ಸುಮಾರು 4,5 ಪಟ್ಟು ವೇಗ. ಅಪ್‌ಲೋಡ್ (ಪ್ರತಿ ವಿನಂತಿಗೆ 128 ಬೈಟ್‌ಗಳು) ಎನ್‌ಕೋಡಿಂಗ್ ಮೇಲೆ ಅವಲಂಬಿತವಾಗಿಲ್ಲ.';

  @override
  String get enc1232Head => '1232 ಅಥವಾ 512. ';

  @override
  String get enc1232Body =>
      'ನಿಮ್ಮವರೆಗಿನ ಮಾರ್ಗ ಹಾದುಹೋಗಲು ಬಿಡುವ ಉತ್ತರದ ಗಾತ್ರ: EDNS ಇದ್ದರೆ 1232 ಬೈಟ್‌ಗಳು, ಇಲ್ಲದಿದ್ದರೆ 512 (ಸುಮಾರು ಮೂರು ಪಟ್ಟು ಕಡಿಮೆ ವೇಗ).';

  @override
  String get encForceHead => 'ಎನ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಬಲವಂತಪಡಿಸುವುದು ';

  @override
  String get encForceBody =>
      '(ಸೆಟ್ಟಿಂಗ್‌ಗಳು › ಸುಧಾರಿತ) “auto” ತಪ್ಪಾಗಿ ಆರಿಸಿದಾಗ ಮಾತ್ರ ಉಪಯುಕ್ತ. ರೆಸಲ್ವರ್‌ಗೆ ಮೀರಿದ ಎನ್‌ಕೋಡಿಂಗ್ ನಷ್ಟಗಳಿಗೆ ಅಥವಾ ಸಂಪರ್ಕವೇ ಆಗದಿರುವುದಕ್ಕೆ ಕಾರಣವಾಗುತ್ತದೆ.';

  @override
  String get encNoSession =>
      'ಯಾವ ಸೆಷನ್ ಕೂಡ ತೆರೆದಿಲ್ಲ: ಮುಂದಿನ ಸಂಪರ್ಕದಲ್ಲಿ ಎನ್‌ಕೋಡಿಂಗ್ ಆರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get welcome => 'VPN-over-DNS ಗೆ ಸ್ವಾಗತ';

  @override
  String get welcomeSub =>
      'ಉಳಿದೆಲ್ಲವೂ ನಿರ್ಬಂಧಿತವಾಗಿರುವಲ್ಲಿ ನಿಮ್ಮ TCP ಸಂಪರ್ಕಗಳು DNS ಮೂಲಕ ಹಾದುಹೋಗುತ್ತವೆ.';

  @override
  String get cardAccount => 'ನನ್ನ ಖಾತೆಯೊಂದಿಗೆ';

  @override
  String get cardAccountText =>
      'ನಿಮ್ಮ ಎಲ್ಲಾ ಅನುಮತಿಸಿದ ಪೋರ್ಟ್‌ಗಳು, ಅವಧಿ ಮಿತಿಯಿಲ್ಲದೆ. ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ಟೋಕನ್ ರಚಿಸಿ, ನಂತರ ಇಲ್ಲಿ ಅಂಟಿಸಿ.';

  @override
  String get cardAnon => 'ಅನಾಮಧೇಯ ಪ್ರಯೋಗ';

  @override
  String get cardAnonText =>
      'ಖಾತೆಯಿಲ್ಲದೆ: ssh (ಪೋರ್ಟ್ 22) ಮಾತ್ರ, 2 ನಿಮಿಷಗಳ ನಂತರ ಸೆಷನ್ ಕಡಿತಗೊಳ್ಳುತ್ತದೆ.';

  @override
  String get apiToken => 'API ಟೋಕನ್';

  @override
  String get noTokenYet =>
      'ಇನ್ನೂ ಟೋಕನ್ ಇಲ್ಲವೇ? Google ಮೂಲಕ https://www.vpnoverdns.com ಪೋರ್ಟಲ್‌ಗೆ ಲಾಗಿನ್ ಆಗಿ.';

  @override
  String get openPortal => 'ಸೈನ್ ಇನ್ ಮಾಡಿ ಅಥವಾ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get tokenRefusedTitle => 'ಟೋಕನ್ ನಿರಾಕರಿಸಲಾಗಿದೆ';

  @override
  String get tokenRefused =>
      'ಈ ಟೋಕನ್ ಇನ್ನು ಮುಂದೆ ಮಾನ್ಯವಲ್ಲ: ಅದನ್ನು ಅಳಿಸಲಾಗಿದೆ, ಅಥವಾ ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಅಳಿಸಲಾಗಿದೆ. ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ಹೊಸ ಟೋಕನ್ ರಚಿಸಿ ಮತ್ತು ಅದನ್ನು ಸೆಟ್ಟಿಂಗ್‌ಗಳು › VPN-over-DNS ಖಾತೆ ನಲ್ಲಿ ಉಳಿಸಿ, ಅಥವಾ ಅನಾಮಧೇಯ ಮೋಡ್‌ಗೆ ಬದಲಿಸಿ.';

  @override
  String get anonInfo =>
      'ಅನಾಮಧೇಯ ಪ್ರಯೋಗವು ನೀವು ಆರಿಸಿದ ಯಂತ್ರದ ಪೋರ್ಟ್ 22 ಗೆ 2 ನಿಮಿಷಗಳ ಸೆಷನ್ ತೆರೆಯುತ್ತದೆ. ಉಚಿತ ಖಾತೆ ಈ ಮಿತಿಗಳನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ.';

  @override
  String get pathTest => 'DNS ಮಾರ್ಗ ಪರೀಕ್ಷೆ';

  @override
  String get inProgress => 'ನಡೆಯುತ್ತಿದೆ…';

  @override
  String testResult(String resolver, int ms) {
    return 'ರೆಸಲ್ವರ್ $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ಉತ್ತರವಿಲ್ಲ';

  @override
  String get testingText =>
      'ನಿಮ್ಮ ರೆಸಲ್ವರ್ ಮೂಲಕ VPN-over-DNS ಸರ್ವರ್‌ಗೆ ಕೆಲವು ವಿನಂತಿಗಳು…';

  @override
  String get testOkText => 'ನಿಮ್ಮ ರೆಸಲ್ವರ್ ಮೂಲಕ ಸರ್ವರ್ ಉತ್ತರಿಸುತ್ತದೆ.';

  @override
  String get testFailText =>
      'ನಿಮ್ಮ ರೆಸಲ್ವರ್ ಟನಲ್ ವಿನಂತಿಗಳನ್ನು ರವಾನಿಸುವುದಿಲ್ಲ: ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಬೇರೆಯದನ್ನು ಆರಿಸಿ.';

  @override
  String get continueButton => 'ಮುಂದುವರಿಸಿ';

  @override
  String get tokenInvalid =>
      'ಅಮಾನ್ಯ ಟೋಕನ್: ಅದು vod3_ ನಿಂದ ಪ್ರಾರಂಭವಾಗುತ್ತದೆ ಮತ್ತು ಪೋರ್ಟಲ್‌ನಿಂದ ಬರುತ್ತದೆ';

  @override
  String get permanentTunnels => 'ಶಾಶ್ವತ ಟನಲ್‌ಗಳು';

  @override
  String get tunnelsIntro =>
      '“ಪ್ರಾರಂಭದಲ್ಲಿ” ಟನಲ್‌ಗಳು ಅಪ್ಲಿಕೇಶನ್ ಪ್ರಾರಂಭವಾದಾಗಲೇ ಆಲಿಸುತ್ತವೆ. DNS ಸೆಷನ್ ಮೊದಲ ಸ್ಥಳೀಯ ಸಂಪರ್ಕದಲ್ಲಿ ಮಾತ್ರ ತೆರೆಯಲಾಗುತ್ತದೆ, ಕೆಲವು ನಿಮಿಷ ಸಂಪರ್ಕವಿಲ್ಲದಿದ್ದರೆ ಮುಚ್ಚಲಾಗುತ್ತದೆ.';

  @override
  String get newTunnelButton => '+ ಹೊಸ ಟನಲ್';

  @override
  String get noTunnelExample =>
      'ಟನಲ್ ಇಲ್ಲ. ಉದಾಹರಣೆ: ಸ್ಥಳೀಯ ಪೋರ್ಟ್ 2222 ರಿಂದ mon-serveur.example.com:22 ಗೆ.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: ನಿಮ್ಮ ಖಾತೆ $ports ಪೋರ್ಟ್‌ಗಳನ್ನು ಮಾತ್ರ ಅನುಮತಿಸುತ್ತದೆ (ಪೋರ್ಟ್ $port ತಿರಸ್ಕರಿಸಲ್ಪಡುತ್ತದೆ). ಪೋರ್ಟ್‌ಗಳನ್ನು ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ಹೊಂದಿಸಲಾಗುತ್ತದೆ.';
  }

  @override
  String get colName => 'ಹೆಸರು';

  @override
  String get colLocal => 'ಸ್ಥಳೀಯ ಆಲಿಸುವಿಕೆ';

  @override
  String get colDest => 'ಗಮ್ಯಸ್ಥಾನ';

  @override
  String get colAuto => 'ಪ್ರಾರಂಭದಲ್ಲಿ';

  @override
  String get colState => 'ಸ್ಥಿತಿ';

  @override
  String get colTraffic => 'ಟ್ರಾಫಿಕ್';

  @override
  String get stoppedLower => 'ನಿಂತಿದೆ';

  @override
  String get portBusy => 'ಸ್ಥಳೀಯ ಪೋರ್ಟ್ ಬಳಕೆಯಲ್ಲಿದೆ';

  @override
  String get errorLower => 'ದೋಷ';

  @override
  String cutSuffix(String time) {
    return ' · ಕಡಿತ $time';
  }

  @override
  String get deleteTunnelTitle => 'ಟನಲ್ ಅಳಿಸಬೇಕೇ?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” ಇನ್ನು ಆಲಿಸುವುದಿಲ್ಲ.';
  }

  @override
  String get newTunnelTitle => 'ಹೊಸ ಟನಲ್';

  @override
  String get editTunnelTitle => 'ಟನಲ್ ಸಂಪಾದಿಸಿ';

  @override
  String get tunnelNameHint => 'ಮನೆಯ SSH';

  @override
  String get bindAddress => 'ಆಲಿಸುವ ವಿಳಾಸ';

  @override
  String get localPort => 'ಸ್ಥಳೀಯ ಪೋರ್ಟ್';

  @override
  String get bindHelp =>
      '127.0.0.1: ಈ ಯಂತ್ರ ಮಾತ್ರ; 0.0.0.0: ಇಡೀ ಸ್ಥಳೀಯ ನೆಟ್‌ವರ್ಕ್.';

  @override
  String get destination => 'ಗಮ್ಯಸ್ಥಾನ (ಹೆಸರು ಅಥವಾ ವಿಳಾಸ)';

  @override
  String get listenAtStart => 'ಅಪ್ಲಿಕೇಶನ್ ಪ್ರಾರಂಭದಲ್ಲಿ ಆಲಿಸಿ';

  @override
  String get nameDestRequired => 'ಹೆಸರು ಮತ್ತು ಗಮ್ಯಸ್ಥಾನ ಕಡ್ಡಾಯ';

  @override
  String get portsBetween => 'ಪೋರ್ಟ್‌ಗಳು 1 ರಿಂದ 65535 ರವರೆಗೆ';

  @override
  String get copyForSupport => 'ಬೆಂಬಲಕ್ಕಾಗಿ ನಕಲಿಸಿ';

  @override
  String get logCopied => 'ಲಾಗ್ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get searchLabel => 'ಹುಡುಕಿ';

  @override
  String get searchHint => 'ಹೆಸರು, ವಿಳಾಸ…';

  @override
  String get unnamed => '(ಹೆಸರಿಲ್ಲ)';

  @override
  String get unsavedChanges => 'ಉಳಿಸದ ಬದಲಾವಣೆಗಳು';

  @override
  String get duplicateTip => 'ಹೋಸ್ಟ್ ನಕಲು ಮಾಡಿ (ಹೆಸರಿನ ನಂತರ #1, #2…)';

  @override
  String get deleteHostTip => 'ಹೋಸ್ಟ್ ಅಳಿಸಿ';

  @override
  String get newHostButton => '+ ಹೊಸ ಹೋಸ್ಟ್';

  @override
  String importTip(String path) {
    return '$path ನ ಹೋಸ್ಟ್‌ಗಳನ್ನು ಆಮದು ಮಾಡುತ್ತದೆ';
  }

  @override
  String importButton(String path) {
    return '$path ಆಮದು ಮಾಡಿ';
  }

  @override
  String emptyHosts(String path) {
    return 'ಹೋಸ್ಟ್ ಸೇರಿಸಿ, ಅಥವಾ ನಿಮ್ಮ $path ಆಮದು ಮಾಡಿ.';
  }

  @override
  String get hostBase => 'ಹೋಸ್ಟ್';

  @override
  String get deleteHostTitle => 'ಹೋಸ್ಟ್ ಅಳಿಸಬೇಕೇ?';

  @override
  String deleteHostBody(String name) {
    return '“$name” ಮತ್ತು ಅದರ ಉಳಿಸಿದ ರಹಸ್ಯಗಳನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ.';
  }

  @override
  String importNotFound(String path) {
    return '$path ಸಿಗಲಿಲ್ಲ';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path ನಿಂದ $n ಹೋಸ್ಟ್‌ಗಳು ಆಮದಾಗಿವೆ',
      one: '$path ನಿಂದ $n ಹೋಸ್ಟ್ ಆಮದಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'ಇಲ್ಲ';

  @override
  String get persistAuto =>
      'ಸ್ವಯಂ (tmux, ಇಲ್ಲದಿದ್ದರೆ screen, ಇಲ್ಲದಿದ್ದರೆ zellij)';

  @override
  String get persistTitle => 'ಸರ್ವರ್‌ನಲ್ಲಿ ಸ್ಥಿರ ಸೆಷನ್';

  @override
  String get sessionName => 'ಸೆಷನ್ ಹೆಸರು';

  @override
  String get persistHelpOff =>
      'ಸ್ಥಿರ ಸೆಷನ್‌ನೊಂದಿಗೆ, ಸಂಪರ್ಕ ಕಳೆದುಹೋದಾಗಲೂ ನಿಮ್ಮ ಪ್ರೋಗ್ರಾಂಗಳು ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತವೆ, ಮತ್ತು ಸೆಷನ್ ಅನ್ನು ಮತ್ತೆ ಮುಂದುವರಿಸಬಹುದು: ಅಪ್ಲಿಕೇಶನ್ ತಾನಾಗಿ ಮರುಸಂಪರ್ಕಿಸುತ್ತದೆ ಮತ್ತು ನಿಮ್ಮ ಪರದೆ ಮರಳಿ ಸಿಗುತ್ತದೆ.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'ಈ ಹೋಸ್ಟ್‌ನ ಪ್ರತಿ ಟರ್ಮಿನಲ್‌ಗೂ ಸರ್ವರ್‌ನಲ್ಲಿ ತನ್ನದೇ ಆದ ಸೆಷನ್ ಇರುತ್ತದೆ: “$name-1”, “$name-2”… (ಮೊದಲ ಖಾಲಿ ಸಂಖ್ಯೆ), ಇಲ್ಲದಿದ್ದರೆ ರಚಿಸಲಾಗುತ್ತದೆ (ಪ್ರಾರಂಭದ ಕಮಾಂಡ್ ರಚನೆಯಾದಾಗ ಮಾತ್ರ ಚಲಿಸುತ್ತದೆ). ಸಂಪರ್ಕ ಕಳೆದುಹೋದರೆ: ಸ್ವಯಂ ಮರುಸಂಪರ್ಕ, 4 ನಿಮಿಷಗಳಲ್ಲಿ ಗರಿಷ್ಠ 8 ಪ್ರಯತ್ನಗಳು. ಮುಚ್ಚಿದ ಟರ್ಮಿನಲ್ ತನ್ನ ಸೆಷನ್ ಅನ್ನು ಸರ್ವರ್‌ನಲ್ಲಿ ಬಿಡುತ್ತದೆ: ಮುಂದಿನ ಟರ್ಮಿನಲ್ ಅದನ್ನು ಮತ್ತೆ ಕಂಡುಕೊಳ್ಳುತ್ತದೆ. $autoNoteಸೆಷನ್ ಮುಚ್ಚದೆ ಹೊರಬರಲು: ಬೇರ್ಪಡಿಸಿ (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'ಸ್ವಯಂ ಆಯ್ಕೆಯು ಸರ್ವರ್‌ನಲ್ಲಿ ಸ್ಥಾಪಿತವಾದ ಮೊದಲ ಸಾಧನವನ್ನು ಬಳಸುತ್ತದೆ; ಯಾವುದೂ ಇಲ್ಲದಿದ್ದರೆ ಸಾಮಾನ್ಯ ಶೆಲ್.';

  @override
  String fillIn(String fields) {
    return 'ತುಂಬಬೇಕಾದವು: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'ತುಂಬಬೇಕಾದವು (ಉಳಿಸಿದ ಸೆಟ್ಟಿಂಗ್‌ಗಳು): $fields';
  }

  @override
  String get openSavedTip =>
      'ಉಳಿಸಿದ ಸೆಟ್ಟಿಂಗ್‌ಗಳೊಂದಿಗೆ ಟರ್ಮಿನಲ್ ತೆರೆಯುತ್ತದೆ; ನಿಮ್ಮ ಬದಲಾವಣೆಗಳು ಫಾರ್ಮ್‌ನಲ್ಲಿ ಉಳಿಯುತ್ತವೆ';

  @override
  String get openWithoutSave => 'ಉಳಿಸದೆ ಟರ್ಮಿನಲ್ ತೆರೆಯಿರಿ';

  @override
  String get openTerminal => 'ಟರ್ಮಿನಲ್ ತೆರೆಯಿರಿ';

  @override
  String get newHostTitle => 'ಹೊಸ ಹೋಸ್ಟ್';

  @override
  String get unsavedBanner => '● ಉಳಿಸದ ಬದಲಾವಣೆಗಳು';

  @override
  String get cancelChangesTip =>
      'ಬದಲಾವಣೆಗಳನ್ನು ರದ್ದುಮಾಡಿ: ಫಾರ್ಮ್ ಉಳಿಸಿದ ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಗೆ ಮರಳುತ್ತದೆ';

  @override
  String fillBeforeSave(String fields) {
    return 'ಉಳಿಸುವ ಮೊದಲು ತುಂಬಬೇಕಾದವು: $fields';
  }

  @override
  String get displayName => 'ತೋರಿಸುವ ಹೆಸರು';

  @override
  String get hostField => 'ಹೋಸ್ಟ್ (ಹೆಸರು ಅಥವಾ IPv4 / IPv6 ವಿಳಾಸ)';

  @override
  String get userField => 'ಬಳಕೆದಾರ';

  @override
  String get authTitle => 'ದೃಢೀಕರಣ';

  @override
  String get authInherit => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get authKey => 'SSH ಕೀಲಿ';

  @override
  String get authPassword => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir ನ ಕೀಲಿಗಳು';
  }

  @override
  String get privateKey => 'ಖಾಸಗಿ ಕೀಲಿ';

  @override
  String passphraseLabel(String store) {
    return 'ಪಾಸ್‌ಫ್ರೇಸ್ ($store ನಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ; ಖಾಲಿ: ಕೀಲಿಗೆ ಇದ್ದರೆ ಕೇಳಲಾಗುತ್ತದೆ)';
  }

  @override
  String passwordLabel(String store) {
    return 'ಪಾಸ್‌ವರ್ಡ್ ($store ನಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ; ಖಾಲಿ: ಪ್ರತಿ ಸಂಪರ್ಕಕ್ಕೆ ಕೇಳಲಾಗುತ್ತದೆ)';
  }

  @override
  String get noPublicKey => 'ಪಕ್ಕದಲ್ಲಿ ಸಾರ್ವಜನಿಕ ಕೀಲಿ (.pub) ಇಲ್ಲ';

  @override
  String get copyPublicKey => 'ಸಾರ್ವಜನಿಕ ಕೀಲಿ ನಕಲಿಸಿ';

  @override
  String get publicKeyCopied => 'ಸಾರ್ವಜನಿಕ ಕೀಲಿ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get generateKey => 'ಹೊಸ ಕೀಲಿ ರಚಿಸಿ';

  @override
  String inheritText(String value) {
    return 'ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಹೊಂದಿಸಿದ ಡೀಫಾಲ್ಟ್ ದೃಢೀಕರಣ: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'ಕೀಲಿ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir ನ ಪ್ರಮಾಣಿತ ಕೀಲಿಗಳು (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, ನಂತರ id_ecdsa, ನಂತರ id_rsa ಪ್ರಯತ್ನಿಸುತ್ತದೆ.';
  }

  @override
  String get fingerprintLabel => 'ಸರ್ವರ್ ಫಿಂಗರ್‌ಪ್ರಿಂಟ್:';

  @override
  String get fingerprintNone => 'ಮೊದಲ ಸಂಪರ್ಕದಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ';

  @override
  String fingerprintSeen(String date) {
    return '· $date ರಂದು ಕಂಡದ್ದು';
  }

  @override
  String get forwardsTitle => 'ಈ ಹೋಸ್ಟ್‌ನ ಫಾರ್ವರ್ಡಿಂಗ್‌ಗಳು (SSH ಸೆಷನ್‌ನಲ್ಲಿ)';

  @override
  String get forwardsNone =>
      'ಯಾವುದೂ ಇಲ್ಲ. ಸ್ಥಳೀಯ (-L): ಈ ಯಂತ್ರದ ಪೋರ್ಟ್ ಅನ್ನು ಸರ್ವರ್‌ಗೆ ಕಾಣುವ ವಿಳಾಸಕ್ಕೆ; ದೂರಸ್ಥ (-R): ಸರ್ವರ್‌ನ ಪೋರ್ಟ್ ಅನ್ನು ಈ ಯಂತ್ರಕ್ಕೆ.';

  @override
  String get startupCommand => 'ಪ್ರಾರಂಭದ ಕಮಾಂಡ್';

  @override
  String get jumpHost => 'ಜಂಪ್ (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (ಸೆಕೆಂಡ್‌ಗಳು, 0: ಇಲ್ಲ)';

  @override
  String get themeAndFont => 'ಟರ್ಮಿನಲ್ ಥೀಮ್ ಮತ್ತು ಫಾಂಟ್';

  @override
  String get themeNight => 'ರಾತ್ರಿ';

  @override
  String get themeLight => 'ತಿಳಿ';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size ಪಾಯಿಂಟ್';
  }

  @override
  String get fwdLocal => 'ಸ್ಥಳೀಯ -L';

  @override
  String get fwdRemote => 'ದೂರಸ್ಥ -R';

  @override
  String get portHint => 'ಪೋರ್ಟ್';

  @override
  String get destHostHint => 'ಗಮ್ಯಸ್ಥಾನ ಹೋಸ್ಟ್';

  @override
  String get hostOnlyProblem =>
      'ಹೋಸ್ಟ್ ಮಾತ್ರ: ಪೋರ್ಟ್ ಬಲಭಾಗದ ಕ್ಷೇತ್ರದಲ್ಲಿ ಹೋಗುತ್ತದೆ';

  @override
  String get removeForward => 'ಫಾರ್ವರ್ಡಿಂಗ್ ತೆಗೆದುಹಾಕಿ';

  @override
  String get missName => 'ತೋರಿಸುವ ಹೆಸರು';

  @override
  String get missHost => 'ಹೋಸ್ಟ್';

  @override
  String get missPort => 'ಮಾನ್ಯ ಪೋರ್ಟ್';

  @override
  String get missUser => 'ಬಳಕೆದಾರ';

  @override
  String get missKey => 'ಖಾಸಗಿ ಕೀಲಿ';

  @override
  String get missForwards =>
      'ಫಾರ್ವರ್ಡಿಂಗ್‌ಗಳು (ಪೋರ್ಟ್‌ಗಳು 1 ರಿಂದ 65535, ಗಮ್ಯಸ್ಥಾನ ಹೋಸ್ಟ್)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS ಖಾತೆ';

  @override
  String get apiTokenCreated => 'API ಟೋಕನ್ (ಪೋರ್ಟಲ್‌ನಲ್ಲಿ ರಚಿಸಲಾಗಿದೆ)';

  @override
  String get saveToken => 'ಟೋಕನ್ ಉಳಿಸಿ';

  @override
  String allowedPorts(String ports) {
    return 'ಅನುಮತಿಸಿದ ಪೋರ್ಟ್‌ಗಳು: $ports';
  }

  @override
  String get anonymousMode => 'ಅನಾಮಧೇಯ ಮೋಡ್ (ssh ಮಾತ್ರ, 2 ನಿಮಿಷಗಳ ಸೆಷನ್‌ಗಳು)';

  @override
  String get tokenRemoved => 'ಟೋಕನ್ ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String tokenSaved(String store) {
    return 'ಟೋಕನ್ ಅನ್ನು $store ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get cardResolver => 'DNS ರೆಸಲ್ವರ್';

  @override
  String get resolverNote => 'ವೇಗದ ಮೇಲೆ ರೆಸಲ್ವರ್ ಅತಿ ಹೆಚ್ಚು ಪ್ರಭಾವ ಬೀರುತ್ತದೆ.';

  @override
  String get measuring => 'ಅಳೆಯಲಾಗುತ್ತಿದೆ…';

  @override
  String get measureAll => 'ಎಲ್ಲವನ್ನೂ ಅಳೆಯಿರಿ';

  @override
  String get enterResolverIp => 'ರೆಸಲ್ವರ್‌ನ IP ವಿಳಾಸ ನಮೂದಿಸಿ, ನಂತರ Enter ಒತ್ತಿ';

  @override
  String get invalidIp => 'ಅಮಾನ್ಯ IP ವಿಳಾಸ';

  @override
  String resolverUsed(String ip) {
    return 'ರೆಸಲ್ವರ್ $ip ಬಳಸಲಾಗುತ್ತಿದೆ';
  }

  @override
  String resolverSystem(String addr) {
    return 'ಸಿಸ್ಟಂ ($addr)';
  }

  @override
  String get notFoundLower => 'ಸಿಗಲಿಲ್ಲ';

  @override
  String get resolverCustom => 'ಕಸ್ಟಮ್';

  @override
  String get customHint => 'ರೆಸಲ್ವರ್‌ನ IP ವಿಳಾಸ, ನಂತರ Enter';

  @override
  String get fasterResolver => 'ಹೆಚ್ಚು ವೇಗದ ರೆಸಲ್ವರ್';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best ಸರಾಸರಿ $ms ms ನಲ್ಲಿ ಉತ್ತರಿಸುತ್ತದೆ.\nನೀವು ಬಳಸುತ್ತಿರುವ $current, $status.\n\nಬದಲಾಯಿಸಿದರೆ ಪ್ರಸ್ತುತ ಸೆಷನ್ ಮತ್ತೆ ತೆರೆಯುತ್ತದೆ.';
  }

  @override
  String get notMeasured => 'ಅಳೆಯಲಾಗಿಲ್ಲ';

  @override
  String answersIn(int ms) {
    return '$ms ms ನಲ್ಲಿ ಉತ್ತರಿಸುತ್ತದೆ';
  }

  @override
  String get answersBadly => 'ಸರಿಯಾಗಿ ಉತ್ತರಿಸುವುದಿಲ್ಲ';

  @override
  String staySame(String name) {
    return '$name ನಲ್ಲೇ ಉಳಿಯಿರಿ';
  }

  @override
  String switchTo(String name) {
    return '$name ಗೆ ಬದಲಾಯಿಸಿ';
  }

  @override
  String systemNamed(String addr) {
    return 'ಸಿಸ್ಟಂ ($addr)';
  }

  @override
  String get noReplyFilter => 'ಉತ್ತರವಿಲ್ಲ (ಟನಲ್ ಫಿಲ್ಟರ್ ಆಗುತ್ತಿದೆಯೇ?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % ನಷ್ಟ';
  }

  @override
  String get cardSshAuth => 'ಡೀಫಾಲ್ಟ್ SSH ದೃಢೀಕರಣ';

  @override
  String get sshAuthNote =>
      '“ಡೀಫಾಲ್ಟ್” ಗೆ ಹೊಂದಿಸಿದ ಹೋಸ್ಟ್‌ಗಳು ಇದನ್ನು ಬಳಸುತ್ತವೆ (ಹೊಸ ಹೋಸ್ಟ್‌ಗಳ ಆಯ್ಕೆ).';

  @override
  String get cardApplication => 'ಅಪ್ಲಿಕೇಶನ್';

  @override
  String get launchAtLogin =>
      'ಲಾಗಿನ್ ಆದಾಗ ಪ್ರಾರಂಭಿಸಿ (ಮರೆಮಾಡಿದ ವಿಂಡೋ, ಟನಲ್‌ಗಳು ಆಲಿಸುತ್ತಿವೆ)';

  @override
  String get stayMenuBar => 'ವಿಂಡೋ ಮುಚ್ಚಿದಾಗ ಮೆನು ಬಾರ್‌ನಲ್ಲಿ ಉಳಿಯಿರಿ';

  @override
  String get stayTray => 'ವಿಂಡೋ ಮುಚ್ಚಿದಾಗ ಅಧಿಸೂಚನೆ ಪ್ರದೇಶದಲ್ಲಿ ಉಳಿಯಿರಿ';

  @override
  String get autoReconnect =>
      'ಸಂಪರ್ಕದ ಸಮಯದಲ್ಲಿ ಸೆಷನ್ ಕಡಿತಗೊಂಡರೆ ಸ್ವಯಂ ಮರುಸಂಪರ್ಕ';

  @override
  String get notifyOnDrop => 'ಟನಲ್ ಅಥವಾ ಸೆಷನ್ ಕಡಿತಗೊಂಡಾಗ ಅಧಿಸೂಚನೆ';

  @override
  String get cardAdvanced => 'ಸುಧಾರಿತ';

  @override
  String get parallel => 'ಸಮಾನಾಂತರ';

  @override
  String get maxRate => 'ಗರಿಷ್ಠ ವಿನಂತಿ/ಸೆ';

  @override
  String get closeAfter => 'ಇಷ್ಟು ನಂತರ ಸೆಷನ್ ಮುಚ್ಚಿ (ಸಂಪರ್ಕವಿಲ್ಲದ ನಿಮಿಷಗಳು)';

  @override
  String get verboseLog => 'ವಿವರವಾದ ಲಾಗ್';

  @override
  String get advancedNote =>
      'ಸೆಕೆಂಡಿಗೆ 400 ವಿನಂತಿಗಳನ್ನು ಮೀರಿದರೆ, ಸಾರ್ವಜನಿಕ ರೆಸಲ್ವರ್‌ಗಳು ಸರ್ವರ್‌ನ ವಿಳಾಸವನ್ನು ಮಿತಿಗೊಳಿಸುತ್ತವೆ. ಎನ್‌ಕೋಡಿಂಗ್ ತಕ್ಷಣ ಅನ್ವಯಿಸುತ್ತದೆ (ಸೆಷನ್ ಮತ್ತೆ ತೆರೆಯಲಾಗುತ್ತದೆ); ಇತರ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಮುಂದಿನ ಸೆಷನ್‌ನಲ್ಲಿ.';

  @override
  String get resolverSystemName => 'ಸಿಸ್ಟಂ';

  @override
  String get copiedClipboard => 'ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get resume => 'ಮುಂದುವರಿಸಿ';

  @override
  String get reconnectPersistTip => 'ಮರುಸಂಪರ್ಕಿಸಿ ಮತ್ತು ಸೆಷನ್ ಮರಳಿ ಪಡೆಯಿರಿ';

  @override
  String get reconnectTip => 'ಮರುಸಂಪರ್ಕಿಸಿ';

  @override
  String detachedTitle(String name) {
    return 'ಸೆಷನ್ “$name” ಬೇರ್ಪಡಿಸಲಾಗಿದೆ';
  }

  @override
  String detachedBody(String host) {
    return 'ಅದು $host ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ನೀವು ಬಿಟ್ಟ ಸ್ಥಳದಿಂದಲೇ ಮುಂದುವರಿಸಬಹುದು.';
  }

  @override
  String get resumeSession => 'ಸೆಷನ್ ಮುಂದುವರಿಸಿ';

  @override
  String get statusConnectingDirect => 'ನೇರ ಸಂಪರ್ಕ…';

  @override
  String get statusConnectingDns => 'DNS ಟನಲ್ ಮೂಲಕ ಸಂಪರ್ಕ…';

  @override
  String get statusViaDirect => 'ನೇರ SSH, DNS ಇಲ್ಲದೆ';

  @override
  String get statusViaDns => 'DNS ಟನಲ್ ಮೂಲಕ';

  @override
  String statusFingerprint(String via) {
    return '$via · ಫಿಂಗರ್‌ಪ್ರಿಂಟ್ ಪರಿಶೀಲಿಸಲಾಗಿದೆ';
  }

  @override
  String statusPersistent(String name) {
    return 'ಸ್ಥಿರ ಸೆಷನ್ “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'ಅನಾಮಧೇಯ ಸಂಪರ್ಕ $time ನಲ್ಲಿ ಕಡಿತಗೊಳ್ಳುತ್ತದೆ';
  }

  @override
  String get statusEnded => 'ಸೆಷನ್ ಮುಗಿದಿದೆ';

  @override
  String statusDetached(String name) {
    return 'ಸೆಷನ್ “$name” ಬೇರ್ಪಡಿಸಲಾಗಿದೆ';
  }

  @override
  String get statusOnServer => 'ಅದು ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ';

  @override
  String get statusFailed => 'ಸಂಪರ್ಕ ವಿಫಲವಾಗಿದೆ';

  @override
  String get closeSshTip => 'SSH ಸೆಷನ್ ಮುಚ್ಚಿ';

  @override
  String endSessionTitle(String name) {
    return 'ಸೆಷನ್ “$name” ಅನ್ನು ಕೊನೆಗೊಳಿಸಬೇಕೇ?';
  }

  @override
  String endSessionBody(String host) {
    return '$host ನ ಈ ಸೆಷನ್‌ನಲ್ಲಿ ಚಾಲನೆಯಲ್ಲಿರುವ ಪ್ರೋಗ್ರಾಂಗಳು ನಿಲ್ಲಿಸಲ್ಪಡುತ್ತವೆ.';
  }

  @override
  String get endSessionNotConnected =>
      'ಟ್ಯಾಬ್ ಸಂಪರ್ಕಗೊಂಡಿಲ್ಲ: ಇದಕ್ಕಾಗಿ ಸಂಪರ್ಕವನ್ನು ಮತ್ತೆ ತೆರೆಯಲಾಗುತ್ತದೆ (ಉಳಿಸದಿದ್ದರೆ ಪಾಸ್‌ವರ್ಡ್ ಅಥವಾ ಪಾಸ್‌ಫ್ರೇಸ್ ಕೇಳಲಾಗುತ್ತದೆ). ಅದು ವಿಫಲವಾದರೆ, ಟ್ಯಾಬ್ ಹೇಗಾದರೂ ಮುಚ್ಚಲ್ಪಡುತ್ತದೆ ಮತ್ತು ಸೆಷನ್ ಸರ್ವರ್‌ನಲ್ಲಿ ಉಳಿಯಬಹುದು.';

  @override
  String get endButton => 'ಕೊನೆಗೊಳಿಸಿ';

  @override
  String get detachButton => 'ಬೇರ್ಪಡಿಸಿ';

  @override
  String get detachTip =>
      'ಟ್ಯಾಬ್ ಉಳಿಯುತ್ತದೆ; ಸೆಷನ್ ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ನಂತರ ಮುಂದುವರಿಸಬಹುದು';

  @override
  String endTip(String name) {
    return 'ಸರ್ವರ್‌ನಲ್ಲಿ ಸೆಷನ್ “$name” ಅನ್ನು ನಿಲ್ಲಿಸಿ ಟ್ಯಾಬ್ ಮುಚ್ಚುತ್ತದೆ';
  }

  @override
  String get allTerminals => 'ಎಲ್ಲಾ ಟರ್ಮಿನಲ್‌ಗಳು';

  @override
  String newTerminalTo(String host) {
    return '$host ಗೆ ಹೊಸ ಟರ್ಮಿನಲ್';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH ಹೋಸ್ಟ್‌ಗಳಲ್ಲಿ ತುಂಬಬೇಕಾದವು: $fields';
  }

  @override
  String get newTerminal => 'ಹೊಸ ಟರ್ಮಿನಲ್';

  @override
  String hostIncomplete(String host) {
    return '$host (ಪೂರ್ಣಗೊಳಿಸಬೇಕು)';
  }

  @override
  String get noHostMenu => 'ಹೋಸ್ಟ್ ಇಲ್ಲ: “SSH ಹೋಸ್ಟ್‌ಗಳು” ನಲ್ಲಿ ಸೇರಿಸಿ';

  @override
  String get noSession => 'ಯಾವ SSH ಸೆಷನ್ ಕೂಡ ತೆರೆದಿಲ್ಲ';

  @override
  String get chooseHostDirect =>
      'ಹೋಸ್ಟ್ ಆರಿಸಿ: DNS ಟನಲ್ ಇಲ್ಲದೆ ನೇರ SSH ಸಂಪರ್ಕ.';

  @override
  String get chooseHostDns => 'ಹೋಸ್ಟ್ ಆರಿಸಿ: ಸಂಪರ್ಕ DNS ಟನಲ್ ಮೂಲಕ ಹೋಗುತ್ತದೆ.';

  @override
  String get manageHosts => 'ಹೋಸ್ಟ್‌ಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get prevTerminals => 'ಹಿಂದಿನ ಟರ್ಮಿನಲ್‌ಗಳು';

  @override
  String get nextTerminals => 'ಮುಂದಿನ ಟರ್ಮಿನಲ್‌ಗಳು';

  @override
  String get toAdd => 'ಪೂರ್ಣಗೊಳಿಸಬೇಕು';

  @override
  String sayDetachedHost(String name, String host) {
    return 'ಸೆಷನ್ “$name” ಬೇರ್ಪಡಿಸಲಾಗಿದೆ: ಅದು $host ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದುವರಿಸಬಹುದು (ಮುಂದುವರಿಸಿ ಬಟನ್).';
  }

  @override
  String sayDetached(String name) {
    return 'ಸೆಷನ್ “$name” ಬೇರ್ಪಡಿಸಲಾಗಿದೆ: ಅದು ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದುವರಿಸಬಹುದು (ಮುಂದುವರಿಸಿ ಬಟನ್).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS ಟನಲ್ ಮೂಲಕ $host:$port ಗೆ ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH ಸೆಷನ್ $seconds ಸೆಗಳಲ್ಲಿ ಸ್ಥಾಪಿತವಾಯಿತು';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'ಸ್ಥಿರ ಸೆಷನ್ “$name” ($tool): ಸಂಪರ್ಕ ಕಳೆದುಹೋದರೆ, ಅದು ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮರುಸಂಪರ್ಕದಲ್ಲಿ ಮತ್ತೆ ಮುಂದುವರಿಸಲಾಗುತ್ತದೆ.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. ಸೆಷನ್ “$name” ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ: ಮುಂದುವರಿಸಿ ಅದನ್ನು ಮತ್ತೆ ತೆರೆಯುತ್ತದೆ ($seconds ಸೆ ಗಾಗಿ), ನಿಮ್ಮ ಟೋಕನ್ ಮಿತಿಯನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ.';
  }

  @override
  String sayDisconnected(String name) {
    return 'ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿದೆ. ಸೆಷನ್ “$name” ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದುವರಿಸಬಹುದು (ಮುಂದುವರಿಸಿ ಬಟನ್).';
  }

  @override
  String get sayConnectionLost => 'ಸಂಪರ್ಕ ಕಳೆದುಹೋಯಿತು';

  @override
  String get sayEnded => 'ಸೆಷನ್ ಮುಗಿದಿದೆ.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. ಮಿತಿಯಿಲ್ಲದ ಸಂಪರ್ಕಗಳಿಗಾಗಿ, ಸೆಟ್ಟಿಂಗ್‌ಗಳು › VPN-over-DNS ಖಾತೆ ಯಲ್ಲಿ ನಿಮ್ಮ ಟೋಕನ್ ನಮೂದಿಸಿ ಮತ್ತು “ಅನಾಮಧೇಯ ಮೋಡ್” ಆಯ್ಕೆ ತೆಗೆಯಿರಿ.';
  }

  @override
  String sayFailed(String error) {
    return 'ವಿಫಲ: $error';
  }

  @override
  String sayJump(String host) {
    return '$host ಮೂಲಕ ಜಂಪ್…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port ಗೆ ನೇರ ಸಂಪರ್ಕ (DNS ಟನಲ್ ಇಲ್ಲದೆ)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'ಕೀಲಿ ಸಿಗಲಿಲ್ಲ: $path';
  }

  @override
  String askPassword(String host) {
    return '$host ನ ಪಾಸ್‌ವರ್ಡ್';
  }

  @override
  String askPassphrase(String path) {
    return 'ಕೀಲಿ $path ನ ಪಾಸ್‌ಫ್ರೇಸ್';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'ಕೀಲಿ $path ಓದಲಾಗುತ್ತಿಲ್ಲ: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host ನ ಕೀಲಿ ಬದಲಾಗಿದೆ!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host ಗೆ ಮೊದಲ ಸಂಪರ್ಕ';
  }

  @override
  String get hostKeyChangedBody =>
      'ನೀಡಿದ ಕೀಲಿ ಉಳಿಸಿದ ಕೀಲಿಗಿಂತ ಭಿನ್ನವಾಗಿದೆ. ಇದು ದಾಳಿ (ಪ್ರತಿಬಂಧ) ಅಥವಾ ಸರ್ವರ್‌ನ ಮರುಸ್ಥಾಪನೆ ಆಗಿರಬಹುದು.';

  @override
  String get hostKeyFirstBody =>
      'ಒಪ್ಪಿಕೊಳ್ಳುವ ಮೊದಲು ಸರ್ವರ್ ಕೀಲಿಯ ಫಿಂಗರ್‌ಪ್ರಿಂಟ್ ಪರಿಶೀಲಿಸಿ:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'ಉಳಿಸಲಾಗಿದೆ: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'ಸ್ಥಳೀಯ ಫಾರ್ವರ್ಡಿಂಗ್ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'ಪೋರ್ಟ್ $port ನ ದೂರಸ್ಥ ಫಾರ್ವರ್ಡಿಂಗ್ ಅನ್ನು ಸರ್ವರ್ ತಿರಸ್ಕರಿಸಿದೆ';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'ದೂರಸ್ಥ ಫಾರ್ವರ್ಡಿಂಗ್ ಸರ್ವರ್‌ನ ಪೋರ್ಟ್ $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type ಫಾರ್ವರ್ಡಿಂಗ್ $listen ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries ಪ್ರಯತ್ನಗಳ ನಂತರ ಕೈಬಿಡಲಾಗಿದೆ. ಸೆಷನ್ “$name” ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದುವರಿಸಬಹುದು (ಮುಂದುವರಿಸಿ ಬಟನ್).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay ಸೆ ನಲ್ಲಿ ಮರುಸಂಪರ್ಕ (ಪ್ರಯತ್ನ $n/$total), ಸೆಷನ್ ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದುವರಿಸಲಾಗುತ್ತದೆ…';
  }

  @override
  String sayEnding(String name) {
    return 'ಸರ್ವರ್‌ನಲ್ಲಿ ಸೆಷನ್ “$name” ಕೊನೆಗೊಳಿಸಲಾಗುತ್ತಿದೆ…';
  }

  @override
  String sayEndingNew(String name) {
    return 'ಸರ್ವರ್‌ನಲ್ಲಿ ಸೆಷನ್ “$name” ಕೊನೆಗೊಳಿಸಲಾಗುತ್ತಿದೆ (ಹೊಸ ಸಂಪರ್ಕ)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'ಸರ್ವರ್‌ನಲ್ಲಿ ಸೆಷನ್ “$name” ಕೊನೆಗೊಳಿಸಲು, ಸಂಪರ್ಕವನ್ನು ಮತ್ತೆ ತೆರೆಯಲಾಗುತ್ತದೆ.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host ನ ಸೆಷನ್ “$name” ಅನ್ನು ಕೊನೆಗೊಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ ($error): ಟ್ಯಾಬ್ ಮುಚ್ಚಲಾಗಿದೆ, ಆದರೆ ಅದು ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯಬಹುದು (ಈ ಹೋಸ್ಟ್‌ಗೆ ಮುಂದಿನ ಸಂಪರ್ಕದಲ್ಲಿ ಬೇರ್ಪಡಿಸಿದ ರೂಪದಲ್ಲಿ ಮತ್ತೆ ಕಾಣಿಸುತ್ತದೆ).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'ಮರುಸಂಪರ್ಕ ರದ್ದಾಗಿದೆ. ಸೆಷನ್ “$name” ಸರ್ವರ್‌ನಲ್ಲಿ ಮುಂದುವರಿಯುತ್ತದೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದುವರಿಸಬಹುದು (ಮುಂದುವರಿಸಿ ಬಟನ್).';
  }

  @override
  String sayResuming(String name) {
    return 'ಸೆಷನ್ “$name” ಮುಂದುವರಿಸಲಾಗುತ್ತಿದೆ…';
  }

  @override
  String get errTooManyJumps => 'ತುಂಬಾ ಜಂಪ್‌ಗಳು (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'ಅನಾಮಧೇಯ ಮೋಡ್‌ನಲ್ಲಿ, ಪ್ರತಿ ಸಂಪರ್ಕವನ್ನು ತೆರೆದ $seconds ಸೆ ನಂತರ ಸರ್ವರ್ ಕಡಿತಗೊಳಿಸುತ್ತದೆ';
  }

  @override
  String logServiceError(String error) {
    return 'ಸೇವೆ: $error';
  }

  @override
  String logStarting(int n) {
    return 'ಪ್ರಾರಂಭ: ಪ್ರಾರಂಭದಲ್ಲಿ $n ಟನಲ್(ಗಳು)';
  }

  @override
  String logCannotStart(String error) {
    return 'ಸೇವೆಯನ್ನು ಪ್ರಾರಂಭಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು ತಿರಸ್ಕರಿಸಲ್ಪಟ್ಟವು: $error';
  }

  @override
  String get logDirectOn =>
      'ನೇರ SSH: ಹೊಸ SSH ಸಂಪರ್ಕಗಳು DNS ಟನಲ್ ಇಲ್ಲದೆ ನೇರವಾಗಿ ಹೋಸ್ಟ್‌ಗಳಿಗೆ ಹೋಗುತ್ತವೆ';

  @override
  String get logDirectOff =>
      'DNS ಮೂಲಕ SSH: ಹೊಸ SSH ಸಂಪರ್ಕಗಳು DNS ಟನಲ್ ಮೂಲಕ ಹೋಗುತ್ತವೆ';

  @override
  String get logTransportChanged =>
      'ರೆಸಲ್ವರ್ ಅಥವಾ ಎನ್‌ಕೋಡಿಂಗ್ ಬದಲಾಗಿದೆ: ಸೆಷನ್ ಅನ್ನು ಹೊಸ ಸೆಟ್ಟಿಂಗ್‌ನೊಂದಿಗೆ ಮತ್ತೆ ತೆರೆಯಲಾಗುತ್ತಿದೆ';

  @override
  String get errLocalPort => 'ಸ್ಥಳೀಯ ಪೋರ್ಟ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String logProbe(String encoding, String size) {
    return 'ಪರೀಕ್ಷೆ: $encoding $size ಆಯ್ಕೆಯಾಗಿದೆ';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS ಸೆಷನ್ ತೆರೆಯಲಾಗುತ್ತಿದೆ (ರೆಸಲ್ವರ್ $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'ಅನಾಮಧೇಯ ಸೆಷನ್ $id ತೆರೆಯಲಾಗಿದೆ: ssh ಮಾತ್ರ, ಪ್ರತಿ ಸಂಪರ್ಕಕ್ಕೆ $seconds ಸೆ';
  }

  @override
  String logOpened(int id, String ports) {
    return 'ಸೆಷನ್ $id ತೆರೆಯಲಾಗಿದೆ, ಅನುಮತಿಸಿದ ಪೋರ್ಟ್‌ಗಳು: $ports';
  }

  @override
  String get logClosedForChange =>
      'ರೆಸಲ್ವರ್ ಅಥವಾ ಎನ್‌ಕೋಡಿಂಗ್ ಬದಲಿಸಲು ಸೆಷನ್ ಮುಚ್ಚಲಾಗಿದೆ: ಮರುತೆರೆಯುವಿಕೆ';

  @override
  String logSessionFailed(String reason) {
    return 'ಸೆಷನ್ ವಿಫಲವಾಗಿದೆ: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'ಸೆಷನ್ ಮುಚ್ಚಲಾಗಿದೆ: $reason';
  }

  @override
  String get logAnonEnded =>
      'ಅನಾಮಧೇಯ ಸೆಷನ್ ಮುಗಿದಿದೆ: ಗರಿಷ್ಠ ಅವಧಿ ತಲುಪಲಾಗಿದೆ. ಮಿತಿಯಿಲ್ಲದ ಸೆಷನ್‌ಗಳಿಗಾಗಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳು › VPN-over-DNS ಖಾತೆ ಯಲ್ಲಿ ನಿಮ್ಮ ಟೋಕನ್ ನಮೂದಿಸಿ.';

  @override
  String get notifAnonEndedTitle => 'ಅನಾಮಧೇಯ ಸೆಷನ್ ಮುಗಿದಿದೆ';

  @override
  String get notifAnonEndedBody =>
      'ಅನಾಮಧೇಯ ಸೆಷನ್‌ನ ಗರಿಷ್ಠ ಅವಧಿ ತಲುಪಲಾಗಿದೆ. ನಿಮ್ಮ ಟೋಕನ್‌ನೊಂದಿಗೆ (ಸೆಟ್ಟಿಂಗ್‌ಗಳು › VPN-over-DNS ಖಾತೆ), ಸೆಷನ್‌ಗಳಿಗೆ ಮಿತಿ ಇರುವುದಿಲ್ಲ.';

  @override
  String get notifDnsFailed => 'DNS ಸಂಪರ್ಕ ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String get notifDnsClosed => 'DNS ಸೆಷನ್ ಮುಚ್ಚಲಾಗಿದೆ';

  @override
  String get logReconnecting => 'ಸ್ವಯಂ ಮರುಸಂಪರ್ಕ…';

  @override
  String logServerMessage(String text) {
    return 'ಸರ್ವರ್ ಸಂದೇಶ: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS ಸರ್ವರ್‌ನ ಸಂದೇಶ';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'ಟನಲ್ “$name” $bind:$port ನಲ್ಲಿ ಆಲಿಸುತ್ತಿದೆ → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind ನಲ್ಲಿ ಆಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String get notifTunnelDown => 'ಟನಲ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String logStream(int stream, String target) {
    return 'ಸ್ಟ್ರೀಮ್ $stream ಅನ್ನು $target ಗೆ ಸಂಪರ್ಕಿಸಲಾಗಿದೆ';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target ಗೆ ಸಂಪರ್ಕವನ್ನು ಸರ್ವರ್ ತಿರಸ್ಕರಿಸಿದೆ: $reason';
  }

  @override
  String get notifRefused => 'ಸಂಪರ್ಕ ತಿರಸ್ಕರಿಸಲಾಗಿದೆ';

  @override
  String logServiceStopped(String error) {
    return 'ಸೇವೆ ನಿಂತಿದೆ: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ಈಗಾಗಲೇ ಇದೆ: ಉಳಿಸಿಕೊಳ್ಳಲಾಗಿದೆ (ಮೇಲ್ಬರಹ ಮಾಡಿಲ್ಲ)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String keyCreated(String path) {
    return 'ಕೀಲಿ ರಚಿಸಲಾಗಿದೆ: $path';
  }

  @override
  String logTray(String error) {
    return 'ಮೆನು ಬಾರ್ ಐಕಾನ್ ಲಭ್ಯವಿಲ್ಲ: $error';
  }

  @override
  String get trayConnectedAnon => '● ಸಂಪರ್ಕಗೊಂಡಿದೆ · ಅನಾಮಧೇಯ';

  @override
  String trayConnectedSession(String id) {
    return '● ಸಂಪರ್ಕಗೊಂಡಿದೆ · ಸೆಷನ್ $id';
  }

  @override
  String get trayConnecting => '◌ ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get trayIdle => '○ ನಿಷ್ಕ್ರಿಯ';

  @override
  String trayQuota(String used, String limit) {
    return 'ತಿಂಗಳ ಟ್ರಾಫಿಕ್: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'ಟನಲ್ ಇಲ್ಲ';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'ವಿಂಡೋ ತೆರೆಯಿರಿ';

  @override
  String get trayQuit => 'VPN-over-DNS ನಿಂದ ನಿರ್ಗಮಿಸಿ';

  @override
  String get storeWindows => 'ಕ್ರೆಡೆನ್ಶಿಯಲ್ ಮ್ಯಾನೇಜರ್';

  @override
  String get storeMac => 'ಕೀಚೈನ್';

  @override
  String get storeOther => 'ಸಿಸ್ಟಂ ಕೀಚೈನ್';

  @override
  String get persistToolsAuto => 'tmux, screen ಅಥವಾ zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
