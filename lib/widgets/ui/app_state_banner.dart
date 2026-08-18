// lib/widgets/ui/app_state_banner.dart
//
// Komponen State/alert banner sesuai "Referensi UI Smart Tilawah"
// (§8. State): "Berhasil disimpan!" (hijau), "Gagal memuat data" (merah),
// "Pastikan koneksi internet stabil" (biru/info), "Waktu hampir habis"
// (oranye/peringatan).
//
// Dipakai inline di dalam layar (banner statis) — buat notifikasi
// sekilas (toast/snackbar), pakai `AppStateBanner.showSnackBar(...)`.

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

enum AppStateKind { success, error, info, warning }

class AppStateBanner extends StatelessWidget {
  final String message;
  final AppStateKind kind;

  const AppStateBanner({super.key, required this.message, required this.kind});

  ({Color bg, Color fg, IconData icon}) get _spec {
    switch (kind) {
      case AppStateKind.success:
        return (bg: AppTheme.statusSuccessBg, fg: AppTheme.statusSuccess, icon: Icons.check_circle_rounded);
      case AppStateKind.error:
        return (bg: AppTheme.statusErrorBg, fg: AppTheme.statusError, icon: Icons.error_rounded);
      case AppStateKind.info:
        return (bg: AppTheme.statusInfoBg, fg: AppTheme.statusInfo, icon: Icons.info_rounded);
      case AppStateKind.warning:
        return (bg: AppTheme.statusWarningBg, fg: AppTheme.statusWarning, icon: Icons.warning_rounded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spec = _spec;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: spec.bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(spec.icon, size: 20, color: spec.fg),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: spec.fg),
            ),
          ),
        ],
      ),
    );
  }

  /// Versi sekilas (snackbar) — buat feedback aksi (mis. "Berhasil
  /// disimpan!" setelah submit form) tanpa makan tempat permanen di layar.
  static void showSnackBar(BuildContext context, String message, AppStateKind kind) {
    final banner = AppStateBanner(message: message, kind: kind);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: banner,
          backgroundColor: Colors.transparent,
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          padding: EdgeInsets.zero,
          duration: const Duration(seconds: 3),
        ),
      );
  }
}
