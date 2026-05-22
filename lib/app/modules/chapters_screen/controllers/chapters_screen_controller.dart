import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_chapters_model.dart';

class ChaptersScreenController extends GetxController {
  final count = 0.obs;

  RxBool inAsyncCall = false.obs;
  RxList<Chapter> userChapters = <Chapter>[].obs;

  String lessonId = '';
  String lessonTitle = '';

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      lessonId = Get.arguments['lessonId'] ?? '';
      lessonTitle = Get.arguments['lessonTitle'] ?? '';
      fetchUserChapters(Get.context!);
    }
  }

  /// Fetch chapters using lessonId
  Future<void> fetchUserChapters(BuildContext context) async {
    inAsyncCall.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString(ApiKeyConstants.userId);
      if (userId == null || userId.isEmpty) {
        CommonWidgets.showMyToastMessage("User ID not found");
        return;
      }

      final bodyParams = {
        ApiKeyConstants.userId: userId,
        ApiKeyConstants.lessonId: lessonId,
      };

      final response = await ApiMethods.getUserChaptersApi(
        context: context,
        bodyParams: bodyParams,
      );
      if (response != null && response.status == "1") {
        CommonWidgets.showMyToastMessage(
            response.message ?? "Chapters fetched");
        userChapters.value = response.result?.chapters ?? [];
      } else {
        CommonWidgets.showMyToastMessage(
            response?.message ?? "Failed to load chapters");
      }
    } catch (e, stackTrace) {
      debugPrint("Error in fetchUserChapters: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage("Something went wrong");
    } finally {
      inAsyncCall.value = false;
    }
  }
}
