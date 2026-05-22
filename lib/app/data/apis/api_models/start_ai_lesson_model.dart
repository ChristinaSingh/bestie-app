class StartAiLessonModel {
  String? status;
  String? message;
  int? currentQuestion;

  StartAiLessonModel({this.status, this.message, this.currentQuestion});

  StartAiLessonModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    currentQuestion = json['current_question'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['current_question'] = this.currentQuestion;
    return data;
  }
}
