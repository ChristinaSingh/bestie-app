import 'package:bestie/app/data/apis/api_models/get_user_registration_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class SignUpScreenController extends GetxController {
  RxBool inAsyncCall = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  FocusNode focusName = FocusNode();
  FocusNode focusMobile = FocusNode();
  FocusNode focusEmail = FocusNode();
  FocusNode focusPassword = FocusNode();

  final isName = false.obs;
  final isMobile = false.obs;
  final isEmail = false.obs;
  final isPassword = false.obs;
  final isPasswordObscured = true.obs;
  final selectedCountryCode = '+91'.obs;
  final selectedCountryIsoCode = 'IN'.obs;
  final count = 0.obs;

  @override
  void onInit() {
    startListener();
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    passwordController.dispose();

    focusName.dispose();
    focusMobile.dispose();
    focusEmail.dispose();
    focusPassword.dispose();

    super.onClose();
  }

  void startListener() {
    focusName.addListener(onFocusChange);
    focusMobile.addListener(onFocusChange);
    focusEmail.addListener(onFocusChange);
    focusPassword.addListener(onFocusChange);
  }

  void onFocusChange() {
    isName.value = focusName.hasFocus;
    isMobile.value = focusMobile.hasFocus;
    isEmail.value = focusEmail.hasFocus;
    isPassword.value = focusPassword.hasFocus;
  }

  void clearAllFields() {
    nameController.clear();
    mobileController.clear();
    emailController.clear();
    passwordController.clear();
    selectedCountryCode.value = '+91';
    selectedCountryIsoCode.value = 'IN';
    isPasswordObscured.value = true;
  }

  void updateCountryCode({String? dialCode, String? isoCode}) {
    if (dialCode != null && dialCode.trim().isNotEmpty) {
      selectedCountryCode.value = dialCode.trim();
    }
    if (isoCode != null && isoCode.trim().isNotEmpty) {
      selectedCountryIsoCode.value = isoCode.trim();
    }
  }

  void togglePasswordVisibility() {
    isPasswordObscured.toggle();
  }

  String get normalizedCountryCode =>
      selectedCountryCode.value.replaceAll('+', '').trim();

  String get otpCountryCode {
    final code = selectedCountryCode.value.trim();
    if (code.isEmpty) {
      return '+91';
    }
    return code.startsWith('+') ? code : '+$code';
  }

  String get normalizedPhone =>
      mobileController.text.replaceAll(RegExp(r'[^0-9]'), '');

  String get normalizedEmail => emailController.text.trim();

  String get _dialCodeDigits => otpCountryCode.replaceAll('+', '').trim();

  String _buildPhoneIdentifier(String phone) {
    if (phone.isEmpty) {
      return '';
    }
    final dialDigits = _dialCodeDigits;
    if (dialDigits.isNotEmpty &&
        phone.startsWith(dialDigits) &&
        phone.length > dialDigits.length + 4) {
      return '+$phone';
    }
    return '+$dialDigits$phone';
  }

  String get signupIdentifier {
    final email = normalizedEmail;
    if (email.isNotEmpty) {
      return email;
    }
    return _buildPhoneIdentifier(normalizedPhone);
  }

  bool _isValidEmail(String value) {
    final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[A-Za-z]{2,}$');
    return emailRegex.hasMatch(value);
  }

  bool _isValidPhone(String value) {
    return RegExp(r'^\d{6,15}$').hasMatch(value);
  }

  bool _isValidPassword(String value) {
    // Minimum 8 chars with upper/lower/number/special character.
    final passwordRegex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d]).{8,}$');
    return passwordRegex.hasMatch(value);
  }

  String? validateSignUpForm() {
    final name = nameController.text.trim();
    final phone = normalizedPhone;
    final email = normalizedEmail;
    final password = passwordController.text.trim();

    if (name.isEmpty) {
      return 'Please enter your name.';
    }
    if (name.length < 2) {
      return 'Name must be at least 2 characters.';
    }
    if (email.isEmpty && phone.isEmpty) {
      return 'Please enter phone number or email.';
    }
    if (email.isNotEmpty && !_isValidEmail(email)) {
      return 'Please enter a valid email address.';
    }
    if (email.isEmpty && !_isValidPhone(phone)) {
      return 'Please enter a valid phone number.';
    }
    if (password.isEmpty) {
      return 'Please enter your password.';
    }
    if (!_isValidPassword(password)) {
      return 'Password must have 8+ chars, upper, lower, number, and symbol.';
    }
    return null;
  }

  Future<UserRegistrationModel?> clickOnSignUp(
      BuildContext context, Map<String, String> formData) async {
    inAsyncCall.value = true;
    final validationMessage = validateSignUpForm();
    if (validationMessage != null) {
      CommonWidgets.showMyToastMessage(validationMessage);
      inAsyncCall.value = false;
      return null;
    }

    try {
      final bodyParams = {
        ApiKeyConstants.fullName: nameController.text.trim(),
        ApiKeyConstants.identifier: signupIdentifier,
        ApiKeyConstants.password: passwordController.text.trim(),
        ApiKeyConstants.gender: formData[ApiKeyConstants.gender] ?? 'male',
        ApiKeyConstants.learningGoal:
            formData[ApiKeyConstants.learningGoal] ?? '',
        ApiKeyConstants.learningLevel:
            formData[ApiKeyConstants.learningLevel] ?? 'string',
      };

      final response = await ApiMethods.registerUserApi(
        context: context,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
            ApiKeyConstants.pendingUserId, response.result?.userId ?? '');

        final identifier = signupIdentifier;
        CommonWidgets.showMyToastMessage(
          response.message ?? 'Registered successfully. Verify OTP to login.',
        );

        clearAllFields();

        Get.offAllNamed(
          Routes.OTP_SCREEN,
          arguments: {
            ApiKeyConstants.identifier: identifier,
            ApiKeyConstants.countryCode:
                identifier.contains('@') ? 'string' : otpCountryCode,
            ApiKeyConstants.otpFlow: ApiKeyConstants.otpFlowSignUp,
          },
        );
      } else {
        CommonWidgets.showMyToastMessage(
            response?.message ?? 'Registration failed');
      }
      return response;
    } catch (e, stackTrace) {
      debugPrint('Error in clickOnSignUp: $e');
      debugPrint('$stackTrace');
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }

  Future<void> goToGenderScreen(BuildContext context) async {
    final validationMessage = validateSignUpForm();
    if (validationMessage != null) {
      CommonWidgets.showMyToastMessage(validationMessage);
      return;
    }

    final formData = {
      ApiKeyConstants.fullName: nameController.text.trim(),
      ApiKeyConstants.phoneNumber: normalizedPhone,
      ApiKeyConstants.countryCode: otpCountryCode,
      ApiKeyConstants.email: normalizedEmail,
      ApiKeyConstants.identifier: signupIdentifier,
      ApiKeyConstants.password: passwordController.text.trim(),
      ApiKeyConstants.learningLevel: 'string',
      ApiKeyConstants.learningGoal: '',
    };
    await OnboardingFlowManager.saveProgress(
      nextRoute: Routes.SELECT_CHARACTER_SCREEN,
      data: formData,
    );
    Get.toNamed(Routes.SELECT_CHARACTER_SCREEN, arguments: formData);
    //clickOnSignUp(context, formData);
  }
}
