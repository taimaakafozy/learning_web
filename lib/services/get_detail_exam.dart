import 'package:untitled34/helper/api.dart';
import 'package:untitled34/models/all_exam_model.dart';

class DetailExamService {
  Future<AllExameModel?> fetchdetailexam(int id) async {
    try {
      var data = await Api().get(
        Url: 'http://127.0.0.1:8000/api/getExamTemplate/$id/admin',
        headers: {
          'User-Agent': 'Thunder Client',
          'Accept': 'application/json',
          'Authorization': 'bearer ${await Api().getToken()}'
        },
      );
      return AllExameModel.fromJson(data);
    } catch (e) {
      print('Error: $e');
    }
    return null;
  }
}
