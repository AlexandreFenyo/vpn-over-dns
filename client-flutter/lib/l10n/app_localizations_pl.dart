// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hosty SSH';

  @override
  String get tabTunnels => 'Tunele';

  @override
  String get tabSettings => 'Ustawienia';

  @override
  String get tabLog => 'Dziennik';

  @override
  String get quotaReached => 'limit miesięczny wyczerpany';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get delete => 'Usuń';

  @override
  String get edit => 'Edytuj';

  @override
  String get paste => 'Wklej';

  @override
  String get copy => 'Kopiuj';

  @override
  String get close => 'Zamknij';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Akceptuj';

  @override
  String get refuse => 'Odrzuć';

  @override
  String get replaceKey => 'Zastąp klucz';

  @override
  String get none => 'Brak';

  @override
  String get requiredField => 'Wymagane';

  @override
  String get portRange => 'Port od 1 do 65535';

  @override
  String get add => '+ Dodaj';

  @override
  String get forget => 'Zapomnij';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'odbiór';

  @override
  String get legendUp => 'wysyłanie';

  @override
  String get stateConnected => 'Połączono';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonimowo · $seconds s na połączenie';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonimowo · odcięcie $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesja $id · $duration';
  }

  @override
  String get stateConnecting => 'Łączenie…';

  @override
  String get stateProbing => 'badanie resolvera';

  @override
  String get stateDirect => 'Bezpośrednie SSH';

  @override
  String get stateDirectSub => 'bez tunelu DNS · sieć z routingiem';

  @override
  String get stateIdle => 'W gotowości';

  @override
  String get stateIdleSub => 'sesja otwierana przy pierwszym połączeniu';

  @override
  String get connect => 'Połącz';

  @override
  String get disconnect => 'Rozłącz';

  @override
  String get directTipIdle =>
      'Gdy sieć ma routing do Internetu: nowe terminale SSH łączą się bezpośrednio z hostami, z pominięciem DNS (znacznie szybciej). Tunele z karty Tunele zawsze korzystają z DNS.';

  @override
  String get directTipBusy =>
      'Najpierw rozłącz sesję DNS, aby przejść na bezpośrednie SSH';

  @override
  String get directLabel => 'Bezpośrednie SSH, bez DNS (sieć z routingiem)';

  @override
  String get windowMinute => 'Ostatnia minuta';

  @override
  String get windowHour => 'Ostatnia godzina';

  @override
  String get windowDay => 'Ostatnia doba';

  @override
  String get windowAll => 'Od uruchomienia';

  @override
  String get metricRtt => 'Czas odpowiedzi';

  @override
  String get metricLoss => 'Straty';

  @override
  String get metricQps => 'Zapytania/s';

  @override
  String get metricInFlight => 'W locie';

  @override
  String get metricEncoding => 'Kodowanie';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening nasłuchuje · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n połączenia',
      many: '$n połączeń',
      few: '$n połączenia',
      one: '$n połączenie',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Brak nasłuchujących tuneli';

  @override
  String get listeningLower => 'nasłuchuje';

  @override
  String get quotaMonth => 'Transfer w tym miesiącu';

  @override
  String get quotaNote =>
      'odbiór + wysyłanie w tunelu · zerowanie 1. dnia miesiąca';

  @override
  String get gaugeUnit => 'KBIT/S · ODBIÓR';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Przepustowość: $down kbit/s odbioru, $up kbit/s wysyłania';
  }

  @override
  String peakRate(String rate) {
    return 'szczyt $rate kbit/s';
  }

  @override
  String get appStopped => 'aplikacja zatrzymana';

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
    return '$h godz. $m min';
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
  String get encTitle => 'Kodowanie odpowiedzi DNS';

  @override
  String get encIntro =>
      'Dane przychodzące z serwera podróżują w odpowiedziach DNS. Kodowanie określa ich postać. Przy każdym połączeniu aplikacja próbuje od najwydajniejszego do najbardziej tolerancyjnego i zachowuje pierwsze, które Twój resolver przepuszcza bez zmian.';

  @override
  String get encRowRaw => 'surowe bajty: najszybsze';

  @override
  String get encRowB64 => 'base64, jeśli resolver psuje bajty niedrukowalne';

  @override
  String get encRowAaaa => 'adresy IPv6, jeśli odpowiedzi TXT są filtrowane';

  @override
  String get encRowA => 'adresy IPv4: działa wszędzie, najwolniejsze';

  @override
  String get encType => 'Typ';

  @override
  String get encThroughputHead => 'Przepustowość. ';

  @override
  String get encThroughputBody =>
      'Kolumny podają dane użytkowe w jednej odpowiedzi. Przepustowość pobierania jest do nich mniej więcej proporcjonalna: przy tej samej liczbie zapytań txt-raw jest około 4,5 raza szybszy niż a. Kierunek wysyłania (128 bajtów na zapytanie) nie zależy od kodowania.';

  @override
  String get enc1232Head => '1232 lub 512. ';

  @override
  String get enc1232Body =>
      'Rozmiar odpowiedzi, który przepuszcza trasa do Ciebie: 1232 bajty z EDNS, w przeciwnym razie 512 (około trzy razy mniejsza przepustowość).';

  @override
  String get encForceHead => 'Wymuszenie kodowania ';

  @override
  String get encForceBody =>
      '(Ustawienia › Zaawansowane) ma sens tylko wtedy, gdy „auto” wybiera źle. Kodowanie zbyt ambitne dla resolvera powoduje straty albo brak połączenia.';

  @override
  String get encNoSession =>
      'Brak otwartej sesji: kodowanie zostanie wybrane przy następnym połączeniu.';

  @override
  String get welcome => 'Witamy w VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Twoje połączenia TCP przechodzą przez DNS tam, gdzie reszta jest zablokowana.';

  @override
  String get cardAccount => 'Z moim kontem';

  @override
  String get cardAccountText =>
      'Wszystkie Twoje dozwolone porty, bez limitu czasu. Utwórz token w portalu i wklej go tutaj.';

  @override
  String get cardAnon => 'Próba anonimowa';

  @override
  String get cardAnonText =>
      'Bez konta: tylko ssh (port 22), sesja przerywana po 2 minutach.';

  @override
  String get apiToken => 'Token API';

  @override
  String get noTokenYet =>
      'Nie masz jeszcze tokena? Zaloguj się do portalu https://www.vpnoverdns.com przez Google.';

  @override
  String get openPortal => 'Zaloguj się lub utwórz konto';

  @override
  String get tokenRefusedTitle => 'Token odrzucony';

  @override
  String get tokenRefused =>
      'Ten token nie jest już ważny: został usunięty lub usunięto Twoje konto. Utwórz nowy token w portalu i zapisz go w Ustawienia › Konto VPN-over-DNS albo przejdź do trybu anonimowego.';

  @override
  String get anonInfo =>
      'Próba anonimowa otwiera 2-minutową sesję do portu 22 wybranej maszyny. Bezpłatne konto znosi te ograniczenia.';

  @override
  String get pathTest => 'Test ścieżki DNS';

  @override
  String get inProgress => 'w toku…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'brak odpowiedzi';

  @override
  String get testingText =>
      'Kilka zapytań do serwera VPN-over-DNS przez Twój resolver…';

  @override
  String get testOkText => 'Serwer odpowiada przez Twój resolver.';

  @override
  String get testFailText =>
      'Twój resolver nie przekazuje zapytań tunelu: wybierz inny w ustawieniach.';

  @override
  String get continueButton => 'Dalej';

  @override
  String get tokenInvalid =>
      'Nieprawidłowy token: zaczyna się od vod3_ i pochodzi z portalu';

  @override
  String get permanentTunnels => 'Tunele stałe';

  @override
  String get tunnelsIntro =>
      'Tunele „przy uruchomieniu” nasłuchują od startu aplikacji. Sesja DNS jest otwierana dopiero przy pierwszym połączeniu lokalnym, a po kilku minutach bez połączeń zamykana.';

  @override
  String get newTunnelButton => '+ Nowy tunel';

  @override
  String get noTunnelExample =>
      'Brak tuneli. Przykład: port lokalny 2222 do mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name”: Twoje konto zezwala tylko na porty $ports (port $port zostanie odrzucony). Porty ustawia się w portalu.';
  }

  @override
  String get colName => 'Nazwa';

  @override
  String get colLocal => 'Nasłuch lokalny';

  @override
  String get colDest => 'Cel';

  @override
  String get colAuto => 'Przy uruchomieniu';

  @override
  String get colState => 'Stan';

  @override
  String get colTraffic => 'Ruch';

  @override
  String get stoppedLower => 'zatrzymany';

  @override
  String get portBusy => 'port lokalny zajęty';

  @override
  String get errorLower => 'błąd';

  @override
  String cutSuffix(String time) {
    return ' · odcięcie $time';
  }

  @override
  String get deleteTunnelTitle => 'Usunąć tunel?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name” przestanie nasłuchiwać.';
  }

  @override
  String get newTunnelTitle => 'Nowy tunel';

  @override
  String get editTunnelTitle => 'Edycja tunelu';

  @override
  String get tunnelNameHint => 'SSH w domu';

  @override
  String get bindAddress => 'Adres nasłuchu';

  @override
  String get localPort => 'Port lokalny';

  @override
  String get bindHelp =>
      '127.0.0.1: tylko ta maszyna; 0.0.0.0: cała sieć lokalna.';

  @override
  String get destination => 'Cel (nazwa lub adres)';

  @override
  String get listenAtStart => 'Nasłuchuj przy uruchomieniu aplikacji';

  @override
  String get nameDestRequired => 'Nazwa i cel są wymagane';

  @override
  String get portsBetween => 'Porty od 1 do 65535';

  @override
  String get copyForSupport => 'Kopiuj dla pomocy technicznej';

  @override
  String get logCopied => 'Dziennik skopiowany';

  @override
  String get searchLabel => 'Szukaj';

  @override
  String get searchHint => 'nazwa, adres…';

  @override
  String get unnamed => '(bez nazwy)';

  @override
  String get unsavedChanges => 'Niezapisane zmiany';

  @override
  String get duplicateTip => 'Duplikuj hosta (nazwa z dopiskiem #1, #2…)';

  @override
  String get deleteHostTip => 'Usuń hosta';

  @override
  String get newHostButton => '+ Nowy host';

  @override
  String importTip(String path) {
    return 'Importuje hosty z $path';
  }

  @override
  String importButton(String path) {
    return 'Importuj $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Dodaj hosta albo zaimportuj swój $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Usunąć hosta?';

  @override
  String deleteHostBody(String name) {
    return '„$name” i jego zapisane sekrety zostaną usunięte.';
  }

  @override
  String importNotFound(String path) {
    return 'Nie znaleziono $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zaimportowano $n hosta z $path',
      many: 'Zaimportowano $n hostów z $path',
      few: 'Zaimportowano $n hosty z $path',
      one: 'Zaimportowano $n host z $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nie';

  @override
  String get persistAuto =>
      'Auto (tmux, w przeciwnym razie screen, w przeciwnym razie zellij)';

  @override
  String get persistTitle => 'Sesja trwała na serwerze';

  @override
  String get sessionName => 'Nazwa sesji';

  @override
  String get persistHelpOff =>
      'Przy sesji trwałej Twoje programy działają dalej na serwerze po utracie połączenia, a sesję można wznowić: aplikacja łączy się ponownie sama i odzyskujesz swój ekran.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Każdy terminal do tego hosta ma własną sesję na serwerze: „$name-1”, „$name-2”… (pierwszy wolny numer), tworzoną, jeśli nie istnieje (polecenie startowe jest uruchamiane tylko przy jej utworzeniu). Po utracie połączenia następuje automatyczne ponowne łączenie, do 8 prób w ciągu 4 minut. Zamknięty terminal zostawia swoją sesję na serwerze: następny terminal ją odnajdzie. ${autoNote}Aby wyjść bez zamykania sesji: odłącz (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto wybiera pierwsze narzędzie zainstalowane na serwerze; jeśli nie ma żadnego, zwykłą powłokę.';

  @override
  String fillIn(String fields) {
    return 'Do uzupełnienia: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Do uzupełnienia (zapisane ustawienia): $fields';
  }

  @override
  String get openSavedTip =>
      'Otwiera terminal z zapisanymi ustawieniami; Twoje zmiany pozostają w formularzu';

  @override
  String get openWithoutSave => 'Otwórz terminal bez zapisywania';

  @override
  String get openTerminal => 'Otwórz terminal';

  @override
  String get newHostTitle => 'Nowy host';

  @override
  String get unsavedBanner => '● Niezapisane zmiany';

  @override
  String get cancelChangesTip =>
      'Anuluj zmiany: formularz wraca do zapisanych ustawień';

  @override
  String fillBeforeSave(String fields) {
    return 'Do uzupełnienia przed zapisem: $fields';
  }

  @override
  String get displayName => 'Wyświetlana nazwa';

  @override
  String get hostField => 'Host (nazwa lub adres IPv4 / IPv6)';

  @override
  String get userField => 'Użytkownik';

  @override
  String get authTitle => 'Uwierzytelnianie';

  @override
  String get authInherit => 'Domyślne';

  @override
  String get authKey => 'Klucz SSH';

  @override
  String get authPassword => 'Hasło';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Klucze z $dir';
  }

  @override
  String get privateKey => 'Klucz prywatny';

  @override
  String passphraseLabel(String store) {
    return 'Hasło klucza (przechowywane w: $store; puste: pytamy, jeśli klucz je ma)';
  }

  @override
  String passwordLabel(String store) {
    return 'Hasło (przechowywane w: $store; puste: pytamy przy każdym połączeniu)';
  }

  @override
  String get noPublicKey => 'brak klucza publicznego (.pub) obok';

  @override
  String get copyPublicKey => 'Kopiuj klucz publiczny';

  @override
  String get publicKeyCopied => 'Klucz publiczny skopiowany';

  @override
  String get generateKey => 'Wygeneruj nowy klucz';

  @override
  String inheritText(String value) {
    return 'Uwierzytelnianie domyślne, ustawione w Ustawieniach: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'klucz $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'klucze standardowe z $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Próbuje $path, potem id_ecdsa i id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Odcisk palca serwera:';

  @override
  String get fingerprintNone => 'zapisywany przy pierwszym połączeniu';

  @override
  String fingerprintSeen(String date) {
    return '· widziany $date';
  }

  @override
  String get forwardsTitle => 'Przekierowania tego hosta (w sesji SSH)';

  @override
  String get forwardsNone =>
      'Brak. Lokalne (-L): port tej maszyny do adresu widzianego z serwera; zdalne (-R): port serwera do tej maszyny.';

  @override
  String get startupCommand => 'Polecenie startowe';

  @override
  String get jumpHost => 'Host pośredni (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (sekundy, 0: brak)';

  @override
  String get themeAndFont => 'Motyw i czcionka terminala';

  @override
  String get themeNight => 'Noc';

  @override
  String get themeLight => 'Jasny';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size pkt';
  }

  @override
  String get fwdLocal => 'Lokalne -L';

  @override
  String get fwdRemote => 'Zdalne -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'host docelowy';

  @override
  String get hostOnlyProblem => 'Tylko host: port wpisz w polu po prawej';

  @override
  String get removeForward => 'Usuń przekierowanie';

  @override
  String get missName => 'wyświetlana nazwa';

  @override
  String get missHost => 'host';

  @override
  String get missPort => 'prawidłowy port';

  @override
  String get missUser => 'użytkownik';

  @override
  String get missKey => 'klucz prywatny';

  @override
  String get missForwards =>
      'przekierowania (porty od 1 do 65535, host docelowy)';

  @override
  String get cardAccountTitle => 'Konto VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token API (utworzony w portalu)';

  @override
  String get saveToken => 'Zapisz token';

  @override
  String allowedPorts(String ports) {
    return 'Dozwolone porty: $ports';
  }

  @override
  String get anonymousMode => 'Tryb anonimowy (tylko ssh, sesje 2-minutowe)';

  @override
  String get tokenRemoved => 'Token usunięty';

  @override
  String tokenSaved(String store) {
    return 'Token zapisany w: $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'Resolver ma największy wpływ na przepustowość.';

  @override
  String get measuring => 'Pomiar…';

  @override
  String get measureAll => 'Zmierz wszystkie';

  @override
  String get enterResolverIp => 'Wpisz adres IP resolvera, a następnie Enter';

  @override
  String get invalidIp => 'Nieprawidłowy adres IP';

  @override
  String resolverUsed(String ip) {
    return 'Używany resolver $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'nie znaleziono';

  @override
  String get resolverCustom => 'Własny';

  @override
  String get customHint => 'adres IP resolvera, potem Enter';

  @override
  String get fasterResolver => 'Szybszy resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best odpowiada średnio w $ms ms.\nResolver, którego używasz, $current, $status.\n\nZmiana ponownie otwiera bieżącą sesję.';
  }

  @override
  String get notMeasured => 'nie został zmierzony';

  @override
  String answersIn(int ms) {
    return 'odpowiada w $ms ms';
  }

  @override
  String get answersBadly => 'nie odpowiada poprawnie';

  @override
  String staySame(String name) {
    return 'Zostań przy $name';
  }

  @override
  String switchTo(String name) {
    return 'Przełącz na $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'brak odpowiedzi (tunel filtrowany?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % utraconych';
  }

  @override
  String get cardSshAuth => 'Domyślne uwierzytelnianie SSH';

  @override
  String get sshAuthNote =>
      'Używane przez hosty ustawione na „Domyślne” (wybór nowych hostów).';

  @override
  String get cardApplication => 'Aplikacja';

  @override
  String get launchAtLogin =>
      'Uruchamiaj przy logowaniu (okno ukryte, tunele nasłuchują)';

  @override
  String get stayMenuBar => 'Pozostań na pasku menu po zamknięciu okna';

  @override
  String get stayTray => 'Pozostań w obszarze powiadomień po zamknięciu okna';

  @override
  String get autoReconnect =>
      'Automatyczne ponowne łączenie, gdy sesja padnie w trakcie połączenia';

  @override
  String get notifyOnDrop =>
      'Powiadomienie, gdy tunel lub sesja przestanie działać';

  @override
  String get cardAdvanced => 'Zaawansowane';

  @override
  String get parallel => 'Równolegle';

  @override
  String get maxRate => 'Maks. zapytań/s';

  @override
  String get closeAfter => 'Zamknij sesję po (min bez połączenia)';

  @override
  String get verboseLog => 'Szczegółowy dziennik';

  @override
  String get advancedNote =>
      'Powyżej 400 zapytań na sekundę publiczne resolvery dławią adres serwera. Kodowanie działa od razu (sesja jest otwierana ponownie); pozostałe ustawienia przy następnej sesji.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Skopiowano do schowka';

  @override
  String get resume => 'Wznów';

  @override
  String get reconnectPersistTip => 'Połącz ponownie i odzyskaj sesję';

  @override
  String get reconnectTip => 'Połącz ponownie';

  @override
  String detachedTitle(String name) {
    return 'Sesja „$name” odłączona';
  }

  @override
  String detachedBody(String host) {
    return 'Działa dalej na $host i można ją wznowić tam, gdzie ją zostawiłeś.';
  }

  @override
  String get resumeSession => 'Wznów sesję';

  @override
  String get statusConnectingDirect => 'połączenie bezpośrednie…';

  @override
  String get statusConnectingDns => 'łączenie przez tunel DNS…';

  @override
  String get statusViaDirect => 'bezpośrednie SSH, bez DNS';

  @override
  String get statusViaDns => 'przez tunel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · odcisk zweryfikowany';
  }

  @override
  String statusPersistent(String name) {
    return 'sesja trwała „$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'połączenie anonimowe zostanie odcięte za $time';
  }

  @override
  String get statusEnded => 'sesja zakończona';

  @override
  String statusDetached(String name) {
    return 'sesja „$name” odłączona';
  }

  @override
  String get statusOnServer => 'działa dalej na serwerze';

  @override
  String get statusFailed => 'połączenie nie powiodło się';

  @override
  String get closeSshTip => 'Zamknij sesję SSH';

  @override
  String endSessionTitle(String name) {
    return 'Zakończyć sesję „$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'Programy działające w tej sesji na $host zostaną zatrzymane.';
  }

  @override
  String get endSessionNotConnected =>
      'Karta nie jest połączona: w tym celu zostanie ponownie otwarte połączenie (hasło lub hasło klucza będzie wymagane, jeśli nie są zapisane). Jeśli się nie powiedzie, karta i tak zostanie zamknięta, a sesja może pozostać na serwerze.';

  @override
  String get endButton => 'Zakończ';

  @override
  String get detachButton => 'Odłącz';

  @override
  String get detachTip =>
      'Karta pozostaje; sesja działa dalej na serwerze i można ją wznowić';

  @override
  String endTip(String name) {
    return 'Zatrzymuje sesję „$name” na serwerze i zamyka kartę';
  }

  @override
  String get allTerminals => 'Wszystkie terminale';

  @override
  String newTerminalTo(String host) {
    return 'Nowy terminal do $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Do uzupełnienia w Hosty SSH: $fields';
  }

  @override
  String get newTerminal => 'Nowy terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (do uzupełnienia)';
  }

  @override
  String get noHostMenu => 'Brak hostów: dodaj je w „Hosty SSH”';

  @override
  String get noSession => 'Brak otwartej sesji SSH';

  @override
  String get chooseHostDirect =>
      'Wybierz hosta: bezpośrednie połączenie SSH, bez tunelu DNS.';

  @override
  String get chooseHostDns =>
      'Wybierz hosta: połączenie przechodzi przez tunel DNS.';

  @override
  String get manageHosts => 'Zarządzaj hostami';

  @override
  String get prevTerminals => 'Poprzednie terminale';

  @override
  String get nextTerminals => 'Następne terminale';

  @override
  String get toAdd => 'do uzupełnienia';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesja „$name” odłączona: działa dalej na $host i można ją wznowić (przycisk Wznów).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesja „$name” odłączona: działa dalej na serwerze i można ją wznowić (przycisk Wznów).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Łączenie z $host:$port przez tunel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sesja SSH nawiązana w $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sesja trwała „$name” ($tool): jeśli połączenie zostanie utracone, działa dalej na serwerze i zostanie wznowiona po ponownym połączeniu.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sesja „$name” działa dalej na serwerze: Wznów otwiera ją ponownie (na $seconds s), Twój token znosi limit.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Rozłączono. Sesja „$name” działa dalej na serwerze i można ją wznowić (przycisk Wznów).';
  }

  @override
  String get sayConnectionLost => 'Utracono połączenie';

  @override
  String get sayEnded => 'Sesja zakończona.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Aby mieć połączenia bez limitu, wpisz swój token w Ustawienia › Konto VPN-over-DNS i odznacz „Tryb anonimowy”.';
  }

  @override
  String sayFailed(String error) {
    return 'Niepowodzenie: $error';
  }

  @override
  String sayJump(String host) {
    return 'Przeskok przez $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Bezpośrednie połączenie z $host:$port (bez tunelu DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Nie znaleziono klucza: $path';
  }

  @override
  String askPassword(String host) {
    return 'Hasło dla $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Hasło klucza $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Klucz $path nieczytelny: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Klucz hosta $host się zmienił!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Pierwsze połączenie z $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Przedstawiony klucz różni się od zapisanego. To może być atak (przechwycenie) albo ponowna instalacja serwera.';

  @override
  String get hostKeyFirstBody =>
      'Sprawdź odcisk klucza serwera, zanim go zaakceptujesz:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Zapisany: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Przekierowanie lokalne 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Przekierowanie zdalne portu $port odrzucone przez serwer';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Przekierowanie zdalne portu $listen serwera → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Przekierowanie $type $listen niemożliwe: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: rezygnacja po $tries próbach. Sesja „$name” działa dalej na serwerze i można ją wznowić (przycisk Wznów).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: ponowne łączenie za $delay s (próba $n/$total), sesja działa dalej na serwerze i zostanie wznowiona…';
  }

  @override
  String sayEnding(String name) {
    return 'Kończenie sesji „$name” na serwerze…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Kończenie sesji „$name” na serwerze (nowe połączenie)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Aby zakończyć sesję „$name” na serwerze, ponownie otwierane jest połączenie.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Nie udało się zakończyć sesji „$name” na $host ($error): karta jest zamknięta, ale sesja może działać dalej na serwerze (pojawi się odłączona przy następnym połączeniu z tym hostem).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Ponowne łączenie anulowane. Sesja „$name” działa dalej na serwerze i można ją wznowić (przycisk Wznów).';
  }

  @override
  String sayResuming(String name) {
    return 'Wznawianie sesji „$name”…';
  }

  @override
  String get errTooManyJumps => 'zbyt wiele przeskoków (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'W trybie anonimowym serwer odcina każde połączenie $seconds s po jego otwarciu';
  }

  @override
  String logServiceError(String error) {
    return 'Usługa: $error';
  }

  @override
  String logStarting(int n) {
    return 'Uruchamianie: tunele przy uruchomieniu: $n';
  }

  @override
  String logCannotStart(String error) {
    return 'Nie można uruchomić usługi: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Ustawienia odrzucone: $error';
  }

  @override
  String get logDirectOn =>
      'Bezpośrednie SSH: nowe połączenia SSH idą prosto do hostów, z pominięciem tunelu DNS';

  @override
  String get logDirectOff =>
      'SSH przez DNS: nowe połączenia SSH przechodzą przez tunel DNS';

  @override
  String get logTransportChanged =>
      'Zmieniono resolver lub kodowanie: sesja jest otwierana ponownie z nowym ustawieniem';

  @override
  String get errLocalPort => 'nie udało się otworzyć portu lokalnego';

  @override
  String logProbe(String encoding, String size) {
    return 'Badanie: wybrano $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Otwieranie sesji DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sesja anonimowa $id otwarta: tylko ssh, $seconds s na połączenie';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesja $id otwarta, dozwolone porty: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesja zamknięta w celu zmiany resolvera lub kodowania: ponowne otwarcie';

  @override
  String logSessionFailed(String reason) {
    return 'Niepowodzenie sesji: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sesja zamknięta: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sesja anonimowa zakończona: osiągnięto maksymalny czas. Wpisz swój token w Ustawienia › Konto VPN-over-DNS, aby mieć sesje bez limitu.';

  @override
  String get notifAnonEndedTitle => 'Sesja anonimowa zakończona';

  @override
  String get notifAnonEndedBody =>
      'Osiągnięto maksymalny czas sesji anonimowej. Z Twoim tokenem (Ustawienia › Konto VPN-over-DNS) sesje nie mają limitu.';

  @override
  String get notifDnsFailed => 'Połączenie DNS niemożliwe';

  @override
  String get notifDnsClosed => 'Sesja DNS zamknięta';

  @override
  String get logReconnecting => 'Automatyczne ponowne łączenie…';

  @override
  String logServerMessage(String text) {
    return 'Komunikat serwera: $text';
  }

  @override
  String get notifServerMessage => 'Komunikat serwera VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunel „$name” nasłuchuje na $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Nasłuch na $bind niemożliwy: $error';
  }

  @override
  String get notifTunnelDown => 'Tunel niedostępny';

  @override
  String logStream(int stream, String target) {
    return 'Strumień $stream połączony z $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Połączenie z $target odrzucone przez serwer: $reason';
  }

  @override
  String get notifRefused => 'Połączenie odrzucone';

  @override
  String logServiceStopped(String error) {
    return 'Usługa zatrzymana: $error';
  }

  @override
  String keyExists(String path) {
    return '$path już istnieje: zachowany (nie nadpisano)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen zakończył się błędem: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Klucz utworzony: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikona paska menu niedostępna: $error';
  }

  @override
  String get trayConnectedAnon => '● Połączono · anonimowo';

  @override
  String trayConnectedSession(String id) {
    return '● Połączono · sesja $id';
  }

  @override
  String get trayConnecting => '◌ Łączenie…';

  @override
  String get trayIdle => '○ W gotowości';

  @override
  String trayQuota(String used, String limit) {
    return 'Transfer w tym miesiącu: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Brak tuneli';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Otwórz okno';

  @override
  String get trayQuit => 'Zakończ VPN-over-DNS';

  @override
  String get storeWindows => 'Menedżer poświadczeń';

  @override
  String get storeMac => 'Pęk kluczy';

  @override
  String get storeOther => 'systemowy magazyn kluczy';

  @override
  String get persistToolsAuto => 'tmux, screen lub zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
