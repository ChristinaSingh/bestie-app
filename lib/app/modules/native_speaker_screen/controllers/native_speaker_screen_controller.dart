import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:get/get.dart';

class NativeSpeakerScreenController extends GetxController {
  final Map<String, dynamic> args = Get.arguments;

  String makingMistake = " ";
  Map<String, dynamic> signUpData = {};

  final count = 0.obs;
  RxInt currentStep = 6.obs;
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
