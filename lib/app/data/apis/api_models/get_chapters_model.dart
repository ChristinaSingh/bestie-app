class GetUserChaptersModel {
  String? status;
  String? message;
  ChapterResult? result;

  GetUserChaptersModel({this.status, this.message, this.result});

  GetUserChaptersModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result = json['result'] != null
        ? ChapterResult.fromJson(json['result'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    return data;
  }
}

class ChapterResult {
  String? userId;
  String? lessonId;
  String? lessonTitle;
  List<Chapter>? chapters;

  ChapterResult({this.userId, this.lessonId, this.lessonTitle, this.chapters});

  ChapterResult.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    lessonId = json['lesson_id'];
    lessonTitle = json['lesson_title'];
    if (json['chapters'] != null) {
      chapters = List<Chapter>.from(
        json['chapters'].map((x) => Chapter.fromJson(x)),
      );
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['user_id'] = userId;
    data['lesson_id'] = lessonId;
    data['lesson_title'] = lessonTitle;
    if (chapters != null) {
      data['chapters'] = chapters!.map((x) => x.toJson()).toList();
    }
    return data;
  }
}

class Chapter {
  String? title;

  Chapter({this.title});

  Chapter.fromJson(Map<String, dynamic> json) {
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
    };
  }
}
