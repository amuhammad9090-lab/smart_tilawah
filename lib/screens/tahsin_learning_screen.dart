import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/theme.dart';
import 'tahsin_lessons/hijaiyah_lesson.dart';
import 'tahsin_lessons/tanda_baca_lesson.dart';
import 'tahsin_lessons/makhraj_lesson.dart';

/// Hub "Materi Tahsin" — 3 modul (Huruf Hijaiyah, Tanda Baca & Harakat,
/// Makharijul Huruf)
class TahsinLearningScreen extends StatefulWidget {
  const TahsinLearningScreen({super.key});

  @override
  State<TahsinLearningScreen> createState() => _TahsinLearningScreenState();
}

class _TahsinLearningScreenState extends State<TahsinLearningScreen> {
  int? _expandedModule = 0;
  int _tandaBacaUnlocked = 1;
  int _makhrajUnlocked = 1;

  double get _hijaiyahProgress {
    final total = hijaiyahGroups.fold<int>(0, (sum, g) => sum + g.letters.length);
    final done = hijaiyahGroups
        .where((g) => g.isCompleted)
        .fold<int>(0, (sum, g) => sum + g.letters.length);
    return total == 0 ? 0 : done / total;
  }

  double get _tandaBacaProgress => (_tandaBacaUnlocked - 1).clamp(0, tandaBacaList.length) / tandaBacaList.length;
  double get _makhrajProgress => (_makhrajUnlocked - 1).clamp(0, makharijList.length) / makharijList.length;

  double get _overallProgress => (_hijaiyahProgress + _tandaBacaProgress + _makhrajProgress) / 3;

  Future<void> _openTandaBaca(int index) async {
    final result = await Get.to<bool>(() => TandaBacaDetailScreen(item: tandaBacaList[index]));
    if (!mounted) return;
    if (result == true && index + 1 > _tandaBacaUnlocked) {
      setState(() => _tandaBacaUnlocked = (index + 1).clamp(0, tandaBacaList.length));
    }
  }

  Future<void> _openMakhraj(int index) async {
    final result = await Get.to<bool>(() => MakhrajDetailScreen(item: makharijList[index]));
    if (!mounted) return;
    if (result == true && index + 1 > _makhrajUnlocked) {
      setState(() => _makhrajUnlocked = (index + 1).clamp(0, makharijList.length));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Materi Tahsin'),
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
                  colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Materi Tahsin',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Dasar membaca Al-Qur\'an: huruf, tanda baca, & tempat keluarnya huruf',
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

            // === Modul 1: Huruf Hijaiyah ===
            _buildExpandableModuleCard(
              moduleIndex: 0,
              icon: Icons.abc_rounded,
              title: 'Pengenalan Huruf Hijaiyah',
              subtitle: 'Alif hingga Ya\'',
              progress: _hijaiyahProgress,
              rows: [
                for (final group in hijaiyahGroups)
                  _Row(
                    title: group.title,
                    subtitle: 'Huruf hijaiyah',
                    isCompleted: group.isCompleted,
                    isLocked: group.isLocked,
                    onTap: () => Get.to(() => HijaiyahLessonScreen(title: group.title, letters: group.letters)),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // === Modul 2: Makharijul Huruf ===
            _buildExpandableModuleCard(
              moduleIndex: 1,
              icon: Icons.record_voice_over_rounded,
              title: 'Makharijul Huruf & Shifatul Huruf',
              subtitle: 'Tempat & Sifat Keluarnya Huruf',
              progress: _makhrajProgress,
              rows: [
                for (int i = 0; i < makharijList.length; i++)
                  _Row(
                    title: makharijList[i].name,
                    subtitle: makharijList[i].subtitle,
                    isCompleted: i < _makhrajUnlocked - 1,
                    isLocked: i > _makhrajUnlocked - 1,
                    onTap: i <= _makhrajUnlocked - 1 ? () => _openMakhraj(i) : null,
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // === Modul 3: Tanda Baca & Harakat ===
            _buildExpandableModuleCard(
              moduleIndex: 2,
              icon: Icons.format_size_rounded,
              title: 'Tanda Baca & Harakat',
              subtitle: 'Fathah, Kasrah, Dhommah, & lainnya',
              progress: _tandaBacaProgress,
              rows: [
                for (int i = 0; i < tandaBacaList.length; i++)
                  _Row(
                    title: tandaBacaList[i].name,
                    subtitle: tandaBacaList[i].symbol,
                    isCompleted: i < _tandaBacaUnlocked - 1,
                    isLocked: i > _tandaBacaUnlocked - 1,
                    onTap: i <= _tandaBacaUnlocked - 1 ? () => _openTandaBaca(i) : null,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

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
                    child: Icon(icon, size: 96, color: AppTheme.primaryNavy.withValues(alpha: 0.1)),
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
                                          AppTheme.primaryNavy.withValues(alpha: 0.8),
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
                                      color: AppTheme.primaryNavy,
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
                  color: row.isLocked ? AppTheme.textMuted(context) : AppTheme.primaryNavy,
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
                    Text(row.subtitle, style: TextStyle(fontSize: 12, color: AppTheme.textMuted(context))),
                  ],
                ),
              ),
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
                  decoration: BoxDecoration(color: AppTheme.primaryNavy, borderRadius: BorderRadius.circular(20)),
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
