import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';

import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class ChooseLearningGoalScreenController extends GetxController {
  var selectedGoal = 'Travel'.obs;
  var inAsyncCall = false.obs;

  void selectGoal(String goal) {
    selectedGoal.value = goal;
  }

  final count = 0.obs;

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

  String _resolveIdentifier(Map<String, dynamic> formData) {
    final directIdentifier =
        (formData[ApiKeyConstants.identifier] ?? '').toString().trim();
    if (directIdentifier.isNotEmpty) {
      return directIdentifier;
    }
    final email = (formData[ApiKeyConstants.email] ?? '').toString().trim();
    if (email.isNotEmpty) {
      return email;
    }
    final phone = (formData[ApiKeyConstants.phoneNumber] ?? '')
        .toString()
        .replaceAll(RegExp(r'[^0-9]'), '')
        .trim();
    if (phone.isEmpty) {
      return '';
    }
    final countryRaw =
        (formData[ApiKeyConstants.countryCode] ?? '+91').toString().trim();
    final dialDigits = countryRaw.replaceAll('+', '').trim();
    if (dialDigits.isNotEmpty &&
        phone.startsWith(dialDigits) &&
        phone.length > dialDigits.length + 4) {
      return '+$phone';
    }
    return countryRaw.startsWith('+')
        ? '$countryRaw$phone'
        : '+$countryRaw$phone';
  }

  String _resolveOtpCountryCode(
      Map<String, dynamic> formData, String identifier) {
    if (identifier.contains('@')) {
      return 'string';
    }
    final raw =
        (formData[ApiKeyConstants.countryCode] ?? '+91').toString().trim();
    if (raw.isEmpty) {
      return '+91';
    }
    return raw.startsWith('+') ? raw : '+$raw';
  }

  /// 🔐 Final Sign-Up API Function from last step
  Future<void> clickOnFinalSignUp(
      BuildContext context, Map<String, dynamic> formData) async {
    inAsyncCall.value = true;

    try {
      final identifier = _resolveIdentifier(formData);
      if (identifier.isEmpty) {
        CommonWidgets.showMyToastMessage('Please enter phone number or email.');
        return;
      }
      final registerPayload = {
        ApiKeyConstants.fullName:
            (formData[ApiKeyConstants.fullName] ?? '').toString().trim(),
        ApiKeyConstants.identifier: identifier,
        ApiKeyConstants.password:
            (formData[ApiKeyConstants.password] ?? '').toString().trim(),
        ApiKeyConstants.gender:
            (formData[ApiKeyConstants.gender] ?? 'male').toString().trim(),
        ApiKeyConstants.learningGoal:
            (formData[ApiKeyConstants.learningGoal] ?? '').toString().trim(),
        ApiKeyConstants.learningLevel:
            (formData[ApiKeyConstants.learningLevel] ?? 'string')
                .toString()
                .trim(),
      };

      final response = await ApiMethods.registerUserApi(
        context: context,
        bodyParams: registerPayload,
      );

      if (response != null && response.status == "1") {
        final otpCountry = _resolveOtpCountryCode(formData, identifier);

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          ApiKeyConstants.pendingUserId,
          response.result?.userId ?? '',
        );

        CommonWidgets.showMyToastMessage(
          response.message ?? 'Registered successfully. Verify OTP to login.',
        );

        Get.offAllNamed(
          Routes.OTP_SCREEN,
          arguments: {
            ApiKeyConstants.identifier: identifier,
            ApiKeyConstants.countryCode: otpCountry,
            ApiKeyConstants.otpFlow: ApiKeyConstants.otpFlowSignUp,
          },
        );
      } else {
        CommonWidgets.showMyToastMessage(
          response?.message ?? 'Registration failed',
        );
      }
    } catch (e, stackTrace) {
      debugPrint('Error in clickOnFinalSignUp: $e');
      debugPrint('$stackTrace');
      CommonWidgets.showMyToastMessage(
          "Something went wrong. Please try again.");
    } finally {
      inAsyncCall.value = false;
    }
  }
}
