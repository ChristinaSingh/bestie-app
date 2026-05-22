import 'package:get/get.dart';

import '../controllers/lessons_screen_controller.dart';

class LessonsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LessonsScreenController>(
      () => LessonsScreenController(),
    );
  }
}
