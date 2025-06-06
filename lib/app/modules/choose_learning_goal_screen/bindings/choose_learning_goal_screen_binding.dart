import 'package:get/get.dart';

import '../controllers/choose_learning_goal_screen_controller.dart';

class ChooseLearningGoalScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseLearningGoalScreenController>(
      () => ChooseLearningGoalScreenController(),
    );
  }
}
