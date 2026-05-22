class OtpVerificationModel {
  final String status;
  final String message;
  final Map<String, dynamic> result;

  OtpVerificationModel({
    required this.status,
    required this.message,
    required this.result,
  });

  factory OtpVerificationModel.fromJson(Map<String, dynamic> json) {
    return OtpVerificationModel(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      result: json['result'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'result': result,
    };
  }
}
