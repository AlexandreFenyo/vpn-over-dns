// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get tabTerminal => 'টার্মিনাল';

  @override
  String get tabHosts => 'SSH হোস্ট';

  @override
  String get tabTunnels => 'টানেল';

  @override
  String get tabSettings => 'সেটিংস';

  @override
  String get tabLog => 'লগ';

  @override
  String get quotaReached => 'এই মাসের কোটা শেষ';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get delete => 'মুছুন';

  @override
  String get edit => 'সম্পাদনা করুন';

  @override
  String get paste => 'পেস্ট করুন';

  @override
  String get copy => 'কপি করুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get accept => 'গ্রহণ করুন';

  @override
  String get refuse => 'প্রত্যাখ্যান করুন';

  @override
  String get replaceKey => 'কী বদলান';

  @override
  String get none => 'কিছু নয়';

  @override
  String get requiredField => 'আবশ্যক';

  @override
  String get portRange => 'পোর্ট ১ থেকে ৬৫৫৩৫';

  @override
  String get add => '+ যোগ করুন';

  @override
  String get forget => 'ভুলে যান';

  @override
  String get port => 'পোর্ট';

  @override
  String get legendDown => 'প্রাপ্ত';

  @override
  String get legendUp => 'প্রেরিত';

  @override
  String get stateConnected => 'সংযুক্ত';

  @override
  String stateAnonPerConn(int seconds) {
    return 'বেনামি · প্রতি সংযোগে $seconds s';
  }

  @override
  String stateAnonCut(String time) {
    return 'বেনামি · বিচ্ছিন্ন হবে $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'সেশন $id · $duration';
  }

  @override
  String get stateConnecting => 'সংযোগ হচ্ছে…';

  @override
  String get stateProbing => 'রিজলভার পরীক্ষা';

  @override
  String get stateDirect => 'সরাসরি SSH';

  @override
  String get stateDirectSub => 'DNS টানেল ছাড়া · রাউটেড নেটওয়ার্ক';

  @override
  String get stateIdle => 'নিষ্ক্রিয়';

  @override
  String get stateIdleSub => 'প্রথম সংযোগে সেশন খুলবে';

  @override
  String get connect => 'সংযোগ করুন';

  @override
  String get disconnect => 'বিচ্ছিন্ন করুন';

  @override
  String get directTipIdle =>
      'নেটওয়ার্ক ইন্টারনেটে রাউট করা থাকলে: নতুন SSH টার্মিনাল DNS-এর মধ্য দিয়ে না গিয়ে সরাসরি হোস্টের সাথে সংযুক্ত হয় (অনেক দ্রুত)। টানেল ট্যাবের টানেল সবসময় DNS দিয়েই যায়।';

  @override
  String get directTipBusy => 'সরাসরি SSH-এ যেতে আগে DNS সেশন বিচ্ছিন্ন করুন';

  @override
  String get directLabel => 'সরাসরি SSH, DNS ছাড়া (রাউটেড নেটওয়ার্ক)';

  @override
  String get windowMinute => 'গত মিনিট';

  @override
  String get windowHour => 'গত ঘণ্টা';

  @override
  String get windowDay => 'গত দিন';

  @override
  String get windowAll => 'চালু হওয়ার পর থেকে';

  @override
  String get metricRtt => 'যাওয়া-আসা';

  @override
  String get metricLoss => 'ক্ষতি';

  @override
  String get metricQps => 'অনুরোধ/সে';

  @override
  String get metricInFlight => 'পথে';

  @override
  String get metricEncoding => 'এনকোডিং';

  @override
  String get metricResolver => 'রিজলভার';

  @override
  String get systemLower => 'সিস্টেম';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listeningটি শুনছে · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n সংযোগ',
      one: '$n সংযোগ',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'কোনো টানেল শুনছে না';

  @override
  String get listeningLower => 'শুনছে';

  @override
  String get quotaMonth => 'এই মাসের ট্রাফিক';

  @override
  String get quotaNote =>
      'টানেলে প্রাপ্ত + প্রেরিত · প্রতি মাসের ১ তারিখে শূন্য';

  @override
  String get gaugeUnit => 'KBIT/S · প্রাপ্ত';

  @override
  String gaugeSemantics(String down, String up) {
    return 'গতি: $down kbit/s প্রাপ্ত, $up kbit/s প্রেরিত';
  }

  @override
  String peakRate(String rate) {
    return 'সর্বোচ্চ $rate kbit/s';
  }

  @override
  String get appStopped => 'অ্যাপ বন্ধ ছিল';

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
    return '$h ঘ $m মি';
  }

  @override
  String durM(int m) {
    return '$m মি';
  }

  @override
  String durS(int s) {
    return '$s সে';
  }

  @override
  String get encTitle => 'DNS উত্তরের এনকোডিং';

  @override
  String get encIntro =>
      'সার্ভার থেকে আসা ডেটা DNS উত্তরের মধ্য দিয়ে আসে। এনকোডিং বলে কোন রূপে। প্রতিটি সংযোগে অ্যাপ সবচেয়ে কার্যকর থেকে সবচেয়ে সহনশীল পর্যন্ত চেষ্টা করে এবং আপনার রিজলভার যেটি অবিকৃত অবস্থায় পাঠাতে দেয় সেই প্রথমটি রাখে।';

  @override
  String get encRowRaw => 'কাঁচা বাইট: সবচেয়ে দ্রুত';

  @override
  String get encRowB64 => 'base64, রিজলভার অমুদ্রণযোগ্য বাইট নষ্ট করলে';

  @override
  String get encRowAaaa => 'IPv6 ঠিকানা, TXT উত্তর ফিল্টার করা হলে';

  @override
  String get encRowA => 'IPv4 ঠিকানা: সব জায়গায় চলে, সবচেয়ে ধীর';

  @override
  String get encType => 'ধরন';

  @override
  String get encThroughputHead => 'গতি। ';

  @override
  String get encThroughputBody =>
      'কলামগুলি প্রতি উত্তরে কার্যকর ডেটা দেখায়। ডাউনলোড গতি মোটামুটি এর সমানুপাতিক: একই সংখ্যক অনুরোধে txt-raw, a-এর চেয়ে প্রায় ৪,৫ গুণ দ্রুত। আপলোড দিক (প্রতি অনুরোধে ১২৮ বাইট) এনকোডিংয়ের উপর নির্ভর করে না।';

  @override
  String get enc1232Head => '১২৩২ বা ৫১২। ';

  @override
  String get enc1232Body =>
      'আপনার পর্যন্ত পথ যে উত্তরের আকার পাঠাতে দেয়: EDNS থাকলে ১২৩২ বাইট, না থাকলে ৫১২ (গতি প্রায় তিন গুণ কম)।';

  @override
  String get encForceHead => 'এনকোডিং জোর করে বাছা ';

  @override
  String get encForceBody =>
      '(সেটিংস › উন্নত) শুধু তখনই কাজের যখন “auto” ভুল বাছে। রিজলভারের জন্য বেশি উচ্চাভিলাষী এনকোডিং ক্ষতি ঘটায়, অথবা একেবারেই সংযোগ হয় না।';

  @override
  String get encNoSession =>
      'কোনো সেশন খোলা নেই: এনকোডিং পরের সংযোগে বাছা হবে।';

  @override
  String get welcome => 'VPN-over-DNS-এ স্বাগতম';

  @override
  String get welcomeSub =>
      'আপনার TCP সংযোগ DNS দিয়ে যায়, যেখানে বাকি সব বন্ধ।';

  @override
  String get cardAccount => 'আমার অ্যাকাউন্ট দিয়ে';

  @override
  String get cardAccountText =>
      'আপনার অনুমোদিত সব পোর্ট, সময়ের সীমা ছাড়া। পোর্টালে একটি টোকেন তৈরি করুন, তারপর এখানে পেস্ট করুন।';

  @override
  String get cardAnon => 'বেনামি পরীক্ষা';

  @override
  String get cardAnonText =>
      'অ্যাকাউন্ট ছাড়া: শুধু ssh (পোর্ট ২২), ২ মিনিট পরে সেশন কেটে যায়।';

  @override
  String get apiToken => 'API টোকেন';

  @override
  String get noTokenYet =>
      'এখনও টোকেন নেই? Google দিয়ে পোর্টাল https://www.vpnoverdns.com-এ লগ ইন করুন।';

  @override
  String get openPortal => 'সাইন ইন করুন বা অ্যাকাউন্ট তৈরি করুন';

  @override
  String get tokenRefusedTitle => 'টোকেন প্রত্যাখ্যাত';

  @override
  String get tokenRefused =>
      'এই টোকেনটি আর বৈধ নয়: এটি মুছে ফেলা হয়েছে, অথবা আপনার অ্যাকাউন্ট মুছে ফেলা হয়েছে। পোর্টালে একটি নতুন টোকেন তৈরি করুন এবং সেটিংস › VPN-over-DNS অ্যাকাউন্ট-এ সংরক্ষণ করুন, অথবা বেনামী মোডে যান।';

  @override
  String get anonInfo =>
      'বেনামি পরীক্ষা আপনার পছন্দের মেশিনের পোর্ট ২২-এ ২ মিনিটের একটি সেশন খোলে। একটি বিনামূল্যের অ্যাকাউন্ট এই সীমা তুলে দেয়।';

  @override
  String get pathTest => 'DNS পথ পরীক্ষা';

  @override
  String get inProgress => 'চলছে…';

  @override
  String testResult(String resolver, int ms) {
    return 'রিজলভার $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'উত্তর নেই';

  @override
  String get testingText =>
      'আপনার রিজলভারের মাধ্যমে VPN-over-DNS সার্ভারে কয়েকটি অনুরোধ…';

  @override
  String get testOkText => 'সার্ভার আপনার রিজলভারের মাধ্যমে উত্তর দেয়।';

  @override
  String get testFailText =>
      'আপনার রিজলভার টানেলের অনুরোধ এগিয়ে দেয় না: সেটিংসে অন্য একটি বাছুন।';

  @override
  String get continueButton => 'চালিয়ে যান';

  @override
  String get tokenInvalid =>
      'অবৈধ টোকেন: এটি vod3_ দিয়ে শুরু হয় এবং পোর্টাল থেকে আসে';

  @override
  String get permanentTunnels => 'স্থায়ী টানেল';

  @override
  String get tunnelsIntro =>
      '“শুরুতে” চিহ্নিত টানেল অ্যাপ চালু হওয়ার সাথে সাথে শুনতে শুরু করে। DNS সেশন শুধু প্রথম স্থানীয় সংযোগে খোলে, তারপর কয়েক মিনিট সংযোগ না থাকলে বন্ধ হয়ে যায়।';

  @override
  String get newTunnelButton => '+ নতুন টানেল';

  @override
  String get noTunnelExample =>
      'কোনো টানেল নেই। উদাহরণ: স্থানীয় পোর্ট 2222 থেকে mon-serveur.example.com:22।';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: আপনার অ্যাকাউন্ট শুধু $ports পোর্টের অনুমতি দেয় (পোর্ট $port প্রত্যাখ্যাত হবে)। পোর্ট পোর্টালে ঠিক করা হয়।';
  }

  @override
  String get colName => 'নাম';

  @override
  String get colLocal => 'স্থানীয় শোনা';

  @override
  String get colDest => 'গন্তব্য';

  @override
  String get colAuto => 'শুরুতে';

  @override
  String get colState => 'অবস্থা';

  @override
  String get colTraffic => 'ট্রাফিক';

  @override
  String get stoppedLower => 'থামানো';

  @override
  String get portBusy => 'স্থানীয় পোর্ট ব্যস্ত';

  @override
  String get errorLower => 'ত্রুটি';

  @override
  String cutSuffix(String time) {
    return ' · বিচ্ছিন্ন হবে $time';
  }

  @override
  String get deleteTunnelTitle => 'টানেল মুছবেন?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” আর শুনবে না।';
  }

  @override
  String get newTunnelTitle => 'নতুন টানেল';

  @override
  String get editTunnelTitle => 'টানেল সম্পাদনা করুন';

  @override
  String get tunnelNameHint => 'বাড়ির SSH';

  @override
  String get bindAddress => 'শোনার ঠিকানা';

  @override
  String get localPort => 'স্থানীয় পোর্ট';

  @override
  String get bindHelp =>
      '127.0.0.1: শুধু এই মেশিন; 0.0.0.0: পুরো স্থানীয় নেটওয়ার্ক।';

  @override
  String get destination => 'গন্তব্য (নাম বা ঠিকানা)';

  @override
  String get listenAtStart => 'অ্যাপ চালু হলে শুনুন';

  @override
  String get nameDestRequired => 'নাম ও গন্তব্য আবশ্যক';

  @override
  String get portsBetween => 'পোর্ট ১ থেকে ৬৫৫৩৫-এর মধ্যে';

  @override
  String get copyForSupport => 'সহায়তার জন্য কপি করুন';

  @override
  String get logCopied => 'লগ কপি হয়েছে';

  @override
  String get searchLabel => 'খুঁজুন';

  @override
  String get searchHint => 'নাম, ঠিকানা…';

  @override
  String get unnamed => '(নামহীন)';

  @override
  String get unsavedChanges => 'অসংরক্ষিত পরিবর্তন';

  @override
  String get duplicateTip => 'হোস্টের প্রতিলিপি করুন (নামের পরে #1, #2…)';

  @override
  String get deleteHostTip => 'হোস্ট মুছুন';

  @override
  String get newHostButton => '+ নতুন হোস্ট';

  @override
  String importTip(String path) {
    return '$path থেকে হোস্ট আমদানি করে';
  }

  @override
  String importButton(String path) {
    return '$path আমদানি করুন';
  }

  @override
  String emptyHosts(String path) {
    return 'একটি হোস্ট যোগ করুন, অথবা আপনার $path আমদানি করুন।';
  }

  @override
  String get hostBase => 'হোস্ট';

  @override
  String get deleteHostTitle => 'হোস্ট মুছবেন?';

  @override
  String deleteHostBody(String name) {
    return '“$name” ও তার সংরক্ষিত গোপন তথ্য মুছে যাবে।';
  }

  @override
  String importNotFound(String path) {
    return '$path পাওয়া যায়নি';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$path থেকে $nটি হোস্ট আমদানি হয়েছে',
      one: '$path থেকে $nটি হোস্ট আমদানি হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'না';

  @override
  String get persistAuto => 'Auto (tmux, না থাকলে screen, না থাকলে zellij)';

  @override
  String get persistTitle => 'সার্ভারে স্থায়ী সেশন';

  @override
  String get sessionName => 'সেশনের নাম';

  @override
  String get persistHelpOff =>
      'স্থায়ী সেশনে সংযোগ হারালেও আপনার প্রোগ্রাম সার্ভারে চলতে থাকে এবং সেশন আবার চালু করা যায়: অ্যাপ নিজে থেকেই পুনরায় সংযুক্ত হয় এবং আপনি আপনার স্ক্রিন ফিরে পান।';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'এই হোস্টের প্রতিটি টার্মিনালের সার্ভারে নিজস্ব সেশন থাকে: “$name-1”, “$name-2”… (প্রথম খালি নম্বর), না থাকলে তৈরি হয় (শুরুর কমান্ড শুধু তৈরির সময় চলে)। সংযোগ হারালে: স্বয়ংক্রিয় পুনঃসংযোগ, ৪ মিনিটে সর্বোচ্চ ৮ বার চেষ্টা। বন্ধ করা টার্মিনাল তার সেশন সার্ভারে রেখে যায়: পরের টার্মিনাল সেটি খুঁজে পায়। $autoNoteসেশন বন্ধ না করে বেরোতে: ডিট্যাচ করুন (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d)।';
  }

  @override
  String get persistAutoNote =>
      'Auto সার্ভারে ইনস্টল করা প্রথম টুলটি নেয়; একটিও না থাকলে সাধারণ শেল।';

  @override
  String fillIn(String fields) {
    return 'পূরণ করুন: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'পূরণ করুন (সংরক্ষিত সেটিংস): $fields';
  }

  @override
  String get openSavedTip =>
      'সংরক্ষিত সেটিংস দিয়ে টার্মিনাল খোলে; আপনার পরিবর্তন ফর্মেই থাকে';

  @override
  String get openWithoutSave => 'সংরক্ষণ না করে টার্মিনাল খুলুন';

  @override
  String get openTerminal => 'টার্মিনাল খুলুন';

  @override
  String get newHostTitle => 'নতুন হোস্ট';

  @override
  String get unsavedBanner => '● অসংরক্ষিত পরিবর্তন';

  @override
  String get cancelChangesTip =>
      'পরিবর্তন বাতিল করুন: ফর্ম সংরক্ষিত সেটিংসে ফিরে যায়';

  @override
  String fillBeforeSave(String fields) {
    return 'সংরক্ষণের আগে পূরণ করুন: $fields';
  }

  @override
  String get displayName => 'প্রদর্শিত নাম';

  @override
  String get hostField => 'হোস্ট (নাম বা IPv4 / IPv6 ঠিকানা)';

  @override
  String get userField => 'ব্যবহারকারী';

  @override
  String get authTitle => 'প্রমাণীকরণ';

  @override
  String get authInherit => 'ডিফল্ট';

  @override
  String get authKey => 'SSH কী';

  @override
  String get authPassword => 'পাসওয়ার্ড';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir-এর কী';
  }

  @override
  String get privateKey => 'প্রাইভেট কী';

  @override
  String passphraseLabel(String store) {
    return 'পাসফ্রেজ ($store-এ রাখা হয়; খালি: কী-তে থাকলে জিজ্ঞাসা করা হয়)';
  }

  @override
  String passwordLabel(String store) {
    return 'পাসওয়ার্ড ($store-এ রাখা হয়; খালি: প্রতিটি সংযোগে জিজ্ঞাসা করা হয়)';
  }

  @override
  String get noPublicKey => 'পাশে কোনো পাবলিক কী (.pub) নেই';

  @override
  String get copyPublicKey => 'পাবলিক কী কপি করুন';

  @override
  String get publicKeyCopied => 'পাবলিক কী কপি হয়েছে';

  @override
  String get generateKey => 'নতুন কী তৈরি করুন';

  @override
  String inheritText(String value) {
    return 'ডিফল্ট প্রমাণীকরণ, সেটিংসে নির্ধারিত: $value।';
  }

  @override
  String defaultAuthKey(String path) {
    return 'কী $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir-এর স্ট্যান্ডার্ড কী (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, তারপর id_ecdsa, তারপর id_rsa চেষ্টা করে।';
  }

  @override
  String get fingerprintLabel => 'সার্ভারের ফিঙ্গারপ্রিন্ট:';

  @override
  String get fingerprintNone => 'প্রথম সংযোগে সংরক্ষিত হবে';

  @override
  String fingerprintSeen(String date) {
    return '· $date তারিখে দেখা';
  }

  @override
  String get forwardsTitle => 'এই হোস্টের ফরওয়ার্ডিং (SSH সেশনের ভিতরে)';

  @override
  String get forwardsNone =>
      'নেই। স্থানীয় (-L): এই মেশিনের একটি পোর্ট থেকে সার্ভারের দেখা কোনো ঠিকানায়; দূরবর্তী (-R): সার্ভারের একটি পোর্ট থেকে এই মেশিনে।';

  @override
  String get startupCommand => 'শুরুর কমান্ড';

  @override
  String get jumpHost => 'জাম্প হোস্ট (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (সেকেন্ড, 0: নেই)';

  @override
  String get themeAndFont => 'টার্মিনালের থিম ও ফন্ট';

  @override
  String get themeNight => 'রাত';

  @override
  String get themeLight => 'হালকা';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size পয়েন্ট';
  }

  @override
  String get fwdLocal => 'স্থানীয় -L';

  @override
  String get fwdRemote => 'দূরবর্তী -R';

  @override
  String get portHint => 'পোর্ট';

  @override
  String get destHostHint => 'গন্তব্য হোস্ট';

  @override
  String get hostOnlyProblem => 'শুধু হোস্ট: পোর্ট ডান দিকের ঘরে যায়';

  @override
  String get removeForward => 'ফরওয়ার্ডিং মুছুন';

  @override
  String get missName => 'প্রদর্শিত নাম';

  @override
  String get missHost => 'হোস্ট';

  @override
  String get missPort => 'একটি বৈধ পোর্ট';

  @override
  String get missUser => 'ব্যবহারকারী';

  @override
  String get missKey => 'প্রাইভেট কী';

  @override
  String get missForwards => 'ফরওয়ার্ডিং (পোর্ট ১ থেকে ৬৫৫৩৫, গন্তব্য হোস্ট)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS অ্যাকাউন্ট';

  @override
  String get apiTokenCreated => 'API টোকেন (পোর্টালে তৈরি)';

  @override
  String get saveToken => 'টোকেন সংরক্ষণ করুন';

  @override
  String allowedPorts(String ports) {
    return 'অনুমোদিত পোর্ট: $ports';
  }

  @override
  String get anonymousMode => 'বেনামি মোড (শুধু ssh, ২ মিনিটের সেশন)';

  @override
  String get tokenRemoved => 'টোকেন মোছা হয়েছে';

  @override
  String tokenSaved(String store) {
    return 'টোকেন $store-এ সংরক্ষিত হয়েছে';
  }

  @override
  String get cardResolver => 'DNS রিজলভার';

  @override
  String get resolverNote => 'গতির উপর রিজলভারের প্রভাব সবচেয়ে বেশি।';

  @override
  String get measuring => 'মাপা হচ্ছে…';

  @override
  String get measureAll => 'সব মাপুন';

  @override
  String get enterResolverIp => 'রিজলভারের IP ঠিকানা লিখুন, তারপর Enter চাপুন';

  @override
  String get invalidIp => 'অবৈধ IP ঠিকানা';

  @override
  String resolverUsed(String ip) {
    return 'রিজলভার $ip ব্যবহৃত হচ্ছে';
  }

  @override
  String resolverSystem(String addr) {
    return 'সিস্টেম ($addr)';
  }

  @override
  String get notFoundLower => 'পাওয়া যায়নি';

  @override
  String get resolverCustom => 'কাস্টম';

  @override
  String get customHint => 'রিজলভারের IP ঠিকানা, তারপর Enter';

  @override
  String get fasterResolver => 'আরও দ্রুত একটি রিজলভার';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best গড়ে $ms ms-এ উত্তর দেয়।\nআপনি যেটি ব্যবহার করছেন, সেই $current $status।\n\nবদলালে চলমান সেশন আবার খুলবে।';
  }

  @override
  String get notMeasured => 'মাপা হয়নি';

  @override
  String answersIn(int ms) {
    return '$ms ms-এ উত্তর দেয়';
  }

  @override
  String get answersBadly => 'ঠিকমতো উত্তর দেয় না';

  @override
  String staySame(String name) {
    return '$name-এই থাকুন';
  }

  @override
  String switchTo(String name) {
    return '$name-এ যান';
  }

  @override
  String systemNamed(String addr) {
    return 'সিস্টেম ($addr)';
  }

  @override
  String get noReplyFilter => 'উত্তর নেই (টানেল ফিল্টার হচ্ছে?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % হারিয়েছে';
  }

  @override
  String get cardSshAuth => 'ডিফল্ট SSH প্রমাণীকরণ';

  @override
  String get sshAuthNote =>
      '“ডিফল্ট” নির্ধারিত হোস্টগুলি এটি ব্যবহার করে (নতুন হোস্টের পছন্দ)।';

  @override
  String get cardApplication => 'অ্যাপ্লিকেশন';

  @override
  String get launchAtLogin =>
      'লগ ইনের সময় চালু করুন (উইন্ডো লুকানো, টানেল শুনছে)';

  @override
  String get stayMenuBar => 'উইন্ডো বন্ধ করলে মেনু বারে থাকুন';

  @override
  String get stayTray => 'উইন্ডো বন্ধ করলে বিজ্ঞপ্তি এলাকায় থাকুন';

  @override
  String get autoReconnect =>
      'সংযোগ চলাকালীন সেশন ভেঙে গেলে স্বয়ংক্রিয়ভাবে পুনরায় সংযুক্ত হোন';

  @override
  String get notifyOnDrop => 'টানেল বা সেশন ভেঙে গেলে বিজ্ঞপ্তি';

  @override
  String get cardAdvanced => 'উন্নত';

  @override
  String get parallel => 'সমান্তরালে';

  @override
  String get maxRate => 'সর্বোচ্চ অনুরোধ/সে';

  @override
  String get closeAfter => 'এর পরে সেশন বন্ধ করুন (সংযোগহীন মিনিট)';

  @override
  String get verboseLog => 'বিস্তারিত লগ';

  @override
  String get advancedNote =>
      'প্রতি সেকেন্ডে ৪০০ অনুরোধের বেশি হলে পাবলিক রিজলভার সার্ভারের ঠিকানার গতি সীমিত করে। এনকোডিং সঙ্গে সঙ্গে প্রযোজ্য হয় (সেশন আবার খোলে); অন্য সেটিংস পরের সেশন থেকে।';

  @override
  String get resolverSystemName => 'সিস্টেম';

  @override
  String get copiedClipboard => 'ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String get resume => 'আবার চালু করুন';

  @override
  String get reconnectPersistTip => 'পুনরায় সংযুক্ত হয়ে সেশন ফিরে পান';

  @override
  String get reconnectTip => 'পুনরায় সংযুক্ত হোন';

  @override
  String detachedTitle(String name) {
    return 'সেশন “$name” বিচ্ছিন্ন করা হয়েছে';
  }

  @override
  String detachedBody(String host) {
    return 'এটি $host-এ চলতে থাকে এবং আপনি যেখানে ছেড়েছিলেন সেখান থেকে আবার চালু করা যায়।';
  }

  @override
  String get resumeSession => 'সেশন আবার চালু করুন';

  @override
  String get statusConnectingDirect => 'সরাসরি সংযোগ হচ্ছে…';

  @override
  String get statusConnectingDns => 'DNS টানেল দিয়ে সংযোগ হচ্ছে…';

  @override
  String get statusViaDirect => 'সরাসরি SSH, DNS ছাড়া';

  @override
  String get statusViaDns => 'DNS টানেল দিয়ে';

  @override
  String statusFingerprint(String via) {
    return '$via · ফিঙ্গারপ্রিন্ট যাচাই করা হয়েছে';
  }

  @override
  String statusPersistent(String name) {
    return 'স্থায়ী সেশন “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'বেনামি সংযোগ $time পরে কেটে যাবে';
  }

  @override
  String get statusEnded => 'সেশন শেষ';

  @override
  String statusDetached(String name) {
    return 'সেশন “$name” বিচ্ছিন্ন';
  }

  @override
  String get statusOnServer => 'এটি সার্ভারে চলতে থাকে';

  @override
  String get statusFailed => 'সংযোগ ব্যর্থ';

  @override
  String get closeSshTip => 'SSH সেশন বন্ধ করুন';

  @override
  String endSessionTitle(String name) {
    return 'সেশন “$name” শেষ করবেন?';
  }

  @override
  String endSessionBody(String host) {
    return '$host-এ এই সেশনে চলা প্রোগ্রামগুলি বন্ধ হয়ে যাবে।';
  }

  @override
  String get endSessionNotConnected =>
      'ট্যাবটি সংযুক্ত নয়: এর জন্য একটি সংযোগ আবার খোলা হবে (সংরক্ষিত না থাকলে পাসওয়ার্ড বা পাসফ্রেজ জিজ্ঞাসা করা হবে)। ব্যর্থ হলেও ট্যাব বন্ধ হয়ে যায় এবং সেশন সার্ভারে থেকে যেতে পারে।';

  @override
  String get endButton => 'শেষ করুন';

  @override
  String get detachButton => 'বিচ্ছিন্ন করুন';

  @override
  String get detachTip =>
      'ট্যাব থাকে; সেশন সার্ভারে চলতে থাকে এবং আবার চালু করা যাবে';

  @override
  String endTip(String name) {
    return 'সার্ভারে সেশন “$name” থামায় এবং ট্যাব বন্ধ করে';
  }

  @override
  String get allTerminals => 'সব টার্মিনাল';

  @override
  String newTerminalTo(String host) {
    return '$host-এর জন্য নতুন টার্মিনাল';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH হোস্টে পূরণ করুন: $fields';
  }

  @override
  String get newTerminal => 'নতুন টার্মিনাল';

  @override
  String hostIncomplete(String host) {
    return '$host (সম্পূর্ণ করতে হবে)';
  }

  @override
  String get noHostMenu => 'কোনো হোস্ট নেই: “SSH হোস্ট”-এ যোগ করুন';

  @override
  String get noSession => 'কোনো SSH সেশন খোলা নেই';

  @override
  String get chooseHostDirect =>
      'একটি হোস্ট বাছুন: সরাসরি SSH সংযোগ, DNS টানেল ছাড়া।';

  @override
  String get chooseHostDns => 'একটি হোস্ট বাছুন: সংযোগ DNS টানেল দিয়ে যায়।';

  @override
  String get manageHosts => 'হোস্ট পরিচালনা করুন';

  @override
  String get prevTerminals => 'আগের টার্মিনাল';

  @override
  String get nextTerminals => 'পরের টার্মিনাল';

  @override
  String get toAdd => 'সম্পূর্ণ করতে হবে';

  @override
  String sayDetachedHost(String name, String host) {
    return 'সেশন “$name” বিচ্ছিন্ন করা হয়েছে: এটি $host-এ চলতে থাকে এবং আবার চালু করা যাবে (আবার চালু করুন বোতাম)।';
  }

  @override
  String sayDetached(String name) {
    return 'সেশন “$name” বিচ্ছিন্ন করা হয়েছে: এটি সার্ভারে চলতে থাকে এবং আবার চালু করা যাবে (আবার চালু করুন বোতাম)।';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'DNS টানেল দিয়ে $host:$port-এ সংযোগ হচ্ছে…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH সেশন $seconds s-এ স্থাপিত হয়েছে';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'স্থায়ী সেশন “$name” ($tool): সংযোগ হারালে এটি সার্ভারে চলতে থাকে এবং পুনঃসংযোগে আবার চালু হবে।';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit। সেশন “$name” সার্ভারে চলতে থাকে: আবার চালু করুন সেটি আবার খোলে ($seconds s-এর জন্য), আপনার টোকেন সীমা তুলে দেয়।';
  }

  @override
  String sayDisconnected(String name) {
    return 'সংযোগ বিচ্ছিন্ন। সেশন “$name” সার্ভারে চলতে থাকে এবং আবার চালু করা যাবে (আবার চালু করুন বোতাম)।';
  }

  @override
  String get sayConnectionLost => 'সংযোগ হারিয়েছে';

  @override
  String get sayEnded => 'সেশন শেষ।';

  @override
  String sayAnonLimit(String limit) {
    return '$limit। সীমাহীন সংযোগের জন্য সেটিংস › VPN-over-DNS অ্যাকাউন্টে আপনার টোকেন দিন এবং “বেনামি মোড” অচিহ্নিত করুন।';
  }

  @override
  String sayFailed(String error) {
    return 'ব্যর্থ: $error';
  }

  @override
  String sayJump(String host) {
    return '$host দিয়ে জাম্প…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port-এ সরাসরি সংযোগ (DNS টানেল ছাড়া)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'কী পাওয়া যায়নি: $path';
  }

  @override
  String askPassword(String host) {
    return '$host-এর পাসওয়ার্ড';
  }

  @override
  String askPassphrase(String path) {
    return 'কী $path-এর পাসফ্রেজ';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'কী $path পড়া যায় না: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host-এর কী বদলে গেছে!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host-এ প্রথম সংযোগ';
  }

  @override
  String get hostKeyChangedBody =>
      'উপস্থাপিত কী সংরক্ষিত কী থেকে আলাদা। এটি আক্রমণ (আড়ি পাতা) বা সার্ভার পুনরায় ইনস্টল হওয়া হতে পারে।';

  @override
  String get hostKeyFirstBody =>
      'গ্রহণ করার আগে সার্ভারের কী-এর ফিঙ্গারপ্রিন্ট যাচাই করুন:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'সংরক্ষিত: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'স্থানীয় ফরওয়ার্ডিং 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'পোর্ট $port-এর দূরবর্তী ফরওয়ার্ডিং সার্ভার প্রত্যাখ্যান করেছে';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'দূরবর্তী ফরওয়ার্ডিং: সার্ভারের পোর্ট $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'ফরওয়ার্ডিং $type $listen সম্ভব নয়: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries বার চেষ্টার পর ছেড়ে দেওয়া হয়েছে। সেশন “$name” সার্ভারে চলতে থাকে এবং আবার চালু করা যাবে (আবার চালু করুন বোতাম)।';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay s-এ পুনঃসংযোগ (চেষ্টা $n/$total), সেশন সার্ভারে চলতে থাকে এবং আবার চালু হবে…';
  }

  @override
  String sayEnding(String name) {
    return 'সার্ভারে সেশন “$name” শেষ করা হচ্ছে…';
  }

  @override
  String sayEndingNew(String name) {
    return 'সার্ভারে সেশন “$name” শেষ করা হচ্ছে (নতুন সংযোগ)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'সার্ভারে সেশন “$name” শেষ করতে একটি সংযোগ আবার খোলা হচ্ছে।';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host-এ সেশন “$name” শেষ করা যায়নি ($error): ট্যাব বন্ধ হয়েছে, কিন্তু সেটি সার্ভারে চলতে পারে (এই হোস্টে পরের সংযোগে এটি বিচ্ছিন্ন অবস্থায় আবার দেখা যাবে)।';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'পুনঃসংযোগ বাতিল। সেশন “$name” সার্ভারে চলতে থাকে এবং আবার চালু করা যাবে (আবার চালু করুন বোতাম)।';
  }

  @override
  String sayResuming(String name) {
    return 'সেশন “$name” আবার চালু হচ্ছে…';
  }

  @override
  String get errTooManyJumps => 'অনেক বেশি জাম্প (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'বেনামি মোডে সার্ভার প্রতিটি সংযোগ খোলার $seconds s পরে কেটে দেয়';
  }

  @override
  String logServiceError(String error) {
    return 'সেবা: $error';
  }

  @override
  String logStarting(int n) {
    return 'শুরু: শুরুতে $nটি টানেল';
  }

  @override
  String logCannotStart(String error) {
    return 'সেবা চালু করা যায়নি: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'সেটিংস প্রত্যাখ্যাত: $error';
  }

  @override
  String get logDirectOn =>
      'সরাসরি SSH: নতুন SSH সংযোগ DNS টানেল ছাড়া সরাসরি হোস্টে যায়';

  @override
  String get logDirectOff =>
      'DNS দিয়ে SSH: নতুন SSH সংযোগ DNS টানেল দিয়ে যায়';

  @override
  String get logTransportChanged =>
      'রিজলভার বা এনকোডিং বদলেছে: নতুন সেটিংস নিয়ে সেশন আবার খোলে';

  @override
  String get errLocalPort => 'স্থানীয় পোর্ট খোলা যায়নি';

  @override
  String logProbe(String encoding, String size) {
    return 'পরীক্ষা: $encoding $size বাছা হয়েছে';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS সেশন খোলা হচ্ছে (রিজলভার $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'বেনামি সেশন $id খুলেছে: শুধু ssh, প্রতি সংযোগে $seconds s';
  }

  @override
  String logOpened(int id, String ports) {
    return 'সেশন $id খুলেছে, অনুমোদিত পোর্ট: $ports';
  }

  @override
  String get logClosedForChange =>
      'রিজলভার বা এনকোডিং বদলাতে সেশন বন্ধ করা হয়েছে: আবার খোলা হচ্ছে';

  @override
  String logSessionFailed(String reason) {
    return 'সেশন ব্যর্থ: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'সেশন বন্ধ: $reason';
  }

  @override
  String get logAnonEnded =>
      'বেনামি সেশন শেষ: সর্বোচ্চ সময় পূর্ণ হয়েছে। সীমাহীন সেশনের জন্য সেটিংস › VPN-over-DNS অ্যাকাউন্টে আপনার টোকেন দিন।';

  @override
  String get notifAnonEndedTitle => 'বেনামি সেশন শেষ';

  @override
  String get notifAnonEndedBody =>
      'বেনামি সেশনের সর্বোচ্চ সময় পূর্ণ হয়েছে। আপনার টোকেন (সেটিংস › VPN-over-DNS অ্যাকাউন্ট) থাকলে সেশনের কোনো সীমা নেই।';

  @override
  String get notifDnsFailed => 'DNS সংযোগ সম্ভব নয়';

  @override
  String get notifDnsClosed => 'DNS সেশন বন্ধ হয়েছে';

  @override
  String get logReconnecting => 'স্বয়ংক্রিয় পুনঃসংযোগ…';

  @override
  String logServerMessage(String text) {
    return 'সার্ভারের বার্তা: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS সার্ভারের বার্তা';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'টানেল “$name” $bind:$port-এ শুনছে → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind-এ শোনা সম্ভব নয়: $error';
  }

  @override
  String get notifTunnelDown => 'টানেল অনুপলব্ধ';

  @override
  String logStream(int stream, String target) {
    return 'স্ট্রিম $stream $target-এর সাথে সংযুক্ত';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target-এ সংযোগ সার্ভার প্রত্যাখ্যান করেছে: $reason';
  }

  @override
  String get notifRefused => 'সংযোগ প্রত্যাখ্যাত';

  @override
  String logServiceStopped(String error) {
    return 'সেবা থেমেছে: $error';
  }

  @override
  String keyExists(String path) {
    return '$path আগে থেকেই আছে: রাখা হয়েছে (ওভাররাইট করা হয়নি)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ব্যর্থ হয়েছে: $error';
  }

  @override
  String keyCreated(String path) {
    return 'কী তৈরি হয়েছে: $path';
  }

  @override
  String logTray(String error) {
    return 'মেনু বারের আইকন অনুপলব্ধ: $error';
  }

  @override
  String get trayConnectedAnon => '● সংযুক্ত · বেনামি';

  @override
  String trayConnectedSession(String id) {
    return '● সংযুক্ত · সেশন $id';
  }

  @override
  String get trayConnecting => '◌ সংযোগ হচ্ছে…';

  @override
  String get trayIdle => '○ নিষ্ক্রিয়';

  @override
  String trayQuota(String used, String limit) {
    return 'এই মাসের ট্রাফিক: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'কোনো টানেল নেই';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · পোর্ট $port — $state';
  }

  @override
  String get trayOpenWindow => 'উইন্ডো খুলুন';

  @override
  String get trayQuit => 'VPN-over-DNS বন্ধ করুন';

  @override
  String get storeWindows => 'ক্রেডেনশিয়াল ম্যানেজার';

  @override
  String get storeMac => 'কিচেন';

  @override
  String get storeOther => 'সিস্টেম কিরিং';

  @override
  String get persistToolsAuto => 'tmux, screen বা zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
