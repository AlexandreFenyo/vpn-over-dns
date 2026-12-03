// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Gostitelji SSH';

  @override
  String get tabTunnels => 'Tuneli';

  @override
  String get tabSettings => 'Nastavitve';

  @override
  String get tabLog => 'Dnevnik';

  @override
  String get quotaReached => 'mesečna kvota dosežena';

  @override
  String get cancel => 'Prekliči';

  @override
  String get save => 'Shrani';

  @override
  String get delete => 'Izbriši';

  @override
  String get edit => 'Uredi';

  @override
  String get paste => 'Prilepi';

  @override
  String get copy => 'Kopiraj';

  @override
  String get close => 'Zapri';

  @override
  String get ok => 'V redu';

  @override
  String get accept => 'Sprejmi';

  @override
  String get refuse => 'Zavrni';

  @override
  String get replaceKey => 'Zamenjaj ključ';

  @override
  String get none => 'Brez';

  @override
  String get requiredField => 'Obvezno';

  @override
  String get portRange => 'Vrata od 1 do 65535';

  @override
  String get add => '+ Dodaj';

  @override
  String get forget => 'Pozabi';

  @override
  String get port => 'Vrata';

  @override
  String get legendDown => 'prejemanje';

  @override
  String get legendUp => 'pošiljanje';

  @override
  String get stateConnected => 'Povezano';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonimno · $seconds s na povezavo';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonimno · prekinitev $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'seja $id · $duration';
  }

  @override
  String get stateConnecting => 'Povezovanje…';

  @override
  String get stateProbing => 'preverjanje razreševalnika';

  @override
  String get stateDirect => 'Neposredni SSH';

  @override
  String get stateDirectSub => 'brez tunela DNS · usmerjeno omrežje';

  @override
  String get stateIdle => 'V pripravljenosti';

  @override
  String get stateIdleSub => 'seja se odpre ob prvi povezavi';

  @override
  String get connect => 'Poveži';

  @override
  String get disconnect => 'Prekini';

  @override
  String get directTipIdle =>
      'Ko je omrežje usmerjeno v internet: novi terminali SSH se povežejo neposredno z gostitelji, mimo DNS (precej hitreje). Tuneli na zavihku Tuneli vedno uporabljajo DNS.';

  @override
  String get directTipBusy => 'Za neposredni SSH najprej prekinite sejo DNS';

  @override
  String get directLabel => 'Neposredni SSH, brez DNS (usmerjeno omrežje)';

  @override
  String get windowMinute => 'Zadnja minuta';

  @override
  String get windowHour => 'Zadnja ura';

  @override
  String get windowDay => 'Zadnji dan';

  @override
  String get windowAll => 'Od zagona';

  @override
  String get metricRtt => 'Odzivni čas';

  @override
  String get metricLoss => 'Izgube';

  @override
  String get metricQps => 'Poizvedb/s';

  @override
  String get metricInFlight => 'V teku';

  @override
  String get metricEncoding => 'Kodiranje';

  @override
  String get metricResolver => 'Razreševalnik';

  @override
  String get systemLower => 'sistemski';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening posluša · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n povezav',
      few: '$n povezave',
      two: '$n povezavi',
      one: '$n povezava',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Noben tunel ne posluša';

  @override
  String get listeningLower => 'posluša';

  @override
  String get quotaMonth => 'Promet tega meseca';

  @override
  String get quotaNote =>
      'prejemanje + pošiljanje v tunelu · ničlenje 1. v mesecu';

  @override
  String get gaugeUnit => 'KBIT/S · PREJEMANJE';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Hitrost: $down kbit/s prejemanje, $up kbit/s pošiljanje';
  }

  @override
  String peakRate(String rate) {
    return 'vrh $rate kbit/s';
  }

  @override
  String get appStopped => 'aplikacija ustavljena';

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
  String get encTitle => 'Kodiranje odgovorov DNS';

  @override
  String get encIntro =>
      'Podatki, ki prihajajo s strežnika, potujejo v odgovorih DNS. Kodiranje določa njihovo obliko. Ob vsaki povezavi aplikacija preizkusi od najučinkovitejšega do najbolj prizanesljivega in obdrži prvo, ki ga vaš razreševalnik prepusti nespremenjeno.';

  @override
  String get encRowRaw => 'surovi bajti: najhitrejše';

  @override
  String get encRowB64 =>
      'base64, če razreševalnik poškoduje nenatisljive bajte';

  @override
  String get encRowAaaa => 'naslovi IPv6, če so odgovori TXT filtrirani';

  @override
  String get encRowA => 'naslovi IPv4: deluje povsod, najpočasnejše';

  @override
  String get encType => 'Vrsta';

  @override
  String get encThroughputHead => 'Hitrost. ';

  @override
  String get encThroughputBody =>
      'Stolpci kažejo koristne podatke na odgovor. Hitrost prejemanja je približno sorazmerna z njimi: pri enakem številu poizvedb je txt-raw okoli 4,5-krat hitrejši od a. Smer pošiljanja (128 bajtov na poizvedbo) ni odvisna od kodiranja.';

  @override
  String get enc1232Head => '1232 ali 512. ';

  @override
  String get enc1232Body =>
      'Velikost odgovora, ki jo prepusti pot do vas: 1232 bajtov z EDNS, sicer 512 (približno trikrat manjša hitrost).';

  @override
  String get encForceHead => 'Vsiljeno kodiranje ';

  @override
  String get encForceBody =>
      '(Nastavitve › Napredno) je uporabno le, če »samodejno« izbere slabo. Kodiranje, ki je za razreševalnik preveč zahtevno, povzroči izgube ali pa povezave sploh ni.';

  @override
  String get encNoSession =>
      'Seja ni odprta: kodiranje bo izbrano ob naslednji povezavi.';

  @override
  String get welcome => 'Dobrodošli v VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Vaše povezave TCP potujejo prek DNS, tam kjer je vse drugo blokirano.';

  @override
  String get cardAccount => 'Z mojim računom';

  @override
  String get cardAccountText =>
      'Vsa vaša dovoljena vrata, brez časovne omejitve. Na portalu ustvarite žeton in ga prilepite sem.';

  @override
  String get cardAnon => 'Anonimni preizkus';

  @override
  String get cardAnonText =>
      'Brez računa: samo ssh (vrata 22), seja se prekine po 2 minutah.';

  @override
  String get apiToken => 'Žeton API';

  @override
  String get noTokenYet =>
      'Še nimate žetona? Prijavite se na portal https://www.vpnoverdns.com z Googlom.';

  @override
  String get openPortal => 'Prijava ali ustvarjanje računa';

  @override
  String get tokenRefusedTitle => 'Žeton zavrnjen';

  @override
  String get tokenRefused =>
      'Ta žeton ni več veljaven: izbrisan je bil ali pa je bil izbrisan vaš račun. Na portalu ustvarite nov žeton in ga shranite v Nastavitve › Račun VPN-over-DNS ali preklopite v anonimni način.';

  @override
  String get anonInfo =>
      'Anonimni preizkus odpre 2-minutno sejo do vrat 22 izbranega računalnika. Brezplačen račun odpravi te omejitve.';

  @override
  String get pathTest => 'Preizkus poti DNS';

  @override
  String get inProgress => 'v teku…';

  @override
  String testResult(String resolver, int ms) {
    return 'razreševalnik $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ni odgovora';

  @override
  String get testingText =>
      'Nekaj poizvedb do strežnika VPN-over-DNS prek vašega razreševalnika…';

  @override
  String get testOkText => 'Strežnik odgovarja prek vašega razreševalnika.';

  @override
  String get testFailText =>
      'Vaš razreševalnik ne posreduje poizvedb tunela: v nastavitvah izberite drugega.';

  @override
  String get continueButton => 'Naprej';

  @override
  String get tokenInvalid =>
      'Neveljaven žeton: začne se z vod3_ in prihaja s portala';

  @override
  String get permanentTunnels => 'Stalni tuneli';

  @override
  String get tunnelsIntro =>
      'Tuneli »ob zagonu« poslušajo od zagona aplikacije. Seja DNS se odpre šele ob prvi lokalni povezavi in se zapre po nekaj minutah brez povezav.';

  @override
  String get newTunnelButton => '+ Nov tunel';

  @override
  String get noTunnelExample =>
      'Ni tunelov. Primer: lokalna vrata 2222 do mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '»$name«: vaš račun dovoljuje samo vrata $ports (vrata $port bodo zavrnjena). Vrata se nastavijo na portalu.';
  }

  @override
  String get colName => 'Ime';

  @override
  String get colLocal => 'Lokalno poslušanje';

  @override
  String get colDest => 'Cilj';

  @override
  String get colAuto => 'Ob zagonu';

  @override
  String get colState => 'Stanje';

  @override
  String get colTraffic => 'Promet';

  @override
  String get stoppedLower => 'ustavljen';

  @override
  String get portBusy => 'lokalna vrata zasedena';

  @override
  String get errorLower => 'napaka';

  @override
  String cutSuffix(String time) {
    return ' · prekinitev $time';
  }

  @override
  String get deleteTunnelTitle => 'Izbrisati tunel?';

  @override
  String deleteTunnelBody(String name) {
    return '»$name« ne bo več poslušal.';
  }

  @override
  String get newTunnelTitle => 'Nov tunel';

  @override
  String get editTunnelTitle => 'Urejanje tunela';

  @override
  String get tunnelNameHint => 'Domači SSH';

  @override
  String get bindAddress => 'Naslov poslušanja';

  @override
  String get localPort => 'Lokalna vrata';

  @override
  String get bindHelp =>
      '127.0.0.1: samo ta računalnik; 0.0.0.0: celotno lokalno omrežje.';

  @override
  String get destination => 'Cilj (ime ali naslov)';

  @override
  String get listenAtStart => 'Poslušaj ob zagonu aplikacije';

  @override
  String get nameDestRequired => 'Ime in cilj sta obvezna';

  @override
  String get portsBetween => 'Vrata od 1 do 65535';

  @override
  String get copyForSupport => 'Kopiraj za podporo';

  @override
  String get logCopied => 'Dnevnik kopiran';

  @override
  String get searchLabel => 'Išči';

  @override
  String get searchHint => 'ime, naslov…';

  @override
  String get unnamed => '(brez imena)';

  @override
  String get unsavedChanges => 'Neshranjene spremembe';

  @override
  String get duplicateTip => 'Podvoji gostitelja (ime, ki mu sledi #1, #2…)';

  @override
  String get deleteHostTip => 'Izbriši gostitelja';

  @override
  String get newHostButton => '+ Nov gostitelj';

  @override
  String importTip(String path) {
    return 'Uvozi gostitelje iz $path';
  }

  @override
  String importButton(String path) {
    return 'Uvozi $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Dodajte gostitelja ali uvozite svoj $path.';
  }

  @override
  String get hostBase => 'Gostitelj';

  @override
  String get deleteHostTitle => 'Izbrisati gostitelja?';

  @override
  String deleteHostBody(String name) {
    return '»$name« in njegove shranjene skrivnosti bodo izbrisani.';
  }

  @override
  String importNotFound(String path) {
    return '$path ni mogoče najti';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Uvoženih $n gostiteljev iz $path',
      few: 'Uvoženi $n gostitelji iz $path',
      two: 'Uvožena $n gostitelja iz $path',
      one: 'Uvožen $n gostitelj iz $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Ne';

  @override
  String get persistAuto => 'Samodejno (tmux, sicer screen, sicer zellij)';

  @override
  String get persistTitle => 'Trajna seja na strežniku';

  @override
  String get sessionName => 'Ime seje';

  @override
  String get persistHelpOff =>
      'S trajno sejo vaši programi na strežniku tečejo naprej, ko se povezava izgubi, sejo pa je mogoče nadaljevati: aplikacija se znova poveže sama in najdete svoj zaslon.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Vsak terminal do tega gostitelja ima svojo sejo na strežniku: »$name-1«, »$name-2« … (prva prosta številka), ustvarjeno, če ne obstaja (ukaz ob zagonu se izvede samo ob njenem ustvarjanju). Ob izgubi povezave: samodejno ponovno povezovanje, do 8 poskusov v 4 minutah. Zaprt terminal pusti svojo sejo na strežniku: naslednji terminal jo najde. ${autoNote}Za izhod brez zaprtja seje: odklopite (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Samodejno izbere prvo orodje, nameščeno na strežniku; če ga ni nobenega, navadno lupino.';

  @override
  String fillIn(String fields) {
    return 'Izpolnite: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Izpolnite (shranjene nastavitve): $fields';
  }

  @override
  String get openSavedTip =>
      'Odpre terminal s shranjenimi nastavitvami; vaše spremembe ostanejo v obrazcu';

  @override
  String get openWithoutSave => 'Odpri terminal brez shranjevanja';

  @override
  String get openTerminal => 'Odpri terminal';

  @override
  String get newHostTitle => 'Nov gostitelj';

  @override
  String get unsavedBanner => '● Neshranjene spremembe';

  @override
  String get cancelChangesTip =>
      'Prekliči spremembe: obrazec se vrne na shranjene nastavitve';

  @override
  String fillBeforeSave(String fields) {
    return 'Pred shranjevanjem izpolnite: $fields';
  }

  @override
  String get displayName => 'Prikazano ime';

  @override
  String get hostField => 'Gostitelj (ime ali naslov IPv4 / IPv6)';

  @override
  String get userField => 'Uporabnik';

  @override
  String get authTitle => 'Overitev';

  @override
  String get authInherit => 'Privzeto';

  @override
  String get authKey => 'Ključ SSH';

  @override
  String get authPassword => 'Geslo';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Ključi iz $dir';
  }

  @override
  String get privateKey => 'Zasebni ključ';

  @override
  String passphraseLabel(String store) {
    return 'Geslna fraza (shranjena v: $store; prazno: vprašamo, če jo ključ ima)';
  }

  @override
  String passwordLabel(String store) {
    return 'Geslo (shranjeno v: $store; prazno: vprašamo ob vsaki povezavi)';
  }

  @override
  String get noPublicKey => 'poleg ni javnega ključa (.pub)';

  @override
  String get copyPublicKey => 'Kopiraj javni ključ';

  @override
  String get publicKeyCopied => 'Javni ključ kopiran';

  @override
  String get generateKey => 'Ustvari nov ključ';

  @override
  String inheritText(String value) {
    return 'Privzeta overitev, nastavljena v Nastavitvah: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'ključ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standardni ključi iz $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Poskusi $path, nato id_ecdsa in id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Prstni odtis strežnika:';

  @override
  String get fingerprintNone => 'shranjen ob prvi povezavi';

  @override
  String fingerprintSeen(String date) {
    return '· viden $date';
  }

  @override
  String get forwardsTitle => 'Preusmeritve tega gostitelja (v seji SSH)';

  @override
  String get forwardsNone =>
      'Nobene. Lokalna (-L): vrata tega računalnika do naslova, vidnega s strežnika; oddaljena (-R): vrata strežnika do tega računalnika.';

  @override
  String get startupCommand => 'Ukaz ob zagonu';

  @override
  String get jumpHost => 'Skočni gostitelj (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekunde, 0: brez)';

  @override
  String get themeAndFont => 'Tema in pisava terminala';

  @override
  String get themeNight => 'Noč';

  @override
  String get themeLight => 'Svetla';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size pik';
  }

  @override
  String get fwdLocal => 'Lokalna -L';

  @override
  String get fwdRemote => 'Oddaljena -R';

  @override
  String get portHint => 'vrata';

  @override
  String get destHostHint => 'ciljni gostitelj';

  @override
  String get hostOnlyProblem => 'Samo gostitelj: vrata vpišite v desno polje';

  @override
  String get removeForward => 'Odstrani preusmeritev';

  @override
  String get missName => 'prikazano ime';

  @override
  String get missHost => 'gostitelj';

  @override
  String get missPort => 'veljavna vrata';

  @override
  String get missUser => 'uporabnik';

  @override
  String get missKey => 'zasebni ključ';

  @override
  String get missForwards =>
      'preusmeritve (vrata od 1 do 65535, ciljni gostitelj)';

  @override
  String get cardAccountTitle => 'Račun VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Žeton API (ustvarjen na portalu)';

  @override
  String get saveToken => 'Shrani žeton';

  @override
  String allowedPorts(String ports) {
    return 'Dovoljena vrata: $ports';
  }

  @override
  String get anonymousMode => 'Anonimni način (samo ssh, 2-minutne seje)';

  @override
  String get tokenRemoved => 'Žeton odstranjen';

  @override
  String tokenSaved(String store) {
    return 'Žeton shranjen v: $store';
  }

  @override
  String get cardResolver => 'Razreševalnik DNS';

  @override
  String get resolverNote => 'Razreševalnik najbolj vpliva na hitrost.';

  @override
  String get measuring => 'Merjenje…';

  @override
  String get measureAll => 'Izmeri vse';

  @override
  String get enterResolverIp =>
      'Vnesite naslov IP razreševalnika, nato pritisnite Enter';

  @override
  String get invalidIp => 'Neveljaven naslov IP';

  @override
  String resolverUsed(String ip) {
    return 'Uporabljen razreševalnik $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistem ($addr)';
  }

  @override
  String get notFoundLower => 'ni mogoče najti';

  @override
  String get resolverCustom => 'Po meri';

  @override
  String get customHint => 'naslov IP razreševalnika, nato Enter';

  @override
  String get fasterResolver => 'Hitrejši razreševalnik';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best v povprečju odgovori v $ms ms.\nRazreševalnik, ki ga uporabljate, $current, $status.\n\nSprememba znova odpre trenutno sejo.';
  }

  @override
  String get notMeasured => 'ni bil izmerjen';

  @override
  String answersIn(int ms) {
    return 'odgovori v $ms ms';
  }

  @override
  String get answersBadly => 'ne odgovarja pravilno';

  @override
  String staySame(String name) {
    return 'Ostani pri $name';
  }

  @override
  String switchTo(String name) {
    return 'Preklopi na $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistemski ($addr)';
  }

  @override
  String get noReplyFilter => 'ni odgovora (tunel je filtriran?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % izgubljenih';
  }

  @override
  String get cardSshAuth => 'Privzeta overitev SSH';

  @override
  String get sshAuthNote =>
      'Uporabljajo jo gostitelji, nastavljeni na »Privzeto« (izbira za nove gostitelje).';

  @override
  String get cardApplication => 'Aplikacija';

  @override
  String get launchAtLogin =>
      'Zaženi ob prijavi (skrito okno, tuneli poslušajo)';

  @override
  String get stayMenuBar => 'Ostani v menijski vrstici ob zaprtju okna';

  @override
  String get stayTray => 'Ostani v obvestilnem območju ob zaprtju okna';

  @override
  String get autoReconnect =>
      'Samodejno ponovno povezovanje, če seja pade med povezavo';

  @override
  String get notifyOnDrop => 'Obvestilo, ko tunel ali seja pade';

  @override
  String get cardAdvanced => 'Napredno';

  @override
  String get parallel => 'Vzporedno';

  @override
  String get maxRate => 'Največ poizvedb/s';

  @override
  String get closeAfter => 'Zapri sejo po (min brez povezave)';

  @override
  String get verboseLog => 'Podroben dnevnik';

  @override
  String get advancedNote =>
      'Nad 400 poizvedb na sekundo javni razreševalniki omejijo naslov strežnika. Kodiranje velja takoj (seja se znova odpre); ostale nastavitve ob naslednji seji.';

  @override
  String get resolverSystemName => 'Sistem';

  @override
  String get copiedClipboard => 'Kopirano v odložišče';

  @override
  String get resume => 'Nadaljuj';

  @override
  String get reconnectPersistTip => 'Znova se poveži in poišči sejo';

  @override
  String get reconnectTip => 'Znova se poveži';

  @override
  String detachedTitle(String name) {
    return 'Seja »$name« odklopljena';
  }

  @override
  String detachedBody(String host) {
    return 'Teče naprej na $host in jo je mogoče nadaljevati, kjer ste jo pustili.';
  }

  @override
  String get resumeSession => 'Nadaljuj sejo';

  @override
  String get statusConnectingDirect => 'neposredno povezovanje…';

  @override
  String get statusConnectingDns => 'povezovanje prek tunela DNS…';

  @override
  String get statusViaDirect => 'neposredni SSH, brez DNS';

  @override
  String get statusViaDns => 'prek tunela DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · prstni odtis preverjen';
  }

  @override
  String statusPersistent(String name) {
    return 'trajna seja »$name«';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonimna povezava bo prekinjena čez $time';
  }

  @override
  String get statusEnded => 'seja končana';

  @override
  String statusDetached(String name) {
    return 'seja »$name« odklopljena';
  }

  @override
  String get statusOnServer => 'teče naprej na strežniku';

  @override
  String get statusFailed => 'povezava ni uspela';

  @override
  String get closeSshTip => 'Zapri sejo SSH';

  @override
  String endSessionTitle(String name) {
    return 'Končati sejo »$name«?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programi, ki tečejo v tej seji na $host, bodo ustavljeni.';
  }

  @override
  String get endSessionNotConnected =>
      'Zavihek ni povezan: za to bo znova odprta povezava (geslo ali geslna fraza bosta zahtevana, če nista shranjena). Če ne uspe, bo zavihek vseeno zaprt, seja pa lahko ostane na strežniku.';

  @override
  String get endButton => 'Končaj';

  @override
  String get detachButton => 'Odklopi';

  @override
  String get detachTip =>
      'Zavihek ostane; seja teče naprej na strežniku in jo je mogoče nadaljevati';

  @override
  String endTip(String name) {
    return 'Ustavi sejo »$name« na strežniku in zapre zavihek';
  }

  @override
  String get allTerminals => 'Vsi terminali';

  @override
  String newTerminalTo(String host) {
    return 'Nov terminal do $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Izpolnite v Gostitelji SSH: $fields';
  }

  @override
  String get newTerminal => 'Nov terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (nepopoln)';
  }

  @override
  String get noHostMenu => 'Ni gostiteljev: dodajte jih v »Gostitelji SSH«';

  @override
  String get noSession => 'Nobena seja SSH ni odprta';

  @override
  String get chooseHostDirect =>
      'Izberite gostitelja: neposredna povezava SSH, brez tunela DNS.';

  @override
  String get chooseHostDns =>
      'Izberite gostitelja: povezava poteka prek tunela DNS.';

  @override
  String get manageHosts => 'Upravljaj gostitelje';

  @override
  String get prevTerminals => 'Prejšnji terminali';

  @override
  String get nextTerminals => 'Naslednji terminali';

  @override
  String get toAdd => 'za izpolnitev';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Seja »$name« odklopljena: teče naprej na $host in jo je mogoče nadaljevati (gumb Nadaljuj).';
  }

  @override
  String sayDetached(String name) {
    return 'Seja »$name« odklopljena: teče naprej na strežniku in jo je mogoče nadaljevati (gumb Nadaljuj).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Povezovanje z $host:$port prek tunela DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Seja SSH vzpostavljena v $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Trajna seja »$name« ($tool): če se povezava izgubi, teče naprej na strežniku in bo nadaljevana ob ponovni povezavi.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Seja »$name« teče naprej na strežniku: Nadaljuj jo znova odpre (za $seconds s), vaš žeton odpravi omejitev.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Prekinjeno. Seja »$name« teče naprej na strežniku in jo je mogoče nadaljevati (gumb Nadaljuj).';
  }

  @override
  String get sayConnectionLost => 'Povezava izgubljena';

  @override
  String get sayEnded => 'Seja končana.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Za povezave brez omejitve vnesite svoj žeton v Nastavitve › Račun VPN-over-DNS in odkljukajte »Anonimni način«.';
  }

  @override
  String sayFailed(String error) {
    return 'Neuspeh: $error';
  }

  @override
  String sayJump(String host) {
    return 'Skok prek $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Neposredna povezava z $host:$port (brez tunela DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Ključa ni mogoče najti: $path';
  }

  @override
  String askPassword(String host) {
    return 'Geslo za $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Geslna fraza ključa $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Ključ $path ni berljiv: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Ključ gostitelja $host se je spremenil!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Prva povezava z $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Predstavljeni ključ se razlikuje od shranjenega. To je morda napad (prestrezanje) ali ponovna namestitev strežnika.';

  @override
  String get hostKeyFirstBody =>
      'Preden ga sprejmete, preverite prstni odtis ključa strežnika:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Shranjen: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokalna preusmeritev 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Strežnik je zavrnil oddaljeno preusmeritev vrat $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Oddaljena preusmeritev vrat $listen strežnika → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Preusmeritev $type $listen ni mogoča: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: odpoved po $tries poskusih. Seja »$name« teče naprej na strežniku in jo je mogoče nadaljevati (gumb Nadaljuj).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: ponovno povezovanje čez $delay s (poskus $n/$total), seja teče naprej na strežniku in bo nadaljevana…';
  }

  @override
  String sayEnding(String name) {
    return 'Končevanje seje »$name« na strežniku…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Končevanje seje »$name« na strežniku (nova povezava)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Za končanje seje »$name« na strežniku se znova odpre povezava.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Seje »$name« na $host ni bilo mogoče končati ($error): zavihek je zaprt, seja pa lahko teče naprej na strežniku (ob naslednji povezavi s tem gostiteljem se bo znova pojavila kot odklopljena).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Ponovno povezovanje preklicano. Seja »$name« teče naprej na strežniku in jo je mogoče nadaljevati (gumb Nadaljuj).';
  }

  @override
  String sayResuming(String name) {
    return 'Nadaljevanje seje »$name«…';
  }

  @override
  String get errTooManyJumps => 'preveč skokov (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'V anonimnem načinu strežnik vsako povezavo prekine $seconds s po odprtju';
  }

  @override
  String logServiceError(String error) {
    return 'Storitev: $error';
  }

  @override
  String logStarting(int n) {
    return 'Zagon: tunelov ob zagonu: $n';
  }

  @override
  String logCannotStart(String error) {
    return 'Storitve ni mogoče zagnati: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Nastavitve zavrnjene: $error';
  }

  @override
  String get logDirectOn =>
      'Neposredni SSH: nove povezave SSH gredo neposredno do gostiteljev, mimo tunela DNS';

  @override
  String get logDirectOff =>
      'SSH prek DNS: nove povezave SSH potekajo prek tunela DNS';

  @override
  String get logTransportChanged =>
      'Razreševalnik ali kodiranje spremenjeno: seja se znova odpre z novo nastavitvijo';

  @override
  String get errLocalPort => 'lokalnih vrat ni bilo mogoče odpreti';

  @override
  String logProbe(String encoding, String size) {
    return 'Preverjanje: izbrano $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Odpiranje seje DNS (razreševalnik $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonimna seja $id odprta: samo ssh, $seconds s na povezavo';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Seja $id odprta, dovoljena vrata: $ports';
  }

  @override
  String get logClosedForChange =>
      'Seja zaprta zaradi zamenjave razreševalnika ali kodiranja: ponovno odpiranje';

  @override
  String logSessionFailed(String reason) {
    return 'Seja ni uspela: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Seja zaprta: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonimna seja končana: dosežen je najdaljši čas. Vnesite svoj žeton v Nastavitve › Račun VPN-over-DNS za seje brez omejitve.';

  @override
  String get notifAnonEndedTitle => 'Anonimna seja končana';

  @override
  String get notifAnonEndedBody =>
      'Dosežen je najdaljši čas anonimne seje. Z vašim žetonom (Nastavitve › Račun VPN-over-DNS) seje nimajo omejitve.';

  @override
  String get notifDnsFailed => 'Povezava DNS ni mogoča';

  @override
  String get notifDnsClosed => 'Seja DNS zaprta';

  @override
  String get logReconnecting => 'Samodejno ponovno povezovanje…';

  @override
  String logServerMessage(String text) {
    return 'Sporočilo strežnika: $text';
  }

  @override
  String get notifServerMessage => 'Sporočilo strežnika VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunel »$name« posluša na $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Poslušanje na $bind ni mogoče: $error';
  }

  @override
  String get notifTunnelDown => 'Tunel ni na voljo';

  @override
  String logStream(int stream, String target) {
    return 'Tok $stream povezan z $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Strežnik je zavrnil povezavo z $target: $reason';
  }

  @override
  String get notifRefused => 'Povezava zavrnjena';

  @override
  String logServiceStopped(String error) {
    return 'Storitev ustavljena: $error';
  }

  @override
  String keyExists(String path) {
    return '$path že obstaja: ohranjen (ni prepisan)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ni uspel: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Ključ ustvarjen: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikona menijske vrstice ni na voljo: $error';
  }

  @override
  String get trayConnectedAnon => '● Povezano · anonimno';

  @override
  String trayConnectedSession(String id) {
    return '● Povezano · seja $id';
  }

  @override
  String get trayConnecting => '◌ Povezovanje…';

  @override
  String get trayIdle => '○ V pripravljenosti';

  @override
  String trayQuota(String used, String limit) {
    return 'Promet tega meseca: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ni tunelov';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Odpri okno';

  @override
  String get trayQuit => 'Končaj VPN-over-DNS';

  @override
  String get storeWindows => 'Upravitelj poverilnic';

  @override
  String get storeMac => 'Verižnik ključev';

  @override
  String get storeOther => 'sistemski verižnik ključev';

  @override
  String get persistToolsAuto => 'tmux, screen ali zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
