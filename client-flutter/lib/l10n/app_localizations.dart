import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('en', 'AU'),
    Locale('en', 'CA'),
    Locale('en', 'GB'),
    Locale('es'),
    Locale('es', 'MX'),
    Locale('fi'),
    Locale('fr'),
    Locale('fr', 'CA'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kn'),
    Locale('ko'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('or'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// tab title
  ///
  /// In fr, this message translates to:
  /// **'Terminal'**
  String get tabTerminal;

  /// tab title: saved SSH servers (hosts)
  ///
  /// In fr, this message translates to:
  /// **'Hôtes SSH'**
  String get tabHosts;

  /// tab title; also a section title (port forwards through DNS)
  ///
  /// In fr, this message translates to:
  /// **'Tunnels'**
  String get tabTunnels;

  /// tab title: settings
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get tabSettings;

  /// tab title: event log
  ///
  /// In fr, this message translates to:
  /// **'Journal'**
  String get tabLog;

  /// small red text: monthly traffic quota reached
  ///
  /// In fr, this message translates to:
  /// **'quota du mois atteint'**
  String get quotaReached;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// tooltip of a button editing an item
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @paste.
  ///
  /// In fr, this message translates to:
  /// **'Coller'**
  String get paste;

  /// context menu
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get copy;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @ok.
  ///
  /// In fr, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @accept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get accept;

  /// No description provided for @refuse.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get refuse;

  /// button: replace the stored server host key
  ///
  /// In fr, this message translates to:
  /// **'Remplacer la clé'**
  String get replaceKey;

  /// No description provided for @none.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get none;

  /// short validation message of a required field
  ///
  /// In fr, this message translates to:
  /// **'Obligatoire'**
  String get requiredField;

  /// No description provided for @portRange.
  ///
  /// In fr, this message translates to:
  /// **'Port de 1 à 65535'**
  String get portRange;

  /// No description provided for @add.
  ///
  /// In fr, this message translates to:
  /// **'+ Ajouter'**
  String get add;

  /// button: forget the stored host key fingerprint
  ///
  /// In fr, this message translates to:
  /// **'Oublier'**
  String get forget;

  /// No description provided for @port.
  ///
  /// In fr, this message translates to:
  /// **'Port'**
  String get port;

  /// legend of the download rate (lowercase)
  ///
  /// In fr, this message translates to:
  /// **'réception'**
  String get legendDown;

  /// legend of the upload rate (lowercase)
  ///
  /// In fr, this message translates to:
  /// **'émission'**
  String get legendUp;

  /// state pill
  ///
  /// In fr, this message translates to:
  /// **'Connecté'**
  String get stateConnected;

  /// anonymous mode: each connection is cut by the server after N seconds
  ///
  /// In fr, this message translates to:
  /// **'anonyme · {seconds} s par connexion'**
  String stateAnonPerConn(int seconds);

  /// anonymous mode: the next connection will be cut in m:ss
  ///
  /// In fr, this message translates to:
  /// **'anonyme · coupure {time}'**
  String stateAnonCut(String time);

  /// DNS tunnel session number and its duration
  ///
  /// In fr, this message translates to:
  /// **'session {id} · {duration}'**
  String stateSession(String id, String duration);

  /// No description provided for @stateConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion…'**
  String get stateConnecting;

  /// probing the DNS resolver capabilities
  ///
  /// In fr, this message translates to:
  /// **'sondage du résolveur'**
  String get stateProbing;

  /// No description provided for @stateDirect.
  ///
  /// In fr, this message translates to:
  /// **'SSH direct'**
  String get stateDirect;

  /// No description provided for @stateDirectSub.
  ///
  /// In fr, this message translates to:
  /// **'sans tunnel DNS · réseau routé'**
  String get stateDirectSub;

  /// state pill: no session open
  ///
  /// In fr, this message translates to:
  /// **'En veille'**
  String get stateIdle;

  /// No description provided for @stateIdleSub.
  ///
  /// In fr, this message translates to:
  /// **'session ouverte à la première connexion'**
  String get stateIdleSub;

  /// button
  ///
  /// In fr, this message translates to:
  /// **'Connecter'**
  String get connect;

  /// button
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter'**
  String get disconnect;

  /// tooltip
  ///
  /// In fr, this message translates to:
  /// **'Quand le réseau est routé vers Internet : les nouveaux terminaux SSH se connectent directement aux hôtes, sans passer par le DNS (bien plus rapide). Les tunnels de l’onglet Tunnels passent toujours par le DNS.'**
  String get directTipIdle;

  /// tooltip
  ///
  /// In fr, this message translates to:
  /// **'Déconnectez d’abord la session DNS pour passer en SSH direct'**
  String get directTipBusy;

  /// switch label
  ///
  /// In fr, this message translates to:
  /// **'SSH direct, sans DNS (réseau routé)'**
  String get directLabel;

  /// No description provided for @windowMinute.
  ///
  /// In fr, this message translates to:
  /// **'Dernière minute'**
  String get windowMinute;

  /// No description provided for @windowHour.
  ///
  /// In fr, this message translates to:
  /// **'Dernière heure'**
  String get windowHour;

  /// No description provided for @windowDay.
  ///
  /// In fr, this message translates to:
  /// **'Dernier jour'**
  String get windowDay;

  /// graph window: since the application was launched
  ///
  /// In fr, this message translates to:
  /// **'Depuis le lancement'**
  String get windowAll;

  /// metric tile: round-trip time
  ///
  /// In fr, this message translates to:
  /// **'Aller-retour'**
  String get metricRtt;

  /// metric tile: packet loss
  ///
  /// In fr, this message translates to:
  /// **'Pertes'**
  String get metricLoss;

  /// metric tile: DNS queries per second
  ///
  /// In fr, this message translates to:
  /// **'Requêtes/s'**
  String get metricQps;

  /// metric tile: queries in flight
  ///
  /// In fr, this message translates to:
  /// **'En vol'**
  String get metricInFlight;

  /// metric tile and setting: how the server data is encoded in DNS answers
  ///
  /// In fr, this message translates to:
  /// **'Encodage'**
  String get metricEncoding;

  /// metric tile: DNS resolver
  ///
  /// In fr, this message translates to:
  /// **'Résolveur'**
  String get metricResolver;

  /// lowercase: the system resolver
  ///
  /// In fr, this message translates to:
  /// **'système'**
  String get systemLower;

  /// {listening}: number of tunnels listening; {connections}: text like "2 connexions"
  ///
  /// In fr, this message translates to:
  /// **'{listening} en écoute · {connections}'**
  String tunnelsSummary(int listening, String connections);

  /// number of open connections
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, one{{n} connexion} other{{n} connexions}}'**
  String connectionsCount(int n);

  /// No description provided for @noTunnelListening.
  ///
  /// In fr, this message translates to:
  /// **'Aucun tunnel en écoute'**
  String get noTunnelListening;

  /// lowercase: a tunnel is listening on its local port
  ///
  /// In fr, this message translates to:
  /// **'en écoute'**
  String get listeningLower;

  /// No description provided for @quotaMonth.
  ///
  /// In fr, this message translates to:
  /// **'Trafic du mois'**
  String get quotaMonth;

  /// No description provided for @quotaNote.
  ///
  /// In fr, this message translates to:
  /// **'réception + émission dans le tunnel · remis à zéro le 1er du mois'**
  String get quotaNote;

  /// UPPERCASE label under the speed gauge digits; keep short
  ///
  /// In fr, this message translates to:
  /// **'KBIT/S · RÉCEPTION'**
  String get gaugeUnit;

  /// accessibility label
  ///
  /// In fr, this message translates to:
  /// **'Débit : {down} kbit/s en réception, {up} kbit/s en émission'**
  String gaugeSemantics(String down, String up);

  /// graph tooltip: peak rate
  ///
  /// In fr, this message translates to:
  /// **'pic {rate} kbit/s'**
  String peakRate(String rate);

  /// graph tooltip: the application was not running at that time
  ///
  /// In fr, this message translates to:
  /// **'application arrêtée'**
  String get appStopped;

  /// bytes (French "octets"): use the local abbreviation, e.g. B
  ///
  /// In fr, this message translates to:
  /// **'{v} o'**
  String bytesB(String v);

  /// kilobytes (French Ko)
  ///
  /// In fr, this message translates to:
  /// **'{v} Ko'**
  String bytesK(String v);

  /// megabytes (French Mo)
  ///
  /// In fr, this message translates to:
  /// **'{v} Mo'**
  String bytesM(String v);

  /// gigabytes (French Go)
  ///
  /// In fr, this message translates to:
  /// **'{v} Go'**
  String bytesG(String v);

  /// duration hours and minutes
  ///
  /// In fr, this message translates to:
  /// **'{h} h {m} min'**
  String durHM(int h, int m);

  /// No description provided for @durM.
  ///
  /// In fr, this message translates to:
  /// **'{m} min'**
  String durM(int m);

  /// duration in seconds
  ///
  /// In fr, this message translates to:
  /// **'{s} s'**
  String durS(int s);

  /// No description provided for @encTitle.
  ///
  /// In fr, this message translates to:
  /// **'Encodage des réponses DNS'**
  String get encTitle;

  /// No description provided for @encIntro.
  ///
  /// In fr, this message translates to:
  /// **'Les données qui descendent du serveur voyagent dans les réponses DNS. L’encodage dit sous quelle forme. À chaque connexion, l’application essaie du plus efficace au plus tolérant et garde le premier que votre résolveur laisse passer intact.'**
  String get encIntro;

  /// No description provided for @encRowRaw.
  ///
  /// In fr, this message translates to:
  /// **'octets bruts : le plus rapide'**
  String get encRowRaw;

  /// No description provided for @encRowB64.
  ///
  /// In fr, this message translates to:
  /// **'base64, si le résolveur abîme les octets non imprimables'**
  String get encRowB64;

  /// No description provided for @encRowAaaa.
  ///
  /// In fr, this message translates to:
  /// **'adresses IPv6, si les réponses TXT sont filtrées'**
  String get encRowAaaa;

  /// No description provided for @encRowA.
  ///
  /// In fr, this message translates to:
  /// **'adresses IPv4 : passe partout, le plus lent'**
  String get encRowA;

  /// table column header (DNS record type)
  ///
  /// In fr, this message translates to:
  /// **'Type'**
  String get encType;

  /// bold run-in heading of a paragraph, followed by a space
  ///
  /// In fr, this message translates to:
  /// **'Débit. '**
  String get encThroughputHead;

  /// No description provided for @encThroughputBody.
  ///
  /// In fr, this message translates to:
  /// **'Les colonnes donnent les données utiles par réponse. Le débit descendant leur est à peu près proportionnel : à nombre de requêtes égal, txt-raw va environ 4,5 fois plus vite que a. Le sens montant (128 octets par requête) ne dépend pas de l’encodage.'**
  String get encThroughputBody;

  /// bold run-in heading, followed by a space; sizes in bytes
  ///
  /// In fr, this message translates to:
  /// **'1232 ou 512. '**
  String get enc1232Head;

  /// No description provided for @enc1232Body.
  ///
  /// In fr, this message translates to:
  /// **'Taille de réponse que le chemin jusqu’à vous laisse passer : 1232 octets avec EDNS, 512 sinon (environ trois fois moins de débit).'**
  String get enc1232Body;

  /// bold run-in heading, followed by a space
  ///
  /// In fr, this message translates to:
  /// **'Forcer un encodage '**
  String get encForceHead;

  /// continues the sentence started by the heading "Forcer un encodage"; "Réglages › Avancé" is the settings path
  ///
  /// In fr, this message translates to:
  /// **'(Réglages › Avancé) n’est utile que si « auto » choisit mal. Un encodage trop ambitieux pour le résolveur donne des pertes, ou pas de connexion du tout.'**
  String get encForceBody;

  /// No description provided for @encNoSession.
  ///
  /// In fr, this message translates to:
  /// **'Pas de session ouverte : l’encodage sera choisi à la prochaine connexion.'**
  String get encNoSession;

  /// No description provided for @welcome.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue dans VPN-over-DNS'**
  String get welcome;

  /// No description provided for @welcomeSub.
  ///
  /// In fr, this message translates to:
  /// **'Vos connexions TCP passent par le DNS, là où le reste est bloqué.'**
  String get welcomeSub;

  /// No description provided for @cardAccount.
  ///
  /// In fr, this message translates to:
  /// **'Avec mon compte'**
  String get cardAccount;

  /// No description provided for @cardAccountText.
  ///
  /// In fr, this message translates to:
  /// **'Tous vos ports autorisés, sans limite de durée. Créez un jeton sur le portail, puis collez-le ici.'**
  String get cardAccountText;

  /// No description provided for @cardAnon.
  ///
  /// In fr, this message translates to:
  /// **'Essai anonyme'**
  String get cardAnon;

  /// No description provided for @cardAnonText.
  ///
  /// In fr, this message translates to:
  /// **'Sans compte : ssh (port 22) uniquement, session coupée au bout de 2 minutes.'**
  String get cardAnonText;

  /// API token (secret string starting with vod3_)
  ///
  /// In fr, this message translates to:
  /// **'Jeton d’API'**
  String get apiToken;

  /// keep the URL unchanged
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de jeton ? Connectez-vous au portail https://www.vpnoverdns.com avec Google.'**
  String get noTokenYet;

  /// button: opens the web portal (sign-in with Google) where the user creates an account and API tokens
  ///
  /// In fr, this message translates to:
  /// **'Se connecter ou créer un compte'**
  String get openPortal;

  /// notification title: the server refused the API token
  ///
  /// In fr, this message translates to:
  /// **'Jeton refusé'**
  String get tokenRefusedTitle;

  /// use the translated names of the Settings tab and of the VPN-over-DNS account card
  ///
  /// In fr, this message translates to:
  /// **'Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, puis enregistrez-le dans Réglages › Compte VPN-over-DNS, ou passez en mode anonyme.'**
  String get tokenRefused;

  /// No description provided for @anonInfo.
  ///
  /// In fr, this message translates to:
  /// **'L’essai anonyme ouvre une session de 2 minutes vers le port 22 de la machine de votre choix. Un compte gratuit lève ces limites.'**
  String get anonInfo;

  /// No description provided for @pathTest.
  ///
  /// In fr, this message translates to:
  /// **'Test du chemin DNS'**
  String get pathTest;

  /// lowercase: test in progress
  ///
  /// In fr, this message translates to:
  /// **'en cours…'**
  String get inProgress;

  /// No description provided for @testResult.
  ///
  /// In fr, this message translates to:
  /// **'résolveur {resolver} · {ms} ms'**
  String testResult(String resolver, int ms);

  /// No description provided for @noAnswer.
  ///
  /// In fr, this message translates to:
  /// **'pas de réponse'**
  String get noAnswer;

  /// No description provided for @testingText.
  ///
  /// In fr, this message translates to:
  /// **'Quelques requêtes vers le serveur VPN-over-DNS à travers votre résolveur…'**
  String get testingText;

  /// No description provided for @testOkText.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur répond à travers votre résolveur.'**
  String get testOkText;

  /// No description provided for @testFailText.
  ///
  /// In fr, this message translates to:
  /// **'Votre résolveur ne relaie pas les requêtes du tunnel : choisissez-en un autre dans les réglages.'**
  String get testFailText;

  /// No description provided for @continueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// keep vod3_ unchanged
  ///
  /// In fr, this message translates to:
  /// **'Jeton invalide : il commence par vod3_ et vient du portail'**
  String get tokenInvalid;

  /// No description provided for @permanentTunnels.
  ///
  /// In fr, this message translates to:
  /// **'Tunnels permanents'**
  String get permanentTunnels;

  /// No description provided for @tunnelsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Les tunnels « au démarrage » écoutent dès le lancement de l’application. La session DNS n’est ouverte qu’à la première connexion locale, puis refermée après quelques minutes sans connexion.'**
  String get tunnelsIntro;

  /// button
  ///
  /// In fr, this message translates to:
  /// **'+ Nouveau tunnel'**
  String get newTunnelButton;

  /// keep host name and port unchanged
  ///
  /// In fr, this message translates to:
  /// **'Aucun tunnel. Exemple : port local 2222 vers mon-serveur.example.com:22.'**
  String get noTunnelExample;

  /// No description provided for @portsRefused.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » : votre compte n’autorise que les ports {ports} (le port {port} sera refusé). Les ports se règlent sur le portail.'**
  String portsRefused(String name, String ports, int port);

  /// No description provided for @colName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get colName;

  /// table column: local listening address and port
  ///
  /// In fr, this message translates to:
  /// **'Écoute locale'**
  String get colLocal;

  /// No description provided for @colDest.
  ///
  /// In fr, this message translates to:
  /// **'Destination'**
  String get colDest;

  /// table column: tunnel starts when the application starts
  ///
  /// In fr, this message translates to:
  /// **'Au démarrage'**
  String get colAuto;

  /// No description provided for @colState.
  ///
  /// In fr, this message translates to:
  /// **'État'**
  String get colState;

  /// No description provided for @colTraffic.
  ///
  /// In fr, this message translates to:
  /// **'Trafic'**
  String get colTraffic;

  /// lowercase state: tunnel stopped
  ///
  /// In fr, this message translates to:
  /// **'arrêté'**
  String get stoppedLower;

  /// lowercase state: local port already in use
  ///
  /// In fr, this message translates to:
  /// **'port local occupé'**
  String get portBusy;

  /// lowercase state
  ///
  /// In fr, this message translates to:
  /// **'erreur'**
  String get errorLower;

  /// suffix appended to a state, begins with a space and a middle dot
  ///
  /// In fr, this message translates to:
  /// **' · coupure {time}'**
  String cutSuffix(String time);

  /// No description provided for @deleteTunnelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le tunnel ?'**
  String get deleteTunnelTitle;

  /// No description provided for @deleteTunnelBody.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » ne sera plus en écoute.'**
  String deleteTunnelBody(String name);

  /// No description provided for @newTunnelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau tunnel'**
  String get newTunnelTitle;

  /// No description provided for @editTunnelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le tunnel'**
  String get editTunnelTitle;

  /// placeholder example of a tunnel name (home SSH)
  ///
  /// In fr, this message translates to:
  /// **'SSH maison'**
  String get tunnelNameHint;

  /// No description provided for @bindAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse d’écoute'**
  String get bindAddress;

  /// No description provided for @localPort.
  ///
  /// In fr, this message translates to:
  /// **'Port local'**
  String get localPort;

  /// keep the IP addresses unchanged
  ///
  /// In fr, this message translates to:
  /// **'127.0.0.1 : cette machine seulement ; 0.0.0.0 : tout le réseau local.'**
  String get bindHelp;

  /// No description provided for @destination.
  ///
  /// In fr, this message translates to:
  /// **'Destination (nom ou adresse)'**
  String get destination;

  /// No description provided for @listenAtStart.
  ///
  /// In fr, this message translates to:
  /// **'Écouter au démarrage de l’application'**
  String get listenAtStart;

  /// No description provided for @nameDestRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom et destination obligatoires'**
  String get nameDestRequired;

  /// No description provided for @portsBetween.
  ///
  /// In fr, this message translates to:
  /// **'Ports entre 1 et 65535'**
  String get portsBetween;

  /// No description provided for @copyForSupport.
  ///
  /// In fr, this message translates to:
  /// **'Copier pour le support'**
  String get copyForSupport;

  /// No description provided for @logCopied.
  ///
  /// In fr, this message translates to:
  /// **'Journal copié'**
  String get logCopied;

  /// No description provided for @searchLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get searchLabel;

  /// search field placeholder
  ///
  /// In fr, this message translates to:
  /// **'nom, adresse…'**
  String get searchHint;

  /// No description provided for @unnamed.
  ///
  /// In fr, this message translates to:
  /// **'(sans nom)'**
  String get unnamed;

  /// No description provided for @unsavedChanges.
  ///
  /// In fr, this message translates to:
  /// **'Modifications non enregistrées'**
  String get unsavedChanges;

  /// No description provided for @duplicateTip.
  ///
  /// In fr, this message translates to:
  /// **'Dupliquer l’hôte (nom suivi de #1, #2…)'**
  String get duplicateTip;

  /// No description provided for @deleteHostTip.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l’hôte'**
  String get deleteHostTip;

  /// No description provided for @newHostButton.
  ///
  /// In fr, this message translates to:
  /// **'+ Nouvel hôte'**
  String get newHostButton;

  /// {path} is a file path, keep unchanged
  ///
  /// In fr, this message translates to:
  /// **'Importe les hôtes de {path}'**
  String importTip(String path);

  /// {path} is a file path, keep unchanged
  ///
  /// In fr, this message translates to:
  /// **'Importer {path}'**
  String importButton(String path);

  /// {path} is a file path
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez un hôte, ou importez votre {path}.'**
  String emptyHosts(String path);

  /// base name of a duplicated host: "Hôte #1"
  ///
  /// In fr, this message translates to:
  /// **'Hôte'**
  String get hostBase;

  /// No description provided for @deleteHostTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l’hôte ?'**
  String get deleteHostTitle;

  /// No description provided for @deleteHostBody.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » et ses secrets enregistrés seront supprimés.'**
  String deleteHostBody(String name);

  /// {path} is a file path
  ///
  /// In fr, this message translates to:
  /// **'{path} introuvable'**
  String importNotFound(String path);

  /// toast; {path} is a file path
  ///
  /// In fr, this message translates to:
  /// **'{n, plural, one{{n} hôte importé de {path}} other{{n} hôtes importés de {path}}}'**
  String importedHosts(int n, String path);

  /// option: no persistent session
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get persistNo;

  /// No description provided for @persistAuto.
  ///
  /// In fr, this message translates to:
  /// **'Auto (tmux, sinon screen, sinon zellij)'**
  String get persistAuto;

  /// a persistent session survives disconnections (tmux/screen/zellij on the server)
  ///
  /// In fr, this message translates to:
  /// **'Session persistante sur le serveur'**
  String get persistTitle;

  /// No description provided for @sessionName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la session'**
  String get sessionName;

  /// No description provided for @persistHelpOff.
  ///
  /// In fr, this message translates to:
  /// **'Avec une session persistante, vos programmes continuent sur le serveur quand la connexion est perdue, et la session peut être reprise : l’application se reconnecte toute seule et vous retrouvez votre écran.'**
  String get persistHelpOff;

  /// {autoNote} is empty or the text of persistAutoNote followed by a space
  ///
  /// In fr, this message translates to:
  /// **'Chaque terminal vers cet hôte a sa propre session sur le serveur : « {name}-1 », « {name}-2 »… (le premier numéro libre), créée si elle n’existe pas (la commande au démarrage n’est lancée qu’à sa création). Connexion perdue : reconnexion automatique, jusqu’à 8 tentatives sur 4 minutes. Un terminal fermé laisse sa session sur le serveur : le prochain terminal la retrouve. {autoNote}Pour quitter sans fermer la session : détacher (tmux : Ctrl-b d, screen : Ctrl-a d, zellij : Ctrl-o d).'**
  String persistHelpOn(String name, String autoNote);

  /// inserted into persistHelpOn; no trailing space
  ///
  /// In fr, this message translates to:
  /// **'Auto prend le premier outil installé sur le serveur ; s’il n’y en a aucun, un shell normal.'**
  String get persistAutoNote;

  /// {fields} is a comma separated list of missing fields
  ///
  /// In fr, this message translates to:
  /// **'À remplir : {fields}'**
  String fillIn(String fields);

  /// No description provided for @fillInSaved.
  ///
  /// In fr, this message translates to:
  /// **'À remplir (réglages enregistrés) : {fields}'**
  String fillInSaved(String fields);

  /// No description provided for @openSavedTip.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre le terminal avec les réglages enregistrés ; vos modifications restent dans le formulaire'**
  String get openSavedTip;

  /// No description provided for @openWithoutSave.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir un terminal sans enregistrer'**
  String get openWithoutSave;

  /// No description provided for @openTerminal.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir un terminal'**
  String get openTerminal;

  /// No description provided for @newHostTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel hôte'**
  String get newHostTitle;

  /// keep the leading bullet
  ///
  /// In fr, this message translates to:
  /// **'● Modifications non enregistrées'**
  String get unsavedBanner;

  /// No description provided for @cancelChangesTip.
  ///
  /// In fr, this message translates to:
  /// **'Annuler les modifications : le formulaire revient aux réglages enregistrés'**
  String get cancelChangesTip;

  /// No description provided for @fillBeforeSave.
  ///
  /// In fr, this message translates to:
  /// **'À remplir avant d’enregistrer : {fields}'**
  String fillBeforeSave(String fields);

  /// No description provided for @displayName.
  ///
  /// In fr, this message translates to:
  /// **'Nom affiché'**
  String get displayName;

  /// No description provided for @hostField.
  ///
  /// In fr, this message translates to:
  /// **'Hôte (nom ou adresse IPv4 / IPv6)'**
  String get hostField;

  /// No description provided for @userField.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur'**
  String get userField;

  /// No description provided for @authTitle.
  ///
  /// In fr, this message translates to:
  /// **'Authentification'**
  String get authTitle;

  /// authentication choice: use the default of the settings
  ///
  /// In fr, this message translates to:
  /// **'Par défaut'**
  String get authInherit;

  /// No description provided for @authKey.
  ///
  /// In fr, this message translates to:
  /// **'Clé SSH'**
  String get authKey;

  /// No description provided for @authPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get authPassword;

  /// {dir} is a folder path such as ~/.ssh
  ///
  /// In fr, this message translates to:
  /// **'Clés de {dir}'**
  String authDefaultKeysDir(String dir);

  /// No description provided for @privateKey.
  ///
  /// In fr, this message translates to:
  /// **'Clé privée'**
  String get privateKey;

  /// {store} is the name of the system credential store (see storeMac...)
  ///
  /// In fr, this message translates to:
  /// **'Passphrase (gardée dans le {store} ; vide : demandée si la clé en a une)'**
  String passphraseLabel(String store);

  /// No description provided for @passwordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe (gardé dans le {store} ; vide : demandé à chaque connexion)'**
  String passwordLabel(String store);

  /// No description provided for @noPublicKey.
  ///
  /// In fr, this message translates to:
  /// **'pas de clé publique (.pub) à côté'**
  String get noPublicKey;

  /// No description provided for @copyPublicKey.
  ///
  /// In fr, this message translates to:
  /// **'Copier la clé publique'**
  String get copyPublicKey;

  /// No description provided for @publicKeyCopied.
  ///
  /// In fr, this message translates to:
  /// **'Clé publique copiée'**
  String get publicKeyCopied;

  /// No description provided for @generateKey.
  ///
  /// In fr, this message translates to:
  /// **'Générer une nouvelle clé'**
  String get generateKey;

  /// No description provided for @inheritText.
  ///
  /// In fr, this message translates to:
  /// **'Authentification par défaut, réglée dans Réglages : {value}.'**
  String inheritText(String value);

  /// lowercase; {path} is a file path
  ///
  /// In fr, this message translates to:
  /// **'clé {path}'**
  String defaultAuthKey(String path);

  /// lowercase
  ///
  /// In fr, this message translates to:
  /// **'clés standard de {dir} (id_ed25519, id_ecdsa, id_rsa)'**
  String defaultAuthStdDir(String dir);

  /// {path} is a file path
  ///
  /// In fr, this message translates to:
  /// **'Essaie {path}, id_ecdsa puis id_rsa.'**
  String triesKeys(String path);

  /// host key fingerprint
  ///
  /// In fr, this message translates to:
  /// **'Empreinte du serveur :'**
  String get fingerprintLabel;

  /// No description provided for @fingerprintNone.
  ///
  /// In fr, this message translates to:
  /// **'enregistrée à la première connexion'**
  String get fingerprintNone;

  /// {date} is a dd/mm/yyyy date
  ///
  /// In fr, this message translates to:
  /// **'· vue le {date}'**
  String fingerprintSeen(String date);

  /// SSH port forwardings (-L/-R)
  ///
  /// In fr, this message translates to:
  /// **'Redirections de cet hôte (dans la session SSH)'**
  String get forwardsTitle;

  /// keep -L and -R
  ///
  /// In fr, this message translates to:
  /// **'Aucune. Locale (-L) : un port de cette machine vers une adresse vue du serveur ; distante (-R) : un port du serveur vers cette machine.'**
  String get forwardsNone;

  /// No description provided for @startupCommand.
  ///
  /// In fr, this message translates to:
  /// **'Commande au démarrage'**
  String get startupCommand;

  /// keep ProxyJump
  ///
  /// In fr, this message translates to:
  /// **'Rebond (ProxyJump)'**
  String get jumpHost;

  /// No description provided for @keepalive.
  ///
  /// In fr, this message translates to:
  /// **'Keepalive (secondes, 0 : aucun)'**
  String get keepalive;

  /// No description provided for @themeAndFont.
  ///
  /// In fr, this message translates to:
  /// **'Thème et police du terminal'**
  String get themeAndFont;

  /// No description provided for @themeNight.
  ///
  /// In fr, this message translates to:
  /// **'Nuit'**
  String get themeNight;

  /// No description provided for @themeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// No description provided for @themeOption.
  ///
  /// In fr, this message translates to:
  /// **'{theme} · {size} pt'**
  String themeOption(String theme, int size);

  /// keep -L
  ///
  /// In fr, this message translates to:
  /// **'Locale -L'**
  String get fwdLocal;

  /// keep -R
  ///
  /// In fr, this message translates to:
  /// **'Distante -R'**
  String get fwdRemote;

  /// placeholder, lowercase
  ///
  /// In fr, this message translates to:
  /// **'port'**
  String get portHint;

  /// placeholder, lowercase
  ///
  /// In fr, this message translates to:
  /// **'hôte de destination'**
  String get destHostHint;

  /// No description provided for @hostOnlyProblem.
  ///
  /// In fr, this message translates to:
  /// **'L’hôte seul : le port va dans le champ de droite'**
  String get hostOnlyProblem;

  /// tooltip
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la redirection'**
  String get removeForward;

  /// lowercase, in a list of missing fields: "À remplir : …"
  ///
  /// In fr, this message translates to:
  /// **'le nom affiché'**
  String get missName;

  /// No description provided for @missHost.
  ///
  /// In fr, this message translates to:
  /// **'l’hôte'**
  String get missHost;

  /// No description provided for @missPort.
  ///
  /// In fr, this message translates to:
  /// **'un port valide'**
  String get missPort;

  /// No description provided for @missUser.
  ///
  /// In fr, this message translates to:
  /// **'l’utilisateur'**
  String get missUser;

  /// No description provided for @missKey.
  ///
  /// In fr, this message translates to:
  /// **'la clé privée'**
  String get missKey;

  /// No description provided for @missForwards.
  ///
  /// In fr, this message translates to:
  /// **'les redirections (ports de 1 à 65535, hôte de destination)'**
  String get missForwards;

  /// No description provided for @cardAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte VPN-over-DNS'**
  String get cardAccountTitle;

  /// No description provided for @apiTokenCreated.
  ///
  /// In fr, this message translates to:
  /// **'Jeton d’API (créé sur le portail)'**
  String get apiTokenCreated;

  /// No description provided for @saveToken.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le jeton'**
  String get saveToken;

  /// No description provided for @allowedPorts.
  ///
  /// In fr, this message translates to:
  /// **'Ports autorisés : {ports}'**
  String allowedPorts(String ports);

  /// No description provided for @anonymousMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode anonyme (ssh seulement, sessions de 2 minutes)'**
  String get anonymousMode;

  /// No description provided for @tokenRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Jeton supprimé'**
  String get tokenRemoved;

  /// No description provided for @tokenSaved.
  ///
  /// In fr, this message translates to:
  /// **'Jeton enregistré dans le {store}'**
  String tokenSaved(String store);

  /// No description provided for @cardResolver.
  ///
  /// In fr, this message translates to:
  /// **'Résolveur DNS'**
  String get cardResolver;

  /// No description provided for @resolverNote.
  ///
  /// In fr, this message translates to:
  /// **'Le résolveur pèse le plus sur le débit.'**
  String get resolverNote;

  /// No description provided for @measuring.
  ///
  /// In fr, this message translates to:
  /// **'Mesure…'**
  String get measuring;

  /// No description provided for @measureAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout mesurer'**
  String get measureAll;

  /// No description provided for @enterResolverIp.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez l’adresse IP du résolveur, puis Entrée'**
  String get enterResolverIp;

  /// No description provided for @invalidIp.
  ///
  /// In fr, this message translates to:
  /// **'Adresse IP invalide'**
  String get invalidIp;

  /// No description provided for @resolverUsed.
  ///
  /// In fr, this message translates to:
  /// **'Résolveur {ip} utilisé'**
  String resolverUsed(String ip);

  /// No description provided for @resolverSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système ({addr})'**
  String resolverSystem(String addr);

  /// lowercase: not found
  ///
  /// In fr, this message translates to:
  /// **'introuvable'**
  String get notFoundLower;

  /// No description provided for @resolverCustom.
  ///
  /// In fr, this message translates to:
  /// **'Personnalisé'**
  String get resolverCustom;

  /// No description provided for @customHint.
  ///
  /// In fr, this message translates to:
  /// **'adresse IP du résolveur, puis Entrée'**
  String get customHint;

  /// No description provided for @fasterResolver.
  ///
  /// In fr, this message translates to:
  /// **'Un résolveur plus rapide'**
  String get fasterResolver;

  /// {status} is one of notMeasured, answersIn, answersBadly (a verb phrase)
  ///
  /// In fr, this message translates to:
  /// **'{best} répond en moyenne en {ms} ms.\nCelui que vous utilisez, {current}, {status}.\n\nLe changement rouvre la session en cours.'**
  String fasterBody(String best, int ms, String current, String status);

  /// verb phrase completing "The one you use, X, …"
  ///
  /// In fr, this message translates to:
  /// **'n’a pas été mesuré'**
  String get notMeasured;

  /// verb phrase
  ///
  /// In fr, this message translates to:
  /// **'répond en {ms} ms'**
  String answersIn(int ms);

  /// verb phrase
  ///
  /// In fr, this message translates to:
  /// **'ne répond pas correctement'**
  String get answersBadly;

  /// No description provided for @staySame.
  ///
  /// In fr, this message translates to:
  /// **'Rester sur {name}'**
  String staySame(String name);

  /// No description provided for @switchTo.
  ///
  /// In fr, this message translates to:
  /// **'Passer sur {name}'**
  String switchTo(String name);

  /// lowercase
  ///
  /// In fr, this message translates to:
  /// **'système ({addr})'**
  String systemNamed(String addr);

  /// No description provided for @noReplyFilter.
  ///
  /// In fr, this message translates to:
  /// **'aucune réponse (filtre le tunnel ?)'**
  String get noReplyFilter;

  /// suffix of a measure, begins with space and middle dot
  ///
  /// In fr, this message translates to:
  /// **' · {loss} % perdues'**
  String lossSuffix(int loss);

  /// No description provided for @cardSshAuth.
  ///
  /// In fr, this message translates to:
  /// **'Authentification SSH par défaut'**
  String get cardSshAuth;

  /// No description provided for @sshAuthNote.
  ///
  /// In fr, this message translates to:
  /// **'Utilisée par les hôtes réglés sur « Par défaut » (le choix des nouveaux hôtes).'**
  String get sshAuthNote;

  /// No description provided for @cardApplication.
  ///
  /// In fr, this message translates to:
  /// **'Application'**
  String get cardApplication;

  /// No description provided for @launchAtLogin.
  ///
  /// In fr, this message translates to:
  /// **'Lancer à l’ouverture de session (fenêtre cachée, tunnels en écoute)'**
  String get launchAtLogin;

  /// macOS
  ///
  /// In fr, this message translates to:
  /// **'Rester dans la barre des menus à la fermeture de la fenêtre'**
  String get stayMenuBar;

  /// Windows system tray
  ///
  /// In fr, this message translates to:
  /// **'Rester dans la zone de notification à la fermeture de la fenêtre'**
  String get stayTray;

  /// No description provided for @autoReconnect.
  ///
  /// In fr, this message translates to:
  /// **'Reconnexion automatique si la session tombe pendant une connexion'**
  String get autoReconnect;

  /// No description provided for @notifyOnDrop.
  ///
  /// In fr, this message translates to:
  /// **'Notification quand un tunnel ou la session tombe'**
  String get notifyOnDrop;

  /// No description provided for @cardAdvanced.
  ///
  /// In fr, this message translates to:
  /// **'Avancé'**
  String get cardAdvanced;

  /// setting: number of parallel DNS queries
  ///
  /// In fr, this message translates to:
  /// **'En parallèle'**
  String get parallel;

  /// No description provided for @maxRate.
  ///
  /// In fr, this message translates to:
  /// **'Requêtes/s max'**
  String get maxRate;

  /// No description provided for @closeAfter.
  ///
  /// In fr, this message translates to:
  /// **'Fermer la session après (min sans connexion)'**
  String get closeAfter;

  /// No description provided for @verboseLog.
  ///
  /// In fr, this message translates to:
  /// **'Journal détaillé'**
  String get verboseLog;

  /// No description provided for @advancedNote.
  ///
  /// In fr, this message translates to:
  /// **'Au-delà de 400 requêtes par seconde, les résolveurs publics brident l’adresse du serveur. L’encodage s’applique tout de suite (la session est rouverte) ; les autres réglages, à la prochaine session.'**
  String get advancedNote;

  /// name of the resolver choice: the operating system resolver
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get resolverSystemName;

  /// No description provided for @copiedClipboard.
  ///
  /// In fr, this message translates to:
  /// **'Copié dans le presse-papiers'**
  String get copiedClipboard;

  /// button: resume a detached session
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get resume;

  /// No description provided for @reconnectPersistTip.
  ///
  /// In fr, this message translates to:
  /// **'Se reconnecter et retrouver la session'**
  String get reconnectPersistTip;

  /// No description provided for @reconnectTip.
  ///
  /// In fr, this message translates to:
  /// **'Se reconnecter'**
  String get reconnectTip;

  /// No description provided for @detachedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session « {name} » détachée'**
  String detachedTitle(String name);

  /// No description provided for @detachedBody.
  ///
  /// In fr, this message translates to:
  /// **'Elle continue sur {host} et peut être reprise là où vous l’avez laissée.'**
  String detachedBody(String host);

  /// No description provided for @resumeSession.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la session'**
  String get resumeSession;

  /// No description provided for @statusConnectingDirect.
  ///
  /// In fr, this message translates to:
  /// **'connexion directe…'**
  String get statusConnectingDirect;

  /// No description provided for @statusConnectingDns.
  ///
  /// In fr, this message translates to:
  /// **'connexion par le tunnel DNS…'**
  String get statusConnectingDns;

  /// No description provided for @statusViaDirect.
  ///
  /// In fr, this message translates to:
  /// **'SSH direct, sans DNS'**
  String get statusViaDirect;

  /// No description provided for @statusViaDns.
  ///
  /// In fr, this message translates to:
  /// **'via le tunnel DNS'**
  String get statusViaDns;

  /// No description provided for @statusFingerprint.
  ///
  /// In fr, this message translates to:
  /// **'{via} · empreinte vérifiée'**
  String statusFingerprint(String via);

  /// No description provided for @statusPersistent.
  ///
  /// In fr, this message translates to:
  /// **'session persistante « {name} »'**
  String statusPersistent(String name);

  /// No description provided for @statusAnonCut.
  ///
  /// In fr, this message translates to:
  /// **'connexion anonyme coupée dans {time}'**
  String statusAnonCut(String time);

  /// No description provided for @statusEnded.
  ///
  /// In fr, this message translates to:
  /// **'session terminée'**
  String get statusEnded;

  /// No description provided for @statusDetached.
  ///
  /// In fr, this message translates to:
  /// **'session « {name} » détachée'**
  String statusDetached(String name);

  /// No description provided for @statusOnServer.
  ///
  /// In fr, this message translates to:
  /// **'elle continue sur le serveur'**
  String get statusOnServer;

  /// No description provided for @statusFailed.
  ///
  /// In fr, this message translates to:
  /// **'échec de la connexion'**
  String get statusFailed;

  /// No description provided for @closeSshTip.
  ///
  /// In fr, this message translates to:
  /// **'Fermer la session SSH'**
  String get closeSshTip;

  /// No description provided for @endSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Terminer la session « {name} » ?'**
  String endSessionTitle(String name);

  /// No description provided for @endSessionBody.
  ///
  /// In fr, this message translates to:
  /// **'Les programmes qui tournent dans cette session sur {host} seront arrêtés.'**
  String endSessionBody(String host);

  /// No description provided for @endSessionNotConnected.
  ///
  /// In fr, this message translates to:
  /// **'L’onglet n’est pas connecté : une connexion sera rouverte pour cela (mot de passe ou passphrase demandés s’ils ne sont pas enregistrés). Si elle échoue, l’onglet est fermé quand même et la session peut rester sur le serveur.'**
  String get endSessionNotConnected;

  /// button: end (kill) the persistent session on the server
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get endButton;

  /// menu item: detach the persistent session (it keeps running on the server)
  ///
  /// In fr, this message translates to:
  /// **'Détacher'**
  String get detachButton;

  /// No description provided for @detachTip.
  ///
  /// In fr, this message translates to:
  /// **'L’onglet reste ; la session continue sur le serveur et pourra être reprise'**
  String get detachTip;

  /// No description provided for @endTip.
  ///
  /// In fr, this message translates to:
  /// **'Arrête la session « {name} » sur le serveur et ferme l’onglet'**
  String endTip(String name);

  /// No description provided for @allTerminals.
  ///
  /// In fr, this message translates to:
  /// **'Tous les terminaux'**
  String get allTerminals;

  /// No description provided for @newTerminalTo.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau terminal vers {host}'**
  String newTerminalTo(String host);

  /// No description provided for @fillInHosts.
  ///
  /// In fr, this message translates to:
  /// **'À remplir dans Hôtes SSH : {fields}'**
  String fillInHosts(String fields);

  /// No description provided for @newTerminal.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau terminal'**
  String get newTerminal;

  /// No description provided for @hostIncomplete.
  ///
  /// In fr, this message translates to:
  /// **'{host} (à compléter)'**
  String hostIncomplete(String host);

  /// No description provided for @noHostMenu.
  ///
  /// In fr, this message translates to:
  /// **'Aucun hôte : ajoutez-en dans « Hôtes SSH »'**
  String get noHostMenu;

  /// No description provided for @noSession.
  ///
  /// In fr, this message translates to:
  /// **'Aucune session SSH ouverte'**
  String get noSession;

  /// No description provided for @chooseHostDirect.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un hôte : connexion SSH directe, sans le tunnel DNS.'**
  String get chooseHostDirect;

  /// No description provided for @chooseHostDns.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un hôte : la connexion passe par le tunnel DNS.'**
  String get chooseHostDns;

  /// No description provided for @manageHosts.
  ///
  /// In fr, this message translates to:
  /// **'Gérer les hôtes'**
  String get manageHosts;

  /// No description provided for @prevTerminals.
  ///
  /// In fr, this message translates to:
  /// **'Terminaux précédents'**
  String get prevTerminals;

  /// No description provided for @nextTerminals.
  ///
  /// In fr, this message translates to:
  /// **'Terminaux suivants'**
  String get nextTerminals;

  /// lowercase placeholder under the name of a host whose required fields are empty
  ///
  /// In fr, this message translates to:
  /// **'à compléter'**
  String get toAdd;

  /// message printed in the terminal; "Reprendre" is the resume button label
  ///
  /// In fr, this message translates to:
  /// **'Session « {name} » détachée : elle continue sur {host} et pourra être reprise (bouton Reprendre).'**
  String sayDetachedHost(String name, String host);

  /// No description provided for @sayDetached.
  ///
  /// In fr, this message translates to:
  /// **'Session « {name} » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre).'**
  String sayDetached(String name);

  /// No description provided for @sayConnectingDns.
  ///
  /// In fr, this message translates to:
  /// **'Connexion à {host}:{port} par le tunnel DNS…'**
  String sayConnectingDns(String host, int port);

  /// No description provided for @sayEstablished.
  ///
  /// In fr, this message translates to:
  /// **'Session SSH établie en {seconds} s'**
  String sayEstablished(String seconds);

  /// No description provided for @sayPersistent.
  ///
  /// In fr, this message translates to:
  /// **'Session persistante « {name} » ({tool}) : si la connexion est perdue, elle continue sur le serveur et sera reprise à la reconnexion.'**
  String sayPersistent(String name, String tool);

  /// {limit} is the text of anonymousLimit
  ///
  /// In fr, this message translates to:
  /// **'{limit}. La session « {name} » continue sur le serveur : Reprendre la rouvre (pour {seconds} s), votre jeton supprime la limite.'**
  String sayAnonCut(String limit, String name, int seconds);

  /// No description provided for @sayDisconnected.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecté. La session « {name} » continue sur le serveur et pourra être reprise (bouton Reprendre).'**
  String sayDisconnected(String name);

  /// reason inserted before a colon in a retry message
  ///
  /// In fr, this message translates to:
  /// **'Connexion perdue'**
  String get sayConnectionLost;

  /// No description provided for @sayEnded.
  ///
  /// In fr, this message translates to:
  /// **'Session terminée.'**
  String get sayEnded;

  /// "Réglages › Compte VPN-over-DNS" and "Mode anonyme" are labels of the settings page
  ///
  /// In fr, this message translates to:
  /// **'{limit}. Pour des connexions sans limite, renseignez votre jeton dans Réglages › Compte VPN-over-DNS et décochez « Mode anonyme ».'**
  String sayAnonLimit(String limit);

  /// No description provided for @sayFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec : {error}'**
  String sayFailed(String error);

  /// No description provided for @sayJump.
  ///
  /// In fr, this message translates to:
  /// **'Rebond par {host}…'**
  String sayJump(String host);

  /// No description provided for @sayDirect.
  ///
  /// In fr, this message translates to:
  /// **'Connexion directe à {host}:{port} (sans le tunnel DNS)…'**
  String sayDirect(String host, int port);

  /// No description provided for @sayKeyMissing.
  ///
  /// In fr, this message translates to:
  /// **'Clé introuvable : {path}'**
  String sayKeyMissing(String path);

  /// dialog title asking for the SSH password of user@host
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe de {host}'**
  String askPassword(String host);

  /// No description provided for @askPassphrase.
  ///
  /// In fr, this message translates to:
  /// **'Passphrase de la clé {path}'**
  String askPassphrase(String path);

  /// No description provided for @sayKeyUnreadable.
  ///
  /// In fr, this message translates to:
  /// **'Clé {path} illisible : {error}'**
  String sayKeyUnreadable(String path, String error);

  /// No description provided for @hostKeyChangedTitle.
  ///
  /// In fr, this message translates to:
  /// **'La clé de {host} a changé !'**
  String hostKeyChangedTitle(String host);

  /// No description provided for @hostKeyFirstTitle.
  ///
  /// In fr, this message translates to:
  /// **'Première connexion à {host}'**
  String hostKeyFirstTitle(String host);

  /// No description provided for @hostKeyChangedBody.
  ///
  /// In fr, this message translates to:
  /// **'La clé présentée diffère de celle enregistrée. C’est peut-être une attaque (interception) ou une réinstallation du serveur.'**
  String get hostKeyChangedBody;

  /// No description provided for @hostKeyFirstBody.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez l’empreinte de la clé du serveur avant de l’accepter :'**
  String get hostKeyFirstBody;

  /// No description provided for @hostKeyStored.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrée : {fingerprint}'**
  String hostKeyStored(String fingerprint);

  /// No description provided for @sayForwardLocal.
  ///
  /// In fr, this message translates to:
  /// **'Redirection locale 127.0.0.1:{listen} → {host}:{port}'**
  String sayForwardLocal(int listen, String host, int port);

  /// No description provided for @sayForwardRemoteRefused.
  ///
  /// In fr, this message translates to:
  /// **'Redirection distante du port {port} refusée par le serveur'**
  String sayForwardRemoteRefused(int port);

  /// No description provided for @sayForwardRemote.
  ///
  /// In fr, this message translates to:
  /// **'Redirection distante port {listen} du serveur → {host}:{port}'**
  String sayForwardRemote(int listen, String host, int port);

  /// No description provided for @sayForwardFailed.
  ///
  /// In fr, this message translates to:
  /// **'Redirection {type} {listen} impossible : {error}'**
  String sayForwardFailed(String type, int listen, String error);

  /// No description provided for @sayGiveUp.
  ///
  /// In fr, this message translates to:
  /// **'{why} : abandon après {tries} tentatives. La session « {name} » continue sur le serveur et pourra être reprise (bouton Reprendre).'**
  String sayGiveUp(String why, int tries, String name);

  /// No description provided for @sayRetry.
  ///
  /// In fr, this message translates to:
  /// **'{why} : reconnexion dans {delay} s (tentative {n}/{total}), la session continue sur le serveur et sera reprise…'**
  String sayRetry(String why, int delay, int n, int total);

  /// No description provided for @sayEnding.
  ///
  /// In fr, this message translates to:
  /// **'Fin de la session « {name} » sur le serveur…'**
  String sayEnding(String name);

  /// No description provided for @sayEndingNew.
  ///
  /// In fr, this message translates to:
  /// **'Fin de la session « {name} » sur le serveur (nouvelle connexion)…'**
  String sayEndingNew(String name);

  /// No description provided for @askWhyEnd.
  ///
  /// In fr, this message translates to:
  /// **'Pour terminer la session « {name} » sur le serveur, une connexion est rouverte.'**
  String askWhyEnd(String name);

  /// No description provided for @logEndFailed.
  ///
  /// In fr, this message translates to:
  /// **'La session « {name} » sur {host} n’a pas pu être terminée ({error}) : l’onglet est fermé, mais elle peut continuer sur le serveur (elle réapparaîtra détachée à la prochaine connexion à cet hôte).'**
  String logEndFailed(String name, String host, String error);

  /// No description provided for @sayRetryCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Reconnexion annulée. La session « {name} » continue sur le serveur et pourra être reprise (bouton Reprendre).'**
  String sayRetryCancelled(String name);

  /// No description provided for @sayResuming.
  ///
  /// In fr, this message translates to:
  /// **'Reprise de la session « {name} »…'**
  String sayResuming(String name);

  /// No description provided for @errTooManyJumps.
  ///
  /// In fr, this message translates to:
  /// **'trop de rebonds (ProxyJump)'**
  String get errTooManyJumps;

  /// No description provided for @anonymousLimit.
  ///
  /// In fr, this message translates to:
  /// **'En mode anonyme, chaque connexion est coupée par le serveur {seconds} s après son ouverture'**
  String anonymousLimit(int seconds);

  /// No description provided for @logServiceError.
  ///
  /// In fr, this message translates to:
  /// **'Service : {error}'**
  String logServiceError(String error);

  /// No description provided for @logStarting.
  ///
  /// In fr, this message translates to:
  /// **'Démarrage : {n} tunnel(s) au démarrage'**
  String logStarting(int n);

  /// No description provided for @logCannotStart.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de démarrer le service : {error}'**
  String logCannotStart(String error);

  /// No description provided for @logSettingsRefused.
  ///
  /// In fr, this message translates to:
  /// **'Réglages refusés : {error}'**
  String logSettingsRefused(String error);

  /// No description provided for @logDirectOn.
  ///
  /// In fr, this message translates to:
  /// **'SSH direct : les nouvelles connexions SSH vont directement aux hôtes, sans le tunnel DNS'**
  String get logDirectOn;

  /// No description provided for @logDirectOff.
  ///
  /// In fr, this message translates to:
  /// **'SSH par DNS : les nouvelles connexions SSH passent par le tunnel DNS'**
  String get logDirectOff;

  /// No description provided for @logTransportChanged.
  ///
  /// In fr, this message translates to:
  /// **'Résolveur ou encodage changé : la session est rouverte avec le nouveau réglage'**
  String get logTransportChanged;

  /// No description provided for @errLocalPort.
  ///
  /// In fr, this message translates to:
  /// **'le port local n’a pas pu être ouvert'**
  String get errLocalPort;

  /// No description provided for @logProbe.
  ///
  /// In fr, this message translates to:
  /// **'Sondage : {encoding} {size} retenu'**
  String logProbe(String encoding, String size);

  /// No description provided for @logOpening.
  ///
  /// In fr, this message translates to:
  /// **'Ouverture de la session DNS (résolveur {resolver})…'**
  String logOpening(String resolver);

  /// No description provided for @logAnonOpened.
  ///
  /// In fr, this message translates to:
  /// **'Session anonyme {id} ouverte : ssh seulement, {seconds} s par connexion'**
  String logAnonOpened(int id, int seconds);

  /// No description provided for @logOpened.
  ///
  /// In fr, this message translates to:
  /// **'Session {id} ouverte, ports autorisés : {ports}'**
  String logOpened(int id, String ports);

  /// No description provided for @logClosedForChange.
  ///
  /// In fr, this message translates to:
  /// **'Session fermée pour changer de résolveur ou d’encodage : réouverture'**
  String get logClosedForChange;

  /// No description provided for @logSessionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec de la session : {reason}'**
  String logSessionFailed(String reason);

  /// No description provided for @logSessionClosed.
  ///
  /// In fr, this message translates to:
  /// **'Session fermée : {reason}'**
  String logSessionClosed(String reason);

  /// No description provided for @logAnonEnded.
  ///
  /// In fr, this message translates to:
  /// **'Session anonyme terminée : durée maximale atteinte. Renseignez votre jeton dans Réglages › Compte VPN-over-DNS pour des sessions sans limite.'**
  String get logAnonEnded;

  /// No description provided for @notifAnonEndedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session anonyme terminée'**
  String get notifAnonEndedTitle;

  /// No description provided for @notifAnonEndedBody.
  ///
  /// In fr, this message translates to:
  /// **'Durée maximale de la session anonyme atteinte. Avec votre jeton (Réglages › Compte VPN-over-DNS), les sessions n’ont pas de limite.'**
  String get notifAnonEndedBody;

  /// No description provided for @notifDnsFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion DNS impossible'**
  String get notifDnsFailed;

  /// No description provided for @notifDnsClosed.
  ///
  /// In fr, this message translates to:
  /// **'Session DNS fermée'**
  String get notifDnsClosed;

  /// No description provided for @logReconnecting.
  ///
  /// In fr, this message translates to:
  /// **'Reconnexion automatique…'**
  String get logReconnecting;

  /// No description provided for @logServerMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message du serveur : {text}'**
  String logServerMessage(String text);

  /// No description provided for @notifServerMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message du serveur VPN-over-DNS'**
  String get notifServerMessage;

  /// No description provided for @logTunnelListening.
  ///
  /// In fr, this message translates to:
  /// **'Tunnel « {name} » en écoute sur {bind}:{port} → {target}'**
  String logTunnelListening(String name, String bind, int port, String target);

  /// No description provided for @logListenFailed.
  ///
  /// In fr, this message translates to:
  /// **'Écoute impossible sur {bind} : {error}'**
  String logListenFailed(String bind, String error);

  /// No description provided for @notifTunnelDown.
  ///
  /// In fr, this message translates to:
  /// **'Tunnel indisponible'**
  String get notifTunnelDown;

  /// No description provided for @logStream.
  ///
  /// In fr, this message translates to:
  /// **'Flux {stream} connecté à {target}'**
  String logStream(int stream, String target);

  /// No description provided for @logRefused.
  ///
  /// In fr, this message translates to:
  /// **'Connexion à {target} refusée par le serveur : {reason}'**
  String logRefused(String target, String reason);

  /// No description provided for @notifRefused.
  ///
  /// In fr, this message translates to:
  /// **'Connexion refusée'**
  String get notifRefused;

  /// No description provided for @logServiceStopped.
  ///
  /// In fr, this message translates to:
  /// **'Service arrêté : {error}'**
  String logServiceStopped(String error);

  /// No description provided for @keyExists.
  ///
  /// In fr, this message translates to:
  /// **'{path} existe déjà : gardée (pas écrasée)'**
  String keyExists(String path);

  /// No description provided for @keygenFailed.
  ///
  /// In fr, this message translates to:
  /// **'ssh-keygen a échoué : {error}'**
  String keygenFailed(String error);

  /// No description provided for @keyCreated.
  ///
  /// In fr, this message translates to:
  /// **'Clé créée : {path}'**
  String keyCreated(String path);

  /// No description provided for @logTray.
  ///
  /// In fr, this message translates to:
  /// **'Icône de la barre des menus indisponible : {error}'**
  String logTray(String error);

  /// No description provided for @trayConnectedAnon.
  ///
  /// In fr, this message translates to:
  /// **'● Connecté · anonyme'**
  String get trayConnectedAnon;

  /// No description provided for @trayConnectedSession.
  ///
  /// In fr, this message translates to:
  /// **'● Connecté · session {id}'**
  String trayConnectedSession(String id);

  /// No description provided for @trayConnecting.
  ///
  /// In fr, this message translates to:
  /// **'◌ Connexion…'**
  String get trayConnecting;

  /// No description provided for @trayIdle.
  ///
  /// In fr, this message translates to:
  /// **'○ En veille'**
  String get trayIdle;

  /// No description provided for @trayQuota.
  ///
  /// In fr, this message translates to:
  /// **'Trafic du mois : {used} / {limit}'**
  String trayQuota(String used, String limit);

  /// No description provided for @trayNoTunnel.
  ///
  /// In fr, this message translates to:
  /// **'Aucun tunnel'**
  String get trayNoTunnel;

  /// No description provided for @trayTunnelItem.
  ///
  /// In fr, this message translates to:
  /// **'{name} · :{port} — {state}'**
  String trayTunnelItem(String name, int port, String state);

  /// No description provided for @trayOpenWindow.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la fenêtre'**
  String get trayOpenWindow;

  /// No description provided for @trayQuit.
  ///
  /// In fr, this message translates to:
  /// **'Quitter VPN-over-DNS'**
  String get trayQuit;

  /// name of the Windows Credential Manager, as Windows calls it in this language
  ///
  /// In fr, this message translates to:
  /// **'Gestionnaire d’identification'**
  String get storeWindows;

  /// name of the macOS Keychain, as Apple calls it in this language ("Keychain")
  ///
  /// In fr, this message translates to:
  /// **'Trousseau'**
  String get storeMac;

  /// generic: the system keyring/credential store; lowercase
  ///
  /// In fr, this message translates to:
  /// **'trousseau du système'**
  String get storeOther;

  /// lowercase list of tools; the word "ou" is "or"
  ///
  /// In fr, this message translates to:
  /// **'tmux, screen ou zellij'**
  String get persistToolsAuto;

  /// keyboard shortcuts of the Copy menu item on Windows/Linux; use the key names of the keyboard of this language (Ctrl, Shift, Enter)
  ///
  /// In fr, this message translates to:
  /// **'Ctrl+Maj+C · Entrée'**
  String get shortcutCopy;

  /// keyboard shortcuts of the Paste menu item on Windows/Linux; key names of this language (Shift, Insert)
  ///
  /// In fr, this message translates to:
  /// **'Ctrl+Maj+V · Maj+Inser'**
  String get shortcutPaste;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fi',
    'fr',
    'gu',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'kn',
    'ko',
    'ml',
    'mr',
    'ms',
    'nb',
    'nl',
    'or',
    'pa',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sv',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'AU':
            return AppLocalizationsEnAu();
          case 'CA':
            return AppLocalizationsEnCa();
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
    case 'es':
      {
        switch (locale.countryCode) {
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
    case 'fr':
      {
        switch (locale.countryCode) {
          case 'CA':
            return AppLocalizationsFrCa();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
