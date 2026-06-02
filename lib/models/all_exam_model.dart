import 'dart:convert';

List<AllExameModel> allExameModelFromJson(String str) =>
    List<AllExameModel>.from(
        json.decode(str).map((x) => AllExameModel.fromJson(x)));

String allExameModelToJson(List<AllExameModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AllExameModel {
  final int id;
  final int subjectId;
  final String examName;
  final int examTime;
  final int qestionsNumber;
  final int successDegree;
  final DateTime examDayStartPoint;
  final DateTime examDayEndPoint;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Question> questions;

  AllExameModel({
    required this.id,
    required this.subjectId,
    required this.examName,
    required this.examTime,
    required this.qestionsNumber,
    required this.successDegree,
    required this.examDayStartPoint,
    required this.examDayEndPoint,
    required this.createdAt,
    required this.updatedAt,
    required this.questions,
  });

  factory AllExameModel.fromJson(Map<String, dynamic> json) => AllExameModel(
        id: json["id"].hashCode,
        subjectId: json["subject_id"].hashCode,
        examName: json["Exam_Name"].toString(),
        examTime: json["exam_time"],
        qestionsNumber: json["qestions_number"],
        successDegree: json["success_degree"],
        examDayStartPoint: DateTime.parse(json["exam_day_start_point"]),
        examDayEndPoint: DateTime.parse(json["exam_day_end_point"]),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        questions: List<Question>.from(
            json["questions"].map((x) => Question.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "subject_id": subjectId,
        "Exam_Name": examName,
        "exam_time": examTime,
        "qestions_number": qestionsNumber,
        "success_degree": successDegree,
        "exam_day_start_point": examDayStartPoint.toIso8601String(),
        "exam_day_end_point": examDayEndPoint.toIso8601String(),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "questions": List<dynamic>.from(questions.map((x) => x.toJson())),
      };
}

class Question {
  final int id;
  final String questionText;
  final int examId;
  final int questionDeg;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Option> options;

  Question({
    required this.id,
    required this.questionText,
    required this.examId,
    required this.questionDeg,
    required this.createdAt,
    required this.updatedAt,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json["id"],
        questionText: json["question_text"],
        examId: json["exam_id"],
        questionDeg: json["question_deg"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        options:
            List<Option>.from(json["options"].map((x) => Option.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "question_text": questionText,
        "exam_id": examId,
        "question_deg": questionDeg,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
      };
}

class Option {
  final int id;
  final int questionId;
  final String optionText;
  final int isCorrect;
  final DateTime createdAt;
  final DateTime updatedAt;

  Option({
    required this.id,
    required this.questionId,
    required this.optionText,
    required this.isCorrect,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        id: json["id"],
        questionId: json["question_id"],
        optionText: json["option_text"],
        isCorrect: json["is_correct"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "question_id": questionId,
        "option_text": optionText,
        "is_correct": isCorrect,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
