class GetSimpleResponseModel {
  bool? success;
  List<dynamic>? data;
  String? message;
  List<dynamic>? notification;
  List<dynamic>? error;
  String? status;

  GetSimpleResponseModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  GetSimpleResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? List<dynamic>.from(json['data']) : null;
    message = json['message'];
    notification = json['notification'] != null ? List<dynamic>.from(json['notification']) : null;
    error = json['error'] != null ? List<dynamic>.from(json['error']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['success'] = success;
    if (data != null) dataMap['data'] = data;
    dataMap['message'] = message;
    if (notification != null) dataMap['notification'] = notification;
    if (error != null) dataMap['error'] = error;
    dataMap['status'] = status;
    return dataMap;
  }
}
