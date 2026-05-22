import 'package:get/get.dart';

import '../controllers/lesson_ai_screen_controller.dart';

class LessonAiScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LessonAiScreenController>(
      () => LessonAiScreenController(),
    );
  }
}
