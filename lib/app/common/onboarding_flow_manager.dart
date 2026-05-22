import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../routes/app_pages.dart';

class OnboardingFlowManager {
  static const String _keyInProgress = 'onboarding_in_progress';
  static const String _keyCompleted = 'onboarding_completed';
  static const String _keyLastRoute = 'onboarding_last_route';
  static const String _keyDataJson = 'onboarding_data_json';
  static const String _keySignupOtpVerified = 'onboarding_signup_otp_verified';

  static Future<void> saveProgress({
    required String nextRoute,
    required Map<String, dynamic> data,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyInProgress, true);
    await prefs.setBool(_keyCompleted, false);
    await prefs.setString(_keyLastRoute, nextRoute);
    await prefs.setString(_keyDataJson, jsonEncode(data));
  }

  static Future<void> clearProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyInProgress);
    await prefs.remove(_keyCompleted);
    await prefs.remove(_keyLastRoute);
    await prefs.remove(_keyDataJson);
    await prefs.remove(_keySignupOtpVerified);
  }

  static Future<void> markCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyCompleted, true);
    await prefs.setBool(_keyInProgress, false);
    await prefs.remove(_keyLastRoute);
    await prefs.remove(_keyDataJson);
    await prefs.remove(_keySignupOtpVerified);
  }

  static Future<bool> hasPendingFlow() async {
    final prefs = await SharedPreferences.getInstance();
    final completed = prefs.getBool(_keyCompleted) ?? false;
    final inProgress = prefs.getBool(_keyInProgress) ?? false;
    final route = (prefs.getString(_keyLastRoute) ?? '').trim();
    return !completed && inProgress && route.isNotEmpty;
  }

  static Future<String> getPendingRoute() async {
    final hasPending = await hasPendingFlow();
    if (!hasPending) {
      return '';
    }
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getString(_keyLastRoute) ?? '').trim();
  }

  static Future<Map<String, dynamic>> getPendingData() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = (prefs.getString(_keyDataJson) ?? '').trim();
    if (raw.isEmpty) {
      return <String, dynamic>{};
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
    } catch (_) {}
    return <String, dynamic>{};
  }

  static Future<void> resumeIfPending() async {
    final route = await getPendingRoute();
    if (route.isEmpty) {
      return;
    }
    final data = await getPendingData();
    Get.offAllNamed(route, arguments: data);
  }

  static Future<void> setSignupOtpVerified(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySignupOtpVerified, value);
  }

  static Future<bool> isSignupOtpVerified() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySignupOtpVerified) ?? false;
  }

  static bool isOnboardingRoute(String route) {
    const onboardingRoutes = <String>{
      Routes.SIGN_UP_SCREEN,
      Routes.SELECT_CHARACTER_SCREEN,
      Routes.CHOOSE_LEVEL_SCREEN,
      Routes.CHOOSE_LEVEL_NEW_SCREEN,
      Routes.MAKING_MISTAKE_SCREEN,
      Routes.NATIVE_SPEAKER_SCREEN,
      Routes.FORGOT_WORDS_QUESTION_SCREEN,
      Routes.PRACTICE_ENGLISH_SCREEN,
      Routes.LEARNING_STYLE_SCREEN,
      Routes.FASTER_WITH_AI_SCREEN,
      Routes.NO_WORRIES_SCREEN,
      Routes.CURRENT_LEVEL_SCREEN,
      Routes.MANY_ENGLISH_WORDS_SCREEN,
      Routes.STRUGGLE_LEARNING_SCREEN,
      Routes.STUDY_DAILY_SCREEN,
      Routes.MOTIVATED_SCREEN,
      Routes.LOADER_SCREEN,
      Routes.THANKSFOR_SHARING_SCREEN,
    };
    return onboardingRoutes.contains(route);
  }
}
