class NotificationListModel {
  String? status;
  String? message;
  NotificationListResult? result;

  NotificationListModel({
    this.status,
    this.message,
    this.result,
  });

  NotificationListModel.fromJson(Map<String, dynamic> json) {
    status = json['status']?.toString();
    message = json['message']?.toString();
    result = json['result'] != null
        ? NotificationListResult.fromJson(
            Map<String, dynamic>.from(json['result'] as Map),
          )
        : null;
  }
}

class NotificationListResult {
  List<AppNotificationItem> items = <AppNotificationItem>[];

  NotificationListResult({List<AppNotificationItem>? items}) {
    this.items = items ?? <AppNotificationItem>[];
  }

  NotificationListResult.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    if (rawItems is List) {
      items = rawItems
          .whereType<Map>()
          .map((e) => AppNotificationItem.fromJson(
                Map<String, dynamic>.from(e),
              ))
          .toList();
    }
  }
}

class AppNotificationItem {
  int id;
  String title;
  String body;
  String type;
  String sentAt;
  String? readAt;
  String? deletedAt;
  Map<String, dynamic> data;
  int isRead;

  AppNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.sentAt,
    required this.readAt,
    required this.deletedAt,
    required this.data,
    required this.isRead,
  });

  AppNotificationItem.fromJson(Map<String, dynamic> json)
      : id = _toInt(json['id']),
        title = json['title']?.toString() ?? '',
        body = json['body']?.toString() ?? '',
        type = json['type']?.toString() ?? '',
        sentAt = json['sent_at']?.toString() ?? '',
        readAt = json['read_at']?.toString(),
        deletedAt = json['deleted_at']?.toString(),
        data = (json['data'] is Map)
            ? Map<String, dynamic>.from(json['data'] as Map)
            : <String, dynamic>{},
        isRead = _toInt(json['is_read']);

  bool get isReadBool =>
      isRead == 1 || ((readAt ?? '').trim().isNotEmpty && readAt != 'null');

  AppNotificationItem copyWith({
    int? id,
    String? title,
    String? body,
    String? type,
    String? sentAt,
    String? readAt,
    String? deletedAt,
    Map<String, dynamic>? data,
    int? isRead,
  }) {
    return AppNotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      sentAt: sentAt ?? this.sentAt,
      readAt: readAt ?? this.readAt,
      deletedAt: deletedAt ?? this.deletedAt,
      data: data ?? this.data,
      isRead: isRead ?? this.isRead,
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}

class NotificationUnreadCountModel {
  String? status;
  String? message;
  NotificationUnreadCountResult? result;

  NotificationUnreadCountModel({
    this.status,
    this.message,
    this.result,
  });

  NotificationUnreadCountModel.fromJson(Map<String, dynamic> json) {
    status = json['status']?.toString();
    message = json['message']?.toString();
    result = json['result'] != null
        ? NotificationUnreadCountResult.fromJson(
            Map<String, dynamic>.from(json['result'] as Map),
          )
        : null;
  }
}

class NotificationUnreadCountResult {
  int unread;

  NotificationUnreadCountResult({required this.unread});

  NotificationUnreadCountResult.fromJson(Map<String, dynamic> json)
      : unread = _toInt(json['unread']);

  static int _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
