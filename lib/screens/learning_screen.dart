import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../services/audio_service.dart';
import '../services/setoran_history_service.dart';
import '../utils/app_colors.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';
import 'quran_screen.dart';
import 'setoran_bacaan_screen.dart';
import 'tahsin_learning_screen.dart';
import 'tajwid_learning_screen.dart';
import 'naghom_learning_screen.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  static const double _cardOverlap = 180;
  static const double _cardGapAfter = 18;

  final GlobalKey _headerKey = GlobalKey();
  final GlobalKey<RefreshIndicatorState> _refreshKey =
      GlobalKey<RefreshIndicatorState>();
  double _headerDragDistance = 0;
  double _headerHeight = 420;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureHeader());
  }

  void _measureHeader() {
    final renderBox =
        _headerKey.currentContext?.findRenderObject() as RenderBox?;
    final measured = renderBox?.size.height;
    if (measured != null && measured != _headerHeight && mounted) {
      setState(() => _headerHeight = measured);
    }
  }

  // === Alur Belajar: 4 tahap utama, tiap tahap masuk ke halaman modulnya
  // sendiri (GetX). ===
  late final List<AlurItem> _alurBelajar = [
    AlurItem(
      step: 1,
      title: 'Materi Tahsin',
      subtitle: 'Huruf Hijaiyah, Tanda Baca, & Makharijul Huruf',
      description:
          'Mulai dari dasar: pengenalan huruf hijaiyah, tanda baca, sampai makharijul & shifatul huruf',
      icon: Icons.menu_book_rounded,
      color: AppColors.tahsinIcon,
      onTap: () => Get.to(() => const TahsinLearningScreen()),
    ),
    AlurItem(
      step: 2,
      title: 'Materi Tajwid',
      subtitle: 'Hukum Bacaan & Pengenalan Gharib',
      description:
          'Kuasai hukum-hukum tajwid seperti Ghunnah, Idgham, Mad, sampai bacaan gharib',
      icon: Icons.style_rounded,
      color: AppColors.tajwidIcon,
      onTap: () => Get.to(() => const TajwidLearningScreen()),
    ),
    AlurItem(
      step: 3,
      title: 'Setoran Bacaan Tahsin',
      subtitle: 'Uji bacaanmu dengan AI',
      description:
      'Setorkan bacaanmu dan dapatkan penilaian & koreksi otomatis dari AI',
      icon: Icons.mic_rounded,
      color: AppColors.setoranIcon,
      onTap: () => Get.to(() => const SetoranBacaanScreen()),
    ),
    AlurItem(
      step: 4,
      title: 'Naghom Qur\'an',
      subtitle: 'Pengenalan Maqom Naghom',
      description: 'Pelajari macam-macam maqom naghom dalam membaca Al-Qur\'an',
      icon: Icons.music_note_rounded,
      color: AppColors.naghomIcon,
      onTap: () => Get.to(() => const NaghomLearningScreen()),
    ),
  ];

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Status bar transparan, numpang langsung di atas warna navy header-nya.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            // Layer bawah: list yang discroll, lewat di belakang header.
            SafeArea(
              top: false,
              bottom: false,
              child: RefreshIndicator(
                key: _refreshKey,
                onRefresh: _onRefresh,
                color: AppTheme.accentOrange,
                backgroundColor: AppTheme.card(context),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: _headerHeight),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                            20, _cardGapAfter, 20, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // === Alur Belajar ===
                            Text(
                              'Alur Belajar',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.text(context),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Mulai pelajaran ngaji kamu di sini',
                              style: TextStyle(
                                  fontSize: 13, color: AppTheme.textMuted(context)),
                            ),
                            const SizedBox(height: 16),

                            for (final alur in _alurBelajar)
                              _buildAlurCard(context, alur),

                            const SizedBox(height: 16),

                            // === Sudah Murajaah Belum? ===
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Sudah Murajaah Belum?',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.text(context),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Get.to(() => const QuranScreen()),
                                  style: TextButton.styleFrom(
                                      foregroundColor: AppTheme.accentOrange),
                                  child: const Text('Lihat Semua'),
                                ),
                              ],
                            ),
                            Text(
                              'Uji pelafalan ngajimu secara langsung',
                              style: TextStyle(
                                  fontSize: 13, color: AppTheme.textMuted(context)),
                            ),
                            const SizedBox(height: 12),
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Lanjutkan murajaah kamu',
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: AppTheme.textMuted(context)),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Al-Fatihah : 1',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.text(context),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.text(context),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "bismillāhir-raḥmānir-raḥīm",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: AppTheme.textMuted(context)),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: () =>
                                            Get.to(() => const QuranScreen()),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              AppTheme.accentOrange,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 14),
                                        ),
                                        child: const Text('Mulai Murajaah'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),

                            // === Setoran ayat yuk! ===
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Setoran ayat yuk!',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.text(context),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Get.to(() => const SetoranBacaanScreen()),
                                  style: TextButton.styleFrom(
                                      foregroundColor: AppTheme.accentOrange),
                                  child: const Text('Lihat Semua'),
                                ),
                              ],
                            ),
                            Text(
                              'Setoranmu akan dikoreksi oleh ustadz',
                              style: TextStyle(
                                  fontSize: 13, color: AppTheme.textMuted(context)),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _buildSetoranCard(
                                    label: 'Al-Ikhlas : 1',
                                    arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
                                    translit: "qul huwallāhu aḥad",
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: _buildSetoranCard(
                                    label: 'Al-Kautsar : 1',
                                    arabic: 'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ',
                                    translit: "innā a'ṭaynākal-kauṡar",
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Layer atas: header + kartu pencapaian, dipaku di posisi tetap.
            // Dibungkus GestureDetector khusus drag vertikal.
            SafeArea(
              top: false,
              bottom: false,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onVerticalDragUpdate: (details) {
                  if (details.primaryDelta != null &&
                      details.primaryDelta! > 0) {
                    _headerDragDistance += details.primaryDelta!;
                  }
                },
                onVerticalDragEnd: (_) {
                  if (_headerDragDistance > 80) {
                    _refreshKey.currentState?.show();
                  }
                  _headerDragDistance = 0;
                },
                child: KeyedSubtree(
                  key: _headerKey,
                  child: _buildAiAchievementHeader(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Kartu 1 tahap alur belajar.
  Widget _buildAlurCard(BuildContext context, AlurItem alur) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: alur.onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                right: -10,
                bottom: -10,
                child: Icon(
                  alur.icon,
                  size: 56,
                  color: alur.color.withValues(alpha: 0.12),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: alur.color,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${alur.step}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            alur.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.text(context),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            alur.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textMuted(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: AppTheme.textMuted(context)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSetoranCard(
      {required String label,
      required String arabic,
      required String translit}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.text(context)),
            ),
            const SizedBox(height: 10),
            Text(
              arabic,
              textAlign: TextAlign.right,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.text(context)),
            ),
            const SizedBox(height: 6),
            Text(
              translit,
              style:
                  TextStyle(fontSize: 11, color: AppTheme.textMuted(context)),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.to(() => const SetoranBacaanScreen()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  textStyle: const TextStyle(fontSize: 12),
                ),
                child: const Text('Setor sekarang'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAIPracticeDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: StatefulBuilder(
          builder: (context, setModalState) => Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Handle
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.divider(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 24),

                const Text(
                  'Sesi Latihan AI',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bacakan ayat dan dapatkan feedback instan',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textMuted(context),
                  ),
                ),
                const SizedBox(height: 32),

                // Verse to recite
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.lightAccent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.text(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),

                // Microphone Button
                Obx(() {
                  final isRecording = AudioService.to.isRecording.value;
                  final hasRecording = AudioService.to.hasRecording;
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          if (isRecording) {
                            final result =
                                await AudioService.to.stopRecording();
                            if (context.mounted && !result.success) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    result.errorMessage ??
                                        AppConstants.errorRecordingFailed,
                                  ),
                                ),
                              );
                            }
                          } else {
                            await AudioService.to.discardLastRecording();
                            final started = await AudioService.to
                                .startRecording(
                                    fileNamePrefix: 'quick_practice');
                            if (context.mounted && !started) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(AppConstants
                                      .errorMicrophonePermissionDenied),
                                ),
                              );
                            }
                          }
                        },
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                isRecording ? Colors.red : AppTheme.primaryNavy,
                            boxShadow: [
                              BoxShadow(
                                color: (isRecording
                                        ? Colors.red
                                        : AppTheme.primaryNavy)
                                    .withValues(alpha: 0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(
                            isRecording ? Icons.stop : Icons.mic,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isRecording
                            ? '${AudioService.to.recordingSeconds.value}s — Merekam...'
                            : hasRecording
                                ? 'Rekaman tersimpan ✓'
                                : 'Ketuk untuk mulai',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.text(context),
                        ),
                      ),
                    ],
                  );
                }),
                const Spacer(),

                // Tips
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryOrange.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_rounded,
                        color: AppTheme.primaryNavy,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Ucapkan dengan jelas dan lafalkan setiap huruf dengan benar',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.darkNavy,
                          ),
                        ),
                      ),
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

  // === Header "pencapaian" Navy di atas ===
  static const double _headerBleed = 180;

  Widget _buildAiAchievementHeader(BuildContext context) {
    return Column(
      // PENTING: harus .min. Widget ini dipakai sebagai child langsung
      // dari Stack (bareng layer scroll di baliknya) buat efek "fixed
      // header".
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: -_headerBleed,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(32)),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                  20, 16 + MediaQuery.of(context).padding.top, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Belajar',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Yuk lanjutin belajar ngaji kamu',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding:
              const EdgeInsets.fromLTRB(20, _headerBleed - _cardOverlap, 20, 0),
          child: _buildAchievementCard(context),
        ),
      ],
    );
  }

  // Kartu "pencapaian" — numpang-tindih di batas bawah header navy,
  // langsung kelihatan begitu buka halaman Belajar.
  Widget _buildAchievementCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkNavy,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _AchievementStat(
                  icon: Icons.menu_book_rounded,
                  iconColor: AppColors.statMateriIcon,
                  value: '0/123',
                  label: 'Materi',
                  onTap: () => Get.to(() => const TahsinLearningScreen()),
                ),
              ),
              Expanded(
                child: _AchievementStat(
                  icon: Icons.mic_rounded,
                  iconColor: AppColors.statMurajaahIcon,
                  value: '1/6236',
                  label: 'Ayat',
                  sublabel: 'Murajaah',
                  onTap: () => Get.to(() => const QuranScreen()),
                ),
              ),
              Expanded(
                child: Obx(() => _AchievementStat(
                      icon: Icons.chat_bubble_rounded,
                      iconColor: AppColors.statSetoranIcon,
                      value: '${SetoranHistoryService.to.totalSetoran}/6236',
                      label: 'Ayat',
                      sublabel: 'Setor ayat',
                      onTap: () => _showAIPracticeDialog(context),
                    )),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.white.withValues(alpha: 0.12), height: 1),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.access_time_filled_rounded,
                  color: AppTheme.accentOrange, size: 20),
              const SizedBox(width: 10),
              const Text(
                'Target Harian',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
              const Spacer(),
              // NOTE: belum ada tracking waktu belajar harian — placeholder.
              Text(
                '0 Menit/0 Menit',
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.toNamed('/riwayat-setoran'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentOrange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Lihat kemajuan',
                  style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}

// Satu statistik di kartu pencapaian (icon bulat, angka, label).
class _AchievementStat extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;
  final String? sublabel;
  final VoidCallback onTap;

  const _AchievementStat({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
    required this.onTap,
    this.sublabel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(height: 10),
            Text(
              sublabel ?? label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              sublabel != null ? '$value $label' : value,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6), fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class AlurItem {
  final int step;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  AlurItem({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
