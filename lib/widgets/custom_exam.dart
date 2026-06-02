import 'package:flutter/material.dart';
import 'package:untitled34/widgets/custom_textfield.dart';

// ignore: must_be_immutable
class CustomExam extends StatelessWidget {
  CustomExam(
      {super.key,
      // required this.Mycontroller,
      required this.hinttext,
      required this.icon,
      required this.text,
      this.onchangee});
  String hinttext;
  IconData icon;
  String text;
  Function(String)? onchangee;
  // final TextEditingController Mycontroller;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: TextttField(
                    // mycontrolller: Mycontroller,
                    hinttext: hinttext,
                    icoon: icon,
                    onchange: onchangee,
                  )),
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              text,
              style: TextStyle(
                  color: Color.fromARGB(248, 17, 17, 233), fontSize: 18),
            )
          ],
        ),
      ),
    );
  }
}
