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
      'Pengembang aplikasi ini adalah orang Jepang, jadi kami tidak dapat menjamin kualitas teks yang ditulis AI dalam bahasa Indonesia. Anda dapat mengubah bahasa di Pengaturan, pada \"Bahasa\".';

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
  String get tutorialSkip => 'Lewati';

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
  String get settingsAdPrivacy => 'Setelan privasi iklan';

  @override
  String get settingsAdPrivacySubtitle => 'Ubah persetujuan untuk iklan';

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
  String get settingsLocationAllowHelpIos =>
      'Pencatatan tidak bisa dilakukan karena akses lokasi tidak diizinkan. Ketuk \"Buka pengaturan\", lalu di \"Lokasi\" pada layar yang muncul, pilih untuk mengizinkan saat aplikasi digunakan atau selalu.\n\nJika selalu diizinkan, pencatatan tetap berjalan meskipun aplikasi ditutup sepenuhnya.';

  @override
  String get settingsLocationRevokeHelpIos =>
      'Matikan akses lokasi di Pengaturan perangkat. Ketuk \"Buka pengaturan\", lalu di \"Lokasi\" pada layar yang muncul, pilih untuk tidak mengizinkan. Jika dimatikan, riwayat aktivitas tidak bisa dicatat.';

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
      'Model cepat yang memakai sedikit token saat fotonya sedikit. Jika fotonya banyak, GPT bisa memakai lebih sedikit. Jika sementara tidak tersedia, misalnya saat banyak pengguna, aplikasi akan menunggu sebentar lalu mencoba lagi secara otomatis.';

  @override
  String get aiGeminiWriting =>
      'Cenderung setia pada kejadian di buku harian dan jarang menambahkan hal yang tidak ada. Untuk periode panjang, bagian akhirnya bisa mirip dengan teks buku harian aslinya.';

  @override
  String get aiGeminiData =>
      'Isi buku harian yang dikirim tidak digunakan untuk melatih model Google (bisa disimpan selama jangka waktu tertentu untuk memeriksa penyalahgunaan).';

  @override
  String get aiGptFeature =>
      'Model dari OpenAI. AI dari perusahaan yang berbeda dengan Gemini, dan gaya menulisnya pun berbeda. Jika fotonya banyak, token yang dipakai bisa lebih sedikit daripada Gemini.';

  @override
  String get aiGptWriting =>
      'Gaya menulisnya berbeda dari Gemini. Kadang menambahkan kalimat yang tidak ada di buku harian, jadi periksa sebelum menyimpan.';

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

  @override
  String get shareSaved => 'Tersimpan';

  @override
  String get sharePickDateTime => 'Silakan pilih tanggal dan waktu';

  @override
  String get shareConfirmTitle => 'Periksa postingan';

  @override
  String get shareText => 'Teks';

  @override
  String get shareTextUnavailable => '(Tidak dapat diambil)';

  @override
  String get sharePickDateTimeButton => 'Pilih tanggal dan waktu';

  @override
  String get shareEditTitle => 'Edit postingan';

  @override
  String get sharePostContent => 'Isi postingan';

  @override
  String get shareDate => 'Tanggal';

  @override
  String get shareTime => 'Waktu';

  @override
  String get commonSaveAction => 'Simpan';

  @override
  String get shareNoFuture => 'Tidak dapat memilih waktu di masa depan';

  @override
  String get commonCouldNotSave => 'Tidak dapat menyimpan';

  @override
  String get commonCouldNotDelete => 'Tidak dapat menghapus';

  @override
  String get shareListTutorialBody =>
      'Postingan yang Anda bagikan dari X dan simpan muncul di sini.\n\nAnda juga dapat mengedit, mengubah tanggal dan waktu, atau menghapusnya.';

  @override
  String get shareListTutorialHelp =>
      'Cara berbagi dari X bisa dilihat kapan saja dari \"?\" di kanan atas.';

  @override
  String get shareHowTo => 'Cara berbagi dari X';

  @override
  String get shareLoadFailed => 'Tidak dapat memuat postingan';

  @override
  String get shareEmpty => 'Tidak ada postingan X yang disimpan';

  @override
  String get shareNoText => '(Tanpa teks)';

  @override
  String get shareDeleted => 'Postingan dihapus';

  @override
  String get shareDeleteTitle => 'Hapus postingan ini?';

  @override
  String get shareGuide1Title =>
      'Buka postingan yang ingin disimpan di aplikasi X';

  @override
  String get shareGuide1Body =>
      'Tampilkan postingan yang ingin dijadikan bahan buku harian di aplikasi X.';

  @override
  String get shareGuide2Title => 'Ketuk tombol \"Bagikan\" pada postingan';

  @override
  String get shareGuide2Body =>
      'Dari tombol di bawah postingan, ketuk yang paling kanan dengan bentuk seperti ini.';

  @override
  String get shareGuide3Title => 'Pilih aplikasi ini dari daftar berbagi';

  @override
  String shareGuide3Body(String appName) {
    return 'Pilih \"$appName\" dari daftar berbagi.\nJika tidak ada, perluas daftar aplikasi dengan \"Lainnya\" atau pilihan serupa.';
  }

  @override
  String get shareGuide4Title => 'Periksa isi postingan';

  @override
  String get shareGuide4Body =>
      'Aplikasi ini terbuka dan menampilkan \"Periksa postingan\".\nPastikan teks postingannya benar.';

  @override
  String get shareGuide5Title => 'Pilih tanggal dan waktu';

  @override
  String get shareGuide5Body =>
      'Ketuk \"Pilih tanggal dan waktu\" lalu pilih kapan postingan ini disimpan.\nSaat menulis buku harian, postingan dipakai sesuai waktu yang dipilih.';

  @override
  String get shareGuide6Title => 'Ketuk OK untuk menyimpan';

  @override
  String get shareGuide6Body =>
      'Postingan yang disimpan muncul di layar \"Daftar postingan X\".\nDari sini Anda bisa menghapus, mengedit, atau mengubah tanggal dan waktunya.';

  @override
  String get shareGuideIntro =>
      'Simpan postingan X di aplikasi ini dan jadikan bahan buku harian.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours jam $minutes mnt';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get tlUnknownPlace => 'Tidak dapat mengambil nama tempat';

  @override
  String tlEstimated(String name) {
    return '$name (perkiraan)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (koneksi gagal)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (tidak ditemukan; Anda juga bisa menambahkannya sendiri)';
  }

  @override
  String get tlMove => 'Perpindahan';

  @override
  String tlMoveBy(String mode) {
    return 'Berpindah: $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Berpindah: $mode (perkiraan)';
  }

  @override
  String tlAbout(String distance) {
    return 'sekitar $distance';
  }

  @override
  String get tlRecordingOff => 'Pencatatan aktivitas mati';

  @override
  String get transportWalk => 'jalan kaki';

  @override
  String get transportBicycle => 'sepeda';

  @override
  String get transportVehicle => 'kendaraan';

  @override
  String get transportCar => 'mobil';

  @override
  String get transportBus => 'bus';

  @override
  String get transportTrain => 'kereta';

  @override
  String get transportOther => 'lainnya';

  @override
  String get permLater => 'Nanti';

  @override
  String get activityPermTitle => 'Tentang akses aktivitas fisik';

  @override
  String get activityPermBody =>
      'Untuk mencatat cara bepergian secara otomatis, seperti berjalan, bersepeda, atau naik kendaraan, aplikasi memakai informasi \"aktivitas fisik\" perangkat.\n\nPilih \"Izinkan\" pada konfirmasi berikutnya.\n\nRiwayat aktivitas tetap bisa dipakai tanpa izin ini. Dalam hal itu, cara bepergian diperkirakan dari kecepatan.';

  @override
  String get locationPermTitle => 'Tentang penggunaan lokasi';

  @override
  String get locationPermBody =>
      'Selama \"Catat riwayat aktivitas\" aktif, aplikasi mengambil lokasi di latar belakang, meskipun aplikasi ditutup.\n\nLokasi dipakai untuk membuat catatan tempat singgah dan perpindahan (riwayat aktivitas), dan disimpan di perangkat. Riwayat aktivitas bisa dipakai sebagai bahan saat meminta AI menulis buku harian.\n\nRiwayat aktivitas hanya dikirim ke layanan AI saat Anda memilihnya sebagai bahan dan meminta AI menulis buku harian. Jika tidak dipilih, tidak dikirim.\n\nSelama pencatatan, notifikasi menampilkan \"Mencatat lokasi Anda\". Anda dapat mematikannya kapan saja di Pengaturan.\n\nIzinkan akses lokasi pada konfirmasi berikutnya.\n• Jika memilih \"Saat aplikasi digunakan\", pencatatan tetap berjalan meskipun aplikasi ditutup.\n• Jika tidak ingin lokasi diambil saat aplikasi tidak dibuka, pilih \"Hanya kali ini\" (pencatatan berhenti saat aplikasi ditutup).';

  @override
  String get locationPermBodyIos =>
      'Selama akses lokasi diizinkan, aplikasi mengambil lokasi di latar belakang, meskipun aplikasi ditutup.\n\nLokasi dipakai untuk membuat catatan tempat singgah dan perpindahan (riwayat aktivitas), dan disimpan di perangkat. Riwayat aktivitas bisa dipakai sebagai bahan saat meminta AI menulis buku harian.\n\nRiwayat aktivitas hanya dikirim ke layanan AI saat Anda memilihnya sebagai bahan dan meminta AI menulis buku harian. Jika tidak dipilih, tidak dikirim.\n\nSelama pencatatan, tanda di bagian atas layar menunjukkan bahwa lokasi sedang digunakan. Untuk menghentikan pencatatan, ubah akses lokasi aplikasi ini menjadi tidak diizinkan di Pengaturan perangkat.\n\nIzinkan akses lokasi pada konfirmasi berikutnya.\n• Jika memilih \"Izinkan Saat Menggunakan App\", pencatatan tetap berjalan meskipun aplikasi ditutup.\n• Setelah itu, mungkin muncul pertanyaan apakah ingin mengubah ke \"Selalu Izinkan\". Dengan \"Selalu Izinkan\", pencatatan tetap berjalan meskipun aplikasi ditutup sepenuhnya.\n• Jika tidak ingin lokasi diambil saat aplikasi tidak dibuka, pilih \"Izinkan Sekali\" (pencatatan berhenti saat aplikasi ditutup).';

  @override
  String get permAgreeContinue => 'Setuju dan lanjutkan';

  @override
  String get recordStartTitle => 'Catat riwayat aktivitas?';

  @override
  String get recordStartBody =>
      'Jika diaktifkan, catatan tempat singgah dan perpindahan (riwayat aktivitas) disimpan di perangkat. Pencatatan tetap berjalan meskipun aplikasi ditutup (jika Anda memilih \"Saat aplikasi digunakan\" saat memberi izin).\n\nSelama pencatatan, notifikasi menampilkan \"Mencatat lokasi Anda\". Anda dapat mematikannya kapan saja lewat \"Catat riwayat aktivitas\" di Pengaturan.\n\nJika memilih \"Nanti\", tidak ada yang dicatat. Anda dapat mengaktifkannya kapan saja di Pengaturan.';

  @override
  String get recordTurnOn => 'Aktifkan pencatatan';

  @override
  String get notifRecording => 'Mencatat lokasi Anda';

  @override
  String placeFloor(String floors) {
    return 'Lantai $floors';
  }

  @override
  String placeBasement(String floors) {
    return 'Basemen $floors';
  }

  @override
  String get placeCatStation => 'Stasiun';

  @override
  String get placeCatCafe => 'Kafe';

  @override
  String get placeCatRestaurant => 'Restoran';

  @override
  String get placeCatFastFood => 'Makanan cepat saji';

  @override
  String get placeCatBar => 'Bar';

  @override
  String get placeCatPub => 'Pub';

  @override
  String get placeCatConvenience => 'Minimarket';

  @override
  String get placeCatSupermarket => 'Supermarket';

  @override
  String get placeCatDepartmentStore => 'Department store';

  @override
  String get placeCatMall => 'Mal';

  @override
  String get placeCatBakery => 'Toko roti';

  @override
  String get placeCatBooks => 'Toko buku';

  @override
  String get placeCatClothes => 'Toko pakaian';

  @override
  String get placeCatHairdresser => 'Salon rambut';

  @override
  String get placeCatChemist => 'Toko obat';

  @override
  String get placeCatPharmacy => 'Apotek';

  @override
  String get placeCatHospital => 'Rumah sakit';

  @override
  String get placeCatClinic => 'Klinik';

  @override
  String get placeCatDentist => 'Dokter gigi';

  @override
  String get placeCatSchool => 'Sekolah';

  @override
  String get placeCatUniversity => 'Universitas';

  @override
  String get placeCatLibrary => 'Perpustakaan';

  @override
  String get placeCatBank => 'Bank';

  @override
  String get placeCatPostOffice => 'Kantor pos';

  @override
  String get placeCatCinema => 'Bioskop';

  @override
  String get placeCatWorship => 'Tempat ibadah';

  @override
  String get placeCatFuel => 'SPBU';

  @override
  String get placeCatHotel => 'Hotel';

  @override
  String get placeCatMuseum => 'Museum';

  @override
  String get placeCatAttraction => 'Tempat wisata';

  @override
  String get placeCatPark => 'Taman';

  @override
  String get placeCatGym => 'Pusat kebugaran';

  @override
  String get placeCatSports => 'Pusat olahraga';

  @override
  String get placeCatShop => 'Toko';

  @override
  String get placeCatOffice => 'Kantor';

  @override
  String get mapWidgetAskTitle => 'Tampilkan tombol di layar utama?';

  @override
  String get mapWidgetAskBody =>
      'Anda dapat menampilkan tombol untuk menyalakan atau mematikan pencatatan di layar utama.\nDengan itu, Anda bisa mengubahnya langsung.\n\nAnda juga bisa menambahkannya nanti dari Pengaturan.';

  @override
  String get mapDontShow => 'Jangan tampilkan';

  @override
  String get mapTutorialBody =>
      'Peta menampilkan lokasi saat ini dan rute pada hari yang dipilih.\n* Izin lokasi diperlukan untuk mencatat riwayat aktivitas.';

  @override
  String get mapTimeline => 'Linimasa';

  @override
  String get mapTimelineTutorialBody =>
      'Di sini tercantum tempat singgah dan perpindahan hari itu.\nRiwayat aktivitas tidak selalu akurat, jadi Anda bisa memperbaiki nama tempat dan cara bepergian dengan tombol pensil.\nInformasi linimasa ini bisa dipakai saat meminta AI menulis buku harian.';

  @override
  String mapStayNumber(int number) {
    return 'Singgah ke-$number';
  }

  @override
  String get mapNoHistory => 'Tidak ada riwayat aktivitas hari ini';

  @override
  String get mapDeleteStayTitle => 'Hapus singgah ini?';

  @override
  String get mapDeleteMoveTitle => 'Hapus perpindahan ini?';

  @override
  String get mapDeleteMessage =>
      'Data lokasi pada waktu itu juga akan dihapus dari perangkat. Tidak dapat dibatalkan.';

  @override
  String get mapEditTransport => 'Edit cara bepergian';

  @override
  String get mapEditPlace => 'Edit tempat';

  @override
  String get mapPlacesLoading =>
      'Sedang mengambil tempat yang dikunjungi. Mohon tunggu.';

  @override
  String get mapChoosePlace => 'Pilih tempat yang dikunjungi';

  @override
  String get mapNotInList => 'Tidak ada di daftar';

  @override
  String mapKeepName(String name) {
    return 'Tetap \"$name\"';
  }

  @override
  String get mapEnterManually => 'Ketik sendiri';

  @override
  String get mapResetAuto => 'Kembali ke otomatis';

  @override
  String get mapOsmCredit => 'Data tempat: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Koneksi gagal';

  @override
  String get mapPlacesFailedBody =>
      'Tidak dapat mengambil tempat yang dikunjungi.\nCoba lagi saat terhubung ke internet.';

  @override
  String get mapRetry => 'Coba lagi';

  @override
  String get mapRegisterTitle => 'Daftarkan tempat ini?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'Jika didaftarkan, nama yang tersimpan berubah menjadi \"$name\".\nJika tidak, hanya singgah ini yang menjadi \"$name\".';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'Mulai sekarang, \"$name\" akan ditampilkan setiap kali Anda mengunjungi tempat ini.\nJika tidak, hanya singgah ini yang menjadi \"$name\", dan lain kali tempat akan dicari lagi.';
  }

  @override
  String get commonNo => 'Tidak';

  @override
  String get commonYes => 'Ya';

  @override
  String get mapChooseTransport => 'Pilih cara bepergian';

  @override
  String get mapWriteOwnText => 'Tulis deskripsi sendiri';

  @override
  String get mapTransportExample => 'Contoh: Naik mobil Budi';

  @override
  String get mapResetEstimate => 'Kembali ke perkiraan otomatis';

  @override
  String get mapEditMoveText => 'Edit deskripsi perpindahan';

  @override
  String get mapEditPlaceName => 'Edit nama tempat';

  @override
  String get mapPlaceExample => 'Contoh: Rumah, Kafe Biru';

  @override
  String get mapPreviousDay => 'Hari sebelumnya';

  @override
  String get mapNextDay => 'Hari berikutnya';

  @override
  String get mapPlacesFetching => 'Mengambil tempat yang dikunjungi…';

  @override
  String get mapSomePlacesFailed =>
      'Beberapa tempat yang dikunjungi tidak dapat diambil';

  @override
  String get xRecallNotifTitle => 'Postingan (tweet) lama Anda';

  @override
  String get xRecallNotifBody =>
      'Ini yang pernah Anda posting (tweet) dulu. Ketuk untuk melihat.';

  @override
  String get xRecallChannel => 'Postingan (tweet) lama';

  @override
  String get xFilterYear => 'Tahun';

  @override
  String get xFilterMonth => 'Bulan';

  @override
  String get xFilterDay => 'Hari';

  @override
  String get xFilterAll => 'Semua';

  @override
  String xDayNumber(int day) {
    return '$day';
  }

  @override
  String get xSearchHint => 'Cari postingan';

  @override
  String get xGuide1Title => 'Minta arsip di X';

  @override
  String get xGuide1Body =>
      'Di X, buka \"Setelan dan privasi\" → \"Akun Anda\" → \"Unduh arsip data Anda\".\nVerifikasi identitas lalu minta arsipnya.';

  @override
  String get xGuide2Title => 'Tunggu sampai siap';

  @override
  String get xGuide2Body =>
      'Menyiapkan arsip bisa memakan waktu sehari atau lebih.\nX akan mengirim notifikasi atau email saat siap.';

  @override
  String get xGuide3Title => 'Unduh arsipnya';

  @override
  String get xGuide3Body =>
      'Unduh arsip (file ZIP) dari layar yang sama.\nJika postingan banyak, file bisa besar. Perhatikan kuota data dan ruang kosong.';

  @override
  String get xGuide4Title => 'Ambil hanya tweets.js dari file ZIP';

  @override
  String get xGuide4Body =>
      'Buka file ZIP yang diunduh dengan aplikasi File di perangkat, lalu ambil hanya \"tweets.js\" dari folder \"data\".\nFile lain tidak dipakai. Mengekstrak semuanya bisa lama, jadi sebaiknya ambil \"tweets.js\" saja.';

  @override
  String get xGuide5Title => 'Pilih tweets.js di aplikasi ini';

  @override
  String get xGuide5Body =>
      'Di layar \"Impor arsip X\", ketuk \"Pilih tweets.js\" lalu pilih \"tweets.js\" yang sudah diambil.';

  @override
  String get xGuide6Title => 'Pilih tahun yang diimpor';

  @override
  String get xGuide6Body =>
      'Jumlah postingan yang ditemukan ditampilkan per tahun.\nPilih tahun lalu ketuk \"Impor\".\nMengimpor postingan yang sama lagi tidak akan membuat duplikat.';

  @override
  String get xGuideTitle => 'Cara mengimpor arsip';

  @override
  String get xGuideIntro =>
      'Di X, Anda bisa mengunduh file (arsip) berisi postingan lama.\nImpor ke aplikasi ini untuk menjadikan postingan lama sebagai bahan buku harian.';

  @override
  String get xGuideNote => 'Nama layar dan langkah di X bisa berubah.';

  @override
  String get xImportTutorialBody =>
      'Impor file postingan (tweet) lama yang diunduh dari X ke aplikasi ini.\n\nPostingan yang diimpor bisa dipakai sebagai bahan buku harian dan notifikasi harian.';

  @override
  String get xImportTutorialHelp =>
      'Cara mengimpor arsip bisa dilihat kapan saja dari \"?\" di kanan atas.';

  @override
  String get xNoPostsFound => 'Postingan tidak ditemukan. Pilih tweets.js.';

  @override
  String get xBadFormat => 'Ini bukan file tweets.js. Periksa filenya.';

  @override
  String xReadFailed(String error) {
    return 'Tidak dapat membaca file: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added postingan diimpor (dilewati karena sudah ada: $skipped)\nPeriode buku harian bisa dipilih mulai $date';
  }

  @override
  String xImportFailed(String error) {
    return 'Tidak dapat mengimpor: $error';
  }

  @override
  String get xChooseIn => 'Dari arsip yang diunduh dari X, pilih ';

  @override
  String get xChooseAfter => '.';

  @override
  String get xChooseFile => 'Pilih tweets.js';

  @override
  String get xSeeHowTo => 'Lihat cara mengimpor';

  @override
  String get xLoadingLarge => 'Memuat… (file besar butuh waktu)';

  @override
  String xFoundPosts(int count) {
    return 'Ditemukan $count postingan. Pilih tahun yang diimpor.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return 'Impor $count postingan';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'Hapus postingan ini?';

  @override
  String get xDeletePostBody =>
      'Hanya salinan di aplikasi yang dihapus. Postingan di X tetap ada.';

  @override
  String get xPost => 'Postingan';

  @override
  String get xNoText => '(Tanpa teks)';

  @override
  String get xPhotoCandidates =>
      'Foto adalah kandidat yang dicari dari tanggal dan waktu postingan. Jika salah, Anda bisa memilih ulang.';

  @override
  String get xPhotosChosen => 'Ini foto yang Anda pilih.';

  @override
  String get xResetPhotos => 'Kembali ke saran otomatis';

  @override
  String get xReply => 'Balasan';

  @override
  String xReplyTo(String name) {
    return 'Balasan untuk @$name';
  }

  @override
  String get xRetweet => 'Posting ulang';

  @override
  String get xQuote => 'Kutipan';

  @override
  String xImages(int count) {
    return '$count gambar';
  }

  @override
  String get xHasVideo => 'Ada video';

  @override
  String get xDeleteAllTitle => 'Hapus semua postingan yang diimpor?';

  @override
  String get xDeleteAllBody =>
      'Hanya salinan di aplikasi yang dihapus. Postingan di X dan file arsip tetap ada.';

  @override
  String get xDeleteAllConfirm => 'Hapus';

  @override
  String get xDeleteAll => 'Hapus semua';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'Tidak ada postingan yang diimpor';

  @override
  String get xNoMatch => 'Tidak ada postingan yang cocok';

  @override
  String get xRecallEmpty =>
      'Tidak ada postingan (tweet) untuk ditampilkan\nImpor dari \"Impor arsip X\" di Pengaturan';

  @override
  String get xRecallNoSameDay =>
      'Tidak ditemukan postingan (tweet) dari tanggal yang sama';

  @override
  String get xYearsAgoUnit => 'th';

  @override
  String xYearsAgoToday(int years) {
    return 'Hari ini $years tahun lalu';
  }

  @override
  String get xRecallMore => 'Postingan lainnya';

  @override
  String get xRecallRandom => 'Dipilih acak dari postingan lama';

  @override
  String get xRecallSettingsIntro =>
      'Dapatkan notifikasi harian tentang postingan (tweet) yang diimpor dari arsip X.\nKetuk untuk melihat postingan hari ini 1 tahun lalu, 2 tahun lalu… dan beberapa postingan acak.';

  @override
  String get xRecallNotImported =>
      'Notifikasi belum bisa dipakai karena arsip X belum diimpor.\nSetelah diimpor, Anda bisa mengaktifkan notifikasi harian.';

  @override
  String get xNotifyDaily => 'Beri tahu setiap hari';

  @override
  String get xNeedImport => 'Tersedia setelah mengimpor arsip X';

  @override
  String get xNotifyTime => 'Waktu notifikasi';

  @override
  String get xNotifNotReady =>
      'Notifikasi belum siap. Buka ulang aplikasi lalu coba lagi.';

  @override
  String get xNotifDenied =>
      'Notifikasi tidak diizinkan. Izinkan di pengaturan perangkat.';

  @override
  String get xNotifFailed =>
      'Tidak dapat mengatur notifikasi. Silakan coba lagi.';

  @override
  String get dcDiaryDate => 'Tanggal buku harian';

  @override
  String get dcDiaryDateBody => 'Pilih tanggal buku harian.';

  @override
  String get dcPeriod => 'Periode buku harian';

  @override
  String get dcPeriodBody =>
      'Pilih periode kejadian yang dijadikan buku harian.';

  @override
  String get dcModelTitle => 'AI yang digunakan';

  @override
  String get dcModelBody =>
      'Pilih AI yang menulis buku harian.\nKetuk \"Lihat perbedaan\" untuk detailnya.';

  @override
  String get dcUsageTitle => 'Penggunaan token';

  @override
  String get dcUsageBody =>
      'Menampilkan penggunaan bulan ini dan batasnya.\nJika kuota gratis bulanan habis, lihat cara melanjutkan di \"Poin & game\" pada Pengaturan.';

  @override
  String get dcPhotos => 'Foto';

  @override
  String get dcPhotosBody =>
      'Pilih foto untuk AI. AI menulis buku harian berdasarkan foto ini.\nFoto yang dipilih dikirim ke layanan AI.\nJangan pilih foto berisi informasi pribadi seperti alamat atau dokumen.\nLihat Kebijakan Privasi untuk detailnya.';

  @override
  String get dcSourcesTitle => 'Postingan X, catatan, dan riwayat aktivitas';

  @override
  String get dcSourcesBody =>
      'Pilih data yang diberikan ke AI saat menulis buku harian.\nYang dipilih akan dikirim ke layanan AI.\nRiwayat aktivitas berisi informasi lokasi seperti rumah.\nJangan pilih yang berisi informasi pribadi.';

  @override
  String get dcStyle => 'Gaya penulisan';

  @override
  String get dcStyleBody =>
      'Pilih cara AI menulis buku harian.\nSelain gaya blog atau poin-poin, Anda juga bisa menentukan sendiri.';

  @override
  String get dcLengthTitle => 'Perkiraan panjang';

  @override
  String get dcLengthBody =>
      'Anda bisa menentukan perkiraan panjang. Boleh juga dikosongkan.';

  @override
  String get dcNoteTitle => 'Hal lain untuk AI';

  @override
  String get dcNoteBody =>
      'Anda bisa memberi tahu AI lebih banyak tentang hari itu atau gaya penulisan yang diinginkan.';

  @override
  String get dcGenerateTitle => 'Minta AI menulis';

  @override
  String get dcGenerateBody =>
      'AI mulai menulis buku harian.\nJika perkiraan token melebihi sisa token, tidak bisa ditulis.';

  @override
  String dcWriteWith(String model) {
    return 'Tulis dengan $model';
  }

  @override
  String get dcWhichDay => 'Buku harian kapan?';

  @override
  String get dcMaterials => 'Bahan buku harian';

  @override
  String get dcMaterialsNote => 'Hanya bahan yang bisa dipakai yang dimasukkan';

  @override
  String get dcNoPosts => 'Tidak ada postingan hari ini';

  @override
  String get dcMemos => 'Catatan';

  @override
  String get dcNoMemos => 'Tidak ada catatan hari ini';

  @override
  String dcAddressCount(int count) {
    return 'Kirim alamat juga: $count';
  }

  @override
  String get dcCustomLabel => 'Ingin ditulis seperti apa';

  @override
  String get dcCustomHint =>
      'Contoh: Fokus pada makanan, dengan nada sopan, sekitar 120 kata';

  @override
  String dcNoteLabel(String model) {
    return 'Hal lain untuk $model';
  }

  @override
  String get dcNoteHint =>
      'Contoh: Fokus pada rasa senang. Tambahkan daftar isi';

  @override
  String dcGenerateWith(String model) {
    return 'Minta $model menulis buku harian';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'Perkiraan token: sekitar $estimate (sisa $remaining)';
  }

  @override
  String get commonLoading => 'Memuat…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$selected dari $total dipilih';
  }

  @override
  String get dcWriteSelfTitle => 'Tulis sendiri';

  @override
  String get dcWriteSelfBody =>
      'Pilih tanggal, tulis judul dan isi, tambahkan foto, lalu simpan.';

  @override
  String get dcAiTitle => 'Minta AI menulis buku harian';

  @override
  String get dcAiBody =>
      'Membuka layar untuk meminta AI menulis buku harian. Pilih riwayat aktivitas, foto, postingan X, catatan, dll., lalu AI menulisnya.';

  @override
  String get dcReviewTitle => 'Buat kilas balik';

  @override
  String get dcReviewBody =>
      'Membuka layar kilas balik. Buat dari beberapa buku harian dalam bentuk gaya blog, daftar kejadian, dll.';

  @override
  String get dcCreateTitle => 'Buat buku harian';

  @override
  String get dcTitleHint => 'Hari ini dalam beberapa kata';

  @override
  String get dcBodyHint => 'Tulis bebas apa yang terjadi dan yang dirasakan';

  @override
  String get dcSaved => 'Buku harian tersimpan';

  @override
  String get dcAiHelp => 'Bantuan AI';

  @override
  String get styleDiary => 'Buku harian';

  @override
  String get styleDiaryDesc =>
      'Menjadikan kejadian hari itu satu tulisan buku harian';

  @override
  String get styleBlog => 'Gaya blog';

  @override
  String get styleBlogDesc =>
      'Ditulis seperti artikel, dengan subjudul (cocok untuk perjalanan atau beberapa hari)';

  @override
  String get styleRecord => 'Linimasa';

  @override
  String get styleRecordDesc => 'Mencantumkan kejadian sesuai urutan waktu';

  @override
  String get styleBullets => 'Poin-poin';

  @override
  String get styleBulletsDesc => 'Mencantumkan kejadian dalam poin-poin';

  @override
  String get styleCustom => 'Tentukan sendiri';

  @override
  String get styleCustomDesc => 'Tulis sendiri gaya yang diinginkan';

  @override
  String get summaryChronicle => 'Gabungkan buku harian';

  @override
  String get summaryChronicleDesc =>
      'Menggabungkan buku harian apa adanya sesuai tanggal, tanpa AI (tanpa token)';

  @override
  String get summaryList => 'Daftar kejadian';

  @override
  String get summaryListDesc =>
      'Mencantumkan kejadian tiap tanggal dalam poin-poin';

  @override
  String get summaryBrief => 'Bacaan (gaya blog singkat)';

  @override
  String get summaryBriefDesc =>
      'Gaya blog singkat yang menulis kejadian berkesan beserta tanggalnya';

  @override
  String get summaryReading => 'Bacaan (gaya blog)';

  @override
  String get summaryReadingDesc =>
      'Dibagi per tema, ditulis rinci seperti blog tanpa ada yang dilewatkan';

  @override
  String get lengthLabel => 'Perkiraan panjang dalam kata (opsional)';

  @override
  String lengthHint(int example) {
    return 'Contoh: $example';
  }

  @override
  String get lengthHelper =>
      'Hanya perkiraan. Hasilnya belum tentu sama persis.';

  @override
  String photosSelected(int count) {
    return '$count dipilih';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days hari)';
  }

  @override
  String get sdDiaries => 'Buku harian yang dipakai';

  @override
  String get sdDiariesBody =>
      'Pilih buku harian yang dipakai untuk kilas balik.\nPerlu minimal 2. Bisa memilih sebulan atau setahun penuh.\nIsi buku harian yang dipilih dikirim ke layanan AI (\"Gabungkan buku harian\" tidak memakai AI, jadi tidak dikirim).';

  @override
  String get sdModelBody =>
      'Pilih AI yang menulis kilas balik.\nKetuk \"Lihat perbedaan\" untuk detailnya.';

  @override
  String get sdStyleBody =>
      'Pilih cara menulis kilas balik.\nSelain gaya blog atau poin-poin, Anda juga bisa menentukan sendiri.\n\"Gabungkan buku harian\" menggabungkan tanpa AI, jadi tidak memakai token.';

  @override
  String get sdConsult => 'Konsultasikan struktur';

  @override
  String get sdConsultBody =>
      'Tanyakan ke AI gaya penulisan yang cocok untuk buku harian yang dipilih.';

  @override
  String get sdLengthBody =>
      'Anda bisa menentukan perkiraan panjang kilas balik. Boleh juga dikosongkan.';

  @override
  String get sdNoteBody =>
      'Anda bisa memberi tahu AI kilas balik seperti apa yang diinginkan atau gaya penulisannya.';

  @override
  String get sdGenerateBody =>
      'AI mulai menulis kilas balik.\nJika perkiraan token melebihi sisa token, tidak bisa dibuat.';

  @override
  String get sdTitle => 'Buat kilas balik';

  @override
  String get sdChosen => 'Buku harian dipilih';

  @override
  String get sdNoDiaries => 'Belum ada buku harian';

  @override
  String get sdCustomHint =>
      'Contoh: Fokus pada pekerjaan saja, nada sopan, sekitar 300 kata';

  @override
  String sdConsultWith(String model) {
    return 'Konsultasikan struktur dengan $model';
  }

  @override
  String get sdNoteHint =>
      'Contoh: Tunjukkan perubahan tahun ini. Tambahkan daftar isi';

  @override
  String sdGenerateWith(String model) {
    return 'Minta $model membuat kilas balik';
  }

  @override
  String sdMinCount(int count) {
    return 'Pilih minimal $count buku harian';
  }

  @override
  String get sdNeedCustom =>
      'Jika memilih \"Tentukan sendiri\", tuliskan gaya yang diinginkan';

  @override
  String get sdNoTokens => 'Tidak memakai AI, jadi tidak memakai token';

  @override
  String get rsBackTitle => 'Yakin ingin kembali?';

  @override
  String get rsBackMessage =>
      'Belum disimpan, jadi buku harian dari AI akan hilang.\nToken yang terpakai tidak kembali.';

  @override
  String get rsStay => 'Tetap di sini';

  @override
  String get rsCheckAi => 'Periksa buku harian AI';

  @override
  String get rsCheck => 'Periksa buku harian';

  @override
  String get rsCopy => 'Salin';

  @override
  String get rsSave => 'Simpan ini';

  @override
  String get rsCopied => 'Judul dan isi disalin';

  @override
  String get rsBackToInput => 'Kembali ke layar input';

  @override
  String get rsAiNote => 'Ini ditulis oleh AI. Edit jika perlu, lalu simpan.';

  @override
  String get rsJoinNote =>
      'Buku harian yang dipilih digabung sesuai tanggal. Edit jika perlu, lalu simpan.';

  @override
  String rsCharCount(int count) {
    return '$count karakter';
  }

  @override
  String rsWordCount(int count) {
    return '$count kata';
  }

  @override
  String csTitle(String model) {
    return 'Struktur dengan $model';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'Bulan ini: $used / $limit token (sisa $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'Sekitar $tokens token untuk konsultasi ini';
  }

  @override
  String csThisMessage(String tokens) {
    return 'Sekitar $tokens token untuk percakapan ini';
  }

  @override
  String get csProposal => 'Gaya yang disarankan';

  @override
  String get csUseThis => 'Pakai gaya ini';

  @override
  String csThinking(String model) {
    return '$model sedang berpikir…';
  }

  @override
  String get csResend => 'Kirim lagi';

  @override
  String get csLimitReached =>
      'Batas penggunaan AI bulan ini tercapai, jadi tidak bisa mengirim';

  @override
  String csHint(String model) {
    return 'Pesan untuk $model (contoh: buat lebih singkat)';
  }

  @override
  String get gfAdTitle => 'Tonton iklan?';

  @override
  String get gfAdBody =>
      'Agar AI menulis buku harian, Anda perlu menonton iklan (video) sampai selesai.';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'Jika token yang terpakai lebih dari $tokens, iklan mungkin juga ditampilkan setelah buku harian disimpan.';
  }

  @override
  String get gfWatchAd => 'Tonton iklan';

  @override
  String get gfAdIncomplete =>
      'Tonton iklan sampai selesai agar AI menulis buku harian';

  @override
  String gfRemaining(String tokens) {
    return ' (sisa $tokens bulan ini)';
  }

  @override
  String get gfConsultTitle => 'Konsultasikan struktur dengan AI?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'Isi buku harian yang dipilih akan dikirim ke AI. Perkiraan token: sekitar $estimate$remaining.\nPesan lanjutan tidak mengirim seluruh teks sehingga lebih hemat, tetapi jika token habis di tengah jalan, Anda tidak bisa mengirim lagi.\nIklan mungkin ditampilkan sebelum konsultasi dimulai.';
  }

  @override
  String get gfConsult => 'Tanya';

  @override
  String get tsTitle => 'Token tidak cukup';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'Buku harian ini diperkirakan butuh sekitar $estimated token (perkiraan). Sisa bulan ini $remaining.\n\nMengurangi foto atau memperpendek periode akan mengurangi kebutuhan. Setiap foto sekitar $photo token.\n\nKuota gratis bulanan pulih pada tanggal 1 bulan depan. Tunggu sampai saat itu, atau kumpulkan poin di game dan tukarkan dengan token.';
  }

  @override
  String get gpWriting => 'Sedang menulis buku harian…';

  @override
  String get gpProcessing => 'Memproses…';

  @override
  String get gpBusy => 'AI sedang sibuk, jadi mungkin agak lama. Mohon tunggu.';

  @override
  String get gpGauge =>
      'Bilah kemajuan hanya perkiraan. Lebih banyak foto atau entri butuh waktu lebih lama.';

  @override
  String get joinDiary => 'Buku harian';

  @override
  String joinMonth(String month) {
    return 'Buku harian $month';
  }

  @override
  String joinRange(String start, String end) {
    return 'Buku harian $start – $end';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count buku harian. Daftar judul:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'Buku harian ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'Catatan ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'Postingan X ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'Riwayat aktivitas ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'Batalkan yang tampil';

  @override
  String get selSelectShown => 'Pilih yang tampil';

  @override
  String get selDeselectAll => 'Batalkan semua';

  @override
  String get selSelectAll => 'Pilih semua';

  @override
  String selTooLong(String chars, String limit) {
    return 'Buku harian yang dipilih terlalu panjang ($chars/$limit karakter). Kurangi jumlahnya.';
  }

  @override
  String selConfirmCount(int count) {
    return 'Selesai ($count)';
  }

  @override
  String get selNoTitle => '(Tanpa judul)';

  @override
  String get selPhotosLoadFailed =>
      'Tidak dapat memuat foto. Izinkan akses ke foto.';

  @override
  String selPhotosTitle(int count) {
    return 'Pilih foto ($count)';
  }

  @override
  String get selNoPhotos => 'Tidak ada foto';

  @override
  String get selNoPhotosPeriod => 'Tidak ada foto pada periode ini';

  @override
  String get selSendAddress => 'Kirim alamat juga';

  @override
  String selSendContent(String address) {
    return 'Dikirim: $address';
  }

  @override
  String get selNoSendFacility => 'Tidak dikirim (hanya nama tempat)';

  @override
  String get selNoSendPlace => 'Tidak dikirim (AI tidak tahu tempatnya)';

  @override
  String get selAddressHelp =>
      'Aktifkan \"Kirim alamat juga\" (muncul setelah memilih) hanya untuk singgah yang memerlukannya.\nSaat bepergian, mengirim alamat membantu AI menulis lebih rinci.\nJangan kirim alamat yang merupakan informasi pribadi, seperti rumah, kantor, atau sekolah.';

  @override
  String get selSendAllAddresses => 'Kirim alamat semua singgah yang tampil';

  @override
  String get selDeselectDay => 'Batalkan hari ini';

  @override
  String get selSelectDay => 'Pilih seluruh hari ini';

  @override
  String get selDeselectMonth => 'Batalkan bulan ini';

  @override
  String get selSelectMonth => 'Pilih seluruh bulan ini';

  @override
  String get photoLoadFailed => 'Tidak dapat memuat foto';

  @override
  String get errLimitReached => 'Batas penggunaan AI bulan ini tercapai';

  @override
  String get errTimeoutGenerate =>
      'Terlalu lama sehingga gagal dibuat. Perpendek panjangnya, atau tunggu sebentar lalu coba lagi.';

  @override
  String get errEmptyMaybeUsed =>
      'Jawaban AI kosong sehingga gagal dibuat. Coba lagi (token mungkin sudah terpakai).';

  @override
  String get errEmptyNotUsed =>
      'Jawaban AI kosong sehingga gagal dibuat. Token tidak berkurang. Coba lagi.';

  @override
  String get errBusy =>
      'AI tampaknya sibuk. Token tidak berkurang. Tunggu sebentar lalu coba lagi.';

  @override
  String get errUpload => 'Gagal mengunggah foto';

  @override
  String get errGenerate => 'Gagal membuat';

  @override
  String get errTimeoutSend =>
      'Terlalu lama sehingga gagal dikirim. Tunggu sebentar lalu coba lagi.';

  @override
  String get errSend => 'Gagal mengirim';

  @override
  String get settingsNotificationSection => 'Notifikasi';

  @override
  String get settingsNotificationAllow => 'Izinkan notifikasi';

  @override
  String get settingsNotificationAllowSubtitle =>
      'Dapatkan pemberitahuan tentang balasan atas pertanyaan Anda dan lainnya';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get aiConsentTitle => 'Sebelum mengirim ke AI';

  @override
  String get aiConsentBody =>
      'Agar AI bisa menulis untukmu, hal-hal berikut dikirim ke layanan AI eksternal.\n\n■ Yang dikirim\n• Foto yang kamu pilih (gambar serta tanggal dan waktu pengambilan; lokasi tidak dikirim)\n• Catatan dan postingan X yang kamu pilih\n• Riwayat aktivitas yang kamu pilih (nama tempat, waktu, dan perjalanan; alamat jika kamu memilih mengirimnya)\n• Diari yang dipakai untuk kilas balik atau konsultasi\n• Instruksimu untuk AI, seperti gaya penulisan\n\n■ Penerima\nDikirim melalui server pengembang (Amazon Web Services) ke AI yang kamu pilih:\n• Gemini: Google\n• GPT: OpenAI\nTeks juga dikirim ke layanan Moderation milik OpenAI untuk memeriksa konten yang tidak pantas.\n\nKonten tidak digunakan untuk melatih model AI. Konten mungkin disimpan untuk sementara waktu guna mendeteksi penyalahgunaan.\nJika kamu tidak setuju, tidak ada yang dikirim.';

  @override
  String aiConsentRecipient(String recipient) {
    return 'Kali ini dikirim ke: $recipient';
  }

  @override
  String get aiConsentAgree => 'Setuju dan kirim';

  @override
  String get aiConsentAgreeAlways => 'Setuju dan kirim (jangan tanya lagi)';

  @override
  String get aiConsentDecline => 'Tidak setuju';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'Yang kamu pilih akan dikirim ke $recipient';
  }

  @override
  String get settingsAiConfirm => 'Konfirmasi sebelum mengirim ke AI';

  @override
  String get settingsAiConfirmSubtitle =>
      'Periksa apa yang dikirim dan ke mana, setiap kali';

  @override
  String get ageBlockedTitle => 'Tidak dapat menggunakan aplikasi';

  @override
  String get ageBlockedBody =>
      'Aplikasi ini untuk pengguna berusia 13 tahun ke atas. Berdasarkan informasi usia akun Anda, Anda tidak dapat menggunakannya. Terima kasih atas pengertiannya.';
}
