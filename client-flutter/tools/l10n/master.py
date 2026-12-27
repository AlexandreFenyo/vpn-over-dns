# Master list of the user-visible strings of the two GUI applications (Flutter and SwiftUI).
# French is the source language. Messages use ICU syntax with named placeholders ({name});
# plurals are whole-message ICU plurals: {n, plural, one{# item} other{# items}}.
#
# E(id, fr, args=None, sw=None, note=None, flutter=True)
#   args    placeholder name -> 's' (string) or 'd' (integer), in order of appearance in the Swift code
#   sw      None: not used by the Swift app; True: the Swift key is the French text (placeholders -> %@ / %lld,
#           in the order of the args dict)
#   flutter False: only used by the Swift app
# The generators (gen_arb.py, gen_xcstrings.py) read this file and translations/<locale>.json.

M = []


def E(id, fr, args=None, sw=None, note=None, flutter=True):
    M.append(dict(id=id, fr=fr, args=args or {}, sw=sw, note=note, flutter=flutter))


# ---------------------------------------------------------------- shared words and tabs
E('tabTerminal', 'Terminal', sw=True, note='tab title')
E('tabHosts', 'Hôtes SSH', sw=True, note='tab title: saved SSH servers (hosts)')
E('tabTunnels', 'Tunnels', sw=True, note='tab title; also a section title (port forwards through DNS)')
E('tabSettings', 'Réglages', sw=True, note='tab title: settings')
E('tabLog', 'Journal', sw=True, note='tab title: event log')
E('quotaReached', 'quota du mois atteint', sw=True, note='small red text: monthly traffic quota reached')
E('cancel', 'Annuler', sw=True)
E('save', 'Enregistrer', sw=True)
E('delete', 'Supprimer', sw=True)
E('edit', 'Modifier', sw=True, note='tooltip of a button editing an item')
E('paste', 'Coller', sw=True)
E('copy', 'Copier', note='context menu')
E('close', 'Fermer')
E('ok', 'OK', sw=True)
E('accept', 'Accepter', sw=True)
E('refuse', 'Refuser', sw=True)
E('replaceKey', 'Remplacer la clé', sw=True, note='button: replace the stored server host key')
E('none', 'Aucun', sw=True)
E('requiredField', 'Obligatoire', sw=True, note='short validation message of a required field')
E('portRange', 'Port de 1 à 65535', sw=True)
E('add', '+ Ajouter', sw=True)
E('forget', 'Oublier', sw=True, note='button: forget the stored host key fingerprint')
E('port', 'Port', sw=True)

# ---------------------------------------------------------------- left panel (state, gauge, metrics)
E('legendDown', 'réception', sw=True, note='legend of the download rate (lowercase)')
E('legendUp', 'émission', sw=True, note='legend of the upload rate (lowercase)')
E('stateConnected', 'Connecté', sw=True, note='state pill')
E('stateAnonPerConn', 'anonyme · {seconds} s par connexion', {'seconds': 'd'}, sw=True,
  note='anonymous mode: each connection is cut by the server after N seconds')
E('stateAnonCut', 'anonyme · coupure {time}', {'time': 's'}, sw=True,
  note='anonymous mode: the next connection will be cut in m:ss')
E('stateSession', 'session {id} · {duration}', {'id': 's', 'duration': 's'}, sw=True,
  note='DNS tunnel session number and its duration')
E('stateConnecting', 'Connexion…', sw=True)
E('stateProbing', 'sondage du résolveur', sw=True, note='probing the DNS resolver capabilities')
E('stateDirect', 'SSH direct', sw=True)
E('stateDirectSub', 'sans tunnel DNS · réseau routé', sw=True)
E('stateIdle', 'En veille', sw=True, note='state pill: no session open')
E('stateIdleSub', 'session ouverte à la première connexion', sw=True)
E('connect', 'Connecter', sw=True, note='button')
E('disconnect', 'Déconnecter', sw=True, note='button')
E('directTipIdle',
  'Quand le réseau est routé vers Internet : les nouveaux terminaux SSH se connectent directement aux hôtes, '
  'sans passer par le DNS (bien plus rapide). Les tunnels de l’onglet Tunnels passent toujours par le DNS.',
  sw=True, note='tooltip')
E('directTipBusy', 'Déconnectez d’abord la session DNS pour passer en SSH direct', sw=True, note='tooltip')
E('directLabel', 'SSH direct, sans DNS (réseau routé)', sw=True, note='switch label')
E('windowMinute', 'Dernière minute', sw=True)
E('windowHour', 'Dernière heure', sw=True)
E('windowDay', 'Dernier jour', sw=True)
E('windowAll', 'Depuis le lancement', sw=True, note='graph window: since the application was launched')
E('metricRtt', 'Aller-retour', sw=True, note='metric tile: round-trip time')
E('metricLoss', 'Pertes', sw=True, note='metric tile: packet loss')
E('metricQps', 'Requêtes/s', sw=True, note='metric tile: DNS queries per second')
E('metricInFlight', 'En vol', sw=True, note='metric tile: queries in flight')
E('metricEncoding', 'Encodage', sw=True, note='metric tile and setting: how the server data is encoded in DNS answers')
E('metricResolver', 'Résolveur', sw=True, note='metric tile: DNS resolver')
E('systemLower', 'système', sw=True, note='lowercase: the system resolver')
E('tunnelsSummary', '{listening} en écoute · {connections}', {'listening': 'd', 'connections': 's'}, sw=True,
  note='{listening}: number of tunnels listening; {connections}: text like "2 connexions"')
E('connectionsCount', '{n, plural, one{# connexion} other{# connexions}}', {'n': 'd'}, sw=True,
  note='number of open connections')
E('noTunnelListening', 'Aucun tunnel en écoute', sw=True)
E('listeningLower', 'en écoute', sw=True, note='lowercase: a tunnel is listening on its local port')
E('quotaMonth', 'Trafic du mois', sw=True)
E('quotaNote', 'réception + émission dans le tunnel · remis à zéro le 1er du mois', sw=True)
E('gaugeUnit', 'KBIT/S · RÉCEPTION', sw=True, note='UPPERCASE label under the speed gauge digits; keep short')
E('gaugeSemantics', 'Débit : {down} kbit/s en réception, {up} kbit/s en émission', {'down': 's', 'up': 's'}, sw=True,
  note='accessibility label')
E('peakRate', 'pic {rate} kbit/s', {'rate': 's'}, sw=True, note='graph tooltip: peak rate')
E('appStopped', 'application arrêtée', sw=True, note='graph tooltip: the application was not running at that time')
E('bytesB', '{v} o', {'v': 's'}, sw=True, note='bytes (French "octets"): use the local abbreviation, e.g. B')
E('bytesK', '{v} Ko', {'v': 's'}, sw=True, note='kilobytes (French Ko)')
E('bytesM', '{v} Mo', {'v': 's'}, sw=True, note='megabytes (French Mo)')
E('bytesG', '{v} Go', {'v': 's'}, sw=True, note='gigabytes (French Go)')
E('durHM', '{h} h {m} min', {'h': 'd', 'm': 'd'}, sw=True, note='duration hours and minutes')
E('durM', '{m} min', {'m': 'd'}, sw=True)
E('durS', '{s} s', {'s': 'd'}, sw=True, note='duration in seconds')

# ---------------------------------------------------------------- encoding help
E('encTitle', 'Encodage des réponses DNS', sw=True)
E('encIntro',
  'Les données qui descendent du serveur voyagent dans les réponses DNS. L’encodage dit sous quelle forme. '
  'À chaque connexion, l’application essaie du plus efficace au plus tolérant et garde le premier que '
  'votre résolveur laisse passer intact.', sw=True)
E('encRowRaw', 'octets bruts : le plus rapide', sw=True)
E('encRowB64', 'base64, si le résolveur abîme les octets non imprimables', sw=True)
E('encRowAaaa', 'adresses IPv6, si les réponses TXT sont filtrées', sw=True)
E('encRowA', 'adresses IPv4 : passe partout, le plus lent', sw=True)
E('encType', 'Type', sw=True, note='table column header (DNS record type)')
E('encThroughputHead', 'Débit. ', sw=True, note='bold run-in heading of a paragraph, followed by a space')
E('encThroughputBody',
  'Les colonnes donnent les données utiles par réponse. Le débit descendant leur est à peu près '
  'proportionnel : à nombre de requêtes égal, txt-raw va environ 4,5 fois plus vite que a. Le sens '
  'montant (128 octets par requête) ne dépend pas de l’encodage.', sw=True)
E('enc1232Head', '1232 ou 512. ', sw=True, note='bold run-in heading, followed by a space; sizes in bytes')
E('enc1232Body',
  'Taille de réponse que le chemin jusqu’à vous laisse passer : 1232 octets avec EDNS, 512 sinon '
  '(environ trois fois moins de débit).', sw=True)
E('encForceHead', 'Forcer un encodage ', sw=True, note='bold run-in heading, followed by a space')
E('encForceBody',
  '(Réglages › Avancé) n’est utile que si « auto » choisit mal. Un encodage trop ambitieux pour '
  'le résolveur donne des pertes, ou pas de connexion du tout.', sw=True,
  note='continues the sentence started by the heading "Forcer un encodage"; "Réglages › Avancé" is the settings path')
E('encNoSession', 'Pas de session ouverte : l’encodage sera choisi à la prochaine connexion.', sw=True)

# ---------------------------------------------------------------- onboarding
E('welcome', 'Bienvenue dans VPN-over-DNS', sw=True)
E('welcomeSub', 'Vos connexions TCP passent par le DNS, là où le reste est bloqué.', sw=True)
E('cardAccount', 'Avec mon compte', sw=True)
E('cardAccountText',
  'Tous vos ports autorisés, sans limite de durée. Créez un jeton sur le portail, puis collez-le ici.', sw=True)
E('cardAnon', 'Essai anonyme', sw=True)
E('cardAnonText', 'Sans compte : ssh (port 22) uniquement, session coupée au bout de 2 minutes.', sw=True)
E('apiToken', 'Jeton d’API', sw=True, note='API token (secret string starting with vod3_)')
E('noTokenYet', 'Pas encore de jeton ? Connectez-vous au portail https://www.vpnoverdns.com avec Google.', sw=True,
  note='keep the URL unchanged')
E('openPortal', 'Se connecter ou créer un compte', sw=True,
  note='button: opens the web portal (sign-in with Google) where the user creates an account and API tokens')
E('tokenRefusedTitle', 'Jeton refusé', sw=True, note='notification title: the server refused the API token')
E('tokenRefused',
  'Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, '
  'puis enregistrez-le dans Réglages › Compte VPN-over-DNS, ou passez en mode anonyme.', sw=True,
  note='use the translated names of the Settings tab and of the VPN-over-DNS account card')
E('anonInfo',
  'L’essai anonyme ouvre une session de 2 minutes vers le port 22 de la machine de votre choix. '
  'Un compte gratuit lève ces limites.', sw=True)
E('pathTest', 'Test du chemin DNS', sw=True)
E('inProgress', 'en cours…', sw=True, note='lowercase: test in progress')
E('testResult', 'résolveur {resolver} · {ms} ms', {'resolver': 's', 'ms': 'd'}, sw=True)
E('noAnswer', 'pas de réponse', sw=True)
E('testingText', 'Quelques requêtes vers le serveur VPN-over-DNS à travers votre résolveur…', sw=True)
E('testOkText', 'Le serveur répond à travers votre résolveur.', sw=True)
E('testFailText',
  'Votre résolveur ne relaie pas les requêtes du tunnel : choisissez-en un autre dans les réglages.', sw=True)
E('continueButton', 'Continuer', sw=True)
E('tokenInvalid', 'Jeton invalide : il commence par vod3_ et vient du portail', sw=True,
  note='keep vod3_ unchanged')

# ---------------------------------------------------------------- tunnels page
E('permanentTunnels', 'Tunnels permanents', sw=True)
E('tunnelsIntro',
  'Les tunnels « au démarrage » écoutent dès le lancement de l’application. La session DNS n’est ouverte qu’à '
  'la première connexion locale, puis refermée après quelques minutes sans connexion.', sw=True)
E('newTunnelButton', '+ Nouveau tunnel', sw=True, note='button')
E('noTunnelExample', 'Aucun tunnel. Exemple : port local 2222 vers mon-serveur.example.com:22.', sw=True,
  note='keep host name and port unchanged')
E('portsRefused',
  '« {name} » : votre compte n’autorise que les ports {ports} (le port {port} sera refusé). '
  'Les ports se règlent sur le portail.', {'name': 's', 'ports': 's', 'port': 'd'}, sw=True)
E('colName', 'Nom', sw=True)
E('colLocal', 'Écoute locale', note='table column: local listening address and port')
E('colDest', 'Destination')
E('colAuto', 'Au démarrage', sw=True, note='table column: tunnel starts when the application starts')
E('colState', 'État')
E('colTraffic', 'Trafic')
E('stoppedLower', 'arrêté', sw=True, note='lowercase state: tunnel stopped')
E('portBusy', 'port local occupé', sw=True, note='lowercase state: local port already in use')
E('errorLower', 'erreur', sw=True, note='lowercase state')
E('cutSuffix', ' · coupure {time}', {'time': 's'}, sw=True,
  note='suffix appended to a state, begins with a space and a middle dot')
E('deleteTunnelTitle', 'Supprimer le tunnel ?', sw=True)
E('deleteTunnelBody', '« {name} » ne sera plus en écoute.', {'name': 's'}, sw=True)
E('newTunnelTitle', 'Nouveau tunnel', sw=True)
E('editTunnelTitle', 'Modifier le tunnel', sw=True)
E('tunnelNameHint', 'SSH maison', sw=True, note='placeholder example of a tunnel name (home SSH)')
E('bindAddress', 'Adresse d’écoute', sw=True)
E('localPort', 'Port local', sw=True)
E('bindHelp', '127.0.0.1 : cette machine seulement ; 0.0.0.0 : tout le réseau local.',
  note='keep the IP addresses unchanged')
E('bindHelpDevice', '127.0.0.1 : cet appareil seulement ; 0.0.0.0 : tout le réseau local.', sw=True, flutter=False,
  note='keep the IP addresses unchanged')
E('destination', 'Destination (nom ou adresse)', sw=True)
E('listenAtStart', 'Écouter au démarrage de l’application', sw=True)
E('nameDestRequired', 'Nom et destination obligatoires', sw=True)
E('portsBetween', 'Ports entre 1 et 65535', sw=True)

# ---------------------------------------------------------------- log page
E('copyForSupport', 'Copier pour le support', sw=True)
E('logCopied', 'Journal copié', sw=True)

# ---------------------------------------------------------------- hosts page
E('searchLabel', 'Rechercher', sw=True)
E('searchHint', 'nom, adresse…', sw=True, note='search field placeholder')
E('unnamed', '(sans nom)', sw=True)
E('unsavedChanges', 'Modifications non enregistrées', sw=True)
E('duplicateTip', 'Dupliquer l’hôte (nom suivi de #1, #2…)', sw=True)
E('duplicate', 'Dupliquer', sw=True, note='swipe action', flutter=False)
E('deleteHostTip', 'Supprimer l’hôte', sw=True)
E('newHostButton', '+ Nouvel hôte', sw=True)
E('importTip', 'Importe les hôtes de {path}', {'path': 's'}, sw=True, note='{path} is a file path, keep unchanged')
E('importButton', 'Importer {path}', {'path': 's'}, sw=True, note='{path} is a file path, keep unchanged')
E('emptyHosts', 'Ajoutez un hôte, ou importez votre {path}.', {'path': 's'}, note='{path} is a file path')
E('emptyHostsSwift', 'Ajoutez un hôte, ou importez un fichier de configuration ssh.', sw=True, flutter=False)
E('hostBase', 'Hôte', sw=True, note='base name of a duplicated host: "Hôte #1"')
E('deleteHostTitle', 'Supprimer l’hôte ?', sw=True)
E('deleteHostBody', '« {name} » et ses secrets enregistrés seront supprimés.', {'name': 's'}, sw=True)
E('importNotFound', '{path} introuvable', {'path': 's'}, sw=True, note='{path} is a file path')
E('importedHosts', '{n, plural, one{# hôte importé de {path}} other{# hôtes importés de {path}}}',
  {'n': 'd', 'path': 's'}, note='toast; {path} is a file path')
E('importedHostsSwift', '{n, plural, one{# hôte importé de ~/.ssh/config} other{# hôtes importés de ~/.ssh/config}}',
  {'n': 'd'}, sw=True, flutter=False, note='toast; keep ~/.ssh/config unchanged')
E('hostSaved', 'Hôte « {name} » enregistré', {'name': 's'}, sw=True, flutter=False)
E('persistNo', 'Non', sw=True, note='option: no persistent session')
E('persistAuto', 'Auto (tmux, sinon screen, sinon zellij)')
E('persistAutoShort', 'Auto (tmux, screen ou zellij)', sw=True, flutter=False)
E('persistTitle', 'Session persistante sur le serveur', sw=True,
  note='a persistent session survives disconnections (tmux/screen/zellij on the server)')
E('persistPicker', 'Session persistante', sw=True, flutter=False)
E('sessionName', 'Nom de la session', sw=True)
E('persistHelpOff',
  'Avec une session persistante, vos programmes continuent sur le serveur quand la connexion est perdue, et la session peut être reprise : '
  'l’application se reconnecte toute seule et vous retrouvez votre écran.', sw=True)
E('persistHelpOn',
  'Chaque terminal vers cet hôte a sa propre session sur le serveur : « {name}-1 », « {name}-2 »… (le premier numéro libre), '
  'créée si elle n’existe pas (la commande au démarrage n’est lancée qu’à sa création). Connexion perdue : reconnexion automatique, '
  'jusqu’à 8 tentatives sur 4 minutes. Un terminal fermé laisse sa session sur le serveur : le prochain terminal la retrouve. '
  '{autoNote}Pour quitter sans fermer la session : détacher (tmux : Ctrl-b d, screen : Ctrl-a d, zellij : Ctrl-o d).',
  {'name': 's', 'autoNote': 's'}, sw=True, note='{autoNote} is empty or the text of persistAutoNote followed by a space')
E('persistAutoNote', 'Auto prend le premier outil installé sur le serveur ; s’il n’y en a aucun, un shell normal.',
  sw=True, note='inserted into persistHelpOn; no trailing space')
E('fillIn', 'À remplir : {fields}', {'fields': 's'}, sw=True, note='{fields} is a comma separated list of missing fields')
E('fillInSaved', 'À remplir (réglages enregistrés) : {fields}', {'fields': 's'}, sw=True)
E('openSavedTip', 'Ouvre le terminal avec les réglages enregistrés ; vos modifications restent dans le formulaire', sw=True)
E('openWithoutSave', 'Ouvrir un terminal sans enregistrer', sw=True)
E('openTerminal', 'Ouvrir un terminal', sw=True)
E('newHostTitle', 'Nouvel hôte', sw=True)
E('unsavedBanner', '● Modifications non enregistrées', note='keep the leading bullet', sw=True)
E('cancelChangesTip', 'Annuler les modifications : le formulaire revient aux réglages enregistrés', sw=True)
E('fillBeforeSave', 'À remplir avant d’enregistrer : {fields}', {'fields': 's'}, sw=True)
E('displayName', 'Nom affiché', sw=True)
E('hostField', 'Hôte (nom ou adresse IPv4 / IPv6)', sw=True)
E('userField', 'Utilisateur', sw=True)
E('authTitle', 'Authentification', sw=True)
E('authInherit', 'Par défaut', sw=True, note='authentication choice: use the default of the settings')
E('authKey', 'Clé SSH', sw=True)
E('authPassword', 'Mot de passe', sw=True)
E('authDefaultKeysDir', 'Clés de {dir}', {'dir': 's'}, note='{dir} is a folder path such as ~/.ssh')
E('authStandardKeys', 'Clés standard', sw=True, flutter=False, note='the standard SSH keys of the user')
E('privateKey', 'Clé privée', sw=True)
E('passphraseLabel', 'Passphrase (gardée dans le {store} ; vide : demandée si la clé en a une)', {'store': 's'}, sw=True,
  note='{store} is the name of the system credential store (see storeMac...)')
E('passwordLabel', 'Mot de passe (gardé dans le {store} ; vide : demandé à chaque connexion)', {'store': 's'}, sw=True)
E('noPublicKey', 'pas de clé publique (.pub) à côté')
E('copyPublicKey', 'Copier la clé publique', sw=True)
E('publicKeyCopied', 'Clé publique copiée', sw=True)
E('generateKey', 'Générer une nouvelle clé', sw=True)
E('inheritText', 'Authentification par défaut, réglée dans Réglages : {value}.', {'value': 's'}, sw=True)
E('defaultAuthKey', 'clé {path}', {'path': 's'}, sw=True, note='lowercase; {path} is a file path')
E('defaultAuthStdDir', 'clés standard de {dir} (id_ed25519, id_ecdsa, id_rsa)', {'dir': 's'}, note='lowercase')
E('defaultAuthStd', 'clés standard (id_ed25519, id_ecdsa, id_rsa)', sw=True, flutter=False, note='lowercase')
E('triesKeys', 'Essaie {path}, id_ecdsa puis id_rsa.', {'path': 's'}, note='{path} is a file path')
E('fingerprintLabel', 'Empreinte du serveur :', sw=True, note='host key fingerprint')
E('fingerprintNone', 'enregistrée à la première connexion', sw=True)
E('fingerprintSeen', '· vue le {date}', {'date': 's'}, sw=True, note='{date} is a dd/mm/yyyy date')
E('forwardsTitle', 'Redirections de cet hôte (dans la session SSH)', sw=True, note='SSH port forwardings (-L/-R)')
E('forwardsNone',
  'Aucune. Locale (-L) : un port de cette machine vers une adresse vue du serveur ; distante (-R) : un port du serveur vers cette machine.',
  note='keep -L and -R')
E('forwardsNoneDevice',
  'Aucune. Locale (-L) : un port de cet appareil vers une adresse vue du serveur ; distante (-R) : un port du serveur vers cet appareil.',
  sw=True, flutter=False, note='keep -L and -R')
E('startupCommand', 'Commande au démarrage', sw=True)
E('jumpHost', 'Rebond (ProxyJump)', note='keep ProxyJump', sw=True)
E('jumpHostShort', 'Rebond', sw=True, flutter=False)
E('keepalive', 'Keepalive (secondes, 0 : aucun)', sw=True)
E('themeAndFont', 'Thème et police du terminal', sw=True)
E('themeShort', 'Thème', sw=True, flutter=False)
E('themeNight', 'Nuit', sw=True)
E('themeLight', 'Clair', sw=True)
E('themeOption', '{theme} · {size} pt', {'theme': 's', 'size': 'd'}, sw=True)
E('fwdLocal', 'Locale -L', sw=True, note='keep -L')
E('fwdRemote', 'Distante -R', sw=True, note='keep -R')
E('fwdType', 'Type', sw=True, flutter=False)
E('portHint', 'port', sw=True, note='placeholder, lowercase')
E('destHostHint', 'hôte de destination', sw=True, note='placeholder, lowercase')
E('hostOnlyProblem', 'L’hôte seul : le port va dans le champ de droite', sw=True)
E('removeForward', 'Supprimer la redirection', note='tooltip', sw=True)
E('missName', 'le nom affiché', sw=True, note='lowercase, in a list of missing fields: "À remplir : …"')
E('missHost', 'l’hôte', sw=True)
E('missPort', 'un port valide', sw=True)
E('missUser', 'l’utilisateur', sw=True)
E('missKey', 'la clé privée', sw=True)
E('missForwards', 'les redirections (ports de 1 à 65535, hôte de destination)', sw=True)
E('noKeyInFolder', 'Aucune clé dans le dossier ssh', sw=True, flutter=False)
E('keyImported', 'Clé importée : {name}', {'name': 's'}, sw=True, flutter=False)
E('readFailed', 'Lecture impossible', sw=True, flutter=False)

# ---------------------------------------------------------------- settings page
E('cardAccountTitle', 'Compte VPN-over-DNS', sw=True)
E('apiTokenCreated', 'Jeton d’API (créé sur le portail)', sw=True)
E('saveToken', 'Enregistrer le jeton', sw=True)
E('allowedPorts', 'Ports autorisés : {ports}', {'ports': 's'}, sw=True)
E('anonymousMode', 'Mode anonyme (ssh seulement, sessions de 2 minutes)', sw=True)
E('tokenRemoved', 'Jeton supprimé', sw=True)
E('tokenSaved', 'Jeton enregistré dans le {store}', {'store': 's'}, sw=True)
E('cardResolver', 'Résolveur DNS', sw=True)
E('resolverNote', 'Le résolveur pèse le plus sur le débit.', sw=True)
E('measuring', 'Mesure…', sw=True)
E('measureAll', 'Tout mesurer', sw=True)
E('enterResolverIp', 'Saisissez l’adresse IP du résolveur, puis Entrée', sw=True)
E('invalidIp', 'Adresse IP invalide', sw=True)
E('resolverUsed', 'Résolveur {ip} utilisé', {'ip': 's'}, sw=True)
E('resolverSystem', 'Système ({addr})', {'addr': 's'}, sw=True)
E('notFoundLower', 'introuvable', sw=True, note='lowercase: not found')
E('resolverCustom', 'Personnalisé', sw=True)
E('customHint', 'adresse IP du résolveur, puis Entrée', sw=True)
E('fasterResolver', 'Un résolveur plus rapide', sw=True)
E('fasterBody',
  '{best} répond en moyenne en {ms} ms.\nCelui que vous utilisez, {current}, {status}.\n\n'
  'Le changement rouvre la session en cours.', {'best': 's', 'ms': 'd', 'current': 's', 'status': 's'}, sw=True,
  note='{status} is one of notMeasured, answersIn, answersBadly (a verb phrase)')
E('notMeasured', 'n’a pas été mesuré', sw=True, note='verb phrase completing "The one you use, X, …"')
E('answersIn', 'répond en {ms} ms', {'ms': 'd'}, sw=True, note='verb phrase')
E('answersBadly', 'ne répond pas correctement', sw=True, note='verb phrase')
E('staySame', 'Rester sur {name}', {'name': 's'}, flutter=True)
E('switchTo', 'Passer sur {name}', {'name': 's'})
E('stayShort', 'Rester', sw=True, flutter=False)
E('changeShort', 'Changer', sw=True, flutter=False)
E('systemNamed', 'système ({addr})', {'addr': 's'}, sw=True, note='lowercase')
E('noReplyFilter', 'aucune réponse (filtre le tunnel ?)', sw=True)
E('lossSuffix', ' · {loss} % perdues', {'loss': 'd'}, sw=True, note='suffix of a measure, begins with space and middle dot')
E('cardSshAuth', 'Authentification SSH par défaut', sw=True)
E('sshAuthNote', 'Utilisée par les hôtes réglés sur « Par défaut » (le choix des nouveaux hôtes).', sw=True)
E('cardApplication', 'Application', sw=True)
E('launchAtLogin', 'Lancer à l’ouverture de session (fenêtre cachée, tunnels en écoute)', sw=True)
E('stayMenuBar', 'Rester dans la barre des menus à la fermeture de la fenêtre', sw=True, note='macOS')
E('stayTray', 'Rester dans la zone de notification à la fermeture de la fenêtre', note='Windows system tray')
E('autoReconnect', 'Reconnexion automatique si la session tombe pendant une connexion', sw=True)
E('notifyOnDrop', 'Notification quand un tunnel ou la session tombe', sw=True)
E('cardAdvanced', 'Avancé', sw=True)
E('parallel', 'En parallèle', sw=True, note='setting: number of parallel DNS queries')
E('maxRate', 'Requêtes/s max', sw=True)
E('closeAfter', 'Fermer la session après (min sans connexion)', sw=True)
E('verboseLog', 'Journal détaillé', sw=True)
E('advancedNote',
  'Au-delà de 400 requêtes par seconde, les résolveurs publics brident l’adresse du serveur. '
  'L’encodage s’applique tout de suite (la session est rouverte) ; les autres réglages, à la prochaine session.',
  sw=True)
E('resolverSystemName', 'Système', sw=True, note='name of the resolver choice: the operating system resolver')

# ---------------------------------------------------------------- terminal page
E('copiedClipboard', 'Copié dans le presse-papiers')
E('resume', 'Reprendre', sw=True, note='button: resume a detached session')
E('reconnectPersistTip', 'Se reconnecter et retrouver la session', sw=True)
E('reconnectTip', 'Se reconnecter', sw=True)
E('detachedTitle', 'Session « {name} » détachée', {'name': 's'}, sw=True)
E('detachedBody', 'Elle continue sur {host} et peut être reprise là où vous l’avez laissée.', {'host': 's'}, sw=True)
E('resumeSession', 'Reprendre la session', sw=True)
E('statusConnectingDirect', 'connexion directe…', sw=True)
E('statusConnectingDns', 'connexion par le tunnel DNS…', sw=True)
E('statusViaDirect', 'SSH direct, sans DNS', sw=True)
E('statusViaDns', 'via le tunnel DNS', sw=True)
E('statusFingerprint', '{via} · empreinte vérifiée', {'via': 's'}, sw=True)
E('statusPersistent', 'session persistante « {name} »', {'name': 's'}, sw=True)
E('statusAnonCut', 'connexion anonyme coupée dans {time}', {'time': 's'}, sw=True)
E('statusEnded', 'session terminée', sw=True)
E('statusDetached', 'session « {name} » détachée', {'name': 's'}, sw=True)
E('statusOnServer', 'elle continue sur le serveur', sw=True)
E('statusFailed', 'échec de la connexion', sw=True)
E('closeSshTip', 'Fermer la session SSH', sw=True)
E('endSessionTitle', 'Terminer la session « {name} » ?', {'name': 's'}, sw=True)
E('endSessionBody', 'Les programmes qui tournent dans cette session sur {host} seront arrêtés.', {'host': 's'}, sw=True)
E('endSessionNotConnected',
  'L’onglet n’est pas connecté : une connexion sera rouverte pour cela '
  '(mot de passe ou passphrase demandés s’ils ne sont pas enregistrés). Si elle échoue, '
  'l’onglet est fermé quand même et la session peut rester sur le serveur.', sw=True)
E('endButton', 'Terminer', sw=True, note='button: end (kill) the persistent session on the server')
E('detachButton', 'Détacher', sw=True, note='menu item: detach the persistent session (it keeps running on the server)')
E('detachTip', 'L’onglet reste ; la session continue sur le serveur et pourra être reprise', sw=True)
E('endTip', 'Arrête la session « {name} » sur le serveur et ferme l’onglet', {'name': 's'}, sw=True)
E('allTerminals', 'Tous les terminaux', sw=True)
E('newTerminalTo', 'Nouveau terminal vers {host}', {'host': 's'}, sw=True)
E('fillInHosts', 'À remplir dans Hôtes SSH : {fields}', {'fields': 's'}, sw=True)
E('newTerminal', 'Nouveau terminal', sw=True)
E('hostIncomplete', '{host} (à compléter)', {'host': 's'}, sw=True)
E('noHostMenu', 'Aucun hôte : ajoutez-en dans « Hôtes SSH »', sw=True)
E('noSession', 'Aucune session SSH ouverte', sw=True)
E('chooseHostDirect', 'Choisissez un hôte : connexion SSH directe, sans le tunnel DNS.', sw=True)
E('chooseHostDns', 'Choisissez un hôte : la connexion passe par le tunnel DNS.', sw=True)
E('manageHosts', 'Gérer les hôtes')
E('prevTerminals', 'Terminaux précédents')
E('nextTerminals', 'Terminaux suivants')
E('toAdd', 'à compléter', sw=True, note='lowercase placeholder under the name of a host whose required fields are empty')
E('textZoom', 'Texte à {zoom} %, revenir à 100 %', {'zoom': 'd'}, sw=True, flutter=False,
  note='accessibility label of a zoom control')

# ---------------------------------------------------------------- terminal session messages (written into the terminal)
E('sayDetachedHost',
  'Session « {name} » détachée : elle continue sur {host} et pourra être reprise (bouton Reprendre).',
  {'name': 's', 'host': 's'}, sw=True, note='message printed in the terminal; "Reprendre" is the resume button label')
E('sayDetached',
  'Session « {name} » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre).',
  {'name': 's'}, sw=True)
E('sayConnectingDns', 'Connexion à {host}:{port} par le tunnel DNS…', {'host': 's', 'port': 'd'}, sw=True)
E('sayEstablished', 'Session SSH établie en {seconds} s', {'seconds': 's'}, sw=True)
E('sayPersistent',
  'Session persistante « {name} » ({tool}) : si la connexion est perdue, elle continue sur le serveur et sera reprise à la reconnexion.',
  {'name': 's', 'tool': 's'}, sw=True)
E('sayAnonCut',
  '{limit}. La session « {name} » continue sur le serveur : Reprendre la rouvre (pour {seconds} s), votre jeton supprime la limite.',
  {'limit': 's', 'name': 's', 'seconds': 'd'}, sw=True,
  note='{limit} is the text of anonymousLimit')
E('sayDisconnected',
  'Déconnecté. La session « {name} » continue sur le serveur et pourra être reprise (bouton Reprendre).',
  {'name': 's'}, sw=True)
E('sayConnectionLost', 'Connexion perdue', sw=True, note='reason inserted before a colon in a retry message')
E('sayEnded', 'Session terminée.', sw=True)
E('sayAnonLimit',
  '{limit}. Pour des connexions sans limite, renseignez votre jeton dans Réglages › Compte VPN-over-DNS '
  'et décochez « Mode anonyme ».', {'limit': 's'}, sw=True,
  note='"Réglages › Compte VPN-over-DNS" and "Mode anonyme" are labels of the settings page')
E('sayFailed', 'Échec : {error}', {'error': 's'}, sw=True)
E('sayJump', 'Rebond par {host}…', {'host': 's'}, sw=True)
E('sayDirect', 'Connexion directe à {host}:{port} (sans le tunnel DNS)…', {'host': 's', 'port': 'd'}, sw=True)
E('sayKeyMissing', 'Clé introuvable : {path}', {'path': 's'}, sw=True)
E('askPassword', 'Mot de passe de {host}', {'host': 's'}, sw=True, note='dialog title asking for the SSH password of user@host')
E('askPassphrase', 'Passphrase de la clé {path}', {'path': 's'}, sw=True)
E('sayKeyUnreadable', 'Clé {path} illisible : {error}', {'path': 's', 'error': 's'})
E('hostKeyChangedTitle', 'La clé de {host} a changé !', {'host': 's'}, sw=True)
E('hostKeyFirstTitle', 'Première connexion à {host}', {'host': 's'}, sw=True)
E('hostKeyChangedBody',
  'La clé présentée diffère de celle enregistrée. C’est peut-être une attaque (interception) ou une réinstallation du serveur.',
  sw=True)
E('hostKeyFirstBody', 'Vérifiez l’empreinte de la clé du serveur avant de l’accepter :', sw=True)
E('hostKeyStored', 'Enregistrée : {fingerprint}', {'fingerprint': 's'}, sw=True)
E('sayForwardLocal', 'Redirection locale 127.0.0.1:{listen} → {host}:{port}', {'listen': 'd', 'host': 's', 'port': 'd'}, sw=True)
E('sayForwardRemoteRefused', 'Redirection distante du port {port} refusée par le serveur', {'port': 'd'}, sw=True)
E('sayForwardRemote', 'Redirection distante port {listen} du serveur → {host}:{port}',
  {'listen': 'd', 'host': 's', 'port': 'd'}, sw=True)
E('sayForwardFailed', 'Redirection {type} {listen} impossible : {error}', {'type': 's', 'listen': 'd', 'error': 's'}, sw=True)
E('sayGiveUp',
  '{why} : abandon après {tries} tentatives. La session « {name} » continue sur le serveur et pourra être reprise (bouton Reprendre).',
  {'why': 's', 'tries': 'd', 'name': 's'}, sw=True)
E('sayRetry',
  '{why} : reconnexion dans {delay} s (tentative {n}/{total}), la session continue sur le serveur et sera reprise…',
  {'why': 's', 'delay': 'd', 'n': 'd', 'total': 'd'}, sw=True)
E('sayEnding', 'Fin de la session « {name} » sur le serveur…', {'name': 's'}, sw=True)
E('sayEndingNew', 'Fin de la session « {name} » sur le serveur (nouvelle connexion)…', {'name': 's'}, sw=True)
E('askWhyEnd', 'Pour terminer la session « {name} » sur le serveur, une connexion est rouverte.', {'name': 's'}, sw=True)
E('logEndFailed',
  'La session « {name} » sur {host} n’a pas pu être terminée ({error}) : l’onglet est fermé, '
  'mais elle peut continuer sur le serveur (elle réapparaîtra détachée à la prochaine connexion à cet hôte).',
  {'name': 's', 'host': 's', 'error': 's'}, sw=True)
E('sayRetryCancelled',
  'Reconnexion annulée. La session « {name} » continue sur le serveur et pourra être reprise (bouton Reprendre).',
  {'name': 's'}, sw=True)
E('sayResuming', 'Reprise de la session « {name} »…', {'name': 's'}, sw=True)
E('errTooManyJumps', 'trop de rebonds (ProxyJump)', sw=True)

# ---------------------------------------------------------------- application state (log lines, notifications)
E('anonymousLimit', 'En mode anonyme, chaque connexion est coupée par le serveur {seconds} s après son ouverture',
  {'seconds': 'd'}, sw=True)
E('logServiceError', 'Service : {error}', {'error': 's'})
E('logStarting', 'Démarrage : {n} tunnel(s) au démarrage', {'n': 'd'}, sw=True)
E('logCannotStart', 'Impossible de démarrer le service : {error}', {'error': 's'}, sw=True)
E('logSettingsRefused', 'Réglages refusés : {error}', {'error': 's'}, sw=True)
E('logDirectOn', 'SSH direct : les nouvelles connexions SSH vont directement aux hôtes, sans le tunnel DNS', sw=True)
E('logDirectOff', 'SSH par DNS : les nouvelles connexions SSH passent par le tunnel DNS', sw=True)
E('logTransportChanged', 'Résolveur ou encodage changé : la session est rouverte avec le nouveau réglage', sw=True)
E('errLocalPort', 'le port local n’a pas pu être ouvert', sw=True)
E('logProbe', 'Sondage : {encoding} {size} retenu', {'encoding': 's', 'size': 's'}, sw=True)
E('logOpening', 'Ouverture de la session DNS (résolveur {resolver})…', {'resolver': 's'}, sw=True)
E('logAnonOpened', 'Session anonyme {id} ouverte : ssh seulement, {seconds} s par connexion', {'id': 'd', 'seconds': 'd'}, sw=True)
E('logOpened', 'Session {id} ouverte, ports autorisés : {ports}', {'id': 'd', 'ports': 's'}, sw=True)
E('logClosedForChange', 'Session fermée pour changer de résolveur ou d’encodage : réouverture', sw=True)
E('logSessionFailed', 'Échec de la session : {reason}', {'reason': 's'}, sw=True)
E('logSessionClosed', 'Session fermée : {reason}', {'reason': 's'}, sw=True)
E('logAnonEnded',
  'Session anonyme terminée : durée maximale atteinte. Renseignez votre jeton dans Réglages › Compte VPN-over-DNS '
  'pour des sessions sans limite.', sw=True)
E('notifAnonEndedTitle', 'Session anonyme terminée', sw=True)
E('notifAnonEndedBody',
  'Durée maximale de la session anonyme atteinte. Avec votre jeton (Réglages › Compte VPN-over-DNS), les sessions n’ont pas de limite.',
  sw=True)
E('notifDnsFailed', 'Connexion DNS impossible', sw=True)
E('notifDnsClosed', 'Session DNS fermée', sw=True)
E('logReconnecting', 'Reconnexion automatique…', sw=True)
E('logServerMessage', 'Message du serveur : {text}', {'text': 's'}, sw=True)
E('notifServerMessage', 'Message du serveur VPN-over-DNS', sw=True)
E('logTunnelListening', 'Tunnel « {name} » en écoute sur {bind}:{port} → {target}',
  {'name': 's', 'bind': 's', 'port': 'd', 'target': 's'}, sw=True)
E('logListenFailed', 'Écoute impossible sur {bind} : {error}', {'bind': 's', 'error': 's'}, sw=True)
E('notifTunnelDown', 'Tunnel indisponible', sw=True)
E('logStream', 'Flux {stream} connecté à {target}', {'stream': 'd', 'target': 's'}, sw=True)
E('logRefused', 'Connexion à {target} refusée par le serveur : {reason}', {'target': 's', 'reason': 's'}, sw=True)
E('notifRefused', 'Connexion refusée', sw=True)
E('logServiceStopped', 'Service arrêté : {error}', {'error': 's'}, sw=True)
E('keyExists', '{path} existe déjà : gardée (pas écrasée)', {'path': 's'}, sw=True)
E('keygenFailed', 'ssh-keygen a échoué : {error}', {'error': 's'})
E('keyCreated', 'Clé créée : {path}', {'path': 's'}, sw=True)
E('keyGenFailedSwift', 'Génération impossible : {error}', {'error': 's'}, sw=True, flutter=False)
E('logTray', 'Icône de la barre des menus indisponible : {error}', {'error': 's'})

# ---------------------------------------------------------------- menu bar / tray
E('trayConnectedAnon', '● Connecté · anonyme')
E('trayConnectedSession', '● Connecté · session {id}', {'id': 's'})
E('trayConnecting', '◌ Connexion…')
E('trayIdle', '○ En veille')
E('trayQuota', 'Trafic du mois : {used} / {limit}', {'used': 's', 'limit': 's'})
E('trayNoTunnel', 'Aucun tunnel')
E('trayTunnelItem', '{name} · :{port} — {state}', {'name': 's', 'port': 'd', 'state': 's'})
E('trayOpenWindow', 'Ouvrir la fenêtre')
E('trayQuit', 'Quitter VPN-over-DNS', sw=True)
E('trayConnectedRate', 'Connecté · ↓ {down} ↑ {up} kbit/s', {'down': 's', 'up': 's'}, sw=True, flutter=False)
E('traySshDirect', 'SSH direct (sans DNS)', sw=True, flutter=False)

# ---------------------------------------------------------------- credential store names
E('storeWindows', 'Gestionnaire d’identification', note='name of the Windows Credential Manager, as Windows calls it in this language')
E('storeMac', 'Trousseau', sw=True, note='name of the macOS Keychain, as Apple calls it in this language ("Keychain")')
E('storeOther', 'trousseau du système', note='generic: the system keyring/credential store; lowercase')
E('persistToolsAuto', 'tmux, screen ou zellij', sw=True, note='lowercase list of tools; the word "ou" is "or"')
E('shortcutCopy', 'Ctrl+Maj+C · Entrée', note='keyboard shortcuts of the Copy menu item on Windows/Linux; use the key names of the keyboard of this language (Ctrl, Shift, Enter)')
E('shortcutPaste', 'Ctrl+Maj+V · Maj+Inser', note='keyboard shortcuts of the Paste menu item on Windows/Linux; key names of this language (Shift, Insert)')

# ---------------------------------------------------------------- Swift only
E('tabDashboard', 'Tableau de bord', sw=True, flutter=False, note='iPhone tab bar item: the page with the speed gauge')
E('tabHostsShort', 'Hôtes', sw=True, flutter=False, note='iPhone tab bar item (short: hosts)')
E('noHostTitle', 'Aucun hôte', sw=True, flutter=False, note='title of the empty state of the hosts page')
E('importKeyFile', 'Importer un fichier de clé…', sw=True, flutter=False, note='menu item: import an SSH key file')
E('trayOpenApp', 'Ouvrir VPN-over-DNS', sw=True, flutter=False, note='menu bar item: open the application window')
E('noPublicKeyShort', 'pas de clé publique', sw=True, flutter=False)
E('iosSuspend',
  'iOS suspend l’application peu après qu’elle quitte l’écran : les connexions s’arrêtent alors. Les sessions persistantes (tmux, screen) se reprennent au retour dans l’application.',
  sw=True, flutter=False)
E('iosFilesPath', 'Fichiers › VPN-over-DNS › ssh › {name}', {'name': 's'}, sw=True, flutter=False,
  note='path in the Files app of iOS: "Files" is the name of the Apple Files app in this language; keys are kept in the ssh folder of the app')
E('localNetworkUsage', 'Les connexions SSH directes et les tunnels peuvent viser des machines du réseau local.', sw=True, flutter=False,
  note='iOS permission prompt text (NSLocalNetworkUsageDescription); goes to InfoPlist.strings')
E('emptyHostsPlus', 'Ajoutez un hôte avec +.', sw=True, flutter=False, note='hint of the empty hosts list on iPhone: + is the add button')
E('resolverSilent', '{name} ne répond pas. Choisissez un autre résolveur DNS : la connexion sera relancée aussitôt.', {'name': 's'}, sw=True, flutter=False,
  note='popup when no DNS answer comes after 5 seconds; name: e.g. Quad9 (9.9.9.9)')
E('keysSearched', 'L’app cherche une clé SSH nommée id_ed25519, id_ecdsa ou id_rsa dans {dir}.', {'dir': 's'}, sw=True, flutter=False, note='{dir}: folder of the SSH keys')
E('keyReplaceText', '{path} existe déjà. La remplacer supprime définitivement l’ancienne clé : ajoutez ensuite la nouvelle clé publique sur vos serveurs.', {'path': 's'}, sw=True, flutter=False,
  note='confirmation before replacing an SSH key file')
