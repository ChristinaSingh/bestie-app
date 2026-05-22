import 'package:get/get.dart';

import '../controllers/making_mistake_screen_controller.dart';

class MakingMistakeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MakingMistakeScreenController>(
      () => MakingMistakeScreenController(),
    );
  }
}
