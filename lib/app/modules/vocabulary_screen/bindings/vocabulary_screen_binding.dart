import 'package:get/get.dart';

import '../controllers/vocabulary_screen_controller.dart';

class VocabularyScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VocabularyScreenController>(
      () => VocabularyScreenController(),
    );
  }
}
