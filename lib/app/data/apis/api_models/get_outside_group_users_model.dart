class GetOutsideGroupUserModel {
  bool? success;
  List<UngroupUsersData>? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  GetOutsideGroupUserModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  factory GetOutsideGroupUserModel.fromJson(Map<String, dynamic> json) {
    return GetOutsideGroupUserModel(
      success: json['success'],
      data: (json['data'] as List?)?.map((e) => UngroupUsersData.fromJson(e)).toList(),
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.map((e) => e.toJson()).toList(),
      'message': message,
      'notification': notification,
      'error': error,
      'status': status,
    };
  }
}

class UngroupUsersData {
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
  String? comapnyStatus; // Note: key name from API is "comapny_status"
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
  String? deleteAt;
  bool? hasChat;

  UngroupUsersData({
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
    this.deleteAt,
    this.hasChat,
  });

  factory UngroupUsersData.fromJson(Map<String, dynamic> json) {
    return UngroupUsersData(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      countryCode: json['country_code'],
      mobileNumber: json['mobile_number'],
      password: json['password'],
      emailVerifiedAt: json['email_verified_at'],
      rememberToken: json['remember_token'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      address: json['address'],
      companyId: json['company_id']?.toString(),
      deletedAt: json['deleted_at'],
      deviceToken: json['device_token'],
      deviceType: json['device_type'],
      otp: json['otp'],
      otpTime: json['otp_time'],
      image: json['image'],
      adminStatus: json['admin_status'],
      comapnyStatus: json['comapny_status'],
      schoolName: json['school_name'],
      subjectClass: json['subject_class'],
      experience: json['experience'],
      profileStatus: json['profile_status'],
      dob: json['dob'],
      gender: json['gender'],
      otpVerify: json['otp_verify'],
      fullName: json['full_name'],
      userType: json['user_type'],
      age: json['age'],
      profession: json['profession'],
      city: json['city'],
      state: json['state'],
      status: json['status'],
      deleteAt: json['delete_at'],
      hasChat: json['has_chat'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'country_code': countryCode,
      'mobile_number': mobileNumber,
      'password': password,
      'email_verified_at': emailVerifiedAt,
      'remember_token': rememberToken,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'address': address,
      'company_id': companyId,
      'deleted_at': deletedAt,
      'device_token': deviceToken,
      'device_type': deviceType,
      'otp': otp,
      'otp_time': otpTime,
      'image': image,
      'admin_status': adminStatus,
      'comapny_status': comapnyStatus,
      'school_name': schoolName,
      'subject_class': subjectClass,
      'experience': experience,
      'profile_status': profileStatus,
      'dob': dob,
      'gender': gender,
      'otp_verify': otpVerify,
      'full_name': fullName,
      'user_type': userType,
      'age': age,
      'profession': profession,
      'city': city,
      'state': state,
      'status': status,
      'delete_at': deleteAt,
      'has_chat': hasChat,
    };
  }
}
