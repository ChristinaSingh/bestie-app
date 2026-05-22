import 'learning_journey_models.dart';

class LearningJourneyContent {
  static const int minLevel = 1;
  static const int maxLevel = 4;

  static const List<LearningLevelConfig> levels = [
    LearningLevelConfig(
      level: 1,
      title: 'Basic Words',
      subtitle: 'Learn easy words before full conversation.',
      stageType: LearningStageType.newWord,
      themeKey: 'first_meeting',
      themeName: 'First Meeting',
      items: [
        LearningContentItem(
          newWord: 'hello',
          sentence: 'Hello, I am Anna.',
          meaning: 'Use hello when you meet someone.',
        ),
        LearningContentItem(
          newWord: 'name',
          sentence: 'My name is John.',
          meaning: 'Name means what people call you.',
        ),
        LearningContentItem(
          newWord: 'friend',
          sentence: 'You are my new friend.',
          meaning: 'A friend is a person you like and trust.',
        ),
        LearningContentItem(
          newWord: 'coffee',
          sentence: 'Do you want coffee?',
          meaning: 'Coffee is a popular hot drink.',
        ),
      ],
      suggestedQuestions: [
        'Teach me one easy word from this topic.',
        'Can you use this word in a short sentence?',
        'What does this word mean in very simple English?',
      ],
    ),
    LearningLevelConfig(
      level: 2,
      title: 'Simple Sentences',
      subtitle: 'Build short and clear everyday sentences.',
      stageType: LearningStageType.simpleSentence,
      themeKey: 'daily_life',
      themeName: 'Daily Life',
      items: [
        LearningContentItem(
          newWord: 'morning',
          sentence: 'I wake up early in the morning.',
          meaning: 'Morning is the first part of the day.',
        ),
        LearningContentItem(
          newWord: 'breakfast',
          sentence: 'I eat breakfast at home.',
          meaning: 'Breakfast is your first meal of the day.',
        ),
        LearningContentItem(
          newWord: 'work',
          sentence: 'I go to work at 9 AM.',
          meaning: 'Work is your job activity.',
        ),
        LearningContentItem(
          newWord: 'evening',
          sentence: 'We talk in the evening.',
          meaning: 'Evening is the time after afternoon.',
        ),
      ],
      suggestedQuestions: [
        'Give me one easy sentence about daily life.',
        'Can we practice this sentence with small changes?',
        'Please correct my sentence in a gentle way.',
      ],
    ),
    LearningLevelConfig(
      level: 3,
      title: 'Dialog Learning',
      subtitle: 'Follow a story-based dating conversation.',
      stageType: LearningStageType.guidedDialog,
      themeKey: 'dating',
      themeName: 'Dating Story',
      items: [
        LearningContentItem(
          newWord: 'meet',
          sentence: 'Nice to meet you today.',
          meaning: 'Meet means to see someone for the first time.',
        ),
        LearningContentItem(
          newWord: 'plan',
          sentence: 'Let us plan our weekend.',
          meaning: 'Plan means to decide what to do.',
        ),
        LearningContentItem(
          newWord: 'movie',
          sentence: 'Do you want to watch a movie?',
          meaning: 'A movie is a film you watch.',
        ),
        LearningContentItem(
          newWord: 'restaurant',
          sentence: 'We can eat at a small restaurant.',
          meaning: 'A restaurant is a place to eat food.',
        ),
      ],
      suggestedQuestions: [
        'Start the next part of our story conversation.',
        'Ask me one simple dating-style question.',
        'Can we continue the same story step by step?',
      ],
      storyBeats: [
        StoryBeat(
          title: 'First Chat',
          context: 'You and your learning partner meet and say hello.',
        ),
        StoryBeat(
          title: 'Coffee Plan',
          context: 'You decide a simple coffee date and time.',
        ),
        StoryBeat(
          title: 'Weekend Idea',
          context: 'You discuss a movie and dinner plan.',
        ),
        StoryBeat(
          title: 'Friendly Follow-up',
          context: 'You send a kind follow-up message after the date.',
        ),
      ],
    ),
    LearningLevelConfig(
      level: 4,
      title: 'Advanced Sentences',
      subtitle: 'Use longer but still learner-friendly sentences.',
      stageType: LearningStageType.advancedSentence,
      themeKey: 'travel',
      themeName: 'Travel & Plans',
      items: [
        LearningContentItem(
          newWord: 'ticket',
          sentence: 'I booked a ticket for next Friday.',
          meaning: 'A ticket allows you to travel or enter a place.',
        ),
        LearningContentItem(
          newWord: 'schedule',
          sentence: 'Our travel schedule is clear now.',
          meaning: 'Schedule means a plan of time and activities.',
        ),
        LearningContentItem(
          newWord: 'prepare',
          sentence: 'I need to prepare my bag tonight.',
          meaning: 'Prepare means to get ready.',
        ),
        LearningContentItem(
          newWord: 'arrive',
          sentence: 'We will arrive before sunset.',
          meaning: 'Arrive means to reach a place.',
        ),
      ],
      suggestedQuestions: [
        'Give me one travel sentence with easy grammar.',
        'Can you explain this sentence in beginner-friendly English?',
        'Please continue with the next advanced practice step.',
      ],
    ),
  ];

  static LearningLevelConfig forLevel(int level) {
    final clamped = level.clamp(minLevel, maxLevel);
    return levels.firstWhere(
      (element) => element.level == clamped,
      orElse: () => levels.first,
    );
  }

  static LearningContentItem stepItem({
    required int level,
    required int step,
  }) {
    final config = forLevel(level);
    if (config.items.isEmpty) {
      return const LearningContentItem(
        newWord: '',
        sentence: '',
        meaning: '',
      );
    }
    final safeIndex = step.clamp(0, config.items.length - 1);
    return config.items[safeIndex];
  }

  static StoryBeat? storyBeat({
    required int level,
    required int step,
  }) {
    final config = forLevel(level);
    if (config.storyBeats.isEmpty) {
      return null;
    }
    final safeIndex = step.clamp(0, config.storyBeats.length - 1);
    return config.storyBeats[safeIndex];
  }
}
