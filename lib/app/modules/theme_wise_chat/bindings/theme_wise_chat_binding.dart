import 'package:get/get.dart';

import '../controllers/theme_wise_chat_controller.dart';

class ThemeWiseChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThemeWiseChatController>(
      () => ThemeWiseChatController(),
    );
  }
}
