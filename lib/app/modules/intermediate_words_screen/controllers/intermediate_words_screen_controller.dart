import 'package:get/get.dart';

import '../../../data/constants/string_constants.dart';

class IntermediateWordsScreenController extends GetxController {

  final count = 0.obs;

  final List<String> words = [
    StringConstants.accept,
    StringConstants.upgrade,
    StringConstants.storm,
    StringConstants.rug,
    StringConstants.cut,
    StringConstants.courage,
    StringConstants.influencer,
    StringConstants.rage,
    StringConstants.illness,
    StringConstants.explore,
    StringConstants.wisdom,
    StringConstants.bias,
    StringConstants.chimney,
    StringConstants.bishop,
    StringConstants.goal,
    StringConstants.guineaPig,
    StringConstants.smock,
    StringConstants.fee,
    StringConstants.kindness,
    StringConstants.commitment,
    StringConstants.crash,
    StringConstants.garden,
    StringConstants.foam,
    StringConstants.suds,
    StringConstants.endurance,
    StringConstants.theory,
    StringConstants.gasoline,
    StringConstants.joy,
    StringConstants.charm,
    StringConstants.melt,
    StringConstants.freedom,
    StringConstants.scholarly,
    StringConstants.grown,
    StringConstants.goodwill,
    StringConstants.sacred,
  ];

  final RxSet<String> selectedWords = <String>{}.obs;

  void toggleWord(String word){
    if(selectedWords.contains(word)){
      selectedWords.remove(word);
    } else {
      selectedWords.add(word);
    }
  }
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
