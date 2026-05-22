class GetUserProfileModel {
  String? status;
  String? message;
  UserProfileResult? result;

  GetUserProfileModel({this.status, this.message, this.result});

  GetUserProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result = json['result'] != null
        ? UserProfileResult.fromJson(json['result'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['message'] = message;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    return data;
  }
}

class UserProfileResult {
  String? profilePic;
  String? email;
  String? learningGoal;
  String? name;
  String? phone;
  String? learningLevel;
  String? gender;

  UserProfileResult({
    this.profilePic,
    this.email,
    this.learningGoal,
    this.name,
    this.phone,
    this.learningLevel,
    this.gender,
  });

  UserProfileResult.fromJson(Map<String, dynamic> json) {
    profilePic = json['profile_pic'];
    email = json['email'];
    learningGoal = json['learning_goal'];
    name = json['name'];
    phone = json['phone'];
    learningLevel = json['learning_level'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['profile_pic'] = profilePic;
    data['email'] = email;
    data['learning_goal'] = learningGoal;
    data['name'] = name;
    data['phone'] = phone;
    data['learning_level'] = learningLevel;
    data['gender'] = gender;
    return data;
  }
}
