// Model untuk Setoran Bacaan Tahsin dengan AI

class SetoranBacaan {
  final int id;
  final String userId;
  final String ayahRange; // Contoh: "1:1-5" (Surah 1, ayat 1-5)
  final String recordingUrl;
  final DateTime createdAt;
  final AIFeedback? aiFeedback;
  final double? aiScore;
  final String? statusApproval; // 'pending', 'approved', 'revision'
  final String? ustadzFeedback;

  SetoranBacaan({
    required this.id,
    required this.userId,
    required this.ayahRange,
    required this.recordingUrl,
    required this.createdAt,
    this.aiFeedback,
    this.aiScore,
    this.statusApproval,
    this.ustadzFeedback,
  });
}

class AIFeedback {
  final double pronunciationScore; // Nilai pelafalan
  final double tajwidScore; // Nilai tajwid
  final double intonationScore; // Nilai intonasi
  final double overallScore; // Nilai keseluruhan
  final List<String> suggestions; // Saran perbaikan
  final List<ErrorDetail> errors; // Detail kesalahan

  const AIFeedback({
    required this.pronunciationScore,
    required this.tajwidScore,
    required this.intonationScore,
    required this.overallScore,
    required this.suggestions,
    required this.errors,
  });
}

class ErrorDetail {
  final int wordIndex;
  final String word;
  final String errorType;
  final String suggestion;

  const ErrorDetail({
    required this.wordIndex,
    required this.word,
    required this.errorType,
    required this.suggestion,
  });
}

class UserSetoranHistory {
  final String userId;
  final List<SetoranBacaan> setorans;
  final double averageScore;
  final int totalSetorans;
  final int approvedSetorans;

  UserSetoranHistory({
    required this.userId,
    required this.setorans,
    required this.averageScore,
    required this.totalSetorans,
    required this.approvedSetorans,
  });
}