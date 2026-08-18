import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/audio_service.dart';
import '../utils/app_colors.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';

class SetoranBacaanScreen extends StatefulWidget {
  const SetoranBacaanScreen({super.key});

  @override
  State<SetoranBacaanScreen> createState() => _SetoranBacaanScreenState();
}

class _SetoranBacaanScreenState extends State<SetoranBacaanScreen> {
  final AudioService _audio = AudioService.to;
  String _selectedSurah = 'Al-Fatihah';
  String _selectedAyah = '1:1';

  final List<SetoranRecord> setoranHistory = [
    SetoranRecord(
      id: 1,
      surah: 'Al-Fatihah',
      ayahRange: '1:1-7',
      date: DateTime.now().subtract(const Duration(days: 2)),
      score: 8.5,
      status: 'approved',
      feedback: 'Pelafalan sangat baik, tingkatkan intonasi',
    ),
    SetoranRecord(
      id: 2,
      surah: 'Al-Iklas',
      ayahRange: '112:1-4',
      date: DateTime.now().subtract(const Duration(days: 5)),
      score: 7.8,
      status: 'approved',
      feedback: 'Baik, kurangi kecepatan pembacaan',
    ),
    SetoranRecord(
      id: 3,
      surah: 'An-Nas',
      ayahRange: '114:1-6',
      date: DateTime.now().subtract(const Duration(days: 7)),
      score: 8.0,
      status: 'approved',
      feedback: 'Sempurna, lanjutkan latihan',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg(context),
      appBar: AppBar(
        title: const Text('Setoran Bacaan'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card dengan AI Badge
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.setoranGradient,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Setoran Bacaan Al-Qur\'an',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Rekam bacaan Anda & dapatkan feedback dari AI',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${setoranHistory.length}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Setorans',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '8.1/10',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Rata-rata Skor',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  // AI Badge
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Recording Section
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.divider(context)),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Buat Setoran Baru',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Surah Selection
                  Text(
                    'Pilih Surah',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.divider(context)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedSurah,
                      isExpanded: true,
                      underline: const SizedBox(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedSurah = value);
                        }
                      },
                      items: [
                        'Al-Fatihah',
                        'Al-Baqarah',
                        'Ali Imran',
                        'An-Nisa',
                        'Al-Ma\'idah',
                      ].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(value),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Ayah Selection
                  Text(
                    'Pilih Ayah',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.text(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.divider(context)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedAyah,
                      isExpanded: true,
                      underline: const SizedBox(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedAyah = value);
                        }
                      },
                      items: [
                        '1:1',
                        '1:2',
                        '1:3',
                        '1:4',
                        '1:5',
                        '1:6',
                        '1:7',
                      ].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(value),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Recording Button
                  Obx(() {
                    final isRecording = _audio.isRecording.value;
                    final hasRecording = _audio.hasRecording;
                    final seconds = _audio.recordingSeconds.value;
                    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
                    final secs = (seconds % 60).toString().padLeft(2, '0');

                    return Column(
                      children: [
                        Center(
                          child: GestureDetector(
                            onTap: _toggleRecording,
                            child: Container(
                              decoration: BoxDecoration(
                                color: isRecording ? Colors.red : AppTheme.primaryNavy,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: (isRecording ? Colors.red : AppTheme.primaryNavy)
                                        .withValues(alpha: 0.4),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(24),
                              child: Icon(
                                isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                                color: Colors.white,
                                size: 48,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: Text(
                            isRecording
                                ? 'Sedang merekam...'
                                : hasRecording
                                    ? 'Rekaman siap dikirim'
                                    : 'Tap untuk merekam',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isRecording
                                  ? Colors.red
                                  : hasRecording
                                      ? Colors.green.shade600
                                      : AppTheme.textMuted(context),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (isRecording)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation(Colors.red),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '$minutes:$secs',
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        if (hasRecording && !isRecording) ...[
                          const SizedBox(height: 4),
                          TextButton.icon(
                            onPressed: () =>
                                _audio.playFile(_audio.lastRecordingPath.value, tag: 'setoran_preview'),
                            icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
                            label: const Text('Putar ulang'),
                          ),
                        ],
                        const SizedBox(height: 16),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: (hasRecording && !isRecording) ? _submitSetoran : null,
                            icon: const Icon(Icons.check_rounded),
                            label: const Text('Kirim Setoran'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryNavy,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // History Section
            Text(
              'Riwayat Setoran',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.text(context),
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: setoranHistory.length,
              itemBuilder: (context, index) {
                final record = setoranHistory[index];
                return _buildSetoranCard(context, record);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSetoranCard(BuildContext context, SetoranRecord record) {
    final isApproved = record.status == 'approved';
    final statusColor = isApproved ? Colors.green : Colors.orange;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${record.surah} ${record.ayahRange}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.text(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatDate(record.date),
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted(context),
                      ),
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.lightAccent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    children: [
                      Text(
                        '${record.score}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryNavy,
                        ),
                      ),
                      Text(
                        '/10',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppTheme.textMuted(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.lightAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isApproved ? Icons.check_circle : Icons.pending_actions,
                        color: statusColor,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        isApproved ? 'Disetujui' : 'Pending',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    record.feedback,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textMuted(context),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _playRecording(record),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Putar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryNavy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showDetails(context, record),
                    icon: const Icon(Icons.info_outline_rounded),
                    label: const Text('Detail'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primaryNavy,
                      side: const BorderSide(color: AppTheme.primaryNavy),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleRecording() async {
    if (_audio.isRecording.value) {
      final result = await _audio.stopRecording();
      if (!mounted) return;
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

    // Starting a fresh take discards any unsent previous one.
    await _audio.discardLastRecording();
    final started = await _audio.startRecording(fileNamePrefix: 'setoran');
    if (!started && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.errorMicrophonePermissionDenied)),
      );
    }
  }

  void _submitSetoran() {
    if (!_audio.hasRecording) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.validationRecordingRequired)),
      );
      return;
    }

    final recordedPath = _audio.lastRecordingPath.value;

    // Save the take into history as "pending" — hand off the file so it
    // survives after we reset the recorder below.
    setState(() {
      setoranHistory.insert(
        0,
        SetoranRecord(
          id: DateTime.now().millisecondsSinceEpoch,
          surah: _selectedSurah,
          ayahRange: _selectedAyah,
          date: DateTime.now(),
          score: 0,
          status: 'pending',
          feedback: 'Menunggu analisis AI...',
          audioPath: recordedPath,
        ),
      );
    });
    _audio.releaseRecording();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Setoran Dikirim'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Setoran Anda untuk $_selectedSurah $_selectedAyah telah dikirim.'),
            const SizedBox(height: 16),
            Text(
              // NOTE: no AI backend wired up yet — status stays "pending"
              // until a real analysis endpoint exists.
              'Rekaman tersimpan dan menunggu diperiksa AI.',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.textMuted(context),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _playRecording(SetoranRecord record) async {
    if (record.audioPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rekaman untuk setoran ini tidak tersedia')),
      );
      return;
    }
    final played = await _audio.playFile(record.audioPath!, tag: 'setoran_${record.id}');
    if (!played && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.errorAudioPlaybackFailed)),
      );
    }
  }

  void _showDetails(BuildContext context, SetoranRecord record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${record.surah} ${record.ayahRange}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow(context, 'Tanggal', _formatDate(record.date)),
              _buildDetailRow(context, 'Skor', '${record.score}/10'),
              _buildDetailRow(context, 'Status', record.status.toUpperCase()),
              const SizedBox(height: 12),
              Text(
                'Feedback AI:',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.text(context),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                record.feedback,
                style: TextStyle(
                  color: AppTheme.textMuted(context),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: AppTheme.textMuted(context)),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: AppTheme.text(context),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Hari ini';
    } else if (difference.inDays == 1) {
      return 'Kemarin';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} hari lalu';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

class SetoranRecord {
  final int id;
  final String surah;
  final String ayahRange;
  final DateTime date;
  final double score;
  final String status; // 'pending', 'approved', 'revision'
  final String feedback;
  final String? audioPath; // Local recording file path, if available.

  SetoranRecord({
    required this.id,
    required this.surah,
    required this.ayahRange,
    required this.date,
    required this.score,
    required this.status,
    required this.feedback,
    this.audioPath,
  });
}