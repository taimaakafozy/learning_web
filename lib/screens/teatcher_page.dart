import 'package:flutter/material.dart';
import 'package:untitled34/widgets/drawer.dart';

class Teatcher_page extends StatelessWidget {
  const Teatcher_page({super.key});
  static String id = 'teacher_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.deepPurpleAccent,
          title: Center(
            child: Text(
              'Add teacher',
              style: TextStyle(fontSize: 30, fontFamily: 'pacifico'),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search),
            )
          ]),
      body: Container(
        child: Row(
          children: [
            The_drawer(),
            SizedBox(
              width: 200,
            ),
            Expanded(
              // flex: 4,
              child: Container(
                child: Center(
                  child: Container(
                    margin: EdgeInsets.only(left: 20, right: 20),
                    width: double.infinity,
                    height: 450,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromARGB(255, 165, 165, 165)),
                      color: Color.fromARGB(255, 187, 208, 250),
                    ),
                    child: Center(
                      child: Container(
                          padding: EdgeInsets.only(
                              left: 20, right: 20, bottom: 20, top: 10),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Add a new teacher",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 0, 43, 129),
                                      letterSpacing: 0.9,
                                      fontFamily: 'pacifico',
                                      fontSize: 30,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  SizedBox(
                                    height: 18,
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: TextFormField(
                                      onChanged: (data) {},
                                      decoration: InputDecoration(
                                          labelText: "First Name",
                                          border: OutlineInputBorder(),
                                          prefixIcon: Icon(Icons.person)),
                                    ),
                                  ),
                                  Expanded(flex: 1, child: Container()),
                                  Expanded(
                                    flex: 5,
                                    child: TextFormField(
                                      onChanged: (data) {},
                                      // ignore: body_might_complete_normally_nullable
                                      validator: (data) {
                                        if (data!.isEmpty) {
                                          return 'field is required';
                                        }
                                      },
                                      decoration: InputDecoration(
                                          labelText: "Last Name",
                                          border: OutlineInputBorder(),
                                          prefixIcon: Icon(Icons.person)),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: TextFormField(
                                      onChanged: (data) {},
                                      decoration: InputDecoration(
                                          labelText: "Phone",
                                          border: OutlineInputBorder(),
                                          prefixIcon:
                                              Icon(Icons.phone_in_talk)),
                                    ),
                                  ),
                                  Expanded(flex: 1, child: Container()),
                                  Expanded(
                                    flex: 5,
                                    child: TextFormField(
                                      onChanged: (data) {},
                                      decoration: InputDecoration(
                                          labelText: "Description",
                                          border: OutlineInputBorder(),
                                          prefixIcon: Icon(Icons.subject)),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: TextFormField(
                                      onChanged: (data) {},
                                      decoration: InputDecoration(
                                          labelText: "Teaching duration",
                                          border: OutlineInputBorder(),
                                          prefixIcon: Icon(Icons.explore)),
                                    ),
                                  ),
                                  Expanded(flex: 1, child: Container()),
                                  Expanded(
                                    flex: 5,
                                    child: TextFormField(
                                      onChanged: (data) {},
                                      decoration: InputDecoration(
                                          labelText: "Birthday",
                                          border: OutlineInputBorder(),
                                          prefixIcon: Icon(Icons.date_range)),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 20,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                        padding: EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            border: Border.all(
                                                width: 1,
                                                color: Color.fromARGB(
                                                    255, 90, 90, 134))),
                                        child: Row(
                                          children: [
                                            Text(
                                              "The Subject :",
                                              style: TextStyle(
                                                  color: Color.fromARGB(
                                                      249, 102, 102, 153)),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            DropdownButton(
                                              underline: Divider(
                                                color: Color(0xff92B4FE),
                                              ),
                                              hint: Text("enter subject:"),
                                              items: [1, 2, 3, 4, 5, 6, 7]
                                                  .map((e) => DropdownMenuItem(
                                                        child: Text("$e"),
                                                        value: e,
                                                      ))
                                                  .toList(),
                                              dropdownColor: Color.fromARGB(
                                                  255, 187, 205, 247),
                                              onChanged: (data) {},
                                            ),
                                          ],
                                        ))
                                  ]),
                              SizedBox(
                                height: 10,
                              ),
                              GestureDetector(
                                onTap: () {
                                  // isLoading = true;
                                  // setState(() {});
                                  // try {
                                  //   AddProductService().addproduct(
                                  //       medicine_name: medicalName!,
                                  //       comm_name: tradeName!,
                                  //       category_id: category!,
                                  //       company: company!,
                                  //       total: quantity!,
                                  //       due_date: expirydate!,
                                  //       price: price!);
                                  //   Navigator.push(context,
                                  //       MaterialPageRoute(builder: (context) {
                                  //     return Products();
                                  //   }));
                                  // } catch (e) {
                                  //   print(e);
                                  // }

                                  // isLoading = false;
                                  // setState(() {});
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Color.fromARGB(255, 90, 133, 207),
                                      borderRadius: BorderRadius.circular(14)),
                                  padding: EdgeInsets.all(10),
                                  child: Text(
                                    'Add',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                ),
                              ),
                            ],
                          )),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 200,
            )
          ],
        ),
      ),
    );
  }
}
