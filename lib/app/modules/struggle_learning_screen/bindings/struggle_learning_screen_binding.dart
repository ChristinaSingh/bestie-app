import 'package:get/get.dart';

import '../controllers/struggle_learning_screen_controller.dart';

class StruggleLearningScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StruggleLearningScreenController>(
      () => StruggleLearningScreenController(),
    );
  }
}
