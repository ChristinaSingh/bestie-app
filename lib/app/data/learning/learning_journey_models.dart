class LearningContentItem {
  final String newWord;
  final String sentence;
  final String meaning;

  const LearningContentItem({
    required this.newWord,
    required this.sentence,
    required this.meaning,
  });
}

class StoryBeat {
  final String title;
  final String context;

  const StoryBeat({
    required this.title,
    required this.context,
  });
}

enum LearningStageType {
  newWord,
  simpleSentence,
  guidedDialog,
  advancedSentence,
}

extension LearningStageTypeX on LearningStageType {
  int get promptNumber {
    switch (this) {
      case LearningStageType.newWord:
        return 1;
      case LearningStageType.simpleSentence:
        return 2;
      case LearningStageType.guidedDialog:
        return 5;
      case LearningStageType.advancedSentence:
        return 4;
    }
  }

  String get modeName {
    switch (this) {
      case LearningStageType.newWord:
        return 'New Word';
      case LearningStageType.simpleSentence:
        return 'New Sentence';
      case LearningStageType.guidedDialog:
        return 'Dialog';
      case LearningStageType.advancedSentence:
        return 'Flow';
    }
  }

  String get shortLabel {
    switch (this) {
      case LearningStageType.newWord:
        return 'Word';
      case LearningStageType.simpleSentence:
        return 'Sentence';
      case LearningStageType.guidedDialog:
        return 'Dialog';
      case LearningStageType.advancedSentence:
        return 'Advanced';
    }
  }
}

class LearningLevelConfig {
  final int level;
  final String title;
  final String subtitle;
  final LearningStageType stageType;
  final String themeKey;
  final String themeName;
  final List<LearningContentItem> items;
  final List<String> suggestedQuestions;
  final List<StoryBeat> storyBeats;

  const LearningLevelConfig({
    required this.level,
    required this.title,
    required this.subtitle,
    required this.stageType,
    required this.themeKey,
    required this.themeName,
    required this.items,
    required this.suggestedQuestions,
    this.storyBeats = const [],
  });

  int get totalSteps => items.length;
}

class LearningJourneyProgress {
  final bool started;
  final int level;
  final int step;
  final List<String> learnedWords;
  final String lastTheme;
  final DateTime updatedAt;

  const LearningJourneyProgress({
    required this.started,
    required this.level,
    required this.step,
    required this.learnedWords,
    required this.lastTheme,
    required this.updatedAt,
  });

  LearningJourneyProgress copyWith({
    bool? started,
    int? level,
    int? step,
    List<String>? learnedWords,
    String? lastTheme,
    DateTime? updatedAt,
  }) {
    return LearningJourneyProgress(
      started: started ?? this.started,
      level: level ?? this.level,
      step: step ?? this.step,
      learnedWords: learnedWords ?? this.learnedWords,
      lastTheme: lastTheme ?? this.lastTheme,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory LearningJourneyProgress.initial() {
    return LearningJourneyProgress(
      started: false,
      level: 1,
      step: 0,
      learnedWords: const <String>[],
      lastTheme: 'first_meeting',
      updatedAt: DateTime.now(),
    );
  }

  factory LearningJourneyProgress.fromJson(Map<String, dynamic> json) {
    return LearningJourneyProgress(
      started: json['started'] == true,
      level: (json['level'] as num?)?.toInt() ?? 1,
      step: (json['step'] as num?)?.toInt() ?? 0,
      learnedWords:
          (json['learned_words'] as List?)?.map((e) => e.toString()).toList() ??
              const <String>[],
      lastTheme: json['last_theme']?.toString() ?? 'first_meeting',
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'started': started,
      'level': level,
      'step': step,
      'learned_words': learnedWords,
      'last_theme': lastTheme,
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
