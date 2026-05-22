import 'package:get/get.dart';

import '../controllers/understand_native_speaker_screen_controller.dart';

class UnderstandNativeSpeakerScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UnderstandNativeSpeakerScreenController>(
      () => UnderstandNativeSpeakerScreenController(),
    );
  }
}
