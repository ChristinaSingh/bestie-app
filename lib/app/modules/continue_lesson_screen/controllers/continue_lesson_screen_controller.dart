// import 'package:bestie/app/data/apis/api_models/lesson_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../common/common_widgets.dart';
// import '../../../data/apis/api_constants/api_key_constants.dart';
// import '../../../data/apis/api_methods/api_methods.dart';
// import '../../../data/apis/api_models/get_lessons.dart';
// import '../../../routes/app_pages.dart';
//
// class ContinueLessonScreenController extends GetxController {
//   final count = 0.obs;
//   final showLoading = false.obs;
//   RxList<Map<String, dynamic>> lessons = <Map<String, dynamic>>[].obs;
//
//   var selectedLevel = 'Beginner'.obs;
//
//   void selectLevel(String level) {
//     selectedLevel.value = level;
//   }
//   // void navigateToPage(int index){
//   //   switch(index){
//   //     case 0:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //
//   //     case 1:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 2:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 3:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 4:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 5:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 6 :
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 7:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 8:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 9:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 10:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 11:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 12:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 13:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 14:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 15:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 16:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 17:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     case 18:
//   //       Get.toNamed(Routes.NOUN_SCREEN);
//   //       break;
//   //     default:
//   //       break;
//   //   }
//   // }
//
//   Future<void> fetchLessons() async {
//     // पहले Internet चेक करो
//     if (await CommonWidgets.internetConnectionCheckerMethod()) {
//       showLoading.value = true;
//
//       try {
//         // SharedPreferences से userId लो
//         SharedPreferences sp = await SharedPreferences.getInstance();
//         String? savedUserId = sp.getString(ApiKeyConstants.userId);
//
//         if (savedUserId == null || savedUserId.isEmpty) {
//           CommonWidgets.showMyToastMessage("User ID not found");
//           return;
//         }
//
//         // BodyParams तैयार करो
//         Map<String, String> bodyParams = {
//           ApiKeyConstants.userId: savedUserId,
//           ApiKeyConstants.title: "", // अगर title की ज़रूरत है तो यहाँ pass करो
//         };
//
//         print("Check data :--------- $bodyParams");
//
//         // API call करो
//         LessonModel? lessonModel = await ApiMethods.lesson(
//           context: Get.context!, // अगर आपकी ApiMethods में context चाहिए
//           bodyParams: bodyParams,
//         );
//
//         // Response चेक करो
//         if (lessonModel != null && lessonModel.status != '0') {
//           // Lesson list assign करो
//           lessons.value =
//               lessonModel.lessons?.map((e) => e.toJson()).toList() ?? [];
//
//           CommonWidgets.showMyToastMessage("Lessons loaded successfully");
//         } else {
//           CommonWidgets.showMyToastMessage(
//             lessonModel?.status == '0'
//                 ? "No lessons found"
//                 : "Something went wrong",
//           );
//         }
//       } catch (e) {
//         CommonWidgets.showMyToastMessage("Something went wrong: $e");
//       } finally {
//         showLoading.value = false;
//       }
//     } else {
//       CommonWidgets.showMyToastMessage("No internet connection");
//     }
//   }
//
// }
//
//
//
//
//
//
//
//   // final inAsyncCall = false.obs;
//
//   // RxList<Lessons> userLessons = <Lessons>[].obs;
//
//   @override
//   void onInit() {
//     fetchUserLessons(Get.context!) ;
//     super.onInit();
//
//   }
//
//   @override
//   void onReady() {
//     super.onReady();
//   }
//
//   @override
//   void onClose() {
//     super.onClose();
//   }
//
//   void increment() => count.value++;
//
//   // Future<GetUserLessonsModel?> fetchUserLessons(BuildContext context) async {
//   //   inAsyncCall.value = true;
//   //   try {
//   //     final prefs = await SharedPreferences.getInstance();
//   //     final userId = prefs.getString(ApiKeyConstants.userId);
//   //     if (userId == null || userId.isEmpty) {
//   //       CommonWidgets.showMyToastMessage("User ID not found");
//   //       inAsyncCall.value = false;
//   //       return null;
//   //     }
//   //
//   //     final bodyParams = {
//   //       ApiKeyConstants.userId: userId,
//   //     };
//   //
//   //     final response = await ApiMethods.getUserLessonsApi(
//   //       context: context,
//   //       bodyParams: bodyParams,
//   //     );
//   //
//   //     if (response != null && response.status == "1") {
//   //       CommonWidgets.showMyToastMessage(
//   //           response.message ?? "Lessons fetched successfully");
//   //       userLessons.value = response.result?.lessons ?? [];
//   //       print(userLessons.map((e) => e.description).toList());
//   //     } else {
//   //       CommonWidgets.showMyToastMessage(
//   //           response?.message ?? "Failed to fetch lessons");
//   //     }
//   //
//   //     return response;
//   //   } catch (e, stackTrace) {
//   //     debugPrint("Error in fetchUserLessons: $e");
//   //     debugPrint("$stackTrace");
//   //     CommonWidgets.showMyToastMessage("Something went wrong");
//   //     return null;
//   //   } finally {
//   //     inAsyncCall.value = false;
//   //   }
//   // }
// }

import 'package:bestie/app/data/apis/api_models/lesson_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class ContinueLessonScreenController extends GetxController {
  final count = 0.obs;
  final showLoading = false.obs;
  List<Lessons> lessons = [];

  String userId = '';

  var selectedLevel = 'Beginner'.obs;

  void selectLevel(String level) {
    selectedLevel.value = level;
  }

  var selectedIndex = (-1).obs;

  void selectIndex(int index) {
    selectedIndex.value = index;
  }

  Future<void> fetchLessons() async {
    showLoading.value = true;

    try {
      Map<String, String> bodyParams = {
        ApiKeyConstants.userId: userId,
      };

      print("Check data : $bodyParams");

      LessonModel? lessonModel = await ApiMethods.getContinueLesson(
        context: Get.context!,
        bodyParams: bodyParams,
      );

      if (lessonModel != null && lessonModel.status != '0') {
        lessons = lessonModel.lessons ?? [];
      } else {
        CommonWidgets.showMyToastMessage(
          lessonModel?.status == '0'
              ? "No lessons found"
              : "Something went wrong",
        );
      }
    } catch (e) {
      CommonWidgets.showMyToastMessage("Something went wrong: $e");
    } finally {
      showLoading.value = false;
    }
  }

  // void navigateToPage(Lessons lesson) {
  //   String title = (lesson.title ?? "").toLowerCase();
  //
  //   if (title.contains("noun")) {
  //     Get.toNamed(Routes.NOUN_SCREEN, arguments: lesson);
  //   } else if (title.contains("pronoun")) {
  //     // Get.toNamed(Routes.PRONOUN_SCREEN, arguments: lesson);
  //   }
  //   else {
  //     // Default screen
  //   }
  // }

  Future<void> navigateToPage(Lessons lesson) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_lesson_id', lesson.id?.toString() ?? '');
    await prefs.setString('last_lesson_route', 'continue_lesson');
    await prefs.setInt('last_lesson_question', 0);
    await prefs.setString(
      'last_lesson_updated_at',
      DateTime.now().toIso8601String(),
    );

    Get.toNamed(
      Routes.NOUN_SCREEN,
      arguments: {"lessonId": lesson.id.toString()},
    );
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    SharedPreferences sp = await SharedPreferences.getInstance();
    userId = sp.getString(ApiKeyConstants.userId) ?? '';
    fetchLessons();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
