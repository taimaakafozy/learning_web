import 'package:flutter/material.dart';
import 'package:untitled34/screens/detail_user_page.dart';
import 'package:untitled34/widgets/custom_user.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});
  static String id = 'userpage';

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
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
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisSpacing: 8,
                    childAspectRatio: 9.9),
                itemBuilder: (context, index) {
                  return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, DetailPage.id);
                      },
                      child: custom_user(
                        imagName: 'image2.png',
                      ));
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
