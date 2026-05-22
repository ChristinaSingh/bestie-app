// ──────────────────────────────────────────────
//  besties_models.dart
//  Place in: lib/data/models/besties_models.dart
// ──────────────────────────────────────────────

class ThemeModel {
  final String key;
  final String name;
  final String shortName;

  ThemeModel({required this.key, required this.name})
      : shortName = name.split(' - ').first;

  factory ThemeModel.fromJson(Map<String, dynamic> json) =>
      ThemeModel(key: json['key'] ?? '', name: json['name'] ?? '');
}

// ─────────────────────────────────────────────────────────────
class PromptModel {
  final String promptNumber;
  final String modeKey;
  final String modeName;
  final String description;

  PromptModel({
    required this.promptNumber,
    required this.modeKey,
    required this.modeName,
    required this.description,
  });

  factory PromptModel.fromJson(Map<String, dynamic> json) => PromptModel(
        promptNumber: json['prompt_number']?.toString() ?? '',
        modeKey: json['mode_key'] ?? '',
        modeName: json['mode_name'] ?? '',
        description: json['description'] ?? '',
      );
}

// ─────────────────────────────────────────────────────────────
class ChatProgressModel {
  final int confidenceScore;
  final String confidenceLabel;
  final int totalMessages;
  final int totalCorrections;
  final int wordsLearned;
  final int sentencesImproved;
  final int meaningsLearned;
  final int dialogsCompleted;
  final double accuracyRate;
  final String lastActive;

  ChatProgressModel({
    required this.confidenceScore,
    required this.confidenceLabel,
    required this.totalMessages,
    required this.totalCorrections,
    required this.wordsLearned,
    required this.sentencesImproved,
    required this.meaningsLearned,
    required this.dialogsCompleted,
    required this.accuracyRate,
    required this.lastActive,
  });

  factory ChatProgressModel.fromJson(Map<String, dynamic> json) =>
      ChatProgressModel(
        confidenceScore: (json['confidence_score'] as num?)?.toInt() ?? 0,
        confidenceLabel: json['confidence_label'] ?? '',
        totalMessages: (json['total_messages'] as num?)?.toInt() ?? 0,
        totalCorrections: (json['total_corrections'] as num?)?.toInt() ?? 0,
        wordsLearned: (json['words_learned'] as num?)?.toInt() ?? 0,
        sentencesImproved: (json['sentences_improved'] as num?)?.toInt() ?? 0,
        meaningsLearned: (json['meanings_learned'] as num?)?.toInt() ?? 0,
        dialogsCompleted: (json['dialogs_completed'] as num?)?.toInt() ?? 0,
        accuracyRate: (json['accuracy_rate'] as num?)?.toDouble() ?? 100.0,
        lastActive: json['last_active'] ?? '',
      );
}

// ─────────────────────────────────────────────────────────────
class AssessmentModel {
  final int? assessmentId;
  final String assessedLevel;
  final double grammarScore;
  final double vocabularyScore;
  final double fluencyScore;
  final double overallScore;
  final String assessedAt;
  final String feedback;

  AssessmentModel({
    this.assessmentId,
    required this.assessedLevel,
    required this.grammarScore,
    required this.vocabularyScore,
    required this.fluencyScore,
    required this.overallScore,
    required this.assessedAt,
    required this.feedback,
  });

  factory AssessmentModel.fromJson(Map<String, dynamic> json) =>
      AssessmentModel(
        assessmentId: json['assessment_id'],
        assessedLevel: json['assessed_level'] ?? 'beginner',
        grammarScore: (json['grammar_score'] as num?)?.toDouble() ?? 0.0,
        vocabularyScore: (json['vocabulary_score'] as num?)?.toDouble() ?? 0.0,
        fluencyScore: (json['fluency_score'] as num?)?.toDouble() ?? 0.0,
        overallScore: (json['overall_score'] as num?)?.toDouble() ?? 0.0,
        assessedAt: json['assessed_at'] ?? '',
        feedback: json['feedback'] ?? '',
      );
}

// ─────────────────────────────────────────────────────────────
class CorrectionData {
  final bool hasCorrection;
  final String original;
  final String corrected;
  final String explanation;
  final String correctionType;
  final String correctedSentence;

  const CorrectionData({
    required this.hasCorrection,
    required this.original,
    required this.corrected,
    required this.explanation,
    required this.correctionType,
    required this.correctedSentence,
  });

  factory CorrectionData.fromJson(Map<String, dynamic> json) => CorrectionData(
        hasCorrection: json['has_correction'] == true ||
            json['has_correction']?.toString() == '1',
        original: json['original']?.toString() ?? '',
        corrected: json['corrected']?.toString() ?? '',
        explanation: json['explanation']?.toString() ?? '',
        correctionType: json['correction_type']?.toString() ?? '',
        correctedSentence: json['corrected_sentence']?.toString() ?? '',
      );

  String? toReadableText() {
    if (!hasCorrection &&
        correctedSentence.trim().isEmpty &&
        explanation.trim().isEmpty &&
        corrected.trim().isEmpty) {
      return null;
    }

    if (explanation.trim().isNotEmpty) {
      return explanation.trim();
    }

    if (correctedSentence.trim().isNotEmpty) {
      return 'Try this: ${correctedSentence.trim()}';
    }

    if (original.trim().isNotEmpty && corrected.trim().isNotEmpty) {
      return 'Use "$corrected" instead of "$original".';
    }

    if (corrected.trim().isNotEmpty) {
      return 'Try this: $corrected';
    }

    return null;
  }
}

List<String> _extractSuggestedQuestions(Map<String, dynamic> json) {
  final merged = <String>[
    ..._toStringList(json['suggested_questions']),
    ..._toStringList(json['suggestions']),
    ..._toStringList(json['guided_questions']),
    ..._toStringList(json['next_questions']),
    ..._toStringList(json['recommended_questions']),
  ];

  final unique = <String>{};
  final output = <String>[];
  for (final item in merged) {
    final trimmed = item.trim();
    if (trimmed.isEmpty) continue;
    final key = trimmed.toLowerCase();
    if (unique.contains(key)) continue;
    unique.add(key);
    output.add(trimmed);
    if (output.length >= 6) break;
  }
  return output;
}

List<String> _toStringList(dynamic raw) {
  if (raw is List) {
    return raw.map((e) => e.toString()).toList();
  }
  if (raw is String && raw.trim().isNotEmpty) {
    return [raw];
  }
  if (raw is Map<String, dynamic>) {
    return raw.values.map((e) => e.toString()).toList();
  }
  return const <String>[];
}

CorrectionData? _extractCorrectionData(dynamic rawCorrection) {
  if (rawCorrection is Map<String, dynamic>) {
    return CorrectionData.fromJson(rawCorrection);
  }
  if (rawCorrection is Map) {
    return CorrectionData.fromJson(
      rawCorrection.map(
        (key, value) => MapEntry(key.toString(), value),
      ),
    );
  }
  return null;
}

String? _extractCorrectionText(dynamic rawCorrection, CorrectionData? parsed) {
  final textFromObject = parsed?.toReadableText();
  if (textFromObject != null && textFromObject.isNotEmpty) {
    return textFromObject;
  }

  if (rawCorrection is String) {
    final trimmed = rawCorrection.trim();
    if (trimmed.isNotEmpty && trimmed.toLowerCase() != 'null') {
      return trimmed;
    }
  }

  return null;
}

String _extractDialogMessage(Map<String, dynamic> json) {
  final dialogData = json['dialog_data'];
  if (dialogData is Map<String, dynamic>) {
    return dialogData['message']?.toString() ?? '';
  }
  if (dialogData is Map) {
    return dialogData['message']?.toString() ?? '';
  }
  return '';
}

bool _extractDialogHasError(Map<String, dynamic> json) {
  final dialogData = json['dialog_data'];
  if (dialogData is Map<String, dynamic>) {
    return dialogData['error'] == true ||
        dialogData['error']?.toString() == '1' ||
        dialogData['has_error'] == true ||
        dialogData['has_error']?.toString() == '1';
  }
  if (dialogData is Map) {
    return dialogData['error'] == true ||
        dialogData['error']?.toString() == '1' ||
        dialogData['has_error'] == true ||
        dialogData['has_error']?.toString() == '1';
  }
  return false;
}

String _extractModeKey(Map<String, dynamic> json) {
  final modeKey = json['mode_key']?.toString() ?? '';
  if (modeKey.trim().isNotEmpty) return modeKey;
  final mode = json['mode']?.toString() ?? '';
  if (mode.trim().isNotEmpty) return mode;
  return '';
}

String _titleCaseWords(String source) {
  if (source.trim().isEmpty) return '';
  return source
      .split(RegExp(r'[_\s]+'))
      .where((part) => part.trim().isNotEmpty)
      .map((part) {
    final lower = part.toLowerCase();
    return '${lower[0].toUpperCase()}${lower.substring(1)}';
  }).join(' ');
}

String _extractModeName(Map<String, dynamic> json) {
  final modeName = json['mode_name']?.toString() ?? '';
  if (modeName.trim().isNotEmpty) return modeName;
  final mode = json['mode']?.toString() ?? '';
  if (mode.trim().isNotEmpty) return _titleCaseWords(mode);
  return '';
}

String _extractBotReply(Map<String, dynamic> json) {
  final primary = json['bot_reply']?.toString() ?? '';
  if (primary.trim().isNotEmpty && primary.trim().toLowerCase() != 'null') {
    return primary;
  }

  final secondary = json['reply']?.toString() ?? '';
  if (secondary.trim().isNotEmpty && secondary.trim().toLowerCase() != 'null') {
    return secondary;
  }

  final dialogMessage = _extractDialogMessage(json).trim();
  if (dialogMessage.isNotEmpty && dialogMessage.toLowerCase() != 'null') {
    return dialogMessage;
  }

  return '';
}

// ─────────────────────────────────────────────────────────────
class ChatResponseModel {
  final String status;
  final String promptNumber;
  final String modeKey;
  final String modeName;
  final String avatarName;
  final String userMessage;
  final String botReply;
  final String? detectedTopic;
  final String? detectedEmotion;
  final String theme;
  final String learningApproach;
  final String dialogMessage;
  final bool dialogHasError;
  final String? correction;
  final CorrectionData? correctionData;
  final List<String> suggestedQuestions;
  final ChatProgressModel? progress;
  final AssessmentModel? assessment;
  final int historyCount;

  ChatResponseModel({
    required this.status,
    required this.promptNumber,
    required this.modeKey,
    required this.modeName,
    required this.avatarName,
    required this.userMessage,
    required this.botReply,
    this.detectedTopic,
    this.detectedEmotion,
    required this.theme,
    this.learningApproach = '',
    this.dialogMessage = '',
    this.dialogHasError = false,
    this.correction,
    this.correctionData,
    this.suggestedQuestions = const <String>[],
    this.progress,
    this.assessment,
    required this.historyCount,
  });

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) {
    final correctionData = _extractCorrectionData(json['correction']);
    return ChatResponseModel(
      status: json['status']?.toString() ?? '',
      promptNumber: json['prompt_number']?.toString() ?? '4',
      modeKey: _extractModeKey(json),
      modeName: _extractModeName(json),
      avatarName: json['avatar_name'] ?? 'Bestie',
      userMessage: json['user_message'] ?? '',
      botReply: _extractBotReply(json),
      detectedTopic: json['detected_topic'],
      detectedEmotion: json['detected_emotion'],
      theme: json['theme'] ?? 'general',
      learningApproach: json['learning_approach']?.toString() ?? '',
      dialogMessage: _extractDialogMessage(json),
      dialogHasError: _extractDialogHasError(json),
      correction: _extractCorrectionText(json['correction'], correctionData),
      correctionData: correctionData,
      suggestedQuestions: _extractSuggestedQuestions(json),
      progress: json['progress'] != null
          ? ChatProgressModel.fromJson(
              Map<String, dynamic>.from(json['progress']))
          : null,
      assessment: json['assessment'] != null
          ? AssessmentModel.fromJson(
              Map<String, dynamic>.from(json['assessment']))
          : null,
      historyCount: (json['history_count'] as num?)?.toInt() ?? 0,
    );
  }
}

// ─────────────────────────────────────────────────────────────
class DialogModel {
  final String speaker;
  final String message;
  final int sequence;

  DialogModel(
      {required this.speaker, required this.message, required this.sequence});

  factory DialogModel.fromJson(Map<String, dynamic> json) => DialogModel(
        speaker: json['speaker'] ?? '',
        message: json['message'] ?? '',
        sequence: (json['sequence'] as num?)?.toInt() ?? 0,
      );
}

// ─────────────────────────────────────────────────────────────
class DialogProgressModel {
  final String userId;
  final String theme;
  final int currentStep;
  final int totalSteps;
  final bool completed;
  final double progressPercentage;

  DialogProgressModel({
    required this.userId,
    required this.theme,
    required this.currentStep,
    required this.totalSteps,
    required this.completed,
    required this.progressPercentage,
  });

  factory DialogProgressModel.fromJson(Map<String, dynamic> json) =>
      DialogProgressModel(
        userId: json['user_id'] ?? '',
        theme: json['theme'] ?? '',
        currentStep: (json['current_step'] as num?)?.toInt() ?? 0,
        totalSteps: (json['total_steps'] as num?)?.toInt() ?? 0,
        completed: json['completed'] ?? false,
        progressPercentage:
            (json['progress_percentage'] as num?)?.toDouble() ?? 0.0,
      );
}

// ─────────────────────────────────────────────────────────────
class ChatMessage {
  final String sender; // 'user' | 'bot'
  final String message;
  final String? promptNumber;
  final String? modeUsed;
  final String? correction;
  final String? theme;
  final bool isDialog;

  ChatMessage({
    required this.sender,
    required this.message,
    this.promptNumber,
    this.modeUsed,
    this.correction,
    this.theme,
    this.isDialog = false,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        sender: json['sender'] ?? 'user',
        message: json['message'] ?? '',
        promptNumber: json['prompt_number'],
        modeUsed: json['mode_used'],
        correction: _extractCorrectionText(
          json['correction'],
          _extractCorrectionData(json['correction']),
        ),
        theme: json['theme'],
        isDialog: json['is_dialog'] ?? false,
      );

  Map<String, dynamic> toJson() => {
        'sender': sender,
        'message': message,
        'prompt_number': promptNumber,
        'mode_used': modeUsed,
        'correction': correction,
        'theme': theme,
        'is_dialog': isDialog,
      };
}
