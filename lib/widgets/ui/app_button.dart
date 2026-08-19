// lib/widgets/ui/app_button.dart
//
// Komponen Button sesuai "Referensi UI Smart Tilawah" (§1. Button):
// - AppButton.primary  -> tombol gold penuh, "Lanjutkan"
// - AppButton.secondary -> outline gold, "Simpan"
// - AppButton.text      -> teks doang, "Lihat semua"
//
// Semua varian otomatis nge-handle state disabled (onPressed == null)
// dan loading (spinner kecil gantiin label).

import 'package:flutter/material.dart';
import '../../utils/theme.dart';

enum _AppButtonVariant { primary, secondary, text }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final _AppButtonVariant _variant;
  final bool isLoading;
  final IconData? icon;
  final bool expand;
  final bool small;

  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.expand = true,
    this.small = false,
  }) : _variant = _AppButtonVariant.primary;

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.expand = true,
    this.small = false,
  }) : _variant = _AppButtonVariant.secondary;

  const AppButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.expand = false,
    this.small = false,
  }) : _variant = _AppButtonVariant.text;

  bool get _isDisabled => onPressed == null || isLoading;

  @override
  Widget build(BuildContext context) {
    final child = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              valueColor: AlwaysStoppedAnimation<Color>(
                _variant == _AppButtonVariant.primary
                    ? Colors.white
                    : AppTheme.accentOrange,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: 8),
              ],
              Text(label),
            ],
          );

    Widget button;
    switch (_variant) {
      case _AppButtonVariant.primary:
        button = ElevatedButton(
          onPressed: _isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.accentOrange,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppTheme.divider(context),
            disabledForegroundColor: AppTheme.textMuted(context),
            elevation: 0,
            padding: small
                ? const EdgeInsets.symmetric(horizontal: 16, vertical: 9)
                : const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(small ? 20 : 28),
            ),
            textStyle: TextStyle(
              fontSize: small ? 13 : 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          child: child,
        );
        break;
      case _AppButtonVariant.secondary:
        button = OutlinedButton(
          onPressed: _isDisabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.accentOrange,
            disabledForegroundColor: AppTheme.textMuted(context),
            side: BorderSide(
              color: _isDisabled ? AppTheme.divider(context) : AppTheme.accentOrange,
              width: 1.5,
            ),
            padding: small
                ? const EdgeInsets.symmetric(horizontal: 16, vertical: 9)
                : const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(small ? 20 : 28),
            ),
            textStyle: TextStyle(
              fontSize: small ? 13 : 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          child: child,
        );
        break;
      case _AppButtonVariant.text:
        button = TextButton(
          onPressed: _isDisabled ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.accentOrange,
            disabledForegroundColor: AppTheme.textMuted(context),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          child: child,
        );
        break;
    }

    if (!expand) return button;
    return SizedBox(width: double.infinity, child: button);
  }
}
