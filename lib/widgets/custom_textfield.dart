import 'package:flutter/material.dart';

// ignore: must_be_immutable
class TextttField extends StatelessWidget {
  TextttField(
      {required this.hinttext,
      this.icoon,
      this.laballtextt,
      this.counterr,
      this.onchange,
      this.mycontrolller});

  String hinttext;
  IconData? icoon;
  String? laballtextt;
  Widget? counterr;
  Function(String)? onchange;
  final TextEditingController? mycontrolller;

  // String? onchange;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: mycontrolller,
      onChanged: onchange,
      minLines: 1,
      maxLines: 6,
      textAlign: TextAlign.end,
      // onChanged: (data) {
      //   // onchange = data;
      // },
      decoration: InputDecoration(
        counter: counterr,
        fillColor: Colors.white,
        hoverColor: Colors.white,
        hintText: hinttext,
        labelStyle: TextStyle(
          fontSize: 15,
        ),
        label: Icon(icoon),
        labelText: laballtextt,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Colors.blue, width: 6)),
      ),
    );
  }
}
