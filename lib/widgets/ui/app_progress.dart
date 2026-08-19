// lib/widgets/ui/app_progress.dart
//
// Komponen Progress sesuai "Referensi UI Smart Tilawah" (§4. Progress):
// - AppCircularProgress -> ring gold dengan label persen di tengah
// - AppSegmentedProgress -> bar linear 1 nilai (dipakai utk "12/20 menit")
// - AppMiniProgress -> bar linear tipis + label (Murojaah/Setor Ayat dst.)

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

/// Ring progress bundar dengan persen di tengah (§4 "Circular").
class AppCircularProgress extends StatelessWidget {
  final double value; // 0..1
  final double size;
  final String? caption;
  final String? subCaption;
  final Color color;
  final Color? textColor;

  const AppCircularProgress({
    super.key,
    required this.value,
    this.size = 96,
    this.caption,
    this.subCaption,
    this.color = AppTheme.accentOrange,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value.clamp(0, 1),
              strokeWidth: size * 0.09,
              backgroundColor: AppTheme.divider(context),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              strokeCap: StrokeCap.round,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${(value * 100).round()}%',
                style: TextStyle(
                  fontSize: size * 0.2,
                  fontWeight: FontWeight.w800,
                  color: textColor ?? AppTheme.text(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Bar linear dengan label kiri ("12/20 menit") dan persen kanan
/// (§4 "Linear"). Beda dari AppMiniProgress: ada caption/subcaption di
/// bawahnya, dipakai buat progress "hero" (paling atas kartu).
class AppLinearProgressRow extends StatelessWidget {
  final double value; // 0..1
  final String label;
  final String? caption;
  final Color color;

  const AppLinearProgressRow({
    super.key,
    required this.value,
    required this.label,
    this.caption,
    this.color = AppTheme.statusSuccess,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: value.clamp(0, 1),
                  minHeight: 10,
                  backgroundColor: AppTheme.divider(context),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '${(value * 100).round()}%',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: AppTheme.text(context),
          ),
        ),
        if (caption != null)
          Text(
            caption!,
            style: TextStyle(fontSize: 12.5, color: AppTheme.textMuted(context)),
          ),
      ],
    );
  }
}

/// Mini progress bar tipis + label di atasnya dan persen di kanan
/// (§4: Mini Progress / Murojaah / Setor Ayat).
class AppMiniProgress extends StatelessWidget {
  final String label;
  final double value; // 0..1
  final Color color;

  const AppMiniProgress({
    super.key,
    required this.label,
    required this.value,
    this.color = AppTheme.statusError,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTheme.textMuted(context),
              ),
            ),
            Text(
              '${(value * 100).round()}%',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.text(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: value.clamp(0, 1),
            minHeight: 6,
            backgroundColor: AppTheme.divider(context),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
