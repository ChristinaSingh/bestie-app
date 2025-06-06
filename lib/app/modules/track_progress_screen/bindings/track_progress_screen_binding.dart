import 'package:get/get.dart';

import '../controllers/track_progress_screen_controller.dart';

class TrackProgressScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrackProgressScreenController>(
      () => TrackProgressScreenController(),
    );
  }
}
