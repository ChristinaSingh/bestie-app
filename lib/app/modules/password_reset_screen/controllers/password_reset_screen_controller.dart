import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_password_reset_model.dart';
import '../../../routes/app_pages.dart';

class PasswordResetScreenController extends GetxController {
  final count = 0.obs;
  final inAsyncCall = false.obs;
  final isIdentifier = false.obs;
  final selectedCountryCode = '+91'.obs;
  final selectedCountryIsoCode = 'IN'.obs;

  final identifierController = TextEditingController();
  final focusIdentifier = FocusNode();

  @override
  void onInit() {
    super.onInit();
    focusIdentifier.addListener(_onFocusChange);
  }

  @override
  void onClose() {
    focusIdentifier.removeListener(_onFocusChange);
    identifierController.dispose();
    focusIdentifier.dispose();
    super.onClose();
  }

  void increment() => count.value++;

  void _onFocusChange() {
    isIdentifier.value = focusIdentifier.hasFocus;
  }

  void updateCountryCode({String? dialCode, String? isoCode}) {
    if (dialCode != null && dialCode.trim().isNotEmpty) {
      selectedCountryCode.value = dialCode.trim();
    }
    if (isoCode != null && isoCode.trim().isNotEmpty) {
      selectedCountryIsoCode.value = isoCode.trim();
    }
  }

  String get normalizedCountryCode {
    final raw = selectedCountryCode.value.trim();
    if (raw.isEmpty) return '+91';
    return raw.startsWith('+') ? raw : '+$raw';
  }

  String _normalizePhone(String value) =>
      value.replaceAll(RegExp(r'[^0-9]'), '').trim();

  bool _isValidEmail(String value) {
    final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[A-Za-z]{2,}$');
    return emailRegex.hasMatch(value);
  }

  bool _isValidPhone(String value) => RegExp(r'^\d{6,15}$').hasMatch(value);

  String _buildIdentifier() {
    final raw = identifierController.text.trim();
    if (raw.contains('@')) {
      return raw;
    }
    final String phone = _normalizePhone(raw);
    if (phone.isEmpty) {
      return '';
    }
    final countryDigits = normalizedCountryCode.replaceAll('+', '');
    if (countryDigits.isNotEmpty &&
        phone.startsWith(countryDigits) &&
        phone.length > countryDigits.length + 4) {
      return '+$phone';
    }
    return '$normalizedCountryCode$phone';
  }

  String? validateResetForm() {
    final raw = identifierController.text.trim();
    if (raw.isEmpty) {
      return 'Please enter phone number or email.';
    }

    if (raw.contains('@')) {
      if (!_isValidEmail(raw)) {
        return 'Please enter a valid email address.';
      }
      return null;
    }

    final phone = _normalizePhone(raw);
    if (!_isValidPhone(phone)) {
      return 'Please enter a valid phone number.';
    }

    return null;
  }

  Future<PasswordResetModel?> clickOnPasswordReset(BuildContext context) async {
    final validationMessage = validateResetForm();
    if (validationMessage != null) {
      CommonWidgets.showMyToastMessage(validationMessage);
      return null;
    }

    inAsyncCall.value = true;
    try {
      final identifier = _buildIdentifier();
      final bodyParams = {
        ApiKeyConstants.identifier: identifier,
      };

      final response = await ApiMethods.passwordResetApi(
        context: context,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        CommonWidgets.showMyToastMessage(response.message ?? "OTP sent");
        Get.toNamed(
          Routes.OTP_SCREEN,
          arguments: {
            ApiKeyConstants.identifier: identifier,
            ApiKeyConstants.countryCode:
                identifier.contains('@') ? 'string' : normalizedCountryCode,
            ApiKeyConstants.otpFlow: ApiKeyConstants.otpFlowResetPassword,
          },
        );
      } else {
        CommonWidgets.showMyToastMessage(
            response?.message ?? "Failed to send OTP");
      }

      return response;
    } catch (e, stackTrace) {
      debugPrint("Error in clickOnPasswordReset: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage(
          "Something went wrong. Please try again.");
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }
}
