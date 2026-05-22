import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/onboarding_flow_manager.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/registration_quiz_result_model.dart';
import '../../../routes/app_pages.dart';

class ThanksforSharingScreenController extends GetxController {
  final count = 0.obs;
  final inAsyncCall = false.obs;
  final errorMessage = ''.obs;
  final userId = ''.obs;
  final registrationData = Rxn<RegistrationQuizResultData>();

  @override
  void onInit() {
    loadRegistrationResults();
    super.onInit();
  }

  Future<void> loadRegistrationResults() async {
    inAsyncCall.value = true;
    errorMessage.value = '';

    try {
      userId.value = await _resolveUserId();
      if (userId.value.isEmpty) {
        errorMessage.value = 'Could not find user profile. Please try again.';
        return;
      }

      print("Fetching registration quiz results for userId: ${userId.value}");

      final response =
          await ApiMethods.getRegistrationQuizResults(userId: userId.value);

      if (response != null &&
          response.status == '1' &&
          response.result != null) {
        registrationData.value = response.result;
      } else {
        errorMessage.value =
            response?.message ?? 'Could not load your learning summary.';
      }
    } catch (_) {
      print("Fetching registration quiz results for userId: ${userId.value}");
      errorMessage.value = 'Something went wrong. Please retry.';
    } finally {
      inAsyncCall.value = false;
    }
  }

  Future<String> _resolveUserId() async {
    final dynamic args = Get.arguments;
    if (args is Map<String, dynamic>) {
      final fromArgs = (args[ApiKeyConstants.userId] ?? '').toString().trim();
      if (fromArgs.isNotEmpty) {
        return fromArgs;
      }
    } else if (args is String && args.trim().isNotEmpty) {
      return args.trim();
    }

    final prefs = await SharedPreferences.getInstance();
    return (prefs.getString(ApiKeyConstants.userId) ?? '').trim();
  }

  RegistrationAnalysis? get analysis => registrationData.value?.analysis;

  RegistrationLearningProfile? get learningProfile =>
      registrationData.value?.learningProfile;

  List<String> get strengths => registrationData.value?.strengths ?? <String>[];

  List<String> get areasToImprove =>
      registrationData.value?.areasToImprove ?? <String>[];

  List<MapEntry<String, RegistrationResponseItem>> get responseEntries {
    final entries = registrationData.value?.responses.entries.toList() ??
        <MapEntry<String, RegistrationResponseItem>>[];

    entries.sort((a, b) => _screenOrder(a.key).compareTo(_screenOrder(b.key)));
    return entries;
  }

  int _screenOrder(String key) {
    final match = RegExp(r'\d+').firstMatch(key);
    if (match == null) {
      return 999;
    }
    return int.tryParse(match.group(0) ?? '') ?? 999;
  }

  Future<void> completeFlowAndGoToLogin() async {
    await OnboardingFlowManager.markCompleted();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(ApiKeyConstants.pendingUserId);
    Get.offAllNamed(Routes.LOGIN_SCREEN);
  }

  void increment() => count.value++;
}
