class GetGroupListModel {
  final bool? success;
  final List<GroupData>? data;
  final String? message;
  final dynamic notification;
  final dynamic error;
  final String? status;

  GetGroupListModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  factory GetGroupListModel.fromJson(Map<String, dynamic> json) {
    return GetGroupListModel(
      success: json['success'],
      data: json['data'] != null
          ? List<GroupData>.from(json['data'].map((v) => GroupData.fromJson(v)))
          : null,
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.map((v) => v.toJson()).toList(),
      'message': message,
      'notification': notification,
      'error': error,
      'status': status,
    };
  }
}

class GroupData {
  final int? id;
  final String? name;
  final String? image ;

  GroupData({this.id, this.name, this.image});

  factory GroupData.fromJson(Map<String, dynamic> json) {
    return GroupData(
      id: json['id'],
      name: json['name'],
      image:json['image'] ,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image' : image
    };
  }
}
