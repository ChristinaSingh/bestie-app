// ──────────────────────────────────────────────────────────────────────
//  besties_api_service.dart
//  Place in: lib/data/services/besties_api_service.dart
// ──────────────────────────────────────────────────────────────────────

import 'dart:convert';
import 'package:http/http.dart' as http;

import '../api_models/besties_models.dart';

class BestiesApiService {
  static const String _base = 'https://api.bestie.study/besties/chat';
  static String? lastSendMessageError;
  static int? lastSendMessageStatusCode;
  static String? lastSendMessageBodyPreview;
  static String? lastSendMessageRawBody;
  static Map<String, String>? lastSendMessageRequestBody;

  static void _resetSendMessageDebugState() {
    lastSendMessageError = null;
    lastSendMessageStatusCode = null;
    lastSendMessageBodyPreview = null;
    lastSendMessageRawBody = null;
    lastSendMessageRequestBody = null;
  }

  // ── Send message ─────────────────────────────────────────────────────
  static Future<ChatResponseModel?> sendMessage({
    required String userId,
    required String userMessage,
    int promptNumber = 4,
    String theme = 'general',
    String? learnerLevel,
    int? journeyLevel,
    int? journeyStep,
    List<String> knownWords = const <String>[],
  }) async {
    _resetSendMessageDebugState();

    try {
      final body = <String, String>{
        'user_id': userId,
        'user_message': userMessage,
        'prompt_number': promptNumber.toString(),
        'theme': theme,
      };

      if (learnerLevel != null && learnerLevel.isNotEmpty) {
        body['learning_level'] = learnerLevel;
      }
      if (journeyLevel != null) {
        body['journey_level'] = journeyLevel.toString();
      }
      if (journeyStep != null) {
        body['journey_step'] = journeyStep.toString();
      }
      if (knownWords.isNotEmpty) {
        body['known_words'] = knownWords.join(',');
      }
      lastSendMessageRequestBody = Map<String, String>.from(body);

      final response = await http.post(
        Uri.parse('$_base/send-message'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: body,
      );
      lastSendMessageStatusCode = response.statusCode;
      lastSendMessageRawBody = response.body;
      lastSendMessageBodyPreview = response.body.length > 500
          ? '${response.body.substring(0, 500)}...'
          : response.body;

      if (response.statusCode == 200) {
        final dynamic decoded = json.decode(response.body);
        if (decoded is Map<String, dynamic>) {
          return ChatResponseModel.fromJson(decoded);
        }
        lastSendMessageError =
            'Invalid API payload format (expected JSON object).';
        return null;
      }
      lastSendMessageError =
          'HTTP ${response.statusCode}. Body: ${lastSendMessageBodyPreview ?? ''}';
      debugPrint('sendMessage ${response.statusCode}: ${response.body}');
    } catch (e) {
      lastSendMessageError = e.toString();
      debugPrint('sendMessage error: $e');
    }
    return null;
  }

  // ── Themes ───────────────────────────────────────────────────────────
  static Future<List<ThemeModel>> getThemes() async {
    try {
      final response = await http.get(Uri.parse('$_base/themes'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return (data['themes'] as List)
            .map((e) => ThemeModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      debugPrint('getThemes error: $e');
    }
    return [];
  }

  // ── Prompts ──────────────────────────────────────────────────────────
  static Future<List<PromptModel>> getPrompts() async {
    try {
      final response = await http.get(Uri.parse('$_base/prompts'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final map = data['prompts'] as Map<String, dynamic>;
        return map.values
            .map((e) => PromptModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      debugPrint('getPrompts error: $e');
    }
    return [];
  }

  // ── Dialogs for a theme ──────────────────────────────────────────────
  static Future<List<DialogModel>> getDialogs(String theme) async {
    try {
      final response = await http.get(Uri.parse('$_base/dialogs/$theme'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return (data['dialogs'] as List)
            .map((e) => DialogModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      debugPrint('getDialogs error: $e');
    }
    return [];
  }

  // ── Dialog progress ──────────────────────────────────────────────────
  static Future<DialogProgressModel?> getDialogProgress(
      String userId, String theme) async {
    try {
      final response =
          await http.get(Uri.parse('$_base/dialog-progress/$userId/$theme'));
      if (response.statusCode == 200) {
        return DialogProgressModel.fromJson(
            json.decode(response.body) as Map<String, dynamic>);
      }
    } catch (e) {
      debugPrint('getDialogProgress error: $e');
    }
    return null;
  }

  // ── Start dialog ─────────────────────────────────────────────────────
  static Future<Map<String, dynamic>?> startDialog({
    required String userId,
    required String theme,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_base/start-dialog'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'user_id': userId, 'theme': theme},
      );
      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      }
    } catch (e) {
      debugPrint('startDialog error: $e');
    }
    return null;
  }

  // ── Chat history ─────────────────────────────────────────────────────
  static Future<List<Map<String, dynamic>>> getChatHistory(
      String userId) async {
    try {
      final response = await http.get(Uri.parse('$_base/history/$userId'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return List<Map<String, dynamic>>.from(data['history'] as List);
      }
    } catch (e) {
      debugPrint('getChatHistory error: $e');
    }
    return [];
  }

  // ── User overall progress ────────────────────────────────────────────
  static Future<Map<String, dynamic>?> getUserProgress(String userId) async {
    try {
      final response = await http.get(Uri.parse('$_base/progress/$userId'));
      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      }
    } catch (e) {
      debugPrint('getUserProgress error: $e');
    }
    return null;
  }

  // ── Corrections ──────────────────────────────────────────────────────
  static Future<Map<String, dynamic>?> getCorrections(String userId) async {
    try {
      final response = await http.get(Uri.parse('$_base/corrections/$userId'));
      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      }
    } catch (e) {
      debugPrint('getCorrections error: $e');
    }
    return null;
  }

  // ── Assessment ───────────────────────────────────────────────────────
  static Future<Map<String, dynamic>?> getAssessment(String userId) async {
    try {
      final response = await http.get(Uri.parse('$_base/assessment/$userId'));
      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      }
    } catch (e) {
      debugPrint('getAssessment error: $e');
    }
    return null;
  }
}

// Tiny helper so we can use debugPrint without importing Flutter everywhere
void debugPrint(String msg) {
  // ignore: avoid_print
  print(msg);
}
