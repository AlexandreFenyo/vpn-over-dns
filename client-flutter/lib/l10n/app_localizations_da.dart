// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH-værter';

  @override
  String get tabTunnels => 'Tunneler';

  @override
  String get tabSettings => 'Indstillinger';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'månedens kvote er nået';

  @override
  String get cancel => 'Annuller';

  @override
  String get save => 'Gem';

  @override
  String get delete => 'Slet';

  @override
  String get edit => 'Rediger';

  @override
  String get paste => 'Indsæt';

  @override
  String get copy => 'Kopiér';

  @override
  String get close => 'Luk';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accepter';

  @override
  String get refuse => 'Afvis';

  @override
  String get replaceKey => 'Erstat nøglen';

  @override
  String get none => 'Ingen';

  @override
  String get requiredField => 'Påkrævet';

  @override
  String get portRange => 'Port fra 1 til 65535';

  @override
  String get add => '+ Tilføj';

  @override
  String get forget => 'Glem';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'modtagelse';

  @override
  String get legendUp => 'afsendelse';

  @override
  String get stateConnected => 'Forbundet';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonym · $seconds s pr. forbindelse';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonym · afbrydelse $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id, $duration';
  }

  @override
  String get stateConnecting => 'Forbinder …';

  @override
  String get stateProbing => 'tester resolveren';

  @override
  String get stateDirect => 'Direkte SSH';

  @override
  String get stateDirectSub => 'uden DNS-tunnel · rutet netværk';

  @override
  String get stateIdle => 'Hviletilstand';

  @override
  String get stateIdleSub => 'sessionen åbnes ved den første forbindelse';

  @override
  String get connect => 'Forbind';

  @override
  String get disconnect => 'Afbryd';

  @override
  String get directTipIdle =>
      'Når netværket er rutet til internettet: nye SSH-terminaler forbinder direkte til værterne uden DNS (meget hurtigere). Tunnelerne under fanen Tunneler går altid via DNS.';

  @override
  String get directTipBusy =>
      'Afbryd først DNS-sessionen for at skifte til direkte SSH';

  @override
  String get directLabel => 'Direkte SSH, uden DNS (rutet netværk)';

  @override
  String get windowMinute => 'Seneste minut';

  @override
  String get windowHour => 'Seneste time';

  @override
  String get windowDay => 'Seneste døgn';

  @override
  String get windowAll => 'Siden start';

  @override
  String get metricRtt => 'Svartid';

  @override
  String get metricLoss => 'Tab';

  @override
  String get metricQps => 'Forespørgsler/s';

  @override
  String get metricInFlight => 'Undervejs';

  @override
  String get metricEncoding => 'Kodning';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening lytter · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n forbindelser',
      one: '$n forbindelse',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Ingen tunnel lytter';

  @override
  String get listeningLower => 'lytter';

  @override
  String get quotaMonth => 'Månedens trafik';

  @override
  String get quotaNote =>
      'modtagelse + afsendelse i tunnelen · nulstilles den 1. i måneden';

  @override
  String get gaugeUnit => 'KBIT/S · MODTAGELSE';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Hastighed: $down kbit/s modtagelse, $up kbit/s afsendelse';
  }

  @override
  String peakRate(String rate) {
    return 'top $rate kbit/s';
  }

  @override
  String get appStopped => 'appen stoppet';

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
    return '$h t $m min';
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
  String get encTitle => 'Kodning af DNS-svar';

  @override
  String get encIntro =>
      'Data fra serveren rejser i DNS-svar. Kodningen bestemmer i hvilken form. Ved hver forbindelse prøver appen fra den mest effektive til den mest tolerante og beholder den første, som din resolver lader passere uændret.';

  @override
  String get encRowRaw => 'rå bytes: hurtigst';

  @override
  String get encRowB64 =>
      'base64, hvis resolveren beskadiger ikke-udskrivbare bytes';

  @override
  String get encRowAaaa => 'IPv6-adresser, hvis TXT-svar filtreres';

  @override
  String get encRowA => 'IPv4-adresser: virker overalt, langsomst';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Hastighed. ';

  @override
  String get encThroughputBody =>
      'Kolonnerne angiver nyttedata pr. svar. Downloadhastigheden er nogenlunde proportional med dem: ved samme antal forespørgsler er txt-raw omkring 4,5 gange hurtigere end a. Uploadretningen (128 bytes pr. forespørgsel) afhænger ikke af kodningen.';

  @override
  String get enc1232Head => '1232 eller 512. ';

  @override
  String get enc1232Body =>
      'Svarstørrelse, som vejen til dig lader passere: 1232 bytes med EDNS, ellers 512 (omkring tre gange lavere hastighed).';

  @override
  String get encForceHead => 'Gennemtving en kodning ';

  @override
  String get encForceBody =>
      '(Indstillinger › Avanceret) er kun nyttigt, hvis »auto« vælger forkert. En kodning, der er for ambitiøs til resolveren, giver tab eller slet ingen forbindelse.';

  @override
  String get encNoSession =>
      'Ingen session åben: kodningen vælges ved næste forbindelse.';

  @override
  String get welcome => 'Velkommen til VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Dine TCP-forbindelser går via DNS, hvor alt andet er blokeret.';

  @override
  String get cardAccount => 'Med min konto';

  @override
  String get cardAccountText =>
      'Alle dine tilladte porte, uden tidsgrænse. Opret et token på portalen, og indsæt det her.';

  @override
  String get cardAnon => 'Anonym prøve';

  @override
  String get cardAnonText =>
      'Uden konto: kun ssh (port 22), sessionen afbrydes efter 2 minutter.';

  @override
  String get apiToken => 'API-token';

  @override
  String get noTokenYet =>
      'Intet token endnu? Log ind på portalen https://www.vpnoverdns.com med Google.';

  @override
  String get openPortal => 'Log ind eller opret en konto';

  @override
  String get tokenRefusedTitle => 'Token afvist';

  @override
  String get tokenRefused =>
      'Dette token er ikke længere gyldigt: det er slettet, eller din konto er slettet. Opret et nyt token på portalen, og gem det under Indstillinger › VPN-over-DNS-konto, eller skift til anonym tilstand.';

  @override
  String get anonInfo =>
      'Den anonyme prøve åbner en session på 2 minutter til port 22 på en valgfri maskine. En gratis konto fjerner disse begrænsninger.';

  @override
  String get pathTest => 'Test af DNS-vejen';

  @override
  String get inProgress => 'i gang …';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'intet svar';

  @override
  String get testingText =>
      'Nogle forespørgsler til VPN-over-DNS-serveren via din resolver …';

  @override
  String get testOkText => 'Serveren svarer via din resolver.';

  @override
  String get testFailText =>
      'Din resolver videresender ikke tunnelforespørgslerne: vælg en anden i indstillingerne.';

  @override
  String get continueButton => 'Fortsæt';

  @override
  String get tokenInvalid =>
      'Ugyldigt token: det begynder med vod3_ og kommer fra portalen';

  @override
  String get permanentTunnels => 'Permanente tunneler';

  @override
  String get tunnelsIntro =>
      'Tunneler med »Ved start« lytter fra appens start. DNS-sessionen åbnes først ved den første lokale forbindelse og lukkes efter nogle minutter uden forbindelse.';

  @override
  String get newTunnelButton => '+ Ny tunnel';

  @override
  String get noTunnelExample =>
      'Ingen tunnel. Eksempel: lokal port 2222 til mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '»$name«: din konto tillader kun portene $ports (port $port afvises). Portene indstilles på portalen.';
  }

  @override
  String get colName => 'Navn';

  @override
  String get colLocal => 'Lokal lytning';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'Ved start';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Trafik';

  @override
  String get stoppedLower => 'stoppet';

  @override
  String get portBusy => 'lokal port optaget';

  @override
  String get errorLower => 'fejl';

  @override
  String cutSuffix(String time) {
    return ' · afbrydelse $time';
  }

  @override
  String get deleteTunnelTitle => 'Slet tunnelen?';

  @override
  String deleteTunnelBody(String name) {
    return '»$name« lytter ikke længere.';
  }

  @override
  String get newTunnelTitle => 'Ny tunnel';

  @override
  String get editTunnelTitle => 'Rediger tunnelen';

  @override
  String get tunnelNameHint => 'SSH derhjemme';

  @override
  String get bindAddress => 'Lytteadresse';

  @override
  String get localPort => 'Lokal port';

  @override
  String get bindHelp =>
      '127.0.0.1: kun denne maskine; 0.0.0.0: hele det lokale netværk.';

  @override
  String get destination => 'Destination (navn eller adresse)';

  @override
  String get listenAtStart => 'Lyt, når appen starter';

  @override
  String get nameDestRequired => 'Navn og destination er påkrævet';

  @override
  String get portsBetween => 'Porte mellem 1 og 65535';

  @override
  String get copyForSupport => 'Kopiér til support';

  @override
  String get logCopied => 'Log kopieret';

  @override
  String get searchLabel => 'Søg';

  @override
  String get searchHint => 'navn, adresse …';

  @override
  String get unnamed => '(uden navn)';

  @override
  String get unsavedChanges => 'Ikke gemte ændringer';

  @override
  String get duplicateTip => 'Dupliker værten (navn efterfulgt af #1, #2 …)';

  @override
  String get deleteHostTip => 'Slet værten';

  @override
  String get newHostButton => '+ Ny vært';

  @override
  String importTip(String path) {
    return 'Importerer værterne fra $path';
  }

  @override
  String importButton(String path) {
    return 'Importér $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Tilføj en vært, eller importér din $path.';
  }

  @override
  String get hostBase => 'Vært';

  @override
  String get deleteHostTitle => 'Slet værten?';

  @override
  String deleteHostBody(String name) {
    return '»$name« og dens gemte hemmeligheder slettes.';
  }

  @override
  String importNotFound(String path) {
    return '$path ikke fundet';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n værter importeret fra $path',
      one: '$n vært importeret fra $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nej';

  @override
  String get persistAuto => 'Auto (tmux, ellers screen, ellers zellij)';

  @override
  String get persistTitle => 'Vedvarende session på serveren';

  @override
  String get sessionName => 'Sessionens navn';

  @override
  String get persistHelpOff =>
      'Med en vedvarende session fortsætter dine programmer med at køre på serveren, når forbindelsen mistes, og sessionen kan genoptages: appen forbinder selv igen, og du får din skærm tilbage.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Hver terminal til denne vært har sin egen session på serveren: »$name-1«, »$name-2« … (det første ledige nummer), som oprettes, hvis den ikke findes (startkommandoen køres kun ved oprettelsen). Forbindelsen mistet: automatisk genforbindelse, op til 8 forsøg på 4 minutter. En lukket terminal efterlader sin session på serveren: den næste terminal finder den igen. ${autoNote}For at forlade uden at lukke sessionen: frakobl (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto vælger det første værktøj, der er installeret på serveren; findes der intet, en almindelig shell.';

  @override
  String fillIn(String fields) {
    return 'Skal udfyldes: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Skal udfyldes (gemte indstillinger): $fields';
  }

  @override
  String get openSavedTip =>
      'Åbner terminalen med de gemte indstillinger; dine ændringer bliver i formularen';

  @override
  String get openWithoutSave => 'Åbn en terminal uden at gemme';

  @override
  String get openTerminal => 'Åbn en terminal';

  @override
  String get newHostTitle => 'Ny vært';

  @override
  String get unsavedBanner => '● Ikke gemte ændringer';

  @override
  String get cancelChangesTip =>
      'Fortryd ændringerne: formularen vender tilbage til de gemte indstillinger';

  @override
  String fillBeforeSave(String fields) {
    return 'Skal udfyldes før gemning: $fields';
  }

  @override
  String get displayName => 'Vist navn';

  @override
  String get hostField => 'Vært (navn eller IPv4-/IPv6-adresse)';

  @override
  String get userField => 'Bruger';

  @override
  String get authTitle => 'Godkendelse';

  @override
  String get authInherit => 'Standard';

  @override
  String get authKey => 'SSH-nøgle';

  @override
  String get authPassword => 'Adgangskode';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Nøgler fra $dir';
  }

  @override
  String get privateKey => 'Privat nøgle';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (gemmes i $store; tom: spørges om, hvis nøglen har en)';
  }

  @override
  String passwordLabel(String store) {
    return 'Adgangskode (gemmes i $store; tom: spørges om ved hver forbindelse)';
  }

  @override
  String get noPublicKey => 'ingen offentlig nøgle (.pub) ved siden af';

  @override
  String get copyPublicKey => 'Kopiér den offentlige nøgle';

  @override
  String get publicKeyCopied => 'Offentlig nøgle kopieret';

  @override
  String get generateKey => 'Generer en ny nøgle';

  @override
  String inheritText(String value) {
    return 'Standardgodkendelse, indstillet i Indstillinger: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'nøgle $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standardnøgler fra $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Prøver $path, derefter id_ecdsa og id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Serverens fingeraftryk:';

  @override
  String get fingerprintNone => 'gemmes ved den første forbindelse';

  @override
  String fingerprintSeen(String date) {
    return '· set $date';
  }

  @override
  String get forwardsTitle =>
      'Videresendelser for denne vært (i SSH-sessionen)';

  @override
  String get forwardsNone =>
      'Ingen. Lokal (-L): en port på denne maskine til en adresse, som serveren kan se; ekstern (-R): en port på serveren til denne maskine.';

  @override
  String get startupCommand => 'Startkommando';

  @override
  String get jumpHost => 'Springvært (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekunder, 0: ingen)';

  @override
  String get themeAndFont => 'Terminalens tema og skrifttype';

  @override
  String get themeNight => 'Nat';

  @override
  String get themeLight => 'Lys';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Lokal -L';

  @override
  String get fwdRemote => 'Ekstern -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'destinationsvært';

  @override
  String get hostOnlyProblem => 'Kun værten: porten skal i feltet til højre';

  @override
  String get removeForward => 'Fjern videresendelsen';

  @override
  String get missName => 'det viste navn';

  @override
  String get missHost => 'værten';

  @override
  String get missPort => 'en gyldig port';

  @override
  String get missUser => 'brugeren';

  @override
  String get missKey => 'den private nøgle';

  @override
  String get missForwards =>
      'videresendelserne (porte fra 1 til 65535, destinationsvært)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-konto';

  @override
  String get apiTokenCreated => 'API-token (oprettet på portalen)';

  @override
  String get saveToken => 'Gem token';

  @override
  String allowedPorts(String ports) {
    return 'Tilladte porte: $ports';
  }

  @override
  String get anonymousMode =>
      'Anonym tilstand (kun ssh, sessioner på 2 minutter)';

  @override
  String get tokenRemoved => 'Token fjernet';

  @override
  String tokenSaved(String store) {
    return 'Token gemt i $store';
  }

  @override
  String get cardResolver => 'DNS-resolver';

  @override
  String get resolverNote => 'Resolveren har størst betydning for hastigheden.';

  @override
  String get measuring => 'Måler …';

  @override
  String get measureAll => 'Mål alle';

  @override
  String get enterResolverIp =>
      'Indtast resolverens IP-adresse, og tryk på Retur';

  @override
  String get invalidIp => 'Ugyldig IP-adresse';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip i brug';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'ikke fundet';

  @override
  String get resolverCustom => 'Tilpasset';

  @override
  String get customHint => 'resolverens IP-adresse, derefter Retur';

  @override
  String get fasterResolver => 'En hurtigere resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best svarer i gennemsnit på $ms ms.\nDen, du bruger, $current, $status.\n\nÆndringen genåbner den igangværende session.';
  }

  @override
  String get notMeasured => 'er ikke målt';

  @override
  String answersIn(int ms) {
    return 'svarer på $ms ms';
  }

  @override
  String get answersBadly => 'svarer ikke korrekt';

  @override
  String staySame(String name) {
    return 'Bliv på $name';
  }

  @override
  String switchTo(String name) {
    return 'Skift til $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'intet svar (filtrerer tunnelen?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % tabt';
  }

  @override
  String get cardSshAuth => 'Standardgodkendelse for SSH';

  @override
  String get sshAuthNote =>
      'Bruges af værter, der er sat til »Standard« (valget for nye værter).';

  @override
  String get cardApplication => 'Applikation';

  @override
  String get launchAtLogin =>
      'Start ved login (skjult vindue, tunneler lytter)';

  @override
  String get stayMenuBar => 'Bliv i menulinjen, når vinduet lukkes';

  @override
  String get stayTray => 'Bliv i meddelelsesområdet, når vinduet lukkes';

  @override
  String get autoReconnect =>
      'Genforbind automatisk, hvis sessionen falder under en forbindelse';

  @override
  String get notifyOnDrop =>
      'Underretning, når en tunnel eller sessionen falder';

  @override
  String get cardAdvanced => 'Avanceret';

  @override
  String get parallel => 'Parallelt';

  @override
  String get maxRate => 'Maks. forespørgsler/s';

  @override
  String get closeAfter => 'Luk sessionen efter (min uden forbindelse)';

  @override
  String get verboseLog => 'Detaljeret log';

  @override
  String get advancedNote =>
      'Over 400 forespørgsler pr. sekund begrænser offentlige resolvere serverens adresse. Kodningen gælder med det samme (sessionen genåbnes); de øvrige indstillinger ved næste session.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Kopieret til udklipsholderen';

  @override
  String get resume => 'Genoptag';

  @override
  String get reconnectPersistTip => 'Forbind igen og find sessionen igen';

  @override
  String get reconnectTip => 'Forbind igen';

  @override
  String detachedTitle(String name) {
    return 'Sessionen »$name« frakoblet';
  }

  @override
  String detachedBody(String host) {
    return 'Den fortsætter på $host og kan genoptages, hvor du slap.';
  }

  @override
  String get resumeSession => 'Genoptag sessionen';

  @override
  String get statusConnectingDirect => 'direkte forbindelse …';

  @override
  String get statusConnectingDns => 'forbinder via DNS-tunnelen …';

  @override
  String get statusViaDirect => 'Direkte SSH, uden DNS';

  @override
  String get statusViaDns => 'via DNS-tunnelen';

  @override
  String statusFingerprint(String via) {
    return '$via · fingeraftryk kontrolleret';
  }

  @override
  String statusPersistent(String name) {
    return 'vedvarende session »$name«';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonym forbindelse afbrydes om $time';
  }

  @override
  String get statusEnded => 'sessionen afsluttet';

  @override
  String statusDetached(String name) {
    return 'sessionen »$name« frakoblet';
  }

  @override
  String get statusOnServer => 'den fortsætter på serveren';

  @override
  String get statusFailed => 'forbindelsen mislykkedes';

  @override
  String get closeSshTip => 'Luk SSH-sessionen';

  @override
  String endSessionTitle(String name) {
    return 'Afslut sessionen »$name«?';
  }

  @override
  String endSessionBody(String host) {
    return 'De programmer, der kører i denne session på $host, stoppes.';
  }

  @override
  String get endSessionNotConnected =>
      'Fanen er ikke forbundet: der åbnes en forbindelse igen til det formål (adgangskode eller passphrase spørges om, hvis de ikke er gemt). Mislykkes det, lukkes fanen alligevel, og sessionen kan blive på serveren.';

  @override
  String get endButton => 'Afslut';

  @override
  String get detachButton => 'Frakobl';

  @override
  String get detachTip =>
      'Fanen bliver; sessionen fortsætter på serveren og kan genoptages';

  @override
  String endTip(String name) {
    return 'Stopper sessionen »$name« på serveren og lukker fanen';
  }

  @override
  String get allTerminals => 'Alle terminaler';

  @override
  String newTerminalTo(String host) {
    return 'Ny terminal til $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Skal udfyldes under SSH-værter: $fields';
  }

  @override
  String get newTerminal => 'Ny terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (ufuldstændig)';
  }

  @override
  String get noHostMenu => 'Ingen vært: tilføj en under »SSH-værter«';

  @override
  String get noSession => 'Ingen SSH-session åben';

  @override
  String get chooseHostDirect =>
      'Vælg en vært: direkte SSH-forbindelse, uden DNS-tunnel.';

  @override
  String get chooseHostDns =>
      'Vælg en vært: forbindelsen går via DNS-tunnelen.';

  @override
  String get manageHosts => 'Administrer værter';

  @override
  String get prevTerminals => 'Forrige terminaler';

  @override
  String get nextTerminals => 'Næste terminaler';

  @override
  String get toAdd => 'ufuldstændig';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sessionen »$name« frakoblet: den fortsætter på $host og kan genoptages (knappen Genoptag).';
  }

  @override
  String sayDetached(String name) {
    return 'Sessionen »$name« frakoblet: den fortsætter på serveren og kan genoptages (knappen Genoptag).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Forbinder til $host:$port via DNS-tunnelen …';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-session oprettet på $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Vedvarende session »$name« ($tool): hvis forbindelsen mistes, fortsætter den på serveren og genoptages ved genforbindelsen.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sessionen »$name« fortsætter på serveren: Genoptag åbner den igen (i $seconds s), dit token fjerner begrænsningen.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Afbrudt. Sessionen »$name« fortsætter på serveren og kan genoptages (knappen Genoptag).';
  }

  @override
  String get sayConnectionLost => 'Forbindelsen mistet';

  @override
  String get sayEnded => 'Sessionen afsluttet.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. For forbindelser uden begrænsning skal du angive dit token under Indstillinger › VPN-over-DNS-konto og fjerne markeringen af »Anonym tilstand«.';
  }

  @override
  String sayFailed(String error) {
    return 'Mislykkedes: $error';
  }

  @override
  String sayJump(String host) {
    return 'Spring via $host …';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direkte forbindelse til $host:$port (uden DNS-tunnel) …';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Nøgle ikke fundet: $path';
  }

  @override
  String askPassword(String host) {
    return 'Adgangskode til $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase til nøglen $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Nøglen $path kan ikke læses: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Nøglen til $host er ændret!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Første forbindelse til $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Den viste nøgle afviger fra den gemte. Det kan være et angreb (aflytning) eller en geninstallation af serveren.';

  @override
  String get hostKeyFirstBody =>
      'Kontrollér fingeraftrykket for serverens nøgle, før du accepterer den:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Gemt: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokal videresendelse 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Ekstern videresendelse af port $port afvist af serveren';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Ekstern videresendelse port $listen på serveren → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Videresendelse $type $listen mislykkedes: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: opgiver efter $tries forsøg. Sessionen »$name« fortsætter på serveren og kan genoptages (knappen Genoptag).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: genforbinder om $delay s (forsøg $n/$total), sessionen fortsætter på serveren og genoptages …';
  }

  @override
  String sayEnding(String name) {
    return 'Afslutter sessionen »$name« på serveren …';
  }

  @override
  String sayEndingNew(String name) {
    return 'Afslutter sessionen »$name« på serveren (ny forbindelse) …';
  }

  @override
  String askWhyEnd(String name) {
    return 'For at afslutte sessionen »$name« på serveren åbnes en forbindelse igen.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Sessionen »$name« på $host kunne ikke afsluttes ($error): fanen er lukket, men sessionen kan fortsætte på serveren (den dukker op igen som frakoblet ved næste forbindelse til denne vært).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Genforbindelse annulleret. Sessionen »$name« fortsætter på serveren og kan genoptages (knappen Genoptag).';
  }

  @override
  String sayResuming(String name) {
    return 'Genoptager sessionen »$name« …';
  }

  @override
  String get errTooManyJumps => 'for mange spring (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'I anonym tilstand afbrydes hver forbindelse af serveren $seconds s efter åbningen';
  }

  @override
  String logServiceError(String error) {
    return 'Tjeneste: $error';
  }

  @override
  String logStarting(int n) {
    return 'Start: $n tunnel/tunneler ved start';
  }

  @override
  String logCannotStart(String error) {
    return 'Tjenesten kan ikke startes: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Indstillinger afvist: $error';
  }

  @override
  String get logDirectOn =>
      'Direkte SSH: nye SSH-forbindelser går direkte til værterne, uden DNS-tunnel';

  @override
  String get logDirectOff =>
      'SSH via DNS: nye SSH-forbindelser går via DNS-tunnelen';

  @override
  String get logTransportChanged =>
      'Resolver eller kodning ændret: sessionen genåbnes med den nye indstilling';

  @override
  String get errLocalPort => 'den lokale port kunne ikke åbnes';

  @override
  String logProbe(String encoding, String size) {
    return 'Test: $encoding $size valgt';
  }

  @override
  String logOpening(String resolver) {
    return 'Åbner DNS-sessionen (resolver $resolver) …';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonym session $id åbnet: kun ssh, $seconds s pr. forbindelse';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id åbnet, tilladte porte: $ports';
  }

  @override
  String get logClosedForChange =>
      'Session lukket for at skifte resolver eller kodning: genåbnes';

  @override
  String logSessionFailed(String reason) {
    return 'Sessionen mislykkedes: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session lukket: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonym session afsluttet: maksimal varighed nået. Angiv dit token under Indstillinger › VPN-over-DNS-konto for sessioner uden begrænsning.';

  @override
  String get notifAnonEndedTitle => 'Anonym session afsluttet';

  @override
  String get notifAnonEndedBody =>
      'Den anonyme sessions maksimale varighed er nået. Med dit token (Indstillinger › VPN-over-DNS-konto) har sessioner ingen begrænsning.';

  @override
  String get notifDnsFailed => 'DNS-forbindelse umulig';

  @override
  String get notifDnsClosed => 'DNS-session lukket';

  @override
  String get logReconnecting => 'Automatisk genforbindelse …';

  @override
  String logServerMessage(String text) {
    return 'Besked fra serveren: $text';
  }

  @override
  String get notifServerMessage => 'Besked fra VPN-over-DNS-serveren';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnelen »$name« lytter på $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Kan ikke lytte på $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel utilgængelig';

  @override
  String logStream(int stream, String target) {
    return 'Strøm $stream forbundet til $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Forbindelsen til $target afvist af serveren: $reason';
  }

  @override
  String get notifRefused => 'Forbindelse afvist';

  @override
  String logServiceStopped(String error) {
    return 'Tjenesten stoppet: $error';
  }

  @override
  String keyExists(String path) {
    return '$path findes allerede: beholdes (overskrives ikke)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen mislykkedes: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Nøgle oprettet: $path';
  }

  @override
  String logTray(String error) {
    return 'Menulinjeikonet er ikke tilgængeligt: $error';
  }

  @override
  String get trayConnectedAnon => '● Forbundet · anonym';

  @override
  String trayConnectedSession(String id) {
    return '● Forbundet · session $id';
  }

  @override
  String get trayConnecting => '◌ Forbinder …';

  @override
  String get trayIdle => '○ Hviletilstand';

  @override
  String trayQuota(String used, String limit) {
    return 'Månedens trafik: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ingen tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Åbn vinduet';

  @override
  String get trayQuit => 'Afslut VPN-over-DNS';

  @override
  String get storeWindows => 'Legitimationsstyring';

  @override
  String get storeMac => 'Nøglering';

  @override
  String get storeOther => 'systemets nøglering';

  @override
  String get persistToolsAuto => 'tmux, screen eller zellij';

  @override
  String get shortcutCopy => 'Ctrl+Skift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Skift+V · Skift+Insert';
}
