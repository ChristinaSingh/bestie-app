class NotificationCountModel {
  final bool success;
  final NotificationData data;
  final String message;
  final dynamic notification;
  final dynamic error;
  final String status;

  NotificationCountModel({
    required this.success,
    required this.data,
    required this.message,
    this.notification,
    this.error,
    required this.status,
  });

  factory NotificationCountModel.fromJson(Map<String, dynamic> json) {
    return NotificationCountModel(
      success: json['success'],
      data: NotificationData.fromJson(json['data']),
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
      'message': message,
      'notification': notification,
      'error': error,
      'status': status,
    };
  }
}

class NotificationData {
  final String newNotification;
  final int unseenCount;

  NotificationData({
    required this.newNotification,
    required this.unseenCount,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      newNotification: json['new_notification'],
      unseenCount: json['unseen_count'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'new_notification': newNotification,
      'unseen_count': unseenCount,
    };
  }
}
