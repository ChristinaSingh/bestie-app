import 'package:get/get.dart';

import '../controllers/motivated_screen_controller.dart';

class MotivatedScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MotivatedScreenController>(
      () => MotivatedScreenController(),
    );
  }
}
