import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../utils/app_colors.dart';
import '../widgets/islamic_decor.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  static const _gold = AppColors.splashGold;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _controller, curve: const Interval(0.0, 1.0, curve: Curves.easeOut));
    _scale = Tween(begin: 0.9, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();
    _navigateToNext();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    // Already signed in (e.g. returning user) → skip straight to home.
    // Otherwise → onboarding, which then leads into the login screen.
    if (AuthService.to.isSignedIn) {
      await Get.offAllNamed('/home');
    } else {
      await Get.offNamed('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Base vertical navy gradient.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: AppColors.splashGradient,
              ),
            ),
          ),

          // Faint Islamic geometric pattern, fading out toward the middle.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.45,
            child: const CustomPaint(painter: GeometricPatternPainter(color: Colors.white, maxOpacity: 0.05)),
          ),

          // Warm glow behind the star/logo area.
          Align(
            alignment: const Alignment(0, -0.55),
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppColors.splashGoldGlow, Colors.transparent],
                ),
              ),
            ),
          ),

          // Scattered sparkles.
          const Sparkle(alignment: Alignment(-0.7, -0.62), size: 10, color: Colors.white70),
          const Sparkle(alignment: Alignment(0.68, -0.5), size: 7, color: Colors.white60),
          const Sparkle(alignment: Alignment(-0.55, -0.3), size: 5, color: Colors.white54),
          const Sparkle(alignment: Alignment(0.6, -0.15), size: 6, color: Colors.white60),
          const Sparkle(alignment: Alignment(-0.75, 0.05), size: 4, color: Colors.white38),
          const Sparkle(alignment: Alignment(0.78, 0.15), size: 5, color: Colors.white54),

          // Mosque skyline silhouette, glowing softly, anchored to the bottom.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: size.height * 0.26,
            child: CustomPaint(
              painter: MosqueSilhouettePainter(
                fillColor: AppColors.splashSilhouetteFill.withValues(alpha: 0.9),
                glowColor: AppColors.splashSilhouetteGlow.withValues(alpha: 0.35),
              ),
            ),
          ),

          // Main content.
          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      CustomPaint(size: const Size(28, 28), painter: const StarPainter(color: _gold)),
                      const SizedBox(height: 28),
                      Container(
                        width: 112,
                        height: 112,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: _gold.withValues(alpha: 0.25),
                              blurRadius: 40,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: Image.asset(
                            'assets/icons/icon.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                          children: [
                            TextSpan(text: 'Smart ', style: TextStyle(color: Colors.white)),
                            TextSpan(text: 'Tilawah', style: TextStyle(color: _gold)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Belajar Al-Qur\'an dengan AI',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white.withValues(alpha: 0.65),
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 18),
                      StarDivider(lineColor: Colors.white.withValues(alpha: 0.25), starColor: _gold),
                      const Spacer(flex: 4),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.5,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                          children: const [
                            TextSpan(text: 'Kuasai bacaan, pahami makna, '),
                            TextSpan(
                              text: 'dekatkan diri',
                              style: TextStyle(color: _gold, fontWeight: FontWeight.w600),
                            ),
                            TextSpan(text: ' kepada Allah'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}