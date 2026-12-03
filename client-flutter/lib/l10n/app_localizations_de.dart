// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH-Hosts';

  @override
  String get tabTunnels => 'Tunnel';

  @override
  String get tabSettings => 'Einstellungen';

  @override
  String get tabLog => 'Protokoll';

  @override
  String get quotaReached => 'Monatskontingent erreicht';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Sichern';

  @override
  String get delete => 'Löschen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get paste => 'Einsetzen';

  @override
  String get copy => 'Kopieren';

  @override
  String get close => 'Schließen';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Akzeptieren';

  @override
  String get refuse => 'Ablehnen';

  @override
  String get replaceKey => 'Schlüssel ersetzen';

  @override
  String get none => 'Keine';

  @override
  String get requiredField => 'Pflichtfeld';

  @override
  String get portRange => 'Port von 1 bis 65535';

  @override
  String get add => '+ Hinzufügen';

  @override
  String get forget => 'Vergessen';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'Empfang';

  @override
  String get legendUp => 'Senden';

  @override
  String get stateConnected => 'Verbunden';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonym · $seconds s pro Verbindung';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonym · Abbruch $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'Sitzung $id · $duration';
  }

  @override
  String get stateConnecting => 'Verbindung wird hergestellt …';

  @override
  String get stateProbing => 'Resolver wird geprüft';

  @override
  String get stateDirect => 'Direktes SSH';

  @override
  String get stateDirectSub => 'ohne DNS-Tunnel · geroutetes Netzwerk';

  @override
  String get stateIdle => 'Im Ruhezustand';

  @override
  String get stateIdleSub => 'Sitzung wird bei der ersten Verbindung geöffnet';

  @override
  String get connect => 'Verbinden';

  @override
  String get disconnect => 'Trennen';

  @override
  String get directTipIdle =>
      'Wenn das Netzwerk ins Internet geroutet ist: Neue SSH-Terminals verbinden sich direkt mit den Hosts, ohne DNS (deutlich schneller). Die Tunnel im Tab „Tunnel“ laufen immer über DNS.';

  @override
  String get directTipBusy =>
      'Zuerst die DNS-Sitzung trennen, um auf direktes SSH umzuschalten';

  @override
  String get directLabel => 'Direktes SSH, ohne DNS (geroutetes Netzwerk)';

  @override
  String get windowMinute => 'Letzte Minute';

  @override
  String get windowHour => 'Letzte Stunde';

  @override
  String get windowDay => 'Letzter Tag';

  @override
  String get windowAll => 'Seit dem Start';

  @override
  String get metricRtt => 'Laufzeit';

  @override
  String get metricLoss => 'Verluste';

  @override
  String get metricQps => 'Anfragen/s';

  @override
  String get metricInFlight => 'Unterwegs';

  @override
  String get metricEncoding => 'Kodierung';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'System';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening lauschend · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Verbindungen',
      one: '$n Verbindung',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Kein Tunnel lauscht';

  @override
  String get listeningLower => 'lauscht';

  @override
  String get quotaMonth => 'Datenverkehr des Monats';

  @override
  String get quotaNote =>
      'Empfang + Senden im Tunnel · wird am 1. des Monats zurückgesetzt';

  @override
  String get gaugeUnit => 'KBIT/S · EMPFANG';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Datenrate: $down kbit/s Empfang, $up kbit/s Senden';
  }

  @override
  String peakRate(String rate) {
    return 'Spitze $rate kbit/s';
  }

  @override
  String get appStopped => 'App beendet';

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
    return '$h Std. $m Min.';
  }

  @override
  String durM(int m) {
    return '$m Min.';
  }

  @override
  String durS(int s) {
    return '$s s';
  }

  @override
  String get encTitle => 'Kodierung der DNS-Antworten';

  @override
  String get encIntro =>
      'Die Daten vom Server zum Client laufen in DNS-Antworten. Die Kodierung legt fest, in welcher Form. Bei jeder Verbindung probiert die App von der effizientesten bis zur toleranteslen Variante und behält die erste, die der Resolver unverändert durchlässt.';

  @override
  String get encRowRaw => 'Rohe Bytes: am schnellsten';

  @override
  String get encRowB64 =>
      'base64, wenn der Resolver nicht druckbare Bytes beschädigt';

  @override
  String get encRowAaaa => 'IPv6-Adressen, wenn TXT-Antworten gefiltert werden';

  @override
  String get encRowA => 'IPv4-Adressen: funktioniert überall, am langsamsten';

  @override
  String get encType => 'Typ';

  @override
  String get encThroughputHead => 'Datenrate. ';

  @override
  String get encThroughputBody =>
      'Die Spalten zeigen die Nutzdaten pro Antwort. Die Downstream-Rate ist ihnen ungefähr proportional: Bei gleicher Anfragenzahl ist txt-raw etwa 4,5-mal schneller als a. Die Upstream-Richtung (128 Bytes pro Anfrage) hängt nicht von der Kodierung ab.';

  @override
  String get enc1232Head => '1232 oder 512. ';

  @override
  String get enc1232Body =>
      'Antwortgröße, die der Weg bis zum Client durchlässt: 1232 Bytes mit EDNS, sonst 512 (etwa dreimal weniger Datenrate).';

  @override
  String get encForceHead => 'Eine Kodierung erzwingen ';

  @override
  String get encForceBody =>
      '(Einstellungen › Erweitert) ist nur sinnvoll, wenn „auto“ falsch wählt. Eine für den Resolver zu ehrgeizige Kodierung führt zu Verlusten oder gar keiner Verbindung.';

  @override
  String get encNoSession =>
      'Keine Sitzung geöffnet: Die Kodierung wird bei der nächsten Verbindung gewählt.';

  @override
  String get welcome => 'Willkommen bei VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Ihre TCP-Verbindungen laufen über DNS, wo sonst alles blockiert ist.';

  @override
  String get cardAccount => 'Mit meinem Konto';

  @override
  String get cardAccountText =>
      'Alle erlaubten Ports, ohne Zeitbegrenzung. Erstellen Sie im Portal ein Token und fügen Sie es hier ein.';

  @override
  String get cardAnon => 'Anonymer Test';

  @override
  String get cardAnonText =>
      'Ohne Konto: nur ssh (Port 22), Sitzung wird nach 2 Minuten getrennt.';

  @override
  String get apiToken => 'API-Token';

  @override
  String get noTokenYet =>
      'Noch kein Token? Melden Sie sich mit Google im Portal https://www.vpnoverdns.com an.';

  @override
  String get openPortal => 'Anmelden oder Konto erstellen';

  @override
  String get tokenRefusedTitle => 'Token abgelehnt';

  @override
  String get tokenRefused =>
      'Dieses Token ist nicht mehr gültig: Es wurde gelöscht, oder Ihr Konto wurde gelöscht. Erstellen Sie im Portal ein neues Token und speichern Sie es unter Einstellungen › VPN-over-DNS-Konto, oder wechseln Sie in den anonymen Modus.';

  @override
  String get anonInfo =>
      'Der anonyme Test öffnet eine Sitzung von 2 Minuten zu Port 22 eines beliebigen Rechners. Ein kostenloses Konto hebt diese Beschränkungen auf.';

  @override
  String get pathTest => 'Test des DNS-Pfads';

  @override
  String get inProgress => 'läuft …';

  @override
  String testResult(String resolver, int ms) {
    return 'Resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'keine Antwort';

  @override
  String get testingText =>
      'Einige Anfragen an den VPN-over-DNS-Server über den Resolver …';

  @override
  String get testOkText => 'Der Server antwortet über den Resolver.';

  @override
  String get testFailText =>
      'Der Resolver leitet die Tunnelanfragen nicht weiter: In den Einstellungen einen anderen wählen.';

  @override
  String get continueButton => 'Weiter';

  @override
  String get tokenInvalid =>
      'Ungültiges Token: Es beginnt mit vod3_ und stammt aus dem Portal';

  @override
  String get permanentTunnels => 'Dauerhafte Tunnel';

  @override
  String get tunnelsIntro =>
      'Tunnel mit „Beim Start“ lauschen ab dem Start der App. Die DNS-Sitzung wird erst bei der ersten lokalen Verbindung geöffnet und nach einigen Minuten ohne Verbindung wieder geschlossen.';

  @override
  String get newTunnelButton => '+ Neuer Tunnel';

  @override
  String get noTunnelExample =>
      'Kein Tunnel. Beispiel: lokaler Port 2222 zu mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '„$name“: Ihr Konto erlaubt nur die Ports $ports (Port $port wird abgelehnt). Die Ports werden im Portal festgelegt.';
  }

  @override
  String get colName => 'Name';

  @override
  String get colLocal => 'Lokaler Port';

  @override
  String get colDest => 'Ziel';

  @override
  String get colAuto => 'Beim Start';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Datenverkehr';

  @override
  String get stoppedLower => 'angehalten';

  @override
  String get portBusy => 'lokaler Port belegt';

  @override
  String get errorLower => 'Fehler';

  @override
  String cutSuffix(String time) {
    return ' · Abbruch $time';
  }

  @override
  String get deleteTunnelTitle => 'Tunnel löschen?';

  @override
  String deleteTunnelBody(String name) {
    return '„$name“ lauscht nicht mehr.';
  }

  @override
  String get newTunnelTitle => 'Neuer Tunnel';

  @override
  String get editTunnelTitle => 'Tunnel bearbeiten';

  @override
  String get tunnelNameHint => 'SSH zu Hause';

  @override
  String get bindAddress => 'Lauschadresse';

  @override
  String get localPort => 'Lokaler Port';

  @override
  String get bindHelp =>
      '127.0.0.1: nur dieser Rechner; 0.0.0.0: das gesamte lokale Netzwerk.';

  @override
  String get destination => 'Ziel (Name oder Adresse)';

  @override
  String get listenAtStart => 'Beim Start der App lauschen';

  @override
  String get nameDestRequired => 'Name und Ziel sind Pflicht';

  @override
  String get portsBetween => 'Ports zwischen 1 und 65535';

  @override
  String get copyForSupport => 'Für den Support kopieren';

  @override
  String get logCopied => 'Protokoll kopiert';

  @override
  String get searchLabel => 'Suchen';

  @override
  String get searchHint => 'Name, Adresse …';

  @override
  String get unnamed => '(ohne Namen)';

  @override
  String get unsavedChanges => 'Nicht gesicherte Änderungen';

  @override
  String get duplicateTip => 'Host duplizieren (Name mit #1, #2 …)';

  @override
  String get deleteHostTip => 'Host löschen';

  @override
  String get newHostButton => '+ Neuer Host';

  @override
  String importTip(String path) {
    return 'Importiert die Hosts aus $path';
  }

  @override
  String importButton(String path) {
    return '$path importieren';
  }

  @override
  String emptyHosts(String path) {
    return 'Fügen Sie einen Host hinzu oder importieren Sie Ihre $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Host löschen?';

  @override
  String deleteHostBody(String name) {
    return '„$name“ und seine gespeicherten Geheimnisse werden gelöscht.';
  }

  @override
  String importNotFound(String path) {
    return '$path nicht gefunden';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Hosts aus $path importiert',
      one: '$n Host aus $path importiert',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Nein';

  @override
  String get persistAuto => 'Auto (tmux, sonst screen, sonst zellij)';

  @override
  String get persistTitle => 'Persistente Sitzung auf dem Server';

  @override
  String get sessionName => 'Sitzungsname';

  @override
  String get persistHelpOff =>
      'Mit einer persistenten Sitzung laufen Ihre Programme auf dem Server weiter, wenn die Verbindung abbricht, und die Sitzung kann fortgesetzt werden: Die App verbindet sich selbstständig neu und Ihr Bildschirm ist wieder da.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Jedes Terminal zu diesem Host hat eine eigene Sitzung auf dem Server: „$name-1“, „$name-2“ … (die erste freie Nummer), die bei Bedarf angelegt wird (der Startbefehl wird nur beim Anlegen ausgeführt). Bei Verbindungsverlust: automatische Neuverbindung, bis zu 8 Versuche in 4 Minuten. Ein geschlossenes Terminal lässt seine Sitzung auf dem Server: Das nächste Terminal findet sie wieder. ${autoNote}Zum Verlassen ohne Schließen der Sitzung abkoppeln (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto nimmt das erste auf dem Server installierte Werkzeug; ist keines vorhanden, eine normale Shell.';

  @override
  String fillIn(String fields) {
    return 'Auszufüllen: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Auszufüllen (gesicherte Einstellungen): $fields';
  }

  @override
  String get openSavedTip =>
      'Öffnet das Terminal mit den gesicherten Einstellungen; Ihre Änderungen bleiben im Formular';

  @override
  String get openWithoutSave => 'Terminal ohne Sichern öffnen';

  @override
  String get openTerminal => 'Terminal öffnen';

  @override
  String get newHostTitle => 'Neuer Host';

  @override
  String get unsavedBanner => '● Nicht gesicherte Änderungen';

  @override
  String get cancelChangesTip =>
      'Änderungen verwerfen: Das Formular kehrt zu den gesicherten Einstellungen zurück';

  @override
  String fillBeforeSave(String fields) {
    return 'Vor dem Sichern auszufüllen: $fields';
  }

  @override
  String get displayName => 'Angezeigter Name';

  @override
  String get hostField => 'Host (Name oder IPv4-/IPv6-Adresse)';

  @override
  String get userField => 'Benutzer';

  @override
  String get authTitle => 'Authentifizierung';

  @override
  String get authInherit => 'Standard';

  @override
  String get authKey => 'SSH-Schlüssel';

  @override
  String get authPassword => 'Passwort';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Schlüssel aus $dir';
  }

  @override
  String get privateKey => 'Privater Schlüssel';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (im $store gespeichert; leer: wird abgefragt, falls der Schlüssel eine hat)';
  }

  @override
  String passwordLabel(String store) {
    return 'Passwort (im $store gespeichert; leer: wird bei jeder Verbindung abgefragt)';
  }

  @override
  String get noPublicKey => 'kein öffentlicher Schlüssel (.pub) daneben';

  @override
  String get copyPublicKey => 'Öffentlichen Schlüssel kopieren';

  @override
  String get publicKeyCopied => 'Öffentlicher Schlüssel kopiert';

  @override
  String get generateKey => 'Neuen Schlüssel erzeugen';

  @override
  String inheritText(String value) {
    return 'Standard-Authentifizierung aus den Einstellungen: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'Schlüssel $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'Standardschlüssel aus $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Probiert $path, id_ecdsa, dann id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Fingerabdruck des Servers:';

  @override
  String get fingerprintNone => 'wird bei der ersten Verbindung gespeichert';

  @override
  String fingerprintSeen(String date) {
    return '· gesehen am $date';
  }

  @override
  String get forwardsTitle =>
      'Weiterleitungen dieses Hosts (in der SSH-Sitzung)';

  @override
  String get forwardsNone =>
      'Keine. Lokal (-L): ein Port dieses Rechners zu einer vom Server aus sichtbaren Adresse; entfernt (-R): ein Port des Servers zu diesem Rechner.';

  @override
  String get startupCommand => 'Startbefehl';

  @override
  String get jumpHost => 'Sprunghost (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (Sekunden, 0: keiner)';

  @override
  String get themeAndFont => 'Design und Schrift des Terminals';

  @override
  String get themeNight => 'Nacht';

  @override
  String get themeLight => 'Hell';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Lokal -L';

  @override
  String get fwdRemote => 'Entfernt -R';

  @override
  String get portHint => 'Port';

  @override
  String get destHostHint => 'Zielhost';

  @override
  String get hostOnlyProblem =>
      'Nur der Host: Der Port gehört in das rechte Feld';

  @override
  String get removeForward => 'Weiterleitung entfernen';

  @override
  String get missName => 'den angezeigten Namen';

  @override
  String get missHost => 'den Host';

  @override
  String get missPort => 'einen gültigen Port';

  @override
  String get missUser => 'den Benutzer';

  @override
  String get missKey => 'den privaten Schlüssel';

  @override
  String get missForwards =>
      'die Weiterleitungen (Ports von 1 bis 65535, Zielhost)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS-Konto';

  @override
  String get apiTokenCreated => 'API-Token (im Portal erstellt)';

  @override
  String get saveToken => 'Token sichern';

  @override
  String allowedPorts(String ports) {
    return 'Erlaubte Ports: $ports';
  }

  @override
  String get anonymousMode =>
      'Anonymer Modus (nur ssh, Sitzungen von 2 Minuten)';

  @override
  String get tokenRemoved => 'Token gelöscht';

  @override
  String tokenSaved(String store) {
    return 'Token im $store gesichert';
  }

  @override
  String get cardResolver => 'DNS-Resolver';

  @override
  String get resolverNote =>
      'Der Resolver beeinflusst die Datenrate am stärksten.';

  @override
  String get measuring => 'Messung …';

  @override
  String get measureAll => 'Alle messen';

  @override
  String get enterResolverIp =>
      'IP-Adresse des Resolvers eingeben, dann die Eingabetaste drücken';

  @override
  String get invalidIp => 'Ungültige IP-Adresse';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip wird verwendet';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'nicht gefunden';

  @override
  String get resolverCustom => 'Benutzerdefiniert';

  @override
  String get customHint => 'IP-Adresse des Resolvers, dann Eingabetaste';

  @override
  String get fasterResolver => 'Ein schnellerer Resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best antwortet im Schnitt in $ms ms.\nDer aktuell verwendete Resolver, $current, $status.\n\nDie Änderung öffnet die laufende Sitzung neu.';
  }

  @override
  String get notMeasured => 'wurde nicht gemessen';

  @override
  String answersIn(int ms) {
    return 'antwortet in $ms ms';
  }

  @override
  String get answersBadly => 'antwortet nicht korrekt';

  @override
  String staySame(String name) {
    return 'Bei $name bleiben';
  }

  @override
  String switchTo(String name) {
    return 'Zu $name wechseln';
  }

  @override
  String systemNamed(String addr) {
    return 'System ($addr)';
  }

  @override
  String get noReplyFilter => 'keine Antwort (Tunnel gefiltert?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % verloren';
  }

  @override
  String get cardSshAuth => 'Standard-SSH-Authentifizierung';

  @override
  String get sshAuthNote =>
      'Wird von Hosts verwendet, die auf „Standard“ stehen (die Vorgabe für neue Hosts).';

  @override
  String get cardApplication => 'App';

  @override
  String get launchAtLogin =>
      'Bei der Anmeldung starten (Fenster verborgen, Tunnel lauschen)';

  @override
  String get stayMenuBar =>
      'Beim Schließen des Fensters in der Menüleiste bleiben';

  @override
  String get stayTray => 'Beim Schließen des Fensters im Infobereich bleiben';

  @override
  String get autoReconnect =>
      'Automatisch neu verbinden, wenn die Sitzung während einer Verbindung abbricht';

  @override
  String get notifyOnDrop =>
      'Mitteilung, wenn ein Tunnel oder die Sitzung abbricht';

  @override
  String get cardAdvanced => 'Erweitert';

  @override
  String get parallel => 'Parallel';

  @override
  String get maxRate => 'Max. Anfragen/s';

  @override
  String get closeAfter => 'Sitzung schließen nach (Min. ohne Verbindung)';

  @override
  String get verboseLog => 'Ausführliches Protokoll';

  @override
  String get advancedNote =>
      'Ab 400 Anfragen pro Sekunde drosseln öffentliche Resolver die Adresse des Servers. Die Kodierung wirkt sofort (die Sitzung wird neu geöffnet); die übrigen Einstellungen bei der nächsten Sitzung.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'In die Zwischenablage kopiert';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get reconnectPersistTip =>
      'Neu verbinden und die Sitzung wiederfinden';

  @override
  String get reconnectTip => 'Neu verbinden';

  @override
  String detachedTitle(String name) {
    return 'Sitzung „$name“ abgekoppelt';
  }

  @override
  String detachedBody(String host) {
    return 'Sie läuft auf $host weiter und kann dort fortgesetzt werden, wo Sie aufgehört haben.';
  }

  @override
  String get resumeSession => 'Sitzung fortsetzen';

  @override
  String get statusConnectingDirect => 'direkte Verbindung …';

  @override
  String get statusConnectingDns => 'Verbindung über den DNS-Tunnel …';

  @override
  String get statusViaDirect => 'Direktes SSH, ohne DNS';

  @override
  String get statusViaDns => 'über den DNS-Tunnel';

  @override
  String statusFingerprint(String via) {
    return '$via · Fingerabdruck geprüft';
  }

  @override
  String statusPersistent(String name) {
    return 'persistente Sitzung „$name“';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonyme Verbindung wird in $time getrennt';
  }

  @override
  String get statusEnded => 'Sitzung beendet';

  @override
  String statusDetached(String name) {
    return 'Sitzung „$name“ abgekoppelt';
  }

  @override
  String get statusOnServer => 'sie läuft auf dem Server weiter';

  @override
  String get statusFailed => 'Verbindung fehlgeschlagen';

  @override
  String get closeSshTip => 'SSH-Sitzung schließen';

  @override
  String endSessionTitle(String name) {
    return 'Sitzung „$name“ beenden?';
  }

  @override
  String endSessionBody(String host) {
    return 'Die in dieser Sitzung auf $host laufenden Programme werden beendet.';
  }

  @override
  String get endSessionNotConnected =>
      'Der Tab ist nicht verbunden: Dafür wird eine Verbindung neu geöffnet (Passwort oder Passphrase werden abgefragt, falls nicht gespeichert). Schlägt dies fehl, wird der Tab trotzdem geschlossen und die Sitzung bleibt eventuell auf dem Server.';

  @override
  String get endButton => 'Beenden';

  @override
  String get detachButton => 'Abkoppeln';

  @override
  String get detachTip =>
      'Der Tab bleibt; die Sitzung läuft auf dem Server weiter und kann fortgesetzt werden';

  @override
  String endTip(String name) {
    return 'Beendet die Sitzung „$name“ auf dem Server und schließt den Tab';
  }

  @override
  String get allTerminals => 'Alle Terminals';

  @override
  String newTerminalTo(String host) {
    return 'Neues Terminal zu $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Unter SSH-Hosts auszufüllen: $fields';
  }

  @override
  String get newTerminal => 'Neues Terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (unvollständig)';
  }

  @override
  String get noHostMenu => 'Kein Host: Fügen Sie unter „SSH-Hosts“ einen hinzu';

  @override
  String get noSession => 'Keine SSH-Sitzung geöffnet';

  @override
  String get chooseHostDirect =>
      'Wählen Sie einen Host: direkte SSH-Verbindung, ohne DNS-Tunnel.';

  @override
  String get chooseHostDns =>
      'Wählen Sie einen Host: Die Verbindung läuft über den DNS-Tunnel.';

  @override
  String get manageHosts => 'Hosts verwalten';

  @override
  String get prevTerminals => 'Vorherige Terminals';

  @override
  String get nextTerminals => 'Nächste Terminals';

  @override
  String get toAdd => 'unvollständig';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sitzung „$name“ abgekoppelt: Sie läuft auf $host weiter und kann fortgesetzt werden (Schaltfläche Fortsetzen).';
  }

  @override
  String sayDetached(String name) {
    return 'Sitzung „$name“ abgekoppelt: Sie läuft auf dem Server weiter und kann fortgesetzt werden (Schaltfläche Fortsetzen).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Verbindung zu $host:$port über den DNS-Tunnel …';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-Sitzung in $seconds s aufgebaut';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Persistente Sitzung „$name“ ($tool): Bei Verbindungsverlust läuft sie auf dem Server weiter und wird bei der Neuverbindung fortgesetzt.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Die Sitzung „$name“ läuft auf dem Server weiter: Fortsetzen öffnet sie erneut (für $seconds s), Ihr Token hebt die Begrenzung auf.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Getrennt. Die Sitzung „$name“ läuft auf dem Server weiter und kann fortgesetzt werden (Schaltfläche Fortsetzen).';
  }

  @override
  String get sayConnectionLost => 'Verbindung verloren';

  @override
  String get sayEnded => 'Sitzung beendet.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Für Verbindungen ohne Begrenzung tragen Sie Ihr Token unter Einstellungen › VPN-over-DNS-Konto ein und deaktivieren „Anonymer Modus“.';
  }

  @override
  String sayFailed(String error) {
    return 'Fehlgeschlagen: $error';
  }

  @override
  String sayJump(String host) {
    return 'Sprung über $host …';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direkte Verbindung zu $host:$port (ohne DNS-Tunnel) …';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Schlüssel nicht gefunden: $path';
  }

  @override
  String askPassword(String host) {
    return 'Passwort für $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase für den Schlüssel $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Schlüssel $path nicht lesbar: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Der Schlüssel von $host hat sich geändert!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Erste Verbindung zu $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Der vorgelegte Schlüssel weicht vom gespeicherten ab. Möglicherweise liegt ein Angriff (Abfangen) vor oder der Server wurde neu installiert.';

  @override
  String get hostKeyFirstBody =>
      'Prüfen Sie den Fingerabdruck des Serverschlüssels, bevor Sie ihn akzeptieren:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Gespeichert: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Lokale Weiterleitung 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Entfernte Weiterleitung von Port $port vom Server abgelehnt';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Entfernte Weiterleitung Port $listen des Servers → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Weiterleitung $type $listen nicht möglich: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: Abbruch nach $tries Versuchen. Die Sitzung „$name“ läuft auf dem Server weiter und kann fortgesetzt werden (Schaltfläche Fortsetzen).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: Neuverbindung in $delay s (Versuch $n/$total), die Sitzung läuft auf dem Server weiter und wird fortgesetzt …';
  }

  @override
  String sayEnding(String name) {
    return 'Sitzung „$name“ wird auf dem Server beendet …';
  }

  @override
  String sayEndingNew(String name) {
    return 'Sitzung „$name“ wird auf dem Server beendet (neue Verbindung) …';
  }

  @override
  String askWhyEnd(String name) {
    return 'Um die Sitzung „$name“ auf dem Server zu beenden, wird eine Verbindung neu geöffnet.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Die Sitzung „$name“ auf $host konnte nicht beendet werden ($error): Der Tab ist geschlossen, sie kann aber auf dem Server weiterlaufen (sie erscheint bei der nächsten Verbindung zu diesem Host abgekoppelt wieder).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Neuverbindung abgebrochen. Die Sitzung „$name“ läuft auf dem Server weiter und kann fortgesetzt werden (Schaltfläche Fortsetzen).';
  }

  @override
  String sayResuming(String name) {
    return 'Sitzung „$name“ wird fortgesetzt …';
  }

  @override
  String get errTooManyJumps => 'zu viele Sprünge (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Im anonymen Modus wird jede Verbindung vom Server $seconds s nach dem Öffnen getrennt';
  }

  @override
  String logServiceError(String error) {
    return 'Dienst: $error';
  }

  @override
  String logStarting(int n) {
    return 'Start: $n Tunnel beim Start';
  }

  @override
  String logCannotStart(String error) {
    return 'Dienst kann nicht gestartet werden: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Einstellungen abgelehnt: $error';
  }

  @override
  String get logDirectOn =>
      'Direktes SSH: Neue SSH-Verbindungen gehen direkt zu den Hosts, ohne DNS-Tunnel';

  @override
  String get logDirectOff =>
      'SSH über DNS: Neue SSH-Verbindungen laufen über den DNS-Tunnel';

  @override
  String get logTransportChanged =>
      'Resolver oder Kodierung geändert: Die Sitzung wird mit der neuen Einstellung neu geöffnet';

  @override
  String get errLocalPort => 'der lokale Port konnte nicht geöffnet werden';

  @override
  String logProbe(String encoding, String size) {
    return 'Prüfung: $encoding $size gewählt';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS-Sitzung wird geöffnet (Resolver $resolver) …';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonyme Sitzung $id geöffnet: nur ssh, $seconds s pro Verbindung';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sitzung $id geöffnet, erlaubte Ports: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sitzung für den Wechsel von Resolver oder Kodierung geschlossen: wird neu geöffnet';

  @override
  String logSessionFailed(String reason) {
    return 'Sitzung fehlgeschlagen: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sitzung geschlossen: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonyme Sitzung beendet: Höchstdauer erreicht. Tragen Sie Ihr Token unter Einstellungen › VPN-over-DNS-Konto ein, um Sitzungen ohne Begrenzung zu erhalten.';

  @override
  String get notifAnonEndedTitle => 'Anonyme Sitzung beendet';

  @override
  String get notifAnonEndedBody =>
      'Höchstdauer der anonymen Sitzung erreicht. Mit Ihrem Token (Einstellungen › VPN-over-DNS-Konto) sind Sitzungen unbegrenzt.';

  @override
  String get notifDnsFailed => 'DNS-Verbindung nicht möglich';

  @override
  String get notifDnsClosed => 'DNS-Sitzung geschlossen';

  @override
  String get logReconnecting => 'Automatische Neuverbindung …';

  @override
  String logServerMessage(String text) {
    return 'Nachricht des Servers: $text';
  }

  @override
  String get notifServerMessage => 'Nachricht des VPN-over-DNS-Servers';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel „$name“ lauscht auf $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Lauschen auf $bind nicht möglich: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel nicht verfügbar';

  @override
  String logStream(int stream, String target) {
    return 'Stream $stream mit $target verbunden';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Verbindung zu $target vom Server abgelehnt: $reason';
  }

  @override
  String get notifRefused => 'Verbindung abgelehnt';

  @override
  String logServiceStopped(String error) {
    return 'Dienst angehalten: $error';
  }

  @override
  String keyExists(String path) {
    return '$path existiert bereits: behalten (nicht überschrieben)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ist fehlgeschlagen: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Schlüssel erstellt: $path';
  }

  @override
  String logTray(String error) {
    return 'Menüleistensymbol nicht verfügbar: $error';
  }

  @override
  String get trayConnectedAnon => '● Verbunden · anonym';

  @override
  String trayConnectedSession(String id) {
    return '● Verbunden · Sitzung $id';
  }

  @override
  String get trayConnecting => '◌ Verbindung wird hergestellt …';

  @override
  String get trayIdle => '○ Im Ruhezustand';

  @override
  String trayQuota(String used, String limit) {
    return 'Datenverkehr des Monats: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Kein Tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Fenster öffnen';

  @override
  String get trayQuit => 'VPN-over-DNS beenden';

  @override
  String get storeWindows => 'Anmeldeinformationsverwaltung';

  @override
  String get storeMac => 'Schlüsselbund';

  @override
  String get storeOther => 'Schlüsselbund des Systems';

  @override
  String get persistToolsAuto => 'tmux, screen oder zellij';

  @override
  String get shortcutCopy => 'Strg+Umschalt+C · Eingabe';

  @override
  String get shortcutPaste => 'Strg+Umschalt+V · Umschalt+Einfg';
}
