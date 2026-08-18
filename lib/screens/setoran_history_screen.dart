import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/setoran_model.dart';
import '../services/setoran_history_service.dart';
import '../utils/theme.dart';

class SetoranHistoryScreen extends StatelessWidget {
  const SetoranHistoryScreen({super.key});

  SetoranHistoryService get _service => SetoranHistoryService.to;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Riwayat & Catatan Setoran'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        final history = _service.history;

        if (history.isEmpty) {
          return _EmptyState();
        }

        final topMistakes = _service.topMistakes;

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            _ProgressSummaryCard(service: _service),
            const SizedBox(height: 22),
            if (topMistakes.isNotEmpty) ...[
              Text(
                'Sering Meleset',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.text(context)),
              ),
              const SizedBox(height: 4),
              Text(
                'Direkap dari catatan AI di semua setoran kamu.',
                style: TextStyle(fontSize: 12, color: AppTheme.textMuted(context)),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final m in topMistakes) _MistakeChip(label: m.key, count: m.value),
                ],
              ),
              const SizedBox(height: 24),
            ],
            Text(
              'Riwayat Setoran',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.text(context)),
            ),
            const SizedBox(height: 12),
            for (final entry in history) ...[
              _HistoryCard(entry: entry),
              const SizedBox(height: 12),
            ],
          ],
        );
      }),
    );
  }
}

class _ProgressSummaryCard extends StatelessWidget {
  final SetoranHistoryService service;

  const _ProgressSummaryCard({required this.service});

  @override
  Widget build(BuildContext context) {
    final avg = service.averageScore;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkNavy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              icon: Icons.local_fire_department_rounded,
              // NOTE: streak harian masih placeholder — belum ada tracking
              // "aktif tiap hari" beneran, nunggu data historis per hari.
              value: '5 hari',
              label: 'Beruntun',
            ),
          ),
          _StatDivider(),
          Expanded(
            child: _StatItem(
              icon: Icons.emoji_events_rounded,
              value: '${service.masteredCount}',
              label: 'Dikuasai',
            ),
          ),
          _StatDivider(),
          Expanded(
            child: _StatItem(
              icon: Icons.insights_rounded,
              value: avg > 0 ? avg.toStringAsFixed(1) : '-',
              label: 'Skor rata-rata',
            ),
          ),
        ],
      ),
    );
  }
}

class _StatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 44,
      color: Colors.white.withValues(alpha: 0.12),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.accentOrange, size: 22),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 11),
        ),
      ],
    );
  }
}

class _MistakeChip extends StatelessWidget {
  final String label;
  final int count;

  const _MistakeChip({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppTheme.divider(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.text(context)),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.lightAccent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${count}x',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.primaryNavy),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final SetoranBacaan entry;

  const _HistoryCard({required this.entry});

  Color get _scoreColor {
    final score = entry.aiScore ?? 0;
    if (score >= 8) return Colors.green;
    if (score >= 6.5) return Colors.orange.shade800;
    return Colors.red.shade600;
  }

  String get _formattedDate {
    final d = entry.createdAt;
    final hh = d.hour.toString().padLeft(2, '0');
    final mm = d.minute.toString().padLeft(2, '0');
    return '${d.day}/${d.month}/${d.year} • $hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final feedback = entry.aiFeedback;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  entry.ayahRange,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.text(context)),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _scoreColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${(entry.aiScore ?? 0).toStringAsFixed(1)}/10',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _scoreColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(_formattedDate, style: TextStyle(fontSize: 11, color: AppTheme.textMuted(context))),
          if (feedback != null && feedback.errors.isNotEmpty) ...[
            const SizedBox(height: 12),
            for (final err in feedback.errors)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.error_outline_rounded, size: 15, color: Colors.redAccent),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${err.word}: ${err.errorType}',
                        style: TextStyle(fontSize: 12, color: AppTheme.textMuted(context)),
                      ),
                    ),
                  ],
                ),
              ),
          ] else if (feedback != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.check_circle_rounded, size: 15, color: Colors.green),
                SizedBox(width: 6),
                Text('Tidak ada catatan kesalahan', style: TextStyle(fontSize: 12, color: AppTheme.textMuted(context))),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_edu_rounded, size: 64, color: AppTheme.textMuted(context).withValues(alpha: 0.4)),
            const SizedBox(height: 16),
            Text(
              'Belum ada riwayat setoran',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.text(context)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              'Rekam & periksa bacaan kamu di pelajaran Tahsin atau Naghom, hasilnya bakal muncul di sini.',
              style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.offAllNamed('/home', arguments: 1),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentOrange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Mulai Belajar', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}
