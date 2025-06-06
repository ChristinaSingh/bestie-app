class GroupChatMessageResponse {
  final bool success;
  final List<GroupChatMessage> data;
  final String message;
  final dynamic notification;
  final dynamic error;
  final String status;

  GroupChatMessageResponse({
    required this.success,
    required this.data,
    required this.message,
    this.notification,
    this.error,
    required this.status,
  });

  factory GroupChatMessageResponse.fromJson(Map<String, dynamic> json) {
    return GroupChatMessageResponse(
      success: json['success'],
      data: (json['data'] as List)
          .map((item) => GroupChatMessage.fromJson(item))
          .toList(),
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }
}

class GroupChatMessage {
  final int id;
  final String message;
  final String sender;
  final int userId;
  final String createdAt;

  GroupChatMessage({
    required this.id,
    required this.message,
    required this.sender,
    required this.userId,
    required this.createdAt,
  });

  factory GroupChatMessage.fromJson(Map<String, dynamic> json) {
    return GroupChatMessage(
      id: json['id'],
      message: json['message'],
      sender: json['sender'],
      userId: json['user_id'],
      createdAt: json['created_at'],
    );
  }
}
