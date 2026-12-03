// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get tabTerminal => 'Pääte';

  @override
  String get tabHosts => 'SSH-isännät';

  @override
  String get tabTunnels => 'Tunnelit';

  @override
  String get tabSettings => 'Asetukset';

  @override
  String get tabLog => 'Loki';

  @override
  String get quotaReached => 'kuukauden kiintiö täynnä';

  @override
  String get cancel => 'Peruuta';

  @override
  String get save => 'Tallenna';

  @override
  String get delete => 'Poista';

  @override
  String get edit => 'Muokkaa';

  @override
  String get paste => 'Liitä';

  @override
  String get copy => 'Kopioi';

  @override
  String get close => 'Sulje';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Hyväksy';

  @override
  String get refuse => 'Hylkää';

  @override
  String get replaceKey => 'Korvaa avain';

  @override
  String get none => 'Ei mitään';

  @override
  String get requiredField => 'Pakollinen';

  @override
  String get portRange => 'Portti väliltä 1–65535';

  @override
  String get add => '+ Lisää';

  @override
  String get forget => 'Unohda';

  @override
  String get port => 'Portti';

  @override
  String get legendDown => 'vastaanotto';

  @override
  String get legendUp => 'lähetys';

  @override
  String get stateConnected => 'Yhdistetty';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonyymi · $seconds s yhteyttä kohden';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonyymi · katkaisu $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'istunto $id · $duration';
  }

  @override
  String get stateConnecting => 'Yhdistetään…';

  @override
  String get stateProbing => 'resolverin tutkiminen';

  @override
  String get stateDirect => 'Suora SSH';

  @override
  String get stateDirectSub => 'ilman DNS-tunnelia · reititetty verkko';

  @override
  String get stateIdle => 'Lepotilassa';

  @override
  String get stateIdleSub => 'istunto avataan ensimmäisessä yhteydessä';

  @override
  String get connect => 'Yhdistä';

  @override
  String get disconnect => 'Katkaise yhteys';

  @override
  String get directTipIdle =>
      'Kun verkko on reititetty Internetiin: uudet SSH-päätteet yhdistävät isäntiin suoraan ilman DNS:ää (paljon nopeammin). Tunnelit-välilehden tunnelit kulkevat aina DNS:n kautta.';

  @override
  String get directTipBusy =>
      'Katkaise ensin DNS-istunto siirtyäksesi suoraan SSH:hon';

  @override
  String get directLabel => 'Suora SSH ilman DNS:ää (reititetty verkko)';

  @override
  String get windowMinute => 'Viimeinen minuutti';

  @override
  String get windowHour => 'Viimeinen tunti';

  @override
  String get windowDay => 'Viimeinen vuorokausi';

  @override
  String get windowAll => 'Käynnistyksestä lähtien';

  @override
  String get metricRtt => 'Edestakainen';

  @override
  String get metricLoss => 'Häviöt';

  @override
  String get metricQps => 'Kyselyä/s';

  @override
  String get metricInFlight => 'Matkalla';

  @override
  String get metricEncoding => 'Koodaus';

  @override
  String get metricResolver => 'Resolveri';

  @override
  String get systemLower => 'järjestelmä';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening kuuntelee · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yhteyttä',
      one: '$n yhteys',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Yksikään tunneli ei kuuntele';

  @override
  String get listeningLower => 'kuuntelee';

  @override
  String get quotaMonth => 'Kuukauden liikenne';

  @override
  String get quotaNote =>
      'vastaanotto + lähetys tunnelissa · nollataan kuun 1. päivänä';

  @override
  String get gaugeUnit => 'KBIT/S · VASTAANOTTO';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Nopeus: $down kbit/s vastaanotto, $up kbit/s lähetys';
  }

  @override
  String peakRate(String rate) {
    return 'huippu $rate kbit/s';
  }

  @override
  String get appStopped => 'sovellus oli pysäytetty';

  @override
  String bytesB(String v) {
    return '$v t';
  }

  @override
  String bytesK(String v) {
    return '$v kt';
  }

  @override
  String bytesM(String v) {
    return '$v Mt';
  }

  @override
  String bytesG(String v) {
    return '$v Gt';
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
  String get encTitle => 'DNS-vastausten koodaus';

  @override
  String get encIntro =>
      'Palvelimelta tulevat tiedot kulkevat DNS-vastauksissa. Koodaus määrää, missä muodossa. Joka yhteydellä sovellus kokeilee tehokkaimmasta sallivimpaan ja pitää ensimmäisen, jonka resolverisi päästää läpi muuttumattomana.';

  @override
  String get encRowRaw => 'raakatavut: nopein';

  @override
  String get encRowB64 =>
      'base64, jos resolveri turmelee tulostumattomat tavut';

  @override
  String get encRowAaaa => 'IPv6-osoitteet, jos TXT-vastauksia suodatetaan';

  @override
  String get encRowA => 'IPv4-osoitteet: toimii kaikkialla, hitain';

  @override
  String get encType => 'Tyyppi';

  @override
  String get encThroughputHead => 'Siirtonopeus. ';

  @override
  String get encThroughputBody =>
      'Sarakkeet kertovat hyötytiedon määrän vastausta kohden. Latausnopeus on suunnilleen verrannollinen niihin: samalla kyselymäärällä txt-raw on noin 4,5 kertaa nopeampi kuin a. Lähetyssuunta (128 tavua kyselyä kohden) ei riipu koodauksesta.';

  @override
  String get enc1232Head => '1232 tai 512. ';

  @override
  String get enc1232Body =>
      'Vastauksen koko, jonka reitti luoksesi päästää läpi: 1232 tavua EDNS:llä, muuten 512 (noin kolme kertaa pienempi nopeus).';

  @override
  String get encForceHead => 'Koodauksen pakottaminen ';

  @override
  String get encForceBody =>
      '(Asetukset › Lisäasetukset) on hyödyllistä vain, jos «auto» valitsee huonosti. Resolverille liian kunnianhimoinen koodaus aiheuttaa häviöitä tai ei yhteyttä lainkaan.';

  @override
  String get encNoSession =>
      'Ei avointa istuntoa: koodaus valitaan seuraavalla yhteydellä.';

  @override
  String get welcome => 'Tervetuloa VPN-over-DNS:ään';

  @override
  String get welcomeSub =>
      'TCP-yhteytesi kulkevat DNS:n kautta, vaikka muu on estetty.';

  @override
  String get cardAccount => 'Tililläni';

  @override
  String get cardAccountText =>
      'Kaikki sallitut porttisi, ilman aikarajaa. Luo tunnus portaalissa ja liitä se tähän.';

  @override
  String get cardAnon => 'Anonyymi kokeilu';

  @override
  String get cardAnonText =>
      'Ilman tiliä: vain ssh (portti 22), istunto katkaistaan 2 minuutin kuluttua.';

  @override
  String get apiToken => 'API-tunnus';

  @override
  String get noTokenYet =>
      'Eikö tunnusta vielä ole? Kirjaudu portaaliin https://www.vpnoverdns.com Googlella.';

  @override
  String get openPortal => 'Kirjaudu sisään tai luo tili';

  @override
  String get tokenRefusedTitle => 'Tunnus hylätty';

  @override
  String get tokenRefused =>
      'Tämä tunnus ei ole enää voimassa: se on poistettu, tai tilisi on poistettu. Luo portaalissa uusi tunnus ja tallenna se kohtaan Asetukset › VPN-over-DNS-tili, tai siirry anonyymiin tilaan.';

  @override
  String get anonInfo =>
      'Anonyymi kokeilu avaa 2 minuutin istunnon valitsemasi koneen porttiin 22. Ilmainen tili poistaa nämä rajoitukset.';

  @override
  String get pathTest => 'DNS-reitin testi';

  @override
  String get inProgress => 'käynnissä…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolveri $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'ei vastausta';

  @override
  String get testingText =>
      'Muutama kysely VPN-over-DNS-palvelimelle resolverisi kautta…';

  @override
  String get testOkText => 'Palvelin vastaa resolverisi kautta.';

  @override
  String get testFailText =>
      'Resolverisi ei välitä tunnelin kyselyjä: valitse toinen asetuksista.';

  @override
  String get continueButton => 'Jatka';

  @override
  String get tokenInvalid =>
      'Virheellinen tunnus: se alkaa merkeillä vod3_ ja tulee portaalista';

  @override
  String get permanentTunnels => 'Pysyvät tunnelit';

  @override
  String get tunnelsIntro =>
      '«Käynnistyksessä» olevat tunnelit alkavat kuunnella heti sovelluksen käynnistyessä. DNS-istunto avataan vasta ensimmäisessä paikallisessa yhteydessä ja suljetaan muutaman minuutin yhteydettömyyden jälkeen.';

  @override
  String get newTunnelButton => '+ Uusi tunneli';

  @override
  String get noTunnelExample =>
      'Ei tunneleita. Esimerkki: paikallinen portti 2222 kohteeseen mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: tilisi sallii vain portit $ports (porttia $port ei sallita). Portit määritetään portaalissa.';
  }

  @override
  String get colName => 'Nimi';

  @override
  String get colLocal => 'Paikallinen kuuntelu';

  @override
  String get colDest => 'Kohde';

  @override
  String get colAuto => 'Käynnistyksessä';

  @override
  String get colState => 'Tila';

  @override
  String get colTraffic => 'Liikenne';

  @override
  String get stoppedLower => 'pysäytetty';

  @override
  String get portBusy => 'paikallinen portti varattu';

  @override
  String get errorLower => 'virhe';

  @override
  String cutSuffix(String time) {
    return ' · katkaisu $time';
  }

  @override
  String get deleteTunnelTitle => 'Poistetaanko tunneli?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» ei enää kuuntele.';
  }

  @override
  String get newTunnelTitle => 'Uusi tunneli';

  @override
  String get editTunnelTitle => 'Muokkaa tunnelia';

  @override
  String get tunnelNameHint => 'Kodin SSH';

  @override
  String get bindAddress => 'Kuunteluosoite';

  @override
  String get localPort => 'Paikallinen portti';

  @override
  String get bindHelp =>
      '127.0.0.1: vain tämä kone; 0.0.0.0: koko paikallisverkko.';

  @override
  String get destination => 'Kohde (nimi tai osoite)';

  @override
  String get listenAtStart => 'Kuuntele sovelluksen käynnistyessä';

  @override
  String get nameDestRequired => 'Nimi ja kohde ovat pakollisia';

  @override
  String get portsBetween => 'Portit väliltä 1–65535';

  @override
  String get copyForSupport => 'Kopioi tukea varten';

  @override
  String get logCopied => 'Loki kopioitu';

  @override
  String get searchLabel => 'Hae';

  @override
  String get searchHint => 'nimi, osoite…';

  @override
  String get unnamed => '(nimetön)';

  @override
  String get unsavedChanges => 'Tallentamattomat muutokset';

  @override
  String get duplicateTip => 'Monista isäntä (nimen perään #1, #2…)';

  @override
  String get deleteHostTip => 'Poista isäntä';

  @override
  String get newHostButton => '+ Uusi isäntä';

  @override
  String importTip(String path) {
    return 'Tuo isännät tiedostosta $path';
  }

  @override
  String importButton(String path) {
    return 'Tuo $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Lisää isäntä tai tuo $path.';
  }

  @override
  String get hostBase => 'Isäntä';

  @override
  String get deleteHostTitle => 'Poistetaanko isäntä?';

  @override
  String deleteHostBody(String name) {
    return '«$name» ja sen tallennetut salaisuudet poistetaan.';
  }

  @override
  String importNotFound(String path) {
    return '$path puuttuu';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n isäntää tuotu tiedostosta $path',
      one: '$n isäntä tuotu tiedostosta $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Ei';

  @override
  String get persistAuto => 'Auto (tmux, muuten screen, muuten zellij)';

  @override
  String get persistTitle => 'Pysyvä istunto palvelimella';

  @override
  String get sessionName => 'Istunnon nimi';

  @override
  String get persistHelpOff =>
      'Pysyvässä istunnossa ohjelmasi jatkavat palvelimella yhteyden katketessa, ja istunnon voi jatkaa: sovellus yhdistää itse uudelleen ja löydät näyttösi ennallaan.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Jokaisella tämän isännän päätteellä on oma istuntonsa palvelimella: «$name-1», «$name-2»… (ensimmäinen vapaa numero), joka luodaan, jos sitä ei ole (käynnistyskomento ajetaan vain luotaessa). Yhteys katkeaa: automaattinen uudelleenyhdistys, enintään 8 yritystä 4 minuutin aikana. Suljettu pääte jättää istunnon palvelimelle: seuraava pääte löytää sen. ${autoNote}Poistuaksesi sulkematta istuntoa: irrota (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto valitsee ensimmäisen palvelimelle asennetun työkalun; jos mitään ei ole, tavallisen komentotulkin.';

  @override
  String fillIn(String fields) {
    return 'Täytettävä: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Täytettävä (tallennetut asetukset): $fields';
  }

  @override
  String get openSavedTip =>
      'Avaa päätteen tallennetuilla asetuksilla; muutoksesi pysyvät lomakkeessa';

  @override
  String get openWithoutSave => 'Avaa pääte tallentamatta';

  @override
  String get openTerminal => 'Avaa pääte';

  @override
  String get newHostTitle => 'Uusi isäntä';

  @override
  String get unsavedBanner => '● Tallentamattomat muutokset';

  @override
  String get cancelChangesTip =>
      'Peruuta muutokset: lomake palaa tallennettuihin asetuksiin';

  @override
  String fillBeforeSave(String fields) {
    return 'Täytettävä ennen tallennusta: $fields';
  }

  @override
  String get displayName => 'Näyttönimi';

  @override
  String get hostField => 'Isäntä (nimi tai IPv4-/IPv6-osoite)';

  @override
  String get userField => 'Käyttäjä';

  @override
  String get authTitle => 'Todennus';

  @override
  String get authInherit => 'Oletus';

  @override
  String get authKey => 'SSH-avain';

  @override
  String get authPassword => 'Salasana';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Hakemiston $dir avaimet';
  }

  @override
  String get privateKey => 'Yksityinen avain';

  @override
  String passphraseLabel(String store) {
    return 'Salalause (tallennetaan: $store; tyhjä: kysytään, jos avaimella on sellainen)';
  }

  @override
  String passwordLabel(String store) {
    return 'Salasana (tallennetaan: $store; tyhjä: kysytään joka yhteydellä)';
  }

  @override
  String get noPublicKey => 'vieressä ei ole julkista avainta (.pub)';

  @override
  String get copyPublicKey => 'Kopioi julkinen avain';

  @override
  String get publicKeyCopied => 'Julkinen avain kopioitu';

  @override
  String get generateKey => 'Luo uusi avain';

  @override
  String inheritText(String value) {
    return 'Oletustodennus, määritetty Asetuksissa: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'avain $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'hakemiston $dir vakioavaimet (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Kokeilee $path, sitten id_ecdsa ja id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Palvelimen sormenjälki:';

  @override
  String get fingerprintNone => 'tallennetaan ensimmäisellä yhteydellä';

  @override
  String fingerprintSeen(String date) {
    return '· nähty $date';
  }

  @override
  String get forwardsTitle =>
      'Tämän isännän edelleenohjaukset (SSH-istunnossa)';

  @override
  String get forwardsNone =>
      'Ei yhtään. Paikallinen (-L): tämän koneen portti palvelimelta nähtyyn osoitteeseen; etä (-R): palvelimen portti tähän koneeseen.';

  @override
  String get startupCommand => 'Käynnistyskomento';

  @override
  String get jumpHost => 'Hyppypalvelin (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekunteja, 0: ei mitään)';

  @override
  String get themeAndFont => 'Päätteen teema ja fontti';

  @override
  String get themeNight => 'Yö';

  @override
  String get themeLight => 'Vaalea';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size pistettä';
  }

  @override
  String get fwdLocal => 'Paikallinen -L';

  @override
  String get fwdRemote => 'Etä -R';

  @override
  String get portHint => 'portti';

  @override
  String get destHostHint => 'kohdeisäntä';

  @override
  String get hostOnlyProblem =>
      'Pelkkä isäntä: portti kirjoitetaan oikeanpuoleiseen kenttään';

  @override
  String get removeForward => 'Poista edelleenohjaus';

  @override
  String get missName => 'näyttönimi';

  @override
  String get missHost => 'isäntä';

  @override
  String get missPort => 'kelvollinen portti';

  @override
  String get missUser => 'käyttäjä';

  @override
  String get missKey => 'yksityinen avain';

  @override
  String get missForwards => 'edelleenohjaukset (portit 1–65535, kohdeisäntä)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-tili';

  @override
  String get apiTokenCreated => 'API-tunnus (luotu portaalissa)';

  @override
  String get saveToken => 'Tallenna tunnus';

  @override
  String allowedPorts(String ports) {
    return 'Sallitut portit: $ports';
  }

  @override
  String get anonymousMode => 'Anonyymi tila (vain ssh, 2 minuutin istunnot)';

  @override
  String get tokenRemoved => 'Tunnus poistettu';

  @override
  String tokenSaved(String store) {
    return 'Tunnus tallennettu: $store';
  }

  @override
  String get cardResolver => 'DNS-resolveri';

  @override
  String get resolverNote => 'Resolveri vaikuttaa nopeuteen eniten.';

  @override
  String get measuring => 'Mitataan…';

  @override
  String get measureAll => 'Mittaa kaikki';

  @override
  String get enterResolverIp => 'Kirjoita resolverin IP-osoite ja paina Enter';

  @override
  String get invalidIp => 'Virheellinen IP-osoite';

  @override
  String resolverUsed(String ip) {
    return 'Resolveri $ip käytössä';
  }

  @override
  String resolverSystem(String addr) {
    return 'Järjestelmä ($addr)';
  }

  @override
  String get notFoundLower => 'ei löydy';

  @override
  String get resolverCustom => 'Mukautettu';

  @override
  String get customHint => 'resolverin IP-osoite, sitten Enter';

  @override
  String get fasterResolver => 'Nopeampi resolveri';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best vastaa keskimäärin $ms ms:ssa.\nKäyttämäsi $current $status.\n\nMuutos avaa käynnissä olevan istunnon uudelleen.';
  }

  @override
  String get notMeasured => 'ei ole mitattu';

  @override
  String answersIn(int ms) {
    return 'vastaa $ms ms:ssa';
  }

  @override
  String get answersBadly => 'ei vastaa oikein';

  @override
  String staySame(String name) {
    return 'Pysy: $name';
  }

  @override
  String switchTo(String name) {
    return 'Vaihda: $name';
  }

  @override
  String systemNamed(String addr) {
    return 'järjestelmä ($addr)';
  }

  @override
  String get noReplyFilter => 'ei vastausta (suodattaako tunnelin?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % hävinnyt';
  }

  @override
  String get cardSshAuth => 'SSH:n oletustodennus';

  @override
  String get sshAuthNote =>
      'Käytetään isännille, jotka on asetettu arvoon «Oletus» (uusien isäntien valinta).';

  @override
  String get cardApplication => 'Sovellus';

  @override
  String get launchAtLogin =>
      'Käynnistä kirjautumisen yhteydessä (ikkuna piilossa, tunnelit kuuntelevat)';

  @override
  String get stayMenuBar => 'Pysy valikkorivillä, kun ikkuna suljetaan';

  @override
  String get stayTray => 'Pysy ilmoitusalueella, kun ikkuna suljetaan';

  @override
  String get autoReconnect =>
      'Automaattinen uudelleenyhdistys, jos istunto katkeaa yhteyden aikana';

  @override
  String get notifyOnDrop => 'Ilmoitus, kun tunneli tai istunto katkeaa';

  @override
  String get cardAdvanced => 'Lisäasetukset';

  @override
  String get parallel => 'Rinnakkain';

  @override
  String get maxRate => 'Kyselyä/s enintään';

  @override
  String get closeAfter => 'Sulje istunto, kun (min ilman yhteyttä)';

  @override
  String get verboseLog => 'Yksityiskohtainen loki';

  @override
  String get advancedNote =>
      'Yli 400 kyselyn sekunnissa julkiset resolverit rajoittavat palvelimen osoitetta. Koodaus tulee voimaan heti (istunto avataan uudelleen); muut asetukset seuraavassa istunnossa.';

  @override
  String get resolverSystemName => 'Järjestelmä';

  @override
  String get copiedClipboard => 'Kopioitu leikepöydälle';

  @override
  String get resume => 'Jatka';

  @override
  String get reconnectPersistTip => 'Yhdistä uudelleen ja palaa istuntoon';

  @override
  String get reconnectTip => 'Yhdistä uudelleen';

  @override
  String detachedTitle(String name) {
    return 'Istunto «$name» irrotettu';
  }

  @override
  String detachedBody(String host) {
    return 'Se jatkaa isännällä $host, ja sen voi jatkaa siitä, mihin jäit.';
  }

  @override
  String get resumeSession => 'Jatka istuntoa';

  @override
  String get statusConnectingDirect => 'suora yhteys…';

  @override
  String get statusConnectingDns => 'yhdistetään DNS-tunnelin kautta…';

  @override
  String get statusViaDirect => 'Suora SSH ilman DNS:ää';

  @override
  String get statusViaDns => 'DNS-tunnelin kautta';

  @override
  String statusFingerprint(String via) {
    return '$via · sormenjälki tarkistettu';
  }

  @override
  String statusPersistent(String name) {
    return 'pysyvä istunto «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonyymi yhteys katkeaa $time kuluttua';
  }

  @override
  String get statusEnded => 'istunto päättynyt';

  @override
  String statusDetached(String name) {
    return 'istunto «$name» irrotettu';
  }

  @override
  String get statusOnServer => 'se jatkaa palvelimella';

  @override
  String get statusFailed => 'yhteys epäonnistui';

  @override
  String get closeSshTip => 'Sulje SSH-istunto';

  @override
  String endSessionTitle(String name) {
    return 'Päätetäänkö istunto «$name»?';
  }

  @override
  String endSessionBody(String host) {
    return 'Tässä istunnossa isännällä $host käynnissä olevat ohjelmat pysäytetään.';
  }

  @override
  String get endSessionNotConnected =>
      'Välilehti ei ole yhdistetty: sitä varten avataan uusi yhteys (salasana tai salalause kysytään, jos niitä ei ole tallennettu). Jos se epäonnistuu, välilehti suljetaan silti ja istunto voi jäädä palvelimelle.';

  @override
  String get endButton => 'Päätä';

  @override
  String get detachButton => 'Irrota';

  @override
  String get detachTip =>
      'Välilehti säilyy; istunto jatkaa palvelimella ja sen voi jatkaa myöhemmin';

  @override
  String endTip(String name) {
    return 'Pysäyttää istunnon «$name» palvelimella ja sulkee välilehden';
  }

  @override
  String get allTerminals => 'Kaikki päätteet';

  @override
  String newTerminalTo(String host) {
    return 'Uusi pääte isännälle $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Täytettävä SSH-isännissä: $fields';
  }

  @override
  String get newTerminal => 'Uusi pääte';

  @override
  String hostIncomplete(String host) {
    return '$host (täydennettävä)';
  }

  @override
  String get noHostMenu => 'Ei isäntiä: lisää niitä kohdassa «SSH-isännät»';

  @override
  String get noSession => 'Ei avointa SSH-istuntoa';

  @override
  String get chooseHostDirect =>
      'Valitse isäntä: suora SSH-yhteys ilman DNS-tunnelia.';

  @override
  String get chooseHostDns =>
      'Valitse isäntä: yhteys kulkee DNS-tunnelin kautta.';

  @override
  String get manageHosts => 'Hallitse isäntiä';

  @override
  String get prevTerminals => 'Edelliset päätteet';

  @override
  String get nextTerminals => 'Seuraavat päätteet';

  @override
  String get toAdd => 'täydennettävä';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Istunto «$name» irrotettu: se jatkaa isännällä $host ja sen voi jatkaa (Jatka-painike).';
  }

  @override
  String sayDetached(String name) {
    return 'Istunto «$name» irrotettu: se jatkaa palvelimella ja sen voi jatkaa (Jatka-painike).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Yhdistetään kohteeseen $host:$port DNS-tunnelin kautta…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-istunto muodostettu $seconds s:ssa';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Pysyvä istunto «$name» ($tool): jos yhteys katkeaa, se jatkaa palvelimella ja jatkuu uudelleenyhdistettäessä.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Istunto «$name» jatkaa palvelimella: Jatka avaa sen uudelleen ($seconds s ajaksi), tunnuksesi poistaa rajoituksen.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Yhteys katkaistu. Istunto «$name» jatkaa palvelimella ja sen voi jatkaa (Jatka-painike).';
  }

  @override
  String get sayConnectionLost => 'Yhteys katkesi';

  @override
  String get sayEnded => 'Istunto päättynyt.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Rajoittamattomia yhteyksiä varten anna tunnuksesi kohdassa Asetukset › VPN-over-DNS-tili ja poista valinta «Anonyymi tila».';
  }

  @override
  String sayFailed(String error) {
    return 'Epäonnistui: $error';
  }

  @override
  String sayJump(String host) {
    return 'Hyppy isännän $host kautta…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Suora yhteys kohteeseen $host:$port (ilman DNS-tunnelia)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Avainta ei löydy: $path';
  }

  @override
  String askPassword(String host) {
    return 'Isännän $host salasana';
  }

  @override
  String askPassphrase(String path) {
    return 'Avaimen $path salalause';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Avain $path ei ole luettavissa: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Isännän $host avain on muuttunut!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Ensimmäinen yhteys isäntään $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Esitetty avain poikkeaa tallennetusta. Se voi olla hyökkäys (salakuuntelu) tai palvelimen uudelleenasennus.';

  @override
  String get hostKeyFirstBody =>
      'Tarkista palvelimen avaimen sormenjälki ennen hyväksymistä:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Tallennettu: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Paikallinen edelleenohjaus 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Palvelin hylkäsi portin $port etäedelleenohjauksen';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Etäedelleenohjaus palvelimen portista $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Edelleenohjaus $type $listen epäonnistui: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: luovutetaan $tries yrityksen jälkeen. Istunto «$name» jatkaa palvelimella ja sen voi jatkaa (Jatka-painike).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: uudelleenyhdistys $delay s kuluttua (yritys $n/$total), istunto jatkaa palvelimella ja jatkuu…';
  }

  @override
  String sayEnding(String name) {
    return 'Päätetään istuntoa «$name» palvelimella…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Päätetään istuntoa «$name» palvelimella (uusi yhteys)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Istunnon «$name» päättämiseksi palvelimella avataan yhteys uudelleen.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Istuntoa «$name» isännällä $host ei voitu päättää ($error): välilehti on suljettu, mutta istunto voi jatkua palvelimella (se ilmestyy uudelleen irrotettuna seuraavalla yhteydellä tähän isäntään).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Uudelleenyhdistys peruttu. Istunto «$name» jatkaa palvelimella ja sen voi jatkaa (Jatka-painike).';
  }

  @override
  String sayResuming(String name) {
    return 'Jatketaan istuntoa «$name»…';
  }

  @override
  String get errTooManyJumps => 'liian monta hyppyä (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Anonyymissä tilassa palvelin katkaisee jokaisen yhteyden $seconds s sen avaamisen jälkeen';
  }

  @override
  String logServiceError(String error) {
    return 'Palvelu: $error';
  }

  @override
  String logStarting(int n) {
    return 'Käynnistys: $n tunneli(a) käynnistyksessä';
  }

  @override
  String logCannotStart(String error) {
    return 'Palvelua ei voi käynnistää: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Asetukset hylätty: $error';
  }

  @override
  String get logDirectOn =>
      'Suora SSH: uudet SSH-yhteydet menevät suoraan isäntiin ilman DNS-tunnelia';

  @override
  String get logDirectOff =>
      'SSH DNS:n kautta: uudet SSH-yhteydet kulkevat DNS-tunnelin kautta';

  @override
  String get logTransportChanged =>
      'Resolveri tai koodaus muuttunut: istunto avataan uudelleen uudella asetuksella';

  @override
  String get errLocalPort => 'paikallista porttia ei voitu avata';

  @override
  String logProbe(String encoding, String size) {
    return 'Tutkiminen: $encoding $size valittu';
  }

  @override
  String logOpening(String resolver) {
    return 'Avataan DNS-istuntoa (resolveri $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonyymi istunto $id avattu: vain ssh, $seconds s yhteyttä kohden';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Istunto $id avattu, sallitut portit: $ports';
  }

  @override
  String get logClosedForChange =>
      'Istunto suljettu resolverin tai koodauksen vaihtamiseksi: avataan uudelleen';

  @override
  String logSessionFailed(String reason) {
    return 'Istunto epäonnistui: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Istunto suljettu: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonyymi istunto päättyi: enimmäiskesto saavutettu. Anna tunnuksesi kohdassa Asetukset › VPN-over-DNS-tili rajoittamattomia istuntoja varten.';

  @override
  String get notifAnonEndedTitle => 'Anonyymi istunto päättyi';

  @override
  String get notifAnonEndedBody =>
      'Anonyymin istunnon enimmäiskesto saavutettu. Tunnuksellasi (Asetukset › VPN-over-DNS-tili) istunnoilla ei ole rajaa.';

  @override
  String get notifDnsFailed => 'DNS-yhteys ei onnistu';

  @override
  String get notifDnsClosed => 'DNS-istunto suljettu';

  @override
  String get logReconnecting => 'Automaattinen uudelleenyhdistys…';

  @override
  String logServerMessage(String text) {
    return 'Palvelimen viesti: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS-palvelimen viesti';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunneli «$name» kuuntelee osoitteessa $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Kuuntelu ei onnistu osoitteessa $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunneli ei ole käytettävissä';

  @override
  String logStream(int stream, String target) {
    return 'Virta $stream yhdistetty kohteeseen $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Palvelin hylkäsi yhteyden kohteeseen $target: $reason';
  }

  @override
  String get notifRefused => 'Yhteys hylätty';

  @override
  String logServiceStopped(String error) {
    return 'Palvelu pysäytetty: $error';
  }

  @override
  String keyExists(String path) {
    return '$path on jo olemassa: säilytetty (ei ylikirjoitettu)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen epäonnistui: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Avain luotu: $path';
  }

  @override
  String logTray(String error) {
    return 'Valikkorivin kuvake ei ole käytettävissä: $error';
  }

  @override
  String get trayConnectedAnon => '● Yhdistetty · anonyymi';

  @override
  String trayConnectedSession(String id) {
    return '● Yhdistetty · istunto $id';
  }

  @override
  String get trayConnecting => '◌ Yhdistetään…';

  @override
  String get trayIdle => '○ Lepotilassa';

  @override
  String trayQuota(String used, String limit) {
    return 'Kuukauden liikenne: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ei tunneleita';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Avaa ikkuna';

  @override
  String get trayQuit => 'Lopeta VPN-over-DNS';

  @override
  String get storeWindows => 'Tunnistetietojen hallinta';

  @override
  String get storeMac => 'Avainnippu';

  @override
  String get storeOther => 'järjestelmän avainnippu';

  @override
  String get persistToolsAuto => 'tmux, screen tai zellij';

  @override
  String get shortcutCopy => 'Ctrl+Vaihto+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Vaihto+V · Vaihto+Insert';
}
