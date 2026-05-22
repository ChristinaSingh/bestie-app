import 'package:get/get.dart';

class StudyDailyScreenController extends GetxController {
  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  String currentLevel = " ";
  String struggleLevel = " ";
  List<String> selectionWord = [];
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments;

  final count = 0.obs;

  RxInt currentStep = 15.obs;
  final int totalSteps = 18;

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
    learningStyle = args["learning_style"] ?? "";
    currentLevel = args["currentLevel"] ?? "";
    struggleLevel = args["stuggle_time"] ?? "";
    selectionWord = args["selectionWord"] is List
        ? List<String>.from(args["selectionWord"] as List)
        : <String>[];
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
