class GetAreaListModel {
  bool? success;
  AreaData? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  GetAreaListModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  factory GetAreaListModel.fromJson(Map<String, dynamic> json) {
    return GetAreaListModel(
      success: json['success'],
      data: json['data'] != null ? AreaData.fromJson(json['data']) : null,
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

class AreaData {
  int? id;
  String? image;
  String? createdAt;
  List<Locations>? locations;

  AreaData({
    this.id,
    this.image,
    this.createdAt,
    this.locations,
  });

  factory AreaData.fromJson(Map<String, dynamic> json) {
    return AreaData(
      id: json['id'],
      image: json['image'],
      createdAt: json['created_at'],
      locations: json['locations'] != null
          ? List<Locations>.from(
          json['locations'].map((x) => Locations.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'created_at': createdAt,
      'locations': locations?.map((x) => x.toJson()).toList(),
    };
  }
}

class Locations {
  int? id;
  String? title;
  String? description;
  String? createdAt;

  Locations({
    this.id,
    this.title,
    this.description,
    this.createdAt,
  });

  factory Locations.fromJson(Map<String, dynamic> json) {
    return Locations(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'created_at': createdAt,
    };
  }
}
