import 'package:get/get.dart';

import '../controllers/learning_style_screen_controller.dart';

class LearningStyleScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LearningStyleScreenController>(
      () => LearningStyleScreenController(),
    );
  }
}
