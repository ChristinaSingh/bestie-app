class UserLoginModel {
  bool? success;
  Data? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  UserLoginModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  UserLoginModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['success'] = success;
    if (data != null) json['data'] = data!.toJson();
    json['message'] = message;
    json['notification'] = notification;
    json['error'] = error;
    json['status'] = status;
    return json;
  }
}

class Data {
  String? token;
  UserData? userData;

  Data({this.token, this.userData});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    userData = json['user_data'] != null ? UserData.fromJson(json['user_data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['token'] = token;
    if (userData != null) json['user_data'] = userData!.toJson();
    return json;
  }
}

class UserData {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? countryCode;
  String? mobileNumber;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  String? address;
  String? companyId;
  String? deletedAt;
  String? deviceToken;
  String? deviceType;
  String? otp;
  String? otpTime;
  String? image;
  String? adminStatus;
  String? companyStatus;
  String? schoolName;
  String? subjectClass;
  String? experience;
  String? profileStatus;
  String? dob;
  String? gender;
  String? otpVerify;
  String? fullName;
  String? userType;

  UserData({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.countryCode,
    this.mobileNumber,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.companyId,
    this.deletedAt,
    this.deviceToken,
    this.deviceType,
    this.otp,
    this.otpTime,
    this.image,
    this.adminStatus,
    this.companyStatus,
    this.schoolName,
    this.subjectClass,
    this.experience,
    this.profileStatus,
    this.dob,
    this.gender,
    this.otpVerify,
    this.fullName,
    this.userType,
  });

  UserData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    countryCode = json['country_code'];
    mobileNumber = json['mobile_number'];
    emailVerifiedAt = json['email_verified_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    address = json['address'];
    companyId = json['company_id'];
    deletedAt = json['deleted_at'];
    deviceToken = json['device_token'];
    deviceType = json['device_type'];
    otp = json['otp'];
    otpTime = json['otp_time'];
    image = json['image'];
    adminStatus = json['admin_status'];
    companyStatus = json['company_status'];
    schoolName = json['school_name'];
    subjectClass = json['subject_class'];
    experience = json['experience'];
    profileStatus = json['profile_status'];
    dob = json['dob'];
    gender = json['gender'];
    otpVerify = json['otp_verify'];
    fullName = json['full_name'];
    userType = json['user_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['id'] = id;
    json['first_name'] = firstName;
    json['last_name'] = lastName;
    json['email'] = email;
    json['country_code'] = countryCode;
    json['mobile_number'] = mobileNumber;
    json['email_verified_at'] = emailVerifiedAt;
    json['created_at'] = createdAt;
    json['updated_at'] = updatedAt;
    json['address'] = address;
    json['company_id'] = companyId;
    json['deleted_at'] = deletedAt;
    json['device_token'] = deviceToken;
    json['device_type'] = deviceType;
    json['otp'] = otp;
    json['otp_time'] = otpTime;
    json['image'] = image;
    json['admin_status'] = adminStatus;
    json['company_status'] = companyStatus;
    json['school_name'] = schoolName;
    json['subject_class'] = subjectClass;
    json['experience'] = experience;
    json['profile_status'] = profileStatus;
    json['dob'] = dob;
    json['gender'] = gender;
    json['otp_verify'] = otpVerify;
    json['full_name'] = fullName;
    json['user_type'] = userType;
    return json;
  }
}
