import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class UnderstandNativeSpeakerScreenController extends GetxController {
  // Selected emoji index (-1 means none selected)
  var selectedEmoji = (-1).obs;

  // Emoji list for this screen
  List<String> emojis = ["😊", "😐", "😟", "👍"];

  // Function to select an emoji
  void selectEmoji(int index) {
    selectedEmoji.value = index;
  }

  // Function to handle continue button tap
  void onContinue() {
    if (selectedEmoji.value == -1) {
      Get.snackbar("Oops!", "Please select an emoji before continuing.");
      return;
    }
    // Print the selected emoji or navigate to next screen
    print("Selected Emoji: ${emojis[selectedEmoji.value]}");
    // Example navigation:
    // Get.toNamed('/nextScreen');
    Get.toNamed(Routes.FORGOT_WORDS_QUESTION_SCREEN) ;
  }

  // Optional counter (if needed)
  final count = 0.obs;
  void increment() => count.value++;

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
}
