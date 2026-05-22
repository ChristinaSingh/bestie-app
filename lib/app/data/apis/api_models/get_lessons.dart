class GetUserLessonsModel {
  String? status;
  String? message;
  Result? result;

  GetUserLessonsModel({this.status, this.message, this.result});

  GetUserLessonsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result = json['result'] != null ? Result.fromJson(json['result']) : null;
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

class Result {
  String? userId;
  List<Lessons>? lessons;

  Result({this.userId, this.lessons});

  Result.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    if (json['lessons'] != null) {
      lessons = List<Lessons>.from(
        json['lessons'].map((v) => Lessons.fromJson(v)),
      );
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['user_id'] = userId;
    if (lessons != null) {
      data['lessons'] = lessons!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Lessons {
  String? id;
  String? description;
  List<String>? objectives;
  String? title;
  String? level;

  Lessons({
    this.id,
    this.description,
    this.objectives,
    this.title,
    this.level,
  });

  Lessons.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    objectives = json['objectives'] != null
        ? List<String>.from(json['objectives'])
        : [];
    title = json['title'];
    level = json['level'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['description'] = description;
    data['objectives'] = objectives;
    data['title'] = title;
    data['level'] = level;
    return data;
  }
}
