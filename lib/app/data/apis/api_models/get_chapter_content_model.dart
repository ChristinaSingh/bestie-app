class GetChaptersContentModel {
  String? status;
  String? message;
  ChapterResult? result;

  GetChaptersContentModel({this.status, this.message, this.result});

  GetChaptersContentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result = json['result'] != null ? ChapterResult.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
  String? chapterTitle;
  List<ContentItem>? content;

  ChapterResult({
    this.userId,
    this.lessonId,
    this.lessonTitle,
    this.chapterTitle,
    this.content,
  });

  ChapterResult.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    lessonId = json['lesson_id'];
    lessonTitle = json['lesson_title'];
    chapterTitle = json['chapter_title'];
    if (json['content'] != null) {
      content = List<ContentItem>.from(json['content'].map((v) => ContentItem.fromJson(v)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['user_id'] = userId;
    data['lesson_id'] = lessonId;
    data['lesson_title'] = lessonTitle;
    data['chapter_title'] = chapterTitle;
    if (content != null) {
      data['content'] = content!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ContentItem {
  String? contentTitle;
  String? contentDescription;

  ContentItem({this.contentTitle, this.contentDescription});

  ContentItem.fromJson(Map<String, dynamic> json) {
    contentTitle = json['content_title'];
    contentDescription = json['content_description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['content_title'] = contentTitle;
    data['content_description'] = contentDescription;
    return data;
  }
}
