import 'package:get/get.dart';

import '../controllers/many_english_words_screen_controller.dart';

class ManyEnglishWordsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManyEnglishWordsScreenController>(
      () => ManyEnglishWordsScreenController(),
    );
  }
}
