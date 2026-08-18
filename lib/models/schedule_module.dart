import 'package:flutter/material.dart';

/// Definisi 1 modul pembelajaran yang bisa ditampilkan sebagai card
/// "Jadwal Hari Ini" di Home. Cuma representasi visual + aksi navigasi —
/// data/progress asli tetap dipegang masing-masing screen tujuan.
class ScheduleModule {
  final String id;
  final String title;
  final String time;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  const ScheduleModule({
    required this.id,
    required this.title,
    required this.time,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });
}
