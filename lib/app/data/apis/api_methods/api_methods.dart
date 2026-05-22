import 'dart:convert';
import 'dart:io';
import 'package:bestie/app/data/apis/api_constants/api_key_constants.dart';
import 'package:bestie/app/data/apis/api_models/get_user_logIn_model.dart';
import 'package:bestie/app/data/apis/api_models/get_user_registration_model.dart';
import 'package:bestie/app/data/apis/api_models/next_question_model.dart';
import 'package:bestie/app/data/apis/api_models/notification_model.dart';
import 'package:bestie/app/data/apis/api_models/questions_model.dart';
import 'package:bestie/app/data/apis/api_models/quiz_answer_model.dart';
import 'package:bestie/app/data/apis/api_models/registration_quiz_result_model.dart';
import 'package:bestie/app/data/apis/api_models/reset_ai_lesson_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../../../common/http_methods.dart';
import '../../../modules/privacy_policy_screen/controllers/privacy_policy_screen_controller.dart';
import '../api_constants/api_url_constants.dart';
import '../api_models/api_call_final_submission.dart';
import '../api_models/gategory_model.dart';
import '../api_models/get_chapter_content_model.dart';
import '../api_models/get_chapters_model.dart';
import '../api_models/get_lesson_ai_model.dart';
import '../api_models/get_lessons.dart';
import '../api_models/get_next_lesson_model.dart';
import '../api_models/get_otp_model.dart';
import '../api_models/get_password_reset_model.dart';
import '../api_models/get_progress_model.dart';
import '../api_models/get_user_profile.dart';
import '../api_models/lesson_model.dart';
import '../api_models/start_ai_lesson_model.dart';
import 'package:dio/dio.dart';

import '../api_models/update_profile.dart';
import 'package:flutter/foundation.dart';

class ApiMethods {
  // /// user log in model
  // static Future<UserLoginModel?> loginApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfLogInApi,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return UserLoginModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }

  static final dio = Dio(
    BaseOptions(
      baseUrl: "https://api.bestie.study/besties",
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    ),
  );

  static Future<QuizFinalResultModel?> quizFinalResult({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      print("📤 Final Result Request → $bodyParams");

      final response = await dio.post(
        "/quiz/final-result",
        data: bodyParams,
      );

      print("📥 Final Result Response → ${response.data}");

      if (response.statusCode == 200) {
        return QuizFinalResultModel.fromJson(response.data);
      }
      return null;
    } catch (e) {
      print("❌ Final Result Error: $e");
      return null;
    }
  }

  static Future<RegistrationQuizResultModel?> getRegistrationQuizResults({
    required String userId,
  }) async {
    try {
      final response = await dio.get('/quiz/registration-results/$userId');
      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        return RegistrationQuizResultModel.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      }
      return null;
    } catch (e) {
      print("❌ Registration Results Error: $e");
      return null;
    }
  }

  static Future<NotificationListModel?> getNotificationsApi({
    required String userId,
    int limit = 20,
    int page = 1,
  }) async {
    try {
      final response = await dio.get(
        '/notifications',
        queryParameters: {
          ApiKeyConstants.userId: userId,
          'limit': limit,
          'page': page,
        },
        options: Options(
          headers: const {'accept': 'application/json'},
        ),
      );

      if (response.data is Map<String, dynamic>) {
        return NotificationListModel.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      }
      return null;
    } on DioException catch (e) {
      final dynamic data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return NotificationListModel.fromJson(Map<String, dynamic>.from(data));
      }
      print("❌ Notification List Error: ${e.message}");
      return null;
    } catch (e) {
      print("❌ Notification List Error: $e");
      return null;
    }
  }

  static Future<int> getUnreadNotificationsCount({
    required String userId,
  }) async {
    try {
      final response = await dio.get(
        '/notifications/unread-count',
        queryParameters: {ApiKeyConstants.userId: userId},
        options: Options(
          headers: const {'accept': 'application/json'},
        ),
      );

      if (response.data is Map<String, dynamic>) {
        final model = NotificationUnreadCountModel.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
        return model.result?.unread ?? 0;
      }
      return 0;
    } on DioException catch (e) {
      final dynamic data = e.response?.data;
      if (data is Map<String, dynamic>) {
        final model = NotificationUnreadCountModel.fromJson(
          Map<String, dynamic>.from(data),
        );
        return model.result?.unread ?? 0;
      }
      print("❌ Notification Count Error: ${e.message}");
      return 0;
    } catch (e) {
      print("❌ Notification Count Error: $e");
      return 0;
    }
  }

  static Future<Map<String, dynamic>?> markNotificationReadApi({
    required String userId,
    required int notificationId,
  }) async {
    try {
      final response = await dio.post(
        '/notifications/read',
        data: {
          ApiKeyConstants.userId: userId,
          'notification_id': notificationId.toString(),
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: const {'accept': 'application/json'},
        ),
      );

      if (response.data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(response.data as Map);
      }
      return null;
    } on DioException catch (e) {
      final dynamic data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(data);
      }
      print("❌ Notification Read Error: ${e.message}");
      return null;
    } catch (e) {
      print("❌ Notification Read Error: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> deleteNotificationApi({
    required String userId,
    required int notificationId,
  }) async {
    try {
      final response = await dio.post(
        '/notifications/delete',
        data: {
          ApiKeyConstants.userId: userId,
          'notification_id': notificationId.toString(),
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: const {'accept': 'application/json'},
        ),
      );

      if (response.data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(response.data as Map);
      }
      return null;
    } on DioException catch (e) {
      final dynamic data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(data);
      }
      print("❌ Notification Delete Error: ${e.message}");
      return null;
    } catch (e) {
      print("❌ Notification Delete Error: $e");
      return null;
    }
  }

  ///user registration
  static Future<UserRegistrationModel?> registerUserApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
    File? image,
    String? imageKey,
  }) async {
    http.Response? response = await MyHttp.multipart(
      url: ApiUrlConstants.endPointOfSignUpApi,
      bodyParams: bodyParams,
      image: image,
      imageKey: imageKey ?? ApiKeyConstants.profilePic,
    );
    if (response != null) {
      return UserRegistrationModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  /// user login
  static Future<UserLoginModel?> loginApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
    File? image,
    String? imageKey,
  }) async {
    http.Response? response = await MyHttp.postMethod(
        url: ApiUrlConstants.endPointOfLoginApi,
        bodyParams: bodyParams,
        wantSnackBar: false);
    if (response != null) {
      return UserLoginModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  /// social login (Google / Apple etc)
  static Future<UserLoginModel?> socialLoginApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint(
          'social-login request -> ${ApiUrlConstants.endPointOfSocialLoginApi} | body: $bodyParams',
        );
      }
      final response = await dio.post(
        ApiUrlConstants.endPointOfSocialLoginApi,
        data: bodyParams,
        options: Options(
          contentType: Headers.jsonContentType,
          headers: const {'accept': 'application/json'},
        ),
      );
      if (kDebugMode) {
        debugPrint(
          'social-login response -> status=${response.statusCode} | data=${response.data}',
        );
      }

      if (response.data is Map<String, dynamic>) {
        return UserLoginModel.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      }
      return null;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint(
          'social-login error -> status=${e.response?.statusCode} | data=${e.response?.data} | message=${e.message}',
        );
      }
      final dynamic data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return UserLoginModel.fromJson(Map<String, dynamic>.from(data));
      }
      print("❌ Social Login Error: ${e.message}");
      return null;
    } catch (e) {
      print("❌ Social Login Error: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> deleteUserAccountApi({
    required String userId,
    required String password,
  }) async {
    try {
      final response = await dio.delete(
        '${ApiUrlConstants.endPointOfDeleteAccount}$userId',
        data: {ApiKeyConstants.password: password},
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: const {
            'accept': 'application/json',
          },
        ),
      );

      if (response.data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(response.data as Map);
      }

      return null;
    } on DioException catch (e) {
      final dynamic data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(data);
      }
      print("❌ Delete Account Error: ${e.message}");
      return null;
    } catch (e) {
      print("❌ Delete Account Error: $e");
      return null;
    }
  }

  /// password reset / send OTP
  static Future<PasswordResetModel?> passwordResetApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfPasswordResetApi,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return PasswordResetModel.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  /// otp verification model
  static Future<OtpVerificationModel?> verifyOtpApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfOtpVerificationApi,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return OtpVerificationModel.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  /// set new password after OTP verification
  static Future<PasswordResetModel?> setPasswordApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfSetPasswordApi,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return PasswordResetModel.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  static Future<String> sendContactForm({
    required String userId,
    required String subject,
    required String message,
  }) async {
    try {
      final dio = Dio();

      final response = await dio.post(
        "https://api.bestie.study/besties/contact-us/add",
        data: {
          "user_id": userId,
          "subject": subject,
          "message": message,
        },
      );

      if (response.statusCode == 200) {
        if (response.data["status"] == "1") {
          return response.data["message"];
        } else {
          return "Something went wrong!";
        }
      } else {
        return "Server error: ${response.statusCode}";
      }
    } catch (e) {
      return "Error: $e";
    }
  }

  static Future<PrivacyPolicyModel?> getPrivacyPolicy() async {
    try {
      var response = await dio.get(
        "https://api.bestie.study/besties/privacy-policy",
      );

      if (response.statusCode == 200 && response.data["status"] == "1") {
        return PrivacyPolicyModel.fromJson(response.data["policy"]);
      }
    } catch (e) {
      print("Privacy policy error: $e");
    }
    return null;
  }

  static Future<UpdateProfile?> updateProfileApi({
    void Function(int)? checkResponse,
    Map<String, dynamic>? bodyParams,
    File? image,
  }) async {
    UpdateProfile? logInModel;
    http.Response? response = await MyHttp.multipart(
      bodyParams: bodyParams,
      url: ApiUrlConstants.endPointOfUpdateProfile,
      image: image,
      imageKey: 'profile_pic',
      checkResponse: checkResponse,
    );

    if (response != null) {
      logInModel = UpdateProfile.fromJson(jsonDecode(response.body));
      return logInModel;
    }
    return null;
  }

  /// Get user lessons API
  static Future<GetUserLessonsModel?> getUserLessonsApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfGetUserLessons, // define this URL
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return GetUserLessonsModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  /// fetch user profile
  static Future<GetUserProfileModel?> getUserProfileApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfUserProfileApi,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return GetUserProfileModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<GetUserChaptersModel?> getUserChaptersApi({
    required BuildContext context,
    Map<String, dynamic>? bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfUserChaptersApi,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return GetUserChaptersModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<GetChaptersContentModel?> getChaptersContentApi({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfChaptersContentApi,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return GetChaptersContentModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

// ///get profile model
  // static Future<UserProfileModel?> getProfileApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfGetProfileApi,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return UserProfileModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // ///get social Users model
  // static Future<GetUsersResponse?> getSocialUsersApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.getMethod(
  //     url: ApiUrlConstants.endPointOfGetSocialUsers,
  //   );
  //   if (response != null) {
  //     return GetUsersResponse.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// update social status api
  // static Future<GetSimpleResponseModel?> upDateSocialStatusApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfUpdateSocialStatus,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// friendshipOrLove api
  // static Future<GetSimpleResponseModel?> friendshipOrLoveApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfFriendshipOrLoveStatus,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// get chat users list
  // static Future<ChatUserListModel?> getChatUsersListApi(
  //     {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
  //   http.Response? response = await MyHttp.getMethod(
  //     url: ApiUrlConstants.endPointOfGetChatUsersList,
  //   );
  //   if (response != null) {
  //     return ChatUserListModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// get user chats api
  // static Future<UserChatModel?> userChatsApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfGetChats,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return UserChatModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// send Message api
  // static Future<GetSimpleResponseModel?> sendMessageApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfSendMessage,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// update app seeting
  // static Future<GetSimpleResponseModel?> updateAppSettingApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.postMethod(
  //     url: ApiUrlConstants.endPointOfUpdateAppSetting,
  //     wantSnackBar: false,
  //     bodyParams: bodyParams,
  //   );
  //   if (response != null) {
  //     return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // /// update profile Api
  //
  // static Future<GetSimpleResponseModel?> updateProfileApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  //   File? image,
  //   String? imageKey,
  // }) async {
  //   http.Response? response = await MyHttp.multipart(
  //     url: ApiUrlConstants.endPointOfUpdateSocialStatus,
  //     bodyParams: bodyParams,
  //     image: image,
  //     imageKey: imageKey,
  //   );
  //   if (response != null) {
  //     return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }
  //
  // ///get  Users api
  // static Future<GetAllUsersModel?> getAllUsersApi({
  //   required BuildContext context,
  //   Map<String, dynamic>? bodyParams,
  // }) async {
  //   http.Response? response = await MyHttp.getMethod(
  //     url: ApiUrlConstants.endPointOfGetAllUsers,
  //   );
  //   if (response != null) {
  //     return GetAllUsersModel.fromJson(jsonDecode(response.body));
  //   }
  //   return null;
  // }

  static Future<CategoryModel?> category({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfCategories,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return CategoryModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<LessonModel?> getContinueLesson({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfLessons,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return LessonModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<QuestionsModel?> question({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfQuestions,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return QuestionsModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<NextQuestionModel?> nextQuestion({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfNextQuestion,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return NextQuestionModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<QuizAnswerModel?> quizAnswer({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfQuiz,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return QuizAnswerModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<GetAiLesson?> getLessonAi({
    required BuildContext context,
  }) async {
    http.Response? response = await MyHttp.getMethod(
      url: ApiUrlConstants.endPointOfLessonsAiList,
    );

    if (response != null) {
      return GetAiLesson.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<StartAiLessonModel?> statAiApi({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfLessonsStart,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return StartAiLessonModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<NextAiLessonModel?> nextApi({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfLessonsNext,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return NextAiLessonModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<ResetAiLessonModel?> resetApi({
    required BuildContext context,
    required Map<String, dynamic> bodyParams,
  }) async {
    http.Response? response = await MyHttp.postMethod(
      url: ApiUrlConstants.endPointOfLessonsReset,
      bodyParams: bodyParams,
      wantSnackBar: false,
    );

    if (response != null) {
      return ResetAiLessonModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<GetProgress?> progressApi({
    required BuildContext context,
    required String userId,
  }) async {
    http.Response? response = await MyHttp.getMethod(
      url: "${ApiUrlConstants.endPointOfProgress}$userId",
    );

    if (response != null) {
      return GetProgress.fromJson(jsonDecode(response.body));
    }
    return null;
  }
}
