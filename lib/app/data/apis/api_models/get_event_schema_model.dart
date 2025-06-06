class GetEventSchema {
  bool? success;
  List<SchemaData>? data;
  String? message;
  List<dynamic>? notification; // Use specific type if known, e.g., List<String>?
  List<dynamic>? error;
  String? status;

  GetEventSchema({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  GetEventSchema.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = List<SchemaData>.from(json['data'].map((v) => SchemaData.fromJson(v)));
    }
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['success'] = success;
    if (data != null) {
      json['data'] = data!.map((v) => v.toJson()).toList();
    }
    json['message'] = message;
    json['notification'] = notification;
    json['error'] = error;
    json['status'] = status;
    return json;
  }
}

class SchemaData {
  int? id;
  String? title;
  String? description;
  String? image;
  String? createdAt;

  SchemaData({
    this.id,
    this.title,
    this.description,
    this.image,
    this.createdAt,
  });

  SchemaData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['id'] = id;
    json['title'] = title;
    json['description'] = description;
    json['image'] = image;
    json['created_at'] = createdAt;
    return json;
  }
}
