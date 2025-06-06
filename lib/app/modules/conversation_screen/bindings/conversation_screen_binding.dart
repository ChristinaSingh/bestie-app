import 'package:get/get.dart';

import '../controllers/conversation_screen_controller.dart';

class ConversationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConversationScreenController>(
      () => ConversationScreenController(),
    );
  }
}
