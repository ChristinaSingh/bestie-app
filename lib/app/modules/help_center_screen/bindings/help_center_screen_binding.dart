import 'package:get/get.dart';

import '../controllers/help_center_screen_controller.dart';

class HelpCenterScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HelpCenterScreenController>(
      () => HelpCenterScreenController(),
    );
  }
}
