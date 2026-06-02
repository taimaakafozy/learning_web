import 'package:flutter/material.dart';

// ignore: must_be_immutable
class custom_user extends StatelessWidget {
  custom_user({required this.imagName});
  final String imagName;
  @override
  Widget build(BuildContext context) {
    return Card(
        color: Color.fromARGB(255, 235, 206, 251),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(5),
              height: 100,
              width: 100,
              child: Image.asset(
                "images/$imagName",
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: ListTile(
                title: Text('First Name: taimaa'),
                subtitle: Text('Last Name: kafozy'),
                // trailing: Text(""),
              ),
            ),
            // ElevatedButton(onPressed: () {}, child: Text("details"))
          ],
        ));
  }
}
