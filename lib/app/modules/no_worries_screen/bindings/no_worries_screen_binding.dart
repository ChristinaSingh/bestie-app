import 'package:get/get.dart';

import '../controllers/no_worries_screen_controller.dart';

class NoWorriesScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NoWorriesScreenController>(
      () => NoWorriesScreenController(),
    );
  }
}
