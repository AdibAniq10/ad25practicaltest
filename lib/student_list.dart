import 'package:flutter/material.dart';
import 'students/ahmad.dart';
import 'students/ain.dart';
import 'students/bobleman.dart';
import 'students/alice_brown.dart';
import 'students/david_lee.dart';

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  final List<Map<String, dynamic>> students = [
    {'name': 'Ahmad Nisfu', 'class': '4A', 'page': const AhmadNisfuPage()},
    {'name': 'Ain Abdul', 'class': '5B', 'page': const AinAbdulPage()},
    {'name': 'Bob Leman', 'class': '6C', 'page': const BobLemanPage()},
    {'name': 'Alice Brown', 'class': '7D', 'page': const AliceBrownPage()},
    {'name': 'David Lee', 'class': '8E', 'page': const DavidLeePage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Student List',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Icon(Icons.school, size: 100, color: Colors.blue),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final student = students[index];
                  return ListTile(
                    leading: const Icon(Icons.person, color: Colors.blue),
                    title: Text(
                      student['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(student['class']!),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => student['page'],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
