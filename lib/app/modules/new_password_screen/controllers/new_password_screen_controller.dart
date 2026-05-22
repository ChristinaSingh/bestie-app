import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_password_reset_model.dart';
import '../../../routes/app_pages.dart';

class NewPasswordScreenController extends GetxController {
  final count = 0.obs;
  final inAsyncCall = false.obs;

  final passwordController = TextEditingController();
  final cPasswordController = TextEditingController();

  final focusPassword = FocusNode();
  final focuscPassword = FocusNode();

  final isPassword = false.obs;
  final iscPassword = false.obs;
  final isPasswordObscured = true.obs;
  final isConfirmPasswordObscured = true.obs;

  String identifier = '';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments is Map
        ? Map<String, dynamic>.from(Get.arguments as Map)
        : <String, dynamic>{};
    identifier = (args[ApiKeyConstants.identifier] ?? '').toString().trim();

    focusPassword.addListener(_onFocusChange);
    focuscPassword.addListener(_onFocusChange);
  }

  @override
  void onClose() {
    focusPassword.removeListener(_onFocusChange);
    focuscPassword.removeListener(_onFocusChange);
    passwordController.dispose();
    cPasswordController.dispose();
    focusPassword.dispose();
    focuscPassword.dispose();
    super.onClose();
  }

  void increment() => count.value++;

  void _onFocusChange() {
    isPassword.value = focusPassword.hasFocus;
    iscPassword.value = focuscPassword.hasFocus;
  }

  void togglePasswordVisibility() {
    isPasswordObscured.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordObscured.toggle();
  }

  bool _isStrongPassword(String value) {
    final passwordRegex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d]).{8,}$');
    return passwordRegex.hasMatch(value);
  }

  String? validateNewPasswordForm() {
    final password = passwordController.text.trim();
    final confirmPassword = cPasswordController.text.trim();

    if (identifier.isEmpty) {
      return 'Session expired. Please verify OTP again.';
    }
    if (password.isEmpty) {
      return 'Please enter new password.';
    }
    if (!_isStrongPassword(password)) {
      return 'Password must have 8+ chars, upper, lower, number, and symbol.';
    }
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password.';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match.';
    }
    return null;
  }

  Future<PasswordResetModel?> clickOnSetPassword(BuildContext context) async {
    final validationMessage = validateNewPasswordForm();
    if (validationMessage != null) {
      CommonWidgets.showMyToastMessage(validationMessage);
      if (identifier.isEmpty) {
        Get.offNamed(Routes.PASSWORD_RESET_SCREEN);
      }
      return null;
    }

    inAsyncCall.value = true;
    try {
      final bodyParams = {
        ApiKeyConstants.identifier: identifier,
        ApiKeyConstants.newPassword: passwordController.text.trim(),
      };

      final response = await ApiMethods.setPasswordApi(
        context: context,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        CommonWidgets.showMyToastMessage(
            response.message ?? "Password updated");
        passwordController.clear();
        cPasswordController.clear();
        Get.offAllNamed(Routes.LOGIN_SCREEN);
      } else {
        CommonWidgets.showMyToastMessage(
            response?.message ?? "Unable to update password");
      }

      return response;
    } catch (e, stackTrace) {
      debugPrint("Error in clickOnSetPassword: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage(
          "Something went wrong. Please try again.");
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }
}
