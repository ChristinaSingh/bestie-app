class UpdateProfile {
  String? status;
  String? message;
  Result? result;

  UpdateProfile({this.status, this.message, this.result});

  UpdateProfile.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result =
    json['result'] != null ? new Result.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.result != null) {
      data['result'] = this.result!.toJson();
    }
    return data;
  }
}

class Result {
  String? userId;
  String? name;
  String? email;
  String? phone;
  String? gender;
  String? learningLevel;
  String? profilePic;
  String? updatedAt;

  Result(
      {this.userId,
        this.name,
        this.email,
        this.phone,
        this.gender,
        this.learningLevel,
        this.profilePic,
        this.updatedAt});

  Result.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    gender = json['gender'];
    learningLevel = json['learning_level'];
    profilePic = json['profile_pic'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['gender'] = this.gender;
    data['learning_level'] = this.learningLevel;
    data['profile_pic'] = this.profilePic;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
