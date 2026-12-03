// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hôtes SSH';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get tabLog => 'Journal';

  @override
  String get quotaReached => 'quota du mois atteint';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get edit => 'Modifier';

  @override
  String get paste => 'Coller';

  @override
  String get copy => 'Copier';

  @override
  String get close => 'Fermer';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accepter';

  @override
  String get refuse => 'Refuser';

  @override
  String get replaceKey => 'Remplacer la clé';

  @override
  String get none => 'Aucun';

  @override
  String get requiredField => 'Obligatoire';

  @override
  String get portRange => 'Port de 1 à 65535';

  @override
  String get add => '+ Ajouter';

  @override
  String get forget => 'Oublier';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'réception';

  @override
  String get legendUp => 'émission';

  @override
  String get stateConnected => 'Connecté';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonyme · $seconds s par connexion';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonyme · coupure $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id · $duration';
  }

  @override
  String get stateConnecting => 'Connexion…';

  @override
  String get stateProbing => 'sondage du résolveur';

  @override
  String get stateDirect => 'SSH direct';

  @override
  String get stateDirectSub => 'sans tunnel DNS · réseau routé';

  @override
  String get stateIdle => 'En veille';

  @override
  String get stateIdleSub => 'session ouverte à la première connexion';

  @override
  String get connect => 'Connecter';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get directTipIdle =>
      'Quand le réseau est routé vers Internet : les nouveaux terminaux SSH se connectent directement aux hôtes, sans passer par le DNS (bien plus rapide). Les tunnels de l’onglet Tunnels passent toujours par le DNS.';

  @override
  String get directTipBusy =>
      'Déconnectez d’abord la session DNS pour passer en SSH direct';

  @override
  String get directLabel => 'SSH direct, sans DNS (réseau routé)';

  @override
  String get windowMinute => 'Dernière minute';

  @override
  String get windowHour => 'Dernière heure';

  @override
  String get windowDay => 'Dernier jour';

  @override
  String get windowAll => 'Depuis le lancement';

  @override
  String get metricRtt => 'Aller-retour';

  @override
  String get metricLoss => 'Pertes';

  @override
  String get metricQps => 'Requêtes/s';

  @override
  String get metricInFlight => 'En vol';

  @override
  String get metricEncoding => 'Encodage';

  @override
  String get metricResolver => 'Résolveur';

  @override
  String get systemLower => 'système';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening en écoute · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connexions',
      one: '$n connexion',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Aucun tunnel en écoute';

  @override
  String get listeningLower => 'en écoute';

  @override
  String get quotaMonth => 'Trafic du mois';

  @override
  String get quotaNote =>
      'réception + émission dans le tunnel · remis à zéro le 1er du mois';

  @override
  String get gaugeUnit => 'KBIT/S · RÉCEPTION';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Débit : $down kbit/s en réception, $up kbit/s en émission';
  }

  @override
  String peakRate(String rate) {
    return 'pic $rate kbit/s';
  }

  @override
  String get appStopped => 'application arrêtée';

  @override
  String bytesB(String v) {
    return '$v o';
  }

  @override
  String bytesK(String v) {
    return '$v Ko';
  }

  @override
  String bytesM(String v) {
    return '$v Mo';
  }

  @override
  String bytesG(String v) {
    return '$v Go';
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
  String get encTitle => 'Encodage des réponses DNS';

  @override
  String get encIntro =>
      'Les données qui descendent du serveur voyagent dans les réponses DNS. L’encodage dit sous quelle forme. À chaque connexion, l’application essaie du plus efficace au plus tolérant et garde le premier que votre résolveur laisse passer intact.';

  @override
  String get encRowRaw => 'octets bruts : le plus rapide';

  @override
  String get encRowB64 =>
      'base64, si le résolveur abîme les octets non imprimables';

  @override
  String get encRowAaaa => 'adresses IPv6, si les réponses TXT sont filtrées';

  @override
  String get encRowA => 'adresses IPv4 : passe partout, le plus lent';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Débit. ';

  @override
  String get encThroughputBody =>
      'Les colonnes donnent les données utiles par réponse. Le débit descendant leur est à peu près proportionnel : à nombre de requêtes égal, txt-raw va environ 4,5 fois plus vite que a. Le sens montant (128 octets par requête) ne dépend pas de l’encodage.';

  @override
  String get enc1232Head => '1232 ou 512. ';

  @override
  String get enc1232Body =>
      'Taille de réponse que le chemin jusqu’à vous laisse passer : 1232 octets avec EDNS, 512 sinon (environ trois fois moins de débit).';

  @override
  String get encForceHead => 'Forcer un encodage ';

  @override
  String get encForceBody =>
      '(Réglages › Avancé) n’est utile que si « auto » choisit mal. Un encodage trop ambitieux pour le résolveur donne des pertes, ou pas de connexion du tout.';

  @override
  String get encNoSession =>
      'Pas de session ouverte : l’encodage sera choisi à la prochaine connexion.';

  @override
  String get welcome => 'Bienvenue dans VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Vos connexions TCP passent par le DNS, là où le reste est bloqué.';

  @override
  String get cardAccount => 'Avec mon compte';

  @override
  String get cardAccountText =>
      'Tous vos ports autorisés, sans limite de durée. Créez un jeton sur le portail, puis collez-le ici.';

  @override
  String get cardAnon => 'Essai anonyme';

  @override
  String get cardAnonText =>
      'Sans compte : ssh (port 22) uniquement, session coupée au bout de 2 minutes.';

  @override
  String get apiToken => 'Jeton d’API';

  @override
  String get noTokenYet =>
      'Pas encore de jeton ? Connectez-vous au portail https://www.vpnoverdns.com avec Google.';

  @override
  String get openPortal => 'Se connecter ou créer un compte';

  @override
  String get tokenRefusedTitle => 'Jeton refusé';

  @override
  String get tokenRefused =>
      'Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, puis enregistrez-le dans Réglages › Compte VPN-over-DNS, ou passez en mode anonyme.';

  @override
  String get anonInfo =>
      'L’essai anonyme ouvre une session de 2 minutes vers le port 22 de la machine de votre choix. Un compte gratuit lève ces limites.';

  @override
  String get pathTest => 'Test du chemin DNS';

  @override
  String get inProgress => 'en cours…';

  @override
  String testResult(String resolver, int ms) {
    return 'résolveur $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'pas de réponse';

  @override
  String get testingText =>
      'Quelques requêtes vers le serveur VPN-over-DNS à travers votre résolveur…';

  @override
  String get testOkText => 'Le serveur répond à travers votre résolveur.';

  @override
  String get testFailText =>
      'Votre résolveur ne relaie pas les requêtes du tunnel : choisissez-en un autre dans les réglages.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get tokenInvalid =>
      'Jeton invalide : il commence par vod3_ et vient du portail';

  @override
  String get permanentTunnels => 'Tunnels permanents';

  @override
  String get tunnelsIntro =>
      'Les tunnels « au démarrage » écoutent dès le lancement de l’application. La session DNS n’est ouverte qu’à la première connexion locale, puis refermée après quelques minutes sans connexion.';

  @override
  String get newTunnelButton => '+ Nouveau tunnel';

  @override
  String get noTunnelExample =>
      'Aucun tunnel. Exemple : port local 2222 vers mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '« $name » : votre compte n’autorise que les ports $ports (le port $port sera refusé). Les ports se règlent sur le portail.';
  }

  @override
  String get colName => 'Nom';

  @override
  String get colLocal => 'Écoute locale';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'Au démarrage';

  @override
  String get colState => 'État';

  @override
  String get colTraffic => 'Trafic';

  @override
  String get stoppedLower => 'arrêté';

  @override
  String get portBusy => 'port local occupé';

  @override
  String get errorLower => 'erreur';

  @override
  String cutSuffix(String time) {
    return ' · coupure $time';
  }

  @override
  String get deleteTunnelTitle => 'Supprimer le tunnel ?';

  @override
  String deleteTunnelBody(String name) {
    return '« $name » ne sera plus en écoute.';
  }

  @override
  String get newTunnelTitle => 'Nouveau tunnel';

  @override
  String get editTunnelTitle => 'Modifier le tunnel';

  @override
  String get tunnelNameHint => 'SSH maison';

  @override
  String get bindAddress => 'Adresse d’écoute';

  @override
  String get localPort => 'Port local';

  @override
  String get bindHelp =>
      '127.0.0.1 : cette machine seulement ; 0.0.0.0 : tout le réseau local.';

  @override
  String get destination => 'Destination (nom ou adresse)';

  @override
  String get listenAtStart => 'Écouter au démarrage de l’application';

  @override
  String get nameDestRequired => 'Nom et destination obligatoires';

  @override
  String get portsBetween => 'Ports entre 1 et 65535';

  @override
  String get copyForSupport => 'Copier pour le support';

  @override
  String get logCopied => 'Journal copié';

  @override
  String get searchLabel => 'Rechercher';

  @override
  String get searchHint => 'nom, adresse…';

  @override
  String get unnamed => '(sans nom)';

  @override
  String get unsavedChanges => 'Modifications non enregistrées';

  @override
  String get duplicateTip => 'Dupliquer l’hôte (nom suivi de #1, #2…)';

  @override
  String get deleteHostTip => 'Supprimer l’hôte';

  @override
  String get newHostButton => '+ Nouvel hôte';

  @override
  String importTip(String path) {
    return 'Importe les hôtes de $path';
  }

  @override
  String importButton(String path) {
    return 'Importer $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Ajoutez un hôte, ou importez votre $path.';
  }

  @override
  String get hostBase => 'Hôte';

  @override
  String get deleteHostTitle => 'Supprimer l’hôte ?';

  @override
  String deleteHostBody(String name) {
    return '« $name » et ses secrets enregistrés seront supprimés.';
  }

  @override
  String importNotFound(String path) {
    return '$path introuvable';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hôtes importés de $path',
      one: '$n hôte importé de $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Non';

  @override
  String get persistAuto => 'Auto (tmux, sinon screen, sinon zellij)';

  @override
  String get persistTitle => 'Session persistante sur le serveur';

  @override
  String get sessionName => 'Nom de la session';

  @override
  String get persistHelpOff =>
      'Avec une session persistante, vos programmes continuent sur le serveur quand la connexion est perdue, et la session peut être reprise : l’application se reconnecte toute seule et vous retrouvez votre écran.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Chaque terminal vers cet hôte a sa propre session sur le serveur : « $name-1 », « $name-2 »… (le premier numéro libre), créée si elle n’existe pas (la commande au démarrage n’est lancée qu’à sa création). Connexion perdue : reconnexion automatique, jusqu’à 8 tentatives sur 4 minutes. Un terminal fermé laisse sa session sur le serveur : le prochain terminal la retrouve. ${autoNote}Pour quitter sans fermer la session : détacher (tmux : Ctrl-b d, screen : Ctrl-a d, zellij : Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto prend le premier outil installé sur le serveur ; s’il n’y en a aucun, un shell normal.';

  @override
  String fillIn(String fields) {
    return 'À remplir : $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'À remplir (réglages enregistrés) : $fields';
  }

  @override
  String get openSavedTip =>
      'Ouvre le terminal avec les réglages enregistrés ; vos modifications restent dans le formulaire';

  @override
  String get openWithoutSave => 'Ouvrir un terminal sans enregistrer';

  @override
  String get openTerminal => 'Ouvrir un terminal';

  @override
  String get newHostTitle => 'Nouvel hôte';

  @override
  String get unsavedBanner => '● Modifications non enregistrées';

  @override
  String get cancelChangesTip =>
      'Annuler les modifications : le formulaire revient aux réglages enregistrés';

  @override
  String fillBeforeSave(String fields) {
    return 'À remplir avant d’enregistrer : $fields';
  }

  @override
  String get displayName => 'Nom affiché';

  @override
  String get hostField => 'Hôte (nom ou adresse IPv4 / IPv6)';

  @override
  String get userField => 'Utilisateur';

  @override
  String get authTitle => 'Authentification';

  @override
  String get authInherit => 'Par défaut';

  @override
  String get authKey => 'Clé SSH';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Clés de $dir';
  }

  @override
  String get privateKey => 'Clé privée';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (gardée dans le $store ; vide : demandée si la clé en a une)';
  }

  @override
  String passwordLabel(String store) {
    return 'Mot de passe (gardé dans le $store ; vide : demandé à chaque connexion)';
  }

  @override
  String get noPublicKey => 'pas de clé publique (.pub) à côté';

  @override
  String get copyPublicKey => 'Copier la clé publique';

  @override
  String get publicKeyCopied => 'Clé publique copiée';

  @override
  String get generateKey => 'Générer une nouvelle clé';

  @override
  String inheritText(String value) {
    return 'Authentification par défaut, réglée dans Réglages : $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'clé $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'clés standard de $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Essaie $path, id_ecdsa puis id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Empreinte du serveur :';

  @override
  String get fingerprintNone => 'enregistrée à la première connexion';

  @override
  String fingerprintSeen(String date) {
    return '· vue le $date';
  }

  @override
  String get forwardsTitle => 'Redirections de cet hôte (dans la session SSH)';

  @override
  String get forwardsNone =>
      'Aucune. Locale (-L) : un port de cette machine vers une adresse vue du serveur ; distante (-R) : un port du serveur vers cette machine.';

  @override
  String get startupCommand => 'Commande au démarrage';

  @override
  String get jumpHost => 'Rebond (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (secondes, 0 : aucun)';

  @override
  String get themeAndFont => 'Thème et police du terminal';

  @override
  String get themeNight => 'Nuit';

  @override
  String get themeLight => 'Clair';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size pt';
  }

  @override
  String get fwdLocal => 'Locale -L';

  @override
  String get fwdRemote => 'Distante -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'hôte de destination';

  @override
  String get hostOnlyProblem =>
      'L’hôte seul : le port va dans le champ de droite';

  @override
  String get removeForward => 'Supprimer la redirection';

  @override
  String get missName => 'le nom affiché';

  @override
  String get missHost => 'l’hôte';

  @override
  String get missPort => 'un port valide';

  @override
  String get missUser => 'l’utilisateur';

  @override
  String get missKey => 'la clé privée';

  @override
  String get missForwards =>
      'les redirections (ports de 1 à 65535, hôte de destination)';

  @override
  String get cardAccountTitle => 'Compte VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Jeton d’API (créé sur le portail)';

  @override
  String get saveToken => 'Enregistrer le jeton';

  @override
  String allowedPorts(String ports) {
    return 'Ports autorisés : $ports';
  }

  @override
  String get anonymousMode =>
      'Mode anonyme (ssh seulement, sessions de 2 minutes)';

  @override
  String get tokenRemoved => 'Jeton supprimé';

  @override
  String tokenSaved(String store) {
    return 'Jeton enregistré dans le $store';
  }

  @override
  String get cardResolver => 'Résolveur DNS';

  @override
  String get resolverNote => 'Le résolveur pèse le plus sur le débit.';

  @override
  String get measuring => 'Mesure…';

  @override
  String get measureAll => 'Tout mesurer';

  @override
  String get enterResolverIp =>
      'Saisissez l’adresse IP du résolveur, puis Entrée';

  @override
  String get invalidIp => 'Adresse IP invalide';

  @override
  String resolverUsed(String ip) {
    return 'Résolveur $ip utilisé';
  }

  @override
  String resolverSystem(String addr) {
    return 'Système ($addr)';
  }

  @override
  String get notFoundLower => 'introuvable';

  @override
  String get resolverCustom => 'Personnalisé';

  @override
  String get customHint => 'adresse IP du résolveur, puis Entrée';

  @override
  String get fasterResolver => 'Un résolveur plus rapide';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best répond en moyenne en $ms ms.\nCelui que vous utilisez, $current, $status.\n\nLe changement rouvre la session en cours.';
  }

  @override
  String get notMeasured => 'n’a pas été mesuré';

  @override
  String answersIn(int ms) {
    return 'répond en $ms ms';
  }

  @override
  String get answersBadly => 'ne répond pas correctement';

  @override
  String staySame(String name) {
    return 'Rester sur $name';
  }

  @override
  String switchTo(String name) {
    return 'Passer sur $name';
  }

  @override
  String systemNamed(String addr) {
    return 'système ($addr)';
  }

  @override
  String get noReplyFilter => 'aucune réponse (filtre le tunnel ?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % perdues';
  }

  @override
  String get cardSshAuth => 'Authentification SSH par défaut';

  @override
  String get sshAuthNote =>
      'Utilisée par les hôtes réglés sur « Par défaut » (le choix des nouveaux hôtes).';

  @override
  String get cardApplication => 'Application';

  @override
  String get launchAtLogin =>
      'Lancer à l’ouverture de session (fenêtre cachée, tunnels en écoute)';

  @override
  String get stayMenuBar =>
      'Rester dans la barre des menus à la fermeture de la fenêtre';

  @override
  String get stayTray =>
      'Rester dans la zone de notification à la fermeture de la fenêtre';

  @override
  String get autoReconnect =>
      'Reconnexion automatique si la session tombe pendant une connexion';

  @override
  String get notifyOnDrop => 'Notification quand un tunnel ou la session tombe';

  @override
  String get cardAdvanced => 'Avancé';

  @override
  String get parallel => 'En parallèle';

  @override
  String get maxRate => 'Requêtes/s max';

  @override
  String get closeAfter => 'Fermer la session après (min sans connexion)';

  @override
  String get verboseLog => 'Journal détaillé';

  @override
  String get advancedNote =>
      'Au-delà de 400 requêtes par seconde, les résolveurs publics brident l’adresse du serveur. L’encodage s’applique tout de suite (la session est rouverte) ; les autres réglages, à la prochaine session.';

  @override
  String get resolverSystemName => 'Système';

  @override
  String get copiedClipboard => 'Copié dans le presse-papiers';

  @override
  String get resume => 'Reprendre';

  @override
  String get reconnectPersistTip => 'Se reconnecter et retrouver la session';

  @override
  String get reconnectTip => 'Se reconnecter';

  @override
  String detachedTitle(String name) {
    return 'Session « $name » détachée';
  }

  @override
  String detachedBody(String host) {
    return 'Elle continue sur $host et peut être reprise là où vous l’avez laissée.';
  }

  @override
  String get resumeSession => 'Reprendre la session';

  @override
  String get statusConnectingDirect => 'connexion directe…';

  @override
  String get statusConnectingDns => 'connexion par le tunnel DNS…';

  @override
  String get statusViaDirect => 'SSH direct, sans DNS';

  @override
  String get statusViaDns => 'via le tunnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · empreinte vérifiée';
  }

  @override
  String statusPersistent(String name) {
    return 'session persistante « $name »';
  }

  @override
  String statusAnonCut(String time) {
    return 'connexion anonyme coupée dans $time';
  }

  @override
  String get statusEnded => 'session terminée';

  @override
  String statusDetached(String name) {
    return 'session « $name » détachée';
  }

  @override
  String get statusOnServer => 'elle continue sur le serveur';

  @override
  String get statusFailed => 'échec de la connexion';

  @override
  String get closeSshTip => 'Fermer la session SSH';

  @override
  String endSessionTitle(String name) {
    return 'Terminer la session « $name » ?';
  }

  @override
  String endSessionBody(String host) {
    return 'Les programmes qui tournent dans cette session sur $host seront arrêtés.';
  }

  @override
  String get endSessionNotConnected =>
      'L’onglet n’est pas connecté : une connexion sera rouverte pour cela (mot de passe ou passphrase demandés s’ils ne sont pas enregistrés). Si elle échoue, l’onglet est fermé quand même et la session peut rester sur le serveur.';

  @override
  String get endButton => 'Terminer';

  @override
  String get detachButton => 'Détacher';

  @override
  String get detachTip =>
      'L’onglet reste ; la session continue sur le serveur et pourra être reprise';

  @override
  String endTip(String name) {
    return 'Arrête la session « $name » sur le serveur et ferme l’onglet';
  }

  @override
  String get allTerminals => 'Tous les terminaux';

  @override
  String newTerminalTo(String host) {
    return 'Nouveau terminal vers $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'À remplir dans Hôtes SSH : $fields';
  }

  @override
  String get newTerminal => 'Nouveau terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (à compléter)';
  }

  @override
  String get noHostMenu => 'Aucun hôte : ajoutez-en dans « Hôtes SSH »';

  @override
  String get noSession => 'Aucune session SSH ouverte';

  @override
  String get chooseHostDirect =>
      'Choisissez un hôte : connexion SSH directe, sans le tunnel DNS.';

  @override
  String get chooseHostDns =>
      'Choisissez un hôte : la connexion passe par le tunnel DNS.';

  @override
  String get manageHosts => 'Gérer les hôtes';

  @override
  String get prevTerminals => 'Terminaux précédents';

  @override
  String get nextTerminals => 'Terminaux suivants';

  @override
  String get toAdd => 'à compléter';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Session « $name » détachée : elle continue sur $host et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayDetached(String name) {
    return 'Session « $name » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connexion à $host:$port par le tunnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Session SSH établie en $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Session persistante « $name » ($tool) : si la connexion est perdue, elle continue sur le serveur et sera reprise à la reconnexion.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. La session « $name » continue sur le serveur : Reprendre la rouvre (pour $seconds s), votre jeton supprime la limite.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Déconnecté. La session « $name » continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String get sayConnectionLost => 'Connexion perdue';

  @override
  String get sayEnded => 'Session terminée.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Pour des connexions sans limite, renseignez votre jeton dans Réglages › Compte VPN-over-DNS et décochez « Mode anonyme ».';
  }

  @override
  String sayFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String sayJump(String host) {
    return 'Rebond par $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Connexion directe à $host:$port (sans le tunnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Clé introuvable : $path';
  }

  @override
  String askPassword(String host) {
    return 'Mot de passe de $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase de la clé $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Clé $path illisible : $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'La clé de $host a changé !';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Première connexion à $host';
  }

  @override
  String get hostKeyChangedBody =>
      'La clé présentée diffère de celle enregistrée. C’est peut-être une attaque (interception) ou une réinstallation du serveur.';

  @override
  String get hostKeyFirstBody =>
      'Vérifiez l’empreinte de la clé du serveur avant de l’accepter :';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Enregistrée : $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirection locale 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirection distante du port $port refusée par le serveur';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirection distante port $listen du serveur → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirection $type $listen impossible : $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why : abandon après $tries tentatives. La session « $name » continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why : reconnexion dans $delay s (tentative $n/$total), la session continue sur le serveur et sera reprise…';
  }

  @override
  String sayEnding(String name) {
    return 'Fin de la session « $name » sur le serveur…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Fin de la session « $name » sur le serveur (nouvelle connexion)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Pour terminer la session « $name » sur le serveur, une connexion est rouverte.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'La session « $name » sur $host n’a pas pu être terminée ($error) : l’onglet est fermé, mais elle peut continuer sur le serveur (elle réapparaîtra détachée à la prochaine connexion à cet hôte).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnexion annulée. La session « $name » continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayResuming(String name) {
    return 'Reprise de la session « $name »…';
  }

  @override
  String get errTooManyJumps => 'trop de rebonds (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'En mode anonyme, chaque connexion est coupée par le serveur $seconds s après son ouverture';
  }

  @override
  String logServiceError(String error) {
    return 'Service : $error';
  }

  @override
  String logStarting(int n) {
    return 'Démarrage : $n tunnel(s) au démarrage';
  }

  @override
  String logCannotStart(String error) {
    return 'Impossible de démarrer le service : $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Réglages refusés : $error';
  }

  @override
  String get logDirectOn =>
      'SSH direct : les nouvelles connexions SSH vont directement aux hôtes, sans le tunnel DNS';

  @override
  String get logDirectOff =>
      'SSH par DNS : les nouvelles connexions SSH passent par le tunnel DNS';

  @override
  String get logTransportChanged =>
      'Résolveur ou encodage changé : la session est rouverte avec le nouveau réglage';

  @override
  String get errLocalPort => 'le port local n’a pas pu être ouvert';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondage : $encoding $size retenu';
  }

  @override
  String logOpening(String resolver) {
    return 'Ouverture de la session DNS (résolveur $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Session anonyme $id ouverte : ssh seulement, $seconds s par connexion';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id ouverte, ports autorisés : $ports';
  }

  @override
  String get logClosedForChange =>
      'Session fermée pour changer de résolveur ou d’encodage : réouverture';

  @override
  String logSessionFailed(String reason) {
    return 'Échec de la session : $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session fermée : $reason';
  }

  @override
  String get logAnonEnded =>
      'Session anonyme terminée : durée maximale atteinte. Renseignez votre jeton dans Réglages › Compte VPN-over-DNS pour des sessions sans limite.';

  @override
  String get notifAnonEndedTitle => 'Session anonyme terminée';

  @override
  String get notifAnonEndedBody =>
      'Durée maximale de la session anonyme atteinte. Avec votre jeton (Réglages › Compte VPN-over-DNS), les sessions n’ont pas de limite.';

  @override
  String get notifDnsFailed => 'Connexion DNS impossible';

  @override
  String get notifDnsClosed => 'Session DNS fermée';

  @override
  String get logReconnecting => 'Reconnexion automatique…';

  @override
  String logServerMessage(String text) {
    return 'Message du serveur : $text';
  }

  @override
  String get notifServerMessage => 'Message du serveur VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel « $name » en écoute sur $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Écoute impossible sur $bind : $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel indisponible';

  @override
  String logStream(int stream, String target) {
    return 'Flux $stream connecté à $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connexion à $target refusée par le serveur : $reason';
  }

  @override
  String get notifRefused => 'Connexion refusée';

  @override
  String logServiceStopped(String error) {
    return 'Service arrêté : $error';
  }

  @override
  String keyExists(String path) {
    return '$path existe déjà : gardée (pas écrasée)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen a échoué : $error';
  }

  @override
  String keyCreated(String path) {
    return 'Clé créée : $path';
  }

  @override
  String logTray(String error) {
    return 'Icône de la barre des menus indisponible : $error';
  }

  @override
  String get trayConnectedAnon => '● Connecté · anonyme';

  @override
  String trayConnectedSession(String id) {
    return '● Connecté · session $id';
  }

  @override
  String get trayConnecting => '◌ Connexion…';

  @override
  String get trayIdle => '○ En veille';

  @override
  String trayQuota(String used, String limit) {
    return 'Trafic du mois : $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Aucun tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port — $state';
  }

  @override
  String get trayOpenWindow => 'Ouvrir la fenêtre';

  @override
  String get trayQuit => 'Quitter VPN-over-DNS';

  @override
  String get storeWindows => 'Gestionnaire d’identification';

  @override
  String get storeMac => 'Trousseau';

  @override
  String get storeOther => 'trousseau du système';

  @override
  String get persistToolsAuto => 'tmux, screen ou zellij';

  @override
  String get shortcutCopy => 'Ctrl+Maj+C · Entrée';

  @override
  String get shortcutPaste => 'Ctrl+Maj+V · Maj+Inser';
}

/// The translations for French, as used in Canada (`fr_CA`).
class AppLocalizationsFrCa extends AppLocalizationsFr {
  AppLocalizationsFrCa() : super('fr_CA');

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hôtes SSH';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get tabLog => 'Journal';

  @override
  String get quotaReached => 'quota du mois atteint';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get edit => 'Modifier';

  @override
  String get paste => 'Coller';

  @override
  String get copy => 'Copier';

  @override
  String get close => 'Fermer';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accepter';

  @override
  String get refuse => 'Refuser';

  @override
  String get replaceKey => 'Remplacer la clé';

  @override
  String get none => 'Aucun';

  @override
  String get requiredField => 'Obligatoire';

  @override
  String get portRange => 'Port de 1 à 65535';

  @override
  String get add => '+ Ajouter';

  @override
  String get forget => 'Oublier';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'réception';

  @override
  String get legendUp => 'émission';

  @override
  String get stateConnected => 'Connecté';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonyme · $seconds s par connexion';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonyme · coupure $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id · $duration';
  }

  @override
  String get stateConnecting => 'Connexion…';

  @override
  String get stateProbing => 'sondage du résolveur';

  @override
  String get stateDirect => 'SSH direct';

  @override
  String get stateDirectSub => 'sans tunnel DNS · réseau routé';

  @override
  String get stateIdle => 'En veille';

  @override
  String get stateIdleSub => 'session ouverte à la première connexion';

  @override
  String get connect => 'Connecter';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get directTipIdle =>
      'Quand le réseau est routé vers Internet : les nouveaux terminaux SSH se connectent directement aux hôtes, sans passer par le DNS (bien plus rapide). Les tunnels de l’onglet Tunnels passent toujours par le DNS.';

  @override
  String get directTipBusy =>
      'Déconnectez d’abord la session DNS pour passer en SSH direct';

  @override
  String get directLabel => 'SSH direct, sans DNS (réseau routé)';

  @override
  String get windowMinute => 'Dernière minute';

  @override
  String get windowHour => 'Dernière heure';

  @override
  String get windowDay => 'Dernier jour';

  @override
  String get windowAll => 'Depuis le lancement';

  @override
  String get metricRtt => 'Aller-retour';

  @override
  String get metricLoss => 'Pertes';

  @override
  String get metricQps => 'Requêtes/s';

  @override
  String get metricInFlight => 'En vol';

  @override
  String get metricEncoding => 'Encodage';

  @override
  String get metricResolver => 'Résolveur';

  @override
  String get systemLower => 'système';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening en écoute · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connexions',
      one: '$n connexion',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Aucun tunnel en écoute';

  @override
  String get listeningLower => 'en écoute';

  @override
  String get quotaMonth => 'Trafic du mois';

  @override
  String get quotaNote =>
      'réception + émission dans le tunnel · remis à zéro le 1er du mois';

  @override
  String get gaugeUnit => 'KBIT/S · RÉCEPTION';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Débit : $down kbit/s en réception, $up kbit/s en émission';
  }

  @override
  String peakRate(String rate) {
    return 'pic $rate kbit/s';
  }

  @override
  String get appStopped => 'application arrêtée';

  @override
  String bytesB(String v) {
    return '$v o';
  }

  @override
  String bytesK(String v) {
    return '$v Ko';
  }

  @override
  String bytesM(String v) {
    return '$v Mo';
  }

  @override
  String bytesG(String v) {
    return '$v Go';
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
  String get encTitle => 'Encodage des réponses DNS';

  @override
  String get encIntro =>
      'Les données qui descendent du serveur voyagent dans les réponses DNS. L’encodage dit sous quelle forme. À chaque connexion, l’application essaie du plus efficace au plus tolérant et garde le premier que votre résolveur laisse passer intact.';

  @override
  String get encRowRaw => 'octets bruts : le plus rapide';

  @override
  String get encRowB64 =>
      'base64, si le résolveur abîme les octets non imprimables';

  @override
  String get encRowAaaa => 'adresses IPv6, si les réponses TXT sont filtrées';

  @override
  String get encRowA => 'adresses IPv4 : passe partout, le plus lent';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Débit. ';

  @override
  String get encThroughputBody =>
      'Les colonnes donnent les données utiles par réponse. Le débit descendant leur est à peu près proportionnel : à nombre de requêtes égal, txt-raw va environ 4,5 fois plus vite que a. Le sens montant (128 octets par requête) ne dépend pas de l’encodage.';

  @override
  String get enc1232Head => '1232 ou 512. ';

  @override
  String get enc1232Body =>
      'Taille de réponse que le chemin jusqu’à vous laisse passer : 1232 octets avec EDNS, 512 sinon (environ trois fois moins de débit).';

  @override
  String get encForceHead => 'Forcer un encodage ';

  @override
  String get encForceBody =>
      '(Réglages › Avancé) n’est utile que si « auto » choisit mal. Un encodage trop ambitieux pour le résolveur donne des pertes, ou pas de connexion du tout.';

  @override
  String get encNoSession =>
      'Pas de session ouverte : l’encodage sera choisi à la prochaine connexion.';

  @override
  String get welcome => 'Bienvenue dans VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Vos connexions TCP passent par le DNS, là où le reste est bloqué.';

  @override
  String get cardAccount => 'Avec mon compte';

  @override
  String get cardAccountText =>
      'Tous vos ports autorisés, sans limite de durée. Créez un jeton sur le portail, puis collez-le ici.';

  @override
  String get cardAnon => 'Essai anonyme';

  @override
  String get cardAnonText =>
      'Sans compte : ssh (port 22) uniquement, session coupée au bout de 2 minutes.';

  @override
  String get apiToken => 'Jeton d’API';

  @override
  String get noTokenYet =>
      'Pas encore de jeton? Connectez-vous au portail https://www.vpnoverdns.com avec Google.';

  @override
  String get openPortal => 'Se connecter ou créer un compte';

  @override
  String get tokenRefusedTitle => 'Jeton refusé';

  @override
  String get tokenRefused =>
      'Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, puis enregistrez-le dans Réglages › Compte VPN-over-DNS, ou passez en mode anonyme.';

  @override
  String get anonInfo =>
      'L’essai anonyme ouvre une session de 2 minutes vers le port 22 de la machine de votre choix. Un compte gratuit lève ces limites.';

  @override
  String get pathTest => 'Test du chemin DNS';

  @override
  String get inProgress => 'en cours…';

  @override
  String testResult(String resolver, int ms) {
    return 'résolveur $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'pas de réponse';

  @override
  String get testingText =>
      'Quelques requêtes vers le serveur VPN-over-DNS à travers votre résolveur…';

  @override
  String get testOkText => 'Le serveur répond à travers votre résolveur.';

  @override
  String get testFailText =>
      'Votre résolveur ne relaie pas les requêtes du tunnel : choisissez-en un autre dans les réglages.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get tokenInvalid =>
      'Jeton invalide : il commence par vod3_ et vient du portail';

  @override
  String get permanentTunnels => 'Tunnels permanents';

  @override
  String get tunnelsIntro =>
      'Les tunnels « au démarrage » écoutent dès le lancement de l’application. La session DNS n’est ouverte qu’à la première connexion locale, puis refermée après quelques minutes sans connexion.';

  @override
  String get newTunnelButton => '+ Nouveau tunnel';

  @override
  String get noTunnelExample =>
      'Aucun tunnel. Exemple : port local 2222 vers mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '« $name » : votre compte n’autorise que les ports $ports (le port $port sera refusé). Les ports se règlent sur le portail.';
  }

  @override
  String get colName => 'Nom';

  @override
  String get colLocal => 'Écoute locale';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'Au démarrage';

  @override
  String get colState => 'État';

  @override
  String get colTraffic => 'Trafic';

  @override
  String get stoppedLower => 'arrêté';

  @override
  String get portBusy => 'port local occupé';

  @override
  String get errorLower => 'erreur';

  @override
  String cutSuffix(String time) {
    return ' · coupure $time';
  }

  @override
  String get deleteTunnelTitle => 'Supprimer le tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '« $name » ne sera plus en écoute.';
  }

  @override
  String get newTunnelTitle => 'Nouveau tunnel';

  @override
  String get editTunnelTitle => 'Modifier le tunnel';

  @override
  String get tunnelNameHint => 'SSH maison';

  @override
  String get bindAddress => 'Adresse d’écoute';

  @override
  String get localPort => 'Port local';

  @override
  String get bindHelp =>
      '127.0.0.1 : cette machine seulement; 0.0.0.0 : tout le réseau local.';

  @override
  String get destination => 'Destination (nom ou adresse)';

  @override
  String get listenAtStart => 'Écouter au démarrage de l’application';

  @override
  String get nameDestRequired => 'Nom et destination obligatoires';

  @override
  String get portsBetween => 'Ports entre 1 et 65535';

  @override
  String get copyForSupport => 'Copier pour le soutien technique';

  @override
  String get logCopied => 'Journal copié';

  @override
  String get searchLabel => 'Rechercher';

  @override
  String get searchHint => 'nom, adresse…';

  @override
  String get unnamed => '(sans nom)';

  @override
  String get unsavedChanges => 'Modifications non enregistrées';

  @override
  String get duplicateTip => 'Dupliquer l’hôte (nom suivi de #1, #2…)';

  @override
  String get deleteHostTip => 'Supprimer l’hôte';

  @override
  String get newHostButton => '+ Nouvel hôte';

  @override
  String importTip(String path) {
    return 'Importe les hôtes de $path';
  }

  @override
  String importButton(String path) {
    return 'Importer $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Ajoutez un hôte, ou importez votre $path.';
  }

  @override
  String get hostBase => 'Hôte';

  @override
  String get deleteHostTitle => 'Supprimer l’hôte?';

  @override
  String deleteHostBody(String name) {
    return '« $name » et ses secrets enregistrés seront supprimés.';
  }

  @override
  String importNotFound(String path) {
    return '$path introuvable';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hôtes importés de $path',
      one: '$n hôte importé de $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Non';

  @override
  String get persistAuto => 'Auto (tmux, sinon screen, sinon zellij)';

  @override
  String get persistTitle => 'Session persistante sur le serveur';

  @override
  String get sessionName => 'Nom de la session';

  @override
  String get persistHelpOff =>
      'Avec une session persistante, vos programmes continuent sur le serveur quand la connexion est perdue, et la session peut être reprise : l’application se reconnecte toute seule et vous retrouvez votre écran.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Chaque terminal vers cet hôte a sa propre session sur le serveur : « $name-1 », « $name-2 »… (le premier numéro libre), créée si elle n’existe pas (la commande au démarrage n’est lancée qu’à sa création). Connexion perdue : reconnexion automatique, jusqu’à 8 tentatives sur 4 minutes. Un terminal fermé laisse sa session sur le serveur : le prochain terminal la retrouve. ${autoNote}Pour quitter sans fermer la session : détacher (tmux : Ctrl-b d, screen : Ctrl-a d, zellij : Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto prend le premier outil installé sur le serveur; s’il n’y en a aucun, un shell normal.';

  @override
  String fillIn(String fields) {
    return 'À remplir : $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'À remplir (réglages enregistrés) : $fields';
  }

  @override
  String get openSavedTip =>
      'Ouvre le terminal avec les réglages enregistrés; vos modifications restent dans le formulaire';

  @override
  String get openWithoutSave => 'Ouvrir un terminal sans enregistrer';

  @override
  String get openTerminal => 'Ouvrir un terminal';

  @override
  String get newHostTitle => 'Nouvel hôte';

  @override
  String get unsavedBanner => '● Modifications non enregistrées';

  @override
  String get cancelChangesTip =>
      'Annuler les modifications : le formulaire revient aux réglages enregistrés';

  @override
  String fillBeforeSave(String fields) {
    return 'À remplir avant d’enregistrer : $fields';
  }

  @override
  String get displayName => 'Nom affiché';

  @override
  String get hostField => 'Hôte (nom ou adresse IPv4 / IPv6)';

  @override
  String get userField => 'Utilisateur';

  @override
  String get authTitle => 'Authentification';

  @override
  String get authInherit => 'Par défaut';

  @override
  String get authKey => 'Clé SSH';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Clés de $dir';
  }

  @override
  String get privateKey => 'Clé privée';

  @override
  String passphraseLabel(String store) {
    return 'Phrase de passe (gardée dans le $store; vide : demandée si la clé en a une)';
  }

  @override
  String passwordLabel(String store) {
    return 'Mot de passe (gardé dans le $store; vide : demandé à chaque connexion)';
  }

  @override
  String get noPublicKey => 'pas de clé publique (.pub) à côté';

  @override
  String get copyPublicKey => 'Copier la clé publique';

  @override
  String get publicKeyCopied => 'Clé publique copiée';

  @override
  String get generateKey => 'Générer une nouvelle clé';

  @override
  String inheritText(String value) {
    return 'Authentification par défaut, réglée dans Réglages : $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'clé $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'clés standard de $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Essaie $path, id_ecdsa puis id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Empreinte du serveur :';

  @override
  String get fingerprintNone => 'enregistrée à la première connexion';

  @override
  String fingerprintSeen(String date) {
    return '· vue le $date';
  }

  @override
  String get forwardsTitle => 'Redirections de cet hôte (dans la session SSH)';

  @override
  String get forwardsNone =>
      'Aucune. Locale (-L) : un port de cette machine vers une adresse vue du serveur; distante (-R) : un port du serveur vers cette machine.';

  @override
  String get startupCommand => 'Commande au démarrage';

  @override
  String get jumpHost => 'Rebond (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (secondes, 0 : aucun)';

  @override
  String get themeAndFont => 'Thème et police du terminal';

  @override
  String get themeNight => 'Nuit';

  @override
  String get themeLight => 'Clair';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size pt';
  }

  @override
  String get fwdLocal => 'Locale -L';

  @override
  String get fwdRemote => 'Distante -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'hôte de destination';

  @override
  String get hostOnlyProblem =>
      'L’hôte seul : le port va dans le champ de droite';

  @override
  String get removeForward => 'Supprimer la redirection';

  @override
  String get missName => 'le nom affiché';

  @override
  String get missHost => 'l’hôte';

  @override
  String get missPort => 'un port valide';

  @override
  String get missUser => 'l’utilisateur';

  @override
  String get missKey => 'la clé privée';

  @override
  String get missForwards =>
      'les redirections (ports de 1 à 65535, hôte de destination)';

  @override
  String get cardAccountTitle => 'Compte VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Jeton d’API (créé sur le portail)';

  @override
  String get saveToken => 'Enregistrer le jeton';

  @override
  String allowedPorts(String ports) {
    return 'Ports autorisés : $ports';
  }

  @override
  String get anonymousMode =>
      'Mode anonyme (ssh seulement, sessions de 2 minutes)';

  @override
  String get tokenRemoved => 'Jeton supprimé';

  @override
  String tokenSaved(String store) {
    return 'Jeton enregistré dans le $store';
  }

  @override
  String get cardResolver => 'Résolveur DNS';

  @override
  String get resolverNote => 'Le résolveur pèse le plus sur le débit.';

  @override
  String get measuring => 'Mesure…';

  @override
  String get measureAll => 'Tout mesurer';

  @override
  String get enterResolverIp => 'Entrez l’adresse IP du résolveur, puis Entrée';

  @override
  String get invalidIp => 'Adresse IP invalide';

  @override
  String resolverUsed(String ip) {
    return 'Résolveur $ip utilisé';
  }

  @override
  String resolverSystem(String addr) {
    return 'Système ($addr)';
  }

  @override
  String get notFoundLower => 'introuvable';

  @override
  String get resolverCustom => 'Personnalisé';

  @override
  String get customHint => 'adresse IP du résolveur, puis Entrée';

  @override
  String get fasterResolver => 'Un résolveur plus rapide';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best répond en moyenne en $ms ms.\nCelui que vous utilisez, $current, $status.\n\nLe changement rouvre la session en cours.';
  }

  @override
  String get notMeasured => 'n’a pas été mesuré';

  @override
  String answersIn(int ms) {
    return 'répond en $ms ms';
  }

  @override
  String get answersBadly => 'ne répond pas correctement';

  @override
  String staySame(String name) {
    return 'Rester sur $name';
  }

  @override
  String switchTo(String name) {
    return 'Passer sur $name';
  }

  @override
  String systemNamed(String addr) {
    return 'système ($addr)';
  }

  @override
  String get noReplyFilter => 'aucune réponse (filtre le tunnel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % perdues';
  }

  @override
  String get cardSshAuth => 'Authentification SSH par défaut';

  @override
  String get sshAuthNote =>
      'Utilisée par les hôtes réglés sur « Par défaut » (le choix des nouveaux hôtes).';

  @override
  String get cardApplication => 'Application';

  @override
  String get launchAtLogin =>
      'Lancer à l’ouverture de session (fenêtre cachée, tunnels en écoute)';

  @override
  String get stayMenuBar =>
      'Rester dans la barre des menus à la fermeture de la fenêtre';

  @override
  String get stayTray =>
      'Rester dans la zone de notification à la fermeture de la fenêtre';

  @override
  String get autoReconnect =>
      'Reconnexion automatique si la session tombe pendant une connexion';

  @override
  String get notifyOnDrop => 'Notification quand un tunnel ou la session tombe';

  @override
  String get cardAdvanced => 'Avancé';

  @override
  String get parallel => 'En parallèle';

  @override
  String get maxRate => 'Requêtes/s max';

  @override
  String get closeAfter => 'Fermer la session après (min sans connexion)';

  @override
  String get verboseLog => 'Journal détaillé';

  @override
  String get advancedNote =>
      'Au-delà de 400 requêtes par seconde, les résolveurs publics brident l’adresse du serveur. L’encodage s’applique tout de suite (la session est rouverte); les autres réglages, à la prochaine session.';

  @override
  String get resolverSystemName => 'Système';

  @override
  String get copiedClipboard => 'Copié dans le presse-papiers';

  @override
  String get resume => 'Reprendre';

  @override
  String get reconnectPersistTip => 'Se reconnecter et retrouver la session';

  @override
  String get reconnectTip => 'Se reconnecter';

  @override
  String detachedTitle(String name) {
    return 'Session « $name » détachée';
  }

  @override
  String detachedBody(String host) {
    return 'Elle continue sur $host et peut être reprise là où vous l’avez laissée.';
  }

  @override
  String get resumeSession => 'Reprendre la session';

  @override
  String get statusConnectingDirect => 'connexion directe…';

  @override
  String get statusConnectingDns => 'connexion par le tunnel DNS…';

  @override
  String get statusViaDirect => 'SSH direct, sans DNS';

  @override
  String get statusViaDns => 'via le tunnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · empreinte vérifiée';
  }

  @override
  String statusPersistent(String name) {
    return 'session persistante « $name »';
  }

  @override
  String statusAnonCut(String time) {
    return 'connexion anonyme coupée dans $time';
  }

  @override
  String get statusEnded => 'session terminée';

  @override
  String statusDetached(String name) {
    return 'session « $name » détachée';
  }

  @override
  String get statusOnServer => 'elle continue sur le serveur';

  @override
  String get statusFailed => 'échec de la connexion';

  @override
  String get closeSshTip => 'Fermer la session SSH';

  @override
  String endSessionTitle(String name) {
    return 'Terminer la session « $name »?';
  }

  @override
  String endSessionBody(String host) {
    return 'Les programmes qui tournent dans cette session sur $host seront arrêtés.';
  }

  @override
  String get endSessionNotConnected =>
      'L’onglet n’est pas connecté : une connexion sera rouverte pour cela (mot de passe ou phrase de passe demandés s’ils ne sont pas enregistrés). Si elle échoue, l’onglet est fermé quand même et la session peut rester sur le serveur.';

  @override
  String get endButton => 'Terminer';

  @override
  String get detachButton => 'Détacher';

  @override
  String get detachTip =>
      'L’onglet reste; la session continue sur le serveur et pourra être reprise';

  @override
  String endTip(String name) {
    return 'Arrête la session « $name » sur le serveur et ferme l’onglet';
  }

  @override
  String get allTerminals => 'Tous les terminaux';

  @override
  String newTerminalTo(String host) {
    return 'Nouveau terminal vers $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'À remplir dans Hôtes SSH : $fields';
  }

  @override
  String get newTerminal => 'Nouveau terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (à compléter)';
  }

  @override
  String get noHostMenu => 'Aucun hôte : ajoutez-en dans « Hôtes SSH »';

  @override
  String get noSession => 'Aucune session SSH ouverte';

  @override
  String get chooseHostDirect =>
      'Choisissez un hôte : connexion SSH directe, sans le tunnel DNS.';

  @override
  String get chooseHostDns =>
      'Choisissez un hôte : la connexion passe par le tunnel DNS.';

  @override
  String get manageHosts => 'Gérer les hôtes';

  @override
  String get prevTerminals => 'Terminaux précédents';

  @override
  String get nextTerminals => 'Terminaux suivants';

  @override
  String get toAdd => 'à compléter';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Session « $name » détachée : elle continue sur $host et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayDetached(String name) {
    return 'Session « $name » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connexion à $host:$port par le tunnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Session SSH établie en $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Session persistante « $name » ($tool) : si la connexion est perdue, elle continue sur le serveur et sera reprise à la reconnexion.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. La session « $name » continue sur le serveur : Reprendre la rouvre (pour $seconds s), votre jeton supprime la limite.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Déconnecté. La session « $name » continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String get sayConnectionLost => 'Connexion perdue';

  @override
  String get sayEnded => 'Session terminée.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Pour des connexions sans limite, renseignez votre jeton dans Réglages › Compte VPN-over-DNS et décochez « Mode anonyme ».';
  }

  @override
  String sayFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String sayJump(String host) {
    return 'Rebond par $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Connexion directe à $host:$port (sans le tunnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Clé introuvable : $path';
  }

  @override
  String askPassword(String host) {
    return 'Mot de passe de $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Phrase de passe de la clé $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Clé $path illisible : $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'La clé de $host a changé!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Première connexion à $host';
  }

  @override
  String get hostKeyChangedBody =>
      'La clé présentée diffère de celle enregistrée. C’est peut-être une attaque (interception) ou une réinstallation du serveur.';

  @override
  String get hostKeyFirstBody =>
      'Vérifiez l’empreinte de la clé du serveur avant de l’accepter :';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Enregistrée : $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirection locale 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirection distante du port $port refusée par le serveur';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirection distante port $listen du serveur → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirection $type $listen impossible : $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why : abandon après $tries tentatives. La session « $name » continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why : reconnexion dans $delay s (tentative $n/$total), la session continue sur le serveur et sera reprise…';
  }

  @override
  String sayEnding(String name) {
    return 'Fin de la session « $name » sur le serveur…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Fin de la session « $name » sur le serveur (nouvelle connexion)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Pour terminer la session « $name » sur le serveur, une connexion est rouverte.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'La session « $name » sur $host n’a pas pu être terminée ($error) : l’onglet est fermé, mais elle peut continuer sur le serveur (elle réapparaîtra détachée à la prochaine connexion à cet hôte).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnexion annulée. La session « $name » continue sur le serveur et pourra être reprise (bouton Reprendre).';
  }

  @override
  String sayResuming(String name) {
    return 'Reprise de la session « $name »…';
  }

  @override
  String get errTooManyJumps => 'trop de rebonds (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'En mode anonyme, chaque connexion est coupée par le serveur $seconds s après son ouverture';
  }

  @override
  String logServiceError(String error) {
    return 'Service : $error';
  }

  @override
  String logStarting(int n) {
    return 'Démarrage : $n tunnel(s) au démarrage';
  }

  @override
  String logCannotStart(String error) {
    return 'Impossible de démarrer le service : $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Réglages refusés : $error';
  }

  @override
  String get logDirectOn =>
      'SSH direct : les nouvelles connexions SSH vont directement aux hôtes, sans le tunnel DNS';

  @override
  String get logDirectOff =>
      'SSH par DNS : les nouvelles connexions SSH passent par le tunnel DNS';

  @override
  String get logTransportChanged =>
      'Résolveur ou encodage changé : la session est rouverte avec le nouveau réglage';

  @override
  String get errLocalPort => 'le port local n’a pas pu être ouvert';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondage : $encoding $size retenu';
  }

  @override
  String logOpening(String resolver) {
    return 'Ouverture de la session DNS (résolveur $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Session anonyme $id ouverte : ssh seulement, $seconds s par connexion';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id ouverte, ports autorisés : $ports';
  }

  @override
  String get logClosedForChange =>
      'Session fermée pour changer de résolveur ou d’encodage : réouverture';

  @override
  String logSessionFailed(String reason) {
    return 'Échec de la session : $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session fermée : $reason';
  }

  @override
  String get logAnonEnded =>
      'Session anonyme terminée : durée maximale atteinte. Renseignez votre jeton dans Réglages › Compte VPN-over-DNS pour des sessions sans limite.';

  @override
  String get notifAnonEndedTitle => 'Session anonyme terminée';

  @override
  String get notifAnonEndedBody =>
      'Durée maximale de la session anonyme atteinte. Avec votre jeton (Réglages › Compte VPN-over-DNS), les sessions n’ont pas de limite.';

  @override
  String get notifDnsFailed => 'Connexion DNS impossible';

  @override
  String get notifDnsClosed => 'Session DNS fermée';

  @override
  String get logReconnecting => 'Reconnexion automatique…';

  @override
  String logServerMessage(String text) {
    return 'Message du serveur : $text';
  }

  @override
  String get notifServerMessage => 'Message du serveur VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel « $name » en écoute sur $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Écoute impossible sur $bind : $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel indisponible';

  @override
  String logStream(int stream, String target) {
    return 'Flux $stream connecté à $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connexion à $target refusée par le serveur : $reason';
  }

  @override
  String get notifRefused => 'Connexion refusée';

  @override
  String logServiceStopped(String error) {
    return 'Service arrêté : $error';
  }

  @override
  String keyExists(String path) {
    return '$path existe déjà : gardée (pas écrasée)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen a échoué : $error';
  }

  @override
  String keyCreated(String path) {
    return 'Clé créée : $path';
  }

  @override
  String logTray(String error) {
    return 'Icône de la barre des menus indisponible : $error';
  }

  @override
  String get trayConnectedAnon => '● Connecté · anonyme';

  @override
  String trayConnectedSession(String id) {
    return '● Connecté · session $id';
  }

  @override
  String get trayConnecting => '◌ Connexion…';

  @override
  String get trayIdle => '○ En veille';

  @override
  String trayQuota(String used, String limit) {
    return 'Trafic du mois : $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Aucun tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port — $state';
  }

  @override
  String get trayOpenWindow => 'Ouvrir la fenêtre';

  @override
  String get trayQuit => 'Quitter VPN-over-DNS';

  @override
  String get storeWindows => 'Gestionnaire d’identification';

  @override
  String get storeMac => 'Trousseau';

  @override
  String get storeOther => 'trousseau du système';

  @override
  String get persistToolsAuto => 'tmux, screen ou zellij';

  @override
  String get shortcutCopy => 'Ctrl+Maj+C · Entrée';

  @override
  String get shortcutPaste => 'Ctrl+Maj+V · Maj+Inser';
}
