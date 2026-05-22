import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class LoaderScreenController extends GetxController {
  String makingMistake = " ";
  String nativeSpeaker = " ";
  String forgotWords = " ";
  String practiceWords = " ";
  String learningStyle = " ";
  String currentLevel = " ";
  String struggleLevel = " ";
  String studyDaily = " ";
  String motivated = " ";
  List<String> selectionWord = [];
  Map<String, dynamic> signUpData = {};
  final Map<String, dynamic> args = Get.arguments is Map<String, dynamic>
      ? Map<String, dynamic>.from(Get.arguments as Map<String, dynamic>)
      : <String, dynamic>{};

  RxBool inAsyncCall = false.obs;
  final registeredUserId = ''.obs;

  final count = 0.obs;
  RxDouble progress = 0.0.obs;

  void simulateProgress() async {
    for (int i = 0; i <= 100; i++) {
      await Future.delayed(const Duration(milliseconds: 50));
      progress.value = i.toDouble();
    }
  }

  @override
  void onInit() {
    super.onInit();
    makingMistake = args["making_mistake"] ?? "";
    nativeSpeaker = args["native_speaker"] ?? "";
    forgotWords = args["forgot_words"] ?? "";
    practiceWords = args["practice_words"] ?? "";
    learningStyle = args["learning_style"] ?? "";
    currentLevel = args["currentLevel"] ?? "";
    struggleLevel = args["stuggle_time"] ?? "";
    selectionWord = args["selectionWord"] is List
        ? List<String>.from(args["selectionWord"] as List)
        : <String>[];
    studyDaily = args["studyDaily"] ?? "";
    motivated = args["motivated"] ?? "";
    signUpData = args["signUpData"] is Map<String, dynamic>
        ? Map<String, dynamic>.from(args["signUpData"] as Map<String, dynamic>)
        : <String, dynamic>{};
    simulateProgress();
    _prepareAndSubmit();
  }

  String get normalizedCountryCode {
    final dynamic rawCode = signUpData[ApiKeyConstants.countryCode];
    final String cleaned =
        (rawCode ?? '91').toString().replaceAll('+', '').trim();
    return cleaned.isEmpty ? '91' : cleaned;
  }

  String get displayCountryCode => '+$normalizedCountryCode';

  String get normalizedPhone => (signUpData[ApiKeyConstants.phoneNumber] ?? '')
      .toString()
      .replaceAll(RegExp(r'[^0-9]'), '');

  String get signupIdentifier {
    final directIdentifier =
        (signUpData[ApiKeyConstants.identifier] ?? '').toString().trim();
    if (directIdentifier.isNotEmpty) {
      return directIdentifier;
    }
    final email = (signUpData[ApiKeyConstants.email] ?? '').toString().trim();
    if (email.isNotEmpty) {
      return email;
    }
    if (normalizedPhone.isEmpty) {
      return '';
    }
    final dialDigits = normalizedCountryCode;
    if (dialDigits.isNotEmpty &&
        normalizedPhone.startsWith(dialDigits) &&
        normalizedPhone.length > dialDigits.length + 4) {
      return '+$normalizedPhone';
    }
    return '+$dialDigits$normalizedPhone';
  }

  String get otpCountryCode =>
      signupIdentifier.contains('@') ? 'string' : displayCountryCode;

  Map<String, dynamic> get thanksScreenArgs => {
        ApiKeyConstants.userId: registeredUserId.value,
      };

  // final body = {
  //   "user_id": userId, // from signUp or login
  //   "screen1_emoji": controller.makingMistake,
  //   "screen2_emoji": controller.nativeSpeaker,
  //   "screen3_emoji": controller.forgotWords,
  //   "screen4_emoji": controller.practiceWords,
  //   "screen5_option": controller.learningStyle,
  //   "screen6_text": controller.currentLevel,
  //   "screen7_text": controller.studyDaily,
  //   "screen8_option": controller.stuggle_time,
  //   "screen9_words": controller.selectionWord.toList(),
  //   "screen10_words": controller.selectionWord.toList(), // if required
  //   "screen11_emoji": controller.motivated,
  //   "screen12_option": controller.studyDaily,
  //   "screen13_value": 0,
  //   "screen14_text": controller.signUpData["learning_level"],
  // };

  Future<void> _prepareAndSubmit() async {
    inAsyncCall.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final pendingUserId =
          (prefs.getString(ApiKeyConstants.pendingUserId) ?? '').trim();
      final argUserId = (args[ApiKeyConstants.userId] ?? '').toString().trim();
      registeredUserId.value =
          pendingUserId.isNotEmpty ? pendingUserId : argUserId;

      if (registeredUserId.value.isEmpty) {
        CommonWidgets.showMyToastMessage(
          'Account session missing. Please sign up again.',
        );
        return;
      }
      await submitFinalResult(registeredUserId.value);
    } catch (e, stackTrace) {
      debugPrint('Error in _prepareAndSubmit: $e');
      debugPrint('$stackTrace');
    } finally {
      inAsyncCall.value = false;
    }
  }

  Future<void> submitFinalResult(String userId) async {
    // Build the body from collected GetX variables
    final body = {
      "user_id": userId,
      "screen1_emoji": makingMistake,
      "screen2_emoji": nativeSpeaker,
      "screen3_emoji": forgotWords,
      "screen4_emoji": practiceWords,
      "screen5_option": learningStyle,
      "screen6_text": currentLevel,
      "screen7_text": studyDaily,
      "screen8_option": struggleLevel,
      "screen9_words": selectionWord,
      "screen10_words": selectionWord,
      "screen11_emoji": motivated,
      "screen12_option": studyDaily,
      "screen13_value": 0,
      "screen14_text": signUpData["learning_level"],
    };

    simulateProgress(); // Start progress bar

    final result = await ApiMethods.quizFinalResult(bodyParams: body);

    if (result != null && result.status == "1") {
      print("🔥 ANALYSIS SUCCESS: ${result.analysis?.feedback}");
      await OnboardingFlowManager.saveProgress(
        nextRoute: Routes.THANKSFOR_SHARING_SCREEN,
        data: thanksScreenArgs,
      );
    } else {
      print("❌ FAILED TO SAVE QUIZ DATA");
    }
  }

  void increment() => count.value++;
}
