// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get tabTerminal => 'ਟਰਮੀਨਲ';

  @override
  String get tabHosts => 'SSH ਹੋਸਟ';

  @override
  String get tabTunnels => 'ਟਨਲ';

  @override
  String get tabSettings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get tabLog => 'ਲੌਗ';

  @override
  String get quotaReached => 'ਇਸ ਮਹੀਨੇ ਦਾ ਕੋਟਾ ਪੂਰਾ ਹੋ ਗਿਆ';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get save => 'ਸੰਭਾਲੋ';

  @override
  String get delete => 'ਮਿਟਾਓ';

  @override
  String get edit => 'ਸੋਧੋ';

  @override
  String get paste => 'ਪੇਸਟ ਕਰੋ';

  @override
  String get copy => 'ਕਾਪੀ ਕਰੋ';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String get ok => 'ਠੀਕ ਹੈ';

  @override
  String get accept => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get refuse => 'ਇਨਕਾਰ ਕਰੋ';

  @override
  String get replaceKey => 'ਕੁੰਜੀ ਬਦਲੋ';

  @override
  String get none => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get requiredField => 'ਲੋੜੀਂਦਾ';

  @override
  String get portRange => 'ਪੋਰਟ 1 ਤੋਂ 65535';

  @override
  String get add => '+ ਜੋੜੋ';

  @override
  String get forget => 'ਭੁਲਾ ਦਿਓ';

  @override
  String get port => 'ਪੋਰਟ';

  @override
  String get legendDown => 'ਪ੍ਰਾਪਤ';

  @override
  String get legendUp => 'ਭੇਜਿਆ';

  @override
  String get stateConnected => 'ਕਨੈਕਟ ਹੈ';

  @override
  String stateAnonPerConn(int seconds) {
    return 'ਗੁਮਨਾਮ · ਹਰ ਕਨੈਕਸ਼ਨ ਲਈ $seconds s';
  }

  @override
  String stateAnonCut(String time) {
    return 'ਗੁਮਨਾਮ · ਕੱਟੇਗਾ $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'ਸੈਸ਼ਨ $id · $duration';
  }

  @override
  String get stateConnecting => 'ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String get stateProbing => 'ਰਿਜ਼ੌਲਵਰ ਦੀ ਜਾਂਚ';

  @override
  String get stateDirect => 'ਸਿੱਧਾ SSH';

  @override
  String get stateDirectSub => 'DNS ਟਨਲ ਤੋਂ ਬਿਨਾਂ · ਰੂਟ ਕੀਤਾ ਨੈੱਟਵਰਕ';

  @override
  String get stateIdle => 'ਸੁਸਤ';

  @override
  String get stateIdleSub => 'ਪਹਿਲੇ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਸੈਸ਼ਨ ਖੁੱਲ੍ਹੇਗਾ';

  @override
  String get connect => 'ਕਨੈਕਟ ਕਰੋ';

  @override
  String get disconnect => 'ਡਿਸਕਨੈਕਟ ਕਰੋ';

  @override
  String get directTipIdle =>
      'ਜਦੋਂ ਨੈੱਟਵਰਕ ਇੰਟਰਨੈੱਟ ਤੱਕ ਰੂਟ ਕੀਤਾ ਹੋਵੇ: ਨਵੇਂ SSH ਟਰਮੀਨਲ DNS ਵਿੱਚੋਂ ਲੰਘੇ ਬਿਨਾਂ ਸਿੱਧੇ ਹੋਸਟ ਨਾਲ ਜੁੜਦੇ ਹਨ (ਕਿਤੇ ਤੇਜ਼)। ਟਨਲ ਟੈਬ ਦੇ ਟਨਲ ਹਮੇਸ਼ਾ DNS ਰਾਹੀਂ ਹੀ ਜਾਂਦੇ ਹਨ।';

  @override
  String get directTipBusy =>
      'ਸਿੱਧੇ SSH ਉੱਤੇ ਜਾਣ ਲਈ ਪਹਿਲਾਂ DNS ਸੈਸ਼ਨ ਡਿਸਕਨੈਕਟ ਕਰੋ';

  @override
  String get directLabel => 'ਸਿੱਧਾ SSH, DNS ਤੋਂ ਬਿਨਾਂ (ਰੂਟ ਕੀਤਾ ਨੈੱਟਵਰਕ)';

  @override
  String get windowMinute => 'ਪਿਛਲਾ ਮਿੰਟ';

  @override
  String get windowHour => 'ਪਿਛਲਾ ਘੰਟਾ';

  @override
  String get windowDay => 'ਪਿਛਲਾ ਦਿਨ';

  @override
  String get windowAll => 'ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ';

  @override
  String get metricRtt => 'ਆਉਣ-ਜਾਣ ਦਾ ਸਮਾਂ';

  @override
  String get metricLoss => 'ਨੁਕਸਾਨ';

  @override
  String get metricQps => 'ਬੇਨਤੀਆਂ/ਸ';

  @override
  String get metricInFlight => 'ਰਾਹ ਵਿੱਚ';

  @override
  String get metricEncoding => 'ਏਨਕੋਡਿੰਗ';

  @override
  String get metricResolver => 'ਰਿਜ਼ੌਲਵਰ';

  @override
  String get systemLower => 'ਸਿਸਟਮ';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening ਸੁਣ ਰਹੇ ਹਨ · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਨੈਕਸ਼ਨ',
      one: '$n ਕਨੈਕਸ਼ਨ',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'ਕੋਈ ਟਨਲ ਨਹੀਂ ਸੁਣ ਰਿਹਾ';

  @override
  String get listeningLower => 'ਸੁਣ ਰਿਹਾ ਹੈ';

  @override
  String get quotaMonth => 'ਇਸ ਮਹੀਨੇ ਦੀ ਟ੍ਰੈਫ਼ਿਕ';

  @override
  String get quotaNote =>
      'ਟਨਲ ਵਿੱਚ ਪ੍ਰਾਪਤ + ਭੇਜਿਆ · ਹਰ ਮਹੀਨੇ ਦੀ 1 ਤਾਰੀਖ਼ ਨੂੰ ਸਿਫ਼ਰ';

  @override
  String get gaugeUnit => 'KBIT/S · ਪ੍ਰਾਪਤ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'ਗਤੀ: $down kbit/s ਪ੍ਰਾਪਤ, $up kbit/s ਭੇਜਿਆ';
  }

  @override
  String peakRate(String rate) {
    return 'ਸਿਖਰ $rate kbit/s';
  }

  @override
  String get appStopped => 'ਐਪ ਬੰਦ ਸੀ';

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
    return '$h ਘੰ $m ਮਿੰ';
  }

  @override
  String durM(int m) {
    return '$m ਮਿੰ';
  }

  @override
  String durS(int s) {
    return '$s ਸ';
  }

  @override
  String get encTitle => 'DNS ਜਵਾਬਾਂ ਦੀ ਏਨਕੋਡਿੰਗ';

  @override
  String get encIntro =>
      'ਸਰਵਰ ਤੋਂ ਆਉਣ ਵਾਲਾ ਡੇਟਾ DNS ਜਵਾਬਾਂ ਵਿੱਚ ਸਫ਼ਰ ਕਰਦਾ ਹੈ। ਏਨਕੋਡਿੰਗ ਦੱਸਦੀ ਹੈ ਕਿ ਕਿਸ ਰੂਪ ਵਿੱਚ। ਹਰ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਐਪ ਸਭ ਤੋਂ ਕੁਸ਼ਲ ਤੋਂ ਸਭ ਤੋਂ ਸਹਿਣਸ਼ੀਲ ਤੱਕ ਅਜ਼ਮਾਉਂਦੀ ਹੈ ਅਤੇ ਉਹ ਪਹਿਲੀ ਰੱਖਦੀ ਹੈ ਜਿਸਨੂੰ ਤੁਹਾਡਾ ਰਿਜ਼ੌਲਵਰ ਬਿਨਾਂ ਬਦਲੇ ਲੰਘਣ ਦਿੰਦਾ ਹੈ।';

  @override
  String get encRowRaw => 'ਕੱਚੇ ਬਾਈਟ: ਸਭ ਤੋਂ ਤੇਜ਼';

  @override
  String get encRowB64 => 'base64, ਜੇ ਰਿਜ਼ੌਲਵਰ ਨਾ-ਛਪਣਯੋਗ ਬਾਈਟ ਵਿਗਾੜਦਾ ਹੈ';

  @override
  String get encRowAaaa => 'IPv6 ਪਤੇ, ਜੇ TXT ਜਵਾਬ ਫ਼ਿਲਟਰ ਕੀਤੇ ਜਾਂਦੇ ਹਨ';

  @override
  String get encRowA => 'IPv4 ਪਤੇ: ਹਰ ਥਾਂ ਚੱਲਦਾ ਹੈ, ਸਭ ਤੋਂ ਹੌਲੀ';

  @override
  String get encType => 'ਕਿਸਮ';

  @override
  String get encThroughputHead => 'ਗਤੀ। ';

  @override
  String get encThroughputBody =>
      'ਕਾਲਮ ਹਰ ਜਵਾਬ ਵਿੱਚ ਲਾਭਦਾਇਕ ਡੇਟਾ ਦਿੰਦੇ ਹਨ। ਡਾਊਨਲੋਡ ਗਤੀ ਲਗਭਗ ਉਨ੍ਹਾਂ ਦੇ ਅਨੁਪਾਤ ਵਿੱਚ ਹੁੰਦੀ ਹੈ: ਬੇਨਤੀਆਂ ਦੀ ਬਰਾਬਰ ਗਿਣਤੀ ਉੱਤੇ txt-raw, a ਨਾਲੋਂ ਲਗਭਗ 4,5 ਗੁਣਾ ਤੇਜ਼ ਹੈ। ਅੱਪਲੋਡ ਦਿਸ਼ਾ (ਹਰ ਬੇਨਤੀ 128 ਬਾਈਟ) ਏਨਕੋਡਿੰਗ ਉੱਤੇ ਨਿਰਭਰ ਨਹੀਂ ਕਰਦੀ।';

  @override
  String get enc1232Head => '1232 ਜਾਂ 512। ';

  @override
  String get enc1232Body =>
      'ਜਵਾਬ ਦਾ ਉਹ ਆਕਾਰ ਜਿਸਨੂੰ ਤੁਹਾਡੇ ਤੱਕ ਦਾ ਰਾਹ ਲੰਘਣ ਦਿੰਦਾ ਹੈ: EDNS ਨਾਲ 1232 ਬਾਈਟ, ਨਹੀਂ ਤਾਂ 512 (ਲਗਭਗ ਤਿੰਨ ਗੁਣਾ ਘੱਟ ਗਤੀ)।';

  @override
  String get encForceHead => 'ਏਨਕੋਡਿੰਗ ਜ਼ਬਰਦਸਤੀ ਚੁਣਨਾ ';

  @override
  String get encForceBody =>
      '(ਸੈਟਿੰਗਾਂ › ਉੱਨਤ) ਤਾਂ ਹੀ ਕੰਮ ਦਾ ਹੈ ਜੇ “auto” ਗ਼ਲਤ ਚੁਣੇ। ਰਿਜ਼ੌਲਵਰ ਲਈ ਬਹੁਤ ਵੱਡੀ ਅਭਿਲਾਸ਼ਾ ਵਾਲੀ ਏਨਕੋਡਿੰਗ ਨਾਲ ਨੁਕਸਾਨ ਹੁੰਦਾ ਹੈ, ਜਾਂ ਕਨੈਕਸ਼ਨ ਬਿਲਕੁਲ ਨਹੀਂ ਬਣਦਾ।';

  @override
  String get encNoSession =>
      'ਕੋਈ ਸੈਸ਼ਨ ਖੁੱਲ੍ਹਾ ਨਹੀਂ: ਏਨਕੋਡਿੰਗ ਅਗਲੇ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਚੁਣੀ ਜਾਵੇਗੀ।';

  @override
  String get welcome => 'VPN-over-DNS ਵਿੱਚ ਤੁਹਾਡਾ ਸੁਆਗਤ ਹੈ';

  @override
  String get welcomeSub =>
      'ਤੁਹਾਡੇ TCP ਕਨੈਕਸ਼ਨ DNS ਰਾਹੀਂ ਲੰਘਦੇ ਹਨ, ਜਿੱਥੇ ਬਾਕੀ ਸਭ ਕੁਝ ਬਲੌਕ ਹੈ।';

  @override
  String get cardAccount => 'ਮੇਰੇ ਖਾਤੇ ਨਾਲ';

  @override
  String get cardAccountText =>
      'ਤੁਹਾਡੇ ਸਾਰੇ ਮਨਜ਼ੂਰਸ਼ੁਦਾ ਪੋਰਟ, ਮਿਆਦ ਦੀ ਸੀਮਾ ਤੋਂ ਬਿਨਾਂ। ਪੋਰਟਲ ਉੱਤੇ ਇੱਕ ਟੋਕਨ ਬਣਾਓ, ਫਿਰ ਇੱਥੇ ਪੇਸਟ ਕਰੋ।';

  @override
  String get cardAnon => 'ਗੁਮਨਾਮ ਅਜ਼ਮਾਇਸ਼';

  @override
  String get cardAnonText =>
      'ਖਾਤੇ ਤੋਂ ਬਿਨਾਂ: ਸਿਰਫ਼ ssh (ਪੋਰਟ 22), ਸੈਸ਼ਨ 2 ਮਿੰਟ ਬਾਅਦ ਕੱਟ ਦਿੱਤਾ ਜਾਂਦਾ ਹੈ।';

  @override
  String get apiToken => 'API ਟੋਕਨ';

  @override
  String get noTokenYet =>
      'ਹਾਲੇ ਟੋਕਨ ਨਹੀਂ ਹੈ? Google ਨਾਲ ਪੋਰਟਲ https://www.vpnoverdns.com ਉੱਤੇ ਲੌਗ ਇਨ ਕਰੋ।';

  @override
  String get openPortal => 'ਸਾਈਨ ਇਨ ਕਰੋ ਜਾਂ ਖਾਤਾ ਬਣਾਓ';

  @override
  String get tokenRefusedTitle => 'ਟੋਕਨ ਰੱਦ ਕੀਤਾ ਗਿਆ';

  @override
  String get tokenRefused =>
      'ਇਹ ਟੋਕਨ ਹੁਣ ਵੈਧ ਨਹੀਂ ਹੈ: ਇਸਨੂੰ ਮਿਟਾ ਦਿੱਤਾ ਗਿਆ ਹੈ, ਜਾਂ ਤੁਹਾਡਾ ਖਾਤਾ ਮਿਟਾ ਦਿੱਤਾ ਗਿਆ ਹੈ। ਪੋਰਟਲ ’ਤੇ ਨਵਾਂ ਟੋਕਨ ਬਣਾਓ ਅਤੇ ਇਸਨੂੰ ਸੈਟਿੰਗਾਂ › VPN-over-DNS ਖਾਤਾ ਵਿੱਚ ਸੰਭਾਲੋ, ਜਾਂ ਗੁਮਨਾਮ ਮੋਡ ’ਤੇ ਜਾਓ।';

  @override
  String get anonInfo =>
      'ਗੁਮਨਾਮ ਅਜ਼ਮਾਇਸ਼ ਤੁਹਾਡੀ ਚੁਣੀ ਮਸ਼ੀਨ ਦੇ ਪੋਰਟ 22 ਤੱਕ 2 ਮਿੰਟ ਦਾ ਸੈਸ਼ਨ ਖੋਲ੍ਹਦੀ ਹੈ। ਮੁਫ਼ਤ ਖਾਤਾ ਇਹ ਸੀਮਾਵਾਂ ਹਟਾ ਦਿੰਦਾ ਹੈ।';

  @override
  String get pathTest => 'DNS ਰਾਹ ਦੀ ਜਾਂਚ';

  @override
  String get inProgress => 'ਜਾਰੀ ਹੈ…';

  @override
  String testResult(String resolver, int ms) {
    return 'ਰਿਜ਼ੌਲਵਰ $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ਕੋਈ ਜਵਾਬ ਨਹੀਂ';

  @override
  String get testingText =>
      'ਤੁਹਾਡੇ ਰਿਜ਼ੌਲਵਰ ਰਾਹੀਂ VPN-over-DNS ਸਰਵਰ ਨੂੰ ਕੁਝ ਬੇਨਤੀਆਂ…';

  @override
  String get testOkText => 'ਸਰਵਰ ਤੁਹਾਡੇ ਰਿਜ਼ੌਲਵਰ ਰਾਹੀਂ ਜਵਾਬ ਦਿੰਦਾ ਹੈ।';

  @override
  String get testFailText =>
      'ਤੁਹਾਡਾ ਰਿਜ਼ੌਲਵਰ ਟਨਲ ਦੀਆਂ ਬੇਨਤੀਆਂ ਅੱਗੇ ਨਹੀਂ ਭੇਜਦਾ: ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਕੋਈ ਹੋਰ ਚੁਣੋ।';

  @override
  String get continueButton => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get tokenInvalid =>
      'ਗ਼ਲਤ ਟੋਕਨ: ਇਹ vod3_ ਨਾਲ ਸ਼ੁਰੂ ਹੁੰਦਾ ਹੈ ਅਤੇ ਪੋਰਟਲ ਤੋਂ ਮਿਲਦਾ ਹੈ';

  @override
  String get permanentTunnels => 'ਸਥਾਈ ਟਨਲ';

  @override
  String get tunnelsIntro =>
      '“ਸ਼ੁਰੂ ਵਿੱਚ” ਵਾਲੇ ਟਨਲ ਐਪ ਚੱਲਦੇ ਹੀ ਸੁਣਨਾ ਸ਼ੁਰੂ ਕਰ ਦਿੰਦੇ ਹਨ। DNS ਸੈਸ਼ਨ ਸਿਰਫ਼ ਪਹਿਲੇ ਸਥਾਨਕ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਖੁੱਲ੍ਹਦਾ ਹੈ, ਫਿਰ ਕੁਝ ਮਿੰਟ ਕਨੈਕਸ਼ਨ ਨਾ ਹੋਣ ਉੱਤੇ ਬੰਦ ਹੋ ਜਾਂਦਾ ਹੈ।';

  @override
  String get newTunnelButton => '+ ਨਵਾਂ ਟਨਲ';

  @override
  String get noTunnelExample =>
      'ਕੋਈ ਟਨਲ ਨਹੀਂ। ਉਦਾਹਰਨ: ਸਥਾਨਕ ਪੋਰਟ 2222 ਤੋਂ mon-serveur.example.com:22 ਤੱਕ।';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: ਤੁਹਾਡਾ ਖਾਤਾ ਸਿਰਫ਼ ਪੋਰਟ $ports ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦਾ ਹੈ (ਪੋਰਟ $port ਤੋਂ ਇਨਕਾਰ ਹੋਵੇਗਾ)। ਪੋਰਟ ਪੋਰਟਲ ਉੱਤੇ ਤੈਅ ਹੁੰਦੇ ਹਨ।';
  }

  @override
  String get colName => 'ਨਾਮ';

  @override
  String get colLocal => 'ਸਥਾਨਕ ਸੁਣਨਾ';

  @override
  String get colDest => 'ਮੰਜ਼ਿਲ';

  @override
  String get colAuto => 'ਸ਼ੁਰੂ ਵਿੱਚ';

  @override
  String get colState => 'ਸਥਿਤੀ';

  @override
  String get colTraffic => 'ਟ੍ਰੈਫ਼ਿਕ';

  @override
  String get stoppedLower => 'ਰੁਕਿਆ ਹੋਇਆ';

  @override
  String get portBusy => 'ਸਥਾਨਕ ਪੋਰਟ ਰੁੱਝਿਆ';

  @override
  String get errorLower => 'ਗ਼ਲਤੀ';

  @override
  String cutSuffix(String time) {
    return ' · ਕੱਟੇਗਾ $time';
  }

  @override
  String get deleteTunnelTitle => 'ਟਨਲ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” ਹੁਣ ਨਹੀਂ ਸੁਣੇਗਾ।';
  }

  @override
  String get newTunnelTitle => 'ਨਵਾਂ ਟਨਲ';

  @override
  String get editTunnelTitle => 'ਟਨਲ ਸੋਧੋ';

  @override
  String get tunnelNameHint => 'ਘਰ ਦਾ SSH';

  @override
  String get bindAddress => 'ਸੁਣਨ ਦਾ ਪਤਾ';

  @override
  String get localPort => 'ਸਥਾਨਕ ਪੋਰਟ';

  @override
  String get bindHelp =>
      '127.0.0.1: ਸਿਰਫ਼ ਇਹ ਮਸ਼ੀਨ; 0.0.0.0: ਸਾਰਾ ਸਥਾਨਕ ਨੈੱਟਵਰਕ।';

  @override
  String get destination => 'ਮੰਜ਼ਿਲ (ਨਾਮ ਜਾਂ ਪਤਾ)';

  @override
  String get listenAtStart => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਉੱਤੇ ਸੁਣੋ';

  @override
  String get nameDestRequired => 'ਨਾਮ ਅਤੇ ਮੰਜ਼ਿਲ ਲੋੜੀਂਦੇ ਹਨ';

  @override
  String get portsBetween => 'ਪੋਰਟ 1 ਅਤੇ 65535 ਦੇ ਵਿਚਕਾਰ';

  @override
  String get copyForSupport => 'ਸਹਾਇਤਾ ਲਈ ਕਾਪੀ ਕਰੋ';

  @override
  String get logCopied => 'ਲੌਗ ਕਾਪੀ ਹੋ ਗਿਆ';

  @override
  String get searchLabel => 'ਖੋਜੋ';

  @override
  String get searchHint => 'ਨਾਮ, ਪਤਾ…';

  @override
  String get unnamed => '(ਬਿਨਾਂ ਨਾਮ)';

  @override
  String get unsavedChanges => 'ਨਾ-ਸੰਭਾਲੀਆਂ ਤਬਦੀਲੀਆਂ';

  @override
  String get duplicateTip => 'ਹੋਸਟ ਦੀ ਨਕਲ ਬਣਾਓ (ਨਾਮ ਪਿੱਛੋਂ #1, #2…)';

  @override
  String get deleteHostTip => 'ਹੋਸਟ ਮਿਟਾਓ';

  @override
  String get newHostButton => '+ ਨਵਾਂ ਹੋਸਟ';

  @override
  String importTip(String path) {
    return '$path ਤੋਂ ਹੋਸਟ ਆਯਾਤ ਕਰਦਾ ਹੈ';
  }

  @override
  String importButton(String path) {
    return '$path ਆਯਾਤ ਕਰੋ';
  }

  @override
  String emptyHosts(String path) {
    return 'ਇੱਕ ਹੋਸਟ ਜੋੜੋ, ਜਾਂ ਆਪਣਾ $path ਆਯਾਤ ਕਰੋ।';
  }

  @override
  String get hostBase => 'ਹੋਸਟ';

  @override
  String get deleteHostTitle => 'ਹੋਸਟ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String deleteHostBody(String name) {
    return '“$name” ਅਤੇ ਉਸ ਦੇ ਸੰਭਾਲੇ ਗੁਪਤ ਡੇਟਾ ਮਿਟਾ ਦਿੱਤੇ ਜਾਣਗੇ।';
  }

  @override
  String importNotFound(String path) {
    return '$path ਨਹੀਂ ਮਿਲਿਆ';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path ਤੋਂ $n ਹੋਸਟ ਆਯਾਤ ਹੋਏ',
      one: '$path ਤੋਂ $n ਹੋਸਟ ਆਯਾਤ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'ਨਹੀਂ';

  @override
  String get persistAuto => 'Auto (tmux, ਨਹੀਂ ਤਾਂ screen, ਨਹੀਂ ਤਾਂ zellij)';

  @override
  String get persistTitle => 'ਸਰਵਰ ਉੱਤੇ ਸਥਾਈ ਸੈਸ਼ਨ';

  @override
  String get sessionName => 'ਸੈਸ਼ਨ ਦਾ ਨਾਮ';

  @override
  String get persistHelpOff =>
      'ਸਥਾਈ ਸੈਸ਼ਨ ਨਾਲ, ਕਨੈਕਸ਼ਨ ਟੁੱਟਣ ਉੱਤੇ ਵੀ ਤੁਹਾਡੇ ਪ੍ਰੋਗਰਾਮ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦੇ ਰਹਿੰਦੇ ਹਨ ਅਤੇ ਸੈਸ਼ਨ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ: ਐਪ ਆਪਣੇ ਆਪ ਮੁੜ ਕਨੈਕਟ ਹੁੰਦੀ ਹੈ ਅਤੇ ਤੁਹਾਨੂੰ ਆਪਣੀ ਸਕ੍ਰੀਨ ਵਾਪਸ ਮਿਲ ਜਾਂਦੀ ਹੈ।';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'ਇਸ ਹੋਸਟ ਦਾ ਹਰ ਟਰਮੀਨਲ ਸਰਵਰ ਉੱਤੇ ਆਪਣਾ ਸੈਸ਼ਨ ਰੱਖਦਾ ਹੈ: “$name-1”, “$name-2”… (ਪਹਿਲਾ ਖ਼ਾਲੀ ਨੰਬਰ), ਜੇ ਨਾ ਹੋਵੇ ਤਾਂ ਬਣਾਇਆ ਜਾਂਦਾ ਹੈ (ਸ਼ੁਰੂਆਤੀ ਕਮਾਂਡ ਸਿਰਫ਼ ਉਸ ਦੇ ਬਣਨ ਵੇਲੇ ਚੱਲਦੀ ਹੈ)। ਕਨੈਕਸ਼ਨ ਟੁੱਟਣ ਉੱਤੇ: ਆਪਣੇ ਆਪ ਮੁੜ ਕਨੈਕਸ਼ਨ, 4 ਮਿੰਟ ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ 8 ਕੋਸ਼ਿਸ਼ਾਂ। ਬੰਦ ਕੀਤਾ ਟਰਮੀਨਲ ਆਪਣਾ ਸੈਸ਼ਨ ਸਰਵਰ ਉੱਤੇ ਛੱਡ ਦਿੰਦਾ ਹੈ: ਅਗਲਾ ਟਰਮੀਨਲ ਉਸਨੂੰ ਮੁੜ ਲੱਭ ਲੈਂਦਾ ਹੈ। $autoNoteਸੈਸ਼ਨ ਬੰਦ ਕੀਤੇ ਬਿਨਾਂ ਬਾਹਰ ਨਿਕਲਣ ਲਈ: ਵੱਖ ਕਰੋ (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d)।';
  }

  @override
  String get persistAutoNote =>
      'Auto ਸਰਵਰ ਉੱਤੇ ਇੰਸਟਾਲ ਕੀਤਾ ਪਹਿਲਾ ਟੂਲ ਲੈਂਦਾ ਹੈ; ਕੋਈ ਨਾ ਹੋਵੇ ਤਾਂ ਆਮ ਸ਼ੈੱਲ।';

  @override
  String fillIn(String fields) {
    return 'ਭਰਨਾ ਬਾਕੀ: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'ਭਰਨਾ ਬਾਕੀ (ਸੰਭਾਲੀਆਂ ਸੈਟਿੰਗਾਂ): $fields';
  }

  @override
  String get openSavedTip =>
      'ਸੰਭਾਲੀਆਂ ਸੈਟਿੰਗਾਂ ਨਾਲ ਟਰਮੀਨਲ ਖੋਲ੍ਹਦਾ ਹੈ; ਤੁਹਾਡੀਆਂ ਤਬਦੀਲੀਆਂ ਫ਼ਾਰਮ ਵਿੱਚ ਹੀ ਰਹਿੰਦੀਆਂ ਹਨ';

  @override
  String get openWithoutSave => 'ਸੰਭਾਲੇ ਬਿਨਾਂ ਟਰਮੀਨਲ ਖੋਲ੍ਹੋ';

  @override
  String get openTerminal => 'ਟਰਮੀਨਲ ਖੋਲ੍ਹੋ';

  @override
  String get newHostTitle => 'ਨਵਾਂ ਹੋਸਟ';

  @override
  String get unsavedBanner => '● ਨਾ-ਸੰਭਾਲੀਆਂ ਤਬਦੀਲੀਆਂ';

  @override
  String get cancelChangesTip =>
      'ਤਬਦੀਲੀਆਂ ਰੱਦ ਕਰੋ: ਫ਼ਾਰਮ ਸੰਭਾਲੀਆਂ ਸੈਟਿੰਗਾਂ ਉੱਤੇ ਮੁੜ ਆ ਜਾਂਦਾ ਹੈ';

  @override
  String fillBeforeSave(String fields) {
    return 'ਸੰਭਾਲਣ ਤੋਂ ਪਹਿਲਾਂ ਭਰੋ: $fields';
  }

  @override
  String get displayName => 'ਦਿਖਾਇਆ ਜਾਣ ਵਾਲਾ ਨਾਮ';

  @override
  String get hostField => 'ਹੋਸਟ (ਨਾਮ ਜਾਂ IPv4 / IPv6 ਪਤਾ)';

  @override
  String get userField => 'ਵਰਤੋਂਕਾਰ';

  @override
  String get authTitle => 'ਪ੍ਰਮਾਣੀਕਰਨ';

  @override
  String get authInherit => 'ਮੂਲ';

  @override
  String get authKey => 'SSH ਕੁੰਜੀ';

  @override
  String get authPassword => 'ਪਾਸਵਰਡ';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir ਦੀਆਂ ਕੁੰਜੀਆਂ';
  }

  @override
  String get privateKey => 'ਨਿੱਜੀ ਕੁੰਜੀ';

  @override
  String passphraseLabel(String store) {
    return 'ਪਾਸਫ਼੍ਰੇਜ਼ ($store ਵਿੱਚ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ; ਖ਼ਾਲੀ: ਕੁੰਜੀ ਵਿੱਚ ਹੋਵੇ ਤਾਂ ਪੁੱਛਿਆ ਜਾਂਦਾ ਹੈ)';
  }

  @override
  String passwordLabel(String store) {
    return 'ਪਾਸਵਰਡ ($store ਵਿੱਚ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ; ਖ਼ਾਲੀ: ਹਰ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਪੁੱਛਿਆ ਜਾਂਦਾ ਹੈ)';
  }

  @override
  String get noPublicKey => 'ਨਾਲ ਕੋਈ ਜਨਤਕ ਕੁੰਜੀ (.pub) ਨਹੀਂ';

  @override
  String get copyPublicKey => 'ਜਨਤਕ ਕੁੰਜੀ ਕਾਪੀ ਕਰੋ';

  @override
  String get publicKeyCopied => 'ਜਨਤਕ ਕੁੰਜੀ ਕਾਪੀ ਹੋ ਗਈ';

  @override
  String get generateKey => 'ਨਵੀਂ ਕੁੰਜੀ ਬਣਾਓ';

  @override
  String inheritText(String value) {
    return 'ਮੂਲ ਪ੍ਰਮਾਣੀਕਰਨ, ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਤੈਅ ਕੀਤਾ: $value।';
  }

  @override
  String defaultAuthKey(String path) {
    return 'ਕੁੰਜੀ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir ਦੀਆਂ ਮਿਆਰੀ ਕੁੰਜੀਆਂ (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, ਫਿਰ id_ecdsa, ਫਿਰ id_rsa ਅਜ਼ਮਾਉਂਦਾ ਹੈ।';
  }

  @override
  String get fingerprintLabel => 'ਸਰਵਰ ਦੀ ਫਿੰਗਰਪ੍ਰਿੰਟ:';

  @override
  String get fingerprintNone => 'ਪਹਿਲੇ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਸੰਭਾਲੀ ਜਾਵੇਗੀ';

  @override
  String fingerprintSeen(String date) {
    return '· $date ਨੂੰ ਵੇਖੀ ਗਈ';
  }

  @override
  String get forwardsTitle => 'ਇਸ ਹੋਸਟ ਦੀ ਫ਼ਾਰਵਰਡਿੰਗ (SSH ਸੈਸ਼ਨ ਵਿੱਚ)';

  @override
  String get forwardsNone =>
      'ਕੋਈ ਨਹੀਂ। ਸਥਾਨਕ (-L): ਇਸ ਮਸ਼ੀਨ ਦਾ ਇੱਕ ਪੋਰਟ ਸਰਵਰ ਨੂੰ ਦਿਸਦੇ ਪਤੇ ਤੱਕ; ਦੂਰਵਰਤੀ (-R): ਸਰਵਰ ਦਾ ਇੱਕ ਪੋਰਟ ਇਸ ਮਸ਼ੀਨ ਤੱਕ।';

  @override
  String get startupCommand => 'ਸ਼ੁਰੂਆਤੀ ਕਮਾਂਡ';

  @override
  String get jumpHost => 'ਜੰਪ ਹੋਸਟ (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (ਸਕਿੰਟ, 0: ਕੋਈ ਨਹੀਂ)';

  @override
  String get themeAndFont => 'ਟਰਮੀਨਲ ਦੀ ਥੀਮ ਅਤੇ ਫ਼ੌਂਟ';

  @override
  String get themeNight => 'ਰਾਤ';

  @override
  String get themeLight => 'ਹਲਕੀ';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size ਪੁਆਇੰਟ';
  }

  @override
  String get fwdLocal => 'ਸਥਾਨਕ -L';

  @override
  String get fwdRemote => 'ਦੂਰਵਰਤੀ -R';

  @override
  String get portHint => 'ਪੋਰਟ';

  @override
  String get destHostHint => 'ਮੰਜ਼ਿਲ ਹੋਸਟ';

  @override
  String get hostOnlyProblem =>
      'ਸਿਰਫ਼ ਹੋਸਟ: ਪੋਰਟ ਸੱਜੇ ਪਾਸੇ ਦੇ ਖਾਨੇ ਵਿੱਚ ਜਾਂਦਾ ਹੈ';

  @override
  String get removeForward => 'ਫ਼ਾਰਵਰਡਿੰਗ ਮਿਟਾਓ';

  @override
  String get missName => 'ਦਿਖਾਇਆ ਜਾਣ ਵਾਲਾ ਨਾਮ';

  @override
  String get missHost => 'ਹੋਸਟ';

  @override
  String get missPort => 'ਇੱਕ ਜਾਇਜ਼ ਪੋਰਟ';

  @override
  String get missUser => 'ਵਰਤੋਂਕਾਰ';

  @override
  String get missKey => 'ਨਿੱਜੀ ਕੁੰਜੀ';

  @override
  String get missForwards => 'ਫ਼ਾਰਵਰਡਿੰਗ (ਪੋਰਟ 1 ਤੋਂ 65535, ਮੰਜ਼ਿਲ ਹੋਸਟ)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS ਖਾਤਾ';

  @override
  String get apiTokenCreated => 'API ਟੋਕਨ (ਪੋਰਟਲ ਉੱਤੇ ਬਣਾਇਆ)';

  @override
  String get saveToken => 'ਟੋਕਨ ਸੰਭਾਲੋ';

  @override
  String allowedPorts(String ports) {
    return 'ਮਨਜ਼ੂਰਸ਼ੁਦਾ ਪੋਰਟ: $ports';
  }

  @override
  String get anonymousMode => 'ਗੁਮਨਾਮ ਮੋਡ (ਸਿਰਫ਼ ssh, 2 ਮਿੰਟ ਦੇ ਸੈਸ਼ਨ)';

  @override
  String get tokenRemoved => 'ਟੋਕਨ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String tokenSaved(String store) {
    return 'ਟੋਕਨ $store ਵਿੱਚ ਸੰਭਾਲਿਆ ਗਿਆ';
  }

  @override
  String get cardResolver => 'DNS ਰਿਜ਼ੌਲਵਰ';

  @override
  String get resolverNote => 'ਗਤੀ ਉੱਤੇ ਸਭ ਤੋਂ ਵੱਧ ਅਸਰ ਰਿਜ਼ੌਲਵਰ ਦਾ ਪੈਂਦਾ ਹੈ।';

  @override
  String get measuring => 'ਮਾਪ ਰਿਹਾ ਹੈ…';

  @override
  String get measureAll => 'ਸਭ ਮਾਪੋ';

  @override
  String get enterResolverIp => 'ਰਿਜ਼ੌਲਵਰ ਦਾ IP ਪਤਾ ਲਿਖੋ, ਫਿਰ Enter ਦਬਾਓ';

  @override
  String get invalidIp => 'ਗ਼ਲਤ IP ਪਤਾ';

  @override
  String resolverUsed(String ip) {
    return 'ਰਿਜ਼ੌਲਵਰ $ip ਵਰਤਿਆ ਜਾ ਰਿਹਾ ਹੈ';
  }

  @override
  String resolverSystem(String addr) {
    return 'ਸਿਸਟਮ ($addr)';
  }

  @override
  String get notFoundLower => 'ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get resolverCustom => 'ਕਸਟਮ';

  @override
  String get customHint => 'ਰਿਜ਼ੌਲਵਰ ਦਾ IP ਪਤਾ, ਫਿਰ Enter';

  @override
  String get fasterResolver => 'ਇੱਕ ਹੋਰ ਤੇਜ਼ ਰਿਜ਼ੌਲਵਰ';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best ਔਸਤਨ $ms ms ਵਿੱਚ ਜਵਾਬ ਦਿੰਦਾ ਹੈ।\nਜੋ ਤੁਸੀਂ ਵਰਤ ਰਹੇ ਹੋ, ਉਹ $current $status।\n\nਬਦਲਣ ਨਾਲ ਚੱਲ ਰਿਹਾ ਸੈਸ਼ਨ ਮੁੜ ਖੁੱਲ੍ਹੇਗਾ।';
  }

  @override
  String get notMeasured => 'ਮਾਪਿਆ ਨਹੀਂ ਗਿਆ';

  @override
  String answersIn(int ms) {
    return '$ms ms ਵਿੱਚ ਜਵਾਬ ਦਿੰਦਾ ਹੈ';
  }

  @override
  String get answersBadly => 'ਠੀਕ ਤਰ੍ਹਾਂ ਜਵਾਬ ਨਹੀਂ ਦਿੰਦਾ';

  @override
  String staySame(String name) {
    return '$name ਉੱਤੇ ਹੀ ਰਹੋ';
  }

  @override
  String switchTo(String name) {
    return '$name ਉੱਤੇ ਜਾਓ';
  }

  @override
  String systemNamed(String addr) {
    return 'ਸਿਸਟਮ ($addr)';
  }

  @override
  String get noReplyFilter => 'ਕੋਈ ਜਵਾਬ ਨਹੀਂ (ਟਨਲ ਫ਼ਿਲਟਰ ਹੋ ਰਿਹਾ ਹੈ?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % ਗੁੰਮ';
  }

  @override
  String get cardSshAuth => 'ਮੂਲ SSH ਪ੍ਰਮਾਣੀਕਰਨ';

  @override
  String get sshAuthNote =>
      '“ਮੂਲ” ਉੱਤੇ ਸੈੱਟ ਹੋਸਟ ਇਸ ਨੂੰ ਵਰਤਦੇ ਹਨ (ਨਵੇਂ ਹੋਸਟਾਂ ਦੀ ਚੋਣ)।';

  @override
  String get cardApplication => 'ਐਪਲੀਕੇਸ਼ਨ';

  @override
  String get launchAtLogin =>
      'ਲੌਗ ਇਨ ਉੱਤੇ ਚਲਾਓ (ਵਿੰਡੋ ਲੁਕੀ ਹੋਈ, ਟਨਲ ਸੁਣਦੇ ਹੋਏ)';

  @override
  String get stayMenuBar => 'ਵਿੰਡੋ ਬੰਦ ਕਰਨ ਉੱਤੇ ਮੀਨੂ ਬਾਰ ਵਿੱਚ ਰਹੋ';

  @override
  String get stayTray => 'ਵਿੰਡੋ ਬੰਦ ਕਰਨ ਉੱਤੇ ਸੂਚਨਾ ਖੇਤਰ ਵਿੱਚ ਰਹੋ';

  @override
  String get autoReconnect =>
      'ਕਨੈਕਸ਼ਨ ਦੌਰਾਨ ਸੈਸ਼ਨ ਟੁੱਟੇ ਤਾਂ ਆਪਣੇ ਆਪ ਮੁੜ ਕਨੈਕਟ ਹੋਵੋ';

  @override
  String get notifyOnDrop => 'ਟਨਲ ਜਾਂ ਸੈਸ਼ਨ ਟੁੱਟਣ ਉੱਤੇ ਸੂਚਨਾ';

  @override
  String get cardAdvanced => 'ਉੱਨਤ';

  @override
  String get parallel => 'ਸਮਾਨਾਂਤਰ';

  @override
  String get maxRate => 'ਵੱਧ ਤੋਂ ਵੱਧ ਬੇਨਤੀਆਂ/ਸ';

  @override
  String get closeAfter => 'ਇਸ ਤੋਂ ਬਾਅਦ ਸੈਸ਼ਨ ਬੰਦ ਕਰੋ (ਕਨੈਕਸ਼ਨ ਤੋਂ ਬਿਨਾਂ ਮਿੰਟ)';

  @override
  String get verboseLog => 'ਵਿਸਤ੍ਰਿਤ ਲੌਗ';

  @override
  String get advancedNote =>
      'ਪ੍ਰਤੀ ਸਕਿੰਟ 400 ਬੇਨਤੀਆਂ ਤੋਂ ਵੱਧ ਹੋਣ ਉੱਤੇ, ਜਨਤਕ ਰਿਜ਼ੌਲਵਰ ਸਰਵਰ ਦੇ ਪਤੇ ਦੀ ਗਤੀ ਸੀਮਤ ਕਰ ਦਿੰਦੇ ਹਨ। ਏਨਕੋਡਿੰਗ ਤੁਰੰਤ ਲਾਗੂ ਹੁੰਦੀ ਹੈ (ਸੈਸ਼ਨ ਮੁੜ ਖੁੱਲ੍ਹਦਾ ਹੈ); ਬਾਕੀ ਸੈਟਿੰਗਾਂ ਅਗਲੇ ਸੈਸ਼ਨ ਤੋਂ।';

  @override
  String get resolverSystemName => 'ਸਿਸਟਮ';

  @override
  String get copiedClipboard => 'ਕਲਿੱਪਬੋਰਡ ਉੱਤੇ ਕਾਪੀ ਹੋ ਗਿਆ';

  @override
  String get resume => 'ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get reconnectPersistTip => 'ਮੁੜ ਕਨੈਕਟ ਕਰੋ ਅਤੇ ਸੈਸ਼ਨ ਵਾਪਸ ਪਾਓ';

  @override
  String get reconnectTip => 'ਮੁੜ ਕਨੈਕਟ ਕਰੋ';

  @override
  String detachedTitle(String name) {
    return 'ਸੈਸ਼ਨ “$name” ਵੱਖ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String detachedBody(String host) {
    return 'ਇਹ $host ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਜਿੱਥੇ ਤੁਸੀਂ ਛੱਡਿਆ ਸੀ ਉੱਥੋਂ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ।';
  }

  @override
  String get resumeSession => 'ਸੈਸ਼ਨ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get statusConnectingDirect => 'ਸਿੱਧਾ ਕਨੈਕਸ਼ਨ…';

  @override
  String get statusConnectingDns => 'DNS ਟਨਲ ਰਾਹੀਂ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String get statusViaDirect => 'ਸਿੱਧਾ SSH, DNS ਤੋਂ ਬਿਨਾਂ';

  @override
  String get statusViaDns => 'DNS ਟਨਲ ਰਾਹੀਂ';

  @override
  String statusFingerprint(String via) {
    return '$via · ਫਿੰਗਰਪ੍ਰਿੰਟ ਪੜਤਾਲੀ ਗਈ';
  }

  @override
  String statusPersistent(String name) {
    return 'ਸਥਾਈ ਸੈਸ਼ਨ “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'ਗੁਮਨਾਮ ਕਨੈਕਸ਼ਨ $time ਵਿੱਚ ਕੱਟਿਆ ਜਾਵੇਗਾ';
  }

  @override
  String get statusEnded => 'ਸੈਸ਼ਨ ਖ਼ਤਮ';

  @override
  String statusDetached(String name) {
    return 'ਸੈਸ਼ਨ “$name” ਵੱਖ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String get statusOnServer => 'ਇਹ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ';

  @override
  String get statusFailed => 'ਕਨੈਕਸ਼ਨ ਅਸਫਲ';

  @override
  String get closeSshTip => 'SSH ਸੈਸ਼ਨ ਬੰਦ ਕਰੋ';

  @override
  String endSessionTitle(String name) {
    return 'ਸੈਸ਼ਨ “$name” ਖ਼ਤਮ ਕਰਨਾ ਹੈ?';
  }

  @override
  String endSessionBody(String host) {
    return '$host ਉੱਤੇ ਇਸ ਸੈਸ਼ਨ ਵਿੱਚ ਚੱਲ ਰਹੇ ਪ੍ਰੋਗਰਾਮ ਰੋਕ ਦਿੱਤੇ ਜਾਣਗੇ।';
  }

  @override
  String get endSessionNotConnected =>
      'ਟੈਬ ਕਨੈਕਟ ਨਹੀਂ ਹੈ: ਇਸ ਲਈ ਇੱਕ ਕਨੈਕਸ਼ਨ ਮੁੜ ਖੋਲ੍ਹਿਆ ਜਾਵੇਗਾ (ਜੇ ਸੰਭਾਲੇ ਨਹੀਂ ਹਨ ਤਾਂ ਪਾਸਵਰਡ ਜਾਂ ਪਾਸਫ਼੍ਰੇਜ਼ ਪੁੱਛਿਆ ਜਾਵੇਗਾ)। ਅਸਫਲ ਹੋਣ ਉੱਤੇ ਵੀ ਟੈਬ ਬੰਦ ਹੋ ਜਾਂਦੀ ਹੈ ਅਤੇ ਸੈਸ਼ਨ ਸਰਵਰ ਉੱਤੇ ਰਹਿ ਸਕਦਾ ਹੈ।';

  @override
  String get endButton => 'ਖ਼ਤਮ ਕਰੋ';

  @override
  String get detachButton => 'ਵੱਖ ਕਰੋ';

  @override
  String get detachTip =>
      'ਟੈਬ ਰਹਿੰਦੀ ਹੈ; ਸੈਸ਼ਨ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕੇਗਾ';

  @override
  String endTip(String name) {
    return 'ਸਰਵਰ ਉੱਤੇ ਸੈਸ਼ਨ “$name” ਰੋਕਦਾ ਹੈ ਅਤੇ ਟੈਬ ਬੰਦ ਕਰਦਾ ਹੈ';
  }

  @override
  String get allTerminals => 'ਸਾਰੇ ਟਰਮੀਨਲ';

  @override
  String newTerminalTo(String host) {
    return '$host ਲਈ ਨਵਾਂ ਟਰਮੀਨਲ';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH ਹੋਸਟ ਵਿੱਚ ਭਰੋ: $fields';
  }

  @override
  String get newTerminal => 'ਨਵਾਂ ਟਰਮੀਨਲ';

  @override
  String hostIncomplete(String host) {
    return '$host (ਪੂਰਾ ਕਰਨਾ ਬਾਕੀ)';
  }

  @override
  String get noHostMenu => 'ਕੋਈ ਹੋਸਟ ਨਹੀਂ: “SSH ਹੋਸਟ” ਵਿੱਚ ਜੋੜੋ';

  @override
  String get noSession => 'ਕੋਈ SSH ਸੈਸ਼ਨ ਖੁੱਲ੍ਹਾ ਨਹੀਂ';

  @override
  String get chooseHostDirect =>
      'ਇੱਕ ਹੋਸਟ ਚੁਣੋ: ਸਿੱਧਾ SSH ਕਨੈਕਸ਼ਨ, DNS ਟਨਲ ਤੋਂ ਬਿਨਾਂ।';

  @override
  String get chooseHostDns => 'ਇੱਕ ਹੋਸਟ ਚੁਣੋ: ਕਨੈਕਸ਼ਨ DNS ਟਨਲ ਰਾਹੀਂ ਜਾਂਦਾ ਹੈ।';

  @override
  String get manageHosts => 'ਹੋਸਟ ਪ੍ਰਬੰਧਿਤ ਕਰੋ';

  @override
  String get prevTerminals => 'ਪਿਛਲੇ ਟਰਮੀਨਲ';

  @override
  String get nextTerminals => 'ਅਗਲੇ ਟਰਮੀਨਲ';

  @override
  String get toAdd => 'ਪੂਰਾ ਕਰਨਾ ਬਾਕੀ';

  @override
  String sayDetachedHost(String name, String host) {
    return 'ਸੈਸ਼ਨ “$name” ਵੱਖ ਕੀਤਾ ਗਿਆ: ਇਹ $host ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕੇਗਾ (ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਬਟਨ)।';
  }

  @override
  String sayDetached(String name) {
    return 'ਸੈਸ਼ਨ “$name” ਵੱਖ ਕੀਤਾ ਗਿਆ: ਇਹ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕੇਗਾ (ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਬਟਨ)।';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS ਟਨਲ ਰਾਹੀਂ $host:$port ਨਾਲ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH ਸੈਸ਼ਨ $seconds s ਵਿੱਚ ਸਥਾਪਤ ਹੋਇਆ';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'ਸਥਾਈ ਸੈਸ਼ਨ “$name” ($tool): ਕਨੈਕਸ਼ਨ ਟੁੱਟੇ ਤਾਂ ਇਹ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਕਨੈਕਟ ਹੋਣ ਉੱਤੇ ਮੁੜ ਸ਼ੁਰੂ ਹੋਵੇਗਾ।';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit। ਸੈਸ਼ਨ “$name” ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ: ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਉਸਨੂੰ ਮੁੜ ਖੋਲ੍ਹਦਾ ਹੈ ($seconds s ਲਈ), ਤੁਹਾਡਾ ਟੋਕਨ ਸੀਮਾ ਹਟਾ ਦਿੰਦਾ ਹੈ।';
  }

  @override
  String sayDisconnected(String name) {
    return 'ਡਿਸਕਨੈਕਟ ਹੋ ਗਿਆ। ਸੈਸ਼ਨ “$name” ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕੇਗਾ (ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਬਟਨ)।';
  }

  @override
  String get sayConnectionLost => 'ਕਨੈਕਸ਼ਨ ਟੁੱਟ ਗਿਆ';

  @override
  String get sayEnded => 'ਸੈਸ਼ਨ ਖ਼ਤਮ।';

  @override
  String sayAnonLimit(String limit) {
    return '$limit। ਬੇਅੰਤ ਕਨੈਕਸ਼ਨਾਂ ਲਈ ਸੈਟਿੰਗਾਂ › VPN-over-DNS ਖਾਤਾ ਵਿੱਚ ਆਪਣਾ ਟੋਕਨ ਭਰੋ ਅਤੇ “ਗੁਮਨਾਮ ਮੋਡ” ਦਾ ਨਿਸ਼ਾਨ ਹਟਾਓ।';
  }

  @override
  String sayFailed(String error) {
    return 'ਅਸਫਲ: $error';
  }

  @override
  String sayJump(String host) {
    return '$host ਰਾਹੀਂ ਜੰਪ…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port ਨਾਲ ਸਿੱਧਾ ਕਨੈਕਸ਼ਨ (DNS ਟਨਲ ਤੋਂ ਬਿਨਾਂ)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'ਕੁੰਜੀ ਨਹੀਂ ਮਿਲੀ: $path';
  }

  @override
  String askPassword(String host) {
    return '$host ਦਾ ਪਾਸਵਰਡ';
  }

  @override
  String askPassphrase(String path) {
    return 'ਕੁੰਜੀ $path ਦਾ ਪਾਸਫ਼੍ਰੇਜ਼';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'ਕੁੰਜੀ $path ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕਦੀ: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host ਦੀ ਕੁੰਜੀ ਬਦਲ ਗਈ ਹੈ!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host ਨਾਲ ਪਹਿਲਾ ਕਨੈਕਸ਼ਨ';
  }

  @override
  String get hostKeyChangedBody =>
      'ਪੇਸ਼ ਕੀਤੀ ਕੁੰਜੀ ਸੰਭਾਲੀ ਕੁੰਜੀ ਨਾਲੋਂ ਵੱਖਰੀ ਹੈ। ਇਹ ਹਮਲਾ (ਵਿਚਕਾਰੋਂ ਰੋਕਣਾ) ਜਾਂ ਸਰਵਰ ਦੀ ਮੁੜ-ਇੰਸਟਾਲੇਸ਼ਨ ਹੋ ਸਕਦੀ ਹੈ।';

  @override
  String get hostKeyFirstBody =>
      'ਮਨਜ਼ੂਰ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਸਰਵਰ ਦੀ ਕੁੰਜੀ ਦੀ ਫਿੰਗਰਪ੍ਰਿੰਟ ਜਾਂਚੋ:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'ਸੰਭਾਲੀ ਹੋਈ: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'ਸਥਾਨਕ ਫ਼ਾਰਵਰਡਿੰਗ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'ਪੋਰਟ $port ਦੀ ਦੂਰਵਰਤੀ ਫ਼ਾਰਵਰਡਿੰਗ ਸਰਵਰ ਨੇ ਰੱਦ ਕੀਤੀ';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'ਦੂਰਵਰਤੀ ਫ਼ਾਰਵਰਡਿੰਗ: ਸਰਵਰ ਦਾ ਪੋਰਟ $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'ਫ਼ਾਰਵਰਡਿੰਗ $type $listen ਸੰਭਵ ਨਹੀਂ: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries ਕੋਸ਼ਿਸ਼ਾਂ ਮਗਰੋਂ ਛੱਡ ਦਿੱਤਾ। ਸੈਸ਼ਨ “$name” ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕੇਗਾ (ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਬਟਨ)।';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay s ਵਿੱਚ ਮੁੜ ਕਨੈਕਸ਼ਨ (ਕੋਸ਼ਿਸ਼ $n/$total), ਸੈਸ਼ਨ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਹੋਵੇਗਾ…';
  }

  @override
  String sayEnding(String name) {
    return 'ਸਰਵਰ ਉੱਤੇ ਸੈਸ਼ਨ “$name” ਖ਼ਤਮ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ…';
  }

  @override
  String sayEndingNew(String name) {
    return 'ਸਰਵਰ ਉੱਤੇ ਸੈਸ਼ਨ “$name” ਖ਼ਤਮ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ (ਨਵਾਂ ਕਨੈਕਸ਼ਨ)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'ਸਰਵਰ ਉੱਤੇ ਸੈਸ਼ਨ “$name” ਖ਼ਤਮ ਕਰਨ ਲਈ ਇੱਕ ਕਨੈਕਸ਼ਨ ਮੁੜ ਖੋਲ੍ਹਿਆ ਜਾਂਦਾ ਹੈ।';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host ਉੱਤੇ ਸੈਸ਼ਨ “$name” ਖ਼ਤਮ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ ($error): ਟੈਬ ਬੰਦ ਹੈ, ਪਰ ਉਹ ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿ ਸਕਦਾ ਹੈ (ਇਸ ਹੋਸਟ ਨਾਲ ਅਗਲੇ ਕਨੈਕਸ਼ਨ ਉੱਤੇ ਉਹ ਵੱਖ ਕੀਤੇ ਰੂਪ ਵਿੱਚ ਮੁੜ ਦਿਸੇਗਾ)।';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'ਮੁੜ ਕਨੈਕਸ਼ਨ ਰੱਦ ਕੀਤਾ ਗਿਆ। ਸੈਸ਼ਨ “$name” ਸਰਵਰ ਉੱਤੇ ਚੱਲਦਾ ਰਹਿੰਦਾ ਹੈ ਅਤੇ ਮੁੜ ਸ਼ੁਰੂ ਕੀਤਾ ਜਾ ਸਕੇਗਾ (ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਬਟਨ)।';
  }

  @override
  String sayResuming(String name) {
    return 'ਸੈਸ਼ਨ “$name” ਮੁੜ ਸ਼ੁਰੂ ਹੋ ਰਿਹਾ ਹੈ…';
  }

  @override
  String get errTooManyJumps => 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਜੰਪ (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'ਗੁਮਨਾਮ ਮੋਡ ਵਿੱਚ, ਸਰਵਰ ਹਰ ਕਨੈਕਸ਼ਨ ਨੂੰ ਖੁੱਲ੍ਹਣ ਤੋਂ $seconds s ਬਾਅਦ ਕੱਟ ਦਿੰਦਾ ਹੈ';
  }

  @override
  String logServiceError(String error) {
    return 'ਸੇਵਾ: $error';
  }

  @override
  String logStarting(int n) {
    return 'ਸ਼ੁਰੂਆਤ: ਸ਼ੁਰੂ ਵਿੱਚ $n ਟਨਲ';
  }

  @override
  String logCannotStart(String error) {
    return 'ਸੇਵਾ ਸ਼ੁਰੂ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'ਸੈਟਿੰਗਾਂ ਰੱਦ ਕੀਤੀਆਂ ਗਈਆਂ: $error';
  }

  @override
  String get logDirectOn =>
      'ਸਿੱਧਾ SSH: ਨਵੇਂ SSH ਕਨੈਕਸ਼ਨ DNS ਟਨਲ ਤੋਂ ਬਿਨਾਂ ਸਿੱਧੇ ਹੋਸਟ ਤੱਕ ਜਾਂਦੇ ਹਨ';

  @override
  String get logDirectOff =>
      'DNS ਰਾਹੀਂ SSH: ਨਵੇਂ SSH ਕਨੈਕਸ਼ਨ DNS ਟਨਲ ਰਾਹੀਂ ਜਾਂਦੇ ਹਨ';

  @override
  String get logTransportChanged =>
      'ਰਿਜ਼ੌਲਵਰ ਜਾਂ ਏਨਕੋਡਿੰਗ ਬਦਲੀ: ਨਵੀਂ ਸੈਟਿੰਗ ਨਾਲ ਸੈਸ਼ਨ ਮੁੜ ਖੁੱਲ੍ਹਦਾ ਹੈ';

  @override
  String get errLocalPort => 'ਸਥਾਨਕ ਪੋਰਟ ਖੋਲ੍ਹਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ';

  @override
  String logProbe(String encoding, String size) {
    return 'ਜਾਂਚ: $encoding $size ਚੁਣਿਆ ਗਿਆ';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS ਸੈਸ਼ਨ ਖੁੱਲ੍ਹ ਰਿਹਾ ਹੈ (ਰਿਜ਼ੌਲਵਰ $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'ਗੁਮਨਾਮ ਸੈਸ਼ਨ $id ਖੁੱਲ੍ਹਿਆ: ਸਿਰਫ਼ ssh, ਹਰ ਕਨੈਕਸ਼ਨ ਲਈ $seconds s';
  }

  @override
  String logOpened(int id, String ports) {
    return 'ਸੈਸ਼ਨ $id ਖੁੱਲ੍ਹਿਆ, ਮਨਜ਼ੂਰਸ਼ੁਦਾ ਪੋਰਟ: $ports';
  }

  @override
  String get logClosedForChange =>
      'ਰਿਜ਼ੌਲਵਰ ਜਾਂ ਏਨਕੋਡਿੰਗ ਬਦਲਣ ਲਈ ਸੈਸ਼ਨ ਬੰਦ ਕੀਤਾ: ਮੁੜ ਖੁੱਲ੍ਹ ਰਿਹਾ ਹੈ';

  @override
  String logSessionFailed(String reason) {
    return 'ਸੈਸ਼ਨ ਅਸਫਲ: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'ਸੈਸ਼ਨ ਬੰਦ: $reason';
  }

  @override
  String get logAnonEnded =>
      'ਗੁਮਨਾਮ ਸੈਸ਼ਨ ਖ਼ਤਮ: ਵੱਧ ਤੋਂ ਵੱਧ ਮਿਆਦ ਪੂਰੀ ਹੋਈ। ਬੇਅੰਤ ਸੈਸ਼ਨਾਂ ਲਈ ਸੈਟਿੰਗਾਂ › VPN-over-DNS ਖਾਤਾ ਵਿੱਚ ਆਪਣਾ ਟੋਕਨ ਭਰੋ।';

  @override
  String get notifAnonEndedTitle => 'ਗੁਮਨਾਮ ਸੈਸ਼ਨ ਖ਼ਤਮ';

  @override
  String get notifAnonEndedBody =>
      'ਗੁਮਨਾਮ ਸੈਸ਼ਨ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ ਮਿਆਦ ਪੂਰੀ ਹੋਈ। ਤੁਹਾਡੇ ਟੋਕਨ (ਸੈਟਿੰਗਾਂ › VPN-over-DNS ਖਾਤਾ) ਨਾਲ ਸੈਸ਼ਨਾਂ ਦੀ ਕੋਈ ਸੀਮਾ ਨਹੀਂ।';

  @override
  String get notifDnsFailed => 'DNS ਕਨੈਕਸ਼ਨ ਸੰਭਵ ਨਹੀਂ';

  @override
  String get notifDnsClosed => 'DNS ਸੈਸ਼ਨ ਬੰਦ ਹੋਇਆ';

  @override
  String get logReconnecting => 'ਆਪਣੇ ਆਪ ਮੁੜ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String logServerMessage(String text) {
    return 'ਸਰਵਰ ਦਾ ਸੁਨੇਹਾ: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS ਸਰਵਰ ਦਾ ਸੁਨੇਹਾ';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'ਟਨਲ “$name” $bind:$port ਉੱਤੇ ਸੁਣ ਰਿਹਾ ਹੈ → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind ਉੱਤੇ ਸੁਣਨਾ ਸੰਭਵ ਨਹੀਂ: $error';
  }

  @override
  String get notifTunnelDown => 'ਟਨਲ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String logStream(int stream, String target) {
    return 'ਸਟ੍ਰੀਮ $stream $target ਨਾਲ ਜੁੜੀ';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target ਨਾਲ ਕਨੈਕਸ਼ਨ ਸਰਵਰ ਨੇ ਰੱਦ ਕੀਤਾ: $reason';
  }

  @override
  String get notifRefused => 'ਕਨੈਕਸ਼ਨ ਰੱਦ ਕੀਤਾ ਗਿਆ';

  @override
  String logServiceStopped(String error) {
    return 'ਸੇਵਾ ਰੁਕੀ: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ: ਰੱਖੀ ਗਈ (ਉੱਤੇ ਨਹੀਂ ਲਿਖੀ)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ਅਸਫਲ ਰਿਹਾ: $error';
  }

  @override
  String keyCreated(String path) {
    return 'ਕੁੰਜੀ ਬਣੀ: $path';
  }

  @override
  String logTray(String error) {
    return 'ਮੀਨੂ ਬਾਰ ਦਾ ਆਈਕਨ ਉਪਲਬਧ ਨਹੀਂ: $error';
  }

  @override
  String get trayConnectedAnon => '● ਕਨੈਕਟ ਹੈ · ਗੁਮਨਾਮ';

  @override
  String trayConnectedSession(String id) {
    return '● ਕਨੈਕਟ ਹੈ · ਸੈਸ਼ਨ $id';
  }

  @override
  String get trayConnecting => '◌ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String get trayIdle => '○ ਸੁਸਤ';

  @override
  String trayQuota(String used, String limit) {
    return 'ਇਸ ਮਹੀਨੇ ਦੀ ਟ੍ਰੈਫ਼ਿਕ: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'ਕੋਈ ਟਨਲ ਨਹੀਂ';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · ਪੋਰਟ $port — $state';
  }

  @override
  String get trayOpenWindow => 'ਵਿੰਡੋ ਖੋਲ੍ਹੋ';

  @override
  String get trayQuit => 'VPN-over-DNS ਬੰਦ ਕਰੋ';

  @override
  String get storeWindows => 'ਕ੍ਰੈਡੈਂਸ਼ੀਅਲ ਮੈਨੇਜਰ';

  @override
  String get storeMac => 'ਕੀਚੇਨ';

  @override
  String get storeOther => 'ਸਿਸਟਮ ਕੀਰਿੰਗ';

  @override
  String get persistToolsAuto => 'tmux, screen ਜਾਂ zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
