import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled34/models/all_exam_model.dart';

// ignore: must_be_immutable
class ExamShort extends StatefulWidget {
  ExamShort({super.key, required this.exam, required this.onDelete});
  AllExameModel exam;
  VoidCallback onDelete;

  @override
  State<ExamShort> createState() => _ExamShortState();
}

class _ExamShortState extends State<ExamShort> {
  @override
  Widget build(BuildContext context) {
    return Card(
        color: Color.fromARGB(255, 192, 180, 215),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(5),
              height: 100,
              width: 150,
              child: Image.asset(
                "images/imlll.jpg",
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: ListTile(
                title: Text(
                  r'exam Name: ' '${widget.exam.examName}',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
                subtitle: Text(r'The subject:' '${widget.exam.subjectId}'),
                trailing: Text(r"Number of exam: " '${widget.exam.id}'),
              ),
            ),
            MaterialButton(
              onPressed: widget.onDelete,
              // onPressed: () => DeleteExamService().deletexam(widget.exam.id),
              child: Container(
                  decoration:
                      BoxDecoration(color: Color.fromARGB(255, 158, 157, 162)),
                  width: 170,
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "    حذف ",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Icon(
                        Icons.delete,
                        color: Colors.red,
                        size: 15,
                      ),
                    ],
                  )),
            ),
            // ElevatedButton(onPressed: () {}, child: Text("details"))
          ],
        ));
  }
}
