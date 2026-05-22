class GetAiLesson {
  String? status;
  int? count;
  List<Lessons>? lessons;

  GetAiLesson({this.status, this.count, this.lessons});

  GetAiLesson.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    count = json['count'];
    if (json['lessons'] != null) {
      lessons = <Lessons>[];
      json['lessons'].forEach((v) {
        lessons!.add(new Lessons.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['count'] = this.count;
    if (this.lessons != null) {
      data['lessons'] = this.lessons!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Lessons {
  int? lessonId;
  String? lessonName;
  String? lessonDescription;
  String? fileName;
  String? sheetUsed;

  Lessons(
      {this.lessonId,
        this.lessonName,
        this.lessonDescription,
        this.fileName,
        this.sheetUsed});

  Lessons.fromJson(Map<String, dynamic> json) {
    lessonId = json['lesson_id'];
    lessonName = json['lesson_name'];
    lessonDescription = json['lesson_description'];
    fileName = json['file_name'];
    sheetUsed = json['sheet_used'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lesson_id'] = this.lessonId;
    data['lesson_name'] = this.lessonName;
    data['lesson_description'] = this.lessonDescription;
    data['file_name'] = this.fileName;
    data['sheet_used'] = this.sheetUsed;
    return data;
  }
}
