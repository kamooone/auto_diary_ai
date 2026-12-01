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
}
