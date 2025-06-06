class UserChatModel {
  bool? success;
  ChatDataWrapper? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  UserChatModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  UserChatModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? ChatDataWrapper.fromJson(json['data']) : null;
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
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

class ChatDataWrapper {
  List<ChatData>? messages;
  String? status;

  ChatDataWrapper({this.messages, this.status});

  ChatDataWrapper.fromJson(Map<String, dynamic> json) {
    if (json['messages'] != null) {
      messages = <ChatData>[];
      json['messages'].forEach((v) {
        messages!.add(ChatData.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (messages != null) {
      data['messages'] = messages!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    return data;
  }
}

class ChatData {
  int? id;
  int? senderId;
  int? receiverId;
  String? message;
  String? createdAt;

  ChatData({
    this.id,
    this.senderId,
    this.receiverId,
    this.message,
    this.createdAt,
  });

  ChatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    message = json['message'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['receiver_id'] = receiverId;
    data['message'] = message;
    data['created_at'] = createdAt;
    return data;
  }
}
