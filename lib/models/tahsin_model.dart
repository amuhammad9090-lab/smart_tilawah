// Model untuk Tahsin Learning Modules

class TahsinModule {
  final int id;
  final String title;
  final String subtitle;
  final String description;
  final List<TahsinLesson> lessons;
  final double progress;
  final bool isCompleted;

  TahsinModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.lessons,
    required this.progress,
    required this.isCompleted,
  });
}

class TahsinLesson {
  final int id;
  final String title;
  final String content;
  final String audioUrl;
  final bool isCompleted;
  final double userScore;

  TahsinLesson({
    required this.id,
    required this.title,
    required this.content,
    required this.audioUrl,
    required this.isCompleted,
    required this.userScore,
  });
}

class HijaiahLetter {
  final int id;
  final String letter;
  final String name;
  final String audioUrl;
  final String imageUrl;
  final String description;

  HijaiahLetter({
    required this.id,
    required this.letter,
    required this.name,
    required this.audioUrl,
    required this.imageUrl,
    required this.description,
  });
}

class TandaBaca {
  final int id;
  final String name;
  final String symbol;
  final String audioUrl;
  final String description;
  final String example;

  TandaBaca({
    required this.id,
    required this.name,
    required this.symbol,
    required this.audioUrl,
    required this.description,
    required this.example,
  });
}

class MakharijHuruf {
  final int id;
  final String name;
  final List<String> hurufBelonging;
  final String audioUrl;
  final String description;
  final String imageUrl;

  MakharijHuruf({
    required this.id,
    required this.name,
    required this.hurufBelonging,
    required this.audioUrl,
    required this.description,
    required this.imageUrl,
  });
}

class TajwidRule {
  final int id;
  final String name;
  final String description;
  final String audioUrl;
  final String example;
  final String explanation;

  TajwidRule({
    required this.id,
    required this.name,
    required this.description,
    required this.audioUrl,
    required this.example,
    required this.explanation,
  });
}

class GharibLetter {
  final int id;
  final String name;
  final String audioUrl;
  final String description;
  final String example;
  final String explanation;

  GharibLetter({
    required this.id,
    required this.name,
    required this.audioUrl,
    required this.description,
    required this.example,
    required this.explanation,
  });
}