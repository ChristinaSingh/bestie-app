class ResetAiLessonModel {
  String? status;
  String? message;

  ResetAiLessonModel({this.status, this.message});

  ResetAiLessonModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}
