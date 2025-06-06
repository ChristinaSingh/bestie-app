import 'package:get/get.dart';

class ChooseLearningGoalScreenController extends GetxController {
  var selectedGoal = 'Travel'.obs;

  void selectGoal(String goal) {
    selectedGoal.value = goal;
  }

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
