// ──────────────────────────────────────────────────────────────────────────────
//  theme_wise_chat_controller.dart
//  Place in: lib/app/modules/theme_wise_chat/controllers/
// ──────────────────────────────────────────────────────────────────────────────

import 'dart:math';

import 'package:flutter/cupertino.dart' hide debugPrint;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/besties_api_service.dart';
import '../../../data/apis/api_models/besties_models.dart';
import '../../../data/learning/learning_journey_content.dart';
import '../../../data/learning/learning_journey_models.dart';
import '../../../data/learning/learning_journey_storage.dart';

class ThemeWiseChatController extends GetxController {
  // ── reactive counter ──────────────────────────────────────────────────
  final count = 0.obs;

  // ── input controllers ─────────────────────────────────────────────────
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  // ── messages & loading ────────────────────────────────────────────────
  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isInitializing = false.obs;
  final RxBool isLoadingHistory = false.obs;

  // ── storage ───────────────────────────────────────────────────────────
  final GetStorage _storage = GetStorage();
  SharedPreferences? _prefs;
  String userId = '';
  String gender = '';

  // ── bot name ──────────────────────────────────────────────────────────
  final RxString botName = ''.obs;
  final RxString botInitial = ''.obs;

  // ── learner level ─────────────────────────────────────────────────────
  final RxString learnerLevel = 'Beginner'.obs;

  // ── guided journey state ──────────────────────────────────────────────
  final RxBool isGuidedLearning = false.obs;
  final Rx<LearningJourneyProgress> journeyProgress =
      LearningJourneyProgress.initial().obs;
  final Rx<LearningLevelConfig?> activeLevelConfig = Rx<LearningLevelConfig?>(
    null,
  );
  final Rx<LearningContentItem?> activeLearningItem =
      Rx<LearningContentItem?>(null);
  final Rx<StoryBeat?> activeStoryBeat = Rx<StoryBeat?>(null);
  final RxList<String> backendSuggestedQuestions = <String>[].obs;
  final RxList<String> suggestedQuestions = <String>[].obs;
  final RxDouble chatTextScale = 0.9.obs;
  final RxBool showSuggestedQuestions = true.obs;
  final RxBool showJourneyLevelBox = true.obs;
  final RxBool showDebugPanel = false.obs;
  final RxList<String> debugResponseLogs = <String>[].obs;
  final RxList<String> completedDialogThemes = <String>[].obs;

  static const String _chatTextScaleKey = 'bestie_chat_text_scale';
  static const String _showSuggestedQuestionsKey =
      'bestie_show_suggested_questions';
  static const String _showJourneyLevelBoxKey = 'bestie_show_journey_level_box';
  static const String _showDebugPanelKey = 'bestie_show_debug_panel';

  // ── girl names (shown to male users) ──────────────────────────────────
  static const _girlNames = [
    'Anna',
    'Sophia',
    'Emma',
    'Olivia',
    'Mia',
    'Ava',
    'Isabella',
    'Luna',
    'Chloe',
    'Lily',
    'Zara',
    'Aria',
    'Ella',
    'Nora',
    'Ruby',
    'Grace',
    'Ivy',
    'Hazel',
    'Violet',
    'Stella',
    'Clara',
    'Maya',
    'Layla',
    'Aurora',
    'Willow',
    'Scarlett',
    'Emily',
    'Amelia',
    'Harper',
    'Penelope',
  ];

  // ── boy names (shown to female users) ─────────────────────────────────
  static const _boyNames = [
    'John',
    'Liam',
    'Noah',
    'Oliver',
    'James',
    'Ethan',
    'Lucas',
    'Mason',
    'Logan',
    'Alex',
    'Ryan',
    'Leo',
    'Max',
    'Jack',
    'Henry',
    'Daniel',
    'Owen',
    'Samuel',
    'Nathan',
    'Adam',
    'Caleb',
    'Dylan',
    'Aaron',
    'Evan',
    'Cole',
    'Miles',
    'Chase',
    'Blake',
    'Jake',
    'Finn',
  ];

  // ── theme selection ───────────────────────────────────────────────────
  final RxString selectedTheme = 'general'.obs;
  final RxString selectedThemeName = 'General'.obs;

  // ── mode / prompt ─────────────────────────────────────────────────────
  final RxInt selectedPromptNumber = 4.obs;
  final RxString selectedModeName = 'Flow'.obs;
  final RxInt tabIndex = 0.obs;

  // ── remote data ───────────────────────────────────────────────────────
  final RxList<ThemeModel> themes = <ThemeModel>[].obs;
  final RxList<PromptModel> prompts = <PromptModel>[].obs;

  // ── progress & assessment ─────────────────────────────────────────────
  final Rx<ChatProgressModel?> latestProgress = Rx(null);
  final Rx<AssessmentModel?> latestAssessment = Rx(null);
  final RxBool showProgressCard = false.obs;

  // ── dialog practice ───────────────────────────────────────────────────
  final RxList<DialogModel> dialogScript = <DialogModel>[].obs;
  final Rx<DialogProgressModel?> dialogProgress = Rx(null);
  final RxBool isDialogMode = false.obs;

  // ── history ───────────────────────────────────────────────────────────
  final RxMap<String, List<ChatMessage>> historyByTheme =
      <String, List<ChatMessage>>{}.obs;
  final RxInt totalHistoryCount = 0.obs;

  // ──────────────────────────────────────────────────────────────────────
  LearningLevelConfig get currentJourneyConfig =>
      LearningJourneyContent.forLevel(journeyProgress.value.level);

  int get currentJourneyStep => journeyProgress.value.step + 1;

  String get guidedHeaderTitle =>
      'Level ${currentJourneyConfig.level}: ${currentJourneyConfig.title}';

  String get guidedHeaderSubtitle {
    final progress = journeyProgress.value;
    return 'Step ${progress.step + 1} of ${currentJourneyConfig.totalSteps} • ${currentJourneyConfig.subtitle}';
  }

  bool get isJourneyComplete {
    final progress = journeyProgress.value;
    final isLastLevel = progress.level >= LearningJourneyContent.maxLevel;
    final isLastStep = progress.step >= currentJourneyConfig.totalSteps - 1;
    return isLastLevel && isLastStep;
  }

  double get guidedProgress {
    final totalSteps = LearningJourneyContent.levels.fold<int>(
      0,
      (sum, level) => sum + level.totalSteps,
    );

    if (totalSteps == 0) {
      return 0.0;
    }

    int completed = 0;
    for (final level in LearningJourneyContent.levels) {
      if (level.level < journeyProgress.value.level) {
        completed += level.totalSteps;
      } else if (level.level == journeyProgress.value.level) {
        final safe = journeyProgress.value.step.clamp(0, level.totalSteps);
        completed += safe;
      }
    }

    return (completed / totalSteps).clamp(0.0, 1.0);
  }

  // ──────────────────────────────────────────────────────────────────────
  bool get isCompactText => chatTextScale.value <= 0.92;

  String get textScaleLabel {
    if (chatTextScale.value <= 0.92) return 'Small';
    if (chatTextScale.value >= 1.08) return 'Large';
    return 'Normal';
  }

  void cycleTextScale() {
    const presets = <double>[0.9, 1.0, 1.12];
    int currentIndex = presets.indexWhere(
      (value) => (chatTextScale.value - value).abs() < 0.03,
    );
    if (currentIndex == -1) {
      currentIndex = 1;
    }

    final nextIndex = (currentIndex + 1) % presets.length;
    chatTextScale.value = presets[nextIndex];
    _storage.write(_chatTextScaleKey, chatTextScale.value);
    increment();
  }

  void toggleSuggestedQuestionsVisibility() {
    showSuggestedQuestions.value = !showSuggestedQuestions.value;
    _storage.write(_showSuggestedQuestionsKey, showSuggestedQuestions.value);
    increment();
  }

  void _autoCollapseSuggestionsAfterFirstUserMessage() {
    final userMessageCount =
        messages.where((message) => message.sender == 'user').length;

    if (userMessageCount == 1 && showSuggestedQuestions.value) {
      // UX: after first user message, keep chat area cleaner by collapsing
      // suggestions for this session. User can still reopen anytime.
      showSuggestedQuestions.value = false;
      increment();
    }
  }

  void toggleJourneyLevelBoxVisibility() {
    showJourneyLevelBox.value = !showJourneyLevelBox.value;
    _storage.write(_showJourneyLevelBoxKey, showJourneyLevelBox.value);
    increment();
  }

  void toggleDebugPanelVisibility() {
    showDebugPanel.value = !showDebugPanel.value;
    _storage.write(_showDebugPanelKey, showDebugPanel.value);
    increment();
  }

  void clearDebugLogs() {
    debugResponseLogs.clear();
    increment();
  }

  String _shortDebug(String value, {int max = 800}) {
    final clean = value.trim();
    if (clean.length <= max) return clean;
    return '${clean.substring(0, max).trimRight()}...';
  }

  void _appendDebugLog({
    required String title,
    required List<String> lines,
  }) {
    final now = DateTime.now();
    final stamp =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    final payload = '[$stamp] $title\n${lines.join('\n')}';
    debugResponseLogs.insert(0, payload);
    if (debugResponseLogs.length > 30) {
      debugResponseLogs.removeRange(30, debugResponseLogs.length);
    }
    increment();
  }

  void _loadUiPreferences() {
    final rawScale = _storage.read(_chatTextScaleKey);
    if (rawScale is num) {
      final safe = rawScale.toDouble().clamp(0.8, 1.2);
      chatTextScale.value = safe;
    }

    final rawSuggestions = _storage.read(_showSuggestedQuestionsKey);
    if (rawSuggestions is bool) {
      showSuggestedQuestions.value = rawSuggestions;
    }

    final rawJourneyBox = _storage.read(_showJourneyLevelBoxKey);
    if (rawJourneyBox is bool) {
      showJourneyLevelBox.value = rawJourneyBox;
    }

    final rawDebugPanel = _storage.read(_showDebugPanelKey);
    if (rawDebugPanel is bool) {
      showDebugPanel.value = rawDebugPanel;
    }
  }

  // ──────────────────────────────────────────────────────────────────────
  @override
  Future<void> onInit() async {
    super.onInit();
    isInitializing.value = true;

    _prefs = await SharedPreferences.getInstance();
    userId = _prefs?.getString(ApiKeyConstants.userId) ?? '';
    gender = _prefs?.getString(ApiKeyConstants.gender) ?? '';
    learnerLevel.value =
        _prefs?.getString(ApiKeyConstants.learningLevel) ?? 'Beginner';
    _loadUiPreferences();

    // ── Load journey before starting UI setup ───────────────────────────
    await _loadJourneyState();

    // ── Pick a random bot name based on user gender ─────────────────────
    _pickRandomBotName();

    await Future.wait([
      _loadThemes(),
      _loadPrompts(),
      _fetchUserProgress(),
      fetchHistory(),
    ]);

    _restoreFlowFromArguments();
    _loadMessages();
    _refreshGuidedContext();
    isInitializing.value = false;
  }

  /// Picks a random opposite-gender name for the bot avatar.
  /// Male user -> girl name, Female user -> boy name.
  /// Persists the name so it stays consistent across sessions.
  void _pickRandomBotName() {
    final storageKey = 'bot_name_$userId';
    final savedName = _storage.read<String>(storageKey);

    if (savedName != null && savedName.isNotEmpty) {
      botName.value = savedName;
      botInitial.value = savedName[0].toUpperCase();
      return;
    }

    final random = Random();
    final isMale =
        gender.toLowerCase() == 'male' || gender.toLowerCase() == 'm';
    final isFemale =
        gender.toLowerCase() == 'female' || gender.toLowerCase() == 'f';

    String name;
    if (isMale) {
      // Male user -> show girl name
      name = _girlNames[random.nextInt(_girlNames.length)];
    } else if (isFemale) {
      // Female user -> show boy name
      name = _boyNames[random.nextInt(_boyNames.length)];
    } else {
      // Unknown gender -> randomly pick from either list
      final allNames = [..._girlNames, ..._boyNames];
      name = allNames[random.nextInt(allNames.length)];
    }

    botName.value = name;
    botInitial.value = name[0].toUpperCase();
    _storage.write(storageKey, name);
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  // ─────────────────────────────────────────────────────────────────────
  //  GUIDED FLOW
  // ─────────────────────────────────────────────────────────────────────

  Future<void> _loadJourneyState() async {
    journeyProgress.value = await LearningJourneyStorage.loadProgress();
    final enabled = await LearningJourneyStorage.isGuidedEnabled();
    isGuidedLearning.value = enabled || journeyProgress.value.started;
  }

  Future<void> _persistJourneyState() async {
    await LearningJourneyStorage.save(
      progress: journeyProgress.value,
      isGuidedEnabled: isGuidedLearning.value,
    );
  }

  void _restoreFlowFromArguments() {
    final rawArgs = Get.arguments;
    final args = rawArgs is Map
        ? Map<String, dynamic>.from(rawArgs)
        : <String, dynamic>{};

    final bool startLearning = args['startLearning'] == true;
    final bool resumeLearning = args['resumeLearning'] == true;

    if (startLearning) {
      startGuidedLearning(resetProgress: !resumeLearning);
      return;
    }

    if (isGuidedLearning.value) {
      _applyJourneySelection();
    }
  }

  Future<void> startGuidedLearning({bool resetProgress = false}) async {
    final now = DateTime.now();

    if (resetProgress) {
      journeyProgress.value = LearningJourneyProgress.initial().copyWith(
        started: true,
        updatedAt: now,
      );
    } else {
      journeyProgress.value = journeyProgress.value.copyWith(
        started: true,
        updatedAt: now,
      );
    }

    isGuidedLearning.value = true;
    await _persistJourneyState();
    _applyJourneySelection();
    _refreshGuidedContext();
    increment();
  }

  Future<void> resumeGuidedLearning() async {
    await startGuidedLearning(resetProgress: false);
  }

  Future<void> restartGuidedLearning() async {
    await startGuidedLearning(resetProgress: true);
  }

  void stopGuidedLearning({bool resetProgress = false}) {
    isGuidedLearning.value = false;

    if (resetProgress) {
      journeyProgress.value = LearningJourneyProgress.initial();
    }

    _persistJourneyState();
    _refreshGuidedContext();
    increment();
  }

  void useSuggestedQuestion(String text, {bool autoSend = false}) {
    if (autoSend && isLoading.value) return;

    messageController.text = text;
    messageController.selection = TextSelection.fromPosition(
      TextPosition(offset: messageController.text.length),
    );
    increment();

    if (autoSend) {
      sendMessage();
    }
  }

  void _applyJourneySelection() {
    final config = currentJourneyConfig;

    selectTheme(
      config.themeKey,
      config.themeName,
      fromJourney: true,
    );

    selectMode(
      config.stageType.promptNumber,
      config.stageType.modeName,
      fromJourney: true,
    );
  }

  void _refreshGuidedContext() {
    if (!isGuidedLearning.value) {
      activeLevelConfig.value = null;
      activeLearningItem.value = null;
      activeStoryBeat.value = null;
      suggestedQuestions.assignAll(
        _uniqueSuggestions([
          ...backendSuggestedQuestions,
          ..._defaultSuggestionsForMode(),
        ]),
      );
      return;
    }

    final config = currentJourneyConfig;
    final item = LearningJourneyContent.stepItem(
      level: config.level,
      step: journeyProgress.value.step,
    );
    final storyBeat = LearningJourneyContent.storyBeat(
      level: config.level,
      step: journeyProgress.value.step,
    );

    activeLevelConfig.value = config;
    activeLearningItem.value = item;
    activeStoryBeat.value = storyBeat;

    final dynamicSuggestions = <String>[
      ...backendSuggestedQuestions,
      ...config.suggestedQuestions,
      'Teach me the word "${item.newWord}" in simple English.',
      'Give me a short sentence with "${item.newWord}".',
      'What is the meaning of "${item.newWord}"?',
      if (storyBeat != null) 'Continue our story: ${storyBeat.title}.',
    ];

    suggestedQuestions.assignAll(_uniqueSuggestions(dynamicSuggestions));
  }

  void _applyResponseSuggestions(ChatResponseModel resp) {
    final dialogMessage = resp.dialogMessage.trim();
    final isDialogCompleted = resp.dialogHasError &&
        dialogMessage.toLowerCase().contains('already completed');

    final responseSuggestions = <String>[
      ...resp.suggestedQuestions,
      if (isDialogCompleted) 'Great! Let us pick another theme.',
      if (isDialogCompleted) 'Start a new dialog in travel theme.',
      if (isDialogCompleted) 'Open themes for next conversation.',
      if ((resp.detectedTopic ?? '').trim().isNotEmpty)
        'Ask me one simple question about ${resp.detectedTopic}.',
      if ((resp.correction ?? '').trim().isNotEmpty)
        'Can I try that corrected sentence one more time?',
      'Can you explain your last reply in simpler English?',
    ];

    backendSuggestedQuestions.assignAll(
      _uniqueSuggestions(responseSuggestions),
    );
  }

  List<String> _defaultSuggestionsForMode() {
    switch (selectedPromptNumber.value) {
      case 1:
        return const [
          'Teach me one easy English word.',
          'Give me a short sentence with that word.',
          'What is the simple meaning of that word?',
        ];
      case 2:
        return const [
          'Give me one simple sentence for beginners.',
          'Help me improve this short sentence.',
          'Can you explain this sentence in easy English?',
        ];
      case 3:
        return const [
          'Explain this phrase with easy words.',
          'Give me one basic example of this meaning.',
          'Please teach this idea step by step.',
        ];
      case 5:
        return const [
          'Start a dialog with me.',
          'Ask me one simple conversation question.',
          'Continue the dialog slowly, step by step.',
        ];
      default:
        return const [
          'Please reply in simple English.',
          'Use short beginner-friendly sentences.',
          'Give one helpful correction if needed.',
        ];
    }
  }

  List<String> _uniqueSuggestions(List<String> source) {
    final seen = <String>{};
    final output = <String>[];

    for (final item in source) {
      final trimmed = item.trim();
      if (trimmed.isEmpty) continue;
      final key = trimmed.toLowerCase();
      if (seen.contains(key)) continue;
      seen.add(key);
      output.add(trimmed);
      if (output.length >= 5) break;
    }

    return output;
  }

  void _markGuidedStepCompleted({required int usedPromptNumber}) {
    if (!isGuidedLearning.value) {
      return;
    }

    final config = currentJourneyConfig;
    if (usedPromptNumber != config.stageType.promptNumber) {
      return;
    }

    final stepItem = LearningJourneyContent.stepItem(
      level: config.level,
      step: journeyProgress.value.step,
    );

    final newWords = List<String>.from(journeyProgress.value.learnedWords);
    final normalizedWord = stepItem.newWord.trim().toLowerCase();
    if (normalizedWord.isNotEmpty && !newWords.contains(normalizedWord)) {
      newWords.add(normalizedWord);
    }

    int nextLevel = journeyProgress.value.level;
    int nextStep = journeyProgress.value.step + 1;

    if (nextStep >= config.totalSteps) {
      if (nextLevel < LearningJourneyContent.maxLevel) {
        nextLevel += 1;
        nextStep = 0;
      } else {
        nextStep = config.totalSteps - 1;
      }
    }

    journeyProgress.value = journeyProgress.value.copyWith(
      started: true,
      level: nextLevel,
      step: nextStep,
      learnedWords: newWords,
      lastTheme: selectedTheme.value,
      updatedAt: DateTime.now(),
    );

    _persistJourneyState();
    _applyJourneySelection();
    _refreshGuidedContext();
  }

  // ─────────────────────────────────────────────────────────────────────
  //  HISTORY
  // ─────────────────────────────────────────────────────────────────────

  Future<void> fetchHistory() async {
    if (userId.isEmpty) return;
    isLoadingHistory.value = true;
    try {
      final raw = await BestiesApiService.getChatHistory(userId);
      if (raw.isEmpty) return;

      final Map<String, List<ChatMessage>> grouped = {};
      for (final item in raw) {
        final role = item['role']?.toString() ?? 'user';
        final content = item['content']?.toString() ?? '';
        final theme = item['theme']?.toString() ?? 'general';
        final isDialog = item['is_dialog'] == true;

        grouped.putIfAbsent(theme, () => []).add(
              ChatMessage(
                sender: role == 'assistant' ? 'bot' : 'user',
                message: content,
                theme: theme,
                isDialog: isDialog,
              ),
            );
      }

      historyByTheme.assignAll(grouped);
      totalHistoryCount.value = raw.length;
    } catch (e) {
      debugPrint('fetchHistory error: $e');
    } finally {
      isLoadingHistory.value = false;
    }
  }

  List<ChatMessage> get historyForCurrentTheme =>
      historyByTheme[selectedTheme.value] ?? [];

  List<String> get themesWithHistory => historyByTheme.keys.toList();

  // ─────────────────────────────────────────────────────────────────────
  //  DATA LOADERS
  // ─────────────────────────────────────────────────────────────────────

  Future<void> _loadThemes() async {
    themes.assignAll(await BestiesApiService.getThemes());
  }

  Future<void> _loadPrompts() async {
    prompts.assignAll(await BestiesApiService.getPrompts());
  }

  Future<void> _fetchUserProgress() async {
    if (userId.isEmpty) return;
    final data = await BestiesApiService.getUserProgress(userId);
    if (data == null) return;

    if (data['progress'] != null) {
      latestProgress.value = ChatProgressModel.fromJson(
        Map<String, dynamic>.from(data['progress']),
      );
    }
    if (data['latest_assessment'] != null) {
      latestAssessment.value = AssessmentModel.fromJson(
        Map<String, dynamic>.from(data['latest_assessment']),
      );
    }
  }

  // ─────────────────────────────────────────────────────────────────────
  //  THEME & MODE SELECTION
  // ─────────────────────────────────────────────────────────────────────

  void selectTheme(String key, String name, {bool fromJourney = false}) {
    if (isGuidedLearning.value && !fromJourney) {
      stopGuidedLearning();
    }

    final cleanedName = name.split(' - ').first;
    final hasChanged = selectedTheme.value != key;

    selectedTheme.value = key;
    selectedThemeName.value = cleanedName;

    if (hasChanged) {
      _loadMessages();
      backendSuggestedQuestions.clear();
    }

    showProgressCard.value = false;

    if (isDialogMode.value) {
      startDialogPractice();
    }

    if (isGuidedLearning.value) {
      journeyProgress.value = journeyProgress.value.copyWith(
        lastTheme: key,
        updatedAt: DateTime.now(),
      );
      _persistJourneyState();
    }

    _refreshGuidedContext();
    increment();
  }

  void selectMode(
    int promptNumber,
    String modeName, {
    bool fromJourney = false,
  }) {
    if (isGuidedLearning.value && !fromJourney) {
      stopGuidedLearning();
    }

    selectedPromptNumber.value = promptNumber;
    selectedModeName.value = modeName;
    isDialogMode.value = promptNumber == 5;
    tabIndex.value = _tabIndexForPrompt(promptNumber);

    if (promptNumber == 5) {
      startDialogPractice();
    }

    backendSuggestedQuestions.clear();
    _refreshGuidedContext();
    increment();
  }

  int _tabIndexForPrompt(int promptNumber) {
    const map = {1: 0, 2: 1, 3: 2, 4: 3, 5: 4};
    return map[promptNumber] ?? 3;
  }

  void changeTab(int index) {
    const promptMap = {0: 1, 1: 2, 2: 3, 3: 4, 4: 5};
    const nameMap = {
      0: 'New Word',
      1: 'New Sentence',
      2: 'New Meaning',
      3: 'Flow',
      4: 'Dialog',
    };
    selectMode(promptMap[index] ?? 4, nameMap[index] ?? 'Flow');
  }

  // ─────────────────────────────────────────────────────────────────────
  //  DIALOG PRACTICE
  // ─────────────────────────────────────────────────────────────────────

  Future<void> startDialogPractice() async {
    if (userId.isEmpty) return;
    isLoading.value = true;
    try {
      dialogScript
          .assignAll(await BestiesApiService.getDialogs(selectedTheme.value));

      dialogProgress.value = await BestiesApiService.getDialogProgress(
          userId, selectedTheme.value);

      final result = await BestiesApiService.startDialog(
        userId: userId,
        theme: selectedTheme.value,
      );

      final hasDialogInCurrentTheme =
          messages.any((message) => message.isDialog);

      String firstMessage = '';
      final rawFirst = result?['first_message'];
      if (rawFirst is Map<String, dynamic>) {
        firstMessage = rawFirst['message']?.toString() ?? '';
      } else if (rawFirst is Map) {
        firstMessage = rawFirst['message']?.toString() ?? '';
      } else if (rawFirst is String) {
        firstMessage = rawFirst;
      }
      firstMessage = firstMessage.trim();

      if (!hasDialogInCurrentTheme) {
        final safeStart = firstMessage.isNotEmpty
            ? firstMessage
            : 'Hi! Let us start our dialog. You can say: "Hello, how are you?"';
        messages.add(
          ChatMessage(
            sender: 'bot',
            message: safeStart,
            modeUsed: 'Dialog Practice',
            theme: selectedTheme.value,
            isDialog: true,
          ),
        );
        _saveMessages();
        scrollToBottom();
      }

      _appendDebugLog(
        title: 'start-dialog (${selectedTheme.value})',
        lines: [
          'first_message_api: ${firstMessage.isEmpty ? '<empty>' : _shortDebug(firstMessage, max: 180)}',
          'fallback_used: ${firstMessage.isEmpty ? 'yes' : 'no'}',
          'response: ${_shortDebug((result ?? <String, dynamic>{}).toString(), max: 700)}',
        ],
      );
    } catch (e) {
      debugPrint('startDialogPractice error: $e');
      _appendDebugLog(
        title: 'start-dialog (${selectedTheme.value})',
        lines: ['error: ${_shortDebug(e.toString(), max: 300)}'],
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ─────────────────────────────────────────────────────────────────────
  //  LOCAL PERSISTENCE
  // ─────────────────────────────────────────────────────────────────────

  void _loadMessages() {
    messages.clear();
    final key = 'chat_history_${selectedTheme.value}';
    final saved = _storage.read<List>(key);

    if (saved != null && saved.isNotEmpty) {
      messages.assignAll(
        saved.map((e) => ChatMessage.fromJson(Map<String, dynamic>.from(e))),
      );
    } else {
      final serverMsgs = historyForCurrentTheme;
      if (serverMsgs.isNotEmpty) {
        messages.assignAll(serverMsgs);
        _saveMessages();
      }
    }
  }

  void _saveMessages() {
    _storage.write(
      'chat_history_${selectedTheme.value}',
      messages.map((m) => m.toJson()).toList(),
    );
  }

  // ─────────────────────────────────────────────────────────────────────
  //  SCROLL
  // ─────────────────────────────────────────────────────────────────────

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 120), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // ─────────────────────────────────────────────────────────────────────
  //  AI MESSAGE PREP
  // ─────────────────────────────────────────────────────────────────────

  int get _effectiveLevelNumber {
    if (isGuidedLearning.value) {
      return journeyProgress.value.level;
    }

    final lower = learnerLevel.value.toLowerCase();
    if (lower.contains('advanced')) return 4;
    if (lower.contains('intermediate')) return 3;
    return 1;
  }

  String _buildAdaptivePrompt({
    required String userMessage,
    required int promptNumber,
  }) {
    final level = _effectiveLevelNumber;
    final stage = isGuidedLearning.value
        ? currentJourneyConfig.stageType
        : _stageFromPrompt(promptNumber);

    final item = isGuidedLearning.value ? activeLearningItem.value : null;
    final beat = isGuidedLearning.value ? activeStoryBeat.value : null;

    final learnedWords = <String>{
      ...journeyProgress.value.learnedWords,
      if (item != null) item.newWord.toLowerCase(),
    };

    final beginnerRules = switch (level) {
      1 =>
        'Use A1 English only. Max 7 words per sentence. Avoid difficult words.',
      2 => 'Use simple A1-A2 English. Max 10 words per sentence.',
      3 => 'Use easy A2 English. Keep grammar simple and clear.',
      _ => 'Use clear learner-friendly English. Avoid rare vocabulary.',
    };

    final stageRule = switch (stage) {
      LearningStageType.newWord =>
        'Teach exactly 1 new easy word and reuse it in a short sentence.',
      LearningStageType.simpleSentence =>
        'Teach 1 short practical sentence and explain it simply.',
      LearningStageType.guidedDialog =>
        'Continue a dating-style story dialog with warm tone and continuity.',
      LearningStageType.advancedSentence =>
        'Teach one longer sentence but keep meaning easy for learners.',
    };

    final storyRule = beat == null
        ? ''
        : 'Story step: ${beat.title}. Context: ${beat.context}';

    final targetRule = item == null
        ? ''
        : 'Target vocabulary for this step: ${item.newWord}. Target sentence: ${item.sentence}';

    final knownWordsRule = learnedWords.isEmpty
        ? ''
        : 'Prefer these known words: ${learnedWords.join(', ')}. Avoid introducing many unknown words.';

    return '''
You are ${botName.value}, a supportive English learning partner for beginners.
$beginnerRules
$stageRule
$storyRule
$targetRule
$knownWordsRule
Always format your reply in this exact structure:
New Word: <one word>
Sentence: <one short sentence>
Meaning: <simple meaning in easy English>
Reply: <friendly conversation reply to learner>
Learner message: $userMessage
''';
  }

  LearningStageType _stageFromPrompt(int promptNumber) {
    switch (promptNumber) {
      case 1:
        return LearningStageType.newWord;
      case 2:
        return LearningStageType.simpleSentence;
      case 5:
        return LearningStageType.guidedDialog;
      default:
        return LearningStageType.advancedSentence;
    }
  }

  String _ensureStructuredReply(String originalReply) {
    final lower = originalReply.toLowerCase();
    final hasWord = lower.contains('new word:');
    final hasSentence = lower.contains('sentence:');
    final hasMeaning = lower.contains('meaning:');

    if (!isGuidedLearning.value || (hasWord && hasSentence && hasMeaning)) {
      return originalReply;
    }

    final item = activeLearningItem.value;
    if (item == null) {
      return originalReply;
    }

    return '''
New Word: ${item.newWord}
Sentence: ${item.sentence}
Meaning: ${item.meaning}
Reply: $originalReply
''';
  }

  // ─────────────────────────────────────────────────────────────────────
  //  SEND MESSAGE
  // ─────────────────────────────────────────────────────────────────────

  bool _isEmptyApiReply(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty || trimmed.toLowerCase() == 'null';
  }

  bool _isDialogAlreadyCompleted(ChatResponseModel resp) {
    if (!resp.dialogHasError) return false;
    final msg = resp.dialogMessage.trim().toLowerCase();
    final reply = resp.botReply.trim().toLowerCase();
    return msg.contains('already completed') ||
        reply.contains('already completed');
  }

  void _switchDialogToFlowMode({required String reason}) {
    if (selectedPromptNumber.value == 5) {
      selectedPromptNumber.value = 4;
      selectedModeName.value = 'Flow';
      isDialogMode.value = false;
      tabIndex.value = _tabIndexForPrompt(4);
      backendSuggestedQuestions.clear();
      _refreshGuidedContext();
      increment();
    }

    _appendDebugLog(
      title: 'dialog->flow (${selectedTheme.value})',
      lines: ['reason: $reason'],
    );
  }

  Future<ChatResponseModel?> _retryWithPlainMessage({
    required String text,
    required int promptNum,
  }) {
    return BestiesApiService.sendMessage(
      userId: userId,
      userMessage: text,
      promptNumber: promptNum,
      theme: selectedTheme.value,
      learnerLevel: learnerLevel.value,
      journeyLevel: isGuidedLearning.value ? journeyProgress.value.level : null,
      journeyStep:
          isGuidedLearning.value ? journeyProgress.value.step + 1 : null,
      knownWords: isGuidedLearning.value
          ? journeyProgress.value.learnedWords
          : const <String>[],
    );
  }

  String _emptyReplyFallback({
    required int promptNumber,
    required String userText,
  }) {
    final clean = userText.trim();
    if (promptNumber == 5) {
      if (clean.isNotEmpty) {
        return 'Thanks for your message. Let us continue our dialog. Can you tell me one thing about your day?';
      }
      return 'Let us continue our dialog. Tell me one small thing about your day.';
    }
    return 'I did not get a full reply. Please send one short sentence and I will help.';
  }

  String _apiFailureFallback() {
    final apiError = BestiesApiService.lastSendMessageError;
    if (apiError != null && apiError.trim().isNotEmpty) {
      final compact = apiError.length > 170
          ? '${apiError.substring(0, 170).trimRight()}...'
          : apiError;
      return 'Could not get response from API: $compact';
    }
    return 'Could not get response from API. Please try again.';
  }

  Future<void> sendMessage([int? overridePromptNumber]) async {
    if (isLoading.value) return;

    final text = messageController.text.trim();
    if (text.isEmpty) return;

    int promptNum = overridePromptNumber ?? selectedPromptNumber.value;
    if (!isGuidedLearning.value &&
        promptNum == 5 &&
        completedDialogThemes.contains(selectedTheme.value)) {
      _switchDialogToFlowMode(reason: 'theme_dialog_completed_cached');
      promptNum = 4;
    }

    String debugFallback = 'none';
    String debugBotReply = '';
    String debugEvent = 'send-message';

    messages.add(
      ChatMessage(
        sender: 'user',
        message: text,
        promptNumber: promptNum.toString(),
        theme: selectedTheme.value,
      ),
    );

    _autoCollapseSuggestionsAfterFirstUserMessage();

    messageController.clear();
    isLoading.value = true;
    showProgressCard.value = false;
    _saveMessages();
    scrollToBottom();
    increment();

    final preparedMessage = _buildAdaptivePrompt(
      userMessage: text,
      promptNumber: promptNum,
    );

    try {
      final resp = await BestiesApiService.sendMessage(
        userId: userId,
        userMessage: preparedMessage,
        promptNumber: promptNum,
        theme: selectedTheme.value,
        learnerLevel: learnerLevel.value,
        journeyLevel:
            isGuidedLearning.value ? journeyProgress.value.level : null,
        journeyStep:
            isGuidedLearning.value ? journeyProgress.value.step + 1 : null,
        knownWords: isGuidedLearning.value
            ? journeyProgress.value.learnedWords
            : const <String>[],
      );

      ChatResponseModel? workingResp = resp;

      if (workingResp != null && _isEmptyApiReply(workingResp.botReply)) {
        debugFallback = 'empty_reply_retry';
        final retryResp = await _retryWithPlainMessage(
          text: text,
          promptNum: promptNum,
        );
        if (retryResp != null && !_isEmptyApiReply(retryResp.botReply)) {
          workingResp = retryResp;
          debugFallback = 'retry_success';
        } else {
          debugFallback = 'retry_failed';
        }
      }

      if (workingResp != null) {
        _applyResponseSuggestions(workingResp);

        final rawBotReply = workingResp.botReply.trim();
        final hasBotReply = !_isEmptyApiReply(rawBotReply);
        final isDialogCompleted = _isDialogAlreadyCompleted(workingResp);
        if (isDialogCompleted &&
            !completedDialogThemes.contains(selectedTheme.value)) {
          completedDialogThemes.add(selectedTheme.value);
        }
        if (isDialogCompleted && !isGuidedLearning.value) {
          _switchDialogToFlowMode(reason: 'api_dialog_already_completed');
        }
        final finalReply = isDialogCompleted
            ? 'Great job! You completed this dialog theme.\nPlease choose another theme to continue speaking.'
            : (hasBotReply
                ? _ensureStructuredReply(rawBotReply)
                : _emptyReplyFallback(promptNumber: promptNum, userText: text));

        final botMsg = ChatMessage(
          sender: 'bot',
          message: finalReply,
          promptNumber: workingResp.promptNumber,
          modeUsed: workingResp.modeName,
          correction: workingResp.correction,
          theme: workingResp.theme,
          isDialog: promptNum == 5,
        );
        debugBotReply = botMsg.message;
        messages.add(botMsg);

        historyByTheme.putIfAbsent(selectedTheme.value, () => []);
        historyByTheme[selectedTheme.value]!
          ..add(ChatMessage(
              sender: 'user', message: text, theme: selectedTheme.value))
          ..add(botMsg);
        historyByTheme.refresh();

        if (workingResp.progress != null) {
          latestProgress.value = workingResp.progress;
          showProgressCard.value = true;
        }
        if (workingResp.assessment != null) {
          latestAssessment.value = workingResp.assessment;
        }

        if (isDialogMode.value && userId.isNotEmpty) {
          dialogProgress.value = await BestiesApiService.getDialogProgress(
              userId, selectedTheme.value);
        }

        if (hasBotReply && !workingResp.dialogHasError) {
          _markGuidedStepCompleted(usedPromptNumber: promptNum);
        } else {
          debugFallback = debugFallback == 'none'
              ? 'empty_reply_fallback'
              : '${debugFallback}_fallback';
          if (workingResp.dialogHasError) {
            debugFallback = isDialogCompleted
                ? 'dialog_completed_switch_to_flow'
                : 'dialog_has_error';
          }
        }
      } else {
        debugEvent = 'send-message-failed';
        debugFallback = 'api_null';
        messages.add(
          ChatMessage(
            sender: 'bot',
            message: _apiFailureFallback(),
          ),
        );
      }

      final reqBody = BestiesApiService.lastSendMessageRequestBody;
      final reqCompact = reqBody == null
          ? '-'
          : reqBody.entries.map((e) => '${e.key}=${e.value}').join(' | ');
      final rawApiBody = BestiesApiService.lastSendMessageRawBody ??
          BestiesApiService.lastSendMessageBodyPreview ??
          '';
      _appendDebugLog(
        title: '$debugEvent (${selectedTheme.value}/p$promptNum)',
        lines: [
          'user_text: ${_shortDebug(text, max: 200)}',
          'prepared_prompt: ${_shortDebug(preparedMessage, max: 350)}',
          'request_body: ${_shortDebug(reqCompact, max: 800)}',
          'status_code: ${BestiesApiService.lastSendMessageStatusCode ?? '-'}',
          'api_error: ${BestiesApiService.lastSendMessageError ?? '-'}',
          'api_response: ${_shortDebug(rawApiBody, max: 1200)}',
          'fallback_mode: $debugFallback',
          if (debugBotReply.isNotEmpty)
            'bot_reply_shown: ${_shortDebug(debugBotReply, max: 350)}',
        ],
      );
    } catch (e) {
      messages.add(
        ChatMessage(
          sender: 'bot',
          message: 'Network error. Please check your connection.',
        ),
      );
      debugPrint('sendMessage error: $e');
      _appendDebugLog(
        title: 'send-message-exception (${selectedTheme.value}/p$promptNum)',
        lines: [
          'user_text: ${_shortDebug(text, max: 200)}',
          'prepared_prompt: ${_shortDebug(preparedMessage, max: 350)}',
          'exception: ${_shortDebug(e.toString(), max: 450)}',
        ],
      );
    } finally {
      isLoading.value = false;
      _saveMessages();
      scrollToBottom();
      _refreshGuidedContext();
      increment();
    }
  }

  // ─────────────────────────────────────────────────────────────────────
  //  CLEAR
  // ─────────────────────────────────────────────────────────────────────

  void clearChat() {
    messages.clear();
    showProgressCard.value = false;
    _storage.remove('chat_history_${selectedTheme.value}');
    historyByTheme.remove(selectedTheme.value);
    historyByTheme.refresh();
    increment();
  }

  void increment() => count.value++;
}
