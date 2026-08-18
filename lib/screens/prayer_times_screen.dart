import 'package:flutter/material.dart';
import '../utils/theme.dart';

class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  final List<PrayerTime> _prayerTimes = [
    PrayerTime(name: 'Subuh', time: '04:45', icon: Icons.wb_twilight),
    PrayerTime(name: 'Dzuhur', time: '12:15', icon: Icons.wb_sunny),
    PrayerTime(name: 'Ashar', time: '15:30', icon: Icons.wb_sunny_outlined),
    PrayerTime(name: 'Maghrib', time: '18:20', icon: Icons.wb_twilight),
    PrayerTime(name: 'Isya', time: '19:45', icon: Icons.nightlight_round),
  ];

  final int _currentPrayer = 1; // Dzuhur berikutnya

  String _location = 'Jakarta, Indonesia';

  final Map<String, bool> _notifEnabled = {
    for (final p in ['Subuh', 'Dzuhur', 'Ashar', 'Maghrib', 'Isya']) p: true,
  };

  static const _cities = [
    'Jakarta, Indonesia',
    'Bandung, Indonesia',
    'Surabaya, Indonesia',
    'Medan, Indonesia',
    'Makassar, Indonesia',
    'Yogyakarta, Indonesia',
    'Tanjung Pinang, Indonesia',
  ];

  void _showLocationPicker() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Pilih Lokasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            for (final city in _cities)
              ListTile(
                leading: Icon(
                  Icons.location_on_rounded,
                  color: city == _location ? AppTheme.primaryNavy : AppTheme.textMuted(context),
                ),
                title: Text(city),
                trailing: city == _location ? const Icon(Icons.check_rounded, color: AppTheme.primaryNavy) : null,
                onTap: () {
                  setState(() => _location = city);
                  Navigator.of(ctx).pop();
                },
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showNotificationSettings() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Pengingat Waktu Sholat',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              for (final p in _prayerTimes)
                SwitchListTile(
                  title: Text(p.name),
                  value: _notifEnabled[p.name] ?? false,
                  activeThumbColor: AppTheme.accentOrange,
                  onChanged: (value) {
                    setSheetState(() => _notifEnabled[p.name] = value);
                    setState(() => _notifEnabled[p.name] = value);
                  },
                ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Waktu Sholat'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.location_on_rounded),
            onPressed: _showLocationPicker,
          ),
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: _showNotificationSettings,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.lightAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppTheme.primaryNavy,
                    size: 30,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _location,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.text(context),
                          ),
                        ),
                        Text(
                          'Senin, 05 Januari 2026',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textMuted(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Next Prayer Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryNavy, AppTheme.darkNavy],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryNavy.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Sholat Berikutnya',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _prayerTimes[_currentPrayer].name,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _prayerTimes[_currentPrayer].time,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'dalam 2 jam 30 menit',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // All Prayer Times
            Text(
              'Jadwal Sholat Hari Ini',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.text(context),
              ),
            ),
            const SizedBox(height: 16),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _prayerTimes.length,
              itemBuilder: (context, index) {
                return _buildPrayerTimeCard(
                  _prayerTimes[index],
                  index == _currentPrayer,
                );
              },
            ),

            const SizedBox(height: 24),

            // Qibla Direction
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.secondaryOrange.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.accentOrange.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.accentOrange.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.explore_rounded,
                      color: AppTheme.darkNavy,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Arah Kiblat',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.text(context),
                          ),
                        ),
                        Text(
                          'Temukan arah ke Ka\'bah',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textMuted(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.darkNavy,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrayerTimeCard(PrayerTime prayer, bool isNext) {
    final iconColor = isNext ? AppTheme.primaryNavy : AppTheme.textMuted(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: isNext ? AppTheme.lightAccent : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Watermark icon gede, senada sama gaya kartu di Beranda.
            Positioned(
              right: -14,
              bottom: -14,
              child: Icon(
                prayer.icon,
                size: 80,
                color: iconColor.withValues(alpha: 0.16),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          prayer.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: isNext
                                ? AppTheme.primaryNavy
                                : AppTheme.text(context),
                          ),
                        ),
                        if (isNext)
                          const Text(
                            'Sholat Berikutnya',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.primaryNavy,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        prayer.time,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isNext
                              ? AppTheme.primaryNavy
                              : AppTheme.text(context),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            (_notifEnabled[prayer.name] ?? false)
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_off_outlined,
                            size: 16,
                            color: (_notifEnabled[prayer.name] ?? false)
                                ? AppTheme.primaryNavy
                                : AppTheme.textMuted(context),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            (_notifEnabled[prayer.name] ?? false) ? 'Aktif' : 'Nonaktif',
                            style: TextStyle(
                              fontSize: 12,
                              color: (_notifEnabled[prayer.name] ?? false)
                                  ? AppTheme.primaryNavy
                                  : AppTheme.textMuted(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PrayerTime {
  final String name;
  final String time;
  final IconData icon;

  PrayerTime({
    required this.name,
    required this.time,
    required this.icon,
  });
}