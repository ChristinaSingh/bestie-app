import 'package:get/get.dart';

import '../controllers/current_level_screen_controller.dart';

class CurrentLevelScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CurrentLevelScreenController>(
      () => CurrentLevelScreenController(),
    );
  }
}
