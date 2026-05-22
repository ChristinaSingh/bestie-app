import 'package:get/get.dart';

import '../../../data/constants/icons_constant.dart';

class MotivatedScreenController extends GetxController {
  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  String currentLevel = " ";
  String struggleLevel = " ";
  String studyDaily = " ";
  List<String> selectionWord = [];
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments;

  final count = 0.obs;
  RxInt currentStep = 16.obs;
  final int totalSteps = 18;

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
    struggleLevel = args["stuggle_time"] ?? "";
    selectionWord = args["selectionWord"] is List
        ? List<String>.from(args["selectionWord"] as List)
        : <String>[];
    studyDaily = args["studyDaily"] ?? "";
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
