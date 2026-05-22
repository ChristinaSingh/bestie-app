import 'package:get/get.dart';

import '../controllers/study_daily_screen_controller.dart';

class StudyDailyScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudyDailyScreenController>(
      () => StudyDailyScreenController(),
    );
  }
}
