import 'package:untitled34/helper/api.dart';
import 'package:untitled34/models/all_exam_model.dart';

class AllExamsService {
  Future<List<AllExameModel>?> fetchallexams() async {
    try {
      // Fetch the data from the API
      var data = await Api().get(
        Url: 'http://127.0.0.1:8000/api/getExamsForWeb',
        headers: {
          'User-Agent': 'Thunder Client',
          'Accept': 'application/json',
          'Authorization': 'bearer ${await Api().getToken()}'
        },
      );

      // Ensure the data is in the correct format
      if (data is List<dynamic>) {
        // Convert the JSON data to a list of AllExameModel objects
        return data.map((json) => AllExameModel.fromJson(json)).toList();
      } else {
        throw Exception('Unexpected data format');
      }
    } catch (e) {
      print('Error: $e');
    }
    return null;

    // var data = await Api().get(
    //   Url: 'http://127.0.0.1:8000/api/getExamsForWeb',
    //   headers: {
    //     'User-Agent': 'Thunder Client ',
    //     'Accept': 'application/json',
    //     'Authorization':
    //         'bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2xvZ2luL2FkbWluIiwiaWF0IjoxNzIxMjEzOTEyLCJleHAiOjE3MjEyMTc1MTIsIm5iZiI6MTcyMTIxMzkxMiwianRpIjoiek5ybEhmUHpHTzByY1BiUiIsInN1YiI6IjEiLCJwcnYiOiJkZjg4M2RiOTdiZDA1ZWY4ZmY4NTA4MmQ2ODZjNDVlODMyZTU5M2E5In0.m1mAjyYVGGfqRuqHqyKJiszK5QVNWIR1W21kf5_i4Fk'
    //   },
    // );
    // print(allExameModelFromJson(data));
    // return allExameModelFromJson(data);
  }
}
