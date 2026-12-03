// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get tabTerminal => 'Термінал';

  @override
  String get tabHosts => 'SSH-хости';

  @override
  String get tabTunnels => 'Тунелі';

  @override
  String get tabSettings => 'Налаштування';

  @override
  String get tabLog => 'Журнал';

  @override
  String get quotaReached => 'квоту на місяць вичерпано';

  @override
  String get cancel => 'Скасувати';

  @override
  String get save => 'Зберегти';

  @override
  String get delete => 'Видалити';

  @override
  String get edit => 'Змінити';

  @override
  String get paste => 'Вставити';

  @override
  String get copy => 'Копіювати';

  @override
  String get close => 'Закрити';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Прийняти';

  @override
  String get refuse => 'Відхилити';

  @override
  String get replaceKey => 'Замінити ключ';

  @override
  String get none => 'Немає';

  @override
  String get requiredField => 'Обов’язково';

  @override
  String get portRange => 'Порт від 1 до 65535';

  @override
  String get add => '+ Додати';

  @override
  String get forget => 'Забути';

  @override
  String get port => 'Порт';

  @override
  String get legendDown => 'отримання';

  @override
  String get legendUp => 'надсилання';

  @override
  String get stateConnected => 'Підключено';

  @override
  String stateAnonPerConn(int seconds) {
    return 'анонімно · $seconds с на з’єднання';
  }

  @override
  String stateAnonCut(String time) {
    return 'анонімно · роз’єднання через $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'сесія $id · $duration';
  }

  @override
  String get stateConnecting => 'Підключення…';

  @override
  String get stateProbing => 'перевірка резолвера';

  @override
  String get stateDirect => 'Прямий SSH';

  @override
  String get stateDirectSub => 'без DNS-тунелю · маршрутизована мережа';

  @override
  String get stateIdle => 'Очікування';

  @override
  String get stateIdleSub => 'сесія відкриється під час першого з’єднання';

  @override
  String get connect => 'Підключити';

  @override
  String get disconnect => 'Відключити';

  @override
  String get directTipIdle =>
      'Якщо мережа маршрутизується в Інтернет: нові SSH-термінали підключаються до хостів напряму, оминаючи DNS (значно швидше). Тунелі на вкладці «Тунелі» завжди йдуть через DNS.';

  @override
  String get directTipBusy =>
      'Спершу відключіть DNS-сесію, щоб перейти на прямий SSH';

  @override
  String get directLabel => 'Прямий SSH, без DNS (маршрутизована мережа)';

  @override
  String get windowMinute => 'Остання хвилина';

  @override
  String get windowHour => 'Остання година';

  @override
  String get windowDay => 'Остання доба';

  @override
  String get windowAll => 'З моменту запуску';

  @override
  String get metricRtt => 'Затримка';

  @override
  String get metricLoss => 'Втрати';

  @override
  String get metricQps => 'Запитів/с';

  @override
  String get metricInFlight => 'У дорозі';

  @override
  String get metricEncoding => 'Кодування';

  @override
  String get metricResolver => 'Резолвер';

  @override
  String get systemLower => 'система';

  @override
  String tunnelsSummary(int listening, String connections) {
    return 'прослуховується: $listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n з’єднання',
      many: '$n з’єднань',
      few: '$n з’єднання',
      one: '$n з’єднання',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Немає тунелів, що прослуховуються';

  @override
  String get listeningLower => 'прослуховується';

  @override
  String get quotaMonth => 'Трафік за місяць';

  @override
  String get quotaNote =>
      'отримання + надсилання в тунелі · обнуляється 1-го числа місяця';

  @override
  String get gaugeUnit => 'КБІТ/С · ОТРИМАННЯ';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Швидкість: $down кбіт/с на отримання, $up кбіт/с на надсилання';
  }

  @override
  String peakRate(String rate) {
    return 'пік $rate кбіт/с';
  }

  @override
  String get appStopped => 'застосунок зупинено';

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
    return '$h год $m хв';
  }

  @override
  String durM(int m) {
    return '$m хв';
  }

  @override
  String durS(int s) {
    return '$s с';
  }

  @override
  String get encTitle => 'Кодування DNS-відповідей';

  @override
  String get encIntro =>
      'Дані, що надходять від сервера, передаються в DNS-відповідях. Кодування визначає їхній вигляд. Під час кожного підключення застосунок пробує варіанти від найефективнішого до найменш вибагливого й залишає перший, який ваш резолвер пропускає без спотворень.';

  @override
  String get encRowRaw => 'сирі байти: найшвидший';

  @override
  String get encRowB64 => 'base64, якщо резолвер псує недруковані байти';

  @override
  String get encRowAaaa => 'адреси IPv6, якщо TXT-відповіді фільтруються';

  @override
  String get encRowA => 'адреси IPv4: проходить усюди, найповільніший';

  @override
  String get encType => 'Тип';

  @override
  String get encThroughputHead => 'Швидкість. ';

  @override
  String get encThroughputBody =>
      'У стовпцях указано обсяг корисних даних в одній відповіді. Швидкість завантаження приблизно пропорційна йому: за однакової кількості запитів txt-raw приблизно в 4,5 раза швидший за a. Швидкість у зворотному напрямку (128 байт на запит) від кодування не залежить.';

  @override
  String get enc1232Head => '1232 або 512. ';

  @override
  String get enc1232Body =>
      'Розмір відповіді, який пропускає шлях до вас: 1232 байти з EDNS, інакше 512 (швидкість приблизно втричі нижча).';

  @override
  String get encForceHead => 'Примусовий вибір кодування ';

  @override
  String get encForceBody =>
      '(Налаштування › Додатково) потрібен, лише якщо «auto» обирає невдало. Надто амбітне для резолвера кодування призводить до втрат або до повної відсутності з’єднання.';

  @override
  String get encNoSession =>
      'Сесію не відкрито: кодування буде вибрано під час наступного підключення.';

  @override
  String get welcome => 'Ласкаво просимо до VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Ваші TCP-з’єднання йдуть через DNS там, де все інше заблоковано.';

  @override
  String get cardAccount => 'З моїм обліковим записом';

  @override
  String get cardAccountText =>
      'Усі дозволені порти, без обмеження за часом. Створіть токен на порталі й вставте його сюди.';

  @override
  String get cardAnon => 'Анонімна проба';

  @override
  String get cardAnonText =>
      'Без облікового запису: лише ssh (порт 22), сесія обривається через 2 хвилини.';

  @override
  String get apiToken => 'Токен API';

  @override
  String get noTokenYet =>
      'Ще немає токена? Увійдіть на портал https://www.vpnoverdns.com через Google.';

  @override
  String get openPortal => 'Увійти або створити обліковий запис';

  @override
  String get tokenRefusedTitle => 'Токен відхилено';

  @override
  String get tokenRefused =>
      'Цей токен більше не дійсний: його видалено, або видалено ваш обліковий запис. Створіть новий токен на порталі та збережіть його в розділі Налаштування › Обліковий запис VPN-over-DNS або перейдіть в анонімний режим.';

  @override
  String get anonInfo =>
      'Анонімна проба відкриває 2-хвилинну сесію на порт 22 обраної вами машини. Безкоштовний обліковий запис знімає ці обмеження.';

  @override
  String get pathTest => 'Перевірка DNS-шляху';

  @override
  String get inProgress => 'виконується…';

  @override
  String testResult(String resolver, int ms) {
    return 'резолвер $resolver · $ms мс';
  }

  @override
  String get noAnswer => 'немає відповіді';

  @override
  String get testingText =>
      'Кілька запитів до сервера VPN-over-DNS через ваш резолвер…';

  @override
  String get testOkText => 'Сервер відповідає через ваш резолвер.';

  @override
  String get testFailText =>
      'Ваш резолвер не передає запити тунелю: оберіть інший у налаштуваннях.';

  @override
  String get continueButton => 'Продовжити';

  @override
  String get tokenInvalid =>
      'Недійсний токен: він починається з vod3_ і видається порталом';

  @override
  String get permanentTunnels => 'Постійні тунелі';

  @override
  String get tunnelsIntro =>
      'Тунелі «під час запуску» починають прослуховування одразу після запуску застосунку. DNS-сесія відкривається лише під час першого локального з’єднання й закривається через кілька хвилин без з’єднань.';

  @override
  String get newTunnelButton => '+ Новий тунель';

  @override
  String get noTunnelExample =>
      'Тунелів немає. Приклад: локальний порт 2222 на mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: ваш обліковий запис дозволяє лише порти $ports (порт $port буде відхилено). Порти налаштовуються на порталі.';
  }

  @override
  String get colName => 'Назва';

  @override
  String get colLocal => 'Локальна адреса';

  @override
  String get colDest => 'Призначення';

  @override
  String get colAuto => 'Під час запуску';

  @override
  String get colState => 'Стан';

  @override
  String get colTraffic => 'Трафік';

  @override
  String get stoppedLower => 'зупинено';

  @override
  String get portBusy => 'локальний порт зайнятий';

  @override
  String get errorLower => 'помилка';

  @override
  String cutSuffix(String time) {
    return ' · роз’єднання через $time';
  }

  @override
  String get deleteTunnelTitle => 'Видалити тунель?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» більше не прослуховуватиметься.';
  }

  @override
  String get newTunnelTitle => 'Новий тунель';

  @override
  String get editTunnelTitle => 'Змінити тунель';

  @override
  String get tunnelNameHint => 'Домашній SSH';

  @override
  String get bindAddress => 'Адреса прослуховування';

  @override
  String get localPort => 'Локальний порт';

  @override
  String get bindHelp =>
      '127.0.0.1: лише цей комп’ютер; 0.0.0.0: уся локальна мережа.';

  @override
  String get destination => 'Призначення (ім’я або адреса)';

  @override
  String get listenAtStart => 'Прослуховувати під час запуску застосунку';

  @override
  String get nameDestRequired => 'Назва й призначення обов’язкові';

  @override
  String get portsBetween => 'Порти від 1 до 65535';

  @override
  String get copyForSupport => 'Копіювати для підтримки';

  @override
  String get logCopied => 'Журнал скопійовано';

  @override
  String get searchLabel => 'Пошук';

  @override
  String get searchHint => 'назва, адреса…';

  @override
  String get unnamed => '(без назви)';

  @override
  String get unsavedChanges => 'Незбережені зміни';

  @override
  String get duplicateTip => 'Дублювати хост (назва з #1, #2…)';

  @override
  String get deleteHostTip => 'Видалити хост';

  @override
  String get newHostButton => '+ Новий хост';

  @override
  String importTip(String path) {
    return 'Імпортує хости з $path';
  }

  @override
  String importButton(String path) {
    return 'Імпортувати $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Додайте хост або імпортуйте $path.';
  }

  @override
  String get hostBase => 'Хост';

  @override
  String get deleteHostTitle => 'Видалити хост?';

  @override
  String deleteHostBody(String name) {
    return '«$name» і його збережені секрети буде видалено.';
  }

  @override
  String importNotFound(String path) {
    return '$path не знайдено';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Імпортовано $n хоста із $path',
      many: 'Імпортовано $n хостів із $path',
      few: 'Імпортовано $n хости із $path',
      one: 'Імпортовано $n хост із $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Ні';

  @override
  String get persistAuto => 'Авто (tmux, інакше screen, інакше zellij)';

  @override
  String get persistTitle => 'Постійна сесія на сервері';

  @override
  String get sessionName => 'Назва сесії';

  @override
  String get persistHelpOff =>
      'З постійною сесією ваші програми продовжують працювати на сервері, коли з’єднання втрачено, а сесію можна відновити: застосунок перепідключається сам, і ви повертаєтеся до свого екрана.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Кожен термінал до цього хоста має власну сесію на сервері: «$name-1», «$name-2»… (перший вільний номер), яка створюється, якщо її немає (команда під час запуску виконується лише при створенні). У разі втрати з’єднання: автоматичне перепідключення, до 8 спроб протягом 4 хвилин. Закритий термінал залишає свою сесію на сервері: наступний термінал знайде її. $autoNoteЩоб вийти, не закриваючи сесію, від’єднайте її (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Авто бере перший встановлений на сервері інструмент; якщо жодного немає, звичайну оболонку.';

  @override
  String fillIn(String fields) {
    return 'Заповніть: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Заповніть (збережені налаштування): $fields';
  }

  @override
  String get openSavedTip =>
      'Відкриває термінал зі збереженими налаштуваннями; ваші зміни залишаються у формі';

  @override
  String get openWithoutSave => 'Відкрити термінал без збереження';

  @override
  String get openTerminal => 'Відкрити термінал';

  @override
  String get newHostTitle => 'Новий хост';

  @override
  String get unsavedBanner => '● Незбережені зміни';

  @override
  String get cancelChangesTip =>
      'Скасувати зміни: форма повернеться до збережених налаштувань';

  @override
  String fillBeforeSave(String fields) {
    return 'Заповніть перед збереженням: $fields';
  }

  @override
  String get displayName => 'Відображувана назва';

  @override
  String get hostField => 'Хост (ім’я або адреса IPv4 / IPv6)';

  @override
  String get userField => 'Користувач';

  @override
  String get authTitle => 'Автентифікація';

  @override
  String get authInherit => 'За замовчуванням';

  @override
  String get authKey => 'Ключ SSH';

  @override
  String get authPassword => 'Пароль';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Ключі з $dir';
  }

  @override
  String get privateKey => 'Закритий ключ';

  @override
  String passphraseLabel(String store) {
    return 'Парольна фраза (зберігається у сховищі «$store»; порожньо: запитується, якщо вона є в ключа)';
  }

  @override
  String passwordLabel(String store) {
    return 'Пароль (зберігається у сховищі «$store»; порожньо: запитується під час кожного підключення)';
  }

  @override
  String get noPublicKey => 'поруч немає відкритого ключа (.pub)';

  @override
  String get copyPublicKey => 'Копіювати відкритий ключ';

  @override
  String get publicKeyCopied => 'Відкритий ключ скопійовано';

  @override
  String get generateKey => 'Створити новий ключ';

  @override
  String inheritText(String value) {
    return 'Автентифікація за замовчуванням, задана в налаштуваннях: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'ключ $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'стандартні ключі з $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Пробує $path, потім id_ecdsa та id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Відбиток сервера:';

  @override
  String get fingerprintNone => 'зберігається під час першого підключення';

  @override
  String fingerprintSeen(String date) {
    return '· помічено $date';
  }

  @override
  String get forwardsTitle =>
      'Переспрямування цього хоста (всередині SSH-сесії)';

  @override
  String get forwardsNone =>
      'Немає. Локальне (-L): порт цього комп’ютера на адресу, видиму з сервера; віддалене (-R): порт сервера на цей комп’ютер.';

  @override
  String get startupCommand => 'Команда під час запуску';

  @override
  String get jumpHost => 'Проміжний хост (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (секунди, 0: вимкнено)';

  @override
  String get themeAndFont => 'Тема й шрифт терміналу';

  @override
  String get themeNight => 'Нічна';

  @override
  String get themeLight => 'Світла';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size пт';
  }

  @override
  String get fwdLocal => 'Локальне -L';

  @override
  String get fwdRemote => 'Віддалене -R';

  @override
  String get portHint => 'порт';

  @override
  String get destHostHint => 'хост призначення';

  @override
  String get hostOnlyProblem => 'Лише хост: порт вводиться в полі праворуч';

  @override
  String get removeForward => 'Видалити переспрямування';

  @override
  String get missName => 'відображувана назва';

  @override
  String get missHost => 'хост';

  @override
  String get missPort => 'дійсний порт';

  @override
  String get missUser => 'користувач';

  @override
  String get missKey => 'закритий ключ';

  @override
  String get missForwards =>
      'переспрямування (порти від 1 до 65535, хост призначення)';

  @override
  String get cardAccountTitle => 'Обліковий запис VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Токен API (створений на порталі)';

  @override
  String get saveToken => 'Зберегти токен';

  @override
  String allowedPorts(String ports) {
    return 'Дозволені порти: $ports';
  }

  @override
  String get anonymousMode => 'Анонімний режим (лише ssh, сесії по 2 хвилини)';

  @override
  String get tokenRemoved => 'Токен видалено';

  @override
  String tokenSaved(String store) {
    return 'Токен збережено у сховищі «$store»';
  }

  @override
  String get cardResolver => 'DNS-резолвер';

  @override
  String get resolverNote => 'Найбільше на швидкість впливає резолвер.';

  @override
  String get measuring => 'Вимірювання…';

  @override
  String get measureAll => 'Виміряти все';

  @override
  String get enterResolverIp =>
      'Введіть IP-адресу резолвера та натисніть Enter';

  @override
  String get invalidIp => 'Недійсна IP-адреса';

  @override
  String resolverUsed(String ip) {
    return 'Використовується резолвер $ip';
  }

  @override
  String resolverSystem(String addr) {
    return 'Системний ($addr)';
  }

  @override
  String get notFoundLower => 'не знайдено';

  @override
  String get resolverCustom => 'Власний';

  @override
  String get customHint => 'IP-адреса резолвера, потім Enter';

  @override
  String get fasterResolver => 'Швидший резолвер';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best відповідає в середньому за $ms мс.\nВикористовуваний вами $current $status.\n\nПісля зміни поточну сесію буде відкрито знову.';
  }

  @override
  String get notMeasured => 'не вимірювався';

  @override
  String answersIn(int ms) {
    return 'відповідає за $ms мс';
  }

  @override
  String get answersBadly => 'відповідає некоректно';

  @override
  String staySame(String name) {
    return 'Залишитися на $name';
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
  String get noReplyFilter => 'немає відповіді (тунель фільтрується?)';

  @override
  String lossSuffix(int loss) {
    return ' · втрачено $loss %';
  }

  @override
  String get cardSshAuth => 'Автентифікація SSH за замовчуванням';

  @override
  String get sshAuthNote =>
      'Використовується хостами з варіантом «За замовчуванням» (вибір для нових хостів).';

  @override
  String get cardApplication => 'Застосунок';

  @override
  String get launchAtLogin =>
      'Запускати під час входу в систему (вікно приховане, тунелі прослуховуються)';

  @override
  String get stayMenuBar => 'Залишатися в рядку меню після закриття вікна';

  @override
  String get stayTray => 'Залишатися в області сповіщень після закриття вікна';

  @override
  String get autoReconnect =>
      'Автоматично перепідключатися, якщо сесія обірвалася під час з’єднання';

  @override
  String get notifyOnDrop => 'Сповіщати, коли тунель або сесія обривається';

  @override
  String get cardAdvanced => 'Додатково';

  @override
  String get parallel => 'Паралельно';

  @override
  String get maxRate => 'Макс. запитів/с';

  @override
  String get closeAfter => 'Закривати сесію через (хв без з’єднань)';

  @override
  String get verboseLog => 'Докладний журнал';

  @override
  String get advancedNote =>
      'Понад 400 запитів на секунду публічні резолвери обмежують адресу сервера. Кодування застосовується одразу (сесія відкривається знову); решта налаштувань — з наступної сесії.';

  @override
  String get resolverSystemName => 'Системний';

  @override
  String get copiedClipboard => 'Скопійовано в буфер обміну';

  @override
  String get resume => 'Відновити';

  @override
  String get reconnectPersistTip => 'Перепідключитися й повернутися до сесії';

  @override
  String get reconnectTip => 'Перепідключитися';

  @override
  String detachedTitle(String name) {
    return 'Сесію «$name» від’єднано';
  }

  @override
  String detachedBody(String host) {
    return 'Вона продовжує працювати на $host, і її можна відновити з того місця, де ви зупинилися.';
  }

  @override
  String get resumeSession => 'Відновити сесію';

  @override
  String get statusConnectingDirect => 'пряме підключення…';

  @override
  String get statusConnectingDns => 'підключення через DNS-тунель…';

  @override
  String get statusViaDirect => 'прямий SSH, без DNS';

  @override
  String get statusViaDns => 'через DNS-тунель';

  @override
  String statusFingerprint(String via) {
    return '$via · відбиток перевірено';
  }

  @override
  String statusPersistent(String name) {
    return 'постійна сесія «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'анонімне з’єднання буде перервано через $time';
  }

  @override
  String get statusEnded => 'сесію завершено';

  @override
  String statusDetached(String name) {
    return 'сесію «$name» від’єднано';
  }

  @override
  String get statusOnServer => 'вона продовжує працювати на сервері';

  @override
  String get statusFailed => 'не вдалося підключитися';

  @override
  String get closeSshTip => 'Закрити SSH-сесію';

  @override
  String endSessionTitle(String name) {
    return 'Завершити сесію «$name»?';
  }

  @override
  String endSessionBody(String host) {
    return 'Програми, що працюють у цій сесії на $host, буде зупинено.';
  }

  @override
  String get endSessionNotConnected =>
      'Вкладку не підключено: для цього буде знову відкрито з’єднання (запитуються пароль або парольна фраза, якщо їх не збережено). Якщо не вийде, вкладку все одно буде закрито, а сесія може залишитися на сервері.';

  @override
  String get endButton => 'Завершити';

  @override
  String get detachButton => 'Від’єднати';

  @override
  String get detachTip =>
      'Вкладка залишається; сесія продовжує працювати на сервері й може бути відновлена';

  @override
  String endTip(String name) {
    return 'Зупиняє сесію «$name» на сервері й закриває вкладку';
  }

  @override
  String get allTerminals => 'Усі термінали';

  @override
  String newTerminalTo(String host) {
    return 'Новий термінал до $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Заповніть у SSH-хостах: $fields';
  }

  @override
  String get newTerminal => 'Новий термінал';

  @override
  String hostIncomplete(String host) {
    return '$host (заповнити)';
  }

  @override
  String get noHostMenu => 'Немає хостів: додайте їх на вкладці «SSH-хости»';

  @override
  String get noSession => 'Немає відкритих SSH-сесій';

  @override
  String get chooseHostDirect =>
      'Оберіть хост: пряме SSH-підключення, без DNS-тунелю.';

  @override
  String get chooseHostDns => 'Оберіть хост: підключення йде через DNS-тунель.';

  @override
  String get manageHosts => 'Керування хостами';

  @override
  String get prevTerminals => 'Попередні термінали';

  @override
  String get nextTerminals => 'Наступні термінали';

  @override
  String get toAdd => 'заповнити';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Сесію «$name» від’єднано: вона продовжує працювати на $host і може бути відновлена (кнопка «Відновити»).';
  }

  @override
  String sayDetached(String name) {
    return 'Сесію «$name» від’єднано: вона продовжує працювати на сервері й може бути відновлена (кнопка «Відновити»).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Підключення до $host:$port через DNS-тунель…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH-сесію встановлено за $seconds с';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Постійна сесія «$name» ($tool): якщо з’єднання втрачено, вона продовжує працювати на сервері й буде відновлена під час перепідключення.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Сесія «$name» продовжує працювати на сервері: «Відновити» відкриє її знову (на $seconds с), ваш токен знімає обмеження.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Відключено. Сесія «$name» продовжує працювати на сервері й може бути відновлена (кнопка «Відновити»).';
  }

  @override
  String get sayConnectionLost => 'З’єднання втрачено';

  @override
  String get sayEnded => 'Сесію завершено.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Для з’єднань без обмежень вкажіть свій токен у розділі Налаштування › Обліковий запис VPN-over-DNS і зніміть позначку «Анонімний режим».';
  }

  @override
  String sayFailed(String error) {
    return 'Помилка: $error';
  }

  @override
  String sayJump(String host) {
    return 'Перехід через $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Пряме підключення до $host:$port (без DNS-тунелю)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Ключ не знайдено: $path';
  }

  @override
  String askPassword(String host) {
    return 'Пароль для $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Парольна фраза ключа $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Ключ $path нечитабельний: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Ключ $host змінився!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Перше підключення до $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Пред’явлений ключ відрізняється від збереженого. Можливо, це атака (перехоплення) або перевстановлення сервера.';

  @override
  String get hostKeyFirstBody =>
      'Перевірте відбиток ключа сервера, перш ніж його прийняти:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Збережено: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Локальне переспрямування 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Сервер відхилив віддалене переспрямування порту $port';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Віддалене переспрямування порту сервера $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Не вдалося створити переспрямування $type $listen: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: відмова після $tries спроб. Сесія «$name» продовжує працювати на сервері й може бути відновлена (кнопка «Відновити»).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: перепідключення через $delay с (спроба $n/$total), сесія продовжує працювати на сервері й буде відновлена…';
  }

  @override
  String sayEnding(String name) {
    return 'Завершення сесії «$name» на сервері…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Завершення сесії «$name» на сервері (нове з’єднання)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Щоб завершити сесію «$name» на сервері, знову відкривається з’єднання.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Не вдалося завершити сесію «$name» на $host ($error): вкладку закрито, але сесія може продовжувати працювати на сервері (під час наступного підключення до цього хоста вона знову з’явиться як від’єднана).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Перепідключення скасовано. Сесія «$name» продовжує працювати на сервері й може бути відновлена (кнопка «Відновити»).';
  }

  @override
  String sayResuming(String name) {
    return 'Відновлення сесії «$name»…';
  }

  @override
  String get errTooManyJumps => 'забагато проміжних хостів (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'В анонімному режимі кожне з’єднання обривається сервером через $seconds с після відкриття';
  }

  @override
  String logServiceError(String error) {
    return 'Служба: $error';
  }

  @override
  String logStarting(int n) {
    return 'Запуск: тунелів під час запуску: $n';
  }

  @override
  String logCannotStart(String error) {
    return 'Не вдалося запустити службу: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Налаштування відхилено: $error';
  }

  @override
  String get logDirectOn =>
      'Прямий SSH: нові SSH-з’єднання йдуть напряму до хостів, без DNS-тунелю';

  @override
  String get logDirectOff =>
      'SSH через DNS: нові SSH-з’єднання йдуть через DNS-тунель';

  @override
  String get logTransportChanged =>
      'Резолвер або кодування змінено: сесію відкрито знову з новим налаштуванням';

  @override
  String get errLocalPort => 'не вдалося відкрити локальний порт';

  @override
  String logProbe(String encoding, String size) {
    return 'Перевірка: вибрано $encoding $size';
  }

  @override
  String logOpening(String resolver) {
    return 'Відкриття DNS-сесії (резолвер $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Анонімну сесію $id відкрито: лише ssh, $seconds с на з’єднання';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Сесію $id відкрито, дозволені порти: $ports';
  }

  @override
  String get logClosedForChange =>
      'Сесію закрито для зміни резолвера або кодування: повторне відкриття';

  @override
  String logSessionFailed(String reason) {
    return 'Збій сесії: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Сесію закрито: $reason';
  }

  @override
  String get logAnonEnded =>
      'Анонімну сесію завершено: досягнуто максимальної тривалості. Вкажіть свій токен у розділі Налаштування › Обліковий запис VPN-over-DNS, щоб сесії були без обмежень.';

  @override
  String get notifAnonEndedTitle => 'Анонімну сесію завершено';

  @override
  String get notifAnonEndedBody =>
      'Досягнуто максимальної тривалості анонімної сесії. З вашим токеном (Налаштування › Обліковий запис VPN-over-DNS) сесії не обмежені.';

  @override
  String get notifDnsFailed => 'Не вдалося підключитися через DNS';

  @override
  String get notifDnsClosed => 'DNS-сесію закрито';

  @override
  String get logReconnecting => 'Автоматичне перепідключення…';

  @override
  String logServerMessage(String text) {
    return 'Повідомлення сервера: $text';
  }

  @override
  String get notifServerMessage => 'Повідомлення сервера VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Тунель «$name» прослуховує $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Не вдалося почати прослуховування $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Тунель недоступний';

  @override
  String logStream(int stream, String target) {
    return 'Потік $stream підключено до $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Сервер відхилив з’єднання з $target: $reason';
  }

  @override
  String get notifRefused => 'З’єднання відхилено';

  @override
  String logServiceStopped(String error) {
    return 'Службу зупинено: $error';
  }

  @override
  String keyExists(String path) {
    return '$path уже існує: залишено без змін (не перезаписано)';
  }

  @override
  String keygenFailed(String error) {
    return 'Помилка ssh-keygen: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Ключ створено: $path';
  }

  @override
  String logTray(String error) {
    return 'Значок у рядку меню недоступний: $error';
  }

  @override
  String get trayConnectedAnon => '● Підключено · анонімно';

  @override
  String trayConnectedSession(String id) {
    return '● Підключено · сесія $id';
  }

  @override
  String get trayConnecting => '◌ Підключення…';

  @override
  String get trayIdle => '○ Очікування';

  @override
  String trayQuota(String used, String limit) {
    return 'Трафік за місяць: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Немає тунелів';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Відкрити вікно';

  @override
  String get trayQuit => 'Вийти з VPN-over-DNS';

  @override
  String get storeWindows => 'Диспетчер облікових даних';

  @override
  String get storeMac => 'Зв’язка ключів';

  @override
  String get storeOther => 'системна зв’язка ключів';

  @override
  String get persistToolsAuto => 'tmux, screen або zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
