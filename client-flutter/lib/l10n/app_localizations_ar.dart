// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get tabTerminal => 'الطرفية';

  @override
  String get tabHosts => 'مضيفات SSH';

  @override
  String get tabTunnels => 'الأنفاق';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get tabLog => 'السجل';

  @override
  String get quotaReached => 'بلغت الحصة الشهرية';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get paste => 'لصق';

  @override
  String get copy => 'نسخ';

  @override
  String get close => 'إغلاق';

  @override
  String get ok => 'موافق';

  @override
  String get accept => 'قبول';

  @override
  String get refuse => 'رفض';

  @override
  String get replaceKey => 'استبدال المفتاح';

  @override
  String get none => 'بدون';

  @override
  String get requiredField => 'مطلوب';

  @override
  String get portRange => 'منفذ من 1 إلى 65535';

  @override
  String get add => '+ إضافة';

  @override
  String get forget => 'نسيان';

  @override
  String get port => 'المنفذ';

  @override
  String get legendDown => 'استقبال';

  @override
  String get legendUp => 'إرسال';

  @override
  String get stateConnected => 'متصل';

  @override
  String stateAnonPerConn(int seconds) {
    return 'مجهول · $seconds ث لكل اتصال';
  }

  @override
  String stateAnonCut(String time) {
    return 'مجهول · القطع خلال $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'جلسة $id · $duration';
  }

  @override
  String get stateConnecting => 'جارٍ الاتصال…';

  @override
  String get stateProbing => 'فحص المحلّل';

  @override
  String get stateDirect => 'SSH مباشر';

  @override
  String get stateDirectSub => 'بدون نفق DNS · شبكة موجَّهة';

  @override
  String get stateIdle => 'في وضع الاستعداد';

  @override
  String get stateIdleSub => 'تُفتح الجلسة عند أول اتصال';

  @override
  String get connect => 'اتصال';

  @override
  String get disconnect => 'قطع الاتصال';

  @override
  String get directTipIdle =>
      'عندما تكون الشبكة موجَّهة إلى الإنترنت: تتصل طرفيات SSH الجديدة بالمضيفات مباشرةً دون المرور عبر DNS (أسرع بكثير). أما الأنفاق في تبويب الأنفاق فتمر دائمًا عبر DNS.';

  @override
  String get directTipBusy => 'اقطع جلسة DNS أولًا للانتقال إلى SSH المباشر';

  @override
  String get directLabel => 'SSH مباشر، بدون DNS (شبكة موجَّهة)';

  @override
  String get windowMinute => 'آخر دقيقة';

  @override
  String get windowHour => 'آخر ساعة';

  @override
  String get windowDay => 'آخر يوم';

  @override
  String get windowAll => 'منذ التشغيل';

  @override
  String get metricRtt => 'زمن الذهاب والإياب';

  @override
  String get metricLoss => 'الفقد';

  @override
  String get metricQps => 'طلبات/ث';

  @override
  String get metricInFlight => 'قيد الإرسال';

  @override
  String get metricEncoding => 'الترميز';

  @override
  String get metricResolver => 'المحلّل';

  @override
  String get systemLower => 'النظام';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening في وضع الاستماع · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n اتصال',
      many: '$n اتصالًا',
      few: '$n اتصالات',
      two: 'اتصالان',
      one: 'اتصال واحد',
      zero: 'لا اتصالات',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'لا يوجد نفق في وضع الاستماع';

  @override
  String get listeningLower => 'في وضع الاستماع';

  @override
  String get quotaMonth => 'حركة البيانات هذا الشهر';

  @override
  String get quotaNote =>
      'الاستقبال + الإرسال عبر النفق · يُعاد التصفير في الأول من الشهر';

  @override
  String get gaugeUnit => 'KBIT/S · الاستقبال';

  @override
  String gaugeSemantics(String down, String up) {
    return 'المعدل: $down kbit/s استقبالًا و$up kbit/s إرسالًا';
  }

  @override
  String peakRate(String rate) {
    return 'الذروة $rate kbit/s';
  }

  @override
  String get appStopped => 'التطبيق متوقف';

  @override
  String bytesB(String v) {
    return '$v بايت';
  }

  @override
  String bytesK(String v) {
    return '$v ك.بايت';
  }

  @override
  String bytesM(String v) {
    return '$v م.بايت';
  }

  @override
  String bytesG(String v) {
    return '$v ج.بايت';
  }

  @override
  String durHM(int h, int m) {
    return '$h س $m د';
  }

  @override
  String durM(int m) {
    return '$m د';
  }

  @override
  String durS(int s) {
    return '$s ث';
  }

  @override
  String get encTitle => 'ترميز ردود DNS';

  @override
  String get encIntro =>
      'تنتقل البيانات القادمة من الخادم داخل ردود DNS، ويحدد الترميز الصيغة التي تنتقل بها. عند كل اتصال يجرّب التطبيق الترميزات من الأكثر كفاءة إلى الأكثر تساهلًا، ويحتفظ بأول ترميز يمرّره المحلّل لديك سليمًا.';

  @override
  String get encRowRaw => 'بايتات خام: الأسرع';

  @override
  String get encRowB64 =>
      'base64، إذا كان المحلّل يفسد البايتات غير القابلة للطباعة';

  @override
  String get encRowAaaa => 'عناوين IPv6، إذا كانت ردود TXT مصفّاة';

  @override
  String get encRowA => 'عناوين IPv4: تعمل في كل مكان، الأبطأ';

  @override
  String get encType => 'النوع';

  @override
  String get encThroughputHead => 'معدل النقل. ';

  @override
  String get encThroughputBody =>
      'تعرض الأعمدة البيانات المفيدة في كل ردّ. ومعدل التنزيل متناسب معها تقريبًا: بعدد الطلبات نفسه، يكون txt-raw أسرع بنحو 4.5 مرات من a. أما اتجاه الإرسال (128 بايت لكل طلب) فلا يتأثر بالترميز.';

  @override
  String get enc1232Head => '1232 أو 512. ';

  @override
  String get enc1232Body =>
      'حجم الرد الذي يسمح به المسار إليك: 1232 بايت مع EDNS، و512 بدونه (معدل نقل أقل بنحو ثلاث مرات).';

  @override
  String get encForceHead => 'فرض ترميز ';

  @override
  String get encForceBody =>
      '(الإعدادات › متقدم) لا يفيد إلا إذا كان الاختيار “auto” سيئًا. فالترميز الأكثر طموحًا مما يتحمله المحلّل يسبب فقدًا في البيانات أو انعدام الاتصال تمامًا.';

  @override
  String get encNoSession =>
      'لا توجد جلسة مفتوحة: سيُختار الترميز عند الاتصال التالي.';

  @override
  String get welcome => 'مرحبًا بك في VPN-over-DNS';

  @override
  String get welcomeSub =>
      'تمر اتصالات TCP لديك عبر DNS، حيث يُحجب كل ما عداه.';

  @override
  String get cardAccount => 'بحسابي';

  @override
  String get cardAccountText =>
      'جميع المنافذ المسموح بها لديك، دون حد زمني. أنشئ رمزًا في البوابة ثم الصقه هنا.';

  @override
  String get cardAnon => 'تجربة مجهولة';

  @override
  String get cardAnonText =>
      'بدون حساب: ssh (المنفذ 22) فقط، وتُقطع الجلسة بعد دقيقتين.';

  @override
  String get apiToken => 'رمز API';

  @override
  String get noTokenYet =>
      'ليس لديك رمز بعد؟ سجّل الدخول إلى البوابة https://www.vpnoverdns.com عبر Google.';

  @override
  String get openPortal => 'تسجيل الدخول أو إنشاء حساب';

  @override
  String get tokenRefusedTitle => 'تم رفض الرمز';

  @override
  String get tokenRefused =>
      'لم يعد هذا الرمز صالحًا: فقد حُذف، أو حُذف حسابك. أنشئ رمزًا جديدًا على البوابة ثم احفظه في الإعدادات › حساب VPN-over-DNS، أو انتقل إلى الوضع المجهول.';

  @override
  String get anonInfo =>
      'تفتح التجربة المجهولة جلسة مدتها دقيقتان إلى المنفذ 22 للجهاز الذي تختاره. الحساب المجاني يرفع هذه القيود.';

  @override
  String get pathTest => 'اختبار مسار DNS';

  @override
  String get inProgress => 'قيد التنفيذ…';

  @override
  String testResult(String resolver, int ms) {
    return 'المحلّل $resolver · $ms م.ث';
  }

  @override
  String get noAnswer => 'لا يوجد رد';

  @override
  String get testingText =>
      'بضعة طلبات إلى خادم VPN-over-DNS عبر المحلّل لديك…';

  @override
  String get testOkText => 'يستجيب الخادم عبر المحلّل لديك.';

  @override
  String get testFailText =>
      'المحلّل لديك لا يمرّر طلبات النفق: اختر محلّلًا آخر من الإعدادات.';

  @override
  String get continueButton => 'متابعة';

  @override
  String get tokenInvalid => 'رمز غير صالح: يبدأ بـ vod3_ ويأتي من البوابة';

  @override
  String get permanentTunnels => 'الأنفاق الدائمة';

  @override
  String get tunnelsIntro =>
      'الأنفاق المضبوطة على “عند البدء” تستمع فور تشغيل التطبيق. لا تُفتح جلسة DNS إلا عند أول اتصال محلي، ثم تُغلق بعد بضع دقائق دون أي اتصال.';

  @override
  String get newTunnelButton => '+ نفق جديد';

  @override
  String get noTunnelExample =>
      'لا يوجد نفق. مثال: المنفذ المحلي 2222 إلى mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: حسابك لا يسمح إلا بالمنافذ $ports (سيُرفض المنفذ $port). تُضبط المنافذ في البوابة.';
  }

  @override
  String get colName => 'الاسم';

  @override
  String get colLocal => 'الاستماع المحلي';

  @override
  String get colDest => 'الوجهة';

  @override
  String get colAuto => 'عند البدء';

  @override
  String get colState => 'الحالة';

  @override
  String get colTraffic => 'الحركة';

  @override
  String get stoppedLower => 'متوقف';

  @override
  String get portBusy => 'المنفذ المحلي مشغول';

  @override
  String get errorLower => 'خطأ';

  @override
  String cutSuffix(String time) {
    return ' · القطع خلال $time';
  }

  @override
  String get deleteTunnelTitle => 'حذف النفق؟';

  @override
  String deleteTunnelBody(String name) {
    return 'لن يعود “$name” في وضع الاستماع.';
  }

  @override
  String get newTunnelTitle => 'نفق جديد';

  @override
  String get editTunnelTitle => 'تعديل النفق';

  @override
  String get tunnelNameHint => 'SSH المنزل';

  @override
  String get bindAddress => 'عنوان الاستماع';

  @override
  String get localPort => 'المنفذ المحلي';

  @override
  String get bindHelp =>
      '127.0.0.1: هذا الجهاز فقط؛ 0.0.0.0: الشبكة المحلية كلها.';

  @override
  String get destination => 'الوجهة (اسم أو عنوان)';

  @override
  String get listenAtStart => 'الاستماع عند تشغيل التطبيق';

  @override
  String get nameDestRequired => 'الاسم والوجهة مطلوبان';

  @override
  String get portsBetween => 'منافذ بين 1 و65535';

  @override
  String get copyForSupport => 'نسخ للدعم الفني';

  @override
  String get logCopied => 'تم نسخ السجل';

  @override
  String get searchLabel => 'بحث';

  @override
  String get searchHint => 'الاسم، العنوان…';

  @override
  String get unnamed => '(بدون اسم)';

  @override
  String get unsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get duplicateTip => 'تكرار المضيف (الاسم متبوعًا بـ #1 و#2…)';

  @override
  String get deleteHostTip => 'حذف المضيف';

  @override
  String get newHostButton => '+ مضيف جديد';

  @override
  String importTip(String path) {
    return 'يستورد المضيفات من $path';
  }

  @override
  String importButton(String path) {
    return 'استيراد $path';
  }

  @override
  String emptyHosts(String path) {
    return 'أضف مضيفًا، أو استورد $path.';
  }

  @override
  String get hostBase => 'مضيف';

  @override
  String get deleteHostTitle => 'حذف المضيف؟';

  @override
  String deleteHostBody(String name) {
    return 'سيتم حذف “$name” وأسراره المحفوظة.';
  }

  @override
  String importNotFound(String path) {
    return 'تعذّر العثور على $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم استيراد $n مضيف من $path',
      many: 'تم استيراد $n مضيفًا من $path',
      few: 'تم استيراد $n مضيفات من $path',
      two: 'تم استيراد مضيفين من $path',
      one: 'تم استيراد مضيف واحد من $path',
      zero: 'لم يُستورد أي مضيف من $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'لا';

  @override
  String get persistAuto => 'تلقائي (tmux، وإلا screen، وإلا zellij)';

  @override
  String get persistTitle => 'جلسة دائمة على الخادم';

  @override
  String get sessionName => 'اسم الجلسة';

  @override
  String get persistHelpOff =>
      'مع الجلسة الدائمة، تواصل برامجك العمل على الخادم عند فقدان الاتصال، ويمكن استئناف الجلسة: يعيد التطبيق الاتصال تلقائيًا وتجد شاشتك كما تركتها.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'لكل طرفية متصلة بهذا المضيف جلستها الخاصة على الخادم: “$name-1” و“$name-2”… (أول رقم شاغر)، وتُنشأ إن لم تكن موجودة (لا يُشغَّل أمر البدء إلا عند إنشائها). عند فقدان الاتصال: إعادة اتصال تلقائية بحد أقصى 8 محاولات خلال 4 دقائق. الطرفية المغلقة تترك جلستها على الخادم: تجدها الطرفية التالية. $autoNoteللخروج دون إغلاق الجلسة: افصلها (tmux: Ctrl-b d، screen: Ctrl-a d، zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'يختار الوضع التلقائي أول أداة مثبتة على الخادم؛ وإن لم توجد أي أداة فيُستخدم شل عادي.';

  @override
  String fillIn(String fields) {
    return 'يجب ملء: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'يجب ملء (الإعدادات المحفوظة): $fields';
  }

  @override
  String get openSavedTip =>
      'يفتح الطرفية بالإعدادات المحفوظة؛ وتبقى تعديلاتك في النموذج';

  @override
  String get openWithoutSave => 'فتح طرفية دون حفظ';

  @override
  String get openTerminal => 'فتح طرفية';

  @override
  String get newHostTitle => 'مضيف جديد';

  @override
  String get unsavedBanner => '● تغييرات غير محفوظة';

  @override
  String get cancelChangesTip =>
      'إلغاء التعديلات: يعود النموذج إلى الإعدادات المحفوظة';

  @override
  String fillBeforeSave(String fields) {
    return 'يجب ملء ما يلي قبل الحفظ: $fields';
  }

  @override
  String get displayName => 'الاسم المعروض';

  @override
  String get hostField => 'المضيف (اسم أو عنوان IPv4 / IPv6)';

  @override
  String get userField => 'المستخدم';

  @override
  String get authTitle => 'المصادقة';

  @override
  String get authInherit => 'افتراضي';

  @override
  String get authKey => 'مفتاح SSH';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String authDefaultKeysDir(String dir) {
    return 'مفاتيح $dir';
  }

  @override
  String get privateKey => 'المفتاح الخاص';

  @override
  String passphraseLabel(String store) {
    return 'عبارة المرور (محفوظة في $store؛ فارغ: تُطلب إن كان للمفتاح عبارة مرور)';
  }

  @override
  String passwordLabel(String store) {
    return 'كلمة المرور (محفوظة في $store؛ فارغ: تُطلب عند كل اتصال)';
  }

  @override
  String get noPublicKey => 'لا يوجد مفتاح عام (.pub) بجانبه';

  @override
  String get copyPublicKey => 'نسخ المفتاح العام';

  @override
  String get publicKeyCopied => 'تم نسخ المفتاح العام';

  @override
  String get generateKey => 'إنشاء مفتاح جديد';

  @override
  String inheritText(String value) {
    return 'المصادقة الافتراضية المضبوطة في الإعدادات: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'المفتاح $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'المفاتيح القياسية في $dir (id_ed25519 وid_ecdsa وid_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'يجرّب $path ثم id_ecdsa ثم id_rsa.';
  }

  @override
  String get fingerprintLabel => 'بصمة الخادم:';

  @override
  String get fingerprintNone => 'تُسجَّل عند أول اتصال';

  @override
  String fingerprintSeen(String date) {
    return '· شوهدت في $date';
  }

  @override
  String get forwardsTitle =>
      'عمليات إعادة التوجيه لهذا المضيف (داخل جلسة SSH)';

  @override
  String get forwardsNone =>
      'لا شيء. محلية (-L): منفذ من هذا الجهاز إلى عنوان يراه الخادم؛ بعيدة (-R): منفذ من الخادم إلى هذا الجهاز.';

  @override
  String get startupCommand => 'أمر البدء';

  @override
  String get jumpHost => 'مضيف وسيط (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (بالثواني، 0: بدون)';

  @override
  String get themeAndFont => 'سمة الطرفية وخطها';

  @override
  String get themeNight => 'ليلي';

  @override
  String get themeLight => 'فاتح';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size نقطة';
  }

  @override
  String get fwdLocal => 'محلية -L';

  @override
  String get fwdRemote => 'بعيدة -R';

  @override
  String get portHint => 'المنفذ';

  @override
  String get destHostHint => 'مضيف الوجهة';

  @override
  String get hostOnlyProblem => 'المضيف وحده: يوضع المنفذ في الحقل المجاور';

  @override
  String get removeForward => 'حذف إعادة التوجيه';

  @override
  String get missName => 'الاسم المعروض';

  @override
  String get missHost => 'المضيف';

  @override
  String get missPort => 'منفذ صالح';

  @override
  String get missUser => 'المستخدم';

  @override
  String get missKey => 'المفتاح الخاص';

  @override
  String get missForwards =>
      'عمليات إعادة التوجيه (منافذ من 1 إلى 65535، مضيف الوجهة)';

  @override
  String get cardAccountTitle => 'حساب VPN-over-DNS';

  @override
  String get apiTokenCreated => 'رمز API (أُنشئ في البوابة)';

  @override
  String get saveToken => 'حفظ الرمز';

  @override
  String allowedPorts(String ports) {
    return 'المنافذ المسموح بها: $ports';
  }

  @override
  String get anonymousMode => 'الوضع المجهول (ssh فقط، جلسات مدتها دقيقتان)';

  @override
  String get tokenRemoved => 'تم حذف الرمز';

  @override
  String tokenSaved(String store) {
    return 'تم حفظ الرمز في $store';
  }

  @override
  String get cardResolver => 'محلّل DNS';

  @override
  String get resolverNote => 'المحلّل هو أكثر ما يؤثر في معدل النقل.';

  @override
  String get measuring => 'جارٍ القياس…';

  @override
  String get measureAll => 'قياس الكل';

  @override
  String get enterResolverIp => 'أدخل عنوان IP للمحلّل ثم اضغط Enter';

  @override
  String get invalidIp => 'عنوان IP غير صالح';

  @override
  String resolverUsed(String ip) {
    return 'يُستخدم المحلّل $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'النظام ($addr)';
  }

  @override
  String get notFoundLower => 'غير موجود';

  @override
  String get resolverCustom => 'مخصص';

  @override
  String get customHint => 'عنوان IP للمحلّل ثم Enter';

  @override
  String get fasterResolver => 'محلّل أسرع';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return 'يستجيب $best في المتوسط خلال $ms م.ث.\nأما المحلّل الذي تستخدمه، $current، $status.\n\nيؤدي التغيير إلى إعادة فتح الجلسة الحالية.';
  }

  @override
  String get notMeasured => 'فلم يُقَس';

  @override
  String answersIn(int ms) {
    return 'فيستجيب خلال $ms م.ث';
  }

  @override
  String get answersBadly => 'فلا يستجيب بشكل صحيح';

  @override
  String staySame(String name) {
    return 'البقاء على $name';
  }

  @override
  String switchTo(String name) {
    return 'التحويل إلى $name';
  }

  @override
  String systemNamed(String addr) {
    return 'النظام ($addr)';
  }

  @override
  String get noReplyFilter => 'لا رد (هل النفق مصفّى؟)';

  @override
  String lossSuffix(int loss) {
    return ' · فُقد $loss %';
  }

  @override
  String get cardSshAuth => 'مصادقة SSH الافتراضية';

  @override
  String get sshAuthNote =>
      'تستخدمها المضيفات المضبوطة على “افتراضي” (وهو الخيار للمضيفات الجديدة).';

  @override
  String get cardApplication => 'التطبيق';

  @override
  String get launchAtLogin =>
      'التشغيل عند تسجيل الدخول (نافذة مخفية، والأنفاق في وضع الاستماع)';

  @override
  String get stayMenuBar => 'البقاء في شريط القوائم عند إغلاق النافذة';

  @override
  String get stayTray => 'البقاء في منطقة الإعلام عند إغلاق النافذة';

  @override
  String get autoReconnect =>
      'إعادة الاتصال تلقائيًا إذا انقطعت الجلسة أثناء اتصال';

  @override
  String get notifyOnDrop => 'إشعار عند انقطاع نفق أو الجلسة';

  @override
  String get cardAdvanced => 'متقدم';

  @override
  String get parallel => 'بالتوازي';

  @override
  String get maxRate => 'الحد الأقصى للطلبات/ث';

  @override
  String get closeAfter => 'إغلاق الجلسة بعد (دقائق بدون اتصال)';

  @override
  String get verboseLog => 'سجل مفصّل';

  @override
  String get advancedNote =>
      'فوق 400 طلب في الثانية، تحدّ المحلّلات العامة من عنوان الخادم. يُطبَّق الترميز فورًا (تُعاد فتح الجلسة)، أما بقية الإعدادات ففي الجلسة التالية.';

  @override
  String get resolverSystemName => 'النظام';

  @override
  String get copiedClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get resume => 'استئناف';

  @override
  String get reconnectPersistTip => 'إعادة الاتصال واسترجاع الجلسة';

  @override
  String get reconnectTip => 'إعادة الاتصال';

  @override
  String detachedTitle(String name) {
    return 'الجلسة “$name” مفصولة';
  }

  @override
  String detachedBody(String host) {
    return 'تواصل العمل على $host ويمكن استئنافها من حيث تركتها.';
  }

  @override
  String get resumeSession => 'استئناف الجلسة';

  @override
  String get statusConnectingDirect => 'اتصال مباشر…';

  @override
  String get statusConnectingDns => 'جارٍ الاتصال عبر نفق DNS…';

  @override
  String get statusViaDirect => 'SSH مباشر، بدون DNS';

  @override
  String get statusViaDns => 'عبر نفق DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · تم التحقق من البصمة';
  }

  @override
  String statusPersistent(String name) {
    return 'جلسة دائمة “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'سيُقطع الاتصال المجهول خلال $time';
  }

  @override
  String get statusEnded => 'انتهت الجلسة';

  @override
  String statusDetached(String name) {
    return 'الجلسة “$name” مفصولة';
  }

  @override
  String get statusOnServer => 'تواصل العمل على الخادم';

  @override
  String get statusFailed => 'فشل الاتصال';

  @override
  String get closeSshTip => 'إغلاق جلسة SSH';

  @override
  String endSessionTitle(String name) {
    return 'إنهاء الجلسة “$name”؟';
  }

  @override
  String endSessionBody(String host) {
    return 'ستتوقف البرامج الجارية في هذه الجلسة على $host.';
  }

  @override
  String get endSessionNotConnected =>
      'علامة التبويب غير متصلة: سيُعاد فتح اتصال لهذا الغرض (تُطلب كلمة المرور أو عبارة المرور إن لم تكن محفوظة). إذا فشل ذلك، تُغلق علامة التبويب على أي حال وقد تبقى الجلسة على الخادم.';

  @override
  String get endButton => 'إنهاء';

  @override
  String get detachButton => 'فصل';

  @override
  String get detachTip =>
      'تبقى علامة التبويب؛ وتواصل الجلسة العمل على الخادم ويمكن استئنافها';

  @override
  String endTip(String name) {
    return 'يوقف الجلسة “$name” على الخادم ويغلق علامة التبويب';
  }

  @override
  String get allTerminals => 'كل الطرفيات';

  @override
  String newTerminalTo(String host) {
    return 'طرفية جديدة إلى $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'يجب ملء في مضيفات SSH: $fields';
  }

  @override
  String get newTerminal => 'طرفية جديدة';

  @override
  String hostIncomplete(String host) {
    return '$host (غير مكتمل)';
  }

  @override
  String get noHostMenu => 'لا يوجد مضيف: أضف مضيفات في “مضيفات SSH”';

  @override
  String get noSession => 'لا توجد جلسة SSH مفتوحة';

  @override
  String get chooseHostDirect => 'اختر مضيفًا: اتصال SSH مباشر، بدون نفق DNS.';

  @override
  String get chooseHostDns => 'اختر مضيفًا: يمر الاتصال عبر نفق DNS.';

  @override
  String get manageHosts => 'إدارة المضيفات';

  @override
  String get prevTerminals => 'الطرفيات السابقة';

  @override
  String get nextTerminals => 'الطرفيات التالية';

  @override
  String get toAdd => 'غير مكتمل';

  @override
  String sayDetachedHost(String name, String host) {
    return 'الجلسة “$name” مفصولة: تواصل العمل على $host ويمكن استئنافها (زر استئناف).';
  }

  @override
  String sayDetached(String name) {
    return 'الجلسة “$name” مفصولة: تواصل العمل على الخادم ويمكن استئنافها (زر استئناف).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'جارٍ الاتصال بـ $host:$port عبر نفق DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'تم إنشاء جلسة SSH خلال $seconds ث';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'جلسة دائمة “$name” ($tool): إذا فُقد الاتصال فإنها تواصل العمل على الخادم وتُستأنف عند إعادة الاتصال.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. تواصل الجلسة “$name” العمل على الخادم: زر استئناف يعيد فتحها (لمدة $seconds ث)، ورمزك يزيل هذا الحد.';
  }

  @override
  String sayDisconnected(String name) {
    return 'تم قطع الاتصال. تواصل الجلسة “$name” العمل على الخادم ويمكن استئنافها (زر استئناف).';
  }

  @override
  String get sayConnectionLost => 'فُقد الاتصال';

  @override
  String get sayEnded => 'انتهت الجلسة.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. للحصول على اتصالات بلا حد، أدخل رمزك في الإعدادات › حساب VPN-over-DNS وألغِ تحديد “الوضع المجهول”.';
  }

  @override
  String sayFailed(String error) {
    return 'فشل: $error';
  }

  @override
  String sayJump(String host) {
    return 'العبور عبر $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'اتصال مباشر بـ $host:$port (بدون نفق DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'تعذّر العثور على المفتاح: $path';
  }

  @override
  String askPassword(String host) {
    return 'كلمة مرور $host';
  }

  @override
  String askPassphrase(String path) {
    return 'عبارة مرور المفتاح $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'المفتاح $path غير قابل للقراءة: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'تغيّر مفتاح $host!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'أول اتصال بـ $host';
  }

  @override
  String get hostKeyChangedBody =>
      'يختلف المفتاح المعروض عن المفتاح المسجَّل. قد يكون ذلك هجومًا (اعتراضًا) أو إعادة تثبيت للخادم.';

  @override
  String get hostKeyFirstBody => 'تحقق من بصمة مفتاح الخادم قبل قبولها:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'المسجَّلة: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'إعادة توجيه محلية 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'رفض الخادم إعادة التوجيه البعيدة للمنفذ $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'إعادة توجيه بعيدة للمنفذ $listen من الخادم → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'تعذّرت إعادة التوجيه $type $listen: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: تم التخلي بعد $tries محاولات. تواصل الجلسة “$name” العمل على الخادم ويمكن استئنافها (زر استئناف).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: إعادة الاتصال خلال $delay ث (المحاولة $n/$total)، وتواصل الجلسة العمل على الخادم وستُستأنف…';
  }

  @override
  String sayEnding(String name) {
    return 'إنهاء الجلسة “$name” على الخادم…';
  }

  @override
  String sayEndingNew(String name) {
    return 'إنهاء الجلسة “$name” على الخادم (اتصال جديد)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'لإنهاء الجلسة “$name” على الخادم، يُعاد فتح اتصال.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'تعذّر إنهاء الجلسة “$name” على $host ($error): أُغلقت علامة التبويب، لكن قد تواصل الجلسة العمل على الخادم (ستظهر مفصولة عند الاتصال التالي بهذا المضيف).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'أُلغيت إعادة الاتصال. تواصل الجلسة “$name” العمل على الخادم ويمكن استئنافها (زر استئناف).';
  }

  @override
  String sayResuming(String name) {
    return 'استئناف الجلسة “$name”…';
  }

  @override
  String get errTooManyJumps => 'عدد كبير جدًا من المضيفات الوسيطة (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'في الوضع المجهول، يقطع الخادم كل اتصال بعد $seconds ث من فتحه';
  }

  @override
  String logServiceError(String error) {
    return 'الخدمة: $error';
  }

  @override
  String logStarting(int n) {
    return 'البدء: $n نفق/أنفاق عند البدء';
  }

  @override
  String logCannotStart(String error) {
    return 'تعذّر بدء الخدمة: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'رُفضت الإعدادات: $error';
  }

  @override
  String get logDirectOn =>
      'SSH مباشر: تتجه اتصالات SSH الجديدة إلى المضيفات مباشرةً، بدون نفق DNS';

  @override
  String get logDirectOff => 'SSH عبر DNS: تمر اتصالات SSH الجديدة عبر نفق DNS';

  @override
  String get logTransportChanged =>
      'تغيّر المحلّل أو الترميز: أُعيد فتح الجلسة بالإعداد الجديد';

  @override
  String get errLocalPort => 'تعذّر فتح المنفذ المحلي';

  @override
  String logProbe(String encoding, String size) {
    return 'الفحص: تم اختيار $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'فتح جلسة DNS (المحلّل $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'فُتحت الجلسة المجهولة $id: ssh فقط، $seconds ث لكل اتصال';
  }

  @override
  String logOpened(int id, String ports) {
    return 'فُتحت الجلسة $id، المنافذ المسموح بها: $ports';
  }

  @override
  String get logClosedForChange =>
      'أُغلقت الجلسة لتغيير المحلّل أو الترميز: إعادة الفتح';

  @override
  String logSessionFailed(String reason) {
    return 'فشلت الجلسة: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'أُغلقت الجلسة: $reason';
  }

  @override
  String get logAnonEnded =>
      'انتهت الجلسة المجهولة: بلغت المدة القصوى. أدخل رمزك في الإعدادات › حساب VPN-over-DNS للحصول على جلسات بلا حد.';

  @override
  String get notifAnonEndedTitle => 'انتهت الجلسة المجهولة';

  @override
  String get notifAnonEndedBody =>
      'بلغت الجلسة المجهولة مدتها القصوى. مع رمزك (الإعدادات › حساب VPN-over-DNS) لا حد للجلسات.';

  @override
  String get notifDnsFailed => 'تعذّر اتصال DNS';

  @override
  String get notifDnsClosed => 'أُغلقت جلسة DNS';

  @override
  String get logReconnecting => 'إعادة الاتصال تلقائيًا…';

  @override
  String logServerMessage(String text) {
    return 'رسالة من الخادم: $text';
  }

  @override
  String get notifServerMessage => 'رسالة من خادم VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'النفق “$name” يستمع على $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'تعذّر الاستماع على $bind: $error';
  }

  @override
  String get notifTunnelDown => 'النفق غير متاح';

  @override
  String logStream(int stream, String target) {
    return 'التدفق $stream متصل بـ $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'رفض الخادم الاتصال بـ $target: $reason';
  }

  @override
  String get notifRefused => 'رُفض الاتصال';

  @override
  String logServiceStopped(String error) {
    return 'توقفت الخدمة: $error';
  }

  @override
  String keyExists(String path) {
    return '$path موجود بالفعل: تم الإبقاء عليه (دون استبدال)';
  }

  @override
  String keygenFailed(String error) {
    return 'فشل ssh-keygen: $error';
  }

  @override
  String keyCreated(String path) {
    return 'تم إنشاء المفتاح: $path';
  }

  @override
  String logTray(String error) {
    return 'أيقونة شريط القوائم غير متاحة: $error';
  }

  @override
  String get trayConnectedAnon => '● متصل · مجهول';

  @override
  String trayConnectedSession(String id) {
    return '● متصل · جلسة $id';
  }

  @override
  String get trayConnecting => '◌ جارٍ الاتصال…';

  @override
  String get trayIdle => '○ في وضع الاستعداد';

  @override
  String trayQuota(String used, String limit) {
    return 'حركة البيانات هذا الشهر: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'لا يوجد نفق';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name (:$port) — $state';
  }

  @override
  String get trayOpenWindow => 'فتح النافذة';

  @override
  String get trayQuit => 'إنهاء VPN-over-DNS';

  @override
  String get storeWindows => 'إدارة بيانات الاعتماد';

  @override
  String get storeMac => 'سلسلة المفاتيح';

  @override
  String get storeOther => 'سلسلة مفاتيح النظام';

  @override
  String get persistToolsAuto => 'tmux أو screen أو zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
