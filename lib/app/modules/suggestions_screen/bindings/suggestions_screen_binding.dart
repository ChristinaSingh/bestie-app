import 'package:get/get.dart';

import '../controllers/suggestions_screen_controller.dart';

class SuggestionsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SuggestionsScreenController>(
      () => SuggestionsScreenController(),
    );
  }
}
