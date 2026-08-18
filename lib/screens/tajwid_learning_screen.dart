import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/theme.dart';
import 'tahsin_lessons/tajwid_lesson.dart';
import 'tahsin_lessons/gharib_lesson.dart';

/// Hub "Materi Tajwid" — 2 modul (Pembelajaran Tajwid, Pengenalan
/// Gharib), MASING-MASING langsung ditampilin sebagai kartu yang bisa
/// di-expand buat nunjukin sub-pelajarannya di sini juga, sama polanya
/// kayak Materi Tahsin.
class TajwidLearningScreen extends StatefulWidget {
  const TajwidLearningScreen({super.key});

  @override
  State<TajwidLearningScreen> createState() => _TajwidLearningScreenState();
}

class _TajwidLearningScreenState extends State<TajwidLearningScreen> {
  int? _expandedModule = 0;

  // Progress dilacak linear per-modul — mulai dari 1 (item pertama
  // otomatis "lagi jalan").
  int _tajwidUnlocked = 1;
  int _gharibUnlocked = 1;

  double get _tajwidProgress => (_tajwidUnlocked - 1).clamp(0, tajwidRules.length) / tajwidRules.length;
  double get _gharibProgress => (_gharibUnlocked - 1).clamp(0, gharibList.length) / gharibList.length;
  double get _overallProgress => (_tajwidProgress + _gharibProgress) / 2;

  Future<void> _openTajwidRule(int index) async {
    final result = await Get.to<bool>(() => TajwidRuleDetailScreen(item: tajwidRules[index]));
    if (!mounted) return;
    if (result == true && index + 1 > _tajwidUnlocked) {
      setState(() => _tajwidUnlocked = (index + 1).clamp(0, tajwidRules.length));
    }
  }

  Future<void> _openGharib(int index) async {
    final result = await Get.to<bool>(() => GharibDetailScreen(item: gharibList[index]));
    if (!mounted) return;
    if (result == true && index + 1 > _gharibUnlocked) {
      setState(() => _gharibUnlocked = (index + 1).clamp(0, gharibList.length));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Materi Tajwid'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Info
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppTheme.accentOrange, AppTheme.darkNavy],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentOrange.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Materi Tajwid',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tingkatkan kefasihan ngaji dengan hukum tajwid & gharib',
                    style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.8)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: _overallProgress,
                            minHeight: 8,
                            backgroundColor: Colors.white.withValues(alpha: 0.2),
                            valueColor: AlwaysStoppedAnimation(Colors.white.withValues(alpha: 0.9)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${(_overallProgress * 100).toStringAsFixed(0)}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text(
              'Modul Pembelajaran',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.text(context)),
            ),
            const SizedBox(height: 16),

            // === Modul 1: Pembelajaran Tajwid ===
            _buildExpandableModuleCard(
              moduleIndex: 0,
              icon: Icons.library_books_rounded,
              title: 'Pembelajaran Tajwid',
              subtitle: 'Ghunnah, Nun & Mim Sukun, Idgham, Mad, & lainnya',
              progress: _tajwidProgress,
              rows: [
                for (int i = 0; i < tajwidRules.length; i++)
                  _Row(
                    title: tajwidRules[i].name,
                    subtitle: tajwidRules[i].description,
                    isCompleted: i < _tajwidUnlocked - 1,
                    isLocked: i > _tajwidUnlocked - 1,
                    onTap: i <= _tajwidUnlocked - 1 ? () => _openTajwidRule(i) : null,
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // === Modul 2: Pengenalan Gharib ===
            _buildExpandableModuleCard(
              moduleIndex: 1,
              icon: Icons.star_rounded,
              title: 'Pengenalan Gharib',
              subtitle: 'Bacaan-Bacaan Khusus',
              progress: _gharibProgress,
              rows: [
                for (int i = 0; i < gharibList.length; i++)
                  _Row(
                    title: gharibList[i].name,
                    subtitle: gharibList[i].description,
                    isCompleted: i < _gharibUnlocked - 1,
                    isLocked: i > _gharibUnlocked - 1,
                    onTap: i <= _gharibUnlocked - 1 ? () => _openGharib(i) : null,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Kartu modul yang bisa di-expand buat nampilin sub-pelajarannya
  // langsung di halaman ini — pola yang sama kayak Materi Tahsin.
  Widget _buildExpandableModuleCard({
    required int moduleIndex,
    required IconData icon,
    required String title,
    required String subtitle,
    required double progress,
    required List<_Row> rows,
  }) {
    final expanded = _expandedModule == moduleIndex;
    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() => _expandedModule = expanded ? null : moduleIndex),
          child: Card(
            margin: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Positioned(
                    right: -18,
                    bottom: -18,
                    child: Icon(icon, size: 96, color: AppTheme.accentOrange.withValues(alpha: 0.12)),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.text(context),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subtitle,
                                style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: progress,
                                        minHeight: 6,
                                        backgroundColor: AppTheme.divider(context),
                                        valueColor: AlwaysStoppedAnimation(
                                          AppTheme.accentOrange.withValues(alpha: 0.9),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    '${(progress * 100).toStringAsFixed(0)}%',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.accentOrange,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                          color: AppTheme.textMuted(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (expanded)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Column(
              children: [for (final row in rows) _buildGroupRow(context, row)],
            ),
          ),
      ],
    );
  }

  // Satu baris sub-pelajaran di dalam kartu modul yang di-expand. Status:
  // selesai (centang hijau), lagi jalan (tombol "Lanjutkan"), atau masih
  // terkunci (ikon gembok, gak bisa di-tap).
  Widget _buildGroupRow(BuildContext context, _Row row) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: row.isLocked ? AppTheme.bg(context) : AppTheme.card(context),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: row.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: row.isLocked ? AppTheme.divider(context) : AppTheme.lightAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.flag_rounded,
                  color: row.isLocked ? AppTheme.textMuted(context) : AppTheme.accentOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: row.isLocked ? AppTheme.textMuted(context) : AppTheme.text(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      row.subtitle,
                      style: TextStyle(fontSize: 12, color: AppTheme.textMuted(context)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (row.isCompleted)
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 18),
                )
              else if (row.isLocked)
                Icon(Icons.lock_rounded, color: AppTheme.textMuted(context), size: 20)
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(color: AppTheme.accentOrange, borderRadius: BorderRadius.circular(20)),
                  child: const Text(
                    'Lanjutkan',
                    style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Representasi generik 1 baris sub-pelajaran di dalam kartu modul yang
/// di-expand — dipakai bareng buat Pembelajaran Tajwid & Pengenalan
/// Gharib biar tampilannya konsisten satu sama lain.
class _Row {
  final String title;
  final String subtitle;
  final bool isCompleted;
  final bool isLocked;
  final VoidCallback? onTap;

  const _Row({
    required this.title,
    required this.subtitle,
    required this.isCompleted,
    required this.isLocked,
    required this.onTap,
  });
}
