// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH-verter';

  @override
  String get tabTunnels => 'Tunneler';

  @override
  String get tabSettings => 'Innstillinger';

  @override
  String get tabLog => 'Logg';

  @override
  String get quotaReached => 'månedskvoten er nådd';

  @override
  String get cancel => 'Avbryt';

  @override
  String get save => 'Arkiver';

  @override
  String get delete => 'Slett';

  @override
  String get edit => 'Rediger';

  @override
  String get paste => 'Lim inn';

  @override
  String get copy => 'Kopier';

  @override
  String get close => 'Lukk';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Godta';

  @override
  String get refuse => 'Avvis';

  @override
  String get replaceKey => 'Erstatt nøkkelen';

  @override
  String get none => 'Ingen';

  @override
  String get requiredField => 'Påkrevd';

  @override
  String get portRange => 'Port fra 1 til 65535';

  @override
  String get add => '+ Legg til';

  @override
  String get forget => 'Glem';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'mottak';

  @override
  String get legendUp => 'sending';

  @override
  String get stateConnected => 'Tilkoblet';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonym · $seconds s per tilkobling';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonym · kuttes $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'økt $id · $duration';
  }

  @override
  String get stateConnecting => 'Kobler til …';

  @override
  String get stateProbing => 'tester resolveren';

  @override
  String get stateDirect => 'Direkte SSH';

  @override
  String get stateDirectSub => 'uten DNS-tunnel · rutet nett';

  @override
  String get stateIdle => 'Hvilemodus';

  @override
  String get stateIdleSub => 'økten åpnes ved første tilkobling';

  @override
  String get connect => 'Koble til';

  @override
  String get disconnect => 'Koble fra';

  @override
  String get directTipIdle =>
      'Når nettet er rutet til Internett: nye SSH-terminaler kobler seg direkte til vertene, uten å gå via DNS (mye raskere). Tunnelene i fanen Tunneler går alltid via DNS.';

  @override
  String get directTipBusy =>
      'Koble først fra DNS-økten for å bytte til direkte SSH';

  @override
  String get directLabel => 'Direkte SSH, uten DNS (rutet nett)';

  @override
  String get windowMinute => 'Siste minutt';

  @override
  String get windowHour => 'Siste time';

  @override
  String get windowDay => 'Siste døgn';

  @override
  String get windowAll => 'Siden oppstart';

  @override
  String get metricRtt => 'Rundtur';

  @override
  String get metricLoss => 'Tap';

  @override
  String get metricQps => 'Spørringer/s';

  @override
  String get metricInFlight => 'Underveis';

  @override
  String get metricEncoding => 'Koding';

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
      other: '$n tilkoblinger',
      one: '$n tilkobling',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Ingen tunnel lytter';

  @override
  String get listeningLower => 'lytter';

  @override
  String get quotaMonth => 'Trafikk denne måneden';

  @override
  String get quotaNote =>
      'mottak + sending i tunnelen · nullstilles den 1. i måneden';

  @override
  String get gaugeUnit => 'KBIT/S · MOTTAK';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Hastighet: $down kbit/s mottak, $up kbit/s sending';
  }

  @override
  String peakRate(String rate) {
    return 'topp $rate kbit/s';
  }

  @override
  String get appStopped => 'appen var stoppet';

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
  String get encTitle => 'Koding av DNS-svar';

  @override
  String get encIntro =>
      'Dataene som kommer fra serveren, går i DNS-svar. Kodingen bestemmer i hvilken form. Ved hver tilkobling prøver appen fra den mest effektive til den mest tolerante, og beholder den første som resolveren din slipper uskadd gjennom.';

  @override
  String get encRowRaw => 'rå byte: raskest';

  @override
  String get encRowB64 =>
      'base64, hvis resolveren ødelegger tegn som ikke kan skrives ut';

  @override
  String get encRowAaaa => 'IPv6-adresser, hvis TXT-svar filtreres';

  @override
  String get encRowA => 'IPv4-adresser: virker overalt, tregest';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Gjennomstrømning. ';

  @override
  String get encThroughputBody =>
      'Kolonnene viser nyttedata per svar. Nedlastingshastigheten er omtrent proporsjonal med dem: med samme antall spørringer går txt-raw omtrent 4,5 ganger raskere enn a. Opplastingen (128 byte per spørring) avhenger ikke av kodingen.';

  @override
  String get enc1232Head => '1232 eller 512. ';

  @override
  String get enc1232Body =>
      'Svarstørrelsen som veien helt frem til deg slipper gjennom: 1232 byte med EDNS, ellers 512 (omtrent tre ganger lavere hastighet).';

  @override
  String get encForceHead => 'Tvinge en koding ';

  @override
  String get encForceBody =>
      '(Innstillinger › Avansert) er bare nyttig hvis «auto» velger dårlig. En koding som er for ambisiøs for resolveren gir tap, eller ingen tilkobling i det hele tatt.';

  @override
  String get encNoSession =>
      'Ingen åpen økt: kodingen velges ved neste tilkobling.';

  @override
  String get welcome => 'Velkommen til VPN-over-DNS';

  @override
  String get welcomeSub =>
      'TCP-tilkoblingene dine går via DNS, der alt annet er blokkert.';

  @override
  String get cardAccount => 'Med kontoen min';

  @override
  String get cardAccountText =>
      'Alle portene dine er tillatt, uten tidsbegrensning. Opprett et token på portalen og lim det inn her.';

  @override
  String get cardAnon => 'Anonym prøve';

  @override
  String get cardAnonText =>
      'Uten konto: kun ssh (port 22), økten kuttes etter 2 minutter.';

  @override
  String get apiToken => 'API-token';

  @override
  String get noTokenYet =>
      'Har du ikke token ennå? Logg inn på portalen https://www.vpnoverdns.com med Google.';

  @override
  String get openPortal => 'Logg inn eller opprett en konto';

  @override
  String get tokenRefusedTitle => 'Token avvist';

  @override
  String get tokenRefused =>
      'Dette tokenet er ikke lenger gyldig: det er slettet, eller kontoen din er slettet. Opprett et nytt token på portalen og lagre det under Innstillinger › VPN-over-DNS-konto, eller bytt til anonym modus.';

  @override
  String get anonInfo =>
      'Den anonyme prøven åpner en økt på 2 minutter mot port 22 på maskinen du velger. En gratis konto fjerner disse begrensningene.';

  @override
  String get pathTest => 'Test av DNS-veien';

  @override
  String get inProgress => 'pågår …';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ingen svar';

  @override
  String get testingText =>
      'Noen spørringer til VPN-over-DNS-serveren via resolveren din …';

  @override
  String get testOkText => 'Serveren svarer via resolveren din.';

  @override
  String get testFailText =>
      'Resolveren din videreformidler ikke tunnelens spørringer: velg en annen i innstillingene.';

  @override
  String get continueButton => 'Fortsett';

  @override
  String get tokenInvalid =>
      'Ugyldig token: det begynner med vod3_ og kommer fra portalen';

  @override
  String get permanentTunnels => 'Faste tunneler';

  @override
  String get tunnelsIntro =>
      'Tunnelene «ved oppstart» lytter så snart appen starter. DNS-økten åpnes først ved den første lokale tilkoblingen, og lukkes etter noen minutter uten tilkobling.';

  @override
  String get newTunnelButton => '+ Ny tunnel';

  @override
  String get noTunnelExample =>
      'Ingen tunneler. Eksempel: lokal port 2222 til mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: kontoen din tillater bare portene $ports (port $port vil bli avvist). Portene stilles inn på portalen.';
  }

  @override
  String get colName => 'Navn';

  @override
  String get colLocal => 'Lokal lytting';

  @override
  String get colDest => 'Mål';

  @override
  String get colAuto => 'Ved oppstart';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Trafikk';

  @override
  String get stoppedLower => 'stoppet';

  @override
  String get portBusy => 'lokal port opptatt';

  @override
  String get errorLower => 'feil';

  @override
  String cutSuffix(String time) {
    return ' · kuttes $time';
  }

  @override
  String get deleteTunnelTitle => 'Slette tunnelen?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» vil ikke lenger lytte.';
  }

  @override
  String get newTunnelTitle => 'Ny tunnel';

  @override
  String get editTunnelTitle => 'Rediger tunnelen';

  @override
  String get tunnelNameHint => 'SSH hjemme';

  @override
  String get bindAddress => 'Lytteadresse';

  @override
  String get localPort => 'Lokal port';

  @override
  String get bindHelp =>
      '127.0.0.1: bare denne maskinen; 0.0.0.0: hele det lokale nettet.';

  @override
  String get destination => 'Mål (navn eller adresse)';

  @override
  String get listenAtStart => 'Lytt når appen starter';

  @override
  String get nameDestRequired => 'Navn og mål er påkrevd';

  @override
  String get portsBetween => 'Porter mellom 1 og 65535';

  @override
  String get copyForSupport => 'Kopier til support';

  @override
  String get logCopied => 'Loggen er kopiert';

  @override
  String get searchLabel => 'Søk';

  @override
  String get searchHint => 'navn, adresse …';

  @override
  String get unnamed => '(uten navn)';

  @override
  String get unsavedChanges => 'Ulagrede endringer';

  @override
  String get duplicateTip => 'Dupliser verten (navn etterfulgt av #1, #2 …)';

  @override
  String get deleteHostTip => 'Slett verten';

  @override
  String get newHostButton => '+ Ny vert';

  @override
  String importTip(String path) {
    return 'Importerer vertene fra $path';
  }

  @override
  String importButton(String path) {
    return 'Importer fra $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Legg til en vert, eller importer $path.';
  }

  @override
  String get hostBase => 'Vert';

  @override
  String get deleteHostTitle => 'Slette verten?';

  @override
  String deleteHostBody(String name) {
    return '«$name» og de lagrede hemmelighetene slettes.';
  }

  @override
  String importNotFound(String path) {
    return '$path ble ikke funnet';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n verter importert fra $path',
      one: '$n vert importert fra $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nei';

  @override
  String get persistAuto => 'Auto (tmux, ellers screen, ellers zellij)';

  @override
  String get persistTitle => 'Vedvarende økt på serveren';

  @override
  String get sessionName => 'Øktnavn';

  @override
  String get persistHelpOff =>
      'Med en vedvarende økt fortsetter programmene dine på serveren når forbindelsen brytes, og økten kan gjenopptas: appen kobler til igjen av seg selv, og du finner skjermen din igjen.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Hver terminal til denne verten har sin egen økt på serveren: «$name-1», «$name-2» … (første ledige nummer), opprettet hvis den ikke finnes (oppstartskommandoen kjøres bare når den opprettes). Brutt forbindelse: automatisk ny tilkobling, opptil 8 forsøk over 4 minutter. En lukket terminal lar økten bli igjen på serveren: neste terminal finner den. ${autoNote}For å gå ut uten å lukke økten: koble fra (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto velger det første verktøyet som er installert på serveren; hvis det ikke er noe, et vanlig skall.';

  @override
  String fillIn(String fields) {
    return 'Må fylles ut: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Må fylles ut (arkiverte innstillinger): $fields';
  }

  @override
  String get openSavedTip =>
      'Åpner terminalen med de arkiverte innstillingene; endringene dine blir stående i skjemaet';

  @override
  String get openWithoutSave => 'Åpne en terminal uten å arkivere';

  @override
  String get openTerminal => 'Åpne en terminal';

  @override
  String get newHostTitle => 'Ny vert';

  @override
  String get unsavedBanner => '● Ulagrede endringer';

  @override
  String get cancelChangesTip =>
      'Forkast endringene: skjemaet går tilbake til de arkiverte innstillingene';

  @override
  String fillBeforeSave(String fields) {
    return 'Må fylles ut før arkivering: $fields';
  }

  @override
  String get displayName => 'Visningsnavn';

  @override
  String get hostField => 'Vert (navn eller IPv4-/IPv6-adresse)';

  @override
  String get userField => 'Bruker';

  @override
  String get authTitle => 'Autentisering';

  @override
  String get authInherit => 'Standard';

  @override
  String get authKey => 'SSH-nøkkel';

  @override
  String get authPassword => 'Passord';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Nøkler fra $dir';
  }

  @override
  String get privateKey => 'Privat nøkkel';

  @override
  String passphraseLabel(String store) {
    return 'Passfrase (lagres i $store; tom: spørres om hvis nøkkelen har en)';
  }

  @override
  String passwordLabel(String store) {
    return 'Passord (lagres i $store; tomt: spørres om ved hver tilkobling)';
  }

  @override
  String get noPublicKey => 'ingen offentlig nøkkel (.pub) ved siden av';

  @override
  String get copyPublicKey => 'Kopier den offentlige nøkkelen';

  @override
  String get publicKeyCopied => 'Offentlig nøkkel kopiert';

  @override
  String get generateKey => 'Generer en ny nøkkel';

  @override
  String inheritText(String value) {
    return 'Standard autentisering, angitt i Innstillinger: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'nøkkel $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standardnøkler fra $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Prøver $path, id_ecdsa og deretter id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Serverens fingeravtrykk:';

  @override
  String get fingerprintNone => 'lagres ved første tilkobling';

  @override
  String fingerprintSeen(String date) {
    return '· sett $date';
  }

  @override
  String get forwardsTitle => 'Viderekoblinger for denne verten (i SSH-økten)';

  @override
  String get forwardsNone =>
      'Ingen. Lokal (-L): en port på denne maskinen til en adresse sett fra serveren; ekstern (-R): en port på serveren til denne maskinen.';

  @override
  String get startupCommand => 'Kommando ved oppstart';

  @override
  String get jumpHost => 'Hoppvert (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekunder, 0: ingen)';

  @override
  String get themeAndFont => 'Tema og skrift i terminalen';

  @override
  String get themeNight => 'Natt';

  @override
  String get themeLight => 'Lys';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size punkt';
  }

  @override
  String get fwdLocal => 'Lokal -L';

  @override
  String get fwdRemote => 'Ekstern -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'målvert';

  @override
  String get hostOnlyProblem => 'Bare verten: porten skal i feltet til høyre';

  @override
  String get removeForward => 'Fjern viderekoblingen';

  @override
  String get missName => 'visningsnavnet';

  @override
  String get missHost => 'verten';

  @override
  String get missPort => 'en gyldig port';

  @override
  String get missUser => 'brukeren';

  @override
  String get missKey => 'den private nøkkelen';

  @override
  String get missForwards =>
      'viderekoblingene (porter fra 1 til 65535, målvert)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-konto';

  @override
  String get apiTokenCreated => 'API-token (opprettet på portalen)';

  @override
  String get saveToken => 'Arkiver tokenet';

  @override
  String allowedPorts(String ports) {
    return 'Tillatte porter: $ports';
  }

  @override
  String get anonymousMode => 'Anonym modus (kun ssh, økter på 2 minutter)';

  @override
  String get tokenRemoved => 'Token slettet';

  @override
  String tokenSaved(String store) {
    return 'Token lagret i $store';
  }

  @override
  String get cardResolver => 'DNS-resolver';

  @override
  String get resolverNote => 'Resolveren påvirker hastigheten mest.';

  @override
  String get measuring => 'Måler …';

  @override
  String get measureAll => 'Mål alle';

  @override
  String get enterResolverIp =>
      'Skriv inn resolverens IP-adresse, og trykk Enter';

  @override
  String get invalidIp => 'Ugyldig IP-adresse';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip i bruk';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'ikke funnet';

  @override
  String get resolverCustom => 'Egendefinert';

  @override
  String get customHint => 'resolverens IP-adresse, så Enter';

  @override
  String get fasterResolver => 'En raskere resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best svarer i gjennomsnitt på $ms ms.\nDen du bruker, $current, $status.\n\nEndringen åpner den pågående økten på nytt.';
  }

  @override
  String get notMeasured => 'er ikke målt';

  @override
  String answersIn(int ms) {
    return 'svarer på $ms ms';
  }

  @override
  String get answersBadly => 'svarer ikke riktig';

  @override
  String staySame(String name) {
    return 'Bli på $name';
  }

  @override
  String switchTo(String name) {
    return 'Bytt til $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'ingen svar (filtrerer den tunnelen?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % tapt';
  }

  @override
  String get cardSshAuth => 'Standard SSH-autentisering';

  @override
  String get sshAuthNote =>
      'Brukes av verter som er satt til «Standard» (valget for nye verter).';

  @override
  String get cardApplication => 'Applikasjon';

  @override
  String get launchAtLogin =>
      'Start ved pålogging (skjult vindu, tunneler lytter)';

  @override
  String get stayMenuBar => 'Bli i menylinjen når vinduet lukkes';

  @override
  String get stayTray => 'Bli i systemstatusfeltet når vinduet lukkes';

  @override
  String get autoReconnect =>
      'Automatisk ny tilkobling hvis økten faller under en tilkobling';

  @override
  String get notifyOnDrop => 'Varsel når en tunnel eller økten faller';

  @override
  String get cardAdvanced => 'Avansert';

  @override
  String get parallel => 'Parallelle';

  @override
  String get maxRate => 'Maks spørringer/s';

  @override
  String get closeAfter => 'Lukk økten etter (min uten tilkobling)';

  @override
  String get verboseLog => 'Detaljert logg';

  @override
  String get advancedNote =>
      'Over 400 spørringer per sekund begrenser offentlige resolvere serverens adresse. Kodingen gjelder med en gang (økten åpnes på nytt); de andre innstillingene ved neste økt.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Kopiert til utklippstavlen';

  @override
  String get resume => 'Gjenoppta';

  @override
  String get reconnectPersistTip => 'Koble til igjen og finn økten';

  @override
  String get reconnectTip => 'Koble til igjen';

  @override
  String detachedTitle(String name) {
    return 'Økten «$name» er løsnet';
  }

  @override
  String detachedBody(String host) {
    return 'Den fortsetter på $host og kan gjenopptas der du slapp.';
  }

  @override
  String get resumeSession => 'Gjenoppta økten';

  @override
  String get statusConnectingDirect => 'direkte tilkobling …';

  @override
  String get statusConnectingDns => 'kobler til via DNS-tunnelen …';

  @override
  String get statusViaDirect => 'Direkte SSH, uten DNS';

  @override
  String get statusViaDns => 'via DNS-tunnelen';

  @override
  String statusFingerprint(String via) {
    return '$via · fingeravtrykk bekreftet';
  }

  @override
  String statusPersistent(String name) {
    return 'vedvarende økt «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonym tilkobling kuttes om $time';
  }

  @override
  String get statusEnded => 'økten er avsluttet';

  @override
  String statusDetached(String name) {
    return 'økten «$name» er løsnet';
  }

  @override
  String get statusOnServer => 'den fortsetter på serveren';

  @override
  String get statusFailed => 'tilkoblingen mislyktes';

  @override
  String get closeSshTip => 'Lukk SSH-økten';

  @override
  String endSessionTitle(String name) {
    return 'Avslutte økten «$name»?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programmene som kjører i denne økten på $host, blir stoppet.';
  }

  @override
  String get endSessionNotConnected =>
      'Fanen er ikke tilkoblet: det åpnes en ny tilkobling for dette (passord eller passfrase spørres om hvis de ikke er lagret). Hvis det mislykkes, lukkes fanen likevel, og økten kan bli igjen på serveren.';

  @override
  String get endButton => 'Avslutt';

  @override
  String get detachButton => 'Løsne';

  @override
  String get detachTip =>
      'Fanen blir stående; økten fortsetter på serveren og kan gjenopptas';

  @override
  String endTip(String name) {
    return 'Stopper økten «$name» på serveren og lukker fanen';
  }

  @override
  String get allTerminals => 'Alle terminaler';

  @override
  String newTerminalTo(String host) {
    return 'Ny terminal til $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Må fylles ut i SSH-verter: $fields';
  }

  @override
  String get newTerminal => 'Ny terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (må fullføres)';
  }

  @override
  String get noHostMenu => 'Ingen verter: legg til i «SSH-verter»';

  @override
  String get noSession => 'Ingen åpen SSH-økt';

  @override
  String get chooseHostDirect =>
      'Velg en vert: direkte SSH-tilkobling, uten DNS-tunnelen.';

  @override
  String get chooseHostDns =>
      'Velg en vert: tilkoblingen går via DNS-tunnelen.';

  @override
  String get manageHosts => 'Administrer verter';

  @override
  String get prevTerminals => 'Forrige terminaler';

  @override
  String get nextTerminals => 'Neste terminaler';

  @override
  String get toAdd => 'må fullføres';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Økten «$name» er løsnet: den fortsetter på $host og kan gjenopptas (knappen Gjenoppta).';
  }

  @override
  String sayDetached(String name) {
    return 'Økten «$name» er løsnet: den fortsetter på serveren og kan gjenopptas (knappen Gjenoppta).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Kobler til $host:$port via DNS-tunnelen …';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-økt opprettet på $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Vedvarende økt «$name» ($tool): hvis forbindelsen brytes, fortsetter den på serveren og gjenopptas ved ny tilkobling.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Økten «$name» fortsetter på serveren: Gjenoppta åpner den på nytt (for $seconds s), tokenet ditt fjerner begrensningen.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Frakoblet. Økten «$name» fortsetter på serveren og kan gjenopptas (knappen Gjenoppta).';
  }

  @override
  String get sayConnectionLost => 'Forbindelsen brøt';

  @override
  String get sayEnded => 'Økten er avsluttet.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. For tilkoblinger uten begrensning, angi tokenet ditt i Innstillinger › VPN-over-DNS-konto og fjern avmerkingen for «Anonym modus».';
  }

  @override
  String sayFailed(String error) {
    return 'Mislyktes: $error';
  }

  @override
  String sayJump(String host) {
    return 'Hopper via $host …';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direkte tilkobling til $host:$port (uten DNS-tunnelen) …';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Nøkkel ikke funnet: $path';
  }

  @override
  String askPassword(String host) {
    return 'Passord for $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passfrase for nøkkelen $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Nøkkelen $path kan ikke leses: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Nøkkelen til $host har endret seg!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Første tilkobling til $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Nøkkelen som presenteres, er forskjellig fra den lagrede. Det kan være et angrep (avlytting) eller en ominstallering av serveren.';

  @override
  String get hostKeyFirstBody =>
      'Kontroller fingeravtrykket til serverens nøkkel før du godtar den:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Lagret: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokal viderekobling 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Ekstern viderekobling av port $port avvist av serveren';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Ekstern viderekobling port $listen på serveren → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Viderekobling $type $listen mislyktes: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: gir opp etter $tries forsøk. Økten «$name» fortsetter på serveren og kan gjenopptas (knappen Gjenoppta).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: ny tilkobling om $delay s (forsøk $n/$total), økten fortsetter på serveren og gjenopptas …';
  }

  @override
  String sayEnding(String name) {
    return 'Avslutter økten «$name» på serveren …';
  }

  @override
  String sayEndingNew(String name) {
    return 'Avslutter økten «$name» på serveren (ny tilkobling) …';
  }

  @override
  String askWhyEnd(String name) {
    return 'For å avslutte økten «$name» på serveren åpnes en tilkobling på nytt.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Økten «$name» på $host kunne ikke avsluttes ($error): fanen er lukket, men økten kan fortsette på serveren (den dukker opp igjen som løsnet ved neste tilkobling til denne verten).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Ny tilkobling avbrutt. Økten «$name» fortsetter på serveren og kan gjenopptas (knappen Gjenoppta).';
  }

  @override
  String sayResuming(String name) {
    return 'Gjenopptar økten «$name» …';
  }

  @override
  String get errTooManyJumps => 'for mange hopp (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'I anonym modus kuttes hver tilkobling av serveren $seconds s etter at den ble åpnet';
  }

  @override
  String logServiceError(String error) {
    return 'Tjeneste: $error';
  }

  @override
  String logStarting(int n) {
    return 'Oppstart: $n tunnel(er) ved oppstart';
  }

  @override
  String logCannotStart(String error) {
    return 'Kan ikke starte tjenesten: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Innstillinger avvist: $error';
  }

  @override
  String get logDirectOn =>
      'Direkte SSH: nye SSH-tilkoblinger går rett til vertene, uten DNS-tunnelen';

  @override
  String get logDirectOff =>
      'SSH via DNS: nye SSH-tilkoblinger går via DNS-tunnelen';

  @override
  String get logTransportChanged =>
      'Resolver eller koding endret: økten åpnes på nytt med den nye innstillingen';

  @override
  String get errLocalPort => 'den lokale porten kunne ikke åpnes';

  @override
  String logProbe(String encoding, String size) {
    return 'Test: $encoding $size valgt';
  }

  @override
  String logOpening(String resolver) {
    return 'Åpner DNS-økten (resolver $resolver) …';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonym økt $id åpnet: kun ssh, $seconds s per tilkobling';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Økt $id åpnet, tillatte porter: $ports';
  }

  @override
  String get logClosedForChange =>
      'Økten er lukket for å bytte resolver eller koding: åpnes på nytt';

  @override
  String logSessionFailed(String reason) {
    return 'Økten mislyktes: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Økten er lukket: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonym økt avsluttet: maksimal varighet nådd. Angi tokenet ditt i Innstillinger › VPN-over-DNS-konto for økter uten begrensning.';

  @override
  String get notifAnonEndedTitle => 'Anonym økt avsluttet';

  @override
  String get notifAnonEndedBody =>
      'Maksimal varighet for den anonyme økten er nådd. Med tokenet ditt (Innstillinger › VPN-over-DNS-konto) har øktene ingen begrensning.';

  @override
  String get notifDnsFailed => 'DNS-tilkobling mislyktes';

  @override
  String get notifDnsClosed => 'DNS-økten er lukket';

  @override
  String get logReconnecting => 'Automatisk ny tilkobling …';

  @override
  String logServerMessage(String text) {
    return 'Melding fra serveren: $text';
  }

  @override
  String get notifServerMessage => 'Melding fra VPN-over-DNS-serveren';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel «$name» lytter på $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Kan ikke lytte på $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel utilgjengelig';

  @override
  String logStream(int stream, String target) {
    return 'Strøm $stream koblet til $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Tilkobling til $target avvist av serveren: $reason';
  }

  @override
  String get notifRefused => 'Tilkobling avvist';

  @override
  String logServiceStopped(String error) {
    return 'Tjenesten er stoppet: $error';
  }

  @override
  String keyExists(String path) {
    return '$path finnes allerede: beholdt (ikke overskrevet)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen mislyktes: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Nøkkel opprettet: $path';
  }

  @override
  String logTray(String error) {
    return 'Menylinjeikonet er utilgjengelig: $error';
  }

  @override
  String get trayConnectedAnon => '● Tilkoblet · anonym';

  @override
  String trayConnectedSession(String id) {
    return '● Tilkoblet · økt $id';
  }

  @override
  String get trayConnecting => '◌ Kobler til …';

  @override
  String get trayIdle => '○ Hvilemodus';

  @override
  String trayQuota(String used, String limit) {
    return 'Trafikk denne måneden: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ingen tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Åpne vinduet';

  @override
  String get trayQuit => 'Avslutt VPN-over-DNS';

  @override
  String get storeWindows => 'Legitimasjonsbehandling';

  @override
  String get storeMac => 'Nøkkelring';

  @override
  String get storeOther => 'systemets nøkkelring';

  @override
  String get persistToolsAuto => 'tmux, screen eller zellij';

  @override
  String get shortcutCopy => 'Ctrl+Skift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Skift+V · Skift+Insert';
}
