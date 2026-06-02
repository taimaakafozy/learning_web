import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled34/models/all_exam_model.dart';
import 'package:untitled34/widgets/custom_detail.dart';

// ignore: must_be_immutable
class DetailExam extends StatefulWidget {
  DetailExam({super.key, required this.detail,
  });
  AllExameModel detail;

  @override
  State<DetailExam> createState() => _DetailExamState();
}

class _DetailExamState extends State<DetailExam> {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: ListView(
                    children: [
                      CustomDetail(
                          text: r'المادة : ' '${widget.detail.subjectId}'),
                      CustomDetail(
                          text: r'مدة الامتحان : '
                              '${widget.detail.examTime}'
                              ' دقيقة '),
                      CustomDetail(
                          text: r'عدد الاسئلة : '
                              '${widget.detail.qestionsNumber}'),
                      CustomDetail(
                          text: r'درجة النجاح : '
                              '${widget.detail.successDegree}'),
                      CustomDetail(text: 'الاسئلة : '),
                      SizedBox(
                        height: 30,
                      ),
                      Container(
                          height: 450,
                          child:

                              // List<AllExameModel> exams = snapshot.data!;
                              GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 1,
                                    mainAxisSpacing: 8,
                                    childAspectRatio: 6,
                                  ),
                                  itemCount: widget.detail.questions.length,
                                  itemBuilder: (context, index) {
                                    final question =
                                        widget.detail.questions[index];

                                    return Card(
                                      child: SingleChildScrollView(
                                        child: Container(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(r' السؤال  '
                                                        '${index + 1}'
                                                        ' : '
                                                        '${question.questionText}'),
                                                    SizedBox(
                                                      height: 40,
                                                    ),
                                                    Text(r'الخيار الاول : '
                                                        '${question.options[0].optionText}'),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Text(r'الخيار الثاني : '
                                                        '${question.options[1].optionText}'),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Text(r'الخيار الثالث : '
                                                        '${question.options[2].optionText}'),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Text(r'الخيار الرابع: '
                                                        '${question.options[3].optionText}'),
                                                  ],
                                                ),
                                                // MaterialButton(
                                                //   onPressed: () {},
                                                //   // onPressed: () => DeleteExamService().deletexam(widget.exam.id),
                                                //   child: Container(
                                                //       decoration: BoxDecoration(
                                                //         color: const Color
                                                //             .fromARGB(
                                                //             255, 162, 220, 227),
                                                //       ),
                                                //       width: 170,
                                                //       height: 40,
                                                //       child: Row(
                                                //         mainAxisAlignment:
                                                //             MainAxisAlignment
                                                //                 .center,
                                                //         children: [
                                                //           Text(
                                                //             "    حذف ",
                                                //             style: TextStyle(
                                                //                 color: Colors
                                                //                     .black,
                                                //                 fontSize: 16),
                                                //           ),
                                                //           SizedBox(
                                                //             width: 4,
                                                //           ),
                                                //           Icon(
                                                //             Icons.delete,
                                                //             color: Colors.red,
                                                //             size: 15,
                                                //           ),
                                                //         ],
                                                //       )),
                                                // ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }))
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
