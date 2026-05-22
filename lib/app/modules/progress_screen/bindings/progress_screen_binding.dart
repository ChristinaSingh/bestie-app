import 'package:get/get.dart';

import '../controllers/progress_screen_controller.dart';

class ProgressScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProgressScreenController>(
      () => ProgressScreenController(),
    );
  }
}
