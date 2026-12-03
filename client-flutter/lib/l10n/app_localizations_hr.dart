// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH hostovi';

  @override
  String get tabTunnels => 'Tuneli';

  @override
  String get tabSettings => 'Postavke';

  @override
  String get tabLog => 'Dnevnik';

  @override
  String get quotaReached => 'mjesečna kvota dosegnuta';

  @override
  String get cancel => 'Odustani';

  @override
  String get save => 'Spremi';

  @override
  String get delete => 'Izbriši';

  @override
  String get edit => 'Uredi';

  @override
  String get paste => 'Zalijepi';

  @override
  String get copy => 'Kopiraj';

  @override
  String get close => 'Zatvori';

  @override
  String get ok => 'U redu';

  @override
  String get accept => 'Prihvati';

  @override
  String get refuse => 'Odbij';

  @override
  String get replaceKey => 'Zamijeni ključ';

  @override
  String get none => 'Nijedan';

  @override
  String get requiredField => 'Obavezno';

  @override
  String get portRange => 'Port od 1 do 65535';

  @override
  String get add => '+ Dodaj';

  @override
  String get forget => 'Zaboravi';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'primanje';

  @override
  String get legendUp => 'slanje';

  @override
  String get stateConnected => 'Povezano';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonimno · $seconds s po vezi';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonimno · prekid $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesija $id · $duration';
  }

  @override
  String get stateConnecting => 'Povezivanje…';

  @override
  String get stateProbing => 'ispitivanje resolvera';

  @override
  String get stateDirect => 'Izravni SSH';

  @override
  String get stateDirectSub => 'bez DNS tunela · usmjerena mreža';

  @override
  String get stateIdle => 'U mirovanju';

  @override
  String get stateIdleSub => 'sesija se otvara pri prvoj vezi';

  @override
  String get connect => 'Poveži';

  @override
  String get disconnect => 'Prekini vezu';

  @override
  String get directTipIdle =>
      'Kad je mreža usmjerena prema internetu: novi SSH terminali povezuju se izravno s hostovima, mimo DNS-a (puno brže). Tuneli na kartici Tuneli uvijek idu preko DNS-a.';

  @override
  String get directTipBusy => 'Za izravni SSH najprije prekinite DNS sesiju';

  @override
  String get directLabel => 'Izravni SSH, bez DNS-a (usmjerena mreža)';

  @override
  String get windowMinute => 'Zadnja minuta';

  @override
  String get windowHour => 'Zadnji sat';

  @override
  String get windowDay => 'Zadnji dan';

  @override
  String get windowAll => 'Od pokretanja';

  @override
  String get metricRtt => 'Vrijeme odziva';

  @override
  String get metricLoss => 'Gubici';

  @override
  String get metricQps => 'Upita/s';

  @override
  String get metricInFlight => 'U tijeku';

  @override
  String get metricEncoding => 'Kodiranje';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'sustavni';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening sluša · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n veza',
      few: '$n veze',
      one: '$n veza',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Nijedan tunel ne sluša';

  @override
  String get listeningLower => 'sluša';

  @override
  String get quotaMonth => 'Promet ovog mjeseca';

  @override
  String get quotaNote =>
      'primanje + slanje u tunelu · poništava se 1. u mjesecu';

  @override
  String get gaugeUnit => 'KBIT/S · PRIMANJE';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Brzina: $down kbit/s primanje, $up kbit/s slanje';
  }

  @override
  String peakRate(String rate) {
    return 'vrhunac $rate kbit/s';
  }

  @override
  String get appStopped => 'aplikacija zaustavljena';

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
  String get encTitle => 'Kodiranje DNS odgovora';

  @override
  String get encIntro =>
      'Podaci koji dolaze s poslužitelja putuju u DNS odgovorima. Kodiranje određuje u kojem obliku. Pri svakoj vezi aplikacija isprobava od najučinkovitijeg do najtolerantnijeg i zadržava prvo koje vaš resolver propušta neoštećeno.';

  @override
  String get encRowRaw => 'sirovi bajtovi: najbrže';

  @override
  String get encRowB64 => 'base64, ako resolver kvari neispisive bajtove';

  @override
  String get encRowAaaa => 'IPv6 adrese, ako su TXT odgovori filtrirani';

  @override
  String get encRowA => 'IPv4 adrese: prolazi svugdje, najsporije';

  @override
  String get encType => 'Vrsta';

  @override
  String get encThroughputHead => 'Brzina. ';

  @override
  String get encThroughputBody =>
      'Stupci pokazuju korisne podatke po odgovoru. Brzina preuzimanja približno im je proporcionalna: pri istom broju upita txt-raw je oko 4,5 puta brži od a. Smjer slanja (128 bajtova po upitu) ne ovisi o kodiranju.';

  @override
  String get enc1232Head => '1232 ili 512. ';

  @override
  String get enc1232Body =>
      'Veličina odgovora koju propušta put do vas: 1232 bajta s EDNS-om, inače 512 (otprilike tri puta manja brzina).';

  @override
  String get encForceHead => 'Nametanje kodiranja ';

  @override
  String get encForceBody =>
      '(Postavke › Napredno) korisno je samo ako „automatski” loše odabere. Kodiranje preambiciozno za resolver uzrokuje gubitke ili uopće nema veze.';

  @override
  String get encNoSession =>
      'Nema otvorene sesije: kodiranje će se odabrati pri sljedećoj vezi.';

  @override
  String get welcome => 'Dobro došli u VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Vaše TCP veze prolaze kroz DNS, tamo gdje je sve ostalo blokirano.';

  @override
  String get cardAccount => 'S mojim računom';

  @override
  String get cardAccountText =>
      'Svi vaši dopušteni portovi, bez vremenskog ograničenja. Izradite token na portalu, pa ga zalijepite ovdje.';

  @override
  String get cardAnon => 'Anonimno isprobavanje';

  @override
  String get cardAnonText =>
      'Bez računa: samo ssh (port 22), sesija se prekida nakon 2 minute.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'Još nemate token? Prijavite se na portal https://www.vpnoverdns.com putem Googlea.';

  @override
  String get openPortal => 'Prijavite se ili izradite račun';

  @override
  String get tokenRefusedTitle => 'Token odbijen';

  @override
  String get tokenRefused =>
      'Ovaj token više nije valjan: izbrisan je ili je izbrisan vaš račun. Izradite novi token na portalu i spremite ga u Postavke › VPN-over-DNS račun ili prijeđite u anonimni način.';

  @override
  String get anonInfo =>
      'Anonimno isprobavanje otvara sesiju od 2 minute prema portu 22 računala po vašem izboru. Besplatan račun uklanja ta ograničenja.';

  @override
  String get pathTest => 'Test DNS puta';

  @override
  String get inProgress => 'u tijeku…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'nema odgovora';

  @override
  String get testingText =>
      'Nekoliko upita prema poslužitelju VPN-over-DNS preko vašeg resolvera…';

  @override
  String get testOkText => 'Poslužitelj odgovara preko vašeg resolvera.';

  @override
  String get testFailText =>
      'Vaš resolver ne prosljeđuje upite tunela: odaberite drugi u postavkama.';

  @override
  String get continueButton => 'Nastavi';

  @override
  String get tokenInvalid =>
      'Nevažeći token: počinje s vod3_ i dolazi s portala';

  @override
  String get permanentTunnels => 'Trajni tuneli';

  @override
  String get tunnelsIntro =>
      'Tuneli „pri pokretanju” slušaju od pokretanja aplikacije. DNS sesija otvara se tek pri prvoj lokalnoj vezi, a zatvara nakon nekoliko minuta bez veze.';

  @override
  String get newTunnelButton => '+ Novi tunel';

  @override
  String get noTunnelExample =>
      'Nema tunela. Primjer: lokalni port 2222 prema mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name”: vaš račun dopušta samo portove $ports (port $port bit će odbijen). Portovi se postavljaju na portalu.';
  }

  @override
  String get colName => 'Naziv';

  @override
  String get colLocal => 'Lokalno slušanje';

  @override
  String get colDest => 'Odredište';

  @override
  String get colAuto => 'Pri pokretanju';

  @override
  String get colState => 'Stanje';

  @override
  String get colTraffic => 'Promet';

  @override
  String get stoppedLower => 'zaustavljen';

  @override
  String get portBusy => 'lokalni port zauzet';

  @override
  String get errorLower => 'pogreška';

  @override
  String cutSuffix(String time) {
    return ' · prekid $time';
  }

  @override
  String get deleteTunnelTitle => 'Izbrisati tunel?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name” više neće slušati.';
  }

  @override
  String get newTunnelTitle => 'Novi tunel';

  @override
  String get editTunnelTitle => 'Uređivanje tunela';

  @override
  String get tunnelNameHint => 'Kućni SSH';

  @override
  String get bindAddress => 'Adresa slušanja';

  @override
  String get localPort => 'Lokalni port';

  @override
  String get bindHelp =>
      '127.0.0.1: samo ovo računalo; 0.0.0.0: cijela lokalna mreža.';

  @override
  String get destination => 'Odredište (naziv ili adresa)';

  @override
  String get listenAtStart => 'Slušaj pri pokretanju aplikacije';

  @override
  String get nameDestRequired => 'Naziv i odredište su obavezni';

  @override
  String get portsBetween => 'Portovi od 1 do 65535';

  @override
  String get copyForSupport => 'Kopiraj za podršku';

  @override
  String get logCopied => 'Dnevnik kopiran';

  @override
  String get searchLabel => 'Traži';

  @override
  String get searchHint => 'naziv, adresa…';

  @override
  String get unnamed => '(bez naziva)';

  @override
  String get unsavedChanges => 'Nespremljene promjene';

  @override
  String get duplicateTip =>
      'Dupliciraj host (naziv iza kojeg slijedi #1, #2…)';

  @override
  String get deleteHostTip => 'Izbriši host';

  @override
  String get newHostButton => '+ Novi host';

  @override
  String importTip(String path) {
    return 'Uvozi hostove iz $path';
  }

  @override
  String importButton(String path) {
    return 'Uvezi $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Dodajte host ili uvezite svoj $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Izbrisati host?';

  @override
  String deleteHostBody(String name) {
    return '„$name” i njegove spremljene tajne bit će izbrisani.';
  }

  @override
  String importNotFound(String path) {
    return '$path nije pronađen';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Uvezeno $n hostova iz $path',
      few: 'Uvezena $n hosta iz $path',
      one: 'Uvezen $n host iz $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Ne';

  @override
  String get persistAuto => 'Automatski (tmux, inače screen, inače zellij)';

  @override
  String get persistTitle => 'Trajna sesija na poslužitelju';

  @override
  String get sessionName => 'Naziv sesije';

  @override
  String get persistHelpOff =>
      'S trajnom sesijom vaši programi nastavljaju raditi na poslužitelju kad se veza prekine, a sesiju je moguće nastaviti: aplikacija se sama ponovno povezuje i vraća vam se zaslon.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Svaki terminal prema ovom hostu ima vlastitu sesiju na poslužitelju: „$name-1”, „$name-2”… (prvi slobodni broj), izrađenu ako ne postoji (naredba pri pokretanju izvršava se samo pri njezinu stvaranju). Veza prekinuta: automatsko ponovno povezivanje, do 8 pokušaja u 4 minute. Zatvoreni terminal ostavlja svoju sesiju na poslužitelju: sljedeći terminal će je pronaći. ${autoNote}Za izlaz bez zatvaranja sesije: odvojite (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Automatski uzima prvi alat instaliran na poslužitelju; ako ga nema, običnu ljusku.';

  @override
  String fillIn(String fields) {
    return 'Za ispuniti: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Za ispuniti (spremljene postavke): $fields';
  }

  @override
  String get openSavedTip =>
      'Otvara terminal sa spremljenim postavkama; vaše promjene ostaju u obrascu';

  @override
  String get openWithoutSave => 'Otvori terminal bez spremanja';

  @override
  String get openTerminal => 'Otvori terminal';

  @override
  String get newHostTitle => 'Novi host';

  @override
  String get unsavedBanner => '● Nespremljene promjene';

  @override
  String get cancelChangesTip =>
      'Poništi promjene: obrazac se vraća na spremljene postavke';

  @override
  String fillBeforeSave(String fields) {
    return 'Za ispuniti prije spremanja: $fields';
  }

  @override
  String get displayName => 'Prikazani naziv';

  @override
  String get hostField => 'Host (naziv ili IPv4 / IPv6 adresa)';

  @override
  String get userField => 'Korisnik';

  @override
  String get authTitle => 'Autentikacija';

  @override
  String get authInherit => 'Zadano';

  @override
  String get authKey => 'SSH ključ';

  @override
  String get authPassword => 'Lozinka';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Ključevi iz $dir';
  }

  @override
  String get privateKey => 'Privatni ključ';

  @override
  String passphraseLabel(String store) {
    return 'Lozinka ključa (čuva se u: $store; prazno: traži se ako ključ ima lozinku)';
  }

  @override
  String passwordLabel(String store) {
    return 'Lozinka (čuva se u: $store; prazno: traži se pri svakoj vezi)';
  }

  @override
  String get noPublicKey => 'pokraj nema javnog ključa (.pub)';

  @override
  String get copyPublicKey => 'Kopiraj javni ključ';

  @override
  String get publicKeyCopied => 'Javni ključ kopiran';

  @override
  String get generateKey => 'Generiraj novi ključ';

  @override
  String inheritText(String value) {
    return 'Zadana autentikacija, postavljena u Postavkama: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'ključ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standardni ključevi iz $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Pokušava $path, zatim id_ecdsa i id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Otisak poslužitelja:';

  @override
  String get fingerprintNone => 'sprema se pri prvoj vezi';

  @override
  String fingerprintSeen(String date) {
    return '· viđen $date';
  }

  @override
  String get forwardsTitle => 'Preusmjeravanja ovog hosta (unutar SSH sesije)';

  @override
  String get forwardsNone =>
      'Nema. Lokalno (-L): port ovog računala prema adresi vidljivoj s poslužitelja; udaljeno (-R): port poslužitelja prema ovom računalu.';

  @override
  String get startupCommand => 'Naredba pri pokretanju';

  @override
  String get jumpHost => 'Posredni host (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekunde, 0: nema)';

  @override
  String get themeAndFont => 'Tema i font terminala';

  @override
  String get themeNight => 'Noć';

  @override
  String get themeLight => 'Svijetla';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size točaka';
  }

  @override
  String get fwdLocal => 'Lokalno -L';

  @override
  String get fwdRemote => 'Udaljeno -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'odredišni host';

  @override
  String get hostOnlyProblem => 'Samo host: port ide u desno polje';

  @override
  String get removeForward => 'Ukloni preusmjeravanje';

  @override
  String get missName => 'prikazani naziv';

  @override
  String get missHost => 'host';

  @override
  String get missPort => 'ispravan port';

  @override
  String get missUser => 'korisnik';

  @override
  String get missKey => 'privatni ključ';

  @override
  String get missForwards =>
      'preusmjeravanja (portovi od 1 do 65535, odredišni host)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS račun';

  @override
  String get apiTokenCreated => 'API token (izrađen na portalu)';

  @override
  String get saveToken => 'Spremi token';

  @override
  String allowedPorts(String ports) {
    return 'Dopušteni portovi: $ports';
  }

  @override
  String get anonymousMode => 'Anonimni način (samo ssh, sesije od 2 minute)';

  @override
  String get tokenRemoved => 'Token uklonjen';

  @override
  String tokenSaved(String store) {
    return 'Token spremljen u: $store';
  }

  @override
  String get cardResolver => 'DNS resolver';

  @override
  String get resolverNote => 'Resolver najviše utječe na brzinu.';

  @override
  String get measuring => 'Mjerenje…';

  @override
  String get measureAll => 'Izmjeri sve';

  @override
  String get enterResolverIp => 'Unesite IP adresu resolvera, pa Enter';

  @override
  String get invalidIp => 'Nevažeća IP adresa';

  @override
  String resolverUsed(String ip) {
    return 'Koristi se resolver $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sustav ($addr)';
  }

  @override
  String get notFoundLower => 'nije pronađen';

  @override
  String get resolverCustom => 'Prilagođeno';

  @override
  String get customHint => 'IP adresa resolvera, pa Enter';

  @override
  String get fasterResolver => 'Brži resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best u prosjeku odgovara za $ms ms.\nResolver koji koristite, $current, $status.\n\nPromjena ponovno otvara sesiju u tijeku.';
  }

  @override
  String get notMeasured => 'nije izmjeren';

  @override
  String answersIn(int ms) {
    return 'odgovara za $ms ms';
  }

  @override
  String get answersBadly => 'ne odgovara ispravno';

  @override
  String staySame(String name) {
    return 'Ostani na $name';
  }

  @override
  String switchTo(String name) {
    return 'Prijeđi na $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sustavni ($addr)';
  }

  @override
  String get noReplyFilter => 'nema odgovora (tunel je filtriran?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % izgubljeno';
  }

  @override
  String get cardSshAuth => 'Zadana SSH autentikacija';

  @override
  String get sshAuthNote =>
      'Koriste je hostovi postavljeni na „Zadano” (izbor za nove hostove).';

  @override
  String get cardApplication => 'Aplikacija';

  @override
  String get launchAtLogin =>
      'Pokreni pri prijavi (skriveni prozor, tuneli slušaju)';

  @override
  String get stayMenuBar => 'Ostani u traci izbornika kad se prozor zatvori';

  @override
  String get stayTray => 'Ostani u području obavijesti kad se prozor zatvori';

  @override
  String get autoReconnect =>
      'Automatsko ponovno povezivanje ako sesija padne tijekom veze';

  @override
  String get notifyOnDrop => 'Obavijest kad tunel ili sesija padne';

  @override
  String get cardAdvanced => 'Napredno';

  @override
  String get parallel => 'Paralelno';

  @override
  String get maxRate => 'Maks. upita/s';

  @override
  String get closeAfter => 'Zatvori sesiju nakon (min bez veze)';

  @override
  String get verboseLog => 'Detaljni dnevnik';

  @override
  String get advancedNote =>
      'Iznad 400 upita u sekundi javni resolveri ograničavaju adresu poslužitelja. Kodiranje se primjenjuje odmah (sesija se ponovno otvara); ostale postavke pri sljedećoj sesiji.';

  @override
  String get resolverSystemName => 'Sustav';

  @override
  String get copiedClipboard => 'Kopirano u međuspremnik';

  @override
  String get resume => 'Nastavi';

  @override
  String get reconnectPersistTip => 'Ponovno se poveži i pronađi sesiju';

  @override
  String get reconnectTip => 'Ponovno se poveži';

  @override
  String detachedTitle(String name) {
    return 'Sesija „$name” odvojena';
  }

  @override
  String detachedBody(String host) {
    return 'Nastavlja raditi na $host i može se nastaviti tamo gdje ste stali.';
  }

  @override
  String get resumeSession => 'Nastavi sesiju';

  @override
  String get statusConnectingDirect => 'izravno povezivanje…';

  @override
  String get statusConnectingDns => 'povezivanje preko DNS tunela…';

  @override
  String get statusViaDirect => 'izravni SSH, bez DNS-a';

  @override
  String get statusViaDns => 'preko DNS tunela';

  @override
  String statusFingerprint(String via) {
    return '$via · otisak provjeren';
  }

  @override
  String statusPersistent(String name) {
    return 'trajna sesija „$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonimna veza bit će prekinuta za $time';
  }

  @override
  String get statusEnded => 'sesija završena';

  @override
  String statusDetached(String name) {
    return 'sesija „$name” odvojena';
  }

  @override
  String get statusOnServer => 'nastavlja raditi na poslužitelju';

  @override
  String get statusFailed => 'povezivanje nije uspjelo';

  @override
  String get closeSshTip => 'Zatvori SSH sesiju';

  @override
  String endSessionTitle(String name) {
    return 'Završiti sesiju „$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programi koji rade u ovoj sesiji na $host bit će zaustavljeni.';
  }

  @override
  String get endSessionNotConnected =>
      'Kartica nije povezana: zbog toga će se ponovno otvoriti veza (lozinka ili lozinka ključa tražit će se ako nisu spremljene). Ako ne uspije, kartica će se svejedno zatvoriti, a sesija može ostati na poslužitelju.';

  @override
  String get endButton => 'Završi';

  @override
  String get detachButton => 'Odvoji';

  @override
  String get detachTip =>
      'Kartica ostaje; sesija nastavlja raditi na poslužitelju i može se nastaviti';

  @override
  String endTip(String name) {
    return 'Zaustavlja sesiju „$name” na poslužitelju i zatvara karticu';
  }

  @override
  String get allTerminals => 'Svi terminali';

  @override
  String newTerminalTo(String host) {
    return 'Novi terminal prema $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Za ispuniti u SSH hostovi: $fields';
  }

  @override
  String get newTerminal => 'Novi terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (nepotpun)';
  }

  @override
  String get noHostMenu => 'Nema hostova: dodajte ih u „SSH hostovi”';

  @override
  String get noSession => 'Nema otvorene SSH sesije';

  @override
  String get chooseHostDirect =>
      'Odaberite host: izravna SSH veza, bez DNS tunela.';

  @override
  String get chooseHostDns => 'Odaberite host: veza prolazi kroz DNS tunel.';

  @override
  String get manageHosts => 'Upravljaj hostovima';

  @override
  String get prevTerminals => 'Prethodni terminali';

  @override
  String get nextTerminals => 'Sljedeći terminali';

  @override
  String get toAdd => 'za ispuniti';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesija „$name” odvojena: nastavlja raditi na $host i može se nastaviti (gumb Nastavi).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesija „$name” odvojena: nastavlja raditi na poslužitelju i može se nastaviti (gumb Nastavi).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Povezivanje s $host:$port preko DNS tunela…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH sesija uspostavljena za $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Trajna sesija „$name” ($tool): ako se veza prekine, nastavlja raditi na poslužitelju i nastavit će se pri ponovnom povezivanju.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sesija „$name” nastavlja raditi na poslužitelju: Nastavi je ponovno otvara (na $seconds s), vaš token uklanja ograničenje.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Veza prekinuta. Sesija „$name” nastavlja raditi na poslužitelju i može se nastaviti (gumb Nastavi).';
  }

  @override
  String get sayConnectionLost => 'Veza prekinuta';

  @override
  String get sayEnded => 'Sesija završena.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Za veze bez ograničenja unesite svoj token u Postavke › VPN-over-DNS račun i isključite „Anonimni način”.';
  }

  @override
  String sayFailed(String error) {
    return 'Neuspjeh: $error';
  }

  @override
  String sayJump(String host) {
    return 'Preskok preko $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Izravno povezivanje s $host:$port (bez DNS tunela)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Ključ nije pronađen: $path';
  }

  @override
  String askPassword(String host) {
    return 'Lozinka za $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Lozinka ključa $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Ključ $path nije čitljiv: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Ključ hosta $host se promijenio!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Prva veza s $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Predočeni ključ razlikuje se od spremljenog. To može biti napad (presretanje) ili ponovna instalacija poslužitelja.';

  @override
  String get hostKeyFirstBody =>
      'Provjerite otisak ključa poslužitelja prije nego ga prihvatite:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Spremljen: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokalno preusmjeravanje 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Poslužitelj je odbio udaljeno preusmjeravanje porta $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Udaljeno preusmjeravanje porta $listen poslužitelja → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Preusmjeravanje $type $listen nije moguće: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: odustajanje nakon $tries pokušaja. Sesija „$name” nastavlja raditi na poslužitelju i može se nastaviti (gumb Nastavi).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: ponovno povezivanje za $delay s (pokušaj $n/$total), sesija nastavlja raditi na poslužitelju i bit će nastavljena…';
  }

  @override
  String sayEnding(String name) {
    return 'Završavanje sesije „$name” na poslužitelju…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Završavanje sesije „$name” na poslužitelju (nova veza)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Za završetak sesije „$name” na poslužitelju ponovno se otvara veza.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Sesiju „$name” na $host nije bilo moguće završiti ($error): kartica je zatvorena, ali sesija može nastaviti raditi na poslužitelju (pojavit će se odvojena pri sljedećoj vezi s ovim hostom).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Ponovno povezivanje otkazano. Sesija „$name” nastavlja raditi na poslužitelju i može se nastaviti (gumb Nastavi).';
  }

  @override
  String sayResuming(String name) {
    return 'Nastavljanje sesije „$name”…';
  }

  @override
  String get errTooManyJumps => 'previše preskoka (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'U anonimnom načinu poslužitelj prekida svaku vezu $seconds s nakon otvaranja';
  }

  @override
  String logServiceError(String error) {
    return 'Servis: $error';
  }

  @override
  String logStarting(int n) {
    return 'Pokretanje: tunela pri pokretanju: $n';
  }

  @override
  String logCannotStart(String error) {
    return 'Servis nije moguće pokrenuti: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Postavke odbijene: $error';
  }

  @override
  String get logDirectOn =>
      'Izravni SSH: nove SSH veze idu izravno na hostove, mimo DNS tunela';

  @override
  String get logDirectOff =>
      'SSH preko DNS-a: nove SSH veze prolaze kroz DNS tunel';

  @override
  String get logTransportChanged =>
      'Resolver ili kodiranje promijenjeni: sesija se ponovno otvara s novom postavkom';

  @override
  String get errLocalPort => 'lokalni port nije bilo moguće otvoriti';

  @override
  String logProbe(String encoding, String size) {
    return 'Ispitivanje: odabrano $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Otvaranje DNS sesije (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonimna sesija $id otvorena: samo ssh, $seconds s po vezi';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesija $id otvorena, dopušteni portovi: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesija zatvorena radi promjene resolvera ili kodiranja: ponovno otvaranje';

  @override
  String logSessionFailed(String reason) {
    return 'Sesija nije uspjela: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sesija zatvorena: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonimna sesija završena: dosegnuto je najdulje trajanje. Unesite svoj token u Postavke › VPN-over-DNS račun za sesije bez ograničenja.';

  @override
  String get notifAnonEndedTitle => 'Anonimna sesija završena';

  @override
  String get notifAnonEndedBody =>
      'Dosegnuto je najdulje trajanje anonimne sesije. S vašim tokenom (Postavke › VPN-over-DNS račun) sesije nemaju ograničenja.';

  @override
  String get notifDnsFailed => 'DNS veza nije moguća';

  @override
  String get notifDnsClosed => 'DNS sesija zatvorena';

  @override
  String get logReconnecting => 'Automatsko ponovno povezivanje…';

  @override
  String logServerMessage(String text) {
    return 'Poruka poslužitelja: $text';
  }

  @override
  String get notifServerMessage => 'Poruka poslužitelja VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunel „$name” sluša na $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Slušanje na $bind nije moguće: $error';
  }

  @override
  String get notifTunnelDown => 'Tunel nedostupan';

  @override
  String logStream(int stream, String target) {
    return 'Tok $stream povezan s $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Poslužitelj je odbio vezu s $target: $reason';
  }

  @override
  String get notifRefused => 'Veza odbijena';

  @override
  String logServiceStopped(String error) {
    return 'Servis zaustavljen: $error';
  }

  @override
  String keyExists(String path) {
    return '$path već postoji: zadržan (nije prepisan)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen nije uspio: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Ključ izrađen: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikona trake izbornika nedostupna: $error';
  }

  @override
  String get trayConnectedAnon => '● Povezano · anonimno';

  @override
  String trayConnectedSession(String id) {
    return '● Povezano · sesija $id';
  }

  @override
  String get trayConnecting => '◌ Povezivanje…';

  @override
  String get trayIdle => '○ U mirovanju';

  @override
  String trayQuota(String used, String limit) {
    return 'Promet ovog mjeseca: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Nema tunela';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Otvori prozor';

  @override
  String get trayQuit => 'Zatvori VPN-over-DNS';

  @override
  String get storeWindows => 'Upravitelj vjerodajnica';

  @override
  String get storeMac => 'Privjesak ključeva';

  @override
  String get storeOther => 'sustavni privjesak ključeva';

  @override
  String get persistToolsAuto => 'tmux, screen ili zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
