class PasswordResetModel {
  String? status;
  String? message;
  Result? result;

  PasswordResetModel({this.status, this.message, this.result});

  PasswordResetModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    result = json['result'] != null ? Result.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['message'] = message;
    data['result'] = result?.toJson();
    return data;
  }
}

class Result {
  Result();

  Result.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    return {};
  }
}
