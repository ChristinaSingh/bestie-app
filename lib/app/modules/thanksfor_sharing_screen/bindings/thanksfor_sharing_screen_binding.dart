import 'package:get/get.dart';

import '../controllers/thanksfor_sharing_screen_controller.dart';

class ThanksforSharingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThanksforSharingScreenController>(
      () => ThanksforSharingScreenController(),
    );
  }
}
