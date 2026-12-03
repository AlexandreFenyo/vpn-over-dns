// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH-hosts';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Instellingen';

  @override
  String get tabLog => 'Logboek';

  @override
  String get quotaReached => 'maandquotum bereikt';

  @override
  String get cancel => 'Annuleer';

  @override
  String get save => 'Bewaar';

  @override
  String get delete => 'Verwijder';

  @override
  String get edit => 'Wijzig';

  @override
  String get paste => 'Plak';

  @override
  String get copy => 'Kopieer';

  @override
  String get close => 'Sluit';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accepteer';

  @override
  String get refuse => 'Weiger';

  @override
  String get replaceKey => 'Vervang de sleutel';

  @override
  String get none => 'Geen';

  @override
  String get requiredField => 'Verplicht';

  @override
  String get portRange => 'Poort van 1 tot 65535';

  @override
  String get add => '+ Voeg toe';

  @override
  String get forget => 'Vergeet';

  @override
  String get port => 'Poort';

  @override
  String get legendDown => 'ontvangst';

  @override
  String get legendUp => 'verzending';

  @override
  String get stateConnected => 'Verbonden';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anoniem · $seconds s per verbinding';
  }

  @override
  String stateAnonCut(String time) {
    return 'anoniem · onderbreking $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sessie $id · $duration';
  }

  @override
  String get stateConnecting => 'Verbinden…';

  @override
  String get stateProbing => 'resolver wordt getest';

  @override
  String get stateDirect => 'Directe SSH';

  @override
  String get stateDirectSub => 'zonder DNS-tunnel · gerouteerd netwerk';

  @override
  String get stateIdle => 'Slaapstand';

  @override
  String get stateIdleSub => 'sessie wordt bij de eerste verbinding geopend';

  @override
  String get connect => 'Verbind';

  @override
  String get disconnect => 'Verbreek';

  @override
  String get directTipIdle =>
      'Wanneer het netwerk naar internet is gerouteerd: nieuwe SSH-terminals verbinden rechtstreeks met de hosts, zonder DNS (veel sneller). De tunnels op het tabblad Tunnels lopen altijd via DNS.';

  @override
  String get directTipBusy =>
      'Verbreek eerst de DNS-sessie om over te schakelen naar directe SSH';

  @override
  String get directLabel => 'Directe SSH, zonder DNS (gerouteerd netwerk)';

  @override
  String get windowMinute => 'Laatste minuut';

  @override
  String get windowHour => 'Laatste uur';

  @override
  String get windowDay => 'Laatste dag';

  @override
  String get windowAll => 'Sinds de start';

  @override
  String get metricRtt => 'Heen-en-weer';

  @override
  String get metricLoss => 'Verlies';

  @override
  String get metricQps => 'Verzoeken/s';

  @override
  String get metricInFlight => 'Onderweg';

  @override
  String get metricEncoding => 'Codering';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'systeem';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening luisterend · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n verbindingen',
      one: '$n verbinding',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Geen tunnel luistert';

  @override
  String get listeningLower => 'luistert';

  @override
  String get quotaMonth => 'Verkeer van de maand';

  @override
  String get quotaNote =>
      'ontvangst + verzending in de tunnel · op de 1e van de maand op nul gezet';

  @override
  String get gaugeUnit => 'KBIT/S · ONTVANGST';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Snelheid: $down kbit/s ontvangst, $up kbit/s verzending';
  }

  @override
  String peakRate(String rate) {
    return 'piek $rate kbit/s';
  }

  @override
  String get appStopped => 'app gestopt';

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
    return '$h u $m min';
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
  String get encTitle => 'Codering van DNS-antwoorden';

  @override
  String get encIntro =>
      'De gegevens die van de server komen, reizen in DNS-antwoorden. De codering bepaalt in welke vorm. Bij elke verbinding probeert de app van de efficiëntste tot de meest tolerante en houdt de eerste die uw resolver ongewijzigd doorlaat.';

  @override
  String get encRowRaw => 'ruwe bytes: het snelst';

  @override
  String get encRowB64 =>
      'base64, als de resolver niet-afdrukbare bytes beschadigt';

  @override
  String get encRowAaaa => 'IPv6-adressen, als TXT-antwoorden worden gefilterd';

  @override
  String get encRowA => 'IPv4-adressen: werkt overal, het traagst';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Snelheid. ';

  @override
  String get encThroughputBody =>
      'De kolommen geven de nuttige gegevens per antwoord. De downloadsnelheid is er ongeveer evenredig mee: bij een gelijk aantal verzoeken is txt-raw ongeveer 4,5 keer sneller dan a. De uploadrichting (128 bytes per verzoek) hangt niet van de codering af.';

  @override
  String get enc1232Head => '1232 of 512. ';

  @override
  String get enc1232Body =>
      'Antwoordgrootte die het pad naar u doorlaat: 1232 bytes met EDNS, anders 512 (ongeveer drie keer minder snelheid).';

  @override
  String get encForceHead => 'Een codering afdwingen ';

  @override
  String get encForceBody =>
      '(Instellingen › Geavanceerd) is alleen nuttig als “auto” verkeerd kiest. Een codering die te ambitieus is voor de resolver geeft verlies, of helemaal geen verbinding.';

  @override
  String get encNoSession =>
      'Geen sessie geopend: de codering wordt bij de volgende verbinding gekozen.';

  @override
  String get welcome => 'Welkom bij VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Uw TCP-verbindingen lopen via DNS, waar de rest geblokkeerd is.';

  @override
  String get cardAccount => 'Met mijn account';

  @override
  String get cardAccountText =>
      'Al uw toegestane poorten, zonder tijdslimiet. Maak een token aan op het portaal en plak het hier.';

  @override
  String get cardAnon => 'Anonieme proef';

  @override
  String get cardAnonText =>
      'Zonder account: alleen ssh (poort 22), sessie wordt na 2 minuten verbroken.';

  @override
  String get apiToken => 'API-token';

  @override
  String get noTokenYet =>
      'Nog geen token? Log met Google in op het portaal https://www.vpnoverdns.com.';

  @override
  String get openPortal => 'Inloggen of een account aanmaken';

  @override
  String get tokenRefusedTitle => 'Token geweigerd';

  @override
  String get tokenRefused =>
      'Dit token is niet meer geldig: het is verwijderd, of je account is verwijderd. Maak een nieuw token aan op het portaal en sla het op in Instellingen › VPN-over-DNS-account, of schakel over naar de anonieme modus.';

  @override
  String get anonInfo =>
      'De anonieme proef opent een sessie van 2 minuten naar poort 22 van een machine naar keuze. Een gratis account heft deze beperkingen op.';

  @override
  String get pathTest => 'Test van het DNS-pad';

  @override
  String get inProgress => 'bezig…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'geen antwoord';

  @override
  String get testingText =>
      'Enkele verzoeken naar de VPN-over-DNS-server via uw resolver…';

  @override
  String get testOkText => 'De server antwoordt via uw resolver.';

  @override
  String get testFailText =>
      'Uw resolver geeft de tunnelverzoeken niet door: kies een andere in de instellingen.';

  @override
  String get continueButton => 'Ga door';

  @override
  String get tokenInvalid =>
      'Ongeldig token: het begint met vod3_ en komt van het portaal';

  @override
  String get permanentTunnels => 'Permanente tunnels';

  @override
  String get tunnelsIntro =>
      'Tunnels met “Bij het opstarten” luisteren vanaf het starten van de app. De DNS-sessie wordt pas bij de eerste lokale verbinding geopend en na enkele minuten zonder verbinding weer gesloten.';

  @override
  String get newTunnelButton => '+ Nieuwe tunnel';

  @override
  String get noTunnelExample =>
      'Geen tunnel. Voorbeeld: lokale poort 2222 naar mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: uw account staat alleen de poorten $ports toe (poort $port wordt geweigerd). De poorten worden op het portaal ingesteld.';
  }

  @override
  String get colName => 'Naam';

  @override
  String get colLocal => 'Lokale luisterpoort';

  @override
  String get colDest => 'Bestemming';

  @override
  String get colAuto => 'Bij het opstarten';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Verkeer';

  @override
  String get stoppedLower => 'gestopt';

  @override
  String get portBusy => 'lokale poort bezet';

  @override
  String get errorLower => 'fout';

  @override
  String cutSuffix(String time) {
    return ' · onderbreking $time';
  }

  @override
  String get deleteTunnelTitle => 'Tunnel verwijderen?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” luistert niet meer.';
  }

  @override
  String get newTunnelTitle => 'Nieuwe tunnel';

  @override
  String get editTunnelTitle => 'Tunnel wijzigen';

  @override
  String get tunnelNameHint => 'SSH thuis';

  @override
  String get bindAddress => 'Luisteradres';

  @override
  String get localPort => 'Lokale poort';

  @override
  String get bindHelp =>
      '127.0.0.1: alleen deze machine; 0.0.0.0: het hele lokale netwerk.';

  @override
  String get destination => 'Bestemming (naam of adres)';

  @override
  String get listenAtStart => 'Luisteren bij het opstarten van de app';

  @override
  String get nameDestRequired => 'Naam en bestemming zijn verplicht';

  @override
  String get portsBetween => 'Poorten tussen 1 en 65535';

  @override
  String get copyForSupport => 'Kopieer voor support';

  @override
  String get logCopied => 'Logboek gekopieerd';

  @override
  String get searchLabel => 'Zoek';

  @override
  String get searchHint => 'naam, adres…';

  @override
  String get unnamed => '(naamloos)';

  @override
  String get unsavedChanges => 'Niet-bewaarde wijzigingen';

  @override
  String get duplicateTip => 'Host dupliceren (naam gevolgd door #1, #2…)';

  @override
  String get deleteHostTip => 'Verwijder de host';

  @override
  String get newHostButton => '+ Nieuwe host';

  @override
  String importTip(String path) {
    return 'Importeert de hosts uit $path';
  }

  @override
  String importButton(String path) {
    return 'Importeer $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Voeg een host toe, of importeer uw $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Host verwijderen?';

  @override
  String deleteHostBody(String name) {
    return '“$name” en de bewaarde geheimen ervan worden verwijderd.';
  }

  @override
  String importNotFound(String path) {
    return '$path niet gevonden';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts geïmporteerd uit $path',
      one: '$n host geïmporteerd uit $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nee';

  @override
  String get persistAuto => 'Auto (tmux, anders screen, anders zellij)';

  @override
  String get persistTitle => 'Persistente sessie op de server';

  @override
  String get sessionName => 'Naam van de sessie';

  @override
  String get persistHelpOff =>
      'Met een persistente sessie blijven uw programma’s op de server draaien als de verbinding wegvalt, en kan de sessie worden hervat: de app verbindt zichzelf opnieuw en u vindt uw scherm terug.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Elke terminal naar deze host heeft een eigen sessie op de server: “$name-1”, “$name-2”… (het eerste vrije nummer), aangemaakt als ze niet bestaat (het opstartcommando wordt alleen bij het aanmaken uitgevoerd). Verbinding verloren: automatisch opnieuw verbinden, tot 8 pogingen in 4 minuten. Een gesloten terminal laat zijn sessie op de server staan: de volgende terminal vindt ze terug. ${autoNote}Om te verlaten zonder de sessie te sluiten: loskoppelen (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto neemt de eerste op de server geïnstalleerde tool; als er geen is, een gewone shell.';

  @override
  String fillIn(String fields) {
    return 'In te vullen: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'In te vullen (bewaarde instellingen): $fields';
  }

  @override
  String get openSavedTip =>
      'Opent de terminal met de bewaarde instellingen; uw wijzigingen blijven in het formulier';

  @override
  String get openWithoutSave => 'Open een terminal zonder te bewaren';

  @override
  String get openTerminal => 'Open een terminal';

  @override
  String get newHostTitle => 'Nieuwe host';

  @override
  String get unsavedBanner => '● Niet-bewaarde wijzigingen';

  @override
  String get cancelChangesTip =>
      'Wijzigingen annuleren: het formulier keert terug naar de bewaarde instellingen';

  @override
  String fillBeforeSave(String fields) {
    return 'In te vullen voor het bewaren: $fields';
  }

  @override
  String get displayName => 'Weergegeven naam';

  @override
  String get hostField => 'Host (naam of IPv4-/IPv6-adres)';

  @override
  String get userField => 'Gebruiker';

  @override
  String get authTitle => 'Authenticatie';

  @override
  String get authInherit => 'Standaard';

  @override
  String get authKey => 'SSH-sleutel';

  @override
  String get authPassword => 'Wachtwoord';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Sleutels uit $dir';
  }

  @override
  String get privateKey => 'Privésleutel';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (bewaard in $store; leeg: gevraagd als de sleutel er een heeft)';
  }

  @override
  String passwordLabel(String store) {
    return 'Wachtwoord (bewaard in $store; leeg: bij elke verbinding gevraagd)';
  }

  @override
  String get noPublicKey => 'geen publieke sleutel (.pub) ernaast';

  @override
  String get copyPublicKey => 'Kopieer de publieke sleutel';

  @override
  String get publicKeyCopied => 'Publieke sleutel gekopieerd';

  @override
  String get generateKey => 'Genereer een nieuwe sleutel';

  @override
  String inheritText(String value) {
    return 'Standaardauthenticatie, ingesteld in Instellingen: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'sleutel $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standaardsleutels uit $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Probeert $path, id_ecdsa en dan id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Vingerafdruk van de server:';

  @override
  String get fingerprintNone => 'bewaard bij de eerste verbinding';

  @override
  String fingerprintSeen(String date) {
    return '· gezien op $date';
  }

  @override
  String get forwardsTitle => 'Doorsturingen van deze host (in de SSH-sessie)';

  @override
  String get forwardsNone =>
      'Geen. Lokaal (-L): een poort van deze machine naar een adres dat de server ziet; extern (-R): een poort van de server naar deze machine.';

  @override
  String get startupCommand => 'Opstartcommando';

  @override
  String get jumpHost => 'Tussenhost (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (seconden, 0: geen)';

  @override
  String get themeAndFont => 'Thema en lettertype van de terminal';

  @override
  String get themeNight => 'Nacht';

  @override
  String get themeLight => 'Licht';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Lokaal -L';

  @override
  String get fwdRemote => 'Extern -R';

  @override
  String get portHint => 'poort';

  @override
  String get destHostHint => 'doelhost';

  @override
  String get hostOnlyProblem =>
      'Alleen de host: de poort hoort in het veld rechts';

  @override
  String get removeForward => 'Verwijder de doorsturing';

  @override
  String get missName => 'de weergegeven naam';

  @override
  String get missHost => 'de host';

  @override
  String get missPort => 'een geldige poort';

  @override
  String get missUser => 'de gebruiker';

  @override
  String get missKey => 'de privésleutel';

  @override
  String get missForwards =>
      'de doorsturingen (poorten van 1 tot 65535, doelhost)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-account';

  @override
  String get apiTokenCreated => 'API-token (aangemaakt op het portaal)';

  @override
  String get saveToken => 'Bewaar het token';

  @override
  String allowedPorts(String ports) {
    return 'Toegestane poorten: $ports';
  }

  @override
  String get anonymousMode =>
      'Anonieme modus (alleen ssh, sessies van 2 minuten)';

  @override
  String get tokenRemoved => 'Token verwijderd';

  @override
  String tokenSaved(String store) {
    return 'Token bewaard in $store';
  }

  @override
  String get cardResolver => 'DNS-resolver';

  @override
  String get resolverNote => 'De resolver weegt het zwaarst op de snelheid.';

  @override
  String get measuring => 'Meten…';

  @override
  String get measureAll => 'Meet alles';

  @override
  String get enterResolverIp =>
      'Voer het IP-adres van de resolver in en druk op Return';

  @override
  String get invalidIp => 'Ongeldig IP-adres';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip in gebruik';
  }

  @override
  String resolverSystem(String addr) {
    return 'Systeem ($addr)';
  }

  @override
  String get notFoundLower => 'niet gevonden';

  @override
  String get resolverCustom => 'Aangepast';

  @override
  String get customHint => 'IP-adres van de resolver, dan Return';

  @override
  String get fasterResolver => 'Een snellere resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best antwoordt gemiddeld in $ms ms.\nDe resolver die u gebruikt, $current, $status.\n\nDe wijziging heropent de lopende sessie.';
  }

  @override
  String get notMeasured => 'is niet gemeten';

  @override
  String answersIn(int ms) {
    return 'antwoordt in $ms ms';
  }

  @override
  String get answersBadly => 'antwoordt niet correct';

  @override
  String staySame(String name) {
    return 'Blijf bij $name';
  }

  @override
  String switchTo(String name) {
    return 'Schakel over naar $name';
  }

  @override
  String systemNamed(String addr) {
    return 'systeem ($addr)';
  }

  @override
  String get noReplyFilter => 'geen antwoord (filtert de tunnel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % verloren';
  }

  @override
  String get cardSshAuth => 'Standaard SSH-authenticatie';

  @override
  String get sshAuthNote =>
      'Gebruikt door hosts die op “Standaard” staan (de keuze voor nieuwe hosts).';

  @override
  String get cardApplication => 'App';

  @override
  String get launchAtLogin =>
      'Starten bij het inloggen (venster verborgen, tunnels luisteren)';

  @override
  String get stayMenuBar =>
      'In de menubalk blijven bij het sluiten van het venster';

  @override
  String get stayTray =>
      'In het systeemvak blijven bij het sluiten van het venster';

  @override
  String get autoReconnect =>
      'Automatisch opnieuw verbinden als de sessie wegvalt tijdens een verbinding';

  @override
  String get notifyOnDrop => 'Melding wanneer een tunnel of de sessie wegvalt';

  @override
  String get cardAdvanced => 'Geavanceerd';

  @override
  String get parallel => 'Parallel';

  @override
  String get maxRate => 'Max. verzoeken/s';

  @override
  String get closeAfter => 'Sessie sluiten na (min zonder verbinding)';

  @override
  String get verboseLog => 'Uitgebreid logboek';

  @override
  String get advancedNote =>
      'Boven 400 verzoeken per seconde remmen openbare resolvers het adres van de server af. De codering geldt meteen (de sessie wordt heropend); de andere instellingen bij de volgende sessie.';

  @override
  String get resolverSystemName => 'Systeem';

  @override
  String get copiedClipboard => 'Gekopieerd naar het klembord';

  @override
  String get resume => 'Hervat';

  @override
  String get reconnectPersistTip =>
      'Opnieuw verbinden en de sessie terugvinden';

  @override
  String get reconnectTip => 'Opnieuw verbinden';

  @override
  String detachedTitle(String name) {
    return 'Sessie “$name” losgekoppeld';
  }

  @override
  String detachedBody(String host) {
    return 'Ze draait door op $host en kan worden hervat waar u gebleven was.';
  }

  @override
  String get resumeSession => 'Hervat de sessie';

  @override
  String get statusConnectingDirect => 'directe verbinding…';

  @override
  String get statusConnectingDns => 'verbinden via de DNS-tunnel…';

  @override
  String get statusViaDirect => 'Directe SSH, zonder DNS';

  @override
  String get statusViaDns => 'via de DNS-tunnel';

  @override
  String statusFingerprint(String via) {
    return '$via · vingerafdruk gecontroleerd';
  }

  @override
  String statusPersistent(String name) {
    return 'persistente sessie “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonieme verbinding verbroken over $time';
  }

  @override
  String get statusEnded => 'sessie beëindigd';

  @override
  String statusDetached(String name) {
    return 'sessie “$name” losgekoppeld';
  }

  @override
  String get statusOnServer => 'ze draait door op de server';

  @override
  String get statusFailed => 'verbinding mislukt';

  @override
  String get closeSshTip => 'Sluit de SSH-sessie';

  @override
  String endSessionTitle(String name) {
    return 'Sessie “$name” beëindigen?';
  }

  @override
  String endSessionBody(String host) {
    return 'De programma’s die in deze sessie op $host draaien, worden gestopt.';
  }

  @override
  String get endSessionNotConnected =>
      'Het tabblad is niet verbonden: hiervoor wordt een verbinding heropend (wachtwoord of passphrase gevraagd als ze niet zijn bewaard). Als dat mislukt, wordt het tabblad toch gesloten en kan de sessie op de server blijven.';

  @override
  String get endButton => 'Beëindig';

  @override
  String get detachButton => 'Koppel los';

  @override
  String get detachTip =>
      'Het tabblad blijft; de sessie draait door op de server en kan worden hervat';

  @override
  String endTip(String name) {
    return 'Stopt de sessie “$name” op de server en sluit het tabblad';
  }

  @override
  String get allTerminals => 'Alle terminals';

  @override
  String newTerminalTo(String host) {
    return 'Nieuwe terminal naar $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'In te vullen bij SSH-hosts: $fields';
  }

  @override
  String get newTerminal => 'Nieuwe terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (onvolledig)';
  }

  @override
  String get noHostMenu => 'Geen host: voeg er een toe bij “SSH-hosts”';

  @override
  String get noSession => 'Geen SSH-sessie geopend';

  @override
  String get chooseHostDirect =>
      'Kies een host: directe SSH-verbinding, zonder DNS-tunnel.';

  @override
  String get chooseHostDns =>
      'Kies een host: de verbinding loopt via de DNS-tunnel.';

  @override
  String get manageHosts => 'Beheer de hosts';

  @override
  String get prevTerminals => 'Vorige terminals';

  @override
  String get nextTerminals => 'Volgende terminals';

  @override
  String get toAdd => 'onvolledig';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sessie “$name” losgekoppeld: ze draait door op $host en kan worden hervat (knop Hervat).';
  }

  @override
  String sayDetached(String name) {
    return 'Sessie “$name” losgekoppeld: ze draait door op de server en kan worden hervat (knop Hervat).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Verbinden met $host:$port via de DNS-tunnel…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-sessie tot stand gebracht in $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Persistente sessie “$name” ($tool): als de verbinding wegvalt, draait ze door op de server en wordt ze bij het opnieuw verbinden hervat.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. De sessie “$name” draait door op de server: Hervat heropent ze (voor $seconds s), uw token heft de limiet op.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Verbroken. De sessie “$name” draait door op de server en kan worden hervat (knop Hervat).';
  }

  @override
  String get sayConnectionLost => 'Verbinding verloren';

  @override
  String get sayEnded => 'Sessie beëindigd.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Voor verbindingen zonder limiet vult u uw token in bij Instellingen › VPN-over-DNS-account en vinkt u “Anonieme modus” uit.';
  }

  @override
  String sayFailed(String error) {
    return 'Mislukt: $error';
  }

  @override
  String sayJump(String host) {
    return 'Doorverbinden via $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Directe verbinding met $host:$port (zonder DNS-tunnel)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Sleutel niet gevonden: $path';
  }

  @override
  String askPassword(String host) {
    return 'Wachtwoord van $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase van de sleutel $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Sleutel $path onleesbaar: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'De sleutel van $host is gewijzigd!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Eerste verbinding met $host';
  }

  @override
  String get hostKeyChangedBody =>
      'De getoonde sleutel verschilt van de bewaarde. Misschien is het een aanval (onderschepping) of een herinstallatie van de server.';

  @override
  String get hostKeyFirstBody =>
      'Controleer de vingerafdruk van de serversleutel voordat u die accepteert:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Bewaard: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokale doorsturing 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Externe doorsturing van poort $port geweigerd door de server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Externe doorsturing poort $listen van de server → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Doorsturing $type $listen niet mogelijk: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: opgegeven na $tries pogingen. De sessie “$name” draait door op de server en kan worden hervat (knop Hervat).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: opnieuw verbinden over $delay s (poging $n/$total), de sessie draait door op de server en wordt hervat…';
  }

  @override
  String sayEnding(String name) {
    return 'Sessie “$name” op de server beëindigen…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Sessie “$name” op de server beëindigen (nieuwe verbinding)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Om de sessie “$name” op de server te beëindigen, wordt een verbinding heropend.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'De sessie “$name” op $host kon niet worden beëindigd ($error): het tabblad is gesloten, maar ze kan op de server doordraaien (ze verschijnt losgekoppeld opnieuw bij de volgende verbinding met deze host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Opnieuw verbinden geannuleerd. De sessie “$name” draait door op de server en kan worden hervat (knop Hervat).';
  }

  @override
  String sayResuming(String name) {
    return 'Sessie “$name” wordt hervat…';
  }

  @override
  String get errTooManyJumps => 'te veel tussenhosts (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'In anonieme modus wordt elke verbinding $seconds s na het openen door de server verbroken';
  }

  @override
  String logServiceError(String error) {
    return 'Service: $error';
  }

  @override
  String logStarting(int n) {
    return 'Opstarten: $n tunnel(s) bij het opstarten';
  }

  @override
  String logCannotStart(String error) {
    return 'Kan de service niet starten: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Instellingen geweigerd: $error';
  }

  @override
  String get logDirectOn =>
      'Directe SSH: nieuwe SSH-verbindingen gaan rechtstreeks naar de hosts, zonder DNS-tunnel';

  @override
  String get logDirectOff =>
      'SSH via DNS: nieuwe SSH-verbindingen lopen via de DNS-tunnel';

  @override
  String get logTransportChanged =>
      'Resolver of codering gewijzigd: de sessie wordt heropend met de nieuwe instelling';

  @override
  String get errLocalPort => 'de lokale poort kon niet worden geopend';

  @override
  String logProbe(String encoding, String size) {
    return 'Test: $encoding $size gekozen';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS-sessie openen (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonieme sessie $id geopend: alleen ssh, $seconds s per verbinding';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sessie $id geopend, toegestane poorten: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sessie gesloten om van resolver of codering te wisselen: heropenen';

  @override
  String logSessionFailed(String reason) {
    return 'Sessie mislukt: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sessie gesloten: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonieme sessie beëindigd: maximale duur bereikt. Vul uw token in bij Instellingen › VPN-over-DNS-account voor sessies zonder limiet.';

  @override
  String get notifAnonEndedTitle => 'Anonieme sessie beëindigd';

  @override
  String get notifAnonEndedBody =>
      'Maximale duur van de anonieme sessie bereikt. Met uw token (Instellingen › VPN-over-DNS-account) hebben sessies geen limiet.';

  @override
  String get notifDnsFailed => 'DNS-verbinding niet mogelijk';

  @override
  String get notifDnsClosed => 'DNS-sessie gesloten';

  @override
  String get logReconnecting => 'Automatisch opnieuw verbinden…';

  @override
  String logServerMessage(String text) {
    return 'Bericht van de server: $text';
  }

  @override
  String get notifServerMessage => 'Bericht van de VPN-over-DNS-server';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel “$name” luistert op $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Luisteren op $bind niet mogelijk: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel niet beschikbaar';

  @override
  String logStream(int stream, String target) {
    return 'Stream $stream verbonden met $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Verbinding met $target geweigerd door de server: $reason';
  }

  @override
  String get notifRefused => 'Verbinding geweigerd';

  @override
  String logServiceStopped(String error) {
    return 'Service gestopt: $error';
  }

  @override
  String keyExists(String path) {
    return '$path bestaat al: behouden (niet overschreven)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen is mislukt: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Sleutel aangemaakt: $path';
  }

  @override
  String logTray(String error) {
    return 'Menubalkicoon niet beschikbaar: $error';
  }

  @override
  String get trayConnectedAnon => '● Verbonden · anoniem';

  @override
  String trayConnectedSession(String id) {
    return '● Verbonden · sessie $id';
  }

  @override
  String get trayConnecting => '◌ Verbinden…';

  @override
  String get trayIdle => '○ Slaapstand';

  @override
  String trayQuota(String used, String limit) {
    return 'Verkeer van de maand: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Geen tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Open het venster';

  @override
  String get trayQuit => 'Stop VPN-over-DNS';

  @override
  String get storeWindows => 'Referentiebeheer';

  @override
  String get storeMac => 'Sleutelhanger';

  @override
  String get storeOther => 'systeemsleutelhanger';

  @override
  String get persistToolsAuto => 'tmux, screen of zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
