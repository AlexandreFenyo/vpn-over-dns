// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hosts SSH';

  @override
  String get tabTunnels => 'Túneles';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get tabLog => 'Registro';

  @override
  String get quotaReached => 'cuota del mes alcanzada';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get paste => 'Pegar';

  @override
  String get copy => 'Copiar';

  @override
  String get close => 'Cerrar';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Aceptar';

  @override
  String get refuse => 'Rechazar';

  @override
  String get replaceKey => 'Reemplazar la clave';

  @override
  String get none => 'Ninguno';

  @override
  String get requiredField => 'Obligatorio';

  @override
  String get portRange => 'Puerto de 1 a 65535';

  @override
  String get add => '+ Añadir';

  @override
  String get forget => 'Olvidar';

  @override
  String get port => 'Puerto';

  @override
  String get legendDown => 'recepción';

  @override
  String get legendUp => 'envío';

  @override
  String get stateConnected => 'Conectado';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anónimo · $seconds s por conexión';
  }

  @override
  String stateAnonCut(String time) {
    return 'anónimo · corte $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesión $id · $duration';
  }

  @override
  String get stateConnecting => 'Conectando…';

  @override
  String get stateProbing => 'sondeo del resolver';

  @override
  String get stateDirect => 'SSH directo';

  @override
  String get stateDirectSub => 'sin túnel DNS · red enrutada';

  @override
  String get stateIdle => 'En espera';

  @override
  String get stateIdleSub => 'sesión abierta en la primera conexión';

  @override
  String get connect => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get directTipIdle =>
      'Cuando la red está enrutada hacia Internet: los nuevos terminales SSH se conectan directamente a los hosts, sin pasar por el DNS (mucho más rápido). Los túneles de la pestaña Túneles pasan siempre por el DNS.';

  @override
  String get directTipBusy =>
      'Desconecta primero la sesión DNS para pasar a SSH directo';

  @override
  String get directLabel => 'SSH directo, sin DNS (red enrutada)';

  @override
  String get windowMinute => 'Último minuto';

  @override
  String get windowHour => 'Última hora';

  @override
  String get windowDay => 'Último día';

  @override
  String get windowAll => 'Desde el inicio';

  @override
  String get metricRtt => 'Ida y vuelta';

  @override
  String get metricLoss => 'Pérdidas';

  @override
  String get metricQps => 'Peticiones/s';

  @override
  String get metricInFlight => 'En vuelo';

  @override
  String get metricEncoding => 'Codificación';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'sistema';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening a la escucha · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n conexiones',
      many: '$n conexiones',
      one: '$n conexión',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Ningún túnel a la escucha';

  @override
  String get listeningLower => 'a la escucha';

  @override
  String get quotaMonth => 'Tráfico del mes';

  @override
  String get quotaNote =>
      'recepción + envío en el túnel · se pone a cero el día 1 del mes';

  @override
  String get gaugeUnit => 'KBIT/S · RECEPCIÓN';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Velocidad: $down kbit/s en recepción, $up kbit/s en envío';
  }

  @override
  String peakRate(String rate) {
    return 'pico $rate kbit/s';
  }

  @override
  String get appStopped => 'aplicación detenida';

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
  String get encTitle => 'Codificación de las respuestas DNS';

  @override
  String get encIntro =>
      'Los datos que bajan del servidor viajan en las respuestas DNS. La codificación indica en qué forma. En cada conexión, la aplicación prueba de la más eficaz a la más tolerante y se queda con la primera que tu resolver deja pasar intacta.';

  @override
  String get encRowRaw => 'bytes en bruto: el más rápido';

  @override
  String get encRowB64 =>
      'base64, si el resolver estropea los bytes no imprimibles';

  @override
  String get encRowAaaa =>
      'direcciones IPv6, si las respuestas TXT están filtradas';

  @override
  String get encRowA => 'direcciones IPv4: pasa por todas partes, el más lento';

  @override
  String get encType => 'Tipo';

  @override
  String get encThroughputHead => 'Velocidad. ';

  @override
  String get encThroughputBody =>
      'Las columnas indican los datos útiles por respuesta. La velocidad de bajada es más o menos proporcional: con el mismo número de peticiones, txt-raw es unas 4,5 veces más rápido que a. El sentido de subida (128 bytes por petición) no depende de la codificación.';

  @override
  String get enc1232Head => '1232 o 512. ';

  @override
  String get enc1232Body =>
      'Tamaño de respuesta que deja pasar el camino hasta ti: 1232 bytes con EDNS, 512 si no (aproximadamente tres veces menos velocidad).';

  @override
  String get encForceHead => 'Forzar una codificación ';

  @override
  String get encForceBody =>
      '(Ajustes › Avanzado) solo es útil si « auto » elige mal. Una codificación demasiado ambiciosa para el resolver provoca pérdidas, o ninguna conexión.';

  @override
  String get encNoSession =>
      'No hay sesión abierta: la codificación se elegirá en la próxima conexión.';

  @override
  String get welcome => 'Te damos la bienvenida a VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Tus conexiones TCP pasan por el DNS, allí donde todo lo demás está bloqueado.';

  @override
  String get cardAccount => 'Con mi cuenta';

  @override
  String get cardAccountText =>
      'Todos tus puertos autorizados, sin límite de duración. Crea un token en el portal y pégalo aquí.';

  @override
  String get cardAnon => 'Prueba anónima';

  @override
  String get cardAnonText =>
      'Sin cuenta: solo ssh (puerto 22), sesión cortada a los 2 minutos.';

  @override
  String get apiToken => 'Token de API';

  @override
  String get noTokenYet =>
      '¿Aún no tienes un token? Inicia sesión en el portal https://www.vpnoverdns.com con Google.';

  @override
  String get openPortal => 'Iniciar sesión o crear una cuenta';

  @override
  String get tokenRefusedTitle => 'Token rechazado';

  @override
  String get tokenRefused =>
      'Este token ya no es válido: se eliminó, o se eliminó tu cuenta. Crea un token nuevo en el portal y guárdalo en Ajustes › Cuenta VPN-over-DNS, o pasa al modo anónimo.';

  @override
  String get anonInfo =>
      'La prueba anónima abre una sesión de 2 minutos hacia el puerto 22 de la máquina que quieras. Una cuenta gratuita elimina estos límites.';

  @override
  String get pathTest => 'Prueba del camino DNS';

  @override
  String get inProgress => 'en curso…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'sin respuesta';

  @override
  String get testingText =>
      'Algunas peticiones al servidor VPN-over-DNS a través de tu resolver…';

  @override
  String get testOkText => 'El servidor responde a través de tu resolver.';

  @override
  String get testFailText =>
      'Tu resolver no retransmite las peticiones del túnel: elige otro en los ajustes.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get tokenInvalid =>
      'Token no válido: empieza por vod3_ y procede del portal';

  @override
  String get permanentTunnels => 'Túneles permanentes';

  @override
  String get tunnelsIntro =>
      'Los túneles « al iniciar » escuchan desde el arranque de la aplicación. La sesión DNS solo se abre en la primera conexión local y se vuelve a cerrar tras unos minutos sin conexiones.';

  @override
  String get newTunnelButton => '+ Nuevo túnel';

  @override
  String get noTunnelExample =>
      'Ningún túnel. Ejemplo: puerto local 2222 hacia mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '« $name »: tu cuenta solo autoriza los puertos $ports (el puerto $port será rechazado). Los puertos se configuran en el portal.';
  }

  @override
  String get colName => 'Nombre';

  @override
  String get colLocal => 'Escucha local';

  @override
  String get colDest => 'Destino';

  @override
  String get colAuto => 'Al iniciar';

  @override
  String get colState => 'Estado';

  @override
  String get colTraffic => 'Tráfico';

  @override
  String get stoppedLower => 'detenido';

  @override
  String get portBusy => 'puerto local ocupado';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · corte $time';
  }

  @override
  String get deleteTunnelTitle => '¿Eliminar el túnel?';

  @override
  String deleteTunnelBody(String name) {
    return '« $name » dejará de estar a la escucha.';
  }

  @override
  String get newTunnelTitle => 'Nuevo túnel';

  @override
  String get editTunnelTitle => 'Editar el túnel';

  @override
  String get tunnelNameHint => 'SSH de casa';

  @override
  String get bindAddress => 'Dirección de escucha';

  @override
  String get localPort => 'Puerto local';

  @override
  String get bindHelp =>
      '127.0.0.1: solo este ordenador; 0.0.0.0: toda la red local.';

  @override
  String get destination => 'Destino (nombre o dirección)';

  @override
  String get listenAtStart => 'Escuchar al iniciar la aplicación';

  @override
  String get nameDestRequired => 'Nombre y destino obligatorios';

  @override
  String get portsBetween => 'Puertos entre 1 y 65535';

  @override
  String get copyForSupport => 'Copiar para el soporte';

  @override
  String get logCopied => 'Registro copiado';

  @override
  String get searchLabel => 'Buscar';

  @override
  String get searchHint => 'nombre, dirección…';

  @override
  String get unnamed => '(sin nombre)';

  @override
  String get unsavedChanges => 'Cambios sin guardar';

  @override
  String get duplicateTip => 'Duplicar el host (nombre seguido de #1, #2…)';

  @override
  String get deleteHostTip => 'Eliminar el host';

  @override
  String get newHostButton => '+ Nuevo host';

  @override
  String importTip(String path) {
    return 'Importa los hosts de $path';
  }

  @override
  String importButton(String path) {
    return 'Importar $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Añade un host o importa tu $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => '¿Eliminar el host?';

  @override
  String deleteHostBody(String name) {
    return '« $name » y sus secretos guardados se eliminarán.';
  }

  @override
  String importNotFound(String path) {
    return '$path no encontrado';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts importados de $path',
      many: '$n hosts importados de $path',
      one: '$n host importado de $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, si no screen, si no zellij)';

  @override
  String get persistTitle => 'Sesión persistente en el servidor';

  @override
  String get sessionName => 'Nombre de la sesión';

  @override
  String get persistHelpOff =>
      'Con una sesión persistente, tus programas siguen ejecutándose en el servidor cuando se pierde la conexión, y la sesión se puede retomar: la aplicación se reconecta sola y recuperas tu pantalla.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Cada terminal hacia este host tiene su propia sesión en el servidor: « $name-1 », « $name-2 »… (el primer número libre), creada si no existe (el comando de inicio solo se ejecuta al crearla). Conexión perdida: reconexión automática, hasta 8 intentos en 4 minutos. Un terminal cerrado deja su sesión en el servidor: el siguiente terminal la recupera. ${autoNote}Para salir sin cerrar la sesión: desacoplar (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto usa la primera herramienta instalada en el servidor; si no hay ninguna, un shell normal.';

  @override
  String fillIn(String fields) {
    return 'Por rellenar: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Por rellenar (ajustes guardados): $fields';
  }

  @override
  String get openSavedTip =>
      'Abre el terminal con los ajustes guardados; tus cambios permanecen en el formulario';

  @override
  String get openWithoutSave => 'Abrir un terminal sin guardar';

  @override
  String get openTerminal => 'Abrir un terminal';

  @override
  String get newHostTitle => 'Nuevo host';

  @override
  String get unsavedBanner => '● Cambios sin guardar';

  @override
  String get cancelChangesTip =>
      'Descartar los cambios: el formulario vuelve a los ajustes guardados';

  @override
  String fillBeforeSave(String fields) {
    return 'Por rellenar antes de guardar: $fields';
  }

  @override
  String get displayName => 'Nombre mostrado';

  @override
  String get hostField => 'Host (nombre o dirección IPv4 / IPv6)';

  @override
  String get userField => 'Usuario';

  @override
  String get authTitle => 'Autenticación';

  @override
  String get authInherit => 'Por defecto';

  @override
  String get authKey => 'Clave SSH';

  @override
  String get authPassword => 'Contraseña';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Claves de $dir';
  }

  @override
  String get privateKey => 'Clave privada';

  @override
  String passphraseLabel(String store) {
    return 'Frase de contraseña (guardada en $store; vacía: se pide si la clave la tiene)';
  }

  @override
  String passwordLabel(String store) {
    return 'Contraseña (guardada en $store; vacía: se pide en cada conexión)';
  }

  @override
  String get noPublicKey => 'no hay clave pública (.pub) al lado';

  @override
  String get copyPublicKey => 'Copiar la clave pública';

  @override
  String get publicKeyCopied => 'Clave pública copiada';

  @override
  String get generateKey => 'Generar una clave nueva';

  @override
  String inheritText(String value) {
    return 'Autenticación por defecto, configurada en Ajustes: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'clave $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'claves estándar de $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Prueba $path, id_ecdsa y luego id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Huella del servidor:';

  @override
  String get fingerprintNone => 'guardada en la primera conexión';

  @override
  String fingerprintSeen(String date) {
    return '· vista el $date';
  }

  @override
  String get forwardsTitle => 'Redirecciones de este host (en la sesión SSH)';

  @override
  String get forwardsNone =>
      'Ninguna. Local (-L): un puerto de este ordenador hacia una dirección vista desde el servidor; remota (-R): un puerto del servidor hacia este ordenador.';

  @override
  String get startupCommand => 'Comando de inicio';

  @override
  String get jumpHost => 'Salto (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (segundos, 0: ninguno)';

  @override
  String get themeAndFont => 'Tema y fuente del terminal';

  @override
  String get themeNight => 'Noche';

  @override
  String get themeLight => 'Claro';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remota -R';

  @override
  String get portHint => 'puerto';

  @override
  String get destHostHint => 'host de destino';

  @override
  String get hostOnlyProblem =>
      'Solo el host: el puerto va en el campo de la derecha';

  @override
  String get removeForward => 'Eliminar la redirección';

  @override
  String get missName => 'el nombre mostrado';

  @override
  String get missHost => 'el host';

  @override
  String get missPort => 'un puerto válido';

  @override
  String get missUser => 'el usuario';

  @override
  String get missKey => 'la clave privada';

  @override
  String get missForwards =>
      'las redirecciones (puertos de 1 a 65535, host de destino)';

  @override
  String get cardAccountTitle => 'Cuenta VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token de API (creado en el portal)';

  @override
  String get saveToken => 'Guardar el token';

  @override
  String allowedPorts(String ports) {
    return 'Puertos autorizados: $ports';
  }

  @override
  String get anonymousMode => 'Modo anónimo (solo ssh, sesiones de 2 minutos)';

  @override
  String get tokenRemoved => 'Token eliminado';

  @override
  String tokenSaved(String store) {
    return 'Token guardado en $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'El resolver es lo que más pesa en la velocidad.';

  @override
  String get measuring => 'Midiendo…';

  @override
  String get measureAll => 'Medir todo';

  @override
  String get enterResolverIp =>
      'Introduce la dirección IP del resolver y pulsa Intro';

  @override
  String get invalidIp => 'Dirección IP no válida';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip en uso';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistema ($addr)';
  }

  @override
  String get notFoundLower => 'no encontrado';

  @override
  String get resolverCustom => 'Personalizado';

  @override
  String get customHint => 'dirección IP del resolver, luego Intro';

  @override
  String get fasterResolver => 'Un resolver más rápido';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best responde de media en $ms ms.\nEl que usas, $current, $status.\n\nEl cambio reabre la sesión en curso.';
  }

  @override
  String get notMeasured => 'no se ha medido';

  @override
  String answersIn(int ms) {
    return 'responde en $ms ms';
  }

  @override
  String get answersBadly => 'no responde correctamente';

  @override
  String staySame(String name) {
    return 'Quedarse en $name';
  }

  @override
  String switchTo(String name) {
    return 'Cambiar a $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistema ($addr)';
  }

  @override
  String get noReplyFilter => 'sin respuesta (¿se filtra el túnel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % perdidas';
  }

  @override
  String get cardSshAuth => 'Autenticación SSH por defecto';

  @override
  String get sshAuthNote =>
      'La usan los hosts configurados en « Por defecto » (la opción de los hosts nuevos).';

  @override
  String get cardApplication => 'Aplicación';

  @override
  String get launchAtLogin =>
      'Abrir al iniciar sesión (ventana oculta, túneles a la escucha)';

  @override
  String get stayMenuBar =>
      'Permanecer en la barra de menús al cerrar la ventana';

  @override
  String get stayTray =>
      'Permanecer en el área de notificación al cerrar la ventana';

  @override
  String get autoReconnect =>
      'Reconexión automática si la sesión se cae durante una conexión';

  @override
  String get notifyOnDrop => 'Notificar cuando se cae un túnel o la sesión';

  @override
  String get cardAdvanced => 'Avanzado';

  @override
  String get parallel => 'En paralelo';

  @override
  String get maxRate => 'Peticiones/s máx.';

  @override
  String get closeAfter => 'Cerrar la sesión tras (min sin conexiones)';

  @override
  String get verboseLog => 'Registro detallado';

  @override
  String get advancedNote =>
      'Por encima de 400 peticiones por segundo, los resolvers públicos limitan la dirección del servidor. La codificación se aplica enseguida (la sesión se reabre); los demás ajustes, en la próxima sesión.';

  @override
  String get resolverSystemName => 'Sistema';

  @override
  String get copiedClipboard => 'Copiado al portapapeles';

  @override
  String get resume => 'Retomar';

  @override
  String get reconnectPersistTip => 'Reconectar y recuperar la sesión';

  @override
  String get reconnectTip => 'Reconectar';

  @override
  String detachedTitle(String name) {
    return 'Sesión « $name » desacoplada';
  }

  @override
  String detachedBody(String host) {
    return 'Sigue en $host y se puede retomar donde la dejaste.';
  }

  @override
  String get resumeSession => 'Retomar la sesión';

  @override
  String get statusConnectingDirect => 'conexión directa…';

  @override
  String get statusConnectingDns => 'conexión por el túnel DNS…';

  @override
  String get statusViaDirect => 'SSH directo, sin DNS';

  @override
  String get statusViaDns => 'por el túnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · huella verificada';
  }

  @override
  String statusPersistent(String name) {
    return 'sesión persistente « $name »';
  }

  @override
  String statusAnonCut(String time) {
    return 'conexión anónima cortada en $time';
  }

  @override
  String get statusEnded => 'sesión terminada';

  @override
  String statusDetached(String name) {
    return 'sesión « $name » desacoplada';
  }

  @override
  String get statusOnServer => 'sigue en el servidor';

  @override
  String get statusFailed => 'fallo de la conexión';

  @override
  String get closeSshTip => 'Cerrar la sesión SSH';

  @override
  String endSessionTitle(String name) {
    return '¿Terminar la sesión « $name »?';
  }

  @override
  String endSessionBody(String host) {
    return 'Los programas que se ejecutan en esta sesión en $host se detendrán.';
  }

  @override
  String get endSessionNotConnected =>
      'La pestaña no está conectada: se volverá a abrir una conexión para ello (se pedirá la contraseña o la frase de contraseña si no están guardadas). Si falla, la pestaña se cierra igualmente y la sesión puede quedar en el servidor.';

  @override
  String get endButton => 'Terminar';

  @override
  String get detachButton => 'Desacoplar';

  @override
  String get detachTip =>
      'La pestaña se queda; la sesión sigue en el servidor y se podrá retomar';

  @override
  String endTip(String name) {
    return 'Detiene la sesión « $name » en el servidor y cierra la pestaña';
  }

  @override
  String get allTerminals => 'Todos los terminales';

  @override
  String newTerminalTo(String host) {
    return 'Nuevo terminal hacia $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Por rellenar en Hosts SSH: $fields';
  }

  @override
  String get newTerminal => 'Nuevo terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (por completar)';
  }

  @override
  String get noHostMenu => 'Ningún host: añade alguno en « Hosts SSH »';

  @override
  String get noSession => 'Ninguna sesión SSH abierta';

  @override
  String get chooseHostDirect =>
      'Elige un host: conexión SSH directa, sin el túnel DNS.';

  @override
  String get chooseHostDns =>
      'Elige un host: la conexión pasa por el túnel DNS.';

  @override
  String get manageHosts => 'Gestionar los hosts';

  @override
  String get prevTerminals => 'Terminales anteriores';

  @override
  String get nextTerminals => 'Terminales siguientes';

  @override
  String get toAdd => 'por completar';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesión « $name » desacoplada: sigue en $host y se podrá retomar (botón Retomar).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesión « $name » desacoplada: sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Conectando a $host:$port por el túnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sesión SSH establecida en $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sesión persistente « $name » ($tool): si se pierde la conexión, sigue en el servidor y se retomará al reconectar.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. La sesión « $name » sigue en el servidor: Retomar la reabre (durante $seconds s), tu token elimina el límite.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Desconectado. La sesión « $name » sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String get sayConnectionLost => 'Conexión perdida';

  @override
  String get sayEnded => 'Sesión terminada.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Para conexiones sin límite, introduce tu token en Ajustes › Cuenta VPN-over-DNS y desmarca « Modo anónimo ».';
  }

  @override
  String sayFailed(String error) {
    return 'Error: $error';
  }

  @override
  String sayJump(String host) {
    return 'Salto por $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Conexión directa a $host:$port (sin el túnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Clave no encontrada: $path';
  }

  @override
  String askPassword(String host) {
    return 'Contraseña de $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Frase de contraseña de la clave $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Clave $path ilegible: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '¡La clave de $host ha cambiado!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Primera conexión a $host';
  }

  @override
  String get hostKeyChangedBody =>
      'La clave presentada difiere de la guardada. Puede ser un ataque (interceptación) o una reinstalación del servidor.';

  @override
  String get hostKeyFirstBody =>
      'Comprueba la huella de la clave del servidor antes de aceptarla:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Guardada: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirección local 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirección remota del puerto $port rechazada por el servidor';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirección remota puerto $listen del servidor → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirección $type $listen imposible: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: se abandona tras $tries intentos. La sesión « $name » sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconexión en $delay s (intento $n/$total), la sesión sigue en el servidor y se retomará…';
  }

  @override
  String sayEnding(String name) {
    return 'Finalizando la sesión « $name » en el servidor…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Finalizando la sesión « $name » en el servidor (nueva conexión)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Para terminar la sesión « $name » en el servidor, se vuelve a abrir una conexión.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'No se ha podido terminar la sesión « $name » en $host ($error): la pestaña está cerrada, pero puede seguir en el servidor (reaparecerá desacoplada en la próxima conexión a este host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconexión cancelada. La sesión « $name » sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String sayResuming(String name) {
    return 'Retomando la sesión « $name »…';
  }

  @override
  String get errTooManyJumps => 'demasiados saltos (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'En modo anónimo, el servidor corta cada conexión $seconds s después de abrirla';
  }

  @override
  String logServiceError(String error) {
    return 'Servicio: $error';
  }

  @override
  String logStarting(int n) {
    return 'Inicio: $n túnel(es) al iniciar';
  }

  @override
  String logCannotStart(String error) {
    return 'No se puede iniciar el servicio: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Ajustes rechazados: $error';
  }

  @override
  String get logDirectOn =>
      'SSH directo: las nuevas conexiones SSH van directamente a los hosts, sin el túnel DNS';

  @override
  String get logDirectOff =>
      'SSH por DNS: las nuevas conexiones SSH pasan por el túnel DNS';

  @override
  String get logTransportChanged =>
      'Resolver o codificación cambiados: la sesión se reabre con el nuevo ajuste';

  @override
  String get errLocalPort => 'no se ha podido abrir el puerto local';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondeo: $encoding $size elegido';
  }

  @override
  String logOpening(String resolver) {
    return 'Abriendo la sesión DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sesión anónima $id abierta: solo ssh, $seconds s por conexión';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesión $id abierta, puertos autorizados: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesión cerrada para cambiar de resolver o de codificación: reapertura';

  @override
  String logSessionFailed(String reason) {
    return 'Fallo de la sesión: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sesión cerrada: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sesión anónima terminada: duración máxima alcanzada. Introduce tu token en Ajustes › Cuenta VPN-over-DNS para sesiones sin límite.';

  @override
  String get notifAnonEndedTitle => 'Sesión anónima terminada';

  @override
  String get notifAnonEndedBody =>
      'Se ha alcanzado la duración máxima de la sesión anónima. Con tu token (Ajustes › Cuenta VPN-over-DNS), las sesiones no tienen límite.';

  @override
  String get notifDnsFailed => 'Conexión DNS imposible';

  @override
  String get notifDnsClosed => 'Sesión DNS cerrada';

  @override
  String get logReconnecting => 'Reconexión automática…';

  @override
  String logServerMessage(String text) {
    return 'Mensaje del servidor: $text';
  }

  @override
  String get notifServerMessage => 'Mensaje del servidor VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Túnel « $name » a la escucha en $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Escucha imposible en $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Túnel no disponible';

  @override
  String logStream(int stream, String target) {
    return 'Flujo $stream conectado a $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Conexión a $target rechazada por el servidor: $reason';
  }

  @override
  String get notifRefused => 'Conexión rechazada';

  @override
  String logServiceStopped(String error) {
    return 'Servicio detenido: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ya existe: se conserva (no se sobrescribe)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ha fallado: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Clave creada: $path';
  }

  @override
  String logTray(String error) {
    return 'Icono de la barra de menús no disponible: $error';
  }

  @override
  String get trayConnectedAnon => '● Conectado · anónimo';

  @override
  String trayConnectedSession(String id) {
    return '● Conectado · sesión $id';
  }

  @override
  String get trayConnecting => '◌ Conectando…';

  @override
  String get trayIdle => '○ En espera';

  @override
  String trayQuota(String used, String limit) {
    return 'Tráfico del mes: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ningún túnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Abrir la ventana';

  @override
  String get trayQuit => 'Salir de VPN-over-DNS';

  @override
  String get storeWindows => 'Administrador de credenciales';

  @override
  String get storeMac => 'Llavero';

  @override
  String get storeOther => 'llavero del sistema';

  @override
  String get persistToolsAuto => 'tmux, screen o zellij';

  @override
  String get shortcutCopy => 'Ctrl+Mayús+C · Intro';

  @override
  String get shortcutPaste => 'Ctrl+Mayús+V · Mayús+Insert';
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hosts SSH';

  @override
  String get tabTunnels => 'Túneles';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get tabLog => 'Registro';

  @override
  String get quotaReached => 'cuota del mes alcanzada';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get paste => 'Pegar';

  @override
  String get copy => 'Copiar';

  @override
  String get close => 'Cerrar';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Aceptar';

  @override
  String get refuse => 'Rechazar';

  @override
  String get replaceKey => 'Reemplazar la clave';

  @override
  String get none => 'Ninguno';

  @override
  String get requiredField => 'Obligatorio';

  @override
  String get portRange => 'Puerto de 1 a 65535';

  @override
  String get add => '+ Agregar';

  @override
  String get forget => 'Olvidar';

  @override
  String get port => 'Puerto';

  @override
  String get legendDown => 'recepción';

  @override
  String get legendUp => 'envío';

  @override
  String get stateConnected => 'Conectado';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anónimo · $seconds s por conexión';
  }

  @override
  String stateAnonCut(String time) {
    return 'anónimo · corte $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesión $id · $duration';
  }

  @override
  String get stateConnecting => 'Conectando…';

  @override
  String get stateProbing => 'sondeo del resolver';

  @override
  String get stateDirect => 'SSH directo';

  @override
  String get stateDirectSub => 'sin túnel DNS · red enrutada';

  @override
  String get stateIdle => 'En reposo';

  @override
  String get stateIdleSub => 'sesión abierta en la primera conexión';

  @override
  String get connect => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get directTipIdle =>
      'Cuando la red está enrutada hacia Internet: los nuevos terminales SSH se conectan directamente a los hosts, sin pasar por el DNS (mucho más rápido). Los túneles de la pestaña Túneles siempre pasan por el DNS.';

  @override
  String get directTipBusy =>
      'Desconecta primero la sesión DNS para pasar a SSH directo';

  @override
  String get directLabel => 'SSH directo, sin DNS (red enrutada)';

  @override
  String get windowMinute => 'Último minuto';

  @override
  String get windowHour => 'Última hora';

  @override
  String get windowDay => 'Último día';

  @override
  String get windowAll => 'Desde el inicio';

  @override
  String get metricRtt => 'Ida y vuelta';

  @override
  String get metricLoss => 'Pérdidas';

  @override
  String get metricQps => 'Solicitudes/s';

  @override
  String get metricInFlight => 'En vuelo';

  @override
  String get metricEncoding => 'Codificación';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'sistema';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening a la escucha · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n conexiones',
      many: '$n conexiones',
      one: '$n conexión',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Ningún túnel a la escucha';

  @override
  String get listeningLower => 'a la escucha';

  @override
  String get quotaMonth => 'Tráfico del mes';

  @override
  String get quotaNote =>
      'recepción + envío en el túnel · se restablece a cero el día 1 del mes';

  @override
  String get gaugeUnit => 'KBIT/S · RECEPCIÓN';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Velocidad: $down kbit/s en recepción, $up kbit/s en envío';
  }

  @override
  String peakRate(String rate) {
    return 'pico $rate kbit/s';
  }

  @override
  String get appStopped => 'aplicación detenida';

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
  String get encTitle => 'Codificación de las respuestas DNS';

  @override
  String get encIntro =>
      'Los datos que bajan del servidor viajan en las respuestas DNS. La codificación indica en qué forma. En cada conexión, la aplicación prueba de la más eficaz a la más tolerante y se queda con la primera que tu resolver deja pasar intacta.';

  @override
  String get encRowRaw => 'bytes en bruto: el más rápido';

  @override
  String get encRowB64 =>
      'base64, si el resolver estropea los bytes no imprimibles';

  @override
  String get encRowAaaa =>
      'direcciones IPv6, si las respuestas TXT están filtradas';

  @override
  String get encRowA => 'direcciones IPv4: pasa por todas partes, el más lento';

  @override
  String get encType => 'Tipo';

  @override
  String get encThroughputHead => 'Velocidad. ';

  @override
  String get encThroughputBody =>
      'Las columnas indican los datos útiles por respuesta. La velocidad de descarga es más o menos proporcional: con el mismo número de solicitudes, txt-raw es unas 4,5 veces más rápido que a. El sentido de subida (128 bytes por solicitud) no depende de la codificación.';

  @override
  String get enc1232Head => '1232 o 512. ';

  @override
  String get enc1232Body =>
      'Tamaño de respuesta que deja pasar el camino hasta ti: 1232 bytes con EDNS, 512 si no (aproximadamente tres veces menos velocidad).';

  @override
  String get encForceHead => 'Forzar una codificación ';

  @override
  String get encForceBody =>
      '(Ajustes › Avanzado) solo es útil si « auto » elige mal. Una codificación demasiado ambiciosa para el resolver provoca pérdidas, o ninguna conexión.';

  @override
  String get encNoSession =>
      'No hay sesión abierta: la codificación se elegirá en la próxima conexión.';

  @override
  String get welcome => 'Te damos la bienvenida a VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Tus conexiones TCP pasan por el DNS, allí donde todo lo demás está bloqueado.';

  @override
  String get cardAccount => 'Con mi cuenta';

  @override
  String get cardAccountText =>
      'Todos tus puertos autorizados, sin límite de duración. Crea un token en el portal y pégalo aquí.';

  @override
  String get cardAnon => 'Prueba anónima';

  @override
  String get cardAnonText =>
      'Sin cuenta: solo ssh (puerto 22), sesión cortada a los 2 minutos.';

  @override
  String get apiToken => 'Token de API';

  @override
  String get noTokenYet =>
      '¿Aún no tienes un token? Inicia sesión en el portal https://www.vpnoverdns.com con Google.';

  @override
  String get openPortal => 'Iniciar sesión o crear una cuenta';

  @override
  String get tokenRefusedTitle => 'Token rechazado';

  @override
  String get tokenRefused =>
      'Este token ya no es válido: se eliminó, o se eliminó tu cuenta. Crea un token nuevo en el portal y guárdalo en Ajustes › Cuenta VPN-over-DNS, o pasa al modo anónimo.';

  @override
  String get anonInfo =>
      'La prueba anónima abre una sesión de 2 minutos hacia el puerto 22 de la máquina que elijas. Una cuenta gratuita elimina estos límites.';

  @override
  String get pathTest => 'Prueba del camino DNS';

  @override
  String get inProgress => 'en curso…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'sin respuesta';

  @override
  String get testingText =>
      'Algunas solicitudes al servidor VPN-over-DNS a través de tu resolver…';

  @override
  String get testOkText => 'El servidor responde a través de tu resolver.';

  @override
  String get testFailText =>
      'Tu resolver no retransmite las solicitudes del túnel: elige otro en los ajustes.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get tokenInvalid =>
      'Token no válido: empieza con vod3_ y proviene del portal';

  @override
  String get permanentTunnels => 'Túneles permanentes';

  @override
  String get tunnelsIntro =>
      'Los túneles « al iniciar » escuchan desde el arranque de la aplicación. La sesión DNS solo se abre en la primera conexión local y se vuelve a cerrar tras unos minutos sin conexiones.';

  @override
  String get newTunnelButton => '+ Nuevo túnel';

  @override
  String get noTunnelExample =>
      'Ningún túnel. Ejemplo: puerto local 2222 hacia mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '« $name »: tu cuenta solo autoriza los puertos $ports (el puerto $port será rechazado). Los puertos se configuran en el portal.';
  }

  @override
  String get colName => 'Nombre';

  @override
  String get colLocal => 'Escucha local';

  @override
  String get colDest => 'Destino';

  @override
  String get colAuto => 'Al iniciar';

  @override
  String get colState => 'Estado';

  @override
  String get colTraffic => 'Tráfico';

  @override
  String get stoppedLower => 'detenido';

  @override
  String get portBusy => 'puerto local ocupado';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · corte $time';
  }

  @override
  String get deleteTunnelTitle => '¿Eliminar el túnel?';

  @override
  String deleteTunnelBody(String name) {
    return '« $name » dejará de estar a la escucha.';
  }

  @override
  String get newTunnelTitle => 'Nuevo túnel';

  @override
  String get editTunnelTitle => 'Editar el túnel';

  @override
  String get tunnelNameHint => 'SSH de casa';

  @override
  String get bindAddress => 'Dirección de escucha';

  @override
  String get localPort => 'Puerto local';

  @override
  String get bindHelp =>
      '127.0.0.1: solo esta computadora; 0.0.0.0: toda la red local.';

  @override
  String get destination => 'Destino (nombre o dirección)';

  @override
  String get listenAtStart => 'Escuchar al iniciar la aplicación';

  @override
  String get nameDestRequired => 'Nombre y destino obligatorios';

  @override
  String get portsBetween => 'Puertos entre 1 y 65535';

  @override
  String get copyForSupport => 'Copiar para el soporte';

  @override
  String get logCopied => 'Registro copiado';

  @override
  String get searchLabel => 'Buscar';

  @override
  String get searchHint => 'nombre, dirección…';

  @override
  String get unnamed => '(sin nombre)';

  @override
  String get unsavedChanges => 'Cambios sin guardar';

  @override
  String get duplicateTip => 'Duplicar el host (nombre seguido de #1, #2…)';

  @override
  String get deleteHostTip => 'Eliminar el host';

  @override
  String get newHostButton => '+ Nuevo host';

  @override
  String importTip(String path) {
    return 'Importa los hosts de $path';
  }

  @override
  String importButton(String path) {
    return 'Importar $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Agrega un host o importa tu $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => '¿Eliminar el host?';

  @override
  String deleteHostBody(String name) {
    return '« $name » y sus secretos guardados se eliminarán.';
  }

  @override
  String importNotFound(String path) {
    return '$path no encontrado';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts importados de $path',
      many: '$n hosts importados de $path',
      one: '$n host importado de $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, si no screen, si no zellij)';

  @override
  String get persistTitle => 'Sesión persistente en el servidor';

  @override
  String get sessionName => 'Nombre de la sesión';

  @override
  String get persistHelpOff =>
      'Con una sesión persistente, tus programas siguen ejecutándose en el servidor cuando se pierde la conexión, y la sesión se puede retomar: la aplicación se reconecta sola y recuperas tu pantalla.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Cada terminal hacia este host tiene su propia sesión en el servidor: « $name-1 », « $name-2 »… (el primer número libre), creada si no existe (el comando de inicio solo se ejecuta al crearla). Conexión perdida: reconexión automática, hasta 8 intentos en 4 minutos. Un terminal cerrado deja su sesión en el servidor: el siguiente terminal la recupera. ${autoNote}Para salir sin cerrar la sesión: desacoplar (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto usa la primera herramienta instalada en el servidor; si no hay ninguna, un shell normal.';

  @override
  String fillIn(String fields) {
    return 'Por llenar: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Por llenar (ajustes guardados): $fields';
  }

  @override
  String get openSavedTip =>
      'Abre el terminal con los ajustes guardados; tus cambios permanecen en el formulario';

  @override
  String get openWithoutSave => 'Abrir un terminal sin guardar';

  @override
  String get openTerminal => 'Abrir un terminal';

  @override
  String get newHostTitle => 'Nuevo host';

  @override
  String get unsavedBanner => '● Cambios sin guardar';

  @override
  String get cancelChangesTip =>
      'Descartar los cambios: el formulario vuelve a los ajustes guardados';

  @override
  String fillBeforeSave(String fields) {
    return 'Por llenar antes de guardar: $fields';
  }

  @override
  String get displayName => 'Nombre mostrado';

  @override
  String get hostField => 'Host (nombre o dirección IPv4 / IPv6)';

  @override
  String get userField => 'Usuario';

  @override
  String get authTitle => 'Autenticación';

  @override
  String get authInherit => 'Por defecto';

  @override
  String get authKey => 'Clave SSH';

  @override
  String get authPassword => 'Contraseña';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Claves de $dir';
  }

  @override
  String get privateKey => 'Clave privada';

  @override
  String passphraseLabel(String store) {
    return 'Frase de contraseña (guardada en $store; vacía: se pide si la clave la tiene)';
  }

  @override
  String passwordLabel(String store) {
    return 'Contraseña (guardada en $store; vacía: se pide en cada conexión)';
  }

  @override
  String get noPublicKey => 'no hay clave pública (.pub) al lado';

  @override
  String get copyPublicKey => 'Copiar la clave pública';

  @override
  String get publicKeyCopied => 'Clave pública copiada';

  @override
  String get generateKey => 'Generar una clave nueva';

  @override
  String inheritText(String value) {
    return 'Autenticación por defecto, configurada en Ajustes: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'clave $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'claves estándar de $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Prueba $path, id_ecdsa y luego id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Huella del servidor:';

  @override
  String get fingerprintNone => 'guardada en la primera conexión';

  @override
  String fingerprintSeen(String date) {
    return '· vista el $date';
  }

  @override
  String get forwardsTitle => 'Redirecciones de este host (en la sesión SSH)';

  @override
  String get forwardsNone =>
      'Ninguna. Local (-L): un puerto de esta computadora hacia una dirección vista desde el servidor; remota (-R): un puerto del servidor hacia esta computadora.';

  @override
  String get startupCommand => 'Comando de inicio';

  @override
  String get jumpHost => 'Salto (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (segundos, 0: ninguno)';

  @override
  String get themeAndFont => 'Tema y fuente del terminal';

  @override
  String get themeNight => 'Noche';

  @override
  String get themeLight => 'Claro';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remota -R';

  @override
  String get portHint => 'puerto';

  @override
  String get destHostHint => 'host de destino';

  @override
  String get hostOnlyProblem =>
      'Solo el host: el puerto va en el campo de la derecha';

  @override
  String get removeForward => 'Eliminar la redirección';

  @override
  String get missName => 'el nombre mostrado';

  @override
  String get missHost => 'el host';

  @override
  String get missPort => 'un puerto válido';

  @override
  String get missUser => 'el usuario';

  @override
  String get missKey => 'la clave privada';

  @override
  String get missForwards =>
      'las redirecciones (puertos de 1 a 65535, host de destino)';

  @override
  String get cardAccountTitle => 'Cuenta VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token de API (creado en el portal)';

  @override
  String get saveToken => 'Guardar el token';

  @override
  String allowedPorts(String ports) {
    return 'Puertos autorizados: $ports';
  }

  @override
  String get anonymousMode => 'Modo anónimo (solo ssh, sesiones de 2 minutos)';

  @override
  String get tokenRemoved => 'Token eliminado';

  @override
  String tokenSaved(String store) {
    return 'Token guardado en $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'El resolver es lo que más pesa en la velocidad.';

  @override
  String get measuring => 'Midiendo…';

  @override
  String get measureAll => 'Medir todo';

  @override
  String get enterResolverIp =>
      'Ingresa la dirección IP del resolver y presiona Intro';

  @override
  String get invalidIp => 'Dirección IP no válida';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip en uso';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistema ($addr)';
  }

  @override
  String get notFoundLower => 'no encontrado';

  @override
  String get resolverCustom => 'Personalizado';

  @override
  String get customHint => 'dirección IP del resolver, luego Intro';

  @override
  String get fasterResolver => 'Un resolver más rápido';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best responde de media en $ms ms.\nEl que usas, $current, $status.\n\nEl cambio reabre la sesión en curso.';
  }

  @override
  String get notMeasured => 'no se ha medido';

  @override
  String answersIn(int ms) {
    return 'responde en $ms ms';
  }

  @override
  String get answersBadly => 'no responde correctamente';

  @override
  String staySame(String name) {
    return 'Quedarse en $name';
  }

  @override
  String switchTo(String name) {
    return 'Cambiar a $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistema ($addr)';
  }

  @override
  String get noReplyFilter => 'sin respuesta (¿se filtra el túnel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % perdidas';
  }

  @override
  String get cardSshAuth => 'Autenticación SSH por defecto';

  @override
  String get sshAuthNote =>
      'La usan los hosts configurados en « Por defecto » (la opción de los hosts nuevos).';

  @override
  String get cardApplication => 'Aplicación';

  @override
  String get launchAtLogin =>
      'Abrir al iniciar sesión (ventana oculta, túneles a la escucha)';

  @override
  String get stayMenuBar =>
      'Permanecer en la barra de menús al cerrar la ventana';

  @override
  String get stayTray =>
      'Permanecer en el área de notificaciones al cerrar la ventana';

  @override
  String get autoReconnect =>
      'Reconexión automática si la sesión se cae durante una conexión';

  @override
  String get notifyOnDrop => 'Notificar cuando se cae un túnel o la sesión';

  @override
  String get cardAdvanced => 'Avanzado';

  @override
  String get parallel => 'En paralelo';

  @override
  String get maxRate => 'Solicitudes/s máx.';

  @override
  String get closeAfter => 'Cerrar la sesión tras (min sin conexiones)';

  @override
  String get verboseLog => 'Registro detallado';

  @override
  String get advancedNote =>
      'Por encima de 400 solicitudes por segundo, los resolvers públicos limitan la dirección del servidor. La codificación se aplica de inmediato (la sesión se reabre); los demás ajustes, en la próxima sesión.';

  @override
  String get resolverSystemName => 'Sistema';

  @override
  String get copiedClipboard => 'Copiado al portapapeles';

  @override
  String get resume => 'Retomar';

  @override
  String get reconnectPersistTip => 'Reconectar y recuperar la sesión';

  @override
  String get reconnectTip => 'Reconectar';

  @override
  String detachedTitle(String name) {
    return 'Sesión « $name » desacoplada';
  }

  @override
  String detachedBody(String host) {
    return 'Sigue en $host y se puede retomar donde la dejaste.';
  }

  @override
  String get resumeSession => 'Retomar la sesión';

  @override
  String get statusConnectingDirect => 'conexión directa…';

  @override
  String get statusConnectingDns => 'conexión por el túnel DNS…';

  @override
  String get statusViaDirect => 'SSH directo, sin DNS';

  @override
  String get statusViaDns => 'por el túnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · huella verificada';
  }

  @override
  String statusPersistent(String name) {
    return 'sesión persistente « $name »';
  }

  @override
  String statusAnonCut(String time) {
    return 'conexión anónima cortada en $time';
  }

  @override
  String get statusEnded => 'sesión terminada';

  @override
  String statusDetached(String name) {
    return 'sesión « $name » desacoplada';
  }

  @override
  String get statusOnServer => 'sigue en el servidor';

  @override
  String get statusFailed => 'fallo de la conexión';

  @override
  String get closeSshTip => 'Cerrar la sesión SSH';

  @override
  String endSessionTitle(String name) {
    return '¿Terminar la sesión « $name »?';
  }

  @override
  String endSessionBody(String host) {
    return 'Los programas que se ejecutan en esta sesión en $host se detendrán.';
  }

  @override
  String get endSessionNotConnected =>
      'La pestaña no está conectada: se volverá a abrir una conexión para ello (se pedirá la contraseña o la frase de contraseña si no están guardadas). Si falla, la pestaña se cierra de todos modos y la sesión puede quedar en el servidor.';

  @override
  String get endButton => 'Terminar';

  @override
  String get detachButton => 'Desacoplar';

  @override
  String get detachTip =>
      'La pestaña se queda; la sesión sigue en el servidor y se podrá retomar';

  @override
  String endTip(String name) {
    return 'Detiene la sesión « $name » en el servidor y cierra la pestaña';
  }

  @override
  String get allTerminals => 'Todos los terminales';

  @override
  String newTerminalTo(String host) {
    return 'Nuevo terminal hacia $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Por llenar en Hosts SSH: $fields';
  }

  @override
  String get newTerminal => 'Nuevo terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (por completar)';
  }

  @override
  String get noHostMenu => 'Ningún host: agrega alguno en « Hosts SSH »';

  @override
  String get noSession => 'Ninguna sesión SSH abierta';

  @override
  String get chooseHostDirect =>
      'Elige un host: conexión SSH directa, sin el túnel DNS.';

  @override
  String get chooseHostDns =>
      'Elige un host: la conexión pasa por el túnel DNS.';

  @override
  String get manageHosts => 'Gestionar los hosts';

  @override
  String get prevTerminals => 'Terminales anteriores';

  @override
  String get nextTerminals => 'Terminales siguientes';

  @override
  String get toAdd => 'por completar';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesión « $name » desacoplada: sigue en $host y se podrá retomar (botón Retomar).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesión « $name » desacoplada: sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Conectando a $host:$port por el túnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sesión SSH establecida en $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sesión persistente « $name » ($tool): si se pierde la conexión, sigue en el servidor y se retomará al reconectar.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. La sesión « $name » sigue en el servidor: Retomar la reabre (durante $seconds s), tu token elimina el límite.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Desconectado. La sesión « $name » sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String get sayConnectionLost => 'Conexión perdida';

  @override
  String get sayEnded => 'Sesión terminada.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Para conexiones sin límite, ingresa tu token en Ajustes › Cuenta VPN-over-DNS y desmarca « Modo anónimo ».';
  }

  @override
  String sayFailed(String error) {
    return 'Error: $error';
  }

  @override
  String sayJump(String host) {
    return 'Salto por $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Conexión directa a $host:$port (sin el túnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Clave no encontrada: $path';
  }

  @override
  String askPassword(String host) {
    return 'Contraseña de $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Frase de contraseña de la clave $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Clave $path ilegible: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '¡La clave de $host ha cambiado!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Primera conexión a $host';
  }

  @override
  String get hostKeyChangedBody =>
      'La clave presentada difiere de la guardada. Puede ser un ataque (interceptación) o una reinstalación del servidor.';

  @override
  String get hostKeyFirstBody =>
      'Comprueba la huella de la clave del servidor antes de aceptarla:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Guardada: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirección local 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirección remota del puerto $port rechazada por el servidor';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirección remota puerto $listen del servidor → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirección $type $listen imposible: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: se abandona tras $tries intentos. La sesión « $name » sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconexión en $delay s (intento $n/$total), la sesión sigue en el servidor y se retomará…';
  }

  @override
  String sayEnding(String name) {
    return 'Finalizando la sesión « $name » en el servidor…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Finalizando la sesión « $name » en el servidor (nueva conexión)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Para terminar la sesión « $name » en el servidor, se vuelve a abrir una conexión.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'No se pudo terminar la sesión « $name » en $host ($error): la pestaña está cerrada, pero puede seguir en el servidor (reaparecerá desacoplada en la próxima conexión a este host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconexión cancelada. La sesión « $name » sigue en el servidor y se podrá retomar (botón Retomar).';
  }

  @override
  String sayResuming(String name) {
    return 'Retomando la sesión « $name »…';
  }

  @override
  String get errTooManyJumps => 'demasiados saltos (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'En modo anónimo, el servidor corta cada conexión $seconds s después de abrirla';
  }

  @override
  String logServiceError(String error) {
    return 'Servicio: $error';
  }

  @override
  String logStarting(int n) {
    return 'Inicio: $n túnel(es) al iniciar';
  }

  @override
  String logCannotStart(String error) {
    return 'No se pudo iniciar el servicio: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Ajustes rechazados: $error';
  }

  @override
  String get logDirectOn =>
      'SSH directo: las nuevas conexiones SSH van directamente a los hosts, sin el túnel DNS';

  @override
  String get logDirectOff =>
      'SSH por DNS: las nuevas conexiones SSH pasan por el túnel DNS';

  @override
  String get logTransportChanged =>
      'Resolver o codificación cambiados: la sesión se reabre con el nuevo ajuste';

  @override
  String get errLocalPort => 'no se pudo abrir el puerto local';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondeo: $encoding $size elegido';
  }

  @override
  String logOpening(String resolver) {
    return 'Abriendo la sesión DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sesión anónima $id abierta: solo ssh, $seconds s por conexión';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesión $id abierta, puertos autorizados: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesión cerrada para cambiar de resolver o de codificación: reapertura';

  @override
  String logSessionFailed(String reason) {
    return 'Fallo de la sesión: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sesión cerrada: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sesión anónima terminada: duración máxima alcanzada. Ingresa tu token en Ajustes › Cuenta VPN-over-DNS para sesiones sin límite.';

  @override
  String get notifAnonEndedTitle => 'Sesión anónima terminada';

  @override
  String get notifAnonEndedBody =>
      'Se ha alcanzado la duración máxima de la sesión anónima. Con tu token (Ajustes › Cuenta VPN-over-DNS), las sesiones no tienen límite.';

  @override
  String get notifDnsFailed => 'Conexión DNS imposible';

  @override
  String get notifDnsClosed => 'Sesión DNS cerrada';

  @override
  String get logReconnecting => 'Reconexión automática…';

  @override
  String logServerMessage(String text) {
    return 'Mensaje del servidor: $text';
  }

  @override
  String get notifServerMessage => 'Mensaje del servidor VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Túnel « $name » a la escucha en $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Escucha imposible en $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Túnel no disponible';

  @override
  String logStream(int stream, String target) {
    return 'Flujo $stream conectado a $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Conexión a $target rechazada por el servidor: $reason';
  }

  @override
  String get notifRefused => 'Conexión rechazada';

  @override
  String logServiceStopped(String error) {
    return 'Servicio detenido: $error';
  }

  @override
  String keyExists(String path) {
    return '$path ya existe: se conserva (no se sobrescribe)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen ha fallado: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Clave creada: $path';
  }

  @override
  String logTray(String error) {
    return 'Icono de la barra de menús no disponible: $error';
  }

  @override
  String get trayConnectedAnon => '● Conectado · anónimo';

  @override
  String trayConnectedSession(String id) {
    return '● Conectado · sesión $id';
  }

  @override
  String get trayConnecting => '◌ Conectando…';

  @override
  String get trayIdle => '○ En reposo';

  @override
  String trayQuota(String used, String limit) {
    return 'Tráfico del mes: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Ningún túnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Abrir la ventana';

  @override
  String get trayQuit => 'Salir de VPN-over-DNS';

  @override
  String get storeWindows => 'Administrador de credenciales';

  @override
  String get storeMac => 'Llavero';

  @override
  String get storeOther => 'llavero del sistema';

  @override
  String get persistToolsAuto => 'tmux, screen o zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
