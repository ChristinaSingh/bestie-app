class RegistrationQuizResultModel {
  final String? status;
  final String? message;
  final RegistrationQuizResultData? result;

  const RegistrationQuizResultModel({
    this.status,
    this.message,
    this.result,
  });

  factory RegistrationQuizResultModel.fromJson(Map<String, dynamic> json) {
    return RegistrationQuizResultModel(
      status: json['status']?.toString(),
      message: json['message']?.toString(),
      result: json['result'] is Map<String, dynamic>
          ? RegistrationQuizResultData.fromJson(
              Map<String, dynamic>.from(json['result'] as Map),
            )
          : null,
    );
  }
}

class RegistrationQuizResultData {
  final String quizCompletionDate;
  final Map<String, RegistrationResponseItem> responses;
  final RegistrationAnalysis? analysis;
  final RegistrationLearningProfile? learningProfile;
  final List<String> strengths;
  final List<String> areasToImprove;

  const RegistrationQuizResultData({
    required this.quizCompletionDate,
    required this.responses,
    this.analysis,
    this.learningProfile,
    this.strengths = const <String>[],
    this.areasToImprove = const <String>[],
  });

  factory RegistrationQuizResultData.fromJson(Map<String, dynamic> json) {
    final rawResponses = json['responses'] is Map<String, dynamic>
        ? Map<String, dynamic>.from(json['responses'] as Map)
        : <String, dynamic>{};

    final parsedResponses = <String, RegistrationResponseItem>{};
    rawResponses.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        parsedResponses[key] =
            RegistrationResponseItem.fromJson(Map<String, dynamic>.from(value));
      }
    });

    return RegistrationQuizResultData(
      quizCompletionDate:
          (json['quiz_completion_date'] ?? 'Not recorded').toString(),
      responses: parsedResponses,
      analysis: json['analysis'] is Map<String, dynamic>
          ? RegistrationAnalysis.fromJson(
              Map<String, dynamic>.from(json['analysis'] as Map),
            )
          : null,
      learningProfile: json['learning_profile'] is Map<String, dynamic>
          ? RegistrationLearningProfile.fromJson(
              Map<String, dynamic>.from(json['learning_profile'] as Map),
            )
          : null,
      strengths: json['strengths'] is List
          ? List<String>.from((json['strengths'] as List).map((e) => '$e'))
          : <String>[],
      areasToImprove: json['areas_to_improve'] is List
          ? List<String>.from(
              (json['areas_to_improve'] as List).map((e) => '$e'),
            )
          : <String>[],
    );
  }
}

class RegistrationResponseItem {
  final String question;
  final String description;
  final String? emoji;
  final String? option;
  final String? text;
  final num? value;
  final String? display;
  final List<String> words;
  final int? count;

  const RegistrationResponseItem({
    required this.question,
    required this.description,
    this.emoji,
    this.option,
    this.text,
    this.value,
    this.display,
    this.words = const <String>[],
    this.count,
  });

  factory RegistrationResponseItem.fromJson(Map<String, dynamic> json) {
    return RegistrationResponseItem(
      question: (json['question'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      emoji: json['emoji']?.toString(),
      option: json['option']?.toString(),
      text: json['text']?.toString(),
      value: json['value'] as num?,
      display: json['display']?.toString(),
      words: json['words'] is List
          ? List<String>.from((json['words'] as List).map((e) => '$e'))
          : <String>[],
      count: json['count'] as int?,
    );
  }

  String get answerDisplay {
    if (words.isNotEmpty) {
      return words.join(', ');
    }
    if ((display ?? '').trim().isNotEmpty && display != 'Not set') {
      return display!.trim();
    }

    final fallback = [
      text,
      option,
      emoji,
      value?.toString(),
    ].firstWhere(
      (item) => (item ?? '').trim().isNotEmpty,
      orElse: () => null,
    );

    return (fallback ?? '-').toString();
  }
}

class RegistrationAnalysis {
  final num confidenceScore;
  final num consistencyScore;
  final num vocabularyScore;
  final num motivationScore;
  final num overallScore;
  final String level;
  final String summary;

  const RegistrationAnalysis({
    required this.confidenceScore,
    required this.consistencyScore,
    required this.vocabularyScore,
    required this.motivationScore,
    required this.overallScore,
    required this.level,
    required this.summary,
  });

  factory RegistrationAnalysis.fromJson(Map<String, dynamic> json) {
    return RegistrationAnalysis(
      confidenceScore: (json['confidence_score'] as num?) ?? 0,
      consistencyScore: (json['consistency_score'] as num?) ?? 0,
      vocabularyScore: (json['vocabulary_score'] as num?) ?? 0,
      motivationScore: (json['motivation_score'] as num?) ?? 0,
      overallScore: (json['overall_score'] as num?) ?? 0,
      level: (json['level'] ?? 'Beginner').toString(),
      summary: (json['summary'] ?? '').toString(),
    );
  }
}

class RegistrationLearningProfile {
  final int totalVocabulary;
  final int nouns;
  final int verbs;
  final int dailyPracticeGoal;
  final String commitmentLevel;
  final String primaryMotivation;
  final String preferredStyle;
  final String selfAssessedLevel;
  final String challenges;

  const RegistrationLearningProfile({
    required this.totalVocabulary,
    required this.nouns,
    required this.verbs,
    required this.dailyPracticeGoal,
    required this.commitmentLevel,
    required this.primaryMotivation,
    required this.preferredStyle,
    required this.selfAssessedLevel,
    required this.challenges,
  });

  factory RegistrationLearningProfile.fromJson(Map<String, dynamic> json) {
    final rawBreakdown = json['vocabulary_breakdown'] is Map<String, dynamic>
        ? Map<String, dynamic>.from(json['vocabulary_breakdown'] as Map)
        : <String, dynamic>{};

    return RegistrationLearningProfile(
      totalVocabulary: (json['total_vocabulary'] as num?)?.toInt() ?? 0,
      nouns: (rawBreakdown['nouns'] as num?)?.toInt() ?? 0,
      verbs: (rawBreakdown['verbs'] as num?)?.toInt() ?? 0,
      dailyPracticeGoal: (json['daily_practice_goal'] as num?)?.toInt() ?? 0,
      commitmentLevel: (json['commitment_level'] ?? '').toString(),
      primaryMotivation: (json['primary_motivation'] ?? '').toString(),
      preferredStyle: (json['preferred_style'] ?? '').toString(),
      selfAssessedLevel: (json['self_assessed_level'] ?? '').toString(),
      challenges: (json['challenges'] ?? '').toString(),
    );
  }
}
