class GetNewMessageAlertModel {
  bool? success;
  Data? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  GetNewMessageAlertModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  GetNewMessageAlertModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['success'] = success;
    if (data != null) {
      dataMap['data'] = data!.toJson();
    }
    dataMap['message'] = message;
    dataMap['notification'] = notification;
    dataMap['error'] = error;
    dataMap['status'] = status;
    return dataMap;
  }
}

class Data {
  String? newNotification;
  int? unseenCount;

  Data({this.newNotification, this.unseenCount});

  Data.fromJson(Map<String, dynamic> json) {
    newNotification = json['new_notification'];
    unseenCount = json['unseen_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['new_notification'] = newNotification;
    dataMap['unseen_count'] = unseenCount;
    return dataMap;
  }
}
