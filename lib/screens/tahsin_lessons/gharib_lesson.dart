import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../widgets/audio_practice_panel.dart';

/// 7 bacaan gharib. List ini dipakai bareng di tajwid_learning_screen.dart
/// (buat nampilin baris yang bisa di-expand, sama polanya kayak di Materi
/// Tahsin) dan di sini (fallback kalau diakses langsung lewat named route).
final List<GharibItem> gharibList = [
  GharibItem(
    id: 1,
    name: 'Isymam',
    description: 'Isyarat bibir tanpa suara',
    example: 'لَا تَأْمَنَّا (QS. Yusuf: 11)',
    explanation:
        'Isymam adalah memoncongkan (mecucu-kan) kedua bibir tanpa mengeluarkan suara maupun bunyi tambahan, sebagai isyarat harakat dhommah, saat berhenti pada huruf yang aslinya bertanda tersebut.',
    tips: 'Latihan di depan cermin: rapatkan lalu majukan bibir sesaat setelah suara huruf terakhir berhenti, tanpa bersuara.',
  ),
  GharibItem(
    id: 2,
    name: 'Imalah',
    description: 'Kemiringan bunyi Fathah ke arah Kasrah',
    example: 'مَجْرَاهَا (QS. Hud: 41)',
    explanation:
        'Imalah adalah membaca condong/miring suatu huruf berharakat fathah ke arah bunyi kasrah (menyerupai bunyi "e"), sehingga suara Alif seakan menuju bunyi Ya.',
    tips: 'Jangan dibaca fathah murni maupun kasrah penuh — cari posisi tengah, dengarkan referensi berulang-ulang.',
  ),
  GharibItem(
    id: 3,
    name: 'Tashil',
    description: 'Meringankan bacaan dua Hamzah',
    example: 'ءَأَعْجَمِيٌّ (QS. Fushshilat: 44)',
    explanation:
        'Tashil adalah meringankan bacaan ketika bertemu dua huruf Hamzah dalam satu kata, dengan cara membaca Hamzah kedua di antara bunyi Hamzah dan Alif (tidak jelas Hamzah, tidak pula jelas Alif).',
    tips: 'Ucapkan Hamzah pertama dengan jelas, lalu lunakkan Hamzah kedua — jangan sampai terdengar seperti dua Hamzah penuh.',
  ),
  GharibItem(
    id: 4,
    name: 'Naql',
    description: 'Memindah harakat huruf ke huruf sebelumnya',
    example: 'مَنِ اسْمُهُ (QS. Al-Hujurat: 11)',
    explanation:
        'Naql adalah memindahkan harakat hamzah washal ke huruf sukun sebelumnya, sehingga hamzah washal tersebut tidak dibaca dan huruf sebelumnya langsung berharakat sesuai harakat yang dipindah.',
    tips: 'Baca huruf sebelum hamzah washal langsung dengan harakat barunya, seolah hamzah washal-nya tidak pernah ada.',
  ),
  GharibItem(
    id: 5,
    name: 'Shifr (Mustadir/Mustathil)',
    description: 'Tanda bulat kecil di atas huruf',
    example: 'قَوَارِيرَا۟ (QS. Al-Insan: 15-16)',
    explanation:
        'Shifr adalah tanda bulatan kecil (mustadir = bulat penuh, mustathil = lonjong) di atas huruf Alif, Waw, atau Ya yang menunjukkan huruf tersebut tidak dibaca panjang (tidak dianggap huruf mad), murni hanya tulisan.',
    tips: 'Kalau ketemu tanda bulat kecil di atas huruf mad, lewati saja — jangan dipanjangkan bacaannya.',
  ),
  GharibItem(
    id: 6,
    name: 'Saktah',
    description: 'Berhenti sejenak tanpa bernapas',
    example: 'مَرْقَدِنَا هَٰذَا (QS. Yasin: 52)',
    explanation:
        'Saktah adalah berhenti sejenak (kira-kira 2 harakat) tanpa mengambil napas, sebelum melanjutkan ke kata berikutnya, sebagai penegas makna agar tidak tercampur dengan kata sesudahnya.',
    tips: 'Tahan napas, jangan sampai keluar suara maupun jeda napas, lalu lanjutkan bacaan langsung setelah 2 harakat.',
  ),
  GharibItem(
    id: 7,
    name: 'Ibdal',
    description: 'Penggantian bunyi satu huruf ke huruf lain',
    example: 'الصِّرَاطَ / السِّرَاطَ (QS. Al-Fatihah: 6)',
    explanation:
        'Ibdal adalah penggantian pengucapan satu huruf dengan huruf lain sesuai riwayat qiraat tertentu, misalnya huruf Sin dibaca menjadi Shad pada kondisi tertentu, tanpa mengubah makna aslinya.',
    tips: 'Ikuti riwayat/mushaf yang dipakai — perhatikan tanda kecil di atas huruf sebagai penunjuk bacaan pengganti.',
  ),
];

/// Fallback kalau layar ini diakses langsung (mis. named route
/// `/tahsin/gharib`) tanpa lewat accordion di tajwid_learning_screen.dart
/// — nampilin ke-7 gharib sebagai list simpel, tap = buka detailnya.
class GharibLessonScreen extends StatelessWidget {
  const GharibLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Pengenalan Gharib'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: gharibList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = gharibList[index];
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
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item.description),
              trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(context)),
              onTap: () => Get.to(() => GharibDetailScreen(item: item)),
            ),
          );
        },
      ),
    );
  }
}

/// Detail 1 bacaan gharib — kartu gradient (nama + contoh) + penjelasan +
/// tips + latihan audio. Tombol "Selesai" nandain item ini kelar & pop
/// balik dengan hasil `true` (dipakai tajwid_learning_screen.dart buat
/// mbuka kunci baris berikutnya).
class GharibDetailScreen extends StatelessWidget {
  final GharibItem item;
  const GharibDetailScreen({super.key, required this.item});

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
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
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
              key: ValueKey('gharib_${item.id}'),
              referenceAssetPath: '${AppConstants.audioPath}gharib/${item.id}.mp3',
              recordingPrefix: 'gharib',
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

class GharibItem {
  final int id;
  final String name;
  final String description;
  final String example;
  final String explanation;
  final String tips;

  const GharibItem({
    required this.id,
    required this.name,
    required this.description,
    required this.example,
    required this.explanation,
    required this.tips,
  });
}
