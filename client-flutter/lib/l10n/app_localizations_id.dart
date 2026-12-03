// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Host SSH';

  @override
  String get tabTunnels => 'Tunnel';

  @override
  String get tabSettings => 'Pengaturan';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'kuota bulan ini tercapai';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Hapus';

  @override
  String get edit => 'Ubah';

  @override
  String get paste => 'Tempel';

  @override
  String get copy => 'Salin';

  @override
  String get close => 'Tutup';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Terima';

  @override
  String get refuse => 'Tolak';

  @override
  String get replaceKey => 'Ganti kunci';

  @override
  String get none => 'Tidak ada';

  @override
  String get requiredField => 'Wajib diisi';

  @override
  String get portRange => 'Port 1 sampai 65535';

  @override
  String get add => '+ Tambah';

  @override
  String get forget => 'Lupakan';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'terima';

  @override
  String get legendUp => 'kirim';

  @override
  String get stateConnected => 'Terhubung';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonim · $seconds dtk per koneksi';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonim · terputus $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesi $id · $duration';
  }

  @override
  String get stateConnecting => 'Menghubungkan…';

  @override
  String get stateProbing => 'memeriksa resolver';

  @override
  String get stateDirect => 'SSH langsung';

  @override
  String get stateDirectSub => 'tanpa tunnel DNS · jaringan ter-rute';

  @override
  String get stateIdle => 'Siaga';

  @override
  String get stateIdleSub => 'sesi dibuka pada koneksi pertama';

  @override
  String get connect => 'Hubungkan';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get directTipIdle =>
      'Saat jaringan sudah di-rute ke Internet: terminal SSH baru terhubung langsung ke host tanpa melewati DNS (jauh lebih cepat). Tunnel di tab Tunnel selalu melewati DNS.';

  @override
  String get directTipBusy =>
      'Putuskan dulu sesi DNS untuk beralih ke SSH langsung';

  @override
  String get directLabel => 'SSH langsung, tanpa DNS (jaringan ter-rute)';

  @override
  String get windowMinute => 'Menit terakhir';

  @override
  String get windowHour => 'Jam terakhir';

  @override
  String get windowDay => 'Hari terakhir';

  @override
  String get windowAll => 'Sejak diluncurkan';

  @override
  String get metricRtt => 'Pulang-pergi';

  @override
  String get metricLoss => 'Kehilangan';

  @override
  String get metricQps => 'Permintaan/dtk';

  @override
  String get metricInFlight => 'Dalam perjalanan';

  @override
  String get metricEncoding => 'Pengodean';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'sistem';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening mendengarkan · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n koneksi',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Tidak ada tunnel yang mendengarkan';

  @override
  String get listeningLower => 'mendengarkan';

  @override
  String get quotaMonth => 'Trafik bulan ini';

  @override
  String get quotaNote =>
      'terima + kirim di dalam tunnel · direset setiap tanggal 1';

  @override
  String get gaugeUnit => 'KBIT/S · PENERIMAAN';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Kecepatan: $down kbit/s terima, $up kbit/s kirim';
  }

  @override
  String peakRate(String rate) {
    return 'puncak $rate kbit/s';
  }

  @override
  String get appStopped => 'aplikasi dihentikan';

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
    return '$h j $m mnt';
  }

  @override
  String durM(int m) {
    return '$m mnt';
  }

  @override
  String durS(int s) {
    return '$s dtk';
  }

  @override
  String get encTitle => 'Pengodean respons DNS';

  @override
  String get encIntro =>
      'Data yang turun dari server dibawa dalam respons DNS. Pengodean menentukan bentuknya. Pada setiap koneksi, aplikasi mencoba dari yang paling efisien hingga yang paling toleran, lalu memakai yang pertama yang diteruskan resolver Anda tanpa rusak.';

  @override
  String get encRowRaw => 'byte mentah: paling cepat';

  @override
  String get encRowB64 =>
      'base64, jika resolver merusak byte yang tidak dapat dicetak';

  @override
  String get encRowAaaa => 'alamat IPv6, jika respons TXT disaring';

  @override
  String get encRowA => 'alamat IPv4: bisa di mana saja, paling lambat';

  @override
  String get encType => 'Jenis';

  @override
  String get encThroughputHead => 'Laju data. ';

  @override
  String get encThroughputBody =>
      'Kolom menunjukkan data berguna per respons. Laju unduh kurang lebih sebanding dengannya: pada jumlah permintaan yang sama, txt-raw sekitar 4,5 kali lebih cepat daripada a. Arah unggah (128 byte per permintaan) tidak bergantung pada pengodean.';

  @override
  String get enc1232Head => '1232 atau 512. ';

  @override
  String get enc1232Body =>
      'Ukuran respons yang diizinkan lewat oleh jalur hingga ke Anda: 1232 byte dengan EDNS, jika tidak 512 (laju sekitar tiga kali lebih rendah).';

  @override
  String get encForceHead => 'Memaksa suatu pengodean ';

  @override
  String get encForceBody =>
      '(Pengaturan › Lanjutan) hanya berguna jika «auto» memilih dengan buruk. Pengodean yang terlalu ambisius untuk resolver menyebabkan kehilangan paket, atau tidak ada koneksi sama sekali.';

  @override
  String get encNoSession =>
      'Tidak ada sesi terbuka: pengodean akan dipilih pada koneksi berikutnya.';

  @override
  String get welcome => 'Selamat datang di VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Koneksi TCP Anda lewat DNS, di tempat lain yang diblokir.';

  @override
  String get cardAccount => 'Dengan akun saya';

  @override
  String get cardAccountText =>
      'Semua port yang diizinkan, tanpa batas waktu. Buat token di portal, lalu tempel di sini.';

  @override
  String get cardAnon => 'Percobaan anonim';

  @override
  String get cardAnonText =>
      'Tanpa akun: hanya ssh (port 22), sesi diputus setelah 2 menit.';

  @override
  String get apiToken => 'Token API';

  @override
  String get noTokenYet =>
      'Belum punya token? Masuk ke portal https://www.vpnoverdns.com dengan Google.';

  @override
  String get openPortal => 'Masuk atau buat akun';

  @override
  String get tokenRefusedTitle => 'Token ditolak';

  @override
  String get tokenRefused =>
      'Token ini sudah tidak berlaku: token telah dihapus, atau akun Anda telah dihapus. Buat token baru di portal dan simpan di Pengaturan › Akun VPN-over-DNS, atau beralih ke mode anonim.';

  @override
  String get anonInfo =>
      'Percobaan anonim membuka sesi 2 menit ke port 22 mesin pilihan Anda. Akun gratis menghapus batasan ini.';

  @override
  String get pathTest => 'Uji jalur DNS';

  @override
  String get inProgress => 'berjalan…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'tidak ada respons';

  @override
  String get testingText =>
      'Beberapa permintaan ke server VPN-over-DNS melalui resolver Anda…';

  @override
  String get testOkText => 'Server merespons melalui resolver Anda.';

  @override
  String get testFailText =>
      'Resolver Anda tidak meneruskan permintaan tunnel: pilih yang lain di pengaturan.';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get tokenInvalid =>
      'Token tidak valid: diawali vod3_ dan berasal dari portal';

  @override
  String get permanentTunnels => 'Tunnel permanen';

  @override
  String get tunnelsIntro =>
      'Tunnel «saat mulai» mendengarkan begitu aplikasi diluncurkan. Sesi DNS baru dibuka pada koneksi lokal pertama, lalu ditutup setelah beberapa menit tanpa koneksi.';

  @override
  String get newTunnelButton => '+ Tunnel baru';

  @override
  String get noTunnelExample =>
      'Tidak ada tunnel. Contoh: port lokal 2222 ke mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '«$name»: akun Anda hanya mengizinkan port $ports (port $port akan ditolak). Port diatur di portal.';
  }

  @override
  String get colName => 'Nama';

  @override
  String get colLocal => 'Pendengaran lokal';

  @override
  String get colDest => 'Tujuan';

  @override
  String get colAuto => 'Saat mulai';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Trafik';

  @override
  String get stoppedLower => 'berhenti';

  @override
  String get portBusy => 'port lokal sedang dipakai';

  @override
  String get errorLower => 'galat';

  @override
  String cutSuffix(String time) {
    return ' · terputus $time';
  }

  @override
  String get deleteTunnelTitle => 'Hapus tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '«$name» tidak akan mendengarkan lagi.';
  }

  @override
  String get newTunnelTitle => 'Tunnel baru';

  @override
  String get editTunnelTitle => 'Ubah tunnel';

  @override
  String get tunnelNameHint => 'SSH rumah';

  @override
  String get bindAddress => 'Alamat pendengar';

  @override
  String get localPort => 'Port lokal';

  @override
  String get bindHelp =>
      '127.0.0.1: hanya mesin ini; 0.0.0.0: seluruh jaringan lokal.';

  @override
  String get destination => 'Tujuan (nama atau alamat)';

  @override
  String get listenAtStart => 'Mendengarkan saat aplikasi mulai';

  @override
  String get nameDestRequired => 'Nama dan tujuan wajib diisi';

  @override
  String get portsBetween => 'Port antara 1 dan 65535';

  @override
  String get copyForSupport => 'Salin untuk dukungan';

  @override
  String get logCopied => 'Log disalin';

  @override
  String get searchLabel => 'Cari';

  @override
  String get searchHint => 'nama, alamat…';

  @override
  String get unnamed => '(tanpa nama)';

  @override
  String get unsavedChanges => 'Perubahan belum disimpan';

  @override
  String get duplicateTip => 'Gandakan host (nama diikuti #1, #2…)';

  @override
  String get deleteHostTip => 'Hapus host';

  @override
  String get newHostButton => '+ Host baru';

  @override
  String importTip(String path) {
    return 'Mengimpor host dari $path';
  }

  @override
  String importButton(String path) {
    return 'Impor $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Tambahkan host, atau impor $path Anda.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Hapus host?';

  @override
  String deleteHostBody(String name) {
    return '«$name» dan rahasia yang tersimpan akan dihapus.';
  }

  @override
  String importNotFound(String path) {
    return '$path tidak ditemukan';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n host diimpor dari $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Tidak';

  @override
  String get persistAuto =>
      'Otomatis (tmux, jika tidak ada screen, jika tidak ada zellij)';

  @override
  String get persistTitle => 'Sesi persisten di server';

  @override
  String get sessionName => 'Nama sesi';

  @override
  String get persistHelpOff =>
      'Dengan sesi persisten, program Anda tetap berjalan di server saat koneksi terputus, dan sesi dapat dilanjutkan: aplikasi menyambung ulang sendiri dan layar Anda ditemukan kembali.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Setiap terminal ke host ini punya sesi sendiri di server: «$name-1», «$name-2»… (nomor kosong pertama), dibuat jika belum ada (perintah awal hanya dijalankan saat pembuatan). Koneksi terputus: sambung ulang otomatis, hingga 8 percobaan dalam 4 menit. Terminal yang ditutup meninggalkan sesinya di server: terminal berikutnya menemukannya. ${autoNote}Untuk keluar tanpa menutup sesi: lepas (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Otomatis memakai alat pertama yang terpasang di server; jika tidak ada, shell biasa.';

  @override
  String fillIn(String fields) {
    return 'Perlu diisi: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Perlu diisi (pengaturan tersimpan): $fields';
  }

  @override
  String get openSavedTip =>
      'Membuka terminal dengan pengaturan tersimpan; perubahan Anda tetap di formulir';

  @override
  String get openWithoutSave => 'Buka terminal tanpa menyimpan';

  @override
  String get openTerminal => 'Buka terminal';

  @override
  String get newHostTitle => 'Host baru';

  @override
  String get unsavedBanner => '● Perubahan belum disimpan';

  @override
  String get cancelChangesTip =>
      'Batalkan perubahan: formulir kembali ke pengaturan tersimpan';

  @override
  String fillBeforeSave(String fields) {
    return 'Perlu diisi sebelum menyimpan: $fields';
  }

  @override
  String get displayName => 'Nama tampilan';

  @override
  String get hostField => 'Host (nama atau alamat IPv4 / IPv6)';

  @override
  String get userField => 'Pengguna';

  @override
  String get authTitle => 'Autentikasi';

  @override
  String get authInherit => 'Bawaan';

  @override
  String get authKey => 'Kunci SSH';

  @override
  String get authPassword => 'Kata sandi';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Kunci dari $dir';
  }

  @override
  String get privateKey => 'Kunci privat';

  @override
  String passphraseLabel(String store) {
    return 'Frasa sandi (disimpan di $store; kosong: ditanyakan jika kunci memilikinya)';
  }

  @override
  String passwordLabel(String store) {
    return 'Kata sandi (disimpan di $store; kosong: ditanyakan pada setiap koneksi)';
  }

  @override
  String get noPublicKey => 'tidak ada kunci publik (.pub) di sebelahnya';

  @override
  String get copyPublicKey => 'Salin kunci publik';

  @override
  String get publicKeyCopied => 'Kunci publik disalin';

  @override
  String get generateKey => 'Buat kunci baru';

  @override
  String inheritText(String value) {
    return 'Autentikasi bawaan, diatur di Pengaturan: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'kunci $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'kunci standar dari $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Mencoba $path, lalu id_ecdsa dan id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Sidik jari server:';

  @override
  String get fingerprintNone => 'disimpan pada koneksi pertama';

  @override
  String fingerprintSeen(String date) {
    return '· terlihat $date';
  }

  @override
  String get forwardsTitle => 'Penerusan host ini (di dalam sesi SSH)';

  @override
  String get forwardsNone =>
      'Tidak ada. Lokal (-L): port di mesin ini ke alamat yang terlihat dari server; jarak jauh (-R): port di server ke mesin ini.';

  @override
  String get startupCommand => 'Perintah awal';

  @override
  String get jumpHost => 'Host lompat (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (detik, 0: tidak ada)';

  @override
  String get themeAndFont => 'Tema dan fon terminal';

  @override
  String get themeNight => 'Malam';

  @override
  String get themeLight => 'Terang';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size poin';
  }

  @override
  String get fwdLocal => 'Lokal -L';

  @override
  String get fwdRemote => 'Jarak jauh -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'host tujuan';

  @override
  String get hostOnlyProblem => 'Host saja: port diisi di kolom kanan';

  @override
  String get removeForward => 'Hapus penerusan';

  @override
  String get missName => 'nama tampilan';

  @override
  String get missHost => 'host';

  @override
  String get missPort => 'port yang valid';

  @override
  String get missUser => 'pengguna';

  @override
  String get missKey => 'kunci privat';

  @override
  String get missForwards => 'penerusan (port 1 sampai 65535, host tujuan)';

  @override
  String get cardAccountTitle => 'Akun VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token API (dibuat di portal)';

  @override
  String get saveToken => 'Simpan token';

  @override
  String allowedPorts(String ports) {
    return 'Port yang diizinkan: $ports';
  }

  @override
  String get anonymousMode => 'Mode anonim (hanya ssh, sesi 2 menit)';

  @override
  String get tokenRemoved => 'Token dihapus';

  @override
  String tokenSaved(String store) {
    return 'Token disimpan di $store';
  }

  @override
  String get cardResolver => 'Resolver DNS';

  @override
  String get resolverNote => 'Resolver paling berpengaruh pada kecepatan.';

  @override
  String get measuring => 'Mengukur…';

  @override
  String get measureAll => 'Ukur semua';

  @override
  String get enterResolverIp => 'Masukkan alamat IP resolver, lalu tekan Enter';

  @override
  String get invalidIp => 'Alamat IP tidak valid';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip dipakai';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistem ($addr)';
  }

  @override
  String get notFoundLower => 'tidak ditemukan';

  @override
  String get resolverCustom => 'Kustom';

  @override
  String get customHint => 'alamat IP resolver, lalu Enter';

  @override
  String get fasterResolver => 'Resolver yang lebih cepat';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best merespons rata-rata dalam $ms ms.\nYang Anda pakai, $current, $status.\n\nPerubahan ini membuka ulang sesi yang sedang berjalan.';
  }

  @override
  String get notMeasured => 'belum diukur';

  @override
  String answersIn(int ms) {
    return 'merespons dalam $ms ms';
  }

  @override
  String get answersBadly => 'tidak merespons dengan benar';

  @override
  String staySame(String name) {
    return 'Tetap di $name';
  }

  @override
  String switchTo(String name) {
    return 'Beralih ke $name';
  }

  @override
  String systemNamed(String addr) {
    return 'sistem ($addr)';
  }

  @override
  String get noReplyFilter => 'tidak ada respons (menyaring tunnel?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % hilang';
  }

  @override
  String get cardSshAuth => 'Autentikasi SSH bawaan';

  @override
  String get sshAuthNote =>
      'Dipakai oleh host yang diatur ke «Bawaan» (pilihan untuk host baru).';

  @override
  String get cardApplication => 'Aplikasi';

  @override
  String get launchAtLogin =>
      'Jalankan saat masuk (jendela tersembunyi, tunnel mendengarkan)';

  @override
  String get stayMenuBar => 'Tetap di bilah menu saat jendela ditutup';

  @override
  String get stayTray => 'Tetap di area notifikasi saat jendela ditutup';

  @override
  String get autoReconnect =>
      'Sambung ulang otomatis jika sesi terputus saat ada koneksi';

  @override
  String get notifyOnDrop => 'Notifikasi saat tunnel atau sesi terputus';

  @override
  String get cardAdvanced => 'Lanjutan';

  @override
  String get parallel => 'Paralel';

  @override
  String get maxRate => 'Maks permintaan/dtk';

  @override
  String get closeAfter => 'Tutup sesi setelah (menit tanpa koneksi)';

  @override
  String get verboseLog => 'Log terperinci';

  @override
  String get advancedNote =>
      'Di atas 400 permintaan per detik, resolver publik membatasi alamat server. Pengodean berlaku segera (sesi dibuka ulang); pengaturan lain pada sesi berikutnya.';

  @override
  String get resolverSystemName => 'Sistem';

  @override
  String get copiedClipboard => 'Disalin ke papan klip';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get reconnectPersistTip => 'Sambung ulang dan temukan kembali sesi';

  @override
  String get reconnectTip => 'Sambung ulang';

  @override
  String detachedTitle(String name) {
    return 'Sesi «$name» dilepas';
  }

  @override
  String detachedBody(String host) {
    return 'Sesi berlanjut di $host dan dapat dilanjutkan dari tempat Anda meninggalkannya.';
  }

  @override
  String get resumeSession => 'Lanjutkan sesi';

  @override
  String get statusConnectingDirect => 'koneksi langsung…';

  @override
  String get statusConnectingDns => 'menghubungkan lewat tunnel DNS…';

  @override
  String get statusViaDirect => 'SSH langsung, tanpa DNS';

  @override
  String get statusViaDns => 'lewat tunnel DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · sidik jari terverifikasi';
  }

  @override
  String statusPersistent(String name) {
    return 'sesi persisten «$name»';
  }

  @override
  String statusAnonCut(String time) {
    return 'koneksi anonim terputus dalam $time';
  }

  @override
  String get statusEnded => 'sesi berakhir';

  @override
  String statusDetached(String name) {
    return 'sesi «$name» dilepas';
  }

  @override
  String get statusOnServer => 'berlanjut di server';

  @override
  String get statusFailed => 'koneksi gagal';

  @override
  String get closeSshTip => 'Tutup sesi SSH';

  @override
  String endSessionTitle(String name) {
    return 'Akhiri sesi «$name»?';
  }

  @override
  String endSessionBody(String host) {
    return 'Program yang berjalan di sesi ini pada $host akan dihentikan.';
  }

  @override
  String get endSessionNotConnected =>
      'Tab tidak terhubung: sebuah koneksi akan dibuka kembali untuk itu (kata sandi atau frasa sandi ditanyakan jika belum tersimpan). Jika gagal, tab tetap ditutup dan sesi mungkin tetap ada di server.';

  @override
  String get endButton => 'Akhiri';

  @override
  String get detachButton => 'Lepas';

  @override
  String get detachTip =>
      'Tab tetap ada; sesi berlanjut di server dan dapat dilanjutkan';

  @override
  String endTip(String name) {
    return 'Menghentikan sesi «$name» di server dan menutup tab';
  }

  @override
  String get allTerminals => 'Semua terminal';

  @override
  String newTerminalTo(String host) {
    return 'Terminal baru ke $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Perlu diisi di Host SSH: $fields';
  }

  @override
  String get newTerminal => 'Terminal baru';

  @override
  String hostIncomplete(String host) {
    return '$host (perlu dilengkapi)';
  }

  @override
  String get noHostMenu => 'Tidak ada host: tambahkan di «Host SSH»';

  @override
  String get noSession => 'Tidak ada sesi SSH yang terbuka';

  @override
  String get chooseHostDirect =>
      'Pilih host: koneksi SSH langsung, tanpa tunnel DNS.';

  @override
  String get chooseHostDns => 'Pilih host: koneksi lewat tunnel DNS.';

  @override
  String get manageHosts => 'Kelola host';

  @override
  String get prevTerminals => 'Terminal sebelumnya';

  @override
  String get nextTerminals => 'Terminal berikutnya';

  @override
  String get toAdd => 'perlu dilengkapi';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesi «$name» dilepas: berlanjut di $host dan dapat dilanjutkan (tombol Lanjutkan).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesi «$name» dilepas: berlanjut di server dan dapat dilanjutkan (tombol Lanjutkan).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Menghubungkan ke $host:$port lewat tunnel DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sesi SSH terbentuk dalam $seconds dtk';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sesi persisten «$name» ($tool): jika koneksi terputus, sesi berlanjut di server dan dilanjutkan saat tersambung kembali.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sesi «$name» berlanjut di server: Lanjutkan membukanya kembali (selama $seconds dtk), token Anda menghapus batasan.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Terputus. Sesi «$name» berlanjut di server dan dapat dilanjutkan (tombol Lanjutkan).';
  }

  @override
  String get sayConnectionLost => 'Koneksi terputus';

  @override
  String get sayEnded => 'Sesi berakhir.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Untuk koneksi tanpa batas, isi token Anda di Pengaturan › Akun VPN-over-DNS dan hapus centang «Mode anonim».';
  }

  @override
  String sayFailed(String error) {
    return 'Gagal: $error';
  }

  @override
  String sayJump(String host) {
    return 'Melompat lewat $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Koneksi langsung ke $host:$port (tanpa tunnel DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Kunci tidak ditemukan: $path';
  }

  @override
  String askPassword(String host) {
    return 'Kata sandi $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Frasa sandi kunci $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Kunci $path tidak dapat dibaca: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Kunci $host berubah!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Koneksi pertama ke $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Kunci yang diajukan berbeda dari yang tersimpan. Mungkin ini serangan (penyadapan) atau server dipasang ulang.';

  @override
  String get hostKeyFirstBody =>
      'Periksa sidik jari kunci server sebelum menerimanya:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Tersimpan: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Penerusan lokal 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Penerusan jarak jauh port $port ditolak oleh server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Penerusan jarak jauh port $listen server → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Penerusan $type $listen gagal: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: menyerah setelah $tries percobaan. Sesi «$name» berlanjut di server dan dapat dilanjutkan (tombol Lanjutkan).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: menyambung ulang dalam $delay dtk (percobaan $n/$total), sesi berlanjut di server dan akan dilanjutkan…';
  }

  @override
  String sayEnding(String name) {
    return 'Mengakhiri sesi «$name» di server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Mengakhiri sesi «$name» di server (koneksi baru)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Untuk mengakhiri sesi «$name» di server, sebuah koneksi dibuka kembali.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Sesi «$name» di $host tidak dapat diakhiri ($error): tab ditutup, tetapi sesi mungkin tetap berjalan di server (akan muncul kembali sebagai terlepas pada koneksi berikutnya ke host ini).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Sambung ulang dibatalkan. Sesi «$name» berlanjut di server dan dapat dilanjutkan (tombol Lanjutkan).';
  }

  @override
  String sayResuming(String name) {
    return 'Melanjutkan sesi «$name»…';
  }

  @override
  String get errTooManyJumps => 'terlalu banyak lompatan (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Dalam mode anonim, setiap koneksi diputus oleh server $seconds dtk setelah dibuka';
  }

  @override
  String logServiceError(String error) {
    return 'Layanan: $error';
  }

  @override
  String logStarting(int n) {
    return 'Memulai: $n tunnel saat mulai';
  }

  @override
  String logCannotStart(String error) {
    return 'Tidak dapat memulai layanan: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Pengaturan ditolak: $error';
  }

  @override
  String get logDirectOn =>
      'SSH langsung: koneksi SSH baru langsung ke host, tanpa tunnel DNS';

  @override
  String get logDirectOff =>
      'SSH lewat DNS: koneksi SSH baru melewati tunnel DNS';

  @override
  String get logTransportChanged =>
      'Resolver atau pengodean berubah: sesi dibuka ulang dengan pengaturan baru';

  @override
  String get errLocalPort => 'port lokal tidak dapat dibuka';

  @override
  String logProbe(String encoding, String size) {
    return 'Pemeriksaan: $encoding $size dipilih';
  }

  @override
  String logOpening(String resolver) {
    return 'Membuka sesi DNS (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sesi anonim $id dibuka: hanya ssh, $seconds dtk per koneksi';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesi $id dibuka, port yang diizinkan: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesi ditutup untuk mengganti resolver atau pengodean: dibuka ulang';

  @override
  String logSessionFailed(String reason) {
    return 'Sesi gagal: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Sesi ditutup: $reason';
  }

  @override
  String get logAnonEnded =>
      'Sesi anonim berakhir: durasi maksimum tercapai. Isi token Anda di Pengaturan › Akun VPN-over-DNS untuk sesi tanpa batas.';

  @override
  String get notifAnonEndedTitle => 'Sesi anonim berakhir';

  @override
  String get notifAnonEndedBody =>
      'Durasi maksimum sesi anonim tercapai. Dengan token Anda (Pengaturan › Akun VPN-over-DNS), sesi tidak memiliki batas.';

  @override
  String get notifDnsFailed => 'Koneksi DNS gagal';

  @override
  String get notifDnsClosed => 'Sesi DNS ditutup';

  @override
  String get logReconnecting => 'Sambung ulang otomatis…';

  @override
  String logServerMessage(String text) {
    return 'Pesan dari server: $text';
  }

  @override
  String get notifServerMessage => 'Pesan dari server VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel «$name» mendengarkan di $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Tidak dapat mendengarkan di $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel tidak tersedia';

  @override
  String logStream(int stream, String target) {
    return 'Aliran $stream terhubung ke $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Koneksi ke $target ditolak oleh server: $reason';
  }

  @override
  String get notifRefused => 'Koneksi ditolak';

  @override
  String logServiceStopped(String error) {
    return 'Layanan berhenti: $error';
  }

  @override
  String keyExists(String path) {
    return '$path sudah ada: dipertahankan (tidak ditimpa)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen gagal: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Kunci dibuat: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikon bilah menu tidak tersedia: $error';
  }

  @override
  String get trayConnectedAnon => '● Terhubung · anonim';

  @override
  String trayConnectedSession(String id) {
    return '● Terhubung · sesi $id';
  }

  @override
  String get trayConnecting => '◌ Menghubungkan…';

  @override
  String get trayIdle => '○ Siaga';

  @override
  String trayQuota(String used, String limit) {
    return 'Trafik bulan ini: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Tidak ada tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Buka jendela';

  @override
  String get trayQuit => 'Keluar dari VPN-over-DNS';

  @override
  String get storeWindows => 'Pengelola Kredensial';

  @override
  String get storeMac => 'Rantai Kunci';

  @override
  String get storeOther => 'rantai kunci sistem';

  @override
  String get persistToolsAuto => 'tmux, screen, atau zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
