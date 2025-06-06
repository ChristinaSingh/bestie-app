// import 'dart:convert';
// import 'dart:io';
// import 'package:drommen/app/data/apis/api_models/get_all_notifications_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_all_users_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_app_setting_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_area_list_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_chat_users_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_event_schema_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_festival_info_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_group_chat_Model.dart';
// import 'package:drommen/app/data/apis/api_models/get_group_list_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_new_chat_alert_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_notifications_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_otp_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_outside_group_users_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_simple_response_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_social_users_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_user_chat_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_user_profile_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_user_resgistration_model.dart';
// import 'package:drommen/app/data/apis/api_models/get_vimmelBilder_model.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:http/http.dart' as http;
// import '../../../common/http_methods.dart';
// import '../api_constants/api_url_constants.dart';
// import '../api_models/get_account_status.dart';
// import '../api_models/get_log_in_model.dart';
// import '../api_models/get_sign_up_model.dart';
// import '../api_models/get_userLogin_model.dart';
//
// class ApiMethods {
//   /// admin side
//   /// add event
//   static Future<GetSimpleResponseModel?> addEventApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddEvent,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// add artist
//   static Future<GetSimpleResponseModel?> addArtistApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddArtist,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get eventSchema
//   static Future<GetEventSchema?> getEventSchemaApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetEventSchema,
//     );
//     if (response != null) {
//       return GetEventSchema.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get ArtistList
//   static Future<GetEventSchema?> getArtistListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetArtistList,
//     );
//     if (response != null) {
//       return GetEventSchema.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get VimmelBilder api
//   static Future<GetVimmelBilderModel?> getVimmelBilderListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetVimmelBilderList,
//     );
//     if (response != null) {
//       return GetVimmelBilderModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///add vimmelbilder image
//
//   static Future<GetSimpleResponseModel?> addAddVimmelBilderApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddVimmelBilderImage,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get FoodList api
//   static Future<GetEventSchema?> getFoodListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetFoodList,
//     );
//     if (response != null) {
//       return GetEventSchema.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// add food api
//   static Future<GetSimpleResponseModel?> addFoodApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddFood,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get partner list api
//
//   static Future<GetEventSchema?> getPartnerListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetPartnerList,
//     );
//     if (response != null) {
//       return GetEventSchema.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// add partner api
//   static Future<GetSimpleResponseModel?> addPartnerApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddPartner,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get Competition list api
//   static Future<GetEventSchema?> getCompetitionListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetCompetitionList,
//     );
//     if (response != null) {
//       return GetEventSchema.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// add competition api
//   static Future<GetSimpleResponseModel?> addCompetitionApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddCompetition,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// answer competition api
//   static Future<GetSimpleResponseModel?> answerCompetitionApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfAddCompetitionAnswer,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// send feedback api
//   static Future<GetSimpleResponseModel?> sendFeedbackApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfSendFeedback,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get area list api
//   static Future<GetAreaListModel?> getAreaListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetAreaList,
//     );
//     if (response != null) {
//       return GetAreaListModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// add area api
//   static Future<GetSimpleResponseModel?> addAreaApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfAddArea,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// upload area image api
//   static Future<GetSimpleResponseModel?> uploadAreaImageApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfAddAreaImage,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get ticket list api
//   static Future<GetEventSchema?> getTicketListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetTicketList,
//     );
//     if (response != null) {
//       return GetEventSchema.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// add ticket api
//   static Future<GetSimpleResponseModel?> addTicketApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfAddTicket,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get festival info api
//   static Future<GetFestivalInfoModel?> getFestivalInfoApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetFestivalInfo,
//     );
//     if (response != null) {
//       return GetFestivalInfoModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get appSetting api
//   static Future<GetAppSettingModel?> getAppSettingApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetAppSetting,
//     );
//     if (response != null) {
//       return GetAppSettingModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// user log in model
//   static Future<UserLoginModel?> loginApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfLogInApi,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return UserLoginModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///user registration model
//   static Future<UserSignUpModel?> registerUserApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfSignInApi,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return UserSignUpModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///get profile model
//   static Future<UserProfileModel?> getProfileApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfGetProfileApi,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return UserProfileModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///get social Users model
//   static Future<GetUsersResponse?> getSocialUsersApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetSocialUsers,
//     );
//     if (response != null) {
//       return GetUsersResponse.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// update social status api
//   static Future<GetSimpleResponseModel?> upDateSocialStatusApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfUpdateSocialStatus,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// friendshipOrLove api
//   static Future<GetSimpleResponseModel?> friendshipOrLoveApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfFriendshipOrLoveStatus,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get chat users list
//   static Future<ChatUserListModel?> getChatUsersListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetChatUsersList,
//     );
//     if (response != null) {
//       return ChatUserListModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get user chats api
//   static Future<UserChatModel?> userChatsApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfGetChats,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return UserChatModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// send Message api
//   static Future<GetSimpleResponseModel?> sendMessageApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfSendMessage,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// update app seeting
//   static Future<GetSimpleResponseModel?> updateAppSettingApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfUpdateAppSetting,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// update profile Api
//
//   static Future<GetSimpleResponseModel?> updateProfileApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//     File? image,
//     String? imageKey,
//   }) async {
//     http.Response? response = await MyHttp.multipart(
//       url: ApiUrlConstants.endPointOfUpdateSocialStatus,
//       bodyParams: bodyParams,
//       image: image,
//       imageKey: imageKey,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///get  Users api
//   static Future<GetAllUsersModel?> getAllUsersApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetAllUsers,
//     );
//     if (response != null) {
//       return GetAllUsersModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// delete user api
//   static Future<GetSimpleResponseModel?> deleteUserApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfDeleteUser,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///get account status
//   static Future<UserAccountStatusModel?> getAccountStatusApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfGetAccountStatusApi,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return UserAccountStatusModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// send notification message
//   static Future<GetSimpleResponseModel?> sendNotificationApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfSendNotification,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///get all notifications
//   static Future<NotificationResponse?> getAllNotificationsApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetAllNotifications,
//     );
//     if (response != null) {
//       return NotificationResponse.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get notification api
//   static Future<NotificationCountModel?> getNotificationsApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetNotifications,
//     );
//     if (response != null) {
//       return NotificationCountModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get chat users list
//   static Future<GetGroupListModel?> getChatGroupsListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfGetChatGroupsList,
//     );
//     if (response != null) {
//       return GetGroupListModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get group chats api
//   static Future<GroupChatMessageResponse?> groupChatsApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfGetGroupChats,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GroupChatMessageResponse.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// send  group Message api
//   static Future<GetSimpleResponseModel?> sendGroupMessageApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfSendGroupMessage,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// create new chat group api
//   static Future<GetSimpleResponseModel?> createGroupApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfCreateGroup,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// block user api
//   static Future<GetSimpleResponseModel?> blockUserApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfBlockUser,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// delete item api
//   static Future<GetSimpleResponseModel?> deleteItemApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfDeleteItem,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   ///get new message alert
//   static Future<GetNewMessageAlertModel?> newMessageAlertApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.getMethod(
//       url: ApiUrlConstants.endPointOfNewMessageAlert,
//     );
//     if (response != null) {
//       return GetNewMessageAlertModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// forgot password api
//   static Future<GetSimpleResponseModel?> forgotPasswordApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfForgotPassword,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// otp api
//   static Future<GetOtpModel?> getOtpApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfOtpVerification,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetOtpModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// change password api
//   static Future<GetSimpleResponseModel?> changePasswordApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfChangePassword,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// delete account api
//   static Future<GetSimpleResponseModel?> deleteAccountApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfDeleteAccount,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// report user api
//   static Future<GetSimpleResponseModel?> reportUserApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfReportUser,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// get  outside group users list
//   static Future<GetOutsideGroupUserModel?> getOutsideGroupUsersListApi(
//       {required BuildContext context, Map<String, dynamic>? bodyParams}) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfGetOutsideGroupUsersList,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetOutsideGroupUserModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   static Future<GetSimpleResponseModel?> addNewGroupMemberApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfCreateNewMemberInGroup,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
//
//   /// left group  api
//   static Future<GetSimpleResponseModel?> leftGroupApi({
//     required BuildContext context,
//     Map<String, dynamic>? bodyParams,
//   }) async {
//     http.Response? response = await MyHttp.postMethod(
//       url: ApiUrlConstants.endPointOfLeftGroup,
//       wantSnackBar: false,
//       bodyParams: bodyParams,
//     );
//     if (response != null) {
//       return GetSimpleResponseModel.fromJson(jsonDecode(response.body));
//     }
//     return null;
//   }
// }
//
// //   static Future<SignupModel?> userSignup({
// //     void Function(int)? checkResponse,
// //     Map<String, dynamic>? bodyParams,
// //   }) async {
// //     SignupModel? signUpModel;
// //     http.Response? response = await MyHttp.postMethod(
// //       bodyParams: bodyParams,
// //       url: ApiUrlConstants.endPointOfUserSignup,
// //       checkResponse: checkResponse,
// //     );
// //     if (response != null) {
// //       signUpModel = SignupModel.fromJson(jsonDecode(response.body));
// //       return signUpModel;
// //     }
// //     return null;
// //   }
// //
// // /// Login api.....
// // static Future<LoginModel?> loginApi({
// //   void Function(int)? checkResponse,
// //   Map<String, dynamic>? bodyParams,
// // }) async {
// //   LoginModel? loginModel;
// //   http.Response? response = await MyHttp.postMethod(
// //     bodyParams: bodyParams,
// //     url: ApiUrlConstants.endPointOfLogin,
// //     checkResponse: checkResponse,
// //   );
// //   if (response != null) {
// //     loginModel = LoginModel.fromJson(jsonDecode(response.body));
// //     return loginModel;
// //   }
// //   return null;
// // }
// //
// // /// Reset Password....
// // static Future<ResetPasswordModel?> resetPasswordApi({
// //   void Function(int)? checkResponse,
// //   Map<String, dynamic>? bodyParams,
// // }) async {
// //   ResetPasswordModel? resetPasswordModel;
// //   http.Response? response = await MyHttp.postMethod(
// //     bodyParams: bodyParams,
// //     url: ApiUrlConstants.endPointOfUpdatePassword,
// //     checkResponse: checkResponse,
// //   );
// //   if (response != null) {
// //     resetPasswordModel =
// //         ResetPasswordModel.fromJson(jsonDecode(response.body));
// //     return resetPasswordModel;
// //   }
// //   return null;
// // }
