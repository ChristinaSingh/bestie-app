class QuizAnswerModel {
  String? status;
  String? message;
  QuizAnswerResult? result;

  QuizAnswerModel({this.status, this.message, this.result});

  QuizAnswerModel.fromJson(Map<String, dynamic> json) {
    status = json['status']?.toString();
    message = json['message'];
    result = json['result'] != null ? QuizAnswerResult.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    return data;
  }
}

class QuizAnswerResult {
  String? questionId;
  String? question;
  String? questionAudioUrl;
  String? simplifiedQuestion;
  String? simplifiedQuestionAudioUrl;
  String? correct;
  int? attempt;
  int? maxTries;
  String? feedbackMessage;
  String? feedbackAudioUrl;
  String? matchType;
  double? similarityScore;
  String? hint;
  String? hintAudioUrl;
  bool? showCorrectAnswer;
  String? correctAnswer;
  String? correctAnswerAudioUrl;
  bool? canRetry;
  bool? shouldMoveNext;
  String? correctionColor;
  String? aiVoice;
  List<String>? acceptedAnswers;
  String? rule;
  String? explanation;
  List<GrammarCorrection>? grammarCorrections;

  QuizAnswerResult({
    this.questionId,
    this.question,
    this.questionAudioUrl,
    this.simplifiedQuestion,
    this.simplifiedQuestionAudioUrl,
    this.correct,
    this.attempt,
    this.maxTries,
    this.feedbackMessage,
    this.feedbackAudioUrl,
    this.matchType,
    this.similarityScore,
    this.hint,
    this.hintAudioUrl,
    this.showCorrectAnswer,
    this.correctAnswer,
    this.correctAnswerAudioUrl,
    this.canRetry,
    this.shouldMoveNext,
    this.correctionColor,
    this.aiVoice,
    this.acceptedAnswers,
    this.rule,
    this.explanation,
    this.grammarCorrections,
  });

  QuizAnswerResult.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    question = json['question'];
    questionAudioUrl = json['question_audio_url'];
    simplifiedQuestion = json['simplified_question'];
    simplifiedQuestionAudioUrl = json['simplified_question_audio_url'];
    correct = json['correct']?.toString();
    attempt = json['attempt'] is int ? json['attempt'] : int.tryParse(json['attempt']?.toString() ?? '0');
    maxTries = json['max_tries'] is int ? json['max_tries'] : int.tryParse(json['max_tries']?.toString() ?? '3');
    feedbackMessage = json['feedback_message'];
    feedbackAudioUrl = json['feedback_audio_url'];
    matchType = json['match_type'];
    similarityScore = json['similarity_score']?.toDouble();
    hint = json['hint'];
    hintAudioUrl = json['hint_audio_url'];
    showCorrectAnswer = json['show_correct_answer'] == true;
    correctAnswer = json['correct_answer'];
    correctAnswerAudioUrl = json['correct_answer_audio_url'];
    canRetry = json['can_retry'] == true;
    shouldMoveNext = json['should_move_next'] == true;
    correctionColor = json['correction_color'];
    aiVoice = json['ai_voice'];
    rule = json['rule'];
    explanation = json['explanation'];

    if (json['accepted_answers'] != null) {
      acceptedAnswers = List<String>.from(json['accepted_answers']);
    }

    if (json['grammar_corrections'] != null) {
      grammarCorrections = (json['grammar_corrections'] as List)
          .map((e) => GrammarCorrection.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_id'] = questionId;
    data['question'] = question;
    data['question_audio_url'] = questionAudioUrl;
    data['simplified_question'] = simplifiedQuestion;
    data['simplified_question_audio_url'] = simplifiedQuestionAudioUrl;
    data['correct'] = correct;
    data['attempt'] = attempt;
    data['max_tries'] = maxTries;
    data['feedback_message'] = feedbackMessage;
    data['feedback_audio_url'] = feedbackAudioUrl;
    data['match_type'] = matchType;
    data['similarity_score'] = similarityScore;
    data['hint'] = hint;
    data['hint_audio_url'] = hintAudioUrl;
    data['show_correct_answer'] = showCorrectAnswer;
    data['correct_answer'] = correctAnswer;
    data['correct_answer_audio_url'] = correctAnswerAudioUrl;
    data['can_retry'] = canRetry;
    data['should_move_next'] = shouldMoveNext;
    data['correction_color'] = correctionColor;
    data['ai_voice'] = aiVoice;
    data['accepted_answers'] = acceptedAnswers;
    data['rule'] = rule;
    data['explanation'] = explanation;
    if (grammarCorrections != null) {
      data['grammar_corrections'] = grammarCorrections!.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class GrammarCorrection {
  int? position;
  String? userWord;
  String? suggestedWord;
  String? highlightColor;

  GrammarCorrection({
    this.position,
    this.userWord,
    this.suggestedWord,
    this.highlightColor,
  });

  GrammarCorrection.fromJson(Map<String, dynamic> json) {
    position = json['position'];
    userWord = json['user_word'];
    suggestedWord = json['suggested_word'];
    highlightColor = json['highlight_color'];
  }

  Map<String, dynamic> toJson() {
    return {
      'position': position,
      'user_word': userWord,
      'suggested_word': suggestedWord,
      'highlight_color': highlightColor,
    };
  }
}