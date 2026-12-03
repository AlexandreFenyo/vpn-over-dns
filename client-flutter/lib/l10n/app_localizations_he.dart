// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get tabTerminal => 'מסוף';

  @override
  String get tabHosts => 'מארחי SSH';

  @override
  String get tabTunnels => 'מנהרות';

  @override
  String get tabSettings => 'הגדרות';

  @override
  String get tabLog => 'יומן';

  @override
  String get quotaReached => 'המכסה החודשית מוצתה';

  @override
  String get cancel => 'ביטול';

  @override
  String get save => 'שמירה';

  @override
  String get delete => 'מחיקה';

  @override
  String get edit => 'עריכה';

  @override
  String get paste => 'הדבקה';

  @override
  String get copy => 'העתקה';

  @override
  String get close => 'סגירה';

  @override
  String get ok => 'אישור';

  @override
  String get accept => 'קבלה';

  @override
  String get refuse => 'דחייה';

  @override
  String get replaceKey => 'החלפת המפתח';

  @override
  String get none => 'ללא';

  @override
  String get requiredField => 'שדה חובה';

  @override
  String get portRange => 'יציאה בין 1 ל-65535';

  @override
  String get add => '+ הוספה';

  @override
  String get forget => 'שכחה';

  @override
  String get port => 'יציאה';

  @override
  String get legendDown => 'קליטה';

  @override
  String get legendUp => 'שליחה';

  @override
  String get stateConnected => 'מחובר';

  @override
  String stateAnonPerConn(int seconds) {
    return 'אנונימי · $seconds שניות לכל חיבור';
  }

  @override
  String stateAnonCut(String time) {
    return 'אנונימי · ניתוק בעוד $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'הפעלה $id · $duration';
  }

  @override
  String get stateConnecting => 'מתחבר…';

  @override
  String get stateProbing => 'בדיקת הפותר';

  @override
  String get stateDirect => 'SSH ישיר';

  @override
  String get stateDirectSub => 'ללא מנהרת DNS · רשת מנותבת';

  @override
  String get stateIdle => 'במצב המתנה';

  @override
  String get stateIdleSub => 'ההפעלה נפתחת בחיבור הראשון';

  @override
  String get connect => 'התחברות';

  @override
  String get disconnect => 'התנתקות';

  @override
  String get directTipIdle =>
      'כשהרשת מנותבת לאינטרנט: מסופי SSH חדשים מתחברים ישירות למארחים, בלי לעבור דרך DNS (מהר בהרבה). המנהרות שבלשונית מנהרות עוברות תמיד דרך DNS.';

  @override
  String get directTipBusy =>
      'יש לנתק תחילה את הפעלת ה-DNS כדי לעבור ל-SSH ישיר';

  @override
  String get directLabel => 'SSH ישיר, ללא DNS (רשת מנותבת)';

  @override
  String get windowMinute => 'הדקה האחרונה';

  @override
  String get windowHour => 'השעה האחרונה';

  @override
  String get windowDay => 'היום האחרון';

  @override
  String get windowAll => 'מאז ההפעלה';

  @override
  String get metricRtt => 'הלוך ושוב';

  @override
  String get metricLoss => 'אובדן';

  @override
  String get metricQps => 'בקשות/שנ׳';

  @override
  String get metricInFlight => 'בדרך';

  @override
  String get metricEncoding => 'קידוד';

  @override
  String get metricResolver => 'פותר';

  @override
  String get systemLower => 'מערכת';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening מאזינות · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n חיבורים',
      two: 'שני חיבורים',
      one: 'חיבור אחד',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'אין מנהרה מאזינה';

  @override
  String get listeningLower => 'מאזינה';

  @override
  String get quotaMonth => 'תעבורה החודש';

  @override
  String get quotaNote => 'קליטה + שליחה דרך המנהרה · מתאפסת ב-1 בחודש';

  @override
  String get gaugeUnit => 'KBIT/S · קליטה';

  @override
  String gaugeSemantics(String down, String up) {
    return 'קצב: $down kbit/s בקליטה, $up kbit/s בשליחה';
  }

  @override
  String peakRate(String rate) {
    return 'שיא $rate kbit/s';
  }

  @override
  String get appStopped => 'היישום היה כבוי';

  @override
  String bytesB(String v) {
    return '$v בייט';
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
    return '$h שע׳ $m דק׳';
  }

  @override
  String durM(int m) {
    return '$m דק׳';
  }

  @override
  String durS(int s) {
    return '$s שנ׳';
  }

  @override
  String get encTitle => 'קידוד תשובות DNS';

  @override
  String get encIntro =>
      'הנתונים שיורדים מהשרת עוברים בתשובות DNS. הקידוד קובע באיזו צורה. בכל חיבור היישום מנסה מהיעיל ביותר אל הסלחני ביותר, ושומר את הראשון שהפותר שלכם מעביר שלם.';

  @override
  String get encRowRaw => 'בייטים גולמיים: המהיר ביותר';

  @override
  String get encRowB64 => 'base64, אם הפותר פוגע בבייטים שאינם ניתנים להדפסה';

  @override
  String get encRowAaaa => 'כתובות IPv6, אם תשובות TXT מסוננות';

  @override
  String get encRowA => 'כתובות IPv4: עובד בכל מקום, האיטי ביותר';

  @override
  String get encType => 'סוג';

  @override
  String get encThroughputHead => 'קצב העברה. ';

  @override
  String get encThroughputBody =>
      'העמודות מציגות את הנתונים השימושיים בכל תשובה. קצב ההורדה פרופורציונלי להן בקירוב: באותו מספר בקשות, txt-raw מהיר פי 4.5 בערך מ-a. כיוון השליחה (128 בייט לבקשה) אינו תלוי בקידוד.';

  @override
  String get enc1232Head => '1232 או 512. ';

  @override
  String get enc1232Body =>
      'גודל התשובה שהנתיב אליכם מעביר: 1232 בייט עם EDNS, אחרת 512 (כשליש מקצב ההעברה).';

  @override
  String get encForceHead => 'אילוץ קידוד ';

  @override
  String get encForceBody =>
      '(הגדרות › מתקדם) שימושי רק אם “auto” בוחר לא טוב. קידוד שאפתני מדי עבור הפותר גורם לאובדן נתונים, או לחוסר חיבור לגמרי.';

  @override
  String get encNoSession => 'אין הפעלה פתוחה: הקידוד ייבחר בחיבור הבא.';

  @override
  String get welcome => 'ברוכים הבאים ל-VPN-over-DNS';

  @override
  String get welcomeSub =>
      'חיבורי ה-TCP שלכם עוברים דרך DNS, במקום שבו כל השאר חסום.';

  @override
  String get cardAccount => 'עם החשבון שלי';

  @override
  String get cardAccountText =>
      'כל היציאות המותרות לכם, ללא הגבלת זמן. צרו אסימון בפורטל והדביקו אותו כאן.';

  @override
  String get cardAnon => 'ניסיון אנונימי';

  @override
  String get cardAnonText =>
      'ללא חשבון: ssh (יציאה 22) בלבד, וההפעלה מנותקת אחרי 2 דקות.';

  @override
  String get apiToken => 'אסימון API';

  @override
  String get noTokenYet =>
      'עדיין אין אסימון? היכנסו לפורטל https://www.vpnoverdns.com עם Google.';

  @override
  String get openPortal => 'התחברות או יצירת חשבון';

  @override
  String get tokenRefusedTitle => 'האסימון נדחה';

  @override
  String get tokenRefused =>
      'האסימון הזה אינו תקף עוד: הוא נמחק, או שהחשבון שלך נמחק. צרו אסימון חדש בפורטל ושמרו אותו בהגדרות › חשבון VPN-over-DNS, או עברו למצב אנונימי.';

  @override
  String get anonInfo =>
      'הניסיון האנונימי פותח הפעלה של 2 דקות ליציאה 22 של המחשב לפי בחירתכם. חשבון חינמי מסיר את ההגבלות.';

  @override
  String get pathTest => 'בדיקת נתיב DNS';

  @override
  String get inProgress => 'מתבצע…';

  @override
  String testResult(String resolver, int ms) {
    return 'פותר $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'אין תשובה';

  @override
  String get testingText => 'כמה בקשות לשרת VPN-over-DNS דרך הפותר שלכם…';

  @override
  String get testOkText => 'השרת משיב דרך הפותר שלכם.';

  @override
  String get testFailText =>
      'הפותר שלכם אינו מעביר את בקשות המנהרה: בחרו פותר אחר בהגדרות.';

  @override
  String get continueButton => 'המשך';

  @override
  String get tokenInvalid => 'אסימון לא תקין: הוא מתחיל ב-vod3_ ומגיע מהפורטל';

  @override
  String get permanentTunnels => 'מנהרות קבועות';

  @override
  String get tunnelsIntro =>
      'מנהרות “בהפעלה” מאזינות מרגע הפעלת היישום. הפעלת ה-DNS נפתחת רק בחיבור המקומי הראשון, ונסגרת אחרי כמה דקות ללא חיבור.';

  @override
  String get newTunnelButton => '+ מנהרה חדשה';

  @override
  String get noTunnelExample =>
      'אין מנהרות. דוגמה: יציאה מקומית 2222 אל mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: החשבון שלכם מתיר רק את היציאות $ports (היציאה $port תידחה). היציאות נקבעות בפורטל.';
  }

  @override
  String get colName => 'שם';

  @override
  String get colLocal => 'האזנה מקומית';

  @override
  String get colDest => 'יעד';

  @override
  String get colAuto => 'בהפעלה';

  @override
  String get colState => 'מצב';

  @override
  String get colTraffic => 'תעבורה';

  @override
  String get stoppedLower => 'עצורה';

  @override
  String get portBusy => 'היציאה המקומית תפוסה';

  @override
  String get errorLower => 'שגיאה';

  @override
  String cutSuffix(String time) {
    return ' · ניתוק בעוד $time';
  }

  @override
  String get deleteTunnelTitle => 'למחוק את המנהרה?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” לא תאזין עוד.';
  }

  @override
  String get newTunnelTitle => 'מנהרה חדשה';

  @override
  String get editTunnelTitle => 'עריכת מנהרה';

  @override
  String get tunnelNameHint => 'SSH הביתי';

  @override
  String get bindAddress => 'כתובת האזנה';

  @override
  String get localPort => 'יציאה מקומית';

  @override
  String get bindHelp => '127.0.0.1: המחשב הזה בלבד; 0.0.0.0: כל הרשת המקומית.';

  @override
  String get destination => 'יעד (שם או כתובת)';

  @override
  String get listenAtStart => 'להאזין בהפעלת היישום';

  @override
  String get nameDestRequired => 'שם ויעד הם שדות חובה';

  @override
  String get portsBetween => 'יציאות בין 1 ל-65535';

  @override
  String get copyForSupport => 'העתקה עבור התמיכה';

  @override
  String get logCopied => 'היומן הועתק';

  @override
  String get searchLabel => 'חיפוש';

  @override
  String get searchHint => 'שם, כתובת…';

  @override
  String get unnamed => '(ללא שם)';

  @override
  String get unsavedChanges => 'שינויים שלא נשמרו';

  @override
  String get duplicateTip => 'שכפול המארח (השם ואחריו #1, #2…)';

  @override
  String get deleteHostTip => 'מחיקת המארח';

  @override
  String get newHostButton => '+ מארח חדש';

  @override
  String importTip(String path) {
    return 'מייבא את המארחים מ-$path';
  }

  @override
  String importButton(String path) {
    return 'ייבוא $path';
  }

  @override
  String emptyHosts(String path) {
    return 'הוסיפו מארח, או ייבאו את $path שלכם.';
  }

  @override
  String get hostBase => 'מארח';

  @override
  String get deleteHostTitle => 'למחוק את המארח?';

  @override
  String deleteHostBody(String name) {
    return '“$name” והסודות השמורים שלו יימחקו.';
  }

  @override
  String importNotFound(String path) {
    return '$path לא נמצא';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'יובאו $n מארחים מ-$path',
      two: 'יובאו שני מארחים מ-$path',
      one: 'יובא מארח אחד מ-$path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'לא';

  @override
  String get persistAuto => 'אוטומטי (tmux, אחרת screen, אחרת zellij)';

  @override
  String get persistTitle => 'הפעלה מתמשכת בשרת';

  @override
  String get sessionName => 'שם ההפעלה';

  @override
  String get persistHelpOff =>
      'עם הפעלה מתמשכת, התוכניות שלכם ממשיכות לרוץ בשרת כשהחיבור אובד, וניתן לחדש את ההפעלה: היישום מתחבר מחדש מעצמו ואתם מוצאים את המסך שלכם.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'לכל מסוף אל המארח הזה יש הפעלה משלו בשרת: “$name-1”, “$name-2”… (המספר הפנוי הראשון), והיא נוצרת אם אינה קיימת (פקודת ההפעלה רצה רק ביצירתה). חיבור שאבד: חיבור מחדש אוטומטי, עד 8 ניסיונות במשך 4 דקות. מסוף שנסגר משאיר את ההפעלה שלו בשרת: המסוף הבא מוצא אותה. $autoNoteכדי לצאת בלי לסגור את ההפעלה: נתקו אותה (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'במצב אוטומטי נבחר הכלי הראשון שמותקן בשרת; אם אין כלי כזה, מתקבל מעטפת רגילה.';

  @override
  String fillIn(String fields) {
    return 'יש למלא: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'יש למלא (הגדרות שמורות): $fields';
  }

  @override
  String get openSavedTip =>
      'פותח את המסוף עם ההגדרות השמורות; השינויים שלכם נשארים בטופס';

  @override
  String get openWithoutSave => 'פתיחת מסוף בלי לשמור';

  @override
  String get openTerminal => 'פתיחת מסוף';

  @override
  String get newHostTitle => 'מארח חדש';

  @override
  String get unsavedBanner => '● שינויים שלא נשמרו';

  @override
  String get cancelChangesTip => 'ביטול השינויים: הטופס חוזר להגדרות השמורות';

  @override
  String fillBeforeSave(String fields) {
    return 'יש למלא לפני השמירה: $fields';
  }

  @override
  String get displayName => 'שם תצוגה';

  @override
  String get hostField => 'מארח (שם או כתובת IPv4 / IPv6)';

  @override
  String get userField => 'משתמש';

  @override
  String get authTitle => 'אימות';

  @override
  String get authInherit => 'ברירת מחדל';

  @override
  String get authKey => 'מפתח SSH';

  @override
  String get authPassword => 'סיסמה';

  @override
  String authDefaultKeysDir(String dir) {
    return 'מפתחות של $dir';
  }

  @override
  String get privateKey => 'מפתח פרטי';

  @override
  String passphraseLabel(String store) {
    return 'ביטוי סיסמה (נשמר ב$store; ריק: יתבקש אם יש למפתח)';
  }

  @override
  String passwordLabel(String store) {
    return 'סיסמה (נשמרת ב$store; ריק: תתבקש בכל חיבור)';
  }

  @override
  String get noPublicKey => 'אין מפתח ציבורי (.pub) לצדו';

  @override
  String get copyPublicKey => 'העתקת המפתח הציבורי';

  @override
  String get publicKeyCopied => 'המפתח הציבורי הועתק';

  @override
  String get generateKey => 'יצירת מפתח חדש';

  @override
  String inheritText(String value) {
    return 'אימות ברירת המחדל, כפי שנקבע בהגדרות: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'מפתח $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'מפתחות רגילים של $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'מנסה את $path, אחר כך id_ecdsa ואחר כך id_rsa.';
  }

  @override
  String get fingerprintLabel => 'טביעת האצבע של השרת:';

  @override
  String get fingerprintNone => 'תישמר בחיבור הראשון';

  @override
  String fingerprintSeen(String date) {
    return '· נראתה ב-$date';
  }

  @override
  String get forwardsTitle => 'העברות של המארח הזה (בתוך הפעלת SSH)';

  @override
  String get forwardsNone =>
      'אין. מקומית (-L): יציאה של המחשב הזה אל כתובת שנראית מהשרת; מרוחקת (-R): יציאה של השרת אל המחשב הזה.';

  @override
  String get startupCommand => 'פקודת הפעלה';

  @override
  String get jumpHost => 'מארח ביניים (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (בשניות, 0: ללא)';

  @override
  String get themeAndFont => 'ערכת נושא וגופן של המסוף';

  @override
  String get themeNight => 'לילה';

  @override
  String get themeLight => 'בהיר';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size נק׳';
  }

  @override
  String get fwdLocal => 'מקומית -L';

  @override
  String get fwdRemote => 'מרוחקת -R';

  @override
  String get portHint => 'יציאה';

  @override
  String get destHostHint => 'מארח יעד';

  @override
  String get hostOnlyProblem => 'המארח בלבד: היציאה נכנסת לשדה שמשמאל';

  @override
  String get removeForward => 'הסרת ההעברה';

  @override
  String get missName => 'שם התצוגה';

  @override
  String get missHost => 'המארח';

  @override
  String get missPort => 'יציאה תקינה';

  @override
  String get missUser => 'המשתמש';

  @override
  String get missKey => 'המפתח הפרטי';

  @override
  String get missForwards => 'ההעברות (יציאות בין 1 ל-65535, מארח יעד)';

  @override
  String get cardAccountTitle => 'חשבון VPN-over-DNS';

  @override
  String get apiTokenCreated => 'אסימון API (נוצר בפורטל)';

  @override
  String get saveToken => 'שמירת האסימון';

  @override
  String allowedPorts(String ports) {
    return 'יציאות מותרות: $ports';
  }

  @override
  String get anonymousMode => 'מצב אנונימי (ssh בלבד, הפעלות של 2 דקות)';

  @override
  String get tokenRemoved => 'האסימון הוסר';

  @override
  String tokenSaved(String store) {
    return 'האסימון נשמר ב$store';
  }

  @override
  String get cardResolver => 'פותר DNS';

  @override
  String get resolverNote => 'הפותר משפיע יותר מכול על קצב ההעברה.';

  @override
  String get measuring => 'מודד…';

  @override
  String get measureAll => 'מדידת הכול';

  @override
  String get enterResolverIp => 'הזינו את כתובת ה-IP של הפותר ולחצו Enter';

  @override
  String get invalidIp => 'כתובת IP לא תקינה';

  @override
  String resolverUsed(String ip) {
    return 'הפותר $ip בשימוש';
  }

  @override
  String resolverSystem(String addr) {
    return 'מערכת ($addr)';
  }

  @override
  String get notFoundLower => 'לא נמצא';

  @override
  String get resolverCustom => 'מותאם אישית';

  @override
  String get customHint => 'כתובת IP של הפותר, ואז Enter';

  @override
  String get fasterResolver => 'פותר מהיר יותר';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best משיב בממוצע תוך $ms ms.\nהפותר שבו אתם משתמשים, $current, $status.\n\nהחלפה פותחת מחדש את ההפעלה הנוכחית.';
  }

  @override
  String get notMeasured => 'לא נמדד';

  @override
  String answersIn(int ms) {
    return 'משיב תוך $ms ms';
  }

  @override
  String get answersBadly => 'אינו משיב כראוי';

  @override
  String staySame(String name) {
    return 'להישאר ב-$name';
  }

  @override
  String switchTo(String name) {
    return 'לעבור ל-$name';
  }

  @override
  String systemNamed(String addr) {
    return 'מערכת ($addr)';
  }

  @override
  String get noReplyFilter => 'אין תשובה (המנהרה מסוננת?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % אבדו';
  }

  @override
  String get cardSshAuth => 'אימות SSH ברירת מחדל';

  @override
  String get sshAuthNote =>
      'משמש מארחים שנקבעו ל“ברירת מחדל” (הבחירה במארחים חדשים).';

  @override
  String get cardApplication => 'יישום';

  @override
  String get launchAtLogin =>
      'הפעלה בכניסה למערכת (חלון מוסתר, מנהרות מאזינות)';

  @override
  String get stayMenuBar => 'להישאר בשורת התפריטים בסגירת החלון';

  @override
  String get stayTray => 'להישאר באזור ההודעות בסגירת החלון';

  @override
  String get autoReconnect => 'חיבור מחדש אוטומטי אם ההפעלה נופלת בזמן חיבור';

  @override
  String get notifyOnDrop => 'התראה כשמנהרה או ההפעלה נופלות';

  @override
  String get cardAdvanced => 'מתקדם';

  @override
  String get parallel => 'במקביל';

  @override
  String get maxRate => 'מקסימום בקשות/שנ׳';

  @override
  String get closeAfter => 'סגירת ההפעלה אחרי (דקות ללא חיבור)';

  @override
  String get verboseLog => 'יומן מפורט';

  @override
  String get advancedNote =>
      'מעל 400 בקשות בשנייה, פותרים ציבוריים מגבילים את כתובת השרת. הקידוד חל מיד (ההפעלה נפתחת מחדש); שאר ההגדרות חלות בהפעלה הבאה.';

  @override
  String get resolverSystemName => 'מערכת';

  @override
  String get copiedClipboard => 'הועתק ללוח';

  @override
  String get resume => 'חידוש';

  @override
  String get reconnectPersistTip => 'להתחבר מחדש ולמצוא את ההפעלה';

  @override
  String get reconnectTip => 'התחברות מחדש';

  @override
  String detachedTitle(String name) {
    return 'ההפעלה “$name” מנותקת';
  }

  @override
  String detachedBody(String host) {
    return 'היא ממשיכה לרוץ ב-$host וניתן לחדש אותה מהמקום שבו עצרתם.';
  }

  @override
  String get resumeSession => 'חידוש ההפעלה';

  @override
  String get statusConnectingDirect => 'חיבור ישיר…';

  @override
  String get statusConnectingDns => 'מתחבר דרך מנהרת DNS…';

  @override
  String get statusViaDirect => 'SSH ישיר, ללא DNS';

  @override
  String get statusViaDns => 'דרך מנהרת DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · טביעת האצבע אומתה';
  }

  @override
  String statusPersistent(String name) {
    return 'הפעלה מתמשכת “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'החיבור האנונימי ינותק בעוד $time';
  }

  @override
  String get statusEnded => 'ההפעלה הסתיימה';

  @override
  String statusDetached(String name) {
    return 'ההפעלה “$name” מנותקת';
  }

  @override
  String get statusOnServer => 'היא ממשיכה לרוץ בשרת';

  @override
  String get statusFailed => 'החיבור נכשל';

  @override
  String get closeSshTip => 'סגירת הפעלת SSH';

  @override
  String endSessionTitle(String name) {
    return 'לסיים את ההפעלה “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'התוכניות שרצות בהפעלה זו ב-$host ייעצרו.';
  }

  @override
  String get endSessionNotConnected =>
      'הלשונית אינה מחוברת: ייפתח חיבור מחדש לשם כך (תתבקש סיסמה או ביטוי סיסמה אם אינם שמורים). אם הוא ייכשל, הלשונית תיסגר בכל זאת וההפעלה עשויה להישאר בשרת.';

  @override
  String get endButton => 'סיום';

  @override
  String get detachButton => 'ניתוק';

  @override
  String get detachTip =>
      'הלשונית נשארת; ההפעלה ממשיכה לרוץ בשרת וניתן יהיה לחדש אותה';

  @override
  String endTip(String name) {
    return 'עוצר את ההפעלה “$name” בשרת וסוגר את הלשונית';
  }

  @override
  String get allTerminals => 'כל המסופים';

  @override
  String newTerminalTo(String host) {
    return 'מסוף חדש אל $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'יש למלא במארחי SSH: $fields';
  }

  @override
  String get newTerminal => 'מסוף חדש';

  @override
  String hostIncomplete(String host) {
    return '$host (להשלמה)';
  }

  @override
  String get noHostMenu => 'אין מארחים: הוסיפו ב“מארחי SSH”';

  @override
  String get noSession => 'אין הפעלת SSH פתוחה';

  @override
  String get chooseHostDirect => 'בחרו מארח: חיבור SSH ישיר, בלי מנהרת DNS.';

  @override
  String get chooseHostDns => 'בחרו מארח: החיבור עובר דרך מנהרת DNS.';

  @override
  String get manageHosts => 'ניהול מארחים';

  @override
  String get prevTerminals => 'המסופים הקודמים';

  @override
  String get nextTerminals => 'המסופים הבאים';

  @override
  String get toAdd => 'להשלמה';

  @override
  String sayDetachedHost(String name, String host) {
    return 'ההפעלה “$name” מנותקת: היא ממשיכה לרוץ ב-$host וניתן לחדש אותה (כפתור חידוש).';
  }

  @override
  String sayDetached(String name) {
    return 'ההפעלה “$name” מנותקת: היא ממשיכה לרוץ בשרת וניתן לחדש אותה (כפתור חידוש).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'מתחבר אל $host:$port דרך מנהרת DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'הפעלת SSH נוצרה תוך $seconds שניות';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'הפעלה מתמשכת “$name” ($tool): אם החיבור אובד, היא ממשיכה לרוץ בשרת ותחודש בחיבור מחדש.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. ההפעלה “$name” ממשיכה לרוץ בשרת: חידוש פותח אותה מחדש (ל-$seconds שניות), והאסימון שלכם מסיר את ההגבלה.';
  }

  @override
  String sayDisconnected(String name) {
    return 'מנותק. ההפעלה “$name” ממשיכה לרוץ בשרת וניתן לחדש אותה (כפתור חידוש).';
  }

  @override
  String get sayConnectionLost => 'החיבור אבד';

  @override
  String get sayEnded => 'ההפעלה הסתיימה.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. לחיבורים ללא הגבלה, הזינו את האסימון שלכם בהגדרות › חשבון VPN-over-DNS ובטלו את הסימון של “מצב אנונימי”.';
  }

  @override
  String sayFailed(String error) {
    return 'נכשל: $error';
  }

  @override
  String sayJump(String host) {
    return 'מעבר דרך $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'חיבור ישיר אל $host:$port (בלי מנהרת DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'המפתח לא נמצא: $path';
  }

  @override
  String askPassword(String host) {
    return 'סיסמה של $host';
  }

  @override
  String askPassphrase(String path) {
    return 'ביטוי הסיסמה של המפתח $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'המפתח $path אינו קריא: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'המפתח של $host השתנה!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'חיבור ראשון אל $host';
  }

  @override
  String get hostKeyChangedBody =>
      'המפתח שהוצג שונה מזה ששמור. ייתכן שזו התקפה (יירוט) או התקנה מחדש של השרת.';

  @override
  String get hostKeyFirstBody =>
      'ודאו את טביעת האצבע של מפתח השרת לפני שתקבלו אותו:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'שמורה: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'העברה מקומית 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'ההעברה המרוחקת של היציאה $port נדחתה על ידי השרת';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'העברה מרוחקת של יציאה $listen בשרת → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'ההעברה $type $listen נכשלה: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: ויתור אחרי $tries ניסיונות. ההפעלה “$name” ממשיכה לרוץ בשרת וניתן לחדש אותה (כפתור חידוש).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: חיבור מחדש בעוד $delay שניות (ניסיון $n/$total), ההפעלה ממשיכה לרוץ בשרת ותחודש…';
  }

  @override
  String sayEnding(String name) {
    return 'מסיים את ההפעלה “$name” בשרת…';
  }

  @override
  String sayEndingNew(String name) {
    return 'מסיים את ההפעלה “$name” בשרת (חיבור חדש)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'כדי לסיים את ההפעלה “$name” בשרת, נפתח חיבור מחדש.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'לא ניתן היה לסיים את ההפעלה “$name” ב-$host ($error): הלשונית נסגרה, אך ההפעלה עשויה להמשיך לרוץ בשרת (היא תופיע מנותקת בחיבור הבא אל המארח הזה).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'החיבור מחדש בוטל. ההפעלה “$name” ממשיכה לרוץ בשרת וניתן לחדש אותה (כפתור חידוש).';
  }

  @override
  String sayResuming(String name) {
    return 'מחדש את ההפעלה “$name”…';
  }

  @override
  String get errTooManyJumps => 'יותר מדי מארחי ביניים (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'במצב אנונימי, כל חיבור מנותק על ידי השרת $seconds שניות אחרי פתיחתו';
  }

  @override
  String logServiceError(String error) {
    return 'שירות: $error';
  }

  @override
  String logStarting(int n) {
    return 'הפעלה: $n מנהרות בהפעלה';
  }

  @override
  String logCannotStart(String error) {
    return 'לא ניתן להפעיל את השירות: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'ההגדרות נדחו: $error';
  }

  @override
  String get logDirectOn =>
      'SSH ישיר: חיבורי SSH חדשים פונים ישירות למארחים, בלי מנהרת DNS';

  @override
  String get logDirectOff =>
      'SSH דרך DNS: חיבורי SSH חדשים עוברים דרך מנהרת DNS';

  @override
  String get logTransportChanged =>
      'הפותר או הקידוד השתנו: ההפעלה נפתחת מחדש עם ההגדרה החדשה';

  @override
  String get errLocalPort => 'לא ניתן היה לפתוח את היציאה המקומית';

  @override
  String logProbe(String encoding, String size) {
    return 'בדיקה: נבחר $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'פותח את הפעלת ה-DNS (פותר $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'הפעלה אנונימית $id נפתחה: ssh בלבד, $seconds שניות לכל חיבור';
  }

  @override
  String logOpened(int id, String ports) {
    return 'הפעלה $id נפתחה, יציאות מותרות: $ports';
  }

  @override
  String get logClosedForChange =>
      'ההפעלה נסגרה כדי להחליף פותר או קידוד: נפתחת מחדש';

  @override
  String logSessionFailed(String reason) {
    return 'ההפעלה נכשלה: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'ההפעלה נסגרה: $reason';
  }

  @override
  String get logAnonEnded =>
      'ההפעלה האנונימית הסתיימה: הגעה למשך המרבי. הזינו את האסימון שלכם בהגדרות › חשבון VPN-over-DNS להפעלות ללא הגבלה.';

  @override
  String get notifAnonEndedTitle => 'ההפעלה האנונימית הסתיימה';

  @override
  String get notifAnonEndedBody =>
      'ההפעלה האנונימית הגיעה למשך המרבי. עם האסימון שלכם (הגדרות › חשבון VPN-over-DNS) אין הגבלה על ההפעלות.';

  @override
  String get notifDnsFailed => 'חיבור DNS נכשל';

  @override
  String get notifDnsClosed => 'הפעלת DNS נסגרה';

  @override
  String get logReconnecting => 'חיבור מחדש אוטומטי…';

  @override
  String logServerMessage(String text) {
    return 'הודעה מהשרת: $text';
  }

  @override
  String get notifServerMessage => 'הודעה משרת VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'המנהרה “$name” מאזינה ב-$bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'לא ניתן להאזין ב-$bind: $error';
  }

  @override
  String get notifTunnelDown => 'המנהרה אינה זמינה';

  @override
  String logStream(int stream, String target) {
    return 'זרם $stream מחובר אל $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'החיבור אל $target נדחה על ידי השרת: $reason';
  }

  @override
  String get notifRefused => 'החיבור נדחה';

  @override
  String logServiceStopped(String error) {
    return 'השירות נעצר: $error';
  }

  @override
  String keyExists(String path) {
    return '$path כבר קיים: נשמר (לא נדרס)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen נכשל: $error';
  }

  @override
  String keyCreated(String path) {
    return 'המפתח נוצר: $path';
  }

  @override
  String logTray(String error) {
    return 'סמל שורת התפריטים אינו זמין: $error';
  }

  @override
  String get trayConnectedAnon => '● מחובר · אנונימי';

  @override
  String trayConnectedSession(String id) {
    return '● מחובר · הפעלה $id';
  }

  @override
  String get trayConnecting => '◌ מתחבר…';

  @override
  String get trayIdle => '○ במצב המתנה';

  @override
  String trayQuota(String used, String limit) {
    return 'תעבורה החודש: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'אין מנהרות';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name (:$port) — $state';
  }

  @override
  String get trayOpenWindow => 'פתיחת החלון';

  @override
  String get trayQuit => 'יציאה מ-VPN-over-DNS';

  @override
  String get storeWindows => 'מנהל האישורים';

  @override
  String get storeMac => 'מחזיקת מפתחות';

  @override
  String get storeOther => 'מחזיקת המפתחות של המערכת';

  @override
  String get persistToolsAuto => 'tmux, screen או zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
