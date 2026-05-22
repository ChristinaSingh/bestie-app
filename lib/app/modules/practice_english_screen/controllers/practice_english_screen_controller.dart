import 'package:get/get.dart';

import '../../../data/constants/icons_constant.dart';

class PracticeEnglishScreenController extends GetxController {
  final count = 0.obs;
  final Map<String, dynamic> args = Get.arguments;
  RxInt currentStep = 8.obs;
  final int totalSteps = 18;

  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  Map<String, dynamic> signUpData = {};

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
