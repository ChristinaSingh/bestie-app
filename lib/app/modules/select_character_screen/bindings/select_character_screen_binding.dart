import 'package:get/get.dart';

import '../controllers/select_character_screen_controller.dart';

class SelectCharacterScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelectCharacterScreenController>(
      () => SelectCharacterScreenController(),
    );
  }
}
