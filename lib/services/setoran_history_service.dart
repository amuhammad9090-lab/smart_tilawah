// lib/services/setoran_history_service.dart
//
// Nyimpen hasil "Periksa" dari AudioPracticePanel (di semua pelajaran
// Tahsin/Naghom) biar gak numpang lewat doang di dialog terus ilang.
// Sekarang jadi riwayat beneran + bahan buat kartu "Progres Belajar".
//
// NOTE: penyimpanan masih in-memory (RxList), hilang kalau app di-kill.
// Kalau backend/DB lokal udah siap, tinggal ganti isi method di bawah
// buat baca/tulis dari sumber persisten — kontrak publiknya gak perlu
// berubah.

import 'package:get/get.dart';
import '../models/setoran_model.dart';

class SetoranHistoryService extends GetxService {
  static SetoranHistoryService get to => Get.find();

  final RxList<SetoranBacaan> _history = <SetoranBacaan>[].obs;
  int _nextId = 1;

  /// Terbaru duluan.
  List<SetoranBacaan> get history => _history.toList();

  bool get hasHistory => _history.isNotEmpty;

  int get totalSetoran => _history.length;

  void addResult({
    required String practiceLabel,
    required String recordingPath,
    required AIFeedback feedback,
  }) {
    _history.insert(
      0,
      SetoranBacaan(
        id: _nextId++,
        userId: 'local',
        ayahRange: practiceLabel,
        recordingUrl: recordingPath,
        createdAt: DateTime.now(),
        aiFeedback: feedback,
        aiScore: feedback.overallScore,
        statusApproval: 'pending',
      ),
    );
  }

  double get averageScore {
    final scored = _history.where((e) => e.aiScore != null).toList();
    if (scored.isEmpty) return 0;
    final total = scored.fold<double>(0, (sum, e) => sum + (e.aiScore ?? 0));
    return total / scored.length;
  }

  /// Label yang rata-rata skornya udah >= 8 dianggap "dikuasai" — dipakai
  /// buat statistik "X huruf dikuasai" di kartu Progres Belajar.
  int get masteredCount {
    final byLabel = <String, List<double>>{};
    for (final e in _history) {
      if (e.aiScore == null) continue;
      byLabel.putIfAbsent(e.ayahRange, () => []).add(e.aiScore!);
    }
    var count = 0;
    for (final scores in byLabel.values) {
      final avg = scores.reduce((a, b) => a + b) / scores.length;
      if (avg >= 8) count++;
    }
    return count;
  }

  /// Ngerangkum kesalahan yang paling sering muncul lintas semua setoran,
  /// buat insight "huruf/tajwid yang sering meleset" di halaman riwayat.
  List<MapEntry<String, int>> get topMistakes {
    final counter = <String, int>{};
    for (final entry in _history) {
      for (final err in entry.aiFeedback?.errors ?? const <ErrorDetail>[]) {
        final key = '${err.word} — ${err.errorType}';
        counter[key] = (counter[key] ?? 0) + 1;
      }
    }
    final sorted = counter.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(5).toList();
  }
}
