class UserProfileModel {
  final bool success;
  final Data data;
  final String message;
  final dynamic notification;
  final dynamic error;
  final String status;

  UserProfileModel({
    required this.success,
    required this.data,
    required this.message,
    required this.notification,
    required this.error,
    required this.status,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      success: json['success'],
      data: Data.fromJson(json['data']),
      message: json['message'],
      notification: json['notification'],
      error: json['error'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'data': data.toJson(),
        'message': message,
        'notification': notification,
        'error': error,
        'status': status,
      };
}

class Data {
  final String token;
  final UserData userData;

  Data({
    required this.token,
    required this.userData,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      token: json['token'],
      userData: UserData.fromJson(json['user_data']),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'user_data': userData.toJson(),
      };
}

class UserData {
  final int id;
  final String? firstName;
  final String? lastName;
  final String email;
  final String? countryCode;
  final String? mobileNumber;
  final String? emailVerifiedAt;
  final String createdAt;
  final String updatedAt;
  final String? address;
  final int? companyId;
  final String? deletedAt;
  final String? deviceToken;
  final String deviceType;
  final String? otp;
  final String? otpTime;
  final String? image;
  final String? adminStatus;
  final String? comapnyStatus;
  final String? schoolName;
  final String? subjectClass;
  final String? experience;
  final String? profileStatus;
  final String? dob;
  final String? gender;
  final String? otpVerify;
  final String? fullName;
  final String? userType;
  final String? age;
  final String? profession;
  final String? city;
  final String? state;
  final String? status;
  UserData(
      {required this.id,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.countryCode,
      required this.mobileNumber,
      required this.emailVerifiedAt,
      required this.createdAt,
      required this.updatedAt,
      required this.address,
      required this.companyId,
      required this.deletedAt,
      required this.deviceToken,
      required this.deviceType,
      required this.otp,
      required this.otpTime,
      required this.image,
      required this.adminStatus,
      required this.comapnyStatus,
      required this.schoolName,
      required this.subjectClass,
      required this.experience,
      required this.profileStatus,
      required this.dob,
      required this.gender,
      required this.otpVerify,
      required this.fullName,
      required this.userType,
      required this.age,
      required this.profession,
      required this.city,
      required this.state,
      required this.status});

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
    );
  }

  Map<String, dynamic> toJson() => {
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
        'status': status
      };
}
