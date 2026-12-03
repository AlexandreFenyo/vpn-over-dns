// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get tabTerminal => 'Терминал';

  @override
  String get tabHosts => 'SSH-хосты';

  @override
  String get tabTunnels => 'Туннели';

  @override
  String get tabSettings => 'Настройки';

  @override
  String get tabLog => 'Журнал';

  @override
  String get quotaReached => 'квота на месяц исчерпана';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get paste => 'Вставить';

  @override
  String get copy => 'Копировать';

  @override
  String get close => 'Закрыть';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Принять';

  @override
  String get refuse => 'Отклонить';

  @override
  String get replaceKey => 'Заменить ключ';

  @override
  String get none => 'Нет';

  @override
  String get requiredField => 'Обязательно';

  @override
  String get portRange => 'Порт от 1 до 65535';

  @override
  String get add => '+ Добавить';

  @override
  String get forget => 'Забыть';

  @override
  String get port => 'Порт';

  @override
  String get legendDown => 'приём';

  @override
  String get legendUp => 'передача';

  @override
  String get stateConnected => 'Подключено';

  @override
  String stateAnonPerConn(int seconds) {
    return 'анонимно · $seconds с на соединение';
  }

  @override
  String stateAnonCut(String time) {
    return 'анонимно · отключение через $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'сессия $id · $duration';
  }

  @override
  String get stateConnecting => 'Подключение…';

  @override
  String get stateProbing => 'проверка резолвера';

  @override
  String get stateDirect => 'Прямой SSH';

  @override
  String get stateDirectSub => 'без DNS-туннеля · маршрутизируемая сеть';

  @override
  String get stateIdle => 'Ожидание';

  @override
  String get stateIdleSub => 'сессия откроется при первом соединении';

  @override
  String get connect => 'Подключить';

  @override
  String get disconnect => 'Отключить';

  @override
  String get directTipIdle =>
      'Если сеть маршрутизируется в Интернет: новые SSH-терминалы подключаются к хостам напрямую, минуя DNS (намного быстрее). Туннели на вкладке «Туннели» всегда идут через DNS.';

  @override
  String get directTipBusy =>
      'Сначала отключите DNS-сессию, чтобы перейти на прямой SSH';

  @override
  String get directLabel => 'Прямой SSH, без DNS (маршрутизируемая сеть)';

  @override
  String get windowMinute => 'Последняя минута';

  @override
  String get windowHour => 'Последний час';

  @override
  String get windowDay => 'Последние сутки';

  @override
  String get windowAll => 'С момента запуска';

  @override
  String get metricRtt => 'Задержка';

  @override
  String get metricLoss => 'Потери';

  @override
  String get metricQps => 'Запросов/с';

  @override
  String get metricInFlight => 'В пути';

  @override
  String get metricEncoding => 'Кодирование';

  @override
  String get metricResolver => 'Резолвер';

  @override
  String get systemLower => 'система';

  @override
  String tunnelsSummary(int listening, String connections) {
    return 'прослушивается: $listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n соединения',
      many: '$n соединений',
      few: '$n соединения',
      one: '$n соединение',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Нет прослушиваемых туннелей';

  @override
  String get listeningLower => 'прослушивается';

  @override
  String get quotaMonth => 'Трафик за месяц';

  @override
  String get quotaNote =>
      'приём + передача в туннеле · обнуляется 1-го числа месяца';

  @override
  String get gaugeUnit => 'КБИТ/С · ПРИЁМ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Скорость: $down кбит/с на приём, $up кбит/с на передачу';
  }

  @override
  String peakRate(String rate) {
    return 'пик $rate кбит/с';
  }

  @override
  String get appStopped => 'приложение остановлено';

  @override
  String bytesB(String v) {
    return '$v Б';
  }

  @override
  String bytesK(String v) {
    return '$v КБ';
  }

  @override
  String bytesM(String v) {
    return '$v МБ';
  }

  @override
  String bytesG(String v) {
    return '$v ГБ';
  }

  @override
  String durHM(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String durM(int m) {
    return '$m мин';
  }

  @override
  String durS(int s) {
    return '$s с';
  }

  @override
  String get encTitle => 'Кодирование DNS-ответов';

  @override
  String get encIntro =>
      'Данные, идущие от сервера, передаются в DNS-ответах. Кодирование определяет их вид. При каждом подключении приложение пробует варианты от самого эффективного до самого неприхотливого и оставляет первый, который ваш резолвер пропускает без искажений.';

  @override
  String get encRowRaw => 'сырые байты: самый быстрый';

  @override
  String get encRowB64 => 'base64, если резолвер портит непечатаемые байты';

  @override
  String get encRowAaaa => 'адреса IPv6, если TXT-ответы фильтруются';

  @override
  String get encRowA => 'адреса IPv4: проходит везде, самый медленный';

  @override
  String get encType => 'Тип';

  @override
  String get encThroughputHead => 'Скорость. ';

  @override
  String get encThroughputBody =>
      'В столбцах указан объём полезных данных в одном ответе. Скорость загрузки примерно пропорциональна ему: при том же числе запросов txt-raw примерно в 4,5 раза быстрее, чем a. Скорость в обратном направлении (128 байт на запрос) от кодирования не зависит.';

  @override
  String get enc1232Head => '1232 или 512. ';

  @override
  String get enc1232Body =>
      'Размер ответа, который пропускает путь до вас: 1232 байта с EDNS, иначе 512 (скорость примерно втрое ниже).';

  @override
  String get encForceHead => 'Принудительный выбор кодирования ';

  @override
  String get encForceBody =>
      '(Настройки › Дополнительно) нужен, только если «auto» выбирает неудачно. Слишком амбициозное для резолвера кодирование приводит к потерям или к полному отсутствию соединения.';

  @override
  String get encNoSession =>
      'Сессия не открыта: кодирование будет выбрано при следующем подключении.';

  @override
  String get welcome => 'Добро пожаловать в VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Ваши TCP-соединения идут через DNS там, где всё остальное заблокировано.';

  @override
  String get cardAccount => 'С моей учётной записью';

  @override
  String get cardAccountText =>
      'Все разрешённые порты, без ограничения по времени. Создайте токен на портале и вставьте его сюда.';

  @override
  String get cardAnon => 'Анонимная проба';

  @override
  String get cardAnonText =>
      'Без учётной записи: только ssh (порт 22), сессия обрывается через 2 минуты.';

  @override
  String get apiToken => 'Токен API';

  @override
  String get noTokenYet =>
      'Ещё нет токена? Войдите на портал https://www.vpnoverdns.com через Google.';

  @override
  String get openPortal => 'Войти или создать аккаунт';

  @override
  String get tokenRefusedTitle => 'Токен отклонён';

  @override
  String get tokenRefused =>
      'Этот токен больше не действует: он удалён, или удалена ваша учётная запись. Создайте новый токен на портале и сохраните его в разделе Настройки › Учётная запись VPN-over-DNS или перейдите в анонимный режим.';

  @override
  String get anonInfo =>
      'Анонимная проба открывает 2-минутную сессию на порт 22 выбранной вами машины. Бесплатная учётная запись снимает эти ограничения.';

  @override
  String get pathTest => 'Проверка DNS-пути';

  @override
  String get inProgress => 'выполняется…';

  @override
  String testResult(String resolver, int ms) {
    return 'резолвер $resolver · $ms мс';
  }

  @override
  String get noAnswer => 'нет ответа';

  @override
  String get testingText =>
      'Несколько запросов к серверу VPN-over-DNS через ваш резолвер…';

  @override
  String get testOkText => 'Сервер отвечает через ваш резолвер.';

  @override
  String get testFailText =>
      'Ваш резолвер не передаёт запросы туннеля: выберите другой в настройках.';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get tokenInvalid =>
      'Недопустимый токен: он начинается с vod3_ и выдаётся порталом';

  @override
  String get permanentTunnels => 'Постоянные туннели';

  @override
  String get tunnelsIntro =>
      'Туннели «при запуске» начинают прослушивание сразу после запуска приложения. DNS-сессия открывается только при первом локальном соединении и закрывается спустя несколько минут без соединений.';

  @override
  String get newTunnelButton => '+ Новый туннель';

  @override
  String get noTunnelExample =>
      'Туннелей нет. Пример: локальный порт 2222 на mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: ваша учётная запись разрешает только порты $ports (порт $port будет отклонён). Порты настраиваются на портале.';
  }

  @override
  String get colName => 'Имя';

  @override
  String get colLocal => 'Локальный адрес';

  @override
  String get colDest => 'Назначение';

  @override
  String get colAuto => 'При запуске';

  @override
  String get colState => 'Состояние';

  @override
  String get colTraffic => 'Трафик';

  @override
  String get stoppedLower => 'остановлен';

  @override
  String get portBusy => 'локальный порт занят';

  @override
  String get errorLower => 'ошибка';

  @override
  String cutSuffix(String time) {
    return ' · отключение через $time';
  }

  @override
  String get deleteTunnelTitle => 'Удалить туннель?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» больше не будет прослушиваться.';
  }

  @override
  String get newTunnelTitle => 'Новый туннель';

  @override
  String get editTunnelTitle => 'Изменить туннель';

  @override
  String get tunnelNameHint => 'Домашний SSH';

  @override
  String get bindAddress => 'Адрес прослушивания';

  @override
  String get localPort => 'Локальный порт';

  @override
  String get bindHelp =>
      '127.0.0.1: только этот компьютер; 0.0.0.0: вся локальная сеть.';

  @override
  String get destination => 'Назначение (имя или адрес)';

  @override
  String get listenAtStart => 'Слушать при запуске приложения';

  @override
  String get nameDestRequired => 'Имя и назначение обязательны';

  @override
  String get portsBetween => 'Порты от 1 до 65535';

  @override
  String get copyForSupport => 'Копировать для поддержки';

  @override
  String get logCopied => 'Журнал скопирован';

  @override
  String get searchLabel => 'Поиск';

  @override
  String get searchHint => 'имя, адрес…';

  @override
  String get unnamed => '(без имени)';

  @override
  String get unsavedChanges => 'Несохранённые изменения';

  @override
  String get duplicateTip => 'Дублировать хост (имя с #1, #2…)';

  @override
  String get deleteHostTip => 'Удалить хост';

  @override
  String get newHostButton => '+ Новый хост';

  @override
  String importTip(String path) {
    return 'Импортирует хосты из $path';
  }

  @override
  String importButton(String path) {
    return 'Импортировать $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Добавьте хост или импортируйте $path.';
  }

  @override
  String get hostBase => 'Хост';

  @override
  String get deleteHostTitle => 'Удалить хост?';

  @override
  String deleteHostBody(String name) {
    return '«$name» и его сохранённые секреты будут удалены.';
  }

  @override
  String importNotFound(String path) {
    return '$path не найден';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Импортировано $n хоста из $path',
      many: 'Импортировано $n хостов из $path',
      few: 'Импортировано $n хоста из $path',
      one: 'Импортирован $n хост из $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Нет';

  @override
  String get persistAuto => 'Авто (tmux, иначе screen, иначе zellij)';

  @override
  String get persistTitle => 'Постоянная сессия на сервере';

  @override
  String get sessionName => 'Имя сессии';

  @override
  String get persistHelpOff =>
      'При постоянной сессии ваши программы продолжают работать на сервере, когда соединение потеряно, а сессию можно возобновить: приложение переподключается само, и вы возвращаетесь к своему экрану.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'У каждого терминала к этому хосту своя сессия на сервере: «$name-1», «$name-2»… (первый свободный номер), она создаётся, если её нет (команда при запуске выполняется только при создании). При потере соединения: автоматическое переподключение, до 8 попыток в течение 4 минут. Закрытый терминал оставляет свою сессию на сервере: следующий терминал найдёт её. $autoNoteЧтобы выйти, не закрывая сессию, отсоедините её (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Авто берёт первый установленный на сервере инструмент; если их нет, обычную оболочку.';

  @override
  String fillIn(String fields) {
    return 'Заполните: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Заполните (сохранённые настройки): $fields';
  }

  @override
  String get openSavedTip =>
      'Открывает терминал с сохранёнными настройками; ваши изменения остаются в форме';

  @override
  String get openWithoutSave => 'Открыть терминал без сохранения';

  @override
  String get openTerminal => 'Открыть терминал';

  @override
  String get newHostTitle => 'Новый хост';

  @override
  String get unsavedBanner => '● Несохранённые изменения';

  @override
  String get cancelChangesTip =>
      'Отменить изменения: форма вернётся к сохранённым настройкам';

  @override
  String fillBeforeSave(String fields) {
    return 'Заполните перед сохранением: $fields';
  }

  @override
  String get displayName => 'Отображаемое имя';

  @override
  String get hostField => 'Хост (имя или адрес IPv4 / IPv6)';

  @override
  String get userField => 'Пользователь';

  @override
  String get authTitle => 'Аутентификация';

  @override
  String get authInherit => 'По умолчанию';

  @override
  String get authKey => 'Ключ SSH';

  @override
  String get authPassword => 'Пароль';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Ключи из $dir';
  }

  @override
  String get privateKey => 'Закрытый ключ';

  @override
  String passphraseLabel(String store) {
    return 'Парольная фраза (хранится в хранилище «$store»; пусто: запрашивается, если она есть у ключа)';
  }

  @override
  String passwordLabel(String store) {
    return 'Пароль (хранится в хранилище «$store»; пусто: запрашивается при каждом подключении)';
  }

  @override
  String get noPublicKey => 'рядом нет открытого ключа (.pub)';

  @override
  String get copyPublicKey => 'Копировать открытый ключ';

  @override
  String get publicKeyCopied => 'Открытый ключ скопирован';

  @override
  String get generateKey => 'Создать новый ключ';

  @override
  String inheritText(String value) {
    return 'Аутентификация по умолчанию, заданная в настройках: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'ключ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'стандартные ключи из $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Пробует $path, затем id_ecdsa и id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Отпечаток сервера:';

  @override
  String get fingerprintNone => 'сохраняется при первом подключении';

  @override
  String fingerprintSeen(String date) {
    return '· замечен $date';
  }

  @override
  String get forwardsTitle => 'Переадресации этого хоста (внутри SSH-сессии)';

  @override
  String get forwardsNone =>
      'Нет. Локальная (-L): порт этого компьютера на адрес, видимый с сервера; удалённая (-R): порт сервера на этот компьютер.';

  @override
  String get startupCommand => 'Команда при запуске';

  @override
  String get jumpHost => 'Промежуточный хост (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (секунды, 0: отключено)';

  @override
  String get themeAndFont => 'Тема и шрифт терминала';

  @override
  String get themeNight => 'Ночная';

  @override
  String get themeLight => 'Светлая';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size пт';
  }

  @override
  String get fwdLocal => 'Локальная -L';

  @override
  String get fwdRemote => 'Удалённая -R';

  @override
  String get portHint => 'порт';

  @override
  String get destHostHint => 'хост назначения';

  @override
  String get hostOnlyProblem => 'Только хост: порт вводится в поле справа';

  @override
  String get removeForward => 'Удалить переадресацию';

  @override
  String get missName => 'отображаемое имя';

  @override
  String get missHost => 'хост';

  @override
  String get missPort => 'допустимый порт';

  @override
  String get missUser => 'пользователь';

  @override
  String get missKey => 'закрытый ключ';

  @override
  String get missForwards =>
      'переадресации (порты от 1 до 65535, хост назначения)';

  @override
  String get cardAccountTitle => 'Учётная запись VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Токен API (создан на портале)';

  @override
  String get saveToken => 'Сохранить токен';

  @override
  String allowedPorts(String ports) {
    return 'Разрешённые порты: $ports';
  }

  @override
  String get anonymousMode =>
      'Анонимный режим (только ssh, сессии по 2 минуты)';

  @override
  String get tokenRemoved => 'Токен удалён';

  @override
  String tokenSaved(String store) {
    return 'Токен сохранён в хранилище «$store»';
  }

  @override
  String get cardResolver => 'DNS-резолвер';

  @override
  String get resolverNote => 'Резолвер сильнее всего влияет на скорость.';

  @override
  String get measuring => 'Измерение…';

  @override
  String get measureAll => 'Измерить все';

  @override
  String get enterResolverIp => 'Введите IP-адрес резолвера и нажмите Ввод';

  @override
  String get invalidIp => 'Недопустимый IP-адрес';

  @override
  String resolverUsed(String ip) {
    return 'Используется резолвер $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Системный ($addr)';
  }

  @override
  String get notFoundLower => 'не найден';

  @override
  String get resolverCustom => 'Свой';

  @override
  String get customHint => 'IP-адрес резолвера, затем Ввод';

  @override
  String get fasterResolver => 'Более быстрый резолвер';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best отвечает в среднем за $ms мс.\nИспользуемый вами $current $status.\n\nПри смене текущая сессия будет открыта заново.';
  }

  @override
  String get notMeasured => 'не измерялся';

  @override
  String answersIn(int ms) {
    return 'отвечает за $ms мс';
  }

  @override
  String get answersBadly => 'отвечает некорректно';

  @override
  String staySame(String name) {
    return 'Остаться на $name';
  }

  @override
  String switchTo(String name) {
    return 'Перейти на $name';
  }

  @override
  String systemNamed(String addr) {
    return 'система ($addr)';
  }

  @override
  String get noReplyFilter => 'нет ответа (туннель фильтруется?)';

  @override
  String lossSuffix(int loss) {
    return ' · потеряно $loss %';
  }

  @override
  String get cardSshAuth => 'Аутентификация SSH по умолчанию';

  @override
  String get sshAuthNote =>
      'Используется хостами с вариантом «По умолчанию» (выбор для новых хостов).';

  @override
  String get cardApplication => 'Приложение';

  @override
  String get launchAtLogin =>
      'Запускать при входе в систему (окно скрыто, туннели прослушиваются)';

  @override
  String get stayMenuBar => 'Оставаться в строке меню при закрытии окна';

  @override
  String get stayTray => 'Оставаться в области уведомлений при закрытии окна';

  @override
  String get autoReconnect =>
      'Автоматически переподключаться, если сессия оборвалась во время соединения';

  @override
  String get notifyOnDrop => 'Уведомлять, когда туннель или сессия обрывается';

  @override
  String get cardAdvanced => 'Дополнительно';

  @override
  String get parallel => 'Параллельно';

  @override
  String get maxRate => 'Макс. запросов/с';

  @override
  String get closeAfter => 'Закрывать сессию через (мин без соединений)';

  @override
  String get verboseLog => 'Подробный журнал';

  @override
  String get advancedNote =>
      'Свыше 400 запросов в секунду публичные резолверы ограничивают адрес сервера. Кодирование применяется сразу (сессия открывается заново); остальные настройки — со следующей сессии.';

  @override
  String get resolverSystemName => 'Системный';

  @override
  String get copiedClipboard => 'Скопировано в буфер обмена';

  @override
  String get resume => 'Возобновить';

  @override
  String get reconnectPersistTip => 'Переподключиться и вернуться к сессии';

  @override
  String get reconnectTip => 'Переподключиться';

  @override
  String detachedTitle(String name) {
    return 'Сессия «$name» отсоединена';
  }

  @override
  String detachedBody(String host) {
    return 'Она продолжает работать на $host, и её можно возобновить с того места, где вы остановились.';
  }

  @override
  String get resumeSession => 'Возобновить сессию';

  @override
  String get statusConnectingDirect => 'прямое подключение…';

  @override
  String get statusConnectingDns => 'подключение через DNS-туннель…';

  @override
  String get statusViaDirect => 'прямой SSH, без DNS';

  @override
  String get statusViaDns => 'через DNS-туннель';

  @override
  String statusFingerprint(String via) {
    return '$via · отпечаток проверен';
  }

  @override
  String statusPersistent(String name) {
    return 'постоянная сессия «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'анонимное соединение будет прервано через $time';
  }

  @override
  String get statusEnded => 'сессия завершена';

  @override
  String statusDetached(String name) {
    return 'сессия «$name» отсоединена';
  }

  @override
  String get statusOnServer => 'она продолжает работать на сервере';

  @override
  String get statusFailed => 'не удалось подключиться';

  @override
  String get closeSshTip => 'Закрыть SSH-сессию';

  @override
  String endSessionTitle(String name) {
    return 'Завершить сессию «$name»?';
  }

  @override
  String endSessionBody(String host) {
    return 'Программы, работающие в этой сессии на $host, будут остановлены.';
  }

  @override
  String get endSessionNotConnected =>
      'Вкладка не подключена: для этого будет заново открыто соединение (запрашиваются пароль или парольная фраза, если они не сохранены). Если не получится, вкладка всё равно закроется, а сессия может остаться на сервере.';

  @override
  String get endButton => 'Завершить';

  @override
  String get detachButton => 'Отсоединить';

  @override
  String get detachTip =>
      'Вкладка остаётся; сессия продолжает работать на сервере и может быть возобновлена';

  @override
  String endTip(String name) {
    return 'Останавливает сессию «$name» на сервере и закрывает вкладку';
  }

  @override
  String get allTerminals => 'Все терминалы';

  @override
  String newTerminalTo(String host) {
    return 'Новый терминал к $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Заполните в SSH-хостах: $fields';
  }

  @override
  String get newTerminal => 'Новый терминал';

  @override
  String hostIncomplete(String host) {
    return '$host (заполнить)';
  }

  @override
  String get noHostMenu => 'Нет хостов: добавьте их во вкладке «SSH-хосты»';

  @override
  String get noSession => 'Нет открытых SSH-сессий';

  @override
  String get chooseHostDirect =>
      'Выберите хост: прямое SSH-подключение, без DNS-туннеля.';

  @override
  String get chooseHostDns =>
      'Выберите хост: подключение идёт через DNS-туннель.';

  @override
  String get manageHosts => 'Управление хостами';

  @override
  String get prevTerminals => 'Предыдущие терминалы';

  @override
  String get nextTerminals => 'Следующие терминалы';

  @override
  String get toAdd => 'заполнить';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Сессия «$name» отсоединена: она продолжает работать на $host и может быть возобновлена (кнопка «Возобновить»).';
  }

  @override
  String sayDetached(String name) {
    return 'Сессия «$name» отсоединена: она продолжает работать на сервере и может быть возобновлена (кнопка «Возобновить»).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Подключение к $host:$port через DNS-туннель…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-сессия установлена за $seconds с';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Постоянная сессия «$name» ($tool): если соединение потеряно, она продолжает работать на сервере и будет возобновлена при переподключении.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Сессия «$name» продолжает работать на сервере: «Возобновить» откроет её снова (на $seconds с), ваш токен снимает ограничение.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Отключено. Сессия «$name» продолжает работать на сервере и может быть возобновлена (кнопка «Возобновить»).';
  }

  @override
  String get sayConnectionLost => 'Соединение потеряно';

  @override
  String get sayEnded => 'Сессия завершена.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Для соединений без ограничений укажите свой токен в разделе Настройки › Учётная запись VPN-over-DNS и снимите флажок «Анонимный режим».';
  }

  @override
  String sayFailed(String error) {
    return 'Ошибка: $error';
  }

  @override
  String sayJump(String host) {
    return 'Переход через $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Прямое подключение к $host:$port (без DNS-туннеля)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Ключ не найден: $path';
  }

  @override
  String askPassword(String host) {
    return 'Пароль для $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Парольная фраза ключа $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Ключ $path нечитаем: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Ключ $host изменился!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Первое подключение к $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Предъявленный ключ отличается от сохранённого. Возможно, это атака (перехват) или переустановка сервера.';

  @override
  String get hostKeyFirstBody =>
      'Проверьте отпечаток ключа сервера, прежде чем принять его:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Сохранён: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Локальная переадресация 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Сервер отклонил удалённую переадресацию порта $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Удалённая переадресация порта сервера $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Не удалось создать переадресацию $type $listen: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: отказ после $tries попыток. Сессия «$name» продолжает работать на сервере и может быть возобновлена (кнопка «Возобновить»).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: переподключение через $delay с (попытка $n/$total), сессия продолжает работать на сервере и будет возобновлена…';
  }

  @override
  String sayEnding(String name) {
    return 'Завершение сессии «$name» на сервере…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Завершение сессии «$name» на сервере (новое соединение)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Чтобы завершить сессию «$name» на сервере, заново открывается соединение.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Не удалось завершить сессию «$name» на $host ($error): вкладка закрыта, но сессия может продолжать работать на сервере (при следующем подключении к этому хосту она снова появится как отсоединённая).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Переподключение отменено. Сессия «$name» продолжает работать на сервере и может быть возобновлена (кнопка «Возобновить»).';
  }

  @override
  String sayResuming(String name) {
    return 'Возобновление сессии «$name»…';
  }

  @override
  String get errTooManyJumps =>
      'слишком много промежуточных хостов (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'В анонимном режиме каждое соединение обрывается сервером через $seconds с после открытия';
  }

  @override
  String logServiceError(String error) {
    return 'Служба: $error';
  }

  @override
  String logStarting(int n) {
    return 'Запуск: туннелей при запуске: $n';
  }

  @override
  String logCannotStart(String error) {
    return 'Не удалось запустить службу: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Настройки отклонены: $error';
  }

  @override
  String get logDirectOn =>
      'Прямой SSH: новые SSH-соединения идут напрямую к хостам, без DNS-туннеля';

  @override
  String get logDirectOff =>
      'SSH через DNS: новые SSH-соединения идут через DNS-туннель';

  @override
  String get logTransportChanged =>
      'Резолвер или кодирование изменены: сессия открывается заново с новой настройкой';

  @override
  String get errLocalPort => 'не удалось открыть локальный порт';

  @override
  String logProbe(String encoding, String size) {
    return 'Проверка: выбрано $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Открытие DNS-сессии (резолвер $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Анонимная сессия $id открыта: только ssh, $seconds с на соединение';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Сессия $id открыта, разрешённые порты: $ports';
  }

  @override
  String get logClosedForChange =>
      'Сессия закрыта для смены резолвера или кодирования: повторное открытие';

  @override
  String logSessionFailed(String reason) {
    return 'Сбой сессии: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Сессия закрыта: $reason';
  }

  @override
  String get logAnonEnded =>
      'Анонимная сессия завершена: достигнута максимальная длительность. Укажите свой токен в разделе Настройки › Учётная запись VPN-over-DNS, чтобы сессии были без ограничений.';

  @override
  String get notifAnonEndedTitle => 'Анонимная сессия завершена';

  @override
  String get notifAnonEndedBody =>
      'Достигнута максимальная длительность анонимной сессии. С вашим токеном (Настройки › Учётная запись VPN-over-DNS) сессии не ограничены.';

  @override
  String get notifDnsFailed => 'Не удалось подключиться по DNS';

  @override
  String get notifDnsClosed => 'DNS-сессия закрыта';

  @override
  String get logReconnecting => 'Автоматическое переподключение…';

  @override
  String logServerMessage(String text) {
    return 'Сообщение сервера: $text';
  }

  @override
  String get notifServerMessage => 'Сообщение сервера VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Туннель «$name» прослушивает $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Не удалось начать прослушивание $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Туннель недоступен';

  @override
  String logStream(int stream, String target) {
    return 'Поток $stream подключён к $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Сервер отклонил соединение с $target: $reason';
  }

  @override
  String get notifRefused => 'Соединение отклонено';

  @override
  String logServiceStopped(String error) {
    return 'Служба остановлена: $error';
  }

  @override
  String keyExists(String path) {
    return '$path уже существует: оставлен без изменений (не перезаписан)';
  }

  @override
  String keygenFailed(String error) {
    return 'Ошибка ssh-keygen: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Ключ создан: $path';
  }

  @override
  String logTray(String error) {
    return 'Значок в строке меню недоступен: $error';
  }

  @override
  String get trayConnectedAnon => '● Подключено · анонимно';

  @override
  String trayConnectedSession(String id) {
    return '● Подключено · сессия $id';
  }

  @override
  String get trayConnecting => '◌ Подключение…';

  @override
  String get trayIdle => '○ Ожидание';

  @override
  String trayQuota(String used, String limit) {
    return 'Трафик за месяц: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Нет туннелей';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Открыть окно';

  @override
  String get trayQuit => 'Выйти из VPN-over-DNS';

  @override
  String get storeWindows => 'Диспетчер учётных данных';

  @override
  String get storeMac => 'Связка ключей';

  @override
  String get storeOther => 'системная связка ключей';

  @override
  String get persistToolsAuto => 'tmux, screen или zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
