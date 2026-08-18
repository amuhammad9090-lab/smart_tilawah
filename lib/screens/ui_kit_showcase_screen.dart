// lib/screens/ui_kit_showcase_screen.dart
//
// Halaman preview — BUKAN bagian dari alur user biasa. Tempat buat
// ngeliat semua komponen di widgets/ui/ui_kit.dart kepasang beneran
// (bukan cuma baca kode), biar gampang review sebelum diterapin ke
// screen produksi. Bisa dihapus/didaftarin di balik menu developer
// nanti kalau udah gak perlu.

import 'package:flutter/material.dart';
import '../utils/theme.dart';
import '../widgets/ui/ui_kit.dart';

class UiKitShowcaseScreen extends StatelessWidget {
  const UiKitShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(title: const Text('UI Kit — Referensi Baru')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _SectionTitle('Ilustrasi Pendukung'),
          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                AppIllustration(kind: AppIllustrationKind.belajar, label: 'Belajar'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.quran, label: 'Qur\'an'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.tilawah, label: 'Tilawah'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.jadwal, label: 'Jadwal'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.pencapaian, label: 'Pencapaian'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.backup, label: 'Backup'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.setoranAi, label: 'Setoran AI'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.keberkahan, label: 'Keberkahan'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.fokus, label: 'Fokus'),
                SizedBox(width: 14),
                AppIllustration(kind: AppIllustrationKind.suasanaIslami, label: 'Suasana Islami'),
              ],
            ),
          ),
          const SizedBox(height: 28),

          _SectionTitle('Button'),
          AppButton.primary(label: 'Lanjutkan', onPressed: () {}),
          const SizedBox(height: 10),
          AppButton.secondary(label: 'Simpan', onPressed: () {}),
          const SizedBox(height: 10),
          AppButton.text(label: 'Lihat semua', onPressed: () {}),
          const SizedBox(height: 10),
          const AppButton.primary(label: 'Disabled', onPressed: null),
          const SizedBox(height: 28),

          _SectionTitle('Chip / Tag'),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              AppChip.baru(),
              AppChip.pro(),
              AppChip.premium(),
              AppToggleChip(label: 'Aktif', active: true),
              AppToggleChip(label: 'Nonaktif', active: false),
            ],
          ),
          const SizedBox(height: 28),

          _SectionTitle('Card'),
          AppCard.basic(
            iconSlot: const AppCardIcon(
              icon: Icons.menu_book_rounded,
              background: AppTheme.lavender,
              foreground: AppTheme.primaryNavy,
            ),
            title: 'Materi Tahsin',
            subtitle: 'Huruf Hijaiyah, Tanda Baca',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          AppCard.progress(
            iconSlot: const AppCardIcon(
              icon: Icons.play_circle_fill_rounded,
              background: Color(0xFFFFE1E1),
              foreground: AppTheme.statusError,
            ),
            title: 'Belajar',
            progress: 0.4,
            onTap: () {},
          ),
          const SizedBox(height: 12),
          AppCard.highlight(
            iconSlot: const Icon(Icons.workspace_premium_rounded, color: Color(0xFFB5762E)),
            title: 'Smart Tilawah Pro',
            subtitle: 'Premium hingga 31 Des 2026',
            onTap: () {},
          ),
          const SizedBox(height: 28),

          _SectionTitle('Progress'),
          const Row(
            children: [
              AppCircularProgress(value: 0.64, caption: '12/20 menit'),
              SizedBox(width: 24),
              Expanded(
                child: AppLinearProgressRow(
                  value: 0.64,
                  label: '12 / 20 menit',
                  caption: 'Target 20 menit',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(child: AppMiniProgress(label: 'Mini Progress', value: 0.4)),
              SizedBox(width: 16),
              Expanded(
                child: AppMiniProgress(
                  label: 'Murojaah',
                  value: 0.2,
                  color: AppTheme.statusSuccess,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: AppMiniProgress(
                  label: 'Setor Ayat',
                  value: 0.12,
                  color: AppTheme.accentOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          _SectionTitle('State'),
          const AppStateBanner(message: 'Berhasil disimpan!', kind: AppStateKind.success),
          const SizedBox(height: 10),
          const AppStateBanner(message: 'Gagal memuat data', kind: AppStateKind.error),
          const SizedBox(height: 10),
          const AppStateBanner(
              message: 'Pastikan koneksi internet stabil', kind: AppStateKind.info),
          const SizedBox(height: 10),
          const AppStateBanner(message: 'Waktu hampir habis', kind: AppStateKind.warning),
          const SizedBox(height: 28),

          _SectionTitle('Badge'),
          Row(
            children: [
              AppIconBadge(icon: Icons.notifications_outlined, count: 7),
              const SizedBox(width: 28),
              const AppCountBadge(count: 7),
              const SizedBox(width: 28),
              const AppDotBadge(),
              const SizedBox(width: 28),
              const AppChip.baru(),
            ],
          ),
          const SizedBox(height: 28),

          _SectionTitle('List Item'),
          AppListItem(
            leading: const AppListNumberBadge(number: '1', color: AppTheme.primaryNavy),
            title: 'Materi Tahsin',
            subtitle: 'Huruf Hijaiyah, Tanda Baca, & Makharij',
            onTap: () {},
          ),
          AppListItem(
            leading: const AppListNumberBadge(number: '2', color: AppTheme.accentOrange),
            title: 'Materi Tajwid',
            subtitle: 'Hukum Bacaan & Pengenalan Gharib',
            onTap: () {},
          ),
          AppListItem(
            leading: const AppListNumberBadge(number: '3', color: AppTheme.statusError),
            title: 'Setoran Bacaan Tahsin',
            subtitle: 'Uji bacaanmu dengan AI',
            onTap: () {},
          ),
          const SizedBox(height: 28),

          _SectionTitle('Modal & Bottom Sheet'),
          Row(
            children: [
              Expanded(
                child: AppButton.secondary(
                  label: 'Buka Modal',
                  onPressed: () => AppDialogs.confirm(
                    context: context,
                    title: 'Yakin ingin keluar?',
                    message: 'Progres yang belum disimpan mungkin akan hilang.',
                    confirmLabel: 'Keluar',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton.secondary(
                  label: 'Buka Sheet',
                  onPressed: () => AppDialogs.actionSheet(
                    context: context,
                    actions: [
                      AppDialogAction(icon: Icons.share_rounded, label: 'Bagikan', onTap: () {}),
                      AppDialogAction(
                          icon: Icons.bookmark_add_outlined,
                          label: 'Tambahkan ke Catatan',
                          onTap: () {}),
                      AppDialogAction(
                          icon: Icons.download_rounded, label: 'Unduh', onTap: () {}),
                      AppDialogAction(
                        icon: Icons.delete_outline_rounded,
                        label: 'Hapus',
                        destructive: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppTheme.textMuted(context),
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
