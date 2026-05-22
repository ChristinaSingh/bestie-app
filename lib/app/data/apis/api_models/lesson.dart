// ──────────────────────────────────────────────────────────────────────────────
//  lesson_question_models.dart
//  Place in: lib/app/data/apis/api_models/
// ──────────────────────────────────────────────────────────────────────────────

// ─── POST /lesson/start ───────────────────────────────────────────────────────
class StartLessonModel {
  final String? status;
  final String? message;
  final int? lessonId;
  final String? lessonName;
  final String? lessonDescription;
  final String? fileName;
  final int? totalQuestions;
  final int? currentQuestion;

  StartLessonModel({
    this.status,
    this.message,
    this.lessonId,
    this.lessonName,
    this.lessonDescription,
    this.fileName,
    this.totalQuestions,
    this.currentQuestion,
  });

  factory StartLessonModel.fromJson(Map<String, dynamic> j) => StartLessonModel(
    status: j['status']?.toString(),
    message: j['message']?.toString(),
    lessonId: _int(j['lesson_id']),
    lessonName: j['lesson_name']?.toString(),
    lessonDescription: j['lesson_description']?.toString(),
    fileName: j['file_name']?.toString(),
    totalQuestions: _int(j['total_questions']),
    currentQuestion: _int(j['current_question']),
  );
}

// ─── POST /lesson/next ────────────────────────────────────────────────────────
class LessonNextModel {
  final String? status;
  final String? userId;
  final int? lessonId;
  final String? lessonName;
  final String? lessonDescription;
  final String? lessonTopic;
  final int? currentQuestionNumber;
  final String? question;
  final String? positiveAnswer;
  final String? negativeAnswer;
  final bool? hasNext;
  final int? totalQuestions;
  final int? nextQuestionNumber;
  final double? progressPercentage;
  final bool? completed;

  LessonNextModel({
    this.status,
    this.userId,
    this.lessonId,
    this.lessonName,
    this.lessonDescription,
    this.lessonTopic,
    this.currentQuestionNumber,
    this.question,
    this.positiveAnswer,
    this.negativeAnswer,
    this.hasNext,
    this.totalQuestions,
    this.nextQuestionNumber,
    this.progressPercentage,
    this.completed,
  });

  factory LessonNextModel.fromJson(Map<String, dynamic> j) => LessonNextModel(
    status: j['status']?.toString(),
    userId: j['user_id']?.toString(),
    lessonId: _int(j['lesson_id']),
    lessonName: j['lesson_name']?.toString(),
    lessonDescription: j['lesson_description']?.toString(),
    lessonTopic: j['lesson_topic']?.toString(),
    currentQuestionNumber: _int(j['current_question_number']),
    question: j['question']?.toString(),
    positiveAnswer: j['positive_answer']?.toString(),
    negativeAnswer: j['negative_answer']?.toString(),
    hasNext: j['has_next'] == true,
    totalQuestions: _int(j['total_questions']),
    nextQuestionNumber: _int(j['next_question_number']),
    progressPercentage: _double(j['progress_percentage']),
    completed: j['completed'] == true,
  );
}

// ─── POST /lesson/submit-answer ───────────────────────────────────────────────
class SubmitAnswerModel {
  final String? status;
  final String? userId;
  final int? lessonId;
  final int? questionNumber;
  final bool? isCorrect;
  final String? message;

  SubmitAnswerModel({
    this.status,
    this.userId,
    this.lessonId,
    this.questionNumber,
    this.isCorrect,
    this.message,
  });

  factory SubmitAnswerModel.fromJson(Map<String, dynamic> j) =>
      SubmitAnswerModel(
        status: j['status']?.toString(),
        userId: j['user_id']?.toString(),
        lessonId: _int(j['lesson_id']),
        questionNumber: _int(j['question_number']),
        isCorrect: j['is_correct'] == true || j['is_correct'] == 1,
        message: j['message']?.toString(),
      );
}

// ─── POST /lesson/reset ───────────────────────────────────────────────────────
class ResetLessonResponseModel {
  final String? status;
  final String? message;
  final String? userId;

  ResetLessonResponseModel({this.status, this.message, this.userId});

  factory ResetLessonResponseModel.fromJson(Map<String, dynamic> j) =>
      ResetLessonResponseModel(
        status: j['status']?.toString(),
        message: j['message']?.toString(),
        userId: j['user_id']?.toString(),
      );
}

// ─── GET /lesson/progress/{userId} ───────────────────────────────────────────
class LessonProgressModel {
  final String? status;
  final String? userId;
  final String? lastActive;
  final LessonChatStats? chatStats;
  final LessonOverallStats? lessonStats;
  final List<LessonDetailItem> lessonsDetail;

  LessonProgressModel({
    this.status,
    this.userId,
    this.lastActive,
    this.chatStats,
    this.lessonStats,
    this.lessonsDetail = const [],
  });

  factory LessonProgressModel.fromJson(Map<String, dynamic> j) =>
      LessonProgressModel(
        status: j['status']?.toString(),
        userId: j['user_id']?.toString(),
        lastActive: j['last_active']?.toString(),
        chatStats: j['chat_stats'] != null
            ? LessonChatStats.fromJson(
            Map<String, dynamic>.from(j['chat_stats']))
            : null,
        lessonStats: j['lesson_stats'] != null
            ? LessonOverallStats.fromJson(
            Map<String, dynamic>.from(j['lesson_stats']))
            : null,
        lessonsDetail: (j['lessons_detail'] as List? ?? [])
            .map((e) => LessonDetailItem.fromJson(
            Map<String, dynamic>.from(e)))
            .toList(),
      );
}

class LessonChatStats {
  final int totalMessages;
  final int totalCorrections;
  final int wordsLearned;
  final int sentencesImproved;
  final int meaningsLearned;
  final double chatAccuracy;
  final int confidenceScore;
  final String confidenceLabel;

  LessonChatStats({
    this.totalMessages = 0,
    this.totalCorrections = 0,
    this.wordsLearned = 0,
    this.sentencesImproved = 0,
    this.meaningsLearned = 0,
    this.chatAccuracy = 0.0,
    this.confidenceScore = 0,
    this.confidenceLabel = '',
  });

  factory LessonChatStats.fromJson(Map<String, dynamic> j) => LessonChatStats(
    totalMessages: _int(j['total_messages']) ?? 0,
    totalCorrections: _int(j['total_corrections']) ?? 0,
    wordsLearned: _int(j['words_learned']) ?? 0,
    sentencesImproved: _int(j['sentences_improved']) ?? 0,
    meaningsLearned: _int(j['meanings_learned']) ?? 0,
    chatAccuracy: _double(j['chat_accuracy']) ?? 0.0,
    confidenceScore: _int(j['confidence_score']) ?? 0,
    confidenceLabel: j['confidence_label']?.toString() ?? '',
  );
}

class LessonOverallStats {
  final int lessonsStarted;
  final int lessonsCompleted;
  final int questionsAnswered;
  final int correctAnswers;
  final double lessonAccuracy;

  LessonOverallStats({
    this.lessonsStarted = 0,
    this.lessonsCompleted = 0,
    this.questionsAnswered = 0,
    this.correctAnswers = 0,
    this.lessonAccuracy = 0.0,
  });

  factory LessonOverallStats.fromJson(Map<String, dynamic> j) =>
      LessonOverallStats(
        lessonsStarted: _int(j['lessons_started']) ?? 0,
        lessonsCompleted: _int(j['lessons_completed']) ?? 0,
        questionsAnswered: _int(j['questions_answered']) ?? 0,
        correctAnswers: _int(j['correct_answers']) ?? 0,
        lessonAccuracy: _double(j['lesson_accuracy']) ?? 0.0,
      );
}

class LessonDetailItem {
  final int? lessonId;
  final String? lessonName;
  final String? lessonDescription;
  final int? currentIndex;
  final int? totalQuestions;
  final double? completionPercent;
  final bool? completed;
  final int? questionsAnswered;
  final int? correctAnswers;
  final double? accuracyPercent;
  final String? startedAt;
  final String? updatedAt;

  LessonDetailItem({
    this.lessonId,
    this.lessonName,
    this.lessonDescription,
    this.currentIndex,
    this.totalQuestions,
    this.completionPercent,
    this.completed,
    this.questionsAnswered,
    this.correctAnswers,
    this.accuracyPercent,
    this.startedAt,
    this.updatedAt,
  });

  factory LessonDetailItem.fromJson(Map<String, dynamic> j) => LessonDetailItem(
    lessonId: _int(j['lesson_id']),
    lessonName: j['lesson_name']?.toString(),
    lessonDescription: j['lesson_description']?.toString(),
    currentIndex: _int(j['current_index']),
    totalQuestions: _int(j['total_questions']),
    completionPercent: _double(j['completion_percent']),
    completed: j['completed'] == true,
    questionsAnswered: _int(j['questions_answered']),
    correctAnswers: _int(j['correct_answers']),
    accuracyPercent: _double(j['accuracy_percent']),
    startedAt: j['started_at']?.toString(),
    updatedAt: j['updated_at']?.toString(),
  );
}

// ─── Helpers ──────────────────────────────────────────────────────────────────
int? _int(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  return int.tryParse(v.toString());
}

double? _double(dynamic v) {
  if (v == null) return null;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  return double.tryParse(v.toString());
}