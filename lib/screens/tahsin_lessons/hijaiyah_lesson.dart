import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../widgets/audio_practice_panel.dart';

/// Semua 29 huruf hijaiyah, dipecah jadi 5 kelompok belajar. Dipakai
/// bareng di tahsin_learning_screen.dart (buat nampilin daftar
/// kelompok yang bisa di-expand) dan di sini (buat isi tiap halaman).
class HijaiyahGroup {
  final String title;
  final List<HijaiyahItem> letters;
  final bool isCompleted;
  final bool isLocked;

  const HijaiyahGroup({
    required this.title,
    required this.letters,
    this.isCompleted = false,
    this.isLocked = false,
  });
}

final List<HijaiyahGroup> hijaiyahGroups = [
  HijaiyahGroup(
    title: 'Alif, Ba, Ta, Tsa',
    isCompleted: true,
    letters: [
      HijaiyahItem(letter: 'ا', name: 'Alif', isCompleted: true),
      HijaiyahItem(letter: 'ب', name: 'Ba', isCompleted: true),
      HijaiyahItem(letter: 'ت', name: 'Ta', isCompleted: true),
      HijaiyahItem(letter: 'ث', name: 'Tsa', isCompleted: true),
    ],
  ),
  HijaiyahGroup(
    title: 'Jim, Ha, Kha',
    letters: [
      HijaiyahItem(letter: 'ج', name: 'Jim', isCompleted: false),
      HijaiyahItem(letter: 'ح', name: 'Ha', isCompleted: false),
      HijaiyahItem(letter: 'خ', name: 'Kha', isCompleted: false),
    ],
  ),
  HijaiyahGroup(
    title: 'Dal, Dzal, Ra, Zai',
    isLocked: true,
    letters: [
      HijaiyahItem(letter: 'د', name: 'Dal', isCompleted: false),
      HijaiyahItem(letter: 'ذ', name: 'Dhal', isCompleted: false),
      HijaiyahItem(letter: 'ر', name: 'Ra', isCompleted: false),
      HijaiyahItem(letter: 'ز', name: 'Za', isCompleted: false),
    ],
  ),
  HijaiyahGroup(
    title: 'Sin, Syin, Shad, Dhad, Tha, Zha',
    isLocked: true,
    letters: [
      HijaiyahItem(letter: 'س', name: 'Sin', isCompleted: false),
      HijaiyahItem(letter: 'ش', name: 'Syin', isCompleted: false),
      HijaiyahItem(letter: 'ص', name: 'Shad', isCompleted: false),
      HijaiyahItem(letter: 'ض', name: 'Dhad', isCompleted: false),
      HijaiyahItem(letter: 'ط', name: 'Tha', isCompleted: false),
      HijaiyahItem(letter: 'ظ', name: 'Zha', isCompleted: false),
    ],
  ),
  HijaiyahGroup(
    title: 'Ain sampai Ya',
    isLocked: true,
    letters: [
      HijaiyahItem(letter: 'ع', name: 'Ain', isCompleted: false),
      HijaiyahItem(letter: 'غ', name: 'Ghain', isCompleted: false),
      HijaiyahItem(letter: 'ف', name: 'Fa', isCompleted: false),
      HijaiyahItem(letter: 'ق', name: 'Qaf', isCompleted: false),
      HijaiyahItem(letter: 'ك', name: 'Kaf', isCompleted: false),
      HijaiyahItem(letter: 'ل', name: 'Lam', isCompleted: false),
      HijaiyahItem(letter: 'م', name: 'Mim', isCompleted: false),
      HijaiyahItem(letter: 'ن', name: 'Nun', isCompleted: false),
      HijaiyahItem(letter: 'ه', name: 'Ha', isCompleted: false),
      HijaiyahItem(letter: 'و', name: 'Waw', isCompleted: false),
      HijaiyahItem(letter: 'ي', name: 'Ya', isCompleted: false),
    ],
  ),
];

class HijaiyahLessonScreen extends StatefulWidget {
  final String title;
  final List<HijaiyahItem>? letters;

  const HijaiyahLessonScreen({super.key, this.title = 'Huruf Hijaiyah', this.letters});

  @override
  State<HijaiyahLessonScreen> createState() => _HijaiyahLessonScreenState();
}

class _HijaiyahLessonScreenState extends State<HijaiyahLessonScreen> {
  // Kalau gak dikasih subset spesifik (mis. diakses dari route lama),
  // fallback ke semua 28 huruf biar tetep jalan.
  late final List<HijaiyahItem> hijaiyahLetters =
      widget.letters ?? hijaiyahGroups.expand((g) => g.letters).toList();

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Progress Bar
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_selectedIndex + 1}/${hijaiyahLetters.length}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textMuted(context),
                      ),
                    ),
                    Text(
                      '${((_selectedIndex + 1) / hijaiyahLetters.length * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryNavy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (_selectedIndex + 1) / hijaiyahLetters.length,
                    minHeight: 8,
                    backgroundColor: AppTheme.divider(context),
                    valueColor: const AlwaysStoppedAnimation(AppTheme.primaryNavy),
                  ),
                ),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Big Letter Card
                  Card(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.primaryNavy,
                            AppTheme.darkNavy,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(40),
                      child: Column(
                        children: [
                          Text(
                            hijaiyahLetters[_selectedIndex].letter,
                            style: const TextStyle(
                              fontSize: 100,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            hijaiyahLetters[_selectedIndex].name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action Buttons (dengarkan / rekam / periksa)
                  AudioPracticePanel(
                    key: ValueKey('hijaiyah_$_selectedIndex'),
                    referenceAssetPath:
                    '${AppConstants.audioPath}hijaiyah/${hijaiyahLetters[_selectedIndex].name.toLowerCase()}.mp3',
                    recordingPrefix: 'hijaiyah',
                    practiceLabel: 'Huruf ${hijaiyahLetters[_selectedIndex].name}',
                  ),
                  const SizedBox(height: 32),

                  // Grid of all letters
                  Text(
                    'Semua Huruf Hijaiyah',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 8,
                    ),
                    itemCount: hijaiyahLetters.length,
                    itemBuilder: (context, index) {
                      final letter = hijaiyahLetters[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() => _selectedIndex = index);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _selectedIndex == index
                                ? AppTheme.primaryNavy
                                : letter.isCompleted
                                ? AppTheme.lightAccent
                                : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: _selectedIndex == index
                                  ? AppTheme.primaryNavy
                                  : AppTheme.divider(context),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  letter.letter,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: _selectedIndex == index
                                        ? Colors.white
                                        : AppTheme.text(context),
                                  ),
                                ),
                                if (letter.isCompleted)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: _selectedIndex == index
                                        ? Colors.white
                                        : AppTheme.primaryNavy,
                                    size: 12,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Navigation Buttons
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _selectedIndex > 0
                        ? () => setState(() => _selectedIndex--)
                        : null,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Sebelumnya'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryNavy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _selectedIndex < hijaiyahLetters.length - 1
                        ? () => setState(() => _selectedIndex++)
                        : null,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Selanjutnya'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

class HijaiyahItem {
  final String letter;
  final String name;
  bool isCompleted;

  HijaiyahItem({
    required this.letter,
    required this.name,
    required this.isCompleted,
  });
}