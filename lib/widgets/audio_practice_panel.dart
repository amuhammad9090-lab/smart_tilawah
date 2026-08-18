import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/setoran_model.dart';
import '../services/audio_service.dart';
import '../services/setoran_history_service.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';

class AudioPracticePanel extends StatelessWidget {
  /// Asset path of the reference pronunciation, e.g.
  /// 'assets/audio/hijaiyah/alif.mp3'. If missing at runtime, a friendly
  /// snackbar is shown instead of crashing.
  final String referenceAssetPath;

  /// Prefix used for the temp recording file name, e.g. 'hijaiyah'.
  final String recordingPrefix;

  /// A short label describing what's being practiced, shown in the
  /// AI-check result dialog title (e.g. "Huruf Alif").
  final String practiceLabel;

  /// Unique tag so multiple panels on one screen (if any) don't fight
  /// over "which one is playing" state. Defaults to [recordingPrefix].
  final String? playbackTag;

  const AudioPracticePanel({
    super.key,
    required this.referenceAssetPath,
    required this.recordingPrefix,
    required this.practiceLabel,
    this.playbackTag,
  });

  AudioService get _audio => AudioService.to;
  String get _refTag => '${playbackTag ?? recordingPrefix}_ref';
  String get _takeTag => '${playbackTag ?? recordingPrefix}_take';

  Future<void> _togglePlayReference(BuildContext context) async {
    if (_audio.isPlaying.value && _audio.activePlaybackTag.value == _refTag) {
      await _audio.stopPlayback();
      return;
    }
    final played = await _audio.playAsset(referenceAssetPath, tag: _refTag);
    if (!played && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Audio referensi belum tersedia')),
      );
    }
  }

  Future<void> _toggleRecording(BuildContext context) async {
    if (_audio.isRecording.value) {
      final result = await _audio.stopRecording();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.success
                ? AppConstants.successRecordingSaved
                : (result.errorMessage ?? AppConstants.errorRecordingFailed),
          ),
        ),
      );
      return;
    }

    await _audio.discardLastRecording();
    final started = await _audio.startRecording(fileNamePrefix: recordingPrefix);
    if (!started && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.errorMicrophonePermissionDenied)),
      );
    }
  }

  // NOTE: masih dummy — belum ada AI backend beneran. File rekaman asli
  // ada di `_audio.lastRecordingPath` dan siap di-upload begitu endpoint
  // analisisnya ada. Yang berubah dari sebelumnya: hasilnya sekarang
  // digenerate dengan variasi (bukan angka mati 8.5 selalu) dan DISIMPAN
  // ke SetoranHistoryService biar bisa dilihat lagi di halaman riwayat,
  // bukan cuma numpang lewat di dialog ini.
  static final _dummyScenarios = <AIFeedback>[
    AIFeedback(
      pronunciationScore: 9,
      tajwidScore: 8.5,
      intonationScore: 8,
      overallScore: 8.5,
      suggestions: const ['Pertahankan, kejelasan vokal di akhir bacaan sudah rapi.'],
      errors: const [],
    ),
    AIFeedback(
      pronunciationScore: 7.5,
      tajwidScore: 6.5,
      intonationScore: 7,
      overallScore: 7,
      suggestions: const ['Perhatikan lagi panjang-pendek (mad) di bagian tengah bacaan.'],
      errors: const [
        ErrorDetail(
          wordIndex: 1,
          word: 'Bagian tengah',
          errorType: 'Panjang-pendek (mad)',
          suggestion: 'Tahan sedikit lebih lama saat ada tanda mad.',
        ),
      ],
    ),
    AIFeedback(
      pronunciationScore: 6,
      tajwidScore: 6,
      intonationScore: 6.5,
      overallScore: 6.2,
      suggestions: const ['Makhraj huruf di awal bacaan masih perlu dilatih lagi.'],
      errors: const [
        ErrorDetail(
          wordIndex: 0,
          word: 'Huruf awal',
          errorType: 'Makhraj kurang tepat',
          suggestion: 'Ulangi pelan-pelan sambil dengarkan audio referensi.',
        ),
        ErrorDetail(
          wordIndex: 2,
          word: 'Huruf akhir',
          errorType: 'Tajwid: dengung kurang jelas',
          suggestion: 'Tahan dengung sedikit lebih lama.',
        ),
      ],
    ),
    AIFeedback(
      pronunciationScore: 8,
      tajwidScore: 7,
      intonationScore: 8.5,
      overallScore: 7.8,
      suggestions: const ['Sudah bagus, tinggal rapikan tajwid di bagian tengah.'],
      errors: const [
        ErrorDetail(
          wordIndex: 1,
          word: 'Bagian tengah',
          errorType: 'Tajwid: idgham terlewat',
          suggestion: 'Perhalus lagi transisi antar huruf yang berdengung.',
        ),
      ],
    ),
  ];

  void _showCheckDialog(BuildContext context) {
    if (!_audio.hasRecording) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.validationRecordingRequired)),
      );
      return;
    }

    final feedback = _dummyScenarios[Random().nextInt(_dummyScenarios.length)];
    SetoranHistoryService.to.addResult(
      practiceLabel: practiceLabel,
      recordingPath: _audio.lastRecordingPath.value,
      feedback: feedback,
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Hasil Pemeriksaan: $practiceLabel'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Skor: ${feedback.overallScore.toStringAsFixed(1)}/10',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryNavy,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Pelafalan: ${_scoreLabel(feedback.pronunciationScore)}',
              style: TextStyle(color: _scoreColor(feedback.pronunciationScore)),
            ),
            Text(
              'Tajwid: ${_scoreLabel(feedback.tajwidScore)}',
              style: TextStyle(color: _scoreColor(feedback.tajwidScore)),
            ),
            Text(
              'Intonasi: ${_scoreLabel(feedback.intonationScore)}',
              style: TextStyle(color: _scoreColor(feedback.intonationScore)),
            ),
            const SizedBox(height: 12),
            Text(
              'Saran: ${feedback.suggestions.first}',
              style: TextStyle(color: AppTheme.textMuted(context)),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () => _audio.playFile(_audio.lastRecordingPath.value, tag: _takeTag),
              icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
              label: const Text('Dengar ulang rekaman saya'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Tutup'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              Get.toNamed('/riwayat-setoran');
            },
            child: const Text('Lihat Riwayat'),
          ),
        ],
      ),
    );
  }

  String _scoreLabel(double score) {
    if (score >= 8) return '${score.toStringAsFixed(1)} — Sangat Baik ✓';
    if (score >= 6.5) return '${score.toStringAsFixed(1)} — Baik';
    return '${score.toStringAsFixed(1)} — Perlu Latihan Lagi';
  }

  Color _scoreColor(double score) {
    if (score >= 8) return Colors.green;
    if (score >= 6.5) return Colors.orange.shade800;
    return Colors.red.shade600;
  }

  Widget _actionButton({
    required BuildContext context,
    required Color color,
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: onTap == null ? color.withValues(alpha: 0.4) : color,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color == Colors.red ? Colors.red : AppTheme.textMuted(context),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isPlayingRef = _audio.isPlaying.value && _audio.activePlaybackTag.value == _refTag;
      final isRecording = _audio.isRecording.value;
      final hasRecording = _audio.hasRecording;

      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _actionButton(
                context: context,
                color: AppTheme.primaryNavy,
                icon: isPlayingRef ? Icons.pause_rounded : Icons.play_arrow_rounded,
                label: 'Dengarkan',
                onTap: isRecording ? null : () => _togglePlayReference(context),
              ),
              _actionButton(
                context: context,
                color: isRecording ? Colors.red : AppTheme.accentOrange,
                icon: isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                label: isRecording ? '${_audio.recordingSeconds.value}s' : 'Rekam',
                onTap: () => _toggleRecording(context),
              ),
              _actionButton(
                context: context,
                color: AppTheme.secondaryOrange,
                icon: Icons.check_circle_outline_rounded,
                label: 'Periksa',
                onTap: (hasRecording && !isRecording) ? () => _showCheckDialog(context) : null,
              ),
            ],
          ),
          if (hasRecording && !isRecording) ...[
            const SizedBox(height: 12),
            Text(
              '✓ Rekaman siap diperiksa',
              style: TextStyle(
                fontSize: 12,
                color: Colors.green.shade600,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      );
    });
  }
}
