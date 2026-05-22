import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/data/apis/api_models/notification_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../controllers/notification_screen_controller.dart';

class NotificationScreenView extends GetView<NotificationScreenController> {
  const NotificationScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 450;

    return Scaffold(
      backgroundColor: softWhiteNEw,
      body: Stack(
        children: [
          const _NotificationBackground(),
          SafeArea(
            child: Column(
              children: [
                _topBar(isTablet),
                Expanded(
                  child: Obx(
                    () {
                      if (controller.isLoading.value) {
                        return const Center(
                          child:
                              CircularProgressIndicator(color: progressColor),
                        );
                      }

                      return RefreshIndicator(
                        color: progressColor,
                        onRefresh: () => controller.fetchNotifications(),
                        child: controller.notifications.isEmpty
                            ? ListView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                children: [
                                  SizedBox(height: 16.h),
                                  Icon(
                                    Icons.notifications_none_rounded,
                                    size: isTablet ? 70.px : 56.px,
                                    color: Colors.grey.shade500,
                                  ),
                                  SizedBox(height: 10.px),
                                  Text(
                                    'No notifications yet',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isTablet ? 18.px : 15.px,
                                      color: Colors.grey.shade700,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4.px),
                                  Text(
                                    'You will see updates here.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isTablet ? 14.px : 12.px,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              )
                            : ListView.separated(
                                physics: const BouncingScrollPhysics(
                                  parent: AlwaysScrollableScrollPhysics(),
                                ),
                                padding: EdgeInsets.fromLTRB(
                                  16.px,
                                  4.px,
                                  16.px,
                                  16.px,
                                ),
                                itemCount: controller.notifications.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.px),
                                itemBuilder: (context, index) {
                                  final item = controller.notifications[index];
                                  return _notificationCard(
                                    item: item,
                                    isTablet: isTablet,
                                  );
                                },
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar(bool isTablet) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.px, 10.px, 16.px, 8.px),
      child: Row(
        children: [
          GestureDetector(
            onTap: Get.back,
            child: Container(
              width: isTablet ? 44.px : 40.px,
              height: isTablet ? 44.px : 40.px,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.07),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: isTablet ? 18.px : 15.px,
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(width: 12.px),
          Expanded(
            child: Text(
              'Notifications',
              style: TextStyle(
                fontSize: isTablet ? 24.px : 20.px,
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Obx(
            () => Container(
              padding: EdgeInsets.symmetric(horizontal: 10.px, vertical: 6.px),
              decoration: BoxDecoration(
                color: progressColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14.px),
                border:
                    Border.all(color: progressColor.withValues(alpha: 0.30)),
              ),
              child: Text(
                '${controller.unreadCount.value} unread',
                style: TextStyle(
                  color: progressColor,
                  fontSize: isTablet ? 12.px : 10.8.px,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _notificationCard({
    required AppNotificationItem item,
    required bool isTablet,
  }) {
    final unread = !item.isReadBool;
    final inProgress = controller.isActionInProgress(item.id);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.px),
        onTap: () => controller.onTapNotification(item),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 12.px),
          decoration: BoxDecoration(
            color: unread ? Colors.white : Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(16.px),
            border: Border.all(
              color: unread
                  ? primaryColor.withValues(alpha: 0.85)
                  : Colors.grey.withValues(alpha: 0.25),
              width: unread ? 1.4 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: isTablet ? 44.px : 38.px,
                height: isTablet ? 44.px : 38.px,
                decoration: BoxDecoration(
                  color: unread
                      ? primaryColor.withValues(alpha: 0.3)
                      : Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  unread
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_none_rounded,
                  color: unread ? progressColor : Colors.grey.shade600,
                  size: isTablet ? 22.px : 19.px,
                ),
              ),
              SizedBox(width: 10.px),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: isTablet ? 16.px : 13.6.px,
                              fontWeight:
                                  unread ? FontWeight.w700 : FontWeight.w600,
                              height: 1.2,
                            ),
                          ),
                        ),
                        if (unread)
                          Container(
                            margin: EdgeInsets.only(left: 6.px),
                            padding: EdgeInsets.symmetric(
                              horizontal: 7.px,
                              vertical: 3.px,
                            ),
                            decoration: BoxDecoration(
                              color: secondaryColor,
                              borderRadius: BorderRadius.circular(10.px),
                            ),
                            child: Text(
                              'New',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isTablet ? 10.px : 8.8.px,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 5.px),
                    Text(
                      item.body,
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: isTablet ? 13.px : 12.px,
                        fontWeight: FontWeight.w400,
                        height: 1.35,
                      ),
                    ),
                    SizedBox(height: 8.px),
                    Text(
                      item.sentAt,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: isTablet ? 11.5.px : 10.px,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 6.px),
              inProgress
                  ? SizedBox(
                      width: isTablet ? 24.px : 20.px,
                      height: isTablet ? 24.px : 20.px,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: progressColor,
                      ),
                    )
                  : IconButton(
                      onPressed: () => controller.deleteNotification(item),
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: secondaryColor,
                        size: isTablet ? 22.px : 20.px,
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationBackground extends StatelessWidget {
  const _NotificationBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          right: -60,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withValues(alpha: 0.18),
            ),
          ),
        ),
        Positioned(
          bottom: -90,
          left: -90,
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: progressColor.withValues(alpha: 0.10),
            ),
          ),
        ),
      ],
    );
  }
}
