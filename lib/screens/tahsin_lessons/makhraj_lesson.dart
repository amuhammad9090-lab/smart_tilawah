import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../widgets/audio_practice_panel.dart';

/// 5 makhraj utama (klasifikasi standar yang dipakai metode Wafa). List
/// ini dipakai bareng di tahsin_learning_screen.dart (buat nampilin baris
/// yang bisa di-expand, sama polanya kayak hijaiyahGroups) dan di sini
/// (fallback kalau diakses langsung lewat named route).
final List<MakhrajItem> makharijList = [
  MakhrajItem(
    id: 1,
    name: 'Al-Jauf',
    subtitle: 'Rongga mulut',
    description:
        'Tempat keluarnya huruf mad (huruf hidup panjang): Alif, Waw, dan Ya\' sukun yang didahului harakat sejenis. Suaranya gak nempel di satu titik tertentu, tapi memenuhi seluruh rongga mulut.',
    hurufBelonging: const ['ا', 'و', 'ي'],
    characteristics: 'Suara panjang & resonan, memenuhi rongga mulut tanpa titik sentuh tertentu',
    tips: 'Dengarkan gimana suara Alif, Waw, Ya\' panjang keluar mengalun dari dalam rongga mulut, bukan dari satu titik.',
    icon: Icons.record_voice_over_rounded,
  ),
  MakhrajItem(
    id: 2,
    name: 'Al-Halq',
    subtitle: 'Tenggorokan',
    description:
        'Huruf tenggorokan, dibagi 3 posisi: pangkal tenggorokan (ء ه), tengah tenggorokan (ع ح), dan ujung tenggorokan/dekat mulut (غ خ).',
    hurufBelonging: const ['ء', 'ه', 'ع', 'ح', 'غ', 'خ'],
    characteristics: 'Suara keluar dari 3 titik berbeda di sepanjang tenggorokan',
    tips: 'Rasakan getaran di tenggorokan pas ngucapin huruf-huruf ini — makin dalam titiknya, makin berat suaranya.',
    icon: Icons.mic_none_rounded,
  ),
  MakhrajItem(
    id: 3,
    name: 'Al-Lisan',
    subtitle: 'Lidah',
    description:
        'Makhraj paling banyak titiknya — sebagian besar huruf hijaiyah keluar dari lidah, mulai dari pangkal lidah dekat tenggorokan sampai ujung lidah dekat gigi.',
    hurufBelonging: const ['ق', 'ك', 'ج', 'ش', 'ي', 'ض', 'ل', 'ن', 'ر', 'ط', 'د', 'ت', 'ص', 'ز', 'س', 'ظ', 'ذ', 'ث'],
    characteristics: 'Suara dari berbagai titik di lidah — pangkal, tengah, tepi, sampai ujung',
    tips: 'Fokus ke bagian lidah mana yang nempel ke langit-langit/gigi buat tiap huruf — beda titik, beda huruf.',
    icon: Icons.spatial_audio_rounded,
  ),
  MakhrajItem(
    id: 4,
    name: 'Asy-Syafatain',
    subtitle: 'Dua bibir',
    description:
        'Huruf yang keluar dari bibir: Fa (bibir bawah nempel ujung gigi seri atas), serta Ba, Mim, Waw (kedua bibir).',
    hurufBelonging: const ['ف', 'ب', 'م', 'و'],
    characteristics: 'Suara dari posisi bibir — ada yang nempel penuh, ada yang cuma nyentuh gigi',
    tips: 'Perhatikan posisi bibir: Ba/Mim/Waw bibir ketemu penuh, Fa cuma bibir bawah nempel gigi atas.',
    icon: Icons.face_retouching_natural_rounded,
  ),
  MakhrajItem(
    id: 5,
    name: 'Al-Khaisyum',
    subtitle: 'Rongga hidung',
    description:
        'Bukan huruf tersendiri, tapi tempat keluarnya dengung (ghunnah) yang menyertai Nun & Mim bertasydid, serta Nun/Mim sukun dalam bacaan Idgham Bighunnah, Ikhfa, dan Iqlab.',
    hurufBelonging: const ['نّ', 'مّ'],
    characteristics: 'Dengung yang keluar lewat rongga hidung, menyertai bunyi Nun/Mim',
    tips: 'Tutup mulut sebentar sambil dengung — kalau suaranya masih bisa kedengeran, itu tandanya dengungnya lewat hidung.',
    icon: Icons.air_rounded,
  ),
];

/// Fallback kalau layar ini diakses langsung (mis. named route
/// `/tahsin/makhraj`) tanpa lewat accordion di tahsin_learning_screen.dart
/// — nampilin ke-5 makhraj sebagai list simpel, tap = buka detailnya.
class MakhrajLessonScreen extends StatelessWidget {
  const MakhrajLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Makharijul Huruf'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: makharijList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = makharijList[index];
          return Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppTheme.lightAccent, borderRadius: BorderRadius.circular(12)),
                child: Icon(item.icon, color: AppTheme.primaryNavy),
              ),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item.subtitle),
              trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(context)),
              onTap: () => Get.to(() => MakhrajDetailScreen(item: item)),
            ),
          );
        },
      ),
    );
  }
}

/// Detail 1 makhraj — kartu navy (deskripsi + huruf) + karakteristik +
/// tips + latihan audio (dengar-rekam-periksa). Tombol "Selesai" nandain
/// item ini kelar & pop balik dengan hasil `true` (dipakai
/// tahsin_learning_screen.dart buat mbuka kunci baris berikutnya).
class MakhrajDetailScreen extends StatelessWidget {
  final MakhrajItem item;
  const MakhrajDetailScreen({super.key, required this.item});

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
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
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
                  Text(
                    item.subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.7)),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Deskripsi:',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                        const SizedBox(height: 8),
                        Text(
                          item.description,
                          style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.9), height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Huruf:',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: item.hurufBelonging.map((huruf) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              child: Text(
                                huruf,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.divider(context)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Karakteristik:',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.text(context))),
                  const SizedBox(height: 8),
                  Text(
                    item.characteristics,
                    style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context), height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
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
              key: ValueKey('makhraj_${item.id}'),
              referenceAssetPath: '${AppConstants.audioPath}makhraj/${item.id}.mp3',
              recordingPrefix: 'makhraj',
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

class MakhrajItem {
  final int id;
  final String name;
  final String subtitle;
  final String description;
  final List<String> hurufBelonging;
  final String characteristics;
  final String tips;
  final IconData icon;

  const MakhrajItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.hurufBelonging,
    required this.characteristics,
    required this.tips,
    required this.icon,
  });
}
