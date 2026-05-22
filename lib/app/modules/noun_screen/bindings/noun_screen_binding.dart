import 'package:get/get.dart';

import '../controllers/noun_screen_controller.dart';

class NounScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NounScreenController>(
      () => NounScreenController(),
    );
  }
}
