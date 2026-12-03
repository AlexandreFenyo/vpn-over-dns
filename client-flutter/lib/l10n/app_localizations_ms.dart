// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'Hos SSH';

  @override
  String get tabTunnels => 'Terowong';

  @override
  String get tabSettings => 'Tetapan';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'kuota bulan ini dicapai';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Padam';

  @override
  String get edit => 'Ubah';

  @override
  String get paste => 'Tampal';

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
  String get replaceKey => 'Gantikan kunci';

  @override
  String get none => 'Tiada';

  @override
  String get requiredField => 'Wajib';

  @override
  String get portRange => 'Port dari 1 hingga 65535';

  @override
  String get add => '+ Tambah';

  @override
  String get forget => 'Lupakan';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'terima';

  @override
  String get legendUp => 'hantar';

  @override
  String get stateConnected => 'Bersambung';

  @override
  String stateAnonPerConn(int seconds) {
    return 'tanpa nama · $seconds s setiap sambungan';
  }

  @override
  String stateAnonCut(String time) {
    return 'tanpa nama · putus $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'sesi $id · $duration';
  }

  @override
  String get stateConnecting => 'Menyambung…';

  @override
  String get stateProbing => 'menguji penyelesai';

  @override
  String get stateDirect => 'SSH terus';

  @override
  String get stateDirectSub => 'tanpa terowong DNS · rangkaian dihalakan';

  @override
  String get stateIdle => 'Menunggu';

  @override
  String get stateIdleSub => 'sesi dibuka pada sambungan pertama';

  @override
  String get connect => 'Sambung';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get directTipIdle =>
      'Apabila rangkaian dihalakan ke Internet: terminal SSH baharu bersambung terus ke hos, tanpa melalui DNS (jauh lebih pantas). Terowong dalam tab Terowong sentiasa melalui DNS.';

  @override
  String get directTipBusy =>
      'Putuskan sesi DNS dahulu untuk beralih ke SSH terus';

  @override
  String get directLabel => 'SSH terus, tanpa DNS (rangkaian dihalakan)';

  @override
  String get windowMinute => 'Seminit lepas';

  @override
  String get windowHour => 'Sejam lepas';

  @override
  String get windowDay => 'Sehari lepas';

  @override
  String get windowAll => 'Sejak dilancarkan';

  @override
  String get metricRtt => 'Pergi-balik';

  @override
  String get metricLoss => 'Kehilangan';

  @override
  String get metricQps => 'Permintaan/s';

  @override
  String get metricInFlight => 'Dalam penerbangan';

  @override
  String get metricEncoding => 'Pengekodan';

  @override
  String get metricResolver => 'Penyelesai';

  @override
  String get systemLower => 'sistem';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening mendengar · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sambungan',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'Tiada terowong mendengar';

  @override
  String get listeningLower => 'mendengar';

  @override
  String get quotaMonth => 'Trafik bulan ini';

  @override
  String get quotaNote =>
      'terima + hantar dalam terowong · ditetapkan semula pada 1 setiap bulan';

  @override
  String get gaugeUnit => 'KBIT/S · TERIMAAN';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Kadar: $down kbit/s terima, $up kbit/s hantar';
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
    return '$h j $m min';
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
  String get encTitle => 'Pengekodan jawapan DNS';

  @override
  String get encIntro =>
      'Data yang turun dari pelayan bergerak dalam jawapan DNS. Pengekodan menentukan bentuknya. Pada setiap sambungan, aplikasi mencuba dari yang paling cekap kepada yang paling bertolak ansur dan mengekalkan yang pertama yang dilepaskan penyelesai anda tanpa rosak.';

  @override
  String get encRowRaw => 'bait mentah: paling pantas';

  @override
  String get encRowB64 =>
      'base64, jika penyelesai merosakkan bait yang tidak boleh dicetak';

  @override
  String get encRowAaaa => 'alamat IPv6, jika jawapan TXT ditapis';

  @override
  String get encRowA => 'alamat IPv4: serasi di mana-mana, paling perlahan';

  @override
  String get encType => 'Jenis';

  @override
  String get encThroughputHead => 'Kadar. ';

  @override
  String get encThroughputBody =>
      'Lajur memberikan data berguna bagi setiap jawapan. Kadar muat turun lebih kurang berkadar dengannya: pada bilangan permintaan yang sama, txt-raw lebih kurang 4.5 kali lebih pantas daripada a. Hala naik (128 bait setiap permintaan) tidak bergantung pada pengekodan.';

  @override
  String get enc1232Head => '1232 atau 512. ';

  @override
  String get enc1232Body =>
      'Saiz jawapan yang dilepaskan oleh laluan sehingga ke anda: 1232 bait dengan EDNS, jika tidak 512 (kira-kira tiga kali ganda lebih perlahan).';

  @override
  String get encForceHead => 'Memaksa pengekodan ';

  @override
  String get encForceBody =>
      '(Tetapan › Lanjutan) hanya berguna jika “auto” membuat pilihan yang salah. Pengekodan yang terlalu bercita-cita tinggi untuk penyelesai menyebabkan kehilangan, atau tiada sambungan langsung.';

  @override
  String get encNoSession =>
      'Tiada sesi dibuka: pengekodan akan dipilih pada sambungan seterusnya.';

  @override
  String get welcome => 'Selamat datang ke VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Sambungan TCP anda melalui DNS, di tempat selebihnya disekat.';

  @override
  String get cardAccount => 'Dengan akaun saya';

  @override
  String get cardAccountText =>
      'Semua port yang dibenarkan, tanpa had tempoh. Cipta token di portal, kemudian tampal di sini.';

  @override
  String get cardAnon => 'Percubaan tanpa nama';

  @override
  String get cardAnonText =>
      'Tanpa akaun: ssh (port 22) sahaja, sesi diputuskan selepas 2 minit.';

  @override
  String get apiToken => 'Token API';

  @override
  String get noTokenYet =>
      'Belum ada token? Log masuk ke portal https://www.vpnoverdns.com dengan Google.';

  @override
  String get openPortal => 'Log masuk atau cipta akaun';

  @override
  String get tokenRefusedTitle => 'Token ditolak';

  @override
  String get tokenRefused =>
      'Token ini tidak sah lagi: ia telah dipadam, atau akaun anda telah dipadam. Cipta token baharu di portal dan simpan dalam Tetapan › Akaun VPN-over-DNS, atau tukar ke mod tanpa nama.';

  @override
  String get anonInfo =>
      'Percubaan tanpa nama membuka sesi 2 minit ke port 22 mesin pilihan anda. Akaun percuma menghapuskan had ini.';

  @override
  String get pathTest => 'Ujian laluan DNS';

  @override
  String get inProgress => 'sedang berjalan…';

  @override
  String testResult(String resolver, int ms) {
    return 'penyelesai $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'tiada jawapan';

  @override
  String get testingText =>
      'Beberapa permintaan ke pelayan VPN-over-DNS melalui penyelesai anda…';

  @override
  String get testOkText => 'Pelayan menjawab melalui penyelesai anda.';

  @override
  String get testFailText =>
      'Penyelesai anda tidak menyampaikan permintaan terowong: pilih yang lain dalam tetapan.';

  @override
  String get continueButton => 'Teruskan';

  @override
  String get tokenInvalid =>
      'Token tidak sah: ia bermula dengan vod3_ dan datang dari portal';

  @override
  String get permanentTunnels => 'Terowong kekal';

  @override
  String get tunnelsIntro =>
      'Terowong “semasa permulaan” mendengar sebaik sahaja aplikasi dilancarkan. Sesi DNS hanya dibuka pada sambungan setempat pertama, kemudian ditutup selepas beberapa minit tanpa sambungan.';

  @override
  String get newTunnelButton => '+ Terowong baharu';

  @override
  String get noTunnelExample =>
      'Tiada terowong. Contoh: port setempat 2222 ke mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: akaun anda hanya membenarkan port $ports (port $port akan ditolak). Port ditetapkan di portal.';
  }

  @override
  String get colName => 'Nama';

  @override
  String get colLocal => 'Pendengaran setempat';

  @override
  String get colDest => 'Destinasi';

  @override
  String get colAuto => 'Semasa permulaan';

  @override
  String get colState => 'Keadaan';

  @override
  String get colTraffic => 'Trafik';

  @override
  String get stoppedLower => 'dihentikan';

  @override
  String get portBusy => 'port setempat digunakan';

  @override
  String get errorLower => 'ralat';

  @override
  String cutSuffix(String time) {
    return ' · putus $time';
  }

  @override
  String get deleteTunnelTitle => 'Padam terowong?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” tidak lagi akan mendengar.';
  }

  @override
  String get newTunnelTitle => 'Terowong baharu';

  @override
  String get editTunnelTitle => 'Ubah terowong';

  @override
  String get tunnelNameHint => 'SSH rumah';

  @override
  String get bindAddress => 'Alamat pendengaran';

  @override
  String get localPort => 'Port setempat';

  @override
  String get bindHelp =>
      '127.0.0.1: mesin ini sahaja; 0.0.0.0: seluruh rangkaian setempat.';

  @override
  String get destination => 'Destinasi (nama atau alamat)';

  @override
  String get listenAtStart => 'Mendengar semasa aplikasi bermula';

  @override
  String get nameDestRequired => 'Nama dan destinasi wajib';

  @override
  String get portsBetween => 'Port antara 1 dan 65535';

  @override
  String get copyForSupport => 'Salin untuk sokongan';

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
  String get duplicateTip => 'Gandakan hos (nama diikuti #1, #2…)';

  @override
  String get deleteHostTip => 'Padam hos';

  @override
  String get newHostButton => '+ Hos baharu';

  @override
  String importTip(String path) {
    return 'Import hos daripada $path';
  }

  @override
  String importButton(String path) {
    return 'Import $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Tambah hos, atau import $path anda.';
  }

  @override
  String get hostBase => 'Hos';

  @override
  String get deleteHostTitle => 'Padam hos?';

  @override
  String deleteHostBody(String name) {
    return '“$name” dan rahsia yang disimpan akan dipadam.';
  }

  @override
  String importNotFound(String path) {
    return '$path tidak ditemui';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hos diimport daripada $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'Tidak';

  @override
  String get persistAuto => 'Auto (tmux, jika tiada screen, jika tiada zellij)';

  @override
  String get persistTitle => 'Sesi berterusan pada pelayan';

  @override
  String get sessionName => 'Nama sesi';

  @override
  String get persistHelpOff =>
      'Dengan sesi berterusan, atur cara anda terus berjalan pada pelayan apabila sambungan terputus, dan sesi boleh disambung semula: aplikasi menyambung semula sendiri dan anda mendapat semula skrin anda.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Setiap terminal ke hos ini mempunyai sesinya sendiri pada pelayan: “$name-1”, “$name-2”… (nombor bebas pertama), dicipta jika tidak wujud (arahan permulaan hanya dijalankan semasa penciptaannya). Sambungan terputus: sambung semula automatik, sehingga 8 percubaan dalam 4 minit. Terminal yang ditutup meninggalkan sesinya pada pelayan: terminal seterusnya menemuinya semula. ${autoNote}Untuk keluar tanpa menutup sesi: lepaskan (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto memilih alat pertama yang dipasang pada pelayan; jika tiada, shell biasa.';

  @override
  String fillIn(String fields) {
    return 'Perlu diisi: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'Perlu diisi (tetapan disimpan): $fields';
  }

  @override
  String get openSavedTip =>
      'Membuka terminal dengan tetapan yang disimpan; perubahan anda kekal dalam borang';

  @override
  String get openWithoutSave => 'Buka terminal tanpa menyimpan';

  @override
  String get openTerminal => 'Buka terminal';

  @override
  String get newHostTitle => 'Hos baharu';

  @override
  String get unsavedBanner => '● Perubahan belum disimpan';

  @override
  String get cancelChangesTip =>
      'Batalkan perubahan: borang kembali kepada tetapan yang disimpan';

  @override
  String fillBeforeSave(String fields) {
    return 'Perlu diisi sebelum menyimpan: $fields';
  }

  @override
  String get displayName => 'Nama paparan';

  @override
  String get hostField => 'Hos (nama atau alamat IPv4 / IPv6)';

  @override
  String get userField => 'Pengguna';

  @override
  String get authTitle => 'Pengesahan';

  @override
  String get authInherit => 'Lalai';

  @override
  String get authKey => 'Kunci SSH';

  @override
  String get authPassword => 'Kata laluan';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Kunci dalam $dir';
  }

  @override
  String get privateKey => 'Kunci persendirian';

  @override
  String passphraseLabel(String store) {
    return 'Frasa laluan (disimpan dalam $store; kosong: ditanya jika kunci mempunyainya)';
  }

  @override
  String passwordLabel(String store) {
    return 'Kata laluan (disimpan dalam $store; kosong: ditanya pada setiap sambungan)';
  }

  @override
  String get noPublicKey => 'tiada kunci awam (.pub) di sebelahnya';

  @override
  String get copyPublicKey => 'Salin kunci awam';

  @override
  String get publicKeyCopied => 'Kunci awam disalin';

  @override
  String get generateKey => 'Jana kunci baharu';

  @override
  String inheritText(String value) {
    return 'Pengesahan lalai, ditetapkan dalam Tetapan: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'kunci $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'kunci standard dalam $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Mencuba $path, id_ecdsa kemudian id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Cap jari pelayan:';

  @override
  String get fingerprintNone => 'direkodkan pada sambungan pertama';

  @override
  String fingerprintSeen(String date) {
    return '· dilihat pada $date';
  }

  @override
  String get forwardsTitle => 'Pemajuan hos ini (dalam sesi SSH)';

  @override
  String get forwardsNone =>
      'Tiada. Setempat (-L): port mesin ini ke alamat yang dilihat dari pelayan; jauh (-R): port pelayan ke mesin ini.';

  @override
  String get startupCommand => 'Arahan permulaan';

  @override
  String get jumpHost => 'Lompatan (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (saat, 0: tiada)';

  @override
  String get themeAndFont => 'Tema dan fon terminal';

  @override
  String get themeNight => 'Malam';

  @override
  String get themeLight => 'Cerah';

  @override
  String themeOption(String theme, int size) {
    return '$theme · $size poin';
  }

  @override
  String get fwdLocal => 'Setempat -L';

  @override
  String get fwdRemote => 'Jauh -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'hos destinasi';

  @override
  String get hostOnlyProblem =>
      'Hos sahaja: port dimasukkan dalam medan sebelah kanan';

  @override
  String get removeForward => 'Padam pemajuan';

  @override
  String get missName => 'nama paparan';

  @override
  String get missHost => 'hos';

  @override
  String get missPort => 'port yang sah';

  @override
  String get missUser => 'pengguna';

  @override
  String get missKey => 'kunci persendirian';

  @override
  String get missForwards =>
      'pemajuan (port dari 1 hingga 65535, hos destinasi)';

  @override
  String get cardAccountTitle => 'Akaun VPN-over-DNS';

  @override
  String get apiTokenCreated => 'Token API (dicipta di portal)';

  @override
  String get saveToken => 'Simpan token';

  @override
  String allowedPorts(String ports) {
    return 'Port dibenarkan: $ports';
  }

  @override
  String get anonymousMode => 'Mod tanpa nama (ssh sahaja, sesi 2 minit)';

  @override
  String get tokenRemoved => 'Token dipadam';

  @override
  String tokenSaved(String store) {
    return 'Token disimpan dalam $store';
  }

  @override
  String get cardResolver => 'Penyelesai DNS';

  @override
  String get resolverNote => 'Penyelesai paling mempengaruhi kadar.';

  @override
  String get measuring => 'Mengukur…';

  @override
  String get measureAll => 'Ukur semua';

  @override
  String get enterResolverIp => 'Masukkan alamat IP penyelesai, kemudian Enter';

  @override
  String get invalidIp => 'Alamat IP tidak sah';

  @override
  String resolverUsed(String ip) {
    return 'Penyelesai $ip digunakan';
  }

  @override
  String resolverSystem(String addr) {
    return 'Sistem ($addr)';
  }

  @override
  String get notFoundLower => 'tidak ditemui';

  @override
  String get resolverCustom => 'Tersuai';

  @override
  String get customHint => 'alamat IP penyelesai, kemudian Enter';

  @override
  String get fasterResolver => 'Penyelesai yang lebih pantas';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best menjawab purata dalam $ms ms.\nYang anda gunakan, $current, $status.\n\nPerubahan ini membuka semula sesi semasa.';
  }

  @override
  String get notMeasured => 'belum diukur';

  @override
  String answersIn(int ms) {
    return 'menjawab dalam $ms ms';
  }

  @override
  String get answersBadly => 'tidak menjawab dengan betul';

  @override
  String staySame(String name) {
    return 'Kekal pada $name';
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
  String get noReplyFilter => 'tiada jawapan (terowong ditapis?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % hilang';
  }

  @override
  String get cardSshAuth => 'Pengesahan SSH lalai';

  @override
  String get sshAuthNote =>
      'Digunakan oleh hos yang ditetapkan pada “Lalai” (pilihan untuk hos baharu).';

  @override
  String get cardApplication => 'Aplikasi';

  @override
  String get launchAtLogin =>
      'Lancarkan semasa log masuk (tetingkap tersembunyi, terowong mendengar)';

  @override
  String get stayMenuBar => 'Kekal dalam bar menu apabila tetingkap ditutup';

  @override
  String get stayTray =>
      'Kekal dalam kawasan pemberitahuan apabila tetingkap ditutup';

  @override
  String get autoReconnect =>
      'Sambung semula automatik jika sesi terputus semasa sambungan';

  @override
  String get notifyOnDrop =>
      'Pemberitahuan apabila terowong atau sesi terputus';

  @override
  String get cardAdvanced => 'Lanjutan';

  @override
  String get parallel => 'Selari';

  @override
  String get maxRate => 'Maks permintaan/s';

  @override
  String get closeAfter => 'Tutup sesi selepas (min tanpa sambungan)';

  @override
  String get verboseLog => 'Log terperinci';

  @override
  String get advancedNote =>
      'Melebihi 400 permintaan sesaat, penyelesai awam menyekat alamat pelayan. Pengekodan berkuat kuasa serta-merta (sesi dibuka semula); tetapan lain pada sesi seterusnya.';

  @override
  String get resolverSystemName => 'Sistem';

  @override
  String get copiedClipboard => 'Disalin ke papan keratan';

  @override
  String get resume => 'Sambung semula';

  @override
  String get reconnectPersistTip => 'Sambung semula dan dapatkan semula sesi';

  @override
  String get reconnectTip => 'Sambung semula';

  @override
  String detachedTitle(String name) {
    return 'Sesi “$name” dilepaskan';
  }

  @override
  String detachedBody(String host) {
    return 'Ia berterusan pada $host dan boleh disambung semula di tempat anda tinggalkannya.';
  }

  @override
  String get resumeSession => 'Sambung semula sesi';

  @override
  String get statusConnectingDirect => 'sambungan terus…';

  @override
  String get statusConnectingDns => 'menyambung melalui terowong DNS…';

  @override
  String get statusViaDirect => 'SSH terus, tanpa DNS';

  @override
  String get statusViaDns => 'melalui terowong DNS';

  @override
  String statusFingerprint(String via) {
    return '$via · cap jari disahkan';
  }

  @override
  String statusPersistent(String name) {
    return 'sesi berterusan “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'sambungan tanpa nama diputuskan dalam $time';
  }

  @override
  String get statusEnded => 'sesi tamat';

  @override
  String statusDetached(String name) {
    return 'sesi “$name” dilepaskan';
  }

  @override
  String get statusOnServer => 'ia berterusan pada pelayan';

  @override
  String get statusFailed => 'sambungan gagal';

  @override
  String get closeSshTip => 'Tutup sesi SSH';

  @override
  String endSessionTitle(String name) {
    return 'Tamatkan sesi “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'Atur cara yang berjalan dalam sesi ini pada $host akan dihentikan.';
  }

  @override
  String get endSessionNotConnected =>
      'Tab tidak bersambung: satu sambungan akan dibuka semula untuk tujuan ini (kata laluan atau frasa laluan ditanya jika tidak disimpan). Jika gagal, tab tetap ditutup dan sesi mungkin kekal pada pelayan.';

  @override
  String get endButton => 'Tamatkan';

  @override
  String get detachButton => 'Lepaskan';

  @override
  String get detachTip =>
      'Tab kekal; sesi berterusan pada pelayan dan boleh disambung semula';

  @override
  String endTip(String name) {
    return 'Menghentikan sesi “$name” pada pelayan dan menutup tab';
  }

  @override
  String get allTerminals => 'Semua terminal';

  @override
  String newTerminalTo(String host) {
    return 'Terminal baharu ke $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'Perlu diisi dalam Hos SSH: $fields';
  }

  @override
  String get newTerminal => 'Terminal baharu';

  @override
  String hostIncomplete(String host) {
    return '$host (belum lengkap)';
  }

  @override
  String get noHostMenu => 'Tiada hos: tambah dalam “Hos SSH”';

  @override
  String get noSession => 'Tiada sesi SSH dibuka';

  @override
  String get chooseHostDirect =>
      'Pilih hos: sambungan SSH terus, tanpa terowong DNS.';

  @override
  String get chooseHostDns => 'Pilih hos: sambungan melalui terowong DNS.';

  @override
  String get manageHosts => 'Urus hos';

  @override
  String get prevTerminals => 'Terminal sebelumnya';

  @override
  String get nextTerminals => 'Terminal seterusnya';

  @override
  String get toAdd => 'belum lengkap';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Sesi “$name” dilepaskan: ia berterusan pada $host dan boleh disambung semula (butang Sambung semula).';
  }

  @override
  String sayDetached(String name) {
    return 'Sesi “$name” dilepaskan: ia berterusan pada pelayan dan boleh disambung semula (butang Sambung semula).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Menyambung ke $host:$port melalui terowong DNS…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'Sesi SSH diwujudkan dalam $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Sesi berterusan “$name” ($tool): jika sambungan terputus, ia berterusan pada pelayan dan akan disambung semula apabila bersambung semula.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. Sesi “$name” berterusan pada pelayan: Sambung semula membukanya semula (selama $seconds s), token anda menghapuskan had.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Terputus. Sesi “$name” berterusan pada pelayan dan boleh disambung semula (butang Sambung semula).';
  }

  @override
  String get sayConnectionLost => 'Sambungan terputus';

  @override
  String get sayEnded => 'Sesi tamat.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. Untuk sambungan tanpa had, masukkan token anda dalam Tetapan › Akaun VPN-over-DNS dan nyahtanda “Mod tanpa nama”.';
  }

  @override
  String sayFailed(String error) {
    return 'Gagal: $error';
  }

  @override
  String sayJump(String host) {
    return 'Lompatan melalui $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Sambungan terus ke $host:$port (tanpa terowong DNS)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Kunci tidak ditemui: $path';
  }

  @override
  String askPassword(String host) {
    return 'Kata laluan $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Frasa laluan kunci $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Kunci $path tidak dapat dibaca: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'Kunci $host telah berubah!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'Sambungan pertama ke $host';
  }

  @override
  String get hostKeyChangedBody =>
      'Kunci yang dikemukakan berbeza daripada yang direkodkan. Mungkin satu serangan (pemintasan) atau pelayan dipasang semula.';

  @override
  String get hostKeyFirstBody =>
      'Semak cap jari kunci pelayan sebelum menerimanya:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Direkodkan: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Pemajuan setempat 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Pemajuan jauh port $port ditolak oleh pelayan';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Pemajuan jauh port $listen pelayan → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Pemajuan $type $listen tidak dapat dilakukan: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: berhenti selepas $tries percubaan. Sesi “$name” berterusan pada pelayan dan boleh disambung semula (butang Sambung semula).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: sambung semula dalam $delay s (percubaan $n/$total), sesi berterusan pada pelayan dan akan disambung semula…';
  }

  @override
  String sayEnding(String name) {
    return 'Menamatkan sesi “$name” pada pelayan…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Menamatkan sesi “$name” pada pelayan (sambungan baharu)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'Untuk menamatkan sesi “$name” pada pelayan, satu sambungan dibuka semula.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'Sesi “$name” pada $host tidak dapat ditamatkan ($error): tab ditutup, tetapi ia mungkin berterusan pada pelayan (ia akan muncul semula dalam keadaan dilepaskan pada sambungan seterusnya ke hos ini).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Sambung semula dibatalkan. Sesi “$name” berterusan pada pelayan dan boleh disambung semula (butang Sambung semula).';
  }

  @override
  String sayResuming(String name) {
    return 'Menyambung semula sesi “$name”…';
  }

  @override
  String get errTooManyJumps => 'terlalu banyak lompatan (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'Dalam mod tanpa nama, setiap sambungan diputuskan oleh pelayan $seconds s selepas dibuka';
  }

  @override
  String logServiceError(String error) {
    return 'Perkhidmatan: $error';
  }

  @override
  String logStarting(int n) {
    return 'Permulaan: $n terowong semasa permulaan';
  }

  @override
  String logCannotStart(String error) {
    return 'Tidak dapat memulakan perkhidmatan: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Tetapan ditolak: $error';
  }

  @override
  String get logDirectOn =>
      'SSH terus: sambungan SSH baharu pergi terus ke hos, tanpa terowong DNS';

  @override
  String get logDirectOff =>
      'SSH melalui DNS: sambungan SSH baharu melalui terowong DNS';

  @override
  String get logTransportChanged =>
      'Penyelesai atau pengekodan berubah: sesi dibuka semula dengan tetapan baharu';

  @override
  String get errLocalPort => 'port setempat tidak dapat dibuka';

  @override
  String logProbe(String encoding, String size) {
    return 'Ujian: $encoding $size dipilih';
  }

  @override
  String logOpening(String resolver) {
    return 'Membuka sesi DNS (penyelesai $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Sesi tanpa nama $id dibuka: ssh sahaja, $seconds s setiap sambungan';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Sesi $id dibuka, port dibenarkan: $ports';
  }

  @override
  String get logClosedForChange =>
      'Sesi ditutup untuk menukar penyelesai atau pengekodan: dibuka semula';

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
      'Sesi tanpa nama tamat: tempoh maksimum dicapai. Masukkan token anda dalam Tetapan › Akaun VPN-over-DNS untuk sesi tanpa had.';

  @override
  String get notifAnonEndedTitle => 'Sesi tanpa nama tamat';

  @override
  String get notifAnonEndedBody =>
      'Tempoh maksimum sesi tanpa nama dicapai. Dengan token anda (Tetapan › Akaun VPN-over-DNS), sesi tiada had.';

  @override
  String get notifDnsFailed => 'Sambungan DNS tidak dapat dilakukan';

  @override
  String get notifDnsClosed => 'Sesi DNS ditutup';

  @override
  String get logReconnecting => 'Sambung semula automatik…';

  @override
  String logServerMessage(String text) {
    return 'Mesej pelayan: $text';
  }

  @override
  String get notifServerMessage => 'Mesej daripada pelayan VPN-over-DNS';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Terowong “$name” mendengar pada $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Tidak dapat mendengar pada $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Terowong tidak tersedia';

  @override
  String logStream(int stream, String target) {
    return 'Strim $stream disambung ke $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Sambungan ke $target ditolak oleh pelayan: $reason';
  }

  @override
  String get notifRefused => 'Sambungan ditolak';

  @override
  String logServiceStopped(String error) {
    return 'Perkhidmatan dihentikan: $error';
  }

  @override
  String keyExists(String path) {
    return '$path sudah wujud: dikekalkan (tidak ditimpa)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen gagal: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Kunci dicipta: $path';
  }

  @override
  String logTray(String error) {
    return 'Ikon bar menu tidak tersedia: $error';
  }

  @override
  String get trayConnectedAnon => '● Bersambung · tanpa nama';

  @override
  String trayConnectedSession(String id) {
    return '● Bersambung · sesi $id';
  }

  @override
  String get trayConnecting => '◌ Menyambung…';

  @override
  String get trayIdle => '○ Menunggu';

  @override
  String trayQuota(String used, String limit) {
    return 'Trafik bulan ini: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'Tiada terowong';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Buka tetingkap';

  @override
  String get trayQuit => 'Keluar VPN-over-DNS';

  @override
  String get storeWindows => 'Pengurus Bukti Kelayakan';

  @override
  String get storeMac => 'Rantai Kunci';

  @override
  String get storeOther => 'rantai kunci sistem';

  @override
  String get persistToolsAuto => 'tmux, screen atau zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
