// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get tabTerminal => 'Terminál';

  @override
  String get tabHosts => 'SSH-gazdagépek';

  @override
  String get tabTunnels => 'Alagutak';

  @override
  String get tabSettings => 'Beállítások';

  @override
  String get tabLog => 'Napló';

  @override
  String get quotaReached => 'havi kvóta elérve';

  @override
  String get cancel => 'Mégse';

  @override
  String get save => 'Mentés';

  @override
  String get delete => 'Törlés';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get paste => 'Beillesztés';

  @override
  String get copy => 'Másolás';

  @override
  String get close => 'Bezárás';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Elfogadás';

  @override
  String get refuse => 'Elutasítás';

  @override
  String get replaceKey => 'Kulcs cseréje';

  @override
  String get none => 'Nincs';

  @override
  String get requiredField => 'Kötelező';

  @override
  String get portRange => 'Port 1 és 65535 között';

  @override
  String get add => '+ Hozzáadás';

  @override
  String get forget => 'Elfelejtés';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'fogadás';

  @override
  String get legendUp => 'küldés';

  @override
  String get stateConnected => 'Csatlakozva';

  @override
  String stateAnonPerConn(int seconds) {
    return 'névtelen · $seconds s kapcsolatonként';
  }

  @override
  String stateAnonCut(String time) {
    return 'névtelen · megszakad: $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'munkamenet $id · $duration';
  }

  @override
  String get stateConnecting => 'Csatlakozás…';

  @override
  String get stateProbing => 'a feloldó vizsgálata';

  @override
  String get stateDirect => 'Közvetlen SSH';

  @override
  String get stateDirectSub => 'DNS-alagút nélkül · irányított hálózat';

  @override
  String get stateIdle => 'Készenlét';

  @override
  String get stateIdleSub => 'a munkamenet az első kapcsolatnál nyílik meg';

  @override
  String get connect => 'Csatlakozás';

  @override
  String get disconnect => 'Leválasztás';

  @override
  String get directTipIdle =>
      'Ha a hálózat az internet felé irányított: az új SSH-terminálok közvetlenül csatlakoznak a gazdagépekhez, a DNS megkerülésével (sokkal gyorsabb). Az Alagutak lap alagútjai mindig a DNS-en át mennek.';

  @override
  String get directTipBusy =>
      'A közvetlen SSH-hoz előbb szakítsa meg a DNS-munkamenetet';

  @override
  String get directLabel => 'Közvetlen SSH, DNS nélkül (irányított hálózat)';

  @override
  String get windowMinute => 'Utolsó perc';

  @override
  String get windowHour => 'Utolsó óra';

  @override
  String get windowDay => 'Utolsó nap';

  @override
  String get windowAll => 'Az indítás óta';

  @override
  String get metricRtt => 'Körülfordulás';

  @override
  String get metricLoss => 'Veszteség';

  @override
  String get metricQps => 'Kérés/s';

  @override
  String get metricInFlight => 'Úton lévő';

  @override
  String get metricEncoding => 'Kódolás';

  @override
  String get metricResolver => 'Feloldó';

  @override
  String get systemLower => 'rendszer';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening figyel · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kapcsolat',
      one: '$n kapcsolat',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Egy alagút sem figyel';

  @override
  String get listeningLower => 'figyel';

  @override
  String get quotaMonth => 'Havi forgalom';

  @override
  String get quotaNote =>
      'fogadás + küldés az alagútban · a hónap 1-jén nullázódik';

  @override
  String get gaugeUnit => 'KBIT/S · FOGADÁS';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Sebesség: $down kbit/s fogadás, $up kbit/s küldés';
  }

  @override
  String peakRate(String rate) {
    return 'csúcs $rate kbit/s';
  }

  @override
  String get appStopped => 'az alkalmazás leállt';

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
    return '$h ó $m p';
  }

  @override
  String durM(int m) {
    return '$m p';
  }

  @override
  String durS(int s) {
    return '$s mp';
  }

  @override
  String get encTitle => 'A DNS-válaszok kódolása';

  @override
  String get encIntro =>
      'A szerverről érkező adatok DNS-válaszokban utaznak. A kódolás határozza meg, milyen formában. Az alkalmazás minden kapcsolatnál a leghatékonyabbtól a legelnézőbbig próbálkozik, és az első olyat tartja meg, amelyet a feloldó sértetlenül átenged.';

  @override
  String get encRowRaw => 'nyers bájtok: a leggyorsabb';

  @override
  String get encRowB64 =>
      'base64, ha a feloldó elrontja a nem nyomtatható bájtokat';

  @override
  String get encRowAaaa => 'IPv6-címek, ha a TXT-válaszokat szűrik';

  @override
  String get encRowA => 'IPv4-címek: mindenhol működik, a leglassabb';

  @override
  String get encType => 'Típus';

  @override
  String get encThroughputHead => 'Sebesség. ';

  @override
  String get encThroughputBody =>
      'Az oszlopok a válaszonkénti hasznos adatot mutatják. A letöltési sebesség nagyjából ezzel arányos: azonos kérésszám mellett a txt-raw körülbelül 4,5-szer gyorsabb, mint az a. A feltöltési irány (kérésenként 128 bájt) nem függ a kódolástól.';

  @override
  String get enc1232Head => '1232 vagy 512. ';

  @override
  String get enc1232Body =>
      'A válaszméret, amelyet az Ön felé vezető útvonal átenged: 1232 bájt EDNS esetén, egyébként 512 (nagyjából harmadannyi sebesség).';

  @override
  String get encForceHead => 'Kódolás kényszerítése ';

  @override
  String get encForceBody =>
      '(Beállítások › Speciális) csak akkor hasznos, ha az „auto” rosszul választ. A feloldó számára túl ambiciózus kódolás veszteséget okoz, vagy egyáltalán nem jön létre kapcsolat.';

  @override
  String get encNoSession =>
      'Nincs megnyitott munkamenet: a kódolást a következő csatlakozáskor választja ki.';

  @override
  String get welcome => 'Üdvözli a VPN-over-DNS';

  @override
  String get welcomeSub =>
      'A TCP-kapcsolatai a DNS-en át mennek, ahol minden más le van tiltva.';

  @override
  String get cardAccount => 'A fiókommal';

  @override
  String get cardAccountText =>
      'Az összes engedélyezett port, időkorlát nélkül. Hozzon létre tokent a portálon, majd illessze be ide.';

  @override
  String get cardAnon => 'Névtelen kipróbálás';

  @override
  String get cardAnonText =>
      'Fiók nélkül: csak ssh (22-es port), a munkamenet 2 perc után megszakad.';

  @override
  String get apiToken => 'API-token';

  @override
  String get noTokenYet =>
      'Még nincs tokenje? Jelentkezzen be a https://www.vpnoverdns.com portálra Google-fiókkal.';

  @override
  String get openPortal => 'Bejelentkezés vagy fiók létrehozása';

  @override
  String get tokenRefusedTitle => 'Token elutasítva';

  @override
  String get tokenRefused =>
      'Ez a token már nem érvényes: törölték, vagy törölték a fiókját. Hozzon létre új tokent a portálon, és mentse el itt: Beállítások › VPN-over-DNS-fiók, vagy váltson névtelen módra.';

  @override
  String get anonInfo =>
      'A névtelen kipróbálás 2 perces munkamenetet nyit a választott gép 22-es portjára. Egy ingyenes fiók megszünteti ezeket a korlátokat.';

  @override
  String get pathTest => 'DNS-útvonal tesztelése';

  @override
  String get inProgress => 'folyamatban…';

  @override
  String testResult(String resolver, int ms) {
    return 'feloldó: $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'nincs válasz';

  @override
  String get testingText =>
      'Néhány kérés a VPN-over-DNS szerverhez a feloldóján keresztül…';

  @override
  String get testOkText => 'A szerver válaszol a feloldóján keresztül.';

  @override
  String get testFailText =>
      'A feloldója nem továbbítja az alagút kéréseit: válasszon másikat a beállításokban.';

  @override
  String get continueButton => 'Tovább';

  @override
  String get tokenInvalid =>
      'Érvénytelen token: vod3_ előtaggal kezdődik, és a portálról származik';

  @override
  String get permanentTunnels => 'Állandó alagutak';

  @override
  String get tunnelsIntro =>
      'Az „induláskor” alagutak az alkalmazás indításakor figyelni kezdenek. A DNS-munkamenet csak az első helyi kapcsolatnál nyílik meg, majd néhány kapcsolat nélküli perc után bezárul.';

  @override
  String get newTunnelButton => '+ Új alagút';

  @override
  String get noTunnelExample =>
      'Nincs alagút. Például: 2222-es helyi port a mon-serveur.example.com:22 felé.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name”: a fiókja csak a(z) $ports portokat engedélyezi (a(z) $port. port el lesz utasítva). A portokat a portálon lehet beállítani.';
  }

  @override
  String get colName => 'Név';

  @override
  String get colLocal => 'Helyi figyelés';

  @override
  String get colDest => 'Cél';

  @override
  String get colAuto => 'Induláskor';

  @override
  String get colState => 'Állapot';

  @override
  String get colTraffic => 'Forgalom';

  @override
  String get stoppedLower => 'leállítva';

  @override
  String get portBusy => 'a helyi port foglalt';

  @override
  String get errorLower => 'hiba';

  @override
  String cutSuffix(String time) {
    return ' · megszakad: $time';
  }

  @override
  String get deleteTunnelTitle => 'Törli az alagutat?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name” nem fog többé figyelni.';
  }

  @override
  String get newTunnelTitle => 'Új alagút';

  @override
  String get editTunnelTitle => 'Alagút szerkesztése';

  @override
  String get tunnelNameHint => 'Otthoni SSH';

  @override
  String get bindAddress => 'Figyelési cím';

  @override
  String get localPort => 'Helyi port';

  @override
  String get bindHelp =>
      '127.0.0.1: csak ez a gép; 0.0.0.0: az egész helyi hálózat.';

  @override
  String get destination => 'Cél (név vagy cím)';

  @override
  String get listenAtStart => 'Figyelés az alkalmazás indításakor';

  @override
  String get nameDestRequired => 'A név és a cél kötelező';

  @override
  String get portsBetween => 'A portok 1 és 65535 között legyenek';

  @override
  String get copyForSupport => 'Másolás az ügyfélszolgálatnak';

  @override
  String get logCopied => 'Napló kimásolva';

  @override
  String get searchLabel => 'Keresés';

  @override
  String get searchHint => 'név, cím…';

  @override
  String get unnamed => '(névtelen)';

  @override
  String get unsavedChanges => 'Nem mentett módosítások';

  @override
  String get duplicateTip => 'Gazdagép megkettőzése (a név után #1, #2…)';

  @override
  String get deleteHostTip => 'Gazdagép törlése';

  @override
  String get newHostButton => '+ Új gazdagép';

  @override
  String importTip(String path) {
    return 'Gazdagépek importálása innen: $path';
  }

  @override
  String importButton(String path) {
    return '$path importálása';
  }

  @override
  String emptyHosts(String path) {
    return 'Adjon hozzá egy gazdagépet, vagy importálja a(z) $path fájlt.';
  }

  @override
  String get hostBase => 'Gazdagép';

  @override
  String get deleteHostTitle => 'Törli a gazdagépet?';

  @override
  String deleteHostBody(String name) {
    return '„$name” és a mentett titkai törlődnek.';
  }

  @override
  String importNotFound(String path) {
    return '$path nem található';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gazdagép importálva innen: $path',
      one: '$n gazdagép importálva innen: $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nem';

  @override
  String get persistAuto =>
      'Auto (tmux, ennek hiányában screen, azután zellij)';

  @override
  String get persistTitle => 'Tartós munkamenet a szerveren';

  @override
  String get sessionName => 'A munkamenet neve';

  @override
  String get persistHelpOff =>
      'Tartós munkamenettel a programjai a kapcsolat megszakadása után is tovább futnak a szerveren, és a munkamenet folytatható: az alkalmazás magától újracsatlakozik, és visszakapja a képernyőjét.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Az ehhez a gazdagéphez nyitott minden terminálnak saját munkamenete van a szerveren: „$name-1”, „$name-2”… (az első szabad szám), amelyet létrehoz, ha még nem létezik (az indítási parancs csak a létrehozáskor fut le). Megszakadt kapcsolat esetén automatikus újracsatlakozás, legfeljebb 8 kísérlet 4 percen belül. A bezárt terminál a munkamenetét a szerveren hagyja: a következő terminál megtalálja. ${autoNote}A munkamenet bezárása nélküli kilépéshez: leválasztás (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Az Auto a szerverre telepített első eszközt használja; ha egyik sincs, akkor egy normál shellt.';

  @override
  String fillIn(String fields) {
    return 'Kitöltendő: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Kitöltendő (mentett beállítások): $fields';
  }

  @override
  String get openSavedTip =>
      'Megnyitja a terminált a mentett beállításokkal; a módosításai az űrlapon maradnak';

  @override
  String get openWithoutSave => 'Terminál megnyitása mentés nélkül';

  @override
  String get openTerminal => 'Terminál megnyitása';

  @override
  String get newHostTitle => 'Új gazdagép';

  @override
  String get unsavedBanner => '● Nem mentett módosítások';

  @override
  String get cancelChangesTip =>
      'Módosítások elvetése: az űrlap visszatér a mentett beállításokhoz';

  @override
  String fillBeforeSave(String fields) {
    return 'Mentés előtt kitöltendő: $fields';
  }

  @override
  String get displayName => 'Megjelenített név';

  @override
  String get hostField => 'Gazdagép (név vagy IPv4 / IPv6-cím)';

  @override
  String get userField => 'Felhasználó';

  @override
  String get authTitle => 'Hitelesítés';

  @override
  String get authInherit => 'Alapértelmezett';

  @override
  String get authKey => 'SSH-kulcs';

  @override
  String get authPassword => 'Jelszó';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Kulcsok innen: $dir';
  }

  @override
  String get privateKey => 'Privát kulcs';

  @override
  String passphraseLabel(String store) {
    return 'Jelmondat (itt tárolva: $store; üresen: bekéri, ha a kulcsnak van)';
  }

  @override
  String passwordLabel(String store) {
    return 'Jelszó (itt tárolva: $store; üresen: minden csatlakozáskor bekéri)';
  }

  @override
  String get noPublicKey => 'nincs mellette nyilvános kulcs (.pub)';

  @override
  String get copyPublicKey => 'Nyilvános kulcs másolása';

  @override
  String get publicKeyCopied => 'Nyilvános kulcs kimásolva';

  @override
  String get generateKey => 'Új kulcs létrehozása';

  @override
  String inheritText(String value) {
    return 'Alapértelmezett hitelesítés, a Beállításokban megadva: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return '$path kulcs';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'szabványos kulcsok itt: $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Kipróbálja: $path, majd id_ecdsa, majd id_rsa.';
  }

  @override
  String get fingerprintLabel => 'A szerver ujjlenyomata:';

  @override
  String get fingerprintNone => 'az első csatlakozáskor kerül mentésre';

  @override
  String fingerprintSeen(String date) {
    return '· látva: $date';
  }

  @override
  String get forwardsTitle =>
      'A gazdagép átirányításai (az SSH-munkameneten belül)';

  @override
  String get forwardsNone =>
      'Nincs. Helyi (-L): e gép egy portja egy, a szerver felől látható címre; távoli (-R): a szerver egy portja erre a gépre.';

  @override
  String get startupCommand => 'Indítási parancs';

  @override
  String get jumpHost => 'Ugrópont (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (másodperc, 0: nincs)';

  @override
  String get themeAndFont => 'A terminál témája és betűtípusa';

  @override
  String get themeNight => 'Éjszakai';

  @override
  String get themeLight => 'Világos';

  @override
  String themeOption(String theme, int size) {
    return '$theme – $size pt';
  }

  @override
  String get fwdLocal => 'Helyi -L';

  @override
  String get fwdRemote => 'Távoli -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'célgazdagép';

  @override
  String get hostOnlyProblem =>
      'Csak a gazdagép: a port a jobb oldali mezőbe kerül';

  @override
  String get removeForward => 'Átirányítás törlése';

  @override
  String get missName => 'a megjelenített név';

  @override
  String get missHost => 'a gazdagép';

  @override
  String get missPort => 'érvényes port';

  @override
  String get missUser => 'a felhasználó';

  @override
  String get missKey => 'a privát kulcs';

  @override
  String get missForwards =>
      'az átirányítások (portok 1 és 65535 között, célgazdagép)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-fiók';

  @override
  String get apiTokenCreated => 'API-token (a portálon létrehozva)';

  @override
  String get saveToken => 'Token mentése';

  @override
  String allowedPorts(String ports) {
    return 'Engedélyezett portok: $ports';
  }

  @override
  String get anonymousMode => 'Névtelen mód (csak ssh, 2 perces munkamenetek)';

  @override
  String get tokenRemoved => 'Token törölve';

  @override
  String tokenSaved(String store) {
    return 'Token elmentve ide: $store';
  }

  @override
  String get cardResolver => 'DNS-feloldó';

  @override
  String get resolverNote => 'A sebességet leginkább a feloldó befolyásolja.';

  @override
  String get measuring => 'Mérés…';

  @override
  String get measureAll => 'Összes mérése';

  @override
  String get enterResolverIp =>
      'Adja meg a feloldó IP-címét, majd nyomja meg az Entert';

  @override
  String get invalidIp => 'Érvénytelen IP-cím';

  @override
  String resolverUsed(String ip) {
    return 'A(z) $ip feloldó használatban';
  }

  @override
  String resolverSystem(String addr) {
    return 'Rendszer ($addr)';
  }

  @override
  String get notFoundLower => 'nem található';

  @override
  String get resolverCustom => 'Egyéni';

  @override
  String get customHint => 'a feloldó IP-címe, majd Enter';

  @override
  String get fasterResolver => 'Gyorsabb feloldó';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return 'A(z) $best átlagosan $ms ms alatt válaszol.\nAz Ön által használt, $current, $status.\n\nA váltás újranyitja az aktuális munkamenetet.';
  }

  @override
  String get notMeasured => 'nincs lemérve';

  @override
  String answersIn(int ms) {
    return '$ms ms alatt válaszol';
  }

  @override
  String get answersBadly => 'nem válaszol megfelelően';

  @override
  String staySame(String name) {
    return 'Maradás: $name';
  }

  @override
  String switchTo(String name) {
    return 'Váltás erre: $name';
  }

  @override
  String systemNamed(String addr) {
    return 'rendszer ($addr)';
  }

  @override
  String get noReplyFilter => 'nincs válasz (szűri az alagutat?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % elveszett';
  }

  @override
  String get cardSshAuth => 'Alapértelmezett SSH-hitelesítés';

  @override
  String get sshAuthNote =>
      'Azok a gazdagépek használják, amelyek „Alapértelmezett” beállításúak (az új gazdagépek választása).';

  @override
  String get cardApplication => 'Alkalmazás';

  @override
  String get launchAtLogin =>
      'Indítás bejelentkezéskor (rejtett ablak, az alagutak figyelnek)';

  @override
  String get stayMenuBar => 'Maradás a menüsorban az ablak bezárásakor';

  @override
  String get stayTray => 'Maradás az értesítési területen az ablak bezárásakor';

  @override
  String get autoReconnect =>
      'Automatikus újracsatlakozás, ha a munkamenet kapcsolat közben megszakad';

  @override
  String get notifyOnDrop =>
      'Értesítés, ha egy alagút vagy a munkamenet megszakad';

  @override
  String get cardAdvanced => 'Speciális';

  @override
  String get parallel => 'Párhuzamosan';

  @override
  String get maxRate => 'Max. kérés/s';

  @override
  String get closeAfter =>
      'Munkamenet bezárása ennyi után (perc kapcsolat nélkül)';

  @override
  String get verboseLog => 'Részletes napló';

  @override
  String get advancedNote =>
      'Másodpercenként 400 kérés felett a nyilvános feloldók korlátozzák a szerver címét. A kódolás azonnal érvénybe lép (a munkamenet újranyílik); a többi beállítás a következő munkamenettől.';

  @override
  String get resolverSystemName => 'Rendszer';

  @override
  String get copiedClipboard => 'Vágólapra másolva';

  @override
  String get resume => 'Folytatás';

  @override
  String get reconnectPersistTip =>
      'Újracsatlakozás és a munkamenet visszaszerzése';

  @override
  String get reconnectTip => 'Újracsatlakozás';

  @override
  String detachedTitle(String name) {
    return 'A(z) „$name” munkamenet leválasztva';
  }

  @override
  String detachedBody(String host) {
    return 'Tovább fut itt: $host, és ott folytatható, ahol abbahagyta.';
  }

  @override
  String get resumeSession => 'Munkamenet folytatása';

  @override
  String get statusConnectingDirect => 'közvetlen csatlakozás…';

  @override
  String get statusConnectingDns => 'csatlakozás a DNS-alagúton át…';

  @override
  String get statusViaDirect => 'közvetlen SSH, DNS nélkül';

  @override
  String get statusViaDns => 'a DNS-alagúton át';

  @override
  String statusFingerprint(String via) {
    return '$via · ujjlenyomat ellenőrizve';
  }

  @override
  String statusPersistent(String name) {
    return '„$name” tartós munkamenet';
  }

  @override
  String statusAnonCut(String time) {
    return 'a névtelen kapcsolat megszakad: $time';
  }

  @override
  String get statusEnded => 'a munkamenet véget ért';

  @override
  String statusDetached(String name) {
    return '„$name” munkamenet leválasztva';
  }

  @override
  String get statusOnServer => 'tovább fut a szerveren';

  @override
  String get statusFailed => 'a csatlakozás sikertelen';

  @override
  String get closeSshTip => 'SSH-munkamenet bezárása';

  @override
  String endSessionTitle(String name) {
    return 'Befejezi a(z) „$name” munkamenetet?';
  }

  @override
  String endSessionBody(String host) {
    return 'A munkamenetben a(z) $host gépen futó programok leállnak.';
  }

  @override
  String get endSessionNotConnected =>
      'A lap nincs csatlakoztatva: ehhez újra megnyílik egy kapcsolat (a jelszót vagy jelmondatot bekéri, ha nincs elmentve). Ha ez nem sikerül, a lap ettől még bezárul, és a munkamenet a szerveren maradhat.';

  @override
  String get endButton => 'Befejezés';

  @override
  String get detachButton => 'Leválasztás';

  @override
  String get detachTip =>
      'A lap megmarad; a munkamenet tovább fut a szerveren, és folytatható';

  @override
  String endTip(String name) {
    return 'Leállítja a(z) „$name” munkamenetet a szerveren, és bezárja a lapot';
  }

  @override
  String get allTerminals => 'Minden terminál';

  @override
  String newTerminalTo(String host) {
    return 'Új terminál ide: $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Kitöltendő az SSH-gazdagépeknél: $fields';
  }

  @override
  String get newTerminal => 'Új terminál';

  @override
  String hostIncomplete(String host) {
    return '$host (kiegészítendő)';
  }

  @override
  String get noHostMenu =>
      'Nincs gazdagép: adjon hozzá az „SSH-gazdagépek” lapon';

  @override
  String get noSession => 'Nincs megnyitott SSH-munkamenet';

  @override
  String get chooseHostDirect =>
      'Válasszon gazdagépet: közvetlen SSH-kapcsolat, DNS-alagút nélkül.';

  @override
  String get chooseHostDns =>
      'Válasszon gazdagépet: a kapcsolat a DNS-alagúton át megy.';

  @override
  String get manageHosts => 'Gazdagépek kezelése';

  @override
  String get prevTerminals => 'Előző terminálok';

  @override
  String get nextTerminals => 'Következő terminálok';

  @override
  String get toAdd => 'kiegészítendő';

  @override
  String sayDetachedHost(String name, String host) {
    return 'A(z) „$name” munkamenet leválasztva: tovább fut itt: $host, és folytatható (Folytatás gomb).';
  }

  @override
  String sayDetached(String name) {
    return 'A(z) „$name” munkamenet leválasztva: tovább fut a szerveren, és folytatható (Folytatás gomb).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Csatlakozás ide: $host:$port a DNS-alagúton át…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-munkamenet létrejött $seconds s alatt';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '„$name” tartós munkamenet ($tool): ha a kapcsolat megszakad, tovább fut a szerveren, és újracsatlakozáskor folytatódik.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. A(z) „$name” munkamenet tovább fut a szerveren: a Folytatás újranyitja ($seconds s-ra), a tokenje megszünteti a korlátot.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Szétkapcsolva. A(z) „$name” munkamenet tovább fut a szerveren, és folytatható (Folytatás gomb).';
  }

  @override
  String get sayConnectionLost => 'A kapcsolat megszakadt';

  @override
  String get sayEnded => 'A munkamenet véget ért.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. A korlátlan kapcsolatokhoz adja meg a tokenjét a Beállítások › VPN-over-DNS-fiók részben, és törölje a „Névtelen mód” jelölését.';
  }

  @override
  String sayFailed(String error) {
    return 'Sikertelen: $error';
  }

  @override
  String sayJump(String host) {
    return 'Ugrás ezen keresztül: $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Közvetlen csatlakozás ide: $host:$port (DNS-alagút nélkül)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'A kulcs nem található: $path';
  }

  @override
  String askPassword(String host) {
    return '$host jelszava';
  }

  @override
  String askPassphrase(String path) {
    return 'A(z) $path kulcs jelmondata';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'A(z) $path kulcs nem olvasható: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host kulcsa megváltozott!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Első csatlakozás ide: $host';
  }

  @override
  String get hostKeyChangedBody =>
      'A bemutatott kulcs eltér a mentettől. Ez lehet támadás (lehallgatás) vagy a szerver újratelepítése.';

  @override
  String get hostKeyFirstBody =>
      'Elfogadás előtt ellenőrizze a szerver kulcsának ujjlenyomatát:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Mentett: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Helyi átirányítás 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'A szerver elutasította a(z) $port. port távoli átirányítását';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Távoli átirányítás a szerver $listen. portjáról → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type átirányítás ($listen) nem lehetséges: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: feladva $tries kísérlet után. A(z) „$name” munkamenet tovább fut a szerveren, és folytatható (Folytatás gomb).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: újracsatlakozás $delay s múlva ($n. kísérlet / $total), a munkamenet tovább fut a szerveren, és folytatódik…';
  }

  @override
  String sayEnding(String name) {
    return 'A(z) „$name” munkamenet befejezése a szerveren…';
  }

  @override
  String sayEndingNew(String name) {
    return 'A(z) „$name” munkamenet befejezése a szerveren (új kapcsolat)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'A(z) „$name” munkamenet szerveren való befejezéséhez újra megnyílik egy kapcsolat.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'A(z) „$name” munkamenetet a(z) $host gépen nem sikerült befejezni ($error): a lap bezárult, de a munkamenet tovább futhat a szerveren (az ehhez a gazdagéphez való következő csatlakozáskor leválasztva jelenik meg újra).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Az újracsatlakozás megszakítva. A(z) „$name” munkamenet tovább fut a szerveren, és folytatható (Folytatás gomb).';
  }

  @override
  String sayResuming(String name) {
    return 'A(z) „$name” munkamenet folytatása…';
  }

  @override
  String get errTooManyJumps => 'túl sok ugrópont (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Névtelen módban a szerver minden kapcsolatot $seconds s-mal a megnyitása után megszakít';
  }

  @override
  String logServiceError(String error) {
    return 'Szolgáltatás: $error';
  }

  @override
  String logStarting(int n) {
    return 'Indítás: $n alagút induláskor';
  }

  @override
  String logCannotStart(String error) {
    return 'A szolgáltatás nem indítható: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Beállítások elutasítva: $error';
  }

  @override
  String get logDirectOn =>
      'Közvetlen SSH: az új SSH-kapcsolatok közvetlenül a gazdagépekhez mennek, DNS-alagút nélkül';

  @override
  String get logDirectOff =>
      'SSH a DNS-en át: az új SSH-kapcsolatok a DNS-alagúton át mennek';

  @override
  String get logTransportChanged =>
      'A feloldó vagy a kódolás megváltozott: a munkamenet újranyílik az új beállítással';

  @override
  String get errLocalPort => 'a helyi port nem nyitható meg';

  @override
  String logProbe(String encoding, String size) {
    return 'Vizsgálat: $encoding $size kiválasztva';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS-munkamenet megnyitása (feloldó: $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return '$id névtelen munkamenet megnyitva: csak ssh, $seconds s kapcsolatonként';
  }

  @override
  String logOpened(int id, String ports) {
    return '$id munkamenet megnyitva, engedélyezett portok: $ports';
  }

  @override
  String get logClosedForChange =>
      'A munkamenet a feloldó vagy a kódolás váltása miatt bezárult: újranyitás';

  @override
  String logSessionFailed(String reason) {
    return 'A munkamenet sikertelen: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Munkamenet bezárva: $reason';
  }

  @override
  String get logAnonEnded =>
      'A névtelen munkamenet véget ért: elérte a maximális időtartamot. Adja meg a tokenjét a Beállítások › VPN-over-DNS-fiók részben a korlátlan munkamenetekhez.';

  @override
  String get notifAnonEndedTitle => 'A névtelen munkamenet véget ért';

  @override
  String get notifAnonEndedBody =>
      'A névtelen munkamenet elérte a maximális időtartamot. A tokenjével (Beállítások › VPN-over-DNS-fiók) a munkameneteknek nincs korlátja.';

  @override
  String get notifDnsFailed => 'A DNS-kapcsolat nem hozható létre';

  @override
  String get notifDnsClosed => 'A DNS-munkamenet bezárult';

  @override
  String get logReconnecting => 'Automatikus újracsatlakozás…';

  @override
  String logServerMessage(String text) {
    return 'A szerver üzenete: $text';
  }

  @override
  String get notifServerMessage => 'A VPN-over-DNS szerver üzenete';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'A(z) „$name” alagút figyel itt: $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'A figyelés nem lehetséges itt: $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Az alagút nem érhető el';

  @override
  String logStream(int stream, String target) {
    return 'A(z) $stream adatfolyam csatlakozott ide: $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'A szerver elutasította a kapcsolatot ide: $target: $reason';
  }

  @override
  String get notifRefused => 'Kapcsolat elutasítva';

  @override
  String logServiceStopped(String error) {
    return 'A szolgáltatás leállt: $error';
  }

  @override
  String keyExists(String path) {
    return '$path már létezik: megtartva (nincs felülírva)';
  }

  @override
  String keygenFailed(String error) {
    return 'Az ssh-keygen sikertelen: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Kulcs létrehozva: $path';
  }

  @override
  String logTray(String error) {
    return 'A menüsor ikonja nem érhető el: $error';
  }

  @override
  String get trayConnectedAnon => '● Csatlakozva · névtelen';

  @override
  String trayConnectedSession(String id) {
    return '● Csatlakozva · munkamenet $id';
  }

  @override
  String get trayConnecting => '◌ Csatlakozás…';

  @override
  String get trayIdle => '○ Készenlét';

  @override
  String trayQuota(String used, String limit) {
    return 'Havi forgalom: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Nincs alagút';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Ablak megnyitása';

  @override
  String get trayQuit => 'VPN-over-DNS bezárása';

  @override
  String get storeWindows => 'Hitelesítőadat-kezelő';

  @override
  String get storeMac => 'Kulcslánc';

  @override
  String get storeOther => 'rendszerkulcstartó';

  @override
  String get persistToolsAuto => 'tmux, screen vagy zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
