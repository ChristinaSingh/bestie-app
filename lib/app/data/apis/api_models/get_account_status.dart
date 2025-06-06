class UserAccountStatusModel {
  final bool success;
  final int data;
  final String message;
  final dynamic notification;
  final dynamic error;
  final String status;

  UserAccountStatusModel({
    required this.success,
    required this.data,
    required this.message,
    this.notification,
    this.error,
    required this.status,
  });

  factory UserAccountStatusModel.fromJson(Map<String, dynamic> json) {
    return UserAccountStatusModel(
      success: json['success'] ?? false,
      data: json['data'] ?? 0,
      message: json['message'] ?? '',
      notification: json['notification'],
      error: json['error'],
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data,
      'message': message,
      'notification': notification,
      'error': error,
      'status': status,
    };
  }
}
