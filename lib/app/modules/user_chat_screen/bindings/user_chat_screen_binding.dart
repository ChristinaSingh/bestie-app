import 'package:get/get.dart';

import '../controllers/user_chat_screen_controller.dart';

class UserChatScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserChatScreenController>(
      () => UserChatScreenController(),
    );
  }
}
