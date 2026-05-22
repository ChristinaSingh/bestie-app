// ──────────────────────────────────────────────────────────────────────────────
//  track_progress_screen_controller.dart
//  Place in: lib/app/modules/track_progress_screen/controllers/
// ──────────────────────────────────────────────────────────────────────────────

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  Models
// ─────────────────────────────────────────────────────────────────────────────

class OverallProgress {
  final int totalQuestionsAnswered;
  final int totalCorrectAnswers;
  final double overallAccuracy;
  final int confidenceScore;
  final String confidenceLabel;
  final String lastActive;

  OverallProgress({
    required this.totalQuestionsAnswered,
    required this.totalCorrectAnswers,
    required this.overallAccuracy,
    required this.confidenceScore,
    required this.confidenceLabel,
    required this.lastActive,
  });

  factory OverallProgress.fromJson(Map<String, dynamic> j) => OverallProgress(
    totalQuestionsAnswered: (j['total_questions_answered'] as num?)?.toInt() ?? 0,
    totalCorrectAnswers: (j['total_correct_answers'] as num?)?.toInt() ?? 0,
    overallAccuracy: (j['overall_accuracy'] as num?)?.toDouble() ?? 0.0,
    confidenceScore: (j['confidence_score'] as num?)?.toInt() ?? 0,
    confidenceLabel: j['confidence_label'] ?? '',
    lastActive: j['last_active'] ?? '',
  );
}

class ChatStats {
  final int totalMessages;
  final int totalCorrections;
  final int wordsLearned;
  final int sentencesImproved;
  final int meaningsLearned;
  final int dialogsCompleted;
  final double chatAccuracy;
  final int confidenceScore;
  final String confidenceLabel;

  ChatStats({
    required this.totalMessages,
    required this.totalCorrections,
    required this.wordsLearned,
    required this.sentencesImproved,
    required this.meaningsLearned,
    required this.dialogsCompleted,
    required this.chatAccuracy,
    required this.confidenceScore,
    required this.confidenceLabel,
  });

  factory ChatStats.fromJson(Map<String, dynamic> j) => ChatStats(
    totalMessages: (j['total_messages'] as num?)?.toInt() ?? 0,
    totalCorrections: (j['total_corrections'] as num?)?.toInt() ?? 0,
    wordsLearned: (j['words_learned'] as num?)?.toInt() ?? 0,
    sentencesImproved: (j['sentences_improved'] as num?)?.toInt() ?? 0,
    meaningsLearned: (j['meanings_learned'] as num?)?.toInt() ?? 0,
    dialogsCompleted: (j['dialogs_completed'] as num?)?.toInt() ?? 0,
    chatAccuracy:
    (j['chat_accuracy'] ?? j['accuracy_rate'] as num?)?.toDouble() ?? 100.0,
    confidenceScore: (j['confidence_score'] as num?)?.toInt() ?? 0,
    confidenceLabel: j['confidence_label'] ?? '',
  );
}

class AssessmentStats {
  final String assessedLevel;
  final double grammarScore;
  final double vocabularyScore;
  final double fluencyScore;
  final double overallScore;
  final String assessedAt;

  AssessmentStats({
    required this.assessedLevel,
    required this.grammarScore,
    required this.vocabularyScore,
    required this.fluencyScore,
    required this.overallScore,
    required this.assessedAt,
  });

  factory AssessmentStats.fromJson(Map<String, dynamic> j) => AssessmentStats(
    assessedLevel: j['assessed_level'] ?? 'beginner',
    grammarScore: (j['grammar_score'] as num?)?.toDouble() ?? 0.0,
    vocabularyScore: (j['vocabulary_score'] as num?)?.toDouble() ?? 0.0,
    fluencyScore: (j['fluency_score'] as num?)?.toDouble() ?? 0.0,
    overallScore: (j['overall_score'] as num?)?.toDouble() ?? 0.0,
    assessedAt: j['assessed_at'] ?? '',
  );
}

class LessonDetail {
  final dynamic lessonId;
  final String? lessonTitle;
  final String source;
  final int currentIndex;
  final int totalQuestions;
  final double completionPercent;
  final bool completed;
  final int questionsAnswered;
  final int correctAnswers;
  final double accuracyPercent;
  final String startedAt;
  final String updatedAt;
  final String? lastQuestion;

  LessonDetail({
    required this.lessonId,
    this.lessonTitle,
    required this.source,
    required this.currentIndex,
    required this.totalQuestions,
    required this.completionPercent,
    required this.completed,
    required this.questionsAnswered,
    required this.correctAnswers,
    required this.accuracyPercent,
    required this.startedAt,
    required this.updatedAt,
    this.lastQuestion,
  });

  factory LessonDetail.fromJson(Map<String, dynamic> j) => LessonDetail(
    lessonId: j['lesson_id'],
    lessonTitle: j['lesson_title'],
    source: j['source'] ?? '',
    currentIndex: (j['current_index'] as num?)?.toInt() ?? 0,
    totalQuestions:
    (j['total_questions'] ?? j['questions_seen'] as num?)?.toInt() ?? 0,
    completionPercent: (j['completion_percent'] as num?)?.toDouble() ?? 0.0,
    completed: j['completed'] ?? false,
    questionsAnswered: (j['questions_answered'] as num?)?.toInt() ?? 0,
    correctAnswers: (j['correct_answers'] as num?)?.toInt() ?? 0,
    accuracyPercent: (j['accuracy_percent'] as num?)?.toDouble() ?? 0.0,
    startedAt: j['started_at']?.toString() ?? '',
    updatedAt: j['updated_at']?.toString() ?? '',
    lastQuestion: j['last_question'],
  );

  String get displayTitle {
    if (lessonTitle != null && lessonTitle!.isNotEmpty) return lessonTitle!;
    return 'Lesson $lessonId';
  }

  String get sourceLabel {
    switch (source) {
      case 'excel_lesson': return 'Excel Lesson';
      case 'app_lesson': return 'App Lesson';
      case 'ai_quiz': return 'AI Quiz';
      default: return source;
    }
  }
}

class QuizStats {
  final int questionsAnswered;
  final int correctAnswers;
  final double accuracyPercent;
  final int lessonsAttempted;
  final List<LessonDetail> lessonsDetail;

  QuizStats({
    required this.questionsAnswered,
    required this.correctAnswers,
    required this.accuracyPercent,
    required this.lessonsAttempted,
    required this.lessonsDetail,
  });

  factory QuizStats.fromJson(Map<String, dynamic> j) => QuizStats(
    questionsAnswered: (j['questions_answered'] as num?)?.toInt() ?? 0,
    correctAnswers: (j['correct_answers'] as num?)?.toInt() ?? 0,
    accuracyPercent: (j['accuracy_percent'] as num?)?.toDouble() ?? 0.0,
    lessonsAttempted: (j['lessons_attempted'] as num?)?.toInt() ?? 0,
    lessonsDetail: (j['lessons_detail'] as List? ?? [])
        .map((e) => LessonDetail.fromJson(Map<String, dynamic>.from(e)))
        .toList(),
  );
}

class LessonOverallStats {
  final int lessonsStarted;
  final int lessonsCompleted;
  final int questionsAnswered;
  final int correctAnswers;
  final double lessonAccuracy;

  LessonOverallStats({
    required this.lessonsStarted,
    required this.lessonsCompleted,
    required this.questionsAnswered,
    required this.correctAnswers,
    required this.lessonAccuracy,
  });

  factory LessonOverallStats.fromJson(Map<String, dynamic> j) => LessonOverallStats(
    lessonsStarted: (j['lessons_started'] as num?)?.toInt() ?? 0,
    lessonsCompleted: (j['lessons_completed'] as num?)?.toInt() ?? 0,
    questionsAnswered: (j['questions_answered'] as num?)?.toInt() ?? 0,
    correctAnswers: (j['correct_answers'] as num?)?.toInt() ?? 0,
    lessonAccuracy: (j['lesson_accuracy'] as num?)?.toDouble() ?? 0.0,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
//  Controller
// ─────────────────────────────────────────────────────────────────────────────

class TrackProgressScreenController extends GetxController {
  final count = 0.obs;

  // ── Loading flags ─────────────────────────────────────────────────────────
  final RxBool isLoadingOverall = false.obs;
  final RxBool isLoadingChat = false.obs;
  final RxBool isLoadingLesson = false.obs;

  // ── Tab index: 0=Overall 1=Chat 2=Lessons ─────────────────────────────────
  final RxInt activeTab = 0.obs;

  // ── Data ──────────────────────────────────────────────────────────────────
  final Rx<OverallProgress?> overallProgress = Rx(null);
  final Rx<ChatStats?> chatStats = Rx(null);
  final Rx<AssessmentStats?> assessmentStats = Rx(null);
  final Rx<QuizStats?> quizStats = Rx(null);
  final Rx<LessonOverallStats?> lessonOverallStats = Rx(null);
  final RxList<LessonDetail> excelLessons = <LessonDetail>[].obs;
  final RxList<LessonDetail> appLessons = <LessonDetail>[].obs;
  final RxList<LessonDetail> lessonDetails = <LessonDetail>[].obs;

  String userId = '';

  static const String _baseUrl = 'https://api.bestie.study';

  // ─────────────────────────────────────────────────────────────────────────
  @override
  Future<void> onInit() async {
    super.onInit();
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString(ApiKeyConstants.userId) ?? '';
    if (userId.isEmpty) {
      userId = 'd9052a7e-5bcd-4f56-95b2-204935723152'; // fallback for dev
    }
    await fetchAll();
  }

  Future<void> fetchAll() async {
    await Future.wait([
      fetchOverallProgress(),
      fetchChatProgress(),
      fetchLessonProgress(),
    ]);
  }

  // ── API 1: Overall progress ───────────────────────────────────────────────
  Future<void> fetchOverallProgress() async {
    isLoadingOverall.value = true;
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/besties/progress/$userId'),
      );
      if (res.statusCode == 200) {
        final data = json.decode(res.body)['result'] as Map<String, dynamic>;

        overallProgress.value =
            OverallProgress.fromJson(data['overall'] as Map<String, dynamic>);

        if (data['chat_stats'] != null) {
          chatStats.value = ChatStats.fromJson(
              Map<String, dynamic>.from(data['chat_stats']));
        }
        if (data['latest_assessment'] != null) {
          assessmentStats.value = AssessmentStats.fromJson(
              Map<String, dynamic>.from(data['latest_assessment']));
        }
        if (data['quiz_stats'] != null) {
          quizStats.value = QuizStats.fromJson(
              Map<String, dynamic>.from(data['quiz_stats']));
        }
        if (data['excel_lessons'] != null) {
          final el = data['excel_lessons'] as Map<String, dynamic>;
          excelLessons.assignAll((el['lessons_detail'] as List? ?? [])
              .map((e) =>
              LessonDetail.fromJson(Map<String, dynamic>.from(e)))
              .toList());
        }
        if (data['app_lessons'] != null) {
          final al = data['app_lessons'] as Map<String, dynamic>;
          appLessons.assignAll((al['lessons_detail'] as List? ?? [])
              .map((e) =>
              LessonDetail.fromJson(Map<String, dynamic>.from(e)))
              .toList());
        }
      }
    } catch (e) {
      debugPrint('fetchOverallProgress error: $e');
    } finally {
      isLoadingOverall.value = false;
    }
  }

  // ── API 2: Chat/AI progress ───────────────────────────────────────────────
  Future<void> fetchChatProgress() async {
    isLoadingChat.value = true;
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/besties/chat/progress/$userId'),
      );
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        if (data['progress'] != null) {
          chatStats.value = ChatStats.fromJson(
              Map<String, dynamic>.from(data['progress']));
        }
        if (data['latest_assessment'] != null) {
          assessmentStats.value = AssessmentStats.fromJson(
              Map<String, dynamic>.from(data['latest_assessment']));
        }
      }
    } catch (e) {
      debugPrint('fetchChatProgress error: $e');
    } finally {
      isLoadingChat.value = false;
    }
  }

  // ── API 3: Lesson progress ────────────────────────────────────────────────
  Future<void> fetchLessonProgress() async {
    isLoadingLesson.value = true;
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/besties/lesson/progress/$userId'),
      );
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as Map<String, dynamic>;
        if (data['lesson_stats'] != null) {
          lessonOverallStats.value = LessonOverallStats.fromJson(
              Map<String, dynamic>.from(data['lesson_stats']));
        }
        if (data['lessons_detail'] != null) {
          lessonDetails.assignAll((data['lessons_detail'] as List)
              .map((e) =>
              LessonDetail.fromJson(Map<String, dynamic>.from(e)))
              .toList());
        }
        if (data['chat_stats'] != null && chatStats.value == null) {
          chatStats.value = ChatStats.fromJson(
              Map<String, dynamic>.from(data['chat_stats']));
        }
      }
    } catch (e) {
      debugPrint('fetchLessonProgress error: $e');
    } finally {
      isLoadingLesson.value = false;
    }
  }

  void setTab(int t) => activeTab.value = t;
  void increment() => count.value++;

  bool get isLoading =>
      isLoadingOverall.value ||
          isLoadingChat.value ||
          isLoadingLesson.value;
}

void debugPrint(String msg) => print(msg);