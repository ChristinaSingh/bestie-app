import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/get_user_logIn_model.dart';
import '../../../routes/app_pages.dart';

class LoginScreenController extends GetxController {
  static const String _googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '',
  );
  static const String _androidPackageName = 'com.bestie.bestie';

  RxBool inAsyncCall = false.obs;
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  FocusNode focusEmail = FocusNode();
  FocusNode focusPassword = FocusNode();
  String _fcmToken = '';
  final isEmail = false.obs;
  final isPassword = false.obs;
  final isPasswordObscured = true.obs;
  final selectedCountryCode = '+91'.obs;
  final selectedCountryIsoCode = 'IN'.obs;

  String? get _resolvedServerClientId {
    final String value = _googleWebClientId.trim();
    return value.isEmpty ? null : value;
  }

  late final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>['email', 'profile'],
    serverClientId: _resolvedServerClientId,
  );

  void startListener() {
    focusEmail.addListener(onFocusChange);
    focusPassword.addListener(onFocusChange);
  }

  void onFocusChange() {
    isEmail.value = focusEmail.hasFocus;
    isPassword.value = focusPassword.hasFocus;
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

  String get _safeCountryCode =>
      normalizedCountryCode.isEmpty ? '91' : normalizedCountryCode;

  String _normalizedPhone(String value) =>
      value.replaceAll(RegExp(r'[^0-9]'), '');

  bool _isValidEmail(String value) {
    final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[A-Za-z]{2,}$');
    return emailRegex.hasMatch(value);
  }

  bool _isValidPhone(String value) {
    return RegExp(r'^\d{6,15}$').hasMatch(value);
  }

  String _buildLoginIdentity(String input) {
    final trimmed = input.trim();
    if (trimmed.contains('@')) {
      return trimmed;
    }

    final phoneDigits = _normalizedPhone(trimmed);
    if (phoneDigits.isEmpty) {
      return '';
    }

    if (trimmed.startsWith('+')) {
      return '+$phoneDigits';
    }

    final dialCode = selectedCountryCode.value.trim().isEmpty
        ? '+91'
        : selectedCountryCode.value.trim();
    final dialDigits = dialCode.replaceAll('+', '');
    if (dialDigits.isNotEmpty &&
        phoneDigits.startsWith(dialDigits) &&
        phoneDigits.length > dialDigits.length + 4) {
      return '+$phoneDigits';
    }
    final resolvedDialCode = dialCode.startsWith('+') ? dialCode : '+$dialCode';
    return '$resolvedDialCode$phoneDigits';
  }

  String? validateLoginForm() {
    final identity = emailController.text.trim();
    final password = passwordController.text.trim();

    if (identity.isEmpty) {
      return 'Please enter phone number or email.';
    }

    if (identity.contains('@')) {
      if (!_isValidEmail(identity)) {
        return 'Please enter a valid email address.';
      }
    } else {
      if (!_isValidPhone(_normalizedPhone(identity))) {
        return 'Please enter a valid phone number.';
      }
    }

    if (password.isEmpty) {
      return 'Please enter password.';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters.';
    }

    return null;
  }

  final count = 0.obs;

  @override
  void onInit() {
    startListener();
    _prefillFromArguments();
    _logGoogleConfig();

    _initFcmToken();

    super.onInit();
  }

  void _logGoogleConfig() {
    if (!kDebugMode) return;
    debugPrint(
      'Google Sign-In init | package=$_androidPackageName | '
      'serverClientIdOverride=${_resolvedServerClientId ?? "(auto from google-services.json)"}',
    );
  }

  // ─── FCM ───────────────────────────────────────────────────────────────────

  Future<void> _initFcmToken() async {
    try {
      // Request notification permission (iOS requires explicit permission)
      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      final String? token = await FirebaseMessaging.instance.getToken();
      _fcmToken = token ?? '';

      // Save FCM token to SharedPreferences for later use
      final SharedPreferences sp = await SharedPreferences.getInstance();
      sp.setString(ApiKeyConstants.fcmToken, _fcmToken);

      if (kDebugMode) print('FCM Token: $_fcmToken');

      // Listen for token refresh
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        _fcmToken = newToken;
        final SharedPreferences sp = await SharedPreferences.getInstance();
        sp.setString(ApiKeyConstants.fcmToken, newToken);
        if (kDebugMode) print('FCM Token Refreshed: $_fcmToken');
      });
    } catch (e) {
      if (kDebugMode) print('FCM init error: $e');
      _fcmToken = '';
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    emailController.dispose();
    focusEmail.dispose();
    focusPassword.dispose();
    super.onClose();
  }

  void increment() => count.value++;

  void _prefillFromArguments() {
    final args = Get.arguments is Map<String, dynamic>
        ? Map<String, dynamic>.from(Get.arguments as Map<String, dynamic>)
        : <String, dynamic>{};
    if (args.isEmpty) {
      return;
    }

    final prefillIdentity = (args[ApiKeyConstants.emailMob] ??
            args[ApiKeyConstants.identifier] ??
            '')
        .toString()
        .trim();
    if (prefillIdentity.isNotEmpty) {
      emailController.text = prefillIdentity;
    }

    final prefillCode =
        (args[ApiKeyConstants.countryCode] ?? '').toString().trim();
    if (prefillCode.isNotEmpty && prefillCode != 'string') {
      selectedCountryCode.value =
          prefillCode.startsWith('+') ? prefillCode : '+$prefillCode';
    }
  }

  Future<void> _saveUserSessionAndNavigate(UserLoginModel response) async {
    CommonWidgets.showMyToastMessage(response.message ?? "Login successful");
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        ApiKeyConstants.userId, response.result?.userId ?? '');
    await prefs.remove(ApiKeyConstants.pendingUserId);

    final pendingRoute = await OnboardingFlowManager.getPendingRoute();
    if (pendingRoute.isNotEmpty) {
      final otpVerified = await OnboardingFlowManager.isSignupOtpVerified();
      final pendingData = await OnboardingFlowManager.getPendingData();
      if (!otpVerified) {
        final identifier =
            (pendingData[ApiKeyConstants.identifier] ?? '').toString().trim();
        if (identifier.isNotEmpty) {
          final countryRaw = (pendingData[ApiKeyConstants.countryCode] ?? '+91')
              .toString()
              .trim();
          final countryCode = identifier.contains('@')
              ? 'string'
              : (countryRaw.startsWith('+') ? countryRaw : '+$countryRaw');
          Get.offAllNamed(
            Routes.OTP_SCREEN,
            arguments: {
              ApiKeyConstants.identifier: identifier,
              ApiKeyConstants.countryCode: countryCode,
              ApiKeyConstants.otpFlow: ApiKeyConstants.otpFlowSignUp,
            },
          );
          return;
        }
      }
      Get.offAllNamed(pendingRoute, arguments: pendingData);
      return;
    }

    Get.offAllNamed(Routes.BOTTON_NAV_BAR);
  }

  Future<UserLoginModel?> clickOnLogin(BuildContext context) async {
    inAsyncCall.value = true;
    final validationMessage = validateLoginForm();
    if (validationMessage != null) {
      CommonWidgets.showMyToastMessage(validationMessage);
      inAsyncCall.value = false;
      return null;
    }
    try {
      final identity = emailController.text.trim();
      final loginIdentifier = _buildLoginIdentity(identity);
      final legacyIdentity =
          identity.contains('@') ? identity : _normalizedPhone(identity);
      final bodyParams = {
        ApiKeyConstants.emailMob: legacyIdentity,
        ApiKeyConstants.identifier: loginIdentifier,
        ApiKeyConstants.password: passwordController.text.trim(),
        ApiKeyConstants.countryCode: _safeCountryCode,
        // ApiKeyConstants.fcmToken: await _getFcmToken(),
      };
      final response = await ApiMethods.loginApi(
        context: context,
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        await _saveUserSessionAndNavigate(response);
      } else {
        CommonWidgets.showMyToastMessage(response?.message ?? "Login failed");
      }
      return response;
    } catch (e, stackTrace) {
      debugPrint("Error in clickOnLogin: $e");
      debugPrint("$stackTrace");
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }

  Future<UserLoginModel?> clickOnGoogleSignIn() async {
    inAsyncCall.value = true;
    try {
      if (kDebugMode) {
        debugPrint(
          'Google sign-in start | package=$_androidPackageName | '
          'serverClientIdOverride=${_resolvedServerClientId ?? "(auto from google-services.json)"}',
        );
      }

      await _googleSignIn.signOut();
      await FirebaseAuth.instance.signOut();

      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) {
        CommonWidgets.showMyToastMessage("Google sign-in cancelled.");
        return null;
      }

      final GoogleSignInAuthentication auth = await account.authentication;
      final String googleIdToken = (auth.idToken ?? '').trim();
      final String googleAccessToken = (auth.accessToken ?? '').trim();

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleIdToken.isEmpty ? null : googleIdToken,
        accessToken: googleAccessToken.isEmpty ? null : googleAccessToken,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      // Backend expects a Firebase ID token (JWT), not Google OAuth tokens.
      final String firebaseIdToken =
          (await userCredential.user?.getIdToken() ?? '').trim();
      final String backendToken = firebaseIdToken;

      if (backendToken.isEmpty ||
          !backendToken.startsWith('eyJ') ||
          backendToken.split('.').length != 3) {
        CommonWidgets.showMyToastMessage(
          "Unable to create Google token. Please try again.",
        );
        return null;
      }

      final bodyParams = {
        ApiKeyConstants.provider: 'google',
        ApiKeyConstants.accessToken: backendToken,
        ApiKeyConstants.fcmToken: _fcmToken,
      };

      final response = await ApiMethods.socialLoginApi(
        bodyParams: bodyParams,
      );

      if (response != null && response.status == "1") {
        await _saveUserSessionAndNavigate(response);
      } else {
        CommonWidgets.showMyToastMessage(
          response?.message ?? "Google login failed",
        );
      }
      return response;
    } on FirebaseAuthException catch (e, stackTrace) {
      debugPrint("FirebaseAuthException: ${e.code} | ${e.message}");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage(
        e.message ?? "Google sign-in failed. Please try again.",
      );
      return null;
    } on PlatformException catch (e, stackTrace) {
      debugPrint("Google Sign-In PlatformException: ${e.code} | ${e.message}");
      debugPrint("$stackTrace");
      if (e.code == 'sign_in_failed' && (e.message ?? '').contains('10')) {
        CommonWidgets.showMyToastMessage(
          "Google config error (Code 10). Check package/SHA and OAuth client in Firebase.",
        );
        if (kDebugMode) {
          debugPrint(
            'Code10 checklist -> package=$_androidPackageName, '
            'serverClientIdOverride=${_resolvedServerClientId ?? "(auto from google-services.json)"}',
          );
        }
      } else {
        CommonWidgets.showMyToastMessage(
          "Google sign-in failed. ${e.message ?? ''}".trim(),
        );
      }
      return null;
    } catch (e, stackTrace) {
      debugPrint("Error in clickOnGoogleSignIn: $e");
      debugPrint("$stackTrace");
      CommonWidgets.showMyToastMessage(
        "Google sign-in failed. Please try again.",
      );
      return null;
    } finally {
      inAsyncCall.value = false;
    }
  }
}
