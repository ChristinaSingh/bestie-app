import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/notification_model.dart';

class NotificationScreenController extends GetxController {
  final count = 0.obs;
  final isLoading = false.obs;
  final isRefreshing = false.obs;
  final unreadCount = 0.obs;
  final notifications = <AppNotificationItem>[].obs;
  final actionInProgressIds = <int>{}.obs;
  final userId = ''.obs;
  final page = 1.obs;
  final limit = 20.obs;

  @override
  void onInit() {
    super.onInit();
    _initAndFetch();
  }

  bool isActionInProgress(int notificationId) =>
      actionInProgressIds.contains(notificationId);

  Future<void> _initAndFetch() async {
    final prefs = await SharedPreferences.getInstance();
    userId.value = (prefs.getString(ApiKeyConstants.userId) ?? '').trim();

    if (userId.value.isEmpty) {
      CommonWidgets.showMyToastMessage("User not found. Please login again.");
      return;
    }
    await fetchNotifications(showLoader: true);
  }

  Future<void> fetchNotifications({bool showLoader = false}) async {
    if (userId.value.isEmpty) return;

    if (showLoader) {
      isLoading.value = true;
    } else {
      isRefreshing.value = true;
    }

    try {
      final listResponse = await ApiMethods.getNotificationsApi(
        userId: userId.value,
        limit: limit.value,
        page: page.value,
      );

      if (listResponse != null && listResponse.status == '1') {
        notifications
            .assignAll(listResponse.result?.items ?? <AppNotificationItem>[]);
      } else {
        notifications.clear();
        final msg = (listResponse?.message ?? '').trim();
        if (msg.isNotEmpty) {
          CommonWidgets.showMyToastMessage(msg);
        }
      }

      unreadCount.value =
          await ApiMethods.getUnreadNotificationsCount(userId: userId.value);
    } catch (e) {
      CommonWidgets.showMyToastMessage("Unable to load notifications.");
    } finally {
      isLoading.value = false;
      isRefreshing.value = false;
      increment();
    }
  }

  void increment() => count.value++;

  Future<void> onTapNotification(AppNotificationItem item) async {
    if (!item.isReadBool) {
      await markAsRead(item);
    }
  }

  Future<void> markAsRead(AppNotificationItem item) async {
    if (userId.value.isEmpty ||
        item.isReadBool ||
        isActionInProgress(item.id)) {
      return;
    }

    final index = notifications.indexWhere((e) => e.id == item.id);
    if (index == -1) return;

    actionInProgressIds.add(item.id);
    final previous = notifications[index];
    notifications[index] = previous.copyWith(
      isRead: 1,
      readAt: DateTime.now().toIso8601String(),
    );
    if (unreadCount.value > 0) {
      unreadCount.value = unreadCount.value - 1;
    }
    notifications.refresh();

    final response = await ApiMethods.markNotificationReadApi(
      userId: userId.value,
      notificationId: item.id,
    );
    final ok = (response?[ApiKeyConstants.status] ?? '0').toString() == '1';

    if (!ok) {
      notifications[index] = previous;
      notifications.refresh();
      unreadCount.value =
          await ApiMethods.getUnreadNotificationsCount(userId: userId.value);
      CommonWidgets.showMyToastMessage(
        (response?[ApiKeyConstants.message] ?? "Unable to mark as read")
            .toString(),
      );
    }

    actionInProgressIds.remove(item.id);
    actionInProgressIds.refresh();
    increment();
  }

  Future<bool> deleteNotification(AppNotificationItem item) async {
    if (userId.value.isEmpty || isActionInProgress(item.id)) return false;

    final index = notifications.indexWhere((e) => e.id == item.id);
    if (index == -1) return false;

    actionInProgressIds.add(item.id);
    final removedItem = notifications[index];
    notifications.removeAt(index);
    final wasUnread = !removedItem.isReadBool;
    if (wasUnread && unreadCount.value > 0) {
      unreadCount.value = unreadCount.value - 1;
    }

    final response = await ApiMethods.deleteNotificationApi(
      userId: userId.value,
      notificationId: item.id,
    );
    final ok = (response?[ApiKeyConstants.status] ?? '0').toString() == '1';

    if (!ok) {
      notifications.insert(index, removedItem);
      if (wasUnread) {
        unreadCount.value = unreadCount.value + 1;
      }
      CommonWidgets.showMyToastMessage(
        (response?[ApiKeyConstants.message] ?? "Unable to delete notification")
            .toString(),
      );
    }

    actionInProgressIds.remove(item.id);
    actionInProgressIds.refresh();
    increment();
    return ok;
  }
}
