# Protocole VPN-over-DNS v3 — version 1 (2026-11-09)

Statut : **implémenté** côté serveur (`server/.../v3/`) et dans le client Perl de référence
(`client-perl/vpnoverdns3.pl`) ; format exact sur le fil et mesures en annexe A. Les versions v0 à v2 restent servies
à l'identique pour les anciens clients (redirection de ports uniquement) ; v3 est une version parallèle,
reconnue au label `v3` dans les noms de requête.

## 0. Décisions prises

* **Fonction unique au départ : la redirection de ports TCP.** Plus de récupération de mails, plus de proxy
  web. Fonctions prévues ensuite, à anticiper dans le protocole (§6.1) : terminal SSH intégré aux clients
  graphiques (vers le serveur de son choix sur Internet, port 22 ; c'est une redirection de port utilisée par
  le client lui-même), et appel de *webhooks* définis par l'utilisateur.
* **Authentification par jeton d'API** (§4.2) délivré par un **portail de gestion des comptes** (§9) :
  inscription et connexion **uniquement par OAuth, Google au départ** (identifiant / mot de passe avec
  vérification d'email : pas pour l'instant). L'utilisateur colle le jeton dans son client. Les identifiants et mots de
  passe de l'ancien service ne servent pas en v3 (ils restent pour les anciens clients : `getuuid`, `-i`).
* **Mode sans authentification** : uniquement vers le port TCP 22, session coupée par le serveur au bout de
  2 minutes (§4.3).

## 1. Objectifs et contraintes

1. **Débit et latence** : bien meilleurs qu'en v2 (≈ 6 Ko/s descendant, 2,4 Ko/s montant, 7 s pour établir
   une session SSH). La v2 consomme 5 types de requêtes par message (réservation, écritures, attente, lectures,
   acquittement) ; la v3 transporte des données montantes **et** descendantes dans chaque requête.
2. **Implémentable en Perl avec les seuls modules de base** (Perl ≥ 5.10) : `Socket`, `IO::Select`,
   `Time::HiRes`, `Digest::SHA`, `MIME::Base64`, `Getopt::Long`. Donc : pas de TLS, pas de chiffrement hors
   HMAC-SHA256, pas de bibliothèque DNS (le client fabrique ses paquets). **Pas de compression pour la
   redirection de ports** (SSH est déjà chiffré, donc incompressible) ; les trames des fonctions ajoutées
   ensuite (webhooks...) peuvent être compressées en zlib (drapeau dans la trame, `Compress::Zlib` est un
   module de base), la confidentialité et l'intégrité de bout en bout étant décidées fonction par fonction.
   Le client Perl n'a donc besoin de zlib que pour ces fonctions.
3. **Robuste face aux résolveurs** : casse modifiée (0x20), réordonnancement des enregistrements, répétitions
   de requêtes, requêtes venant de plusieurs IP (résolveurs anycast), cache malgré un TTL nul, limites de
   taille, filtrage de certains types d'enregistrements.
4. **Le secret d'authentification ne circule jamais** (en v2 le uuid figure en clair dans chaque message,
   lisible par tous les résolveurs traversés) et une session ne peut pas être détournée par un tiers qui
   observe les requêtes.
5. Pas de confidentialité au niveau du tunnel : c'est le rôle de SSH, comme aujourd'hui.

## 2. Couches

```
  flux TCP (ssh...)         flux 1      flux 2 ...
  multiplexage              trames OPEN / DATA / FIN / RST / MSG        (§6)
  transport fiable          paquets numérotés, fenêtre glissante, acquittements   (§5)
  session                   PROBE, HELLO, AUTH, ANON  (hors transport fiable)     (§4)
  encodage DNS              nom de requête (montant) / réponse A, AAAA, TXT (descendant)  (§3)
```

## 3. Encodage DNS

### 3.1 Requêtes (sens montant)

```
<données>.<entête>.v3.tun.vpnoverdns.com.        type TXT, AAAA ou A selon l'encodage négocié
```

* Tout est encodé en **base32 minuscule** (RFC 4648, sans `=`), insensible à la casse, donc insensible au
  0x20 des résolveurs. 5 bits par caractère (l'hexadécimal de la v2 en donne 4).
* **Entête** : un label de 21 caractères = 13 octets binaires :

  | octets | champ | rôle |
  |---|---|---|
  | 3 | `sid` | identifiant de session (0 = pas de session : PROBE, HELLO) |
  | 1 | `kind` | type de requête (§4, §5) sur 4 bits + 4 bits de drapeaux |
  | 2 | `qid` | compteur de requêtes, incrémenté à **chaque** requête (rend chaque nom unique : aucun cache ne peut resservir une réponse) |
  | 2 | `seq` | numéro du paquet montant transporté (ou du dernier envoyé si la requête ne transporte pas de données) |
  | 2 | `ack` | dernier paquet descendant reçu en séquence |
  | 3 | `mac` | HMAC-SHA256 tronqué à 24 bits (§4.4), nul hors session |

* **Données** : jusqu'à 4 labels (63 + 63 + 63 + 16 caractères), soit **128 octets par requête** avec ce
  domaine (contre 90 en v2 rapide). Nom total ≤ 253 caractères ; le client peut réduire cette taille si un
  résolveur refuse les noms longs.

### 3.2 Réponses (sens descendant)

Une réponse porte : `dseq` (2 octets, numéro de paquet descendant), `ack` (2, dernier paquet montant reçu en
séquence), `flags` (1), `mac` (3), puis les données. Encodages, du meilleur au plus tolérant, choisis à
l'établissement de la session par sondage (§4.1) :

| encodage | type | contenu | charge utile à 1232 octets (EDNS) | à 512 octets |
|---|---|---|---|---|
| `txt-raw` | TXT | octets bruts dans des chaînes de ≤ 255 octets | ≈ 1 120 o | ≈ 380 o |
| `txt-b64` | TXT | base64 | ≈ 840 o | ≈ 280 o |
| `aaaa` | AAAA | 1 octet d'index + 15 octets par enregistrement | ≈ 640 o | ≈ 200 o |
| `a` | A | 1 octet d'index + 3 octets par enregistrement (comme la v2) | ≈ 250 o | ≈ 80 o |

L'index des enregistrements A/AAAA permet de les remettre dans l'ordre quand un résolveur les mélange. La
taille utilisable est le minimum entre la taille négociée pour la session (ce que le chemin résolveur→client
laisse passer) et la taille EDNS annoncée par le résolveur au serveur, moins la place prise par la question
(une requête qui monte beaucoup de données laisse moins de place pour la réponse). TTL toujours 0, AA
positionné, jamais de NXDOMAIN sous `tun.` (inchangé).

### 3.3 Idempotence

Les résolveurs répètent des requêtes et en envoient parfois les copies depuis des IP différentes. Le serveur
garde pour chaque session les dernières réponses indexées par `qid` et renvoie **exactement la même réponse**
à une requête répétée, sans retraiter son contenu.

## 4. Session

### 4.1 PROBE — découverte de ce que le chemin laisse passer (sans session, sans état serveur)

Le client demande au serveur une réponse de test d'un encodage et d'une taille donnés, contenant un motif
connu (tous les octets 0 à 255 pour `txt-raw`). Il essaie du plus efficace au plus tolérant (`txt-raw` 1232,
`txt-b64` 1232, ..., `a` 512) et garde le premier qui revient intact. Quelques requêtes, en parallèle.

### 4.2 Jeton d'API, HELLO / AUTH — ouverture d'une session sans envoyer le jeton

**Jeton** : créé par l'utilisateur sur le portail (§9), affiché une seule fois, de la forme
`vod3_<id>_<secret>` : `id` = 8 caractères base32 (5 octets, public, sert à retrouver le jeton), `secret` =
52 caractères base32 (32 octets aléatoires). Un compte peut avoir plusieurs jetons (un par appareil), nommés,
révocables, avec date de dernière utilisation. Le serveur ne stocke pas le secret mais
`Kt = HMAC(secret, "vpnoverdns-v3-token")` ; le client calcule `Kt` de la même façon.

1. `HELLO` : le client envoie l'`id` du jeton, un aléa client `Nc` (8 octets), l'encodage et la taille
   retenus, ses capacités (§6.1) et la version de son logiciel (pour les journaux).
2. Le serveur retrouve le jeton, crée la session et répond `sid` et un aléa serveur `Ns` (8 octets).
3. `AUTH` : le client envoie `HMAC(Kt, "auth" ‖ sid ‖ Nc ‖ Ns)` tronqué à 16 octets.
4. Le serveur vérifie, répond `OK` et sa propre preuve `HMAC(Kt, "srv" ‖ sid ‖ Nc ‖ Ns)` (le client sait
   alors qu'il parle au vrai serveur), plus l'éventuel message à afficher et les droits du compte (ports
   autorisés, quotas).

Clé de session : `K = HMAC(Kt, "key" ‖ sid ‖ Nc ‖ Ns)`. Deux tentatives d'`AUTH` au plus par session, et un
délai croissant par `id` de jeton et par IP en cas d'échec. Un jeton révoqué sur le portail ferme les
sessions ouvertes avec lui.

### 4.3 ANON — mode sans authentification

`ANON` remplace `HELLO`/`AUTH` : session sans compte, `mac` calculé avec une clé dérivée des seuls aléas
(protège contre les erreurs, pas contre un attaquant), destinations limitées au **port TCP 22**, **chaque
connexion (flux) coupée par le serveur 2 minutes après son OPEN** (trame `RST` ; les autres flux continuent, comme le
serveur de 2012 qui comptait par connexion), et la session elle-même coupée 15 minutes après son ouverture.
Limites plus strictes par IP (nombre de sessions simultanées, nombre de sessions par heure).

### 4.4 Intégrité

Chaque requête et chaque réponse de la session porte `mac` = 24 premiers bits de
`HMAC(K, sens ‖ entête sans mac ‖ données)`. Un tiers qui voit passer les requêtes ne peut ni injecter de
données dans la session ni la fermer (il lui faudrait en moyenne 8 millions d'essais par paquet, à travers le
DNS). Les requêtes dont le mac est faux sont ignorées.

## 5. Transport fiable

* Le flux d'octets de la session (les trames du §6) est découpé en **paquets numérotés** (`seq`, 16 bits,
  modulo 65536) dans chaque sens.
* Le client garde **N requêtes en vol** (16 par défaut, réglable comme `-m`/parallèle en v2). Chaque requête
  porte le paquet montant suivant s'il y en a un, sinon c'est une simple **relève** (`kind = POLL`, nom court
  pour laisser le maximum de place à la réponse).
* Chaque réponse porte le paquet descendant le plus ancien non acquitté dont la dernière émission date de plus
  d'un délai de retransmission ; sinon une réponse vide qui acquitte.
* **Fenêtre** : 64 paquets en vol au plus dans chaque sens. Réception hors ordre mise en tampon, livraison en
  ordre. Acquittement cumulatif (`ack`) ; retransmission sur délai (estimé à partir du RTT mesuré, comme TCP).
* **Relève en attente** : quand il n'a rien à envoyer, le serveur peut garder une relève jusqu'à 300 ms avant
  de répondre, ce qui réduit fortement le nombre de requêtes à vide sans dépasser les délais des résolveurs.
* Fin de session : trame `BYE`, ou 5 minutes sans requête.

## 6. Multiplexage

Les trames circulent dans le flux fiable : `[type 1 octet][flux 2 octets][longueur 2 octets][contenu]`.

| trame | sens | contenu |
|---|---|---|
| `OPEN` | client → serveur | hôte et port de destination ; réponse `OPEN_OK` ou `OPEN_ERR` + code (refusé par la politique, injoignable...) |
| `DATA` | les deux | octets du flux TCP |
| `FIN` | les deux | fin d'émission (demi-fermeture, comme TCP) |
| `RST` | les deux | abandon du flux |
| `MSG` | serveur → client | message à afficher (maintenance, quota...) |
| `BYE` | les deux | fin de session |

La politique de destination est celle d'aujourd'hui : ports autorisés par compte (22 par défaut, 22 seulement
en mode anonyme), adresses publiques seulement. Contrôle de flux : chaque côté arrête de lire sa socket TCP
quand le tampon d'émission d'un flux dépasse 256 Ko.

### 6.1 Évolutions prévues

* `HELLO` porte la liste des **capacités** du client et la réponse celles que le serveur accepte : une
  nouvelle fonction s'ajoute par une nouvelle capacité et de nouveaux types de trames, sans nouvelle version
  du protocole. Un côté qui reçoit un type de trame inconnu répond `RST` sur ce flux (ou l'ignore, flux 0).
* **Terminal SSH dans les clients graphiques** : rien à ajouter au protocole, le client ouvre un flux `OPEN`
  vers `serveur:22` et y branche sa propre implémentation SSH.
* **Webhooks** (capacité `webhook`) : trame `HOOK` avec l'identifiant d'un webhook défini par l'utilisateur
  sur le portail (URL, méthode, en-têtes, corps, secret de signature) et des paramètres ; le serveur fait
  l'appel HTTPS lui-même et renvoie le code et un extrait de la réponse dans `HOOK_RESULT`. Les URL ne
  transitent pas par le DNS et le serveur applique les mêmes règles que pour les destinations (pas d'adresse
  privée), avec des quotas.

## 7. Débit attendu

Avec 16 requêtes en vol, 60 ms d'aller-retour client → résolveur → serveur, et `txt-b64` à 1232 octets :
16 × 840 o / 0,06 s ≈ **220 Ko/s descendant** et 16 × 128 o / 0,06 s ≈ **34 Ko/s montant** au maximum
(proportionnel au nombre de requêtes en vol, plafonné par ce que les résolveurs acceptent par seconde).
Objectif réaliste : **50 à 200 Ko/s descendant, 15 à 30 Ko/s montant**, soit 10 à 30 fois la v2, et une
session SSH établie en moins de 2 s. À mesurer sur les grands résolveurs publics et sur des résolveurs
d'entreprise restrictifs (512 octets, A seulement : ≈ 20 Ko/s descendant attendus dans ce cas).

## 8. Côté serveur

* Nouveau traitement `v3`, séparé du code v0-v2 (qui n'est pas modifié). Le serveur actuel accepte tout label
  `vN` : la v3 doit être aiguillée avant lui.
* Limites : sessions par jeton, par compte et par IP, mémoire par session, sessions inactives purgées,
  statistiques de trafic par compte et par jeton (affichées sur le portail).
* Comptes v3 (portail) distincts des comptes v0-v2 (`users`, `manage.sh`), qui restent pour les anciens
  clients.

## 9. Portail de gestion des comptes

Application web sur `https://www.vpnoverdns.com/` (même conteneur Apache en frontal, même base PostgreSQL,
service applicatif à part). Fonctions :

* **Inscription / connexion** : **OpenID Connect avec Google uniquement** au départ (le compte est identifié
  par l'identifiant Google `sub`, l'adresse email vérifiée par Google est conservée pour le contact).
  Plus tard : d'autres fournisseurs (un même compte pouvant lier plusieurs méthodes), éventuellement
  identifiant / mot de passe avec vérification d'email.
* **Jetons d'API** : création (nom de l'appareil, droits), affichage unique du jeton (avec un QR code pour
  le saisir dans les applications mobiles), liste, révocation, date de dernière utilisation.
* **Compte** : ports de destination autorisés, quotas, statistiques de trafic, sessions en cours (avec
  possibilité de les couper), suppression du compte (obligation RGPD).
* **Webhooks** (plus tard) : définition des URL appelables depuis les clients.
* **Administration** : liste des comptes, blocage, messages, sur le modèle de `manage.sh`.

Points d'attention :

* **Envoi d'emails** (pas nécessaire tant qu'il n'y a que Google ; utile plus tard pour des notifications) :
  en direct depuis le serveur (conteneur `mail` : Postfix + DKIM, en place), SPF, DKIM et DMARC publiés, DNS
  inverse IPv4 `vpnoverdns.com` en place.
* **OAuth** : Google seulement au départ (application à déclarer dans la Google Cloud Console, avec
  `https://www.vpnoverdns.com/...` comme adresse de retour) ; Apple, Microsoft, GitHub ensuite.
* **App Store** : le jeton est créé sur le portail web et seulement collé (ou scanné) dans l'application iOS ;
  proposer « Se connecter avec Apple » sur le portail évite de toute façon les difficultés de la règle 4.8 si
  l'application ouvre un jour le portail elle-même.

## 10. Distribution du client Perl v3 par le DNS

Enregistrements `N.v3.src.vpnoverdns.com` (même encodage que `N.v1.src`), commande prête à l'emploi dans
`perl3.vpnoverdns.com`, empreinte dans `sha256.vpnoverdns.com`, générés par une extension de
`tools/update-perl-bootstrap.pl`. Comme le client v3 n'a plus besoin de Net::DNS, il n'y a qu'un seul fichier
à récupérer.

## 11. Décisions (toutes les questions sont tranchées)

* Domaine : **`vpnoverdns.com` uniquement** (`tun.vpnoverdns.com`), pas de domaines supplémentaires.
* Portail en Java (conteneur à part) ; comptes v3 et comptes de l'ancien service totalement séparés.
* Connexion au portail par OAuth Google uniquement au départ ; jetons d'API ; plus de connexion par mot de
  passe dans le protocole.
* Mode anonyme : port 22 seulement ; chaque connexion (flux) est coupée par une trame RST 2 minutes après son OPEN
  (comme le serveur de 2012, par connexion), les autres continuent ; la session elle-même dure au plus 15 minutes.
* IPv6 dès la v3.
* Pas de compression pour la redirection de ports ; compression disponible pour les fonctions ajoutées
  ensuite (confidentialité et intégrité à décider fonction par fonction).
* Emails (quand il y en aura besoin) envoyés en direct par le serveur.

## Annexe A — format exact sur le fil (implémentation de référence)

Entiers en ordre réseau (gros-boutiste). base32 = alphabet `a-z2-7`, minuscules, sans `=`, bits de bourrage
nuls (les bits restants au décodage sont ignorés). HMAC = HMAC-SHA256.

### A.1 Requête

Nom : `<données en base32, découpées en labels de 63 caractères>.<entête en base32 (21 caractères)>.v3.tun.vpnoverdns.com`,
type TXT (encodages `txt-raw` / `txt-b64`), AAAA ou A, classe IN, avec un enregistrement OPT (EDNS, 1232 octets).

Entête (13 octets) : `sid` (3), `kind` (1 : type sur les 4 bits de poids fort, drapeaux sur les 4 autres),
`qid` (2), `seq` (2), `ack` (2), `mac` (3).

| type | valeur | `sid` | données |
|---|---|---|---|
| PROBE | 1 | 0 | `enc` (1), `size` (2) |
| HELLO | 2 | 0 | `id` du jeton (5), `Nc` (8), `enc` (1), `max` (2), capacités (2), version du logiciel (texte) |
| AUTH | 3 | session | preuve (16) = HMAC(Kt, "auth" ‖ sid(3) ‖ Nc ‖ Ns)[0..16) |
| ANON | 4 | 0 | `Nc` (8), `enc` (1), `max` (2), capacités (2), version du logiciel (texte) |
| DATA | 5 | session | paquet montant (drapeau `1` = la requête porte le paquet `seq`) ou rien (relève) |

`mac` des requêtes DATA = HMAC(K, "C" ‖ entête[0..10) ‖ données)[0..3) ; nul pour les autres types.
`enc` : 0 `txt-raw`, 1 `txt-b64`, 2 `aaaa`, 3 `a`. `max` : 512 à 1232.

### A.2 Réponse

Chaîne de réponse `[len (2)][rcode (1)][corps]`, `len` = 1 + longueur du corps, portée par :
`txt-raw` un TXT découpé en chaînes de 255 octets ; `txt-b64` idem en base64 ; `aaaa` / `a` un enregistrement
par tranche de 15 / 3 octets, préfixée de son index (1 octet). TTL 0, AA, question recopiée telle quelle.

`rcode` : 0 OK, 1 session inconnue ou fermée, 2 mac faux, 3 authentification refusée, 4 accès refusé,
5 serveur saturé, 6 requête invalide, 7 session expirée (mode anonyme), 8 quota mensuel dépassé (réponse à HELLO).

| type | corps de la réponse OK |
|---|---|
| PROBE | `count` (2), puis `count` octets valant `i & 0xff` (remplit le message jusqu'à `size`) |
| HELLO | `sid` (3), `Ns` (8) |
| AUTH | preuve serveur (16) = HMAC(Kt, "srv" ‖ sid ‖ Nc ‖ Ns)[0..16), nombre de ports (1), ports (2 × n), message (texte) |
| ANON | `sid` (3), `Ns` (8), durée de vie de chaque flux en secondes (2), message (texte) |
| DATA | `mac` (3), `dseq` (2), `ack` (2), drapeaux (1 : `1` = un paquet descendant suit), paquet |

Clés : `Kt` = HMAC(secret du jeton, "vpnoverdns-v3-token") ; `K` = HMAC(Kt, "key" ‖ sid ‖ Nc ‖ Ns) ;
en mode anonyme `K` = HMAC("vpnoverdns-v3-anonymous", "key" ‖ sid ‖ Nc ‖ Ns).
`mac` des réponses DATA = HMAC(K, "S" ‖ qid (2) ‖ rcode (1) ‖ dseq ‖ ack ‖ drapeaux ‖ paquet)[0..3).
Jeton : `vod3_<id : 8 car. base32 = 5 octets>_<secret : 52 car. base32 = 32 octets>`.

### A.3 Transport et trames

* Numéros de paquets sur 16 bits, premier paquet = 1 dans chaque sens ; `ack` = dernier paquet reçu en
  séquence (0 au départ) ; fenêtre de 64 paquets non acquittés ; le récepteur accepte jusqu'à 128 paquets
  d'avance.
* Retransmission : délai = 2 × RTT lissé + 50 ms (serveur, borné à 150 ms – 2 s ; RTT mesuré entre l'envoi
  d'un paquet et son acquittement, paquets émis une seule fois) ; client : 2 × RTT + 100 ms, 0,3 s minimum ;
  une requête sans réponse au bout de 4 × RTT (0,4 s à 3 s) est considérée perdue.
* Le client limite ses requêtes (400 par seconde par défaut) : les résolveurs publics brident les clients trop
  bavards (constaté avec Google après des dizaines de milliers de requêtes de test).
* Trames : `[type (1)][flux (2)][longueur (2)][données]` ; OPEN = port (2) + hôte (texte, nom ou adresse
  IPv4 / IPv6) ; OPEN_ERR = code (1 refusé, 2 injoignable, 3 nom introuvable, 4 trop de flux) + texte. Le
  serveur essaie les adresses IPv4 publiques puis IPv6 publiques. FIN = demi-fermeture (le serveur ferme son
  sens d'émission vers la destination et continue de lire sa réponse).
* Flux d'une session anonyme : RST 2 minutes (`V3_ANONYMOUS_SECONDS`) après son OPEN.
* Fin d'une session anonyme : réponse `rcode` 7 à toute requête après 15 minutes (`V3_ANONYMOUS_SESSION_SECONDS`, au
  lieu d'une trame BYE).
* QUOTA (type 9, serveur → client, flux 0) = consommé du mois (8) + quota mensuel (8), en octets : trafic montant
  + descendant passé dans le tunnel (contenu des paquets, sans les retransmissions). Envoyée après AUTH puis à chaque
  changement (le serveur compte toutes les 10 s). Un client qui ne la connaît pas l'ignore (flux 0). Message MSG à
  90 % ; au quota, le serveur fait RST sur chaque flux, envoie BYE avec le motif, refuse les OPEN, puis refuse les
  nouvelles sessions (HELLO → `rcode` 8) jusqu'à la remise à zéro du 1er du mois (cron) ; 100 Mo par défaut par
  compte (`manage.sh v3quota`). Les sessions anonymes n'ont pas de quota (2 minutes par connexion, 15 minutes par session).

### A.4 Mesures (2026-11-09, client Perl depuis le serveur lui-même, fichier de 1 Mo / envoi de 512 Ko)

| chemin | descendant | montant |
|---|---|---|
| direct (sans résolveur) | 5,7 Mo/s | 556 Ko/s |
| résolveur Hetzner | 263 Ko/s | — |
| Google 8.8.8.8 | 116 à 185 Ko/s | 210 Ko/s |
| Cloudflare 1.1.1.1 | 20 à 32 Ko/s | 13 Ko/s |
| Quad9 9.9.9.9 | ne relaie pas les requêtes du tunnel (filtrage) | — |

À comparer à la v2 : environ 6 Ko/s descendant et 2,4 Ko/s montant.
