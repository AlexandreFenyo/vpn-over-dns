// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH sunucuları';

  @override
  String get tabTunnels => 'Tüneller';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get tabLog => 'Günlük';

  @override
  String get quotaReached => 'aylık kota doldu';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get delete => 'Sil';

  @override
  String get edit => 'Düzenle';

  @override
  String get paste => 'Yapıştır';

  @override
  String get copy => 'Kopyala';

  @override
  String get close => 'Kapat';

  @override
  String get ok => 'Tamam';

  @override
  String get accept => 'Kabul et';

  @override
  String get refuse => 'Reddet';

  @override
  String get replaceKey => 'Anahtarı değiştir';

  @override
  String get none => 'Yok';

  @override
  String get requiredField => 'Zorunlu';

  @override
  String get portRange => '1 ile 65535 arası port';

  @override
  String get add => '+ Ekle';

  @override
  String get forget => 'Unut';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'alma';

  @override
  String get legendUp => 'gönderme';

  @override
  String get stateConnected => 'Bağlı';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonim · bağlantı başına $seconds sn';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonim · kesinti $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'oturum $id · $duration';
  }

  @override
  String get stateConnecting => 'Bağlanıyor…';

  @override
  String get stateProbing => 'çözümleyici yoklanıyor';

  @override
  String get stateDirect => 'Doğrudan SSH';

  @override
  String get stateDirectSub => 'DNS tüneli yok · yönlendirilmiş ağ';

  @override
  String get stateIdle => 'Beklemede';

  @override
  String get stateIdleSub => 'oturum ilk bağlantıda açılır';

  @override
  String get connect => 'Bağlan';

  @override
  String get disconnect => 'Bağlantıyı kes';

  @override
  String get directTipIdle =>
      'Ağ İnternet’e yönlendirildiğinde: yeni SSH terminalleri sunuculara DNS üzerinden geçmeden doğrudan bağlanır (çok daha hızlı). Tüneller sekmesindeki tüneller her zaman DNS üzerinden geçer.';

  @override
  String get directTipBusy =>
      'Doğrudan SSH’ye geçmek için önce DNS oturumunun bağlantısını kesin';

  @override
  String get directLabel => 'Doğrudan SSH, DNS olmadan (yönlendirilmiş ağ)';

  @override
  String get windowMinute => 'Son dakika';

  @override
  String get windowHour => 'Son saat';

  @override
  String get windowDay => 'Son gün';

  @override
  String get windowAll => 'Başlatmadan beri';

  @override
  String get metricRtt => 'Gidiş-dönüş';

  @override
  String get metricLoss => 'Kayıplar';

  @override
  String get metricQps => 'İstek/sn';

  @override
  String get metricInFlight => 'Yolda';

  @override
  String get metricEncoding => 'Kodlama';

  @override
  String get metricResolver => 'Çözümleyici';

  @override
  String get systemLower => 'sistem';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening dinliyor · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bağlantı',
      one: '$n bağlantı',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Dinleyen tünel yok';

  @override
  String get listeningLower => 'dinliyor';

  @override
  String get quotaMonth => 'Bu ayın trafiği';

  @override
  String get quotaNote => 'tünelde alma + gönderme · ayın 1’inde sıfırlanır';

  @override
  String get gaugeUnit => 'KBIT/S · ALMA';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Hız: $down kbit/s alma, $up kbit/s gönderme';
  }

  @override
  String peakRate(String rate) {
    return 'tepe $rate kbit/s';
  }

  @override
  String get appStopped => 'uygulama durdurulmuştu';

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
    return '$h sa $m dk';
  }

  @override
  String durM(int m) {
    return '$m dk';
  }

  @override
  String durS(int s) {
    return '$s sn';
  }

  @override
  String get encTitle => 'DNS yanıtlarının kodlaması';

  @override
  String get encIntro =>
      'Sunucudan gelen veriler DNS yanıtlarında taşınır. Kodlama bunların hangi biçimde olacağını belirler. Uygulama her bağlantıda en verimliden en toleranslıya doğru dener ve çözümleyicinizin bozmadan ilettiği ilkini seçer.';

  @override
  String get encRowRaw => 'ham baytlar: en hızlısı';

  @override
  String get encRowB64 =>
      'base64, çözümleyici yazdırılamayan baytları bozuyorsa';

  @override
  String get encRowAaaa => 'IPv6 adresleri, TXT yanıtları filtreleniyorsa';

  @override
  String get encRowA => 'IPv4 adresleri: her yerde çalışır, en yavaşı';

  @override
  String get encType => 'Tür';

  @override
  String get encThroughputHead => 'Aktarım hızı. ';

  @override
  String get encThroughputBody =>
      'Sütunlar yanıt başına yararlı veriyi gösterir. İndirme hızı bunlarla yaklaşık orantılıdır: istek sayısı aynıyken txt-raw, a’dan yaklaşık 4,5 kat hızlıdır. Yükleme yönü (istek başına 128 bayt) kodlamaya bağlı değildir.';

  @override
  String get enc1232Head => '1232 veya 512. ';

  @override
  String get enc1232Body =>
      'Size kadar olan yolun geçirdiği yanıt boyutu: EDNS ile 1232 bayt, yoksa 512 (yaklaşık üç kat daha düşük hız).';

  @override
  String get encForceHead => 'Bir kodlamayı zorlamak ';

  @override
  String get encForceBody =>
      '(Ayarlar › Gelişmiş) yalnızca «auto» kötü seçim yapıyorsa yararlıdır. Çözümleyici için fazla iddialı bir kodlama kayıplara ya da hiç bağlantı kurulamamasına yol açar.';

  @override
  String get encNoSession =>
      'Açık oturum yok: kodlama bir sonraki bağlantıda seçilecek.';

  @override
  String get welcome => 'VPN-over-DNS’e hoş geldiniz';

  @override
  String get welcomeSub =>
      'TCP bağlantılarınız, geri kalan her şeyin engellendiği yerde DNS üzerinden geçer.';

  @override
  String get cardAccount => 'Hesabımla';

  @override
  String get cardAccountText =>
      'İzin verilen tüm portlarınız, süre sınırı olmadan. Portalda bir belirteç oluşturun, sonra buraya yapıştırın.';

  @override
  String get cardAnon => 'Anonim deneme';

  @override
  String get cardAnonText =>
      'Hesapsız: yalnızca ssh (port 22), oturum 2 dakika sonra kesilir.';

  @override
  String get apiToken => 'API belirteci';

  @override
  String get noTokenYet =>
      'Henüz belirteciniz yok mu? Portala https://www.vpnoverdns.com adresinden Google ile giriş yapın.';

  @override
  String get openPortal => 'Giriş yap veya hesap oluştur';

  @override
  String get tokenRefusedTitle => 'Belirteç reddedildi';

  @override
  String get tokenRefused =>
      'Bu belirteç artık geçerli değil: silinmiş veya hesabınız silinmiş. Portalda yeni bir belirteç oluşturup Ayarlar › VPN-over-DNS hesabı bölümüne kaydedin ya da anonim moda geçin.';

  @override
  String get anonInfo =>
      'Anonim deneme, seçtiğiniz makinenin 22. portuna 2 dakikalık bir oturum açar. Ücretsiz bir hesap bu sınırları kaldırır.';

  @override
  String get pathTest => 'DNS yolu testi';

  @override
  String get inProgress => 'sürüyor…';

  @override
  String testResult(String resolver, int ms) {
    return 'çözümleyici $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'yanıt yok';

  @override
  String get testingText =>
      'Çözümleyiciniz üzerinden VPN-over-DNS sunucusuna birkaç istek…';

  @override
  String get testOkText => 'Sunucu, çözümleyiciniz üzerinden yanıt veriyor.';

  @override
  String get testFailText =>
      'Çözümleyiciniz tünel isteklerini iletmiyor: ayarlardan başka bir tane seçin.';

  @override
  String get continueButton => 'Devam';

  @override
  String get tokenInvalid =>
      'Geçersiz belirteç: vod3_ ile başlar ve portaldan gelir';

  @override
  String get permanentTunnels => 'Kalıcı tüneller';

  @override
  String get tunnelsIntro =>
      '«Başlangıçta» olan tüneller uygulama açılır açılmaz dinlemeye başlar. DNS oturumu yalnızca ilk yerel bağlantıda açılır, birkaç dakika bağlantı olmazsa kapatılır.';

  @override
  String get newTunnelButton => '+ Yeni tünel';

  @override
  String get noTunnelExample =>
      'Tünel yok. Örnek: yerel port 2222, mon-serveur.example.com:22 hedefine.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: hesabınız yalnızca $ports portlarına izin veriyor ($port portu reddedilecek). Portlar portaldan ayarlanır.';
  }

  @override
  String get colName => 'Ad';

  @override
  String get colLocal => 'Yerel dinleme';

  @override
  String get colDest => 'Hedef';

  @override
  String get colAuto => 'Başlangıçta';

  @override
  String get colState => 'Durum';

  @override
  String get colTraffic => 'Trafik';

  @override
  String get stoppedLower => 'durdu';

  @override
  String get portBusy => 'yerel port meşgul';

  @override
  String get errorLower => 'hata';

  @override
  String cutSuffix(String time) {
    return ' · kesinti $time';
  }

  @override
  String get deleteTunnelTitle => 'Tünel silinsin mi?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» artık dinlemeyecek.';
  }

  @override
  String get newTunnelTitle => 'Yeni tünel';

  @override
  String get editTunnelTitle => 'Tüneli düzenle';

  @override
  String get tunnelNameHint => 'Evdeki SSH';

  @override
  String get bindAddress => 'Dinleme adresi';

  @override
  String get localPort => 'Yerel port';

  @override
  String get bindHelp =>
      '127.0.0.1: yalnızca bu makine; 0.0.0.0: tüm yerel ağ.';

  @override
  String get destination => 'Hedef (ad veya adres)';

  @override
  String get listenAtStart => 'Uygulama başlayınca dinle';

  @override
  String get nameDestRequired => 'Ad ve hedef zorunlu';

  @override
  String get portsBetween => 'Portlar 1 ile 65535 arasında';

  @override
  String get copyForSupport => 'Destek için kopyala';

  @override
  String get logCopied => 'Günlük kopyalandı';

  @override
  String get searchLabel => 'Ara';

  @override
  String get searchHint => 'ad, adres…';

  @override
  String get unnamed => '(adsız)';

  @override
  String get unsavedChanges => 'Kaydedilmemiş değişiklikler';

  @override
  String get duplicateTip => 'Sunucuyu çoğalt (ad, ardından #1, #2…)';

  @override
  String get deleteHostTip => 'Sunucuyu sil';

  @override
  String get newHostButton => '+ Yeni sunucu';

  @override
  String importTip(String path) {
    return '$path dosyasındaki sunucuları içe aktarır';
  }

  @override
  String importButton(String path) {
    return '$path dosyasını içe aktar';
  }

  @override
  String emptyHosts(String path) {
    return 'Bir sunucu ekleyin ya da $path dosyanızı içe aktarın.';
  }

  @override
  String get hostBase => 'Sunucu';

  @override
  String get deleteHostTitle => 'Sunucu silinsin mi?';

  @override
  String deleteHostBody(String name) {
    return '«$name» ve kayıtlı sırları silinecek.';
  }

  @override
  String importNotFound(String path) {
    return '$path bulunamadı';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sunucu $path dosyasından içe aktarıldı',
      one: '$n sunucu $path dosyasından içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Hayır';

  @override
  String get persistAuto => 'Otomatik (tmux, yoksa screen, yoksa zellij)';

  @override
  String get persistTitle => 'Sunucuda kalıcı oturum';

  @override
  String get sessionName => 'Oturum adı';

  @override
  String get persistHelpOff =>
      'Kalıcı oturumda, bağlantı koptuğunda programlarınız sunucuda çalışmaya devam eder ve oturum sürdürülebilir: uygulama kendiliğinden yeniden bağlanır ve ekranınızı olduğu gibi bulursunuz.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Bu sunucuya açılan her terminalin sunucuda kendi oturumu vardır: «$name-1», «$name-2»… (ilk boş numara), yoksa oluşturulur (başlangıç komutu yalnızca oluşturulurken çalışır). Bağlantı koparsa: otomatik yeniden bağlanma, 4 dakikada en çok 8 deneme. Kapatılan bir terminal oturumunu sunucuda bırakır: sonraki terminal onu bulur. ${autoNote}Oturumu kapatmadan çıkmak için: ayırın (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Otomatik, sunucuda kurulu ilk aracı seçer; hiçbiri yoksa normal bir kabuk kullanılır.';

  @override
  String fillIn(String fields) {
    return 'Doldurulacak: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Doldurulacak (kayıtlı ayarlar): $fields';
  }

  @override
  String get openSavedTip =>
      'Terminali kayıtlı ayarlarla açar; değişiklikleriniz formda kalır';

  @override
  String get openWithoutSave => 'Kaydetmeden terminal aç';

  @override
  String get openTerminal => 'Terminal aç';

  @override
  String get newHostTitle => 'Yeni sunucu';

  @override
  String get unsavedBanner => '● Kaydedilmemiş değişiklikler';

  @override
  String get cancelChangesTip =>
      'Değişiklikleri iptal et: form kayıtlı ayarlara döner';

  @override
  String fillBeforeSave(String fields) {
    return 'Kaydetmeden önce doldurulacak: $fields';
  }

  @override
  String get displayName => 'Görünen ad';

  @override
  String get hostField => 'Sunucu (ad veya IPv4 / IPv6 adresi)';

  @override
  String get userField => 'Kullanıcı';

  @override
  String get authTitle => 'Kimlik doğrulama';

  @override
  String get authInherit => 'Varsayılan';

  @override
  String get authKey => 'SSH anahtarı';

  @override
  String get authPassword => 'Parola';

  @override
  String authDefaultKeysDir(String dir) {
    return '$dir anahtarları';
  }

  @override
  String get privateKey => 'Özel anahtar';

  @override
  String passphraseLabel(String store) {
    return 'Parola ifadesi ($store içinde saklanır; boş: anahtarda varsa sorulur)';
  }

  @override
  String passwordLabel(String store) {
    return 'Parola ($store içinde saklanır; boş: her bağlantıda sorulur)';
  }

  @override
  String get noPublicKey => 'yanında genel anahtar (.pub) yok';

  @override
  String get copyPublicKey => 'Genel anahtarı kopyala';

  @override
  String get publicKeyCopied => 'Genel anahtar kopyalandı';

  @override
  String get generateKey => 'Yeni anahtar oluştur';

  @override
  String inheritText(String value) {
    return 'Varsayılan kimlik doğrulama, Ayarlar’da belirlenen: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return '$path anahtarı';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return '$dir standart anahtarları (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return '$path, sonra id_ecdsa ve id_rsa denenir.';
  }

  @override
  String get fingerprintLabel => 'Sunucu parmak izi:';

  @override
  String get fingerprintNone => 'ilk bağlantıda kaydedilir';

  @override
  String fingerprintSeen(String date) {
    return '· görülme: $date';
  }

  @override
  String get forwardsTitle => 'Bu sunucunun yönlendirmeleri (SSH oturumunda)';

  @override
  String get forwardsNone =>
      'Yok. Yerel (-L): bu makinenin bir portundan sunucunun gördüğü bir adrese; uzak (-R): sunucunun bir portundan bu makineye.';

  @override
  String get startupCommand => 'Başlangıç komutu';

  @override
  String get jumpHost => 'Atlama sunucusu (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (saniye, 0: yok)';

  @override
  String get themeAndFont => 'Terminal teması ve yazı tipi';

  @override
  String get themeNight => 'Gece';

  @override
  String get themeLight => 'Açık';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size punto';
  }

  @override
  String get fwdLocal => 'Yerel -L';

  @override
  String get fwdRemote => 'Uzak -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'hedef sunucu';

  @override
  String get hostOnlyProblem => 'Yalnızca sunucu: port sağdaki alana yazılır';

  @override
  String get removeForward => 'Yönlendirmeyi kaldır';

  @override
  String get missName => 'görünen ad';

  @override
  String get missHost => 'sunucu';

  @override
  String get missPort => 'geçerli bir port';

  @override
  String get missUser => 'kullanıcı';

  @override
  String get missKey => 'özel anahtar';

  @override
  String get missForwards =>
      'yönlendirmeler (1 ile 65535 arası portlar, hedef sunucu)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS hesabı';

  @override
  String get apiTokenCreated => 'API belirteci (portalda oluşturulur)';

  @override
  String get saveToken => 'Belirteci kaydet';

  @override
  String allowedPorts(String ports) {
    return 'İzin verilen portlar: $ports';
  }

  @override
  String get anonymousMode =>
      'Anonim mod (yalnızca ssh, 2 dakikalık oturumlar)';

  @override
  String get tokenRemoved => 'Belirteç silindi';

  @override
  String tokenSaved(String store) {
    return 'Belirteç $store içine kaydedildi';
  }

  @override
  String get cardResolver => 'DNS çözümleyici';

  @override
  String get resolverNote => 'Hızı en çok etkileyen çözümleyicidir.';

  @override
  String get measuring => 'Ölçülüyor…';

  @override
  String get measureAll => 'Hepsini ölç';

  @override
  String get enterResolverIp =>
      'Çözümleyicinin IP adresini yazıp Enter’a basın';

  @override
  String get invalidIp => 'Geçersiz IP adresi';

  @override
  String resolverUsed(String ip) {
    return '$ip çözümleyicisi kullanılıyor';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistem ($addr)';
  }

  @override
  String get notFoundLower => 'bulunamadı';

  @override
  String get resolverCustom => 'Özel';

  @override
  String get customHint => 'çözümleyicinin IP adresi, sonra Enter';

  @override
  String get fasterResolver => 'Daha hızlı bir çözümleyici';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best ortalama $ms ms içinde yanıt veriyor.\nKullandığınız $current, $status.\n\nDeğişiklik, açık oturumu yeniden açar.';
  }

  @override
  String get notMeasured => 'ölçülmedi';

  @override
  String answersIn(int ms) {
    return '$ms ms içinde yanıt veriyor';
  }

  @override
  String get answersBadly => 'doğru yanıt vermiyor';

  @override
  String staySame(String name) {
    return '$name ile devam et';
  }

  @override
  String switchTo(String name) {
    return '$name çözümleyicisine geç';
  }

  @override
  String systemNamed(String addr) {
    return 'sistem ($addr)';
  }

  @override
  String get noReplyFilter => 'yanıt yok (tüneli filtreliyor olabilir mi?)';

  @override
  String lossSuffix(int loss) {
    return ' · %$loss kayıp';
  }

  @override
  String get cardSshAuth => 'Varsayılan SSH kimlik doğrulaması';

  @override
  String get sshAuthNote =>
      '«Varsayılan» olarak ayarlanan sunucular tarafından kullanılır (yeni sunucuların seçimi).';

  @override
  String get cardApplication => 'Uygulama';

  @override
  String get launchAtLogin =>
      'Oturum açılışında başlat (pencere gizli, tüneller dinlemede)';

  @override
  String get stayMenuBar => 'Pencere kapatılınca menü çubuğunda kal';

  @override
  String get stayTray => 'Pencere kapatılınca bildirim alanında kal';

  @override
  String get autoReconnect =>
      'Bir bağlantı sırasında oturum düşerse otomatik yeniden bağlan';

  @override
  String get notifyOnDrop => 'Bir tünel veya oturum düştüğünde bildirim';

  @override
  String get cardAdvanced => 'Gelişmiş';

  @override
  String get parallel => 'Paralel';

  @override
  String get maxRate => 'En çok istek/sn';

  @override
  String get closeAfter => 'Oturumu şu süre sonra kapat (bağlantısız dk)';

  @override
  String get verboseLog => 'Ayrıntılı günlük';

  @override
  String get advancedNote =>
      'Saniyede 400 isteğin üzerinde, herkese açık çözümleyiciler sunucunun adresini kısıtlar. Kodlama hemen uygulanır (oturum yeniden açılır); diğer ayarlar bir sonraki oturumda.';

  @override
  String get resolverSystemName => 'Sistem';

  @override
  String get copiedClipboard => 'Panoya kopyalandı';

  @override
  String get resume => 'Sürdür';

  @override
  String get reconnectPersistTip => 'Yeniden bağlan ve oturumu bul';

  @override
  String get reconnectTip => 'Yeniden bağlan';

  @override
  String detachedTitle(String name) {
    return '«$name» oturumu ayrıldı';
  }

  @override
  String detachedBody(String host) {
    return '$host üzerinde devam ediyor ve bıraktığınız yerden sürdürülebilir.';
  }

  @override
  String get resumeSession => 'Oturumu sürdür';

  @override
  String get statusConnectingDirect => 'doğrudan bağlanılıyor…';

  @override
  String get statusConnectingDns => 'DNS tüneli üzerinden bağlanılıyor…';

  @override
  String get statusViaDirect => 'Doğrudan SSH, DNS olmadan';

  @override
  String get statusViaDns => 'DNS tüneli üzerinden';

  @override
  String statusFingerprint(String via) {
    return '$via · parmak izi doğrulandı';
  }

  @override
  String statusPersistent(String name) {
    return '«$name» kalıcı oturumu';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonim bağlantı $time içinde kesilecek';
  }

  @override
  String get statusEnded => 'oturum sona erdi';

  @override
  String statusDetached(String name) {
    return '«$name» oturumu ayrıldı';
  }

  @override
  String get statusOnServer => 'sunucuda devam ediyor';

  @override
  String get statusFailed => 'bağlantı başarısız';

  @override
  String get closeSshTip => 'SSH oturumunu kapat';

  @override
  String endSessionTitle(String name) {
    return '«$name» oturumu sonlandırılsın mı?';
  }

  @override
  String endSessionBody(String host) {
    return '$host üzerindeki bu oturumda çalışan programlar durdurulacak.';
  }

  @override
  String get endSessionNotConnected =>
      'Sekme bağlı değil: bunun için yeni bir bağlantı açılacak (kayıtlı değilse parola veya parola ifadesi sorulur). Başarısız olursa sekme yine de kapatılır ve oturum sunucuda kalabilir.';

  @override
  String get endButton => 'Sonlandır';

  @override
  String get detachButton => 'Ayır';

  @override
  String get detachTip =>
      'Sekme kalır; oturum sunucuda devam eder ve sürdürülebilir';

  @override
  String endTip(String name) {
    return '«$name» oturumunu sunucuda durdurur ve sekmeyi kapatır';
  }

  @override
  String get allTerminals => 'Tüm terminaller';

  @override
  String newTerminalTo(String host) {
    return '$host için yeni terminal';
  }

  @override
  String fillInHosts(String fields) {
    return 'SSH sunucularında doldurulacak: $fields';
  }

  @override
  String get newTerminal => 'Yeni terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (tamamlanacak)';
  }

  @override
  String get noHostMenu => 'Sunucu yok: «SSH sunucuları» bölümünden ekleyin';

  @override
  String get noSession => 'Açık SSH oturumu yok';

  @override
  String get chooseHostDirect =>
      'Bir sunucu seçin: DNS tüneli olmadan doğrudan SSH bağlantısı.';

  @override
  String get chooseHostDns =>
      'Bir sunucu seçin: bağlantı DNS tüneli üzerinden geçer.';

  @override
  String get manageHosts => 'Sunucuları yönet';

  @override
  String get prevTerminals => 'Önceki terminaller';

  @override
  String get nextTerminals => 'Sonraki terminaller';

  @override
  String get toAdd => 'tamamlanacak';

  @override
  String sayDetachedHost(String name, String host) {
    return '«$name» oturumu ayrıldı: $host üzerinde devam ediyor ve sürdürülebilir (Sürdür düğmesi).';
  }

  @override
  String sayDetached(String name) {
    return '«$name» oturumu ayrıldı: sunucuda devam ediyor ve sürdürülebilir (Sürdür düğmesi).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return '$host:$port adresine DNS tüneli üzerinden bağlanılıyor…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH oturumu $seconds sn içinde kuruldu';
  }

  @override
  String sayPersistent(String name, String tool) {
    return '«$name» kalıcı oturumu ($tool): bağlantı koparsa sunucuda devam eder ve yeniden bağlanınca sürdürülür.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. «$name» oturumu sunucuda devam ediyor: Sürdür onu yeniden açar ($seconds sn için), belirteciniz sınırı kaldırır.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Bağlantı kesildi. «$name» oturumu sunucuda devam ediyor ve sürdürülebilir (Sürdür düğmesi).';
  }

  @override
  String get sayConnectionLost => 'Bağlantı koptu';

  @override
  String get sayEnded => 'Oturum sona erdi.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Sınırsız bağlantılar için belirtecinizi Ayarlar › VPN-over-DNS hesabı bölümüne girin ve «Anonim mod» seçimini kaldırın.';
  }

  @override
  String sayFailed(String error) {
    return 'Başarısız: $error';
  }

  @override
  String sayJump(String host) {
    return '$host üzerinden atlanıyor…';
  }

  @override
  String sayDirect(String host, int port) {
    return '$host:$port adresine doğrudan bağlanılıyor (DNS tüneli olmadan)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Anahtar bulunamadı: $path';
  }

  @override
  String askPassword(String host) {
    return '$host parolası';
  }

  @override
  String askPassphrase(String path) {
    return '$path anahtarının parola ifadesi';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return '$path anahtarı okunamıyor: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return '$host anahtarı değişti!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return '$host sunucusuna ilk bağlantı';
  }

  @override
  String get hostKeyChangedBody =>
      'Sunulan anahtar kayıtlı olandan farklı. Bir saldırı (araya girme) ya da sunucunun yeniden kurulumu olabilir.';

  @override
  String get hostKeyFirstBody =>
      'Kabul etmeden önce sunucu anahtarının parmak izini doğrulayın:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Kayıtlı: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Yerel yönlendirme 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return '$port portunun uzak yönlendirmesi sunucu tarafından reddedildi';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Uzak yönlendirme, sunucunun $listen portu → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return '$type $listen yönlendirmesi yapılamadı: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: $tries denemeden sonra vazgeçildi. «$name» oturumu sunucuda devam ediyor ve sürdürülebilir (Sürdür düğmesi).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: $delay sn içinde yeniden bağlanılacak (deneme $n/$total), oturum sunucuda devam ediyor ve sürdürülecek…';
  }

  @override
  String sayEnding(String name) {
    return '«$name» oturumu sunucuda sonlandırılıyor…';
  }

  @override
  String sayEndingNew(String name) {
    return '«$name» oturumu sunucuda sonlandırılıyor (yeni bağlantı)…';
  }

  @override
  String askWhyEnd(String name) {
    return '«$name» oturumunu sunucuda sonlandırmak için bir bağlantı yeniden açılıyor.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return '$host üzerindeki «$name» oturumu sonlandırılamadı ($error): sekme kapatıldı ama oturum sunucuda devam edebilir (bu sunucuya bir sonraki bağlantıda ayrılmış olarak yeniden görünür).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Yeniden bağlanma iptal edildi. «$name» oturumu sunucuda devam ediyor ve sürdürülebilir (Sürdür düğmesi).';
  }

  @override
  String sayResuming(String name) {
    return '«$name» oturumu sürdürülüyor…';
  }

  @override
  String get errTooManyJumps => 'çok fazla atlama (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Anonim modda her bağlantı, açıldıktan $seconds sn sonra sunucu tarafından kesilir';
  }

  @override
  String logServiceError(String error) {
    return 'Hizmet: $error';
  }

  @override
  String logStarting(int n) {
    return 'Başlatma: başlangıçta $n tünel';
  }

  @override
  String logCannotStart(String error) {
    return 'Hizmet başlatılamıyor: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Ayarlar reddedildi: $error';
  }

  @override
  String get logDirectOn =>
      'Doğrudan SSH: yeni SSH bağlantıları DNS tüneli olmadan doğrudan sunuculara gider';

  @override
  String get logDirectOff =>
      'DNS üzerinden SSH: yeni SSH bağlantıları DNS tüneli üzerinden geçer';

  @override
  String get logTransportChanged =>
      'Çözümleyici veya kodlama değişti: oturum yeni ayarla yeniden açılıyor';

  @override
  String get errLocalPort => 'yerel port açılamadı';

  @override
  String logProbe(String encoding, String size) {
    return 'Yoklama: $encoding $size seçildi';
  }

  @override
  String logOpening(String resolver) {
    return 'DNS oturumu açılıyor (çözümleyici $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonim oturum $id açıldı: yalnızca ssh, bağlantı başına $seconds sn';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Oturum $id açıldı, izin verilen portlar: $ports';
  }

  @override
  String get logClosedForChange =>
      'Oturum çözümleyici veya kodlama değişikliği için kapatıldı: yeniden açılıyor';

  @override
  String logSessionFailed(String reason) {
    return 'Oturum başarısız: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Oturum kapatıldı: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonim oturum sona erdi: azami süreye ulaşıldı. Sınırsız oturumlar için belirtecinizi Ayarlar › VPN-over-DNS hesabı bölümüne girin.';

  @override
  String get notifAnonEndedTitle => 'Anonim oturum sona erdi';

  @override
  String get notifAnonEndedBody =>
      'Anonim oturumun azami süresine ulaşıldı. Belirtecinizle (Ayarlar › VPN-over-DNS hesabı) oturumların sınırı yoktur.';

  @override
  String get notifDnsFailed => 'DNS bağlantısı kurulamadı';

  @override
  String get notifDnsClosed => 'DNS oturumu kapatıldı';

  @override
  String get logReconnecting => 'Otomatik yeniden bağlanma…';

  @override
  String logServerMessage(String text) {
    return 'Sunucu iletisi: $text';
  }

  @override
  String get notifServerMessage => 'VPN-over-DNS sunucusundan ileti';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return '«$name» tüneli $bind:$port üzerinde dinliyor → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return '$bind üzerinde dinlenemiyor: $error';
  }

  @override
  String get notifTunnelDown => 'Tünel kullanılamıyor';

  @override
  String logStream(int stream, String target) {
    return '$stream akışı $target hedefine bağlandı';
  }

  @override
  String logRefused(String target, String reason) {
    return '$target hedefine bağlantı sunucu tarafından reddedildi: $reason';
  }

  @override
  String get notifRefused => 'Bağlantı reddedildi';

  @override
  String logServiceStopped(String error) {
    return 'Hizmet durdu: $error';
  }

  @override
  String keyExists(String path) {
    return '$path zaten var: korundu (üzerine yazılmadı)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen başarısız oldu: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Anahtar oluşturuldu: $path';
  }

  @override
  String logTray(String error) {
    return 'Menü çubuğu simgesi kullanılamıyor: $error';
  }

  @override
  String get trayConnectedAnon => '● Bağlı · anonim';

  @override
  String trayConnectedSession(String id) {
    return '● Bağlı · oturum $id';
  }

  @override
  String get trayConnecting => '◌ Bağlanıyor…';

  @override
  String get trayIdle => '○ Beklemede';

  @override
  String trayQuota(String used, String limit) {
    return 'Bu ayın trafiği: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Tünel yok';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Pencereyi aç';

  @override
  String get trayQuit => 'VPN-over-DNS’ten çık';

  @override
  String get storeWindows => 'Kimlik Bilgileri Yöneticisi';

  @override
  String get storeMac => 'Anahtar Zinciri';

  @override
  String get storeOther => 'sistem anahtar zinciri';

  @override
  String get persistToolsAuto => 'tmux, screen veya zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
