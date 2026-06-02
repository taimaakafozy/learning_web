import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled34/project/home.dart';
import 'package:untitled34/project/show_profile.dart';

class StudentsScreen extends StatefulWidget {
  @override
  _StudentsScreenState createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  List<dynamic> _students = [];
  bool _isLoading = true;
  String _message = '';

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  Future<void> _fetchStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';

    final url = Uri.parse('http://127.0.0.1:8000/api/admin/Allstudents');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print('Response: $jsonResponse'); // Log the response

        if (jsonResponse['status'] == true) {
          setState(() {
            _students = jsonResponse['data'];
            _message = '';
          });
        } else {
          setState(() {
            _message = jsonResponse['message'];
          });
        }
      } else {
        setState(() {
          _message =
              'Failed to load students data. Status code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error fetching students data: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchStudentReport(int studentId, String studentName) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';

    final url =
        Uri.parse('http://127.0.0.1:8000/api/getStudentScore/$studentId');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        if (jsonResponse['status'] == true &&
            jsonResponse['Student_Result'].isNotEmpty) {
          // عرض جميع الاختبارات التي تم تقديمها
          final results = jsonResponse['Student_Result'];
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text('تقرير الطالب: $studentName'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: results.map<Widget>((result) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // صندوق يحتوي على كل تقرير بشكل منسق
                          Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Color.fromARGB(
                                  255, 203, 165, 227), // خلفية رمادية فاتحة
                              borderRadius:
                                  BorderRadius.circular(8.0), // زوايا مستديرة
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('اسم المادة: ${result['subject_name']}',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                                Text('اسم الاختبار: ${result['exam_name']}'),
                                Text('تاريخ التقديم: ${result['finished_at']}'),
                                Text('الدرجة: ${result['score']}'),
                                Text(
                                    'الحالة: ${result['status'] == "succeeded" ? "ناجح" : "راسب"}'),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Divider(
                            color: Color.fromARGB(255, 168, 54, 244),
                          ) // مساحة بين كل تقرير وآخر
                        ],
                      );
                    }).toList(),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('إغلاق'),
                  ),
                ],
              );
            },
          );
        } else {
          // عرض رسالة فارغة إذا لم يقدم الطالب اختبارات
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text('تقرير الطالب: $studentName'),
                content: Text('لم يتم تقديم أي اختبارات.'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('إغلاق'),
                  ),
                ],
              );
            },
          );
        }
      } else {
        setState(() {
          _message =
              'Failed to load student report. Status code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error fetching student report: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 829;
    final isDesk = MediaQuery.of(context).size.width >= 1470;
    return Scaffold(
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
        automaticallyImplyLeading: false,
      ), // هذا يمنع ظهور أيقونة الرجوع ا,
      body: Column(
        children: [
          if (_isLoading)
            Expanded(child: Center(child: CircularProgressIndicator()))
          else if (_students.isNotEmpty)
            Expanded(
              child: Center(
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage('images/image5.png'),
                            fit: BoxFit.cover),
                      ),
                    ),
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.0),
                          color: Colors.white38,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                ' العدد الكلي : ${_students.length}',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              // يمكنك إضافة المزيد من عناصر هنا إذا لزم الأمر
                            ],
                          ),
                        ),
                        Divider(
                          color: const Color.fromARGB(255, 170, 34, 255),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _students.length,
                            itemBuilder: (context, index) {
                              final student = _students[index];
                              return Card(
                                color: Color.fromARGB(255, 255, 255, 255),
                                margin: EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 16.0),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: AssetImage(
                                            'images/747ba753-aabf-461c-9514-2d630d3bda53.jpg'),
                                      ),
                                      Expanded(
                                        child: ListTile(
                                          contentPadding: EdgeInsets.all(16.0),
                                          title: Text(
                                            student['full_name'],
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w900),
                                          ),
                                          subtitle: Text(
                                            student['email'],
                                            style: TextStyle(
                                                color: Colors.black54,
                                                fontWeight: FontWeight.w900),
                                          ),
                                          trailing: Container(
                                            width: 130,
                                            height: 100,
                                            child: Row(
                                              children: [
                                                Text(
                                                  "تقارير الطالب",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                IconButton(
                                                  icon: Icon(Icons.analytics,
                                                      color: Colors.deepOrange),
                                                  onPressed: () {
                                                    _fetchStudentReport(
                                                        student['id'],
                                                        student[
                                                            'full_name']); // استدعاء الدالة وتمرير معرف واسم الطالب
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
                child: Center(
                    child: Text(_message.isNotEmpty
                        ? _message
                        : 'لا توجد بيانات لعرضها'))),
        ],
      ),
    );
  }
}
