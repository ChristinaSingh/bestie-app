import 'package:get/get.dart';

import '../controllers/choose_level_new_screen_controller.dart';

class ChooseLevelNewScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseLevelNewScreenController>(
      () => ChooseLevelNewScreenController(),
    );
  }
}
