// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hosts SSH';

  @override
  String get tabTunnels => 'Túneis';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get tabLog => 'Registro';

  @override
  String get quotaReached => 'cota do mês atingida';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get edit => 'Editar';

  @override
  String get paste => 'Colar';

  @override
  String get copy => 'Copiar';

  @override
  String get close => 'Fechar';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Aceitar';

  @override
  String get refuse => 'Recusar';

  @override
  String get replaceKey => 'Substituir a chave';

  @override
  String get none => 'Nenhum';

  @override
  String get requiredField => 'Obrigatório';

  @override
  String get portRange => 'Porta de 1 a 65535';

  @override
  String get add => '+ Adicionar';

  @override
  String get forget => 'Esquecer';

  @override
  String get port => 'Porta';

  @override
  String get legendDown => 'recebimento';

  @override
  String get legendUp => 'envio';

  @override
  String get stateConnected => 'Conectado';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anônimo · $seconds s por conexão';
  }

  @override
  String stateAnonCut(String time) {
    return 'anônimo · corte $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sessão $id · $duration';
  }

  @override
  String get stateConnecting => 'Conectando…';

  @override
  String get stateProbing => 'sondagem do resolvedor';

  @override
  String get stateDirect => 'SSH direto';

  @override
  String get stateDirectSub => 'sem túnel DNS · rede roteada';

  @override
  String get stateIdle => 'Em espera';

  @override
  String get stateIdleSub => 'sessão aberta na primeira conexão';

  @override
  String get connect => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get directTipIdle =>
      'Quando a rede é roteada para a Internet: os novos terminais SSH se conectam diretamente aos hosts, sem passar pelo DNS (bem mais rápido). Os túneis da aba Túneis sempre passam pelo DNS.';

  @override
  String get directTipBusy =>
      'Desconecte primeiro a sessão DNS para usar o SSH direto';

  @override
  String get directLabel => 'SSH direto, sem DNS (rede roteada)';

  @override
  String get windowMinute => 'Último minuto';

  @override
  String get windowHour => 'Última hora';

  @override
  String get windowDay => 'Último dia';

  @override
  String get windowAll => 'Desde a abertura';

  @override
  String get metricRtt => 'Ida e volta';

  @override
  String get metricLoss => 'Perdas';

  @override
  String get metricQps => 'Requisições/s';

  @override
  String get metricInFlight => 'Em trânsito';

  @override
  String get metricEncoding => 'Codificação';

  @override
  String get metricResolver => 'Resolvedor';

  @override
  String get systemLower => 'sistema';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening em escuta · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n conexões',
      many: '$n conexões',
      one: '$n conexão',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Nenhum túnel em escuta';

  @override
  String get listeningLower => 'em escuta';

  @override
  String get quotaMonth => 'Tráfego do mês';

  @override
  String get quotaNote =>
      'recebimento + envio no túnel · zerado no dia 1º do mês';

  @override
  String get gaugeUnit => 'KBIT/S · RECEBIMENTO';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Velocidade: $down kbit/s de recebimento, $up kbit/s de envio';
  }

  @override
  String peakRate(String rate) {
    return 'pico $rate kbit/s';
  }

  @override
  String get appStopped => 'aplicativo parado';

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
  String get encTitle => 'Codificação das respostas DNS';

  @override
  String get encIntro =>
      'Os dados que descem do servidor viajam nas respostas DNS. A codificação define de que forma. A cada conexão, o aplicativo tenta da mais eficiente à mais tolerante e fica com a primeira que o seu resolvedor deixa passar intacta.';

  @override
  String get encRowRaw => 'bytes brutos: o mais rápido';

  @override
  String get encRowB64 =>
      'base64, se o resolvedor danifica os bytes não imprimíveis';

  @override
  String get encRowAaaa => 'endereços IPv6, se as respostas TXT são filtradas';

  @override
  String get encRowA => 'endereços IPv4: passa em qualquer lugar, o mais lento';

  @override
  String get encType => 'Tipo';

  @override
  String get encThroughputHead => 'Velocidade. ';

  @override
  String get encThroughputBody =>
      'As colunas mostram os dados úteis por resposta. A velocidade de download é mais ou menos proporcional: com o mesmo número de requisições, txt-raw é cerca de 4,5 vezes mais rápido que a. O sentido de upload (128 bytes por requisição) não depende da codificação.';

  @override
  String get enc1232Head => '1232 ou 512. ';

  @override
  String get enc1232Body =>
      'Tamanho de resposta que o caminho até você deixa passar: 1232 bytes com EDNS, 512 caso contrário (cerca de três vezes menos velocidade).';

  @override
  String get encForceHead => 'Forçar uma codificação ';

  @override
  String get encForceBody =>
      '(Ajustes › Avançado) só é útil se « auto » escolher mal. Uma codificação ambiciosa demais para o resolvedor causa perdas, ou nenhuma conexão.';

  @override
  String get encNoSession =>
      'Nenhuma sessão aberta: a codificação será escolhida na próxima conexão.';

  @override
  String get welcome => 'Boas-vindas ao VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Suas conexões TCP passam pelo DNS, onde todo o resto está bloqueado.';

  @override
  String get cardAccount => 'Com a minha conta';

  @override
  String get cardAccountText =>
      'Todas as suas portas autorizadas, sem limite de duração. Crie um token no portal e cole-o aqui.';

  @override
  String get cardAnon => 'Teste anônimo';

  @override
  String get cardAnonText =>
      'Sem conta: somente ssh (porta 22), sessão cortada após 2 minutos.';

  @override
  String get apiToken => 'Token de API';

  @override
  String get noTokenYet =>
      'Ainda não tem um token? Entre no portal https://www.vpnoverdns.com com o Google.';

  @override
  String get openPortal => 'Entrar ou criar uma conta';

  @override
  String get tokenRefusedTitle => 'Token recusado';

  @override
  String get tokenRefused =>
      'Este token não é mais válido: ele foi excluído, ou sua conta foi excluída. Crie um novo token no portal e salve-o em Ajustes › Conta VPN-over-DNS, ou passe para o modo anônimo.';

  @override
  String get anonInfo =>
      'O teste anônimo abre uma sessão de 2 minutos para a porta 22 da máquina que você quiser. Uma conta gratuita remove esses limites.';

  @override
  String get pathTest => 'Teste do caminho DNS';

  @override
  String get inProgress => 'em andamento…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolvedor $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'sem resposta';

  @override
  String get testingText =>
      'Algumas requisições ao servidor VPN-over-DNS através do seu resolvedor…';

  @override
  String get testOkText => 'O servidor responde através do seu resolvedor.';

  @override
  String get testFailText =>
      'Seu resolvedor não repassa as requisições do túnel: escolha outro nos ajustes.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get tokenInvalid =>
      'Token inválido: ele começa com vod3_ e vem do portal';

  @override
  String get permanentTunnels => 'Túneis permanentes';

  @override
  String get tunnelsIntro =>
      'Os túneis « na inicialização » ficam em escuta desde a abertura do aplicativo. A sessão DNS só é aberta na primeira conexão local e depois fechada após alguns minutos sem conexões.';

  @override
  String get newTunnelButton => '+ Novo túnel';

  @override
  String get noTunnelExample =>
      'Nenhum túnel. Exemplo: porta local 2222 para mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '« $name »: sua conta só autoriza as portas $ports (a porta $port será recusada). As portas são configuradas no portal.';
  }

  @override
  String get colName => 'Nome';

  @override
  String get colLocal => 'Escuta local';

  @override
  String get colDest => 'Destino';

  @override
  String get colAuto => 'Na inicialização';

  @override
  String get colState => 'Estado';

  @override
  String get colTraffic => 'Tráfego';

  @override
  String get stoppedLower => 'parado';

  @override
  String get portBusy => 'porta local ocupada';

  @override
  String get errorLower => 'erro';

  @override
  String cutSuffix(String time) {
    return ' · corte $time';
  }

  @override
  String get deleteTunnelTitle => 'Excluir o túnel?';

  @override
  String deleteTunnelBody(String name) {
    return '« $name » deixará de estar em escuta.';
  }

  @override
  String get newTunnelTitle => 'Novo túnel';

  @override
  String get editTunnelTitle => 'Editar o túnel';

  @override
  String get tunnelNameHint => 'SSH de casa';

  @override
  String get bindAddress => 'Endereço de escuta';

  @override
  String get localPort => 'Porta local';

  @override
  String get bindHelp =>
      '127.0.0.1: somente este computador; 0.0.0.0: toda a rede local.';

  @override
  String get destination => 'Destino (nome ou endereço)';

  @override
  String get listenAtStart => 'Escutar ao abrir o aplicativo';

  @override
  String get nameDestRequired => 'Nome e destino obrigatórios';

  @override
  String get portsBetween => 'Portas entre 1 e 65535';

  @override
  String get copyForSupport => 'Copiar para o suporte';

  @override
  String get logCopied => 'Registro copiado';

  @override
  String get searchLabel => 'Buscar';

  @override
  String get searchHint => 'nome, endereço…';

  @override
  String get unnamed => '(sem nome)';

  @override
  String get unsavedChanges => 'Alterações não salvas';

  @override
  String get duplicateTip => 'Duplicar o host (nome seguido de #1, #2…)';

  @override
  String get deleteHostTip => 'Excluir o host';

  @override
  String get newHostButton => '+ Novo host';

  @override
  String importTip(String path) {
    return 'Importa os hosts de $path';
  }

  @override
  String importButton(String path) {
    return 'Importar $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Adicione um host ou importe o seu $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Excluir o host?';

  @override
  String deleteHostBody(String name) {
    return '« $name » e seus segredos salvos serão excluídos.';
  }

  @override
  String importNotFound(String path) {
    return '$path não encontrado';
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
  String get persistNo => 'Não';

  @override
  String get persistAuto => 'Auto (tmux, senão screen, senão zellij)';

  @override
  String get persistTitle => 'Sessão persistente no servidor';

  @override
  String get sessionName => 'Nome da sessão';

  @override
  String get persistHelpOff =>
      'Com uma sessão persistente, seus programas continuam no servidor quando a conexão é perdida, e a sessão pode ser retomada: o aplicativo se reconecta sozinho e você reencontra a sua tela.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Cada terminal para este host tem a sua própria sessão no servidor: « $name-1 », « $name-2 »… (o primeiro número livre), criada se não existir (o comando de inicialização só é executado na criação). Conexão perdida: reconexão automática, até 8 tentativas em 4 minutos. Um terminal fechado deixa a sua sessão no servidor: o próximo terminal a reencontra. ${autoNote}Para sair sem encerrar a sessão: desanexar (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto usa a primeira ferramenta instalada no servidor; se não houver nenhuma, um shell normal.';

  @override
  String fillIn(String fields) {
    return 'A preencher: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'A preencher (ajustes salvos): $fields';
  }

  @override
  String get openSavedTip =>
      'Abre o terminal com os ajustes salvos; suas alterações permanecem no formulário';

  @override
  String get openWithoutSave => 'Abrir um terminal sem salvar';

  @override
  String get openTerminal => 'Abrir um terminal';

  @override
  String get newHostTitle => 'Novo host';

  @override
  String get unsavedBanner => '● Alterações não salvas';

  @override
  String get cancelChangesTip =>
      'Descartar as alterações: o formulário volta aos ajustes salvos';

  @override
  String fillBeforeSave(String fields) {
    return 'A preencher antes de salvar: $fields';
  }

  @override
  String get displayName => 'Nome exibido';

  @override
  String get hostField => 'Host (nome ou endereço IPv4 / IPv6)';

  @override
  String get userField => 'Usuário';

  @override
  String get authTitle => 'Autenticação';

  @override
  String get authInherit => 'Padrão';

  @override
  String get authKey => 'Chave SSH';

  @override
  String get authPassword => 'Senha';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Chaves de $dir';
  }

  @override
  String get privateKey => 'Chave privada';

  @override
  String passphraseLabel(String store) {
    return 'Frase secreta (guardada em $store; vazia: solicitada se a chave tiver uma)';
  }

  @override
  String passwordLabel(String store) {
    return 'Senha (guardada em $store; vazia: solicitada a cada conexão)';
  }

  @override
  String get noPublicKey => 'sem chave pública (.pub) ao lado';

  @override
  String get copyPublicKey => 'Copiar a chave pública';

  @override
  String get publicKeyCopied => 'Chave pública copiada';

  @override
  String get generateKey => 'Gerar uma nova chave';

  @override
  String inheritText(String value) {
    return 'Autenticação padrão, definida em Ajustes: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'chave $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'chaves padrão de $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Tenta $path, id_ecdsa e depois id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Impressão digital do servidor:';

  @override
  String get fingerprintNone => 'registrada na primeira conexão';

  @override
  String fingerprintSeen(String date) {
    return '· vista em $date';
  }

  @override
  String get forwardsTitle => 'Redirecionamentos deste host (na sessão SSH)';

  @override
  String get forwardsNone =>
      'Nenhum. Local (-L): uma porta deste computador para um endereço visto do servidor; remoto (-R): uma porta do servidor para este computador.';

  @override
  String get startupCommand => 'Comando de inicialização';

  @override
  String get jumpHost => 'Salto (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (segundos, 0: nenhum)';

  @override
  String get themeAndFont => 'Tema e fonte do terminal';

  @override
  String get themeNight => 'Noite';

  @override
  String get themeLight => 'Claro';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remoto -R';

  @override
  String get portHint => 'porta';

  @override
  String get destHostHint => 'host de destino';

  @override
  String get hostOnlyProblem => 'Só o host: a porta vai no campo da direita';

  @override
  String get removeForward => 'Remover o redirecionamento';

  @override
  String get missName => 'o nome exibido';

  @override
  String get missHost => 'o host';

  @override
  String get missPort => 'uma porta válida';

  @override
  String get missUser => 'o usuário';

  @override
  String get missKey => 'a chave privada';

  @override
  String get missForwards =>
      'os redirecionamentos (portas de 1 a 65535, host de destino)';

  @override
  String get cardAccountTitle => 'Conta VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token de API (criado no portal)';

  @override
  String get saveToken => 'Salvar o token';

  @override
  String allowedPorts(String ports) {
    return 'Portas autorizadas: $ports';
  }

  @override
  String get anonymousMode =>
      'Modo anônimo (somente ssh, sessões de 2 minutos)';

  @override
  String get tokenRemoved => 'Token removido';

  @override
  String tokenSaved(String store) {
    return 'Token salvo em $store';
  }

  @override
  String get cardResolver => 'Resolvedor DNS';

  @override
  String get resolverNote => 'O resolvedor é o que mais pesa na velocidade.';

  @override
  String get measuring => 'Medindo…';

  @override
  String get measureAll => 'Medir tudo';

  @override
  String get enterResolverIp =>
      'Digite o endereço IP do resolvedor e pressione Enter';

  @override
  String get invalidIp => 'Endereço IP inválido';

  @override
  String resolverUsed(String ip) {
    return 'Resolvedor $ip em uso';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistema ($addr)';
  }

  @override
  String get notFoundLower => 'não encontrado';

  @override
  String get resolverCustom => 'Personalizado';

  @override
  String get customHint => 'endereço IP do resolvedor, depois Enter';

  @override
  String get fasterResolver => 'Um resolvedor mais rápido';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best responde em média em $ms ms.\nO que você usa, $current, $status.\n\nA troca reabre a sessão em andamento.';
  }

  @override
  String get notMeasured => 'não foi medido';

  @override
  String answersIn(int ms) {
    return 'responde em $ms ms';
  }

  @override
  String get answersBadly => 'não responde corretamente';

  @override
  String staySame(String name) {
    return 'Ficar em $name';
  }

  @override
  String switchTo(String name) {
    return 'Mudar para $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistema ($addr)';
  }

  @override
  String get noReplyFilter => 'sem resposta (o túnel está sendo filtrado?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % perdidas';
  }

  @override
  String get cardSshAuth => 'Autenticação SSH padrão';

  @override
  String get sshAuthNote =>
      'Usada pelos hosts configurados como « Padrão » (a escolha dos novos hosts).';

  @override
  String get cardApplication => 'Aplicativo';

  @override
  String get launchAtLogin =>
      'Abrir ao iniciar a sessão (janela oculta, túneis em escuta)';

  @override
  String get stayMenuBar => 'Permanecer na barra de menus ao fechar a janela';

  @override
  String get stayTray => 'Permanecer na área de notificação ao fechar a janela';

  @override
  String get autoReconnect =>
      'Reconexão automática se a sessão cair durante uma conexão';

  @override
  String get notifyOnDrop => 'Notificar quando um túnel ou a sessão cair';

  @override
  String get cardAdvanced => 'Avançado';

  @override
  String get parallel => 'Em paralelo';

  @override
  String get maxRate => 'Requisições/s máx.';

  @override
  String get closeAfter => 'Fechar a sessão após (min sem conexões)';

  @override
  String get verboseLog => 'Registro detalhado';

  @override
  String get advancedNote =>
      'Acima de 400 requisições por segundo, os resolvedores públicos limitam o endereço do servidor. A codificação vale imediatamente (a sessão é reaberta); os demais ajustes, na próxima sessão.';

  @override
  String get resolverSystemName => 'Sistema';

  @override
  String get copiedClipboard => 'Copiado para a área de transferência';

  @override
  String get resume => 'Retomar';

  @override
  String get reconnectPersistTip => 'Reconectar e reencontrar a sessão';

  @override
  String get reconnectTip => 'Reconectar';

  @override
  String detachedTitle(String name) {
    return 'Sessão « $name » desanexada';
  }

  @override
  String detachedBody(String host) {
    return 'Ela continua em $host e pode ser retomada de onde você parou.';
  }

  @override
  String get resumeSession => 'Retomar a sessão';

  @override
  String get statusConnectingDirect => 'conexão direta…';

  @override
  String get statusConnectingDns => 'conexão pelo túnel DNS…';

  @override
  String get statusViaDirect => 'SSH direto, sem DNS';

  @override
  String get statusViaDns => 'pelo túnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · impressão digital verificada';
  }

  @override
  String statusPersistent(String name) {
    return 'sessão persistente « $name »';
  }

  @override
  String statusAnonCut(String time) {
    return 'conexão anônima cortada em $time';
  }

  @override
  String get statusEnded => 'sessão encerrada';

  @override
  String statusDetached(String name) {
    return 'sessão « $name » desanexada';
  }

  @override
  String get statusOnServer => 'ela continua no servidor';

  @override
  String get statusFailed => 'falha na conexão';

  @override
  String get closeSshTip => 'Fechar a sessão SSH';

  @override
  String endSessionTitle(String name) {
    return 'Encerrar a sessão « $name »?';
  }

  @override
  String endSessionBody(String host) {
    return 'Os programas em execução nesta sessão em $host serão interrompidos.';
  }

  @override
  String get endSessionNotConnected =>
      'A aba não está conectada: uma conexão será reaberta para isso (senha ou frase secreta solicitadas se não estiverem salvas). Se falhar, a aba é fechada mesmo assim e a sessão pode permanecer no servidor.';

  @override
  String get endButton => 'Encerrar';

  @override
  String get detachButton => 'Desanexar';

  @override
  String get detachTip =>
      'A aba permanece; a sessão continua no servidor e poderá ser retomada';

  @override
  String endTip(String name) {
    return 'Interrompe a sessão « $name » no servidor e fecha a aba';
  }

  @override
  String get allTerminals => 'Todos os terminais';

  @override
  String newTerminalTo(String host) {
    return 'Novo terminal para $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'A preencher em Hosts SSH: $fields';
  }

  @override
  String get newTerminal => 'Novo terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (a completar)';
  }

  @override
  String get noHostMenu => 'Nenhum host: adicione em « Hosts SSH »';

  @override
  String get noSession => 'Nenhuma sessão SSH aberta';

  @override
  String get chooseHostDirect =>
      'Escolha um host: conexão SSH direta, sem o túnel DNS.';

  @override
  String get chooseHostDns =>
      'Escolha um host: a conexão passa pelo túnel DNS.';

  @override
  String get manageHosts => 'Gerenciar os hosts';

  @override
  String get prevTerminals => 'Terminais anteriores';

  @override
  String get nextTerminals => 'Próximos terminais';

  @override
  String get toAdd => 'a completar';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sessão « $name » desanexada: ela continua em $host e poderá ser retomada (botão Retomar).';
  }

  @override
  String sayDetached(String name) {
    return 'Sessão « $name » desanexada: ela continua no servidor e poderá ser retomada (botão Retomar).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Conectando a $host:$port pelo túnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sessão SSH estabelecida em $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sessão persistente « $name » ($tool): se a conexão for perdida, ela continua no servidor e será retomada na reconexão.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. A sessão « $name » continua no servidor: Retomar a reabre (por $seconds s), seu token remove o limite.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Desconectado. A sessão « $name » continua no servidor e poderá ser retomada (botão Retomar).';
  }

  @override
  String get sayConnectionLost => 'Conexão perdida';

  @override
  String get sayEnded => 'Sessão encerrada.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Para conexões sem limite, informe seu token em Ajustes › Conta VPN-over-DNS e desmarque « Modo anônimo ».';
  }

  @override
  String sayFailed(String error) {
    return 'Falha: $error';
  }

  @override
  String sayJump(String host) {
    return 'Salto por $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Conexão direta a $host:$port (sem o túnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Chave não encontrada: $path';
  }

  @override
  String askPassword(String host) {
    return 'Senha de $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Frase secreta da chave $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Chave $path ilegível: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'A chave de $host mudou!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Primeira conexão a $host';
  }

  @override
  String get hostKeyChangedBody =>
      'A chave apresentada difere da registrada. Pode ser um ataque (interceptação) ou uma reinstalação do servidor.';

  @override
  String get hostKeyFirstBody =>
      'Verifique a impressão digital da chave do servidor antes de aceitá-la:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Registrada: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Redirecionamento local 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Redirecionamento remoto da porta $port recusado pelo servidor';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Redirecionamento remoto porta $listen do servidor → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Redirecionamento $type $listen impossível: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: desistência após $tries tentativas. A sessão « $name » continua no servidor e poderá ser retomada (botão Retomar).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconexão em $delay s (tentativa $n/$total), a sessão continua no servidor e será retomada…';
  }

  @override
  String sayEnding(String name) {
    return 'Encerrando a sessão « $name » no servidor…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Encerrando a sessão « $name » no servidor (nova conexão)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Para encerrar a sessão « $name » no servidor, uma conexão é reaberta.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'A sessão « $name » em $host não pôde ser encerrada ($error): a aba está fechada, mas ela pode continuar no servidor (reaparecerá desanexada na próxima conexão a este host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconexão cancelada. A sessão « $name » continua no servidor e poderá ser retomada (botão Retomar).';
  }

  @override
  String sayResuming(String name) {
    return 'Retomando a sessão « $name »…';
  }

  @override
  String get errTooManyJumps => 'saltos demais (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'No modo anônimo, cada conexão é cortada pelo servidor $seconds s após ser aberta';
  }

  @override
  String logServiceError(String error) {
    return 'Serviço: $error';
  }

  @override
  String logStarting(int n) {
    return 'Inicialização: $n túnel(is) na inicialização';
  }

  @override
  String logCannotStart(String error) {
    return 'Não foi possível iniciar o serviço: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Ajustes recusados: $error';
  }

  @override
  String get logDirectOn =>
      'SSH direto: as novas conexões SSH vão diretamente aos hosts, sem o túnel DNS';

  @override
  String get logDirectOff =>
      'SSH por DNS: as novas conexões SSH passam pelo túnel DNS';

  @override
  String get logTransportChanged =>
      'Resolvedor ou codificação alterados: a sessão é reaberta com o novo ajuste';

  @override
  String get errLocalPort => 'não foi possível abrir a porta local';

  @override
  String logProbe(String encoding, String size) {
    return 'Sondagem: $encoding $size escolhido';
  }

  @override
  String logOpening(String resolver) {
    return 'Abrindo a sessão DNS (resolvedor $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sessão anônima $id aberta: somente ssh, $seconds s por conexão';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sessão $id aberta, portas autorizadas: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sessão fechada para trocar de resolvedor ou de codificação: reabertura';

  @override
  String logSessionFailed(String reason) {
    return 'Falha da sessão: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sessão fechada: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sessão anônima encerrada: duração máxima atingida. Informe seu token em Ajustes › Conta VPN-over-DNS para sessões sem limite.';

  @override
  String get notifAnonEndedTitle => 'Sessão anônima encerrada';

  @override
  String get notifAnonEndedBody =>
      'Duração máxima da sessão anônima atingida. Com seu token (Ajustes › Conta VPN-over-DNS), as sessões não têm limite.';

  @override
  String get notifDnsFailed => 'Conexão DNS impossível';

  @override
  String get notifDnsClosed => 'Sessão DNS fechada';

  @override
  String get logReconnecting => 'Reconexão automática…';

  @override
  String logServerMessage(String text) {
    return 'Mensagem do servidor: $text';
  }

  @override
  String get notifServerMessage => 'Mensagem do servidor VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Túnel « $name » em escuta em $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Escuta impossível em $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Túnel indisponível';

  @override
  String logStream(int stream, String target) {
    return 'Fluxo $stream conectado a $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Conexão a $target recusada pelo servidor: $reason';
  }

  @override
  String get notifRefused => 'Conexão recusada';

  @override
  String logServiceStopped(String error) {
    return 'Serviço parado: $error';
  }

  @override
  String keyExists(String path) {
    return '$path já existe: mantida (não sobrescrita)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen falhou: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Chave criada: $path';
  }

  @override
  String logTray(String error) {
    return 'Ícone da barra de menus indisponível: $error';
  }

  @override
  String get trayConnectedAnon => '● Conectado · anônimo';

  @override
  String trayConnectedSession(String id) {
    return '● Conectado · sessão $id';
  }

  @override
  String get trayConnecting => '◌ Conectando…';

  @override
  String get trayIdle => '○ Em espera';

  @override
  String trayQuota(String used, String limit) {
    return 'Tráfego do mês: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Nenhum túnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port · $state';
  }

  @override
  String get trayOpenWindow => 'Abrir a janela';

  @override
  String get trayQuit => 'Sair do VPN-over-DNS';

  @override
  String get storeWindows => 'Gerenciador de Credenciais';

  @override
  String get storeMac => 'Acesso às Chaves';

  @override
  String get storeOther => 'chaveiro do sistema';

  @override
  String get persistToolsAuto => 'tmux, screen, zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
