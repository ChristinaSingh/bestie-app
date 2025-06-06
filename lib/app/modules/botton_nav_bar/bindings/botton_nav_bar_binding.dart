import 'package:bestie/app/modules/book_screen/controllers/book_screen_controller.dart';
import 'package:bestie/app/modules/chat_screen/controllers/chat_screen_controller.dart';
import 'package:bestie/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:bestie/app/modules/profile_screen/controllers/profile_screen_controller.dart';
import 'package:get/get.dart';

import '../controllers/botton_nav_bar_controller.dart';

class BottonNavBarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottonNavBarController>(
      () => BottonNavBarController(),
    );
    Get.lazyPut<HomeScreenController>(
          () => HomeScreenController(),
    );
    Get.lazyPut<BookScreenController>(
          () => BookScreenController(),
    );
    Get.lazyPut<ChatScreenController>(
          () => ChatScreenController(),
    );
    Get.lazyPut<ProfileScreenController>(
          () => ProfileScreenController(),
    );

  }
}
