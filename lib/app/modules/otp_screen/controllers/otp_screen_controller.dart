import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_otp_model.dart';
import '../../../data/apis/api_models/get_password_reset_model.dart';
import '../../../routes/app_pages.dart';

class OtpScreenController extends GetxController {
  final count = 0.obs;
  final inAsyncCall = false.obs;
  final otpController = TextEditingController();

  String identifier = '';
  String countryCode = '+91';
  String otpFlow = ApiKeyConstants.otpFlowResetPassword;
  bool _hasNavigated = false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments is Map
        ? Map<String, dynamic>.from(Get.arguments as Map)
        : <String, dynamic>{};
    identifier = (args[ApiKeyConstants.identifier] ?? '').toString().trim();
    countryCode =
        (args[ApiKeyConstants.countryCode] ?? '+91').toString().trim();
    otpFlow =
        (args[ApiKeyConstants.otpFlow] ?? ApiKeyConstants.otpFlowResetPassword)
            .toString()
            .trim()
            .toLowerCase();
    if (countryCode.isEmpty) {
      countryCode = '+91';
    }
    if (otpFlow != ApiKeyConstants.otpFlowSignUp &&
        otpFlow != ApiKeyConstants.otpFlowResetPassword) {
      otpFlow = ApiKeyConstants.otpFlowResetPassword;
    }
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }

  void increment() => count.value++;

  bool get isSignUpFlow => otpFlow == ApiKeyConstants.otpFlowSignUp;

  String get screenTitle => isSignUpFlow ? 'Verify Account' : 'Verify OTP';

  String get actionButtonText =>
      isSignUpFlow ? 'Verify & Go to Login' : 'Verify OTP';

  String get maskedIdentifier {
    if (identifier.isEmpty) return '';
    if (identifier.contains('@')) {
      final parts = identifier.split('@');
      if (parts.first.length <= 2) return identifier;
      final local = parts.first;
      final maskedLocal = '${local.substring(0, 2)}***';
      return '$maskedLocal@${parts.last}';
    }

    if (identifier.length <= 4) return identifier;
    return '${identifier.substring(0, 2)}******${identifier.substring(identifier.length - 2)}';
  }

  String? validateOtp() {
    final otp = otpController.text.trim();
    if (otp.isEmpty) {
      return 'Please enter OTP.';
    }
    if (!RegExp(r'^\d{4,8}$').hasMatch(otp)) {
      return 'Please enter a valid OTP.';
    }
    return null;
  }

  Future<OtpVerificationModel?> clickOnVerifyOtp(BuildContext context) async {
    if (inAsyncCall.value) {
      return null;
    }

    final validationMessage = validateOtp();
    if (validationMessage != null) {
      CommonWidgets.showMyToastMessage(validationMessage);
      return null;
    }

    if (identifier.isEmpty) {
      CommonWidgets.showMyToastMessage(
          'Session expired. Please request OTP again.');
      _redirectForMissingSession();
      return null;
    }

    inAsyncCall.value = true;
    try {
      final bodyParams = {
        ApiKeyConstants.otp: otpController.text.trim(),
        ApiKeyConstants.identifier: identifier,
      };

      final response = await ApiMethods.verifyOtpApi(
        context: context,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        _handleOtpSuccess(response.message);
      } else {
        CommonWidgets.showMyToastMessage(response?.message ?? "Invalid OTP");
      }

      return response;
    } catch (e, stackTrace) {
      debugPrint("Error in clickOnVerifyOtp: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage(
          "Something went wrong. Please try again.");
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }

  Future<PasswordResetModel?> resendOtp(BuildContext context) async {
    if (inAsyncCall.value) {
      return null;
    }

    if (identifier.isEmpty) {
      CommonWidgets.showMyToastMessage(
          'Session expired. Please request OTP again.');
      _redirectForMissingSession();
      return null;
    }

    inAsyncCall.value = true;
    try {
      final response = await ApiMethods.passwordResetApi(
        context: context,
        bodyParams: {
          ApiKeyConstants.identifier: identifier,
        },
      );

      CommonWidgets.showMyToastMessage(response?.message ?? 'OTP resent');
      return response;
    } catch (e, stackTrace) {
      debugPrint("Error in resendOtp: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage("Unable to resend OTP right now.");
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }

  void _redirectForMissingSession() {
    if (isSignUpFlow) {
      Get.offAllNamed(Routes.LOGIN_SCREEN);
      return;
    }
    Get.offNamed(Routes.PASSWORD_RESET_SCREEN);
  }

  void _handleOtpSuccess(String? successMessage) {
    if (_hasNavigated) {
      return;
    }
    _hasNavigated = true;

    CommonWidgets.showMyToastMessage(successMessage ?? 'OTP verified');

    if (isSignUpFlow) {
      _navigateSignUpFlow();
      return;
    }

    Get.toNamed(
      Routes.NEW_PASSWORD_SCREEN,
      arguments: {
        ApiKeyConstants.identifier: identifier,
        ApiKeyConstants.countryCode: countryCode,
      },
    );
  }

  Future<void> _navigateSignUpFlow() async {
    await OnboardingFlowManager.setSignupOtpVerified(true);
    final pendingRoute = await OnboardingFlowManager.getPendingRoute();
    if (pendingRoute.isNotEmpty) {
      final pendingData = await OnboardingFlowManager.getPendingData();
      Get.offAllNamed(pendingRoute, arguments: pendingData);
      return;
    }

    if (isSignUpFlow) {
      Get.offAllNamed(
        Routes.LOGIN_SCREEN,
        arguments: {
          ApiKeyConstants.emailMob: identifier,
          ApiKeyConstants.countryCode: countryCode,
        },
      );
    }
  }
}
