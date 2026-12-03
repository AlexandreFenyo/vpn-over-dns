// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get tabTerminal => 'Τερματικό';

  @override
  String get tabHosts => 'Υπολογιστές SSH';

  @override
  String get tabTunnels => 'Τούνελ';

  @override
  String get tabSettings => 'Ρυθμίσεις';

  @override
  String get tabLog => 'Αρχείο καταγραφής';

  @override
  String get quotaReached => 'συμπληρώθηκε η μηνιαία ποσόστωση';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get paste => 'Επικόλληση';

  @override
  String get copy => 'Αντιγραφή';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Αποδοχή';

  @override
  String get refuse => 'Απόρριψη';

  @override
  String get replaceKey => 'Αντικατάσταση κλειδιού';

  @override
  String get none => 'Κανένα';

  @override
  String get requiredField => 'Υποχρεωτικό';

  @override
  String get portRange => 'Θύρα από 1 έως 65535';

  @override
  String get add => '+ Προσθήκη';

  @override
  String get forget => 'Διαγραφή από τη μνήμη';

  @override
  String get port => 'Θύρα';

  @override
  String get legendDown => 'λήψη';

  @override
  String get legendUp => 'αποστολή';

  @override
  String get stateConnected => 'Συνδεδεμένο';

  @override
  String stateAnonPerConn(int seconds) {
    return 'ανώνυμα · $seconds δ ανά σύνδεση';
  }

  @override
  String stateAnonCut(String time) {
    return 'ανώνυμα · αποκοπή σε $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'συνεδρία $id · $duration';
  }

  @override
  String get stateConnecting => 'Σύνδεση…';

  @override
  String get stateProbing => 'έλεγχος του επιλυτή';

  @override
  String get stateDirect => 'Άμεσο SSH';

  @override
  String get stateDirectSub => 'χωρίς τούνελ DNS · δρομολογημένο δίκτυο';

  @override
  String get stateIdle => 'Αναμονή';

  @override
  String get stateIdleSub => 'η συνεδρία ανοίγει στην πρώτη σύνδεση';

  @override
  String get connect => 'Σύνδεση';

  @override
  String get disconnect => 'Αποσύνδεση';

  @override
  String get directTipIdle =>
      'Όταν το δίκτυο δρομολογείται προς το Διαδίκτυο: τα νέα τερματικά SSH συνδέονται απευθείας στους κεντρικούς υπολογιστές, χωρίς DNS (πολύ ταχύτερα). Τα τούνελ της καρτέλας Τούνελ περνούν πάντα από το DNS.';

  @override
  String get directTipBusy =>
      'Αποσυνδέστε πρώτα τη συνεδρία DNS για να περάσετε σε άμεσο SSH';

  @override
  String get directLabel => 'Άμεσο SSH, χωρίς DNS (δρομολογημένο δίκτυο)';

  @override
  String get windowMinute => 'Τελευταίο λεπτό';

  @override
  String get windowHour => 'Τελευταία ώρα';

  @override
  String get windowDay => 'Τελευταία ημέρα';

  @override
  String get windowAll => 'Από την εκκίνηση';

  @override
  String get metricRtt => 'Χρόνος μετ’ επιστροφής';

  @override
  String get metricLoss => 'Απώλειες';

  @override
  String get metricQps => 'Αιτήματα/δ';

  @override
  String get metricInFlight => 'Σε εξέλιξη';

  @override
  String get metricEncoding => 'Κωδικοποίηση';

  @override
  String get metricResolver => 'Επιλυτής';

  @override
  String get systemLower => 'σύστημα';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening σε ακρόαση · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n συνδέσεις',
      one: '$n σύνδεση',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Κανένα τούνελ σε ακρόαση';

  @override
  String get listeningLower => 'σε ακρόαση';

  @override
  String get quotaMonth => 'Κίνηση του μήνα';

  @override
  String get quotaNote =>
      'λήψη + αποστολή μέσω τούνελ · μηδενίζεται την 1η του μήνα';

  @override
  String get gaugeUnit => 'KBIT/S · ΛΗΨΗ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Ρυθμός: $down kbit/s λήψη, $up kbit/s αποστολή';
  }

  @override
  String peakRate(String rate) {
    return 'κορύφωση $rate kbit/s';
  }

  @override
  String get appStopped => 'η εφαρμογή δεν εκτελούνταν';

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
    return '$h ω $m λ';
  }

  @override
  String durM(int m) {
    return '$m λ';
  }

  @override
  String durS(int s) {
    return '$s δ';
  }

  @override
  String get encTitle => 'Κωδικοποίηση των απαντήσεων DNS';

  @override
  String get encIntro =>
      'Τα δεδομένα που κατεβαίνουν από τον διακομιστή ταξιδεύουν μέσα σε απαντήσεις DNS. Η κωδικοποίηση ορίζει τη μορφή τους. Σε κάθε σύνδεση η εφαρμογή δοκιμάζει από την πιο αποδοτική ως την πιο ανεκτική και κρατά την πρώτη που ο επιλυτής σας αφήνει να περάσει αναλλοίωτη.';

  @override
  String get encRowRaw => 'ακατέργαστα byte: η ταχύτερη';

  @override
  String get encRowB64 =>
      'base64, αν ο επιλυτής αλλοιώνει τα μη εκτυπώσιμα byte';

  @override
  String get encRowAaaa =>
      'διευθύνσεις IPv6, αν οι απαντήσεις TXT φιλτράρονται';

  @override
  String get encRowA => 'διευθύνσεις IPv4: περνά παντού, η πιο αργή';

  @override
  String get encType => 'Τύπος';

  @override
  String get encThroughputHead => 'Ρυθμός. ';

  @override
  String get encThroughputBody =>
      'Οι στήλες δείχνουν τα ωφέλιμα δεδομένα ανά απάντηση. Ο ρυθμός λήψης είναι περίπου ανάλογος: με τον ίδιο αριθμό αιτημάτων, το txt-raw είναι περίπου 4,5 φορές ταχύτερο από το a. Η αντίθετη κατεύθυνση (128 byte ανά αίτημα) δεν εξαρτάται από την κωδικοποίηση.';

  @override
  String get enc1232Head => '1232 ή 512. ';

  @override
  String get enc1232Body =>
      'Μέγεθος απάντησης που αφήνει να περάσει η διαδρομή μέχρι εσάς: 1232 byte με EDNS, αλλιώς 512 (περίπου τρεις φορές μικρότερος ρυθμός).';

  @override
  String get encForceHead => 'Επιβολή κωδικοποίησης ';

  @override
  String get encForceBody =>
      '(Ρυθμίσεις › Για προχωρημένους) χρειάζεται μόνο αν το «auto» επιλέγει λάθος. Μια κωδικοποίηση πολύ φιλόδοξη για τον επιλυτή προκαλεί απώλειες ή καθόλου σύνδεση.';

  @override
  String get encNoSession =>
      'Καμία ανοιχτή συνεδρία: η κωδικοποίηση θα επιλεγεί στην επόμενη σύνδεση.';

  @override
  String get welcome => 'Καλώς ήρθατε στο VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Οι συνδέσεις TCP σας περνούν μέσα από το DNS, εκεί όπου όλα τα άλλα είναι αποκλεισμένα.';

  @override
  String get cardAccount => 'Με τον λογαριασμό μου';

  @override
  String get cardAccountText =>
      'Όλες οι επιτρεπόμενες θύρες, χωρίς χρονικό όριο. Δημιουργήστε ένα διακριτικό στην πύλη και επικολλήστε το εδώ.';

  @override
  String get cardAnon => 'Ανώνυμη δοκιμή';

  @override
  String get cardAnonText =>
      'Χωρίς λογαριασμό: μόνο ssh (θύρα 22), η συνεδρία διακόπτεται μετά από 2 λεπτά.';

  @override
  String get apiToken => 'Διακριτικό API';

  @override
  String get noTokenYet =>
      'Δεν έχετε ακόμη διακριτικό; Συνδεθείτε στην πύλη https://www.vpnoverdns.com με Google.';

  @override
  String get openPortal => 'Σύνδεση ή δημιουργία λογαριασμού';

  @override
  String get tokenRefusedTitle => 'Το διακριτικό απορρίφθηκε';

  @override
  String get tokenRefused =>
      'Αυτό το διακριτικό δεν ισχύει πλέον: διαγράφηκε ή διαγράφηκε ο λογαριασμός σας. Δημιουργήστε νέο διακριτικό στην πύλη και αποθηκεύστε το στο Ρυθμίσεις › Λογαριασμός VPN-over-DNS, ή περάστε σε ανώνυμη λειτουργία.';

  @override
  String get anonInfo =>
      'Η ανώνυμη δοκιμή ανοίγει μια συνεδρία 2 λεπτών προς τη θύρα 22 του υπολογιστή της επιλογής σας. Ένας δωρεάν λογαριασμός άρει αυτούς τους περιορισμούς.';

  @override
  String get pathTest => 'Δοκιμή της διαδρομής DNS';

  @override
  String get inProgress => 'σε εξέλιξη…';

  @override
  String testResult(String resolver, int ms) {
    return 'επιλυτής $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'καμία απάντηση';

  @override
  String get testingText =>
      'Μερικά αιτήματα προς τον διακομιστή VPN-over-DNS μέσω του επιλυτή σας…';

  @override
  String get testOkText => 'Ο διακομιστής απαντά μέσω του επιλυτή σας.';

  @override
  String get testFailText =>
      'Ο επιλυτής σας δεν προωθεί τα αιτήματα του τούνελ: επιλέξτε άλλον στις ρυθμίσεις.';

  @override
  String get continueButton => 'Συνέχεια';

  @override
  String get tokenInvalid =>
      'Μη έγκυρο διακριτικό: ξεκινά με vod3_ και προέρχεται από την πύλη';

  @override
  String get permanentTunnels => 'Μόνιμα τούνελ';

  @override
  String get tunnelsIntro =>
      'Τα τούνελ «κατά την εκκίνηση» μπαίνουν σε ακρόαση μόλις ξεκινήσει η εφαρμογή. Η συνεδρία DNS ανοίγει μόνο στην πρώτη τοπική σύνδεση και κλείνει ξανά μετά από μερικά λεπτά χωρίς σύνδεση.';

  @override
  String get newTunnelButton => '+ Νέο τούνελ';

  @override
  String get noTunnelExample =>
      'Κανένα τούνελ. Παράδειγμα: τοπική θύρα 2222 προς mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: ο λογαριασμός σας επιτρέπει μόνο τις θύρες $ports (η θύρα $port θα απορριφθεί). Οι θύρες ρυθμίζονται στην πύλη.';
  }

  @override
  String get colName => 'Όνομα';

  @override
  String get colLocal => 'Τοπική ακρόαση';

  @override
  String get colDest => 'Προορισμός';

  @override
  String get colAuto => 'Κατά την εκκίνηση';

  @override
  String get colState => 'Κατάσταση';

  @override
  String get colTraffic => 'Κίνηση';

  @override
  String get stoppedLower => 'σταματημένο';

  @override
  String get portBusy => 'η τοπική θύρα είναι κατειλημμένη';

  @override
  String get errorLower => 'σφάλμα';

  @override
  String cutSuffix(String time) {
    return ' · αποκοπή σε $time';
  }

  @override
  String get deleteTunnelTitle => 'Διαγραφή του τούνελ;';

  @override
  String deleteTunnelBody(String name) {
    return 'Το «$name» δεν θα είναι πλέον σε ακρόαση.';
  }

  @override
  String get newTunnelTitle => 'Νέο τούνελ';

  @override
  String get editTunnelTitle => 'Επεξεργασία τούνελ';

  @override
  String get tunnelNameHint => 'SSH σπιτιού';

  @override
  String get bindAddress => 'Διεύθυνση ακρόασης';

  @override
  String get localPort => 'Τοπική θύρα';

  @override
  String get bindHelp =>
      '127.0.0.1: μόνο αυτός ο υπολογιστής · 0.0.0.0: ολόκληρο το τοπικό δίκτυο.';

  @override
  String get destination => 'Προορισμός (όνομα ή διεύθυνση)';

  @override
  String get listenAtStart => 'Ακρόαση κατά την εκκίνηση της εφαρμογής';

  @override
  String get nameDestRequired => 'Το όνομα και ο προορισμός είναι υποχρεωτικά';

  @override
  String get portsBetween => 'Θύρες από 1 έως 65535';

  @override
  String get copyForSupport => 'Αντιγραφή για την υποστήριξη';

  @override
  String get logCopied => 'Το αρχείο καταγραφής αντιγράφηκε';

  @override
  String get searchLabel => 'Αναζήτηση';

  @override
  String get searchHint => 'όνομα, διεύθυνση…';

  @override
  String get unnamed => '(χωρίς όνομα)';

  @override
  String get unsavedChanges => 'Μη αποθηκευμένες αλλαγές';

  @override
  String get duplicateTip =>
      'Διπλασιασμός του κεντρικού υπολογιστή (όνομα με #1, #2…)';

  @override
  String get deleteHostTip => 'Διαγραφή του κεντρικού υπολογιστή';

  @override
  String get newHostButton => '+ Νέος κεντρικός υπολογιστής';

  @override
  String importTip(String path) {
    return 'Εισάγει τους κεντρικούς υπολογιστές από το $path';
  }

  @override
  String importButton(String path) {
    return 'Εισαγωγή του $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Προσθέστε έναν κεντρικό υπολογιστή ή εισαγάγετε το $path.';
  }

  @override
  String get hostBase => 'Υπολογιστής';

  @override
  String get deleteHostTitle => 'Διαγραφή του κεντρικού υπολογιστή;';

  @override
  String deleteHostBody(String name) {
    return 'Ο υπολογιστής «$name» και τα αποθηκευμένα μυστικά του θα διαγραφούν.';
  }

  @override
  String importNotFound(String path) {
    return 'Το $path δεν βρέθηκε';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Εισήχθησαν $n κεντρικοί υπολογιστές από το $path',
      one: 'Εισήχθη $n κεντρικός υπολογιστής από το $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Όχι';

  @override
  String get persistAuto => 'Αυτόματα (tmux, αλλιώς screen, αλλιώς zellij)';

  @override
  String get persistTitle => 'Μόνιμη συνεδρία στον διακομιστή';

  @override
  String get sessionName => 'Όνομα συνεδρίας';

  @override
  String get persistHelpOff =>
      'Με μια μόνιμη συνεδρία, τα προγράμματά σας συνεχίζουν να εκτελούνται στον διακομιστή όταν χαθεί η σύνδεση, και η συνεδρία μπορεί να συνεχιστεί: η εφαρμογή επανασυνδέεται μόνη της και βρίσκετε την οθόνη σας όπως την αφήσατε.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Κάθε τερματικό προς αυτόν τον κεντρικό υπολογιστή έχει τη δική του συνεδρία στον διακομιστή: «$name-1», «$name-2»… (ο πρώτος ελεύθερος αριθμός), που δημιουργείται αν δεν υπάρχει (η εντολή εκκίνησης εκτελείται μόνο κατά τη δημιουργία της). Αν χαθεί η σύνδεση: αυτόματη επανασύνδεση, έως 8 προσπάθειες σε 4 λεπτά. Ένα τερματικό που κλείνει αφήνει τη συνεδρία του στον διακομιστή: το επόμενο τερματικό τη βρίσκει. $autoNoteΓια έξοδο χωρίς κλείσιμο της συνεδρίας: αποκόλληση (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Το Αυτόματα επιλέγει το πρώτο εργαλείο που είναι εγκατεστημένο στον διακομιστή· αν δεν υπάρχει κανένα, ένα κανονικό κέλυφος.';

  @override
  String fillIn(String fields) {
    return 'Συμπληρώστε: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Συμπληρώστε (αποθηκευμένες ρυθμίσεις): $fields';
  }

  @override
  String get openSavedTip =>
      'Ανοίγει το τερματικό με τις αποθηκευμένες ρυθμίσεις· οι αλλαγές σας παραμένουν στη φόρμα';

  @override
  String get openWithoutSave => 'Άνοιγμα τερματικού χωρίς αποθήκευση';

  @override
  String get openTerminal => 'Άνοιγμα τερματικού';

  @override
  String get newHostTitle => 'Νέος κεντρικός υπολογιστής';

  @override
  String get unsavedBanner => '● Μη αποθηκευμένες αλλαγές';

  @override
  String get cancelChangesTip =>
      'Ακύρωση των αλλαγών: η φόρμα επιστρέφει στις αποθηκευμένες ρυθμίσεις';

  @override
  String fillBeforeSave(String fields) {
    return 'Συμπληρώστε πριν από την αποθήκευση: $fields';
  }

  @override
  String get displayName => 'Εμφανιζόμενο όνομα';

  @override
  String get hostField =>
      'Κεντρικός υπολογιστής (όνομα ή διεύθυνση IPv4 / IPv6)';

  @override
  String get userField => 'Χρήστης';

  @override
  String get authTitle => 'Έλεγχος ταυτότητας';

  @override
  String get authInherit => 'Προεπιλογή';

  @override
  String get authKey => 'Κλειδί SSH';

  @override
  String get authPassword => 'Κωδικός πρόσβασης';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Κλειδιά του $dir';
  }

  @override
  String get privateKey => 'Ιδιωτικό κλειδί';

  @override
  String passphraseLabel(String store) {
    return 'Φράση πρόσβασης (φυλάσσεται στην «$store»· κενό: ζητείται αν το κλειδί έχει)';
  }

  @override
  String passwordLabel(String store) {
    return 'Κωδικός πρόσβασης (φυλάσσεται στην «$store»· κενό: ζητείται σε κάθε σύνδεση)';
  }

  @override
  String get noPublicKey => 'δεν υπάρχει δημόσιο κλειδί (.pub) δίπλα';

  @override
  String get copyPublicKey => 'Αντιγραφή του δημόσιου κλειδιού';

  @override
  String get publicKeyCopied => 'Το δημόσιο κλειδί αντιγράφηκε';

  @override
  String get generateKey => 'Δημιουργία νέου κλειδιού';

  @override
  String inheritText(String value) {
    return 'Προεπιλεγμένος έλεγχος ταυτότητας, όπως ορίζεται στις Ρυθμίσεις: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'κλειδί $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'τυπικά κλειδιά του $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Δοκιμάζει το $path, μετά το id_ecdsa και το id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Αποτύπωμα του διακομιστή:';

  @override
  String get fingerprintNone => 'καταχωρίζεται στην πρώτη σύνδεση';

  @override
  String fingerprintSeen(String date) {
    return '· εμφανίστηκε στις $date';
  }

  @override
  String get forwardsTitle =>
      'Προωθήσεις αυτού του κεντρικού υπολογιστή (μέσα στη συνεδρία SSH)';

  @override
  String get forwardsNone =>
      'Καμία. Τοπική (-L): μια θύρα αυτού του υπολογιστή προς μια διεύθυνση που φαίνεται από τον διακομιστή · απομακρυσμένη (-R): μια θύρα του διακομιστή προς αυτόν τον υπολογιστή.';

  @override
  String get startupCommand => 'Εντολή εκκίνησης';

  @override
  String get jumpHost => 'Ενδιάμεσος κόμβος (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (δευτερόλεπτα, 0: κανένα)';

  @override
  String get themeAndFont => 'Θέμα και γραμματοσειρά του τερματικού';

  @override
  String get themeNight => 'Νύχτα';

  @override
  String get themeLight => 'Φωτεινό';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size στ.';
  }

  @override
  String get fwdLocal => 'Τοπική -L';

  @override
  String get fwdRemote => 'Απομακρυσμένη -R';

  @override
  String get portHint => 'θύρα';

  @override
  String get destHostHint => 'υπολογιστής προορισμού';

  @override
  String get hostOnlyProblem =>
      'Μόνο ο υπολογιστής: η θύρα μπαίνει στο πεδίο δεξιά';

  @override
  String get removeForward => 'Διαγραφή της προώθησης';

  @override
  String get missName => 'το εμφανιζόμενο όνομα';

  @override
  String get missHost => 'τον κεντρικό υπολογιστή';

  @override
  String get missPort => 'μια έγκυρη θύρα';

  @override
  String get missUser => 'τον χρήστη';

  @override
  String get missKey => 'το ιδιωτικό κλειδί';

  @override
  String get missForwards =>
      'τις προωθήσεις (θύρες από 1 έως 65535, υπολογιστής προορισμού)';

  @override
  String get cardAccountTitle => 'Λογαριασμός VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Διακριτικό API (δημιουργείται στην πύλη)';

  @override
  String get saveToken => 'Αποθήκευση του διακριτικού';

  @override
  String allowedPorts(String ports) {
    return 'Επιτρεπόμενες θύρες: $ports';
  }

  @override
  String get anonymousMode =>
      'Ανώνυμη λειτουργία (μόνο ssh, συνεδρίες 2 λεπτών)';

  @override
  String get tokenRemoved => 'Το διακριτικό διαγράφηκε';

  @override
  String tokenSaved(String store) {
    return 'Το διακριτικό αποθηκεύτηκε στην «$store»';
  }

  @override
  String get cardResolver => 'Επιλυτής DNS';

  @override
  String get resolverNote => 'Ο επιλυτής επηρεάζει περισσότερο τον ρυθμό.';

  @override
  String get measuring => 'Μέτρηση…';

  @override
  String get measureAll => 'Μέτρηση όλων';

  @override
  String get enterResolverIp =>
      'Πληκτρολογήστε τη διεύθυνση IP του επιλυτή και πατήστε Enter';

  @override
  String get invalidIp => 'Μη έγκυρη διεύθυνση IP';

  @override
  String resolverUsed(String ip) {
    return 'Χρησιμοποιείται ο επιλυτής $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Σύστημα ($addr)';
  }

  @override
  String get notFoundLower => 'δεν βρέθηκε';

  @override
  String get resolverCustom => 'Προσαρμοσμένος';

  @override
  String get customHint => 'διεύθυνση IP του επιλυτή, μετά Enter';

  @override
  String get fasterResolver => 'Ένας ταχύτερος επιλυτής';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return 'Ο $best απαντά κατά μέσο όρο σε $ms ms.\nΑυτός που χρησιμοποιείτε, ο $current, $status.\n\nΗ αλλαγή ανοίγει ξανά την τρέχουσα συνεδρία.';
  }

  @override
  String get notMeasured => 'δεν έχει μετρηθεί';

  @override
  String answersIn(int ms) {
    return 'απαντά σε $ms ms';
  }

  @override
  String get answersBadly => 'δεν απαντά σωστά';

  @override
  String staySame(String name) {
    return 'Παραμονή στον $name';
  }

  @override
  String switchTo(String name) {
    return 'Μετάβαση στον $name';
  }

  @override
  String systemNamed(String addr) {
    return 'σύστημα ($addr)';
  }

  @override
  String get noReplyFilter => 'καμία απάντηση (φιλτράρεται το τούνελ;)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % χαμένα';
  }

  @override
  String get cardSshAuth => 'Προεπιλεγμένος έλεγχος ταυτότητας SSH';

  @override
  String get sshAuthNote =>
      'Χρησιμοποιείται από τους υπολογιστές που έχουν ρυθμιστεί σε «Προεπιλογή» (η επιλογή των νέων υπολογιστών).';

  @override
  String get cardApplication => 'Εφαρμογή';

  @override
  String get launchAtLogin =>
      'Εκκίνηση κατά τη σύνδεση στο σύστημα (κρυφό παράθυρο, τούνελ σε ακρόαση)';

  @override
  String get stayMenuBar =>
      'Παραμονή στη γραμμή μενού όταν κλείνει το παράθυρο';

  @override
  String get stayTray =>
      'Παραμονή στην περιοχή ειδοποιήσεων όταν κλείνει το παράθυρο';

  @override
  String get autoReconnect =>
      'Αυτόματη επανασύνδεση αν διακοπεί η συνεδρία κατά τη διάρκεια μιας σύνδεσης';

  @override
  String get notifyOnDrop =>
      'Ειδοποίηση όταν διακόπτεται ένα τούνελ ή η συνεδρία';

  @override
  String get cardAdvanced => 'Για προχωρημένους';

  @override
  String get parallel => 'Παράλληλα';

  @override
  String get maxRate => 'Μέγ. αιτήματα/δ';

  @override
  String get closeAfter =>
      'Κλείσιμο της συνεδρίας μετά από (λεπτά χωρίς σύνδεση)';

  @override
  String get verboseLog => 'Αναλυτική καταγραφή';

  @override
  String get advancedNote =>
      'Πάνω από 400 αιτήματα ανά δευτερόλεπτο, οι δημόσιοι επιλυτές περιορίζουν τη διεύθυνση του διακομιστή. Η κωδικοποίηση εφαρμόζεται αμέσως (η συνεδρία ανοίγει ξανά)· οι υπόλοιπες ρυθμίσεις, στην επόμενη συνεδρία.';

  @override
  String get resolverSystemName => 'Σύστημα';

  @override
  String get copiedClipboard => 'Αντιγράφηκε στο πρόχειρο';

  @override
  String get resume => 'Συνέχιση';

  @override
  String get reconnectPersistTip => 'Επανασύνδεση και επαναφορά της συνεδρίας';

  @override
  String get reconnectTip => 'Επανασύνδεση';

  @override
  String detachedTitle(String name) {
    return 'Η συνεδρία «$name» αποκολλήθηκε';
  }

  @override
  String detachedBody(String host) {
    return 'Συνεχίζει να εκτελείται στον $host και μπορεί να συνεχιστεί από εκεί που την αφήσατε.';
  }

  @override
  String get resumeSession => 'Συνέχιση της συνεδρίας';

  @override
  String get statusConnectingDirect => 'άμεση σύνδεση…';

  @override
  String get statusConnectingDns => 'σύνδεση μέσω του τούνελ DNS…';

  @override
  String get statusViaDirect => 'άμεσο SSH, χωρίς DNS';

  @override
  String get statusViaDns => 'μέσω του τούνελ DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · το αποτύπωμα επαληθεύτηκε';
  }

  @override
  String statusPersistent(String name) {
    return 'μόνιμη συνεδρία «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'η ανώνυμη σύνδεση θα διακοπεί σε $time';
  }

  @override
  String get statusEnded => 'η συνεδρία τερματίστηκε';

  @override
  String statusDetached(String name) {
    return 'η συνεδρία «$name» αποκολλήθηκε';
  }

  @override
  String get statusOnServer => 'συνεχίζει να εκτελείται στον διακομιστή';

  @override
  String get statusFailed => 'η σύνδεση απέτυχε';

  @override
  String get closeSshTip => 'Κλείσιμο της συνεδρίας SSH';

  @override
  String endSessionTitle(String name) {
    return 'Τερματισμός της συνεδρίας «$name»;';
  }

  @override
  String endSessionBody(String host) {
    return 'Τα προγράμματα που εκτελούνται σε αυτή τη συνεδρία στον $host θα σταματήσουν.';
  }

  @override
  String get endSessionNotConnected =>
      'Η καρτέλα δεν είναι συνδεδεμένη: θα ανοίξει ξανά μια σύνδεση γι’ αυτό (ζητείται κωδικός πρόσβασης ή φράση πρόσβασης αν δεν είναι αποθηκευμένα). Αν αποτύχει, η καρτέλα κλείνει παρ’ όλα αυτά και η συνεδρία μπορεί να παραμείνει στον διακομιστή.';

  @override
  String get endButton => 'Τερματισμός';

  @override
  String get detachButton => 'Αποκόλληση';

  @override
  String get detachTip =>
      'Η καρτέλα παραμένει· η συνεδρία συνεχίζει στον διακομιστή και μπορεί να συνεχιστεί αργότερα';

  @override
  String endTip(String name) {
    return 'Σταματά τη συνεδρία «$name» στον διακομιστή και κλείνει την καρτέλα';
  }

  @override
  String get allTerminals => 'Όλα τα τερματικά';

  @override
  String newTerminalTo(String host) {
    return 'Νέο τερματικό προς τον $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Συμπληρώστε στους Υπολογιστές SSH: $fields';
  }

  @override
  String get newTerminal => 'Νέο τερματικό';

  @override
  String hostIncomplete(String host) {
    return '$host (προς συμπλήρωση)';
  }

  @override
  String get noHostMenu =>
      'Κανένας υπολογιστής: προσθέστε στην καρτέλα «Υπολογιστές SSH»';

  @override
  String get noSession => 'Καμία ανοιχτή συνεδρία SSH';

  @override
  String get chooseHostDirect =>
      'Επιλέξτε έναν υπολογιστή: άμεση σύνδεση SSH, χωρίς το τούνελ DNS.';

  @override
  String get chooseHostDns =>
      'Επιλέξτε έναν υπολογιστή: η σύνδεση περνά από το τούνελ DNS.';

  @override
  String get manageHosts => 'Διαχείριση υπολογιστών';

  @override
  String get prevTerminals => 'Προηγούμενα τερματικά';

  @override
  String get nextTerminals => 'Επόμενα τερματικά';

  @override
  String get toAdd => 'προς συμπλήρωση';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Η συνεδρία «$name» αποκολλήθηκε: συνεχίζει να εκτελείται στον $host και μπορεί να συνεχιστεί (κουμπί Συνέχιση).';
  }

  @override
  String sayDetached(String name) {
    return 'Η συνεδρία «$name» αποκολλήθηκε: συνεχίζει να εκτελείται στον διακομιστή και μπορεί να συνεχιστεί (κουμπί Συνέχιση).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Σύνδεση στον $host:$port μέσω του τούνελ DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Η συνεδρία SSH εδραιώθηκε σε $seconds δ';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Μόνιμη συνεδρία «$name» ($tool): αν χαθεί η σύνδεση, συνεχίζει να εκτελείται στον διακομιστή και θα συνεχιστεί κατά την επανασύνδεση.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Η συνεδρία «$name» συνεχίζει να εκτελείται στον διακομιστή: η Συνέχιση την ανοίγει ξανά (για $seconds δ), το διακριτικό σας άρει το όριο.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Αποσυνδέθηκε. Η συνεδρία «$name» συνεχίζει να εκτελείται στον διακομιστή και μπορεί να συνεχιστεί (κουμπί Συνέχιση).';
  }

  @override
  String get sayConnectionLost => 'Η σύνδεση χάθηκε';

  @override
  String get sayEnded => 'Η συνεδρία τερματίστηκε.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Για συνδέσεις χωρίς όριο, εισαγάγετε το διακριτικό σας στις Ρυθμίσεις › Λογαριασμός VPN-over-DNS και απενεργοποιήστε την «Ανώνυμη λειτουργία».';
  }

  @override
  String sayFailed(String error) {
    return 'Αποτυχία: $error';
  }

  @override
  String sayJump(String host) {
    return 'Ενδιάμεση σύνδεση μέσω του $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Άμεση σύνδεση στον $host:$port (χωρίς το τούνελ DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Το κλειδί δεν βρέθηκε: $path';
  }

  @override
  String askPassword(String host) {
    return 'Κωδικός πρόσβασης για τον $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Φράση πρόσβασης του κλειδιού $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Το κλειδί $path δεν διαβάζεται: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Το κλειδί του $host άλλαξε!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Πρώτη σύνδεση στον $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Το κλειδί που παρουσιάστηκε διαφέρει από το αποθηκευμένο. Μπορεί να πρόκειται για επίθεση (υποκλοπή) ή για επανεγκατάσταση του διακομιστή.';

  @override
  String get hostKeyFirstBody =>
      'Ελέγξτε το αποτύπωμα του κλειδιού του διακομιστή πριν το αποδεχτείτε:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Αποθηκευμένο: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Τοπική προώθηση 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Η απομακρυσμένη προώθηση της θύρας $port απορρίφθηκε από τον διακομιστή';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Απομακρυσμένη προώθηση της θύρας $listen του διακομιστή → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Η προώθηση $type $listen δεν ήταν δυνατή: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: εγκατάλειψη μετά από $tries προσπάθειες. Η συνεδρία «$name» συνεχίζει να εκτελείται στον διακομιστή και μπορεί να συνεχιστεί (κουμπί Συνέχιση).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: επανασύνδεση σε $delay δ (προσπάθεια $n/$total), η συνεδρία συνεχίζει να εκτελείται στον διακομιστή και θα συνεχιστεί…';
  }

  @override
  String sayEnding(String name) {
    return 'Τερματισμός της συνεδρίας «$name» στον διακομιστή…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Τερματισμός της συνεδρίας «$name» στον διακομιστή (νέα σύνδεση)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Για να τερματιστεί η συνεδρία «$name» στον διακομιστή, ανοίγει ξανά μια σύνδεση.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Η συνεδρία «$name» στον $host δεν μπόρεσε να τερματιστεί ($error): η καρτέλα έκλεισε, αλλά η συνεδρία μπορεί να συνεχίζει στον διακομιστή (θα εμφανιστεί ξανά ως αποκολλημένη στην επόμενη σύνδεση σε αυτόν τον υπολογιστή).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Η επανασύνδεση ακυρώθηκε. Η συνεδρία «$name» συνεχίζει να εκτελείται στον διακομιστή και μπορεί να συνεχιστεί (κουμπί Συνέχιση).';
  }

  @override
  String sayResuming(String name) {
    return 'Συνέχιση της συνεδρίας «$name»…';
  }

  @override
  String get errTooManyJumps => 'πάρα πολλοί ενδιάμεσοι κόμβοι (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Στην ανώνυμη λειτουργία, κάθε σύνδεση διακόπτεται από τον διακομιστή $seconds δ μετά το άνοιγμά της';
  }

  @override
  String logServiceError(String error) {
    return 'Υπηρεσία: $error';
  }

  @override
  String logStarting(int n) {
    return 'Εκκίνηση: $n τούνελ κατά την εκκίνηση';
  }

  @override
  String logCannotStart(String error) {
    return 'Αδυναμία εκκίνησης της υπηρεσίας: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Οι ρυθμίσεις απορρίφθηκαν: $error';
  }

  @override
  String get logDirectOn =>
      'Άμεσο SSH: οι νέες συνδέσεις SSH πηγαίνουν απευθείας στους υπολογιστές, χωρίς το τούνελ DNS';

  @override
  String get logDirectOff =>
      'SSH μέσω DNS: οι νέες συνδέσεις SSH περνούν από το τούνελ DNS';

  @override
  String get logTransportChanged =>
      'Ο επιλυτής ή η κωδικοποίηση άλλαξε: η συνεδρία ανοίγει ξανά με τη νέα ρύθμιση';

  @override
  String get errLocalPort => 'η τοπική θύρα δεν μπόρεσε να ανοίξει';

  @override
  String logProbe(String encoding, String size) {
    return 'Έλεγχος: επιλέχθηκε $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Άνοιγμα της συνεδρίας DNS (επιλυτής $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Η ανώνυμη συνεδρία $id άνοιξε: μόνο ssh, $seconds δ ανά σύνδεση';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Η συνεδρία $id άνοιξε, επιτρεπόμενες θύρες: $ports';
  }

  @override
  String get logClosedForChange =>
      'Η συνεδρία έκλεισε για αλλαγή επιλυτή ή κωδικοποίησης: νέο άνοιγμα';

  @override
  String logSessionFailed(String reason) {
    return 'Αποτυχία της συνεδρίας: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Η συνεδρία έκλεισε: $reason';
  }

  @override
  String get logAnonEnded =>
      'Η ανώνυμη συνεδρία τερματίστηκε: συμπληρώθηκε η μέγιστη διάρκεια. Εισαγάγετε το διακριτικό σας στις Ρυθμίσεις › Λογαριασμός VPN-over-DNS για συνεδρίες χωρίς όριο.';

  @override
  String get notifAnonEndedTitle => 'Η ανώνυμη συνεδρία τερματίστηκε';

  @override
  String get notifAnonEndedBody =>
      'Συμπληρώθηκε η μέγιστη διάρκεια της ανώνυμης συνεδρίας. Με το διακριτικό σας (Ρυθμίσεις › Λογαριασμός VPN-over-DNS), οι συνεδρίες δεν έχουν όριο.';

  @override
  String get notifDnsFailed => 'Αδυναμία σύνδεσης DNS';

  @override
  String get notifDnsClosed => 'Η συνεδρία DNS έκλεισε';

  @override
  String get logReconnecting => 'Αυτόματη επανασύνδεση…';

  @override
  String logServerMessage(String text) {
    return 'Μήνυμα του διακομιστή: $text';
  }

  @override
  String get notifServerMessage => 'Μήνυμα του διακομιστή VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Το τούνελ «$name» είναι σε ακρόαση στο $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Αδυναμία ακρόασης στο $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Το τούνελ δεν είναι διαθέσιμο';

  @override
  String logStream(int stream, String target) {
    return 'Η ροή $stream συνδέθηκε στο $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Η σύνδεση στο $target απορρίφθηκε από τον διακομιστή: $reason';
  }

  @override
  String get notifRefused => 'Η σύνδεση απορρίφθηκε';

  @override
  String logServiceStopped(String error) {
    return 'Η υπηρεσία σταμάτησε: $error';
  }

  @override
  String keyExists(String path) {
    return 'Το $path υπάρχει ήδη: διατηρήθηκε (δεν αντικαταστάθηκε)';
  }

  @override
  String keygenFailed(String error) {
    return 'Το ssh-keygen απέτυχε: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Το κλειδί δημιουργήθηκε: $path';
  }

  @override
  String logTray(String error) {
    return 'Το εικονίδιο της γραμμής μενού δεν είναι διαθέσιμο: $error';
  }

  @override
  String get trayConnectedAnon => '● Συνδεδεμένο · ανώνυμα';

  @override
  String trayConnectedSession(String id) {
    return '● Συνδεδεμένο · συνεδρία $id';
  }

  @override
  String get trayConnecting => '◌ Σύνδεση…';

  @override
  String get trayIdle => '○ Αναμονή';

  @override
  String trayQuota(String used, String limit) {
    return 'Κίνηση του μήνα: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Κανένα τούνελ';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Άνοιγμα παραθύρου';

  @override
  String get trayQuit => 'Έξοδος από το VPN-over-DNS';

  @override
  String get storeWindows => 'Διαχείριση διαπιστευτηρίων';

  @override
  String get storeMac => 'Κλειδοθήκη';

  @override
  String get storeOther => 'κλειδοθήκη του συστήματος';

  @override
  String get persistToolsAuto => 'tmux, screen ή zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
