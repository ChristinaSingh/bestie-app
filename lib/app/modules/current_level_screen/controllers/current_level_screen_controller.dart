import 'package:get/get.dart';

import '../../../common/onboarding_flow_manager.dart';
import '../../../routes/app_pages.dart';

class CurrentLevelScreenController extends GetxController {
  final count = 0.obs;
  RxInt currentStep = 12.obs;
  final int totalSteps = 18;

  var selectedLevel = ''.obs;

  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments;

  void selectLevel(String level) {
    selectedLevel.value = level;
  }

  Future<void> navigateToPage(int index) async {
    final argData = {
      "making_mistake": makingMistake,
      "native_speaker": nativeSpeaker,
      "forgot_words": forgotWords,
      "practice_words": practiceWords,
      "learning_style": learningStyle,
      "currentLevel": selectedLevel.value,
      "signUpData": signUpData,
    };

    print("argData data : $argData");
    await OnboardingFlowManager.saveProgress(
      nextRoute: Routes.MANY_ENGLISH_WORDS_SCREEN,
      data: argData,
    );
    Get.toNamed(
      Routes.MANY_ENGLISH_WORDS_SCREEN,
      arguments: argData,
    );
  }

  @override
  void onInit() {
    super.onInit();
    makingMistake = args["making_mistake"];
    nativeSpeaker = args["native_speaker"];
    forgotWords = args["forgot_words"];
    practiceWords = args["practice_words"];
    learningStyle = args["learning_style"] ?? "";
    signUpData = args["signUpData"];
    final existing = (args["currentLevel"] ?? '').toString().trim();
    if (existing.isNotEmpty) {
      selectedLevel.value = existing;
    }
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
