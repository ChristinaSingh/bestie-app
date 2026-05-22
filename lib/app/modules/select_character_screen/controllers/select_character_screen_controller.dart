import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class SelectCharacterScreenController extends GetxController {
  final inAsyncCall = false.obs;
  final selectedGender = ''.obs;
  final Map<String, dynamic> args = Get.arguments is Map<String, dynamic>
      ? Map<String, dynamic>.from(Get.arguments as Map<String, dynamic>)
      : <String, dynamic>{};

  final count = 0.obs;

  void selectGender(String gender) => selectedGender.value = gender;

  @override
  void onInit() {
    final existing = (args[ApiKeyConstants.gender] ?? '').toString().trim();
    if (existing == 'male' || existing == 'female') {
      selectedGender.value = existing;
    }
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

  String _normalizePhone(String value) =>
      value.replaceAll(RegExp(r'[^0-9]'), '');

  String _resolveIdentifier(Map<String, dynamic> data) {
    final direct = (data[ApiKeyConstants.identifier] ?? '').toString().trim();
    if (direct.isNotEmpty) {
      return direct;
    }

    final email = (data[ApiKeyConstants.email] ?? '').toString().trim();
    if (email.isNotEmpty) {
      return email;
    }

    final phone =
        _normalizePhone((data[ApiKeyConstants.phoneNumber] ?? '').toString());
    if (phone.isEmpty) {
      return '';
    }
    final countryRaw =
        (data[ApiKeyConstants.countryCode] ?? '+91').toString().trim();
    final dialCode = countryRaw.replaceAll('+', '');
    if (dialCode.isNotEmpty &&
        phone.startsWith(dialCode) &&
        phone.length > dialCode.length + 4) {
      return '+$phone';
    }
    return dialCode.isNotEmpty ? '+$dialCode$phone' : '+$phone';
  }

  String _resolveOtpCountryCode(Map<String, dynamic> data, String identifier) {
    if (identifier.contains('@')) {
      return 'string';
    }
    final countryRaw =
        (data[ApiKeyConstants.countryCode] ?? '+91').toString().trim();
    if (countryRaw.isEmpty) {
      return '+91';
    }
    return countryRaw.startsWith('+') ? countryRaw : '+$countryRaw';
  }

  Future<void> registerAndContinue() async {
    if (inAsyncCall.value) {
      return;
    }
    if (selectedGender.value.isEmpty) {
      CommonWidgets.showMyToastMessage('Please select your character first.');
      return;
    }

    final signUpData = Map<String, dynamic>.from(args);
    signUpData[ApiKeyConstants.gender] = selectedGender.value;
    final identifier = _resolveIdentifier(signUpData);

    if (identifier.isEmpty) {
      CommonWidgets.showMyToastMessage('Please enter phone number or email.');
      Get.offAllNamed(Routes.SIGN_UP_SCREEN);
      return;
    }

    final bodyParams = {
      ApiKeyConstants.fullName:
          (signUpData[ApiKeyConstants.fullName] ?? '').toString().trim(),
      ApiKeyConstants.identifier: identifier,
      ApiKeyConstants.password:
          (signUpData[ApiKeyConstants.password] ?? '').toString().trim(),
      ApiKeyConstants.gender: selectedGender.value,
      ApiKeyConstants.learningGoal:
          (signUpData[ApiKeyConstants.learningGoal] ?? '').toString().trim(),
      ApiKeyConstants.learningLevel:
          (signUpData[ApiKeyConstants.learningLevel] ?? 'string')
              .toString()
              .trim(),
    };

    if ((bodyParams[ApiKeyConstants.fullName] ?? '').toString().isEmpty ||
        (bodyParams[ApiKeyConstants.password] ?? '').toString().isEmpty) {
      CommonWidgets.showMyToastMessage('Please complete sign up details.');
      Get.offAllNamed(Routes.SIGN_UP_SCREEN);
      return;
    }

    inAsyncCall.value = true;
    try {
      final response = await ApiMethods.registerUserApi(
        context: Get.context!,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == '1') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          ApiKeyConstants.pendingUserId,
          response.result?.userId ?? '',
        );
        await prefs.setString(ApiKeyConstants.gender, selectedGender.value);

        signUpData[ApiKeyConstants.identifier] = identifier;
        signUpData[ApiKeyConstants.learningLevel] =
            (signUpData[ApiKeyConstants.learningLevel] ?? 'string')
                .toString()
                .trim();

        await OnboardingFlowManager.setSignupOtpVerified(false);
        await OnboardingFlowManager.saveProgress(
          nextRoute: Routes.CHOOSE_LEVEL_SCREEN,
          data: signUpData,
        );

        CommonWidgets.showMyToastMessage(
          response.message ?? 'Registered successfully. OTP sent.',
        );

        Get.offAllNamed(
          Routes.OTP_SCREEN,
          arguments: {
            ApiKeyConstants.identifier: identifier,
            ApiKeyConstants.countryCode:
                _resolveOtpCountryCode(signUpData, identifier),
            ApiKeyConstants.otpFlow: ApiKeyConstants.otpFlowSignUp,
          },
        );
      } else {
        CommonWidgets.showMyToastMessage(
          response?.message ?? 'Registration failed',
        );
      }
    } catch (_) {
      CommonWidgets.showMyToastMessage(
          'Something went wrong. Please try again.');
    } finally {
      inAsyncCall.value = false;
    }
  }
}
