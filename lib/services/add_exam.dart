import 'package:untitled34/helper/api.dart';
// ignore: unused_import
import 'package:untitled34/project/main.dart';
import 'package:untitled34/models/exam_id_model.dart';
import 'package:untitled34/models/exam_model.dart';

class AddExamService {
  Future<ExamModel> addExam(
      {required String ExamName,
      required int successdegree,
      required int examtime,
      required int qestionsnumber,
      required String examday_start_point,
      required String examday_end_point,
      required int subjectId}) async {
    try {
      // ignore: missing_required_param
      var data = await Api().post(
          Url: 'http://127.0.0.1:8000/api/setExam/$subjectId',
          body: {
            "Exam_Name": ExamName,
            "success_degree": successdegree,
            "exam_time": examtime,
            "qestions_number": qestionsnumber,
            "exam_day_start_point": examday_start_point,
            "exam_day_end_point": examday_end_point
          },
          headers: {
            // 'Content-Type': 'application/json',
            'User-Agent': 'Thunder Client',
            'Accept': 'application/json'
          },
          token: await Api().getToken()
          // 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2xvZ2luL2FkbWluIiwiaWF0IjoxNzIxMjQ1NDI5LCJleHAiOjE3MjEyNDkwMjksIm5iZiI6MTcyMTI0NTQyOSwianRpIjoicUFWSmZBcmxjTm8xZ21vaiIsInN1YiI6IjEiLCJwcnYiOiJkZjg4M2RiOTdiZDA1ZWY4ZmY4NTA4MmQ2ODZjNDVlODMyZTU5M2E5In0.vUwB7VSuoGe5tXV4jB80ntUAh2a3CH60KBmAVf-alV8'
          );
      {
        var daataa = data;
        //  jsonDecode(data);

        final ExamIdModell = ExamIdModel.fromJson(daataa);

        e_id = ExamIdModell.examId;

        return ExamModel.fromJson(daataa);
      }
    } catch (e) {
      print('خطأ أثناء إضافة الامتحان: $e');
      throw 'خطأ أثناء الاتصال بالخادم: $e';
    }

    //  return ExamModel.fromJson(data);
  }
}
