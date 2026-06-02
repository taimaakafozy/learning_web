import 'dart:ui';
import 'dart:convert'; // لإضافة هذه المكتبة
import 'package:shared_preferences/shared_preferences.dart'; // لإضافة هذه المكتبة

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:untitled34/models/exam_model.dart';
import 'package:untitled34/project/home.dart';
import 'package:untitled34/project/main.dart';
import 'package:untitled34/project/show_profile.dart';
import 'package:untitled34/screens/quiz_page.dart';
import 'package:untitled34/services/add_exam.dart';
import 'package:untitled34/widgets/custom_exam.dart';

// كلاس المادة
class Subject {
  final int id;
  final String subjectName;
  Subject({required this.id, required this.subjectName});

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      subjectName: json['subject_name'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'subject_name': subjectName,
      };
}

// ignore: must_be_immutable
class StartTestPage extends StatefulWidget {
  StartTestPage({
    super.key,
  });
  static String id = 'startTest';
  @override
  State<StartTestPage> createState() => _StartTestPageState();
}

class _StartTestPageState extends State<StartTestPage> {
  String? examName, examDayStartPoint, examDayEndPoint;
  int? successDegree, examTime, qestionsNumber, id;
  bool isLoading = false;
  // المتغيرات الجديدة
  List<Subject> _subjects = [];
  String? _selectedSubjectName;
  int? _selectedSubjectId;

  @override
  void initState() {
    super.initState();
    _loadSubjects(); // تحميل المواد عند بدء التطبيق
  }

  Future<void> _loadSubjects() async {
    final prefs = await SharedPreferences.getInstance();
    final String? subjectsJson = prefs.getString('subjects');

    if (subjectsJson != null) {
      final List<dynamic> subjectsList = jsonDecode(subjectsJson);
      setState(() {
        _subjects = subjectsList.map((json) => Subject.fromJson(json)).toList();
      });
    }
  }

  void _onSubjectSelected(String? selectedName) {
    final selectedSubject =
        _subjects.firstWhere((subject) => subject.subjectName == selectedName);
    setState(() {
      _selectedSubjectName = selectedName;
      _selectedSubjectId = selectedSubject.id;
    });
  }

  void _startExam() async {
    setState(() {
      isLoading = true;
    });

    try {
      print('بدء الفحص');
      if (examName == null ||
          examDayStartPoint == null ||
          examDayEndPoint == null ||
          successDegree == null ||
          examTime == null ||
          qestionsNumber == null ||
          _selectedSubjectId == null) {
        throw 'يرجى ملء جميع الحقول المطلوبة';
      }

      id = _selectedSubjectId; // تعيين id بعد التحقق من اختيار المادة

      print('القيم المدخلة:');
      print('اسم الامتحان: $examName');
      print('تاريخ بدء الامتحان: $examDayStartPoint');
      print('تاريخ انتهاء الامتحان: $examDayEndPoint');
      print('وقت الامتحان: $examTime');
      print('عدد الأسئلة: $qestionsNumber');
      print('درجة النجاح: $successDegree');
      print('معرف المادة: $id');

      print('اضافة الامتحان');

      ExamModel addexam = await AddExamService().addExam(
        subjectId: id!,
        ExamName: examName!,
        successdegree: successDegree!,
        examtime: examTime!,
        qestionsnumber: qestionsNumber!,
        examday_start_point: examDayStartPoint!,
        examday_end_point: examDayEndPoint!,
      );

      print('جلب بيانات الامتحان');
      print(addexam);

      print(e_id);
      print('الانتقال الى الصفحة التالية');
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return QuizPage(numberOfquestions: qestionsNumber!, examId: e_id!);
      }));
    } catch (e) {
      print(e);
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('خطأ'),
            content: Text(e.toString()),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('موافق'),
              ),
            ],
          );
        },
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 829;
    final isDesk = MediaQuery.of(context).size.width >= 1470;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              isDesk
                  ? Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.person,
                            color: Colors.blueGrey,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) {
                                return ProfileScreen();
                              }),
                            );
                          },
                        ),
                        SizedBox(
                          width: 600,
                        ),
                      ],
                    )
                  : Container(),
              isDesktop
                  ? Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white54,
                                borderRadius: BorderRadius.circular(12)),
                            height: 40,
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.notification_important,
                                    color: Colors.blueGrey,
                                  ),
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 10),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white54,
                                borderRadius: BorderRadius.circular(12)),
                            height: 40,
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.forward_to_inbox,
                                    color: Colors.blueGrey,
                                  ),
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white54,
                                borderRadius: BorderRadius.circular(12)),
                            height: 40,
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.home,
                                    color: Colors.blueGrey,
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                          builder: (context) => Login()),
                                      (Route<dynamic> route) => false,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 280,
                        ),
                      ],
                    )
                  : Container(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(12)),
                  width: 230,
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "                                       بحث  ",
                      hoverColor: Colors.cyan,
                      suffixIcon: IconButton(
                        icon: const Icon(
                          Icons.search_rounded,
                          color: Colors.black12,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          automaticallyImplyLeading:
              false, // هذا يمنع ظهور أيقونة الرجوع التلقائية
        ),
        body: Center(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('images/image5.png'),
                      fit: BoxFit.cover),
                ),
              ),
              Container(
                child: Column(
                  children: [
                    Divider(
                      color: Colors.black12,
                    ),
                    SizedBox(
                      height: 80,
                    ),
                    Center(
                      child: Container(
                        margin: EdgeInsets.only(left: 20, right: 20),
                        width: 700,
                        height: 450,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromARGB(255, 165, 165, 165)),
                          color: Color.fromARGB(255, 186, 211, 236),
                        ),
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.only(
                                left: 20, right: 20, bottom: 20, top: 10),
                            child: ListView(
                              children: [
                                Container(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "إنشاء اختبار جديد",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 0, 43, 129),
                                          letterSpacing: 0.9,
                                          fontSize: 30,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                CustomExam(
                                    onchangee: (data) {
                                      examName = data;
                                    },
                                    hinttext: 'ادخل الاسم',
                                    icon: Icons.subject,
                                    text: ' :  اسم الاختبار'),
                                SizedBox(
                                  height: 20,
                                ),
                                CustomExam(
                                    onchangee: (data) {
                                      examDayStartPoint = data;
                                    },
                                    hinttext: '0-0-0',
                                    icon: Icons.timer_outlined,
                                    text: ' :  تاريخ نشر الاختبار'),
                                SizedBox(
                                  height: 20,
                                ),
                                CustomExam(
                                    onchangee: (data) {
                                      examDayEndPoint = data;
                                    },
                                    hinttext: '0-0-0',
                                    icon: Icons.timer_outlined,
                                    text: ' :  تاريخ انتهاء الاختبار'),
                                SizedBox(
                                  height: 20,
                                ),
                                CustomExam(
                                    onchangee: (data) {
                                      examTime = int.parse(data);
                                    },
                                    hinttext: '0:0:0',
                                    icon: Icons.timer_outlined,
                                    text: ' : الوقت المحدد'),
                                SizedBox(
                                  height: 20,
                                ),
                                CustomExam(
                                    onchangee: (data) {
                                      qestionsNumber = int.parse(data);
                                    },
                                    hinttext: '0',
                                    icon: Icons.subject,
                                    text: '   : عدد الأسئلة'),
                                SizedBox(
                                  height: 20,
                                ),
                                CustomExam(
                                    onchangee: (data) {
                                      successDegree = int.parse(data);
                                    },
                                    hinttext: '0',
                                    icon: Icons.subject,
                                    text: ' : درجة النجاح'),
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  padding: EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        DropdownButton<String>(
                                          underline: Divider(
                                            color: Color(0xff92B4FE),
                                          ),
                                          hint: Text('اختر المادة'),
                                          items: _subjects.map((subject) {
                                            return DropdownMenuItem<String>(
                                              value: subject.subjectName,
                                              child: Text(subject.subjectName),
                                            );
                                          }).toList(),
                                          dropdownColor: Color.fromARGB(
                                              255, 187, 205, 247),
                                          onChanged: _onSubjectSelected,
                                          value: _selectedSubjectName,
                                        ),
                                        SizedBox(
                                          width: 80,
                                        ),
                                        Text(
                                          ': المادة',
                                          style: TextStyle(
                                              color: Color.fromARGB(
                                                  248, 17, 17, 233),
                                              fontSize: 18),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: _startExam,
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    child: Icon(
                                      Icons.arrow_forward,
                                      size: 25,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
