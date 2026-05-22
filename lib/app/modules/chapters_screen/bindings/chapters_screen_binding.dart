import 'package:get/get.dart';

import '../controllers/chapters_screen_controller.dart';

class ChaptersScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChaptersScreenController>(
      () => ChaptersScreenController(),
    );
  }
}
