import 'package:get/get.dart';

import '../controllers/intermediate_words_screen_controller.dart';

class IntermediateWordsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IntermediateWordsScreenController>(
      () => IntermediateWordsScreenController(),
    );
  }
}
