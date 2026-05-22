import 'package:bestie/app/data/constants/string_constants.dart';
import 'package:get/get.dart';

class ManyEnglishWordsScreenController extends GetxController {

  final count = 0.obs;




  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  String currentLevel = " ";
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments;



    final List<String> words = [
      StringConstants.wish,
      StringConstants.journey,
      StringConstants.moon,
      StringConstants.sparrow,
      StringConstants.winter,
      StringConstants.storm,
      StringConstants.task,
      StringConstants.dislike,
      StringConstants.glass,
      StringConstants.pantry,
      StringConstants.dryer,
      StringConstants.practices,
      StringConstants.width,
      StringConstants.dusk,
      StringConstants.him,
      StringConstants.truth,
      StringConstants.empty,
      StringConstants.note,
      StringConstants.cash,
      StringConstants.teen,
      StringConstants.migraine,
      StringConstants.sunset,
      StringConstants.shed,
      StringConstants.mail,
      StringConstants.message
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
    makingMistake = args["making_mistake"];
    nativeSpeaker = args["native_speaker"];
    forgotWords = args["forgot_words"];
    practiceWords = args["practice_words"];
    learningStyle = args["learning_style"] ?? "";
    currentLevel = args["currentLevel"] ?? "";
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
