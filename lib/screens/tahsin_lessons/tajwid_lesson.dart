import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../widgets/audio_practice_panel.dart';

/// 8 hukum tajwid. List ini dipakai bareng di tajwid_learning_screen.dart
/// (buat nampilin baris yang bisa di-expand, sama polanya kayak di Materi
/// Tahsin) dan di sini (fallback kalau diakses langsung lewat named route).
final List<TajwidRuleItem> tajwidRules = [
  TajwidRuleItem(
    id: 1,
    name: 'Hukum Ghunnah',
    description: 'Dengung pada huruf Nun & Mim bertasydid',
    example: 'إِنَّ — ثُمَّ',
    explanation:
        'Ghunnah adalah dengung yang keluar dari pangkal hidung (khaisyum), wajib dibaca saat menjumpai huruf Nun (ن) atau Mim (م) yang bertasydid. Panjang dengungnya kira-kira 2 harakat.',
    tips: 'Tutup mulut sedikit lalu rasakan getaran suara keluar dari hidung, tahan selama 2 harakat.',
  ),
  TajwidRuleItem(
    id: 2,
    name: 'Hukum Nun Sukun & Tanwin',
    description: 'Izhar, Idgham, Iqlab, & Ikhfa',
    example: 'مَنْ آمَنَ — مِنْ بَعْدِ — مَنْ يَقُولُ',
    explanation:
        'Nun sukun (نْ) atau tanwin (ـً ـٍ ـٌ) punya 4 hukum bacaan tergantung huruf setelahnya: Izhar Halqi (jelas, di depan huruf tenggorokan), Idgham (melebur ke huruf setelahnya, ada yang berdengung/bighunnah dan tidak/bilaghunnah), Iqlab (berubah jadi bunyi Mim di depan huruf Ba), dan Ikhfa Haqiqi (samar-samar, didengungkan).',
    tips: 'Hafalkan dulu 4 kelompok hurufnya, lalu latih satu per satu contoh sampai kedengaran bedanya.',
  ),
  TajwidRuleItem(
    id: 3,
    name: 'Hukum Mim Sukun',
    description: 'Izhar Syafawi, Idgham Mimi, & Ikhfa Syafawi',
    example: 'هُمْ فِيهَا — لَهُمْ مَا — أَمْ لَمْ',
    explanation:
        'Mim sukun (مْ) punya 3 hukum bacaan tergantung huruf setelahnya: Izhar Syafawi (jelas, di depan huruf selain Ba dan Mim), Idgham Mimi (melebur saat bertemu Mim lagi, berdengung), dan Ikhfa Syafawi (samar berdengung saat bertemu huruf Ba).',
    tips: 'Perhatikan huruf tepat setelah Mim sukun — itu kuncinya untuk menentukan hukum mana yang berlaku.',
  ),
  TajwidRuleItem(
    id: 4,
    name: 'Hukum Idgham',
    description: 'Mutamatsilain, Mutajanisain, & Mutaqaribain',
    example: 'قُلْ رَبِّ — قَدْ تَبَيَّنَ — بَلْ رَفَعَهُ',
    explanation:
        'Idgham secara umum adalah meleburnya satu huruf sukun ke huruf sesudahnya yang sejenis atau berdekatan makhraj/sifatnya: Mutamatsilain (dua huruf sama persis), Mutajanisain (makhraj sama, sifat beda), dan Mutaqaribain (makhraj/sifat berdekatan).',
    tips: 'Jangan berhenti di huruf pertama — langsung lebur & lanjutkan ke huruf kedua tanpa jeda.',
  ),
  TajwidRuleItem(
    id: 5,
    name: 'Alif Lam Syamsiyah & Qamariyah',
    description: 'Alif Lam yang dilebur & yang dibaca jelas',
    example: 'الشَّمْسُ — الْقَمَرُ',
    explanation:
        'Alif Lam Syamsiyah: huruf Lam tidak diucapkan (melebur ke huruf setelahnya, ditandai tasydid) saat bertemu 14 huruf syamsiyah. Alif Lam Qamariyah: huruf Lam dibaca jelas (sukun) saat bertemu 14 huruf qamariyah sisanya.',
    tips: 'Cek tanda baca di mushaf: kalau ada tasydid setelah Lam artinya Syamsiyah, kalau Lam bertanda sukun artinya Qamariyah.',
  ),
  TajwidRuleItem(
    id: 6,
    name: 'Hukum Ro\' dan Lam',
    description: 'Tafkhim (tebal) & Tarqiq (tipis)',
    example: 'رَبَّنَا — عَلَيْهِمْ',
    explanation:
        'Huruf Ro (ر) dan Lam pada lafal Allah (لله) punya kondisi dibaca tebal (tafkhim) atau tipis (tarqiq), tergantung harakat huruf itu sendiri, huruf sebelumnya, dan posisinya dalam kata.',
    tips: 'Ro berharakat fathah/dhommah cenderung tebal, berharakat kasrah cenderung tipis — latih dengan banyak contoh.',
  ),
  TajwidRuleItem(
    id: 7,
    name: 'Qolqolah',
    description: 'Pantulan suara pada huruf ق ط ب ج د',
    example: 'يَقْطَعُونَ — الْفَلَقِ',
    explanation:
        'Qolqolah adalah pantulan/getaran suara saat mengucapkan salah satu dari 5 huruf (ق ط ب ج د) dalam keadaan sukun. Ada Qolqolah Sughra (di tengah kata) dan Qolqolah Kubra (di akhir kata/waqaf, pantulannya lebih kuat).',
    tips: 'Jangan ditekan berlebihan — pantulan harus ringan dan natural, bukan seperti huruf berharakat.',
  ),
  TajwidRuleItem(
    id: 8,
    name: 'Hukum Mad',
    description: 'Mad Thabi\'i & Mad Far\'i (menyeluruh)',
    example: 'قَالَ — يَقُولُونَ — جَاءَ',
    explanation:
        'Mad adalah memanjangkan bacaan pada huruf Alif, Waw, atau Ya sukun yang didahului harakat sejenis. Mad Thabi\'i (asli) panjangnya 2 harakat, sedangkan Mad Far\'i (cabang, seperti Mad Wajib Muttashil, Mad Jaiz Munfashil, Mad Aridh Lissukun, dll.) punya panjang 4-6 harakat tergantung sebabnya.',
    tips: 'Latih hitungan ketukan dengan jari dulu sebelum melafalkan, biar panjang bacaan konsisten.',
  ),
];

/// Fallback kalau layar ini diakses langsung (mis. named route
/// `/tahsin/tajwid`) tanpa lewat accordion di tajwid_learning_screen.dart
/// — nampilin ke-8 hukum sebagai list simpel, tap = buka detailnya.
class TajwidLessonScreen extends StatelessWidget {
  const TajwidLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Pembelajaran Tajwid'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: tajwidRules.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final rule = tajwidRules[index];
          return Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppTheme.lightAccent, borderRadius: BorderRadius.circular(12)),
                child: Text('${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryNavy)),
              ),
              title: Text(rule.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(rule.description),
              trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(context)),
              onTap: () => Get.to(() => TajwidRuleDetailScreen(item: rule)),
            ),
          );
        },
      ),
    );
  }
}

/// Detail 1 hukum tajwid — kartu gradient (nama + contoh) + penjelasan +
/// tips + latihan audio. Tombol "Selesai" nandain item ini kelar & pop
/// balik dengan hasil `true` (dipakai tajwid_learning_screen.dart buat
/// mbuka kunci baris berikutnya).
class TajwidRuleDetailScreen extends StatelessWidget {
  final TajwidRuleItem item;
  const TajwidRuleDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: Text(item.name),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppTheme.accentOrange, AppTheme.darkNavy],
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.description,
                    style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.85)),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    item.example,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.card(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.divider(context)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Penjelasan:',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.text(context))),
                  const SizedBox(height: 8),
                  Text(
                    item.explanation,
                    style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context), height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: AppTheme.lightAccent, borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💡 Tips Pelafalan:',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.primaryNavy)),
                  const SizedBox(height: 8),
                  Text(
                    item.tips,
                    style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context), height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            AudioPracticePanel(
              key: ValueKey('tajwid_${item.id}'),
              referenceAssetPath: '${AppConstants.audioPath}tajwid/${item.id}.mp3',
              recordingPrefix: 'tajwid',
              practiceLabel: item.name,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Get.back(result: true),
                icon: const Icon(Icons.check_rounded),
                label: const Text('Selesai'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TajwidRuleItem {
  final int id;
  final String name;
  final String description;
  final String example;
  final String explanation;
  final String tips;

  const TajwidRuleItem({
    required this.id,
    required this.name,
    required this.description,
    required this.example,
    required this.explanation,
    required this.tips,
  });
}
