// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get tabTerminal => 'เทอร์มินัล';

  @override
  String get tabHosts => 'โฮสต์ SSH';

  @override
  String get tabTunnels => 'อุโมงค์';

  @override
  String get tabSettings => 'การตั้งค่า';

  @override
  String get tabLog => 'บันทึก';

  @override
  String get quotaReached => 'ใช้ครบโควตาของเดือนแล้ว';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get delete => 'ลบ';

  @override
  String get edit => 'แก้ไข';

  @override
  String get paste => 'วาง';

  @override
  String get copy => 'คัดลอก';

  @override
  String get close => 'ปิด';

  @override
  String get ok => 'ตกลง';

  @override
  String get accept => 'ยอมรับ';

  @override
  String get refuse => 'ปฏิเสธ';

  @override
  String get replaceKey => 'แทนที่คีย์';

  @override
  String get none => 'ไม่มี';

  @override
  String get requiredField => 'จำเป็นต้องกรอก';

  @override
  String get portRange => 'พอร์ตตั้งแต่ 1 ถึง 65535';

  @override
  String get add => '+ เพิ่ม';

  @override
  String get forget => 'ลืม';

  @override
  String get port => 'พอร์ต';

  @override
  String get legendDown => 'รับ';

  @override
  String get legendUp => 'ส่ง';

  @override
  String get stateConnected => 'เชื่อมต่อแล้ว';

  @override
  String stateAnonPerConn(int seconds) {
    return 'ไม่ระบุตัวตน · $seconds วินาทีต่อการเชื่อมต่อ';
  }

  @override
  String stateAnonCut(String time) {
    return 'ไม่ระบุตัวตน · ตัดการเชื่อมต่อใน $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'เซสชัน $id · $duration';
  }

  @override
  String get stateConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get stateProbing => 'กำลังตรวจสอบรีโซลเวอร์';

  @override
  String get stateDirect => 'SSH โดยตรง';

  @override
  String get stateDirectSub =>
      'ไม่ใช้อุโมงค์ DNS · เครือข่ายที่มีการกำหนดเส้นทาง';

  @override
  String get stateIdle => 'สแตนด์บาย';

  @override
  String get stateIdleSub => 'เปิดเซสชันเมื่อมีการเชื่อมต่อครั้งแรก';

  @override
  String get connect => 'เชื่อมต่อ';

  @override
  String get disconnect => 'ตัดการเชื่อมต่อ';

  @override
  String get directTipIdle =>
      'เมื่อเครือข่ายเชื่อมต่ออินเทอร์เน็ตได้โดยตรง เทอร์มินัล SSH ใหม่จะเชื่อมต่อกับโฮสต์โดยตรงโดยไม่ผ่าน DNS (เร็วกว่ามาก) ส่วนอุโมงค์ในแท็บอุโมงค์ยังคงผ่าน DNS เสมอ';

  @override
  String get directTipBusy =>
      'ตัดการเชื่อมต่อเซสชัน DNS ก่อน เพื่อเปลี่ยนไปใช้ SSH โดยตรง';

  @override
  String get directLabel =>
      'SSH โดยตรง ไม่ผ่าน DNS (เครือข่ายที่มีการกำหนดเส้นทาง)';

  @override
  String get windowMinute => '1 นาทีที่ผ่านมา';

  @override
  String get windowHour => '1 ชั่วโมงที่ผ่านมา';

  @override
  String get windowDay => '1 วันที่ผ่านมา';

  @override
  String get windowAll => 'ตั้งแต่เปิดแอป';

  @override
  String get metricRtt => 'ไปกลับ';

  @override
  String get metricLoss => 'การสูญหาย';

  @override
  String get metricQps => 'คำขอ/วินาที';

  @override
  String get metricInFlight => 'ระหว่างส่ง';

  @override
  String get metricEncoding => 'การเข้ารหัส';

  @override
  String get metricResolver => 'รีโซลเวอร์';

  @override
  String get systemLower => 'ระบบ';

  @override
  String tunnelsSummary(int listening, String connections) {
    return 'กำลังรอรับ $listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n การเชื่อมต่อ',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'ไม่มีอุโมงค์ที่กำลังรอรับ';

  @override
  String get listeningLower => 'กำลังรอรับ';

  @override
  String get quotaMonth => 'ปริมาณข้อมูลของเดือน';

  @override
  String get quotaNote =>
      'รับ + ส่งผ่านอุโมงค์ · รีเซ็ตเป็นศูนย์ทุกวันที่ 1 ของเดือน';

  @override
  String get gaugeUnit => 'KBIT/S · รับ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'ความเร็ว: รับ $down kbit/s ส่ง $up kbit/s';
  }

  @override
  String peakRate(String rate) {
    return 'สูงสุด $rate kbit/s';
  }

  @override
  String get appStopped => 'แอปหยุดทำงาน';

  @override
  String bytesB(String v) {
    return '$v ไบต์';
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
    return '$h ชม. $m นาที';
  }

  @override
  String durM(int m) {
    return '$m นาที';
  }

  @override
  String durS(int s) {
    return '$s วินาที';
  }

  @override
  String get encTitle => 'การเข้ารหัสคำตอบ DNS';

  @override
  String get encIntro =>
      'ข้อมูลที่ส่งลงมาจากเซิร์ฟเวอร์จะเดินทางในคำตอบ DNS การเข้ารหัสกำหนดรูปแบบของข้อมูลนั้น ทุกครั้งที่เชื่อมต่อ แอปจะลองตั้งแต่แบบที่มีประสิทธิภาพที่สุดไปจนถึงแบบที่รองรับได้กว้างที่สุด และเลือกแบบแรกที่รีโซลเวอร์ของคุณส่งผ่านได้โดยไม่เสียหาย';

  @override
  String get encRowRaw => 'ไบต์ดิบ: เร็วที่สุด';

  @override
  String get encRowB64 =>
      'base64 เมื่อรีโซลเวอร์ทำให้ไบต์ที่พิมพ์ไม่ได้เสียหาย';

  @override
  String get encRowAaaa => 'ที่อยู่ IPv6 เมื่อคำตอบ TXT ถูกกรอง';

  @override
  String get encRowA => 'ที่อยู่ IPv4: ใช้ได้ทุกที่ แต่ช้าที่สุด';

  @override
  String get encType => 'ชนิด';

  @override
  String get encThroughputHead => 'ความเร็ว ';

  @override
  String get encThroughputBody =>
      'คอลัมน์แสดงข้อมูลที่ใช้ได้จริงต่อคำตอบ ความเร็วดาวน์โหลดแปรผันตามค่านี้โดยประมาณ: เมื่อจำนวนคำขอเท่ากัน txt-raw เร็วกว่า a ประมาณ 4.5 เท่า ทิศทางอัปโหลด (128 ไบต์ต่อคำขอ) ไม่ขึ้นกับการเข้ารหัส';

  @override
  String get enc1232Head => '1232 หรือ 512 ';

  @override
  String get enc1232Body =>
      'ขนาดคำตอบที่เส้นทางมาถึงคุณยอมให้ผ่าน: 1232 ไบต์เมื่อใช้ EDNS มิฉะนั้น 512 (ความเร็วต่ำลงประมาณสามเท่า)';

  @override
  String get encForceHead => 'การบังคับใช้การเข้ารหัส ';

  @override
  String get encForceBody =>
      '(การตั้งค่า › ขั้นสูง) มีประโยชน์เฉพาะเมื่อ “auto” เลือกไม่เหมาะสม การเข้ารหัสที่เกินกว่าที่รีโซลเวอร์รองรับจะทำให้ข้อมูลสูญหายหรือเชื่อมต่อไม่ได้เลย';

  @override
  String get encNoSession =>
      'ยังไม่มีเซสชันที่เปิดอยู่: จะเลือกการเข้ารหัสเมื่อเชื่อมต่อครั้งถัดไป';

  @override
  String get welcome => 'ยินดีต้อนรับสู่ VPN-over-DNS';

  @override
  String get welcomeSub =>
      'การเชื่อมต่อ TCP ของคุณผ่านทาง DNS ในที่ที่ช่องทางอื่นถูกบล็อก';

  @override
  String get cardAccount => 'ใช้บัญชีของฉัน';

  @override
  String get cardAccountText =>
      'ใช้ได้ทุกพอร์ตที่อนุญาต ไม่จำกัดเวลา สร้างโทเคนบนพอร์ทัล แล้ววางที่นี่';

  @override
  String get cardAnon => 'ทดลองใช้แบบไม่ระบุตัวตน';

  @override
  String get cardAnonText =>
      'ไม่ต้องมีบัญชี: ssh (พอร์ต 22) เท่านั้น เซสชันจะถูกตัดหลังผ่านไป 2 นาที';

  @override
  String get apiToken => 'โทเคน API';

  @override
  String get noTokenYet =>
      'ยังไม่มีโทเคนใช่ไหม ลงชื่อเข้าใช้พอร์ทัล https://www.vpnoverdns.com ด้วย Google';

  @override
  String get openPortal => 'ลงชื่อเข้าใช้หรือสร้างบัญชี';

  @override
  String get tokenRefusedTitle => 'โทเค็นถูกปฏิเสธ';

  @override
  String get tokenRefused =>
      'โทเค็นนี้ใช้ไม่ได้แล้ว: ถูกลบไปแล้ว หรือบัญชีของคุณถูกลบ สร้างโทเค็นใหม่ในพอร์ทัลแล้วบันทึกไว้ใน การตั้งค่า › บัญชี VPN-over-DNS หรือเปลี่ยนเป็นโหมดไม่ระบุตัวตน';

  @override
  String get anonInfo =>
      'การทดลองใช้แบบไม่ระบุตัวตนจะเปิดเซสชัน 2 นาทีไปยังพอร์ต 22 ของเครื่องที่คุณเลือก บัญชีฟรีจะยกเลิกข้อจำกัดเหล่านี้';

  @override
  String get pathTest => 'ทดสอบเส้นทาง DNS';

  @override
  String get inProgress => 'กำลังทำงาน…';

  @override
  String testResult(String resolver, int ms) {
    return 'รีโซลเวอร์ $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ไม่มีคำตอบ';

  @override
  String get testingText =>
      'ส่งคำขอไม่กี่ครั้งไปยังเซิร์ฟเวอร์ VPN-over-DNS ผ่านรีโซลเวอร์ของคุณ…';

  @override
  String get testOkText => 'เซิร์ฟเวอร์ตอบกลับผ่านรีโซลเวอร์ของคุณ';

  @override
  String get testFailText =>
      'รีโซลเวอร์ของคุณไม่ส่งต่อคำขอของอุโมงค์ โปรดเลือกรีโซลเวอร์อื่นในการตั้งค่า';

  @override
  String get continueButton => 'ดำเนินการต่อ';

  @override
  String get tokenInvalid =>
      'โทเคนไม่ถูกต้อง: ต้องขึ้นต้นด้วย vod3_ และมาจากพอร์ทัล';

  @override
  String get permanentTunnels => 'อุโมงค์ถาวร';

  @override
  String get tunnelsIntro =>
      'อุโมงค์ที่ตั้งเป็น “เมื่อเริ่มต้น” จะรอรับตั้งแต่เปิดแอป เซสชัน DNS จะเปิดเมื่อมีการเชื่อมต่อในเครื่องครั้งแรกเท่านั้น และปิดหลังไม่มีการเชื่อมต่อไม่กี่นาที';

  @override
  String get newTunnelButton => '+ อุโมงค์ใหม่';

  @override
  String get noTunnelExample =>
      'ยังไม่มีอุโมงค์ ตัวอย่าง: พอร์ตในเครื่อง 2222 ไปยัง mon-serveur.example.com:22';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: บัญชีของคุณอนุญาตเฉพาะพอร์ต $ports (พอร์ต $port จะถูกปฏิเสธ) พอร์ตตั้งค่าได้บนพอร์ทัล';
  }

  @override
  String get colName => 'ชื่อ';

  @override
  String get colLocal => 'รอรับในเครื่อง';

  @override
  String get colDest => 'ปลายทาง';

  @override
  String get colAuto => 'เมื่อเริ่มต้น';

  @override
  String get colState => 'สถานะ';

  @override
  String get colTraffic => 'ปริมาณข้อมูล';

  @override
  String get stoppedLower => 'หยุดแล้ว';

  @override
  String get portBusy => 'พอร์ตในเครื่องถูกใช้อยู่';

  @override
  String get errorLower => 'ข้อผิดพลาด';

  @override
  String cutSuffix(String time) {
    return ' · ตัดการเชื่อมต่อใน $time';
  }

  @override
  String get deleteTunnelTitle => 'ลบอุโมงค์หรือไม่';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” จะไม่รอรับอีกต่อไป';
  }

  @override
  String get newTunnelTitle => 'อุโมงค์ใหม่';

  @override
  String get editTunnelTitle => 'แก้ไขอุโมงค์';

  @override
  String get tunnelNameHint => 'SSH ที่บ้าน';

  @override
  String get bindAddress => 'ที่อยู่ที่รอรับ';

  @override
  String get localPort => 'พอร์ตในเครื่อง';

  @override
  String get bindHelp =>
      '127.0.0.1: เฉพาะเครื่องนี้ · 0.0.0.0: ทั้งเครือข่ายภายใน';

  @override
  String get destination => 'ปลายทาง (ชื่อหรือที่อยู่)';

  @override
  String get listenAtStart => 'รอรับเมื่อเริ่มต้นแอป';

  @override
  String get nameDestRequired => 'ต้องระบุชื่อและปลายทาง';

  @override
  String get portsBetween => 'พอร์ตระหว่าง 1 ถึง 65535';

  @override
  String get copyForSupport => 'คัดลอกเพื่อส่งให้ฝ่ายสนับสนุน';

  @override
  String get logCopied => 'คัดลอกบันทึกแล้ว';

  @override
  String get searchLabel => 'ค้นหา';

  @override
  String get searchHint => 'ชื่อ ที่อยู่…';

  @override
  String get unnamed => '(ไม่มีชื่อ)';

  @override
  String get unsavedChanges => 'การเปลี่ยนแปลงที่ยังไม่ได้บันทึก';

  @override
  String get duplicateTip => 'ทำสำเนาโฮสต์ (ชื่อตามด้วย #1, #2…)';

  @override
  String get deleteHostTip => 'ลบโฮสต์';

  @override
  String get newHostButton => '+ โฮสต์ใหม่';

  @override
  String importTip(String path) {
    return 'นำเข้าโฮสต์จาก $path';
  }

  @override
  String importButton(String path) {
    return 'นำเข้า $path';
  }

  @override
  String emptyHosts(String path) {
    return 'เพิ่มโฮสต์ หรือนำเข้า $path ของคุณ';
  }

  @override
  String get hostBase => 'โฮสต์';

  @override
  String get deleteHostTitle => 'ลบโฮสต์หรือไม่';

  @override
  String deleteHostBody(String name) {
    return '“$name” และข้อมูลลับที่บันทึกไว้จะถูกลบ';
  }

  @override
  String importNotFound(String path) {
    return 'ไม่พบ $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'นำเข้า $n โฮสต์จาก $path แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'ไม่ใช้';

  @override
  String get persistAuto =>
      'อัตโนมัติ (tmux ถ้าไม่มีใช้ screen ถ้าไม่มีใช้ zellij)';

  @override
  String get persistTitle => 'เซสชันถาวรบนเซิร์ฟเวอร์';

  @override
  String get sessionName => 'ชื่อเซสชัน';

  @override
  String get persistHelpOff =>
      'เมื่อใช้เซสชันถาวร โปรแกรมของคุณจะทำงานต่อบนเซิร์ฟเวอร์แม้การเชื่อมต่อขาด และสามารถกลับมาใช้เซสชันต่อได้ แอปจะเชื่อมต่อใหม่เองและคุณจะเห็นหน้าจอเดิม';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'เทอร์มินัลแต่ละตัวที่ต่อไปยังโฮสต์นี้มีเซสชันของตัวเองบนเซิร์ฟเวอร์: “$name-1”, “$name-2”… (หมายเลขว่างแรกสุด) และจะสร้างให้หากยังไม่มี (คำสั่งเมื่อเริ่มต้นจะรันเฉพาะตอนสร้าง) เมื่อการเชื่อมต่อขาด: เชื่อมต่อใหม่อัตโนมัติสูงสุด 8 ครั้งภายใน 4 นาที การปิดเทอร์มินัลจะทิ้งเซสชันไว้บนเซิร์ฟเวอร์ และเทอร์มินัลถัดไปจะพบเซสชันนั้น $autoNoteหากต้องการออกโดยไม่ปิดเซสชัน ให้แยกออก (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d)';
  }

  @override
  String get persistAutoNote =>
      'โหมดอัตโนมัติจะใช้เครื่องมือแรกที่ติดตั้งบนเซิร์ฟเวอร์ หากไม่มีเลยจะใช้เชลล์ปกติ';

  @override
  String fillIn(String fields) {
    return 'ต้องกรอก: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'ต้องกรอก (การตั้งค่าที่บันทึกไว้): $fields';
  }

  @override
  String get openSavedTip =>
      'เปิดเทอร์มินัลด้วยการตั้งค่าที่บันทึกไว้ การเปลี่ยนแปลงของคุณยังคงอยู่ในแบบฟอร์ม';

  @override
  String get openWithoutSave => 'เปิดเทอร์มินัลโดยไม่บันทึก';

  @override
  String get openTerminal => 'เปิดเทอร์มินัล';

  @override
  String get newHostTitle => 'โฮสต์ใหม่';

  @override
  String get unsavedBanner => '● การเปลี่ยนแปลงที่ยังไม่ได้บันทึก';

  @override
  String get cancelChangesTip =>
      'ยกเลิกการเปลี่ยนแปลง: แบบฟอร์มกลับไปเป็นการตั้งค่าที่บันทึกไว้';

  @override
  String fillBeforeSave(String fields) {
    return 'ต้องกรอกก่อนบันทึก: $fields';
  }

  @override
  String get displayName => 'ชื่อที่แสดง';

  @override
  String get hostField => 'โฮสต์ (ชื่อหรือที่อยู่ IPv4 / IPv6)';

  @override
  String get userField => 'ผู้ใช้';

  @override
  String get authTitle => 'การยืนยันตัวตน';

  @override
  String get authInherit => 'ค่าเริ่มต้น';

  @override
  String get authKey => 'คีย์ SSH';

  @override
  String get authPassword => 'รหัสผ่าน';

  @override
  String authDefaultKeysDir(String dir) {
    return 'คีย์ใน $dir';
  }

  @override
  String get privateKey => 'คีย์ส่วนตัว';

  @override
  String passphraseLabel(String store) {
    return 'วลีรหัสผ่าน (เก็บใน$store เว้นว่าง: จะถามหากคีย์มีวลีรหัสผ่าน)';
  }

  @override
  String passwordLabel(String store) {
    return 'รหัสผ่าน (เก็บใน$store เว้นว่าง: จะถามทุกครั้งที่เชื่อมต่อ)';
  }

  @override
  String get noPublicKey => 'ไม่มีคีย์สาธารณะ (.pub) อยู่ข้างกัน';

  @override
  String get copyPublicKey => 'คัดลอกคีย์สาธารณะ';

  @override
  String get publicKeyCopied => 'คัดลอกคีย์สาธารณะแล้ว';

  @override
  String get generateKey => 'สร้างคีย์ใหม่';

  @override
  String inheritText(String value) {
    return 'การยืนยันตัวตนเริ่มต้น ตั้งค่าไว้ในการตั้งค่า: $value';
  }

  @override
  String defaultAuthKey(String path) {
    return 'คีย์ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'คีย์มาตรฐานใน $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'จะลอง $path จากนั้น id_ecdsa แล้วจึง id_rsa';
  }

  @override
  String get fingerprintLabel => 'ลายนิ้วมือของเซิร์ฟเวอร์:';

  @override
  String get fingerprintNone => 'บันทึกเมื่อเชื่อมต่อครั้งแรก';

  @override
  String fingerprintSeen(String date) {
    return '· พบเมื่อ $date';
  }

  @override
  String get forwardsTitle => 'การส่งต่อของโฮสต์นี้ (ในเซสชัน SSH)';

  @override
  String get forwardsNone =>
      'ไม่มี ในเครื่อง (-L): พอร์ตของเครื่องนี้ไปยังที่อยู่ที่เซิร์ฟเวอร์มองเห็น ระยะไกล (-R): พอร์ตของเซิร์ฟเวอร์มายังเครื่องนี้';

  @override
  String get startupCommand => 'คำสั่งเมื่อเริ่มต้น';

  @override
  String get jumpHost => 'โฮสต์กลางทาง (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (วินาที, 0: ไม่ใช้)';

  @override
  String get themeAndFont => 'ธีมและแบบอักษรของเทอร์มินัล';

  @override
  String get themeNight => 'มืด';

  @override
  String get themeLight => 'สว่าง';

  @override
  String themeOption(String theme, int size) {
    return '$theme · ขนาด $size pt';
  }

  @override
  String get fwdLocal => 'ในเครื่อง -L';

  @override
  String get fwdRemote => 'ระยะไกล -R';

  @override
  String get portHint => 'พอร์ต';

  @override
  String get destHostHint => 'โฮสต์ปลายทาง';

  @override
  String get hostOnlyProblem => 'ใส่เฉพาะโฮสต์: พอร์ตให้กรอกในช่องด้านขวา';

  @override
  String get removeForward => 'ลบการส่งต่อ';

  @override
  String get missName => 'ชื่อที่แสดง';

  @override
  String get missHost => 'โฮสต์';

  @override
  String get missPort => 'พอร์ตที่ถูกต้อง';

  @override
  String get missUser => 'ผู้ใช้';

  @override
  String get missKey => 'คีย์ส่วนตัว';

  @override
  String get missForwards => 'การส่งต่อ (พอร์ต 1 ถึง 65535, โฮสต์ปลายทาง)';

  @override
  String get cardAccountTitle => 'บัญชี VPN-over-DNS';

  @override
  String get apiTokenCreated => 'โทเคน API (สร้างบนพอร์ทัล)';

  @override
  String get saveToken => 'บันทึกโทเคน';

  @override
  String allowedPorts(String ports) {
    return 'พอร์ตที่อนุญาต: $ports';
  }

  @override
  String get anonymousMode => 'โหมดไม่ระบุตัวตน (ssh เท่านั้น เซสชัน 2 นาที)';

  @override
  String get tokenRemoved => 'ลบโทเคนแล้ว';

  @override
  String tokenSaved(String store) {
    return 'บันทึกโทเคนใน$storeแล้ว';
  }

  @override
  String get cardResolver => 'รีโซลเวอร์ DNS';

  @override
  String get resolverNote => 'รีโซลเวอร์ส่งผลต่อความเร็วมากที่สุด';

  @override
  String get measuring => 'กำลังวัด…';

  @override
  String get measureAll => 'วัดทั้งหมด';

  @override
  String get enterResolverIp => 'ป้อนที่อยู่ IP ของรีโซลเวอร์ แล้วกด Enter';

  @override
  String get invalidIp => 'ที่อยู่ IP ไม่ถูกต้อง';

  @override
  String resolverUsed(String ip) {
    return 'ใช้รีโซลเวอร์ $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'ระบบ ($addr)';
  }

  @override
  String get notFoundLower => 'ไม่พบ';

  @override
  String get resolverCustom => 'กำหนดเอง';

  @override
  String get customHint => 'ที่อยู่ IP ของรีโซลเวอร์ แล้วกด Enter';

  @override
  String get fasterResolver => 'รีโซลเวอร์ที่เร็วกว่า';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best ตอบกลับเฉลี่ยใน $ms ms\nตัวที่คุณใช้อยู่คือ $current ซึ่ง$status\n\nการเปลี่ยนจะเปิดเซสชันปัจจุบันใหม่';
  }

  @override
  String get notMeasured => 'ยังไม่ได้วัด';

  @override
  String answersIn(int ms) {
    return 'ตอบกลับใน $ms ms';
  }

  @override
  String get answersBadly => 'ตอบกลับไม่ถูกต้อง';

  @override
  String staySame(String name) {
    return 'ใช้ $name ต่อไป';
  }

  @override
  String switchTo(String name) {
    return 'เปลี่ยนไปใช้ $name';
  }

  @override
  String systemNamed(String addr) {
    return 'ระบบ ($addr)';
  }

  @override
  String get noReplyFilter => 'ไม่มีคำตอบ (อุโมงค์ถูกกรองหรือเปล่า)';

  @override
  String lossSuffix(int loss) {
    return ' · สูญหาย $loss %';
  }

  @override
  String get cardSshAuth => 'การยืนยันตัวตน SSH เริ่มต้น';

  @override
  String get sshAuthNote =>
      'ใช้กับโฮสต์ที่ตั้งเป็น “ค่าเริ่มต้น” (ตัวเลือกของโฮสต์ใหม่)';

  @override
  String get cardApplication => 'แอปพลิเคชัน';

  @override
  String get launchAtLogin =>
      'เปิดแอปเมื่อลงชื่อเข้าใช้ (ซ่อนหน้าต่าง อุโมงค์รอรับอยู่)';

  @override
  String get stayMenuBar => 'คงอยู่ในแถบเมนูเมื่อปิดหน้าต่าง';

  @override
  String get stayTray => 'คงอยู่ในพื้นที่แจ้งเตือนเมื่อปิดหน้าต่าง';

  @override
  String get autoReconnect =>
      'เชื่อมต่อใหม่อัตโนมัติหากเซสชันหลุดขณะมีการเชื่อมต่อ';

  @override
  String get notifyOnDrop => 'แจ้งเตือนเมื่ออุโมงค์หรือเซสชันหลุด';

  @override
  String get cardAdvanced => 'ขั้นสูง';

  @override
  String get parallel => 'พร้อมกัน';

  @override
  String get maxRate => 'คำขอ/วินาที สูงสุด';

  @override
  String get closeAfter => 'ปิดเซสชันหลังจาก (นาทีที่ไม่มีการเชื่อมต่อ)';

  @override
  String get verboseLog => 'บันทึกแบบละเอียด';

  @override
  String get advancedNote =>
      'เมื่อเกิน 400 คำขอต่อวินาที รีโซลเวอร์สาธารณะจะจำกัดที่อยู่ของเซิร์ฟเวอร์ การเข้ารหัสมีผลทันที (เซสชันจะเปิดใหม่) ส่วนการตั้งค่าอื่นมีผลในเซสชันถัดไป';

  @override
  String get resolverSystemName => 'ระบบ';

  @override
  String get copiedClipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get resume => 'เชื่อมต่อต่อ';

  @override
  String get reconnectPersistTip => 'เชื่อมต่อใหม่และกลับเข้าเซสชัน';

  @override
  String get reconnectTip => 'เชื่อมต่อใหม่';

  @override
  String detachedTitle(String name) {
    return 'เซสชัน “$name” ถูกแยกออก';
  }

  @override
  String detachedBody(String host) {
    return 'เซสชันยังทำงานต่อบน $host และกลับมาใช้ต่อจากจุดที่ค้างไว้ได้';
  }

  @override
  String get resumeSession => 'เชื่อมต่อเซสชันต่อ';

  @override
  String get statusConnectingDirect => 'กำลังเชื่อมต่อโดยตรง…';

  @override
  String get statusConnectingDns => 'กำลังเชื่อมต่อผ่านอุโมงค์ DNS…';

  @override
  String get statusViaDirect => 'SSH โดยตรง ไม่ผ่าน DNS';

  @override
  String get statusViaDns => 'ผ่านอุโมงค์ DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · ตรวจสอบลายนิ้วมือแล้ว';
  }

  @override
  String statusPersistent(String name) {
    return 'เซสชันถาวร “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'การเชื่อมต่อแบบไม่ระบุตัวตนจะถูกตัดใน $time';
  }

  @override
  String get statusEnded => 'เซสชันสิ้นสุดแล้ว';

  @override
  String statusDetached(String name) {
    return 'เซสชัน “$name” ถูกแยกออก';
  }

  @override
  String get statusOnServer => 'ยังทำงานต่อบนเซิร์ฟเวอร์';

  @override
  String get statusFailed => 'การเชื่อมต่อล้มเหลว';

  @override
  String get closeSshTip => 'ปิดเซสชัน SSH';

  @override
  String endSessionTitle(String name) {
    return 'สิ้นสุดเซสชัน “$name” หรือไม่';
  }

  @override
  String endSessionBody(String host) {
    return 'โปรแกรมที่ทำงานอยู่ในเซสชันนี้บน $host จะถูกหยุด';
  }

  @override
  String get endSessionNotConnected =>
      'แท็บนี้ไม่ได้เชื่อมต่ออยู่: จะเปิดการเชื่อมต่อใหม่เพื่อทำสิ่งนี้ (ถามรหัสผ่านหรือวลีรหัสผ่านหากยังไม่ได้บันทึก) หากล้มเหลว แท็บจะถูกปิดอยู่ดี และเซสชันอาจยังคงอยู่บนเซิร์ฟเวอร์';

  @override
  String get endButton => 'สิ้นสุด';

  @override
  String get detachButton => 'แยกออก';

  @override
  String get detachTip =>
      'แท็บยังอยู่ เซสชันทำงานต่อบนเซิร์ฟเวอร์และกลับมาใช้ต่อได้';

  @override
  String endTip(String name) {
    return 'หยุดเซสชัน “$name” บนเซิร์ฟเวอร์และปิดแท็บ';
  }

  @override
  String get allTerminals => 'เทอร์มินัลทั้งหมด';

  @override
  String newTerminalTo(String host) {
    return 'เทอร์มินัลใหม่ไปยัง $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'ต้องกรอกในโฮสต์ SSH: $fields';
  }

  @override
  String get newTerminal => 'เทอร์มินัลใหม่';

  @override
  String hostIncomplete(String host) {
    return '$host (ยังไม่สมบูรณ์)';
  }

  @override
  String get noHostMenu => 'ยังไม่มีโฮสต์: เพิ่มได้ใน “โฮสต์ SSH”';

  @override
  String get noSession => 'ไม่มีเซสชัน SSH ที่เปิดอยู่';

  @override
  String get chooseHostDirect =>
      'เลือกโฮสต์: เชื่อมต่อ SSH โดยตรง ไม่ผ่านอุโมงค์ DNS';

  @override
  String get chooseHostDns => 'เลือกโฮสต์: การเชื่อมต่อจะผ่านอุโมงค์ DNS';

  @override
  String get manageHosts => 'จัดการโฮสต์';

  @override
  String get prevTerminals => 'เทอร์มินัลก่อนหน้า';

  @override
  String get nextTerminals => 'เทอร์มินัลถัดไป';

  @override
  String get toAdd => 'ยังไม่สมบูรณ์';

  @override
  String sayDetachedHost(String name, String host) {
    return 'เซสชัน “$name” ถูกแยกออก: ยังทำงานต่อบน $host และกลับมาใช้ต่อได้ (ปุ่มเชื่อมต่อต่อ)';
  }

  @override
  String sayDetached(String name) {
    return 'เซสชัน “$name” ถูกแยกออก: ยังทำงานต่อบนเซิร์ฟเวอร์และกลับมาใช้ต่อได้ (ปุ่มเชื่อมต่อต่อ)';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'กำลังเชื่อมต่อกับ $host:$port ผ่านอุโมงค์ DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'สร้างเซสชัน SSH ได้ใน $seconds วินาที';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'เซสชันถาวร “$name” ($tool): หากการเชื่อมต่อขาด เซสชันจะทำงานต่อบนเซิร์ฟเวอร์และกลับมาใช้ต่อเมื่อเชื่อมต่อใหม่';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit เซสชัน “$name” ยังทำงานต่อบนเซิร์ฟเวอร์: เชื่อมต่อต่อจะเปิดอีกครั้ง (เป็นเวลา $seconds วินาที) โทเคนของคุณจะยกเลิกข้อจำกัดนี้';
  }

  @override
  String sayDisconnected(String name) {
    return 'ตัดการเชื่อมต่อแล้ว เซสชัน “$name” ยังทำงานต่อบนเซิร์ฟเวอร์และกลับมาใช้ต่อได้ (ปุ่มเชื่อมต่อต่อ)';
  }

  @override
  String get sayConnectionLost => 'การเชื่อมต่อขาด';

  @override
  String get sayEnded => 'เซสชันสิ้นสุดแล้ว';

  @override
  String sayAnonLimit(String limit) {
    return '$limit หากต้องการเชื่อมต่อโดยไม่จำกัด ให้ใส่โทเคนของคุณใน การตั้งค่า › บัญชี VPN-over-DNS และยกเลิกการเลือก “โหมดไม่ระบุตัวตน”';
  }

  @override
  String sayFailed(String error) {
    return 'ล้มเหลว: $error';
  }

  @override
  String sayJump(String host) {
    return 'กระโดดผ่าน $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'กำลังเชื่อมต่อกับ $host:$port โดยตรง (ไม่ผ่านอุโมงค์ DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'ไม่พบคีย์: $path';
  }

  @override
  String askPassword(String host) {
    return 'รหัสผ่านของ $host';
  }

  @override
  String askPassphrase(String path) {
    return 'วลีรหัสผ่านของคีย์ $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'อ่านคีย์ $path ไม่ได้: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'คีย์ของ $host เปลี่ยนไป!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'เชื่อมต่อกับ $host ครั้งแรก';
  }

  @override
  String get hostKeyChangedBody =>
      'คีย์ที่ได้รับแตกต่างจากที่บันทึกไว้ อาจเป็นการโจมตี (ดักฟัง) หรือมีการติดตั้งเซิร์ฟเวอร์ใหม่';

  @override
  String get hostKeyFirstBody =>
      'ตรวจสอบลายนิ้วมือของคีย์เซิร์ฟเวอร์ก่อนยอมรับ:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'ที่บันทึกไว้: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'การส่งต่อในเครื่อง 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'เซิร์ฟเวอร์ปฏิเสธการส่งต่อระยะไกลของพอร์ต $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'การส่งต่อระยะไกล พอร์ต $listen ของเซิร์ฟเวอร์ → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'การส่งต่อ $type $listen ทำไม่ได้: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: เลิกลองหลังจาก $tries ครั้ง เซสชัน “$name” ยังทำงานต่อบนเซิร์ฟเวอร์และกลับมาใช้ต่อได้ (ปุ่มเชื่อมต่อต่อ)';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: จะเชื่อมต่อใหม่ใน $delay วินาที (ครั้งที่ $n/$total) เซสชันยังทำงานต่อบนเซิร์ฟเวอร์และจะกลับมาใช้ต่อ…';
  }

  @override
  String sayEnding(String name) {
    return 'กำลังสิ้นสุดเซสชัน “$name” บนเซิร์ฟเวอร์…';
  }

  @override
  String sayEndingNew(String name) {
    return 'กำลังสิ้นสุดเซสชัน “$name” บนเซิร์ฟเวอร์ (การเชื่อมต่อใหม่)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'เพื่อสิ้นสุดเซสชัน “$name” บนเซิร์ฟเวอร์ ต้องเปิดการเชื่อมต่อใหม่';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'สิ้นสุดเซสชัน “$name” บน $host ไม่ได้ ($error): แท็บถูกปิดแล้ว แต่เซสชันอาจยังทำงานบนเซิร์ฟเวอร์ (จะปรากฏอีกครั้งในสถานะแยกออกเมื่อเชื่อมต่อกับโฮสต์นี้ครั้งถัดไป)';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'ยกเลิกการเชื่อมต่อใหม่แล้ว เซสชัน “$name” ยังทำงานต่อบนเซิร์ฟเวอร์และกลับมาใช้ต่อได้ (ปุ่มเชื่อมต่อต่อ)';
  }

  @override
  String sayResuming(String name) {
    return 'กำลังเชื่อมต่อเซสชัน “$name” ต่อ…';
  }

  @override
  String get errTooManyJumps => 'โฮสต์กลางทางมากเกินไป (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'ในโหมดไม่ระบุตัวตน เซิร์ฟเวอร์จะตัดแต่ละการเชื่อมต่อ $seconds วินาทีหลังเปิด';
  }

  @override
  String logServiceError(String error) {
    return 'บริการ: $error';
  }

  @override
  String logStarting(int n) {
    return 'เริ่มต้น: $n อุโมงค์เมื่อเริ่มต้น';
  }

  @override
  String logCannotStart(String error) {
    return 'เริ่มบริการไม่ได้: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'การตั้งค่าถูกปฏิเสธ: $error';
  }

  @override
  String get logDirectOn =>
      'SSH โดยตรง: การเชื่อมต่อ SSH ใหม่จะไปยังโฮสต์โดยตรง ไม่ผ่านอุโมงค์ DNS';

  @override
  String get logDirectOff =>
      'SSH ผ่าน DNS: การเชื่อมต่อ SSH ใหม่จะผ่านอุโมงค์ DNS';

  @override
  String get logTransportChanged =>
      'เปลี่ยนรีโซลเวอร์หรือการเข้ารหัสแล้ว: เปิดเซสชันใหม่ด้วยการตั้งค่าใหม่';

  @override
  String get errLocalPort => 'เปิดพอร์ตในเครื่องไม่ได้';

  @override
  String logProbe(String encoding, String size) {
    return 'การตรวจสอบ: เลือก $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'กำลังเปิดเซสชัน DNS (รีโซลเวอร์ $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'เปิดเซสชันไม่ระบุตัวตน $id แล้ว: ssh เท่านั้น $seconds วินาทีต่อการเชื่อมต่อ';
  }

  @override
  String logOpened(int id, String ports) {
    return 'เปิดเซสชัน $id แล้ว พอร์ตที่อนุญาต: $ports';
  }

  @override
  String get logClosedForChange =>
      'ปิดเซสชันเพื่อเปลี่ยนรีโซลเวอร์หรือการเข้ารหัส: กำลังเปิดใหม่';

  @override
  String logSessionFailed(String reason) {
    return 'เซสชันล้มเหลว: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'ปิดเซสชันแล้ว: $reason';
  }

  @override
  String get logAnonEnded =>
      'เซสชันไม่ระบุตัวตนสิ้นสุดแล้ว: ถึงระยะเวลาสูงสุด ใส่โทเคนของคุณใน การตั้งค่า › บัญชี VPN-over-DNS เพื่อใช้เซสชันแบบไม่จำกัด';

  @override
  String get notifAnonEndedTitle => 'เซสชันไม่ระบุตัวตนสิ้นสุดแล้ว';

  @override
  String get notifAnonEndedBody =>
      'ถึงระยะเวลาสูงสุดของเซสชันไม่ระบุตัวตนแล้ว เมื่อใช้โทเคนของคุณ (การตั้งค่า › บัญชี VPN-over-DNS) เซสชันจะไม่มีข้อจำกัด';

  @override
  String get notifDnsFailed => 'เชื่อมต่อ DNS ไม่ได้';

  @override
  String get notifDnsClosed => 'ปิดเซสชัน DNS แล้ว';

  @override
  String get logReconnecting => 'กำลังเชื่อมต่อใหม่อัตโนมัติ…';

  @override
  String logServerMessage(String text) {
    return 'ข้อความจากเซิร์ฟเวอร์: $text';
  }

  @override
  String get notifServerMessage => 'ข้อความจากเซิร์ฟเวอร์ VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'อุโมงค์ “$name” กำลังรอรับที่ $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'รอรับที่ $bind ไม่ได้: $error';
  }

  @override
  String get notifTunnelDown => 'อุโมงค์ใช้งานไม่ได้';

  @override
  String logStream(int stream, String target) {
    return 'สตรีม $stream เชื่อมต่อกับ $target แล้ว';
  }

  @override
  String logRefused(String target, String reason) {
    return 'เซิร์ฟเวอร์ปฏิเสธการเชื่อมต่อกับ $target: $reason';
  }

  @override
  String get notifRefused => 'การเชื่อมต่อถูกปฏิเสธ';

  @override
  String logServiceStopped(String error) {
    return 'บริการหยุดทำงาน: $error';
  }

  @override
  String keyExists(String path) {
    return '$path มีอยู่แล้ว: เก็บไว้ (ไม่เขียนทับ)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ล้มเหลว: $error';
  }

  @override
  String keyCreated(String path) {
    return 'สร้างคีย์แล้ว: $path';
  }

  @override
  String logTray(String error) {
    return 'ไอคอนแถบเมนูใช้งานไม่ได้: $error';
  }

  @override
  String get trayConnectedAnon => '● เชื่อมต่อแล้ว · ไม่ระบุตัวตน';

  @override
  String trayConnectedSession(String id) {
    return '● เชื่อมต่อแล้ว · เซสชัน $id';
  }

  @override
  String get trayConnecting => '◌ กำลังเชื่อมต่อ…';

  @override
  String get trayIdle => '○ สแตนด์บาย';

  @override
  String trayQuota(String used, String limit) {
    return 'ปริมาณข้อมูลของเดือน: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'ไม่มีอุโมงค์';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · พอร์ต :$port — $state';
  }

  @override
  String get trayOpenWindow => 'เปิดหน้าต่าง';

  @override
  String get trayQuit => 'ออกจาก VPN-over-DNS';

  @override
  String get storeWindows => 'ตัวจัดการข้อมูลรับรอง';

  @override
  String get storeMac => 'พวงกุญแจ';

  @override
  String get storeOther => 'พวงกุญแจของระบบ';

  @override
  String get persistToolsAuto => 'tmux, screen หรือ zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
