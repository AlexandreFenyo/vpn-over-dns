# App Store Connect: SSH-over-DNS (iPhone, iPad)

Upload: `./appstore-upload.sh` in Terminal on the Mac mini. Screenshots: `appstore/screenshots/{en,fr}/` (not in git;
iPhone 6.9" 1320x2868, iPad 13" 2064x2752; suggested order for the iPhone: 1, 5, 2, 3, 4).

## URLs
- Support: https://www.vpnoverdns.com/support.html
- Marketing: https://www.vpnoverdns.com/ios.html
- Privacy policy: https://www.vpnoverdns.com/privacy.html

## Category, rating, price
- Primary category: Utilities; secondary: Developer Tools
- Age rating: 4+ (no objectionable content; the app gives unrestricted access to remote servers the user owns: answer
  "No" to every content question)
- Price: free, no in-app purchase
- Copyright: © 2012-2026 Alexandre Fenyo

## English (primary)

Subtitle (30): `SSH terminals and tunnels`

Promotional text (170):
Forgot the WiFi password? Airport captive portal, filtered network: when only the DNS resolver answers, open your SSH
terminals through it.

Keywords (100):
`ssh,terminal,dns,tunnel,captive portal,port forwarding,tmux,proxyjump,network,sysadmin,remote,shell`

Description:
SSH-over-DNS carries SSH connections inside DNS queries. Almost every network lets DNS through, even when it blocks
everything else: a WiFi whose password you no longer remember, an airport captive portal, a filtered company or school network. With SSH-over-DNS, your
iPhone or iPad reaches your servers through that DNS resolver.

It is a complete SSH client:
• Terminals with tabs, pinch to zoom, light and dark themes
• Keys (import or generate ed25519 keys in the Files app), passwords, keyboard-interactive
• Host keys checked on first use, secrets kept in the keychain
• Jump hosts (ProxyJump) to reach the machines of a private network
• Local and remote port forwarding (-L / -R) inside SSH
• Persistent sessions with tmux, screen or zellij: the app finds your screen again after a network loss
• Permanent tunnels: local ports forwarded through the DNS to any allowed host and port

And a DNS tunnel built for speed: protocol v3 carries data both ways in every query, measures your resolvers and
picks the best encoding. When the network is not filtered, the direct mode connects without the DNS.

Free anonymous access, without account: SSH (port 22) to any server, each connection lasting 2 minutes, plenty to fix
something or to resume a persistent session. A free account (sign in with Google on www.vpnoverdns.com) gives tokens
without time limit, within a monthly quota.

Only tunnel through networks you are allowed to use. The server, the core and the clients are open-source (GPLv3).

What's new (3.1.0): first release on the App Store.

## Français

Sous-titre (30) : `Terminaux SSH et tunnels`

Texte promotionnel (170) :
Mot de passe WiFi oublié, portail captif d’aéroport, réseau filtré : quand seul le résolveur DNS répond, ouvrez vos
terminaux SSH à travers lui.

Mots-clés (100) :
`ssh,terminal,dns,tunnel,portail captif,redirection de port,tmux,proxyjump,réseau,admin,serveur,shell`

Description :
SSH-over-DNS fait passer les connexions SSH dans des requêtes DNS. Presque tous les réseaux laissent passer le DNS, même
quand ils bloquent tout le reste : un WiFi dont vous ne vous rappelez plus le mot de passe, le portail captif d’un aéroport, un réseau d’entreprise ou d’école filtré. Avec SSH-over-DNS, votre iPhone ou votre iPad joint vos serveurs à travers ce résolveur DNS.

C’est un client SSH complet :
• Terminaux en onglets, zoom au pincement, thèmes clair et sombre
• Clés (importées ou ed25519 générées dans l’app Fichiers), mots de passe, keyboard-interactive
• Clés d’hôte vérifiées à la première connexion, secrets gardés dans le trousseau
• Rebonds (ProxyJump) pour joindre les machines d’un réseau privé
• Redirections de ports locales et distantes (-L / -R) dans SSH
• Sessions persistantes avec tmux, screen ou zellij : l’app retrouve votre écran après une coupure réseau
• Tunnels permanents : des ports locaux redirigés par le DNS vers n’importe quel hôte et port autorisés

Et un tunnel DNS pensé pour le débit : le protocole v3 transporte des données dans les deux sens à chaque requête, mesure
vos résolveurs et choisit le meilleur encodage. Quand le réseau n’est pas filtré, le mode direct se connecte sans le DNS.

Accès anonyme gratuit, sans compte : SSH (port 22) vers n’importe quel serveur, chaque connexion durant 2 minutes, de quoi
réparer quelque chose ou reprendre une session persistante. Un compte gratuit (connexion avec Google sur
www.vpnoverdns.com) donne des jetons sans limite de durée, dans un quota mensuel.

Ne passez que par des réseaux que vous avez le droit d’utiliser. Le serveur, le cœur et les clients sont libres (GPLv3).

Nouveautés (3.1.0) : première version sur l’App Store.

## App Privacy (questionnaire)
- Tracking: no.
- Data collected, linked to the user, purpose App Functionality, not used for tracking:
  - Identifiers > User ID (the token identifies the account)
  - Usage Data > Other Usage Data (DNS sessions and connections recorded per token: destination, time, amount of data)
- (The identity given by Google is collected by the web portal, not by the app.)

## App Review notes (draft: fill the demo host)
This app is an SSH client whose connections can go through DNS queries. It does not use the NetworkExtension framework
(no tunnel provider, no configuration profile) and does not route the device's traffic; only the SSH connections and port forwards
opened inside the app go through the tunnel.

To test without account: choose "Anonymous trial" on the welcome screen (or Settings > SSH-over-DNS account > Anonymous
mode), then SSH hosts > + > a host and user, then Open a terminal. Anonymous connections last 2 minutes (by design).
To test with an account: paste the token below in Settings > SSH-over-DNS account > Save the token.
- Token: <TOKEN FOR APP REVIEW>
- Demo SSH server: <HOST, USER, PASSWORD>
