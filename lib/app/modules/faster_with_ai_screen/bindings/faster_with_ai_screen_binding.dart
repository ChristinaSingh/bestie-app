import 'package:get/get.dart';

import '../controllers/faster_with_ai_screen_controller.dart';

class FasterWithAiScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FasterWithAiScreenController>(
      () => FasterWithAiScreenController(),
    );
  }
}
