// lib/models/exam.dart
class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> premises;

  Exam({
    required this.subjectName,
    required this.dateTime,
    required this.premises,
  });
}
