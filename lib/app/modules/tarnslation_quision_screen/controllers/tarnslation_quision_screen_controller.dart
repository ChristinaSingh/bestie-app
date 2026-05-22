// ──────────────────────────────────────────────────────────────────────────────
//  tarnslation_quision_screen_controller.dart
//  lib/app/modules/tarnslation_quision_screen/controllers/
// ──────────────────────────────────────────────────────────────────────────────

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_recognition_error.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_models/lesson.dart';

const _base = 'https://api.bestie.study/besties/lesson';

// ── Drag-match item model ─────────────────────────────────────────────────────
class DragMatchItem {
  final String id;
  final String questionText;
  final String correctAnswer;
  String? userDroppedAnswer; // what user dragged here
  bool? isCorrect; // null = not checked, true/false after submit

  DragMatchItem({
    required this.id,
    required this.questionText,
    required this.correctAnswer,
    this.userDroppedAnswer,
    this.isCorrect,
  });
}

// ── Speech recognition word with error tracking ──────────────────────────────
class RecognizedWord {
  final String word;
  final bool isError;

  RecognizedWord({required this.word, required this.isError});
}

// ── Quiz mode enum ───────────────────────────────────────────────────────────
enum QuizMode { dragMatch, speechRecord }

class TarnslationQuisionScreenController extends GetxController {
  // ── Loading states ──────────────────────────────────────────────────────
  final showLoading = false.obs;
  final isSubmitting = false.obs;
  final count = 0.obs;

  // ── Quiz mode ──────────────────────────────────────────────────────────
  final currentMode = QuizMode.speechRecord.obs;

  // ── API models ──────────────────────────────────────────────────────────
  StartLessonModel? startLessonModel;
  LessonNextModel? currentLesson;
  SubmitAnswerModel? submitAnswerModel;
  ResetLessonResponseModel? resetModel;
  LessonProgressModel? progressModel;

  // ── Drag & Drop state ─────────────────────────────────────────────────
  final dragMatchItems = <DragMatchItem>[].obs;
  final availableAnswers = <String>[].obs;
  final matchChecked = false.obs;

  // ── Speech-to-Text state ──────────────────────────────────────────────
  late stt.SpeechToText _speech;
  final isListening = false.obs;
  final speechAvailable = false.obs;
  final recognizedText = ''.obs;
  final recognizedWords = <RecognizedWord>[].obs;
  final speechChecked = false.obs;
  final speechIsCorrect = false.obs;
  final attemptCount = 0.obs;
  final maxAttempts = 3;

  // The target sentence user must speak
  String get targetSentence => currentLesson?.positiveAnswer ?? '';

  // ── Session data ────────────────────────────────────────────────────────
  String userId = '';
  String lessonId = '';
  SharedPreferences? _prefs;

  static const String _lastLessonIdKey = 'last_lesson_id';
  static const String _lastLessonRouteKey = 'last_lesson_route';
  static const String _lastLessonQuestionKey = 'last_lesson_question';
  static const String _lastLessonUpdatedKey = 'last_lesson_updated_at';

  // ── Lesson meta ────────────────────────────────────────────────────────
  String get lessonName =>
      currentLesson?.lessonName ?? startLessonModel?.lessonName ?? '';
  String get lessonDescription =>
      currentLesson?.lessonDescription ??
          startLessonModel?.lessonDescription ??
          '';
  int get totalQuestions =>
      currentLesson?.totalQuestions ?? startLessonModel?.totalQuestions ?? 1;
  int get currentQNum => currentLesson?.currentQuestionNumber ?? 1;
  double get progressPercent => currentLesson?.progressPercentage ?? 0.0;
  bool get hasNext => currentLesson?.hasNext ?? false;
  bool get isCompleted => currentLesson?.completed ?? false;

  // ─────────────────────────────────────────────────────────────────────────
  @override
  Future<void> onInit() async {
    super.onInit();
    _speech = stt.SpeechToText();
    _prefs = await SharedPreferences.getInstance();
    userId = _prefs?.getString(ApiKeyConstants.userId) ?? '';
    lessonId = Get.arguments?['lessonId']?.toString() ?? '1';

    await _initSpeech();
    await startLesson();
  }

  @override
  void onClose() {
    if (_speech.isListening) {
      _speech.stop();
    }
    super.onClose();
  }

  // ─── Speech initialization ────────────────────────────────────────────
  Future<void> _initSpeech() async {
    try {
      final available = await _speech.initialize(
        onStatus: _onSpeechStatus,
        onError: _onSpeechError,
        debugLogging: kDebugMode,
      );
      speechAvailable.value = available;
      if (!available && kDebugMode) {
        print('Speech recognition not available on this device');
      }
    } catch (e) {
      if (kDebugMode) print('Speech init error: $e');
      speechAvailable.value = false;
    }
  }

  void _onSpeechStatus(String status) {
    if (kDebugMode) print('Speech status: $status');
    if (status == 'notListening' || status == 'done') {
      isListening.value = false;
      // Auto-check after speech ends if we have text
      if (recognizedText.value.isNotEmpty && !speechChecked.value) {
        checkSpeechAnswer();
      }
    }
  }

  void _onSpeechError(SpeechRecognitionError error) {
    if (kDebugMode) print('Speech error: ${error.errorMsg}');
    isListening.value = false;
    if (error.errorMsg == 'error_no_match') {
      CommonWidgets.showMyToastMessage(
          'Could not understand. Please speak clearly and try again.');
    }
  }

  // ─── Start / Stop recording ───────────────────────────────────────────
  Future<void> toggleListening() async {
    if (!speechAvailable.value) {
      CommonWidgets.showMyToastMessage(
          'Speech recognition is not available on this device.');
      return;
    }

    if (isListening.value) {
      await _speech.stop();
      isListening.value = false;
    } else {
      // Reset for new attempt
      recognizedText.value = '';
      recognizedWords.clear();
      speechChecked.value = false;

      isListening.value = true;
      await _speech.listen(
        onResult: _onSpeechResult,
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        localeId: _getSpeechLocale(),
        cancelOnError: false,
        listenMode: stt.ListenMode.dictation,
      );
    }
    increment();
  }

  String _getSpeechLocale() {
    // Detect language from lesson topic or default
    final topic = currentLesson?.lessonTopic?.toLowerCase() ?? '';
    if (topic.contains('russian') || topic.contains('русский')) return 'ru_RU';
    if (topic.contains('german') || topic.contains('deutsch')) return 'de_DE';
    if (topic.contains('french') || topic.contains('français')) return 'fr_FR';
    if (topic.contains('spanish') || topic.contains('español')) return 'es_ES';
    return 'en_US'; // default English
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    recognizedText.value = result.recognizedWords;
    increment();
  }

  // ─── Check speech answer against target ───────────────────────────────
  void checkSpeechAnswer() {
    if (recognizedText.value.trim().isEmpty) return;

    speechChecked.value = true;
    attemptCount.value++;

    final targetWords = _normalizeForComparison(targetSentence).split(' ');
    final spokenWords =
    _normalizeForComparison(recognizedText.value).split(' ');

    recognizedWords.clear();

    // Compare word by word
    bool allCorrect = true;
    for (int i = 0; i < spokenWords.length; i++) {
      final spokenWord = spokenWords[i];
      if (spokenWord.isEmpty) continue;

      bool found = false;
      for (final targetWord in targetWords) {
        if (_wordsMatch(spokenWord, targetWord)) {
          found = true;
          break;
        }
      }

      if (!found) allCorrect = false;
      recognizedWords.add(RecognizedWord(
        word: _getOriginalWord(recognizedText.value, i),
        isError: !found,
      ));
    }

    // Check if all target words were spoken
    for (final targetWord in targetWords) {
      if (targetWord.isEmpty) continue;
      bool found = false;
      for (final spokenWord in spokenWords) {
        if (_wordsMatch(spokenWord, targetWord)) {
          found = true;
          break;
        }
      }
      if (!found) allCorrect = false;
    }

    speechIsCorrect.value = allCorrect;

    if (allCorrect) {
      CommonWidgets.showMyToastMessage('🎉 Perfect pronunciation!');
    } else {
      if (attemptCount.value < maxAttempts) {
        CommonWidgets.showMyToastMessage(
            'Almost! Errors marked in red. Try again. '
                '(${attemptCount.value}/$maxAttempts)');
      } else {
        CommonWidgets.showMyToastMessage(
            'Good effort! Let\'s see the correct answer and move on.');
      }
    }
    increment();
  }

  String _normalizeForComparison(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  bool _wordsMatch(String a, String b) {
    if (a == b) return true;
    // Fuzzy: allow 1 char difference for words > 3 chars
    if (a.length > 3 && b.length > 3) {
      final dist = _levenshteinDistance(a, b);
      return dist <= 1;
    }
    return false;
  }

  int _levenshteinDistance(String a, String b) {
    final la = a.length, lb = b.length;
    final d = List.generate(la + 1, (_) => List.filled(lb + 1, 0));
    for (int i = 0; i <= la; i++) d[i][0] = i;
    for (int j = 0; j <= lb; j++) d[0][j] = j;
    for (int i = 1; i <= la; i++) {
      for (int j = 1; j <= lb; j++) {
        final cost = a[i - 1] == b[j - 1] ? 0 : 1;
        d[i][j] = [d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + cost]
            .reduce((a, b) => a < b ? a : b);
      }
    }
    return d[la][lb];
  }

  String _getOriginalWord(String original, int index) {
    final words = original.split(RegExp(r'\s+'));
    if (index < words.length) return words[index];
    return '';
  }

  void resetSpeechForRetry() {
    recognizedText.value = '';
    recognizedWords.clear();
    speechChecked.value = false;
    increment();
  }

  // ─── Toggle quiz mode ─────────────────────────────────────────────────
  void switchMode(QuizMode mode) {
    currentMode.value = mode;
    _resetQuestionState();
    increment();
  }

  void _resetQuestionState() {
    // Reset drag state
    matchChecked.value = false;
    for (final item in dragMatchItems) {
      item.userDroppedAnswer = null;
      item.isCorrect = null;
    }

    // Reset speech state
    recognizedText.value = '';
    recognizedWords.clear();
    speechChecked.value = false;
    speechIsCorrect.value = false;
    attemptCount.value = 0;
    if (_speech.isListening) _speech.stop();
    isListening.value = false;
  }

  // ─── Build drag-match data from current + previous questions ──────────
  void _buildDragMatchItems() {
    dragMatchItems.clear();
    availableAnswers.clear();
    matchChecked.value = false;

    if (currentLesson == null) return;

    // Primary item from current question
    dragMatchItems.add(DragMatchItem(
      id: 'q_${currentLesson!.currentQuestionNumber}',
      questionText: currentLesson!.question ?? '',
      correctAnswer: currentLesson!.positiveAnswer ?? '',
    ));

    // Add the negative answer as a distractor, plus the correct one
    final answers = <String>[];
    if (currentLesson!.positiveAnswer != null &&
        currentLesson!.positiveAnswer!.isNotEmpty) {
      answers.add(currentLesson!.positiveAnswer!);
    }
    if (currentLesson!.negativeAnswer != null &&
        currentLesson!.negativeAnswer!.isNotEmpty) {
      answers.add(currentLesson!.negativeAnswer!);
    }

    // Shuffle answers so correct isn't always first
    answers.shuffle();
    availableAnswers.addAll(answers);
    increment();
  }

  // ─── Handle drop on a question slot ───────────────────────────────────
  void onAnswerDropped(String itemId, String answer) {
    final idx = dragMatchItems.indexWhere((e) => e.id == itemId);
    if (idx == -1) return;

    // If this answer was on another slot, remove it
    for (final item in dragMatchItems) {
      if (item.userDroppedAnswer == answer) {
        item.userDroppedAnswer = null;
        item.isCorrect = null;
      }
    }

    dragMatchItems[idx].userDroppedAnswer = answer;
    dragMatchItems[idx].isCorrect = null;

    // Remove from available pool
    availableAnswers.remove(answer);

    matchChecked.value = false;
    increment();
  }

  // ─── Remove answer from slot back to pool ─────────────────────────────
  void removeAnswerFromSlot(String itemId) {
    final idx = dragMatchItems.indexWhere((e) => e.id == itemId);
    if (idx == -1) return;

    final removed = dragMatchItems[idx].userDroppedAnswer;
    if (removed != null && !availableAnswers.contains(removed)) {
      availableAnswers.add(removed);
    }
    dragMatchItems[idx].userDroppedAnswer = null;
    dragMatchItems[idx].isCorrect = null;
    matchChecked.value = false;
    increment();
  }

  // ─── Check all drag-match answers ─────────────────────────────────────
  void checkDragMatchAnswers() {
    bool allFilled = true;
    for (final item in dragMatchItems) {
      if (item.userDroppedAnswer == null) {
        allFilled = false;
        break;
      }
    }

    if (!allFilled) {
      CommonWidgets.showMyToastMessage(
          'Drag an answer to the question slot first.');
      return;
    }

    bool allCorrect = true;
    for (final item in dragMatchItems) {
      final correct = _normalizeForComparison(item.correctAnswer) ==
          _normalizeForComparison(item.userDroppedAnswer ?? '');
      item.isCorrect = correct;
      if (!correct) allCorrect = false;
    }

    matchChecked.value = true;

    if (allCorrect) {
      CommonWidgets.showMyToastMessage('✅ Correct match!');
    } else {
      CommonWidgets.showMyToastMessage(
          '❌ Some answers are wrong. Red = incorrect.');
    }
    increment();
  }

  // ─── 1. Start lesson ─────────────────────────────────────────────────
  Future<void> startLesson() async {
    showLoading.value = true;
    try {
      final res = await http.post(
        Uri.parse('$_base/start'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          ApiKeyConstants.userId: userId,
          ApiKeyConstants.lessonId: lessonId,
        },
      );
      if (res.statusCode == 200) {
        startLessonModel = StartLessonModel.fromJson(jsonDecode(res.body));
      }
    } catch (e) {
      if (kDebugMode) print('startLesson error: $e');
    }
    await nextLesson();
    await getProgressApi();
  }

  // ─── 2. Next question ────────────────────────────────────────────────
  Future<void> nextLesson() async {
    showLoading.value = true;
    _resetQuestionState();
    try {
      final res = await http.post(
        Uri.parse('$_base/next'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          ApiKeyConstants.userId: userId,
          ApiKeyConstants.lessonId: lessonId,
        },
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        if (data['status'] != '0') {
          currentLesson = LessonNextModel.fromJson(data);
          _buildDragMatchItems();
          await _persistLastLessonPosition();
          increment();
        } else {
          CommonWidgets.showMyToastMessage(
              data['message']?.toString() ?? 'Something went wrong');
        }
      }
    } catch (e) {
      if (kDebugMode) print('nextLesson error: $e');
      CommonWidgets.showMyToastMessage('Network error. Please try again.');
    } finally {
      showLoading.value = false;
    }
  }

  // ─── 3. Submit answer then advance ──────────────────────────────────
  Future<void> submitAndNext() async {
    if (currentLesson == null) return;

    String userAnswer = '';
    bool correct = false;

    if (currentMode.value == QuizMode.dragMatch) {
      // Validate drag match
      if (!matchChecked.value) {
        checkDragMatchAnswers();
        return;
      }
      final item = dragMatchItems.first;
      userAnswer = item.userDroppedAnswer ?? '';
      correct = item.isCorrect ?? false;

      if (!correct) {
        CommonWidgets.showMyToastMessage(
            'Fix the incorrect matches before continuing.');
        return;
      }
    } else {
      // Speech mode
      if (!speechChecked.value) {
        if (recognizedText.value.isEmpty) {
          CommonWidgets.showMyToastMessage(
              'Record your answer first by tapping the microphone.');
          return;
        }
        checkSpeechAnswer();
        return;
      }
      userAnswer = recognizedText.value;
      correct = speechIsCorrect.value;

      // Allow moving on after max attempts even if not perfect
      if (!correct && attemptCount.value < maxAttempts) {
        CommonWidgets.showMyToastMessage(
            'Try again! Tap the microphone to record. '
                '(${attemptCount.value}/$maxAttempts)');
        return;
      }
    }

    isSubmitting.value = true;

    try {
      final res = await http.post(
        Uri.parse('$_base/submit-answer'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          ApiKeyConstants.userId: userId,
          ApiKeyConstants.lessonId: lessonId,
          'question_number': currentLesson!.currentQuestionNumber.toString(),
          'question': currentLesson!.question ?? '',
          'user_answer': userAnswer,
          'positive_answer': currentLesson!.positiveAnswer ?? '',
          'negative_answer': currentLesson!.negativeAnswer ?? '',
          'is_correct': correct ? '1' : '0',
        },
      );

      if (res.statusCode == 200) {
        submitAnswerModel = SubmitAnswerModel.fromJson(jsonDecode(res.body));

        if (submitAnswerModel?.isCorrect == true || correct) {
          CommonWidgets.showMyToastMessage('Great work! Keep going.');
        } else {
          CommonWidgets.showMyToastMessage(
              'Nice try. Let\'s continue learning.');
        }
      }
    } catch (e) {
      if (kDebugMode) print('submitAnswer error: $e');
    } finally {
      isSubmitting.value = false;
    }

    if (hasNext && !isCompleted) {
      await nextLesson();
    } else {
      CommonWidgets.showMyToastMessage('🎉 Lesson complete!');
    }
    await getProgressApi();
    increment();
  }

  // ─── 4. Progress ──────────────────────────────────────────────────────
  Future<void> getProgressApi() async {
    try {
      final res = await http.get(Uri.parse('$_base/progress/$userId'));
      if (res.statusCode == 200) {
        progressModel = LessonProgressModel.fromJson(jsonDecode(res.body));
        increment();
      }
    } catch (e) {
      if (kDebugMode) print('getProgress error: $e');
    }
  }

  // ─── 5. Reset ─────────────────────────────────────────────────────────
  Future<void> resetLesson() async {
    showLoading.value = true;
    try {
      final res = await http.post(
        Uri.parse('$_base/reset'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          ApiKeyConstants.userId: userId,
          ApiKeyConstants.lessonId: lessonId,
        },
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        resetModel = ResetLessonResponseModel.fromJson(data);
        if (data['status'] != '0') {
          CommonWidgets.showMyToastMessage(
              resetModel?.message ?? 'Progress reset');
          await _clearLastLessonPosition();
          await startLesson();
        } else {
          CommonWidgets.showMyToastMessage('Reset failed. Try again.');
        }
      }
    } catch (e) {
      if (kDebugMode) print('resetLesson error: $e');
      CommonWidgets.showMyToastMessage('Network error. Please try again.');
    } finally {
      showLoading.value = false;
    }
  }

  // ─── Persistence ──────────────────────────────────────────────────────
  Future<void> _persistLastLessonPosition() async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    await prefs.setString(_lastLessonIdKey, lessonId);
    await prefs.setString(_lastLessonRouteKey, 'translation_quiz');
    await prefs.setInt(_lastLessonQuestionKey, currentQNum);
    await prefs.setString(
        _lastLessonUpdatedKey, DateTime.now().toIso8601String());
  }

  Future<void> _clearLastLessonPosition() async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    await prefs.remove(_lastLessonIdKey);
    await prefs.remove(_lastLessonRouteKey);
    await prefs.remove(_lastLessonQuestionKey);
    await prefs.remove(_lastLessonUpdatedKey);
  }

  void increment() => count.value++;
}