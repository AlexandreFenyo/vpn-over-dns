// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH-värdar';

  @override
  String get tabTunnels => 'Tunnlar';

  @override
  String get tabSettings => 'Inställningar';

  @override
  String get tabLog => 'Logg';

  @override
  String get quotaReached => 'månadskvoten är nådd';

  @override
  String get cancel => 'Avbryt';

  @override
  String get save => 'Spara';

  @override
  String get delete => 'Ta bort';

  @override
  String get edit => 'Redigera';

  @override
  String get paste => 'Klistra in';

  @override
  String get copy => 'Kopiera';

  @override
  String get close => 'Stäng';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Acceptera';

  @override
  String get refuse => 'Avvisa';

  @override
  String get replaceKey => 'Ersätt nyckeln';

  @override
  String get none => 'Ingen';

  @override
  String get requiredField => 'Obligatoriskt';

  @override
  String get portRange => 'Port från 1 till 65535';

  @override
  String get add => '+ Lägg till';

  @override
  String get forget => 'Glöm';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'mottagning';

  @override
  String get legendUp => 'sändning';

  @override
  String get stateConnected => 'Ansluten';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonym · $seconds s per anslutning';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonym · avbrott $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id, $duration';
  }

  @override
  String get stateConnecting => 'Ansluter …';

  @override
  String get stateProbing => 'testar resolvern';

  @override
  String get stateDirect => 'Direkt SSH';

  @override
  String get stateDirectSub => 'utan DNS-tunnel · routat nätverk';

  @override
  String get stateIdle => 'Vilande';

  @override
  String get stateIdleSub => 'sessionen öppnas vid första anslutningen';

  @override
  String get connect => 'Anslut';

  @override
  String get disconnect => 'Koppla från';

  @override
  String get directTipIdle =>
      'När nätverket är routat till internet: nya SSH-terminaler ansluter direkt till värdarna, utan DNS (mycket snabbare). Tunnlarna på fliken Tunnlar går alltid via DNS.';

  @override
  String get directTipBusy =>
      'Koppla först från DNS-sessionen för att växla till direkt SSH';

  @override
  String get directLabel => 'Direkt SSH, utan DNS (routat nätverk)';

  @override
  String get windowMinute => 'Senaste minuten';

  @override
  String get windowHour => 'Senaste timmen';

  @override
  String get windowDay => 'Senaste dygnet';

  @override
  String get windowAll => 'Sedan start';

  @override
  String get metricRtt => 'Svarstid';

  @override
  String get metricLoss => 'Förluster';

  @override
  String get metricQps => 'Frågor/s';

  @override
  String get metricInFlight => 'Under väg';

  @override
  String get metricEncoding => 'Kodning';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening lyssnar · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n anslutningar',
      one: '$n anslutning',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Ingen tunnel lyssnar';

  @override
  String get listeningLower => 'lyssnar';

  @override
  String get quotaMonth => 'Månadens trafik';

  @override
  String get quotaNote =>
      'mottagning + sändning i tunneln · nollställs den 1:a i månaden';

  @override
  String get gaugeUnit => 'KBIT/S · MOTTAGNING';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Hastighet: $down kbit/s mottagning, $up kbit/s sändning';
  }

  @override
  String peakRate(String rate) {
    return 'topp $rate kbit/s';
  }

  @override
  String get appStopped => 'appen stoppad';

  @override
  String bytesB(String v) {
    return '$v B';
  }

  @override
  String bytesK(String v) {
    return '$v kB';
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
  String get encTitle => 'Kodning av DNS-svar';

  @override
  String get encIntro =>
      'Data som kommer från servern färdas i DNS-svar. Kodningen avgör i vilken form. Vid varje anslutning provar appen från den mest effektiva till den mest toleranta och behåller den första som din resolver släpper igenom oförändrad.';

  @override
  String get encRowRaw => 'råa byte: snabbast';

  @override
  String get encRowB64 => 'base64, om resolvern skadar icke-utskrivbara byte';

  @override
  String get encRowAaaa => 'IPv6-adresser, om TXT-svar filtreras';

  @override
  String get encRowA => 'IPv4-adresser: fungerar överallt, långsammast';

  @override
  String get encType => 'Typ';

  @override
  String get encThroughputHead => 'Hastighet. ';

  @override
  String get encThroughputBody =>
      'Kolumnerna anger nyttodata per svar. Nedladdningshastigheten är ungefär proportionell mot dem: vid lika många frågor är txt-raw ungefär 4,5 gånger snabbare än a. Uppströmsriktningen (128 byte per fråga) beror inte på kodningen.';

  @override
  String get enc1232Head => '1232 eller 512. ';

  @override
  String get enc1232Body =>
      'Svarsstorlek som vägen till dig släpper igenom: 1232 byte med EDNS, annars 512 (ungefär tre gånger lägre hastighet).';

  @override
  String get encForceHead => 'Tvinga en kodning ';

  @override
  String get encForceBody =>
      '(Inställningar › Avancerat) är bara användbart om ”auto” väljer fel. En kodning som är för ambitiös för resolvern ger förluster, eller ingen anslutning alls.';

  @override
  String get encNoSession =>
      'Ingen session öppen: kodningen väljs vid nästa anslutning.';

  @override
  String get welcome => 'Välkommen till VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Dina TCP-anslutningar går via DNS, där allt annat är blockerat.';

  @override
  String get cardAccount => 'Med mitt konto';

  @override
  String get cardAccountText =>
      'Alla dina tillåtna portar, utan tidsgräns. Skapa en token på portalen och klistra in den här.';

  @override
  String get cardAnon => 'Anonym provperiod';

  @override
  String get cardAnonText =>
      'Utan konto: endast ssh (port 22), sessionen avbryts efter 2 minuter.';

  @override
  String get apiToken => 'API-token';

  @override
  String get noTokenYet =>
      'Ingen token än? Logga in på portalen https://www.vpnoverdns.com med Google.';

  @override
  String get openPortal => 'Logga in eller skapa ett konto';

  @override
  String get tokenRefusedTitle => 'Token nekad';

  @override
  String get tokenRefused =>
      'Den här token är inte längre giltig: den har tagits bort, eller så har ditt konto tagits bort. Skapa en ny token på portalen och spara den under Inställningar › VPN-over-DNS-konto, eller byt till anonymt läge.';

  @override
  String get anonInfo =>
      'Den anonyma provperioden öppnar en session på 2 minuter till port 22 på valfri maskin. Ett gratis konto tar bort dessa begränsningar.';

  @override
  String get pathTest => 'Test av DNS-vägen';

  @override
  String get inProgress => 'pågår …';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'inget svar';

  @override
  String get testingText =>
      'Några frågor till VPN-over-DNS-servern via din resolver …';

  @override
  String get testOkText => 'Servern svarar via din resolver.';

  @override
  String get testFailText =>
      'Din resolver vidarebefordrar inte tunnelfrågorna: välj en annan i inställningarna.';

  @override
  String get continueButton => 'Fortsätt';

  @override
  String get tokenInvalid =>
      'Ogiltig token: den börjar med vod3_ och kommer från portalen';

  @override
  String get permanentTunnels => 'Permanenta tunnlar';

  @override
  String get tunnelsIntro =>
      'Tunnlar med ”Vid start” lyssnar från det att appen startas. DNS-sessionen öppnas först vid den första lokala anslutningen och stängs efter några minuter utan anslutning.';

  @override
  String get newTunnelButton => '+ Ny tunnel';

  @override
  String get noTunnelExample =>
      'Ingen tunnel. Exempel: lokal port 2222 till mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '”$name”: ditt konto tillåter bara portarna $ports (port $port nekas). Portarna ställs in på portalen.';
  }

  @override
  String get colName => 'Namn';

  @override
  String get colLocal => 'Lokal lyssning';

  @override
  String get colDest => 'Mål';

  @override
  String get colAuto => 'Vid start';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Trafik';

  @override
  String get stoppedLower => 'stoppad';

  @override
  String get portBusy => 'lokal port upptagen';

  @override
  String get errorLower => 'fel';

  @override
  String cutSuffix(String time) {
    return ' · avbrott $time';
  }

  @override
  String get deleteTunnelTitle => 'Ta bort tunneln?';

  @override
  String deleteTunnelBody(String name) {
    return '”$name” lyssnar inte längre.';
  }

  @override
  String get newTunnelTitle => 'Ny tunnel';

  @override
  String get editTunnelTitle => 'Redigera tunneln';

  @override
  String get tunnelNameHint => 'SSH hemma';

  @override
  String get bindAddress => 'Lyssningsadress';

  @override
  String get localPort => 'Lokal port';

  @override
  String get bindHelp =>
      '127.0.0.1: bara den här datorn; 0.0.0.0: hela det lokala nätverket.';

  @override
  String get destination => 'Mål (namn eller adress)';

  @override
  String get listenAtStart => 'Lyssna när appen startar';

  @override
  String get nameDestRequired => 'Namn och mål är obligatoriska';

  @override
  String get portsBetween => 'Portar mellan 1 och 65535';

  @override
  String get copyForSupport => 'Kopiera för support';

  @override
  String get logCopied => 'Loggen kopierad';

  @override
  String get searchLabel => 'Sök';

  @override
  String get searchHint => 'namn, adress …';

  @override
  String get unnamed => '(utan namn)';

  @override
  String get unsavedChanges => 'Osparade ändringar';

  @override
  String get duplicateTip => 'Duplicera värden (namn följt av #1, #2 …)';

  @override
  String get deleteHostTip => 'Ta bort värden';

  @override
  String get newHostButton => '+ Ny värd';

  @override
  String importTip(String path) {
    return 'Importerar värdarna från $path';
  }

  @override
  String importButton(String path) {
    return 'Importera $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Lägg till en värd, eller importera din $path.';
  }

  @override
  String get hostBase => 'Värd';

  @override
  String get deleteHostTitle => 'Ta bort värden?';

  @override
  String deleteHostBody(String name) {
    return '”$name” och dess sparade hemligheter tas bort.';
  }

  @override
  String importNotFound(String path) {
    return '$path hittades inte';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n värdar importerade från $path',
      one: '$n värd importerad från $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nej';

  @override
  String get persistAuto => 'Auto (tmux, annars screen, annars zellij)';

  @override
  String get persistTitle => 'Beständig session på servern';

  @override
  String get sessionName => 'Sessionens namn';

  @override
  String get persistHelpOff =>
      'Med en beständig session fortsätter dina program att köra på servern när anslutningen bryts, och sessionen kan återupptas: appen ansluter om av sig själv och du får tillbaka din skärm.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Varje terminal till den här värden har sin egen session på servern: ”$name-1”, ”$name-2” … (första lediga numret), som skapas om den inte finns (startkommandot körs bara när den skapas). Förlorad anslutning: automatisk återanslutning, upp till 8 försök på 4 minuter. En stängd terminal lämnar sin session på servern: nästa terminal hittar den igen. ${autoNote}För att lämna utan att stänga sessionen: koppla från (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto väljer det första verktyget som är installerat på servern; finns inget, ett vanligt skal.';

  @override
  String fillIn(String fields) {
    return 'Att fylla i: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Att fylla i (sparade inställningar): $fields';
  }

  @override
  String get openSavedTip =>
      'Öppnar terminalen med de sparade inställningarna; dina ändringar finns kvar i formuläret';

  @override
  String get openWithoutSave => 'Öppna en terminal utan att spara';

  @override
  String get openTerminal => 'Öppna en terminal';

  @override
  String get newHostTitle => 'Ny värd';

  @override
  String get unsavedBanner => '● Osparade ändringar';

  @override
  String get cancelChangesTip =>
      'Ångra ändringarna: formuläret återgår till de sparade inställningarna';

  @override
  String fillBeforeSave(String fields) {
    return 'Att fylla i före sparande: $fields';
  }

  @override
  String get displayName => 'Visningsnamn';

  @override
  String get hostField => 'Värd (namn eller IPv4-/IPv6-adress)';

  @override
  String get userField => 'Användare';

  @override
  String get authTitle => 'Autentisering';

  @override
  String get authInherit => 'Standard';

  @override
  String get authKey => 'SSH-nyckel';

  @override
  String get authPassword => 'Lösenord';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Nycklar i $dir';
  }

  @override
  String get privateKey => 'Privat nyckel';

  @override
  String passphraseLabel(String store) {
    return 'Lösenfras (sparas i $store; tomt: efterfrågas om nyckeln har en)';
  }

  @override
  String passwordLabel(String store) {
    return 'Lösenord (sparas i $store; tomt: efterfrågas vid varje anslutning)';
  }

  @override
  String get noPublicKey => 'ingen publik nyckel (.pub) bredvid';

  @override
  String get copyPublicKey => 'Kopiera den publika nyckeln';

  @override
  String get publicKeyCopied => 'Publik nyckel kopierad';

  @override
  String get generateKey => 'Skapa en ny nyckel';

  @override
  String inheritText(String value) {
    return 'Standardautentisering, inställd i Inställningar: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'nyckel $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standardnycklar i $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Provar $path, sedan id_ecdsa och id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Serverns fingeravtryck:';

  @override
  String get fingerprintNone => 'sparas vid första anslutningen';

  @override
  String fingerprintSeen(String date) {
    return '· sett $date';
  }

  @override
  String get forwardsTitle =>
      'Vidarebefordringar för den här värden (i SSH-sessionen)';

  @override
  String get forwardsNone =>
      'Inga. Lokal (-L): en port på den här datorn till en adress som servern ser; fjärr (-R): en port på servern till den här datorn.';

  @override
  String get startupCommand => 'Startkommando';

  @override
  String get jumpHost => 'Hoppvärd (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekunder, 0: ingen)';

  @override
  String get themeAndFont => 'Terminalens tema och teckensnitt';

  @override
  String get themeNight => 'Natt';

  @override
  String get themeLight => 'Ljust';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Lokal -L';

  @override
  String get fwdRemote => 'Fjärr -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'målvärd';

  @override
  String get hostOnlyProblem =>
      'Bara värden: porten hör hemma i fältet till höger';

  @override
  String get removeForward => 'Ta bort vidarebefordringen';

  @override
  String get missName => 'visningsnamnet';

  @override
  String get missHost => 'värden';

  @override
  String get missPort => 'en giltig port';

  @override
  String get missUser => 'användaren';

  @override
  String get missKey => 'den privata nyckeln';

  @override
  String get missForwards =>
      'vidarebefordringarna (portar från 1 till 65535, målvärd)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-konto';

  @override
  String get apiTokenCreated => 'API-token (skapad på portalen)';

  @override
  String get saveToken => 'Spara token';

  @override
  String allowedPorts(String ports) {
    return 'Tillåtna portar: $ports';
  }

  @override
  String get anonymousMode =>
      'Anonymt läge (endast ssh, sessioner på 2 minuter)';

  @override
  String get tokenRemoved => 'Token borttagen';

  @override
  String tokenSaved(String store) {
    return 'Token sparad i $store';
  }

  @override
  String get cardResolver => 'DNS-resolver';

  @override
  String get resolverNote => 'Resolvern påverkar hastigheten mest.';

  @override
  String get measuring => 'Mäter …';

  @override
  String get measureAll => 'Mät alla';

  @override
  String get enterResolverIp => 'Ange resolverns IP-adress och tryck på Retur';

  @override
  String get invalidIp => 'Ogiltig IP-adress';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip används';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'hittades inte';

  @override
  String get resolverCustom => 'Anpassad';

  @override
  String get customHint => 'resolverns IP-adress, sedan Retur';

  @override
  String get fasterResolver => 'En snabbare resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best svarar i genomsnitt på $ms ms.\nDen du använder, $current, $status.\n\nÄndringen öppnar den pågående sessionen på nytt.';
  }

  @override
  String get notMeasured => 'har inte mätts';

  @override
  String answersIn(int ms) {
    return 'svarar på $ms ms';
  }

  @override
  String get answersBadly => 'svarar inte korrekt';

  @override
  String staySame(String name) {
    return 'Stanna kvar på $name';
  }

  @override
  String switchTo(String name) {
    return 'Byt till $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'inget svar (filtrerar tunneln?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % förlorade';
  }

  @override
  String get cardSshAuth => 'Standardautentisering för SSH';

  @override
  String get sshAuthNote =>
      'Används av värdar som är inställda på ”Standard” (valet för nya värdar).';

  @override
  String get cardApplication => 'Applikation';

  @override
  String get launchAtLogin =>
      'Starta vid inloggning (dolt fönster, tunnlar lyssnar)';

  @override
  String get stayMenuBar => 'Stanna kvar i menyraden när fönstret stängs';

  @override
  String get stayTray => 'Stanna kvar i systemfältet när fönstret stängs';

  @override
  String get autoReconnect =>
      'Återanslut automatiskt om sessionen faller under en anslutning';

  @override
  String get notifyOnDrop => 'Avisering när en tunnel eller sessionen faller';

  @override
  String get cardAdvanced => 'Avancerat';

  @override
  String get parallel => 'Parallellt';

  @override
  String get maxRate => 'Max frågor/s';

  @override
  String get closeAfter => 'Stäng sessionen efter (min utan anslutning)';

  @override
  String get verboseLog => 'Detaljerad logg';

  @override
  String get advancedNote =>
      'Över 400 frågor per sekund begränsar publika resolvers serverns adress. Kodningen gäller direkt (sessionen öppnas på nytt); övriga inställningar vid nästa session.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Kopierat till urklipp';

  @override
  String get resume => 'Återuppta';

  @override
  String get reconnectPersistTip => 'Återanslut och hitta sessionen igen';

  @override
  String get reconnectTip => 'Återanslut';

  @override
  String detachedTitle(String name) {
    return 'Sessionen ”$name” frånkopplad';
  }

  @override
  String detachedBody(String host) {
    return 'Den fortsätter på $host och kan återupptas där du lämnade den.';
  }

  @override
  String get resumeSession => 'Återuppta sessionen';

  @override
  String get statusConnectingDirect => 'direktanslutning …';

  @override
  String get statusConnectingDns => 'ansluter via DNS-tunneln …';

  @override
  String get statusViaDirect => 'Direkt SSH, utan DNS';

  @override
  String get statusViaDns => 'via DNS-tunneln';

  @override
  String statusFingerprint(String via) {
    return '$via · fingeravtryck kontrollerat';
  }

  @override
  String statusPersistent(String name) {
    return 'beständig session ”$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonym anslutning avbryts om $time';
  }

  @override
  String get statusEnded => 'sessionen avslutad';

  @override
  String statusDetached(String name) {
    return 'sessionen ”$name” frånkopplad';
  }

  @override
  String get statusOnServer => 'den fortsätter på servern';

  @override
  String get statusFailed => 'anslutningen misslyckades';

  @override
  String get closeSshTip => 'Stäng SSH-sessionen';

  @override
  String endSessionTitle(String name) {
    return 'Avsluta sessionen ”$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programmen som körs i den här sessionen på $host stoppas.';
  }

  @override
  String get endSessionNotConnected =>
      'Fliken är inte ansluten: en anslutning öppnas på nytt för detta (lösenord eller lösenfras efterfrågas om de inte är sparade). Om det misslyckas stängs fliken ändå och sessionen kan bli kvar på servern.';

  @override
  String get endButton => 'Avsluta';

  @override
  String get detachButton => 'Koppla från';

  @override
  String get detachTip =>
      'Fliken blir kvar; sessionen fortsätter på servern och kan återupptas';

  @override
  String endTip(String name) {
    return 'Stoppar sessionen ”$name” på servern och stänger fliken';
  }

  @override
  String get allTerminals => 'Alla terminaler';

  @override
  String newTerminalTo(String host) {
    return 'Ny terminal till $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Att fylla i under SSH-värdar: $fields';
  }

  @override
  String get newTerminal => 'Ny terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (ofullständig)';
  }

  @override
  String get noHostMenu => 'Ingen värd: lägg till en under ”SSH-värdar”';

  @override
  String get noSession => 'Ingen SSH-session öppen';

  @override
  String get chooseHostDirect =>
      'Välj en värd: direkt SSH-anslutning, utan DNS-tunnel.';

  @override
  String get chooseHostDns => 'Välj en värd: anslutningen går via DNS-tunneln.';

  @override
  String get manageHosts => 'Hantera värdar';

  @override
  String get prevTerminals => 'Föregående terminaler';

  @override
  String get nextTerminals => 'Nästa terminaler';

  @override
  String get toAdd => 'ofullständig';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sessionen ”$name” frånkopplad: den fortsätter på $host och kan återupptas (knappen Återuppta).';
  }

  @override
  String sayDetached(String name) {
    return 'Sessionen ”$name” frånkopplad: den fortsätter på servern och kan återupptas (knappen Återuppta).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Ansluter till $host:$port via DNS-tunneln …';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-session upprättad på $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Beständig session ”$name” ($tool): om anslutningen bryts fortsätter den på servern och återupptas vid återanslutning.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sessionen ”$name” fortsätter på servern: Återuppta öppnar den igen (i $seconds s), din token tar bort begränsningen.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Frånkopplad. Sessionen ”$name” fortsätter på servern och kan återupptas (knappen Återuppta).';
  }

  @override
  String get sayConnectionLost => 'Anslutningen förlorad';

  @override
  String get sayEnded => 'Sessionen avslutad.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. För anslutningar utan begränsning, ange din token under Inställningar › VPN-over-DNS-konto och avmarkera ”Anonymt läge”.';
  }

  @override
  String sayFailed(String error) {
    return 'Misslyckades: $error';
  }

  @override
  String sayJump(String host) {
    return 'Hopp via $host …';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direktanslutning till $host:$port (utan DNS-tunnel) …';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Nyckeln hittades inte: $path';
  }

  @override
  String askPassword(String host) {
    return 'Lösenord för $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Lösenfras för nyckeln $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Nyckeln $path kan inte läsas: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Nyckeln för $host har ändrats!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Första anslutningen till $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Nyckeln som visas skiljer sig från den sparade. Det kan vara ett angrepp (avlyssning) eller en ominstallation av servern.';

  @override
  String get hostKeyFirstBody =>
      'Kontrollera fingeravtrycket för serverns nyckel innan du accepterar den:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Sparat: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokal vidarebefordran 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Fjärrvidarebefordran av port $port nekades av servern';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Fjärrvidarebefordran port $listen på servern → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Vidarebefordran $type $listen misslyckades: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: ger upp efter $tries försök. Sessionen ”$name” fortsätter på servern och kan återupptas (knappen Återuppta).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: återansluter om $delay s (försök $n/$total), sessionen fortsätter på servern och återupptas …';
  }

  @override
  String sayEnding(String name) {
    return 'Avslutar sessionen ”$name” på servern …';
  }

  @override
  String sayEndingNew(String name) {
    return 'Avslutar sessionen ”$name” på servern (ny anslutning) …';
  }

  @override
  String askWhyEnd(String name) {
    return 'För att avsluta sessionen ”$name” på servern öppnas en anslutning på nytt.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Sessionen ”$name” på $host kunde inte avslutas ($error): fliken är stängd, men sessionen kan fortsätta på servern (den dyker upp frånkopplad igen vid nästa anslutning till den här värden).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Återanslutningen avbruten. Sessionen ”$name” fortsätter på servern och kan återupptas (knappen Återuppta).';
  }

  @override
  String sayResuming(String name) {
    return 'Återupptar sessionen ”$name” …';
  }

  @override
  String get errTooManyJumps => 'för många hopp (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'I anonymt läge avbryts varje anslutning av servern $seconds s efter att den öppnats';
  }

  @override
  String logServiceError(String error) {
    return 'Tjänst: $error';
  }

  @override
  String logStarting(int n) {
    return 'Start: $n tunnel(ar) vid start';
  }

  @override
  String logCannotStart(String error) {
    return 'Det går inte att starta tjänsten: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Inställningar nekade: $error';
  }

  @override
  String get logDirectOn =>
      'Direkt SSH: nya SSH-anslutningar går direkt till värdarna, utan DNS-tunnel';

  @override
  String get logDirectOff =>
      'SSH via DNS: nya SSH-anslutningar går via DNS-tunneln';

  @override
  String get logTransportChanged =>
      'Resolver eller kodning ändrad: sessionen öppnas på nytt med den nya inställningen';

  @override
  String get errLocalPort => 'den lokala porten kunde inte öppnas';

  @override
  String logProbe(String encoding, String size) {
    return 'Test: $encoding $size vald';
  }

  @override
  String logOpening(String resolver) {
    return 'Öppnar DNS-sessionen (resolver $resolver) …';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonym session $id öppnad: endast ssh, $seconds s per anslutning';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id öppnad, tillåtna portar: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sessionen stängd för byte av resolver eller kodning: öppnas på nytt';

  @override
  String logSessionFailed(String reason) {
    return 'Sessionen misslyckades: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sessionen stängd: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonym session avslutad: maximal längd nådd. Ange din token under Inställningar › VPN-over-DNS-konto för sessioner utan begränsning.';

  @override
  String get notifAnonEndedTitle => 'Anonym session avslutad';

  @override
  String get notifAnonEndedBody =>
      'Den anonyma sessionens maximala längd nådd. Med din token (Inställningar › VPN-over-DNS-konto) har sessioner ingen begränsning.';

  @override
  String get notifDnsFailed => 'DNS-anslutning omöjlig';

  @override
  String get notifDnsClosed => 'DNS-sessionen stängd';

  @override
  String get logReconnecting => 'Automatisk återanslutning …';

  @override
  String logServerMessage(String text) {
    return 'Meddelande från servern: $text';
  }

  @override
  String get notifServerMessage => 'Meddelande från VPN-over-DNS-servern';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunneln ”$name” lyssnar på $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Kan inte lyssna på $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunneln otillgänglig';

  @override
  String logStream(int stream, String target) {
    return 'Ström $stream ansluten till $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Anslutningen till $target nekades av servern: $reason';
  }

  @override
  String get notifRefused => 'Anslutningen nekad';

  @override
  String logServiceStopped(String error) {
    return 'Tjänsten stoppad: $error';
  }

  @override
  String keyExists(String path) {
    return '$path finns redan: behålls (skrivs inte över)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen misslyckades: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Nyckel skapad: $path';
  }

  @override
  String logTray(String error) {
    return 'Menyradsikonen är inte tillgänglig: $error';
  }

  @override
  String get trayConnectedAnon => '● Ansluten · anonym';

  @override
  String trayConnectedSession(String id) {
    return '● Ansluten · session $id';
  }

  @override
  String get trayConnecting => '◌ Ansluter …';

  @override
  String get trayIdle => '○ Vilande';

  @override
  String trayQuota(String used, String limit) {
    return 'Månadens trafik: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ingen tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Öppna fönstret';

  @override
  String get trayQuit => 'Avsluta VPN-over-DNS';

  @override
  String get storeWindows => 'Autentiseringshanteraren';

  @override
  String get storeMac => 'Nyckelringen';

  @override
  String get storeOther => 'systemets nyckelring';

  @override
  String get persistToolsAuto => 'tmux, screen eller zellij';

  @override
  String get shortcutCopy => 'Ctrl+Skift+C · Retur';

  @override
  String get shortcutPaste => 'Ctrl+Skift+V · Skift+Insert';
}
