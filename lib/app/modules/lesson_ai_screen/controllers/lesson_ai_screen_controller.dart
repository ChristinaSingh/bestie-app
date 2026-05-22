import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_lesson_ai_model.dart';
import '../../../data/apis/api_models/start_ai_lesson_model.dart';
import '../../../routes/app_pages.dart';

class LessonAiScreenController extends GetxController {
  final showLoading = false.obs;

  String userId = "";
  var selectedIndex = (-1).obs;

  void selectIndex(int index) {
    selectedIndex.value = index;
  }

  Future<void> navigateToPage(Lessons lesson) async {
    final String lessonId = lesson.lessonId?.toString() ?? '';

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_lesson_id', lessonId.toString());
    await prefs.setString('last_lesson_route', 'translation_quiz');
    await prefs.setInt('last_lesson_question', 0);
    await prefs.setString(
      'last_lesson_updated_at',
      DateTime.now().toIso8601String(),
    );
    // startLesson(
    //   userId: userId,
    //   lessonId: id.toString(),
    // );

    Get.toNamed(
      Routes.TARNSLATION_QUISION_SCREEN,
      arguments: {"lessonId": lessonId},
    );
  }

  List<Lessons> lessons = [];

  final count = 0.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString(ApiKeyConstants.userId) ?? "";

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

  Future<void> startLesson({
    required String userId,
    required String lessonId,
  }) async {
    try {
      Map<String, String> bodyParams = {
        ApiKeyConstants.userId: userId,
        ApiKeyConstants.lessonId: lessonId,
      };

      print("Calling quizAnswer API with: $bodyParams");

      StartAiLessonModel? startAiLessonModel = await ApiMethods.statAiApi(
        context: Get.context!,
        bodyParams: bodyParams,
      );

      if (startAiLessonModel?.status != "0") {
        increment();
      } else {
        print("QuizAnswer result is null");
        CommonWidgets.showMyToastMessage("Something went wrong");
      }
    } catch (e) {
      print("Error in detailAnswer: $e");
    }
  }

  Future<void> fetchLessons() async {
    showLoading.value = true;

    try {
      GetAiLesson? getAiLesson = await ApiMethods.getLessonAi(
        context: Get.context!,
      );

      if (getAiLesson != null && getAiLesson.lessons != null) {
        lessons = getAiLesson.lessons ?? [];
      } else {
        CommonWidgets.showMyToastMessage(
          getAiLesson?.lessons == null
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

  // Future<void> startLesson({
  //   required String userId,
  //   required String lessonId,
  // }) async {
  //   const String apiUrl = "https://api.bestie.study/besties/lesson/start";
  //
  //   try {
  //     final response = await http.post(
  //       Uri.parse(apiUrl),
  //       headers: {
  //         'Content-Type': 'application/json',
  //       },
  //       body: jsonEncode({
  //         'user_id': userId,
  //         'lesson_id': lessonId,
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       if (data['status'] == "1") {
  //         print("✅ Lesson Started: ${data['message']}");
  //         Get.toNamed(
  //           Routes.TARNSLATION_QUISION_SCREEN,
  //           arguments: {"lessonId": lessonId},
  //         );
  //       } else {
  //         print("❌ Failed: ${data['message']}");
  //       }
  //     } else {
  //       print("⚠️ Server Error: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     print("🚨 Exception: $e");
  //   }
  // }

  void increment() => count.value++;
}
