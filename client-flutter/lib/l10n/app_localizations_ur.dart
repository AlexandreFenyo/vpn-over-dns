// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get tabTerminal => 'ٹرمینل';

  @override
  String get tabHosts => 'SSH میزبان';

  @override
  String get tabTunnels => 'سرنگیں';

  @override
  String get tabSettings => 'ترتیبات';

  @override
  String get tabLog => 'لاگ';

  @override
  String get quotaReached => 'ماہانہ کوٹا ختم ہو گیا';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String get edit => 'ترمیم کریں';

  @override
  String get paste => 'پیسٹ کریں';

  @override
  String get copy => 'کاپی کریں';

  @override
  String get close => 'بند کریں';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get accept => 'قبول کریں';

  @override
  String get refuse => 'مسترد کریں';

  @override
  String get replaceKey => 'کلید تبدیل کریں';

  @override
  String get none => 'کوئی نہیں';

  @override
  String get requiredField => 'ضروری';

  @override
  String get portRange => 'پورٹ 1 سے 65535 تک';

  @override
  String get add => '+ شامل کریں';

  @override
  String get forget => 'بھول جائیں';

  @override
  String get port => 'پورٹ';

  @override
  String get legendDown => 'وصولی';

  @override
  String get legendUp => 'ترسیل';

  @override
  String get stateConnected => 'منسلک';

  @override
  String stateAnonPerConn(int seconds) {
    return 'گمنام · فی کنکشن $seconds سیکنڈ';
  }

  @override
  String stateAnonCut(String time) {
    return 'گمنام · $time میں منقطع';
  }

  @override
  String stateSession(String id, String duration) {
    return 'سیشن $id · $duration';
  }

  @override
  String get stateConnecting => 'منسلک ہو رہا ہے…';

  @override
  String get stateProbing => 'ریزالور کی جانچ';

  @override
  String get stateDirect => 'براہ راست SSH';

  @override
  String get stateDirectSub => 'DNS سرنگ کے بغیر · روٹڈ نیٹ ورک';

  @override
  String get stateIdle => 'انتظار میں';

  @override
  String get stateIdleSub => 'سیشن پہلے کنکشن پر کھلتا ہے';

  @override
  String get connect => 'منسلک کریں';

  @override
  String get disconnect => 'منقطع کریں';

  @override
  String get directTipIdle =>
      'جب نیٹ ورک انٹرنیٹ تک روٹڈ ہو: نئے SSH ٹرمینل DNS سے گزرے بغیر براہ راست میزبانوں سے جڑتے ہیں (کہیں زیادہ تیز)۔ سرنگیں ٹیب کی سرنگیں ہمیشہ DNS سے گزرتی ہیں۔';

  @override
  String get directTipBusy =>
      'براہ راست SSH پر جانے کے لیے پہلے DNS سیشن منقطع کریں';

  @override
  String get directLabel => 'براہ راست SSH، DNS کے بغیر (روٹڈ نیٹ ورک)';

  @override
  String get windowMinute => 'آخری منٹ';

  @override
  String get windowHour => 'آخری گھنٹہ';

  @override
  String get windowDay => 'آخری دن';

  @override
  String get windowAll => 'آغاز سے';

  @override
  String get metricRtt => 'آنا جانا';

  @override
  String get metricLoss => 'نقصان';

  @override
  String get metricQps => 'درخواستیں/سیکنڈ';

  @override
  String get metricInFlight => 'راستے میں';

  @override
  String get metricEncoding => 'انکوڈنگ';

  @override
  String get metricResolver => 'ریزالور';

  @override
  String get systemLower => 'سسٹم';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening سن رہی ہیں · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کنکشنز',
      one: '$n کنکشن',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'کوئی سرنگ سن نہیں رہی';

  @override
  String get listeningLower => 'سن رہی ہے';

  @override
  String get quotaMonth => 'اس ماہ کا ٹریفک';

  @override
  String get quotaNote =>
      'سرنگ میں وصولی + ترسیل · ہر ماہ کی پہلی تاریخ کو صفر';

  @override
  String get gaugeUnit => 'KBIT/S · وصولی';

  @override
  String gaugeSemantics(String down, String up) {
    return 'رفتار: وصولی میں $down kbit/s، ترسیل میں $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'زیادہ سے زیادہ $rate kbit/s';
  }

  @override
  String get appStopped => 'ایپلیکیشن بند تھی';

  @override
  String bytesB(String v) {
    return '$v بائٹ';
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
    return '$h گھنٹے $m منٹ';
  }

  @override
  String durM(int m) {
    return '$m منٹ';
  }

  @override
  String durS(int s) {
    return '$s سیکنڈ';
  }

  @override
  String get encTitle => 'DNS جوابات کی انکوڈنگ';

  @override
  String get encIntro =>
      'سرور سے آنے والا ڈیٹا DNS جوابات میں سفر کرتا ہے۔ انکوڈنگ طے کرتی ہے کہ وہ کس شکل میں ہو۔ ہر کنکشن پر ایپلیکیشن سب سے مؤثر سے سب سے نرم تک آزماتی ہے اور پہلی وہ انکوڈنگ رکھتی ہے جسے آپ کا ریزالور سالم گزرنے دے۔';

  @override
  String get encRowRaw => 'خام بائٹس: سب سے تیز';

  @override
  String get encRowB64 => 'base64، اگر ریزالور نہ چھپنے والے بائٹس بگاڑ دے';

  @override
  String get encRowAaaa => 'IPv6 پتے، اگر TXT جوابات فلٹر ہوں';

  @override
  String get encRowA => 'IPv4 پتے: ہر جگہ چلتی ہے، سب سے سست';

  @override
  String get encType => 'قسم';

  @override
  String get encThroughputHead => 'رفتار۔ ';

  @override
  String get encThroughputBody =>
      'کالم ہر جواب میں کارآمد ڈیٹا بتاتے ہیں۔ ڈاؤن لوڈ کی رفتار تقریباً ان کے متناسب ہے: درخواستوں کی یکساں تعداد پر txt-raw تقریباً 4.5 گنا تیز ہے a سے۔ اپ لوڈ کی سمت (فی درخواست 128 بائٹ) انکوڈنگ پر منحصر نہیں۔';

  @override
  String get enc1232Head => '1232 یا 512۔ ';

  @override
  String get enc1232Body =>
      'جواب کا وہ سائز جو آپ تک کا راستہ گزرنے دیتا ہے: EDNS کے ساتھ 1232 بائٹ، ورنہ 512 (رفتار تقریباً تین گنا کم)۔';

  @override
  String get encForceHead => 'انکوڈنگ مقرر کرنا ';

  @override
  String get encForceBody =>
      '(ترتیبات › جدید) صرف تب مفید ہے جب “auto” غلط انتخاب کرے۔ ریزالور کے لیے حد سے زیادہ پرعزم انکوڈنگ سے ڈیٹا ضائع ہوتا ہے، یا کنکشن بنتا ہی نہیں۔';

  @override
  String get encNoSession =>
      'کوئی سیشن کھلا نہیں: انکوڈنگ اگلے کنکشن پر منتخب ہوگی۔';

  @override
  String get welcome => 'VPN-over-DNS میں خوش آمدید';

  @override
  String get welcomeSub =>
      'آپ کے TCP کنکشن DNS سے گزرتے ہیں، جہاں باقی سب کچھ بلاک ہے۔';

  @override
  String get cardAccount => 'میرے اکاؤنٹ کے ساتھ';

  @override
  String get cardAccountText =>
      'آپ کی تمام اجازت یافتہ پورٹس، بغیر مدت کی حد کے۔ پورٹل پر ٹوکن بنائیں، پھر یہاں پیسٹ کریں۔';

  @override
  String get cardAnon => 'گمنام آزمائش';

  @override
  String get cardAnonText =>
      'اکاؤنٹ کے بغیر: صرف ssh (پورٹ 22)، سیشن 2 منٹ بعد منقطع۔';

  @override
  String get apiToken => 'API ٹوکن';

  @override
  String get noTokenYet =>
      'ابھی ٹوکن نہیں ہے؟ Google کے ذریعے پورٹل https://www.vpnoverdns.com میں لاگ ان کریں۔';

  @override
  String get openPortal => 'سائن ان کریں یا اکاؤنٹ بنائیں';

  @override
  String get tokenRefusedTitle => 'ٹوکن مسترد';

  @override
  String get tokenRefused =>
      'یہ ٹوکن اب درست نہیں: اسے حذف کر دیا گیا ہے، یا آپ کا اکاؤنٹ حذف کر دیا گیا ہے۔ پورٹل پر نیا ٹوکن بنائیں اور اسے ترتیبات › VPN-over-DNS اکاؤنٹ میں محفوظ کریں، یا گمنام موڈ پر جائیں۔';

  @override
  String get anonInfo =>
      'گمنام آزمائش آپ کی منتخب مشین کی پورٹ 22 تک 2 منٹ کا سیشن کھولتی ہے۔ مفت اکاؤنٹ یہ حدیں ہٹا دیتا ہے۔';

  @override
  String get pathTest => 'DNS راستے کا ٹیسٹ';

  @override
  String get inProgress => 'جاری ہے…';

  @override
  String testResult(String resolver, int ms) {
    return 'ریزالور $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'کوئی جواب نہیں';

  @override
  String get testingText =>
      'آپ کے ریزالور کے ذریعے VPN-over-DNS سرور کو چند درخواستیں…';

  @override
  String get testOkText => 'سرور آپ کے ریزالور کے ذریعے جواب دیتا ہے۔';

  @override
  String get testFailText =>
      'آپ کا ریزالور سرنگ کی درخواستیں آگے نہیں بھیجتا: ترتیبات میں کوئی اور منتخب کریں۔';

  @override
  String get continueButton => 'جاری رکھیں';

  @override
  String get tokenInvalid =>
      'ٹوکن غلط ہے: یہ vod3_ سے شروع ہوتا ہے اور پورٹل سے آتا ہے';

  @override
  String get permanentTunnels => 'مستقل سرنگیں';

  @override
  String get tunnelsIntro =>
      '“آغاز پر” والی سرنگیں ایپلیکیشن شروع ہوتے ہی سنتی ہیں۔ DNS سیشن صرف پہلے مقامی کنکشن پر کھلتا ہے، پھر چند منٹ بغیر کنکشن کے بعد بند ہو جاتا ہے۔';

  @override
  String get newTunnelButton => '+ نئی سرنگ';

  @override
  String get noTunnelExample =>
      'کوئی سرنگ نہیں۔ مثال: مقامی پورٹ 2222 سے mon-serveur.example.com:22۔';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: آپ کا اکاؤنٹ صرف پورٹس $ports کی اجازت دیتا ہے (پورٹ $port مسترد ہوگی)۔ پورٹس پورٹل پر طے ہوتی ہیں۔';
  }

  @override
  String get colName => 'نام';

  @override
  String get colLocal => 'مقامی سماعت';

  @override
  String get colDest => 'منزل';

  @override
  String get colAuto => 'آغاز پر';

  @override
  String get colState => 'حالت';

  @override
  String get colTraffic => 'ٹریفک';

  @override
  String get stoppedLower => 'بند';

  @override
  String get portBusy => 'مقامی پورٹ مصروف';

  @override
  String get errorLower => 'خرابی';

  @override
  String cutSuffix(String time) {
    return ' · $time میں منقطع';
  }

  @override
  String get deleteTunnelTitle => 'سرنگ حذف کریں؟';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” اب سنتی نہیں رہے گی۔';
  }

  @override
  String get newTunnelTitle => 'نئی سرنگ';

  @override
  String get editTunnelTitle => 'سرنگ میں ترمیم';

  @override
  String get tunnelNameHint => 'گھر کا SSH';

  @override
  String get bindAddress => 'سماعت کا پتہ';

  @override
  String get localPort => 'مقامی پورٹ';

  @override
  String get bindHelp => '127.0.0.1: صرف یہ مشین؛ 0.0.0.0: پورا مقامی نیٹ ورک۔';

  @override
  String get destination => 'منزل (نام یا پتہ)';

  @override
  String get listenAtStart => 'ایپلیکیشن شروع ہونے پر سنیں';

  @override
  String get nameDestRequired => 'نام اور منزل ضروری ہیں';

  @override
  String get portsBetween => 'پورٹس 1 اور 65535 کے درمیان';

  @override
  String get copyForSupport => 'سپورٹ کے لیے کاپی کریں';

  @override
  String get logCopied => 'لاگ کاپی ہو گیا';

  @override
  String get searchLabel => 'تلاش';

  @override
  String get searchHint => 'نام، پتہ…';

  @override
  String get unnamed => '(بے نام)';

  @override
  String get unsavedChanges => 'غیر محفوظ شدہ تبدیلیاں';

  @override
  String get duplicateTip => 'میزبان کی نقل بنائیں (نام کے بعد #1، #2…)';

  @override
  String get deleteHostTip => 'میزبان حذف کریں';

  @override
  String get newHostButton => '+ نیا میزبان';

  @override
  String importTip(String path) {
    return '$path سے میزبان درآمد کرتا ہے';
  }

  @override
  String importButton(String path) {
    return '$path درآمد کریں';
  }

  @override
  String emptyHosts(String path) {
    return 'کوئی میزبان شامل کریں، یا اپنی $path درآمد کریں۔';
  }

  @override
  String get hostBase => 'میزبان';

  @override
  String get deleteHostTitle => 'میزبان حذف کریں؟';

  @override
  String deleteHostBody(String name) {
    return '“$name” اور اس کے محفوظ شدہ راز حذف ہو جائیں گے۔';
  }

  @override
  String importNotFound(String path) {
    return '$path نہیں ملی';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path سے $n میزبان درآمد ہوئے',
      one: '$path سے $n میزبان درآمد ہوا',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'نہیں';

  @override
  String get persistAuto => 'خودکار (tmux، ورنہ screen، ورنہ zellij)';

  @override
  String get persistTitle => 'سرور پر مستقل سیشن';

  @override
  String get sessionName => 'سیشن کا نام';

  @override
  String get persistHelpOff =>
      'مستقل سیشن کے ساتھ، کنکشن ٹوٹنے پر آپ کے پروگرام سرور پر چلتے رہتے ہیں اور سیشن دوبارہ شروع کیا جا سکتا ہے: ایپلیکیشن خود دوبارہ منسلک ہوتی ہے اور آپ کو اپنی اسکرین واپس مل جاتی ہے۔';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'اس میزبان کے ہر ٹرمینل کا سرور پر اپنا سیشن ہوتا ہے: “$name-1”، “$name-2”… (پہلا خالی نمبر)، جو موجود نہ ہو تو بنایا جاتا ہے (آغاز کی کمانڈ صرف اس کے بننے پر چلتی ہے)۔ کنکشن ٹوٹنے پر: خودکار دوبارہ کنکشن، 4 منٹ میں زیادہ سے زیادہ 8 کوششیں۔ بند کیا گیا ٹرمینل اپنا سیشن سرور پر چھوڑ دیتا ہے: اگلا ٹرمینل اسے دوبارہ پا لیتا ہے۔ $autoNoteسیشن بند کیے بغیر نکلنے کے لیے: الگ کریں (tmux: Ctrl-b d، screen: Ctrl-a d، zellij: Ctrl-o d)۔';
  }

  @override
  String get persistAutoNote =>
      'خودکار سرور پر نصب پہلا ٹول چنتا ہے؛ اگر کوئی نہ ہو تو عام شیل۔';

  @override
  String fillIn(String fields) {
    return 'بھرنا ہے: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'بھرنا ہے (محفوظ شدہ ترتیبات): $fields';
  }

  @override
  String get openSavedTip =>
      'محفوظ شدہ ترتیبات کے ساتھ ٹرمینل کھولتا ہے؛ آپ کی تبدیلیاں فارم میں رہتی ہیں';

  @override
  String get openWithoutSave => 'محفوظ کیے بغیر ٹرمینل کھولیں';

  @override
  String get openTerminal => 'ٹرمینل کھولیں';

  @override
  String get newHostTitle => 'نیا میزبان';

  @override
  String get unsavedBanner => '● غیر محفوظ شدہ تبدیلیاں';

  @override
  String get cancelChangesTip =>
      'تبدیلیاں منسوخ کریں: فارم محفوظ شدہ ترتیبات پر لوٹ آتا ہے';

  @override
  String fillBeforeSave(String fields) {
    return 'محفوظ کرنے سے پہلے بھرنا ہے: $fields';
  }

  @override
  String get displayName => 'ظاہر کیا جانے والا نام';

  @override
  String get hostField => 'میزبان (نام یا IPv4 / IPv6 پتہ)';

  @override
  String get userField => 'صارف';

  @override
  String get authTitle => 'توثیق';

  @override
  String get authInherit => 'ڈیفالٹ';

  @override
  String get authKey => 'SSH کلید';

  @override
  String get authPassword => 'پاس ورڈ';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir کی کلیدیں';
  }

  @override
  String get privateKey => 'نجی کلید';

  @override
  String passphraseLabel(String store) {
    return 'پاس فریز ($store میں محفوظ؛ خالی: کلید میں ہو تو پوچھا جائے گا)';
  }

  @override
  String passwordLabel(String store) {
    return 'پاس ورڈ ($store میں محفوظ؛ خالی: ہر کنکشن پر پوچھا جائے گا)';
  }

  @override
  String get noPublicKey => 'ساتھ کوئی عوامی کلید (.pub) نہیں';

  @override
  String get copyPublicKey => 'عوامی کلید کاپی کریں';

  @override
  String get publicKeyCopied => 'عوامی کلید کاپی ہو گئی';

  @override
  String get generateKey => 'نئی کلید بنائیں';

  @override
  String inheritText(String value) {
    return 'ڈیفالٹ توثیق، جو ترتیبات میں طے ہے: $value۔';
  }

  @override
  String defaultAuthKey(String path) {
    return 'کلید $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir کی معیاری کلیدیں (id_ed25519، id_ecdsa، id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path آزماتا ہے، پھر id_ecdsa، پھر id_rsa۔';
  }

  @override
  String get fingerprintLabel => 'سرور کا فنگر پرنٹ:';

  @override
  String get fingerprintNone => 'پہلے کنکشن پر محفوظ ہوگا';

  @override
  String fingerprintSeen(String date) {
    return '· دیکھا گیا $date کو';
  }

  @override
  String get forwardsTitle => 'اس میزبان کی فارورڈنگز (SSH سیشن کے اندر)';

  @override
  String get forwardsNone =>
      'کوئی نہیں۔ مقامی (-L): اس مشین کی پورٹ سے سرور کو نظر آنے والے پتے تک؛ دور دراز (-R): سرور کی پورٹ سے اس مشین تک۔';

  @override
  String get startupCommand => 'آغاز کی کمانڈ';

  @override
  String get jumpHost => 'درمیانی میزبان (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (سیکنڈ، 0: کوئی نہیں)';

  @override
  String get themeAndFont => 'ٹرمینل کی تھیم اور فونٹ';

  @override
  String get themeNight => 'رات';

  @override
  String get themeLight => 'روشن';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size پوائنٹ';
  }

  @override
  String get fwdLocal => 'مقامی -L';

  @override
  String get fwdRemote => 'دور دراز -R';

  @override
  String get portHint => 'پورٹ';

  @override
  String get destHostHint => 'منزل کا میزبان';

  @override
  String get hostOnlyProblem =>
      'صرف میزبان: پورٹ دائیں طرف کے خانے میں جاتی ہے';

  @override
  String get removeForward => 'فارورڈنگ ہٹائیں';

  @override
  String get missName => 'ظاہر کیا جانے والا نام';

  @override
  String get missHost => 'میزبان';

  @override
  String get missPort => 'درست پورٹ';

  @override
  String get missUser => 'صارف';

  @override
  String get missKey => 'نجی کلید';

  @override
  String get missForwards => 'فارورڈنگز (پورٹس 1 سے 65535 تک، منزل کا میزبان)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS اکاؤنٹ';

  @override
  String get apiTokenCreated => 'API ٹوکن (پورٹل پر بنایا گیا)';

  @override
  String get saveToken => 'ٹوکن محفوظ کریں';

  @override
  String allowedPorts(String ports) {
    return 'اجازت یافتہ پورٹس: $ports';
  }

  @override
  String get anonymousMode => 'گمنام موڈ (صرف ssh، 2 منٹ کے سیشن)';

  @override
  String get tokenRemoved => 'ٹوکن ہٹا دیا گیا';

  @override
  String tokenSaved(String store) {
    return 'ٹوکن $store میں محفوظ ہو گیا';
  }

  @override
  String get cardResolver => 'DNS ریزالور';

  @override
  String get resolverNote => 'رفتار پر سب سے زیادہ اثر ریزالور کا ہوتا ہے۔';

  @override
  String get measuring => 'ناپ رہا ہے…';

  @override
  String get measureAll => 'سب ناپیں';

  @override
  String get enterResolverIp => 'ریزالور کا IP پتہ درج کریں، پھر Enter دبائیں';

  @override
  String get invalidIp => 'IP پتہ غلط ہے';

  @override
  String resolverUsed(String ip) {
    return 'ریزالور $ip استعمال ہو رہا ہے';
  }

  @override
  String resolverSystem(String addr) {
    return 'سسٹم ($addr)';
  }

  @override
  String get notFoundLower => 'نہیں ملا';

  @override
  String get resolverCustom => 'حسب ضرورت';

  @override
  String get customHint => 'ریزالور کا IP پتہ، پھر Enter';

  @override
  String get fasterResolver => 'ایک تیز ریزالور';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best اوسطاً $ms ms میں جواب دیتا ہے۔\nجو آپ استعمال کر رہے ہیں، $current، وہ $status۔\n\nتبدیلی سے موجودہ سیشن دوبارہ کھلتا ہے۔';
  }

  @override
  String get notMeasured => 'ناپا نہیں گیا';

  @override
  String answersIn(int ms) {
    return '$ms ms میں جواب دیتا ہے';
  }

  @override
  String get answersBadly => 'درست جواب نہیں دیتا';

  @override
  String staySame(String name) {
    return '$name پر رہیں';
  }

  @override
  String switchTo(String name) {
    return '$name پر جائیں';
  }

  @override
  String systemNamed(String addr) {
    return 'سسٹم ($addr)';
  }

  @override
  String get noReplyFilter => 'کوئی جواب نہیں (سرنگ فلٹر ہے؟)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % ضائع';
  }

  @override
  String get cardSshAuth => 'ڈیفالٹ SSH توثیق';

  @override
  String get sshAuthNote =>
      'ان میزبانوں کے لیے جو “ڈیفالٹ” پر ہیں (نئے میزبانوں کا انتخاب)۔';

  @override
  String get cardApplication => 'ایپلیکیشن';

  @override
  String get launchAtLogin =>
      'لاگ ان پر شروع کریں (چھپی ہوئی ونڈو، سرنگیں سنتی ہوئی)';

  @override
  String get stayMenuBar => 'ونڈو بند کرنے پر مینو بار میں رہیں';

  @override
  String get stayTray => 'ونڈو بند کرنے پر نوٹیفکیشن ایریا میں رہیں';

  @override
  String get autoReconnect => 'کنکشن کے دوران سیشن ٹوٹے تو خودکار دوبارہ کنکشن';

  @override
  String get notifyOnDrop => 'سرنگ یا سیشن ٹوٹنے پر اطلاع';

  @override
  String get cardAdvanced => 'جدید';

  @override
  String get parallel => 'بیک وقت';

  @override
  String get maxRate => 'زیادہ سے زیادہ درخواستیں/سیکنڈ';

  @override
  String get closeAfter => 'سیشن بند کریں اتنے بعد (بغیر کنکشن کے منٹ)';

  @override
  String get verboseLog => 'تفصیلی لاگ';

  @override
  String get advancedNote =>
      '400 درخواستیں فی سیکنڈ سے اوپر پبلک ریزالور سرور کے پتے کو محدود کر دیتے ہیں۔ انکوڈنگ فوراً لاگو ہوتی ہے (سیشن دوبارہ کھلتا ہے)؛ باقی ترتیبات اگلے سیشن میں۔';

  @override
  String get resolverSystemName => 'سسٹم';

  @override
  String get copiedClipboard => 'کلپ بورڈ میں کاپی ہو گیا';

  @override
  String get resume => 'دوبارہ شروع کریں';

  @override
  String get reconnectPersistTip => 'دوبارہ منسلک ہوں اور سیشن واپس پائیں';

  @override
  String get reconnectTip => 'دوبارہ منسلک ہوں';

  @override
  String detachedTitle(String name) {
    return 'سیشن “$name” الگ ہو گیا';
  }

  @override
  String detachedBody(String host) {
    return 'یہ $host پر چلتا رہتا ہے اور وہیں سے دوبارہ شروع کیا جا سکتا ہے جہاں آپ نے چھوڑا تھا۔';
  }

  @override
  String get resumeSession => 'سیشن دوبارہ شروع کریں';

  @override
  String get statusConnectingDirect => 'براہ راست کنکشن…';

  @override
  String get statusConnectingDns => 'DNS سرنگ کے ذریعے کنکشن…';

  @override
  String get statusViaDirect => 'براہ راست SSH، DNS کے بغیر';

  @override
  String get statusViaDns => 'DNS سرنگ کے ذریعے';

  @override
  String statusFingerprint(String via) {
    return '$via · فنگر پرنٹ کی تصدیق ہو گئی';
  }

  @override
  String statusPersistent(String name) {
    return 'مستقل سیشن “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'گمنام کنکشن $time میں منقطع ہوگا';
  }

  @override
  String get statusEnded => 'سیشن ختم ہو گیا';

  @override
  String statusDetached(String name) {
    return 'سیشن “$name” الگ ہو گیا';
  }

  @override
  String get statusOnServer => 'یہ سرور پر چلتا رہتا ہے';

  @override
  String get statusFailed => 'کنکشن ناکام';

  @override
  String get closeSshTip => 'SSH سیشن بند کریں';

  @override
  String endSessionTitle(String name) {
    return 'سیشن “$name” ختم کریں؟';
  }

  @override
  String endSessionBody(String host) {
    return '$host پر اس سیشن میں چلنے والے پروگرام بند کر دیے جائیں گے۔';
  }

  @override
  String get endSessionNotConnected =>
      'ٹیب منسلک نہیں ہے: اس کے لیے ایک کنکشن دوبارہ کھولا جائے گا (پاس ورڈ یا پاس فریز محفوظ نہ ہو تو پوچھا جائے گا)۔ ناکام ہو تو بھی ٹیب بند ہو جاتا ہے اور سیشن سرور پر رہ سکتا ہے۔';

  @override
  String get endButton => 'ختم کریں';

  @override
  String get detachButton => 'الگ کریں';

  @override
  String get detachTip =>
      'ٹیب رہتا ہے؛ سیشن سرور پر چلتا رہتا ہے اور دوبارہ شروع کیا جا سکے گا';

  @override
  String endTip(String name) {
    return 'سرور پر سیشن “$name” روکتا ہے اور ٹیب بند کرتا ہے';
  }

  @override
  String get allTerminals => 'تمام ٹرمینل';

  @override
  String newTerminalTo(String host) {
    return '$host کے لیے نیا ٹرمینل';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH میزبان میں بھرنا ہے: $fields';
  }

  @override
  String get newTerminal => 'نیا ٹرمینل';

  @override
  String hostIncomplete(String host) {
    return '$host (نامکمل)';
  }

  @override
  String get noHostMenu => 'کوئی میزبان نہیں: “SSH میزبان” میں شامل کریں';

  @override
  String get noSession => 'کوئی SSH سیشن کھلا نہیں';

  @override
  String get chooseHostDirect =>
      'میزبان منتخب کریں: براہ راست SSH کنکشن، DNS سرنگ کے بغیر۔';

  @override
  String get chooseHostDns => 'میزبان منتخب کریں: کنکشن DNS سرنگ سے گزرتا ہے۔';

  @override
  String get manageHosts => 'میزبان کا نظم';

  @override
  String get prevTerminals => 'پچھلے ٹرمینل';

  @override
  String get nextTerminals => 'اگلے ٹرمینل';

  @override
  String get toAdd => 'نامکمل';

  @override
  String sayDetachedHost(String name, String host) {
    return 'سیشن “$name” الگ ہو گیا: یہ $host پر چلتا رہتا ہے اور دوبارہ شروع کیا جا سکتا ہے (دوبارہ شروع کریں بٹن)۔';
  }

  @override
  String sayDetached(String name) {
    return 'سیشن “$name” الگ ہو گیا: یہ سرور پر چلتا رہتا ہے اور دوبارہ شروع کیا جا سکتا ہے (دوبارہ شروع کریں بٹن)۔';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS سرنگ کے ذریعے $host:$port سے منسلک ہو رہا ہے…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH سیشن $seconds سیکنڈ میں قائم ہوا';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'مستقل سیشن “$name” ($tool): کنکشن ٹوٹے تو یہ سرور پر چلتا رہتا ہے اور دوبارہ کنکشن پر بحال ہوگا۔';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit۔ سیشن “$name” سرور پر چلتا رہتا ہے: دوبارہ شروع کریں اسے (ہر بار $seconds سیکنڈ کے لیے) دوبارہ کھولتا ہے، آپ کا ٹوکن یہ حد ہٹا دیتا ہے۔';
  }

  @override
  String sayDisconnected(String name) {
    return 'منقطع ہو گیا۔ سیشن “$name” سرور پر چلتا رہتا ہے اور دوبارہ شروع کیا جا سکتا ہے (دوبارہ شروع کریں بٹن)۔';
  }

  @override
  String get sayConnectionLost => 'کنکشن ٹوٹ گیا';

  @override
  String get sayEnded => 'سیشن ختم ہو گیا۔';

  @override
  String sayAnonLimit(String limit) {
    return '$limit۔ بغیر حد کے کنکشن کے لیے، ترتیبات › VPN-over-DNS اکاؤنٹ میں اپنا ٹوکن درج کریں اور “گمنام موڈ” کا نشان ہٹا دیں۔';
  }

  @override
  String sayFailed(String error) {
    return 'ناکام: $error';
  }

  @override
  String sayJump(String host) {
    return '$host کے ذریعے چھلانگ…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port سے براہ راست کنکشن (DNS سرنگ کے بغیر)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'کلید نہیں ملی: $path';
  }

  @override
  String askPassword(String host) {
    return '$host کا پاس ورڈ';
  }

  @override
  String askPassphrase(String path) {
    return 'کلید $path کا پاس فریز';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'کلید $path پڑھی نہیں جا سکتی: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host کی کلید بدل گئی ہے!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host سے پہلا کنکشن';
  }

  @override
  String get hostKeyChangedBody =>
      'پیش کی گئی کلید محفوظ شدہ کلید سے مختلف ہے۔ یہ حملہ (مداخلت) یا سرور کی دوبارہ انسٹالیشن ہو سکتی ہے۔';

  @override
  String get hostKeyFirstBody =>
      'سرور کی کلید قبول کرنے سے پہلے اس کا فنگر پرنٹ جانچ لیں:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'محفوظ شدہ: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'مقامی فارورڈنگ 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'پورٹ $port کی دور دراز فارورڈنگ سرور نے مسترد کر دی';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'دور دراز فارورڈنگ، سرور کی پورٹ $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'فارورڈنگ $type $listen ممکن نہیں: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries کوششوں کے بعد ہار مان لی۔ سیشن “$name” سرور پر چلتا رہتا ہے اور دوبارہ شروع کیا جا سکتا ہے (دوبارہ شروع کریں بٹن)۔';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay سیکنڈ میں دوبارہ کنکشن (کوشش $n/$total)، سیشن سرور پر چلتا رہتا ہے اور بحال ہوگا…';
  }

  @override
  String sayEnding(String name) {
    return 'سرور پر سیشن “$name” ختم کیا جا رہا ہے…';
  }

  @override
  String sayEndingNew(String name) {
    return 'سرور پر سیشن “$name” ختم کیا جا رہا ہے (نیا کنکشن)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'سرور پر سیشن “$name” ختم کرنے کے لیے ایک کنکشن دوبارہ کھولا جاتا ہے۔';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host پر سیشن “$name” ختم نہیں ہو سکا ($error): ٹیب بند ہے، لیکن یہ سرور پر چلتا رہ سکتا ہے (اس میزبان سے اگلے کنکشن پر یہ الگ شدہ حالت میں دوبارہ نظر آئے گا)۔';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'دوبارہ کنکشن منسوخ ہوا۔ سیشن “$name” سرور پر چلتا رہتا ہے اور دوبارہ شروع کیا جا سکتا ہے (دوبارہ شروع کریں بٹن)۔';
  }

  @override
  String sayResuming(String name) {
    return 'سیشن “$name” دوبارہ شروع ہو رہا ہے…';
  }

  @override
  String get errTooManyJumps => 'بہت زیادہ درمیانی میزبان (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'گمنام موڈ میں، سرور ہر کنکشن کو کھلنے کے $seconds سیکنڈ بعد منقطع کر دیتا ہے';
  }

  @override
  String logServiceError(String error) {
    return 'سروس: $error';
  }

  @override
  String logStarting(int n) {
    return 'آغاز: آغاز پر $n سرنگ/سرنگیں';
  }

  @override
  String logCannotStart(String error) {
    return 'سروس شروع نہیں ہو سکی: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'ترتیبات مسترد: $error';
  }

  @override
  String get logDirectOn =>
      'براہ راست SSH: نئے SSH کنکشن DNS سرنگ کے بغیر سیدھے میزبانوں تک جاتے ہیں';

  @override
  String get logDirectOff => 'DNS پر SSH: نئے SSH کنکشن DNS سرنگ سے گزرتے ہیں';

  @override
  String get logTransportChanged =>
      'ریزالور یا انکوڈنگ بدل گئی: سیشن نئی ترتیب کے ساتھ دوبارہ کھولا جا رہا ہے';

  @override
  String get errLocalPort => 'مقامی پورٹ نہیں کھل سکی';

  @override
  String logProbe(String encoding, String size) {
    return 'جانچ: $encoding $size منتخب';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS سیشن کھل رہا ہے (ریزالور $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'گمنام سیشن $id کھل گیا: صرف ssh، فی کنکشن $seconds سیکنڈ';
  }

  @override
  String logOpened(int id, String ports) {
    return 'سیشن $id کھل گیا، اجازت یافتہ پورٹس: $ports';
  }

  @override
  String get logClosedForChange =>
      'ریزالور یا انکوڈنگ بدلنے کے لیے سیشن بند کیا گیا: دوبارہ کھولا جا رہا ہے';

  @override
  String logSessionFailed(String reason) {
    return 'سیشن ناکام: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'سیشن بند: $reason';
  }

  @override
  String get logAnonEnded =>
      'گمنام سیشن ختم: زیادہ سے زیادہ مدت پوری ہو گئی۔ بغیر حد کے سیشن کے لیے ترتیبات › VPN-over-DNS اکاؤنٹ میں اپنا ٹوکن درج کریں۔';

  @override
  String get notifAnonEndedTitle => 'گمنام سیشن ختم ہو گیا';

  @override
  String get notifAnonEndedBody =>
      'گمنام سیشن کی زیادہ سے زیادہ مدت پوری ہو گئی۔ آپ کے ٹوکن (ترتیبات › VPN-over-DNS اکاؤنٹ) کے ساتھ سیشن کی کوئی حد نہیں۔';

  @override
  String get notifDnsFailed => 'DNS کنکشن ممکن نہیں';

  @override
  String get notifDnsClosed => 'DNS سیشن بند ہو گیا';

  @override
  String get logReconnecting => 'خودکار دوبارہ کنکشن…';

  @override
  String logServerMessage(String text) {
    return 'سرور کا پیغام: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS سرور کا پیغام';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'سرنگ “$name” $bind:$port پر سن رہی ہے → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind پر سننا ممکن نہیں: $error';
  }

  @override
  String get notifTunnelDown => 'سرنگ دستیاب نہیں';

  @override
  String logStream(int stream, String target) {
    return 'اسٹریم $stream $target سے منسلک';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target سے کنکشن سرور نے مسترد کر دیا: $reason';
  }

  @override
  String get notifRefused => 'کنکشن مسترد';

  @override
  String logServiceStopped(String error) {
    return 'سروس بند ہو گئی: $error';
  }

  @override
  String keyExists(String path) {
    return '$path پہلے سے موجود ہے: رکھی گئی (اوور رائٹ نہیں ہوئی)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ناکام ہوا: $error';
  }

  @override
  String keyCreated(String path) {
    return 'کلید بن گئی: $path';
  }

  @override
  String logTray(String error) {
    return 'مینو بار کا آئیکن دستیاب نہیں: $error';
  }

  @override
  String get trayConnectedAnon => '● منسلک · گمنام';

  @override
  String trayConnectedSession(String id) {
    return '● منسلک · سیشن $id';
  }

  @override
  String get trayConnecting => '◌ منسلک ہو رہا ہے…';

  @override
  String get trayIdle => '○ انتظار میں';

  @override
  String trayQuota(String used, String limit) {
    return 'اس ماہ کا ٹریفک: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'کوئی سرنگ نہیں';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name (:$port) — $state';
  }

  @override
  String get trayOpenWindow => 'ونڈو کھولیں';

  @override
  String get trayQuit => 'VPN-over-DNS بند کریں';

  @override
  String get storeWindows => 'کریڈینشل مینیجر';

  @override
  String get storeMac => 'کی چین';

  @override
  String get storeOther => 'سسٹم کی چین';

  @override
  String get persistToolsAuto => 'tmux، screen یا zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
