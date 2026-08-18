import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/auth_service.dart';
import '../services/theme_service.dart';
import '../utils/theme.dart';
import 'privacy_policy_screen.dart';
import 'help_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifEnabled = false;
  bool _checkingPermission = true;

  @override
  void initState() {
    super.initState();
    _refreshNotifStatus();
  }

  Future<void> _refreshNotifStatus() async {
    final status = await Permission.notification.status;
    if (mounted) {
      setState(() {
        _notifEnabled = status.isGranted;
        _checkingPermission = false;
      });
    }
  }

  Future<void> _toggleNotif(bool value) async {
    if (value) {
      final status = await Permission.notification.request();
      if (!mounted) return;
      if (status.isPermanentlyDenied) {
        _showComingSoonOrSettingsDialog();
        return;
      }
      setState(() => _notifEnabled = status.isGranted);
    } else {
      // Android/iOS gak ngasih API buat "cabut" izin notifikasi dari
      // dalam app — cuma bisa diarahkan ke pengaturan sistem.
      await openAppSettings();
      await _refreshNotifStatus();
    }
  }

  void _showComingSoonOrSettingsDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Izin Notifikasi Ditolak'),
        content: const Text(
          'Notifikasi diblokir di pengaturan sistem. Aktifkan manual lewat Pengaturan HP > Aplikasi > Smart Tilawah > Notifikasi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Nanti'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              openAppSettings();
            },
            child: const Text('Buka Pengaturan'),
          ),
        ],
      ),
    );
  }

  void _comingSoon(String label) {
    Get.snackbar(
      label,
      'Fitur ini segera hadir',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _showThemePicker() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Obx(
        () => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tema Aplikasi',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              _themeOption(ctx, ThemeMode.light, 'Terang', Icons.light_mode_outlined),
              _themeOption(ctx, ThemeMode.dark, 'Gelap', Icons.dark_mode_outlined),
              _themeOption(ctx, ThemeMode.system, 'Ikuti Sistem', Icons.settings_suggest_outlined),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _themeOption(BuildContext ctx, ThemeMode mode, String label, IconData icon) {
    final selected = ThemeService.to.themeMode.value == mode;
    return ListTile(
      leading: Icon(icon, color: selected ? AppTheme.primaryNavy : AppTheme.textMuted(context)),
      title: Text(label, style: TextStyle(fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
      trailing: selected ? const Icon(Icons.check_rounded, color: AppTheme.primaryNavy) : null,
      onTap: () {
        ThemeService.to.setThemeMode(mode);
        Navigator.of(ctx).pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Pengaturan Umum
          _SectionHeader('Pengaturan Umum'),
          Obx(
            () => _SettingsTile(
              icon: Icons.dark_mode_outlined,
              title: 'Tema Aplikasi',
              subtitle: ThemeService.to.label,
              onTap: _showThemePicker,
            ),
          ),
          _SettingsTile(
            icon: Icons.language_rounded,
            title: 'Bahasa',
            subtitle: 'Indonesia',
            onTap: () => _comingSoon('Bahasa'),
          ),
          _SettingsTile(
            icon: Icons.notifications_outlined,
            title: 'Notifikasi',
            subtitle: _checkingPermission
                ? 'Memeriksa...'
                : (_notifEnabled ? 'Aktif' : 'Nonaktif — pengingat sholat & update'),
            trailing: _checkingPermission
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Switch(
                    value: _notifEnabled,
                    onChanged: _toggleNotif,
                    activeThumbColor: AppTheme.accentOrange,
                  ),
            onTap: null,
          ),

          const SizedBox(height: 12),

          // Akun
          _SectionHeader('Akun'),
          _SettingsTile(
            icon: Icons.delete_outline_rounded,
            title: 'Hapus Akun',
            subtitle: 'Hapus akun dan seluruh data Anda',
            iconColor: Colors.red,
            titleColor: Colors.red,
            onTap: () => _confirmDeleteAccount(context),
          ),

          const SizedBox(height: 12),

          // Informasi Smart Tilawah
          _SectionHeader('Informasi Smart Tilawah'),
          _SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Kebijakan Privasi',
            onTap: () => Get.to(() => const PrivacyPolicyScreen()),
          ),
          _SettingsTile(
            icon: Icons.help_outline_rounded,
            title: 'Bantuan',
            onTap: () => Get.to(() => const HelpScreen()),
          ),

          const SizedBox(height: 12),

          // Paket Belajar Ngaji (nanti)
          _SectionHeader('Paket Belajar Ngaji'),
          _SettingsTile(
            icon: Icons.school_outlined,
            title: 'Paket Belajar Ngaji',
            subtitle: 'Segera hadir',
            onTap: () => _comingSoon('Paket Belajar Ngaji'),
          ),

          const SizedBox(height: 12),

          // Developer only — preview UI kit baru, aman dihapus kapan aja.
          _SectionHeader('Developer'),
          _SettingsTile(
            icon: Icons.palette_outlined,
            title: 'UI Kit (Preview)',
            subtitle: 'Referensi komponen UI baru',
            onTap: () => Get.toNamed('/ui-kit'),
          ),

          const SizedBox(height: 28),

          // Keluar Akun
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                await AuthService.to.signOut();
                Get.offAllNamed('/login');
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Keluar Akun'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Colors.red),
                foregroundColor: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAccount(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Akun?'),
        content: const Text(
          'Tindakan ini akan menghapus akun dan seluruh data belajar Anda secara permanen. Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              final messenger = ScaffoldMessenger.of(context);
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const Center(child: CircularProgressIndicator()),
              );
              final result = await AuthService.to.deleteAccount();
              if (context.mounted) Navigator.of(context).pop(); // tutup loading
              if (result.success) {
                Get.offAllNamed('/login');
              } else {
                messenger.showSnackBar(
                  SnackBar(content: Text(result.errorMessage ?? 'Gagal menghapus akun')),
                );
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8, top: 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppTheme.textMuted(context),
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? titleColor;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.onTap,
    this.subtitle,
    this.iconColor,
    this.titleColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (iconColor ?? AppTheme.primaryNavy).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor ?? AppTheme.primaryNavy),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: titleColor ?? AppTheme.text(context),
          ),
        ),
        subtitle: subtitle != null
            ? Text(subtitle!, style: const TextStyle(fontSize: 13))
            : null,
        trailing: trailing ?? const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
