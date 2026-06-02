import 'dart:convert';



ExamModel examModelFromJson(String str) => ExamModel.fromJson(json.decode(str));

String examModelToJson(ExamModel data) => json.encode(data.toJson());

class ExamModel {
  
  // final int examId;
  final String examName;
  final int successDegree;
  final int examTime;
  final int qestionsNumber;
  final String examDayStartPoint;
  final String examDayEndPoint;

  ExamModel({
    // required this.examId,
    required this.examName,
    required this.successDegree,
    required this.examTime,
    required this.qestionsNumber,
    required this.examDayStartPoint,
    required this.examDayEndPoint,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) => ExamModel(
        // examId: json["exam_id"].hashCode,
        examName: json["Exam_Name"].toString(),
        successDegree: json["success_degree"].hashCode,
        examTime: json["exam_time"].hashCode,
        qestionsNumber: json["qestions_number"].hashCode,
        examDayStartPoint: json["exam_day_start_point"].toString(),
        examDayEndPoint: json["exam_day_end_point"].toString(),
      );

  Map<String, dynamic> toJson() => {
        // "this.examId": examId,
        "Exam_Name": examName,
        "success_degree": successDegree,
        "exam_time": examTime,
        "qestions_number": qestionsNumber,
        "exam_day_start_point": examDayStartPoint,
        "exam_day_end_point": examDayEndPoint,
      };
}
