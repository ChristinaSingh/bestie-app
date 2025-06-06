import 'package:get/get.dart';

import '../controllers/choose_level_screen_controller.dart';

class ChooseLevelScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseLevelScreenController>(
      () => ChooseLevelScreenController(),
    );
  }
}
