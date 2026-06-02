import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled34/models/all_exam_model.dart';
import 'package:untitled34/project/home.dart';
import 'package:untitled34/screens/detail_exam_page.dart';
import 'package:untitled34/services/delete_exam.dart';
import 'package:untitled34/services/get_all_exams.dart';
import 'package:untitled34/services/get_detail_exam.dart';
import 'package:untitled34/widgets/examShort.dart';

class All_exams_Page extends StatefulWidget {
  const All_exams_Page({super.key});
  static String id = 'allExams';

  @override
  State<All_exams_Page> createState() => _All_exams_PageState();
}

class _All_exams_PageState extends State<All_exams_Page> {
  late Future<List<AllExameModel>?> futureExams;
  void initState() {
    super.initState();
    futureExams = AllExamsService().fetchallexams();
  }

  void _refreshExams() {
    setState(() {
      futureExams = AllExamsService().fetchallexams();
    });
  }

  void _deleteExam(int id) async {
    await DeleteExamService().deletexam(id, context, _refreshExams);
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
                        onPressed: () {},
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
                  child: FutureBuilder<List<AllExameModel>?>(
                future: AllExamsService().fetchallexams(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    print(snapshot.error);
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data == null) {
                    return Center(child: Text('No data found'));
                  } else {
                    List<AllExameModel> exams = snapshot.data!;
                    return GridView.builder(
                      itemCount: exams.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        mainAxisSpacing: 8,
                        childAspectRatio: 9.9,
                      ),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            DetailExamService().fetchdetailexam(index);
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return DetailExam(
                                detail: exams[index],
                              );
                            }));
                          },
                          child: ExamShort(
                            exam: exams[index],
                            onDelete: () => _deleteExam(exams[index].id),
                          ),
                        );
                      },
                    );
                  }
                },

                //   // if (snapshot.hasData) {
                //   List<AllExameModel> exams = snapshot.data!;
                //   return GridView.builder(
                //       itemCount: exams.length,
                //       gridDelegate:
                //           SliverGridDelegateWithFixedCrossAxisCount(
                //               crossAxisCount: 1,
                //               mainAxisSpacing: 8,
                //               childAspectRatio: 9.9),
                //       itemBuilder: (context, index) {
                //         return GestureDetector(
                //             onTap: () {
                //               // DetailProductService()
                //               //     .detailProduct(index);
                //               // Navigator.push(context,
                //               //     MaterialPageRoute(
                //               //         builder: (context) {
                //               //   return Detail(
                //               //     product: exams[index],
                //               //   );
                //               // }));
                //             },
                //             child: ExamShort(
                //               exam: exams[index],
                //             ));
                //       });
                //   // }
                //   // else {
                //   //   return Center(child: CircularProgressIndicator());
                //   // }
                // }
              )),
            ],
          ),
        ),
      ),
    );
  }
}
