import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_chapter_content_model.dart';

class LessonsDetailsScreenController extends GetxController {
  final inAsyncCall = false.obs;
  final chapterContentModel = Rxn<ChapterResult>();
  RxString count = "0".obs ;
  final RxList<ContentItem> contentItems = <ContentItem>[].obs;

  late final String lessonId;
  late final String chapterTitle;

  final PageController pageController = PageController();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    lessonId = args['lessonId'] ?? '';
    chapterTitle = args['chapterTitle'] ?? '';

    if (lessonId.isEmpty || chapterTitle.isEmpty) {
      debugPrint("Missing arguments: lessonId or chapterTitle");
      CommonWidgets.showMyToastMessage("Missing lesson or chapter data");
      return;
    }

    Future.delayed(Duration.zero, () {
      final context = Get.context;
      if (context != null) {
        fetchChapterContent(context);
      }
    });
  }

  Future<void> fetchChapterContent(BuildContext context) async {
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
        ApiKeyConstants.chapterTitle: chapterTitle,
      };

      final response = await ApiMethods.getChaptersContentApi(
        context: context,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        chapterContentModel.value = response.result;

        final List<ContentItem> items = response.result?.content ?? [];

        contentItems.assignAll(items);

      } else {
        CommonWidgets.showMyToastMessage(
          response?.message ?? "Failed to load chapter content",
        );
      }
    } catch (e, stackTrace) {
      debugPrint("Error in fetchChapterContent: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage("Something went wrong");
    } finally {
      inAsyncCall.value = false;
    }
  }
}
