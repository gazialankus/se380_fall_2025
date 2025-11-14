import 'package:flutter/material.dart';
import 'package:se380_in_class/models/student.dart';
import 'package:se380_in_class/student_detail_page.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({
    super.key,
  });

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  var students = <ValueNotifier<Student>>[];
  var isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('STUDENTS'),
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: () {
              print('download tapped');
              _downloadStudents();
            },
          ),
        ],
      ),
      body: isLoading ? Center(child: CircularProgressIndicator(),) : Column(
        children: [
          if (students.isEmpty)
            Text('NO STUDENTS'),
          for (final student in students)
            _StudentListEntry(student: student),
        ],
      ),
    );
  }

  Future<void> _downloadStudents() async {
    setState(() {
      isLoading = true;
    });
    try {
      // network request simulation
      await Future.delayed(Duration(seconds: 2));
      final newStudents = [
        Student(name: 'Alice', number: 1),
        Student(name: 'Bob', number: 2),
        Student(name: 'Charlie', number: 3),
      ].map((s) => ValueNotifier(s)).toList();
      print('setting students');
      setState(() {
        students = newStudents;
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}

class _StudentListEntry extends StatelessWidget {
  const _StudentListEntry({
    super.key, required this.student,
  });

  final ValueNotifier<Student> student;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: student,
      builder: (context, value, child) {
        return ListTile(
          title: Text(value.name),
          subtitle: Text('Number: ${value.number}'),
          onTap: () {
            print('student ${value.number} tapped');
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => StudentDetailPage(student: student),
              ),
            );
          },
        );
      }
    );
  }
}
