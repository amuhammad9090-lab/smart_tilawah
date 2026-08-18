import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../utils/app_colors.dart';
import '../utils/theme.dart';
import '../widgets/islamic_decor.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const _gold = AppColors.authGold;

  Future<void> _handleGoogleSignIn(BuildContext context) async {
    final result = await AuthService.to.signInWithGoogle();
    if (!context.mounted) return;

    if (result.success) {
      Get.offAllNamed('/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.errorMessage ?? 'Gagal login')),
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
            height: size.height * 0.24,
            child: CustomPaint(
              painter: MosqueSilhouettePainter(
                fillColor: AppTheme.primaryNavy.withValues(alpha: 0.14),
              ),
            ),
          ),

          // Scattered sparkles.
          const Sparkle(alignment: Alignment(0.05, -0.55), size: 12, color: _gold),
          Sparkle(alignment: const Alignment(-0.6, -0.42), size: 6, color: AppTheme.primaryNavy.withValues(alpha: 0.3)),
          Sparkle(alignment: const Alignment(0.62, -0.35), size: 8, color: _gold.withValues(alpha: 0.5)),
          Sparkle(alignment: const Alignment(-0.55, -0.15), size: 5, color: AppTheme.primaryNavy.withValues(alpha: 0.25)),
          Sparkle(alignment: const Alignment(0.68, -0.05), size: 6, color: _gold.withValues(alpha: 0.4)),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: () => Get.offAllNamed('/home'),
                      child: Text(
                        'Lewati',
                        style: TextStyle(color: AppTheme.textMuted(context)),
                      ),
                    ),
                  ),
                  const Spacer(flex: 3),

                  // Halo behind the app mark.
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [_gold.withValues(alpha: 0.12), Colors.transparent],
                          ),
                        ),
                      ),
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryNavy.withValues(alpha: 0.3),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            'assets/icons/icon.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Selamat Datang',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 14),
                  StarDivider(lineColor: AppTheme.divider(context), starColor: _gold),
                  const SizedBox(height: 14),
                  Text(
                    'Masuk untuk menyimpan progres belajar\ndan setoran bacaan kamu',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppTheme.textMuted(context), height: 1.5),
                  ),
                  const Spacer(flex: 3),

                  // Sign in with Google — functional
                  Obx(() {
                    final loading = AuthService.to.isLoading.value;
                    return SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: loading ? null : () => _handleGoogleSignIn(context),
                        icon: loading
                            ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                            : const Text(
                          'G',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.googleBlue,
                          ),
                        ),
                        label: Text(loading ? 'Sedang masuk...' : 'Masuk dengan Google'),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: AppTheme.divider(context)),
                          foregroundColor: AppTheme.text(context),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ).copyWith(
                          shadowColor: WidgetStateProperty.all(AppTheme.primaryNavy.withValues(alpha: 0.06)),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 12),

                  // Placeholder future options — visible for design parity,
                  // not wired to a backend yet.
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Segera hadir')),
                      ),
                      icon: const Icon(Icons.email_outlined, size: 20),
                      label: const Text('Masuk dengan Email'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: AppTheme.divider(context)),
                        foregroundColor: AppTheme.textMuted(context),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.shield_outlined, size: 18, color: AppTheme.textMuted(context).withValues(alpha: 0.7)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.5,
                                color: AppTheme.textMuted(context).withValues(alpha: 0.85),
                              ),
                              children: const [
                                TextSpan(text: 'Dengan masuk, kamu menyetujui '),
                                TextSpan(
                                  text: 'Ketentuan Layanan',
                                  style: TextStyle(color: AppTheme.primaryNavy, fontWeight: FontWeight.w600),
                                ),
                                TextSpan(text: ' dan '),
                                TextSpan(
                                  text: 'Kebijakan Privasi',
                                  style: TextStyle(color: AppTheme.primaryNavy, fontWeight: FontWeight.w600),
                                ),
                                TextSpan(text: ' kami'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}