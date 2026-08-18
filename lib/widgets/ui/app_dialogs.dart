// lib/widgets/ui/app_dialogs.dart
//
// Modal konfirmasi & Bottom Sheet aksi sesuai "Referensi UI Smart
// Tilawah" (§12. Modal / Bottom Sheet).
//
// Dipanggil sebagai fungsi statis (bukan widget langsung) karena
// keduanya butuh `showDialog`/`showModalBottomSheet` buat muncul di
// atas layar — pola yang sama kayak `showDialog` bawaan Flutter.

import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import 'app_button.dart';

class AppDialogAction {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  const AppDialogAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });
}

class AppDialogs {
  AppDialogs._();

  /// Modal konfirmasi bulat-ikon-di-tengah (§12 "Modal") — mis. "Yakin
  /// ingin keluar?". Return `true` kalau user tekan tombol konfirmasi,
  /// `false`/`null` kalau batal/dismiss.
  static Future<bool?> confirm({
    required BuildContext context,
    required String title,
    required String message,
    String cancelLabel = 'Batal',
    String confirmLabel = 'Lanjutkan',
    IconData icon = Icons.error_outline_rounded,
    bool destructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: AppTheme.card(ctx),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: destructive ? AppTheme.statusErrorBg : AppTheme.lavender,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 28,
                  color: destructive ? AppTheme.statusError : const Color(0xFF6D5AE0),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.text(ctx),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, color: AppTheme.textMuted(ctx), height: 1.4),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: AppButton.secondary(
                      label: cancelLabel,
                      onPressed: () => Navigator.of(ctx).pop(false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton.primary(
                      label: confirmLabel,
                      onPressed: () => Navigator.of(ctx).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Bottom sheet daftar aksi (§12 "Bottom Sheet") — mis. Bagikan /
  /// Tambahkan ke Catatan / Unduh / Hapus.
  static Future<void> actionSheet({
    required BuildContext context,
    required List<AppDialogAction> actions,
    String? title,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.card(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppTheme.divider(ctx),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              if (title != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text(ctx),
                    ),
                  ),
                ),
              ...actions.map(
                (a) => ListTile(
                  onTap: () {
                    Navigator.of(ctx).pop();
                    a.onTap();
                  },
                  leading: Icon(
                    a.icon,
                    color: a.destructive ? AppTheme.statusError : AppTheme.text(ctx),
                  ),
                  title: Text(
                    a.label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: a.destructive ? AppTheme.statusError : AppTheme.text(ctx),
                    ),
                  ),
                  trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted(ctx)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
