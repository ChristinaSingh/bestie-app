import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';
import '../../../common/common_widgets.dart';
import '../../../data/apis/api_models/get_user_profile.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/learning/learning_journey_content.dart';
import '../../../data/learning/learning_journey_models.dart';
import '../../../data/learning/learning_journey_storage.dart';

class HomeScreenController extends GetxController {
  final count = 0.obs;
  final isLoading = false.obs;
  final isDataFetched = false.obs;
  final isJourneyEnabled = false.obs;
  final RxString lastLessonId = ''.obs;
  final RxString lastLessonRoute = ''.obs;
  final RxInt lastLessonQuestion = 0.obs;
  final RxInt unreadNotificationCount = 0.obs;

  /// Observable model
  Rx<GetUserProfileModel?> userProfile = Rx<GetUserProfileModel?>(null);
  final Rx<LearningJourneyProgress> journeyProgress =
      LearningJourneyProgress.initial().obs;

  final gridItems = <Map<String, String>>[
    {
      "title": "Continue Lesson",
      "icon": IconConstants.icContinueLesson,
    },
    {
      "title": "Start Learning",
      "icon": IconConstants.icReview,
    },
    {
      "title": "Track Progress",
      "icon": IconConstants.icTrack,
    },
    {
      "title": "Grammar Test Lesson",
      "icon": IconConstants.icTrack,
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  @override
  void onReady() {
    super.onReady();
    refreshJourneyState();
    fetchUnreadNotificationCount();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  Future<void> fetchHomeData() async {
    isLoading.value = true;
    await getUserProfile();
    await refreshJourneyState();
    await fetchUnreadNotificationCount();
    isLoading.value = false;
  }

  Future<void> refreshJourneyState() async {
    journeyProgress.value = await LearningJourneyStorage.loadProgress();
    isJourneyEnabled.value = await LearningJourneyStorage.isGuidedEnabled();
    final prefs = await SharedPreferences.getInstance();
    lastLessonId.value = prefs.getString('last_lesson_id') ?? '';
    lastLessonRoute.value = prefs.getString('last_lesson_route') ?? '';
    lastLessonQuestion.value = prefs.getInt('last_lesson_question') ?? 0;
    increment();
  }

  bool get hasJourneyProgress => journeyProgress.value.started;

  double get journeyCompletion {
    final totalSteps = LearningJourneyContent.levels.fold<int>(
      0,
      (sum, level) => sum + level.totalSteps,
    );
    if (totalSteps == 0) return 0.0;

    int completed = 0;
    for (final level in LearningJourneyContent.levels) {
      if (level.level < journeyProgress.value.level) {
        completed += level.totalSteps;
      } else if (level.level == journeyProgress.value.level) {
        completed += journeyProgress.value.step.clamp(0, level.totalSteps);
      }
    }

    return (completed / totalSteps).clamp(0.0, 1.0);
  }

  String get currentJourneyTitle {
    final config = LearningJourneyContent.forLevel(journeyProgress.value.level);
    return 'Level ${config.level}: ${config.title}';
  }

  String get currentJourneySubtitle {
    final config = LearningJourneyContent.forLevel(journeyProgress.value.level);
    final currentStep = journeyProgress.value.step + 1;
    return 'Step $currentStep of ${config.totalSteps}';
  }

  bool get hasLastLesson => lastLessonId.value.isNotEmpty;

  Future<void> fetchUnreadNotificationCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = (prefs.getString(ApiKeyConstants.userId) ?? '').trim();
      if (userId.isEmpty) {
        unreadNotificationCount.value = 0;
        return;
      }
      final unread =
          await ApiMethods.getUnreadNotificationsCount(userId: userId);
      unreadNotificationCount.value = unread < 0 ? 0 : unread;
    } catch (e) {
      debugPrint("fetchUnreadNotificationCount error: $e");
      unreadNotificationCount.value = 0;
    } finally {
      increment();
    }
  }

  Future<void> openNotificationScreen() async {
    await Get.toNamed(Routes.NOTIFICATION_SCREEN);
    await fetchUnreadNotificationCount();
  }

  Future<void> getUserProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString(ApiKeyConstants.userId);

      if (userId == null || userId.isEmpty) {
        CommonWidgets.showMyToastMessage("User ID not found");
        return;
      }

      final bodyParams = {
        ApiKeyConstants.userId: userId,
      };

      final response = await ApiMethods.getUserProfileApi(
          bodyParams: bodyParams, context: Get.context!);
      if (response != null && response.status == "1") {
        userProfile.value = response;
        isDataFetched.value = true;
        debugPrint("Profile: ${response.result?.name}");
      } else {
        CommonWidgets.showMyToastMessage(
            response?.message ?? "Failed to fetch profile");
        isDataFetched.value = false;
      }
    } catch (e, st) {
      debugPrint("getUserProfile error: $e");
      debugPrint("$st");
      isDataFetched.value = false;
      CommonWidgets.showMyToastMessage("Something went wrong");
    }
  }
}
