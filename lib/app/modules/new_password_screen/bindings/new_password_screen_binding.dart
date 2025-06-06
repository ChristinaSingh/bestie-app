import 'package:get/get.dart';

import '../controllers/new_password_screen_controller.dart';

class NewPasswordScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewPasswordScreenController>(
      () => NewPasswordScreenController(),
    );
  }
}
