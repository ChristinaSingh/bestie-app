class GetUsersResponse {
  bool success;
  List<SocialUsersList> data;
  String message;
  dynamic notification;
  dynamic error;
  String status;

  GetUsersResponse({
    required this.success,
    required this.data,
    required this.message,
    this.notification,
    this.error,
    required this.status,
  });

  factory GetUsersResponse.fromJson(Map<String, dynamic> json) => GetUsersResponse(
    success: json["success"],
    data: List<SocialUsersList>.from(json["data"].map((x) => SocialUsersList.fromJson(x))),
    message: json["message"],
    notification: json["notification"],
    error: json["error"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "message": message,
    "notification": notification,
    "error": error,
    "status": status,
  };
}

class SocialUsersList {
  int id;
  String? firstName;
  String? lastName;
  String email;
  String? countryCode;
  String? mobileNumber;
  String password;
  String? emailVerifiedAt;
  String? rememberToken;
  String createdAt;
  String updatedAt;
  String? address;
  String? companyId;
  String? deletedAt;
  String? deviceToken;
  String? deviceType;
  String? otp;
  String? otpTime;
  String image;
  String adminStatus;
  String comapnyStatus;  // Note: The API has a typo "comapny_status" (company_status)
  String? schoolName;
  String? subjectClass;
  String? experience;
  String profileStatus;
  String? dob;
  String? gender;
  String otpVerify;
  String? fullName;
  String userType;
  String? age;
  String? profession;
  String? city;
  String? state;
  String status;

  SocialUsersList({
    required this.id,
    this.firstName,
    this.lastName,
    required this.email,
    this.countryCode,
    this.mobileNumber,
    required this.password,
    this.emailVerifiedAt,
    this.rememberToken,
    required this.createdAt,
    required this.updatedAt,
    this.address,
    this.companyId,
    this.deletedAt,
    this.deviceToken,
    this.deviceType,
    this.otp,
    this.otpTime,
    required this.image,
    required this.adminStatus,
    required this.comapnyStatus,
    this.schoolName,
    this.subjectClass,
    this.experience,
    required this.profileStatus,
    this.dob,
    this.gender,
    required this.otpVerify,
    this.fullName,
    required this.userType,
    this.age,
    this.profession,
    this.city,
    this.state,
    required this.status,
  });

  factory SocialUsersList.fromJson(Map<String, dynamic> json) => SocialUsersList(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    countryCode: json["country_code"],
    mobileNumber: json["mobile_number"],
    password: json["password"],
    emailVerifiedAt: json["email_verified_at"],
    rememberToken: json["remember_token"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    address: json["address"],
    companyId: json["company_id"]?.toString(),
    deletedAt: json["deleted_at"],
    deviceToken: json["device_token"],
    deviceType: json["device_type"],
    otp: json["otp"],
    otpTime: json["otp_time"],
    image: json["image"],
    adminStatus: json["admin_status"],
    comapnyStatus: json["comapny_status"],
    schoolName: json["school_name"],
    subjectClass: json["subject_class"],
    experience: json["experience"],
    profileStatus: json["profile_status"],
    dob: json["dob"],
    gender: json["gender"],
    otpVerify: json["otp_verify"],
    fullName: json["full_name"],
    userType: json["user_type"],
    age: json["age"],
    profession: json["profession"],
    city: json["city"],
    state: json["state"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "country_code": countryCode,
    "mobile_number": mobileNumber,
    "password": password,
    "email_verified_at": emailVerifiedAt,
    "remember_token": rememberToken,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "address": address,
    "company_id": companyId,
    "deleted_at": deletedAt,
    "device_token": deviceToken,
    "device_type": deviceType,
    "otp": otp,
    "otp_time": otpTime,
    "image": image,
    "admin_status": adminStatus,
    "comapny_status": comapnyStatus,
    "school_name": schoolName,
    "subject_class": subjectClass,
    "experience": experience,
    "profile_status": profileStatus,
    "dob": dob,
    "gender": gender,
    "otp_verify": otpVerify,
    "full_name": fullName,
    "user_type": userType,
    "age": age,
    "profession": profession,
    "city": city,
    "state": state,
    "status": status,
  };
}
