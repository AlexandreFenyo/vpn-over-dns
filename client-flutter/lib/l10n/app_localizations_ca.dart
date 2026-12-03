// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Amfitrions SSH';

  @override
  String get tabTunnels => 'Túnels';

  @override
  String get tabSettings => 'Ajustos';

  @override
  String get tabLog => 'Registre';

  @override
  String get quotaReached => 'quota del mes assolida';

  @override
  String get cancel => 'Cancel·la';

  @override
  String get save => 'Desa';

  @override
  String get delete => 'Elimina';

  @override
  String get edit => 'Edita';

  @override
  String get paste => 'Enganxa';

  @override
  String get copy => 'Copia';

  @override
  String get close => 'Tanca';

  @override
  String get ok => 'D’acord';

  @override
  String get accept => 'Accepta';

  @override
  String get refuse => 'Rebutja';

  @override
  String get replaceKey => 'Substitueix la clau';

  @override
  String get none => 'Cap';

  @override
  String get requiredField => 'Obligatori';

  @override
  String get portRange => 'Port d’1 a 65535';

  @override
  String get add => '+ Afegeix';

  @override
  String get forget => 'Oblida';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'recepció';

  @override
  String get legendUp => 'emissió';

  @override
  String get stateConnected => 'Connectat';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anònim · $seconds s per connexió';
  }

  @override
  String stateAnonCut(String time) {
    return 'anònim · tall $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sessió $id · $duration';
  }

  @override
  String get stateConnecting => 'Connexió…';

  @override
  String get stateProbing => 'sondeig del resolutor';

  @override
  String get stateDirect => 'SSH directe';

  @override
  String get stateDirectSub => 'sense túnel DNS · xarxa encaminada';

  @override
  String get stateIdle => 'En repòs';

  @override
  String get stateIdleSub => 'sessió oberta en la primera connexió';

  @override
  String get connect => 'Connecta';

  @override
  String get disconnect => 'Desconnecta';

  @override
  String get directTipIdle =>
      'Quan la xarxa està encaminada cap a Internet: els terminals SSH nous es connecten directament als amfitrions, sense passar pel DNS (molt més ràpid). Els túnels de la pestanya Túnels sempre passen pel DNS.';

  @override
  String get directTipBusy =>
      'Desconnecteu primer la sessió DNS per passar a SSH directe';

  @override
  String get directLabel => 'SSH directe, sense DNS (xarxa encaminada)';

  @override
  String get windowMinute => 'Darrer minut';

  @override
  String get windowHour => 'Darrera hora';

  @override
  String get windowDay => 'Darrer dia';

  @override
  String get windowAll => 'Des de l’inici';

  @override
  String get metricRtt => 'Anada i tornada';

  @override
  String get metricLoss => 'Pèrdues';

  @override
  String get metricQps => 'Sol·licituds/s';

  @override
  String get metricInFlight => 'En vol';

  @override
  String get metricEncoding => 'Codificació';

  @override
  String get metricResolver => 'Resolutor';

  @override
  String get systemLower => 'sistema';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening a l’escolta · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connexions',
      one: '$n connexió',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Cap túnel a l’escolta';

  @override
  String get listeningLower => 'a l’escolta';

  @override
  String get quotaMonth => 'Trànsit del mes';

  @override
  String get quotaNote =>
      'recepció + emissió pel túnel · es posa a zero l’1 del mes';

  @override
  String get gaugeUnit => 'KBIT/S · RECEPCIÓ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Cabal: $down kbit/s en recepció, $up kbit/s en emissió';
  }

  @override
  String peakRate(String rate) {
    return 'punta $rate kbit/s';
  }

  @override
  String get appStopped => 'aplicació aturada';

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
  String get encTitle => 'Codificació de les respostes DNS';

  @override
  String get encIntro =>
      'Les dades que baixen del servidor viatgen dins de respostes DNS. La codificació diu en quina forma. A cada connexió, l’aplicació prova de la més eficient a la més tolerant i es queda amb la primera que el vostre resolutor deixa passar intacta.';

  @override
  String get encRowRaw => 'bytes en brut: el més ràpid';

  @override
  String get encRowB64 =>
      'base64, si el resolutor malmet els bytes no imprimibles';

  @override
  String get encRowAaaa => 'adreces IPv6, si les respostes TXT es filtren';

  @override
  String get encRowA => 'adreces IPv4: passa per tot arreu, el més lent';

  @override
  String get encType => 'Tipus';

  @override
  String get encThroughputHead => 'Cabal. ';

  @override
  String get encThroughputBody =>
      'Les columnes donen les dades útils per resposta. El cabal de baixada és més o menys proporcional: amb el mateix nombre de sol·licituds, txt-raw va unes 4,5 vegades més de pressa que a. El sentit de pujada (128 bytes per sol·licitud) no depèn de la codificació.';

  @override
  String get enc1232Head => '1232 o 512. ';

  @override
  String get enc1232Body =>
      'Mida de resposta que el camí fins a vosaltres deixa passar: 1232 bytes amb EDNS, 512 si no (aproximadament tres vegades menys de cabal).';

  @override
  String get encForceHead => 'Forçar una codificació ';

  @override
  String get encForceBody =>
      '(Ajustos › Avançat) només és útil si «auto» tria malament. Una codificació massa ambiciosa per al resolutor provoca pèrdues, o cap connexió.';

  @override
  String get encNoSession =>
      'Cap sessió oberta: la codificació es triarà en la pròxima connexió.';

  @override
  String get welcome => 'Us donem la benvinguda a VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Les vostres connexions TCP passen pel DNS, allà on tota la resta està bloquejat.';

  @override
  String get cardAccount => 'Amb el meu compte';

  @override
  String get cardAccountText =>
      'Tots els ports autoritzats, sense límit de durada. Creeu un token al portal i enganxeu-lo aquí.';

  @override
  String get cardAnon => 'Prova anònima';

  @override
  String get cardAnonText =>
      'Sense compte: només ssh (port 22), sessió tallada als 2 minuts.';

  @override
  String get apiToken => 'Token d’API';

  @override
  String get noTokenYet =>
      'Encara no teniu cap token? Inicieu la sessió al portal https://www.vpnoverdns.com amb Google.';

  @override
  String get openPortal => 'Inicia la sessió o crea un compte';

  @override
  String get tokenRefusedTitle => 'Testimoni rebutjat';

  @override
  String get tokenRefused =>
      'Aquest testimoni ja no és vàlid: s’ha suprimit, o s’ha suprimit el vostre compte. Creeu-ne un de nou al portal i deseu-lo a Ajustos › Compte de VPN-over-DNS, o passeu al mode anònim.';

  @override
  String get anonInfo =>
      'La prova anònima obre una sessió de 2 minuts cap al port 22 de la màquina que trieu. Un compte gratuït elimina aquests límits.';

  @override
  String get pathTest => 'Prova del camí DNS';

  @override
  String get inProgress => 'en curs…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolutor $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'sense resposta';

  @override
  String get testingText =>
      'Unes quantes sol·licituds al servidor VPN-over-DNS a través del vostre resolutor…';

  @override
  String get testOkText => 'El servidor respon a través del vostre resolutor.';

  @override
  String get testFailText =>
      'El vostre resolutor no retransmet les sol·licituds del túnel: trieu-ne un altre als ajustos.';

  @override
  String get continueButton => 'Continua';

  @override
  String get tokenInvalid =>
      'Token no vàlid: comença per vod3_ i ve del portal';

  @override
  String get permanentTunnels => 'Túnels permanents';

  @override
  String get tunnelsIntro =>
      'Els túnels «a l’inici» escolten des que s’inicia l’aplicació. La sessió DNS només s’obre en la primera connexió local i es tanca després d’uns quants minuts sense connexió.';

  @override
  String get newTunnelButton => '+ Túnel nou';

  @override
  String get noTunnelExample =>
      'Cap túnel. Exemple: port local 2222 cap a mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: el vostre compte només autoritza els ports $ports (el port $port serà rebutjat). Els ports es configuren al portal.';
  }

  @override
  String get colName => 'Nom';

  @override
  String get colLocal => 'Escolta local';

  @override
  String get colDest => 'Destinació';

  @override
  String get colAuto => 'A l’inici';

  @override
  String get colState => 'Estat';

  @override
  String get colTraffic => 'Trànsit';

  @override
  String get stoppedLower => 'aturat';

  @override
  String get portBusy => 'port local ocupat';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · tall $time';
  }

  @override
  String get deleteTunnelTitle => 'Voleu eliminar el túnel?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» ja no estarà a l’escolta.';
  }

  @override
  String get newTunnelTitle => 'Túnel nou';

  @override
  String get editTunnelTitle => 'Edita el túnel';

  @override
  String get tunnelNameHint => 'SSH de casa';

  @override
  String get bindAddress => 'Adreça d’escolta';

  @override
  String get localPort => 'Port local';

  @override
  String get bindHelp =>
      '127.0.0.1: només aquesta màquina; 0.0.0.0: tota la xarxa local.';

  @override
  String get destination => 'Destinació (nom o adreça)';

  @override
  String get listenAtStart => 'Escolta a l’inici de l’aplicació';

  @override
  String get nameDestRequired => 'El nom i la destinació són obligatoris';

  @override
  String get portsBetween => 'Ports entre 1 i 65535';

  @override
  String get copyForSupport => 'Copia per al suport';

  @override
  String get logCopied => 'Registre copiat';

  @override
  String get searchLabel => 'Cerca';

  @override
  String get searchHint => 'nom, adreça…';

  @override
  String get unnamed => '(sense nom)';

  @override
  String get unsavedChanges => 'Canvis sense desar';

  @override
  String get duplicateTip => 'Duplica l’amfitrió (nom seguit de #1, #2…)';

  @override
  String get deleteHostTip => 'Elimina l’amfitrió';

  @override
  String get newHostButton => '+ Amfitrió nou';

  @override
  String importTip(String path) {
    return 'Importa els amfitrions de $path';
  }

  @override
  String importButton(String path) {
    return 'Importa $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Afegiu un amfitrió o importeu $path.';
  }

  @override
  String get hostBase => 'Amfitrió';

  @override
  String get deleteHostTitle => 'Voleu eliminar l’amfitrió?';

  @override
  String deleteHostBody(String name) {
    return '«$name» i els seus secrets desats s’eliminaran.';
  }

  @override
  String importNotFound(String path) {
    return 'No s’ha trobat $path';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n amfitrions importats de $path',
      one: '$n amfitrió importat de $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, si no screen, si no zellij)';

  @override
  String get persistTitle => 'Sessió persistent al servidor';

  @override
  String get sessionName => 'Nom de la sessió';

  @override
  String get persistHelpOff =>
      'Amb una sessió persistent, els vostres programes continuen al servidor quan es perd la connexió, i la sessió es pot reprendre: l’aplicació es torna a connectar sola i recupereu la pantalla.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Cada terminal cap a aquest amfitrió té la seva pròpia sessió al servidor: «$name-1», «$name-2»… (el primer número lliure), creada si no existeix (l’ordre d’inici només s’executa en crear-la). Connexió perduda: reconnexió automàtica, fins a 8 intents en 4 minuts. Un terminal tancat deixa la seva sessió al servidor: el pròxim terminal la retroba. ${autoNote}Per sortir sense tancar la sessió: separa (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto tria la primera eina instal·lada al servidor; si no n’hi ha cap, un shell normal.';

  @override
  String fillIn(String fields) {
    return 'Cal omplir: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Cal omplir (ajustos desats): $fields';
  }

  @override
  String get openSavedTip =>
      'Obre el terminal amb els ajustos desats; els vostres canvis es queden al formulari';

  @override
  String get openWithoutSave => 'Obre un terminal sense desar';

  @override
  String get openTerminal => 'Obre un terminal';

  @override
  String get newHostTitle => 'Amfitrió nou';

  @override
  String get unsavedBanner => '● Canvis sense desar';

  @override
  String get cancelChangesTip =>
      'Cancel·la els canvis: el formulari torna als ajustos desats';

  @override
  String fillBeforeSave(String fields) {
    return 'Cal omplir abans de desar: $fields';
  }

  @override
  String get displayName => 'Nom mostrat';

  @override
  String get hostField => 'Amfitrió (nom o adreça IPv4 / IPv6)';

  @override
  String get userField => 'Usuari';

  @override
  String get authTitle => 'Autenticació';

  @override
  String get authInherit => 'Per defecte';

  @override
  String get authKey => 'Clau SSH';

  @override
  String get authPassword => 'Contrasenya';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Claus de $dir';
  }

  @override
  String get privateKey => 'Clau privada';

  @override
  String passphraseLabel(String store) {
    return 'Frase de contrasenya (desada a «$store»; buit: es demana si la clau en té)';
  }

  @override
  String passwordLabel(String store) {
    return 'Contrasenya (desada a «$store»; buit: es demana a cada connexió)';
  }

  @override
  String get noPublicKey => 'no hi ha clau pública (.pub) al costat';

  @override
  String get copyPublicKey => 'Copia la clau pública';

  @override
  String get publicKeyCopied => 'Clau pública copiada';

  @override
  String get generateKey => 'Genera una clau nova';

  @override
  String inheritText(String value) {
    return 'Autenticació per defecte, definida als Ajustos: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'clau $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'claus estàndard de $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Prova $path, després id_ecdsa i id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Empremta del servidor:';

  @override
  String get fingerprintNone => 'desada en la primera connexió';

  @override
  String fingerprintSeen(String date) {
    return '· vista el $date';
  }

  @override
  String get forwardsTitle =>
      'Redireccions d’aquest amfitrió (dins de la sessió SSH)';

  @override
  String get forwardsNone =>
      'Cap. Local (-L): un port d’aquesta màquina cap a una adreça vista des del servidor; remota (-R): un port del servidor cap a aquesta màquina.';

  @override
  String get startupCommand => 'Ordre d’inici';

  @override
  String get jumpHost => 'Salt (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (segons, 0: cap)';

  @override
  String get themeAndFont => 'Tema i tipus de lletra del terminal';

  @override
  String get themeNight => 'Nit';

  @override
  String get themeLight => 'Clar';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size punts';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remota -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'amfitrió de destinació';

  @override
  String get hostOnlyProblem =>
      'Només l’amfitrió: el port va al camp de la dreta';

  @override
  String get removeForward => 'Elimina la redirecció';

  @override
  String get missName => 'el nom mostrat';

  @override
  String get missHost => 'l’amfitrió';

  @override
  String get missPort => 'un port vàlid';

  @override
  String get missUser => 'l’usuari';

  @override
  String get missKey => 'la clau privada';

  @override
  String get missForwards =>
      'les redireccions (ports d’1 a 65535, amfitrió de destinació)';

  @override
  String get cardAccountTitle => 'Compte de VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token d’API (creat al portal)';

  @override
  String get saveToken => 'Desa el token';

  @override
  String allowedPorts(String ports) {
    return 'Ports autoritzats: $ports';
  }

  @override
  String get anonymousMode => 'Mode anònim (només ssh, sessions de 2 minuts)';

  @override
  String get tokenRemoved => 'Token eliminat';

  @override
  String tokenSaved(String store) {
    return 'Token desat a «$store»';
  }

  @override
  String get cardResolver => 'Resolutor DNS';

  @override
  String get resolverNote => 'El resolutor és el que més pesa en el cabal.';

  @override
  String get measuring => 'Mesurant…';

  @override
  String get measureAll => 'Mesura-ho tot';

  @override
  String get enterResolverIp =>
      'Introduïu l’adreça IP del resolutor i premeu Retorn';

  @override
  String get invalidIp => 'Adreça IP no vàlida';

  @override
  String resolverUsed(String ip) {
    return 'Resolutor $ip en ús';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistema ($addr)';
  }

  @override
  String get notFoundLower => 'no trobat';

  @override
  String get resolverCustom => 'Personalitzat';

  @override
  String get customHint => 'adreça IP del resolutor, després Retorn';

  @override
  String get fasterResolver => 'Un resolutor més ràpid';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best respon de mitjana en $ms ms.\nEl que feu servir, $current, $status.\n\nEl canvi torna a obrir la sessió en curs.';
  }

  @override
  String get notMeasured => 'no s’ha mesurat';

  @override
  String answersIn(int ms) {
    return 'respon en $ms ms';
  }

  @override
  String get answersBadly => 'no respon correctament';

  @override
  String staySame(String name) {
    return 'Queda’t amb $name';
  }

  @override
  String switchTo(String name) {
    return 'Canvia a $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistema ($addr)';
  }

  @override
  String get noReplyFilter => 'sense resposta (el túnel es filtra?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % perdudes';
  }

  @override
  String get cardSshAuth => 'Autenticació SSH per defecte';

  @override
  String get sshAuthNote =>
      'Feta servir pels amfitrions configurats a «Per defecte» (l’opció dels amfitrions nous).';

  @override
  String get cardApplication => 'Aplicació';

  @override
  String get launchAtLogin =>
      'Obre en iniciar la sessió (finestra oculta, túnels a l’escolta)';

  @override
  String get stayMenuBar => 'Queda’t a la barra de menús en tancar la finestra';

  @override
  String get stayTray =>
      'Queda’t a l’àrea de notificacions en tancar la finestra';

  @override
  String get autoReconnect =>
      'Reconnexió automàtica si la sessió cau durant una connexió';

  @override
  String get notifyOnDrop => 'Notificació quan cau un túnel o la sessió';

  @override
  String get cardAdvanced => 'Avançat';

  @override
  String get parallel => 'En paral·lel';

  @override
  String get maxRate => 'Sol·licituds/s màx.';

  @override
  String get closeAfter => 'Tanca la sessió després de (min sense connexió)';

  @override
  String get verboseLog => 'Registre detallat';

  @override
  String get advancedNote =>
      'Per sobre de 400 sol·licituds per segon, els resolutors públics limiten l’adreça del servidor. La codificació s’aplica a l’instant (la sessió es torna a obrir); els altres ajustos, a la pròxima sessió.';

  @override
  String get resolverSystemName => 'Sistema';

  @override
  String get copiedClipboard => 'Copiat al porta-retalls';

  @override
  String get resume => 'Reprèn';

  @override
  String get reconnectPersistTip => 'Torna a connectar i recupera la sessió';

  @override
  String get reconnectTip => 'Torna a connectar';

  @override
  String detachedTitle(String name) {
    return 'Sessió «$name» separada';
  }

  @override
  String detachedBody(String host) {
    return 'Continua a $host i es pot reprendre allà on l’heu deixada.';
  }

  @override
  String get resumeSession => 'Reprèn la sessió';

  @override
  String get statusConnectingDirect => 'connexió directa…';

  @override
  String get statusConnectingDns => 'connexió pel túnel DNS…';

  @override
  String get statusViaDirect => 'SSH directe, sense DNS';

  @override
  String get statusViaDns => 'pel túnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · empremta verificada';
  }

  @override
  String statusPersistent(String name) {
    return 'sessió persistent «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'connexió anònima tallada d’aquí a $time';
  }

  @override
  String get statusEnded => 'sessió acabada';

  @override
  String statusDetached(String name) {
    return 'sessió «$name» separada';
  }

  @override
  String get statusOnServer => 'continua al servidor';

  @override
  String get statusFailed => 'ha fallat la connexió';

  @override
  String get closeSshTip => 'Tanca la sessió SSH';

  @override
  String endSessionTitle(String name) {
    return 'Voleu acabar la sessió «$name»?';
  }

  @override
  String endSessionBody(String host) {
    return 'Els programes que s’executen en aquesta sessió a $host s’aturaran.';
  }

  @override
  String get endSessionNotConnected =>
      'La pestanya no està connectada: es tornarà a obrir una connexió per fer-ho (es demanen la contrasenya o la frase de contrasenya si no estan desades). Si falla, la pestanya es tanca igualment i la sessió pot quedar al servidor.';

  @override
  String get endButton => 'Acaba';

  @override
  String get detachButton => 'Separa';

  @override
  String get detachTip =>
      'La pestanya es queda; la sessió continua al servidor i es podrà reprendre';

  @override
  String endTip(String name) {
    return 'Atura la sessió «$name» al servidor i tanca la pestanya';
  }

  @override
  String get allTerminals => 'Tots els terminals';

  @override
  String newTerminalTo(String host) {
    return 'Terminal nou cap a $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Cal omplir a Amfitrions SSH: $fields';
  }

  @override
  String get newTerminal => 'Terminal nou';

  @override
  String hostIncomplete(String host) {
    return '$host (per completar)';
  }

  @override
  String get noHostMenu => 'Cap amfitrió: afegiu-ne a «Amfitrions SSH»';

  @override
  String get noSession => 'Cap sessió SSH oberta';

  @override
  String get chooseHostDirect =>
      'Trieu un amfitrió: connexió SSH directa, sense el túnel DNS.';

  @override
  String get chooseHostDns =>
      'Trieu un amfitrió: la connexió passa pel túnel DNS.';

  @override
  String get manageHosts => 'Gestiona els amfitrions';

  @override
  String get prevTerminals => 'Terminals anteriors';

  @override
  String get nextTerminals => 'Terminals següents';

  @override
  String get toAdd => 'per completar';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sessió «$name» separada: continua a $host i es podrà reprendre (botó Reprèn).';
  }

  @override
  String sayDetached(String name) {
    return 'Sessió «$name» separada: continua al servidor i es podrà reprendre (botó Reprèn).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connexió a $host:$port pel túnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sessió SSH establerta en $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sessió persistent «$name» ($tool): si es perd la connexió, continua al servidor i es reprendrà en tornar a connectar.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. La sessió «$name» continua al servidor: Reprèn la reobre (durant $seconds s), el vostre token elimina el límit.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Desconnectat. La sessió «$name» continua al servidor i es podrà reprendre (botó Reprèn).';
  }

  @override
  String get sayConnectionLost => 'Connexió perduda';

  @override
  String get sayEnded => 'Sessió acabada.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Per a connexions sense límit, introduïu el vostre token a Ajustos › Compte VPN-over-DNS i desmarqueu «Mode anònim».';
  }

  @override
  String sayFailed(String error) {
    return 'Error: $error';
  }

  @override
  String sayJump(String host) {
    return 'Salt per $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Connexió directa a $host:$port (sense el túnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Clau no trobada: $path';
  }

  @override
  String askPassword(String host) {
    return 'Contrasenya de $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Frase de contrasenya de la clau $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Clau $path il·legible: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'La clau de $host ha canviat!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Primera connexió a $host';
  }

  @override
  String get hostKeyChangedBody =>
      'La clau presentada difereix de la desada. Potser és un atac (interceptació) o una reinstal·lació del servidor.';

  @override
  String get hostKeyFirstBody =>
      'Comproveu l’empremta de la clau del servidor abans d’acceptar-la:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Desada: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirecció local 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirecció remota del port $port rebutjada pel servidor';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirecció remota del port $listen del servidor → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirecció $type $listen impossible: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: renúncia després de $tries intents. La sessió «$name» continua al servidor i es podrà reprendre (botó Reprèn).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconnexió d’aquí a $delay s (intent $n/$total), la sessió continua al servidor i es reprendrà…';
  }

  @override
  String sayEnding(String name) {
    return 'Finalització de la sessió «$name» al servidor…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Finalització de la sessió «$name» al servidor (connexió nova)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Per acabar la sessió «$name» al servidor, es torna a obrir una connexió.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'La sessió «$name» a $host no s’ha pogut acabar ($error): la pestanya s’ha tancat, però la sessió pot continuar al servidor (reapareixerà separada en la pròxima connexió a aquest amfitrió).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnexió cancel·lada. La sessió «$name» continua al servidor i es podrà reprendre (botó Reprèn).';
  }

  @override
  String sayResuming(String name) {
    return 'Represa de la sessió «$name»…';
  }

  @override
  String get errTooManyJumps => 'massa salts (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'En mode anònim, el servidor talla cada connexió $seconds s després d’haver-la oberta';
  }

  @override
  String logServiceError(String error) {
    return 'Servei: $error';
  }

  @override
  String logStarting(int n) {
    return 'Inici: $n túnel(s) a l’inici';
  }

  @override
  String logCannotStart(String error) {
    return 'No es pot iniciar el servei: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Ajustos rebutjats: $error';
  }

  @override
  String get logDirectOn =>
      'SSH directe: les noves connexions SSH van directament als amfitrions, sense el túnel DNS';

  @override
  String get logDirectOff =>
      'SSH per DNS: les noves connexions SSH passen pel túnel DNS';

  @override
  String get logTransportChanged =>
      'Resolutor o codificació canviats: la sessió es torna a obrir amb el nou ajust';

  @override
  String get errLocalPort => 'no s’ha pogut obrir el port local';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondeig: $encoding $size triat';
  }

  @override
  String logOpening(String resolver) {
    return 'Obertura de la sessió DNS (resolutor $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sessió anònima $id oberta: només ssh, $seconds s per connexió';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sessió $id oberta, ports autoritzats: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sessió tancada per canviar de resolutor o de codificació: reobertura';

  @override
  String logSessionFailed(String reason) {
    return 'Ha fallat la sessió: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sessió tancada: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sessió anònima acabada: s’ha assolit la durada màxima. Introduïu el vostre token a Ajustos › Compte VPN-over-DNS per tenir sessions sense límit.';

  @override
  String get notifAnonEndedTitle => 'Sessió anònima acabada';

  @override
  String get notifAnonEndedBody =>
      'S’ha assolit la durada màxima de la sessió anònima. Amb el vostre token (Ajustos › Compte VPN-over-DNS), les sessions no tenen límit.';

  @override
  String get notifDnsFailed => 'Connexió DNS impossible';

  @override
  String get notifDnsClosed => 'Sessió DNS tancada';

  @override
  String get logReconnecting => 'Reconnexió automàtica…';

  @override
  String logServerMessage(String text) {
    return 'Missatge del servidor: $text';
  }

  @override
  String get notifServerMessage => 'Missatge del servidor VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Túnel «$name» a l’escolta a $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Escolta impossible a $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Túnel no disponible';

  @override
  String logStream(int stream, String target) {
    return 'Flux $stream connectat a $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connexió a $target rebutjada pel servidor: $reason';
  }

  @override
  String get notifRefused => 'Connexió rebutjada';

  @override
  String logServiceStopped(String error) {
    return 'Servei aturat: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ja existeix: conservada (no sobreescrita)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ha fallat: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Clau creada: $path';
  }

  @override
  String logTray(String error) {
    return 'La icona de la barra de menús no està disponible: $error';
  }

  @override
  String get trayConnectedAnon => '● Connectat · anònim';

  @override
  String trayConnectedSession(String id) {
    return '● Connectat · sessió $id';
  }

  @override
  String get trayConnecting => '◌ Connexió…';

  @override
  String get trayIdle => '○ En repòs';

  @override
  String trayQuota(String used, String limit) {
    return 'Trànsit del mes: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Cap túnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Obre la finestra';

  @override
  String get trayQuit => 'Surt de VPN-over-DNS';

  @override
  String get storeWindows => 'Gestor de credencials';

  @override
  String get storeMac => 'Clauer';

  @override
  String get storeOther => 'clauer del sistema';

  @override
  String get persistToolsAuto => 'tmux, screen o zellij';

  @override
  String get shortcutCopy => 'Ctrl+Maj+C · Intro';

  @override
  String get shortcutPaste => 'Ctrl+Maj+V · Maj+Ins';
}
