import 'dart:math';

class FriendlyMessageBuilder {
  static final Random _random = Random();

  // ==================== Encouragement Messages ====================

  static final List<String> _correctEncouragements = [
    "Excellent! 🌟",
    "Perfect! You got it! 🎉",
    "Amazing work! ⭐",
    "Wonderful! Keep it up! 💪",
    "You're doing great! 🏆",
    "Fantastic answer! 🎊",
    "Brilliant! 💯",
    "That's exactly right! 👏",
    "Outstanding! 🌈",
    "Super! You nailed it! ✨",
  ];

  static final List<String> _tryAgainEncouragements = [
    "Good try! 😊",
    "Nice attempt! 👍",
    "You're on the right track! 🌱",
    "Almost there! Keep going! 💫",
    "Good effort! 🙌",
    "That's a good start! ✨",
    "I like your thinking! 💭",
    "You're getting closer! 🎯",
    "Nice work so far! 🌟",
    "Keep trying, you're learning! 📚",
  ];

  static final List<String> _hintEncouragements = [
    "Let me give you a little hint! 💡",
    "Here's a helpful clue! 🔍",
    "Try thinking about it this way! 💭",
    "Here's something to help you! 🎁",
    "A small hint for you! ✨",
  ];

  static final List<String> _showAnswerEncouragements = [
    "No worries! Let's learn together! 📖",
    "That's okay! Here's how we say it! 😊",
    "Don't worry! Learning takes time! 🌱",
    "It's all part of learning! Here's the answer! 💪",
    "Great effort! Let me show you! 🌟",
  ];

  static final List<String> _lessonCompleteMessages = [
    "Congratulations! You've completed this lesson! 🎉",
    "Amazing! You finished the lesson! 🏆",
    "Well done! Lesson complete! 🌟",
    "Fantastic work! You did it! 🎊",
  ];

  // ==================== Tips ====================

  static final Map<String, List<String>> _grammarTips = {
    'past_tense': [
      "💡 Tip: Use past tense for actions that already happened.",
      "💡 Remember: Yesterday, last week = past tense!",
      "💡 Tip: Regular verbs add '-ed' in past tense.",
    ],
    'present_tense': [
      "💡 Tip: Use present tense for things happening now.",
      "💡 Remember: He/She/It needs 's' or 'es' with verbs!",
    ],
    'articles': [
      "💡 Tip: Use 'a' before consonant sounds, 'an' before vowel sounds.",
      "💡 Remember: 'The' is for specific things we know about.",
    ],
    'uncountable': [
      "💡 Tip: Uncountable nouns don't use 'a' or numbers directly.",
      "💡 Remember: Water, rice, information are uncountable!",
    ],
    'countable': [
      "💡 Tip: Countable nouns can be counted: one book, two books.",
      "💡 Remember: Use 'a/an' with singular countable nouns.",
    ],
    'noun': [
      "💡 Tip: A noun is a person, place, thing, or idea.",
      "💡 Remember: Names, objects, and feelings are nouns!",
    ],
    'default': [
      "💡 Keep practicing! You'll get better each time! 📚",
      "💡 Every mistake is a chance to learn! 🌱",
      "💡 Take your time and think about the sentence! 💭",
    ],
  };

  // ==================== Builder Methods ====================

  /// Get a random encouragement for correct answer
  static String getCorrectEncouragement() {
    return _correctEncouragements[_random.nextInt(_correctEncouragements.length)];
  }

  /// Get a random encouragement for trying again
  static String getTryAgainEncouragement() {
    return _tryAgainEncouragements[_random.nextInt(_tryAgainEncouragements.length)];
  }

  /// Get a random hint introduction
  static String getHintEncouragement() {
    return _hintEncouragements[_random.nextInt(_hintEncouragements.length)];
  }

  /// Get a random show answer encouragement
  static String getShowAnswerEncouragement() {
    return _showAnswerEncouragements[_random.nextInt(_showAnswerEncouragements.length)];
  }

  /// Get lesson complete message
  static String getLessonCompleteMessage() {
    return _lessonCompleteMessages[_random.nextInt(_lessonCompleteMessages.length)];
  }

  /// Get a grammar tip based on topic/type
  static String getGrammarTip(String? topic, String? qtype) {
    String key = 'default';

    if (qtype != null) {
      if (_grammarTips.containsKey(qtype.toLowerCase())) {
        key = qtype.toLowerCase();
      }
    }

    if (key == 'default' && topic != null) {
      if (_grammarTips.containsKey(topic.toLowerCase())) {
        key = topic.toLowerCase();
      }
    }

    final tips = _grammarTips[key] ?? _grammarTips['default']!;
    return tips[_random.nextInt(tips.length)];
  }

  // ==================== Message Builders ====================

  /// Build message for correct answer
  static String buildCorrectAnswerMessage({
    String? feedbackMessage,
  }) {
    StringBuffer sb = StringBuffer();

    sb.writeln(getCorrectEncouragement());

    if (feedbackMessage?.isNotEmpty == true) {
      sb.writeln();
      sb.writeln(feedbackMessage);
    }

    return sb.toString().trim();
  }

  /// Build message for first wrong attempt (gentle correction)
  static String buildFirstAttemptMessage({
    String? userAnswer,
    String? feedbackMessage,
    String? topic,
    String? qtype,
  }) {
    StringBuffer sb = StringBuffer();

    // 1. Encouragement
    sb.writeln(getTryAgainEncouragement());
    sb.writeln();

    // 2. Feedback if available
    if (feedbackMessage?.isNotEmpty == true) {
      sb.writeln(feedbackMessage);
      sb.writeln();
    }

    // 3. Gentle prompt
    sb.writeln("🔄 Would you like to try again?");

    return sb.toString().trim();
  }

  /// Build message for second attempt with hint
  static String buildHintMessage({
    String? hint,
    String? feedbackMessage,
    String? topic,
    String? qtype,
  }) {
    StringBuffer sb = StringBuffer();

    // 1. Encouragement
    sb.writeln(getTryAgainEncouragement());
    sb.writeln();

    // 2. Hint introduction and hint
    sb.writeln(getHintEncouragement());
    if (hint?.isNotEmpty == true) {
      sb.writeln();
      sb.writeln("🎯 $hint");
    }
    sb.writeln();

    // 3. Grammar tip
    sb.writeln(getGrammarTip(topic, qtype));

    return sb.toString().trim();
  }

  /// Build message showing correct answer (final attempt)
  static String buildShowAnswerMessage({
    List<String>? acceptedAnswers,
    String? correctAnswer,
    String? rule,
    String? explanation,
    String? topic,
    String? qtype,
  }) {
    StringBuffer sb = StringBuffer();

    // 1. Encouragement (no negativity)
    sb.writeln(getShowAnswerEncouragement());
    sb.writeln();

    // 2. Show correct answer
    if (acceptedAnswers?.isNotEmpty == true) {
      sb.writeln("✅ You can say: \"${acceptedAnswers!.first}\"");
      if (acceptedAnswers.length > 1) {
        sb.writeln("   Also acceptable: ${acceptedAnswers.skip(1).join(', ')}");
      }
    } else if (correctAnswer?.isNotEmpty == true) {
      sb.writeln("✅ You can say: \"$correctAnswer\"");
    }
    sb.writeln();

    // 3. Simple explanation
    if (explanation?.isNotEmpty == true) {
      sb.writeln("📖 $explanation");
      sb.writeln();
    }

    // 4. Simple rule/tip
    if (rule?.isNotEmpty == true) {
      sb.writeln("💡 Tip: $rule");
    } else {
      sb.writeln(getGrammarTip(topic, qtype));
    }

    return sb.toString().trim();
  }

  /// Build lesson complete message
  static String buildLessonCompleteMessage({String? message}) {
    StringBuffer sb = StringBuffer();

    sb.writeln(getLessonCompleteMessage());

    if (message?.isNotEmpty == true) {
      sb.writeln();
      sb.writeln(message);
    }

    sb.writeln();
    sb.writeln("🚀 Ready for the next lesson?");

    return sb.toString().trim();
  }

  /// Build question message with options
  static String buildQuestionMessage({
    required String question,
    List<String>? options,
  }) {
    StringBuffer sb = StringBuffer();

    sb.writeln("📝 $question");

    if (options?.isNotEmpty == true) {
      sb.writeln();
      sb.writeln("Choose from: ${options!.join(', ')}");
    }

    return sb.toString().trim();
  }

  /// Build welcome/intro message
  static String buildWelcomeMessage(String topic) {
    return "👋 Let's learn about ${topic.toLowerCase()} together!\n\nTake your time and don't worry about mistakes - they help us learn! 🌱";
  }
}