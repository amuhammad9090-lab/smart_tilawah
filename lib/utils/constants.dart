// lib/utils/constants.dart

/// App Constants
class AppConstants {
  // App Info
  static const String appName = 'Smart Tilawah';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Belajar Al-Qur\'an dengan AI';

  // API Base URLs (untuk future implementation)
  static const String baseApiUrl = 'https://api.alquran.cloud/v1';
  static const String prayerApiUrl = 'https://api.aladhan.com/v1';

  // Quran API Endpoints
  static const String quranEditions = '/edition';
  static const String quranSurah = '/surah';
  static const String quranAyah = '/ayah';
  static const String quranJuz = '/juz';

  // Prayer Times API Endpoints
  static const String prayerTimings = '/timings';
  static const String prayerCalendar = '/calendar';

  // Shared Preferences Keys
  static const String keyIsFirstLaunch = 'is_first_launch';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyLanguage = 'language';
  static const String keyThemeMode = 'theme_mode';
  static const String keyNotifications = 'notifications_enabled';
  static const String keyLastReadSurah = 'last_read_surah';
  static const String keyLastReadAyah = 'last_read_ayah';
  static const String keyLearningProgress = 'learning_progress';
  static const String keyStreak = 'streak_days';

  // Tahsin Progress Keys
  static const String keyTahsinProgress = 'tahsin_progress';
  static const String keyHijaiyahProgress = 'hijaiyah_progress';
  static const String keyTandaBacaProgress = 'tanda_baca_progress';
  static const String keyMakharajProgress = 'makhraj_progress';
  static const String keyTajwidProgress = 'tajwid_progress';
  static const String keyGharibProgress = 'gharib_progress';
  static const String keyNaghomProgress = 'naghom_progress';

  // Setoran Keys
  static const String keyTotalSetorans = 'total_setorans';
  static const String keyAverageSetoranScore = 'avg_setoran_score';
  static const String keyLastSetoranDate = 'last_setoran_date';
  static const String keySetoranStreak = 'setoran_streak_days';
  static const String keyApprovedSetorans = 'approved_setorans';
  static const String keyPendingSetorans = 'pending_setorans';

  // Lesson Completion Keys
  static const String keyCompletedHijaiyahCount = 'completed_hijaiyah';
  static const String keyCompletedTandaBacaCount = 'completed_tanda_baca';
  static const String keyCompletedMakharajCount = 'completed_makhraj';
  static const String keyCompletedTajwidCount = 'completed_tajwid';
  static const String keyCompletedGharibCount = 'completed_gharib';
  static const String keyCompletedNaghomCount = 'completed_naghom';

  // Prayer Times Keys
  static const String keyLocationLat = 'location_latitude';
  static const String keyLocationLng = 'location_longitude';
  static const String keyLocationCity = 'location_city';
  static const String keyAdhanVolume = 'adhan_volume';
  static const String keyAdhanSound = 'adhan_sound';

  // Database Tables
  static const String tableUsers = 'users';
  static const String tableLessons = 'lessons';
  static const String tableProgress = 'progress';
  static const String tableBookmarks = 'bookmarks';

  // Learning Modules
  static const List<String> learningModules = [
    'Huruf Hijaiyah',
    'Harakat & Tanwin',
    'Tajwid Dasar',
    'Makharijul Huruf',
    'Tajwid Lanjutan',
  ];

  // Tahsin Modules
  static const List<String> tahsinModules = [
    'Pengenalan Huruf Hijaiyah',
    'Tanda Baca & Harakat',
    'Makharijul Huruf & Shifatul Huruf',
    'Pembelajaran Tajwid',
    'Pengenalan Gharib',
  ];

  // Hijaiyah Letters (29 total)
  static const List<String> hijaiyahLetters = [
    'ا', 'ب', 'ت', 'ث', 'ج', 'ح', 'خ', 'د', 'ذ', 'ر',
    'ز', 'س', 'ش', 'ص', 'ض', 'ط', 'ظ', 'ع', 'غ', 'ف',
    'ق', 'ك', 'ل', 'م', 'ن', 'ه', 'و', 'ي'
  ];

  static const List<String> hijaiyahNames = [
    'Alif', 'Ba', 'Ta', 'Tsa', 'Jim', 'Ha', 'Kha', 'Dal', 'Dhal', 'Ra',
    'Za', 'Sin', 'Syin', 'Shad', 'Dhad', 'Tha', 'Zha', 'Ain', 'Ghain', 'Fa',
    'Qaf', 'Kaf', 'Lam', 'Mim', 'Nun', 'Ha', 'Waw', 'Ya'
  ];

  // Tanda Baca (Harakat)
  static const List<String> tandaBacaNames = [
    'Fathah', 'Kasrah', 'Dhommah', 'Sukun',
    'Tanwin Fathah', 'Tanwin Kasrah', 'Tanwin Dhommah', 'Tasydid'
  ];

  static const List<String> tandaBacaSymbols = [
    'َ', 'ِ', 'ُ', 'ْ', 'ً', 'ٍ', 'ٌ', 'ّ'
  ];

  // Makhraj (10 utama)
  static const List<String> makharijNames = [
    'Al-Jauf (Rongga Mulut)',
    'Al-Halqah (Kerongkongan)',
    'Asy-Syafatain (Kedua Bibir)',
    'Li-Thafi Asy-Syafatain (Antara Bibir & Gigi)',
    'Ath-Tharkun (Atap Mulut)',
    'Haffatu Asy-Syafatain (Gusi Gigi)',
    'Bayna As-Sinayyain (Antara Gigi)',
    'Kifu Al-Kha (Belakang Lidah)',
    'Wasat Al-Lisan (Tengah Lidah)',
    'Ithlaqu As-Siniyain (Ujung Lidah & Gigi)',
  ];

  // Tajwid Rules (8 utama)
  static const List<String> tajwidRules = [
    'Hukum Ghunnah',
    'Hukum Nun Sukun',
    'Hukum Mim Sukun',
    'Hukum Idgham',
    'Alif Lam Syamsiyah/Qamariyah',
    'Hukum Ra dan Lam',
    'Qolqolah',
    'Mad (Menyeluruh)',
  ];

  // Gharib (7 jenis)
  static const List<String> gharibTypes = [
    'Isymam',
    'Imalah',
    'Tashil',
    'Naql',
    'Shifr',
    'Saktah',
    'Ibdal',
  ];

  // Naghom Maqam (7 jenis)
  static const List<String> naghomMaqams = [
    'Maqom Bayati',
    'Maqom Hijaz',
    'Maqom Rast',
    'Maqom Sikah',
    'Maqom Kurd',
    'Maqom Nawa',
    'Maqom Ajam',
  ];

  // Prayer Names
  static const List<String> prayerNames = [
    'Subuh',
    'Dzuhur',
    'Ashar',
    'Maghrib',
    'Isya',
  ];

  // Durations
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration snackbarDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);

  // Limits
  static const int maxBookmarks = 50;
  static const int itemsPerPage = 20;

  // Recording & AI Analysis
  static const int minRecordingDuration = 3;
  static const int maxRecordingDuration = 300; // Only one definition

  // AI Scoring Thresholds
  static const double aiScoreExcellent = 9.0; // 9.0 - 10.0
  static const double aiScoreVeryGood = 8.0; // 8.0 - 8.9
  static const double aiScoreGood = 7.0;     // 7.0 - 7.9
  static const double aiScoreFair = 6.0;     // 6.0 - 6.9
  static const double aiScorePoor = 0.0;     // 0.0 - 5.9

  // Setoran Settings
  static const int maxSetoranPerDay = 10;
  static const int minAyahForSetoran = 1;
  static const int maxAyahForSetoran = 5; // Max 5 ayah per setoran
  static const Duration setoranNotificationDelay = Duration(hours: 24);

  // Progress Tracking
  static const double moduleCompletionThreshold = 0.8; // 80% untuk dianggap selesai
  static const int streakResetDays = 3; // Jika tidak belajar 3 hari, streak reset
  static const int dailyGoal = 30; // 30 menit per hari

  // Cache Duration
  static const Duration cacheDuration = Duration(days: 7);
  static const Duration audioFileCacheDuration = Duration(days: 30);

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;

  // Default Values
  static const String defaultLanguage = 'id';
  static const String defaultTranslation = 'id.indonesian';
  static const String defaultReciter = 'ar.alafasy';

  // Error Messages
  static const String errorNetworkConnection = 'Tidak ada koneksi internet';
  static const String errorServerError = 'Terjadi kesalahan server';
  static const String errorUnknown = 'Terjadi kesalahan';
  static const String errorInvalidCredentials = 'Email atau password salah';
  static const String errorPermissionDenied = 'Izin ditolak';

  // Tahsin Error Messages
  static const String errorRecordingFailed = 'Gagal merekam audio';
  static const String errorRecordingTooShort = 'Rekaman terlalu pendek (minimal 3 detik)';
  static const String errorRecordingTooLong = 'Rekaman terlalu panjang (maksimal 5 menit)';
  static const String errorAudioPlaybackFailed = 'Gagal memutar audio';
  static const String errorAnalysisFailed = 'Gagal menganalisis rekaman';
  static const String errorUploadFailed = 'Gagal mengunggah rekaman';
  static const String errorMicrophonePermissionDenied = 'Izin microphone ditolak';
  static const String errorStoragePermissionDenied = 'Izin penyimpanan ditolak';

  // Success Messages
  static const String successLogin = 'Login berhasil';
  static const String successRegister = 'Registrasi berhasil';
  static const String successUpdate = 'Update berhasil';
  static const String successDelete = 'Hapus berhasil';

  // Tahsin Success Messages
  static const String successRecordingSaved = 'Rekaman berhasil disimpan';
  static const String successAnalysisComplete = 'Analisis selesai';
  static const String successSetoranSubmitted = 'Setoran berhasil dikirim';
  static const String successLessonCompleted = 'Pelajaran selesai!';
  static const String successModuleCompleted = 'Modul selesai!';
  static const String successProgressUpdated = 'Progres diperbarui';

  // Validation Messages
  static const String validationAyahRequired = 'Pilih ayah terlebih dahulu';
  static const String validationSurahRequired = 'Pilih surah terlebih dahulu';
  static const String validationRecordingRequired = 'Rekam dulu sebelum menyetor';
  static const String validationInvalidRange = 'Jangkauan ayah tidak valid';

  // Notification Channels
  static const String notificationChannelId = 'smart_tilawah_notifications';
  static const String notificationChannelName = 'Smart Tilawah Notifications';
  static const String notificationChannelDesc = 'Notifikasi untuk waktu sholat dan reminder';

  // Assets Paths
  static const String imagesPath = 'assets/images/';
  static const String iconsPath = 'assets/icons/';
  static const String audioPath = 'assets/audio/';
  static const String quranPath = 'assets/quran/';

  // Tahsin Audio Assets
  static const String hijaiyahAudioPath = 'assets/audio/hijaiyah/';
  static const String harakatAudioPath = 'assets/audio/harakat/';
  static const String makharajAudioPath = 'assets/audio/makhraj/';
  static const String tajwidAudioPath = 'assets/audio/tajwid/';
  static const String gharibAudioPath = 'assets/audio/gharib/';
  static const String naghomAudioPath = 'assets/audio/naghom/';

  // Image Assets
  static const String hijaiyahImagePath = 'assets/images/hijaiyah/';
  static const String makharajImagePath = 'assets/images/makhraj/';
  static const String naghomImagePath = 'assets/images/naghom/';

  // API Endpoints untuk Tahsin & Setoran
  static const String apiTahsinAnalyze = '/ai/tahsin/analyze';
  static const String apiSetoranAnalyze = '/ai/setoran/analyze';
  static const String apiGetFeedback = '/setoran/feedback';
  static const String apiUploadRecording = '/recordings/upload';
  static const String apiGetProgress = '/progress/get';
  static const String apiUpdateProgress = '/progress/update';

  // Regex Patterns
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
  );

  // Quran Info
  static const int totalSurahs = 114;
  static const int totalJuzs = 30;
  static const int totalPages = 604;

  // Social Links
  static const String websiteUrl = 'https://smarttilawah.app';
  static const String supportEmail = 'support@smarttilawah.app';
  static const String privacyPolicyUrl = 'https://smarttilawah.app/privacy';
  static const String termsUrl = 'https://smarttilawah.app/terms';
}

/// App Strings
class AppStrings {
  // Common
  static const String ok = 'OK';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';
  static const String edit = 'Edit';
  static const String done = 'Selesai';
  static const String next = 'Selanjutnya';
  static const String skip = 'Lewati';
  static const String retry = 'Coba Lagi';
  static const String close = 'Tutup';

  // Auth
  static const String login = 'Masuk';
  static const String register = 'Daftar';
  static const String logout = 'Keluar';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String forgotPassword = 'Lupa Password?';

  // Navigation
  static const String home = 'Beranda';
  static const String learning = 'Belajar';
  static const String quran = 'Al-Qur\'an';
  static const String profile = 'Profil';

  // Features
  static const String prayerTimes = 'Waktu Sholat';
  static const String qibla = 'Arah Kiblat';
  static const String tafsir = 'Tafsir';
  static const String hadith = 'Hadits';
  static const String dhikr = 'Dzikir';
  static const String aiPractice = 'Latihan AI';

  // Tahsin
  static const String tahsinTitle = 'Materi Tahsin';
  static const String tahsinSubtitle = 'Pelajari Tajwid Al-Qur\'an';
  static const String hijaiyahTitle = 'Pengenalan Huruf Hijaiyah';
  static const String tandaBacaTitle = 'Tanda Baca & Harakat';
  static const String makharajTitle = 'Makharijul Huruf & Shifatul Huruf';
  static const String tajwidTitle = 'Pembelajaran Tajwid';
  static const String gharibTitle = 'Pengenalan Gharib';

  // Naghom
  static const String naghomTitle = 'Naghom Qur\'an';
  static const String naghomSubtitle = 'Belajar Maqom Naghom';
  static const String maqomTitle = 'Maqom Naghom';

  // Setoran
  static const String setoranTitle = 'Setoran Bacaan';
  static const String setoranSubtitle = 'Rekam & Dapatkan Feedback AI';
  static const String selectSurah = 'Pilih Surah';
  static const String selectAyah = 'Pilih Ayah';
  static const String record = 'Rekam';
  static const String stopRecording = 'Berhenti Merekam';
  static const String playAudio = 'Dengarkan';
  static const String checkRecording = 'Periksa';
  static const String submitSetoran = 'Kirim Setoran';
  static const String recordingHistory = 'Riwayat Setoran';
  static const String aiScore = 'Skor AI';
  static const String pronunciation = 'Pelafalan';
  static const String tajwid = 'Tajwid';
  static const String intonation = 'Intonasi';
  static const String suggestions = 'Saran';
  static const String feedback = 'Feedback';
  static const String status = 'Status';
  static const String approved = 'Disetujui';
  static const String pending = 'Menunggu';
  static const String revision = 'Revisi';

  // Progress
  static const String progress = 'Progres';
  static const String completionPercentage = 'Persentase Penyelesaian';
  static const String lessonsCompleted = 'Pelajaran Selesai';
  static const String averageScore = 'Rata-rata Skor';
  static const String dailyStreak = 'Streak Harian';
  static const String totalMinutes = 'Total Menit';

  // Messages
  static const String loading = 'Memuat...';
  static const String noData = 'Tidak ada data';
  static const String noInternet = 'Tidak ada koneksi internet';
  static const String tryAgain = 'Silakan coba lagi';
  static const String recording = 'Sedang merekam...';
  static const String analyzing = 'Menganalisis...';
  static const String sendingToServer = 'Mengirim ke server...';
  static const String congratulations = 'Selamat!';
  static const String keepPracticing = 'Terus berlatih!';
}