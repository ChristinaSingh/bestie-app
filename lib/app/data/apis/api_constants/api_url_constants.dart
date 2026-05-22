class ApiUrlConstants {
  static const String baseUrl = 'https://api.bestie.study/besties/';
  static const String baseUrlForGetMethodParams = 'api.bestie.study';

  static const String endPointOfSignUpApi = '${baseUrl}auth/register';
  static const String endPointOfLoginApi = '${baseUrl}auth/login';
  static const String endPointOfSocialLoginApi = '${baseUrl}v1/social-login';
  static const String endPointOfPasswordResetApi =
      '${baseUrl}auth/reset-password';
  static const String endPointOfOtpVerificationApi =
      '${baseUrl}auth/verify-otp';
  static const String endPointOfSetPasswordApi = '${baseUrl}auth/set-password';
  static const String endPointOfGetUserLessons = '${baseUrl}lessons';
  static const String endPointOfUserProfileApi = '${baseUrl}auth/profile';
  static const String endPointOfUserChaptersApi = '${baseUrl}lesson/chapters';
  static const String endPointOfChaptersContentApi =
      '${baseUrl}lesson/chapter/detail';
  static const String endPointOfCategories = '${baseUrl}categories';
  static const String endPointOfLessons = '${baseUrl}lessons';
  static const String endPointOfLessonsAiList = '${baseUrl}lesson/list';
  static const String endPointOfLessonsStart = '${baseUrl}lesson/start';
  static const String endPointOfLessonsNext = '${baseUrl}lesson/next';
  static const String endPointOfLessonsReset = '${baseUrl}lesson/reset';
  static const String endPointOfProgress = '${baseUrl}lesson/progress/';
  static const String endPointOfQuestions = '${baseUrl}questions';
  static const String endPointOfNextQuestion = '${baseUrl}quiz/next-question';
  static const String endPointOfDeleteAccount = '${baseUrl}user/delete/';

//  static const String endPointOfQuiz = '${baseUrl}quiz/answer';
  static const String endPointOfQuiz = '${baseUrl}quiz/answer';

  static const String endPointOfUpdateProfile = '${baseUrl}auth/update_profile';
}
