import 'package:get/get.dart';

import '../modules/book_screen/bindings/book_screen_binding.dart';
import '../modules/book_screen/views/book_screen_view.dart';
import '../modules/botton_nav_bar/bindings/botton_nav_bar_binding.dart';
import '../modules/botton_nav_bar/views/botton_nav_bar_view.dart';
import '../modules/change_password_screen/bindings/change_password_screen_binding.dart';
import '../modules/change_password_screen/views/change_password_screen_view.dart';
import '../modules/chat_screen/bindings/chat_screen_binding.dart';
import '../modules/chat_screen/views/chat_screen_view.dart';
import '../modules/choose_learning_goal_screen/bindings/choose_learning_goal_screen_binding.dart';
import '../modules/choose_learning_goal_screen/views/choose_learning_goal_screen_view.dart';
import '../modules/choose_level_screen/bindings/choose_level_screen_binding.dart';
import '../modules/choose_level_screen/views/choose_level_screen_view.dart';
import '../modules/continue_lesson_screen/bindings/continue_lesson_screen_binding.dart';
import '../modules/continue_lesson_screen/views/continue_lesson_screen_view.dart';
import '../modules/conversation_screen/bindings/conversation_screen_binding.dart';
import '../modules/conversation_screen/views/conversation_screen_view.dart';
import '../modules/edit_profile_screen/bindings/edit_profile_screen_binding.dart';
import '../modules/edit_profile_screen/views/edit_profile_screen_view.dart';
import '../modules/help_center_screen/bindings/help_center_screen_binding.dart';
import '../modules/help_center_screen/views/help_center_screen_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home_screen/bindings/home_screen_binding.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/login_screen/bindings/login_screen_binding.dart';
import '../modules/login_screen/views/login_screen_view.dart';
import '../modules/new_password_screen/bindings/new_password_screen_binding.dart';
import '../modules/new_password_screen/views/new_password_screen_view.dart';
import '../modules/onboarding_screen/bindings/onboarding_screen_binding.dart';
import '../modules/onboarding_screen/views/onboarding_screen_view.dart';
import '../modules/otp_screen/bindings/otp_screen_binding.dart';
import '../modules/otp_screen/views/otp_screen_view.dart';
import '../modules/password_reset_screen/bindings/password_reset_screen_binding.dart';
import '../modules/password_reset_screen/views/password_reset_screen_view.dart';
import '../modules/privacy_policy_screen/bindings/privacy_policy_screen_binding.dart';
import '../modules/privacy_policy_screen/views/privacy_policy_screen_view.dart';
import '../modules/profile_screen/bindings/profile_screen_binding.dart';
import '../modules/profile_screen/views/profile_screen_view.dart';
import '../modules/select_character_screen/bindings/select_character_screen_binding.dart';
import '../modules/select_character_screen/views/select_character_screen_view.dart';
import '../modules/signUp_screen/bindings/sign_up_screen_binding.dart';
import '../modules/signUp_screen/views/sign_up_screen_view.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';
import '../modules/suggestions_screen/bindings/suggestions_screen_binding.dart';
import '../modules/suggestions_screen/views/suggestions_screen_view.dart';
import '../modules/track_progress_screen/bindings/track_progress_screen_binding.dart';
import '../modules/track_progress_screen/views/track_progress_screen_view.dart';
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
      page: () => const ConversationScreenView(),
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
  ];
}
