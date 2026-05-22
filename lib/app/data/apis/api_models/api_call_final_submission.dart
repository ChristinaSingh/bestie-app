class QuizFinalResultModel {
  String? status;
  String? message;
  AnalysisData? analysis;

  QuizFinalResultModel({this.status, this.message, this.analysis});

  factory QuizFinalResultModel.fromJson(Map<String, dynamic> json) {
    return QuizFinalResultModel(
      status: json["status"],
      message: json["message"],
      analysis:
      json["analysis"] != null ? AnalysisData.fromJson(json["analysis"]) : null,
    );
  }
}

class AnalysisData {
  int? confidence;
  int? consistency;
  int? vocabulary;
  int? motivation;
  int? overallScore;
  String? feedback;

  AnalysisData({
    this.confidence,
    this.consistency,
    this.vocabulary,
    this.motivation,
    this.overallScore,
    this.feedback,
  });

  factory AnalysisData.fromJson(Map<String, dynamic> json) {
    return AnalysisData(
      confidence: json["confidence"],
      consistency: json["consistency"],
      vocabulary: json["vocabulary"],
      motivation: json["motivation"],
      overallScore: json["overall_score"],
      feedback: json["feedback"],
    );
  }
}
