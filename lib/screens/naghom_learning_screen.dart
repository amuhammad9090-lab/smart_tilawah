import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/theme.dart';
import 'naghom_lessons/maqom_lesson.dart';

class NaghomLearningScreen extends StatefulWidget {
  const NaghomLearningScreen({super.key});

  @override
  State<NaghomLearningScreen> createState() => _NaghomLearningScreenState();
}

class _NaghomLearningScreenState extends State<NaghomLearningScreen> {
  bool _expanded = true;

  // 7 maqom yang dipakai — sisanya (Kurd, Nawa, Ajam) dicabut.
  final List<MaqomItem> maqoms = [
    MaqomItem(
      id: 1,
      name: 'Maqom Bayyati',
      description:
          'Maqom paling umum dipakai buat buka bacaan, karakternya lembut dan hangat.',
      characteristics: 'Nada rendah-menengah, terasa tenang dan bersahaja',
      commonSurahs: 'Sering dipakai buat pembuka tilawah',
      progress: 1.0,
      isCompleted: true,
    ),
    MaqomItem(
      id: 2,
      name: 'Maqom Shoba',
      description:
          'Maqom dengan nuansa syahdu dan mendayu, cocok buat ayat yang penuh perenungan.',
      characteristics: 'Nada menurun, terasa syahdu dan menyentuh',
      commonSurahs: 'Sering dipakai di ayat-ayat yang menyentuh hati',
      progress: 0.4,
      isCompleted: false,
    ),
    MaqomItem(
      id: 3,
      name: 'Maqom Hijaz',
      description:
          'Maqom dengan nuansa padang pasir yang khas, sering kedengeran di adzan.',
      characteristics: 'Nada khas Timur Tengah, merdu dan menggugah',
      commonSurahs: 'Populer dipakai di banyak ayat panjang',
      progress: 0.0,
      isCompleted: false,
    ),
    MaqomItem(
      id: 4,
      name: 'Maqom Nahawand',
      description:
          'Maqom dengan nuansa syahdu mendalam, mirip tangga nada minor.',
      characteristics: 'Nada dalam dan emosional',
      commonSurahs: 'Sering dipakai di ayat-ayat kisah dan ibrah',
      progress: 0.0,
      isCompleted: false,
    ),
    MaqomItem(
      id: 5,
      name: 'Maqom Rast',
      description:
          'Maqom paling dasar dan seimbang, jadi fondasi buat maqom-maqom lain.',
      characteristics: 'Nada normal, mudah dipelajari pemula',
      commonSurahs: 'Sebagian besar surah cocok pakai maqom ini',
      progress: 0.0,
      isCompleted: false,
    ),
    MaqomItem(
      id: 6,
      name: 'Maqom Sika',
      description:
          'Maqom yang halus dan penuh perasaan, biasa dipakai di tengah tilawah.',
      characteristics: 'Nada lembut, terasa dalam dan personal',
      commonSurahs: 'Sering jadi variasi di tengah bacaan panjang',
      progress: 0.0,
      isCompleted: false,
    ),
    MaqomItem(
      id: 7,
      name: 'Maqom Jiharkah',
      description:
          'Maqom dengan nuansa cerah dan penuh semangat, nada lebih tinggi dari Rast.',
      characteristics: 'Nada tinggi, terasa lapang dan penuh harap',
      commonSurahs: 'Cocok buat ayat-ayat kabar gembira',
      progress: 0.0,
      isCompleted: false,
    ),
  ];

  double get _overallProgress =>
      maqoms.map((m) => m.progress).reduce((a, b) => a + b) / maqoms.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Naghom Qur\'an'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Modul Pembelajaran',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.text(context),
              ),
            ),
            const SizedBox(height: 16),

            // === Kartu modul (bisa di-expand) ===
            GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -18,
                        bottom: -18,
                        child: Icon(
                          Icons.music_note_rounded,
                          size: 96,
                          color: AppTheme.primaryNavy.withValues(alpha: 0.1),
                        ),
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
                                    'Pengenalan Maqom Naghom',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.text(context),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Bayyati hingga Jiharkah',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppTheme.textMuted(context),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                          child: LinearProgressIndicator(
                                            value: _overallProgress,
                                            minHeight: 6,
                                            backgroundColor:
                                                AppTheme.divider(context),
                                            valueColor: AlwaysStoppedAnimation(
                                              AppTheme.primaryNavy
                                                  .withValues(alpha: 0.8),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        '${(_overallProgress * 100).toStringAsFixed(0)}%',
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
                              _expanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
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

            if (_expanded)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  children: [
                    for (final maqom in maqoms) _buildMaqomRow(context, maqom),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Satu baris maqom — icon bendera, nama, status (selesai/lanjutkan/terkunci).
  // Urutan progres dikunci sekuensial: maqom berikutnya baru kebuka kalau
  // yang sebelum dia udah selesai.
  Widget _buildMaqomRow(BuildContext context, MaqomItem maqom) {
    final index = maqoms.indexOf(maqom);
    final isLocked = index > 0 && !maqoms[index - 1].isCompleted;
    final isNext = !maqom.isCompleted && !isLocked;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: isLocked ? AppTheme.bg(context) : AppTheme.card(context),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: isLocked
            ? null
            : () => Get.to(() => MaqomLessonScreen(maqom: maqom)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color:
                      isLocked ? AppTheme.divider(context) : AppTheme.lightAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.flag_rounded,
                  color:
                      isLocked ? AppTheme.textMuted(context) : AppTheme.primaryNavy,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maqom.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isLocked
                            ? AppTheme.textMuted(context)
                            : AppTheme.text(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Naghom',
                      style: TextStyle(
                          fontSize: 12, color: AppTheme.textMuted(context)),
                    ),
                  ],
                ),
              ),
              if (maqom.isCompleted)
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 18),
                )
              else if (isLocked)
                Icon(Icons.lock_rounded,
                    color: AppTheme.textMuted(context), size: 20)
              else if (isNext)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryNavy,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Lanjutkan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class MaqomItem {
  final int id;
  final String name;
  final String description;
  final String characteristics;
  final String commonSurahs;
  final double progress;
  final bool isCompleted;

  MaqomItem({
    required this.id,
    required this.name,
    required this.description,
    required this.characteristics,
    required this.commonSurahs,
    required this.progress,
    required this.isCompleted,
  });
}
