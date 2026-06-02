import 'package:untitled34/helper/api.dart';
import 'package:untitled34/models/question_model.dart';

class AddQuestionsExam {
  Future<QuestionModel> addQuestioss(
      {required String questionText,
      required int questionDeg,
      required List<dynamic> options,
      required int? examid}) async {
    // ignore: missing_required_param
    Map<String, dynamic> data = await Api().post(
        Url: 'http://127.0.0.1:8000/api/addQuestion',
        body: {
          "exam_id": examid.toString(),
          "question_text": questionText,
          "question_deg": questionDeg.toString(),
          "options": options,
        },
        headers: {
          'User-Agent': 'Thunder Client ',
          'Accept': 'application/json'
        },
        token: await Api().getToken());

    return QuestionModel.fromJson(data);
  }
}
