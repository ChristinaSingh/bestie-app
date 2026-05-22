import 'package:get/get.dart';

import '../controllers/practice_english_screen_controller.dart';

class PracticeEnglishScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PracticeEnglishScreenController>(
      () => PracticeEnglishScreenController(),
    );
  }
}
