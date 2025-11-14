import 'package:flutter/material.dart';
import 'package:se380_in_class/models/student.dart';

class StudentEditPage extends StatefulWidget {
  const StudentEditPage({super.key, required this.student});

  final ValueNotifier<Student> student;

  @override
  State<StudentEditPage> createState() => _StudentEditPageState();
}

class _StudentEditPageState extends State<StudentEditPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _numberController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.student.value.name);
    _numberController = TextEditingController(text: widget.student.value.number.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder(
      valueListenable: widget.student,
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('EDIT ${value.name}'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('NAME:'),
                    Expanded(
                      child: TextFormField(
                        controller: _nameController,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text('NUMBER:'),
                    Expanded(
                      child: TextFormField(
                        controller: _numberController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // NETWORK REQUEST!
                          widget.student.value = Student(
                            name: _nameController.text,
                            number: int.tryParse(_numberController.text) ?? 0,
                          );

                          Navigator.of(context).pop();
                        },
                        child: Text('Save'),
                      ),
                    ),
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
