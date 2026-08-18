import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/theme.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  final List<Surah> _surahs = [
    Surah(
        number: 1,
        name: 'Al-Fatihah',
        arabicName: 'الفاتحة',
        verses: 7,
        revelation: 'Makkah'),
    Surah(
        number: 2,
        name: 'Al-Baqarah',
        arabicName: 'البقرة',
        verses: 286,
        revelation: 'Madinah'),
    Surah(
        number: 3,
        name: 'Ali \'Imran',
        arabicName: 'آل عمران',
        verses: 200,
        revelation: 'Madinah'),
    Surah(
        number: 4,
        name: 'An-Nisa',
        arabicName: 'النساء',
        verses: 176,
        revelation: 'Madinah'),
    Surah(
        number: 5,
        name: 'Al-Ma\'idah',
        arabicName: 'المائدة',
        verses: 120,
        revelation: 'Madinah'),
    Surah(
        number: 18,
        name: 'Al-Kahf',
        arabicName: 'الكهف',
        verses: 110,
        revelation: 'Makkah'),
    Surah(
        number: 36,
        name: 'Yasin',
        arabicName: 'يس',
        verses: 83,
        revelation: 'Makkah'),
    Surah(
        number: 55,
        name: 'Ar-Rahman',
        arabicName: 'الرحمن',
        verses: 78,
        revelation: 'Madinah'),
    Surah(
        number: 67,
        name: 'Al-Mulk',
        arabicName: 'الملك',
        verses: 30,
        revelation: 'Makkah'),
    Surah(
        number: 112,
        name: 'Al-Ikhlas',
        arabicName: 'الإخلاص',
        verses: 4,
        revelation: 'Makkah'),
    Surah(
        number: 113,
        name: 'Al-Falaq',
        arabicName: 'الفلق',
        verses: 5,
        revelation: 'Makkah'),
    Surah(
        number: 114,
        name: 'An-Nas',
        arabicName: 'الناس',
        verses: 6,
        revelation: 'Makkah'),
  ];

  // Overlap "Terakhir Dibaca" ke header — pola yang sama kayak header di
  // Home & Belajar (Stack + Positioned bleed, bukan Transform/negative
  // padding — lihat catatan di home_screen.dart soal kenapa).
  static const double _cardOverlap = 60;
  static const double _cardGapAfter = 25;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Status bar transparan, numpang langsung di atas warna navy header-nya
      // — samain kayak Home & Belajar.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        // Header gak ikut discroll: dia child biasa (bukan Expanded) di
        // Column ini, jadi otomatis diem di atas sementara daftar surah di
        // bawahnya (Expanded->ListView) yang scroll sendiri. Gak perlu
        // trik Stack+GlobalKey kayak di Belajar, soalnya di sini headernya
        // emang gak numpuk di belakang list — dia di ATAS list, bukan DI
        // BELAKANG list.
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, _cardGapAfter, 20, 24),
                itemCount: _surahs.length,
                itemBuilder: (context, index) {
                  return _buildSurahCard(_surahs[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header navy full-bleed + kartu "Terakhir Dibaca" numpang-tindih di
  // batas bawahnya — persis pola _buildHeader() di home_screen.dart.
  Widget _buildHeader(BuildContext context) {
    return Column(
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
              bottom: -_cardOverlap,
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
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Al-Qur\'an',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _buildHeaderIconButton(Icons.search_rounded, () {}),
                  const SizedBox(width: 10),
                  _buildHeaderIconButton(Icons.bookmark_rounded, () {}),
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _buildLastReadCard(),
        ),
      ],
    );
  }

  Widget _buildHeaderIconButton(IconData icon, VoidCallback onTap) {
    return Container(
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
      child: IconButton(
        icon: Icon(icon, color: AppTheme.text(context)),
        onPressed: onTap,
      ),
    );
  }

  Widget _buildLastReadCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Watermark icon gede, senada sama gaya kartu di Beranda.
            Positioned(
              right: -16,
              bottom: -16,
              child: Icon(
                Icons.menu_book_rounded,
                size: 88,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Terakhir Dibaca',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Al-Kahf',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const Text(
                          'Ayat 25',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final alKahf = _surahs.firstWhere((s) => s.name == 'Al-Kahf');
                      _showSurahDetail(alKahf);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    child: const Text('Lanjutkan'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSurahCard(Surah surah) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: AppTheme.lightAccent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              '${surah.number}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryNavy,
                fontSize: 16,
              ),
            ),
          ),
        ),
        title: Text(
          surah.name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          '${surah.revelation} • ${surah.verses} ayat',
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.textMuted(context),
          ),
        ),
        trailing: Text(
          surah.arabicName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryNavy,
          ),
        ),
        onTap: () {
          _showSurahDetail(surah);
        },
      ),
    );
  }

  void _showSurahDetail(Surah surah) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle
            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.divider(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    surah.arabicName,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    surah.name,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${surah.revelation} • ${surah.verses} Ayat',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),

            // Bismillah
            Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.text(context),
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Putar Audio'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: AppTheme.primaryNavy),
                        foregroundColor: AppTheme.primaryNavy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.menu_book_rounded),
                      label: const Text('Baca'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Features
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildFeatureOption(
                    Icons.article_rounded,
                    'Tafsir',
                    'Baca penjelasan',
                    () {},
                  ),
                  _buildFeatureOption(
                    Icons.history_edu_rounded,
                    'Asbabun Nuzul',
                    'Sebab turunnya ayat',
                    () {},
                  ),
                  _buildFeatureOption(
                    Icons.bookmark_add_rounded,
                    'Bookmark',
                    'Simpan untuk nanti',
                    () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureOption(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.lightAccent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.primaryNavy),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}

class Surah {
  final int number;
  final String name;
  final String arabicName;
  final int verses;
  final String revelation;

  Surah({
    required this.number,
    required this.name,
    required this.arabicName,
    required this.verses,
    required this.revelation,
  });
}
