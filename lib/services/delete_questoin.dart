import 'package:flutter/material.dart';
import 'package:untitled34/helper/api.dart';

class DeleteQuestionService {
  Future<void> deletexam(
      int ide,int idq, BuildContext context, Function onSuccess) async {
    try {
      await Api().delete(
        Url: 'http://127.0.0.1:8000/api/exams/$ide/questions/$idq',
        headers: {
          'User-Agent': 'Thunder Client',
          'Accept': 'application/json',
          'Authorization': 'bearer ${await Api().getToken()}'
        },
      );
      // إذا تم الحذف بنجاح، نفذ دالة التحديث
      onSuccess();

      // عرض رسالة تأكيد
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم حذف السؤال بنجاح'),
        ),
      );
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ أثناء حذف السؤال'),
        ),
      );
    }
  }
}
