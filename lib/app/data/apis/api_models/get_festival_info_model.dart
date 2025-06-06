class GetFestivalInfoModel {
  bool? success;
  FestivalInfoData? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  GetFestivalInfoModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  factory GetFestivalInfoModel.fromJson(Map<String, dynamic> json) {
    return GetFestivalInfoModel(
      success: json['success'],
      data: json['data'] != null ? FestivalInfoData.fromJson(json['data']) : null,
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.toJson(),
      'message': message,
      'notification': notification,
      'error': error,
      'status': status,
    };
  }
}

class FestivalInfoData {
  int? id;
  String? title;
  String? description;
  String? image;
  String? createdAt;
  List<Images>? images;

  FestivalInfoData({
    this.id,
    this.title,
    this.description,
    this.image,
    this.createdAt,
    this.images,
  });

  factory FestivalInfoData.fromJson(Map<String, dynamic> json) {
    return FestivalInfoData(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: json['image'],
      createdAt: json['created_at'],
      images: json['images'] != null
          ? List<Images>.from(json['images'].map((x) => Images.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'created_at': createdAt,
      'images': images?.map((x) => x.toJson()).toList(),
    };
  }
}

class Images {
  int? id;
  String? image;
  String? createdAt;

  Images({
    this.id,
    this.image,
    this.createdAt,
  });

  factory Images.fromJson(Map<String, dynamic> json) {
    return Images(
      id: json['id'],
      image: json['image'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'created_at': createdAt,
    };
  }
}
