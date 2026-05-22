import 'package:get/get.dart';

import '../controllers/lessons_details_screen_controller.dart';

class LessonsDetailsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LessonsDetailsScreenController>(
      () => LessonsDetailsScreenController(),
    );
  }
}
