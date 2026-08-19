// lib/widgets/ui/app_list_item.dart
//
// Komponen List Item sesuai "Referensi UI Smart Tilawah" (§7. List Item):
// badge bulat bernomor/berwarna di kiri + judul + subjudul + chevron.
// Dipakai buat urutan materi (mis. "1. Materi Tahsin", "2. Materi Tajwid").

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class AppListItem extends StatelessWidget {
  final Widget leading; // biasanya AppListNumberBadge
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? trailing; // default: chevron kalau onTap ada, kosong kalau gak

  const AppListItem({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                (onTap != null
                    ? Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(context))
                    : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}

/// Badge bulat bernomor di kiri tiap AppListItem — warna bisa beda per
/// urutan/status (mis. navy utk urutan 1, gold utk 2, merah-oranye utk 3).
class AppListNumberBadge extends StatelessWidget {
  final String number;
  final Color color;

  const AppListNumberBadge({super.key, required this.number, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
      child: Text(
        number,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white),
      ),
    );
  }
}
