class ChatUserListModel {
  bool? success;
  List<UserData>? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  ChatUserListModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  ChatUserListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = List<UserData>.from(json['data'].map((v) => UserData.fromJson(v)));
    }
    message = json['message'];
    notification = json['notification'];
    error = json['error'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['success'] = success;
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    map['message'] = message;
    map['notification'] = notification;
    map['error'] = error;
    map['status'] = status;
    return map;
  }
}

class UserData {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? countryCode;
  String? mobileNumber;
  String? password;
  String? emailVerifiedAt;
  String? rememberToken;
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
  String? comapnyStatus;
  String? schoolName;
  String? subjectClass;
  String? experience;
  String? profileStatus;
  String? dob;
  String? gender;
  String? otpVerify;
  String? fullName;
  String? userType;
  String? age;
  String? profession;
  String? city;
  String? state;
  String? status;
  String? lastMessage;
  String? lastMessageTime  ;

  UserData({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.countryCode,
    this.mobileNumber,
    this.password,
    this.emailVerifiedAt,
    this.rememberToken,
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
    this.comapnyStatus,
    this.schoolName,
    this.subjectClass,
    this.experience,
    this.profileStatus,
    this.dob,
    this.gender,
    this.otpVerify,
    this.fullName,
    this.userType,
    this.age,
    this.profession,
    this.city,
    this.state,
    this.status,
    this.lastMessage, this.lastMessageTime
  });

  UserData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    countryCode = json['country_code'];
    mobileNumber = json['mobile_number'];
    password = json['password'];
    emailVerifiedAt = json['email_verified_at'];
    rememberToken = json['remember_token'];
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
    comapnyStatus = json['comapny_status'];
    schoolName = json['school_name'];
    subjectClass = json['subject_class'];
    experience = json['experience'];
    profileStatus = json['profile_status'];
    dob = json['dob'];
    gender = json['gender'];
    otpVerify = json['otp_verify'];
    fullName = json['full_name'];
    userType = json['user_type'];
    age = json['age'];
    profession = json['profession'];
    city = json['city'];
    state = json['state'];
    status = json['status'];
    lastMessageTime = json['last_message_time'];
    lastMessage = json['last_message'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['id'] = id;
    map['first_name'] = firstName;
    map['last_name'] = lastName;
    map['email'] = email;
    map['country_code'] = countryCode;
    map['mobile_number'] = mobileNumber;
    map['password'] = password;
    map['email_verified_at'] = emailVerifiedAt;
    map['remember_token'] = rememberToken;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['address'] = address;
    map['company_id'] = companyId;
    map['deleted_at'] = deletedAt;
    map['device_token'] = deviceToken;
    map['device_type'] = deviceType;
    map['otp'] = otp;
    map['otp_time'] = otpTime;
    map['image'] = image;
    map['admin_status'] = adminStatus;
    map['comapny_status'] = comapnyStatus;
    map['school_name'] = schoolName;
    map['subject_class'] = subjectClass;
    map['experience'] = experience;
    map['profile_status'] = profileStatus;
    map['dob'] = dob;
    map['gender'] = gender;
    map['otp_verify'] = otpVerify;
    map['full_name'] = fullName;
    map['user_type'] = userType;
    map['age'] = age;
    map['profession'] = profession;
    map['city'] = city;
    map['state'] = state;
    map['status'] = status;
    map['last_message'] = lastMessage;
    map['last_message_time'] = lastMessageTime ;
    return map;
  }
}
