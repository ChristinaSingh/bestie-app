import 'package:get/get.dart';

import '../controllers/continue_lesson_screen_controller.dart';

class ContinueLessonScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ContinueLessonScreenController>(
      () => ContinueLessonScreenController(),
    );
  }
}
