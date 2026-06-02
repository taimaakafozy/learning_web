import 'package:flutter/material.dart';
import 'package:untitled34/widgets/custom_detail.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});
  static String id = 'detailpage';
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            Container(
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("images/image5.png"),
                        fit: BoxFit.cover))),
            Container(
              child: Center(
                child: Container(
                  margin: EdgeInsets.only(left: 20, right: 20),
                  width: 700,
                  height: 400,
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: Color.fromARGB(255, 42, 162, 254)),
                    color: Color.fromARGB(255, 163, 209, 255),
                  ),
                  child: Center(
                      child: Container(
                    padding: EdgeInsets.only(
                        left: 20, right: 20, bottom: 20, top: 10),
                    child: Column(children: [
                      Container(
                        margin: EdgeInsets.all(10),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 17,
                              child: Text(
                                " User Details",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  letterSpacing: 0.9,
                                  fontFamily: 'pacifico',
                                  fontSize: 30,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      CustomDetail(text: 'The First Name:'),
                      CustomDetail(text: 'The Last Name:'),
                      CustomDetail(text: 'Email:'),
                      CustomDetail(text: 'The Phone:'),
                      // CustomDetail(text: 'The Birthday:'),
                      // CustomDetail(text: 'Education_status:'),
                      CustomDetail(text: 'Login_date')

                      // Divider(),
                      // Row(
                      //   children: [
                      //     Text("add to my cart"),
                      //     Checkbox(
                      //       activeColor:
                      //           Color.fromARGB(255, 115, 158, 204),
                      //       value: add,
                      //       onChanged: (val) {
                      //         setState(() {
                      //           setState(() {
                      //             add = val!;
                      //           });
                      //         });
                      //       },
                      //     ),
                      //   ],
                      // ),
                    ]),
                  )),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
