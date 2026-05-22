
// import 'package:bestie/app/data/apis/api_models/quiz_answer_model.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../common/common_widgets.dart';
// import '../../../data/apis/api_constants/api_key_constants.dart';
// import '../../../data/apis/api_methods/api_methods.dart';
// import '../../../data/apis/api_models/next_question_model.dart';
//
// class NounScreenController extends GetxController {
//   //TODO: Implement NounScreenController
//
//   final count = 0.obs;
//   final showLoading = false.obs;
//
//   late VideoPlayerController videoPlayerController;
//   var isPlaying = false.obs;
//   var isInitialized = false.obs;
//   var currentQuestion = "".obs;
//   var currentAnswer = "".obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     // videoPlayerController = VideoPlayerController.asset("assets/video/video.mp4")
//     videoPlayerController = VideoPlayerController.asset("assets/video/new-video.mp4")
//       ..initialize().then((_) {
//         isInitialized.value = true;
//         videoPlayerController.setLooping(true); // optional
//         videoPlayerController.play();
//         isPlaying.value = true;
//       }).catchError((error) {
//         print("Video initialization error: $error");
//       });
//   }
//
//   void playPause() {
//     if (videoPlayerController.value.isPlaying) {
//       videoPlayerController.pause();
//       isPlaying.value = false;
//     } else {
//       videoPlayerController.play();
//       isPlaying.value = true;
//     }
//   }
//   void stop() {
//     videoPlayerController.pause();
//     videoPlayerController.seekTo(Duration.zero);
//     isPlaying.value = false;
//   }
//
//   void forward() {
//     final current = videoPlayerController.value.position;
//     final duration = videoPlayerController.value.duration;
//     final skip = current + Duration(seconds: 5);
//
//     if (skip < duration) {
//       videoPlayerController.seekTo(skip);
//     } else {
//       videoPlayerController.seekTo(duration);
//     }
//   }
//
//   void backward() {
//     final current = videoPlayerController.value.position;
//     final skip = current - Duration(seconds: 5);
//
//     if (skip > Duration.zero) {
//       videoPlayerController.seekTo(skip);
//     } else {
//       videoPlayerController.seekTo(Duration.zero);
//     }
//   }
//
//   Future<void> detailLessons({required String lessonId}) async {
//     showLoading.value = true;
//
//     try {
//       SharedPreferences sp = await SharedPreferences.getInstance();
//       String? savedUserId = sp.getString(ApiKeyConstants.userId);
//       print(" UserId: $savedUserId");
//
//       if (savedUserId == null || savedUserId.isEmpty) {
//         CommonWidgets.showMyToastMessage("User ID not found");
//         showLoading.value = false;
//         return;
//       }
//
//       Map<String, String> bodyParams = {
//         ApiKeyConstants.userId: savedUserId,
//         ApiKeyConstants.lessonId: lessonId,
//       };
//
//       print("Check data : $bodyParams");
//
//       NextQuestionModel? nextQuestionModel = await ApiMethods.nextQuestion(
//         context: Get.context!,
//         bodyParams: bodyParams,
//       );
//
//       if (nextQuestionModel != null && nextQuestionModel.status != '0') {
//         if (nextQuestionModel.result != null) {
//           currentQuestion.value = nextQuestionModel.result!.question ?? "";
//           await detailAnswer(lessonId: lessonId);
//           print("data is ${nextQuestionModel.result?.question.toString()}") ;
//           print("LessonId: ${nextQuestionModel.result!.lessonId}");
//           print("Question: ${nextQuestionModel.result!.question}");
//         }
//
//         CommonWidgets.showMyToastMessage("Question loaded successfully");
//       } else {
//         CommonWidgets.showMyToastMessage(
//           nextQuestionModel?.status == '0'
//               ? "No questions found"
//               : "Something went wrong",
//         );
//       }
//     } catch (e) {
//       CommonWidgets.showMyToastMessage("Something went wrong: $e");
//     } finally {
//       showLoading.value = false;
//     }
//   }
//
//
//
//
//
//
//   Future<void> detailAnswer({required String lessonId}) async {
//     showLoading.value = true;
//
//     try {
//       SharedPreferences sp = await SharedPreferences.getInstance();
//       String? savedUserId = sp.getString(ApiKeyConstants.userId);
//       print("UserId: $savedUserId");
//       if (savedUserId == null || savedUserId.isEmpty) {
//         CommonWidgets.showMyToastMessage("User ID not found");
//         showLoading.value = false;
//         return;
//       }
//
//       Map<String, String> bodyParams = {
//         ApiKeyConstants.userId: savedUserId,
//         ApiKeyConstants.lessonId: lessonId,
//       };
//
//       print("Check data : $bodyParams");
//
//       QuizAnswerModel? quizAnswerModel = await ApiMethods.quizAnswer(
//         context: Get.context!,
//         bodyParams: bodyParams,
//       );
//
//       if (quizAnswerModel != null && quizAnswerModel.status != '0') {
//         if (quizAnswerModel.result != null) {
//           currentAnswer.value = quizAnswerModel.result!.correct == true
//               ? "Correct Answer"
//               : " Wrong Answer";
//
//           print("Correct: ${quizAnswerModel.result!.correct}");
//           print("Attempt: ${quizAnswerModel.result!.attempt}");
//           print("MaxTries: ${quizAnswerModel.result!.maxTries}");
//           print("Quiz Answer Response: $quizAnswerModel");
//         }
//
//         CommonWidgets.showMyToastMessage("Question loaded successfully");
//       } else {
//         CommonWidgets.showMyToastMessage(
//           quizAnswerModel?.status == '0'
//               ? "No questions found"
//               : "Something went wrong",
//         );
//       }
//     } catch (e) {
//       CommonWidgets.showMyToastMessage("Something went wrong: $e");
//     } finally {
//       showLoading.value = false;
//     }
//   }
//
//   @override
//   void onReady() {
//     super.onReady();
//   }
//
//   @override
//   void onClose() {
//     videoPlayerController.dispose();
//     super.onClose();
//   }
//
//   void increment() => count.value++;
// }

import 'dart:async';
import 'package:bestie/app/data/apis/api_models/quiz_answer_model.dart';
import 'package:bestie/app/data/apis/api_models/next_question_model.dart';
import 'package:bestie/app/data/apis/api_constants/api_key_constants.dart';
import 'package:bestie/app/data/apis/api_methods/api_methods.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:video_player/video_player.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../common/colors.dart';
import '../../../common/common_methods.dart';
import '../../../common/friendly_message_builder.dart';

enum AudioState { idle, loading, playing, paused, completed, error }
enum MessageType { question, userAnswer, correct, encouragement, hint, showAnswer, lessonComplete }

class NounScreenController extends GetxController {
  // ==================== UI Controllers ====================
  final listKey = GlobalKey<AnimatedListState>();
  final ScrollController scrollController = ScrollController();
  final ScrollController scrollControllerList = ScrollController();
  final TextEditingController answerController = TextEditingController();
  final FocusNode focusNodeAnswer = FocusNode();

  // ==================== Reactive Variables ====================
  final count = 0.obs;
  final showLoading = false.obs;
  final isVideoPlaying = false.obs;
  final isInitialized = false.obs;
  final messages = <ChatMessage>[].obs;

  // Question Data
  final currentQuestion = "".obs;
  final currentQuestionId = "".obs;
  final currentTopic = "".obs;
  final currentQtype = "".obs;
  final formula = "".obs;
  final hint = "".obs;
  final canRetry = true.obs;
  final shouldMoveNext = false.obs;
  final isLessonComplete = false.obs;

  // Audio State
  final audioState = AudioState.idle.obs;
  final audioDuration = Duration.zero.obs;
  final audioPosition = Duration.zero.obs;
  final currentAudioUrl = "".obs;

  // Speech Recognition
  final isListening = false.obs;
  final isSending = false.obs;
  final recognizedWords = ''.obs;
  final speechAvailable = false.obs;

  // ==================== Player Instances ====================
  late VideoPlayerController videoPlayerController;
  late AudioPlayer _audioPlayer;
  final SpeechToText _speech = SpeechToText();

  // ==================== User Data ====================
  String userId = '';
  String gender = '';
  String lessonId = '';

  // ==================== Stream Subscriptions ====================
  StreamSubscription? _audioPositionSubscription;
  StreamSubscription? _audioDurationSubscription;
  StreamSubscription? _audioStateSubscription;

  // ==================== Getters ====================
  bool get isInputEnabled => canRetry.value && !isLessonComplete.value;

  // ==================== Lifecycle ====================

  @override
  Future<void> onInit() async {
    super.onInit();
    await _initializeAll();
  }

  Future<void> _initializeAll() async {
    try {
      SharedPreferences sp = await SharedPreferences.getInstance();
      userId = sp.getString(ApiKeyConstants.userId) ?? '';
      gender = sp.getString(ApiKeyConstants.gender) ?? '';

      await _initializeVideoPlayer();
      await _initializeAudioPlayer();
      await _initializeSpeechRecognition();

      lessonId = Get.arguments['lessonId'] ?? "1";
      await fetchNextQuestion(skip: false);

    } catch (e) {
      print("Initialization error: $e");
      CommonWidgets.showMyToastMessage("Initialization failed");
    }
  }

  // ==================== Video Player ====================

  Future<void> _initializeVideoPlayer() async {
    try {
      final videoAsset = gender == "female"
          ? "assets/video/male_video.mp4"
          : "assets/video/video.mp4";
      
      print("Initializing video player with asset: $videoAsset");

      videoPlayerController = VideoPlayerController.asset(videoAsset);
      await videoPlayerController.initialize();
      videoPlayerController.setLooping(true);
      videoPlayerController.setVolume(0.0);

      isInitialized.value = true;
      print("Video player initialized");
    } catch (e) {
      print("Video initialization error: $e");
    }
  }

  // ==================== Audio Player ====================

  Future<void> _initializeAudioPlayer() async {
    _audioPlayer = AudioPlayer();

    _audioDurationSubscription = _audioPlayer.durationStream.listen((duration) {
      audioDuration.value = duration ?? Duration.zero;
    });

    _audioPositionSubscription = _audioPlayer.positionStream.listen((position) {
      audioPosition.value = position;
    });

    _audioStateSubscription = _audioPlayer.playerStateStream.listen((state) {
      _handleAudioStateChange(state);
    });

    print("Audio player initialized");
  }

  void _handleAudioStateChange(PlayerState state) {
    switch (state.processingState) {
      case ProcessingState.idle:
        audioState.value = AudioState.idle;
        break;
      case ProcessingState.loading:
      case ProcessingState.buffering:
        audioState.value = AudioState.loading;
        break;
      case ProcessingState.ready:
        audioState.value = state.playing ? AudioState.playing : AudioState.paused;
        break;
      case ProcessingState.completed:
        audioState.value = AudioState.completed;
        _onAudioComplete();
        break;
    }
    increment();
  }

  void _onAudioComplete() {
    stopVideoOnly();
    audioState.value = AudioState.completed;
    print("Audio playback completed :: ${audioState.value.toString()}");

  }

  // ==================== Audio-Video Sync Methods ====================

  Future<void> playAudioWithVideoSync(String audioUrl, {bool fromStart = true}) async {
    if (audioUrl.isEmpty) return;

    try {
      currentAudioUrl.value = audioUrl;
      audioState.value = AudioState.loading;

      await _audioPlayer.stop();
      await videoPlayerController.pause();

      if (fromStart) {
        await videoPlayerController.seekTo(Duration.zero);
      }

      await _audioPlayer.setUrl(audioUrl);
      audioDuration.value = await _audioPlayer.duration ?? Duration.zero;

      await _startSyncedPlayback();

    } catch (e) {
      print("Audio playback error: $e");
      audioState.value = AudioState.error;
    }
  }

  Future<void> _startSyncedPlayback() async {
    try {
      await videoPlayerController.play();
      isVideoPlaying.value = true;
      await _audioPlayer.play();
      audioState.value = AudioState.playing;
      increment();
    } catch (e) {
      print("Synced playback error: $e");
    }
  }

  Future<void> pausePlayback() async {
    try {
      await _audioPlayer.pause();
      await videoPlayerController.pause();
      isVideoPlaying.value = false;
      audioState.value = AudioState.paused;
      increment();
    } catch (e) {
      print("Pause error: $e");
    }
  }

  Future<void> resumePlayback() async {
    try {
      if (audioState.value == AudioState.paused) {
        await videoPlayerController.play();
        await _audioPlayer.play();
        isVideoPlaying.value = true;
        audioState.value = AudioState.playing;
        increment();
      }
    } catch (e) {
      print("Resume error: $e");
    }
  }

  Future<void> stopPlayback() async {
    try {
      await _audioPlayer.stop();
      await videoPlayerController.pause();
      await videoPlayerController.seekTo(Duration.zero);
      isVideoPlaying.value = false;
      audioState.value = AudioState.idle;
      increment();
    } catch (e) {
      print("Stop error: $e");
    }
  }

  void stopVideoOnly() {
    videoPlayerController.pause();
    videoPlayerController.seekTo(Duration.zero);
    isVideoPlaying.value = false;
  }

  Future<void> replayAudio() async {
    if (currentAudioUrl.value.isNotEmpty) {
      await playAudioWithVideoSync(currentAudioUrl.value, fromStart: true);
    }
  }

  Future<void> togglePlayPause() async {
    if (audioState.value == AudioState.playing) {
      await pausePlayback();
    } else if (audioState.value == AudioState.paused) {
      await resumePlayback();
    } else if (audioState.value == AudioState.completed) {
      await replayAudio();
    }
  }

  // ==================== Speech Recognition ====================

  Future<void> _initializeSpeechRecognition() async {
    try {
      final status = await Permission.microphone.request();
      if (status != PermissionStatus.granted) {
        print("Microphone permission denied");
        return;
      }

      speechAvailable.value = await _speech.initialize(
        onStatus: (status) => print("Speech status: $status"),
        onError: (error) => _handleSpeechError(error.errorMsg),
      );

      print("Speech recognition initialized: ${speechAvailable.value}");
    } catch (e) {
      print("Speech initialization error: $e");
    }
  }

  void _handleSpeechError(String errorMsg) {
    String message = "Please try again 😊";

    switch (errorMsg) {
      case "error_audio_error":
        message = "Microphone issue. Please try again! 🎤";
        break;
      case "error_no_match":
        message = "I couldn't hear that. Please speak clearly! 👂";
        break;
      case "error_speech_timeout":
        message = "I didn't hear anything. Try again! 🔊";
        break;
      case "error_network":
        message = "Network issue. Check your connection! 📶";
        break;
    }

    Get.snackbar(
      "Let's Try Again! 😊",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange[100],
      colorText: Colors.orange[900],
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.mic, color: Colors.orange),
    );

    stopListening();
  }

  Future<void> startListening() async {
    if (!canRetry.value) {
      _showFriendlyMessage("Tap 'Next' to continue learning! 🚀");
      return;
    }

    if (_speech.isListening || isListening.value) return;

    try {
      await stopPlayback();
      await Future.delayed(const Duration(milliseconds: 300));

      if (!speechAvailable.value) {
        speechAvailable.value = await _speech.initialize(
          onStatus: (status) => print("Speech status: $status"),
          onError: (error) => _handleSpeechError(error.errorMsg),
        );
      }

      if (!speechAvailable.value) {
        _showFriendlyMessage("Voice input isn't available. Try typing instead! ⌨️");
        return;
      }

      isListening.value = true;
      recognizedWords.value = "";

      await _speech.listen(
        onResult: (result) {
          recognizedWords.value = result.recognizedWords;
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        cancelOnError: false,
        partialResults: true,
        listenMode: ListenMode.dictation,
      );

      Get.dialog(
        MicDialog(controller: this),
        barrierDismissible: false,
      );

    } catch (e) {
      print("Start listening error: $e");
      _showFriendlyMessage("Voice input had an issue. Try typing! ⌨️");
      stopListening();
    }
  }

  Future<void> stopListening({bool sendMessage = false}) async {
    try {
      if (_speech.isListening) {
        await _speech.stop();
      }
    } catch (e) {
      print("Error stopping speech: $e");
    }

    final textToSend = recognizedWords.value.trim();
    isListening.value = false;
    recognizedWords.value = "";

    if (Get.isDialogOpen ?? false) {
      Get.back();
    }

    if (sendMessage && textToSend.isNotEmpty) {
      await _submitAnswer(textToSend);
    }
  }

  void _showFriendlyMessage(String message) {
    Get.snackbar(
      "Hey! 👋",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: primaryColor.withOpacity(0.9),
      colorText: Colors.black,
      duration: const Duration(seconds: 2),
    );
  }

  // ==================== API Methods ====================

  Future<void> fetchNextQuestion({required bool skip}) async {
    await stopPlayback();
    showLoading.value = true;

    try {
      Map<String, String> bodyParams = {
        ApiKeyConstants.userId: userId,
        ApiKeyConstants.lessonId: lessonId,
        ApiKeyConstants.skip: skip.toString(),
      };

      print("Fetching next question: $bodyParams");

      NextQuestionModel? response = await ApiMethods.nextQuestion(
        context: Get.context!,
        bodyParams: bodyParams,
      );

      if (response != null && response.status != '0' && response.result != null) {
        await _handleQuestionResponse(response);
      } else if (response?.status == '0') {
        // Lesson might be complete
        _handleLessonComplete(response?.message);
      } else {
        _showFriendlyMessage(response?.message ?? "Let's try again! 🔄");
      }
    } catch (e) {
      print("Error fetching question: $e");
      _showFriendlyMessage("Something went wrong. Let's try again! 🔄");
    } finally {
      showLoading.value = false;
    }
  }

  Future<void> _handleQuestionResponse(NextQuestionModel response) async {
    final result = response.result!;

    // Update state
    currentQuestionId.value = result.questionId ?? "";
    currentQuestion.value = result.question ?? "";
    currentTopic.value = result.topic ?? "";
    currentQtype.value = result.qtype ?? "";
    formula.value = result.formula ?? "";
    hint.value = result.hint ?? "";
    canRetry.value = true;
    shouldMoveNext.value = false;
    isLessonComplete.value = false;

    // Build friendly question message
    final optionsList = result.options ?? [];
    final questionMessage = FriendlyMessageBuilder.buildQuestionMessage(
      question: currentQuestion.value,
      options: optionsList,
    );

    // Add question to chat
    _addMessage(ChatMessage(
      text: questionMessage,
      messageType: MessageType.question,
      audioUrl: result.questionAudioUrl,
    ));

    // Play audio with video sync
    if (result.questionAudioUrl?.isNotEmpty == true) {
      await Future.delayed(const Duration(milliseconds: 500));
      await playAudioWithVideoSync(result.questionAudioUrl!);
    }

    scrollToTop();
    increment();
  }

  void _handleLessonComplete(String? message) {
    isLessonComplete.value = true;
    canRetry.value = false;
    shouldMoveNext.value = true;

    final completeMessage = FriendlyMessageBuilder.buildLessonCompleteMessage(
      message: message,
    );

    _addMessage(ChatMessage(
      text: completeMessage,
      messageType: MessageType.lessonComplete,
    ));

    scrollToBottomList();
    increment();
  }

  Future<void> submitTypedAnswer() async {
    final answerText = answerController.text.trim();
    if (answerText.isEmpty) {
      _showFriendlyMessage("Type your answer first! ✍️");
      return;
    }

    if (!canRetry.value) {
      _showFriendlyMessage("Tap 'Next' to continue! 🚀");
      return;
    }

    await _submitAnswer(answerText);
    answerController.clear();
  }

  Future<void> _submitAnswer(String answerText) async {
    if (answerText.isEmpty) return;

    // Add user message
    _addMessage(ChatMessage(
      text: answerText,
      messageType: MessageType.userAnswer,
      isUser: true,
    ));
    scrollToBottomList();

    isSending.value = true;

    try {
      Map<String, String> bodyParams = {
        ApiKeyConstants.userId: userId,
        ApiKeyConstants.lessonId: lessonId,
        ApiKeyConstants.answer: answerText,
      };

      print("Submitting answer: $bodyParams");

      QuizAnswerModel? response = await ApiMethods.quizAnswer(
        context: Get.context!,
        bodyParams: bodyParams,
      );

      if (response != null && response.result != null) {
        await _handleAnswerResponse(response);
      } else {
        _showFriendlyMessage("Let's try that again! 🔄");
      }
    } catch (e) {
      print("Error submitting answer: $e");
      _showFriendlyMessage("Something went wrong. Try again! 🔄");
    } finally {
      isSending.value = false;
      CommonMethods.unFocsKeyBoard();
    }
  }

  Future<void> _handleAnswerResponse(QuizAnswerModel response) async {
    final result = response.result!;

    // Update state
    canRetry.value = result.canRetry ?? true;
    shouldMoveNext.value = result.shouldMoveNext ?? false;

    String replyText;
    String? audioUrl;
    MessageType messageType;

    if (result.correct == "true") {
      // ✅ CORRECT ANSWER
      replyText = FriendlyMessageBuilder.buildCorrectAnswerMessage(
        feedbackMessage: result.feedbackMessage,
      );
      audioUrl = result.feedbackAudioUrl ?? result.correctAnswerAudioUrl;
      messageType = MessageType.correct;
      canRetry.value = false;
      shouldMoveNext.value = true;

    } else if (result.correct == "complete") {
      // 🎉 LESSON COMPLETE
      _handleLessonComplete(response.message);
      return;

    } else if (result.showCorrectAnswer == true || result.canRetry == false) {
      // 📖 SHOW CORRECT ANSWER (max attempts reached - but friendly!)
      replyText = FriendlyMessageBuilder.buildShowAnswerMessage(
        acceptedAnswers: result.acceptedAnswers,
        correctAnswer: result.correctAnswer,
        rule: result.rule,
        explanation: result.explanation,
        topic: currentTopic.value,
        qtype: currentQtype.value,
      );
      audioUrl = result.correctAnswerAudioUrl ?? result.feedbackAudioUrl;
      messageType = MessageType.showAnswer;
      canRetry.value = false;
      shouldMoveNext.value = true;

    } else if (result.hint?.isNotEmpty == true) {
      // 💡 HINT MESSAGE (second attempt)
      replyText = FriendlyMessageBuilder.buildHintMessage(
        hint: result.hint,
        feedbackMessage: result.feedbackMessage,
        topic: currentTopic.value,
        qtype: currentQtype.value,
      );
      audioUrl = result.hintAudioUrl ?? result.feedbackAudioUrl;
      messageType = MessageType.hint;

    } else {
      // 😊 ENCOURAGEMENT (first attempt)
      replyText = FriendlyMessageBuilder.buildFirstAttemptMessage(
        userAnswer: answerController.text,
        feedbackMessage: result.feedbackMessage,
        topic: currentTopic.value,
        qtype: currentQtype.value,
      );
      audioUrl = result.feedbackAudioUrl;
      messageType = MessageType.encouragement;
    }

    // Add reply message
    _addMessage(ChatMessage(
      text: replyText,
      messageType: messageType,
      audioUrl: audioUrl,
      grammarCorrections: result.grammarCorrections,
    ));

    scrollToBottomList();

    // Play audio with video sync
    if (audioUrl?.isNotEmpty == true) {
      await playAudioWithVideoSync(audioUrl!);
    }

    increment();
  }

  // ==================== Helper Methods ====================

  void _addMessage(ChatMessage message) {
    messages.add(message);
    listKey.currentState?.insertItem(messages.length - 1);
  }

  void scrollToTop() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollToBottomList() {
    if (scrollControllerList.hasClients) {
      Future.delayed(const Duration(milliseconds: 100), () {
        scrollControllerList.animateTo(
          scrollControllerList.position.maxScrollExtent + 150,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      });
    }
  }

  void goToNextQuestion() {
    messages.clear();
    listKey.currentState?.dispose();
    canRetry.value = true;
    shouldMoveNext.value = false;
    isLessonComplete.value = false;
    fetchNextQuestion(skip: true);
  }

  void increment() => count.value++;

  // ==================== Cleanup ====================

  @override
  void onClose() {
    _audioPositionSubscription?.cancel();
    _audioDurationSubscription?.cancel();
    _audioStateSubscription?.cancel();
    _audioPlayer.dispose();
    videoPlayerController.dispose();
    scrollController.dispose();
    scrollControllerList.dispose();
    answerController.dispose();
    focusNodeAnswer.dispose();
    super.onClose();
  }
}

// ==================== Chat Message Model ====================

class ChatMessage {
  final String text;
  final MessageType messageType;
  final bool isUser;
  final String? audioUrl;
  final List<GrammarCorrection>? grammarCorrections;

  ChatMessage({
    required this.text,
    required this.messageType,
    this.isUser = false,
    this.audioUrl,
    this.grammarCorrections,
  });
}

// ==================== Mic Dialog ====================

class MicDialog extends StatelessWidget {
  final NounScreenController controller;

  const MicDialog({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Animated Mic Icon
            Obx(() => TweenAnimationBuilder<double>(
              tween: Tween(
                begin: 1.0,
                end: controller.isListening.value ? 1.2 : 1.0,
              ),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              builder: (context, scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: controller.isListening.value
                            ? [Colors.green[400]!, Colors.green[600]!]
                            : [Colors.grey, Colors.grey[400]!],
                      ),
                      boxShadow: controller.isListening.value
                          ? [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.4),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ]
                          : [],
                    ),
                    child: const Icon(
                      Icons.mic,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            )),

            const SizedBox(height: 24),

            // Friendly Status Text
            Obx(() => Text(
              controller.isListening.value ? "🎙️ I'm listening..." : "Done!",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: controller.isListening.value ? Colors.green[700] : Colors.grey[800],
              ),
            )),

            const SizedBox(height: 8),

            Text(
              "Speak clearly, take your time! 😊",
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),

            const SizedBox(height: 16),

            // Recognized Words Display
            Container(
              constraints: const BoxConstraints(maxHeight: 120, minHeight: 60),
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green[200]!),
              ),
              child: SingleChildScrollView(
                child: Obx(() => Text(
                  controller.recognizedWords.value.isEmpty
                      ? "Your answer will appear here... 💭"
                      : controller.recognizedWords.value,
                  style: TextStyle(
                    fontSize: 16,
                    color: controller.recognizedWords.value.isEmpty
                        ? Colors.grey[400]
                        : Colors.black87,
                    fontWeight: controller.recognizedWords.value.isEmpty
                        ? FontWeight.normal
                        : FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                )),
              ),
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => controller.stopListening(sendMessage: false),
                    icon: const Icon(Icons.close, size: 18),
                    label: const Text("Cancel"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      foregroundColor: Colors.grey[700],
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Obx(() => ElevatedButton.icon(
                    onPressed: controller.recognizedWords.value.trim().isEmpty
                        ? null
                        : () => controller.stopListening(sendMessage: true),
                    icon: const Icon(Icons.send, size: 18),
                    label: const Text("Send"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[500],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                      disabledBackgroundColor: Colors.grey[300],
                      disabledForegroundColor: Colors.grey[500],
                    ),
                  )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}




// import 'package:bestie/app/data/apis/api_models/quiz_answer_model.dart';
// import 'package:bestie/app/data/apis/api_constants/api_key_constants.dart';
// import 'package:bestie/app/data/apis/api_methods/api_methods.dart';
// import 'package:bestie/app/common/common_widgets.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:video_player/video_player.dart';
// import 'package:speech_to_text/speech_to_text.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// import '../../../common/common_methods.dart';
// import '../../../common/colors.dart';
//
// class NextWithAudioResult {
//   final String status;
//   final String? userId;
//   final int? lessonId;
//   final String? lessonName;
//   final String? lessonDescription;
//   final String? lessonTopic;
//   final int? currentQuestionNumber;
//   final String question;
//   final String? questionAudioUrl;
//   final String? formula;
//   final String? positiveAnswer;
//   final String? negativeAnswer;
//   final List<String> options;
//   final bool hasNext;
//   final int? totalQuestions;
//   final int? nextQuestionNumber;
//   final double progressPercentage;
//   final bool completed;
//   final String? aiVoice;
//   final int? maxAttempts;
//   final int? currentAttempt;
//
//   NextWithAudioResult({
//     required this.status,
//     this.userId,
//     this.lessonId,
//     this.lessonName,
//     this.lessonDescription,
//     this.lessonTopic,
//     this.currentQuestionNumber,
//     required this.question,
//     this.questionAudioUrl,
//     this.formula,
//     this.positiveAnswer,
//     this.negativeAnswer,
//     required this.options,
//     required this.hasNext,
//     this.totalQuestions,
//     this.nextQuestionNumber,
//     required this.progressPercentage,
//     required this.completed,
//     this.aiVoice,
//     this.maxAttempts,
//     this.currentAttempt,
//   });
//
//   factory NextWithAudioResult.fromJson(Map<String, dynamic> json) {
//     return NextWithAudioResult(
//       status: json['status']?.toString() ?? '0',
//       userId: json['user_id'],
//       lessonId: json['lesson_id'] is int
//           ? json['lesson_id']
//           : int.tryParse(json['lesson_id']?.toString() ?? '0'),
//       lessonName: json['lesson_name'],
//       lessonDescription: json['lesson_description'],
//       lessonTopic: json['lesson_topic'],
//       currentQuestionNumber: json['current_question_number'] is int
//           ? json['current_question_number']
//           : int.tryParse(json['current_question_number']?.toString() ?? '0'),
//       question: json['question']?.toString() ?? '',
//       questionAudioUrl: json['question_audio_url']?.toString(),
//       formula: json['formula']?.toString(),
//       positiveAnswer: json['positive_answer']?.toString(),
//       negativeAnswer: json['negative_answer']?.toString(),
//       options: json['options'] != null
//           ? List<String>.from(
//               (json['options'] as List).map((e) => e.toString()),
//             )
//           : [],
//       hasNext: json['has_next'] == true,
//       totalQuestions: json['total_questions'] is int
//           ? json['total_questions']
//           : int.tryParse(json['total_questions']?.toString() ?? '0'),
//       nextQuestionNumber: json['next_question_number'] is int
//           ? json['next_question_number']
//           : int.tryParse(json['next_question_number']?.toString() ?? '0'),
//       progressPercentage:
//           double.tryParse(json['progress_percentage']?.toString() ?? '0') ??
//               0.0,
//       completed: json['completed'] == true,
//       aiVoice: json['ai_voice'],
//       maxAttempts: json['max_attempts'] is int
//           ? json['max_attempts']
//           : int.tryParse(json['max_attempts']?.toString() ?? '3'),
//       currentAttempt: json['current_attempt'] is int
//           ? json['current_attempt']
//           : int.tryParse(json['current_attempt']?.toString() ?? '0'),
//     );
//   }
// }
//
// class NounScreenController extends GetxController {
//   final listKey = GlobalKey<AnimatedListState>();
//   final ScrollController scrollController = ScrollController();
//   final ScrollController scrollControllerList = ScrollController();
//
//   final count = 0.obs;
//   final showLoading = false.obs;
//
//   late VideoPlayerController videoPlayerController;
//
//   var isVideoPlaying = true.obs;
//   var messages = <ChatMessage>[].obs;
//   FocusNode focusNodeAnswer = FocusNode();
//
//   var isInitialized = false.obs;
//   var currentQuestion = "".obs;
//   var formula = "".obs;
//   var hint = "".obs;
//   var currentAnswer = "".obs;
//   var answerController = TextEditingController();
//
//   String userId = '';
//   String gender = '';
//   String lessonId = '';
//
//   // ATTEMPT MANAGEMENT VARIABLES
//
//   var currentAttempt = 0.obs; // Current attempt number
//   var maxAttempts = 3.obs; // Maximum allowed attempts
//   var attemptsRemaining = 3.obs; // Remaining attempts
//   var canRetry = true.obs; // Whether user can retry
//   var shouldMoveNext = false.obs; // Whether to auto-move to next question
//   var isCorrectAnswer = false.obs; // Whether the answer was correct
//
//   // Question tracking
//   var currentQuestionNumber = 0.obs;
//   var currentQuestionText = "".obs;
//   var totalQuestions = 0.obs;
//   var progressPercentage = 0.0.obs;
//   var hasNextQuestion = true.obs;
//   var lessonCompleted = false.obs;
//
//   // ── Audio Player ──
//   AudioPlayer? _audioPlayer;
//   String _lastAudioUrl = "";
//
//   // SPEECH TO TEXT VARIABLES
//
//   final SpeechToText speech = SpeechToText();
//   final isListening = false.obs;
//   final isSending = false.obs;
//   final recognizedWords = ''.obs;
//
//   // ─────────────────────────────────────────────────────────
//   @override
//   Future<void> onInit() async {
//     SharedPreferences sp = await SharedPreferences.getInstance();
//     userId = sp.getString(ApiKeyConstants.userId) ?? '';
//     gender = sp.getString(ApiKeyConstants.gender) ?? '';
//
//     print("Initializing :: gender = $gender");
//
//     // 🎥 Initialize avatar video
//     try {
//       if (gender == "male") {
//         videoPlayerController = VideoPlayerController.asset(
//           "assets/video/video.mp4",
//         );
//       } else {
//         videoPlayerController = VideoPlayerController.asset(
//           "assets/video/male_video.mp4",
//         );
//       }
//
//       await videoPlayerController.initialize();
//       isInitialized.value = true;
//       videoPlayerController.setLooping(true);
//       videoPlayerController.pause();
//       videoPlayerController.setVolume(0.0);
//       isVideoPlaying.value = true;
//     } catch (error) {
//       print("Video initialization error: $error");
//     }
//
//     // Initialize audio player
//     _initAudioPlayer();
//
//     // 📘 Load first question
//     lessonId = Get.arguments['lessonId'] ?? "1";
//     detailLessons(lessonId: lessonId, skip: "false");
//
//     super.onInit();
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // AUDIO PLAYER MANAGEMENT
//   // ═══════════════════════════════════════════════════════════
//   void _initAudioPlayer() {
//     _audioPlayer = AudioPlayer();
//     _audioPlayer!.playerStateStream.listen((playerState) {
//       if (playerState.processingState == ProcessingState.completed) {
//         _onAudioFinished();
//       }
//     });
//   }
//
//   Future<void> _disposeAudioPlayer() async {
//     try {
//       if (_audioPlayer != null) {
//         await _audioPlayer!.stop();
//         await _audioPlayer!.dispose();
//         _audioPlayer = null;
//         print("AudioPlayer disposed successfully");
//       }
//     } catch (e) {
//       print("Error disposing audio player: $e");
//     }
//   }
//
//   Future<void> _recreateAudioPlayer() async {
//     if (_audioPlayer == null) {
//       _initAudioPlayer();
//       print("AudioPlayer recreated");
//     }
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // ATTEMPT MANAGEMENT HELPERS
//   // ═══════════════════════════════════════════════════════════
//
//   /// Reset attempts for new question
//   void _resetAttempts() {
//     currentAttempt.value = 0;
//     attemptsRemaining.value = maxAttempts.value;
//     canRetry.value = true;
//     shouldMoveNext.value = false;
//     isCorrectAnswer.value = false;
//     increment();
//   }
//
//   /// Update attempts from API response
//   void _updateAttemptsFromResponse(QuizAnswerModel response) {
//     currentAttempt.value = response.currentAttempt ?? currentAttempt.value;
//     attemptsRemaining.value = response.attemptsRemaining ??
//         (maxAttempts.value - currentAttempt.value);
//     maxAttempts.value = response.maxAttempts ?? 3;
//     canRetry.value = response.canRetry ?? (attemptsRemaining.value > 0);
//     shouldMoveNext.value = response.shouldMoveNext ?? false;
//     isCorrectAnswer.value = response.isCorrect ?? false;
//
//     print("╔══════════════════════════════════════════════");
//     print("║ Attempt Status Updated:");
//     print("║ Current Attempt: ${currentAttempt.value}");
//     print("║ Max Attempts: ${maxAttempts.value}");
//     print("║ Attempts Remaining: ${attemptsRemaining.value}");
//     print("║ Can Retry: ${canRetry.value}");
//     print("║ Should Move Next: ${shouldMoveNext.value}");
//     print("║ Is Correct: ${isCorrectAnswer.value}");
//     print("╚══════════════════════════════════════════════");
//
//     increment();
//   }
//
//   /// Get attempt color based on current attempt
//   Color getAttemptColor() {
//     if (isCorrectAnswer.value) {
//       return Colors.green;
//     }
//     switch (currentAttempt.value) {
//       case 0:
//         return Colors.cyan;
//       case 1:
//         return Colors.cyan;
//       case 2:
//         return Colors.orange;
//       case 3:
//         return Colors.red;
//       default:
//         return Colors.red;
//     }
//   }
//
//   /// Check if input should be enabled
//   bool get isInputEnabled => canRetry.value && !lessonCompleted.value;
//
//   // ═══════════════════════════════════════════════════════════
//   // SPEECH TO TEXT METHODS
//   // ═══════════════════════════════════════════════════════════
//
//   Future<void> startListening() async {
//     // Check if user can retry
//     if (!canRetry.value) {
//       CommonWidgets.showMyToastMessage(
//         "No more attempts. Please move to next question.",
//       );
//       return;
//     }
//
//     if (speech.isListening || isListening.value) {
//       print("Already listening");
//       return;
//     }
//
//     try {
//       print("Stopping video and disposing audio player...");
//
//       videoPlayerController.pause();
//       await videoPlayerController.seekTo(Duration.zero);
//       isVideoPlaying.value = true;
//
//       await _disposeAudioPlayer();
//       await Future.delayed(const Duration(milliseconds: 500));
//
//       print("Initializing speech recognition...");
//
//       final available = await speech.initialize(
//         onStatus: (status) {
//           print("Speech status: $status");
//         },
//         onError: (error) {
//           print("Speech error: ${error.errorMsg}");
//
//           String errorMessage = "Speech recognition failed.";
//
//           switch (error.errorMsg) {
//             case "error_audio_error":
//               errorMessage = "Microphone error. Please try again.";
//               break;
//             case "error_no_match":
//               errorMessage = "Couldn't understand. Please speak clearly.";
//               break;
//             case "error_speech_timeout":
//               errorMessage = "No speech detected. Please try again.";
//               break;
//             case "error_network":
//               errorMessage = "Network error. Check your connection.";
//               break;
//             default:
//               errorMessage = "Voice error. Please try again.";
//           }
//
//           Get.snackbar(
//             "Voice Error",
//             errorMessage,
//             snackPosition: SnackPosition.BOTTOM,
//             backgroundColor: Colors.redAccent,
//             colorText: Colors.white,
//             duration: const Duration(seconds: 2),
//           );
//
//           stopListening();
//         },
//       );
//
//       if (!available) {
//         print("Speech recognition not available");
//         Get.snackbar(
//           "Not Available",
//           "Speech recognition is not available on this device.",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//         await _recreateAudioPlayer();
//         return;
//       }
//
//       isListening.value = true;
//       recognizedWords.value = "";
//
//       print("Starting to listen...");
//
//       await speech.listen(
//         onResult: (result) {
//           recognizedWords.value = result.recognizedWords;
//           print("Recognized: ${result.recognizedWords}");
//         },
//         listenFor: const Duration(seconds: 30),
//         pauseFor: const Duration(seconds: 3),
//         cancelOnError: false,
//         partialResults: true,
//         listenMode: ListenMode.dictation,
//       );
//
//       print("Listen started successfully");
//
//       Get.dialog(MicDialog(controller: this), barrierDismissible: false);
//     } catch (e) {
//       print("Speech Exception: $e");
//       Get.snackbar(
//         "Error",
//         "Failed to start voice recognition: $e",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       stopListening();
//     }
//   }
//
//   Future<void> stopListening({bool sendMessage = false}) async {
//     print("stopListening called, sendMessage: $sendMessage");
//
//     try {
//       if (speech.isListening) {
//         await speech.stop();
//       }
//     } catch (e) {
//       print("Error stopping speech: $e");
//     }
//
//     final textToSend = recognizedWords.value.trim();
//
//     isListening.value = false;
//     recognizedWords.value = "";
//
//     if (Get.isDialogOpen ?? false) {
//       Get.back();
//     }
//
//     await _recreateAudioPlayer();
//
//     if (sendMessage && textToSend.isNotEmpty) {
//       await sendRecognizedTextAsAnswer(textToSend);
//     }
//   }
//
//   Future<void> sendRecognizedTextAsAnswer(String textToSend) async {
//     if (textToSend.isEmpty) {
//       CommonWidgets.showMyToastMessage("Please speak or type your answer");
//       return;
//     }
//
//     // Check if user can retry
//     if (!canRetry.value) {
//       CommonWidgets.showMyToastMessage(
//         "No more attempts. Please move to next question.",
//       );
//       return;
//     }
//
//     messages.add(ChatMessage(text: textToSend, isUser: true));
//     listKey.currentState?.insertItem(messages.length - 1);
//     scrollToBottomList();
//
//     await detailAnswerWithText(textToSend);
//
//     increment();
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Audio finished callback
//   // ─────────────────────────────────────────────────────────
//   void _onAudioFinished() {
//     videoPlayerController.pause();
//     videoPlayerController.seekTo(Duration.zero);
//     isVideoPlaying.value = true;
//     increment();
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Scroll helpers
//   // ─────────────────────────────────────────────────────────
//   void scrollToTop() {
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0.0,
//         duration: const Duration(milliseconds: 400),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   void scrollToBottomList() {
//     if (scrollControllerList.hasClients) {
//       scrollControllerList.animateTo(
//         scrollControllerList.position.maxScrollExtent + 150,
//         duration: const Duration(milliseconds: 400),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Video + Audio sync
//   // ─────────────────────────────────────────────────────────
//   Future<void> _startSync() async {
//     if (_audioPlayer == null) {
//       _initAudioPlayer();
//     }
//
//     await videoPlayerController.seekTo(Duration.zero);
//
//     videoPlayerController.play();
//     await _audioPlayer!.play();
//
//     isVideoPlaying.value = false;
//     increment();
//   }
//
//   Future<void> _stopSync() async {
//     try {
//       if (_audioPlayer != null) {
//         await _audioPlayer!.stop();
//       }
//       videoPlayerController.pause();
//       await videoPlayerController.seekTo(Duration.zero);
//       isVideoPlaying.value = true;
//       increment();
//     } catch (e) {
//       print("Error in _stopSync: $e");
//     }
//   }
//
//   void playPause() {
//     if (videoPlayerController.value.isPlaying) {
//       _audioPlayer?.pause();
//       videoPlayerController.pause();
//       isVideoPlaying.value = true;
//       increment();
//     } else {
//       videoPlayerController.play();
//       _audioPlayer?.play();
//       isVideoPlaying.value = false;
//       increment();
//     }
//   }
//
//   void stopVideo() {
//     _stopSync();
//   }
//
//   void forwardVideo() {
//     final current = videoPlayerController.value.position;
//     final duration = videoPlayerController.value.duration;
//     final skip = current + const Duration(seconds: 5);
//     videoPlayerController.seekTo(skip < duration ? skip : duration);
//   }
//
//   void backwardVideo() {
//     final current = videoPlayerController.value.position;
//     final skip = current - const Duration(seconds: 5);
//     videoPlayerController.seekTo(skip > Duration.zero ? skip : Duration.zero);
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Play audio from URL (synced with video)
//   // ─────────────────────────────────────────────────────────
//   Future<void> playAudioFromUrl(String url) async {
//     try {
//       if (url.isEmpty) {
//         print("playAudioFromUrl: URL is empty");
//         return;
//       }
//
//       print("╔══════════════════════════════════════════════");
//       print("║ Playing Audio URL: $url");
//       print("╚══════════════════════════════════════════════");
//
//       _lastAudioUrl = url;
//
//       if (_audioPlayer == null) {
//         print("Creating new AudioPlayer...");
//         _initAudioPlayer();
//       }
//
//       print("Stopping current playback...");
//       await _audioPlayer!.stop();
//       videoPlayerController.pause();
//
//       print("Loading audio URL...");
//       await _audioPlayer!.setUrl(url);
//
//       print("Resetting video to start...");
//       await videoPlayerController.seekTo(Duration.zero);
//
//       print("Starting synced playback...");
//       await _startSync();
//
//       print("Audio playback started successfully!");
//     } catch (e) {
//       print("playAudioFromUrl error: $e");
//     }
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Lifecycle
//   // ─────────────────────────────────────────────────────────
//   @override
//   void onClose() {
//     scrollController.dispose();
//     scrollControllerList.dispose();
//     answerController.dispose();
//     focusNodeAnswer.dispose();
//     _audioPlayer?.dispose();
//     videoPlayerController.dispose();
//     if (speech.isListening) speech.stop();
//     super.onClose();
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Load Next Question
//   // ─────────────────────────────────────────────────────────
//   void loadNextQuestion() {
//     messages.clear();
//     _resetAttempts();
//     detailLessons(lessonId: lessonId, skip: "true");
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // API: next-with-audio (Question API)
//   // ─────────────────────────────────────────────────────────
//   Future<void> detailLessons({
//     required String lessonId,
//     required String skip,
//   }) async {
//     await _stopSync();
//     showLoading.value = true;
//
//     try {
//       final uri = Uri.parse(
//         'https://api.bestie.study/besties/lesson/next-with-audio',
//       );
//
//       final response = await http.post(
//         uri,
//         headers: {
//           'Content-Type': 'application/x-www-form-urlencoded',
//           'accept': 'application/json',
//         },
//         body: {'user_id': userId, 'lesson_id': lessonId},
//       );
//
//       print("userId = '$userId'  lessonId = '$lessonId'");
//       print("next-with-audio → status: ${response.statusCode}");
//       print("next-with-audio → body  : ${response.body}");
//
//       if (response.statusCode != 200) {
//         CommonWidgets.showMyToastMessage(
//           "Server error: ${response.statusCode}",
//         );
//         return;
//       }
//
//       final Map<String, dynamic> jsonMap = jsonDecode(response.body);
//       final result = NextWithAudioResult.fromJson(jsonMap);
//
//       if (result.status == '0') {
//         CommonWidgets.showMyToastMessage("No questions found");
//         return;
//       }
//
//       // Check if lesson is completed
//       if (result.completed) {
//         lessonCompleted.value = true;
//         _showLessonCompletedDialog();
//         return;
//       }
//
//       // ═══════════════════════════════════════════════════════
//       // STORE QUESTION DATA & RESET ATTEMPTS
//       // ═══════════════════════════════════════════════════════
//       currentQuestion.value = result.question;
//       currentQuestionText.value = result.question;
//       currentQuestionNumber.value = result.currentQuestionNumber ?? 0;
//       formula.value = result.formula ?? '';
//       totalQuestions.value = result.totalQuestions ?? 0;
//       progressPercentage.value = result.progressPercentage;
//       hasNextQuestion.value = result.hasNext;
//       lessonCompleted.value = result.completed;
//
//       // Set attempt values from question API
//       maxAttempts.value = result.maxAttempts ?? 3;
//       currentAttempt.value = result.currentAttempt ?? 0;
//       attemptsRemaining.value = maxAttempts.value - currentAttempt.value;
//       canRetry.value = attemptsRemaining.value > 0;
//       shouldMoveNext.value = false;
//       isCorrectAnswer.value = false;
//
//       print("╔══════════════════════════════════════════════");
//       print("║ Question Loaded:");
//       print("║ Question Number: ${currentQuestionNumber.value}");
//       print("║ Total Questions: ${totalQuestions.value}");
//       print("║ Progress: ${progressPercentage.value}%");
//       print("║ Max Attempts: ${maxAttempts.value}");
//       print("║ Current Attempt: ${currentAttempt.value}");
//       print("║ Attempts Remaining: ${attemptsRemaining.value}");
//       print("║ Audio URL: ${result.questionAudioUrl}");
//       print("╚══════════════════════════════════════════════");
//
//       final optionsString =
//           result.options.isNotEmpty ? result.options.join(", ") : "";
//
//       await Future.delayed(const Duration(milliseconds: 200));
//
//       if (result.question.isNotEmpty) {
//         messages.add(
//           ChatMessage(
//             text: result.question,
//             options: optionsString.isNotEmpty ? optionsString : null,
//             isUser: false,
//           ),
//         );
//         listKey.currentState?.insertItem(messages.length - 1);
//       }
//
//       if (result.questionAudioUrl != null &&
//           result.questionAudioUrl!.isNotEmpty) {
//         await playAudioFromUrl(result.questionAudioUrl!);
//       }
//
//       increment();
//     } catch (e) {
//       print("detailLessons error: $e");
//       CommonWidgets.showMyToastMessage("Something went wrong: $e");
//     } finally {
//       showLoading.value = false;
//     }
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Show Lesson Completed Dialog
//   // ─────────────────────────────────────────────────────────
//   void _showLessonCompletedDialog() {
//     Get.dialog(
//       AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Row(
//           children: [
//             Icon(Icons.celebration, color: Colors.amber, size: 32),
//             SizedBox(width: 10),
//             Text("Congratulations! 🎉"),
//           ],
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               "You have completed this lesson!",
//               style: TextStyle(fontSize: 16),
//             ),
//             SizedBox(height: 20),
//             Container(
//               padding: EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.green.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.check_circle, color: Colors.green),
//                   SizedBox(width: 8),
//                   Text(
//                     "100% Complete",
//                     style: TextStyle(
//                       color: Colors.green,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               Get.back(); // Close dialog
//               Get.back(); // Go back to previous screen
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: primaryColor,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             child: Text(
//               "Back to Lessons",
//               style: TextStyle(color: Colors.black),
//             ),
//           ),
//         ],
//       ),
//       barrierDismissible: false,
//     );
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // API: quiz answer (from typing)
//   // ─────────────────────────────────────────────────────────
//   Future<void> detailAnswer() async {
//     // Check if user can retry
//     if (!canRetry.value) {
//       CommonWidgets.showMyToastMessage(
//         "No more attempts. Please move to next question.",
//       );
//       return;
//     }
//
//     await detailAnswerWithText(answerController.text);
//     answerController.clear();
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // API: quiz answer with full attempt management
//   // ─────────────────────────────────────────────────────────
//   Future<void> detailAnswerWithText(String answerText) async {
//     try {
//       // Check if user can retry
//       if (!canRetry.value) {
//         CommonWidgets.showMyToastMessage(
//           "No more attempts. Please move to next question.",
//         );
//         return;
//       }
//
//       final Map<String, String> bodyParams = {
//         'user_id': userId,
//         'lesson_id': lessonId,
//         'question_number': currentQuestionNumber.value.toString(),
//         'question': currentQuestionText.value,
//         'user_answer': answerText,
//       };
//
//       print("╔══════════════════════════════════════════════");
//       print("║ Sending Answer to submit-answer API:");
//       print("║ user_id: $userId");
//       print("║ lesson_id: $lessonId");
//       print("║ question_number: ${currentQuestionNumber.value}");
//       print("║ question: ${currentQuestionText.value}");
//       print("║ user_answer: $answerText");
//       print("║ Current Attempt Before: ${currentAttempt.value}");
//       print("╚══════════════════════════════════════════════");
//
//       QuizAnswerModel? quizAnswerModel = await ApiMethods.quizAnswer(
//         context: Get.context!,
//         bodyParams: bodyParams,
//       );
//
//       scrollToBottomList();
//
//       if (quizAnswerModel != null && quizAnswerModel.status != "0") {
//         print("╔══════════════════════════════════════════════");
//         print("║ Answer API Response:");
//         print("║ Status: ${quizAnswerModel.status}");
//         print("║ Is Correct: ${quizAnswerModel.isCorrect}");
//         print("║ Current Attempt: ${quizAnswerModel.currentAttempt}");
//         print("║ Attempts Remaining: ${quizAnswerModel.attemptsRemaining}");
//         print("║ Max Attempts: ${quizAnswerModel.maxAttempts}");
//         print("║ Can Retry: ${quizAnswerModel.canRetry}");
//         print("║ Should Move Next: ${quizAnswerModel.shouldMoveNext}");
//         print("║ Feedback: ${quizAnswerModel.feedback}");
//         print("║ Feedback Audio URL: ${quizAnswerModel.feedbackAudioUrl}");
//         print("╚══════════════════════════════════════════════");
//
//         // ═══════════════════════════════════════════════════════
//         // UPDATE ATTEMPT STATUS FROM RESPONSE
//         // ═══════════════════════════════════════════════════════
//         _updateAttemptsFromResponse(quizAnswerModel);
//
//         String replyText = "";
//         String? feedbackAudioUrl;
//
//         // Use feedback from API response
//         if (quizAnswerModel.feedback != null &&
//             quizAnswerModel.feedback!.isNotEmpty) {
//           replyText = quizAnswerModel.feedback!;
//           feedbackAudioUrl = quizAnswerModel.feedbackAudioUrl;
//           print("Using feedback from API: $replyText");
//         } else {
//           replyText = quizAnswerModel.message ?? "Answer received";
//           feedbackAudioUrl = quizAnswerModel.feedbackAudioUrl;
//           print("Using message as fallback: $replyText");
//         }
//
//         CommonMethods.unFocsKeyBoard();
//
//         await _stopSync();
//
//         // Add feedback message to chat
//         messages.add(ChatMessage(text: replyText, isUser: false));
//         listKey.currentState?.insertItem(messages.length - 1);
//         scrollToBottomList();
//
//         // Play feedback audio synced with video
//         if (feedbackAudioUrl != null && feedbackAudioUrl.isNotEmpty) {
//           print("╔══════════════════════════════════════════════");
//           print("║ Playing Feedback Audio: $feedbackAudioUrl");
//           print("╚══════════════════════════════════════════════");
//
//           await Future.delayed(const Duration(milliseconds: 200));
//           await playAudioFromUrl(feedbackAudioUrl);
//         } else {
//           print("No feedback audio URL available");
//         }
//
//         // ═══════════════════════════════════════════════════════
//         // AUTO-MOVE TO NEXT QUESTION IF NEEDED
//         // ═══════════════════════════════════════════════════════
//         if (shouldMoveNext.value || isCorrectAnswer.value) {
//           // Wait for audio to finish, then show "moving to next" message
//           await Future.delayed(const Duration(seconds: 2));
//
//           if (hasNextQuestion.value) {
//             messages.add(
//               ChatMessage(
//                 text: isCorrectAnswer.value
//                     ? "✅ Correct! Moving to next question..."
//                     : "Moving to next question...",
//                 isUser: false,
//               ),
//             );
//             listKey.currentState?.insertItem(messages.length - 1);
//             scrollToBottomList();
//
//             await Future.delayed(const Duration(seconds: 1));
//             loadNextQuestion();
//           } else {
//             _showLessonCompletedDialog();
//           }
//         } else if (!canRetry.value) {
//           // No more retries but not moving next automatically
//           messages.add(
//             ChatMessage(
//               text: "❌ No more attempts remaining. Tap 'Next' to continue.",
//               isUser: false,
//             ),
//           );
//           listKey.currentState?.insertItem(messages.length - 1);
//           scrollToBottomList();
//         }
//
//         increment();
//       } else {
//         print("QuizAnswer result is null or status is 0");
//         CommonWidgets.showMyToastMessage("Something went wrong");
//       }
//     } catch (e) {
//       print("detailAnswer error: $e");
//       CommonWidgets.showMyToastMessage("Error: $e");
//     }
//   }
//
//   // ─────────────────────────────────────────────────────────
//   // Helpers
//   // ─────────────────────────────────────────────────────────
//   void increment() => count.value++;
// }
//
// class ChatMessage {
//   final String text;
//   final String? options;
//   final bool isUser;
//
//   ChatMessage({required this.text, this.options, required this.isUser});
// }
//
// class MicDialog extends StatelessWidget {
//   final NounScreenController controller;
//
//   const MicDialog({super.key, required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Obx(
//               () => TweenAnimationBuilder<double>(
//                 tween: Tween(
//                   begin: 1.0,
//                   end: controller.isListening.value ? 1.2 : 1.0,
//                 ),
//                 duration: const Duration(milliseconds: 600),
//                 curve: Curves.easeInOut,
//                 builder: (context, scale, child) {
//                   return Transform.scale(
//                     scale: scale,
//                     child: Container(
//                       width: 80,
//                       height: 80,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: LinearGradient(
//                           colors: controller.isListening.value
//                               ? [primaryColor, secondaryColorOld]
//                               : [Colors.grey, Colors.grey[400]!],
//                         ),
//                         boxShadow: controller.isListening.value
//                             ? [
//                                 BoxShadow(
//                                   color: primaryColor.withOpacity(0.4),
//                                   blurRadius: 20,
//                                   spreadRadius: 5,
//                                 ),
//                               ]
//                             : [],
//                       ),
//                       child: const Icon(
//                         Icons.mic,
//                         size: 40,
//                         color: Colors.white,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 24),
//             Obx(
//               () => Text(
//                 controller.isListening.value ? "🎙️ Listening..." : "Stopped",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                   color: controller.isListening.value
//                       ? primaryColor
//                       : Colors.grey[800],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Speak clearly into your microphone",
//               style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//             ),
//             const SizedBox(height: 16),
//             Container(
//               constraints: const BoxConstraints(maxHeight: 120, minHeight: 60),
//               width: double.infinity,
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.grey[100],
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.grey[300]!),
//               ),
//               child: SingleChildScrollView(
//                 child: Obx(
//                   () => Text(
//                     controller.recognizedWords.value.isEmpty
//                         ? "Your words will appear here..."
//                         : controller.recognizedWords.value,
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: controller.recognizedWords.value.isEmpty
//                           ? Colors.grey[400]
//                           : Colors.black87,
//                       fontWeight: controller.recognizedWords.value.isEmpty
//                           ? FontWeight.normal
//                           : FontWeight.w500,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () =>
//                         controller.stopListening(sendMessage: false),
//                     icon: const Icon(Icons.close, size: 18),
//                     label: const Text("Cancel"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey[300],
//                       foregroundColor: Colors.black87,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Obx(
//                     () => ElevatedButton.icon(
//                       onPressed: controller.recognizedWords.value.trim().isEmpty
//                           ? null
//                           : () => controller.stopListening(sendMessage: true),
//                       icon: const Icon(Icons.send, size: 18),
//                       label: const Text("Send"),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: primaryColor,
//                         foregroundColor: Colors.black,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 12,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         disabledBackgroundColor: Colors.grey[300],
//                         disabledForegroundColor: Colors.grey[500],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
