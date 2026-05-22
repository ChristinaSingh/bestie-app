import 'package:get/get.dart';

import '../../../data/constants/icons_constant.dart';

class MakingMistakeScreenController extends GetxController {
  final count = 0.obs;
  RxInt currentStep = 5.obs;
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
