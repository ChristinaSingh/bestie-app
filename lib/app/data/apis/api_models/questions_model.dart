class QuestionsModel {
  String? status;
  List<Questions>? questions;

  QuestionsModel({this.status, this.questions});

  QuestionsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(new Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  int? id;
  String? question;
  String? hint;
  String? exampleAnswer;

  Questions({this.id, this.question, this.hint, this.exampleAnswer});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    hint = json['hint'];
    exampleAnswer = json['example_answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question'] = this.question;
    data['hint'] = this.hint;
    data['example_answer'] = this.exampleAnswer;
    return data;
  }
}
