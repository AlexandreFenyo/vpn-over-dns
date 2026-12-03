// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get tabTerminal => 'Terminál';

  @override
  String get tabHosts => 'Hostitelé SSH';

  @override
  String get tabTunnels => 'Tunely';

  @override
  String get tabSettings => 'Nastavení';

  @override
  String get tabLog => 'Protokol';

  @override
  String get quotaReached => 'měsíční kvóta vyčerpána';

  @override
  String get cancel => 'Zrušit';

  @override
  String get save => 'Uložit';

  @override
  String get delete => 'Smazat';

  @override
  String get edit => 'Upravit';

  @override
  String get paste => 'Vložit';

  @override
  String get copy => 'Kopírovat';

  @override
  String get close => 'Zavřít';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Přijmout';

  @override
  String get refuse => 'Odmítnout';

  @override
  String get replaceKey => 'Nahradit klíč';

  @override
  String get none => 'Žádný';

  @override
  String get requiredField => 'Povinné';

  @override
  String get portRange => 'Port od 1 do 65535';

  @override
  String get add => '+ Přidat';

  @override
  String get forget => 'Zapomenout';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'příjem';

  @override
  String get legendUp => 'odesílání';

  @override
  String get stateConnected => 'Připojeno';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonymně · $seconds s na připojení';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonymně · přerušení $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'relace $id · $duration';
  }

  @override
  String get stateConnecting => 'Připojování…';

  @override
  String get stateProbing => 'zjišťování vlastností resolveru';

  @override
  String get stateDirect => 'Přímé SSH';

  @override
  String get stateDirectSub => 'bez tunelu DNS · směrovaná síť';

  @override
  String get stateIdle => 'Nečinný';

  @override
  String get stateIdleSub => 'relace se otevře při prvním připojení';

  @override
  String get connect => 'Připojit';

  @override
  String get disconnect => 'Odpojit';

  @override
  String get directTipIdle =>
      'Když je síť směrována do Internetu: nové terminály SSH se připojují přímo k hostitelům, bez DNS (mnohem rychlejší). Tunely na kartě Tunely vždy procházejí přes DNS.';

  @override
  String get directTipBusy => 'Pro přímé SSH nejprve odpojte relaci DNS';

  @override
  String get directLabel => 'Přímé SSH, bez DNS (směrovaná síť)';

  @override
  String get windowMinute => 'Poslední minuta';

  @override
  String get windowHour => 'Poslední hodina';

  @override
  String get windowDay => 'Poslední den';

  @override
  String get windowAll => 'Od spuštění';

  @override
  String get metricRtt => 'Odezva';

  @override
  String get metricLoss => 'Ztráty';

  @override
  String get metricQps => 'Dotazů/s';

  @override
  String get metricInFlight => 'Probíhající';

  @override
  String get metricEncoding => 'Kódování';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'systém';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening naslouchá · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n připojení',
      many: '$n připojení',
      few: '$n připojení',
      one: '$n připojení',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Žádný tunel nenaslouchá';

  @override
  String get listeningLower => 'naslouchá';

  @override
  String get quotaMonth => 'Provoz za měsíc';

  @override
  String get quotaNote =>
      'příjem + odesílání v tunelu · nulování 1. dne v měsíci';

  @override
  String get gaugeUnit => 'KBIT/S · PŘÍJEM';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Rychlost: $down kbit/s příjem, $up kbit/s odesílání';
  }

  @override
  String peakRate(String rate) {
    return 'špička $rate kbit/s';
  }

  @override
  String get appStopped => 'aplikace zastavena';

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
  String get encTitle => 'Kódování odpovědí DNS';

  @override
  String get encIntro =>
      'Data jdoucí ze serveru putují v odpovědích DNS. Kódování určuje, v jaké podobě. Při každém připojení aplikace zkouší od nejúčinnějšího po nejtolerantnější a ponechá první, které váš resolver propustí beze změny.';

  @override
  String get encRowRaw => 'surové bajty: nejrychlejší';

  @override
  String get encRowB64 =>
      'base64, pokud resolver poškozuje netisknutelné bajty';

  @override
  String get encRowAaaa => 'adresy IPv6, pokud jsou odpovědi TXT filtrovány';

  @override
  String get encRowA => 'adresy IPv4: projde všude, nejpomalejší';

  @override
  String get encType => 'Typ';

  @override
  String get encThroughputHead => 'Propustnost. ';

  @override
  String get encThroughputBody =>
      'Sloupce udávají užitečná data na odpověď. Rychlost stahování je jim zhruba úměrná: při stejném počtu dotazů je txt-raw asi 4,5krát rychlejší než a. Směr nahoru (128 bajtů na dotaz) na kódování nezávisí.';

  @override
  String get enc1232Head => '1232 nebo 512. ';

  @override
  String get enc1232Body =>
      'Velikost odpovědi, kterou propustí cesta k vám: 1232 bajtů s EDNS, jinak 512 (zhruba třikrát nižší propustnost).';

  @override
  String get encForceHead => 'Vynucení kódování ';

  @override
  String get encForceBody =>
      '(Nastavení › Upřesnit) je užitečné, jen když „auto“ zvolí špatně. Kódování příliš ambiciózní pro resolver způsobí ztráty, nebo žádné připojení vůbec.';

  @override
  String get encNoSession =>
      'Žádná otevřená relace: kódování se zvolí při příštím připojení.';

  @override
  String get welcome => 'Vítejte ve VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Vaše spojení TCP procházejí přes DNS, tam, kde je zbytek zablokován.';

  @override
  String get cardAccount => 'S mým účtem';

  @override
  String get cardAccountText =>
      'Všechny vaše povolené porty, bez časového omezení. Vytvořte token na portálu a vložte ho sem.';

  @override
  String get cardAnon => 'Anonymní zkouška';

  @override
  String get cardAnonText =>
      'Bez účtu: pouze ssh (port 22), relace se přeruší po 2 minutách.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'Ještě nemáte token? Přihlaste se na portál https://www.vpnoverdns.com přes Google.';

  @override
  String get openPortal => 'Přihlásit se nebo vytvořit účet';

  @override
  String get tokenRefusedTitle => 'Token odmítnut';

  @override
  String get tokenRefused =>
      'Tento token již není platný: byl smazán, nebo byl smazán váš účet. Vytvořte na portálu nový token a uložte jej v Nastavení › Účet VPN-over-DNS, nebo přejděte do anonymního režimu.';

  @override
  String get anonInfo =>
      'Anonymní zkouška otevře 2minutovou relaci na port 22 stroje podle vašeho výběru. Bezplatný účet tato omezení odstraní.';

  @override
  String get pathTest => 'Test cesty DNS';

  @override
  String get inProgress => 'probíhá…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'bez odpovědi';

  @override
  String get testingText =>
      'Několik dotazů na server VPN-over-DNS přes váš resolver…';

  @override
  String get testOkText => 'Server odpovídá přes váš resolver.';

  @override
  String get testFailText =>
      'Váš resolver nepřenáší dotazy tunelu: vyberte v nastavení jiný.';

  @override
  String get continueButton => 'Pokračovat';

  @override
  String get tokenInvalid => 'Neplatný token: začíná vod3_ a pochází z portálu';

  @override
  String get permanentTunnels => 'Trvalé tunely';

  @override
  String get tunnelsIntro =>
      'Tunely „při spuštění“ naslouchají hned po spuštění aplikace. Relace DNS se otevře až při prvním místním připojení a po několika minutách bez připojení se zase zavře.';

  @override
  String get newTunnelButton => '+ Nový tunel';

  @override
  String get noTunnelExample =>
      'Žádný tunel. Příklad: místní port 2222 na mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name“: váš účet povoluje jen porty $ports (port $port bude odmítnut). Porty se nastavují na portálu.';
  }

  @override
  String get colName => 'Název';

  @override
  String get colLocal => 'Místní naslouchání';

  @override
  String get colDest => 'Cíl';

  @override
  String get colAuto => 'Při spuštění';

  @override
  String get colState => 'Stav';

  @override
  String get colTraffic => 'Provoz';

  @override
  String get stoppedLower => 'zastaven';

  @override
  String get portBusy => 'místní port je obsazen';

  @override
  String get errorLower => 'chyba';

  @override
  String cutSuffix(String time) {
    return ' · přerušení $time';
  }

  @override
  String get deleteTunnelTitle => 'Smazat tunel?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name“ už nebude naslouchat.';
  }

  @override
  String get newTunnelTitle => 'Nový tunel';

  @override
  String get editTunnelTitle => 'Upravit tunel';

  @override
  String get tunnelNameHint => 'Domácí SSH';

  @override
  String get bindAddress => 'Adresa naslouchání';

  @override
  String get localPort => 'Místní port';

  @override
  String get bindHelp =>
      '127.0.0.1: pouze tento počítač; 0.0.0.0: celá místní síť.';

  @override
  String get destination => 'Cíl (název nebo adresa)';

  @override
  String get listenAtStart => 'Naslouchat při spuštění aplikace';

  @override
  String get nameDestRequired => 'Název a cíl jsou povinné';

  @override
  String get portsBetween => 'Porty mezi 1 a 65535';

  @override
  String get copyForSupport => 'Kopírovat pro podporu';

  @override
  String get logCopied => 'Protokol zkopírován';

  @override
  String get searchLabel => 'Hledat';

  @override
  String get searchHint => 'název, adresa…';

  @override
  String get unnamed => '(bez názvu)';

  @override
  String get unsavedChanges => 'Neuložené změny';

  @override
  String get duplicateTip => 'Duplikovat hostitele (název s příponou #1, #2…)';

  @override
  String get deleteHostTip => 'Smazat hostitele';

  @override
  String get newHostButton => '+ Nový hostitel';

  @override
  String importTip(String path) {
    return 'Importuje hostitele z $path';
  }

  @override
  String importButton(String path) {
    return 'Importovat $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Přidejte hostitele nebo importujte svůj $path.';
  }

  @override
  String get hostBase => 'Hostitel';

  @override
  String get deleteHostTitle => 'Smazat hostitele?';

  @override
  String deleteHostBody(String name) {
    return '„$name“ a jeho uložená tajemství budou smazány.';
  }

  @override
  String importNotFound(String path) {
    return '$path nenalezen';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hostitelů importováno z $path',
      many: '$n hostitele importováno z $path',
      few: '$n hostitelé importováni z $path',
      one: '$n hostitel importován z $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Ne';

  @override
  String get persistAuto => 'Auto (tmux, jinak screen, jinak zellij)';

  @override
  String get persistTitle => 'Trvalá relace na serveru';

  @override
  String get sessionName => 'Název relace';

  @override
  String get persistHelpOff =>
      'S trvalou relací vaše programy na serveru běží dál, když se spojení ztratí, a relaci lze obnovit: aplikace se znovu připojí sama a vy najdete svou obrazovku.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Každý terminál k tomuto hostiteli má na serveru vlastní relaci: „$name-1“, „$name-2“… (první volné číslo), která se vytvoří, pokud neexistuje (příkaz při spuštění se spustí jen při jejím vytvoření). Ztráta spojení: automatické opětovné připojení, nejvýše 8 pokusů během 4 minut. Zavřený terminál nechá svou relaci na serveru: další terminál ji najde. ${autoNote}Chcete-li odejít bez zavření relace: odpojte ji (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto vybere první nástroj nainstalovaný na serveru; pokud žádný není, běžný shell.';

  @override
  String fillIn(String fields) {
    return 'K vyplnění: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'K vyplnění (uložená nastavení): $fields';
  }

  @override
  String get openSavedTip =>
      'Otevře terminál s uloženým nastavením; vaše úpravy zůstanou ve formuláři';

  @override
  String get openWithoutSave => 'Otevřít terminál bez uložení';

  @override
  String get openTerminal => 'Otevřít terminál';

  @override
  String get newHostTitle => 'Nový hostitel';

  @override
  String get unsavedBanner => '● Neuložené změny';

  @override
  String get cancelChangesTip =>
      'Zrušit změny: formulář se vrátí k uloženému nastavení';

  @override
  String fillBeforeSave(String fields) {
    return 'K vyplnění před uložením: $fields';
  }

  @override
  String get displayName => 'Zobrazený název';

  @override
  String get hostField => 'Hostitel (název nebo adresa IPv4 / IPv6)';

  @override
  String get userField => 'Uživatel';

  @override
  String get authTitle => 'Ověření';

  @override
  String get authInherit => 'Výchozí';

  @override
  String get authKey => 'Klíč SSH';

  @override
  String get authPassword => 'Heslo';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Klíče z $dir';
  }

  @override
  String get privateKey => 'Soukromý klíč';

  @override
  String passphraseLabel(String store) {
    return 'Přístupová fráze (uložena v: $store; prázdné: zeptá se, pokud ji klíč má)';
  }

  @override
  String passwordLabel(String store) {
    return 'Heslo (uloženo v: $store; prázdné: zeptá se při každém připojení)';
  }

  @override
  String get noPublicKey => 'vedle není veřejný klíč (.pub)';

  @override
  String get copyPublicKey => 'Kopírovat veřejný klíč';

  @override
  String get publicKeyCopied => 'Veřejný klíč zkopírován';

  @override
  String get generateKey => 'Vygenerovat nový klíč';

  @override
  String inheritText(String value) {
    return 'Výchozí ověření nastavené v Nastavení: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'klíč $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standardní klíče z $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Zkusí $path, id_ecdsa a poté id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Otisk serveru:';

  @override
  String get fingerprintNone => 'uloží se při prvním připojení';

  @override
  String fingerprintSeen(String date) {
    return '· viděn $date';
  }

  @override
  String get forwardsTitle => 'Přesměrování tohoto hostitele (v relaci SSH)';

  @override
  String get forwardsNone =>
      'Žádná. Místní (-L): port tohoto počítače na adresu viditelnou ze serveru; vzdálené (-R): port serveru na tento počítač.';

  @override
  String get startupCommand => 'Příkaz při spuštění';

  @override
  String get jumpHost => 'Skok (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekundy, 0: žádný)';

  @override
  String get themeAndFont => 'Motiv a písmo terminálu';

  @override
  String get themeNight => 'Noc';

  @override
  String get themeLight => 'Světlý';

  @override
  String themeOption(String theme, int size) {
    return '$theme – $size pt';
  }

  @override
  String get fwdLocal => 'Místní -L';

  @override
  String get fwdRemote => 'Vzdálené -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'cílový hostitel';

  @override
  String get hostOnlyProblem => 'Pouze hostitel: port patří do pole vpravo';

  @override
  String get removeForward => 'Smazat přesměrování';

  @override
  String get missName => 'zobrazený název';

  @override
  String get missHost => 'hostitele';

  @override
  String get missPort => 'platný port';

  @override
  String get missUser => 'uživatele';

  @override
  String get missKey => 'soukromý klíč';

  @override
  String get missForwards =>
      'přesměrování (porty od 1 do 65535, cílový hostitel)';

  @override
  String get cardAccountTitle => 'Účet VPN-over-DNS';

  @override
  String get apiTokenCreated => 'API token (vytvořený na portálu)';

  @override
  String get saveToken => 'Uložit token';

  @override
  String allowedPorts(String ports) {
    return 'Povolené porty: $ports';
  }

  @override
  String get anonymousMode => 'Anonymní režim (pouze ssh, relace 2 minuty)';

  @override
  String get tokenRemoved => 'Token smazán';

  @override
  String tokenSaved(String store) {
    return 'Token uložen v: $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'Na rychlost má největší vliv resolver.';

  @override
  String get measuring => 'Měření…';

  @override
  String get measureAll => 'Změřit vše';

  @override
  String get enterResolverIp => 'Zadejte IP adresu resolveru a stiskněte Enter';

  @override
  String get invalidIp => 'Neplatná IP adresa';

  @override
  String resolverUsed(String ip) {
    return 'Používá se resolver $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Systém ($addr)';
  }

  @override
  String get notFoundLower => 'nenalezen';

  @override
  String get resolverCustom => 'Vlastní';

  @override
  String get customHint => 'IP adresa resolveru, poté Enter';

  @override
  String get fasterResolver => 'Rychlejší resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best odpovídá v průměru za $ms ms.\nTen, který používáte, $current, $status.\n\nZměna znovu otevře aktuální relaci.';
  }

  @override
  String get notMeasured => 'nebyl změřen';

  @override
  String answersIn(int ms) {
    return 'odpovídá za $ms ms';
  }

  @override
  String get answersBadly => 'neodpovídá správně';

  @override
  String staySame(String name) {
    return 'Zůstat u $name';
  }

  @override
  String switchTo(String name) {
    return 'Přepnout na $name';
  }

  @override
  String systemNamed(String addr) {
    return 'systém ($addr)';
  }

  @override
  String get noReplyFilter => 'bez odpovědi (filtruje tunel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % ztraceno';
  }

  @override
  String get cardSshAuth => 'Výchozí ověření SSH';

  @override
  String get sshAuthNote =>
      'Používají ho hostitelé nastavení na „Výchozí“ (volba pro nové hostitele).';

  @override
  String get cardApplication => 'Aplikace';

  @override
  String get launchAtLogin =>
      'Spustit při přihlášení (skryté okno, tunely naslouchají)';

  @override
  String get stayMenuBar => 'Zůstat v řádku nabídek po zavření okna';

  @override
  String get stayTray => 'Zůstat v oznamovací oblasti po zavření okna';

  @override
  String get autoReconnect =>
      'Automaticky se znovu připojit, když relace během spojení spadne';

  @override
  String get notifyOnDrop => 'Oznámit, když tunel nebo relace spadne';

  @override
  String get cardAdvanced => 'Upřesnit';

  @override
  String get parallel => 'Paralelně';

  @override
  String get maxRate => 'Max. dotazů/s';

  @override
  String get closeAfter => 'Zavřít relaci po (min bez spojení)';

  @override
  String get verboseLog => 'Podrobný protokol';

  @override
  String get advancedNote =>
      'Nad 400 dotazů za sekundu veřejné resolvery adresu serveru omezují. Kódování se použije hned (relace se znovu otevře); ostatní nastavení při příští relaci.';

  @override
  String get resolverSystemName => 'Systém';

  @override
  String get copiedClipboard => 'Zkopírováno do schránky';

  @override
  String get resume => 'Pokračovat';

  @override
  String get reconnectPersistTip => 'Znovu se připojit a najít relaci';

  @override
  String get reconnectTip => 'Znovu se připojit';

  @override
  String detachedTitle(String name) {
    return 'Relace „$name“ odpojena';
  }

  @override
  String detachedBody(String host) {
    return 'Běží dál na $host a lze v ní pokračovat tam, kde jste skončili.';
  }

  @override
  String get resumeSession => 'Pokračovat v relaci';

  @override
  String get statusConnectingDirect => 'přímé připojení…';

  @override
  String get statusConnectingDns => 'připojování přes tunel DNS…';

  @override
  String get statusViaDirect => 'přímé SSH, bez DNS';

  @override
  String get statusViaDns => 'přes tunel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · otisk ověřen';
  }

  @override
  String statusPersistent(String name) {
    return 'trvalá relace „$name“';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonymní spojení bude přerušeno za $time';
  }

  @override
  String get statusEnded => 'relace skončila';

  @override
  String statusDetached(String name) {
    return 'relace „$name“ odpojena';
  }

  @override
  String get statusOnServer => 'běží dál na serveru';

  @override
  String get statusFailed => 'připojení se nezdařilo';

  @override
  String get closeSshTip => 'Zavřít relaci SSH';

  @override
  String endSessionTitle(String name) {
    return 'Ukončit relaci „$name“?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programy běžící v této relaci na $host budou zastaveny.';
  }

  @override
  String get endSessionNotConnected =>
      'Karta není připojena: k tomu se znovu otevře spojení (heslo nebo přístupová fráze se vyžádá, pokud není uložena). Pokud se to nezdaří, karta se přesto zavře a relace může zůstat na serveru.';

  @override
  String get endButton => 'Ukončit';

  @override
  String get detachButton => 'Odpojit';

  @override
  String get detachTip =>
      'Karta zůstane; relace běží dál na serveru a lze v ní pokračovat';

  @override
  String endTip(String name) {
    return 'Zastaví relaci „$name“ na serveru a zavře kartu';
  }

  @override
  String get allTerminals => 'Všechny terminály';

  @override
  String newTerminalTo(String host) {
    return 'Nový terminál k $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'K vyplnění v Hostitelích SSH: $fields';
  }

  @override
  String get newTerminal => 'Nový terminál';

  @override
  String hostIncomplete(String host) {
    return '$host (k doplnění)';
  }

  @override
  String get noHostMenu => 'Žádný hostitel: přidejte ho v „Hostitelích SSH“';

  @override
  String get noSession => 'Žádná otevřená relace SSH';

  @override
  String get chooseHostDirect =>
      'Vyberte hostitele: přímé spojení SSH, bez tunelu DNS.';

  @override
  String get chooseHostDns => 'Vyberte hostitele: spojení vede přes tunel DNS.';

  @override
  String get manageHosts => 'Spravovat hostitele';

  @override
  String get prevTerminals => 'Předchozí terminály';

  @override
  String get nextTerminals => 'Další terminály';

  @override
  String get toAdd => 'k doplnění';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Relace „$name“ odpojena: běží dál na $host a lze v ní pokračovat (tlačítko Pokračovat).';
  }

  @override
  String sayDetached(String name) {
    return 'Relace „$name“ odpojena: běží dál na serveru a lze v ní pokračovat (tlačítko Pokračovat).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Připojování k $host:$port přes tunel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Relace SSH navázána za $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Trvalá relace „$name“ ($tool): pokud se spojení ztratí, běží dál na serveru a po opětovném připojení se obnoví.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Relace „$name“ běží dál na serveru: Pokračovat ji znovu otevře (na $seconds s), váš token omezení odstraní.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Odpojeno. Relace „$name“ běží dál na serveru a lze v ní pokračovat (tlačítko Pokračovat).';
  }

  @override
  String get sayConnectionLost => 'Spojení ztraceno';

  @override
  String get sayEnded => 'Relace skončila.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Pro spojení bez omezení zadejte svůj token v Nastavení › Účet VPN-over-DNS a zrušte zaškrtnutí „Anonymní režim“.';
  }

  @override
  String sayFailed(String error) {
    return 'Selhání: $error';
  }

  @override
  String sayJump(String host) {
    return 'Skok přes $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Přímé připojení k $host:$port (bez tunelu DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Klíč nenalezen: $path';
  }

  @override
  String askPassword(String host) {
    return 'Heslo pro $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Přístupová fráze klíče $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Klíč $path nelze přečíst: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Klíč hostitele $host se změnil!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'První připojení k $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Předložený klíč se liší od uloženého. Může jít o útok (odposlech) nebo o přeinstalaci serveru.';

  @override
  String get hostKeyFirstBody => 'Před přijetím ověřte otisk klíče serveru:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Uloženo: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Místní přesměrování 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Vzdálené přesměrování portu $port server odmítl';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Vzdálené přesměrování portu $listen serveru → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Přesměrování $type $listen není možné: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: vzdáno po $tries pokusech. Relace „$name“ běží dál na serveru a lze v ní pokračovat (tlačítko Pokračovat).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: opětovné připojení za $delay s (pokus $n/$total), relace běží dál na serveru a bude obnovena…';
  }

  @override
  String sayEnding(String name) {
    return 'Ukončování relace „$name“ na serveru…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Ukončování relace „$name“ na serveru (nové spojení)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'K ukončení relace „$name“ na serveru se znovu otevře spojení.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Relaci „$name“ na $host se nepodařilo ukončit ($error): karta je zavřena, ale relace může na serveru běžet dál (při příštím připojení k tomuto hostiteli se znovu objeví jako odpojená).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Opětovné připojení zrušeno. Relace „$name“ běží dál na serveru a lze v ní pokračovat (tlačítko Pokračovat).';
  }

  @override
  String sayResuming(String name) {
    return 'Obnovování relace „$name“…';
  }

  @override
  String get errTooManyJumps => 'příliš mnoho skoků (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'V anonymním režimu server každé spojení přeruší $seconds s po jeho otevření';
  }

  @override
  String logServiceError(String error) {
    return 'Služba: $error';
  }

  @override
  String logStarting(int n) {
    return 'Spuštění: $n tunelů při spuštění';
  }

  @override
  String logCannotStart(String error) {
    return 'Službu nelze spustit: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Nastavení odmítnuto: $error';
  }

  @override
  String get logDirectOn =>
      'Přímé SSH: nová spojení SSH jdou přímo k hostitelům, bez tunelu DNS';

  @override
  String get logDirectOff =>
      'SSH přes DNS: nová spojení SSH procházejí tunelem DNS';

  @override
  String get logTransportChanged =>
      'Resolver nebo kódování změněno: relace se znovu otevře s novým nastavením';

  @override
  String get errLocalPort => 'místní port nelze otevřít';

  @override
  String logProbe(String encoding, String size) {
    return 'Zjišťování: zvoleno $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Otevírání relace DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonymní relace $id otevřena: pouze ssh, $seconds s na připojení';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Relace $id otevřena, povolené porty: $ports';
  }

  @override
  String get logClosedForChange =>
      'Relace zavřena kvůli změně resolveru nebo kódování: znovu se otevře';

  @override
  String logSessionFailed(String reason) {
    return 'Relace selhala: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Relace zavřena: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonymní relace skončila: dosažena maximální doba. Zadejte svůj token v Nastavení › Účet VPN-over-DNS pro relace bez omezení.';

  @override
  String get notifAnonEndedTitle => 'Anonymní relace skončila';

  @override
  String get notifAnonEndedBody =>
      'Dosažena maximální doba anonymní relace. S vaším tokenem (Nastavení › Účet VPN-over-DNS) relace omezeny nejsou.';

  @override
  String get notifDnsFailed => 'Připojení DNS není možné';

  @override
  String get notifDnsClosed => 'Relace DNS zavřena';

  @override
  String get logReconnecting => 'Automatické opětovné připojení…';

  @override
  String logServerMessage(String text) {
    return 'Zpráva serveru: $text';
  }

  @override
  String get notifServerMessage => 'Zpráva ze serveru VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunel „$name“ naslouchá na $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Naslouchání na $bind není možné: $error';
  }

  @override
  String get notifTunnelDown => 'Tunel není dostupný';

  @override
  String logStream(int stream, String target) {
    return 'Proud $stream připojen k $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Spojení s $target server odmítl: $reason';
  }

  @override
  String get notifRefused => 'Spojení odmítnuto';

  @override
  String logServiceStopped(String error) {
    return 'Služba zastavena: $error';
  }

  @override
  String keyExists(String path) {
    return '$path již existuje: ponecháno (nepřepsáno)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen selhal: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Klíč vytvořen: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikona v řádku nabídek není dostupná: $error';
  }

  @override
  String get trayConnectedAnon => '● Připojeno · anonymně';

  @override
  String trayConnectedSession(String id) {
    return '● Připojeno · relace $id';
  }

  @override
  String get trayConnecting => '◌ Připojování…';

  @override
  String get trayIdle => '○ Nečinný';

  @override
  String trayQuota(String used, String limit) {
    return 'Provoz za měsíc: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Žádný tunel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Otevřít okno';

  @override
  String get trayQuit => 'Ukončit VPN-over-DNS';

  @override
  String get storeWindows => 'Správce pověření';

  @override
  String get storeMac => 'Klíčenka';

  @override
  String get storeOther => 'systémová klíčenka';

  @override
  String get persistToolsAuto => 'tmux, screen nebo zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
