import 'package:get/get.dart';

import '../modules/Notification_Screen/bindings/notification_screen_binding.dart';
import '../modules/Notification_Screen/views/notification_screen_view.dart';
import '../modules/book_screen/bindings/book_screen_binding.dart';
import '../modules/book_screen/views/book_screen_view.dart';
import '../modules/botton_nav_bar/bindings/botton_nav_bar_binding.dart';
import '../modules/botton_nav_bar/views/botton_nav_bar_view.dart';
import '../modules/change_password_screen/bindings/change_password_screen_binding.dart';
import '../modules/change_password_screen/views/change_password_screen_view.dart';
import '../modules/chapters_screen/bindings/chapters_screen_binding.dart';
import '../modules/chapters_screen/views/chapters_screen_view.dart';
import '../modules/chat_screen/bindings/chat_screen_binding.dart';
import '../modules/chat_screen/views/chat_screen_view.dart';
import '../modules/choose_learning_goal_screen/bindings/choose_learning_goal_screen_binding.dart';
import '../modules/choose_learning_goal_screen/views/choose_learning_goal_screen_view.dart';
import '../modules/choose_level_new_screen/bindings/choose_level_new_screen_binding.dart';
import '../modules/choose_level_new_screen/views/choose_level_new_screen_view.dart';
import '../modules/choose_level_screen/bindings/choose_level_screen_binding.dart';
import '../modules/choose_level_screen/views/choose_level_screen_view.dart';
import '../modules/continue_lesson_screen/bindings/continue_lesson_screen_binding.dart';
import '../modules/continue_lesson_screen/views/continue_lesson_screen_view.dart';
import '../modules/conversation_screen/bindings/conversation_screen_binding.dart';
import '../modules/conversation_screen/views/conversation_screen_view.dart';
import '../modules/current_level_screen/bindings/current_level_screen_binding.dart';
import '../modules/current_level_screen/views/current_level_screen_view.dart';
import '../modules/edit_profile_screen/bindings/edit_profile_screen_binding.dart';
import '../modules/edit_profile_screen/views/edit_profile_screen_view.dart';
import '../modules/faster_with_ai_screen/bindings/faster_with_ai_screen_binding.dart';
import '../modules/faster_with_ai_screen/views/faster_with_ai_screen_view.dart';
import '../modules/forgot_words_question_screen/bindings/forgot_words_question_screen_binding.dart';
import '../modules/forgot_words_question_screen/views/forgot_words_question_screen_view.dart';
import '../modules/help_center_screen/bindings/help_center_screen_binding.dart';
import '../modules/help_center_screen/views/help_center_screen_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home_screen/bindings/home_screen_binding.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/intermediate_words_screen/bindings/intermediate_words_screen_binding.dart';
import '../modules/intermediate_words_screen/views/intermediate_words_screen_view.dart';
import '../modules/learning_style_screen/bindings/learning_style_screen_binding.dart';
import '../modules/learning_style_screen/views/learning_style_screen_view.dart';
import '../modules/lesson_ai_screen/bindings/lesson_ai_screen_binding.dart';
import '../modules/lesson_ai_screen/views/lesson_ai_screen_view.dart';
import '../modules/lessons_details_screen/bindings/lessons_details_screen_binding.dart';
import '../modules/lessons_details_screen/views/lessons_details_screen_view.dart';
import '../modules/lessons_screen/bindings/lessons_screen_binding.dart';
import '../modules/lessons_screen/views/lessons_screen_view.dart';
import '../modules/loader_screen/bindings/loader_screen_binding.dart';
import '../modules/loader_screen/views/loader_screen_view.dart';
import '../modules/login_screen/bindings/login_screen_binding.dart';
import '../modules/login_screen/views/login_screen_view.dart';
import '../modules/making_mistake_screen/bindings/making_mistake_screen_binding.dart';
import '../modules/making_mistake_screen/views/making_mistake_screen_view.dart';
import '../modules/many_english_words_screen/bindings/many_english_words_screen_binding.dart';
import '../modules/many_english_words_screen/views/many_english_words_screen_view.dart';
import '../modules/motivated_screen/bindings/motivated_screen_binding.dart';
import '../modules/motivated_screen/views/motivated_screen_view.dart';
import '../modules/native_speaker_screen/bindings/native_speaker_screen_binding.dart';
import '../modules/native_speaker_screen/views/native_speaker_screen_view.dart';
import '../modules/new_password_screen/bindings/new_password_screen_binding.dart';
import '../modules/new_password_screen/views/new_password_screen_view.dart';
import '../modules/no_worries_screen/bindings/no_worries_screen_binding.dart';
import '../modules/no_worries_screen/views/no_worries_screen_view.dart';
import '../modules/noun_screen/bindings/noun_screen_binding.dart';
import '../modules/noun_screen/views/noun_screen_view.dart';
import '../modules/onboarding_screen/bindings/onboarding_screen_binding.dart';
import '../modules/onboarding_screen/views/onboarding_screen_view.dart';
import '../modules/otp_screen/bindings/otp_screen_binding.dart';
import '../modules/otp_screen/views/otp_screen_view.dart';
import '../modules/password_reset_screen/bindings/password_reset_screen_binding.dart';
import '../modules/password_reset_screen/views/password_reset_screen_view.dart';
import '../modules/practice_english_screen/bindings/practice_english_screen_binding.dart';
import '../modules/practice_english_screen/views/practice_english_screen_view.dart';
import '../modules/privacy_policy_screen/bindings/privacy_policy_screen_binding.dart';
import '../modules/privacy_policy_screen/views/privacy_policy_screen_view.dart';
import '../modules/profile_screen/bindings/profile_screen_binding.dart';
import '../modules/profile_screen/views/profile_screen_view.dart';
import '../modules/progress_screen/bindings/progress_screen_binding.dart';
import '../modules/progress_screen/views/progress_screen_view.dart';
import '../modules/select_character_screen/bindings/select_character_screen_binding.dart';
import '../modules/select_character_screen/views/select_character_screen_view.dart';
import '../modules/signUp_screen/bindings/sign_up_screen_binding.dart';
import '../modules/signUp_screen/views/sign_up_screen_view.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';
import '../modules/struggle_learning_screen/bindings/struggle_learning_screen_binding.dart';
import '../modules/struggle_learning_screen/views/struggle_learning_screen_view.dart';
import '../modules/study_daily_screen/bindings/study_daily_screen_binding.dart';
import '../modules/study_daily_screen/views/study_daily_screen_view.dart';
import '../modules/suggestions_screen/bindings/suggestions_screen_binding.dart';
import '../modules/suggestions_screen/views/suggestions_screen_view.dart';
import '../modules/tarnslation_quision_screen/bindings/tarnslation_quision_screen_binding.dart';
import '../modules/tarnslation_quision_screen/views/tarnslation_quision_screen_view.dart';
import '../modules/thanksfor_sharing_screen/bindings/thanksfor_sharing_screen_binding.dart';
import '../modules/thanksfor_sharing_screen/views/thanksfor_sharing_screen_view.dart';
import '../modules/theme_wise_chat/bindings/theme_wise_chat_binding.dart';
import '../modules/theme_wise_chat/views/theme_wise_chat_view.dart';
import '../modules/track_progress_screen/bindings/track_progress_screen_binding.dart';
import '../modules/track_progress_screen/views/track_progress_screen_view.dart';
import '../modules/understand_native_speaker_screen/bindings/understand_native_speaker_screen_binding.dart';
import '../modules/understand_native_speaker_screen/views/understand_native_speaker_screen_view.dart';
import '../modules/user_chat_screen/bindings/user_chat_screen_binding.dart';
import '../modules/user_chat_screen/views/user_chat_screen_view.dart';
import '../modules/vocabulary_screen/bindings/vocabulary_screen_binding.dart';
import '../modules/vocabulary_screen/views/vocabulary_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING_SCREEN,
      page: () => const OnboardingScreenView(),
      binding: OnboardingScreenBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP_SCREEN,
      page: () => const SignUpScreenView(),
      binding: SignUpScreenBinding(),
    ),
    GetPage(
      name: _Paths.BOTTON_NAV_BAR,
      page: () => const BottonNavBarView(),
      binding: BottonNavBarBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () => const HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.BOOK_SCREEN,
      page: () => const BookScreenView(),
      binding: BookScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHAT_SCREEN,
      page: () => const ChatScreenView(),
      binding: ChatScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_SCREEN,
      page: () => const ProfileScreenView(),
      binding: ProfileScreenBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE_SCREEN,
      page: () => const EditProfileScreenView(),
      binding: EditProfileScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD_SCREEN,
      page: () => const ChangePasswordScreenView(),
      binding: ChangePasswordScreenBinding(),
    ),
    GetPage(
      name: _Paths.USER_CHAT_SCREEN,
      page: () => const UserChatScreenView(),
      binding: UserChatScreenBinding(),
    ),
    GetPage(
      name: _Paths.CONTINUE_LESSON_SCREEN,
      page: () => const ContinueLessonScreenView(),
      binding: ContinueLessonScreenBinding(),
    ),
    GetPage(
      name: _Paths.CONVERSATION_SCREEN,
      page: () => ConversationScreenView(
        from: 'structure',
      ),
      binding: ConversationScreenBinding(),
    ),
    GetPage(
      name: _Paths.TRACK_PROGRESS_SCREEN,
      page: () => const TrackProgressScreenView(),
      binding: TrackProgressScreenBinding(),
    ),
    GetPage(
      name: _Paths.VOCABULARY_SCREEN,
      page: () => const VocabularyScreenView(),
      binding: VocabularyScreenBinding(),
    ),
    GetPage(
      name: _Paths.PASSWORD_RESET_SCREEN,
      page: () => const PasswordResetScreenView(),
      binding: PasswordResetScreenBinding(),
    ),
    GetPage(
      name: _Paths.OTP_SCREEN,
      page: () => const OtpScreenView(),
      binding: OtpScreenBinding(),
    ),
    GetPage(
      name: _Paths.NEW_PASSWORD_SCREEN,
      page: () => const NewPasswordScreenView(),
      binding: NewPasswordScreenBinding(),
    ),
    GetPage(
      name: _Paths.SELECT_CHARACTER_SCREEN,
      page: () => const SelectCharacterScreenView(),
      binding: SelectCharacterScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHOOSE_LEVEL_SCREEN,
      page: () => const ChooseLevelScreenView(),
      binding: ChooseLevelScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHOOSE_LEARNING_GOAL_SCREEN,
      page: () => const ChooseLearningGoalScreenView(),
      binding: ChooseLearningGoalScreenBinding(),
    ),
    GetPage(
      name: _Paths.PRIVACY_POLICY_SCREEN,
      page: () => const PrivacyPolicyScreenView(),
      binding: PrivacyPolicyScreenBinding(),
    ),
    GetPage(
      name: _Paths.HELP_CENTER_SCREEN,
      page: () => const HelpCenterScreenView(),
      binding: HelpCenterScreenBinding(),
    ),
    GetPage(
      name: _Paths.SUGGESTIONS_SCREEN,
      page: () => const SuggestionsScreenView(),
      binding: SuggestionsScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROGRESS_SCREEN,
      page: () => const ProgressScreenView(),
      binding: ProgressScreenBinding(),
    ),
    GetPage(
      name: _Paths.LESSONS_SCREEN,
      page: () => const LessonsScreenView(),
      binding: LessonsScreenBinding(),
    ),
    GetPage(
      name: _Paths.LESSONS_DETAILS_SCREEN,
      page: () => const LessonsDetailsScreenView(),
      binding: LessonsDetailsScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHAPTERS_SCREEN,
      page: () => const ChaptersScreenView(),
      binding: ChaptersScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHOOSE_LEVEL_NEW_SCREEN,
      page: () => const ChooseLevelNewScreenView(),
      binding: ChooseLevelNewScreenBinding(),
    ),
    GetPage(
      name: _Paths.MAKING_MISTAKE_SCREEN,
      page: () => const MakingMistakeScreenView(),
      binding: MakingMistakeScreenBinding(),
    ),
    GetPage(
      name: _Paths.UNDERSTAND_NATIVE_SPEAKER_SCREEN,
      page: () => const UnderstandNativeSpeakerScreenView(),
      binding: UnderstandNativeSpeakerScreenBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_WORDS_QUESTION_SCREEN,
      page: () => const ForgotWordsQuestionScreenView(),
      binding: ForgotWordsQuestionScreenBinding(),
    ),
    GetPage(
      name: _Paths.NATIVE_SPEAKER_SCREEN,
      page: () => const NativeSpeakerScreenView(),
      binding: NativeSpeakerScreenBinding(),
    ),
    GetPage(
      name: _Paths.PRACTICE_ENGLISH_SCREEN,
      page: () => const PracticeEnglishScreenView(),
      binding: PracticeEnglishScreenBinding(),
    ),
    GetPage(
      name: _Paths.LEARNING_STYLE_SCREEN,
      page: () => const LearningStyleScreenView(),
      binding: LearningStyleScreenBinding(),
    ),
    GetPage(
      name: _Paths.FASTER_WITH_AI_SCREEN,
      page: () => const FasterWithAiScreenView(),
      binding: FasterWithAiScreenBinding(),
    ),
    GetPage(
      name: _Paths.NO_WORRIES_SCREEN,
      page: () => const NoWorriesScreenView(),
      binding: NoWorriesScreenBinding(),
    ),
    GetPage(
      name: _Paths.CURRENT_LEVEL_SCREEN,
      page: () => const CurrentLevelScreenView(),
      binding: CurrentLevelScreenBinding(),
    ),
    GetPage(
      name: _Paths.MANY_ENGLISH_WORDS_SCREEN,
      page: () => const ManyEnglishWordsScreenView(),
      binding: ManyEnglishWordsScreenBinding(),
    ),
    GetPage(
      name: _Paths.INTERMEDIATE_WORDS_SCREEN,
      page: () => const IntermediateWordsScreenView(),
      binding: IntermediateWordsScreenBinding(),
    ),
    GetPage(
      name: _Paths.STRUGGLE_LEARNING_SCREEN,
      page: () => const StruggleLearningScreenView(),
      binding: StruggleLearningScreenBinding(),
    ),
    GetPage(
      name: _Paths.STUDY_DAILY_SCREEN,
      page: () => const StudyDailyScreenView(),
      binding: StudyDailyScreenBinding(),
    ),
    GetPage(
      name: _Paths.MOTIVATED_SCREEN,
      page: () => const MotivatedScreenView(),
      binding: MotivatedScreenBinding(),
    ),
    GetPage(
      name: _Paths.THANKSFOR_SHARING_SCREEN,
      page: () => const ThanksForSharingScreenView(),
      binding: ThanksforSharingScreenBinding(),
    ),
    GetPage(
      name: _Paths.LOADER_SCREEN,
      page: () => const LoaderScreenView(),
      binding: LoaderScreenBinding(),
    ),
    GetPage(
      name: _Paths.NOUN_SCREEN,
      page: () => const NounScreenView(),
      binding: NounScreenBinding(),
    ),
    GetPage(
      name: _Paths.LESSON_AI_SCREEN,
      page: () => const LessonAiScreenView(),
      binding: LessonAiScreenBinding(),
    ),
    GetPage(
      name: _Paths.TARNSLATION_QUISION_SCREEN,
      page: () => const TarnslationQuisionScreenView(),
      binding: TarnslationQuisionScreenBinding(),
    ),
    GetPage(
      name: _Paths.THEME_WISE_CHAT,
      page: () => ThemeWiseChatView(
        from: 'structure',
      ),
      binding: ThemeWiseChatBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_SCREEN,
      page: () => const NotificationScreenView(),
      binding: NotificationScreenBinding(),
    ),
  ];
}
