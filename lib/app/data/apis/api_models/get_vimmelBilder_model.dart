class GetVimmelBilderModel {
  bool? success;
  List<VimmelBilderData>? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  GetVimmelBilderModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  GetVimmelBilderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = List<VimmelBilderData>.from(json['data'].map((v) => VimmelBilderData.fromJson(v)));
    }
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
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

class VimmelBilderData {
  int? id;
  String? image;
  String? createdAt;

  VimmelBilderData({this.id, this.image, this.createdAt});

  VimmelBilderData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'created_at': createdAt,
    };
  }
}
