import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/schedule_module.dart';
import '../services/auth_service.dart';
import '../services/schedule_service.dart';
import '../services/setoran_history_service.dart';
import '../utils/app_colors.dart';
import '../utils/schedule_modules.dart';
import '../utils/theme.dart';
import '../widgets/feature_card.dart';
import 'learning_screen.dart';
import 'quran_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    final arg = Get.arguments;
    _selectedIndex = (arg is int && arg >= 0 && arg <= 3) ? arg : 0;
  }

  void _goToTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeTab(onProfileTap: () => _goToTab(3)),
      const LearningScreen(),
      const QuranScreen(),
      const ProfileScreen(),
    ];

    // NOTE: dulu ada AnnotatedRegion pembungkus di sini yang nentuin status
    // bar style berdasarkan tema app.
    return Scaffold(
      extendBody: false,
      body: screens[_selectedIndex],
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.card(context),
          boxShadow: [
            BoxShadow(
              color: AppTheme.darkNavy.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              _buildNavItem(
                  Icons.home_rounded, Icons.home_outlined, 'Beranda', 0),
              _buildNavItem(
                  Icons.school_rounded, Icons.school_outlined, 'Belajar', 1),
              _buildNavItem(Icons.auto_stories_rounded,
                  Icons.auto_stories_outlined, 'Qur\'an', 2),
              _buildNavItem(Icons.person_rounded, Icons.person_outline_rounded,
                  'Profil', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      IconData filledIcon, IconData outlinedIcon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => _goToTab(index),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.darkNavy : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isSelected ? filledIcon : outlinedIcon,
                color: isSelected ? Colors.white : AppTheme.textMuted(context),
                size: 22,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? Colors.white : AppTheme.textMuted(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final VoidCallback? onProfileTap;

  const HomeTab({super.key, this.onProfileTap});

  // Progres yang udah ada di modul-modul lu
  static const double _tahsinProgress = 0.65;
  static const double _naghomProgress = 0.42;
  static const double _setoranScoreRatio = 8.5 / 10;

  double get _overallProgress =>
      (_tahsinProgress + _naghomProgress + _setoranScoreRatio) / 3;

  // Tarik-turun buat refresh data
  Future<void> _onRefresh() async {
    await ScheduleService.to.init();
  }

  static const double _cardOverlap = 142;
  static const double _cardGapAfter = 0;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Status bar transparan, numpang langsung di atas warna navy header-nya.
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        top: false,
        bottom: false,
        child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: AppTheme.accentOrange,
          backgroundColor: AppTheme.card(context),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, _cardGapAfter, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // === Kartu progres harian ===
                      _DailyProgressCard(
                          progress: _overallProgress,
                          onLihatProgres: onProfileTap),
                      const SizedBox(height: 22),

                      // === Jadwal Hari Ini ===
                      Row(
                        children: [
                          Text(
                            'Jadwal Hari Ini',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.text(context),
                            ),
                          ),
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () => _showCustomizeScheduleSheet(context),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: AppTheme.lightAccent,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.edit_rounded,
                                size: 18,
                                color: AppTheme.primaryNavy,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Grid card jadwal ngikutin modul yang diaktifin user (bisa
                      // dikustom sesuai mood harian lewat ikon edit di atas).
                      Obx(() {
                        final activeModules = ScheduleService.to.activeModules;

                        if (activeModules.isEmpty) {
                          return Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppTheme.card(context),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppTheme.divider(context)),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.tune_rounded,
                                    color: AppTheme.textMuted(context)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Belum ada jadwal dipilih. Tap ikon edit di atas buat pilih modul sesuai mood kamu hari ini.',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: AppTheme.textMuted(context)),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        final cards = [
                          for (final m in activeModules)
                            _ScheduleCard(
                              icon: m.icon,
                              iconBg: m.iconBg,
                              iconColor: m.iconColor,
                              title: m.title,
                              time: m.time,
                              onTap: m.onTap,
                            ),
                        ];
                        return _buildScheduleGrid(cards);
                      }),
                      const SizedBox(height: 28),

                      // === Lanjutkan Belajar ===
                      Text(
                        'Lanjutkan Belajar',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.text(context),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _ContinueLearningCard(),
                      const SizedBox(height: 22),

                      // === Akses Cepat ===
                      Text(
                        'Akses Cepat',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.text(context),
                        ),
                      ),
                      const SizedBox(height: 16),

                      FeatureCard(
                        icon: Icons.fact_check_rounded,
                        title: 'Riwayat & Catatan Kesalahan Setoran',
                        iconBg: AppColors.orangeSoftBg,
                        iconColor: AppColors.orangeSoftIcon,
                        onTap: () => Get.toNamed('/riwayat-setoran'),
                      ),
                      const SizedBox(height: 12),
                      const _ProgresBelajarCard(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Nyusun list card jadi grid 2 kolom (pola yang sama kayak "Akses
  /// Cepat"). Kalau jumlahnya ganjil, card terakhir tetep setengah lebar
  /// biar rapi, sisanya dikosongin.
  Widget _buildScheduleGrid(List<Widget> cards) {
    final rows = <Widget>[];
    for (int i = 0; i < cards.length; i += 2) {
      final hasPair = i + 1 < cards.length;
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: i + 2 < cards.length ? 14 : 0),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: cards[i]),
                const SizedBox(width: 14),
                Expanded(child: hasPair ? cards[i + 1] : const SizedBox()),
              ],
            ),
          ),
        ),
      );
    }
    return Column(children: rows);
  }

  /// Bottom sheet buat user pilih modul belajar mana yang mau muncul di
  /// "Jadwal Hari Ini", sesuai mood dia hari itu. Toggle langsung
  /// tersimpan permanen lewat ScheduleService.
  void _showCustomizeScheduleSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: BoxDecoration(
          color: AppTheme.card(context),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.divider(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Kustom Jadwal Hari Ini',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.text(context),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pilih modul belajar sesuai mood kamu hari ini',
              style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
            ),
            const SizedBox(height: 16),
            Obx(
              () => Column(
                children: [
                  for (final m in ScheduleModules.all) _buildModuleToggleRow(context, m),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleToggleRow(BuildContext context, ScheduleModule m) {
    final active = ScheduleService.to.isActive(m.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: active ? m.iconBg.withValues(alpha: 0.5) : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => ScheduleService.to.toggle(m.id),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration:
                      BoxDecoration(color: m.iconBg, shape: BoxShape.circle),
                  child: Icon(m.icon, color: m.iconColor, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    m.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.text(context),
                    ),
                  ),
                ),
                Switch(
                  value: active,
                  activeThumbColor: AppTheme.accentOrange,
                  onChanged: (_) => ScheduleService.to.toggle(m.id),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Header navy full-bleed — senada sama header di halaman Belajar.
  //
  // Background navy-nya di-"bleed" _cardOverlap px ke bawah lewat Positioned
  // (bukan lewat padding-bottom yang gede). Positioned itu satu-satunya
  // widget yang boleh punya offset negatif tanpa nge-assert, dan yang
  // penting: bleed ini gak dihitung sebagai ukuran header (Stack cuma
  // ngukur dari child non-Positioned, yaitu konten teks/avatar-nya doang).
  // Jadi konten di bawah header bisa jalan normal (padding positif biasa)
  // dan otomatis nutupin bleed ini secara visual — gak ada ruang kosong
  // yang nyisa di manapun.
  Widget _buildHeader(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: -_cardOverlap,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
              20, 16 + MediaQuery.of(context).padding.top, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Salam+nama di kiri, notifikasi+avatar di kanan ===
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: onProfileTap,
                      borderRadius: BorderRadius.circular(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Assalamu\'alaikum',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Obx(() {
                            final name =
                                AuthService.to.firebaseUser.value?.displayName;
                            return Text(
                              name ?? 'Tamu',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Notifikasi + avatar digandengin di pojok kanan atas
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.card(context),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        IconButton(
                          icon: Icon(Icons.notifications_rounded,
                              color: AppTheme.text(context)),
                          onPressed: () => Get.toNamed('/notifikasi'),
                        ),
                        Positioned(
                          top: 10,
                          right: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppTheme.accentOrange,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: onProfileTap,
                    customBorder: const CircleBorder(),
                    child: const _UserAvatar(),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // === Headline ===
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Colors.white,
                  ),
                  children: [
                    TextSpan(text: 'Yuk, Makin '),
                    TextSpan(
                        text: 'Istiqomah',
                        style: TextStyle(color: AppTheme.accentOrange)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Avatar user — ambil dari foto akun Google kalau udah login, fallback
/// ikon default kalau belum (tamu).
class _UserAvatar extends StatelessWidget {
  const _UserAvatar();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final photoUrl = AuthService.to.firebaseUser.value?.photoURL;
      return CircleAvatar(
        radius: 22,
        backgroundColor: AppTheme.lightAccent,
        backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
        child: photoUrl == null
            ? const Icon(Icons.person_rounded, color: AppTheme.primaryNavy)
            : null,
      );
    });
  }
}

class _DailyProgressCard extends StatelessWidget {
  final double progress;
  final VoidCallback? onLihatProgres;

  const _DailyProgressCard({required this.progress, this.onLihatProgres});

  String get _message {
    if (progress >= 0.8) {
      return 'Alhamdulillah, hampir selesai hari ini!';
    }
    if (progress >= 0.4) {
      return 'Terus lanjutkan, semangat tilawah!';
    }
    return 'Yuk mulai tilawah hari ini, semangat!';
  }

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).toInt();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkNavy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sholat berikutnya dipajang paling atas & paling lega — ini
          // info yang paling sering dicek user tiap buka home.
          const _NextPrayerRow(),
          const SizedBox(height: 18),
          Divider(color: Colors.white.withValues(alpha: 0.12), height: 1),
          const SizedBox(height: 16),
          // Progres tilawah dibikin ringkas di bawah, cuma ring kecil +
          // pesan singkat + tombol mini.
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 44,
                height: 44,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 44,
                      height: 44,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 4,
                        backgroundColor: Colors.white.withValues(alpha: 0.15),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.accentOrange),
                      ),
                    ),
                    Text(
                      '$percent%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: onLihatProgres,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentOrange,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Lihat Progres',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Info sholat berikutnya, digabung ke kartu progres navy — sekarang jadi
/// sorotan utama kartu (di atas, lebih lega) sesuai urutan baru.
/// NOTE: masih placeholder (sama kayak PrayerTimeWidget lama) — belum
/// dihitung dari lokasi asli. Ganti ke data adhan+geolocator kalau udah siap.
class _NextPrayerRow extends StatelessWidget {
  const _NextPrayerRow();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed('/sholat'),
      borderRadius: BorderRadius.circular(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.access_time_rounded,
                color: AppTheme.accentOrange, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sholat berikutnya',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.65)),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Dzuhur',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22),
                ),
                const SizedBox(height: 8),
                // Badge countdown dikasih baris sendiri, full-width, biar
                // teksnya gak kepotong "..." dan padding-nya presisi rapi.
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '2 jam 30 menit lagi',
                      style: TextStyle(
                        color: Colors.orangeAccent,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                '12:15',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 26),
              ),
              const SizedBox(height: 4),
              Icon(Icons.chevron_right_rounded,
                  color: Colors.white.withValues(alpha: 0.4), size: 22),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String time;
  final VoidCallback onTap;

  const _ScheduleCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        constraints: const BoxConstraints(minHeight: 132),
        decoration: BoxDecoration(
          color: AppTheme.card(context),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              // Icon watermark gede, sengaja dibikin "bleed" keluar dari
              // sudut kiri-bawah biar keliatan estetik, bukan badge kecil.
              Positioned(
                left: -12,
                bottom: -12,
                child: Icon(
                  icon,
                  size: 76,
                  color: iconColor.withValues(alpha: 0.16),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.text(context),
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      time,
                      style: TextStyle(
                          fontSize: 12, color: AppTheme.textMuted(context)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu "Lanjutkan Belajar".
class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard();

  static const String _lessonTitle = 'Huruf Hijaiyah';
  static const int _currentIndex = 15;
  static const int _totalItems = 29;
  static const String _routeName = '/tahsin/hijaiyah';

  @override
  Widget build(BuildContext context) {
    final progress = _currentIndex / _totalItems;
    return InkWell(
      onTap: () => Get.toNamed(_routeName),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.menu_book_rounded,
                  color: AppTheme.accentOrange, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _lessonTitle,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Huruf ke-$_currentIndex/$_totalItems',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 12),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: Colors.white.withValues(alpha: 0.15),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.accentOrange),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.accentOrange,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Text(
                'Lanjut',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kartu "Progres Belajar" di grid Akses Cepat.
class _ProgresBelajarCard extends StatelessWidget {
  const _ProgresBelajarCard();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed('/riwayat-setoran'),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.card(context),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.lightAccent,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.local_fire_department_rounded,
                  color: AppTheme.primaryNavy, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progres Belajar',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Obx(() {
                    final avg = SetoranHistoryService.to.averageScore;
                    return Text(
                      avg > 0
                          ? 'Skor rata-rata ${avg.toStringAsFixed(1)}'
                          : 'Belum ada data',
                      style: TextStyle(
                          fontSize: 12, color: AppTheme.textMuted(context)),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded,
                color: AppTheme.textMuted(context)),
          ],
        ),
      ),
    );
  }
}
