class ApiUrlConstants {
  static const String baseUrl =
      'https://server-php-8-3.technorizen.com/drommen/api';
  static const String baseUrlForGetMethodParams =
      'server-php-8-3.technorizen.com';

  static const String endPointOfUserSignup = '${baseUrl}register';

  /// admin api
  static const String endPointOfSignInApi = '$baseUrl/auth/signup';
  static const String endPointOfLogInApi = '$baseUrl/auth/login';
  static const String endPointOfGetProfileApi = '$baseUrl/auth/get-profile';
  static const String endPointOfGetAccountStatusApi = '$baseUrl/admin/getuser';
  static const String endPointOfAddEvent = '$baseUrl/admin/festival-create';
  static const String endPointOfAddArtist = '$baseUrl/admin/artists-create';
  static const String endPointOfGetEventSchema =
      '$baseUrl/admin/get-festival-events';
  static const String endPointOfGetArtistList = '$baseUrl/admin/get-artists';
  static const String endPointOfGetVimmelBilderList =
      '$baseUrl/admin/get-vimmelbilders';
  static const String endPointOfAddVimmelBilderImage =
      '$baseUrl/admin/vimmelbilder-create';
  static const String endPointOfGetFoodList = '$baseUrl/admin/get-matanddrycks';
  static const String endPointOfAddFood = '$baseUrl/admin/matanddrycks-create';
  static const String endPointOfGetPartnerList =
      '$baseUrl/admin/get-partnersanderbjudanden';
  static const String endPointOfAddPartner =
      '$baseUrl/admin/partnersanderbjudanden-create';
  static const String endPointOfGetCompetitionList =
      '$baseUrl/admin/get-competitionandvote';
  static const String endPointOfAddCompetition =
      '$baseUrl/admin/competitionandvote-create';
  static const String endPointOfAddCompetitionAnswer =
      '$baseUrl/admin/submit-competitionandvote';
  static const String endPointOfSendFeedback =
      '$baseUrl/admin/feedbacks_create';
  static const String endPointOfGetAreaList = '$baseUrl/admin/get-arena';
  static const String endPointOfAddArea = '$baseUrl/admin/arenalocation-create';
  static const String endPointOfAddTicket = '$baseUrl/admin/ticket-create';
  static const String endPointOfAddAreaImage = '$baseUrl/admin/update-arena';
  static const String endPointOfGetTicketList = '$baseUrl/admin/get-ticket';
  static const String endPointOfGetFestivalInfo = '$baseUrl/admin/get-info';
  static const String endPointOfGetAppSetting =
      '$baseUrl/admin/get-generalsetting';
  static const String endPointOfGetSocialUsers =
      '$baseUrl/auth/get_socialusers';
  static const String endPointOfUpdateSocialStatus =
      '$baseUrl/auth/update-profile';
  static const String endPointOfFriendshipOrLoveStatus =
      '$baseUrl/admin/user-relationship-choices';
  static const String endPointOfGetChatUsersList =
      '$baseUrl/admin/get-chat-list';
  static const String endPointOfGetOutsideGroupUsersList =
      '$baseUrl/admin/get_ungroupusers';
  static const String endPointOfGetChats = '$baseUrl/admin/get-chats';
  static const String endPointOfSendMessage = '$baseUrl/admin/send-chat';
  static const String endPointOfUpdateAppSetting =
      '$baseUrl/admin/update-generalsetting';
  static const String endPointOfGetAllUsers = '$baseUrl/admin/get-all-users';
  static const String endPointOfDeleteUser = '$baseUrl/admin/deleteUserById';
  static const String endPointOfSendNotification =
      '$baseUrl/admin/sendnotification';
  static const String endPointOfGetAllNotifications =
      '$baseUrl/admin/notifications';
  static const String endPointOfGetNotifications =
      '$baseUrl/admin/has-new-notifications';
  static const String endPointOfGetChatGroupsList =
      '$baseUrl/admin/get-user-groups';
  static const String endPointOfGetGroupChats =
      '$baseUrl/admin/get-group-messages';
  static const String endPointOfSendGroupMessage =
      '$baseUrl/admin/send-message';
  static const String endPointOfCreateGroup = '$baseUrl/admin/create-group';
  static const String endPointOfCreateNewMemberInGroup =
      '$baseUrl/admin/join-group';
  static const String endPointOfBlockUser = '$baseUrl/admin/blockchatuser';
  static const String endPointOfDeleteItem = '$baseUrl/admin/delete-common';
  static const String endPointOfNewMessageAlert = '$baseUrl/admin/has-new-chat';
  static const String endPointOfReportUser = '$baseUrl/admin/report-user';
  static const String endPointOfForgotPassword = '$baseUrl/auth/password-reset';
  static const String endPointOfOtpVerification = '$baseUrl/auth/verify-otp';
  static const String endPointOfChangePassword =
      '$baseUrl/auth/create-new-password';
  static const String endPointOfDeleteAccount = '$baseUrl/auth/delete-acc';
  static const String endPointOfLeftGroup =
      '$baseUrl/admin/leave-group';
}
