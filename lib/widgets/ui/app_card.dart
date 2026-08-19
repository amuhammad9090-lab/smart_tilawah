// lib/widgets/ui/app_card.dart
//
// Komponen Card sesuai "Referensi UI Smart Tilawah" (§3. Card):
// - AppCard.basic()    -> Card Default: ikon + judul + chevron
// - AppCard.progress() -> Card Progress: ikon + judul + persen + progress bar
// - AppCard.highlight()-> Card Highlight: bg cream, dipakai buat promo/Pro

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

enum _AppCardKind { basic, progress, highlight }

class AppCard extends StatelessWidget {
  final Widget iconSlot;
  final String title;
  final String? subtitle;
  final double? progress; // 0..1, dipakai kalau kind == progress
  final VoidCallback? onTap;
  final _AppCardKind _kind;

  const AppCard.basic({
    super.key,
    required this.iconSlot,
    required this.title,
    this.subtitle,
    this.onTap,
  })  : progress = null,
        _kind = _AppCardKind.basic;

  const AppCard.progress({
    super.key,
    required this.iconSlot,
    required this.title,
    required this.progress,
    this.subtitle,
    this.onTap,
  }) : _kind = _AppCardKind.progress;

  const AppCard.highlight({
    super.key,
    required this.iconSlot,
    required this.title,
    this.subtitle,
    this.onTap,
  })  : progress = null,
        _kind = _AppCardKind.highlight;

  @override
  Widget build(BuildContext context) {
    final isHighlight = _kind == _AppCardKind.highlight;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isHighlight ? AppTheme.cream : AppTheme.card(context),
          borderRadius: BorderRadius.circular(18),
          boxShadow: isHighlight
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                iconSlot,
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text(context),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (onTap != null)
                  Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(context)),
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
              ),
            ],
            if (_kind == _AppCardKind.progress && progress != null) ...[
              const SizedBox(height: 12),
              Text(
                '${(progress! * 100).round()}%',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.statusError,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress!.clamp(0, 1),
                  minHeight: 8,
                  backgroundColor: AppTheme.divider(context),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.statusError),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Slot ikon bulat pastel dipakai berulang di card/list (mis. background
/// lavender + ikon ungu). Helper kecil biar gak nulis Container+Icon
/// berulang di tiap pemanggilan AppCard.
class AppCardIcon extends StatelessWidget {
  final IconData icon;
  final Color background;
  final Color foreground;

  const AppCardIcon({
    super.key,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(12)),
      child: Icon(icon, color: foreground, size: 20),
    );
  }
}
