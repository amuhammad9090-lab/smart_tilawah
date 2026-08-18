import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../utils/app_colors.dart';
import '../utils/theme.dart';
import '../widgets/islamic_decor.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _gold = AppColors.authGold;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      icon: Icons.auto_stories_rounded,
      title: 'Belajar Al-Qur\'an dengan AI',
      description: 'Kuasai bacaan Al-Qur\'an dengan koreksi pelafalan AI secara real-time',
    ),
    OnboardingPage(
      icon: Icons.school_rounded,
      title: 'Pembelajaran Terstruktur',
      description: 'Dari Hijaiyah hingga Tajwid, belajar bertahap dengan materi yang lengkap',
    ),
    OnboardingPage(
      icon: Icons.person_rounded,
      title: 'Guru Berpengalaman',
      description: 'Dapatkan feedback pribadi dari Ustadz berkualitas dalam 24 jam',
    ),
    OnboardingPage(
      icon: Icons.mosque_rounded,
      title: 'Aplikasi Islami Lengkap',
      description: 'Waktu sholat, Kiblat, Hadits, Tafsir, dan lainnya dalam satu aplikasi',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_currentPage == _pages.length - 1) {
      Get.offNamed('/login');
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.authBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Faint geometric texture up top.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.4,
            child: const CustomPaint(
              painter: GeometricPatternPainter(color: AppTheme.primaryNavy, maxOpacity: 0.05),
            ),
          ),

          // Mosque silhouette watermark, anchored to the bottom like the
          // reference design (was too faint & too high up before).
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: size.height * 0.22,
            child: CustomPaint(
              painter: MosqueSilhouettePainter(
                fillColor: AppTheme.primaryNavy.withValues(alpha: 0.14),
              ),
            ),
          ),

          // Scattered sparkles.
          const Sparkle(alignment: Alignment(0.6, -0.5), size: 10, color: _gold),
          Sparkle(alignment: const Alignment(-0.65, -0.4), size: 5, color: AppTheme.primaryNavy.withValues(alpha: 0.25)),
          Sparkle(alignment: const Alignment(-0.5, -0.15), size: 6, color: _gold.withValues(alpha: 0.4)),
          Sparkle(alignment: const Alignment(0.68, -0.1), size: 5, color: AppTheme.primaryNavy.withValues(alpha: 0.2)),

          SafeArea(
            child: Column(
              children: [
                // Skip button
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: () => Get.offNamed('/login'),
                      child: Text(
                        'Lewati',
                        style: TextStyle(color: AppTheme.textMuted(context), fontSize: 16),
                      ),
                    ),
                  ),
                ),

                // PageView
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) => setState(() => _currentPage = index),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) => _buildPage(_pages[index], index),
                  ),
                ),

                // Page indicator
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: _pages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: AppTheme.primaryNavy,
                      dotColor: AppTheme.divider(context),
                      dotHeight: 8,
                      dotWidth: 8,
                      expansionFactor: 4,
                    ),
                  ),
                ),

                // CTA — navy pill with an embedded circular chevron.
                // Sized to its content and centered, instead of stretching
                // full-width (which looked awkward as one long bar).
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Align(
                    alignment: Alignment.center,
                    child: Material(
                      color: AppTheme.primaryNavy,
                      borderRadius: BorderRadius.circular(30),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: _goNext,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 28,
                            right: 6,
                            top: 6,
                            bottom: 6,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _currentPage == _pages.length - 1
                                    ? 'Mulai Sekarang'
                                    : 'Selanjutnya',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 18),
                              Container(
                                width: 46,
                                height: 46,
                                decoration: const BoxDecoration(
                                  color: _gold,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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

  Widget _buildPage(OnboardingPage page, int index) {
    final titleWords = page.title.split(' ');
    final lastWord = titleWords.removeLast();
    final leadingTitle = titleWords.isEmpty ? '' : '${titleWords.join(' ')} ';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon with a soft halo behind it (no solid circle, matches the
          // brand's line-art feel instead of a flat filled badge).
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [AppTheme.primaryNavy.withValues(alpha: 0.08), Colors.transparent],
                  ),
                ),
              ),
              // Halaman pertama (intro/brand) pakai icon app asli;
              // halaman selanjutnya tetap pakai icon konsep per-topik.
              if (index == 0)
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Image.asset(
                    'assets/icons/icon.png',
                    width: 112,
                    height: 112,
                    fit: BoxFit.cover,
                  ),
                )
              else
                Icon(page.icon, size: 96, color: AppTheme.primaryNavy),
            ],
          ),
          const SizedBox(height: 40),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              children: [
                TextSpan(text: leadingTitle, style: TextStyle(color: AppTheme.text(context))),
                TextSpan(text: lastWord, style: const TextStyle(color: _gold)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          StarDivider(lineColor: AppTheme.divider(context), starColor: _gold),
          const SizedBox(height: 16),
          Text(
            page.description,
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.textMuted(context),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final IconData icon;
  final String title;
  final String description;

  OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
  });
}