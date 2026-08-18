import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../widgets/audio_practice_panel.dart';

/// 8 tanda baca & harakat. List ini dipakai bareng di
/// tahsin_learning_screen.dart (buat nampilin baris yang bisa di-expand,
/// sama polanya kayak hijaiyahGroups) dan di sini (fallback kalau diakses
/// langsung lewat named route).
const List<TandaBacaItem> tandaBacaList = [
  TandaBacaItem(
    name: 'Fathah',
    symbol: 'َ',
    example: 'بَ (ba)',
    description: 'Tanda baca yang berbunyi "a", ditulis sebagai garis kecil miring di atas huruf.',
  ),
  TandaBacaItem(
    name: 'Kasrah',
    symbol: 'ِ',
    example: 'بِ (bi)',
    description: 'Tanda baca yang berbunyi "i", ditulis sebagai garis kecil miring di bawah huruf.',
  ),
  TandaBacaItem(
    name: 'Dhommah',
    symbol: 'ُ',
    example: 'بُ (bu)',
    description: 'Tanda baca yang berbunyi "u", ditulis seperti huruf waw kecil di atas huruf.',
  ),
  TandaBacaItem(
    name: 'Sukun',
    symbol: 'ْ',
    example: 'بْ (b-)',
    description: 'Tanda baca yang gak ada bunyi vokalnya — huruf dibaca mati/konsonan murni.',
  ),
  TandaBacaItem(
    name: 'Tanwin Fathah',
    symbol: 'ً',
    example: 'بً (ban)',
    description: 'Fathah ganda di akhir kata, dibaca dengan tambahan bunyi "n" (seperti "-an").',
  ),
  TandaBacaItem(
    name: 'Tanwin Kasrah',
    symbol: 'ٍ',
    example: 'بٍ (bin)',
    description: 'Kasrah ganda di akhir kata, dibaca dengan tambahan bunyi "n" (seperti "-in").',
  ),
  TandaBacaItem(
    name: 'Tanwin Dhommah',
    symbol: 'ٌ',
    example: 'بٌ (bun)',
    description: 'Dhommah ganda di akhir kata, dibaca dengan tambahan bunyi "n" (seperti "-un").',
  ),
  TandaBacaItem(
    name: 'Tasydid',
    symbol: 'ّ',
    example: 'بّ (bb)',
    description: 'Tanda yang mempertegas/menggandakan huruf — dibaca dengan penekanan lebih kuat & lebih lama.',
  ),
];

/// Fallback kalau layar ini diakses langsung (mis. named route
/// `/tahsin/tanda-baca`) tanpa lewat accordion di
/// tahsin_learning_screen.dart — nampilin ke-8 tanda baca sebagai list
/// simpel, tap = buka detailnya.
class TandaBacaLessonScreen extends StatelessWidget {
  const TandaBacaLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Tanda Baca & Harakat'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: tandaBacaList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = tandaBacaList[index];
          return Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppTheme.lightAccent, borderRadius: BorderRadius.circular(12)),
                child: Text(item.symbol, style: const TextStyle(fontSize: 22, color: AppTheme.primaryNavy)),
              ),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item.example),
              trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(context)),
              onTap: () => Get.to(() => TandaBacaDetailScreen(item: item)),
            ),
          );
        },
      ),
    );
  }
}

/// Detail 1 tanda baca — kartu navy (simbol besar + contoh) + deskripsi +
/// latihan audio. Tombol "Selesai" nandain item ini kelar & pop balik
/// dengan hasil `true` (dipakai tahsin_learning_screen.dart buat mbuka
/// kunci baris berikutnya).
class TandaBacaDetailScreen extends StatelessWidget {
  final TandaBacaItem item;
  const TandaBacaDetailScreen({super.key, required this.item});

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
                  colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: 96,
                    height: 96,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      'بَ${item.symbol}',
                      style: const TextStyle(fontSize: 40, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Contoh: ${item.example}',
                      style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w600),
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
                  Text('Penjelasan:',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.text(context))),
                  const SizedBox(height: 8),
                  Text(
                    item.description,
                    style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context), height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            AudioPracticePanel(
              key: ValueKey('tandabaca_${item.name}'),
              referenceAssetPath: '${AppConstants.audioPath}tanda_baca/${item.name.toLowerCase().replaceAll(' ', '_')}.mp3',
              recordingPrefix: 'tandabaca',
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

class TandaBacaItem {
  final String name;
  final String symbol;
  final String example;
  final String description;

  const TandaBacaItem({
    required this.name,
    required this.symbol,
    required this.example,
    required this.description,
  });
}
