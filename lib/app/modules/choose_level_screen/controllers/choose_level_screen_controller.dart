import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/apis/api_constants/api_key_constants.dart';

class ChooseLevelScreenController extends GetxController {
  var selectedLevel = ''.obs;

  void selectLevel(String level) {
    selectedLevel.value = level;
  }

  Future<void> persistSelectedLevel() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(ApiKeyConstants.learningLevel, selectedLevel.value);
  }

  final count = 0.obs;
  @override
  void onInit() {
    final args = Get.arguments is Map<String, dynamic>
        ? Map<String, dynamic>.from(Get.arguments as Map<String, dynamic>)
        : <String, dynamic>{};
    final level = (args[ApiKeyConstants.learningLevel] ?? '').toString().trim();
    if (level.isNotEmpty && level.toLowerCase() != 'string') {
      selectedLevel.value = level;
    }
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
