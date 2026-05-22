import 'package:get/get.dart';

import '../../../data/constants/icons_constant.dart';

class StruggleLearningScreenController extends GetxController {
  final count = 0.obs;

  RxInt currentStep = 14.obs;
  final int totalSteps = 18;

  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  String currentLevel = " ";
  List<String> selectionWord = [];
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments;

  var emojis = [
    {
      'image': IconConstants.icSmile,
      'label': 'good',
    },
    {
      'image': IconConstants.icEmoji,
      'label': 'average',
    },
    {
      'image': IconConstants.icEmoji3,
      'label': 'not_happy',
    },
    {
      'image': IconConstants.icEmojiThumb,
      'label': 'thumb',
    },
  ].obs;

  RxInt selectedEmoji = (-1).obs;

  @override
  void onInit() {
    super.onInit();
    makingMistake = args["making_mistake"];
    nativeSpeaker = args["native_speaker"];
    forgotWords = args["forgot_words"];
    practiceWords = args["practice_words"];
    learningStyle = args["learning_style"] ?? "";
    currentLevel = args["currentLevel"] ?? "";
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
