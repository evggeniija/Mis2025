// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final String indexNumber = "123456"; // Replace with your index number

  HomeScreen({super.key});

  final List<Exam> exams = [
    Exam(subjectName: "Mathematics", dateTime: DateTime(2025, 11, 10, 9, 0), premises: ["Room A1"]),
    Exam(subjectName: "Physics", dateTime: DateTime(2025, 11, 12, 14, 0), premises: ["Lab 3"]),
    Exam(subjectName: "Chemistry", dateTime: DateTime(2025, 11, 14, 9, 0), premises: ["Room B2"]),
    Exam(subjectName: "Biology", dateTime: DateTime(2025, 11, 16, 13, 0), premises: ["Room C1"]),
    Exam(subjectName: "English", dateTime: DateTime(2025, 11, 18, 10, 0), premises: ["Room D4"]),
    Exam(subjectName: "ICT", dateTime: DateTime(2025, 11, 20, 8, 30), premises: ["Lab 1"]),
    Exam(subjectName: "Economics", dateTime: DateTime(2025, 11, 22, 11, 0), premises: ["Room E2"]),
    Exam(subjectName: "History", dateTime: DateTime(2025, 11, 24, 13, 0), premises: ["Room F1"]),
    Exam(subjectName: "Geography", dateTime: DateTime(2025, 11, 26, 9, 30), premises: ["Room G3"]),
    Exam(subjectName: "Programming", dateTime: DateTime(2025, 11, 28, 15, 0), premises: ["Lab 2"]),
  ];

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text("Exam Schedule - $indexNumber"),
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExamDetailScreen(exam: exam),
                ),
              );
            },
            child: ExamCard(exam: exam),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.blueGrey[50],
        child: Text(
          "Total Exams: ${exams.length}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
