import 'package:get/get.dart';

class FasterWithAiScreenController extends GetxController {
  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments;

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    makingMistake = args["making_mistake"];
    nativeSpeaker = args["native_speaker"];
    forgotWords = args["forgot_words"];
    practiceWords = args["practice_words"];
    learningStyle = args["learning_style"] ?? "";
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
