class NextQuestionModel {
  String? status;
  String? message;
  NextQuestionResult? result;

  NextQuestionModel({this.status, this.message, this.result});

  NextQuestionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result = json['result'] != null ? NextQuestionResult.fromJson(json['result']) : null;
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

class NextQuestionResult {
  String? questionId;
  String? lessonId;
  String? topic;
  String? qtype;
  String? difficulty;
  String? question;
  String? questionAudioUrl;
  String? simplifiedQuestion;
  String? simplifiedQuestionAudioUrl;
  int? attempt;
  int? maxTries;
  String? formula;
  String? hint;
  String? rule;
  String? explanation;
  String? correctionColor;
  String? aiVoice;
  List<String>? options;

  NextQuestionResult({
    this.questionId,
    this.lessonId,
    this.topic,
    this.qtype,
    this.difficulty,
    this.question,
    this.questionAudioUrl,
    this.simplifiedQuestion,
    this.simplifiedQuestionAudioUrl,
    this.attempt,
    this.maxTries,
    this.formula,
    this.hint,
    this.rule,
    this.explanation,
    this.correctionColor,
    this.aiVoice,
    this.options,
  });

  NextQuestionResult.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    lessonId = json['lesson_id'];
    topic = json['topic'];
    qtype = json['qtype'];
    difficulty = json['difficulty'];
    question = json['question'];
    questionAudioUrl = json['question_audio_url'];
    simplifiedQuestion = json['simplified_question'];
    simplifiedQuestionAudioUrl = json['simplified_question_audio_url'];
    attempt = json['attempt'];
    maxTries = json['max_tries'];
    formula = json['formula'];
    hint = json['hint'];
    rule = json['rule'];
    explanation = json['explanation'];
    correctionColor = json['correction_color'];
    aiVoice = json['ai_voice'];

    if (json['options'] != null) {
      options = List<String>.from(json['options'].map((item) => item.toString()));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_id'] = questionId;
    data['lesson_id'] = lessonId;
    data['topic'] = topic;
    data['qtype'] = qtype;
    data['difficulty'] = difficulty;
    data['question'] = question;
    data['question_audio_url'] = questionAudioUrl;
    data['simplified_question'] = simplifiedQuestion;
    data['simplified_question_audio_url'] = simplifiedQuestionAudioUrl;
    data['attempt'] = attempt;
    data['max_tries'] = maxTries;
    data['formula'] = formula;
    data['hint'] = hint;
    data['rule'] = rule;
    data['explanation'] = explanation;
    data['correction_color'] = correctionColor;
    data['ai_voice'] = aiVoice;
    if (options != null) {
      data['options'] = options;
    }
    return data;
  }
}