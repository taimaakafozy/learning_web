import 'dart:convert';

QuestionModel questionModelFromJson(String str) =>
    QuestionModel.fromJson(json.decode(str));

String questionModelToJson(QuestionModel data) => json.encode(data.toJson());

class QuestionModel {
  final String questionText;
  final int examId;
  final int questionDeg;
  final List<Option>? options;

  QuestionModel({
    required this.questionText,
    required this.examId,
    required this.questionDeg,
    required this.options,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
      questionText: json["question_text"].toString(),
      examId: json["exam_id"].hashCode,
      questionDeg: json["question_deg"].hashCode,
      options: json["options"]
      // List<Option>.from(json["options"].map((x) => Option.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "question_text": questionText,
        "exam_id": examId,
        "question_deg": questionDeg,
        "options": options,
      };
}

class Option {
  final String optionText;
  final bool isCorrect;

  Option({
    required this.optionText,
    required this.isCorrect,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        optionText: json["option_text"],
        isCorrect: json["is_correct"],
      );

  Map<String, dynamic> toJson() => {
        "option_text": optionText,
        "is_correct": isCorrect,
      };
}
