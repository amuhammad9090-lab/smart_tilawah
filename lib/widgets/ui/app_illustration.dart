// lib/widgets/ui/app_illustration.dart
//
// "Ilustrasi Pendukung" versi kode (§13 di referensi) — bukan file
// gambar/PNG (belum ada tool image-gen di environment ini), tapi kartu
// ilustrasi flat yang digambar langsung pakai Flutter (ikon + shape +
// dekor islami), dengan palet warna & mood yang sama (navy/gold/pastel,
// tenang & modern). Reuse `MosqueSilhouettePainter` & `Sparkle` yang
// sudah ada di islamic_decor.dart biar konsisten sama splash/onboarding.
//
// Kalau nanti desainer kasih asset PNG/SVG asli, tinggal ganti body
// `AppIllustration.build()` jadi `Image.asset(...)` — pemanggilnya
// (AppIllustration(kind: ...)) gak perlu berubah.

import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../islamic_decor.dart';

enum AppIllustrationKind {
  belajar,
  quran,
  tilawah,
  jadwal,
  pencapaian,
  backup,
  setoranAi,
  keberkahan,
  fokus,
  suasanaIslami,
}

class _IllustrationSpec {
  final Color background;
  final Color foreground;
  final IconData icon;
  final bool nightSky; // true -> bg gelap + skyline masjid + bintang

  const _IllustrationSpec({
    required this.background,
    required this.foreground,
    required this.icon,
    this.nightSky = false,
  });
}

class AppIllustration extends StatelessWidget {
  final AppIllustrationKind kind;
  final String? label;
  final double size;

  const AppIllustration({super.key, required this.kind, this.label, this.size = 120});

  _IllustrationSpec get _spec {
    switch (kind) {
      case AppIllustrationKind.belajar:
        return const _IllustrationSpec(
          background: AppTheme.lavender,
          foreground: AppTheme.primaryNavy,
          icon: Icons.self_improvement_rounded,
        );
      case AppIllustrationKind.quran:
        return const _IllustrationSpec(
          background: AppTheme.lavender,
          foreground: AppTheme.primaryNavy,
          icon: Icons.menu_book_rounded,
        );
      case AppIllustrationKind.tilawah:
        return const _IllustrationSpec(
          background: AppTheme.darkNavy,
          foreground: AppTheme.accentOrange,
          icon: Icons.auto_stories_rounded,
          nightSky: true,
        );
      case AppIllustrationKind.jadwal:
        return const _IllustrationSpec(
          background: AppTheme.mint,
          foreground: AppTheme.primaryNavy,
          icon: Icons.calendar_month_rounded,
        );
      case AppIllustrationKind.pencapaian:
        return const _IllustrationSpec(
          background: AppTheme.cream,
          foreground: Color(0xFFB5762E),
          icon: Icons.emoji_events_rounded,
        );
      case AppIllustrationKind.backup:
        return const _IllustrationSpec(
          background: AppTheme.lavender,
          foreground: Color(0xFF6D5AE0),
          icon: Icons.cloud_upload_rounded,
        );
      case AppIllustrationKind.setoranAi:
        return const _IllustrationSpec(
          background: AppTheme.lavender,
          foreground: AppTheme.primaryNavy,
          icon: Icons.record_voice_over_rounded,
        );
      case AppIllustrationKind.keberkahan:
        return const _IllustrationSpec(
          background: AppTheme.darkNavy,
          foreground: AppTheme.accentOrange,
          icon: Icons.local_fire_department_rounded,
          nightSky: true,
        );
      case AppIllustrationKind.fokus:
        return const _IllustrationSpec(
          background: AppTheme.mint,
          foreground: Color(0xFF2E8B6F),
          icon: Icons.track_changes_rounded,
        );
      case AppIllustrationKind.suasanaIslami:
        return const _IllustrationSpec(
          background: AppTheme.darkNavy,
          foreground: AppTheme.secondaryOrange,
          icon: Icons.mosque_rounded,
          nightSky: true,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final spec = _spec;
    final card = Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: spec.background,
        borderRadius: BorderRadius.circular(size * 0.16),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (spec.nightSky) ...[
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: size * 0.5,
              child: CustomPaint(
                painter: MosqueSilhouettePainter(
                  fillColor: spec.foreground.withValues(alpha: 0.35),
                ),
              ),
            ),
            Positioned(
              top: size * 0.12,
              right: size * 0.16,
              child: Sparkle(
                alignment: Alignment.center,
                size: size * 0.1,
                color: spec.foreground.withValues(alpha: 0.8),
              ),
            ),
            Positioned(
              top: size * 0.28,
              left: size * 0.18,
              child: Sparkle(
                alignment: Alignment.center,
                size: size * 0.06,
                color: spec.foreground.withValues(alpha: 0.5),
              ),
            ),
          ],
          Icon(spec.icon, size: size * 0.36, color: spec.foreground),
        ],
      ),
    );

    if (label == null) return card;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        card,
        const SizedBox(height: 10),
        Text(
          label!,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.text(context),
          ),
        ),
      ],
    );
  }
}
