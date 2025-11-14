import 'package:flutter/material.dart';
import 'package:se380_in_class/models/student.dart';
import 'package:se380_in_class/student_edit_page.dart';

class StudentDetailPage extends StatelessWidget {
  const StudentDetailPage({super.key, required this.student});

  final ValueNotifier<Student> student;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: student,
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('${value.name}'),
            actions: [
              IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => StudentEditPage(student: student),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('NAME:'),
                    Text(value.name),
                  ],
                ),
                Row(
                  children: [
                    Text('NUMBER:'),
                    Text('${value.number}'),
                  ],
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
