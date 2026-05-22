import 'package:get/get.dart';

import '../controllers/tarnslation_quision_screen_controller.dart';

class TarnslationQuisionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TarnslationQuisionScreenController>(
      () => TarnslationQuisionScreenController(),
    );
  }
}
