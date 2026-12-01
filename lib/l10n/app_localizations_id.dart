// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Jejakmu';

  @override
  String get languageQualityNoticeTitle => 'Perhatian';

  @override
  String get languageQualityNoticeBody =>
      'Pengembang aplikasi ini adalah orang Jepang, jadi kami tidak dapat menjamin kualitas teks yang ditulis AI dalam bahasa Indonesia. Anda dapat mengubah bahasa di Pengaturan, pada \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonPreviousMonth => 'Bulan sebelumnya';

  @override
  String get commonNextMonth => 'Bulan berikutnya';

  @override
  String get commonPreviousYear => 'Tahun sebelumnya';

  @override
  String get commonNextYear => 'Tahun berikutnya';

  @override
  String get commonRecorded => 'Tercatat';

  @override
  String commonDayCount(int count) {
    return '$count hari';
  }

  @override
  String get commonLoadFailed => 'Tidak dapat memuat';

  @override
  String get tutorialBack => 'Kembali';

  @override
  String get tutorialNext => 'Berikutnya';

  @override
  String get tutorialDone => 'Selesai';

  @override
  String get tutorialHelpIconTitle =>
      'Ketuk \"?\" untuk melihat cara penggunaan';

  @override
  String get privacyPolicyTitle => 'Kebijakan Privasi';

  @override
  String get homeTutorialWelcomeTitle =>
      'Terima kasih telah memasang aplikasi ini';

  @override
  String get homeTutorialWelcomeBody =>
      'Aplikasi ini memudahkan Anda mengumpulkan bahan buku harian, seperti catatan aktivitas, foto, dan catatan, sehingga Anda bisa menulis buku harian dengan mudah.\n\nBerikut penjelasan singkat setiap fitur, satu per satu.';

  @override
  String get homeTutorialCreateTitle => 'Tombol buat';

  @override
  String get homeTutorialCreateBody =>
      'Di tab Buku harian, tombol ini membuka layar buat buku harian; di tab Catatan, membuka layar buat catatan.';

  @override
  String get homeTutorialDiaryTabTitle => 'Tab Buku harian';

  @override
  String get homeTutorialDiaryTabBody =>
      'Buku harian yang Anda buat akan muncul di sini.';

  @override
  String get homeTutorialMemoTabTitle => 'Tab Catatan';

  @override
  String get homeTutorialMemoTabBody =>
      'Catat dengan santai apa pun yang terlintas di pikiran. Catatan ini juga bisa jadi bahan saat menulis buku harian.';

  @override
  String get homeCalendar => 'Kalender';

  @override
  String get homeTutorialCalendarBody => 'Lihat buku harian Anda di kalender.';

  @override
  String get homeActivityHistory => 'Riwayat aktivitas';

  @override
  String get homeTutorialHistoryBody =>
      'Lihat catatan aktivitas Anda di peta dan linimasa.';

  @override
  String get homeMenu => 'Menu';

  @override
  String get homeTutorialMenuBody =>
      'Membuka layar seperti Pengaturan dan Hubungi kami.';

  @override
  String get homeMap => 'Peta';

  @override
  String get homeTabDiary => 'Buku harian';

  @override
  String get homeTabMemo => 'Catatan';

  @override
  String get homeNoDiaries =>
      'Belum ada buku harian\nGunakan tombol di kanan bawah untuk membuatnya';

  @override
  String get homeNoDiariesThisMonth =>
      'Belum ada buku harian bulan ini\nGunakan tombol di kanan bawah untuk membuatnya';

  @override
  String get homeTrailMessage =>
      'Setiap hari yang Anda tulis\nperlahan menjadi jejak Anda';

  @override
  String homeMonthStart(String month) {
    return 'Awal $month';
  }

  @override
  String get homeCreateDiary => 'Buat buku harian';

  @override
  String get homeWriteDiary => 'Tulis buku harian';

  @override
  String get homeAddMemo => 'Tambah catatan';

  @override
  String get calendarTutorialBody =>
      'Hari yang ada buku hariannya menampilkan judulnya.\nKetuk untuk melihat buku harian hari itu.\nJika ada beberapa di hari yang sama, jumlahnya ditampilkan, seperti \"+1\".';

  @override
  String get commonBack => 'Kembali';

  @override
  String get calendarToday => 'Hari ini';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Buku harian $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return '$count lainnya';
  }

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Hapus';

  @override
  String get diaryWrittenByAi => 'Ditulis oleh AI';

  @override
  String get diaryWrittenByMe => 'Ditulis sendiri';

  @override
  String get diaryDeleteTitle => 'Hapus buku harian ini?';

  @override
  String get diaryDeleteMessage =>
      'Buku harian yang dihapus tidak dapat dikembalikan.';

  @override
  String get commonSaveFailed => 'Gagal menyimpan';

  @override
  String get diaryUpdated => 'Buku harian diperbarui';

  @override
  String get diaryEditTitle => 'Edit buku harian';

  @override
  String diaryOfDate(String date) {
    return 'Buku harian $date';
  }

  @override
  String get diaryTitleLabel => 'Judul';

  @override
  String get diaryBodyLabel => 'Isi';

  @override
  String get diarySaveChanges => 'Simpan perubahan';

  @override
  String get memoEditTitle => 'Edit catatan';

  @override
  String get memoHint => 'Sepatah kata tentang kejadian atau perasaan hari ini';

  @override
  String get memoDateTimeLabel => 'Tanggal dan waktu';

  @override
  String get commonChange => 'Ubah';

  @override
  String get commonSave => 'Simpan';

  @override
  String get memoAdd => 'Tambah';

  @override
  String get memoEmpty =>
      'Belum ada catatan\nGunakan tombol di kanan bawah untuk menambahkan';

  @override
  String get memoSearchHint => 'Cari catatan';

  @override
  String get memoNoMatch => 'Tidak ada catatan yang cocok';

  @override
  String get memoEmptyThisMonth =>
      'Belum ada catatan bulan ini\nGunakan tombol di kanan bawah untuk menambahkan';

  @override
  String get memoDeleteTitle => 'Hapus catatan ini?';

  @override
  String get memoDeleteMessage =>
      'Catatan yang dihapus tidak dapat dikembalikan.';

  @override
  String get commonDeleteAction => 'Hapus';

  @override
  String get memoEditAction => 'Edit';

  @override
  String get inquiryCategoryBug => 'Masalah';

  @override
  String get inquiryCategoryRequest => 'Permintaan';

  @override
  String get inquiryCategoryOther => 'Lainnya';

  @override
  String get inquirySent => 'Terkirim. Terima kasih!';

  @override
  String get inquiryTooMany =>
      'Anda telah mencapai batas pengiriman. Silakan coba lagi nanti.';

  @override
  String get inquirySendFailed =>
      'Tidak dapat mengirim. Periksa koneksi Anda dan coba lagi.';

  @override
  String get inquiryTitle => 'Hubungi kami';

  @override
  String get inquiryLoadFailed => 'Tidak dapat memuat pesan';

  @override
  String get inquiryIntro =>
      'Kirimkan laporan masalah dan permintaan Anda.\n\nIsi yang Anda kirim akan kami gunakan untuk memperbaiki aplikasi.\nJika ada balasan, balasan akan muncul di layar ini (jika aplikasi dihapus, pesan tidak dapat dilihat lagi).\nPengembang adalah orang Jepang, jadi balasan mungkin dalam bahasa Inggris sederhana atau bahasa Jepang.';

  @override
  String get inquiryFromDeveloper => 'Balasan dari pengembang';

  @override
  String get inquiryYou => 'Anda';

  @override
  String get inquiryHint => 'Tulis pesan Anda';

  @override
  String get inquirySend => 'Kirim';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsPointsGame => 'Poin & game';

  @override
  String get settingsPointsGameSubtitle =>
      'Poin dari game dapat ditukar dengan token';

  @override
  String get settingsXSection => 'Postingan X';

  @override
  String get settingsXPostList => 'Daftar postingan X';

  @override
  String get settingsXPostListSubtitle =>
      'Lihat, hapus, dan edit postingan yang disimpan, atau ubah tanggal dan waktunya';

  @override
  String get settingsXImport => 'Impor arsip X';

  @override
  String get settingsXImportSubtitle =>
      'Impor postingan lama dari arsip yang diunduh dari X';

  @override
  String get settingsXImported => 'Postingan X yang diimpor';

  @override
  String get settingsXImportedSubtitle =>
      'Lihat, hapus, dan edit postingan lama yang diimpor, atau ubah tanggal dan waktunya';

  @override
  String get settingsXRecall => 'Notifikasi postingan (tweet) lama';

  @override
  String get settingsXRecallSubtitle =>
      'Dapatkan notifikasi harian tentang postingan (tweet) lama yang diimpor';

  @override
  String get settingsLocationPermission => 'Izinkan akses lokasi';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Diperlukan untuk mencatat riwayat aktivitas';

  @override
  String get settingsRecord => 'Catat riwayat aktivitas';

  @override
  String get settingsRecordSubtitle =>
      'Hanya mencatat lokasi dan aktivitas selama aktif';

  @override
  String get settingsActivity => 'Catat cara bepergian (aktivitas fisik)';

  @override
  String get settingsActivitySubtitle =>
      'Mencatat apakah Anda berjalan kaki, bersepeda, naik kendaraan, dll.';

  @override
  String get settingsWidget =>
      'Tampilkan tombol riwayat aktivitas di layar utama';

  @override
  String get settingsWidgetShown => 'Ditampilkan di layar utama';

  @override
  String get settingsWidgetSubtitle =>
      'Nyalakan atau matikan pencatatan langsung dari layar utama';

  @override
  String get settingsHide => 'Sembunyikan';

  @override
  String get settingsShow => 'Tampilkan';

  @override
  String get settingsSupport => 'Dukungan';

  @override
  String get settingsNewReply => 'Ada balasan baru';

  @override
  String get settingsInquirySubtitle => 'Kirim laporan masalah dan permintaan';

  @override
  String get settingsPrivacySubtitle =>
      'Informasi yang kami kumpulkan dan penggunaannya';

  @override
  String get settingsTutorialAgain => 'Lihat panduan lagi';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Menampilkan lagi penjelasan setiap layar';

  @override
  String settingsVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'Lihat panduan\nlagi?';

  @override
  String get settingsTutorialConfirmMessage =>
      'Panduan dimulai saat Anda kembali ke beranda.\nPanduan layar lain juga akan muncul lagi saat Anda membukanya.';

  @override
  String get settingsTutorialConfirmButton => 'Lihat';

  @override
  String get settingsRecordFailed =>
      'Tidak dapat mulai mencatat. Izinkan akses lokasi.';

  @override
  String get settingsAllowInDeviceSettings => 'Izinkan di pengaturan perangkat';

  @override
  String get settingsChangeInDeviceSettings => 'Ubah di pengaturan perangkat';

  @override
  String get settingsLocationAllowHelp =>
      'Pencatatan tidak dapat dimulai karena akses lokasi belum diizinkan. Di pengaturan perangkat, buka Izin → Lokasi lalu pilih \"Izinkan hanya saat aplikasi digunakan\".\n\nDengan pilihan ini, pencatatan tetap berjalan meskipun aplikasi ditutup.';

  @override
  String get settingsLocationRevokeHelp =>
      'Matikan akses lokasi di pengaturan perangkat: atur Izin → Lokasi menjadi \"Jangan izinkan\". Jika dimatikan, riwayat aktivitas tidak dapat dicatat.';

  @override
  String get commonClose => 'Tutup';

  @override
  String get settingsOpenSettings => 'Buka pengaturan';

  @override
  String get settingsActivityAllowHelp =>
      'Aktifkan akses aktivitas fisik di pengaturan perangkat: atur Izin → Aktivitas fisik menjadi \"Izinkan\".';

  @override
  String get settingsActivityRevokeHelp =>
      'Matikan akses aktivitas fisik di pengaturan perangkat: atur Izin → Aktivitas fisik menjadi \"Jangan izinkan\". Riwayat aktivitas tetap bisa digunakan; cara bepergian akan diperkirakan dari kecepatan.';

  @override
  String get settingsWidgetAddTitle => 'Tambahkan dari layar utama';

  @override
  String get settingsWidgetAddHelp =>
      'Tekan lama area kosong di layar utama, lalu tambahkan tombol \"Riwayat aktivitas\" aplikasi ini dari daftar widget.';

  @override
  String get settingsWidgetRemoveTitle => 'Hapus dari layar utama';

  @override
  String get settingsWidgetRemoveHelp =>
      'Tekan lama tombol riwayat aktivitas di layar utama lalu pilih \"Hapus\".';

  @override
  String get planAiUsage => 'Penggunaan AI';

  @override
  String get usageQuotaUsedUp =>
      'Kuota bulan ini sudah habis. Kuota akan pulih di awal bulan depan.';

  @override
  String get usageQuotaPointsHint =>
      'Kumpulkan poin di game lalu tukarkan dengan token di halaman poin agar bisa terus digunakan.';

  @override
  String get usageSeePoints => 'Lihat poin & token';

  @override
  String get usageNotLoaded => 'Belum dapat mengambil penggunaan bulan ini';

  @override
  String get usageThisMonth => 'Penggunaan AI bulan ini';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit token';
  }

  @override
  String usageResetsOn(String date) {
    return 'Direset pada $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Token dari poin: sisa $count';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Dipakai setelah kuota gratis bulanan habis)';

  @override
  String get aiGeminiFeature =>
      'Model cepat yang memakai sedikit token. Jika sementara tidak tersedia, misalnya saat banyak pengguna, aplikasi akan menunggu sebentar lalu mencoba lagi secara otomatis.';

  @override
  String get aiGeminiWriting =>
      'Cenderung setia pada kejadian di buku harian dan jarang menambahkan hal yang tidak ada. Untuk periode panjang, bagian akhirnya bisa mirip dengan teks buku harian aslinya.';

  @override
  String get aiGeminiData =>
      'Isi buku harian yang dikirim tidak digunakan untuk melatih model Google (bisa disimpan selama jangka waktu tertentu untuk memeriksa penyalahgunaan).';

  @override
  String get aiGptFeature =>
      'Model kecil dari OpenAI. Jarang keliru soal tanggal atau kejadian, dan diperkirakan memakai lebih banyak token daripada Gemini.';

  @override
  String get aiGptWriting =>
      'Cenderung menulis teks yang lancar dan saling terhubung. Kadang menambahkan kalimat yang tidak ada di buku harian, jadi periksa sebelum menyimpan.';

  @override
  String get aiGptData =>
      'Isi buku harian yang dikirim tidak digunakan untuk melatih model OpenAI (bisa disimpan hingga 30 hari untuk memeriksa penyalahgunaan).';

  @override
  String aiModelWritesWith(String model) {
    return 'Menulis dengan $model';
  }

  @override
  String get aiDifferenceTitle => 'Perbedaan Gemini dan GPT';

  @override
  String get aiSeePrivacyPolicy => 'Lihat Kebijakan Privasi untuk detailnya';

  @override
  String get aiFeature => 'Ciri khas';

  @override
  String get aiWritingStyle => 'Hasil tulisan';

  @override
  String get aiDataHandling => 'Penanganan buku harian yang dikirim';

  @override
  String get aiChooseAi => 'AI yang digunakan';

  @override
  String get aiSeeDifference => 'Lihat perbedaan';

  @override
  String get aiBlockedGeneric =>
      'Pilihan Anda mungkin berisi konten yang tidak dapat dikirim ke AI (misalnya meminta cara melakukan tindakan ilegal atau kekerasan). Periksa kembali yang Anda pilih.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources mungkin berisi konten yang tidak dapat dikirim ke AI (misalnya meminta cara melakukan tindakan ilegal atau kekerasan). Periksa kembali isinya.';
  }

  @override
  String get aiBlockedJoin => ' dan ';

  @override
  String get aiBlockedNote => '\"Hal lain yang ingin ditambahkan\"';

  @override
  String get aiBlockedCustom => '\"Instruksi penulisan\"';

  @override
  String get aiBlockedMemos => '\"Catatan\"';

  @override
  String get aiBlockedPosts => '\"Postingan X\" yang dipilih';

  @override
  String get aiBlockedTimeline => '\"Riwayat aktivitas\" yang dipilih';

  @override
  String get aiBlockedDiaries => 'Isi \"buku harian\" yang dipilih';

  @override
  String get aiBlockedMessage => '\"Pesan\" yang dikirim';

  @override
  String get pointsTitle => 'Poin & game';

  @override
  String get pointsTutorialBody =>
      'Poin yang Anda kumpulkan dari bermain game dapat ditukar dengan \"token\" yang dipakai AI untuk menulis buku harian.\n\nDi layar ini, Anda dapat menautkan aplikasi ke akun.';

  @override
  String get pointsTutorialHelp =>
      'Detail poin dan token bisa dilihat kapan saja dari \"?\" di kanan atas.';

  @override
  String get pointsHowTo => 'Cara kerja poin dan token';

  @override
  String get pointsPlayGames => 'Main game untuk kumpulkan poin';

  @override
  String get pointsNeedAccount => 'Anda perlu akun untuk mengumpulkan poin.';

  @override
  String get pointsExchangeInfo =>
      'Poin dapat ditukar dengan \"token\" yang dipakai AI untuk menulis buku harian.';

  @override
  String get pointsEarnByPlaying => 'Poin didapat dengan bermain game.';

  @override
  String get pointsOpenFailed => 'Tidak dapat membuka halaman';

  @override
  String get pointsLinked => 'Tertaut ke akun';

  @override
  String get pointsBalanceNotLoaded => 'Belum dapat mengambil saldo token';

  @override
  String pointsBalance(String count) {
    return 'Saldo token: $count';
  }

  @override
  String get pointsExchange => 'Tukar poin';

  @override
  String get pointsUnlinkDevice => 'Lepas tautan perangkat ini';

  @override
  String get pointsUnlinkTitle => 'Lepas tautan?';

  @override
  String get pointsUnlinkMessage =>
      'Perangkat ini tidak bisa lagi memakai token akun Anda. Saldo token tetap ada di akun. Perangkat ini juga akan hilang dari daftar perangkat di halaman poin.';

  @override
  String get pointsCancelAction => 'Batal';

  @override
  String get pointsUnlinkConfirm => 'Lepas tautan';

  @override
  String get pointsLinkAccount => 'Tautkan ke akun';

  @override
  String get pointsCodeExpired =>
      'Kode sudah kedaluwarsa. Silakan buat kode baru.';

  @override
  String get pointsCodeFailed =>
      'Tidak dapat membuat kode. Periksa koneksi Anda dan coba lagi.';

  @override
  String get pointsStep1 => 'Buat kode 6 digit dengan tombol di bawah';

  @override
  String get pointsStep2 =>
      'Masuk ke halaman poin (buat akun jika belum punya) lalu masukkan kodenya';

  @override
  String get pointsStep3 =>
      'Di layar konfirmasi, pastikan ini perangkat Anda lalu tautkan';

  @override
  String get pointsGetCode => 'Buat kode';

  @override
  String get pointsOpenPage => 'Buka halaman poin';

  @override
  String get pointsEnterCode => 'Masuk ke halaman poin dan masukkan kode ini.';

  @override
  String get pointsCopyCode => 'Salin kode';

  @override
  String get pointsCodeValid => 'Kode berlaku selama 10 menit. ';

  @override
  String get pointsCodeNote =>
      'Layar ini akan berganti otomatis setelah penautan selesai. Jangan memasukkan kode yang bukan Anda buat sendiri.';

  @override
  String get pointsOpenAndLink => 'Buka halaman poin dan tautkan';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Kode $digits';
  }

  @override
  String get guideStep1Title => 'Buat akun di halaman poin';

  @override
  String get guideStep1Body =>
      'Ketuk \"Buka halaman poin\" untuk membukanya.\nBuat akun di sana.';

  @override
  String get guideStep2Title => 'Kumpulkan poin di game';

  @override
  String get guideStep2Body =>
      'Mainkan game buatan pengembang aplikasi ini dengan akun yang sama untuk mengumpulkan poin.\nDaftar game ada di halaman poin.';

  @override
  String get guideStep3Title => 'Tukar poin dengan token';

  @override
  String get guideStep3Body =>
      'Poin bisa ditukar dengan token di halaman poin.';

  @override
  String get guideStep4Title => 'Buat kode di aplikasi';

  @override
  String get guideStep4Body =>
      'Di layar \"Poin & game\" aplikasi ini, ketuk \"Buat kode\" untuk menampilkan kode 6 digit.\nKode berlaku selama 10 menit.';

  @override
  String get guideStep5Title => 'Masukkan kode di halaman poin';

  @override
  String get guideStep5Body =>
      'Masuk ke halaman poin dan masukkan kode untuk menautkan aplikasi ini ke akun Anda.';

  @override
  String get guideStep6Title => 'Token siap digunakan';

  @override
  String get guideStep6Body =>
      'Setelah tertaut, saldo token akan muncul di layar ini.';

  @override
  String get guideIntro =>
      'Poin didapat dengan bermain game.\nPoin dapat ditukar dengan \"token\" yang dipakai AI untuk menulis buku harian.\nAnda perlu akun untuk mengumpulkan poin.';
}
