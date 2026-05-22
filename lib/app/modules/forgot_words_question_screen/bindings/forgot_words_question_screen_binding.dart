import 'package:get/get.dart';

import '../controllers/forgot_words_question_screen_controller.dart';

class ForgotWordsQuestionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotWordsQuestionScreenController>(
      () => ForgotWordsQuestionScreenController(),
    );
  }
}
