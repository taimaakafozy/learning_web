import 'package:flutter/material.dart';
import 'package:untitled34/screens/teatcher_page.dart';

class The_drawer extends StatelessWidget {
  const The_drawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: 250,
      color: Color.fromARGB(255, 179, 201, 250),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return Teatcher_page();
              }));
            },
            child: ListTile(
              title: Text(
                "Home page",
              ),
              leading: Icon(Icons.home),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return Teatcher_page();
              }));
            },
            child: ListTile(
              title: Text(
                "Add teacher",
              ),
              leading: Icon(Icons.person_3),
            ),
          ),
        ],
      ),
    );
  }
}
