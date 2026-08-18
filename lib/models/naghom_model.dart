// Model untuk Naghom Quran

class NaghomModule {
  final int id;
  final String title;
  final String subtitle;
  final String description;
  final List<Maqom> maqoms;
  final double progress;
  final bool isCompleted;

  NaghomModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.maqoms,
    required this.progress,
    required this.isCompleted,
  });
}

class Maqom {
  final int id;
  final String name; 
  final String audioUrl;
  final String description;
  final String characteristics;
  final List<String> commonSurahs;
  final bool isCompleted;
  final double userScore;

  Maqom({
    required this.id,
    required this.name,
    required this.audioUrl,
    required this.description,
    required this.characteristics,
    required this.commonSurahs,
    required this.isCompleted,
    required this.userScore,
  });
}