// lib/widgets/ui/app_badge.dart
//
// Komponen Badge sesuai "Referensi UI Smart Tilawah" (§9. Badge):
// - AppBadge.count() -> angka merah di pojok ikon (mis. lonceng notifikasi)
// - AppBadge.dot()   -> titik merah kecil tanpa angka
// - AppBadge.label() -> pill teks kecil (mis. "Baru") — reuse AppChip.baru

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

/// Bungkus ikon apa pun dengan badge angka/dot merah di pojok kanan atas.
/// Contoh: `AppIconBadge(icon: Icons.notifications_outlined, count: 7)`.
class AppIconBadge extends StatelessWidget {
  final IconData icon;
  final int? count; // null + showDot true -> dot doang, null semua -> tanpa badge
  final bool showDot;
  final double iconSize;
  final Color? iconColor;
  final VoidCallback? onTap;

  const AppIconBadge({
    super.key,
    required this.icon,
    this.count,
    this.showDot = false,
    this.iconSize = 24,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasCount = count != null && count! > 0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, size: iconSize, color: iconColor ?? AppTheme.text(context)),
            if (hasCount)
              Positioned(
                right: -6,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  constraints: const BoxConstraints(minWidth: 18),
                  decoration: const BoxDecoration(
                    color: AppTheme.statusError,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    count! > 99 ? '99+' : '$count',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                )
              )
            else if (showDot)
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppTheme.statusError,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.card(context), width: 2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Badge angka standalone (bukan nempel di ikon) — dipakai di list row,
/// mis. "Badge Standar" di sebelah kanan sebuah baris pengaturan.
class AppCountBadge extends StatelessWidget {
  final int count;

  const AppCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      constraints: const BoxConstraints(minWidth: 24),
      decoration: const BoxDecoration(
        color: AppTheme.statusError,
        shape: BoxShape.circle,
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
      ),
    );
  }
}

/// Dot merah kecil standalone (§9 "Badge Dot").
class AppDotBadge extends StatelessWidget {
  const AppDotBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 10,
      height: 10,
      child: DecoratedBox(decoration: BoxDecoration(color: AppTheme.statusError, shape: BoxShape.circle)),
    );
  }
}
