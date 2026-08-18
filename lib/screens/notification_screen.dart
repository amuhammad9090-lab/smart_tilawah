import 'package:flutter/material.dart';
import '../utils/theme.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  String _selectedFilter = 'Semua';
  final List<String> _filters = ['Semua', 'Setoran', 'Sholat', 'Tahsin'];

  final List<NotificationItem> _notifications = [
    NotificationItem(
      title: 'Setoran bacaan kamu disetujui Ustadz',
      subtitle: 'Al-Kahf ayat 1-10 mendapat skor 8.5/10',
      time: '2j',
      category: 'Setoran',
    ),
    NotificationItem(
      title: 'Waktu Dzuhur sudah masuk',
      subtitle: 'Yuk sempatkan sholat tepat waktu',
      time: '5j',
      category: 'Sholat',
    ),
    NotificationItem(
      title: 'Progres Tahsin kamu naik ke 75%',
      subtitle: 'Lanjutkan modul Tajwid Dasar buat naik level',
      time: '1h',
      category: 'Tahsin',
    ),
    NotificationItem(
      title: 'Pengingat: setoran hari ini belum selesai',
      subtitle: 'Setor bacaan Al-Kahf sebelum Maghrib ya',
      time: '1h',
      category: 'Setoran',
    ),
    NotificationItem(
      title: 'Waktu Ashar sudah masuk',
      subtitle: 'Jangan lupa sholat Ashar',
      time: '2h',
      category: 'Sholat',
    ),
  ];

  List<NotificationItem> get _filtered => _selectedFilter == 'Semua'
      ? _notifications
      : _notifications.where((n) => n.category == _selectedFilter).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Notifikasi'),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Jumlah notifikasi + Kelola
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${_notifications.length} Notifikasi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text(context),
                    ),
                  ),
                  TextButton(
                    onPressed: _notifications.isEmpty ? null : _confirmClearAll,
                    style: TextButton.styleFrom(foregroundColor: AppTheme.accentOrange),
                    child: const Text('Kelola', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Filter chips
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final selected = filter == _selectedFilter;
                  return ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                    showCheckmark: false,
                    backgroundColor: AppTheme.card(context),
                    selectedColor: AppTheme.accentOrange,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppTheme.textMuted(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    side: BorderSide(color: selected ? AppTheme.accentOrange : AppTheme.divider(context)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            // List notifikasi
            Expanded(
              child: _filtered.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                itemCount: _filtered.length,
                separatorBuilder: (_, __) => Divider(
                  color: AppTheme.divider(context),
                  height: 32,
                ),
                itemBuilder: (context, index) => _buildNotificationTile(_filtered[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmClearAll() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Semua Notifikasi?'),
        content: const Text('Semua notifikasi akan dihapus dan tidak bisa dikembalikan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(() => _notifications.clear());
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Hapus Semua'),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(NotificationItem item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: AppTheme.accentOrange, shape: BoxShape.circle),
          child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.text(context),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                item.subtitle,
                style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Text(
                item.time,
                style: TextStyle(fontSize: 12, color: AppTheme.textMuted(context).withValues(alpha: 0.7)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppTheme.lightAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_none_rounded, color: AppTheme.primaryNavy, size: 34),
          ),
          const SizedBox(height: 16),
          Text(
            'Belum ada notifikasi',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.text(context)),
          ),
          const SizedBox(height: 6),
          Text(
            'Notifikasi kategori ini akan muncul di sini',
            style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
          ),
        ],
      ),
    );
  }
}

class NotificationItem {
  final String title;
  final String subtitle;
  final String time;
  final String category;

  NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.category,
  });
}