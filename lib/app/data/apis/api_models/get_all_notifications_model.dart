class NotificationResponse {
  final bool success;
  final List<NotificationData> data;
  final String message;
  final dynamic notification;
  final dynamic error;
  final String status;

  NotificationResponse({
    required this.success,
    required this.data,
    required this.message,
    required this.notification,
    required this.error,
    required this.status,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    return NotificationResponse(
      success: json['success'],
      data: (json['data'] as List)
          .map((item) => NotificationData.fromJson(item))
          .toList(),
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }
}

class NotificationData {
  final int notificationId;
  final String notificationText;
  final String notificationSeenStatus;
  final String notificationCreatedAt;

  NotificationData({
    required this.notificationId,
    required this.notificationText,
    required this.notificationSeenStatus,
    required this.notificationCreatedAt,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      notificationId: json['notification_id'],
      notificationText: json['notification_text'],
      notificationSeenStatus: json['notification_seen_status'],
      notificationCreatedAt: json['notification_created_at'],
    );
  }
}
