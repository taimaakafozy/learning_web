// ignore_for_file: missing_required_param

import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'package:untitled34/screens/all_exams_page.dart';
import 'package:untitled34/services/add_question.dart';
import 'package:untitled34/widgets/custom_textfield.dart';

// ignore: must_be_immutable
class QuizPage extends StatefulWidget {
  final int numberOfquestions;
  final int examId;
  QuizPage({
    super.key,
    required this.numberOfquestions,
    required this.examId,
    //  required this.exam,
  });
  static String id = 'quizpage';

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  String? question;
  int? questiondgree;

  List<Map<String, dynamic>>? optionss =
      List.generate(4, (index) => {'option_text': '', 'is_correct': false});
  int currentQuestionIndex = 0;
  bool isLoading = false;

  Future<void> _submitQuestions() async {
    setState(() {
      isLoading = true;
    });

    try {
      print('القيم المدخلة:');
      print('السؤال:$question');
      print(' درجة السؤال: $questiondgree');
      print('الخيارات: $optionss');
      print('معرف الامتحان: ${widget.examId}');

      print('بدء الفحص');
      if (question == null ||
          questiondgree == null ||
          // ignore: unnecessary_null_comparison
          widget.examId == null ||
          optionss!.any((Option) =>
              Option['option_text'] == null || Option['option_text'].isEmpty)) {
        throw 'يرجى ملء جميع الحقول المطلوبة';
      }
      print(widget.examId);

      print('اضافة الامتحان');

      await AddQuestionsExam().addQuestioss(
          questionText: question!,
          questionDeg: questiondgree!,
          options: optionss!,
          examid: widget.examId
          // widget.exam.examId,
          );

      print(widget.numberOfquestions);

      setState(() {
        currentQuestionIndex++;
        if (currentQuestionIndex < widget.numberOfquestions) {
          question = null;
          questiondgree = null;
          optionss = List.generate(
              4, (index) => {'option_text': '', 'is_correct': false});
          QuizPage(
              numberOfquestions: widget.numberOfquestions,
              examId: widget.examId);
        } else {
          print('الانتقال الى الصفحة التالية');

          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return AlertDialog( 
              title: Text('تم رفع الامتحان بنجاح'),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return All_exams_Page(


                          
                        );
                      }));
                    },
                    child: Text(' تم '))
              ],
            );
          }));
        }
      });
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
    return Scaffold(
      body: ModalProgressHUD(
        inAsyncCall: isLoading,
        child: Container(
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
                Container(
                  child: ListView(
                    children: [
                      Container(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(
                                  child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextttField(
                                  onchange: (data) {
                                    question = data;
                                  },
                                  hinttext: 'ادخل السؤال؟',
                                  icoon: Icons.question_answer,
                                ),
                              )),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                '  : السؤال ',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 20),
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '  : خيارات الأجوبة المتاحة  ',
                                style: TextStyle(
                                    fontSize: 30, color: Colors.black),
                              )
                            ],
                          ),
                        ),
                      ),
                      for (int i = 0; i < 4; i++)
                        Container(
                            child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextttField(
                                  // controlller: textFieldController,
                                  onchange: (data) {
                                    optionss?[i]['option_text'] = data;
                                  },
                                  hinttext: "الخيار ${i + 1}",
                                  counterr: CircleAvatar(
                                    child: Text('${i + 1}'),
                                  ),
                                  icoon: Icons.add_chart,
                                ),
                              ),
                              Checkbox(
                                  value: optionss?[i]['is_correct'] ?? false,
                                  onChanged: (value) {
                                    setState(() {
                                      optionss?[i]['is_correct'] = value!;
                                    });
                                  }),
                            ],
                          ),
                        )),
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 300, right: 300, top: 75),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Color.fromARGB(255, 237, 195, 246),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: TextttField(
                                  onchange: (data) {
                                    questiondgree = int.parse(data);
                                  },
                                  hinttext: 'ادخل الدرجة ',
                                  icoon: Icons.numbers,
                                ),
                              )),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                ' : درجة السؤال  ',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 20),
                              )
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: currentQuestionIndex < widget.numberOfquestions
                            ? _submitQuestions
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 100, horizontal: 450),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Color.fromARGB(255, 133, 161, 210),
                                borderRadius: BorderRadius.circular(14)),
                            padding: EdgeInsets.all(20),
                            child: Center(
                              child: Text(
                                'التالي',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 15),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
