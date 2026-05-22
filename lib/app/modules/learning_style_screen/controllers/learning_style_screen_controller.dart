import 'package:get/get.dart';

class LearningStyleScreenController extends GetxController {
  final count = 0.obs;
  RxInt currentStep = 9.obs;
  final int totalSteps = 18;

  final Map<String, dynamic> args = Get.arguments;

  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  Map<String, dynamic> signUpData = {};

  var selectedLevel = ''.obs;

  void selectLevel(String level) {
    selectedLevel.value = level;
  }

  @override
  void onInit() {
    super.onInit();
    makingMistake = args["making_mistake"];
    nativeSpeaker = args["native_speaker"];
    forgotWords = args["forgot_words"];
    practiceWords = args["practice_words"];
    signUpData = args["signUpData"];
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
