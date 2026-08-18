import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Shared decorative pieces used across the brand intro screens (splash,
/// onboarding, login): a small sparkle/star, a faint geometric texture,
/// and a simplified mosque skyline silhouette. Kept theme-agnostic (colors
/// are passed in) so the same painters work on both the dark splash
/// background and the light onboarding/login backgrounds.

/// A single small twinkling star/sparkle placed via [alignment].
class Sparkle extends StatelessWidget {
  final Alignment alignment;
  final double size;
  final Color color;

  const Sparkle({super.key, required this.alignment, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: CustomPaint(size: Size(size, size), painter: StarPainter(color: color)),
    );
  }
}

/// Draws a simple 4-point sparkle/star (like a compass rose).
class StarPainter extends CustomPainter {
  final Color color;
  const StarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final path = Path();

    void addPoint(double angleDeg, double radius) {
      final rad = angleDeg * math.pi / 180;
      path.lineTo(cx + radius * math.cos(rad), cy + radius * math.sin(rad));
    }

    final outer = size.width / 2;
    final inner = outer * 0.32;
    path.moveTo(cx, cy - outer);
    for (int i = 0; i < 4; i++) {
      final base = -90.0 + i * 90;
      addPoint(base + 45, inner);
      addPoint(base + 90, outer);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant StarPainter oldDelegate) => oldDelegate.color != color;
}

/// Faint tiling of small rotated squares (arabesque motif), fading out
/// toward the bottom of its box so it reads as a texture, not a pattern.
class GeometricPatternPainter extends CustomPainter {
  final Color color;
  final double maxOpacity;

  const GeometricPatternPainter({required this.color, this.maxOpacity = 0.05});

  @override
  void paint(Canvas canvas, Size size) {
    const step = 34.0;
    final rows = (size.height / step).ceil();
    final cols = (size.width / step).ceil() + 1;

    for (int r = 0; r < rows; r++) {
      final fade = (1 - (r / rows)).clamp(0.0, 1.0);
      if (fade <= 0.02) continue;
      final paint = Paint()
        ..color = color.withValues(alpha: maxOpacity * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      for (int c = 0; c < cols; c++) {
        final cx = c * step + (r.isOdd ? step / 2 : 0);
        final cy = r * step;
        final rect = Rect.fromCenter(center: Offset(cx, cy), width: step * 0.55, height: step * 0.55);
        canvas.save();
        canvas.translate(rect.center.dx, rect.center.dy);
        canvas.rotate(math.pi / 4);
        canvas.translate(-rect.center.dx, -rect.center.dy);
        canvas.drawRect(rect, paint);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant GeometricPatternPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.maxOpacity != maxOpacity;
}

/// Simplified mosque skyline: one large central dome with a crescent,
/// flanked by minarets and smaller domes.
class MosqueSilhouettePainter extends CustomPainter {
  final Color fillColor;
  final Color? glowColor;

  const MosqueSilhouettePainter({required this.fillColor, this.glowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final path = _buildSkylinePath(size);

    if (glowColor != null) {
      final glowPaint = Paint()
        ..color = glowColor!
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);
      canvas.drawPath(path, glowPaint);
    }

    final fillPaint = Paint()..color = fillColor;
    canvas.drawPath(path, fillPaint);

    _paintCrescent(canvas, size, fillPaint);
  }

  /// Small crescent moon sitting just above the central dome's peak.
  void _paintCrescent(Canvas canvas, Size size, Paint fillPaint) {
    final w = size.width;
    final h = size.height;
    final roofY = h * 0.58;
    const centralDomeHeightFactor = 0.34;
    final cx = w * 0.5;
    final cy = roofY - h * centralDomeHeightFactor - w * 0.05;
    final r = w * 0.016;

    final moonPath = Path()
      ..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    final cutoutPath = Path()
      ..addOval(Rect.fromCircle(center: Offset(cx + r * 0.55, cy - r * 0.2), radius: r * 0.85));

    canvas.drawPath(
      Path.combine(PathOperation.difference, moonPath, cutoutPath),
      fillPaint,
    );
  }

  Path _buildSkylinePath(Size size) {
    final w = size.width;
    final h = size.height;
    final roofY = h * 0.58; // garis atap utama, semua kubah/menara nongol dari sini

    final path = Path()..moveTo(0, h);
    path.lineTo(0, roofY);

    _minaret(path, w * 0.09, roofY, w * 0.016, h * 0.40);
    path.lineTo(w * 0.18, roofY);

    _onionDome(path, w * 0.28, roofY, w * 0.06, h * 0.20);
    path.lineTo(w * 0.40, roofY);

    _onionDome(path, w * 0.5, roofY, w * 0.11, h * 0.34);
    path.lineTo(w * 0.60, roofY);

    _onionDome(path, w * 0.72, roofY, w * 0.06, h * 0.20);
    path.lineTo(w * 0.82, roofY);

    _minaret(path, w * 0.91, roofY, w * 0.016, h * 0.40);
    path.lineTo(w, roofY);

    path.lineTo(w, h);
    path.close();
    return path;
  }

  /// Menara: tiang tipis + puncak runcing (kerucut), khas menara masjid.
  /// Nyambungin path dari (centerX-halfWidth, roofY) balik ke
  /// (centerX+halfWidth, roofY) — caller wajib udah nge-lineTo ke titik
  /// awal itu sebelum manggil ini.
  void _minaret(Path path, double centerX, double roofY, double halfWidth, double height) {
    final shaftTopY = roofY - height * 0.72;
    final peakY = roofY - height;

    path.lineTo(centerX - halfWidth, roofY);
    path.lineTo(centerX - halfWidth, shaftTopY);
    path.cubicTo(
      centerX - halfWidth, shaftTopY - halfWidth * 1.8,
      centerX - halfWidth * 0.3, peakY + halfWidth * 0.6,
      centerX, peakY,
    );
    path.cubicTo(
      centerX + halfWidth * 0.3, peakY + halfWidth * 0.6,
      centerX + halfWidth, shaftTopY - halfWidth * 1.8,
      centerX + halfWidth, shaftTopY,
    );
    path.lineTo(centerX + halfWidth, roofY);
  }

  /// Kubah bawang (onion dome) — melebar dulu di bagian bawah, baru
  /// menyempit tajam ke satu titik puncak. Ini yang bikin siluetnya
  /// kebaca sebagai "masjid" bukan sekadar gedung berkubah kotak.
  void _onionDome(Path path, double centerX, double roofY, double halfWidth, double height) {
    final bulgeY = roofY - height * 0.55;
    final peakY = roofY - height;

    path.lineTo(centerX - halfWidth, roofY);
    path.cubicTo(
      centerX - halfWidth * 1.15, roofY - height * 0.15,
      centerX - halfWidth * 1.05, bulgeY,
      centerX - halfWidth * 0.5, bulgeY - height * 0.1,
    );
    path.cubicTo(
      centerX - halfWidth * 0.25, peakY + height * 0.12,
      centerX - halfWidth * 0.08, peakY + height * 0.03,
      centerX, peakY,
    );
    path.cubicTo(
      centerX + halfWidth * 0.08, peakY + height * 0.03,
      centerX + halfWidth * 0.25, peakY + height * 0.12,
      centerX + halfWidth * 0.5, bulgeY - height * 0.1,
    );
    path.cubicTo(
      centerX + halfWidth * 1.05, bulgeY,
      centerX + halfWidth * 1.15, roofY - height * 0.15,
      centerX + halfWidth, roofY,
    );
  }

  @override
  bool shouldRepaint(covariant MosqueSilhouettePainter oldDelegate) =>
      oldDelegate.fillColor != fillColor || oldDelegate.glowColor != glowColor;
}

/// A small "— ✦ —" divider used under headlines on the brand screens.
class StarDivider extends StatelessWidget {
  final Color lineColor;
  final Color starColor;
  final double lineWidth;

  const StarDivider({
    super.key,
    required this.lineColor,
    required this.starColor,
    this.lineWidth = 36,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(width: lineWidth, height: 1, color: lineColor),
        const SizedBox(width: 10),
        CustomPaint(size: const Size(12, 12), painter: StarPainter(color: starColor)),
        const SizedBox(width: 10),
        Container(width: lineWidth, height: 1, color: lineColor),
      ],
    );
  }
}