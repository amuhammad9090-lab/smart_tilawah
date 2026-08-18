// lib/widgets/ui/app_chip.dart
//
// Komponen Chip/Tag sesuai "Referensi UI Smart Tilawah" (§2. Chip/Tag):
// - AppChip.badge()  -> label pill pastel dgn ikon kecil ("Baru", "Pro", "Premium")
// - AppChip.toggle() -> chip status Aktif (navy solid) / Nonaktif (abu-abu)

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class AppChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color background;
  final Color foreground;

  const AppChip({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
  });

  /// Chip "Baru" — lavender bg, ungu.
  const AppChip.baru({super.key, this.label = 'Baru'})
      : icon = Icons.circle,
        background = AppTheme.lavender,
        foreground = const Color(0xFF6D5AE0);

  /// Chip "Pro" — cream bg, gold, ikon mahkota.
  const AppChip.pro({super.key, this.label = 'Pro'})
      : icon = Icons.workspace_premium_rounded,
        background = AppTheme.cream,
        foreground = const Color(0xFFB5762E);

  /// Chip "Premium" — mint bg, hijau, ikon diamond.
  const AppChip.premium({super.key, this.label = 'Premium'})
      : icon = Icons.diamond_rounded,
        background = AppTheme.mint,
        foreground = const Color(0xFF2E8B6F);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip toggle status ("Aktif" solid navy w/ check, "Nonaktif" abu-abu)
/// dipakai buat filter/kustomisasi (mis. toggle modul jadwal).
class AppToggleChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const AppToggleChip({
    super.key,
    required this.label,
    required this.active,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppTheme.darkNavy : AppTheme.grayBg,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (active) ...[
              const Icon(Icons.check_rounded, size: 15, color: Colors.white),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : AppTheme.textMuted(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
