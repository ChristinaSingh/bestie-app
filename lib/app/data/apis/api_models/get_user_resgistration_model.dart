class UserSignUpModel {
  bool? success;
  Data? data;
  String? message;
  dynamic notification;
  dynamic error;
  String? status;

  UserSignUpModel({
    this.success,
    this.data,
    this.message,
    this.notification,
    this.error,
    this.status,
  });

  factory UserSignUpModel.fromJson(Map<String, dynamic> json) {
    return UserSignUpModel(
      success: json['success'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.toJson(),
      'message': message,
      'notification': notification,
      'error': error,
      'status': status,
    };
  }
}

class Data {
  String? token;
  UserData? userData;

  Data({this.token, this.userData});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      token: json['token'],
      userData:
      json['user_data'] != null ? UserData.fromJson(json['user_data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user_data': userData?.toJson(),
    };
  }
}

class UserData {
  int? id;
  dynamic firstName;
  dynamic lastName;
  String? email;
  dynamic countryCode;
  dynamic mobileNumber;
  dynamic emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  dynamic address;
  dynamic companyId;
  dynamic deletedAt;
  dynamic deviceToken;
  String? deviceType;
  String? otp;
  String? otpTime;
  dynamic image;
  String? adminStatus;
  String? companyStatus; // fixed typo
  dynamic schoolName;
  dynamic subjectClass;
  dynamic experience;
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
    this.age,
    this.profession,
    this.city,
    this.state,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      countryCode: json['country_code'],
      mobileNumber: json['mobile_number'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      address: json['address'],
      companyId: json['company_id'],
      deletedAt: json['deleted_at'],
      deviceToken: json['device_token'],
      deviceType: json['device_type'],
      otp: json['otp'],
      otpTime: json['otp_time'],
      image: json['image'],
      adminStatus: json['admin_status'],
      companyStatus: json['comapny_status'],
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
      'email_verified_at': emailVerifiedAt,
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
      'company_status': companyStatus,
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
    };
  }
}
