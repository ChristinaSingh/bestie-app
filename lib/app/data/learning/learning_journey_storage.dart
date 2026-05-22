import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'learning_journey_models.dart';

class LearningJourneyStorage {
  static const String journeyStateKey = 'journey_progress_v2';
  static const String journeyEnabledKey = 'journey_enabled_v2';

  static Future<LearningJourneyProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(journeyStateKey);
    if (raw == null || raw.isEmpty) {
      return LearningJourneyProgress.initial();
    }

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return LearningJourneyProgress.fromJson(decoded);
    } catch (_) {
      return LearningJourneyProgress.initial();
    }
  }

  static Future<bool> isGuidedEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(journeyEnabledKey) ?? false;
  }

  static Future<void> save({
    required LearningJourneyProgress progress,
    required bool isGuidedEnabled,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(journeyStateKey, jsonEncode(progress.toJson()));
    await prefs.setBool(journeyEnabledKey, isGuidedEnabled);
  }
}
