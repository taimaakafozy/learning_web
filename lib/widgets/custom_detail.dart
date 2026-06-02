import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomDetail extends StatelessWidget {
  CustomDetail({required this.text});
  String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(10),
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color.fromARGB(255, 233, 243, 246),
          borderRadius: BorderRadius.all(Radius.circular(3))),
      child: Text(text, textAlign: TextAlign.start),
    );
  }
}
