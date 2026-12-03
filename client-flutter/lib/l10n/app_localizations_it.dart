// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get tabTerminal => 'Terminale';

  @override
  String get tabHosts => 'Host SSH';

  @override
  String get tabTunnels => 'Tunnel';

  @override
  String get tabSettings => 'Impostazioni';

  @override
  String get tabLog => 'Registro';

  @override
  String get quotaReached => 'quota mensile raggiunta';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get edit => 'Modifica';

  @override
  String get paste => 'Incolla';

  @override
  String get copy => 'Copia';

  @override
  String get close => 'Chiudi';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accetta';

  @override
  String get refuse => 'Rifiuta';

  @override
  String get replaceKey => 'Sostituisci la chiave';

  @override
  String get none => 'Nessuno';

  @override
  String get requiredField => 'Obbligatorio';

  @override
  String get portRange => 'Porta da 1 a 65535';

  @override
  String get add => '+ Aggiungi';

  @override
  String get forget => 'Dimentica';

  @override
  String get port => 'Porta';

  @override
  String get legendDown => 'ricezione';

  @override
  String get legendUp => 'invio';

  @override
  String get stateConnected => 'Connesso';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonimo · $seconds s per connessione';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonimo · interruzione $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sessione $id · $duration';
  }

  @override
  String get stateConnecting => 'Connessione…';

  @override
  String get stateProbing => 'verifica del resolver';

  @override
  String get stateDirect => 'SSH diretto';

  @override
  String get stateDirectSub => 'senza tunnel DNS · rete instradata';

  @override
  String get stateIdle => 'In standby';

  @override
  String get stateIdleSub => 'sessione aperta alla prima connessione';

  @override
  String get connect => 'Connetti';

  @override
  String get disconnect => 'Disconnetti';

  @override
  String get directTipIdle =>
      'Quando la rete è instradata verso Internet: i nuovi terminali SSH si connettono direttamente agli host, senza passare dal DNS (molto più veloce). I tunnel della scheda Tunnel passano sempre dal DNS.';

  @override
  String get directTipBusy =>
      'Disconnetti prima la sessione DNS per passare a SSH diretto';

  @override
  String get directLabel => 'SSH diretto, senza DNS (rete instradata)';

  @override
  String get windowMinute => 'Ultimo minuto';

  @override
  String get windowHour => 'Ultima ora';

  @override
  String get windowDay => 'Ultimo giorno';

  @override
  String get windowAll => 'Dall’avvio';

  @override
  String get metricRtt => 'Andata e ritorno';

  @override
  String get metricLoss => 'Perdite';

  @override
  String get metricQps => 'Richieste/s';

  @override
  String get metricInFlight => 'In volo';

  @override
  String get metricEncoding => 'Codifica';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'sistema';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening in ascolto · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connessioni',
      many: '$n connessioni',
      one: '$n connessione',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Nessun tunnel in ascolto';

  @override
  String get listeningLower => 'in ascolto';

  @override
  String get quotaMonth => 'Traffico del mese';

  @override
  String get quotaNote =>
      'ricezione + invio nel tunnel · azzerato il 1° del mese';

  @override
  String get gaugeUnit => 'KBIT/S · RICEZIONE';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Velocità: $down kbit/s in ricezione, $up kbit/s in invio';
  }

  @override
  String peakRate(String rate) {
    return 'picco $rate kbit/s';
  }

  @override
  String get appStopped => 'applicazione arrestata';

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
  String get encTitle => 'Codifica delle risposte DNS';

  @override
  String get encIntro =>
      'I dati che arrivano dal server viaggiano nelle risposte DNS. La codifica indica in quale forma. A ogni connessione l’applicazione prova dalla più efficiente alla più tollerante e tiene la prima che il tuo resolver lascia passare intatta.';

  @override
  String get encRowRaw => 'byte grezzi: il più veloce';

  @override
  String get encRowB64 => 'base64, se il resolver altera i byte non stampabili';

  @override
  String get encRowAaaa => 'indirizzi IPv6, se le risposte TXT sono filtrate';

  @override
  String get encRowA => 'indirizzi IPv4: passa ovunque, il più lento';

  @override
  String get encType => 'Tipo';

  @override
  String get encThroughputHead => 'Velocità. ';

  @override
  String get encThroughputBody =>
      'Le colonne indicano i dati utili per risposta. La velocità in ricezione è più o meno proporzionale: a parità di richieste, txt-raw è circa 4,5 volte più veloce di a. Il verso in invio (128 byte per richiesta) non dipende dalla codifica.';

  @override
  String get enc1232Head => '1232 o 512. ';

  @override
  String get enc1232Body =>
      'Dimensione di risposta che il percorso fino a te lascia passare: 1232 byte con EDNS, 512 altrimenti (circa tre volte meno velocità).';

  @override
  String get encForceHead => 'Forzare una codifica ';

  @override
  String get encForceBody =>
      '(Impostazioni › Avanzate) serve solo se « auto » sceglie male. Una codifica troppo ambiziosa per il resolver causa perdite, o nessuna connessione.';

  @override
  String get encNoSession =>
      'Nessuna sessione aperta: la codifica sarà scelta alla prossima connessione.';

  @override
  String get welcome => 'Benvenuto in VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Le tue connessioni TCP passano dal DNS, dove tutto il resto è bloccato.';

  @override
  String get cardAccount => 'Con il mio account';

  @override
  String get cardAccountText =>
      'Tutte le tue porte autorizzate, senza limite di durata. Crea un token sul portale, poi incollalo qui.';

  @override
  String get cardAnon => 'Prova anonima';

  @override
  String get cardAnonText =>
      'Senza account: solo ssh (porta 22), sessione interrotta dopo 2 minuti.';

  @override
  String get apiToken => 'Token API';

  @override
  String get noTokenYet =>
      'Non hai ancora un token? Accedi al portale https://www.vpnoverdns.com con Google.';

  @override
  String get openPortal => 'Accedi o crea un account';

  @override
  String get tokenRefusedTitle => 'Token rifiutato';

  @override
  String get tokenRefused =>
      'Questo token non è più valido: è stato eliminato, oppure è stato eliminato il tuo account. Crea un nuovo token sul portale e salvalo in Impostazioni › Account VPN-over-DNS, oppure passa alla modalità anonima.';

  @override
  String get anonInfo =>
      'La prova anonima apre una sessione di 2 minuti verso la porta 22 della macchina che preferisci. Un account gratuito toglie questi limiti.';

  @override
  String get pathTest => 'Test del percorso DNS';

  @override
  String get inProgress => 'in corso…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'nessuna risposta';

  @override
  String get testingText =>
      'Alcune richieste al server VPN-over-DNS attraverso il tuo resolver…';

  @override
  String get testOkText => 'Il server risponde attraverso il tuo resolver.';

  @override
  String get testFailText =>
      'Il tuo resolver non inoltra le richieste del tunnel: sceglierne un altro nelle impostazioni.';

  @override
  String get continueButton => 'Continua';

  @override
  String get tokenInvalid =>
      'Token non valido: inizia con vod3_ e proviene dal portale';

  @override
  String get permanentTunnels => 'Tunnel permanenti';

  @override
  String get tunnelsIntro =>
      'I tunnel « all’avvio » restano in ascolto fin dall’avvio dell’applicazione. La sessione DNS si apre solo alla prima connessione locale, poi si richiude dopo alcuni minuti senza connessioni.';

  @override
  String get newTunnelButton => '+ Nuovo tunnel';

  @override
  String get noTunnelExample =>
      'Nessun tunnel. Esempio: porta locale 2222 verso mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '« $name »: il tuo account autorizza solo le porte $ports (la porta $port sarà rifiutata). Le porte si impostano sul portale.';
  }

  @override
  String get colName => 'Nome';

  @override
  String get colLocal => 'Ascolto locale';

  @override
  String get colDest => 'Destinazione';

  @override
  String get colAuto => 'All’avvio';

  @override
  String get colState => 'Stato';

  @override
  String get colTraffic => 'Traffico';

  @override
  String get stoppedLower => 'arrestato';

  @override
  String get portBusy => 'porta locale occupata';

  @override
  String get errorLower => 'errore';

  @override
  String cutSuffix(String time) {
    return ' · interruzione $time';
  }

  @override
  String get deleteTunnelTitle => 'Eliminare il tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '« $name » non sarà più in ascolto.';
  }

  @override
  String get newTunnelTitle => 'Nuovo tunnel';

  @override
  String get editTunnelTitle => 'Modifica tunnel';

  @override
  String get tunnelNameHint => 'SSH di casa';

  @override
  String get bindAddress => 'Indirizzo di ascolto';

  @override
  String get localPort => 'Porta locale';

  @override
  String get bindHelp =>
      '127.0.0.1: solo questa macchina; 0.0.0.0: tutta la rete locale.';

  @override
  String get destination => 'Destinazione (nome o indirizzo)';

  @override
  String get listenAtStart => 'Resta in ascolto all’avvio dell’applicazione';

  @override
  String get nameDestRequired => 'Nome e destinazione obbligatori';

  @override
  String get portsBetween => 'Porte tra 1 e 65535';

  @override
  String get copyForSupport => 'Copia per l’assistenza';

  @override
  String get logCopied => 'Registro copiato';

  @override
  String get searchLabel => 'Cerca';

  @override
  String get searchHint => 'nome, indirizzo…';

  @override
  String get unnamed => '(senza nome)';

  @override
  String get unsavedChanges => 'Modifiche non salvate';

  @override
  String get duplicateTip => 'Duplica l’host (nome seguito da #1, #2…)';

  @override
  String get deleteHostTip => 'Elimina l’host';

  @override
  String get newHostButton => '+ Nuovo host';

  @override
  String importTip(String path) {
    return 'Importa gli host da $path';
  }

  @override
  String importButton(String path) {
    return 'Importa $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Aggiungi un host, oppure importa il tuo $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Eliminare l’host?';

  @override
  String deleteHostBody(String name) {
    return '« $name » e i suoi segreti salvati saranno eliminati.';
  }

  @override
  String importNotFound(String path) {
    return '$path non trovato';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n host importati da $path',
      many: '$n host importati da $path',
      one: '$n host importato da $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, altrimenti screen, altrimenti zellij)';

  @override
  String get persistTitle => 'Sessione persistente sul server';

  @override
  String get sessionName => 'Nome della sessione';

  @override
  String get persistHelpOff =>
      'Con una sessione persistente, i tuoi programmi continuano sul server quando la connessione si perde, e la sessione può essere ripresa: l’applicazione si riconnette da sola e ritrovi la tua schermata.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Ogni terminale verso questo host ha la propria sessione sul server: « $name-1 », « $name-2 »… (il primo numero libero), creata se non esiste (il comando all’avvio viene eseguito solo alla creazione). Connessione persa: riconnessione automatica, fino a 8 tentativi in 4 minuti. Un terminale chiuso lascia la sua sessione sul server: il terminale successivo la ritrova. ${autoNote}Per uscire senza chiudere la sessione: staccare (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto sceglie il primo strumento installato sul server; se non ce n’è nessuno, una shell normale.';

  @override
  String fillIn(String fields) {
    return 'Da compilare: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Da compilare (impostazioni salvate): $fields';
  }

  @override
  String get openSavedTip =>
      'Apre il terminale con le impostazioni salvate; le tue modifiche restano nel modulo';

  @override
  String get openWithoutSave => 'Apri un terminale senza salvare';

  @override
  String get openTerminal => 'Apri un terminale';

  @override
  String get newHostTitle => 'Nuovo host';

  @override
  String get unsavedBanner => '● Modifiche non salvate';

  @override
  String get cancelChangesTip =>
      'Annulla le modifiche: il modulo torna alle impostazioni salvate';

  @override
  String fillBeforeSave(String fields) {
    return 'Da compilare prima di salvare: $fields';
  }

  @override
  String get displayName => 'Nome visualizzato';

  @override
  String get hostField => 'Host (nome o indirizzo IPv4 / IPv6)';

  @override
  String get userField => 'Utente';

  @override
  String get authTitle => 'Autenticazione';

  @override
  String get authInherit => 'Predefinita';

  @override
  String get authKey => 'Chiave SSH';

  @override
  String get authPassword => 'Password';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Chiavi di $dir';
  }

  @override
  String get privateKey => 'Chiave privata';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (conservata in $store; vuota: richiesta se la chiave ne ha una)';
  }

  @override
  String passwordLabel(String store) {
    return 'Password (conservata in $store; vuota: richiesta a ogni connessione)';
  }

  @override
  String get noPublicKey => 'nessuna chiave pubblica (.pub) accanto';

  @override
  String get copyPublicKey => 'Copia la chiave pubblica';

  @override
  String get publicKeyCopied => 'Chiave pubblica copiata';

  @override
  String get generateKey => 'Genera una nuova chiave';

  @override
  String inheritText(String value) {
    return 'Autenticazione predefinita, impostata in Impostazioni: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'chiave $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'chiavi standard di $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Prova $path, id_ecdsa poi id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Impronta del server:';

  @override
  String get fingerprintNone => 'salvata alla prima connessione';

  @override
  String fingerprintSeen(String date) {
    return '· vista il $date';
  }

  @override
  String get forwardsTitle => 'Inoltri di questo host (nella sessione SSH)';

  @override
  String get forwardsNone =>
      'Nessuno. Locale (-L): una porta di questa macchina verso un indirizzo visto dal server; remoto (-R): una porta del server verso questa macchina.';

  @override
  String get startupCommand => 'Comando all’avvio';

  @override
  String get jumpHost => 'Salto (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (secondi, 0: nessuno)';

  @override
  String get themeAndFont => 'Tema e carattere del terminale';

  @override
  String get themeNight => 'Notte';

  @override
  String get themeLight => 'Chiaro';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Locale -L';

  @override
  String get fwdRemote => 'Remoto -R';

  @override
  String get portHint => 'porta';

  @override
  String get destHostHint => 'host di destinazione';

  @override
  String get hostOnlyProblem => 'Solo l’host: la porta va nel campo a destra';

  @override
  String get removeForward => 'Elimina l’inoltro';

  @override
  String get missName => 'il nome visualizzato';

  @override
  String get missHost => 'l’host';

  @override
  String get missPort => 'una porta valida';

  @override
  String get missUser => 'l’utente';

  @override
  String get missKey => 'la chiave privata';

  @override
  String get missForwards =>
      'gli inoltri (porte da 1 a 65535, host di destinazione)';

  @override
  String get cardAccountTitle => 'Account VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token API (creato sul portale)';

  @override
  String get saveToken => 'Salva il token';

  @override
  String allowedPorts(String ports) {
    return 'Porte autorizzate: $ports';
  }

  @override
  String get anonymousMode =>
      'Modalità anonima (solo ssh, sessioni di 2 minuti)';

  @override
  String get tokenRemoved => 'Token eliminato';

  @override
  String tokenSaved(String store) {
    return 'Token salvato in $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote =>
      'Il resolver è ciò che pesa di più sulla velocità.';

  @override
  String get measuring => 'Misurazione…';

  @override
  String get measureAll => 'Misura tutto';

  @override
  String get enterResolverIp =>
      'Inserisci l’indirizzo IP del resolver, poi Invio';

  @override
  String get invalidIp => 'Indirizzo IP non valido';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip in uso';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistema ($addr)';
  }

  @override
  String get notFoundLower => 'non trovato';

  @override
  String get resolverCustom => 'Personalizzato';

  @override
  String get customHint => 'indirizzo IP del resolver, poi Invio';

  @override
  String get fasterResolver => 'Un resolver più veloce';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best risponde in media in $ms ms.\nQuello che usi, $current, $status.\n\nIl cambio riapre la sessione in corso.';
  }

  @override
  String get notMeasured => 'non è stato misurato';

  @override
  String answersIn(int ms) {
    return 'risponde in $ms ms';
  }

  @override
  String get answersBadly => 'non risponde correttamente';

  @override
  String staySame(String name) {
    return 'Resta su $name';
  }

  @override
  String switchTo(String name) {
    return 'Passa a $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistema ($addr)';
  }

  @override
  String get noReplyFilter => 'nessuna risposta (il tunnel è filtrato?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % persi';
  }

  @override
  String get cardSshAuth => 'Autenticazione SSH predefinita';

  @override
  String get sshAuthNote =>
      'Usata dagli host impostati su « Predefinita » (la scelta dei nuovi host).';

  @override
  String get cardApplication => 'Applicazione';

  @override
  String get launchAtLogin =>
      'Avvia all’accesso (finestra nascosta, tunnel in ascolto)';

  @override
  String get stayMenuBar =>
      'Resta nella barra dei menu alla chiusura della finestra';

  @override
  String get stayTray =>
      'Resta nell’area di notifica alla chiusura della finestra';

  @override
  String get autoReconnect =>
      'Riconnessione automatica se la sessione cade durante una connessione';

  @override
  String get notifyOnDrop => 'Notifica quando un tunnel o la sessione cade';

  @override
  String get cardAdvanced => 'Avanzate';

  @override
  String get parallel => 'In parallelo';

  @override
  String get maxRate => 'Richieste/s max';

  @override
  String get closeAfter => 'Chiudi la sessione dopo (min senza connessioni)';

  @override
  String get verboseLog => 'Registro dettagliato';

  @override
  String get advancedNote =>
      'Oltre 400 richieste al secondo, i resolver pubblici limitano l’indirizzo del server. La codifica si applica subito (la sessione viene riaperta); le altre impostazioni, alla prossima sessione.';

  @override
  String get resolverSystemName => 'Sistema';

  @override
  String get copiedClipboard => 'Copiato negli appunti';

  @override
  String get resume => 'Riprendi';

  @override
  String get reconnectPersistTip => 'Riconnettersi e ritrovare la sessione';

  @override
  String get reconnectTip => 'Riconnettersi';

  @override
  String detachedTitle(String name) {
    return 'Sessione « $name » staccata';
  }

  @override
  String detachedBody(String host) {
    return 'Continua su $host e può essere ripresa da dove l’hai lasciata.';
  }

  @override
  String get resumeSession => 'Riprendi la sessione';

  @override
  String get statusConnectingDirect => 'connessione diretta…';

  @override
  String get statusConnectingDns => 'connessione tramite il tunnel DNS…';

  @override
  String get statusViaDirect => 'SSH diretto, senza DNS';

  @override
  String get statusViaDns => 'tramite il tunnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · impronta verificata';
  }

  @override
  String statusPersistent(String name) {
    return 'sessione persistente « $name »';
  }

  @override
  String statusAnonCut(String time) {
    return 'connessione anonima interrotta tra $time';
  }

  @override
  String get statusEnded => 'sessione terminata';

  @override
  String statusDetached(String name) {
    return 'sessione « $name » staccata';
  }

  @override
  String get statusOnServer => 'continua sul server';

  @override
  String get statusFailed => 'connessione non riuscita';

  @override
  String get closeSshTip => 'Chiudi la sessione SSH';

  @override
  String endSessionTitle(String name) {
    return 'Terminare la sessione « $name »?';
  }

  @override
  String endSessionBody(String host) {
    return 'I programmi in esecuzione in questa sessione su $host saranno arrestati.';
  }

  @override
  String get endSessionNotConnected =>
      'La scheda non è connessa: verrà riaperta una connessione per farlo (password o passphrase richieste se non salvate). Se non riesce, la scheda viene chiusa comunque e la sessione può restare sul server.';

  @override
  String get endButton => 'Termina';

  @override
  String get detachButton => 'Stacca';

  @override
  String get detachTip =>
      'La scheda resta; la sessione continua sul server e potrà essere ripresa';

  @override
  String endTip(String name) {
    return 'Arresta la sessione « $name » sul server e chiude la scheda';
  }

  @override
  String get allTerminals => 'Tutti i terminali';

  @override
  String newTerminalTo(String host) {
    return 'Nuovo terminale verso $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Da compilare in Host SSH: $fields';
  }

  @override
  String get newTerminal => 'Nuovo terminale';

  @override
  String hostIncomplete(String host) {
    return '$host (da completare)';
  }

  @override
  String get noHostMenu => 'Nessun host: aggiungine in « Host SSH »';

  @override
  String get noSession => 'Nessuna sessione SSH aperta';

  @override
  String get chooseHostDirect =>
      'Scegli un host: connessione SSH diretta, senza il tunnel DNS.';

  @override
  String get chooseHostDns =>
      'Scegli un host: la connessione passa dal tunnel DNS.';

  @override
  String get manageHosts => 'Gestisci gli host';

  @override
  String get prevTerminals => 'Terminali precedenti';

  @override
  String get nextTerminals => 'Terminali successivi';

  @override
  String get toAdd => 'da completare';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sessione « $name » staccata: continua su $host e potrà essere ripresa (pulsante Riprendi).';
  }

  @override
  String sayDetached(String name) {
    return 'Sessione « $name » staccata: continua sul server e potrà essere ripresa (pulsante Riprendi).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connessione a $host:$port tramite il tunnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sessione SSH stabilita in $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sessione persistente « $name » ($tool): se la connessione si perde, continua sul server e sarà ripresa alla riconnessione.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. La sessione « $name » continua sul server: Riprendi la riapre (per $seconds s), il tuo token elimina il limite.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Disconnesso. La sessione « $name » continua sul server e potrà essere ripresa (pulsante Riprendi).';
  }

  @override
  String get sayConnectionLost => 'Connessione persa';

  @override
  String get sayEnded => 'Sessione terminata.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Per connessioni senza limite, inserisci il tuo token in Impostazioni › Account VPN-over-DNS e deseleziona « Modalità anonima ».';
  }

  @override
  String sayFailed(String error) {
    return 'Errore: $error';
  }

  @override
  String sayJump(String host) {
    return 'Salto tramite $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Connessione diretta a $host:$port (senza il tunnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Chiave non trovata: $path';
  }

  @override
  String askPassword(String host) {
    return 'Password di $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase della chiave $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Chiave $path illeggibile: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'La chiave di $host è cambiata!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Prima connessione a $host';
  }

  @override
  String get hostKeyChangedBody =>
      'La chiave presentata è diversa da quella salvata. Potrebbe trattarsi di un attacco (intercettazione) o di una reinstallazione del server.';

  @override
  String get hostKeyFirstBody =>
      'Verifica l’impronta della chiave del server prima di accettarla:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Salvata: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Inoltro locale 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Inoltro remoto della porta $port rifiutato dal server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Inoltro remoto porta $listen del server → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Inoltro $type $listen impossibile: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: rinuncia dopo $tries tentativi. La sessione « $name » continua sul server e potrà essere ripresa (pulsante Riprendi).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: riconnessione tra $delay s (tentativo $n/$total), la sessione continua sul server e sarà ripresa…';
  }

  @override
  String sayEnding(String name) {
    return 'Chiusura della sessione « $name » sul server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Chiusura della sessione « $name » sul server (nuova connessione)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Per terminare la sessione « $name » sul server, viene riaperta una connessione.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'La sessione « $name » su $host non ha potuto essere terminata ($error): la scheda è chiusa, ma può continuare sul server (riapparirà staccata alla prossima connessione a questo host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Riconnessione annullata. La sessione « $name » continua sul server e potrà essere ripresa (pulsante Riprendi).';
  }

  @override
  String sayResuming(String name) {
    return 'Ripresa della sessione « $name »…';
  }

  @override
  String get errTooManyJumps => 'troppi salti (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'In modalità anonima, ogni connessione viene interrotta dal server $seconds s dopo la sua apertura';
  }

  @override
  String logServiceError(String error) {
    return 'Servizio: $error';
  }

  @override
  String logStarting(int n) {
    return 'Avvio: $n tunnel all’avvio';
  }

  @override
  String logCannotStart(String error) {
    return 'Impossibile avviare il servizio: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Impostazioni rifiutate: $error';
  }

  @override
  String get logDirectOn =>
      'SSH diretto: le nuove connessioni SSH vanno direttamente agli host, senza il tunnel DNS';

  @override
  String get logDirectOff =>
      'SSH tramite DNS: le nuove connessioni SSH passano dal tunnel DNS';

  @override
  String get logTransportChanged =>
      'Resolver o codifica cambiati: la sessione viene riaperta con la nuova impostazione';

  @override
  String get errLocalPort => 'non è stato possibile aprire la porta locale';

  @override
  String logProbe(String encoding, String size) {
    return 'Verifica: $encoding $size scelto';
  }

  @override
  String logOpening(String resolver) {
    return 'Apertura della sessione DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sessione anonima $id aperta: solo ssh, $seconds s per connessione';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sessione $id aperta, porte autorizzate: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sessione chiusa per cambiare resolver o codifica: riapertura';

  @override
  String logSessionFailed(String reason) {
    return 'Sessione non riuscita: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sessione chiusa: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sessione anonima terminata: durata massima raggiunta. Inserisci il tuo token in Impostazioni › Account VPN-over-DNS per sessioni senza limite.';

  @override
  String get notifAnonEndedTitle => 'Sessione anonima terminata';

  @override
  String get notifAnonEndedBody =>
      'Durata massima della sessione anonima raggiunta. Con il tuo token (Impostazioni › Account VPN-over-DNS), le sessioni non hanno limiti.';

  @override
  String get notifDnsFailed => 'Connessione DNS impossibile';

  @override
  String get notifDnsClosed => 'Sessione DNS chiusa';

  @override
  String get logReconnecting => 'Riconnessione automatica…';

  @override
  String logServerMessage(String text) {
    return 'Messaggio del server: $text';
  }

  @override
  String get notifServerMessage => 'Messaggio del server VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel « $name » in ascolto su $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Ascolto impossibile su $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel non disponibile';

  @override
  String logStream(int stream, String target) {
    return 'Flusso $stream connesso a $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connessione a $target rifiutata dal server: $reason';
  }

  @override
  String get notifRefused => 'Connessione rifiutata';

  @override
  String logServiceStopped(String error) {
    return 'Servizio arrestato: $error';
  }

  @override
  String keyExists(String path) {
    return '$path esiste già: mantenuta (non sovrascritta)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen non è riuscito: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Chiave creata: $path';
  }

  @override
  String logTray(String error) {
    return 'Icona della barra dei menu non disponibile: $error';
  }

  @override
  String get trayConnectedAnon => '● Connesso · anonimo';

  @override
  String trayConnectedSession(String id) {
    return '● Connesso · sessione $id';
  }

  @override
  String get trayConnecting => '◌ Connessione…';

  @override
  String get trayIdle => '○ In standby';

  @override
  String trayQuota(String used, String limit) {
    return 'Traffico del mese: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Nessun tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Apri la finestra';

  @override
  String get trayQuit => 'Esci da VPN-over-DNS';

  @override
  String get storeWindows => 'Gestione credenziali';

  @override
  String get storeMac => 'Portachiavi';

  @override
  String get storeOther => 'portachiavi di sistema';

  @override
  String get persistToolsAuto => 'tmux, screen o zellij';

  @override
  String get shortcutCopy => 'Ctrl+Maiusc+C · Invio';

  @override
  String get shortcutPaste => 'Ctrl+Maiusc+V · Maiusc+Ins';
}
