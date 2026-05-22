import 'package:get/get.dart';

import '../controllers/native_speaker_screen_controller.dart';

class NativeSpeakerScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NativeSpeakerScreenController>(
      () => NativeSpeakerScreenController(),
    );
  }
}
