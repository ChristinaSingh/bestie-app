class NextAiLessonModel {
  String? status;
  String? userId;
  int? lessonId;
  var lessonTopic;
  int? currentQuestionNumber;
  String? question;
  String? positiveAnswer;
  String? negativeAnswer;
  bool? hasNext;
  int? nextQuestionNumber;

  NextAiLessonModel(
      {this.status,
      this.userId,
      this.lessonId,
      this.lessonTopic,
      this.currentQuestionNumber,
      this.question,
      this.positiveAnswer,
      this.negativeAnswer,
      this.hasNext,
      this.nextQuestionNumber});

  NextAiLessonModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userId = json['user_id'];
    lessonId = json['lesson_id'];
    lessonTopic = json['lesson_topic'];
    currentQuestionNumber = json['current_question_number'];
    question = json['question'];
    positiveAnswer = json['positive_answer'];
    negativeAnswer = json['negative_answer'];
    hasNext = json['has_next'];
    nextQuestionNumber = json['next_question_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['user_id'] = this.userId;
    data['lesson_id'] = this.lessonId;
    data['lesson_topic'] = this.lessonTopic;
    data['current_question_number'] = this.currentQuestionNumber;
    data['question'] = this.question;
    data['positive_answer'] = this.positiveAnswer;
    data['negative_answer'] = this.negativeAnswer;
    data['has_next'] = this.hasNext;
    data['next_question_number'] = this.nextQuestionNumber;
    return data;
  }
}
