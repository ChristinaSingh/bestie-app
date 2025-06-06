class GetAppSettingModel {
  bool? success;
  EmailData? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  GetAppSettingModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  GetAppSettingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? EmailData.fromJson(json['data']) : null;
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['success'] = success;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    map['message'] = message;
    map['notification'] = notification;
    map['error'] = error;
    map['status'] = status;
    return map;
  }
}

class EmailData {
  int? id;
  String? moduleVisibility;
  String? createdAt;
  String? email1;
  String? email2;
  EmailData({
    this.id,
    this.moduleVisibility,
    this.createdAt,
    this.email1,
    this.email2
  });

  EmailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    moduleVisibility = json['module_visibility'];
    createdAt = json['created_at'];
    email1 =json['email_1'];
    email2 =json['email_2'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'module_visibility': moduleVisibility,
      'created_at': createdAt,
     'email_1' : email1,
     'email_2' : email2
    };
  }
}
