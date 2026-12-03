// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hosturi SSH';

  @override
  String get tabTunnels => 'Tuneluri';

  @override
  String get tabSettings => 'Setări';

  @override
  String get tabLog => 'Jurnal';

  @override
  String get quotaReached => 'cota lunară atinsă';

  @override
  String get cancel => 'Anulează';

  @override
  String get save => 'Salvează';

  @override
  String get delete => 'Șterge';

  @override
  String get edit => 'Modifică';

  @override
  String get paste => 'Lipește';

  @override
  String get copy => 'Copiază';

  @override
  String get close => 'Închide';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Acceptă';

  @override
  String get refuse => 'Refuză';

  @override
  String get replaceKey => 'Înlocuiește cheia';

  @override
  String get none => 'Niciunul';

  @override
  String get requiredField => 'Obligatoriu';

  @override
  String get portRange => 'Port de la 1 la 65535';

  @override
  String get add => '+ Adaugă';

  @override
  String get forget => 'Uită';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'recepție';

  @override
  String get legendUp => 'transmisie';

  @override
  String get stateConnected => 'Conectat';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonim · $seconds s pe conexiune';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonim · întrerupere $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesiunea $id · $duration';
  }

  @override
  String get stateConnecting => 'Se conectează…';

  @override
  String get stateProbing => 'sondarea resolverului';

  @override
  String get stateDirect => 'SSH direct';

  @override
  String get stateDirectSub => 'fără tunel DNS · rețea rutată';

  @override
  String get stateIdle => 'În repaus';

  @override
  String get stateIdleSub => 'sesiune deschisă la prima conexiune';

  @override
  String get connect => 'Conectează';

  @override
  String get disconnect => 'Deconectează';

  @override
  String get directTipIdle =>
      'Când rețeaua este rutată spre Internet: noile terminale SSH se conectează direct la hosturi, fără DNS (mult mai rapid). Tunelurile din fila Tuneluri trec întotdeauna prin DNS.';

  @override
  String get directTipBusy =>
      'Deconectați mai întâi sesiunea DNS pentru a trece la SSH direct';

  @override
  String get directLabel => 'SSH direct, fără DNS (rețea rutată)';

  @override
  String get windowMinute => 'Ultimul minut';

  @override
  String get windowHour => 'Ultima oră';

  @override
  String get windowDay => 'Ultima zi';

  @override
  String get windowAll => 'De la lansare';

  @override
  String get metricRtt => 'Timp de răspuns';

  @override
  String get metricLoss => 'Pierderi';

  @override
  String get metricQps => 'Cereri/s';

  @override
  String get metricInFlight => 'În zbor';

  @override
  String get metricEncoding => 'Codificare';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'sistem';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening în ascultare · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de conexiuni',
      few: '$n conexiuni',
      one: '$n conexiune',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Niciun tunel în ascultare';

  @override
  String get listeningLower => 'în ascultare';

  @override
  String get quotaMonth => 'Trafic în această lună';

  @override
  String get quotaNote =>
      'recepție + transmisie în tunel · resetat pe 1 ale lunii';

  @override
  String get gaugeUnit => 'KBIT/S · RECEPȚIE';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Viteză: $down kbit/s recepție, $up kbit/s transmisie';
  }

  @override
  String peakRate(String rate) {
    return 'vârf $rate kbit/s';
  }

  @override
  String get appStopped => 'aplicație oprită';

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
    return '$h h $m min';
  }

  @override
  String durM(int m) {
    return '$m min';
  }

  @override
  String durS(int s) {
    return '$s s';
  }

  @override
  String get encTitle => 'Codificarea răspunsurilor DNS';

  @override
  String get encIntro =>
      'Datele care coboară de la server circulă în răspunsurile DNS. Codificarea stabilește forma lor. La fiecare conexiune, aplicația încearcă de la cea mai eficientă la cea mai tolerantă și o păstrează pe prima pe care resolverul dumneavoastră o lasă să treacă intactă.';

  @override
  String get encRowRaw => 'octeți bruți: cea mai rapidă';

  @override
  String get encRowB64 => 'base64, dacă resolverul alterează octeții negrafici';

  @override
  String get encRowAaaa => 'adrese IPv6, dacă răspunsurile TXT sunt filtrate';

  @override
  String get encRowA => 'adrese IPv4: trece peste tot, cea mai lentă';

  @override
  String get encType => 'Tip';

  @override
  String get encThroughputHead => 'Viteză. ';

  @override
  String get encThroughputBody =>
      'Coloanele arată datele utile pe răspuns. Viteza de descărcare le este aproximativ proporțională: la același număr de cereri, txt-raw este de circa 4,5 ori mai rapid decât a. Sensul ascendent (128 de octeți pe cerere) nu depinde de codificare.';

  @override
  String get enc1232Head => '1232 sau 512. ';

  @override
  String get enc1232Body =>
      'Dimensiunea răspunsului pe care o lasă să treacă calea până la dumneavoastră: 1232 de octeți cu EDNS, altfel 512 (de circa trei ori mai puțină viteză).';

  @override
  String get encForceHead => 'Forțarea unei codificări ';

  @override
  String get encForceBody =>
      '(Setări › Avansat) este utilă doar dacă „auto” alege prost. O codificare prea ambițioasă pentru resolver duce la pierderi sau la lipsa totală a conexiunii.';

  @override
  String get encNoSession =>
      'Nicio sesiune deschisă: codificarea va fi aleasă la următoarea conexiune.';

  @override
  String get welcome => 'Bun venit în VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Conexiunile dumneavoastră TCP trec prin DNS, acolo unde restul este blocat.';

  @override
  String get cardAccount => 'Cu contul meu';

  @override
  String get cardAccountText =>
      'Toate porturile dumneavoastră permise, fără limită de durată. Creați un token pe portal, apoi lipiți-l aici.';

  @override
  String get cardAnon => 'Încercare anonimă';

  @override
  String get cardAnonText =>
      'Fără cont: doar ssh (portul 22), sesiune întreruptă după 2 minute.';

  @override
  String get apiToken => 'Token API';

  @override
  String get noTokenYet =>
      'Nu aveți încă un token? Conectați-vă la portalul https://www.vpnoverdns.com cu Google.';

  @override
  String get openPortal => 'Conectează-te sau creează un cont';

  @override
  String get tokenRefusedTitle => 'Token refuzat';

  @override
  String get tokenRefused =>
      'Acest token nu mai este valabil: a fost șters sau contul dvs. a fost șters. Creați un token nou pe portal și salvați-l în Setări › Cont VPN-over-DNS sau treceți în modul anonim.';

  @override
  String get anonInfo =>
      'Încercarea anonimă deschide o sesiune de 2 minute către portul 22 al mașinii alese de dumneavoastră. Un cont gratuit ridică aceste limite.';

  @override
  String get pathTest => 'Testul căii DNS';

  @override
  String get inProgress => 'în curs…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'niciun răspuns';

  @override
  String get testingText =>
      'Câteva cereri către serverul VPN-over-DNS prin resolverul dumneavoastră…';

  @override
  String get testOkText => 'Serverul răspunde prin resolverul dumneavoastră.';

  @override
  String get testFailText =>
      'Resolverul dumneavoastră nu retransmite cererile tunelului: alegeți altul în setări.';

  @override
  String get continueButton => 'Continuă';

  @override
  String get tokenInvalid =>
      'Token invalid: începe cu vod3_ și provine de pe portal';

  @override
  String get permanentTunnels => 'Tuneluri permanente';

  @override
  String get tunnelsIntro =>
      'Tunelurile „la pornire” ascultă de la lansarea aplicației. Sesiunea DNS se deschide abia la prima conexiune locală, apoi se închide după câteva minute fără conexiune.';

  @override
  String get newTunnelButton => '+ Tunel nou';

  @override
  String get noTunnelExample =>
      'Niciun tunel. Exemplu: port local 2222 către mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name”: contul dumneavoastră permite doar porturile $ports (portul $port va fi refuzat). Porturile se setează pe portal.';
  }

  @override
  String get colName => 'Nume';

  @override
  String get colLocal => 'Ascultare locală';

  @override
  String get colDest => 'Destinație';

  @override
  String get colAuto => 'La pornire';

  @override
  String get colState => 'Stare';

  @override
  String get colTraffic => 'Trafic';

  @override
  String get stoppedLower => 'oprit';

  @override
  String get portBusy => 'port local ocupat';

  @override
  String get errorLower => 'eroare';

  @override
  String cutSuffix(String time) {
    return ' · întrerupere $time';
  }

  @override
  String get deleteTunnelTitle => 'Ștergeți tunelul?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name” nu va mai asculta.';
  }

  @override
  String get newTunnelTitle => 'Tunel nou';

  @override
  String get editTunnelTitle => 'Modificare tunel';

  @override
  String get tunnelNameHint => 'SSH acasă';

  @override
  String get bindAddress => 'Adresă de ascultare';

  @override
  String get localPort => 'Port local';

  @override
  String get bindHelp =>
      '127.0.0.1: doar această mașină; 0.0.0.0: toată rețeaua locală.';

  @override
  String get destination => 'Destinație (nume sau adresă)';

  @override
  String get listenAtStart => 'Ascultă la pornirea aplicației';

  @override
  String get nameDestRequired => 'Numele și destinația sunt obligatorii';

  @override
  String get portsBetween => 'Porturi între 1 și 65535';

  @override
  String get copyForSupport => 'Copiază pentru suport';

  @override
  String get logCopied => 'Jurnal copiat';

  @override
  String get searchLabel => 'Caută';

  @override
  String get searchHint => 'nume, adresă…';

  @override
  String get unnamed => '(fără nume)';

  @override
  String get unsavedChanges => 'Modificări nesalvate';

  @override
  String get duplicateTip => 'Duplică hostul (numele urmat de #1, #2…)';

  @override
  String get deleteHostTip => 'Șterge hostul';

  @override
  String get newHostButton => '+ Host nou';

  @override
  String importTip(String path) {
    return 'Importă hosturile din $path';
  }

  @override
  String importButton(String path) {
    return 'Importă $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Adăugați un host sau importați fișierul $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Ștergeți hostul?';

  @override
  String deleteHostBody(String name) {
    return '„$name” și secretele sale salvate vor fi șterse.';
  }

  @override
  String importNotFound(String path) {
    return '$path nu a fost găsit';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de hosturi importate din $path',
      few: '$n hosturi importate din $path',
      one: '$n host importat din $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nu';

  @override
  String get persistAuto => 'Auto (tmux, altfel screen, altfel zellij)';

  @override
  String get persistTitle => 'Sesiune persistentă pe server';

  @override
  String get sessionName => 'Numele sesiunii';

  @override
  String get persistHelpOff =>
      'Cu o sesiune persistentă, programele dumneavoastră continuă să ruleze pe server când conexiunea se pierde, iar sesiunea poate fi reluată: aplicația se reconectează singură și vă regăsiți ecranul.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Fiecare terminal către acest host are propria sesiune pe server: „$name-1”, „$name-2”… (primul număr liber), creată dacă nu există (comanda de pornire se execută doar la crearea ei). Conexiune pierdută: reconectare automată, până la 8 încercări în 4 minute. Un terminal închis își lasă sesiunea pe server: următorul terminal o regăsește. ${autoNote}Pentru a ieși fără a închide sesiunea: detașați (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto alege primul instrument instalat pe server; dacă nu există niciunul, un shell obișnuit.';

  @override
  String fillIn(String fields) {
    return 'De completat: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'De completat (setări salvate): $fields';
  }

  @override
  String get openSavedTip =>
      'Deschide terminalul cu setările salvate; modificările dumneavoastră rămân în formular';

  @override
  String get openWithoutSave => 'Deschide un terminal fără a salva';

  @override
  String get openTerminal => 'Deschide un terminal';

  @override
  String get newHostTitle => 'Host nou';

  @override
  String get unsavedBanner => '● Modificări nesalvate';

  @override
  String get cancelChangesTip =>
      'Anulează modificările: formularul revine la setările salvate';

  @override
  String fillBeforeSave(String fields) {
    return 'De completat înainte de salvare: $fields';
  }

  @override
  String get displayName => 'Nume afișat';

  @override
  String get hostField => 'Host (nume sau adresă IPv4 / IPv6)';

  @override
  String get userField => 'Utilizator';

  @override
  String get authTitle => 'Autentificare';

  @override
  String get authInherit => 'Implicit';

  @override
  String get authKey => 'Cheie SSH';

  @override
  String get authPassword => 'Parolă';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Cheile din $dir';
  }

  @override
  String get privateKey => 'Cheie privată';

  @override
  String passphraseLabel(String store) {
    return 'Frază de acces (păstrată în $store; gol: cerută dacă cheia are una)';
  }

  @override
  String passwordLabel(String store) {
    return 'Parolă (păstrată în $store; gol: cerută la fiecare conexiune)';
  }

  @override
  String get noPublicKey => 'nicio cheie publică (.pub) alături';

  @override
  String get copyPublicKey => 'Copiază cheia publică';

  @override
  String get publicKeyCopied => 'Cheie publică copiată';

  @override
  String get generateKey => 'Generează o cheie nouă';

  @override
  String inheritText(String value) {
    return 'Autentificare implicită, setată în Setări: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'cheia $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'cheile standard din $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Încearcă $path, apoi id_ecdsa și id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Amprenta serverului:';

  @override
  String get fingerprintNone => 'salvată la prima conexiune';

  @override
  String fingerprintSeen(String date) {
    return '· văzută la $date';
  }

  @override
  String get forwardsTitle => 'Redirecționările acestui host (în sesiunea SSH)';

  @override
  String get forwardsNone =>
      'Niciuna. Locală (-L): un port al acestei mașini către o adresă văzută de server; la distanță (-R): un port al serverului către această mașină.';

  @override
  String get startupCommand => 'Comandă la pornire';

  @override
  String get jumpHost => 'Host intermediar (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (secunde, 0: niciunul)';

  @override
  String get themeAndFont => 'Tema și fontul terminalului';

  @override
  String get themeNight => 'Noapte';

  @override
  String get themeLight => 'Luminoasă';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size puncte';
  }

  @override
  String get fwdLocal => 'Locală -L';

  @override
  String get fwdRemote => 'La distanță -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'host de destinație';

  @override
  String get hostOnlyProblem =>
      'Doar hostul: portul merge în câmpul din dreapta';

  @override
  String get removeForward => 'Elimină redirecționarea';

  @override
  String get missName => 'numele afișat';

  @override
  String get missHost => 'hostul';

  @override
  String get missPort => 'un port valid';

  @override
  String get missUser => 'utilizatorul';

  @override
  String get missKey => 'cheia privată';

  @override
  String get missForwards =>
      'redirecționările (porturi de la 1 la 65535, host de destinație)';

  @override
  String get cardAccountTitle => 'Cont VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token API (creat pe portal)';

  @override
  String get saveToken => 'Salvează tokenul';

  @override
  String allowedPorts(String ports) {
    return 'Porturi permise: $ports';
  }

  @override
  String get anonymousMode => 'Mod anonim (doar ssh, sesiuni de 2 minute)';

  @override
  String get tokenRemoved => 'Token eliminat';

  @override
  String tokenSaved(String store) {
    return 'Token salvat în $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'Resolverul influențează cel mai mult viteza.';

  @override
  String get measuring => 'Se măsoară…';

  @override
  String get measureAll => 'Măsoară tot';

  @override
  String get enterResolverIp =>
      'Introduceți adresa IP a resolverului, apoi Enter';

  @override
  String get invalidIp => 'Adresă IP invalidă';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip utilizat';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistem ($addr)';
  }

  @override
  String get notFoundLower => 'negăsit';

  @override
  String get resolverCustom => 'Personalizat';

  @override
  String get customHint => 'adresa IP a resolverului, apoi Enter';

  @override
  String get fasterResolver => 'Un resolver mai rapid';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best răspunde în medie în $ms ms.\nCel pe care îl folosiți, $current, $status.\n\nSchimbarea redeschide sesiunea în curs.';
  }

  @override
  String get notMeasured => 'nu a fost măsurat';

  @override
  String answersIn(int ms) {
    return 'răspunde în $ms ms';
  }

  @override
  String get answersBadly => 'nu răspunde corect';

  @override
  String staySame(String name) {
    return 'Rămâi pe $name';
  }

  @override
  String switchTo(String name) {
    return 'Treci la $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistem ($addr)';
  }

  @override
  String get noReplyFilter => 'niciun răspuns (tunelul este filtrat?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % pierdute';
  }

  @override
  String get cardSshAuth => 'Autentificare SSH implicită';

  @override
  String get sshAuthNote =>
      'Folosită de hosturile setate pe „Implicit” (alegerea pentru hosturile noi).';

  @override
  String get cardApplication => 'Aplicație';

  @override
  String get launchAtLogin =>
      'Pornește la deschiderea sesiunii (fereastră ascunsă, tuneluri în ascultare)';

  @override
  String get stayMenuBar => 'Rămâi în bara de meniu la închiderea ferestrei';

  @override
  String get stayTray => 'Rămâi în zona de notificare la închiderea ferestrei';

  @override
  String get autoReconnect =>
      'Reconectare automată dacă sesiunea cade în timpul unei conexiuni';

  @override
  String get notifyOnDrop => 'Notificare când un tunel sau sesiunea cade';

  @override
  String get cardAdvanced => 'Avansat';

  @override
  String get parallel => 'În paralel';

  @override
  String get maxRate => 'Cereri/s max.';

  @override
  String get closeAfter => 'Închide sesiunea după (min fără conexiune)';

  @override
  String get verboseLog => 'Jurnal detaliat';

  @override
  String get advancedNote =>
      'Peste 400 de cereri pe secundă, resolverele publice limitează adresa serverului. Codificarea se aplică imediat (sesiunea este redeschisă); celelalte setări, la următoarea sesiune.';

  @override
  String get resolverSystemName => 'Sistem';

  @override
  String get copiedClipboard => 'Copiat în clipboard';

  @override
  String get resume => 'Reia';

  @override
  String get reconnectPersistTip => 'Reconectează-te și regăsește sesiunea';

  @override
  String get reconnectTip => 'Reconectează-te';

  @override
  String detachedTitle(String name) {
    return 'Sesiunea „$name” detașată';
  }

  @override
  String detachedBody(String host) {
    return 'Continuă pe $host și poate fi reluată de unde ați lăsat-o.';
  }

  @override
  String get resumeSession => 'Reia sesiunea';

  @override
  String get statusConnectingDirect => 'conectare directă…';

  @override
  String get statusConnectingDns => 'conectare prin tunelul DNS…';

  @override
  String get statusViaDirect => 'SSH direct, fără DNS';

  @override
  String get statusViaDns => 'prin tunelul DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · amprentă verificată';
  }

  @override
  String statusPersistent(String name) {
    return 'sesiune persistentă „$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'conexiunea anonimă va fi întreruptă în $time';
  }

  @override
  String get statusEnded => 'sesiune încheiată';

  @override
  String statusDetached(String name) {
    return 'sesiunea „$name” detașată';
  }

  @override
  String get statusOnServer => 'continuă pe server';

  @override
  String get statusFailed => 'conectare eșuată';

  @override
  String get closeSshTip => 'Închide sesiunea SSH';

  @override
  String endSessionTitle(String name) {
    return 'Încheiați sesiunea „$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programele care rulează în această sesiune pe $host vor fi oprite.';
  }

  @override
  String get endSessionNotConnected =>
      'Fila nu este conectată: pentru aceasta se va redeschide o conexiune (parola sau fraza de acces vor fi cerute dacă nu sunt salvate). Dacă eșuează, fila este închisă oricum, iar sesiunea poate rămâne pe server.';

  @override
  String get endButton => 'Încheie';

  @override
  String get detachButton => 'Detașează';

  @override
  String get detachTip =>
      'Fila rămâne; sesiunea continuă pe server și va putea fi reluată';

  @override
  String endTip(String name) {
    return 'Oprește sesiunea „$name” pe server și închide fila';
  }

  @override
  String get allTerminals => 'Toate terminalele';

  @override
  String newTerminalTo(String host) {
    return 'Terminal nou către $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'De completat în Hosturi SSH: $fields';
  }

  @override
  String get newTerminal => 'Terminal nou';

  @override
  String hostIncomplete(String host) {
    return '$host (de completat)';
  }

  @override
  String get noHostMenu => 'Niciun host: adăugați unul în „Hosturi SSH”';

  @override
  String get noSession => 'Nicio sesiune SSH deschisă';

  @override
  String get chooseHostDirect =>
      'Alegeți un host: conexiune SSH directă, fără tunelul DNS.';

  @override
  String get chooseHostDns =>
      'Alegeți un host: conexiunea trece prin tunelul DNS.';

  @override
  String get manageHosts => 'Gestionează hosturile';

  @override
  String get prevTerminals => 'Terminalele anterioare';

  @override
  String get nextTerminals => 'Terminalele următoare';

  @override
  String get toAdd => 'de completat';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesiunea „$name” detașată: continuă pe $host și va putea fi reluată (butonul Reia).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesiunea „$name” detașată: continuă pe server și va putea fi reluată (butonul Reia).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Conectare la $host:$port prin tunelul DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sesiune SSH stabilită în $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sesiune persistentă „$name” ($tool): dacă se pierde conexiunea, continuă pe server și va fi reluată la reconectare.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sesiunea „$name” continuă pe server: Reia o redeschide (pentru $seconds s), tokenul dumneavoastră elimină limita.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Deconectat. Sesiunea „$name” continuă pe server și va putea fi reluată (butonul Reia).';
  }

  @override
  String get sayConnectionLost => 'Conexiune pierdută';

  @override
  String get sayEnded => 'Sesiune încheiată.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Pentru conexiuni fără limită, introduceți tokenul în Setări › Cont VPN-over-DNS și debifați „Mod anonim”.';
  }

  @override
  String sayFailed(String error) {
    return 'Eșec: $error';
  }

  @override
  String sayJump(String host) {
    return 'Salt prin $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Conectare directă la $host:$port (fără tunelul DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Cheie negăsită: $path';
  }

  @override
  String askPassword(String host) {
    return 'Parola pentru $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Fraza de acces a cheii $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Cheia $path nu poate fi citită: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Cheia hostului $host s-a schimbat!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Prima conectare la $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Cheia prezentată diferă de cea salvată. Poate fi un atac (interceptare) sau o reinstalare a serverului.';

  @override
  String get hostKeyFirstBody =>
      'Verificați amprenta cheii serverului înainte de a o accepta:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Salvată: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirecționare locală 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirecționarea la distanță a portului $port a fost refuzată de server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirecționare la distanță a portului $listen al serverului → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirecționarea $type $listen imposibilă: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: renunțare după $tries încercări. Sesiunea „$name” continuă pe server și va putea fi reluată (butonul Reia).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconectare în $delay s (încercarea $n/$total), sesiunea continuă pe server și va fi reluată…';
  }

  @override
  String sayEnding(String name) {
    return 'Se încheie sesiunea „$name” pe server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Se încheie sesiunea „$name” pe server (conexiune nouă)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Pentru a încheia sesiunea „$name” pe server, se redeschide o conexiune.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Sesiunea „$name” de pe $host nu a putut fi încheiată ($error): fila este închisă, dar sesiunea poate continua pe server (va reapărea detașată la următoarea conectare la acest host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconectare anulată. Sesiunea „$name” continuă pe server și va putea fi reluată (butonul Reia).';
  }

  @override
  String sayResuming(String name) {
    return 'Se reia sesiunea „$name”…';
  }

  @override
  String get errTooManyJumps => 'prea multe salturi (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'În modul anonim, fiecare conexiune este întreruptă de server la $seconds s după deschidere';
  }

  @override
  String logServiceError(String error) {
    return 'Serviciu: $error';
  }

  @override
  String logStarting(int n) {
    return 'Pornire: $n tuneluri la pornire';
  }

  @override
  String logCannotStart(String error) {
    return 'Serviciul nu poate porni: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Setări refuzate: $error';
  }

  @override
  String get logDirectOn =>
      'SSH direct: noile conexiuni SSH merg direct la hosturi, fără tunelul DNS';

  @override
  String get logDirectOff =>
      'SSH prin DNS: noile conexiuni SSH trec prin tunelul DNS';

  @override
  String get logTransportChanged =>
      'Resolver sau codificare schimbate: sesiunea este redeschisă cu noua setare';

  @override
  String get errLocalPort => 'portul local nu a putut fi deschis';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondare: $encoding $size reținut';
  }

  @override
  String logOpening(String resolver) {
    return 'Se deschide sesiunea DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sesiune anonimă $id deschisă: doar ssh, $seconds s pe conexiune';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesiunea $id deschisă, porturi permise: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesiune închisă pentru schimbarea resolverului sau a codificării: redeschidere';

  @override
  String logSessionFailed(String reason) {
    return 'Sesiune eșuată: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sesiune închisă: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sesiune anonimă încheiată: durata maximă a fost atinsă. Introduceți tokenul în Setări › Cont VPN-over-DNS pentru sesiuni fără limită.';

  @override
  String get notifAnonEndedTitle => 'Sesiune anonimă încheiată';

  @override
  String get notifAnonEndedBody =>
      'Durata maximă a sesiunii anonime a fost atinsă. Cu tokenul dumneavoastră (Setări › Cont VPN-over-DNS), sesiunile nu au limită.';

  @override
  String get notifDnsFailed => 'Conexiune DNS imposibilă';

  @override
  String get notifDnsClosed => 'Sesiune DNS închisă';

  @override
  String get logReconnecting => 'Reconectare automată…';

  @override
  String logServerMessage(String text) {
    return 'Mesaj de la server: $text';
  }

  @override
  String get notifServerMessage => 'Mesaj de la serverul VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunelul „$name” ascultă pe $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Ascultare imposibilă pe $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunel indisponibil';

  @override
  String logStream(int stream, String target) {
    return 'Fluxul $stream conectat la $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Conexiunea la $target refuzată de server: $reason';
  }

  @override
  String get notifRefused => 'Conexiune refuzată';

  @override
  String logServiceStopped(String error) {
    return 'Serviciu oprit: $error';
  }

  @override
  String keyExists(String path) {
    return '$path există deja: păstrată (nu a fost suprascrisă)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen a eșuat: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Cheie creată: $path';
  }

  @override
  String logTray(String error) {
    return 'Pictograma din bara de meniu indisponibilă: $error';
  }

  @override
  String get trayConnectedAnon => '● Conectat · anonim';

  @override
  String trayConnectedSession(String id) {
    return '● Conectat · sesiunea $id';
  }

  @override
  String get trayConnecting => '◌ Se conectează…';

  @override
  String get trayIdle => '○ În repaus';

  @override
  String trayQuota(String used, String limit) {
    return 'Trafic în această lună: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Niciun tunel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Deschide fereastra';

  @override
  String get trayQuit => 'Ieși din VPN-over-DNS';

  @override
  String get storeWindows => 'Manager de acreditări';

  @override
  String get storeMac => 'Breloc';

  @override
  String get storeOther => 'breloc de chei al sistemului';

  @override
  String get persistToolsAuto => 'tmux, screen sau zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
