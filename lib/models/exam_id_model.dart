import 'dart:convert';

ExamIdModel examIdModelFromJson(String str) =>
    ExamIdModel.fromJson(json.decode(str));

String examIdModelToJson(ExamIdModel data) => json.encode(data.toJson());

class ExamIdModel {
  final int examId;
  final bool status;
  final String message;

  ExamIdModel({
    required this.examId,
    required this.status,
    required this.message,
  });

  factory ExamIdModel.fromJson(Map<String, dynamic> json) => ExamIdModel(
        examId: json["exam_id"].hashCode,
        status: json["status"],
        message: json["message"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "exam_id": examId,
        "status": status,
        "message": message,
      };
}
