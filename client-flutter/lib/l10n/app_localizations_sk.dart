// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get tabTerminal => 'Terminál';

  @override
  String get tabHosts => 'Hostitelia SSH';

  @override
  String get tabTunnels => 'Tunely';

  @override
  String get tabSettings => 'Nastavenia';

  @override
  String get tabLog => 'Denník';

  @override
  String get quotaReached => 'mesačná kvóta vyčerpaná';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get save => 'Uložiť';

  @override
  String get delete => 'Odstrániť';

  @override
  String get edit => 'Upraviť';

  @override
  String get paste => 'Prilepiť';

  @override
  String get copy => 'Kopírovať';

  @override
  String get close => 'Zavrieť';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Prijať';

  @override
  String get refuse => 'Odmietnuť';

  @override
  String get replaceKey => 'Nahradiť kľúč';

  @override
  String get none => 'Žiadny';

  @override
  String get requiredField => 'Povinné';

  @override
  String get portRange => 'Port od 1 do 65535';

  @override
  String get add => '+ Pridať';

  @override
  String get forget => 'Zabudnúť';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'príjem';

  @override
  String get legendUp => 'odosielanie';

  @override
  String get stateConnected => 'Pripojené';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonymne · $seconds s na pripojenie';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonymne · prerušenie $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'relácia $id · $duration';
  }

  @override
  String get stateConnecting => 'Pripájanie…';

  @override
  String get stateProbing => 'zisťovanie vlastností resolvera';

  @override
  String get stateDirect => 'Priame SSH';

  @override
  String get stateDirectSub => 'bez tunela DNS · smerovaná sieť';

  @override
  String get stateIdle => 'Nečinný';

  @override
  String get stateIdleSub => 'relácia sa otvorí pri prvom pripojení';

  @override
  String get connect => 'Pripojiť';

  @override
  String get disconnect => 'Odpojiť';

  @override
  String get directTipIdle =>
      'Keď je sieť smerovaná do Internetu: nové terminály SSH sa pripájajú priamo k hostiteľom, bez DNS (omnoho rýchlejšie). Tunely na karte Tunely vždy prechádzajú cez DNS.';

  @override
  String get directTipBusy => 'Na priame SSH najprv odpojte reláciu DNS';

  @override
  String get directLabel => 'Priame SSH, bez DNS (smerovaná sieť)';

  @override
  String get windowMinute => 'Posledná minúta';

  @override
  String get windowHour => 'Posledná hodina';

  @override
  String get windowDay => 'Posledný deň';

  @override
  String get windowAll => 'Od spustenia';

  @override
  String get metricRtt => 'Odozva';

  @override
  String get metricLoss => 'Straty';

  @override
  String get metricQps => 'Dopytov/s';

  @override
  String get metricInFlight => 'Prebiehajúce';

  @override
  String get metricEncoding => 'Kódovanie';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'systém';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening načúva · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pripojení',
      many: '$n pripojenia',
      few: '$n pripojenia',
      one: '$n pripojenie',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Žiadny tunel nenačúva';

  @override
  String get listeningLower => 'načúva';

  @override
  String get quotaMonth => 'Prevádzka za mesiac';

  @override
  String get quotaNote =>
      'príjem + odosielanie v tuneli · nulovanie 1. dňa v mesiaci';

  @override
  String get gaugeUnit => 'KBIT/S · PRÍJEM';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Rýchlosť: $down kbit/s príjem, $up kbit/s odosielanie';
  }

  @override
  String peakRate(String rate) {
    return 'špička $rate kbit/s';
  }

  @override
  String get appStopped => 'aplikácia zastavená';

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
  String get encTitle => 'Kódovanie odpovedí DNS';

  @override
  String get encIntro =>
      'Dáta idúce zo servera putujú v odpovediach DNS. Kódovanie určuje, v akej podobe. Pri každom pripojení aplikácia skúša od najúčinnejšieho po najtolerantnejšie a ponechá prvé, ktoré váš resolver prepustí bez zmeny.';

  @override
  String get encRowRaw => 'surové bajty: najrýchlejšie';

  @override
  String get encRowB64 => 'base64, ak resolver poškodzuje netlačiteľné bajty';

  @override
  String get encRowAaaa => 'adresy IPv6, ak sú odpovede TXT filtrované';

  @override
  String get encRowA => 'adresy IPv4: prejde všade, najpomalšie';

  @override
  String get encType => 'Typ';

  @override
  String get encThroughputHead => 'Priepustnosť. ';

  @override
  String get encThroughputBody =>
      'Stĺpce udávajú užitočné dáta na odpoveď. Rýchlosť sťahovania je im približne úmerná: pri rovnakom počte dopytov je txt-raw asi 4,5-krát rýchlejší ako a. Smer nahor (128 bajtov na dopyt) na kódovaní nezávisí.';

  @override
  String get enc1232Head => '1232 alebo 512. ';

  @override
  String get enc1232Body =>
      'Veľkosť odpovede, ktorú prepustí cesta k vám: 1232 bajtov s EDNS, inak 512 (približne trikrát nižšia priepustnosť).';

  @override
  String get encForceHead => 'Vynútenie kódovania ';

  @override
  String get encForceBody =>
      '(Nastavenia › Rozšírené) je užitočné, len keď „auto“ zvolí zle. Kódovanie príliš ambiciózne pre resolver spôsobí straty, alebo žiadne pripojenie vôbec.';

  @override
  String get encNoSession =>
      'Žiadna otvorená relácia: kódovanie sa zvolí pri najbližšom pripojení.';

  @override
  String get welcome => 'Vitajte vo VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Vaše spojenia TCP prechádzajú cez DNS, tam, kde je zvyšok zablokovaný.';

  @override
  String get cardAccount => 'S mojím účtom';

  @override
  String get cardAccountText =>
      'Všetky vaše povolené porty, bez časového obmedzenia. Vytvorte token na portáli a vložte ho sem.';

  @override
  String get cardAnon => 'Anonymná skúška';

  @override
  String get cardAnonText =>
      'Bez účtu: iba ssh (port 22), relácia sa preruší po 2 minútach.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'Ešte nemáte token? Prihláste sa na portál https://www.vpnoverdns.com cez Google.';

  @override
  String get openPortal => 'Prihlásiť sa alebo vytvoriť účet';

  @override
  String get tokenRefusedTitle => 'Token odmietnutý';

  @override
  String get tokenRefused =>
      'Tento token už nie je platný: bol odstránený, alebo bol odstránený váš účet. Vytvorte na portáli nový token a uložte ho v Nastavenia › Účet VPN-over-DNS, alebo prejdite do anonymného režimu.';

  @override
  String get anonInfo =>
      'Anonymná skúška otvorí 2-minútovú reláciu na port 22 stroja podľa vášho výberu. Bezplatný účet tieto obmedzenia odstráni.';

  @override
  String get pathTest => 'Test cesty DNS';

  @override
  String get inProgress => 'prebieha…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'bez odpovede';

  @override
  String get testingText =>
      'Niekoľko dopytov na server VPN-over-DNS cez váš resolver…';

  @override
  String get testOkText => 'Server odpovedá cez váš resolver.';

  @override
  String get testFailText =>
      'Váš resolver neprenáša dopyty tunela: vyberte v nastaveniach iný.';

  @override
  String get continueButton => 'Pokračovať';

  @override
  String get tokenInvalid =>
      'Neplatný token: začína vod3_ a pochádza z portálu';

  @override
  String get permanentTunnels => 'Trvalé tunely';

  @override
  String get tunnelsIntro =>
      'Tunely „pri spustení“ načúvajú hneď po spustení aplikácie. Relácia DNS sa otvorí až pri prvom miestnom pripojení a po niekoľkých minútach bez pripojenia sa znova zavrie.';

  @override
  String get newTunnelButton => '+ Nový tunel';

  @override
  String get noTunnelExample =>
      'Žiadny tunel. Príklad: miestny port 2222 na mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name“: váš účet povoľuje iba porty $ports (port $port bude odmietnutý). Porty sa nastavujú na portáli.';
  }

  @override
  String get colName => 'Názov';

  @override
  String get colLocal => 'Miestne načúvanie';

  @override
  String get colDest => 'Cieľ';

  @override
  String get colAuto => 'Pri spustení';

  @override
  String get colState => 'Stav';

  @override
  String get colTraffic => 'Prevádzka';

  @override
  String get stoppedLower => 'zastavený';

  @override
  String get portBusy => 'miestny port je obsadený';

  @override
  String get errorLower => 'chyba';

  @override
  String cutSuffix(String time) {
    return ' · prerušenie $time';
  }

  @override
  String get deleteTunnelTitle => 'Odstrániť tunel?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name“ už nebude načúvať.';
  }

  @override
  String get newTunnelTitle => 'Nový tunel';

  @override
  String get editTunnelTitle => 'Upraviť tunel';

  @override
  String get tunnelNameHint => 'Domáce SSH';

  @override
  String get bindAddress => 'Adresa načúvania';

  @override
  String get localPort => 'Miestny port';

  @override
  String get bindHelp =>
      '127.0.0.1: iba tento počítač; 0.0.0.0: celá miestna sieť.';

  @override
  String get destination => 'Cieľ (názov alebo adresa)';

  @override
  String get listenAtStart => 'Načúvať pri spustení aplikácie';

  @override
  String get nameDestRequired => 'Názov a cieľ sú povinné';

  @override
  String get portsBetween => 'Porty medzi 1 a 65535';

  @override
  String get copyForSupport => 'Kopírovať pre podporu';

  @override
  String get logCopied => 'Denník skopírovaný';

  @override
  String get searchLabel => 'Hľadať';

  @override
  String get searchHint => 'názov, adresa…';

  @override
  String get unnamed => '(bez názvu)';

  @override
  String get unsavedChanges => 'Neuložené zmeny';

  @override
  String get duplicateTip => 'Duplikovať hostiteľa (názov s príponou #1, #2…)';

  @override
  String get deleteHostTip => 'Odstrániť hostiteľa';

  @override
  String get newHostButton => '+ Nový hostiteľ';

  @override
  String importTip(String path) {
    return 'Importuje hostiteľov z $path';
  }

  @override
  String importButton(String path) {
    return 'Importovať $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Pridajte hostiteľa alebo importujte svoj $path.';
  }

  @override
  String get hostBase => 'Hostiteľ';

  @override
  String get deleteHostTitle => 'Odstrániť hostiteľa?';

  @override
  String deleteHostBody(String name) {
    return '„$name“ a jeho uložené tajomstvá budú odstránené.';
  }

  @override
  String importNotFound(String path) {
    return '$path sa nenašiel';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hostiteľov importovaných z $path',
      many: '$n hostiteľa importovaného z $path',
      few: '$n hostitelia importovaní z $path',
      one: '$n hostiteľ importovaný z $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nie';

  @override
  String get persistAuto => 'Auto (tmux, inak screen, inak zellij)';

  @override
  String get persistTitle => 'Trvalá relácia na serveri';

  @override
  String get sessionName => 'Názov relácie';

  @override
  String get persistHelpOff =>
      'S trvalou reláciou vaše programy na serveri bežia ďalej, keď sa spojenie stratí, a reláciu možno obnoviť: aplikácia sa znova pripojí sama a nájdete svoju obrazovku.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Každý terminál k tomuto hostiteľovi má na serveri vlastnú reláciu: „$name-1“, „$name-2“… (prvé voľné číslo), ktorá sa vytvorí, ak neexistuje (príkaz pri spustení sa spustí len pri jej vytvorení). Strata spojenia: automatické opätovné pripojenie, najviac 8 pokusov počas 4 minút. Zatvorený terminál nechá svoju reláciu na serveri: ďalší terminál ju nájde. ${autoNote}Ak chcete odísť bez zavretia relácie: odpojte ju (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto vyberie prvý nástroj nainštalovaný na serveri; ak žiadny nie je, bežný shell.';

  @override
  String fillIn(String fields) {
    return 'Na vyplnenie: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Na vyplnenie (uložené nastavenia): $fields';
  }

  @override
  String get openSavedTip =>
      'Otvorí terminál s uloženými nastaveniami; vaše úpravy zostanú vo formulári';

  @override
  String get openWithoutSave => 'Otvoriť terminál bez uloženia';

  @override
  String get openTerminal => 'Otvoriť terminál';

  @override
  String get newHostTitle => 'Nový hostiteľ';

  @override
  String get unsavedBanner => '● Neuložené zmeny';

  @override
  String get cancelChangesTip =>
      'Zrušiť zmeny: formulár sa vráti k uloženým nastaveniam';

  @override
  String fillBeforeSave(String fields) {
    return 'Na vyplnenie pred uložením: $fields';
  }

  @override
  String get displayName => 'Zobrazený názov';

  @override
  String get hostField => 'Hostiteľ (názov alebo adresa IPv4 / IPv6)';

  @override
  String get userField => 'Používateľ';

  @override
  String get authTitle => 'Overenie';

  @override
  String get authInherit => 'Predvolené';

  @override
  String get authKey => 'Kľúč SSH';

  @override
  String get authPassword => 'Heslo';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Kľúče z $dir';
  }

  @override
  String get privateKey => 'Súkromný kľúč';

  @override
  String passphraseLabel(String store) {
    return 'Prístupová fráza (uložená v: $store; prázdne: opýta sa, ak ju kľúč má)';
  }

  @override
  String passwordLabel(String store) {
    return 'Heslo (uložené v: $store; prázdne: opýta sa pri každom pripojení)';
  }

  @override
  String get noPublicKey => 'vedľa nie je verejný kľúč (.pub)';

  @override
  String get copyPublicKey => 'Kopírovať verejný kľúč';

  @override
  String get publicKeyCopied => 'Verejný kľúč skopírovaný';

  @override
  String get generateKey => 'Vygenerovať nový kľúč';

  @override
  String inheritText(String value) {
    return 'Predvolené overenie nastavené v Nastaveniach: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'kľúč $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'štandardné kľúče z $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Skúsi $path, id_ecdsa a potom id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Odtlačok servera:';

  @override
  String get fingerprintNone => 'uloží sa pri prvom pripojení';

  @override
  String fingerprintSeen(String date) {
    return '· videný $date';
  }

  @override
  String get forwardsTitle => 'Presmerovania tohto hostiteľa (v relácii SSH)';

  @override
  String get forwardsNone =>
      'Žiadne. Miestne (-L): port tohto počítača na adresu viditeľnú zo servera; vzdialené (-R): port servera na tento počítač.';

  @override
  String get startupCommand => 'Príkaz pri spustení';

  @override
  String get jumpHost => 'Skok (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekundy, 0: žiadny)';

  @override
  String get themeAndFont => 'Motív a písmo terminálu';

  @override
  String get themeNight => 'Noc';

  @override
  String get themeLight => 'Svetlý';

  @override
  String themeOption(String theme, int size) {
    return '$theme – $size pt';
  }

  @override
  String get fwdLocal => 'Miestne -L';

  @override
  String get fwdRemote => 'Vzdialené -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'cieľový hostiteľ';

  @override
  String get hostOnlyProblem => 'Iba hostiteľ: port patrí do poľa vpravo';

  @override
  String get removeForward => 'Odstrániť presmerovanie';

  @override
  String get missName => 'zobrazený názov';

  @override
  String get missHost => 'hostiteľa';

  @override
  String get missPort => 'platný port';

  @override
  String get missUser => 'používateľa';

  @override
  String get missKey => 'súkromný kľúč';

  @override
  String get missForwards =>
      'presmerovania (porty od 1 do 65535, cieľový hostiteľ)';

  @override
  String get cardAccountTitle => 'Účet VPN-over-DNS';

  @override
  String get apiTokenCreated => 'API token (vytvorený na portáli)';

  @override
  String get saveToken => 'Uložiť token';

  @override
  String allowedPorts(String ports) {
    return 'Povolené porty: $ports';
  }

  @override
  String get anonymousMode => 'Anonymný režim (iba ssh, relácie 2 minúty)';

  @override
  String get tokenRemoved => 'Token odstránený';

  @override
  String tokenSaved(String store) {
    return 'Token uložený v: $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'Na rýchlosť má najväčší vplyv resolver.';

  @override
  String get measuring => 'Meranie…';

  @override
  String get measureAll => 'Zmerať všetko';

  @override
  String get enterResolverIp => 'Zadajte IP adresu resolvera a stlačte Enter';

  @override
  String get invalidIp => 'Neplatná IP adresa';

  @override
  String resolverUsed(String ip) {
    return 'Používa sa resolver $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Systém ($addr)';
  }

  @override
  String get notFoundLower => 'nenájdený';

  @override
  String get resolverCustom => 'Vlastný';

  @override
  String get customHint => 'IP adresa resolvera, potom Enter';

  @override
  String get fasterResolver => 'Rýchlejší resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best odpovedá v priemere za $ms ms.\nTen, ktorý používate, $current, $status.\n\nZmena znova otvorí aktuálnu reláciu.';
  }

  @override
  String get notMeasured => 'nebol zmeraný';

  @override
  String answersIn(int ms) {
    return 'odpovedá za $ms ms';
  }

  @override
  String get answersBadly => 'neodpovedá správne';

  @override
  String staySame(String name) {
    return 'Zostať pri $name';
  }

  @override
  String switchTo(String name) {
    return 'Prepnúť na $name';
  }

  @override
  String systemNamed(String addr) {
    return 'systém ($addr)';
  }

  @override
  String get noReplyFilter => 'bez odpovede (filtruje tunel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % stratených';
  }

  @override
  String get cardSshAuth => 'Predvolené overenie SSH';

  @override
  String get sshAuthNote =>
      'Používajú ho hostitelia nastavení na „Predvolené“ (voľba pre nových hostiteľov).';

  @override
  String get cardApplication => 'Aplikácia';

  @override
  String get launchAtLogin =>
      'Spustiť pri prihlásení (skryté okno, tunely načúvajú)';

  @override
  String get stayMenuBar => 'Zostať v paneli ponúk po zavretí okna';

  @override
  String get stayTray => 'Zostať v oznamovacej oblasti po zavretí okna';

  @override
  String get autoReconnect =>
      'Automaticky sa znova pripojiť, keď relácia počas spojenia spadne';

  @override
  String get notifyOnDrop => 'Oznámiť, keď tunel alebo relácia spadne';

  @override
  String get cardAdvanced => 'Rozšírené';

  @override
  String get parallel => 'Paralelne';

  @override
  String get maxRate => 'Max. dopytov/s';

  @override
  String get closeAfter => 'Zavrieť reláciu po (min bez spojenia)';

  @override
  String get verboseLog => 'Podrobný denník';

  @override
  String get advancedNote =>
      'Nad 400 dopytov za sekundu verejné resolvery adresu servera obmedzujú. Kódovanie sa použije hneď (relácia sa znova otvorí); ostatné nastavenia pri najbližšej relácii.';

  @override
  String get resolverSystemName => 'Systém';

  @override
  String get copiedClipboard => 'Skopírované do schránky';

  @override
  String get resume => 'Pokračovať';

  @override
  String get reconnectPersistTip => 'Znova sa pripojiť a nájsť reláciu';

  @override
  String get reconnectTip => 'Znova sa pripojiť';

  @override
  String detachedTitle(String name) {
    return 'Relácia „$name“ odpojená';
  }

  @override
  String detachedBody(String host) {
    return 'Beží ďalej na $host a možno v nej pokračovať tam, kde ste skončili.';
  }

  @override
  String get resumeSession => 'Pokračovať v relácii';

  @override
  String get statusConnectingDirect => 'priame pripojenie…';

  @override
  String get statusConnectingDns => 'pripájanie cez tunel DNS…';

  @override
  String get statusViaDirect => 'priame SSH, bez DNS';

  @override
  String get statusViaDns => 'cez tunel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · odtlačok overený';
  }

  @override
  String statusPersistent(String name) {
    return 'trvalá relácia „$name“';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonymné spojenie bude prerušené o $time';
  }

  @override
  String get statusEnded => 'relácia skončila';

  @override
  String statusDetached(String name) {
    return 'relácia „$name“ odpojená';
  }

  @override
  String get statusOnServer => 'beží ďalej na serveri';

  @override
  String get statusFailed => 'pripojenie zlyhalo';

  @override
  String get closeSshTip => 'Zavrieť reláciu SSH';

  @override
  String endSessionTitle(String name) {
    return 'Ukončiť reláciu „$name“?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programy bežiace v tejto relácii na $host budú zastavené.';
  }

  @override
  String get endSessionNotConnected =>
      'Karta nie je pripojená: na to sa znova otvorí spojenie (heslo alebo prístupová fráza sa vyžiada, ak nie je uložená). Ak sa to nepodarí, karta sa napriek tomu zavrie a relácia môže zostať na serveri.';

  @override
  String get endButton => 'Ukončiť';

  @override
  String get detachButton => 'Odpojiť';

  @override
  String get detachTip =>
      'Karta zostane; relácia beží ďalej na serveri a možno v nej pokračovať';

  @override
  String endTip(String name) {
    return 'Zastaví reláciu „$name“ na serveri a zavrie kartu';
  }

  @override
  String get allTerminals => 'Všetky terminály';

  @override
  String newTerminalTo(String host) {
    return 'Nový terminál k $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Na vyplnenie v Hostiteľoch SSH: $fields';
  }

  @override
  String get newTerminal => 'Nový terminál';

  @override
  String hostIncomplete(String host) {
    return '$host (na doplnenie)';
  }

  @override
  String get noHostMenu => 'Žiadny hostiteľ: pridajte ho v „Hostiteľoch SSH“';

  @override
  String get noSession => 'Žiadna otvorená relácia SSH';

  @override
  String get chooseHostDirect =>
      'Vyberte hostiteľa: priame spojenie SSH, bez tunela DNS.';

  @override
  String get chooseHostDns =>
      'Vyberte hostiteľa: spojenie vedie cez tunel DNS.';

  @override
  String get manageHosts => 'Spravovať hostiteľov';

  @override
  String get prevTerminals => 'Predchádzajúce terminály';

  @override
  String get nextTerminals => 'Ďalšie terminály';

  @override
  String get toAdd => 'na doplnenie';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Relácia „$name“ odpojená: beží ďalej na $host a možno v nej pokračovať (tlačidlo Pokračovať).';
  }

  @override
  String sayDetached(String name) {
    return 'Relácia „$name“ odpojená: beží ďalej na serveri a možno v nej pokračovať (tlačidlo Pokračovať).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Pripájanie k $host:$port cez tunel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Relácia SSH nadviazaná za $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Trvalá relácia „$name“ ($tool): ak sa spojenie stratí, beží ďalej na serveri a po opätovnom pripojení sa obnoví.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Relácia „$name“ beží ďalej na serveri: Pokračovať ju znova otvorí (na $seconds s), váš token obmedzenie odstráni.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Odpojené. Relácia „$name“ beží ďalej na serveri a možno v nej pokračovať (tlačidlo Pokračovať).';
  }

  @override
  String get sayConnectionLost => 'Spojenie stratené';

  @override
  String get sayEnded => 'Relácia skončila.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Pre spojenia bez obmedzenia zadajte svoj token v Nastavenia › Účet VPN-over-DNS a zrušte začiarknutie „Anonymný režim“.';
  }

  @override
  String sayFailed(String error) {
    return 'Zlyhanie: $error';
  }

  @override
  String sayJump(String host) {
    return 'Skok cez $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Priame pripojenie k $host:$port (bez tunela DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Kľúč sa nenašiel: $path';
  }

  @override
  String askPassword(String host) {
    return 'Heslo pre $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Prístupová fráza kľúča $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Kľúč $path sa nedá prečítať: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Kľúč hostiteľa $host sa zmenil!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Prvé pripojenie k $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Predložený kľúč sa líši od uloženého. Môže ísť o útok (odpočúvanie) alebo o preinštalovanie servera.';

  @override
  String get hostKeyFirstBody => 'Pred prijatím overte odtlačok kľúča servera:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Uložené: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Miestne presmerovanie 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Vzdialené presmerovanie portu $port server odmietol';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Vzdialené presmerovanie portu $listen servera → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Presmerovanie $type $listen nie je možné: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: vzdané po $tries pokusoch. Relácia „$name“ beží ďalej na serveri a možno v nej pokračovať (tlačidlo Pokračovať).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: opätovné pripojenie o $delay s (pokus $n/$total), relácia beží ďalej na serveri a bude obnovená…';
  }

  @override
  String sayEnding(String name) {
    return 'Ukončovanie relácie „$name“ na serveri…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Ukončovanie relácie „$name“ na serveri (nové spojenie)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Na ukončenie relácie „$name“ na serveri sa znova otvorí spojenie.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Reláciu „$name“ na $host sa nepodarilo ukončiť ($error): karta je zavretá, ale relácia môže na serveri bežať ďalej (pri najbližšom pripojení k tomuto hostiteľovi sa znova objaví ako odpojená).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Opätovné pripojenie zrušené. Relácia „$name“ beží ďalej na serveri a možno v nej pokračovať (tlačidlo Pokračovať).';
  }

  @override
  String sayResuming(String name) {
    return 'Obnovovanie relácie „$name“…';
  }

  @override
  String get errTooManyJumps => 'príliš veľa skokov (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'V anonymnom režime server každé spojenie preruší $seconds s po jeho otvorení';
  }

  @override
  String logServiceError(String error) {
    return 'Služba: $error';
  }

  @override
  String logStarting(int n) {
    return 'Spustenie: $n tunelov pri spustení';
  }

  @override
  String logCannotStart(String error) {
    return 'Službu nemožno spustiť: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Nastavenia odmietnuté: $error';
  }

  @override
  String get logDirectOn =>
      'Priame SSH: nové spojenia SSH idú priamo k hostiteľom, bez tunela DNS';

  @override
  String get logDirectOff =>
      'SSH cez DNS: nové spojenia SSH prechádzajú tunelom DNS';

  @override
  String get logTransportChanged =>
      'Resolver alebo kódovanie zmenené: relácia sa znova otvorí s novým nastavením';

  @override
  String get errLocalPort => 'miestny port sa nepodarilo otvoriť';

  @override
  String logProbe(String encoding, String size) {
    return 'Zisťovanie: zvolené $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Otváranie relácie DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonymná relácia $id otvorená: iba ssh, $seconds s na pripojenie';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Relácia $id otvorená, povolené porty: $ports';
  }

  @override
  String get logClosedForChange =>
      'Relácia zavretá kvôli zmene resolvera alebo kódovania: znova sa otvorí';

  @override
  String logSessionFailed(String reason) {
    return 'Relácia zlyhala: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Relácia zavretá: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonymná relácia skončila: dosiahnutá maximálna doba. Zadajte svoj token v Nastavenia › Účet VPN-over-DNS pre relácie bez obmedzenia.';

  @override
  String get notifAnonEndedTitle => 'Anonymná relácia skončila';

  @override
  String get notifAnonEndedBody =>
      'Dosiahnutá maximálna doba anonymnej relácie. S vaším tokenom (Nastavenia › Účet VPN-over-DNS) relácie obmedzené nie sú.';

  @override
  String get notifDnsFailed => 'Pripojenie DNS nie je možné';

  @override
  String get notifDnsClosed => 'Relácia DNS zavretá';

  @override
  String get logReconnecting => 'Automatické opätovné pripojenie…';

  @override
  String logServerMessage(String text) {
    return 'Správa servera: $text';
  }

  @override
  String get notifServerMessage => 'Správa zo servera VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunel „$name“ načúva na $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Načúvanie na $bind nie je možné: $error';
  }

  @override
  String get notifTunnelDown => 'Tunel nie je dostupný';

  @override
  String logStream(int stream, String target) {
    return 'Tok $stream pripojený k $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Spojenie s $target server odmietol: $reason';
  }

  @override
  String get notifRefused => 'Spojenie odmietnuté';

  @override
  String logServiceStopped(String error) {
    return 'Služba zastavená: $error';
  }

  @override
  String keyExists(String path) {
    return '$path už existuje: ponechané (neprepísané)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen zlyhal: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Kľúč vytvorený: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikona v paneli ponúk nie je dostupná: $error';
  }

  @override
  String get trayConnectedAnon => '● Pripojené · anonymne';

  @override
  String trayConnectedSession(String id) {
    return '● Pripojené · relácia $id';
  }

  @override
  String get trayConnecting => '◌ Pripájanie…';

  @override
  String get trayIdle => '○ Nečinný';

  @override
  String trayQuota(String used, String limit) {
    return 'Prevádzka za mesiac: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Žiadny tunel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Otvoriť okno';

  @override
  String get trayQuit => 'Ukončiť VPN-over-DNS';

  @override
  String get storeWindows => 'Správca poverení';

  @override
  String get storeMac => 'Kľúčenka';

  @override
  String get storeOther => 'systémová kľúčenka';

  @override
  String get persistToolsAuto => 'tmux, screen alebo zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
